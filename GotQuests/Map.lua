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
local MAX_ZOOM, MAX_ZOOM_CONTINENT = 6, 12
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

-- The continent a zone is on. Continents have no quests of their own here, but a route can
-- be drawn on one to cross several zones.
local function Continent(zone)
	for _ = 1, 8 do
		local info = C_Map.GetMapInfo(zone)
		if not info then return end
		if info.mapType == 2 then return ns.route.ToWorld(zone, 0, 0) and zone or nil end
		zone = info.parentMapID or 0
		if zone == 0 then return end
	end
end

local function IsContinent(id)
	Load()
	return id ~= nil and perMap[id] == nil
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
local function Simplify(points, open, tolerance)
	while #points > 3 do
		local least, at
		for i = open and 2 or 1, open and #points - 1 or #points do
			local a, b, c = points[(i - 2) % #points + 1], points[i], points[i % #points + 1]
			local area = math.abs((b[1] - a[1]) * (c[2] - a[2]) - (c[1] - a[1]) * (b[2] - a[2]))
			if not least or area < least then least, at = area, i end
		end
		if #points <= MAX_POINTS and least > tolerance then break end
		table.remove(points, at)
	end
	return points
end

---------------------------------------------------------------- page
local win
local RT = ns.route
local tool = "loop"      -- or "route"
local mode, map, value = "b", nil, nil
local zoom, left, top = 1, 0, 0 -- how far in, and which part is showing (in pixels)
local lastZone           -- the zone to go back to from a continent
local panning            -- cursor and position when the right button went down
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

-- Pixels for a place on the map, 0 to 1000 each way, at the current zoom.
local function X(v) return v * WIDTH * zoom / 1000 end
local function Y(v) return v * HEIGHT * zoom / 1000 end

-- Spots of another zone as seen on the map that is showing. Those outside it are left out.
local function OnThisMap(from, list)
	if from == map then return list end
	local out = {}
	for _, p in ipairs(list) do
		local c, wx, wy = RT.ToWorld(from, p[1], p[2])
		if c then
			local x, y = RT.ToMap(map, { c = c, x = wx, y = wy })
			if x and x >= 0 and x <= 1000 and y >= 0 and y <= 1000 then table.insert(out, { x, y }) end
		end
	end
	return out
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
	local sx, sy = WIDTH * zoom / layer.layerWidth, HEIGHT * zoom / layer.layerHeight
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
			line:SetStartPoint("TOPLEFT", ink, X(a[1]), -Y(a[2]))
			line:SetEndPoint("TOPLEFT", ink, X(b[1]), -Y(b[2]))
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
				mark:SetPoint("CENTER", win.ink, "TOPLEFT", X(x), -Y(y))
				mark:Show()
			end
		end
		reach = { unpack(line) }
		for _, p in ipairs(drawing or {}) do table.insert(line, p) end
		DrawLines(win.ink, line, false, 3)
	end
	-- A pale band shows how far from the route a quest may be.
	local across = RT.MapWidth(map)
	DrawLines(win.band, reach, false, across and 2 * RT.width / across * WIDTH * zoom or 1)
end

---------------------------------------------------------------- names and landmarks
local icons = {} -- landmarks on the map now: { x, y, mark }

local function DrawLabels()
	local layer = win.names
	local nIcons, nNames, taken, used = 0, 0, {}, {}
	icons = {}
	local function Icon(mark, x, y)
		nIcons = nIcons + 1
		local t = layer.icons[nIcons]
		if not t then
			t = layer:CreateTexture(nil, "ARTWORK")
			layer.icons[nIcons] = t
		end
		t:SetTexture("Interface\\AddOns\\GotQuests\\Art\\" .. mark.icon)
		t:SetSize(16, 16)
		t:ClearAllPoints()
		t:SetPoint("CENTER", layer, "TOPLEFT", X(x), -Y(y))
		t:Show()
		table.insert(icons, { x = x, y = y, mark = mark })
	end
	-- Write a name unless it would run into one that's already there.
	local function Name(text, x, y, below, color)
		if not text or used[text] then return end
		local f = layer.names[nNames + 1]
		if not f then
			f = T.Label(layer, "", "small")
			f:SetShadowColor(0, 0, 0, 1)
			layer.names[nNames + 1] = f
		end
		f:SetText(text)
		local w, px, py = f:GetStringWidth() / 2 + 3, X(x), Y(y) + below
		for _, r in ipairs(taken) do
			if math.abs(px - r[1]) < w + r[3] and math.abs(py - r[2]) < 12 then return f:Hide() end
		end
		nNames = nNames + 1
		used[text] = true
		table.insert(taken, { px, py, w })
		f:SetTextColor(unpack(color))
		f:ClearAllPoints()
		f:SetPoint("CENTER", layer, "TOPLEFT", px, -py)
		f:Show()
	end
	if ns.db.mapLabels then
		local big = IsContinent(map)
		if big then
			for _, area in ipairs(M.areas or {}) do
				local spot = Continent(area[1]) == map and OnThisMap(area[1], { { 500, 500 } })[1]
				if spot then Name(area[2], spot[1], spot[2], 0, T.gold) end
			end
		end
		local towns = {}
		for _, mark in ipairs(ns.labels.Landmarks()) do
			-- Inns would crowd a continent.
			local spot = (mark.kind ~= "I" or not big) and OnThisMap(mark.map, { { mark.x, mark.y } })[1]
			if spot then
				Icon(mark, spot[1], spot[2])
				if mark.kind == "D" then
					Name(mark.name, spot[1], spot[2], 13, { 0.87, 0.74, 1 })
				elseif mark.name then
					table.insert(towns, { mark.name, spot })
				end
			end
		end
		for _, town in ipairs(towns) do Name(town[1], town[2][1], town[2][2], 13, T.text) end
		if not big then
			local at = map
			for _, p in ipairs(ns.labels.Places(map, function() if map == at then DrawLabels() end end)) do
				Name(p.name, p.x, p.y, 0, T.text)
			end
		end
	end
	for i = nIcons + 1, #layer.icons do layer.icons[i]:Hide() end
	for i = nNames + 1, #layer.names do layer.names[i]:Hide() end
	win.labels:SetActive(ns.db.mapLabels)
end

local function DrawDots()
	local layer = win.dots
	-- Dots grow a little with the zoom. Zones are small on a continent, so there they stay small.
	local grow = IsContinent(map) and 0.6 + zoom * 0.04 or 1 + (zoom - 1) * 0.12
	for i, d in ipairs(dots) do
		local t = layer.pool[i]
		if not t then
			t = layer:CreateTexture(nil, "ARTWORK")
			t:SetTexture("Interface\\AddOns\\GotQuests\\Art\\Dot")
			layer.pool[i] = t
		end
		local hovered = hoverQuest and d.ids[hoverQuest]
		local size = (d.start and 12 or 6) * grow + (hovered and 5 or 0)
		t:SetSize(size, size)
		t:ClearAllPoints()
		t:SetPoint("CENTER", layer, "TOPLEFT", X(d.x), -Y(d.y))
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
		local key = part .. math.floor(p[1] * zoom / 8) .. "," .. math.floor(p[2] * zoom / 12)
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
		if not q.faded then
			for from, where in pairs((M.Places(q.id))) do
				Mark(at, q.id, q.kind, "e", OnThisMap(from, where.e), true, true)
				Mark(at, q.id, q.kind, "o", OnThisMap(from, where.o), false, true)
			end
		end
	end
	win.count:SetText(("Along the way: %d"):format(#list))
	local text
	if #RT.points == 0 then
		text = "Click where you start, or press Start from me."
	elseif #RT.points == 1 then
		text = IsContinent(map) and "Now click where you're going."
			or "Now click where you're going. Another zone? Use Continent."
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
	win.travel:SetShown(tool == "route" and (IsContinent(map) and lastZone or Continent(map)) ~= nil)
	win.travel:SetText(IsContinent(map) and "Back to zone" or "Continent")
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
	win.follow:SetText(ns.follow.Active() and "Stop" or "Follow")
	win.follow:SetUsable(ns.follow.Active() or #RT.points > 1)
end

-- What the request buttons ask for.
local function Target()
	if tool == "loop" then return { kind = "P", value = value } end
	return { kind = "L", value = table.concat(best, ","), label = "Your route" }
end

---------------------------------------------------------------- zooming and moving
local function Place()
	left = math.max(0, math.min(WIDTH * (zoom - 1), left))
	top = math.max(0, math.min(HEIGHT * (zoom - 1), top))
	win.board:ClearAllPoints()
	win.board:SetPoint("TOPLEFT", win.canvas, "TOPLEFT", -left, top)
end

-- Zoom to a level, keeping the spot at pixel (x, y) of the view where it is.
local settle = 0
local function Zoom(to, x, y)
	to = math.max(1, math.min(IsContinent(map) and MAX_ZOOM_CONTINENT or MAX_ZOOM, to))
	if to < 1.05 then to = 1 end
	if to == zoom then return end
	left, top = (left + x) * to / zoom - x, (top + y) * to / zoom - y
	zoom = to
	win.board:SetSize(WIDTH * zoom, HEIGHT * zoom)
	Place()
	DrawArt()
	DrawLabels()
	DrawDots()
	DrawInk()
	win.zoomOut:SetUsable(zoom > 1)
	win.zoomIn:SetUsable(zoom < (IsContinent(map) and MAX_ZOOM_CONTINENT or MAX_ZOOM))
	win.fit:SetUsable(zoom > 1)
	-- Dots that shared a spot can come apart now. Wait until the wheel stops for that.
	settle = settle + 1
	local mark = settle
	ns.Timer.After(0.2, function() if mark == settle and not drawing then M.Refresh() end end)
end

local function SetMap(id)
	if id ~= map then
		zoom, left, top = 1, 0, 0
		win.board:SetSize(WIDTH, HEIGHT)
		Place()
		win.zoomOut:SetUsable(false)
		win.zoomIn:SetUsable(true)
		win.fit:SetUsable(false)
	end
	map, value, drawing = id, nil, nil
	win.where:SetText("")
	if not IsContinent(id) then lastZone = id end
	win.list:SetVerticalScroll(0)
	DrawArt()
	DrawLabels()
	M.Refresh()
end

-- Swap between a zone and its continent, which opens zoomed in on that zone.
local function Travel()
	if IsContinent(map) then return SetMap(lastZone) end
	local zone, to = map, Continent(map)
	if not to then return end
	SetMap(to)
	local c, x1, y1 = RT.ToWorld(zone, 0, 0)
	local _, x2, y2 = RT.ToWorld(zone, 1000, 1000)
	if not c then return end
	x1, y1 = RT.ToMap(to, { c = c, x = x1, y = y1 })
	x2, y2 = RT.ToMap(to, { c = c, x = x2, y = y2 })
	if not x1 or not x2 then return end
	Zoom(1000 / (3 * math.max(x2 - x1, y2 - y1)), 0, 0) -- room for a zone on every side
	left, top = X((x1 + x2) / 2) - WIDTH / 2, Y((y1 + y2) / 2) - HEIGHT / 2
	Place()
end

M.Set = SetMap

-- Cursor position in the view, in pixels from its top left corner.
local function Pixel()
	local scale = win.canvas:GetEffectiveScale()
	local x, y = GetCursorPosition()
	return x / scale - win.canvas:GetLeft(), win.canvas:GetTop() - y / scale
end

-- Cursor position on the map, from 0 to 1000 each way.
local function Cursor()
	local x, y = Pixel()
	return (x + left) / (WIDTH * zoom) * 1000, (y + top) / (HEIGHT * zoom) * 1000
end

local function Clamp(v) return math.max(0, math.min(1000, v)) end

-- A click adds a stop to the route; a drag adds the whole line that was drawn.
local function FinishRoute(points, small)
	if small then
		points = { points[1] }
	else
		points = Simplify(points, true, 20 / (zoom * zoom))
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
	local small = maxX - minX < 15 / zoom and maxY - minY < 15 / zoom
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
		for _, p in ipairs(Simplify(points, false, 20 / (zoom * zoom))) do text = text .. Encode(p[1], p[2]) end
		value = mode .. "." .. map .. "." .. text
	end
	M.Refresh()
end

-- Names of the quests under the cursor.
local function Hover()
	local spot, distance, place, placeAt
	if win.canvas:IsMouseOver() then
		local x, y = Cursor()
		local under
		if IsContinent(map) then
			local zone = C_Map.GetMapInfoAtPosition(map, x / 1000, y / 1000)
			under = zone and zone.mapID ~= map and zone.name
		else
			under = ns.labels.At(map, x, y)
		end
		win.where:SetText(under or "")
		for _, d in ipairs(dots) do
			local dx, dy = X(d.x - x), Y(d.y - y)
			local far = dx * dx + dy * dy
			if far < 64 and (not distance or far < distance) then spot, distance = d, far end
		end
		for _, i in ipairs(icons) do
			local dx, dy = X(i.x - x), Y(i.y - y)
			local far = dx * dx + dy * dy
			if far < 81 and (not placeAt or far < placeAt) then place, placeAt = i, far end
		end
		spot = spot or place
	end
	if spot == win.over then return end
	win.over = spot
	if not spot then
		if GameTooltip:IsOwned(win.canvas) then GameTooltip:Hide() end
		return
	end
	GameTooltip:SetOwner(win.canvas, "ANCHOR_CURSOR_RIGHT")
	if place then
		local m = place.mark
		GameTooltip:SetText(m.name or m.what)
		if m.name then GameTooltip:AddLine(m.what, 1, 1, 1) end
		if m.detail then GameTooltip:AddLine(m.detail, 0.62, 0.72, 0.78) end
		if spot == place then return GameTooltip:Show() end
		GameTooltip:AddLine(" ")
	end
	local title = (spot.part == "s" and "Quests start here" or spot.part == "e" and "Hand in here" or "Quest objective")
	if place then GameTooltip:AddLine(title, 1, 1, 1) else GameTooltip:SetText(title) end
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

local function Pan()
	if not IsMouseButtonDown("RightButton") then
		panning = nil
		return
	end
	local x, y = Pixel()
	left, top = panning.left + panning.x - x, panning.top + panning.y - y
	Place()
end

local function Track(_, elapsed)
	if panning then return Pan() end
	if not drawing then return Hover() end
	-- Letting go outside the game window doesn't always reach us.
	if not IsMouseButtonDown("LeftButton") then return Finish() end
	-- Drawing past the edge moves the map along.
	local px, py = Pixel()
	local step = 300 * math.min(elapsed or 0, 0.1)
	if zoom > 1 and (px < 0 or px > WIDTH or py < 0 or py > HEIGHT) then
		left = left + (px < 0 and -step or px > WIDTH and step or 0)
		top = top + (py < 0 and -step or py > HEIGHT and step or 0)
		Place()
	end
	px, py = math.max(0, math.min(WIDTH, px)), math.max(0, math.min(HEIGHT, py))
	local x, y = Clamp((px + left) / (WIDTH * zoom) * 1000), Clamp((py + top) / (HEIGHT * zoom) * 1000)
	local last = drawing[#drawing]
	local dx, dy = X(x - last[1]), Y(y - last[2])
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
		-- Routes can use whole continents as well, listed first.
		local seen = {}
		M.areasAndContinents = {}
		for _, area in ipairs(M.areas) do
			local id = Continent(area[1])
			if id and not seen[id] then
				seen[id] = true
				table.insert(M.areasAndContinents, { id, C_Map.GetMapInfo(id).name or "Continent" })
			end
		end
		table.sort(M.areasAndContinents, function(a, b) return a[1] < b[1] end)
		for _, area in ipairs(M.areas) do table.insert(M.areasAndContinents, area) end
	end
	return tool == "route" and M.areasAndContinents or M.areas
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
			-- Loops need a zone.
			if key == "loop" and IsContinent(map) then return SetMap(lastZone or Areas()[1][1]) end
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
	-- The map itself is on a board that can be bigger than the canvas and slides around in it.
	local board = CreateFrame("Frame", nil, canvas)
	board:SetSize(WIDTH, HEIGHT)
	board:SetPoint("TOPLEFT", canvas, "TOPLEFT", 0, 0)
	win.board = board
	local function Layer(level)
		local f = CreateFrame("Frame", nil, board)
		f:SetAllPoints()
		f:SetFrameLevel(canvas:GetFrameLevel() + level)
		return f
	end
	win.art, win.band, win.names, win.dots, win.ink = Layer(1), Layer(2), Layer(3), Layer(4), Layer(5)
	win.names.icons, win.names.names = {}, {}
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
		if button == "RightButton" and not drawing then
			local x, y = Pixel()
			panning = { x = x, y = y, left = left, top = top }
			GameTooltip:Hide()
			win.over = nil
		end
		if button ~= "LeftButton" or panning then return end
		local x, y = Cursor()
		if tool == "loop" then value = nil end
		drawing = { { Clamp(x), Clamp(y) } }
		GameTooltip:Hide()
		win.over = nil
		M.Refresh()
	end)
	canvas:SetScript("OnMouseUp", ns.Guarded(function(_, button)
		if button == "LeftButton" then Finish() elseif button == "RightButton" then panning = nil end
	end))
	canvas:EnableMouseWheel(true)
	canvas:SetScript("OnMouseWheel", ns.Guarded(function(_, delta)
		if panning then return end
		local x, y = Pixel()
		Zoom(zoom * (delta > 0 and 1.25 or 0.8), x, y)
	end))
	-- Zoom buttons in the corner, and a reminder of how to move
	local tools = CreateFrame("Frame", nil, canvas)
	tools:SetAllPoints()
	tools:SetFrameLevel(canvas:GetFrameLevel() + 8)
	local function ZoomButton(label, x, width, action)
		local b = T.Button(tools, label, width, 22)
		b:SetPoint("TOPRIGHT", x, -6)
		b:SetScript("OnClick", action)
		return b
	end
	win.zoomIn = ZoomButton("+", -72, 24, function() Zoom(zoom * 1.5, WIDTH / 2, HEIGHT / 2) end)
	win.zoomOut = ZoomButton("-", -46, 24, function() Zoom(zoom / 1.5, WIDTH / 2, HEIGHT / 2) end)
	win.fit = ZoomButton("Fit", -6, 38, function() Zoom(1, 0, 0) end)
	win.labels = T.Button(tools, "Labels", 54, 22)
	win.labels:SetPoint("TOPRIGHT", -100, -6)
	win.labels:SetScript("OnClick", function()
		ns.db.mapLabels = not ns.db.mapLabels
		DrawLabels()
	end)
	win.travel = T.Button(tools, "Continent", 96, 22)
	win.travel:SetPoint("TOPLEFT", 6, -6)
	win.travel:SetScript("OnClick", Travel)
	win.where = T.Label(tools, "", "normal", T.gold) -- zone under the cursor
	win.where:SetPoint("TOP", 0, -10)
	local hint = T.Label(tools, "Mouse wheel: zoom.  Right-drag: move.", "small")
	hint:SetPoint("BOTTOMLEFT", 8, 6)
	canvas:SetScript("OnUpdate", ns.Guarded(Track))
	win:SetScript("OnHide", function() drawing, panning, hoverQuest, win.over = nil, nil, nil, nil end)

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
	win.ask:SetScript("OnClick", function() ns.Request(Target())
		if tool == "route" and ns.requester.Active() then ns.follow.AfterRequest() end
	end)

	-- Route settings, below the map
	local options = CreateFrame("Frame", nil, body)
	options:SetPoint("TOPLEFT", 0, -488)
	options:SetSize(700, 26)
	win.options = options
	local me = T.Button(options, "Start from me", 100, 22)
	me:SetPoint("TOPLEFT", 14, 0)
	me:SetScript("OnClick", function()
		local here = ns.MyMap()
		if IsContinent(map) and Continent(here) == map then here = map end -- stay on this view
		local at = C_Map.GetPlayerMapPosition(here, "player")
		if not at or not (perMap[here] or here == map) then return ns.Print("The game doesn't say where you are right now.") end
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
	-- A checklist and an arrow for the quests I have on this route
	win.follow = T.Button(options, "Follow", 80, 22, true)
	win.follow:SetPoint("TOPLEFT", 510, 0)
	win.follow:SetScript("OnClick", function()
		if ns.follow.Active() then ns.follow.Stop() else ns.follow.Start() end
		M.Refresh()
	end)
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
		DrawLabels()
		M.Refresh()
	end
end

for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "PLAYER_LEVEL_UP" }) do
	ns.On(event, function() M.Refresh() end)
end
