-- Ask for quests in ordinary chat, for when nobody nearby has the addon.
local _, ns = ...

local COOLDOWN = 30
local lastAt = {} -- [place] = time

local MAX_LENGTH = 255

-- A real quest link, clickable for everyone. Forever only accepts links for quests outside
-- your own log when the level is 0; it adds the right color itself.
local function Link(id)
	return ("|cffffff00|Hquest:%d:0|h[%s]|h|r"):format(id, ns.QuestTitle(id))
end

-- The game throws a message away without a word when it doesn't like something in it, so we
-- check whether it really appeared, and otherwise make the next one simpler:
-- 1 = links to all quests, 2 = one link, 3 = names without links.
local SIMPLEST = 3
local function Style() return ns.db.chatStyle or 1 end

-- "[A], [B] and 2 more", using at most `room` characters. Links are never cut in half,
-- because the game refuses to send a broken one.
local function Links(ids, room)
	local all = {}
	for id in ids:gmatch("%d+") do
		id = tonumber(id)
		table.insert(all, Style() < SIMPLEST and Link(id) or "[" .. ns.QuestTitle(id) .. "]")
	end
	for count = Style() == 2 and 1 or #all, 1, -1 do
		local text
		if count < #all then
			text = table.concat(all, ", ", 1, count) .. (" and %d more"):format(#all - count)
		elseif count == 1 then
			text = all[1]
		else
			text = table.concat(all, ", ", 1, count - 1) .. " and " .. all[count]
		end
		if #text <= room then return text end
	end
	return "some quests"
end

function ns.ChatMessage(target)
	local min, max = target.min or 0, target.max or 0
	if target.kind == "L" or target.kind == "Q" then
		local ending = (target.forName and " for " .. target.forName or "") .. " with me please?"
		local start = "Can anyone nearby share "
		return start .. Links(target.value, MAX_LENGTH - #start - #ending) .. ending
	end
	local levels = ""
	if min > 0 or max > 0 then
		levels = (" level %d-%d"):format(min > 0 and min or 1, max > 0 and max or 60)
	end
	if target.kind == "T" then
		return ('Can anyone nearby share the quest "%s" with me please?'):format(target.value)
	elseif target.kind == "A" then
		return ("Can anyone nearby share%s quests with me please?"):format(levels)
	end
	return ("Can anyone nearby share%s quests for %s with me please?"):format(levels, ns.TargetName(target))
end

-- Places I can talk right now, as { { value, label }, ... } for a menu.
function ns.ChatPlaces()
	local out = {}
	local list = { GetChannelList() } -- id, name, disabled, id, name, disabled, ...
	for i = 1, #list, 3 do
		local id, name, disabled = list[i], list[i + 1], list[i + 2]
		if not disabled and not ns.net.Ours(name) then
			table.insert(out, { "CHANNEL:" .. id, id .. ". " .. name })
		end
	end
	table.insert(out, { "SAY", "Say" })
	table.insert(out, { "YELL", "Yell" })
	if IsInGroup() then table.insert(out, { "PARTY", "Party" }) end
	if IsInGuild() then table.insert(out, { "GUILD", "Guild" }) end
	return out
end

local waiting -- { place, linked } while checking whether our message appeared
ns.chatResult = "not used" -- for bug reports

local EVENTS = { SAY = "SAY", YELL = "YELL", PARTY = "PARTY", GUILD = "GUILD", CHANNEL = "CHANNEL" }
for kind in pairs(EVENTS) do
	ns.On("CHAT_MSG_" .. kind, function(...)
		local guid = select(12, ...)
		if not waiting or waiting.kind ~= kind or ns.IsSecret(guid) or guid ~= UnitGUID("player") then return end
		lastAt[waiting.place] = GetTime()
		ns.chatResult = ("%s arrived, style %d"):format(kind, waiting.style)
		waiting = nil
	end)
end
ns.On("CHAT_MSG_PARTY_LEADER", function(...)
	if waiting and waiting.kind == "PARTY" and select(12, ...) == UnitGUID("player") then
		lastAt.PARTY, waiting = GetTime(), nil
	end
end)
ns.On("ADDON_ACTION_BLOCKED", function(addon)
	if waiting and addon == "GotQuests" then waiting.blocked = true end
end)

local function Check(sent)
	if waiting ~= sent then return end
	waiting = nil
	ns.chatResult = ("%s did not arrive, style %d%s"):format(sent.kind, sent.style, sent.blocked and ", blocked" or "")
	if sent.linked and not sent.blocked and sent.style < SIMPLEST then
		ns.db.chatStyle = sent.style + 1
		ns.Print("The game didn't let that message through. Click again to send a simpler one.")
	else
		ns.Print("The game isn't letting addons talk in chat right now. Try another place, or ask yourself.")
	end
end

-- Must be called straight from a click: the game doesn't let addons talk by themselves.
function ns.AskInChat(target, place)
	local now = GetTime()
	if waiting then return end
	if C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown() then
		return ns.Print("The game doesn't let addons talk in chat during this fight.")
	end
	local before = lastAt[place]
	if before and now - before < COOLDOWN then
		return ns.Print("You just asked there. Give people a moment to answer (%d seconds).", math.ceil(COOLDOWN - (now - before)))
	end
	local channel = place:match("^CHANNEL:(%d+)$")
	local message = ns.ChatMessage(target)
	local sent = { place = place, kind = channel and "CHANNEL" or place, style = Style(), linked = message:find("|Hquest:", 1, true) ~= nil }
	waiting = sent
	C_ChatInfo.SendChatMessage(message, sent.kind, nil, channel and tonumber(channel) or nil)
	ns.Timer.After(3, function() Check(sent) end)
end

-- One-click button for asking the people around me, addon or not: left-click says it,
-- right-click yells it further. getTarget() returns what to ask for, or nil.
function ns.AskNearbyButton(parent, width, height, getTarget)
	local b = ns.Theme.Button(parent, "Ask nearby", width, height)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, which)
		local target = getTarget()
		if not target then return ns.Print("Pick a dungeon, area or quest first.") end
		ns.AskInChat(target, which == "RightButton" and "YELL" or "SAY")
	end)
	b:HookScript("OnEnter", function(self)
		local target = getTarget()
		if not target then return end
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText("Ask nearby")
		GameTooltip:AddLine("For people without the addon.", 1, 1, 1, true)
		GameTooltip:AddLine(ns.ChatMessage(target), 0.6, 0.9, 0.85, true)
		GameTooltip:AddLine("Left-click: say", 0.62, 0.72, 0.78)
		GameTooltip:AddLine("Right-click: yell, to reach further", 0.62, 0.72, 0.78)
		GameTooltip:Show()
	end)
	b:HookScript("OnLeave", function() GameTooltip:Hide() end)
	return b
end
