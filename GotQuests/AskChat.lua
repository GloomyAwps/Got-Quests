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

-- "[A], [B] and 2 more", using at most `room` characters. Links are never cut in half,
-- because the game refuses to send a broken one.
local function Links(ids, room)
	local all = {}
	for id in ids:gmatch("%d+") do table.insert(all, Link(tonumber(id))) end
	for count = #all, 1, -1 do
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

-- Must be called straight from a click: the game doesn't let addons talk by themselves.
function ns.AskInChat(target, place)
	local now = GetTime()
	local before = lastAt[place]
	if before and now - before < COOLDOWN then
		return ns.Print("You just asked there. Give people a moment to answer (%d seconds).", math.ceil(COOLDOWN - (now - before)))
	end
	lastAt[place] = now
	local channel = place:match("^CHANNEL:(%d+)$")
	C_ChatInfo.SendChatMessage(ns.ChatMessage(target), channel and "CHANNEL" or place, nil, tonumber(channel))
end

-- One-click button for asking the people around me, addon or not: left-click says it,
-- right-click yells it further. getTarget() returns what to ask for, or nil.
function ns.AskNearbyButton(parent, width, height, getTarget)
	local b = ns.Theme.Button(parent, "Ask nearby", width, height)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, which)
		local target = getTarget()
		if target then ns.AskInChat(target, which == "RightButton" and "YELL" or "SAY") end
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
