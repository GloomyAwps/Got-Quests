-- The giving side: answer requests, join the group, share the quest asked for.
local _, ns = ...
local net = ns.net

local OFFER_LIFETIME = 90    -- how long an offer lets the requester invite us
local HELP_LIFETIME = 900    -- give up on a request after 15 minutes
-- Limits on strangers, per 10 minutes: joins for one person, and automatic joins in total
local WINDOW, PER_PERSON, IN_TOTAL = 600, 3, 6

local offers = {}            -- [requestID] = { sender, guid, ids, at }
local lastOffer = {}         -- [sender] = time, so nobody can spam us
local helping                -- the offer we joined a group for
local helpedAt = {}          -- [guid] = times we joined them
local joins = {}             -- times of recent automatic joins

local function Known(guid)
	return C_FriendList.IsFriend(guid) or IsGuildMember(guid)
end

local function Reached(times, limit)
	if not times then return false end
	while times[1] and GetTime() - times[1] > WINDOW do table.remove(times, 1) end
	return #times >= limit
end

local function Available()
	local db = ns.db
	return db and db.asked and db.help and not IsInGroup() and not ns.Restricted()
		and not InCombatLockdown() and not UnitIsDeadOrGhost("player")
		and not (ns.requester and ns.requester.Active())
end

-- R: someone wants quests
net.handlers.R = function(sender, _, version, reqID, kind, value, min, max, map, guid)
	if tonumber(version) ~= ns.VERSION or not reqID or not value or not guid or offers[reqID] then return end
	if guid == UnitGUID("player") then return end
	local grouped = ns.UnitByGUID(guid) ~= nil
	if not grouped and not Available() then return end
	if not ns.db or not ns.db.help then return end
	if C_FriendList.IsIgnoredByGuid(guid) or ns.db.blocked[guid] then return end
	local now = GetTime()
	if not grouped and not Known(guid) then
		if Reached(helpedAt[guid], PER_PERSON) then return end
		if ns.db.autoJoin and Reached(joins, IN_TOTAL) then return end
	end
	if lastOffer[sender] and now - lastOffer[sender] < 8 then return end

	local target = { kind = kind, value = value, min = tonumber(min) or 0, max = tonumber(max) or 0 }
	local quests = ns.ShareableFor(target)
	if #quests == 0 then return end
	lastOffer[sender] = now
	offers[reqID] = { id = reqID, sender = sender, guid = guid, ids = {}, at = now,
		what = (kind == "A" or kind == "L") and "the" or ns.TargetName(target) }
	local offer = offers[reqID]

	-- Spread replies out; players in the same zone answer first.
	local near = tonumber(map) == ns.MyMap()
	local delay = grouped and 0 or (near and math.random() * 1.5 or 2 + math.random() * 2.5)
	ns.Timer.After(delay, function()
		if offer.cancelled or not (ns.UnitByGUID(guid) or Available()) then return end
		local head = { "O", reqID, ns.MyMap(), ns.db.autoJoin and 1 or 0, UnitGUID("player") }
		local headSize = #table.concat(head, "^") + 1
		local list, size = {}, headSize
		local function flush()
			if #list == 0 then return end
			head[6] = table.concat(list, ",")
			net.Whisper(sender, unpack(head))
			list, size = {}, headSize
		end
		-- Messages are limited to 255 characters, so long lists take several.
		for _, q in ipairs(quests) do
			local entry = ("%d:%d:%d:%d"):format(q.id, q.level, q.xp, q.money)
			if size + #entry + 1 > 250 then flush() end
			table.insert(list, entry)
			size = size + #entry + 1
			offer.ids[q.id] = true
		end
		flush()
		offer.at = GetTime()
	end)
end

