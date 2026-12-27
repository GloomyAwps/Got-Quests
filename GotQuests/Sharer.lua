-- Share my own quests with the group. Works with everyone, whether or not they have the
-- addon: they get the game's normal quest window.
local _, ns = ...

local WAIT = 25      -- seconds to give people to answer a quest window
local MAX_TRIES = 3

local S = { active = false }
ns.sharer = S
local queue, current, accepted, sent, nextAt

local function Finish(message)
	S.active, current = false, nil
	S.status = message or ("Shared %d quests, accepted %d times."):format(sent, accepted)
	ns.Print(S.status)
	if ns.Refresh then ns.Refresh() end
end

function S.Stop() if S.active then Finish("Stopped sharing.") end end

function S.Start(target)
	if S.active then return end
	if not IsInGroup() or IsInRaid() then return ns.Print("Join a party first to share your quests.") end
	if ns.requester.Active() then return ns.Print("Wait for your request to finish first.") end
	queue, accepted, sent, nextAt = {}, 0, 0, 0
	for _, q in ipairs(ns.ShareableFor(target)) do table.insert(queue, { id = q.id, tries = 0 }) end
	if #queue == 0 then return ns.Print("You have no quests to share for that.") end
	S.active, S.target = true, target
end

local function Push(item, now)
	local index = C_QuestLog.GetLogIndexForQuestID(item.id)
	if not index or not C_QuestLog.IsPushableQuest(item.id) then return end
	current, item.waiting, item.again = item, {}, false
	for i = 1, GetNumSubgroupMembers() do
		local unit = "party" .. i
		if UnitExists(unit) and UnitIsConnected(unit) then
			local names = ns.NamesOf(unit)
			names.apart = ns.Layer.Apart(unit) == "LAYER"
			table.insert(item.waiting, names)
		end
	end
	item.deadline, item.tries = now + WAIT, item.tries + 1
	if item.tries == 1 then sent = sent + 1 end
	S.status = ("Sharing %s (%d left)"):format(ns.QuestTitle(item.id), #queue)
	QuestLogPushQuest(index)
end

local function OnGameText(text)
	if not current then return end
	for i, names in ipairs(current.waiting) do
		local code = ns.ShareResult(text, names)
		if code then
			table.remove(current.waiting, i)
			if code == "OK" then
				accepted = accepted + 1
			elseif code == "BUSY" or code == "FAR" or code == "DEAD" then
				current.again = true
			end
			return
		end
	end
end
ns.On("CHAT_MSG_SYSTEM", OnGameText)
ns.On("UI_INFO_MESSAGE", function(_, text) OnGameText(text) end)
ns.On("UI_ERROR_MESSAGE", function(_, text) OnGameText(text) end)

ns.Timer.NewTicker(0.5, function()
	if not S.active then return end
	local now = GetTime()
	if not IsInGroup() then return Finish("Your group ended, so sharing stopped.") end
	if current then
		if #current.waiting > 0 and now < current.deadline then return end
		-- No answer from someone on another layer: they may have switched by the next try.
		for _, names in ipairs(current.waiting) do
			if names.apart then current.again = true end
		end
		-- Someone was busy or out of range: try that quest again after the others.
		if current.again and current.tries < MAX_TRIES then table.insert(queue, current) end
		nextAt = now + (current.again and 4 or 1)
		current = nil
	end
	if now < nextAt then return end
	local item = table.remove(queue, 1)
	if not item then return Finish() end
	Push(item, now)
	if ns.Refresh then ns.Refresh() end
end)
