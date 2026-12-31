-- The receiving side: ask, choose helpers, invite, collect quests one at a time.
local _, ns = ...
local net = ns.net

local COLLECT = 6            -- seconds to gather offers
local PUSH_TIMEOUT = 8       -- seconds to wait for a shared quest to show up
local MAX_TRIES = 3
local RETRY_FAR = 6          -- seconds before trying someone who was out of range
local SESSION_LIMIT = 900
local STALLED = 60           -- give up when nothing at all has happened for this long
local STALLED_LAYER = 180    -- longer when someone is about to change layers
local AGAIN = 10             -- seconds between requests

local R = {}
ns.requester = R
local req                    -- current (or last finished) request
local counter = 0
local token = ("%x"):format(math.random(0x10000, 0xfffff))

local FAIL = {
	LOW = "Your level is too low", HIGH = "Your level is too high",
	PRE = "Needs an earlier quest first", CLASS = "Wrong class", RACE = "Wrong race or faction",
	DONE = "Already completed", REP = "Reputation doesn't fit", NO = "Can't be shared with you",
	TIME = "No response", LEFT = "Helper left", ZONE = "Helper is in another zone",
	ROOM = "No room in your group", LEADER = "You must be group leader to invite",
	FULL = "Your quest log is full", NOPE = "Declined",
	RULES = "Helper plays by different server rules", INSIDE = "Not in your party",
}
-- Reasons that could well be gone next time, so the quest can be asked for again.
local RETRY = { TIME = true, LEFT = true, ZONE = true, ROOM = true, LEADER = true, FULL = true, NOPE = true,
	RULES = true, Stopped = true }

function R.Get() return req end

-- A helper in my group who is on another layer, with their name.
function R.WaitingFor()
	if not R.Active() then return end
	for _, h in pairs(req.helpers) do
		if h.state == "joined" and h.apart and h.stuck then return ns.UnitByGUID(h.guid), h.sender end
	end
end

function R.Active() return req ~= nil and req.state ~= "done" end

local function Status(text)
	req.status = text
	if ns.Refresh then ns.Refresh() end
end

local function Fail(q, code)
	q.state, q.note, q.helper, q.again = "failed", FAIL[code] or code, nil, RETRY[code]
end

local function GroupSize()
	return IsInGroup() and GetNumGroupMembers() or 1
end

local function CanInvite()
	return not IsInInstance() and (not IsInGroup() or UnitIsGroupLeader("player"))
end

local function Finish(message)
	if not R.Active() then return end
	local got, total, hidden = 0, 0, 0
	for _, q in pairs(req.quests) do
		if q.state == "filtered" then
			hidden = hidden + 1
		else
			total = total + 1
			if q.state == "got" then got = got + 1 elseif q.state ~= "failed" then
				local note = q.note
				Fail(q, "Stopped")
				q.note = note or q.note -- "Too far away" says more than "Stopped"
			end
		end
	end
	req.state, req.current, req.endedAt = "done", nil, GetTime()
	net.StopAsking()
	for _, h in pairs(req.helpers) do
		if h.state == "joined" or h.state == "invited" then
			net.Whisper(h.sender, "D", req.id, ns.db.release and 1 or 0)
		end
	end
	message = message or (total > 0 and ("Finished: %d of %d quests received."):format(got, total))
		or (hidden > 0 and ("%d quests found, but none meet your XP or gold minimum."):format(hidden))
		or req.inside and "Nobody in your party has quests you need here."
		or net.online == 0 and GetTime() - net.onlineAt < 180 and "Couldn't find anyone else with Got Quests? online. Keep looking tells you when someone has these."
		or "Nobody had these. Press Keep looking to be told when someone does."
	Status(message)
	ns.Print(message)
end
R.Finish = Finish

-- Seconds until another request may start.
function R.Wait()
	return req and math.max(0, math.ceil(AGAIN - (GetTime() - req.started))) or 0
end

