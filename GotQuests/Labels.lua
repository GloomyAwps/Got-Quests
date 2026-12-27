-- Names and landmarks for the map page. Inns, flight masters and dungeon entrances come from
-- Landmarks.lua. Place names come from the game, which knows them for places you've explored.
local _, ns = ...

local L = {}
ns.labels = L

local ACROSS, DOWN = 48, 32 -- how many places on a map to ask the game about

-- What the ground is called at a spot (0 to 1000 each way), or nil. The game can give several
-- names for one spot, so take the most local one: anything but the zone itself if possible.
function L.At(map, x, y)
	local areas = C_MapExplorationInfo.GetExploredAreaIDsAtPosition(map, CreateVector2D(x / 1000, y / 1000))
	local info = areas and areas[1] and C_Map.GetMapInfo(map)
	local fallback
	for _, id in ipairs(areas or {}) do
		local name = C_Map.GetAreaInfo(id)
		if name and name ~= "" then
			if name ~= (info and info.name) then return name end
			fallback = name
		end
	end
	return fallback
end

---------------------------------------------------------------- names of places
local places = {} -- [mapID] = { { name, x, y, size }, ... }, or "busy"

-- Names of the explored places on a zone map, biggest first. Asking about the whole map takes
-- a moment, so the first time this returns nothing and calls done() when it's ready.
function L.Places(map, done)
	if places[map] == "busy" then return {} end
	if places[map] then return places[map] end
	places[map] = "busy"
	local found = {}
	local info = C_Map.GetMapInfo(map)
	local own = info and info.name
	local function Row(row)
		for rows = 1, 4 do
			if row > DOWN then break end
			for col = 1, ACROSS do
				local x, y = (col - 0.5) * 1000 / ACROSS, (row - 0.5) * 1000 / DOWN
				local name = L.At(map, x, y)
				if name and name ~= own then
					local p = found[name] or { name = name, size = 0, sx = 0, sy = 0, at = {} }
					found[name] = p
					p.size, p.sx, p.sy = p.size + 1, p.sx + x, p.sy + y
					table.insert(p.at, { x, y })
				end
			end
			row = row + 1
		end
		if row <= DOWN then return ns.Timer.After(0, function() Row(row) end) end
		local list = {}
		for _, p in pairs(found) do
			-- The spot nearest the middle, because the middle of a bent area can lie outside it.
			local mx, my, near = p.sx / p.size, p.sy / p.size, nil
			for _, a in ipairs(p.at) do
				local far = (a[1] - mx) ^ 2 + (a[2] - my) ^ 2
				if not near or far < near then near, p.x, p.y = far, a[1], a[2] end
			end
			table.insert(list, { name = p.name, x = p.x, y = p.y, size = p.size })
		end
		table.sort(list, function(a, b)
			if a.size ~= b.size then return a.size > b.size end
			return a.name < b.name
		end)
		places[map] = list
		done()
	end
	ns.Timer.After(0, function() Row(1) end)
	return {}
end

ns.On("MAP_EXPLORATION_UPDATED", function() places = {} end)

---------------------------------------------------------------- landmarks
local KIND = {
	I = { icon = "Inn", what = "Inn" },
	F = { icon = "Flight", what = "Flight master" },
	D = { icon = "Dungeon", what = "Dungeon entrance" },
}

-- The town a flight master is in. The game lists them as "Sentinel Hill, Westfall".
local function Town(map, x, y)
	local best, near
	for _, node in ipairs(C_TaxiMap.GetTaxiNodesForMap(map) or {}) do
		local nx, ny = node.position.x * 1000, node.position.y * 1000
		local far = (nx - x) ^ 2 + (ny - y) ^ 2
		if far < 1600 and (not near or far < near) then best, near = node.name, far end
	end
	return best and strtrim((strsplit(",", best)))
end

local marks
-- Every landmark my faction can use, as { map, x, y, icon, what, name, detail }.
function L.Landmarks()
	if marks then return marks end
	marks = {}
	local other = UnitFactionGroup("player") == "Horde" and 1 or 2
	for _, m in ipairs(ns.landmarks) do
		local map, kind, x, y, side, name = unpack(m)
		if side ~= other then
			local mark = { map = map, x = x, y = y, kind = kind, icon = KIND[kind].icon, what = KIND[kind].what }
			if kind == "D" then
				local d = ns.dungeonByKey[name]
				mark.name = ns.DungeonName(d)
				mark.detail = ("Levels %d-%d"):format(d.min, d.max)
			else
				mark.detail = name
				if kind == "F" then mark.name = Town(map, x, y) end
			end
			table.insert(marks, mark)
		end
	end
	return marks
end
