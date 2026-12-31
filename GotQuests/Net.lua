-- Addon-to-addon messages.
-- Everyone with the addon sits in two hidden chat channels. Forever currently refuses addon
-- messages on such channels, but whispers work, so the channels are mainly used to see who
-- is online, and each of them gets the request as a whisper. Friends and guild members are
-- asked directly as well, in case the list is empty. If a channel does deliver (we hear our
-- own echo), a big crowd is reached that way.
-- Two channels, because the game sometimes refuses one of them (full, or locked by someone),
-- and players who end up in different channels can't see each other. The other two are only
-- for when both are refused. Everything after the first request is always a direct whisper.
local _, ns = ...

local PREFIX = "GotQuests"
local SEP = "^"
local ROSTER_LIMIT = 60 -- most players whispered per request
local SEEN_FOR = 14400 -- seconds we count someone as online without hearing that they left
local SMALL = 20        -- up to this many are always whispered, even when the channel works

local net = { queue = {}, seen = {} }
local rooms = {}
for i, suffix in ipairs({ "", "b", "c", "d" }) do
	rooms[i] = { name = "GotQuestsNet" .. suffix, spare = i > 2, tries = 0, echoes = {} }
end
ns.net = net

---------------------------------------------------------------- names
-- The way whispers want a name: "First Surname", without a link, rank marks or realm.
function net.CleanName(name)
	if type(name) ~= "string" or ns.IsSecret(name) then return end
	name = name:match("|h%[?(.-)%]?|h") or name
	name = strtrim((name:gsub("^[%s@%*#]+", "")))
	local first, rest = name:match("^([^%-]+)%-(.+)$")
	-- "First-Surname" stays; anything after a full name, or with a digit in it, is a realm.
	if first and (first:find(" ") or rest:find("%d") or rest == (GetNormalizedRealmName and GetNormalizedRealmName())) then
		name = first
	end
	if name ~= "" then return name end
end

local function MyName()
	local name, surname = UnitName("player")
	return (surname and surname ~= "") and (name .. " " .. surname) or name
end

local function IsMe(name) return name == MyName() or name == (UnitName("player")) end

---------------------------------------------------------------- sending
-- The game lets only about one message a second through once we've sent a few, so the order
-- matters: 1 = part of a share under way, 2 = asking around, 3 = saying hello, 4 = channels.
local function Push(item)
	item.rank = item.rank or 1
	local at = #net.queue + 1
	while at > 1 and net.queue[at - 1].rank > item.rank do at = at - 1 end
	table.insert(net.queue, at, item)
end

-- How many players are still to be asked, and forget about the rest of them.
function net.Asking()
	local n = 0
	for _, item in ipairs(net.queue) do if item.rank == 2 then n = n + 1 end end
	return n
end
function net.StopAsking()
	for i = #net.queue, 1, -1 do
		if net.queue[i].rank == 2 and net.queue[i].request then table.remove(net.queue, i) end
	end
end

local whispered = {} -- [name] = time, to recognise "no such player" answers

local function Pump()
	local now = GetTime()
	if net.holdUntil and now < net.holdUntil then return end
	local item = net.queue[1]
	if not item then return end
	if ns.Locked() then
		-- Don't deliver stale messages afterwards.
		if now - item.at > 30 then table.remove(net.queue, 1) end
		return
	end
	table.remove(net.queue, 1)
	if item.dist == "CHANNEL" and ns.Restricted() then return end
	local target = item.target
	if item.dist == "CHANNEL" then
		target = net.ChannelIndex(item.room)
		if not target then return end
	end
	if item.dist == "BNET" then
		local send = C_BattleNet and C_BattleNet.SendGameData or BNSendGameData
		return send(target, PREFIX, item.msg)
	end
	if item.dist == "WHISPER" then whispered[target] = now end
	local result = C_ChatInfo.SendAddonMessage(PREFIX, item.msg, item.dist, target)
	local R = Enum.SendAddonMessageResult
	if result == R.AddonMessageThrottle or result == R.ChannelThrottle then
		item.tries = (item.tries or 0) + 1
		net.holdUntil = now + 1.5
		-- Channel messages rarely arrive anyway: never let them hold up the whispers.
		if item.dist == "CHANNEL" then
			if item.tries <= 3 then Push(item) end
		elseif item.tries <= (item.dist == "WHISPER" and 15 or 5) then
			table.insert(net.queue, 1, item)
		end
	end