-- W: someone is still looking for these quests. Only tell them; joining comes when they ask.
local told = {} -- [guid] = time
net.handlers.W = function(sender, _, version, id, ids, _, guid)
	if tonumber(version) ~= ns.VERSION or not ids or not guid or guid == UnitGUID("player") then return end
	if not Available() or C_FriendList.IsIgnoredByGuid(guid) or ns.db.blocked[guid] then return end
	if not Known(guid) and Reached(helpedAt[guid], PER_PERSON) then return end
	if told[guid] and GetTime() - told[guid] < 240 then return end
	local have = {}
	for _, q in ipairs(ns.ShareableFor({ kind = "L", value = ids })) do table.insert(have, q.id) end
	if #have == 0 then return end
	told[guid] = GetTime()
	ns.Timer.After(1 + math.random() * 8, function()
		if Available() then net.Whisper(sender, "V", id, table.concat(have, ",")) end
	end)
end

-- X: the requester has enough offers
net.handlers.X = function(sender, _, reqID)
	local offer = offers[reqID]
	if offer and offer.sender == sender and not next(offer.ids) then offer.cancelled = true end
end

ns.On("PARTY_INVITE_REQUEST", function(name, _, _, _, _, _, _, inviterGUID)
	if ns.IsSecret(inviterGUID) then return end
	for _, offer in pairs(offers) do
		if offer.guid == inviterGUID and next(offer.ids) and GetTime() - offer.at < OFFER_LIFETIME then
			helping = offer
			offer.joinedByInvite = true
			helpedAt[inviterGUID] = helpedAt[inviterGUID] or {}
			table.insert(helpedAt[inviterGUID], GetTime())
			ns.lastHelped = { guid = inviterGUID, name = name }
			if ns.db.autoJoin and not InCombatLockdown() and not ns.Restricted() then
				ns.Print("Joining %s to share %s quests.", name, offer.what)
				table.insert(joins, GetTime())
				AcceptGroup()
				-- Close the popup without it counting as a decline.
				ns.Timer.After(0, function()
					local popup = StaticPopup_FindVisible and StaticPopup_FindVisible("PARTY_INVITE")
					if popup then
						popup.inviteAccepted = 1
						StaticPopup_Hide("PARTY_INVITE")
					end
				end)
			else
				ns.Print("%s needs your %s quests. Accept the invite to share them.", name, offer.what)
			end
			return
		end
	end
end)

---------------------------------------------------------------- sharing
local pushing -- { offer, quest, name, short }

-- The game reports a failed share as text. Map each one to a code for the requester.
local reasons = {
	{ "ERR_QUEST_PUSH_ACCEPTED_S", "OK" }, { "ERR_QUEST_PUSH_DECLINED_S", "NOPE" },
	{ "ERR_QUEST_PUSH_TOO_FAR_S", "FAR" }, { "ERR_QUEST_PUSH_BUSY_S", "BUSY" },
	{ "ERR_QUEST_PUSH_DEAD_S", "DEAD" }, { "ERR_QUEST_PUSH_LOG_FULL_S", "FULL" },
	{ "ERR_QUEST_PUSH_LOW_LEVEL_S", "LOW" }, { "ERR_QUEST_PUSH_HIGH_LEVEL_S", "HIGH" },
	{ "ERR_QUEST_PUSH_PREREQUISITE_S", "PRE" }, { "ERR_QUEST_PUSH_CLASS_S", "CLASS" },
	{ "ERR_QUEST_PUSH_RACE_S", "RACE" }, { "ERR_QUEST_PUSH_ALREADY_DONE_S", "DONE" },
	{ "ERR_QUEST_PUSH_ONQUEST_S", "HAVE" }, { "ERR_QUEST_PUSH_LOW_FACTION_S", "REP" },
	{ "ERR_QUEST_PUSH_HIGH_FACTION_S", "REP" }, { "ERR_QUEST_PUSH_WRONG_FACTION_S", "RACE" },
	{ "ERR_QUEST_PUSH_INVALID_S", "NO" }, { "ERR_QUEST_PUSH_NOT_ALLOWED_S", "NO" },
}

