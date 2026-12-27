-- The map page: draw a loop on a zone and get the quests inside it, or a route and get the
-- quests along the way (see Route.lua).
-- It draws its own copy of the zone map, so the game's world map (and other map addons)
-- are never touched. A loop is sent to other players as its outline rather than as a list
-- of quests, so it can hold any number of them.
local _, ns = ...
local T = ns.Theme

local M = {}
ns.map = M

local WIDTH, HEIGHT = 576, 384
local MAX_POINTS = 30 -- corners in a loop; keeps it within one message
local DIGITS = "0123456789abcdefghijklmnopqrstuvwxyz"

---------------------------------------------------------------- places
-- A place is four base-36 digits, two each for x and y, from 0 to 1000 across the map.
local function Encode(x, y)
	local out = ""
	for _, v in ipairs({ x, y }) do
		v = math.max(0, math.min(1000, math.floor(v + 0.5)))
		local high, low = math.floor(v / 36) + 1, v % 36 + 1
		out = out .. DIGITS:sub(high, high) .. DIGITS:sub(low, low)
	end
	return out
end

local function Decode(text)
	local out = {}
	for x, y in text:gmatch("(%w%w)(%w%w)") do
		table.insert(out, { tonumber(x, 36), tonumber(y, 36) })
	end
	return out
end

local raw       -- [questID] = its line from QuestMap.lua
local everyId   -- all quest IDs in it
local perMap    -- [mapID] = list of quest IDs
-- [questID] = { [mapID] = { s = starts, o = all objectives, groups = { [n] = objective n },
-- e = hand-ins } }
local spots = {}
local gear, lost = {}, {} -- [questID] = gear rewards; number of objectives with no known spot

local function Load()
	if raw then return end
	raw, perMap, everyId = {}, {}, {}
	for _, block in ipairs(ns.questMap) do
		for id, line in block:gmatch("(%d+)|([^\n]+)") do
			id = tonumber(id)
			raw[id] = line
			table.insert(everyId, id)
			for map in line:gmatch("(%d+),%w*,[%w.]*,") do
				map = tonumber(map)
				perMap[map] = perMap[map] or {}
				table.insert(perMap[map], id)
			end
		end
	end
	ns.questMap = nil
end

function M.AllQuests()
	Load()
	return everyId
end

-- Everything known about where a quest takes place: spots by map, gear rewards, and how many
-- of its objectives are in an unknown place.
function M.Places(id)
	Load()
	if not raw[id] then return end
	if not spots[id] then
		local places, items, missing = raw[id]:match("^([^|]*)|([^|]*)|([^|]*)$")
		spots[id], gear[id], lost[id] = {}, items, tonumber(missing) or 0
		for m, starts, goals, ends in places:gmatch("(%d+),(%w*),([%w.]*),(%w*)") do
			local at = { s = Decode(starts), o = {}, groups = {}, e = Decode(ends) }
			for group in goals:gmatch("%w+") do
				local list = Decode(group:sub(2))
				at.groups[tonumber(group:sub(1, 1), 36)] = list
				for _, p in ipairs(list) do table.insert(at.o, p) end
			end
			spots[id][tonumber(m)] = at
		end
	end
	return spots[id], gear[id], lost[id]
end

local function Spots(id, map)
	local places = M.Places(id)
	return places and places[map]
end

---------------------------------------------------------------- loops
-- A loop is written "mode.map.points", where mode says what has to be inside it:
-- s = the quest's start, o = an objective, b = either.
local loop = {}
local function Read(value)
	if loop.value ~= value then
		local mode, map, points = value:match("^([sob])%.(%d+)%.(%w*)$")
		loop = { value = value, mode = mode, map = tonumber(map), points = Decode(points or "") }
	end
	return loop
end

local function Inside(points, x, y)
	local inside, j = false, #points
	for i = 1, #points do
		local a, b = points[i], points[j]
		if (a[2] > y) ~= (b[2] > y) and x < (b[1] - a[1]) * (y - a[2]) / (b[2] - a[2]) + a[1] then
			inside = not inside
		end
		j = i
	end
	return inside