end

local function Encode(...)
	local parts = { ... }
	for i, v in ipairs(parts) do parts[i] = tostring(v):gsub("%^", "") end
	return table.concat(parts, SEP)
end

local function Hello(name, back)
	Push({ msg = Encode("H", back), dist = "WHISPER", target = name, at = GetTime(), rank = 3 })
end

-- For things that can wait until more urgent messages are out.
function net.WhisperLater(target, ...)
	Push({ msg = Encode(...), dist = "WHISPER", target = target, at = GetTime(), rank = 3 })
end
function net.Waiting()
	local n = 0
	for _, item in ipairs(net.queue) do if item.rank == 3 then n = n + 1 end end
	return n
end

function net.Whisper(target, ...)
	Push({ msg = Encode(...), dist = "WHISPER", target = target, at = GetTime() })
end

function net.Party(...)
	if IsInGroup() and not IsInRaid() then
		Push({ msg = Encode(...), dist = IsInGroup(LE_PARTY_CATEGORY_INSTANCE) and "INSTANCE_CHAT" or "PARTY", at = GetTime() })
	end
end

---------------------------------------------------------------- channels
local function Ours(name)
	return type(name) == "string" and name:find("^GotQuests") ~= nil
end
net.Ours = Ours

-- Number of one of our channels, or of any of them; nil when we aren't in it.
function net.ChannelIndex(room)
	for _, r in ipairs(room and { room } or rooms) do
		local index = GetChannelName(r.name)
		if index and index > 0 then return index end
	end
end

local function Join(room)
	if net.ChannelIndex(room) then return end
	room.tries = room.tries + 1
	-- One that keeps refusing is only asked now and then.
	if room.tries > 5 and room.tries % 10 ~= 0 then return end
	JoinTemporaryChannel(room.name)
end

local joining
local function StayJoined()
	if ns.Restricted() or joining then return end
	joining = true
	-- One at a time: the game limits how quickly channels can be joined.
	local function Next(i)
		if i > #rooms or ns.Restricted() then
			joining = false
			return
		end
		local room = rooms[i]
		if not room.spare then
			Join(room)
		elseif net.ChannelIndex(rooms[1]) or net.ChannelIndex(rooms[2]) then
			if net.ChannelIndex(room) then LeaveChannelByName(room.name) end
			return Next(i + 1)
		elseif not net.ChannelIndex() then
			Join(room)
		end
		ns.Timer.After(3, function() Next(i + 1) end)
	end
	Next(1)
end

-- Versions before 0.19.10 also joined a channel per zone, and a /reload stays in it.
local function LeaveOld()
	local old = {}
	for i = 1, GetNumDisplayChannels() or 0 do
		local name = GetChannelDisplayInfo(i)
		if type(name) == "string" and name:find("^GotQuestsZ") then table.insert(old, name) end
	end
	for _, name in ipairs(old) do LeaveChannelByName(name) end
end

-- For bug reports: which channels we are in and how the last search for players went.
function net.Describe()
	local out = {}
	for i, room in ipairs(rooms) do
		if not room.spare or room.tries > 0 then
			table.insert(out, ("%d %s%s"):format(i, net.ChannelIndex(room) and "in" or "out",
				(room.tries > 1 or room.notice) and (" (tries %d, %s)"):format(room.tries, room.notice or "no reason") or ""))
		end
	end
	return ("channels %s; %s"):format(table.concat(out, ", "), net.found or "not searched yet")
end

