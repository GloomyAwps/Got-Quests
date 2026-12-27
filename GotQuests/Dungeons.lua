-- Dungeon list. `map` is the instance map ID, used to read the localized name.
-- `areas` are the game's area IDs that the dungeon's quests are filed under.
-- Levels are a guide for sorting and colouring only; nothing is blocked by them.
local _, ns = ...

ns.dungeons = {
	{ key = "RFC",  name = "Ragefire Chasm", map = 389, areas = { 2437 }, min = 9,  max = 19 },
	{ key = "HOT",  name = "Hall of Thanes", areas = { 16919 }, min = 11, max = 19 },
	{ key = "DM",   name = "The Deadmines", map = 36, areas = { 1581 }, min = 14, max = 24 },
	{ key = "ROL",  name = "Ruins of Lordaeron", areas = { 16611 }, min = 15, max = 24 },
	{ key = "WC",   name = "Wailing Caverns", map = 43, areas = { 718 }, min = 15, max = 24 },
	{ key = "SFK",  name = "Shadowfang Keep", map = 33, areas = { 209 }, min = 18, max = 28 },
	{ key = "BFD",  name = "Blackfathom Deeps", map = 48, areas = { 719 }, min = 21, max = 30 },
	{ key = "STK",  name = "The Stockade", map = 34, alias = { "The Stockades", "Stormwind Stockade" }, areas = { 717 }, min = 22, max = 30 },
	{ key = "EXC",  name = "Excavation Site", alias = { "Wetlands Excavation Site", "Excavation Site: Wetlands" }, areas = { 16732 }, min = 24, max = 31 },
	{ key = "GNO",  name = "Gnomeregan", map = 90, areas = { 721, 133 }, min = 25, max = 38 },
	{ key = "RFK",  name = "Razorfen Kraul", map = 47, areas = { 491, 1717 }, min = 25, max = 34 },
	{ key = "DAL",  name = "City of Dalaran", alias = { "Dalaran" }, areas = { 16544 }, min = 26, max = 34 },
	{ key = "SM",   name = "Scarlet Monastery", map = 189, areas = { 796 }, min = 26, max = 45 },
	{ key = "TDC",  name = "The Drowned City", areas = { 16550 }, min = 30, max = 43 },
	{ key = "RFD",  name = "Razorfen Downs", map = 129, areas = { 722 }, min = 35, max = 44 },
	{ key = "ULD",  name = "Uldaman", map = 70, areas = { 1337, 1517 }, min = 37, max = 47 },
	{ key = "KDS",  name = "Krol'dok Stronghold", areas = { 16842, 17780 }, min = 37, max = 47 },
	{ key = "ZF",   name = "Zul'Farrak", map = 209, areas = { 1176, 978 }, min = 40, max = 50 },
	{ key = "MAR",  name = "Maraudon", map = 349, areas = { 2100 }, min = 41, max = 50 },
	{ key = "ST",   name = "Sunken Temple", map = 109, alias = { "The Temple of Atal'Hakkar" }, areas = { 1477, 1417 }, min = 46, max = 54 },
	{ key = "ALC",  name = "Alcaz Prison", alias = { "Alcaz Island Prison" }, areas = { 16620 }, min = 48, max = 53 },
	{ key = "BRD",  name = "Blackrock Depths", map = 230, areas = { 1584, 1585 }, min = 50, max = 60 },
	{ key = "DIRE", name = "Dire Maul", map = 429, areas = { 2557 }, min = 52, max = 60 },
	{ key = "BRS",  name = "Blackrock Spire", map = 229, alias = { "Lower Blackrock Spire", "Upper Blackrock Spire" }, areas = { 1583 }, min = 54, max = 60 },
	{ key = "SCH",  name = "Scholomance", map = 289, areas = { 2057 }, min = 54, max = 60 },
	{ key = "STR",  name = "Stratholme", map = 329, areas = { 2017 }, min = 54, max = 60 },
	{ key = "BMH",  name = "Blackmaw Hold", areas = { 16554 }, min = 55, max = 60 },
	{ key = "SHT",  name = "Shaper's Terrace", areas = { 16667 }, min = 58, max = 60 },
}

-- Lowercase, drop punctuation and a leading "the" so spelling variants still match.
function ns.Normalize(s)
	s = (s or ""):gsub("\226\128\153", ""):lower():gsub("['%-%.,:!%?]", ""):gsub("%s+", " ")
	s = s:gsub("^%s+", ""):gsub("%s+$", ""):gsub("^the ", "")
	return s
end

ns.dungeonByKey = {}
for _, d in ipairs(ns.dungeons) do ns.dungeonByKey[d.key] = d end

-- Built on first use, because localized names are not ready while files load.
local function Prepare(d)
	if d.headers then return end
	d.headers, d.mentions = {}, {}
	local function add(name, mention)
		local n = ns.Normalize(name)
		if n == "" then return end
		d.headers[n] = true
		if mention then table.insert(d.mentions, n) end
	end
	add(d.name, true)
	local localized = d.map and GetRealZoneText(d.map)
	if localized and localized ~= "" then
		add(localized, true)
		d.localName = localized
	end
	for _, a in ipairs(d.alias or {}) do add(a) end
	for _, id in ipairs(d.areas) do add(C_Map.GetAreaInfo(id)) end
end

function ns.DungeonName(d)
	Prepare(d)
	return d.localName or d.name
end

-- target.kind: "D" dungeon key, "Z" area name, "A" any area, "T" free text, "Q" one quest ID,
-- "L" several quest IDs separated by commas (target.label is what to call them),
-- "P" a loop drawn on the map page.
-- target.min / target.max: optional quest level range (0 = no limit).
function ns.TargetName(target)
	if target.kind == "D" then
		local d = ns.dungeonByKey[target.value]
		return d and ns.DungeonName(d) or target.value
	elseif target.kind == "Z" then
		return ns.ZoneName(target.value)
	elseif target.kind == "P" then
		return ns.LoopName(target.value)
	elseif target.kind == "A" then
		return "Any area"
	elseif target.kind == "L" then
		return target.label or "chosen"
	elseif target.kind == "Q" then
		return ns.QuestTitle(tonumber(target.value) or 0)
	end
	return target.value
end

-- Does a quest (header it is filed under, title, objective text) belong to the target?
function ns.TargetMatches(target, header, title, objectives, id)
	if target.kind == "Q" then return id == tonumber(target.value) end
	if target.kind == "L" then return ("," .. target.value .. ","):find("," .. id .. ",", 1, true) ~= nil end
	if target.kind == "P" then return ns.InLoop(target.value, id) end
	header = ns.Normalize(header)
	if target.kind == "D" then
		local d = ns.dungeonByKey[target.value]
		if not d then return false end
		Prepare(d)
		if d.headers[header] then return true end
		-- Lead-up quests are filed under a zone but name the dungeon in their objectives.
		objectives = ns.Normalize(objectives)
		for _, name in ipairs(d.mentions) do
			if objectives:find(name, 1, true) then return true end
		end
		return false
	end
	if target.kind == "A" then return true end
	if target.kind == "Z" then return ns.ZoneMatches(target.value, header) end
	local want = ns.Normalize(target.value)
	if #want < 3 then return false end
	return header:find(want, 1, true) ~= nil or ns.Normalize(title):find(want, 1, true) ~= nil
end
