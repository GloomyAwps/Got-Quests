-- Got Quests?: shared helpers, settings and event plumbing.
local ADDON, ns = ...

ns.VERSION = 3 -- protocol version, bump when messages change incompatibly

-- Same as in the .toc. Kept here too because the game only rereads the .toc when it restarts,
-- and after a /reload this has to say what is really running.
ns.RELEASE = "0.20.1"

ns.LOGO = "Interface\\AddOns\\GotQuests\\Logo"

ns.defaults = {
	help = true,      -- answer other players' requests
	autoJoin = false, -- accept the invite automatically when helping
	asked = false,    -- has the player chosen whether to help strangers? No helping until then
	-- chatStyle: how plain a chat message must be for the game to let it through (AskChat.lua)
	money = {},       -- [questID] = gold reward in copper, for those not in QuestMoney.lua
	known = {},       -- [name] = when we last heard from this addon user, to say hello after a login
	sameZone = false, -- only invite helpers who are in my zone
	release = true,   -- let helpers go when my request is finished
	useMinXP = false, minXP = 0,          -- only quests worth at least this much XP
	useMinMoney = false, minMoney = 0,    -- same for money, in copper
	legend = true,    -- explain the name colors
	onlineOnly = false, -- only list quests someone online can share
	plain = false,    -- all names white instead of colored by progress
	sort = "progress",
	mapLabels = true, -- names and landmarks on the map page
	minimapAngle = 205, minimapHidden = false,
}

function ns.Print(msg, ...)
	if select("#", ...) > 0 then msg = msg:format(...) end
	print("|cffffd100Got Quests?|r " .. msg)
end

-- Midnight-era clients can hand addons "secret" strings that error when compared.
function ns.IsSecret(v)
	return issecretvalue ~= nil and issecretvalue(v)
end

-- Remember the addon's latest error for bug reports, then let the game show it as usual.
local shownAt = {} -- [message] = when it was last shown
local function OnError(message)
	if ns.db then
		ns.db.lastError = { text = tostring(message):sub(1, 400), time = date("%Y-%m-%d %H:%M"),
			version = ns.RELEASE }
	end
	-- Something that fails every second must not bury the player in the same error.
	local key, now = tostring(message), GetTime()
	if shownAt[key] and now - shownAt[key] < 300 then return end
	shownAt[key] = now
	geterrorhandler()(message)
end

function ns.Guarded(fn)
	return function(...)
		local args, n = { ... }, select("#", ...)
		local _, result = xpcall(function() return fn(unpack(args, 1, n)) end, OnError)
		return result
	end
end

-- Timers that record errors. Used everywhere instead of C_Timer.
ns.Timer = {
	After = function(seconds, fn) C_Timer.After(seconds, ns.Guarded(fn)) end,
	NewTicker = function(seconds, fn) return C_Timer.NewTicker(seconds, ns.Guarded(fn)) end,
}

-- Event registry: several files can listen to the same event.
local handlers = {}
local frame = CreateFrame("Frame")
function ns.On(event, fn)
	if not handlers[event] then
		handlers[event] = {}
		frame:RegisterEvent(event)
	end
	table.insert(handlers[event], ns.Guarded(fn))
end
frame:SetScript("OnEvent", function(_, event, ...)
	for _, fn in ipairs(handlers[event]) do fn(...) end
end)

-- Find a group member by GUID. Avoids names, which can have surnames on Forever.
function ns.UnitByGUID(guid)
	if not guid or not IsInGroup() or IsInRaid() then return nil end
	for i = 1, 4 do
		local unit = "party" .. i
		local g = UnitGUID(unit)
		if g and not ns.IsSecret(g) and g == guid then return unit end
	end
end

-- The zone or city I'm in. Caves and dungeons count as the zone around them.
function ns.MyMap()
	local map = C_Map.GetBestMapForUnit("player")
	while map do
		local info = C_Map.GetMapInfo(map)
		if not info or info.mapType <= 3 or (info.parentMapID or 0) == 0 then break end
		map = info.parentMapID
	end
	return map or 0
end

-- Is the game blocking addon messages altogether? It does during boss fights and PvP matches.
function ns.Locked()
	if C_ChatInfo.InChatMessagingLockdown() or C_InstanceEncounter.IsEncounterInProgress() then return true end
	local _, kind = IsInInstance()
	return kind == "pvp" or kind == "arena"
end

-- In a dungeon only my own party counts: no strangers, invites or hidden channels.
function ns.Restricted()
	return ns.Locked() or (IsInInstance()) and true or false
end

ns.On("ADDON_LOADED", function(name)
	if name ~= ADDON then return end
	GotQuestsDB = GotQuestsDB or {}
	-- Earlier versions thought sharing only worked nearby and saved this as on.
	if not GotQuestsDB.anyDistance then GotQuestsDB.sameZone, GotQuestsDB.anyDistance = nil, true end
	for k, v in pairs(ns.defaults) do
		if GotQuestsDB[k] == nil then GotQuestsDB[k] = v end
	end
	ns.db = GotQuestsDB
	ns.db.blocked = ns.db.blocked or {} -- [guid] = name
	ns.db.canShare = ns.db.canShare or {} -- [questID] = true/false, learned while playing
end)