-- Whispers don't reach everyone in the channel: players on other rulesets are in it too.
local gone = {} -- [name] = time a whisper bounced
local function Unreachable(name)
	return gone[name] and GetTime() - gone[name] < 600
end

-- Other addon users we know are in the lobby, from join notices and messages.
local function Seen(name)
	name = net.CleanName(name)
	if name and not IsMe(name) then
		net.seen[name], gone[name] = GetTime(), nil
		if ns.db then ns.db.known[name] = time() end
	end
	return name
end

local lists = {}
local function AddTo(list, name, remembered)
	name = net.CleanName(name)
	if not name then return end
	if not remembered then list.answered = true end
	if not IsMe(name) and not list.known[name] and not Unreachable(name) then
		list.known[name] = true
		table.insert(list.names, name)
	end
end

-- The Channels window's member list. (ListChannelByName is blocked for addons on Forever.)
-- Selecting a channel there asks the server for its members; CHANNEL_ROSTER_UPDATE answers.
local function DisplayIndex(name)
	for i = 1, GetNumDisplayChannels() or 0 do
		local shown, header = GetChannelDisplayInfo(i)
		if not header and type(shown) == "string" and shown:lower() == name:lower() then return i end
	end
end

local function AskMembers(list)
	-- Not while the player is using that window: it would change their selection.
	if ChannelFrame and ChannelFrame:IsShown() then return end
	local i = DisplayIndex(list.room)
	list.row = i
	if i then SetSelectedDisplayChannel(i) end
end

local function ReadMembers(list)
	local i = DisplayIndex(list.room)
	local count = i and select(5, GetChannelDisplayInfo(i)) -- nil until the server answered
	if not count then return end
	list.members = count
	for n = 1, math.min(count, 500) do
		local name = C_ChatInfo.GetChannelRosterInfo(i, n)
		if n == 1 then list.first = name == nil and "empty" or ns.IsSecret(name) and "secret" or "ok" end
		AddTo(list, name)
	end
end

-- Read who is in one channel, then call done(list).
local LIST_WAIT = 5
local function ReadRoom(room, list, done)
	list.room, list.fresh, list.answered = room.name, false, false
	local waited = 0
	lists[list] = true
	AskMembers(list)
	local function Step()
		waited = waited + 0.5
		ReadMembers(list)
		-- Without an answer yet, what we read may be left over from last time.
		if list.answered and (list.fresh or waited >= 2) or waited >= LIST_WAIT then
			lists[list] = nil
			table.insert(list.log, ("%s members, name %s, row %s of %s, answer %s"):format(tostring(list.members),
				list.first or "none", tostring(list.row), tostring(GetNumDisplayChannels()), list.fresh and "yes" or "no"))
			return done()
		end
		if waited == 2.5 then AskMembers(list) end
		ns.Timer.After(0.5, Step)
	end
	ns.Timer.After(0.5, Step)
end

-- Read all channels we are in, then call done(names, answered) without myself.
local function ReadRooms(done)
	local list = { names = {}, known = {}, log = {} }
	local answered = false
	local function Next(i)
		local room = rooms[i]
		if room and net.ChannelIndex(room) then
			list.members, list.first, list.row = nil, nil, nil
			return ReadRoom(room, list, function()
				answered = answered or list.answered
				Next(i + 1)
			end)
		elseif room then
			return Next(i + 1)
		end
		for name, at in pairs(net.seen) do
			if GetTime() - at > SEEN_FOR then net.seen[name] = nil else AddTo(list, name, true) end
		end
		-- No names in here: it ends up in bug reports.
		net.found = ("found %d (%s, window %s)"):format(#list.names, #list.log > 0 and table.concat(list.log, " / ") or "no channel",
			ChannelFrame and ChannelFrame:IsShown() and "open" or "closed")
		done(list.names, answered)
	end
	Next(1)
end

ns.On("CHANNEL_ROSTER_UPDATE", function(index)
	for list in pairs(lists) do
		if DisplayIndex(list.room) == index then
			list.fresh = true
			ReadMembers(list)
		end
	end
end)

