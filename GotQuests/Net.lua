-- Addon-to-addon messages.
-- Requests go out on hidden chat channels: one per zone, and one shared lobby that reaches
-- everyone, because group members can share quests at any distance. The game limits how
-- many players fit in a channel, so a full one overflows into GotQuests...b, c and d.
-- Forever has at times silently dropped
-- addon messages on custom channels, so we listen for our own echo; without one,
-- we read the channel's member list and whisper the request to them instead.
-- Everything after the first request is always a direct addon whisper.
local _, ns = ...

local PREFIX = "GotQuests"
local SUFFIXES = { "", "b", "c", "d" }
local SEP = "^"
local ROSTER_LIMIT = 60

local net = { queue = {}, echoes = {} }
local rooms = { zone = { try = 1 }, lobby = { try = 1, want = "GotQuestsNet" } }
ns.net = net

---------------------------------------------------------------- sending
local function Push(item) table.insert(net.queue, item) end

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
	local result = C_ChatInfo.SendAddonMessage(PREFIX, item.msg, item.dist, target)
	local R = Enum.SendAddonMessageResult
	if result == R.AddonMessageThrottle or result == R.ChannelThrottle then
		item.tries = (item.tries or 0) + 1
		net.holdUntil = now + 1.5
		if item.tries <= (item.dist == "WHISPER" and 15 or 5) then table.insert(net.queue, 1, item) end
	end
end

local function Encode(...)
	local parts = { ... }
	for i, v in ipairs(parts) do parts[i] = tostring(v):gsub("%^", "") end
	return table.concat(parts, SEP)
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

function net.ChannelIndex(room)
	local name = rooms[room or "zone"].name
	local index = name and GetChannelName(name)
	if index and index > 0 then return index end
end

-- Join a room, moving on to the next overflow channel when one won't let us in.
local function Join(key, attempts)
	local room = rooms[key]
	if not room.want or room.joining or net.ChannelIndex(key) then return end
	local want, name = room.want, room.want .. SUFFIXES[room.try]
	room.joining = true
	JoinTemporaryChannel(name)
	ns.Timer.After(3, function()
		room.joining = false
		local index = GetChannelName(name)
		if room.want ~= want then -- changed zone meanwhile
			if index and index > 0 then LeaveChannelByName(name) end
			return Join(key)
		end
		if index and index > 0 then
			room.name = name
			return
		end
		room.name = nil
		room.try = room.try % #SUFFIXES + 1
		if (attempts or 1) < #SUFFIXES then Join(key, (attempts or 1) + 1) end
	end)
end

local function UpdateZone()
	if ns.Restricted() then return end
	local want = "GotQuestsZ" .. ns.MyMap()
	local room = rooms.zone
	if room.want ~= want then
		if room.name then LeaveChannelByName(room.name) end
		room.want, room.name, room.try = want, nil, 1
	end
	Join("zone")
	Join("lobby")
end

function net.Describe()
	return ("zone=%s, lobby=%s"):format(rooms.zone.name or "none", rooms.lobby.name or "none")
end

-- Read who is in some of our channels, then call done(names) without myself.
local lists = {}
local function ReadRooms(keys, done)
	local list = { names = {}, seen = {}, rooms = {} }
	for _, key in ipairs(keys) do
		if net.ChannelIndex(key) then list.rooms[rooms[key].name:lower()] = rooms[key].name end
	end
	lists[list] = true
	net.listingUntil = GetTime() + 5
	for _, name in pairs(list.rooms) do ListChannelByName(name) end
	ns.Timer.After(1.2, function()
		lists[list] = nil
		done(list.names)
	end)
end

-- How many other players are online with the addon. Kept in net.online; nil when unknown.
function net.Count(done)
	if ns.Restricted() or not net.ChannelIndex("lobby") then return end
	ReadRooms({ "lobby" }, function(names)
		net.online, net.onlineAt = #names, GetTime()
		if done then done() end
	end)
