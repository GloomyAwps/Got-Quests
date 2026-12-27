-- Quests along the way: everything that can be done and handed in while travelling a route.
-- Routes are kept in the game's world coordinates (yards), so they can cross zones.
local _, ns = ...

local RT = { points = {}, focus = "xp", width = 200, handIn = true }
ns.route = RT

local LIMIT = 20 -- most quests in one request

---------------------------------------------------------------- distances
-- Where a map sits in the world. Two opposite corners are enough, maps aren't rotated.
local rects = {}
local function Rect(map)
	if rects[map] == nil then
		local c, a = C_Map.GetWorldPosFromMapPos(map, CreateVector2D(0, 0))
		local _, b = C_Map.GetWorldPosFromMapPos(map, CreateVector2D(1, 1))
		-- The world's y runs along the map's x, and the other way round.
		rects[map] = a and b and a.x ~= b.x and a.y ~= b.y
			and { c = c, x = a.y, y = a.x, w = b.y - a.y, h = b.x - a.x } or false
	end
	return rects[map]
end

function RT.ToWorld(map, x, y)
	local r = Rect(map)
	if r then return r.c, r.x + r.w * x / 1000, r.y + r.h * y / 1000 end
end

-- A world position on this map, 0 to 1000 each way. It may lie outside.
function RT.ToMap(map, p)
	local r = Rect(map)
	if r and r.c == p.c then return (p.x - r.x) / r.w * 1000, (p.y - r.y) / r.h * 1000 end
end

-- Width of a map in yards.
function RT.MapWidth(map)
	local r = Rect(map)
	return r and math.abs(r.w)
end

---------------------------------------------------------------- the route
function RT.Add(map, x, y)
	local c, wx, wy = RT.ToWorld(map, x, y)
	if not c then return false end
	table.insert(RT.points, { c = c, x = wx, y = wy })
	return true
end

function RT.Clear() RT.points = {} end

-- Pieces of the route with their length so far. Parts between continents don't count.
-- `route` has points, width and handIn, like RT itself.
local function Legs(route)
	local legs, at, broken = { width = route.width, handIn = route.handIn }, 0, false
	for i = 2, #route.points do
		local a, b = route.points[i - 1], route.points[i]
		if a.c == b.c then
			local dx, dy = b.x - a.x, b.y - a.y
			local length = math.sqrt(dx * dx + dy * dy)
			table.insert(legs, { c = a.c, x = a.x, y = a.y, dx = dx, dy = dy, length = length, at = at })
			at = at + length
		else
			broken = true
		end
	end
	return legs, at, broken
end

-- First and last moment the route comes close to a spot, in yards travelled.
local function Passes(legs, c, x, y, first, last)
	for _, leg in ipairs(legs) do
		if leg.c == c then
			local t = leg.length > 0
				and ((x - leg.x) * leg.dx + (y - leg.y) * leg.dy) / (leg.length * leg.length) or 0
			t = math.max(0, math.min(1, t))
			local dx, dy = leg.x + leg.dx * t - x, leg.y + leg.dy * t - y
			if dx * dx + dy * dy <= legs.width * legs.width then
				local at = leg.at + leg.length * t
				if not first or at < first then first = at end
				if not last or at > last then last = at end
			end
		end
	end
	return first, last
end

function RT.Near(map, x, y) return Passes((Legs(RT)), RT.ToWorld(map, x, y)) ~= nil end

