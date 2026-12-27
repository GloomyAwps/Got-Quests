-- Areas. `area` is the game's area ID, used to read the localized name.
-- Levels are a guide for colouring only; the level filter uses each quest's own level.
local _, ns = ...

ns.zones = {
	{ name = "Zephras Isle", area = 16593, min = 1, max = 12 },
	{ name = "Dun Morogh", area = 1, min = 4, max = 12 },
	{ name = "Durotar", area = 14, min = 5, max = 10 },
	{ name = "Elwynn Forest", area = 12, min = 5, max = 10 },
	{ name = "Mulgore", area = 215, min = 5, max = 10 },
	{ name = "Teldrassil", area = 141, min = 5, max = 11 },
	{ name = "Tirisfal Glades", area = 85, min = 5, max = 12 },
	{ name = "Westfall", area = 40, min = 9, max = 18 },
	{ name = "Loch Modan", area = 38, min = 10, max = 18 },
	{ name = "Silverpine Forest", area = 130, min = 10, max = 20 },
	{ name = "The Barrens", area = 17, min = 10, max = 25 },
	{ name = "Darkshore", area = 148, min = 11, max = 19 },
	{ name = "Redridge Mountains", area = 44, min = 15, max = 25 },
	{ name = "Stonetalon Mountains", area = 406, min = 15, max = 25 },
	{ name = "Ashenvale", area = 331, min = 19, max = 30 },
	{ name = "Duskwood", area = 10, min = 19, max = 30 },
	{ name = "Wetlands", area = 11, min = 20, max = 30 },
	{ name = "Hillsbrad Foothills", area = 267, min = 20, max = 31 },
	{ name = "Thousand Needles", area = 400, min = 24, max = 35 },
	{ name = "Alterac Mountains", area = 36, min = 27, max = 39 },
	{ name = "Desolace", area = 405, min = 30, max = 39 },
	{ name = "Arathi Highlands", area = 45, min = 30, max = 40 },
	{ name = "Stranglethorn Vale", area = 33, min = 30, max = 44 },
	{ name = "Dustwallow Marsh", area = 15, min = 36, max = 43 },
	{ name = "Swamp of Sorrows", area = 8, min = 36, max = 43 },
	{ name = "Riverglades", area = 16591, min = 36, max = 44 },
	{ name = "Badlands", area = 3, min = 36, max = 45 },
	{ name = "Feralas", area = 357, min = 40, max = 50 },
	{ name = "Tanaris", area = 440, min = 40, max = 50 },
	{ name = "Shen'dralas", area = 16651, min = 40, max = 53 },
	{ name = "The Hinterlands", area = 47, min = 41, max = 49 },
	{ name = "Azshara", area = 16, min = 42, max = 55 },
	{ name = "Searing Gorge", area = 51, min = 43, max = 48 },
	{ name = "Blasted Lands", area = 4, min = 46, max = 55 },
	{ name = "Western Plaguelands", area = 28, min = 46, max = 57 },
	{ name = "Felwood", area = 361, min = 47, max = 54 },
	{ name = "Un'Goro Crater", area = 490, min = 48, max = 55 },
	{ name = "Burning Steppes", area = 46, min = 50, max = 59 },
	{ name = "Deadwind Pass", area = 41, min = 50, max = 60 },
	{ name = "Eastern Plaguelands", area = 139, min = 54, max = 59 },
	{ name = "Silithus", area = 1377, min = 55, max = 59 },
	{ name = "Winterspring", area = 618, min = 55, max = 60 },
	{ name = "Mount Hyjal", area = 616, min = 60, max = 60 },
}

local byName = {}
for _, z in ipairs(ns.zones) do byName[ns.Normalize(z.name)] = z end

local function Localized(z)
	if z.localName == nil then
		local name = z.area and C_Map.GetAreaInfo(z.area)
		z.localName = name and name ~= "" and name or z.name
	end
	return z.localName
end

function ns.ZoneName(value)
	local z = byName[ns.Normalize(value)]
	return z and Localized(z) or value
end

-- Areas missing from the list (cities, for example) still work by their own name.
function ns.ZoneMatches(value, normalizedHeader)
	local want = ns.Normalize(value)
	if want == "" then return false end
	local z = byName[want]
	return normalizedHeader == want or (z ~= nil and normalizedHeader == ns.Normalize(Localized(z)))
end

-- The listed name for a zone as the game shows it, so all languages ask for the same thing.
function ns.ZoneKey(shownName)
	local want = ns.Normalize(shownName)
	for _, z in ipairs(ns.zones) do
		if ns.Normalize(z.name) == want or ns.Normalize(Localized(z)) == want then return z.name end
	end
end