end

-- Send to everyone we can reach: my zone, plus the lobby when `everywhere` is set.
-- onFallback(count) runs if we had to whisper.
function net.Broadcast(everywhere, onFallback, ...)
	local msg = Encode(...)
	local use = everywhere and { "zone", "lobby" } or { "zone" }
	local function viaRoster()
		ReadRooms(use, function(names)
			local count = math.min(#names, ROSTER_LIMIT)
			for i = 1, count do
				local j = math.random(i, #names) -- random sample when the channel is large
				names[i], names[j] = names[j], names[i]
				Push({ msg = msg, dist = "WHISPER", target = names[i], at = GetTime() })
			end
			if onFallback then onFallback(count) end
		end)
	end
	if net.channelWorks == false then return viaRoster() end
	net.echoes[msg] = true
	for _, key in ipairs(use) do Push({ msg = msg, dist = "CHANNEL", room = key, at = GetTime() }) end
	ns.Timer.After(2.5, function()
		if net.echoes[msg] then -- never came back
			net.echoes[msg] = nil
			net.channelWorks = false
			viaRoster()
		end
	end)
end

-- Low-priority notice; skipped when channels are not usable.
function net.BroadcastIfCheap(...)
	if not net.channelWorks then return end
	for _, key in ipairs({ "zone", "lobby" }) do
		if net.ChannelIndex(key) then
			Push({ msg = Encode(...), dist = "CHANNEL", room = key, at = GetTime() })
		end
	end
end

ns.On("CHAT_MSG_CHANNEL_LIST", function(text, _, _, _, _, _, _, _, baseName)
	if not Ours(baseName) or ns.IsSecret(text) then return end
	local me, surname = UnitName("player")
	local full = (surname and surname ~= "") and (me .. " " .. surname) or me
	for name in text:gmatch("[^,]+") do -- long lists arrive as several lines
		name = name:gsub("^[%s@%*#]+", ""):gsub("%s+$", "")
		if name ~= "" and name ~= me and name ~= full then
			for list in pairs(lists) do
				if list.rooms[baseName:lower()] and not list.seen[name] then
					list.seen[name] = true
					table.insert(list.names, name)
				end
			end
		end
	end
end)

-- Keep our channel's housekeeping out of the chat window.
local addFilter = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or ChatFrame_AddMessageEventFilter
if addFilter then
	addFilter("CHAT_MSG_CHANNEL_NOTICE", function(_, _, _, _, _, _, _, _, _, _, baseName)
		return Ours(baseName)
	end)
	addFilter("CHAT_MSG_CHANNEL_LIST", function(_, _, _, _, _, _, _, _, _, _, baseName)
		return Ours(baseName) and GetTime() < (net.listingUntil or 0)
	end)
end

---------------------------------------------------------------- receiving
net.handlers = {}

ns.On("CHAT_MSG_ADDON", function(prefix, text, dist, sender)
	if prefix ~= PREFIX or ns.IsSecret(text) or ns.IsSecret(sender) then return end
	if dist == "CHANNEL" and net.echoes[text] then
		net.echoes[text], net.channelWorks = nil, true
		return
	end
	local fields = { strsplit(SEP, text) }
	local fn = net.handlers[fields[1]]
	if fn then fn(sender, dist, unpack(fields, 2)) end
end)

ns.On("PLAYER_LOGIN", function()
	C_ChatInfo.RegisterAddonMessagePrefix(PREFIX)
	ns.Timer.NewTicker(0.2, Pump)
	-- Wait so General, Trade and the rest keep their usual channel numbers.
	ns.Timer.After(12, function()
		net.started = true
		UpdateZone()
		ns.Timer.NewTicker(60, UpdateZone)
	end)
end)

ns.On("ZONE_CHANGED_NEW_AREA", function()
	if net.started then ns.Timer.After(3, UpdateZone) end
end)