-- Every way the game might write a group member's name.
function ns.NamesOf(unit)
	local name, surname = UnitName(unit)
	local names = { name }
	if surname and surname ~= "" then
		table.insert(names, name .. " " .. surname)
		table.insert(names, name .. "-" .. surname)
	end
	return names
end

-- What a line of game text says about sharing with this person, or nil.
function ns.ShareResult(text, names)
	if type(text) ~= "string" or ns.IsSecret(text) then return end
	for _, r in ipairs(reasons) do
		local fmt = _G[r[1]]
		if fmt then
			for _, name in ipairs(names) do
				if text == fmt:gsub("%%s", function() return name end) then return r[2] end
			end
		end
	end
end

local function OnGameText(text)
	if not pushing then return end
	local code = ns.ShareResult(text, pushing.names)
	if not code then return end
	if code == "OK" then pushing.offer.reached = true end -- layers aren't in the way
	if code ~= "OK" then net.Whisper(pushing.offer.sender, "P", pushing.offer.id, pushing.quest, code) end
	pushing = nil
end
ns.On("CHAT_MSG_SYSTEM", OnGameText)
ns.On("UI_INFO_MESSAGE", function(_, text) OnGameText(text) end)
ns.On("UI_ERROR_MESSAGE", function(_, text) OnGameText(text) end)

-- S: share this quest now
net.handlers.S = function(sender, _, reqID, quest)
	local offer = offers[reqID]
	quest = tonumber(quest)
	if not offer or offer.sender ~= sender or not quest or not offer.ids[quest] then return end
	local unit = ns.UnitByGUID(offer.guid)
	if not unit then return end
	local index = C_QuestLog.GetLogIndexForQuestID(quest)
	if not index or not C_QuestLog.IsPushableQuest(quest) then
		net.Whisper(sender, "P", reqID, quest, "NO")
		return
	end
	if ns.sharer and ns.sharer.active then
		net.Whisper(sender, "P", reqID, quest, "BUSY")
		return
	end
	local names = ns.NamesOf(unit)
	table.insert(names, sender)
	offer.at = GetTime()
	pushing = { offer = offer, quest = quest, names = names }
	QuestLogPushQuest(index)
end

-- D: finished, thank you
net.handlers.D = function(sender, _, reqID, release)
	local offer = offers[reqID]
	if not offer or offer.sender ~= sender then return end
	offers[reqID] = nil
	if helping ~= offer then return end
	helping, pushing = nil, nil
	if release == "1" and offer.joinedByInvite and ns.UnitByGUID(offer.guid) and not ns.Restricted() then
		ns.Print("All done, leaving the group. Thanks for helping!")
		C_PartyInfo.LeaveParty()
	end
end

ns.Timer.NewTicker(15, function()
	local now = GetTime()
	for id, offer in pairs(offers) do
		if now - offer.at > ((offer == helping or ns.UnitByGUID(offer.guid)) and HELP_LIFETIME or OFFER_LIFETIME * 2) then
			offers[id] = nil
			if helping == offer then helping = nil end
		end
	end
end)

---------------------------------------------------------------- blocking
function ns.Block(guid, name)
	ns.db.blocked[guid] = name
	ns.Print("%s is blocked. You won't answer their requests.", name)
end

function ns.Unblock(guid)
	local name = ns.db.blocked[guid]
	ns.db.blocked[guid] = nil
	if name then ns.Print("%s is no longer blocked.", name) end
end

-- The group member I joined to help, with their name and what they asked for. Nil once a
-- quest has reached them, because then it doesn't matter where they are.
function ns.HelpingUnit()
	if helping and helping.reached then return end
	local unit = helping and ns.UnitByGUID(helping.guid)
	if unit then return unit, (UnitName(unit)), helping.what == "the" and "" or helping.what .. " " end
end
