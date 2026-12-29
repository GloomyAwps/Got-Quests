-- The map page: draw a loop on a zone and get the quests inside it, or a route and get the
-- quests along the way (see Route.lua).
-- Every zone of a continent is laid out on one canvas, so you can zoom and drag from one into
-- the next. The few maps that aren't part of a continent get a canvas of their own.
-- It draws its own copy of the zone map, so the game's world map (and other map addons)
-- are never touched. A loop is sent to other players as its outline rather than as a list
-- of quests, so it can hold any number of them.
local _, ns = ...
local T = ns.Theme

local M = {}
ns.map = M

local WIDTH, HEIGHT = 576, 384
local MAX_ZOOM, MAX_ZOOM_CONTINENT = 6, 60
local CLOSE = 12000 -- yards across: closer than this, quests and place names show
local MAX_POINTS, MAX_POINTS_FINE = 30, 22 -- corners in a loop; keeps it within one message
local DIGITS = "0123456789abcdefghijklmnopqrstuvwxyz"

---------------------------------------------------------------- places
-- A place is four base-36 digits, two each for x and y, from 0 to 1000 across the map.
-- On a continent that is too coarse, so there it is three digits each.
local function Encode(x, y, fine)
	local out = ""
	for _, v in ipairs({ x, y }) do
		v = math.floor(math.max(0, math.min(1000, v)) * (fine and 46 or 1) + 0.5)
		for place = fine and 2 or 1, 0, -1 do
			local digit = math.floor(v / 36 ^ place) % 36 + 1
			out = out .. DIGITS:sub(digit, digit)
		end
	end
	return out
end