end

-- Is this quest inside the loop? Any of its starts will do, but monsters can be spread over
-- half a zone, so a third of its objective spots have to be inside.
function ns.InLoop(value, id)
	local l = Read(value)
	local at = l.map and id and Spots(id, l.map)
	if not at then return false end
	for _, kind in ipairs(l.mode == "b" and { "s", "o" } or { l.mode }) do
		local inside = 0
		for _, p in ipairs(at[kind]) do
			if Inside(l.points, p[1], p[2]) then inside = inside + 1 end
		end
		if inside > 0 and (kind == "s" or inside * 3 >= #at[kind]) then return true end
	end
	return false
end

local function MapName(map)
	local info = map and C_Map.GetMapInfo(map)
	return info and info.name or "Map"
end
function ns.LoopName(value) return MapName(Read(value).map) end

-- Drop the corners that matter least until few enough are left. An open line keeps its ends.
local function Simplify(points, open)
	while #points > 3 do
		local least, at
		for i = open and 2 or 1, open and #points - 1 or #points do
			local a, b, c = points[(i - 2) % #points + 1], points[i], points[i % #points + 1]
			local area = math.abs((b[1] - a[1]) * (c[2] - a[2]) - (c[1] - a[1]) * (b[2] - a[2]))
			if not least or area < least then least, at = area, i end
		end
		if #points <= MAX_POINTS and least > 20 then break end
		table.remove(points, at)
	end
	return points
end

---------------------------------------------------------------- page
local win
local RT = ns.route
local tool = "loop"      -- or "route"
local mode, map, value = "b", nil, nil
local best = {}          -- the quests a route request would ask for
local drawing            -- points while the button is held
local dots = {}          -- what is on the map now: { x, y, ids = {}, state, start }
local hoverQuest

local MODES = { { "b", "Start or happen here" }, { "s", "Start here" }, { "o", "Happen here" } }
local COLOR = {
	open = { 1, 0.84, 0.30 }, have = { 0.37, 0.89, 0.82 }, locked = { 0.85, 0.50, 0.32 },
}
local FOCUS = { { "xp", "Most XP" }, { "money", "Most gold" }, { "gear", "Gear upgrades" } }
local REACH = { { 100, "100 yards" }, { 200, "200 yards" }, { 400, "400 yards" }, { 800, "800 yards" } }
local RANK = { open = 3, have = 2, locked = 1 }

local function Kind(state)
	return (state == "ready" or state == "maybe") and "open" or state == "have" and "have" or "locked"
end

-- Put the zone's artwork on the canvas: the base picture, then the parts I've explored.
local function DrawArt()
	local art = win.art
	for _, t in ipairs(art.tiles) do t:Hide() end
	local used = 0
	local function Tile(file, x, y, w, h, right, bottom, level)
		used = used + 1
		local t = art.tiles[used]
		if not t then
			t = art:CreateTexture(nil, "BACKGROUND")
			art.tiles[used] = t
		end
		t:SetDrawLayer("BACKGROUND", level)
		t:ClearAllPoints()
		t:SetPoint("TOPLEFT", x, -y)
		t:SetSize(w, h)
		t:SetTexture(file)
		t:SetTexCoord(0, right, 0, bottom)
		t:Show()
	end
	local layers = C_Map.GetMapArtLayers(map)
	local layer = layers and layers[1]
	local files = layer and C_Map.GetMapArtLayerTextures(map, 1)
	win.noArt:SetShown(not files or #files == 0)
	if not files or #files == 0 then return end
	local sx, sy = WIDTH / layer.layerWidth, HEIGHT / layer.layerHeight
	local tw, th = layer.tileWidth, layer.tileHeight
	local across = math.ceil(layer.layerWidth / tw)
	for i, file in ipairs(files) do
		local col, row = (i - 1) % across, math.floor((i - 1) / across)
		-- The last tiles stick out past the map, so show only the part that's on it.
		local w, h = math.min(tw, layer.layerWidth - col * tw), math.min(th, layer.layerHeight - row * th)
		if w > 0 and h > 0 then
			Tile(file, col * tw * sx, row * th * sy, w * sx, h * sy, w / tw, h / th, 0)
		end
	end
	for _, info in ipairs(C_MapExplorationInfo.GetExploredMapTextures(map) or {}) do
		if not info.isShownByMouseOver then
			local cols, rows = math.ceil(info.textureWidth / tw), math.ceil(info.textureHeight / th)
			for row = 1, rows do
				for col = 1, cols do
					-- The last tile in each direction is only partly filled, in a file whose
					-- size is the next power of two.
					local w = col < cols and tw or (info.textureWidth - 1) % tw + 1
					local h = row < rows and th or (info.textureHeight - 1) % th + 1
					local fw, fh = 16, 16
					while fw < w do fw = fw * 2 end
					while fh < h do fh = fh * 2 end
					local file = info.fileDataIDs[(row - 1) * cols + col]
					if file then
						Tile(file, (info.offsetX + (col - 1) * tw) * sx, (info.offsetY + (row - 1) * th) * sy,
							w * sx, h * sy, w / fw, h / fh, info.isDrawOnTopLayer and 2 or 1)
					end
				end
			end
		end
	end
end

-- Draw lines between points on the map, 0 to 1000 each way. A false point is a gap.
local function DrawLines(ink, points, closed, thickness)
	local n = 0
	for i = 1, #points do
		local a, b = points[i], points[i + 1]
		if b == nil and closed then b = points[1] end
		if a and b then
			n = n + 1
			local line = ink.lines[n]
			if not line then
				line = ink:CreateLine(nil, "OVERLAY")
				line:SetColorTexture(unpack(ink.color))
				ink.lines[n] = line
			end
			line:SetThickness(thickness)
			line:SetStartPoint("TOPLEFT", ink, a[1] * WIDTH / 1000, -a[2] * HEIGHT / 1000)
			line:SetEndPoint("TOPLEFT", ink, b[1] * WIDTH / 1000, -b[2] * HEIGHT / 1000)
			line:Show()
		end
	end
	for i = n + 1, #ink.lines do ink.lines[i]:Hide() end
end

-- The loop or the route, with whatever is being drawn right now.
local function DrawInk()
	local reach = {}
	for _, mark in ipairs(win.marks) do mark:Hide() end
	if tool == "loop" then
		DrawLines(win.ink, drawing or value and Read(value).points or {}, not drawing, 3)
	else
		local line = {}
		for i, p in ipairs(RT.points) do
			local x, y = RT.ToMap(map, p)
			table.insert(line, x and { x, y } or false)
			local mark = win.marks[i == 1 and 1 or 2]
			if x and (i == 1 or i == #RT.points) and x >= 0 and x <= 1000 and y >= 0 and y <= 1000 then
				mark:ClearAllPoints()
				mark:SetPoint("CENTER", win.ink, "TOPLEFT", x * WIDTH / 1000, -y * HEIGHT / 1000)
				mark:Show()
			end
		end
		reach = { unpack(line) }
		for _, p in ipairs(drawing or {}) do table.insert(line, p) end
		DrawLines(win.ink, line, false, 3)
	end
	-- A pale band shows how far from the route a quest may be.
	local across = RT.MapWidth(map)
	DrawLines(win.band, reach, false, across and 2 * RT.width / across * WIDTH or 1)
end

local function DrawDots()
	local layer = win.dots
	for i, d in ipairs(dots) do
		local t = layer.pool[i]
		if not t then
			t = layer:CreateTexture(nil, "ARTWORK")
			t:SetTexture("Interface\\AddOns\\GotQuests\\Art\\Dot")
			layer.pool[i] = t
		end
		local hovered = hoverQuest and d.ids[hoverQuest]
		local size = (d.start and 12 or 6) + (hovered and 5 or 0)
		t:SetSize(size, size)
		t:ClearAllPoints()
		t:SetPoint("CENTER", layer, "TOPLEFT", d.x * WIDTH / 1000, -d.y * HEIGHT / 1000)
		t:SetVertexColor(unpack(hovered and { 1, 1, 1 } or COLOR[d.kind]))
		local bright = hovered or (not hoverQuest and ((tool == "loop" and not value) or d.inside))
		t:SetAlpha(bright and 1 or 0.25)
		t:Show()
	end
	for i = #dots + 1, #layer.pool do layer.pool[i]:Hide() end
end

local function Row(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(192, 20)
	T.RowSkin(b)
	b.level = T.Label(b, "", "small", T.muted)
	b.level:SetPoint("RIGHT", -4, 0)
	b.name = T.Label(b, "", "small")
	b.name:SetPoint("LEFT", 6, 0)
	b.name:SetPoint("RIGHT", b.level, "LEFT", -4, 0)
	b.name:SetJustifyH("LEFT")
	b.name:SetWordWrap(false)
	b:SetScript("OnEnter", function(self)
		hoverQuest = self.id
		DrawDots()
		ns.browser.Tooltip(self, ns.browser.Record(self.id), function() return ns.browser.Record(self.id) end)
	end)
	b:SetScript("OnLeave", function()
		hoverQuest = nil
		DrawDots()
		GameTooltip:SetMinimumWidth(0)
		GameTooltip:Hide()
	end)
	return b
end

-- Add a quest's spots of one kind to the dots. Quests at the same spot share a dot.
local function Mark(at, id, kind, part, spotList, big, isInside)
	for _, p in ipairs(spotList) do
		local key = part .. math.floor(p[1] / 8) .. "," .. math.floor(p[2] / 12)
		local d = at[key]
		if not d then
			d = { x = p[1], y = p[2], ids = {}, kind = kind, start = big, part = part }
			at[key] = d
			table.insert(dots, d)
		end
		d.ids[id] = true
		if isInside and not d.inside then
			d.inside = tool == "route" and RT.Near(map, p[1], p[2])
				or tool == "loop" and Inside(Read(value).points, p[1], p[2])
		end
		if RANK[kind] > RANK[d.kind] then d.kind = kind end
	end
end

-- Loop: quests on this map, or inside the loop when there is one.
local function ListLoop()
	local list, at, open = {}, {}, 0
	for _, id in ipairs(perMap[map] or {}) do
		local r = ns.browser.Record(id)
		local where = Spots(id, map)
		if r and r.mine and r.share and not C_QuestLog.IsQuestFlaggedCompleted(id)
			and (mode ~= "b" and #where[mode] > 0 or mode == "b" and #where.s + #where.o > 0) then
			local q = ns.Preview(r)
			local kind = Kind(q.state)
			local inside = value and ns.InLoop(value, id)
			if ns.PassesFilter(q) then
				if inside or not value then
					q.kind, q.text = kind, tostring(q.level or "")
					table.insert(list, q)
					if kind == "open" then open = open + 1 end
				end
				if mode ~= "o" then Mark(at, id, kind, "s", where.s, true, inside) end
				-- Objectives of quests I can't take yet would only clutter the map.
				if mode ~= "s" and kind ~= "locked" then Mark(at, id, kind, "o", where.o, false, inside) end
			end
		end
	end
	table.sort(list, function(a, b)
		if a.kind ~= b.kind then return RANK[a.kind] > RANK[b.kind] end
		if a.level ~= b.level then return a.level < b.level end
		return a.id < b.id
	end)
	win.count:SetText(("%s: %d"):format(value and "In your loop" or "On this map", #list))
	return list, open, not value and "Hold the left mouse button and draw a loop around an area."
		or #list == 0 and "No quests in there. Draw another loop."
		or ("%d you can request. Draw again to change the area."):format(open)
end

-- Route: the best quests along the way, wherever they are.
local function ListRoute()
	local list, broken = RT.Find()
	local at, total, chosen = {}, 0, {}
	best, total = RT.Best(list)
	for _, id in ipairs(best) do chosen[id] = true end
	for _, q in ipairs(list) do
		q.kind = Kind(q.state)
		q.text = RT.ValueText(q.value)
		q.faded = q.kind == "open" and not chosen[q.id] -- more than fit in one request
		local where = Spots(q.id, map)
		if where and not q.faded then
			Mark(at, q.id, q.kind, "e", where.e, true, true)
			Mark(at, q.id, q.kind, "o", where.o, false, true)
		end
	end
	win.count:SetText(("Along the way: %d"):format(#list))
	local text
	if #RT.points == 0 then
		text = "Click where you start, or press Start from me."
	elseif #RT.points == 1 then
		text = "Now click where you're going. You can switch maps first."
	elseif #list == 0 then
		text = broken and "Nothing found. The sea crossing itself doesn't count."
			or RT.focus == "gear" and "No upgrades for you on this route. Try a wider reach."
			or "No quests on this route. Try a wider reach."
	elseif #best == 0 then
		text = ns.FreeQuestSlots() == 0 and "Your quest log is full." or "You already have every quest on this route."
	elseif RT.focus == "xp" then
		text = ("Best %d: %s XP in total."):format(#best, BreakUpLargeNumbers(total))
	elseif RT.focus == "money" then
		text = ("Best %d: %s in total."):format(#best, ns.CoinText(total))
	else
		text = ("Best %d quests with an upgrade for you."):format(#best)
	end
	return list, #best, text
end

function M.Refresh()
	if not win or not win:IsShown() then return end
	win.area:Update()
	win.mode:Update()
	win.reach:Update()
	win.loop:SetActive(tool == "loop")
	win.route:SetActive(tool == "route")
	win.question:SetText(tool == "loop" and "Quests that" or "Best for")
	win.options:SetShown(tool == "route")
	win.handIn:SetChecked(RT.handIn)
	local list, open, text = {}, 0, "Loading quests..."
	dots, best = {}, {}
	if ns.browser.state == "ready" then
		if tool == "loop" then list, open, text = ListLoop() else list, open, text = ListRoute() end
	end
	-- Big dots go on top of small ones, and quests I can ask for on top of those I can't.
	table.sort(dots, function(a, b)
		if a.start ~= b.start then return b.start end
		if a.kind ~= b.kind then return RANK[a.kind] < RANK[b.kind] end
		if a.x ~= b.x then return a.x < b.x end
		return a.y < b.y
	end)
	DrawDots()
	DrawInk()

	for i, q in ipairs(list) do
		local row = win.list.rows[i]
		if not row then
			row = Row(win.list.child)
			row:SetPoint("TOPLEFT", 0, -(i - 1) * 20)
			win.list.rows[i] = row
		end
		row.id = q.id
		row.name:SetText(ns.QuestTitle(q.id))
		row.name:SetTextColor(unpack(q.faded and T.muted or COLOR[q.kind]))
		row.level:SetText(q.text)
		row:Show()
	end
	for i = #list + 1, #win.list.rows do win.list.rows[i]:Hide() end
	win.list.child:SetHeight(math.max(1, #list * 20))

	local drawn = tool == "loop" and value ~= nil or tool == "route" and #RT.points > 0
	win.status:SetText(drawing and tool == "loop" and "Keep going, then let go to close the loop." or text)
	win.ask:SetText(tool == "route" and open > 0 and ("Request best %d"):format(open)
		or drawn and open > 0 and ("Request all (%d)"):format(open)
		or tool == "route" and "Request best" or "Request all")
	win.ask:SetUsable(drawn and open > 0)
	win.pick:SetUsable(drawn and open > 0)
	win.clear:SetUsable(drawn)
	win.undo:SetUsable(#RT.points > 0)
end

-- What the request buttons ask for.
local function Target()
	if tool == "loop" then return { kind = "P", value = value } end
	return { kind = "L", value = table.concat(best, ","), label = "Your route" }
end

local function SetMap(id)
	map, value, drawing = id, nil, nil
	win.list:SetVerticalScroll(0)
	DrawArt()
	M.Refresh()
end

M.Set = SetMap

-- Cursor position on the map, from 0 to 1000 each way.
local function Cursor()
	local scale = win.canvas:GetEffectiveScale()
	local x, y = GetCursorPosition()
	x = (x / scale - win.canvas:GetLeft()) / WIDTH * 1000
	y = (win.canvas:GetTop() - y / scale) / HEIGHT * 1000
	return x, y
end

local function Clamp(v) return math.max(0, math.min(1000, v)) end

-- A click adds a stop to the route; a drag adds the whole line that was drawn.
local function FinishRoute(points, small)
	if small then
		points = { points[1] }
	else
		points = Simplify(points, true)
	end
	for _, p in ipairs(points) do
		if not RT.Add(map, p[1], p[2]) then
			ns.Print("The game doesn't say where this map is in the world, so it can't be part of a route.")
			break
		end
	end
	M.Refresh()
end

local undo = {} -- route length before each addition

local function Finish()
	if not drawing then return end
	local points = drawing
	drawing = nil
	local minX, maxX, minY, maxY = 1000, 0, 1000, 0
	for _, p in ipairs(points) do
		minX, maxX = math.min(minX, p[1]), math.max(maxX, p[1])
		minY, maxY = math.min(minY, p[2]), math.max(maxY, p[2])
	end
	local small = maxX - minX < 15 and maxY - minY < 15
	win.list:SetVerticalScroll(0)
	if tool == "route" then
		table.insert(undo, #RT.points)
		return FinishRoute(points, small or #points < 2)
	end
	-- A click or a tiny scribble just clears the loop.
	if #points < 3 or small then
		value = nil
	else
		local text = ""
		for _, p in ipairs(Simplify(points)) do text = text .. Encode(p[1], p[2]) end
		value = mode .. "." .. map .. "." .. text
	end
	M.Refresh()
end

-- Names of the quests under the cursor.
local function Hover()
	local spot, distance
	if win.canvas:IsMouseOver() then
		local x, y = Cursor()
		for _, d in ipairs(dots) do
			local dx, dy = (d.x - x) * WIDTH / 1000, (d.y - y) * HEIGHT / 1000
			local far = dx * dx + dy * dy
			if far < 64 and (not distance or far < distance) then spot, distance = d, far end
		end
	end
	if spot == win.over then return end
	win.over = spot
	if not spot then
		if GameTooltip:IsOwned(win.canvas) then GameTooltip:Hide() end
		return
	end
	GameTooltip:SetOwner(win.canvas, "ANCHOR_CURSOR_RIGHT")
	GameTooltip:SetText(spot.part == "s" and "Quests start here" or spot.part == "e" and "Hand in here" or "Quest objective")
	local ids = {}
	for id in pairs(spot.ids) do table.insert(ids, id) end
	table.sort(ids)
	for i, id in ipairs(ids) do
		if i > 8 then
			GameTooltip:AddLine(("and %d more"):format(#ids - 8), 0.62, 0.72, 0.78)
			break
		end
		GameTooltip:AddLine(ns.QuestTitle(id), unpack(T.gold))
	end
	GameTooltip:Show()
end

local function Track()
	if not drawing then return Hover() end
	-- Letting go outside the game window doesn't always reach us.
	if not IsMouseButtonDown("LeftButton") then return Finish() end
	local x, y = Cursor()
	x, y = Clamp(x), Clamp(y)
	local last = drawing[#drawing]
	local dx, dy = (x - last[1]) * WIDTH / 1000, (y - last[2]) * HEIGHT / 1000
	if dx * dx + dy * dy >= 16 and #drawing < 400 then
		table.insert(drawing, { x, y })
		DrawInk()
	end
end

local function Areas()
	Load()
	if not M.areas then
		M.areas = {}
		for id in pairs(perMap) do
			local info = C_Map.GetMapInfo(id)
			if info and info.name and info.name ~= "" then table.insert(M.areas, { id, info.name }) end
		end
		table.sort(M.areas, function(a, b)
			if a[2] ~= b[2] then return a[2] < b[2] end
			return a[1] < b[1]
		end)
	end
	return M.areas
end

local function Build()
	win = T.Window("GotQuestsMapFrame", "Quest Map", 824, 568, "HIGH")
	win:SetPoint("CENTER")
	T.AddPage(win)
	ns.AddFeedbackButton(win)
	local body = win.body
	T.BackButton(win)
	local function Tool(key, label, x, width)
		local b = T.Button(body, label, width, 24)
		b:SetPoint("TOPLEFT", x, -34)
		b:SetScript("OnClick", function()
			tool, drawing = key, nil
			win.list:SetVerticalScroll(0)
			M.Refresh()
		end)
		return b
	end
	win.loop, win.route = Tool("loop", "Loop", 104, 50), Tool("route", "Route", 156, 54)
	win.area = T.Dropdown(body, 158, Areas, function() return map end, SetMap)
	win.area:SetPoint("TOPLEFT", 220, -34)
	win.question = T.Label(body, "", "small", T.muted)
	win.question:SetPoint("TOPRIGHT", body, "TOPLEFT", 444, -40)
	-- What a loop counts, or what a route is best for
	win.mode = T.Dropdown(body, 140, function() return tool == "loop" and MODES or FOCUS end,
		function() return tool == "loop" and mode or RT.focus end, function(key)
			if tool == "route" then
				RT.focus = key
			else
				mode = key
				if value then value = mode .. value:sub(2) end
			end
			M.Refresh()
		end)
	win.mode:SetPoint("TOPLEFT", 450, -34)

	local canvas = CreateFrame("Frame", nil, body)
	canvas:SetPoint("TOPLEFT", 14, -64)
	canvas:SetSize(WIDTH, HEIGHT)
	canvas:SetClipsChildren(true)
	canvas:EnableMouse(true)
	win.canvas = canvas
	local back = canvas:CreateTexture(nil, "BACKGROUND")
	back:SetAllPoints()
	back:SetColorTexture(0.01, 0.03, 0.06, 1)
	local function Layer(level)
		local f = CreateFrame("Frame", nil, canvas)
		f:SetAllPoints()
		f:SetFrameLevel(canvas:GetFrameLevel() + level)
		return f
	end
	win.art, win.band, win.dots, win.ink = Layer(1), Layer(2), Layer(3), Layer(4)
	win.art.tiles, win.dots.pool, win.ink.lines, win.band.lines = {}, {}, {}, {}
	win.ink.color, win.band.color = { 1, 0.92, 0.45, 0.95 }, { 0.37, 0.89, 0.82, 0.16 }
	win.marks = {}
	for i, letter in ipairs({ "A", "B" }) do
		local mark = CreateFrame("Frame", nil, win.ink)
		mark:SetSize(20, 20)
		local dot = mark:CreateTexture(nil, "ARTWORK")
		dot:SetAllPoints()
		dot:SetTexture("Interface\\AddOns\\GotQuests\\Art\\Dot")
		dot:SetVertexColor(1, 1, 1)
		local text = T.Label(mark, letter, "small", T.dark)
		text:SetPoint("CENTER", 0, 0)
		text:SetShadowColor(0, 0, 0, 0)
		win.marks[i] = mark
	end
	win.noArt = T.Label(win.art, "The game has no picture of this map.", "normal", T.muted)
	win.noArt:SetPoint("CENTER")
	canvas:SetScript("OnMouseDown", function(_, button)
		if button ~= "LeftButton" then return end
		local x, y = Cursor()
		if tool == "loop" then value = nil end
		drawing = { { Clamp(x), Clamp(y) } }
		GameTooltip:Hide()
		win.over = nil
		M.Refresh()
	end)
	canvas:SetScript("OnMouseUp", ns.Guarded(Finish))
	canvas:SetScript("OnUpdate", ns.Guarded(Track))
	win:SetScript("OnHide", function() drawing, hoverQuest, win.over = nil, nil, nil end)

	win.count = T.Label(body, "", "small", T.gold)
	win.count:SetPoint("TOPLEFT", 602, -40)
	T.Panel(body, 598, -64, 212, HEIGHT)
	win.list = T.Scroll(body, 192, HEIGHT - 8)
	win.list:SetPoint("TOPLEFT", 602, -68)

	win.status = T.Label(body, "", "small")
	win.status:SetPoint("TOPLEFT", 16, -464)
	win.clear = T.Button(body, "Clear", 70, 26)
	win.clear:SetPoint("TOPLEFT", 402, -457)
	win.clear:SetScript("OnClick", function()
		if tool == "loop" then
			value = nil
		else
			RT.Clear()
			undo = {}
		end
		M.Refresh()
	end)
	win.pick = T.Button(body, "Pick from list", 112, 26)
	win.pick:SetPoint("TOPLEFT", 478, -457)
	win.pick:SetScript("OnClick", function() ns.ShowTarget(Target()) end)
	win.ask = T.Button(body, "Request all", 212, 26, true)
	win.ask:SetPoint("TOPLEFT", 598, -457)
	win.ask:SetScript("OnClick", function() ns.Request(Target()) end)

	-- Route settings, below the map
	local options = CreateFrame("Frame", nil, body)
	options:SetPoint("TOPLEFT", 0, -488)
	options:SetSize(700, 26)
	win.options = options
	local me = T.Button(options, "Start from me", 100, 22)
	me:SetPoint("TOPLEFT", 14, 0)
	me:SetScript("OnClick", function()
		local here = ns.MyMap()
		local at = C_Map.GetPlayerMapPosition(here, "player")
		if not at or not perMap[here] then return ns.Print("The game doesn't say where you are right now.") end
		RT.Clear()
		undo = { 0 }
		RT.Add(here, at.x * 1000, at.y * 1000)
		SetMap(here)
	end)
	win.me = me
	win.undo = T.Button(options, "Undo", 60, 22)
	win.undo:SetPoint("TOPLEFT", 120, 0)
	win.undo:SetScript("OnClick", function()
		local keep = table.remove(undo) or 0
		while #RT.points > keep do table.remove(RT.points) end
		M.Refresh()
	end)
	T.Label(options, "Within", "small", T.muted):SetPoint("TOPLEFT", 194, -5)
	win.reach = T.Dropdown(options, 96, function() return REACH end, function() return RT.width end, function(yards)
		RT.width = yards
		M.Refresh()
	end)
	win.reach:SetPoint("TOPLEFT", 232, 0)
	win.handIn = T.Check(options, "Hand in along the way", RT.handIn, function(on)
		RT.handIn = on
		M.Refresh()
	end, "Only quests you can also hand in on this route, after doing them. Turn this off to include quests you'd hand in somewhere else later.")
	win.handIn:SetPoint("TOPLEFT", 342, -2)
end

function ns.ShowMap()
	if not ns.db then return end
	ns.browser.Load()
	Load()
	if not win then Build() end
	T.Swap(win)
	local here = ns.MyMap()
	if not map then
		if not perMap[here] then here = Areas()[1] and Areas()[1][1] end
		SetMap(here)
	else
		DrawArt() -- there may be newly explored parts
		M.Refresh()
	end
end

for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "PLAYER_LEVEL_UP" }) do
	ns.On(event, function() M.Refresh() end)
end