function R.Start(target)
	if R.Active() then return ns.Print("A request is already running.") end
	if ns.Locked() then return ns.Print("Requests can't be sent during boss fights or PvP matches.") end
	local inside = (IsInInstance()) and true or false
	if inside and not IsInGroup() then
		return ns.Print("Inside a dungeon you can only ask your own party, and you're not in one.")
	end
	if IsInRaid() then return ns.Print("Quest requests don't work in a raid group.") end
	if target.kind == "A" and (target.min or 0) == 0 and (target.max or 0) == 0 then
		return ns.Print("Set a quest level range to search every area.")
	end
	if ns.FreeQuestSlots() == 0 then return ns.Print("Your quest log is full. Make some room first.") end
	local now = GetTime()
	if R.Wait() > 0 then return ns.Print("Please wait a few seconds between requests.") end

	counter = counter + 1
	req = { id = token .. counter, target = target, state = "searching", started = now,
		inside = inside, collectUntil = now + COLLECT, helpers = {}, quests = {} }
	local mine = req
	local fields = { "R", ns.VERSION, req.id, target.kind, target.value:sub(1, (target.kind == "L" or target.kind == "P") and 150 or 60),
		target.min or 0, target.max or 0, ns.MyMap(), UnitGUID("player") }
	net.Party(unpack(fields))
	if CanInvite() and GroupSize() < 5 then
		net.Broadcast(function(seconds)
			if req == mine and req.state == "searching" then
				req.collectUntil = GetTime() + seconds + COLLECT
			end
		end, ns.online.Pick(target), unpack(fields))
	end
	Status(inside and ("Asking your party for %s quests..."):format(ns.TargetName(target))
		or target.kind == "A" and "Looking for players with quests in your level range..."
		or "Looking for players with " .. ns.TargetName(target) .. " quests...")
end

local function Usable(h)
	if h.state == "joined" or h.state == "invited" then return true end
	if h.state ~= "offered" then return false end
	if h.grouped then return true end
	return CanInvite() and (h.near or not ns.db.sameZone)
end

-- Give every open quest to a helper, using as few extra players as possible.
local function Plan()
	local slots = 5 - GroupSize()
	for _, h in pairs(req.helpers) do
		if h.chosen and h.state ~= "joined" and not h.grouped then slots = slots - 1 end
	end
	while true do
		local best, bestScore
		for _, h in pairs(req.helpers) do
			if Usable(h) and (h.chosen or h.grouped or slots > 0) then
				local n = 0
				for id in pairs(h.ids) do
					local q = req.quests[id]
					if q.state == "found" and not q.helper then n = n + 1 end
				end
				if n > 0 then
					local score = n + ((h.grouped or h.chosen) and 1000 or 0) + (h.auto and 0.5 or 0) + (h.near and 0.25 or 0)
					if not best or score > bestScore then best, bestScore = h, score end
				end
			end
		end
		if not best then break end
		if not best.chosen then
			best.chosen = true
			if best.grouped then best.state = "joined" else slots = slots - 1 end
		end
		for id in pairs(best.ids) do
			local q = req.quests[id]
			if q.state == "found" and not q.helper then q.helper = best end
		end
	end
	for id, q in pairs(req.quests) do
		if q.state == "found" and not q.helper then
			local code = "LEFT"
			for _, h in pairs(req.helpers) do
				if h.ids[id] and h.why then code = h.why end
				if h.ids[id] and h.state == "offered" then
					code = IsInInstance() and "INSIDE" or not CanInvite() and "LEADER" or (ns.db.sameZone and not h.near) and "ZONE" or "ROOM"
				end
			end
			Fail(q, code)
		end
	end
end

local function Drop(h, why)
	h.state, h.why = "gone", why
	for _, q in pairs(req.quests) do
		if q.helper == h and q.state ~= "got" and q.state ~= "failed" then
			q.helper, q.state = nil, "found"
		end
	end
	if req.current and req.current.helper == nil then req.current = nil end
	Plan()
end

local function Invite(now)
	local waiting
	for _, h in pairs(req.helpers) do
		if h.state == "invited" then
			if ns.UnitByGUID(h.guid) then
				h.state = "joined"
			elseif now > h.deadline then
				return Drop(h)
			else
				waiting = true
			end
		elseif h.state == "joined" then
			local unit = ns.UnitByGUID(h.guid)
			if not unit then return Drop(h) end
			local before = h.apart
			h.apart = ns.Layer.Apart(unit)
			if h.apart == "RULES" and h.stuck then
				-- Sharing failed and we could never meet outside a dungeon, so let them go.
				net.Whisper(h.sender, "D", req.id, 1)
				return Drop(h, "RULES")
			end
			-- Just arrived on my layer: give the world a moment to settle.
			if before and not h.apart then
				h.stuck = nil
				h.retryAt = now + 3
			end
		end
	end
	-- The first invite has to be accepted before the game allows more.
	if waiting and not IsInGroup() then return end
	local needed = {}
	for _, q in pairs(req.quests) do
		if q.state == "found" and q.helper then needed[q.helper] = true end
	end
	for _, h in pairs(req.helpers) do
		if h.chosen and h.state == "offered" and needed[h] then
			h.state, h.deadline = "invited", now + (h.auto and 20 or 45)
			C_PartyInfo.InviteUnit(h.sender)
			if not IsInGroup() then return end
		end
	end