-- Many quests share the same spots, so each spot and each list of them is stored only once.
-- Never change what comes out of Decode, except with `fine`.
local known, lists = {}, {}
local function Decode(text, fine)
	if not fine and lists[text] then return lists[text] end
	local out = {}
	for code in text:gmatch(fine and "%w%w%w%w%w%w" or "%w%w%w%w") do
		local p = known[code]
		if not p then
			local half, scale = fine and 3 or 2, fine and 46 or 1
			p = { tonumber(code:sub(1, half), 36) / scale, tonumber(code:sub(half + 1), 36) / scale }
			if not fine then known[code] = p end
		end
		out[#out + 1] = p
	end
	if not fine then lists[text] = out end
	return out
end

local raw       -- [questID] = its line from QuestMap.lua
local everyId   -- all quest IDs in it
local perMap    -- [mapID] = list of quest IDs
-- [questID] = { [mapID] = { s = starts, o = all objectives, groups = { [n] = objective n },
-- e = hand-ins } }
local spots = {}
local gear, lost = {}, {} -- [questID] = gear rewards; number of objectives with no known spot

-- Reading the data takes a moment, so it is done in small steps in the background once the
-- quest list is there. Whoever needs it earlier gets the rest at once.
local loader, loaded, stepEnds
local function Breathe()
	if stepEnds and debugprofilestop() > stepEnds then coroutine.yield() end
end

local function Read()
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
			Breathe()
		end
	end
	ns.questMap, loaded = nil, true
end

local function Resume()
	if not loader then
		raw, perMap, everyId = {}, {}, {}
		loader = coroutine.create(Read)
	end
	local ok, err = coroutine.resume(loader)
	if not ok then error(err, 0) end
end

local function Load()
	if loaded then return end
	stepEnds = nil
	while not loaded do Resume() end
end

-- Do a little of `work` each frame until it says it is done.
local function Spread(work)
	local function Step()
		if not work(debugprofilestop() + 4) then ns.Timer.After(0, Step) end -- milliseconds
	end
	Step()
end

local warming
function M.Warm()
	if warming then return end
	warming = true
	Spread(function(ends)
		if loaded then return true end
		stepEnds = ends
		Resume()
		stepEnds = nil
		return loaded
	end)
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
			local at = { s = Decode(starts), groups = {}, e = Decode(ends) }
			for group in goals:gmatch("%w+") do
				local list = Decode(group:sub(2))
				at.groups[tonumber(group:sub(1, 1), 36)] = list
				if not at.o then
					at.o = list
				else -- several objectives: one list with all of them
					local all = {}
					for _, p in ipairs(at.o) do all[#all + 1] = p end
					for _, p in ipairs(list) do all[#all + 1] = p end
					at.o = all
				end
			end
			at.o = at.o or Decode("")
			spots[id][tonumber(m)] = at
		end
	end
	return spots[id], gear[id], lost[id]
end

local function Spots(id, map)
	local places = M.Places(id)
	return places and places[map]
end

-- The continent a zone is on, if the game can place both in the world.
local parents = {}
local function Continent(zone)
	if parents[zone] == nil then
		parents[zone] = false
		local at = zone
		for _ = 1, 8 do
			local info = C_Map.GetMapInfo(at)
			if not info then break end
			if info.mapType == 2 then
				if ns.route.ToWorld(at, 0, 0) and ns.route.ToWorld(zone, 0, 0) then parents[zone] = at end
				break
			end
			at = info.parentMapID or 0
			if at == 0 then break end
		end
	end
	return parents[zone] or nil
end

-- The mouse is on a Map button: get the spots around me ready before the click.
local prepared = {}
function M.Prepare()
	if not loaded then return end
	local here = Continent(ns.MyMap())
	if not here or prepared[here] then return end
	prepared[here] = true
	local ids, at = {}, 1
	for zone, list in pairs(perMap) do
		if Continent(zone) == here then
			for _, id in ipairs(list) do ids[#ids + 1] = id end
		end
	end
	Spread(function(ends)
		while ids[at] and debugprofilestop() < ends do
			M.Places(ids[at])
			at = at + 1
		end
		return not ids[at]
	end)
end

local function IsContinent(id)
	Load()
	return id ~= nil and perMap[id] == nil
end

-- Spots of one map as seen on another. Those outside it are left out.
local function Onto(map, from, list)
	if from == map then return list end
	local out = {}
	for _, p in ipairs(list) do
		local c, wx, wy = ns.route.ToWorld(from, p[1], p[2])
		if c then
			local x, y = ns.route.ToMap(map, { c = c, x = wx, y = wy })
			if x and x >= 0 and x <= 1000 and y >= 0 and y <= 1000 then table.insert(out, { x, y }) end
		end
	end
	return out
end

-- All spots of a quest on a map; on a continent, those of all its zones together.
local merged = {} -- [continent] = { [questID] = spots }
local function SpotsOn(id, map)
	if not IsContinent(map) then return Spots(id, map) end
	merged[map] = merged[map] or {}
	if not merged[map][id] then
		local all = { s = {}, o = {}, e = {} }
		for from, at in pairs((M.Places(id)) or {}) do
			for kind, list in pairs(all) do
				for _, p in ipairs(Onto(map, from, at[kind])) do table.insert(list, p) end
			end
		end
		merged[map][id] = all
	end
	return merged[map][id]
end

---------------------------------------------------------------- loops
-- A loop is written "mode.map.points", where mode says what has to be inside it:
-- s = the quest's start, o = an objective, b = either.
local loop = {}
local function Read(value)
	if loop.value ~= value then
		local mode, map, points = value:match("^([sob])%.(%d+)%.(%w*)$")
		map = tonumber(map)
		loop = { value = value, mode = mode, map = map, points = Decode(points or "", IsContinent(map)),
			x1 = 1000, y1 = 1000, x2 = 0, y2 = 0 }
		for _, p in ipairs(loop.points) do
			loop.x1, loop.x2 = math.min(loop.x1, p[1]), math.max(loop.x2, p[1])
			loop.y1, loop.y2 = math.min(loop.y1, p[2]), math.max(loop.y2, p[2])
		end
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
	local at = l.map and id and SpotsOn(id, l.map)
	if not at then return false end
	for _, kind in ipairs(l.mode == "b" and { "s", "o" } or { l.mode }) do
		local inside = 0
		for _, p in ipairs(at[kind]) do
			if p[1] >= l.x1 and p[1] <= l.x2 and p[2] >= l.y1 and p[2] <= l.y2
				and Inside(l.points, p[1], p[2]) then
				inside = inside + 1
			end
		end
		if inside > 0 and (kind == "s" or inside * 3 >= #at[kind]) then return true end
	end
	return false
end

local function MapName(map)
	local info = map and C_Map.GetMapInfo(map)
	return info and info.name or "Map"
end
-- What to call a loop: the zone its middle is in.
function ns.LoopName(value)
	local l = Read(value)
	if l.map and IsContinent(l.map) and #l.points > 0 then
		local zone = C_Map.GetMapInfoAtPosition(l.map, (l.x1 + l.x2) / 2000, (l.y1 + l.y2) / 2000)
		if zone and zone.name then return zone.name end
	end
	return MapName(l.map)
end

-- Drop the corners that matter least until few enough are left. An open line keeps its ends.
local function Simplify(points, open, tolerance, most)
	while #points > 3 do
		local least, at
		for i = open and 2 or 1, open and #points - 1 or #points do
			local a, b, c = points[(i - 2) % #points + 1], points[i], points[i % #points + 1]
			local area = math.abs((b[1] - a[1]) * (c[2] - a[2]) - (c[1] - a[1]) * (b[2] - a[2]))
			if not least or area < least then least, at = area, i end
		end
		if #points <= (most or MAX_POINTS) and least > tolerance then break end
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
-- `map` is the canvas: a continent, or a map that isn't on one. `zone` is the zone in the middle.
local zone
local wantedIds = {}     -- quests in the loop that I could ask for
local goal, flight       -- a zoom or a trip that is still under way
local panning            -- cursor and position when the right button went down
local best = {}          -- the quests a route request would ask for
local drawing            -- points while the button is held
local dots = {}          -- what is on the map now: { x, y, ids = {}, state, start }
local hoverQuest

local MODES = { { "b", "Start or happen here" }, { "s", "Start here" }, { "o", "Happen here" } }
local COLOR = {
	open = T.white, have = T.yellow, low = T.red, locked = { 0.55, 0.62, 0.66 },
}
local FOCUS = { { "xp", "Most XP" }, { "money", "Most gold" }, { "gear", "Gear upgrades" } }
local REACH = { { 100, "100 yards" }, { 200, "200 yards" }, { 400, "400 yards" }, { 800, "800 yards" } }
local RANK = { open = 4, have = 3, locked = 2, low = 1 }

local function Kind(state)
	return (state == "ready" or state == "maybe") and "open" or (state == "have" or state == "low") and state or "locked"
end

-- Pixels for a place on the map, 0 to 1000 each way, at the current zoom.
local function X(v) return v * WIDTH * zoom / 1000 end
local function Y(v) return v * HEIGHT * zoom / 1000 end

-- How many yards the view is across. Nil when the game can't place this map.
local function Across()
	local width = RT.MapWidth(map)
	return width and width / zoom
end

local function IsClose() return not IsContinent(map) or (Across() or 0) <= CLOSE end

-- Is a box (0 to 1000 each way) at least partly in view, or within `margin` views of it?
local function InView(x1, y1, x2, y2, margin)
	return X(x2) >= left - WIDTH * margin and X(x1) <= left + WIDTH * (1 + margin)
		and Y(y2) >= top - HEIGHT * margin and Y(y1) <= top + HEIGHT * (1 + margin)
end

-- Where a zone lies on the canvas: x1, y1, x2, y2.
local boxes = {}
local function Box(id)
	if id == map then return 0, 0, 1000, 1000 end
	local key = map .. ":" .. id
	if boxes[key] == nil then
		local c, wx, wy = RT.ToWorld(id, 0, 0)
		local c2, vx, vy = RT.ToWorld(id, 1000, 1000)
		local x1, y1 = RT.ToMap(map, { c = c, x = wx, y = wy })
		local x2, y2 = RT.ToMap(map, { c = c2, x = vx, y = vy })
		boxes[key] = x1 and x2 and { x1, y1, x2, y2 } or false
	end
	if boxes[key] then return unpack(boxes[key]) end
end

-- Zones on this canvas that are in view or close to it.
local function ZonesInView(margin)
	local out = {}
	for id in pairs(perMap) do
		if Continent(id) == map then
			local x1, y1, x2, y2 = Box(id)
			if x1 and InView(x1, y1, x2, y2, margin) then table.insert(out, id) end
		end
	end
	table.sort(out)
	return out
end

-- Capital cities have a picture of their own, but nothing to explore on it.
local CITY = { [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true, [1458] = true }

-- The artwork. It is laid out once, for zoom 1, in frames that are scaled as a whole, so zooming
-- only has to change one number. On a continent there are four layers:
--   base    the continent's own picture
--   edge    each zone's pieces, fading out near that zone map's frame
--   core    the same pieces again, only the middle of each zone. Zone maps overlap, and this keeps
--           one zone's border from covering its neighbour's land.
--   city    pictures of capital cities, once they fill much of the view
-- A map that isn't on a continent is all in the base layer.
local MASKS = { edge = "Interface\\AddOns\\GotQuests\\Art\\Edge", core = "Interface\\AddOns\\GotQuests\\Art\\Core" }
local FADE = { CLOSE * 1.1, CLOSE * 1.8 } -- zone art fades in between these widths of the view
local parts = {} -- [layer .. zone] = frame with that zone's art

-- Every piece of a zone's picture: call fn(files, width, height, x, y, top, explored). The game
-- lists what I've explored; the rest comes from Pieces.lua.
local function Pieces(id, fn)
	local seen = {}
	for _, i in ipairs(C_MapExplorationInfo.GetExploredMapTextures(id) or {}) do
		seen[("%d:%d:%d:%d"):format(i.textureWidth, i.textureHeight, i.offsetX, i.offsetY)] = true
		if not i.isShownByMouseOver then
			fn(i.fileDataIDs, i.textureWidth, i.textureHeight, i.offsetX, i.offsetY, i.isDrawOnTopLayer, true)
		end
	end
	for key, list in (ns.pieces[C_Map.GetMapArtID(id) or 0] or ""):gmatch("([%d:]+)=([%d,]+)") do
		if not seen[key] then
			local w, h, x, y = strsplit(":", key)
			local files = {}
			for file in list:gmatch("%d+") do table.insert(files, tonumber(file)) end
			fn(files, tonumber(w), tonumber(h), tonumber(x), tonumber(y), false, false)
		end
	end
end

-- Lay a map's art out in a frame. mask: "edge", "core" or nil. Returns whether there is any.
local function Lay(frame, id, base, pieces, mask, level)
	frame.tiles = frame.tiles or {}
	for _, t in ipairs(frame.tiles) do t:Hide() end
	frame.used = 0
	local x1, y1, x2, y2 = Box(id)
	local layers = x1 and C_Map.GetMapArtLayers(id)
	local layer = layers and layers[1]
	if not layer then return false end
	local px, py = x1 * WIDTH / 1000, y1 * HEIGHT / 1000
	local sx, sy = (x2 - x1) * WIDTH / 1000 / layer.layerWidth, (y2 - y1) * HEIGHT / 1000 / layer.layerHeight
	local tw, th = layer.tileWidth, layer.tileHeight
	if mask and not frame.mask then
		frame.mask = frame:CreateMaskTexture()
		frame.mask:SetTexture(MASKS[mask], "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
	end
	if mask then
		frame.mask:ClearAllPoints()
		frame.mask:SetPoint("TOPLEFT", px, -py)
		frame.mask:SetSize((x2 - x1) * WIDTH / 1000, (y2 - y1) * HEIGHT / 1000)
	end
	local function Tile(file, x, y, w, h, right, bottom, sub, shade)
		frame.used = frame.used + 1
		local t = frame.tiles[frame.used]
		if not t then
			t = frame:CreateTexture(nil, "BACKGROUND")
			-- Without these the art jitters while it glides, one whole pixel at a time.
			t:SetSnapToPixelGrid(false)
			t:SetTexelSnappingBias(0)
			if mask then t:AddMaskTexture(frame.mask) end
			frame.tiles[frame.used] = t
		end
		t:SetDrawLayer("BACKGROUND", sub)
		t:ClearAllPoints()
		t:SetPoint("TOPLEFT", px + x * sx, -(py + y * sy))
		t:SetSize(w * sx, h * sy)
		t:SetTexture(file)
		t:SetTexCoord(0, right, 0, bottom)
		t:SetVertexColor(shade, shade, shade)
		t:Show()
	end
	local any = false
	if base then
		local files = C_Map.GetMapArtLayerTextures(id, 1) or {}
		local across = math.ceil(layer.layerWidth / tw)
		for i, file in ipairs(files) do
			local col, row = (i - 1) % across, math.floor((i - 1) / across)
			-- The last tiles stick out past the map, so show only the part that's on it.
			local w, h = math.min(tw, layer.layerWidth - col * tw), math.min(th, layer.layerHeight - row * th)
			if w > 0 and h > 0 then
				Tile(file, col * tw, row * th, w, h, w / tw, h / th, level, 1)
				any = true
			end
		end
	end
	if pieces then
		Pieces(id, function(files, width, height, x, y, onTop, explored)
			local cols, rows = math.ceil(width / tw), math.ceil(height / th)
			for row = 1, rows do
				for col = 1, cols do
					-- The last tile in each direction is only partly filled, in a file whose size
					-- is the next power of two.
					local w = col < cols and tw or (width - 1) % tw + 1
					local h = row < rows and th or (height - 1) % th + 1
					local fw, fh = 16, 16
					while fw < w do fw = fw * 2 end
					while fh < h do fh = fh * 2 end
					local file = files[(row - 1) * cols + col]
					if file then
						-- Land I haven't explored is a little darker.
						Tile(file, x + (col - 1) * tw, y + (row - 1) * th, w, h, w / fw, h / fh,
							level + (onTop and 2 or 1), explored and 1 or 0.78)
						any = true
					end
				end
			end
		end)
	end
	return any
end

local function Fraction(v, from, to) return math.max(0, math.min(1, (v - from) / (to - from))) end

-- Show the art that belongs in the view. Runs on every frame while the map moves; anything new is
-- laid out while it is still a full view away.
local function DrawArt()
	local art = win.art
	for _, layer in pairs(art) do layer:SetScale(zoom) end
	if art.base.map ~= map then
		art.base.map = map
		win.noArt:SetShown(not Lay(art.base, map, true, not IsContinent(map), nil, 0))
	end
	local across = IsContinent(map) and Across()
	local near = across and 1 - Fraction(across, FADE[1], FADE[2]) or 0
	art.edge:SetAlpha(near)
	art.core:SetAlpha(near)
	local show = {}
	if near > 0 then
		for i, id in ipairs(ZonesInView(1)) do
			local x1, _, x2 = Box(id)
			local size = X(x2 - x1) / WIDTH
			for _, name in ipairs(CITY[id] and { "city" } or { "edge", "core" }) do
				if name ~= "city" or size > 0.3 then
					local key = map .. name .. id
					local f = parts[key]
					if not f then
						f = CreateFrame("Frame", nil, art[name])
						f:SetAllPoints()
						parts[key] = f
					end
					if not f.laid then
						f.laid = true
						Lay(f, id, name == "city", name ~= "city", name == "edge" and "edge" or "core", id % 4)
					end
					if name == "city" then f:SetAlpha(Fraction(size, 0.35, 0.6)) end
					show[key] = true
				end
			end
		end
	end
	for key, f in pairs(parts) do f:SetShown(show[key] or false) end
end

ns.On("MAP_EXPLORATION_UPDATED", function()
	for _, f in pairs(parts) do f.laid = nil end
	if win then win.art.base.map = nil end
end)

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

local DrawLabels
function DrawLabels()
	local layer = win.names
	local nIcons, nNames, taken, used = 0, 0, {}, {}
	local before = {} -- names that were showing, with how far they had faded in
	for _, f in ipairs(layer.names) do
		if f:IsShown() then before[f:GetText()] = f:GetAlpha() end
	end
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
		t.at = { x, y }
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
		f.at, f.below = { x, y }, below
		f:SetAlpha(before[text] or 0) -- new names fade in, see Track
		f:Show()
	end
	if ns.db.mapLabels then
		local close, continent = IsClose(), IsContinent(map)
		local function Seen(spot) return spot and InView(spot[1], spot[2], spot[1], spot[2], 1) end
		if continent then
			for _, area in ipairs(M.areas or {}) do
				local spot = not (close and area[1] == zone) and Continent(area[1]) == map
					and Onto(map, area[1], { { 500, 500 } })[1]
				if Seen(spot) then Name(area[2], spot[1], spot[2], 0, T.gold) end
			end
		end
		local towns = {}
		for _, mark in ipairs(ns.labels.Landmarks()) do
			-- Inns would crowd a whole continent.
			local spot = (mark.kind ~= "I" or close) and Onto(map, mark.map, { { mark.x, mark.y } })[1]
			if Seen(spot) then
				Icon(mark, spot[1], spot[2])
				if mark.kind == "D" then
					Name(mark.name, spot[1], spot[2], 13, { 0.87, 0.74, 1 })
				elseif mark.name then
					table.insert(towns, { mark.name, spot })
				end
			end
		end
		for _, town in ipairs(towns) do Name(town[1], town[2][1], town[2][2], 13, T.text) end
		if close then
			local at = map
			local function Again() if map == at then DrawLabels() end end
			local ids = continent and ZonesInView(0.25) or { map }
			table.sort(ids, function(a, b)
				if (a == zone) ~= (b == zone) then return a == zone end
				return a < b
			end)
			for _, id in ipairs(ids) do
				for _, p in ipairs(ns.labels.Places(id, Again)) do
					local spot = Onto(map, id, { { p.x, p.y } })[1]
					if Seen(spot) then Name(p.name, spot[1], spot[2], 0, T.text) end
				end
			end
		end
	end
	for i = nIcons + 1, #layer.icons do layer.icons[i]:Hide() end
	for i = nNames + 1, #layer.names do layer.names[i]:Hide() end
	win.labels:SetActive(ns.db.mapLabels)
end

-- Keep names and icons in place while the map moves, without choosing them again.
local function MoveLabels()
	for _, list in ipairs({ win.names.icons, win.names.names }) do
		for _, r in ipairs(list) do
			if r:IsShown() then
				r:SetPoint("CENTER", win.names, "TOPLEFT", X(r.at[1]), -Y(r.at[2]) - (r.below or 0))
			end
		end
	end
end

local function MoveDots()
	for i, d in ipairs(dots) do
		win.dots.pool[i]:SetPoint("CENTER", win.dots, "TOPLEFT", X(d.x), -Y(d.y))
	end
end

local function DrawDots()
	local layer = win.dots
	-- Dots grow a little as you get closer. A typical zone is about 4500 yards across.
	local near = Across() and 4500 / Across() or zoom
	local grow = math.max(0.7, math.min(1.6, 1 + (near - 1) * 0.12))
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
	b:SetScript("OnLeave", function(self)
		hoverQuest = nil
		DrawDots()
		ns.browser.LeaveTooltip(self)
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

-- Loop: quests in view, or inside the loop when there is one.
local function ListLoop()
	local list, at, open = {}, {}, 0
	local continent, close = IsContinent(map), IsClose()
	wantedIds = {}
	local function Any(where, margin)
		for _, part in ipairs(mode == "b" and { "s", "o" } or { mode }) do
			for _, p in ipairs(where[part]) do
				if InView(p[1], p[2], p[1], p[2], margin) then return true end
			end
		end
	end
	for _, id in ipairs((value or close) and (perMap[map] or everyId) or {}) do
		local r = ns.browser.Record(id)
		if r and r.mine and r.share and not C_QuestLog.IsQuestFlaggedCompleted(id) then
			local where = SpotsOn(id, map)
			local inside = value and ns.InLoop(value, id)
			local listed = inside or (not value and (continent and Any(where, 0) or not continent and #where.s + #where.o > 0
				and (mode == "b" or #where[mode] > 0)))
			if listed or (close and Any(where, 0.5)) then
				local q = ns.Preview(r)
				local kind = Kind(q.state)
				-- Only quests I can take, and the ones I have.
				if kind ~= "locked" and kind ~= "low" and ns.PassesFilter(q) then
					if listed then
						q.kind, q.text = kind, tostring(q.level or "")
						table.insert(list, q)
						if kind == "open" then
							open = open + 1
							table.insert(wantedIds, id)
						end
					end
					if mode ~= "o" then Mark(at, id, kind, "s", where.s, true, inside) end
					if mode ~= "s" then Mark(at, id, kind, "o", where.o, false, inside) end
				end
			end
		end
	end
	table.sort(list, function(a, b)
		if a.kind ~= b.kind then return RANK[a.kind] > RANK[b.kind] end
		if a.level ~= b.level then return a.level > b.level end -- the most useful ones first
		return a.id < b.id
	end)
	win.count:SetText(value and ("In your loop: %d"):format(#list) or not close and "Zoom in to see quests"
		or ("%s: %d"):format(continent and "In view" or "On this map", #list))
	return list, open, not value and "Hold the left mouse button and draw a loop around an area."
		or #list == 0 and "Nothing you can take in there. Draw another loop."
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
			local where = SpotsOn(q.id, map)
			if where then
				Mark(at, q.id, q.kind, "e", where.e, true, true)
				Mark(at, q.id, q.kind, "o", where.o, false, true)
			end
		end
	end
	win.count:SetText(("Along the way: %d"):format(#list))
	local text
	if #RT.points == 0 then
		text = "Click where you start, or press Start from me."
	elseif #RT.points == 1 then
		text = "Now click where you're going. Drag the map to get there."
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
	win.legend:Update()
	win.area:Update()
	win.mode:Update()
	win.reach:Update()
	win.loop:SetActive(tool == "loop")
	win.route:SetActive(tool == "route")
	win.question:SetText(tool == "loop" and "Quests that" or "Best for")
	win.options:SetShown(tool == "route")
	win.travel:SetShown(IsContinent(map))
	win.travel:SetText(IsClose() and "Continent" or "Back to zone")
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
		row.name:SetTextColor(unpack(ns.QuestColor(q.id)))
		row.name:SetAlpha(q.faded and 0.5 or 1)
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
local function Target(asking)
	if tool == "loop" then
		-- A short list is better sent as a list: players with an older version understand it.
		if asking and #wantedIds <= 20 then
			return { kind = "L", value = table.concat(wantedIds, ","), label = ns.LoopName(value) .. " (your loop)" }
		end
		return { kind = "P", value = value }
	end
	return { kind = "L", value = table.concat(best, ","), label = "Your route" }
end

---------------------------------------------------------------- zooming and moving
local function Place()
	left = math.max(0, math.min(WIDTH * (zoom - 1), left))
	top = math.max(0, math.min(HEIGHT * (zoom - 1), top))
	win.board:ClearAllPoints()
	win.board:SetPoint("TOPLEFT", win.canvas, "TOPLEFT", -left, top)
end

local function Draw()
	DrawArt()
	DrawLabels()
	DrawDots()
	DrawInk()
end

-- The map stopped moving: see which zone is in the middle now, and list what's in view.
local function Settle(keepZone)
	if IsContinent(map) and not keepZone then
		local info = C_Map.GetMapInfoAtPosition(map, (left + WIDTH / 2) / (WIDTH * zoom), (top + HEIGHT / 2) / (HEIGHT * zoom))
		if info and perMap[info.mapID] then zone = info.mapID end
	end
	DrawArt()
	DrawLabels()
	M.Refresh()
end

-- While moving: everything follows, and names are chosen again once enough new land shows.
local drawnAt = { left = 0, top = 0, zoom = 1 }
local function Moved()
	Place()
	DrawArt()
	MoveLabels()
	MoveDots()
	DrawInk()
	if math.abs(left - drawnAt.left) > WIDTH * 0.6 or math.abs(top - drawnAt.top) > HEIGHT * 0.6 then
		drawnAt.left, drawnAt.top = left, top
		DrawLabels()
	end
end

local function Most() return IsContinent(map) and MAX_ZOOM_CONTINENT or MAX_ZOOM end

local function SetZoom(to)
	zoom = math.max(1, math.min(Most(), to))
	win.board:SetSize(WIDTH * zoom, HEIGHT * zoom)
	win.zoomOut:SetUsable(zoom > 1)
	win.zoomIn:SetUsable(zoom < Most())
end

-- Zoom in or out by a factor, keeping the spot at pixel (x, y) of the view where it is. It glides
-- there; turning the wheel again meanwhile just moves the goal.
local function Zoom(factor, x, y)
	flight = nil
	local to = math.max(1, math.min(Most(), (goal and goal.zoom or zoom) * factor))
	if to < 1.05 then to = 1 end
	if to == zoom then return end
	goal = { zoom = to, x = x, y = y, mx = (left + x) / (WIDTH * zoom) * 1000, my = (top + y) / (HEIGHT * zoom) * 1000 }
end

-- Glide to a zoom level with a spot of the map in the middle.
local function Glide(to, mx, my)
	goal = nil
	flight = { t = 0, z0 = zoom, z1 = math.max(1, math.min(Most(), to)), x1 = mx, y1 = my,
		x0 = (left + WIDTH / 2) / (WIDTH * zoom) * 1000, y0 = (top + HEIGHT / 2) / (HEIGHT * zoom) * 1000 }
end

-- One frame of a glide.
local function Step(elapsed)
	local done
	if flight then
		local f = flight
		f.t = math.min(1, f.t + elapsed / 0.5)
		local k = f.t * f.t * (3 - 2 * f.t)
		done = f.t >= 1
		SetZoom(done and f.z1 or f.z0 * (f.z1 / f.z0) ^ k)
		-- Move along with the zoom, so it looks like flying straight at the place.
		local part = k
		if math.abs(math.log(f.z1 / f.z0)) > 0.1 then part = (1 / zoom - 1 / f.z0) / (1 / f.z1 - 1 / f.z0) end
		if done then part = 1 end
		left = X(f.x0 + (f.x1 - f.x0) * part) - WIDTH / 2
		top = Y(f.y0 + (f.y1 - f.y0) * part) - HEIGHT / 2
	else
		local far = math.log(goal.zoom / zoom)
		done = math.abs(far) < 0.004
		SetZoom(done and goal.zoom or zoom * math.exp(far * (1 - math.exp(-11 * elapsed))))
		left, top = X(goal.mx) - goal.x, Y(goal.my) - goal.y
	end
	local trip = flight ~= nil -- the zone we flew to stays the current one
	if done then goal, flight = nil, nil end
	Moved()
	if done and not drawing then Settle(trip) end
end

-- The zoom level and the middle for a view filled by a zone.
local function ZoneView(id)
	local x1, y1, x2, y2 = Box(id)
	if x1 then return 1000 / math.max(x2 - x1, y2 - y1), (x1 + x2) / 2, (y1 + y2) / 2 end
end

-- Go to a zone or a continent. Glides when it's on the map that is already open.
local function SetMap(id, glide)
	local to = Continent(id) or id
	glide = glide and to == map
	map, value, drawing = to, nil, nil
	win.where:SetText("")
	win.list:SetVerticalScroll(0)
	local level, mx, my = 1, 500, 500
	if not IsContinent(id) then
		zone = id
		level, mx, my = ZoneView(id)
	end
	if glide then
		Glide(level or 1, mx or 500, my or 500)
	else
		goal, flight = nil, nil
		SetZoom(level or 1)
		left, top = X(mx or 500) - WIDTH / 2, Y(my or 500) - HEIGHT / 2
		Place()
		Draw()
	end
	M.Refresh()
end

-- Swap between a zone and the whole continent.
local function Travel()
	if IsClose() then
		Glide(1, 500, 500)
	elseif zone and Continent(zone) == map then
		Glide(ZoneView(zone))
	end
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
		local fine = IsContinent(map)
		for _, p in ipairs(Simplify(points, false, 20 / (zoom * zoom), fine and MAX_POINTS_FINE)) do
			text = text .. Encode(p[1], p[2], fine)
		end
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
			local info = C_Map.GetMapInfoAtPosition(map, x / 1000, y / 1000)
			if info and info.mapID ~= map then
				under = info.name
				local at = IsClose() and perMap[info.mapID] and Onto(info.mapID, map, { { x, y } })[1]
				local place = at and ns.labels.At(info.mapID, at[1], at[2])
				if place and place ~= under then under = place .. ", " .. under end
			end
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
		return Settle()
	end
	local x, y = Pixel()
	left, top = panning.left + panning.x - x, panning.top + panning.y - y
	Moved()
end

-- Let names that just appeared fade in.
local function FadeIn(elapsed)
	for _, f in ipairs(win.names.names) do
		if f:IsShown() and f:GetAlpha() < 1 then f:SetAlpha(math.min(1, f:GetAlpha() + elapsed * 5)) end
	end
end

local function Track(_, elapsed)
	elapsed = math.min(elapsed or 0, 0.1)
	FadeIn(elapsed)
	if goal or flight then Step(elapsed) end
	if panning then return Pan() end
	if not drawing then return Hover() end
	-- Letting go outside the game window doesn't always reach us.
	if not IsMouseButtonDown("LeftButton") then return Finish() end
	-- Drawing past the edge moves the map along.
	local px, py = Pixel()
	local step = 300 * elapsed
	if zoom > 1 and (px < 0 or px > WIDTH or py < 0 or py > HEIGHT) then
		left = left + (px < 0 and -step or px > WIDTH and step or 0)
		top = top + (py < 0 and -step or py > HEIGHT and step or 0)
		Moved()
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
		-- Whole continents go first.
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
	return M.areasAndContinents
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
	win.area = T.Dropdown(body, 158, Areas, function() return IsClose() and zone or map end, function(id) SetMap(id, true) end)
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
	win.art = {}
	for i, name in ipairs({ "base", "edge", "core", "city" }) do
		local f = CreateFrame("Frame", nil, board)
		f:SetSize(WIDTH, HEIGHT)
		f:SetPoint("TOPLEFT")
		f:SetFrameLevel(canvas:GetFrameLevel() + i)
		win.art[name] = f
	end
	win.band, win.names, win.dots, win.ink = Layer(6), Layer(7), Layer(8), Layer(9)
	win.names.icons, win.names.names = {}, {}
	win.dots.pool, win.ink.lines, win.band.lines = {}, {}, {}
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
	win.noArt = T.Label(canvas, "The game has no picture of this map.", "normal", T.muted)
	win.noArt:SetPoint("CENTER")
	canvas:SetScript("OnMouseDown", function(_, button)
		if button == "RightButton" and not drawing then
			local x, y = Pixel()
			goal, flight = nil, nil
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
		if button == "LeftButton" then Finish() elseif button == "RightButton" and panning then
			panning = nil
			Settle()
		end
	end))
	canvas:EnableMouseWheel(true)
	canvas:SetScript("OnMouseWheel", ns.Guarded(function(_, delta)
		if panning then return end
		local x, y = Pixel()
		Zoom(delta > 0 and 1.35 or 1 / 1.35, x, y)
	end))
	-- Zoom buttons in the corner, and a reminder of how to move
	local tools = CreateFrame("Frame", nil, canvas)
	tools:SetAllPoints()
	tools:SetFrameLevel(canvas:GetFrameLevel() + 14)
	local function ZoomButton(label, x, width, action)
		local b = T.Button(tools, label, width, 22)
		b:SetPoint("TOPRIGHT", x, -6)
		b:SetScript("OnClick", action)
		return b
	end
	win.zoomIn = ZoomButton("+", -72, 24, function() Zoom(1.6, WIDTH / 2, HEIGHT / 2) end)
	win.zoomOut = ZoomButton("-", -46, 24, function() Zoom(1 / 1.6, WIDTH / 2, HEIGHT / 2) end)
	win.fit = ZoomButton("Fit", -6, 38, function() Glide(ZoneView(zone)) end)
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
	local hint = T.Label(tools, "Mouse wheel: zoom.  Right-drag: move to other zones.", "small")
	hint:SetPoint("BOTTOMLEFT", 8, 6)
	canvas:SetScript("OnUpdate", ns.Guarded(Track))
	win:SetScript("OnHide", function()
		if flight then flight.t = 1 end -- finish the trip when it opens again
		goal, drawing, panning, hoverQuest, win.over = nil, nil, nil, nil, nil
	end)

	win.count = T.Label(body, "", "small", T.gold)
	win.legend = T.Legend(win, true, 2) -- only quests I can take or have are on the map
	win.legend:SetPoint("BOTTOMLEFT", 18, 10)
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
	win.ask:SetScript("OnClick", function() 
		ns.Request(Target(true))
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
		local at = C_Map.GetPlayerMapPosition(here, "player")
		if not at or not perMap[here] then return ns.Print("The game doesn't say where you are right now.") end
		RT.Clear()
		undo = { 0 }
		RT.Add(here, at.x * 1000, at.y * 1000)
		SetMap(here, true)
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
		Areas()
		SetMap(perMap[here] and here or M.areas[1][1])
	else
		Draw() -- there may be newly explored parts
		M.Refresh()
	end
end

for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "PLAYER_LEVEL_UP" }) do
	ns.On(event, function() M.Refresh() end)
end