---------------------------------------------------------------- gear
local SLOTS = {
	INVTYPE_HEAD = { 1 }, INVTYPE_NECK = { 2 }, INVTYPE_SHOULDER = { 3 }, INVTYPE_CHEST = { 5 },
	INVTYPE_ROBE = { 5 }, INVTYPE_WAIST = { 6 }, INVTYPE_LEGS = { 7 }, INVTYPE_FEET = { 8 },
	INVTYPE_WRIST = { 9 }, INVTYPE_HAND = { 10 }, INVTYPE_FINGER = { 11, 12 }, INVTYPE_TRINKET = { 13, 14 },
	INVTYPE_CLOAK = { 15 }, INVTYPE_WEAPON = { 16 }, INVTYPE_WEAPONMAINHAND = { 16 }, INVTYPE_2HWEAPON = { 16 },
	INVTYPE_WEAPONOFFHAND = { 17 }, INVTYPE_SHIELD = { 17 }, INVTYPE_HOLDABLE = { 17 }, INVTYPE_RANGED = { 18 },
	INVTYPE_RANGEDRIGHT = { 18 }, INVTYPE_THROWN = { 18 }, INVTYPE_RELIC = { 18 },
}
-- Heaviest armor each class can wear (4 plate, 3 mail, 2 leather, 1 cloth). Mail and plate
-- wearers start one step lower until level 40.
local ARMOR = { WARRIOR = 4, PALADIN = 4, HUNTER = 3, SHAMAN = 3, ROGUE = 2, DRUID = 2 }
local SPECIAL = { [6] = "WARRIOR PALADIN SHAMAN", [7] = "PALADIN", [8] = "DRUID", [9] = "SHAMAN" }
local WEAPONS = {
	WARRIOR = "0 1 2 3 4 5 6 7 8 10 13 15 16 18", PALADIN = "0 1 4 5 6 7 8", HUNTER = "0 1 2 3 6 7 8 10 13 15 16 18",
	ROGUE = "2 3 4 7 13 15 16 18", PRIEST = "4 10 15 19", SHAMAN = "0 1 4 5 10 13 15", MAGE = "7 10 15 19",
	WARLOCK = "7 10 15 19", DRUID = "4 5 10 13 15",
}

local function CanWear(class, subclass)
	local _, me = UnitClass("player")
	if class == 2 then return (" " .. (WEAPONS[me] or "") .. " "):find(" " .. subclass .. " ", 1, true) ~= nil end
	if subclass == 0 then return true end
	if SPECIAL[subclass] then return SPECIAL[subclass]:find(me, 1, true) ~= nil end
	local best = ARMOR[me] or 1
	if best >= 3 and UnitLevel("player") < 40 then best = best - 1 end
	return subclass <= best
end

local function Worn(slot)
	local link = GetInventoryItemLink("player", slot)
	return link and C_Item.GetDetailedItemLevelInfo(link) or 0, link
end

-- How many item levels a reward is above what I'm wearing. Nil when it's no use to me.
function RT.Upgrade(item, level)
	local _, _, _, where, _, class, subclass = C_Item.GetItemInfoInstant(item)
	local slots = SLOTS[where or ""]
	if not slots or not CanWear(class, subclass) then return end
	local lowest
	for _, slot in ipairs(slots) do
		local worn = Worn(slot)
		if slot == 17 and worn == 0 then
			-- An empty off hand is no gap while I hold a two-hander.
			local main, link = Worn(16)
			if link and select(4, C_Item.GetItemInfoInstant(link)) == "INVTYPE_2HWEAPON" then worn = main end
		end
		if not lowest or worn < lowest then lowest = worn end
	end
	return level > lowest and level - lowest or nil
end

---------------------------------------------------------------- finding quests
-- Can this quest be done along the way? Returns how far into the route that is.
local function Fits(legs, id)
	local places, _, lost = ns.map.Places(id)
	if not places or lost > 0 then return end -- part of it happens somewhere we don't know
	local groups, objectives, starts, ends = {}, 0, {}, {}
	for map, at in pairs(places) do
		if Rect(map) then
			for n, spots in pairs(at.groups) do
				if groups[n] == nil then groups[n], objectives = false, objectives + 1 end
				for _, p in ipairs(spots) do
					local first = Passes(legs, RT.ToWorld(map, p[1], p[2]))
					if first and (not groups[n] or first < groups[n]) then groups[n] = first end
				end
			end
			for _, p in ipairs(at.s) do table.insert(starts, { RT.ToWorld(map, p[1], p[2]) }) end
			for _, p in ipairs(at.e) do table.insert(ends, { RT.ToWorld(map, p[1], p[2]) }) end
		elseif next(at.groups) then
			return
		end
	end
	local ready = 0 -- when the last objective can be finished
	for _, first in pairs(groups) do
		if not first then return end
		ready = math.max(ready, first)
	end
	if objectives == 0 then
		-- Only a delivery fits here. If it ends where it starts there must be something to do
		-- in between that the data doesn't describe.
		if not legs.handIn then return end
		for _, a in ipairs(starts) do
			for _, b in ipairs(ends) do
				if a[1] == b[1] and math.abs(a[2] - b[2]) < 30 and math.abs(a[3] - b[3]) < 30 then return end
			end
		end
	end
	if not legs.handIn then return ready end
	local last
	for _, e in ipairs(ends) do _, last = Passes(legs, e[1], e[2], e[3], nil, last) end
	-- It must be handed in after it's done, give or take the width of the route.
	if last and last >= ready - legs.width then return objectives > 0 and ready or last end