end

local function NextQuest(now)
	local cur = req.current
	if cur then
		if now < cur.deadline then return end
		req.current = nil
		if cur.helper and cur.helper.apart then
			-- Not a failed try: this helper can't reach me from another layer, so wait for that.
			cur.state, cur.helper.stuck = "found", true
			return
		end
		cur.tries = cur.tries + 1
		if cur.tries >= MAX_TRIES then Fail(cur, "TIME") else cur.state, cur.retryAt = "found", now + 2 end
	end
	if req.pauseUntil and now < req.pauseUntil then return end
	if ns.FreeQuestSlots() == 0 then
		return Finish("Your quest log is full. Make room and request again for the rest.")
	end
	local pick
	for _, q in pairs(req.quests) do
		if q.state == "found" and q.helper and q.helper.state == "joined" and not (q.helper.apart and q.helper.stuck) and now >= (q.retryAt or 0)
			and now >= (q.helper.retryAt or 0) and (not pick or q.id < pick.id) then
			pick = q
		end
	end
	if pick then
		pick.state, pick.note, pick.deadline = "sharing", nil, now + PUSH_TIMEOUT
		req.current = pick
		net.Whisper(pick.helper.sender, "S", req.id, pick.id)
	end
end

-- Apply the XP and gold minimums. Runs all the time, so changing them mid-request works.
local function Filter()
	local restored
	for _, q in pairs(req.quests) do
		if q.state == "found" or q.state == "filtered" then
			local pass = ns.PassesFilter(q, req.target)
			if q.state == "found" and not pass then
				q.state, q.helper = "filtered", nil
			elseif q.state == "filtered" and pass then
				q.state, restored = "found", true
			end
		end
	end
	return restored
end

-- O: a helper lists what they can share
net.handlers.O = function(sender, _, reqID, map, auto, guid, ids)
	if not R.Active() or reqID ~= req.id or not ids then return end
	-- A long list arrives as several messages from the same helper.
	local h = req.helpers[sender] or { sender = sender, guid = guid, auto = auto == "1", ids = {}, state = "offered",
		near = tonumber(map) == ns.MyMap(), grouped = ns.UnitByGUID(guid) ~= nil }
	req.helpers[sender] = h
	for id, level, xp, money in ids:gmatch("(%d+):(%d+):(%d+):(%d+)") do
		id = tonumber(id)
		if ns.NeedQuest(id) then
			h.ids[id] = true
			req.quests[id] = req.quests[id] or { id = id, state = "found", tries = 0,
				level = tonumber(level), xp = tonumber(xp), money = tonumber(money) }
			ns.Rewards(req.quests[id]) -- start loading its real rewards
			ns.browser.Learn(id, true) -- the helper's game says it can be shared
			-- Don't bother anyone for a quest the game would refuse to give me.
			local record = ns.browser.Record(id)
			local before = record and ns.browser.ChainBefore(record)[1]
			local barrier = record and not before and ns.browser.Barrier(record)
			if before then
				Fail(req.quests[id], "Finish " .. before.name .. " first")
			elseif barrier then
				Fail(req.quests[id], barrier)
			end
		end
	end
	-- Late answers still count: hand out whatever nobody else had.
	if req.state == "sharing" then
		Filter()
		Plan()
	end
	Status(req.status)
end