-- How many other players are online with the addon. Kept in net.online; nil when unknown.
function net.Count(done)
	if ns.Restricted() then return end
	if not net.ChannelIndex() and GetTime() < (net.joinBy or 1e9) then
		-- Just logged in: the channel is joined a few seconds later.
		if not net.counting then
			net.counting = true
			ns.Timer.After(3, function()
				net.counting = false
				net.Count(done)
			end)
		end
		return
	end
	if net.started and not net.ChannelIndex() then StayJoined() end -- dropped out
	ReadRooms(function(names, answered)
		net.online = (answered or #names > 0 or net.ChannelIndex()) and #names or nil
		net.onlineAt = GetTime()
		ns.online.Update(names, answered)
		if done then done() end
	end)
end

-- Friends who are online, whether or not they have the addon: the message is invisible
-- to those who don't. Calls add(name) or, for Battle.net friends, addAccount(id, name).
local function EachFriend(add, addAccount)
	for i = 1, C_FriendList.GetNumFriends and C_FriendList.GetNumFriends() or 0 do
		local info = C_FriendList.GetFriendInfoByIndex(i)
		if info and info.connected then add(net.CleanName(info.name)) end
	end
	if not (C_BattleNet and C_BattleNet.GetFriendNumGameAccounts and BNGetNumFriends) then return end
	for i = 1, BNGetNumFriends() or 0 do
		for n = 1, C_BattleNet.GetFriendNumGameAccounts(i) or 0 do
			local game = C_BattleNet.GetFriendGameAccountInfo(i, n)
			if game and game.isOnline and game.clientProgram == (BNET_CLIENT_WOW or "WoW")
				and game.wowProjectID == WOW_PROJECT_ID and game.gameAccountID then
				addAccount(game.gameAccountID, net.CleanName(game.characterName))
			end
		end
	end
end

-- Send to everyone we can reach. onWait(seconds) says how long until all of it is sent; it
-- is called right away with the longest it can take, and again once the lists are read.
function net.Broadcast(onWait, pick, ...)
	local msg = Encode(...)
	local request = (...) == "R"
	local sent, count = {}, 0
	local function whisper(name)
		if not name or sent[name] or IsMe(name) or Unreachable(name) then return end
		sent[name], count = true, count + 1
		Push({ msg = msg, dist = "WHISPER", target = name, at = GetTime(), rank = 2, request = request })
	end

	-- `pick` knows who has what: begin with those, and leave out who has nothing.
	if pick then
		for _, name in ipairs(pick.first) do whisper(name) end
		for name in pairs(pick.skip) do sent[name] = true end
	end
	-- People we know of don't have to wait for the lists.
	local accounts = {}
	if IsInGuild() then Push({ msg = msg, dist = "GUILD", at = GetTime(), rank = 2, request = request }) end
	EachFriend(whisper, function(id, name) table.insert(accounts, { id = id, name = name }) end)
	-- Battle.net messages don't carry a character name, so say who to answer.
	for _, a in ipairs(accounts) do
		if not (a.name and sent[a.name]) then
			count = count + 1
			Push({ msg = "B" .. SEP .. MyName() .. SEP .. msg, dist = "BNET", target = a.id, at = GetTime(), rank = 2, request = request })
		end
	end
	for name, at in pairs(net.seen) do
		if count < ROSTER_LIMIT and GetTime() - at < SEEN_FOR then whisper(name) end
	end

	if onWait then onWait(2 * LIST_WAIT + 1) end
	ReadRooms(function(names)
		if not (net.ChannelWorks() and #names > SMALL) then
			for i = 1, #names do
				if count >= ROSTER_LIMIT then break end
				local j = math.random(i, #names) -- random sample when the channel is large
				names[i], names[j] = names[j], names[i]
				whisper(names[i])
			end
		end
		-- The channels last: sending there fails on Forever and must not delay the whispers.
		for _, room in ipairs(rooms) do
			if room.works ~= false and net.ChannelIndex(room) then
				room.echoes[msg] = true
				Push({ msg = msg, dist = "CHANNEL", room = room, at = GetTime(), rank = 4 })
				ns.Timer.After(4, function()
					if room.echoes[msg] then room.echoes[msg], room.works = nil, false end -- never came back
				end)
			end
		end
		net.found = net.found .. (", asked %d"):format(count)
		if onWait then onWait(net.Asking() * 0.2 + math.max(0, (net.holdUntil or 0) - GetTime())) end
	end)
end

-- Low-priority notice; skipped when channels are not usable.
function net.BroadcastIfCheap(...)
	for _, room in ipairs(rooms) do
		if room.works and net.ChannelIndex(room) then
			return Push({ msg = Encode(...), dist = "CHANNEL", room = room, at = GetTime(), rank = 4 })
		end
	end
end

-- true: a channel delivers our messages, false: none does, nil: not known yet
function net.ChannelWorks()
	local works
	for _, room in ipairs(rooms) do
		if net.ChannelIndex(room) and room.works ~= nil then works = works or room.works end
	end
	return works
end

-- Which of our channels a chat event is about. The plain name can be missing after a failed
-- join; then there is only "5. Name" or the bare name.
local function RoomOf(channelName, baseName)
	if ns.IsSecret(channelName) or ns.IsSecret(baseName) then return end
	local name = type(baseName) == "string" and baseName ~= "" and baseName or type(channelName) == "string" and channelName:gsub("^%d+%.%s*", "") or ""
	for _, room in ipairs(rooms) do
		if room.name:lower() == name:lower() then return room end
	end
end
-- The player typed /chatlist
ns.On("CHAT_MSG_CHANNEL_LIST", function(text, _, _, _, _, _, _, _, baseName)
	if ns.IsSecret(text) or not RoomOf(nil, baseName) then return end
	for name in text:gmatch("[^,]+") do Seen(name) end
end)
ns.On("CHAT_MSG_CHANNEL_JOIN", function(_, name, _, _, _, _, _, _, baseName)
	name = RoomOf(nil, baseName) and Seen(name)
	if not name or IsMe(name) then return end
	-- The newcomer can't always read who is here, so a few of us say hello.
	local count = 0
	for _ in pairs(net.seen) do count = count + 1 end
	if math.random() * count < 8 then
		ns.Timer.After(1 + math.random() * 6, function()
			if net.seen[name] then Hello(name, 0) end
		end)
	end
end)
ns.On("CHAT_MSG_CHANNEL_LEAVE", function(_, name, _, _, _, _, _, _, baseName)
	name = RoomOf(nil, baseName) and net.CleanName(name)
	if name then net.seen[name] = nil end
end)

ns.On("CHAT_MSG_CHANNEL_NOTICE", function(what, _, _, channelName, _, _, _, _, baseName)
	local room = not ns.IsSecret(what) and RoomOf(channelName, baseName)
	if not room then return end
	if what == "NOT_ALLOWED_IN_CHANNEL" then
		room.works, room.echoes = false, {} -- addon messages are refused here: don't try again
	elseif what == "YOU_CHANGED" or what == "YOU_JOINED" then
		room.tries, room.notice = 1, nil
	else
		room.notice = tostring(what)
	end
end)

-- Someone locked our channel. Without this the game asks the player for a password.
ns.On("CHANNEL_PASSWORD_REQUEST", function(name)
	local room = RoomOf(name)
	if not room then return end
	room.notice = "PASSWORD"
	local function Hide() if StaticPopup_Hide then StaticPopup_Hide("CHAT_CHANNEL_PASSWORD", name) end end
	Hide()
	ns.Timer.After(0, Hide)
end)

-- "No player named X is currently playing" after one of our whispers: X just logged off.
local function Gone(text)
	if type(text) ~= "string" or ns.IsSecret(text) or not ERR_CHAT_PLAYER_NOT_FOUND_S then return end
	for name, at in pairs(whispered) do
		if GetTime() - at > 6 then
			whispered[name] = nil
		elseif text == ERR_CHAT_PLAYER_NOT_FOUND_S:gsub("%%s", function() return name end) then
			net.seen[name], gone[name] = nil, GetTime()
			return true
		end
	end
	return false
end
ns.On("CHAT_MSG_SYSTEM", Gone)

-- Keep our channel's housekeeping out of the chat window.
local addFilter = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or ChatFrame_AddMessageEventFilter
if addFilter then
	addFilter("CHAT_MSG_CHANNEL_NOTICE", function(_, _, _, _, _, channelName, _, _, _, _, baseName)
		return Ours(baseName) or RoomOf(channelName, baseName) ~= nil
	end)
	addFilter("CHAT_MSG_SYSTEM", function(_, _, text) return Gone(text) end)
end

---------------------------------------------------------------- receiving
net.handlers = {}

local function Handle(sender, dist, text)
	local fields = { strsplit(SEP, text) }
	local fn = net.handlers[fields[1]]
	if fn then fn(sender, dist, unpack(fields, 2)) end
end

ns.On("CHAT_MSG_ADDON", function(prefix, text, dist, sender, _, _, _, channel)
	if prefix ~= PREFIX or ns.IsSecret(text) or ns.IsSecret(sender) then return end
	sender = net.CleanName(sender)
	if not sender then return end
	if dist == "CHANNEL" then
		for _, room in ipairs(rooms) do
			if room.echoes[text] and (not Ours(channel) or channel:lower() == room.name:lower()) then
				room.echoes[text], room.works = nil, true
				return
			end
		end
	end
	if IsMe(sender) and dist ~= "WHISPER" then return end
	Seen(sender)
	Handle(sender, dist, text)
end)

-- From a Battle.net friend: "B^First Surname^" and then an ordinary message. Only questions
-- come this way; the answers are whispers.
ns.On("BN_CHAT_MSG_ADDON", function(prefix, text)
	if prefix ~= PREFIX or ns.IsSecret(text) then return end
	local name, rest = text:match("^B%^([^%^]+)%^([RW]%^.+)$")
	if name and not IsMe(name) then Handle(name, "BNET", rest) end
end)

-- H: hello, I have the addon too. With 1 they'd like a hello back.
local greeted = {}
net.handlers.H = function(sender, dist, back)
	if dist ~= "WHISPER" or back ~= "1" or (greeted[sender] and GetTime() - greeted[sender] < 30) then return end
	greeted[sender] = GetTime()
	Hello(sender, 0)
end

-- Keep the 100 players we heard from last, so the saved settings stay small.
local function TidyKnown()
	local names = {}
	for name, at in pairs(ns.db.known) do
		if time() - at > 3 * 86400 then ns.db.known[name] = nil else table.insert(names, name) end
	end
	table.sort(names, function(a, b) return ns.db.known[a] > ns.db.known[b] end)
	for i = 101, #names do ns.db.known[names[i]] = nil end
end
ns.On("PLAYER_LOGOUT", TidyKnown)

-- After a login or /reload: ask the people we met lately, newest first, whether they're here.
local function SayHello()
	TidyKnown()
	local names = {}
	for name in pairs(ns.db.known) do table.insert(names, name) end
	table.sort(names, function(a, b) return ns.db.known[a] > ns.db.known[b] end)
	for i, name in ipairs(names) do
		if i <= 30 and not IsMe(name) then Hello(name, 1) end
	end
end

ns.On("PLAYER_LOGIN", function()
	C_ChatInfo.RegisterAddonMessagePrefix(PREFIX)
	net.joinBy = GetTime() + 40
	ns.Timer.NewTicker(0.2, Pump)
	-- Wait so General, Trade and the rest keep their usual channel numbers.
	ns.Timer.After(12, function()
		net.started = true
		LeaveOld()
		StayJoined()
		SayHello()
		ns.Timer.NewTicker(60, StayJoined)
	end)
end)