end

local function Value(q)
	if RT.focus == "xp" then return ns.browser.XP(q.record) end
	if RT.focus == "money" then
		local money = ns.browser.Money(q.record)
		if not money then ns.browser.Want(q.record) end
		return money
	end
	local best
	local _, gear = ns.map.Places(q.id)
	for item, level in (gear or ""):gmatch("(%d+):(%d+)") do
		local gain = RT.Upgrade(tonumber(item), tonumber(level))
		if gain and (not best or gain > best) then best = gain end
	end
	return best or 0
end

-- Quests for the route, best first. The ones I already have are listed too, with
-- q.state "have". Second result: whether part of the route had to be left out.
function RT.Find()
	local legs, length, broken = Legs(RT)
	local list = {}
	if length == 0 then return list, broken end
	for _, id in ipairs(ns.map.AllQuests()) do
		local r = ns.browser.Record(id)
		if r and r.mine and r.share and not C_QuestLog.IsQuestFlaggedCompleted(id) then
			local at = Fits(legs, id)
			if at then
				local q = ns.Preview(r)
				if (q.state == "ready" or q.state == "maybe" or q.state == "have") and ns.PassesFilter(q) then
					q.at, q.value = at, Value(q)
					-- nil means the game is still loading it
					if q.value ~= 0 then table.insert(list, q) end
				end
			end
		end
	end
	table.sort(list, function(a, b)
		if (a.state == "have") ~= (b.state == "have") then return b.state == "have" end
		if (a.value or 0) ~= (b.value or 0) then return (a.value or 0) > (b.value or 0) end
		if a.at ~= b.at then return a.at < b.at end
		return a.id < b.id
	end)
	return list, broken
end

---------------------------------------------------------------- following a route
-- The spots of a list that are close to the route, in world coordinates, with the first
-- moment (not before `after`) that the route passes one of them.
local function Along(legs, map, list, after, out)
	for _, p in ipairs(list) do
		local c, x, y = RT.ToWorld(map, p[1], p[2])
		if c then
			local first, last = Passes(legs, c, x, y)
			if first then
				local at = first >= after and first or last
				table.insert(out, { c = c, x = x, y = y })
				if not out.at or at < out.at then out.at = at end
			end
		end
	end
end

-- What to do for the quests in my log, in the order the route gets to it. Each step has an id,
-- kind "do" or "in" (hand in), key, at, and the spots where it can be done.
function RT.Steps(route)
	local legs, length = Legs(route)
	local steps = {}
	if length == 0 then return steps end
	for i = 1, (C_QuestLog.GetNumQuestLogEntries()) do
		local info = C_QuestLog.GetInfo(i)
		local id = info and not info.isHeader and info.questID
		if id and Fits(legs, id) then
			local groups, ready = {}, 0
			local complete = C_QuestLog.IsComplete(id)
			for map, at in pairs((ns.map.Places(id))) do
				for n, list in pairs(at.groups) do
					groups[n] = groups[n] or {}
					Along(legs, map, list, 0, groups[n])
				end
			end
			for n, spots in pairs(groups) do
				ready = math.max(ready, spots.at or 0)
				if not complete then
					table.insert(steps, { id = id, kind = "do", key = id .. ":" .. n, at = spots.at, spots = spots })
				end
			end
			local ends = {}
			for map, at in pairs((ns.map.Places(id))) do Along(legs, map, at.e, ready - legs.width, ends) end
			if ends.at then
				table.insert(steps, { id = id, kind = "in", key = id .. ":in", at = math.max(ends.at, ready), spots = ends })
			end
		end
	end
	table.sort(steps, function(a, b)
		if a.at ~= b.at then return a.at < b.at end
		if a.kind ~= b.kind then return a.kind == "do" end
		return a.key < b.key
	end)
	return steps
end

-- The best of a list that fit in one request and in my quest log.
function RT.Best(list)
	local ids, total = {}, 0
	local room = math.min(LIMIT, ns.FreeQuestSlots())
	for _, q in ipairs(list) do
		if #ids >= room then break end
		if q.state ~= "have" then
			table.insert(ids, q.id)
			total = total + (q.value or 0)
		end
	end
	return ids, total
end

function RT.ValueText(value)
	if not value then return "..." end
	if RT.focus == "money" then return ns.CoinText(value) end
	if RT.focus == "gear" then return ("+%d ilvl"):format(value) end
	return BreakUpLargeNumbers(value) .. " XP"
end