local function Tick()
	if not R.Active() then return end
	local now = GetTime()
	if now - req.started > SESSION_LIMIT then return Finish("Request timed out.") end
	-- Never sit there with the buttons greyed out when nothing is happening.
	local settled, waiting = 0, false
	for _, q in pairs(req.quests) do
		if q.state == "got" or q.state == "failed" then settled = settled + 1 end
	end
	local people = {}
	for name, h in pairs(req.helpers) do
		table.insert(people, name .. h.state .. tostring(h.apart) .. tostring(h.stuck))
		if h.state == "joined" and h.apart and h.stuck then waiting = true end
	end
	table.sort(people)
	local progress = req.state .. settled .. table.concat(people, ",")
	if ns.Locked() then
		req.progressAt = now -- waiting for a boss fight to end is fine
		req.collectUntil = math.max(req.collectUntil, now + 3)
		if req.current then req.current.deadline = now + PUSH_TIMEOUT end
		return Status("Paused until the fight is over.")
	end
	if progress ~= req.progress then req.progress, req.progressAt = progress, now end
	if now - req.progressAt > (waiting and STALLED_LAYER or STALLED) then
		return Finish("Nothing was happening, so the request ended. You can ask again.")
	end
	if req.state == "searching" then
		-- The game can slow down our messages; give the last one asked time to answer.
		-- With many players online, stop asking around once someone can help.
		if net.Asking() > 0 and now - req.started < (next(req.helpers) and 12 or 30) then
			req.collectUntil = math.max(req.collectUntil, now + 5)
		end
		if now < req.collectUntil then return Status(req.status) end
		net.StopAsking()
		net.BroadcastIfCheap("X", req.id)
		req.state = "sharing"
		Filter()
		Plan()
	elseif Filter() then
		Plan()
	end
	-- Quests picked up some other way also count.
	for id, q in pairs(req.quests) do
		if q.state ~= "got" and C_QuestLog.IsOnQuest(id) then
			q.state, q.note = "got", nil
			if req.current == q then req.current = nil end
		end
	end
	Invite(now)
	NextQuest(now)
	if not R.Active() then return end

	local open, far, invited, apart = 0, false, false, nil
	for _, q in pairs(req.quests) do
		if q.state == "found" or q.state == "sharing" then
			open = open + 1
			if q.helper and q.helper.state == "invited" then invited = true end
			if q.helper and q.helper.apart and q.helper.stuck then
				q.note, apart = "On another layer", q.helper
			elseif q.note == "On another layer" then
				q.note = nil
			end
			if q.note == "Too far away" and q.helper and (q.helper.retryAt or 0) > now then far = true end
		end
	end
	if open == 0 then return Finish() end
	Status(req.current and "Receiving quests..." or far and "Move closer to your helper to receive quests."
		or apart and (UnitIsGroupLeader("player") and ("Waiting for %s to switch to your layer..."):format(apart.sender)
			or ("%s is on another layer. Waiting for one of you to switch..."):format(apart.sender))
		or invited and "Waiting for helpers to join..." or "Receiving quests...")
end

-- P: a share failed on the helper's side
net.handlers.P = function(sender, _, reqID, quest, code)
	if not R.Active() or reqID ~= req.id then return end
	local q = req.quests[tonumber(quest) or 0]
	if not q or q ~= req.current or not q.helper or q.helper.sender ~= sender then return end
	req.current = nil
	local now = GetTime()
	if code == "FAR" and q.helper.apart then
		q.state, q.helper.stuck = "found", true
	elseif code == "FAR" then
		q.state, q.note, q.helper.retryAt = "found", "Too far away", now + RETRY_FAR
	elseif code == "BUSY" or code == "DEAD" then
		q.state, q.note, q.retryAt = "found", code == "BUSY" and "Close your open window" or "You are dead", now + 4
	elseif code == "HAVE" then
		q.state = "got"
	else
		Fail(q, code)
	end
	Status(req.status)
end

-- A quest offer opened. Accept it only if it is one we asked for.
ns.On("QUEST_DETAIL", function()
	if not R.Active() then return end
	local q = req.quests[GetQuestID() or 0]
	-- It may turn up late, after we moved on to another quest. An unanswered window would make
	-- us "busy" for every later share, so take any quest this request is still waiting for.
	if not q or (q.state ~= "sharing" and q.state ~= "found") then return end
	if QuestFlagsPVP() then
		q.note, q.deadline = "Flags you for PvP: accept it yourself", GetTime() + 30
		return Status(req.status)
	end
	if QuestGetAutoAccept and QuestGetAutoAccept() then
		AcknowledgeAutoAcceptQuest()
		CloseQuest()
	else
		AcceptQuest()
	end
end)

ns.On("QUEST_ACCEPTED", function(id)
	if not R.Active() or not req.quests[id] then return end
	local q = req.quests[id]
	q.state, q.note = "got", nil
	if req.current == q then
		req.current, req.pauseUntil = nil, GetTime() + 0.7
	end
	Status(req.status)
end)

ns.Timer.NewTicker(0.5, Tick)
