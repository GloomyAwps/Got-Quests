-- "Keep looking": quests nobody had yet. Every few minutes we quietly ask who has them, and
-- say so when someone does. Nobody is invited until the player presses Request now.
local _, ns = ...
local T = ns.Theme
local net = ns.net

local LIMIT = 20                -- most quests to look for at once
local EVERY = 300               -- seconds between questions
local EVERY_SLOW = 900          -- the same when hidden channels don't work and we have to whisper
local DAYS = 7                  -- stop looking after this long
local SNOOZE = 900              -- seconds to stay quiet after "Later"

local W = { nextAt = 0 }
ns.watch = W

local asked                     -- id of the latest question
local counter = 0
local found = {}                -- [questID] = { who = { [name] = true }, at = time }
local snoozed = {}              -- [questID] = time until which it isn't mentioned
local win

local function Mine()
	ns.db.watch = ns.db.watch or {}
	local me = UnitGUID("player")
	ns.db.watch[me] = ns.db.watch[me] or {}
	return ns.db.watch[me]
end

-- Quests being looked for. Ones I got in the meantime, or that are too old, drop out.
function W.List()
	local mine, out = Mine(), {}
	for id, since in pairs(mine) do
		if not ns.NeedQuest(id) or time() - since > DAYS * 86400 then
			mine[id] = nil
		else
			table.insert(out, id)
		end
	end
	table.sort(out)
	return out
end

function W.Has(id) return Mine()[id] ~= nil end

function W.Add(ids)
	local mine, room, added = Mine(), LIMIT - #W.List(), 0
	for _, id in ipairs(ids) do
		if not mine[id] and room > 0 then
			mine[id], room, added = time(), room - 1, added + 1
		end
	end
	if added > 0 then W.nextAt = math.min(W.nextAt, GetTime() + 5) end
	if room == 0 then ns.Print("You can look for %d quests at a time.", LIMIT) end
	return added
end

function W.Remove(id)
	Mine()[id], found[id] = nil, nil
	if ns.Refresh then ns.Refresh() end
end

function W.Clear()
	ns.db.watch[UnitGUID("player")], found = {}, {}
	if ns.Refresh then ns.Refresh() end
end

---------------------------------------------------------------- telling the player
local function Free()
	return not InCombatLockdown() and not ns.Restricted() and not ns.requester.Active()
end

local function Build()
	win = T.Window("GotQuestsFoundFrame", "Quests found!", 380, 200, "DIALOG")
	win:SetPoint("TOP", 0, -140)
	win:SetScript("OnHide", function() -- however it was closed
		for _, id in ipairs(win.ids or {}) do snoozed[id] = GetTime() + SNOOZE end
	end)
	win.text = T.Label(win.body, "", "small")
	win.text:SetPoint("TOPLEFT", 24, -38)
	win.text:SetWidth(332)
	win.text:SetJustifyH("LEFT")
	local function Option(label, x, primary, action)
		local b = T.Button(win.body, label, 106, 26, primary)
		b:SetPoint("TOPLEFT", x, -126)
		b:SetScript("OnClick", function()
			win:Hide()
			action()
		end)
		return b
	end
	win.now = Option("Request now", 24, true, function()
		ns.Request({ kind = "L", value = table.concat(win.ids, ","), label = "Quests you're looking for" })
	end)
	win.later = Option("Later", 137, false, function() end)
	win.stop = Option("Stop looking", 250, false, function()
		for _, id in ipairs(win.ids) do W.Remove(id) end
	end)
end

local function Tell()
	if win and win:IsShown() then return end
	local ids, people, names = {}, {}, {}
	local now = GetTime()
	for id, f in pairs(found) do
		if now - f.at > 300 or not W.Has(id) or not ns.NeedQuest(id) then
			found[id] = nil -- whoever had it may well be gone
		elseif now >= (snoozed[id] or 0) and now - f.at >= 3 then -- wait a little for more answers
			table.insert(ids, id)
		end
	end
	if #ids == 0 or not Free() then return end
	table.sort(ids)
	for i, id in ipairs(ids) do
		for name in pairs(found[id].who) do people[name] = true end
		found[id] = nil
		if i <= 4 then table.insert(names, "|cffffd76b" .. ns.QuestTitle(id) .. "|r") end
	end
	if #ids > 4 then table.insert(names, ("and %d more"):format(#ids - 4)) end
	local count, who = 0, nil
	for name in pairs(people) do count, who = count + 1, name end
	local text = ("%s online with %s you're looking for:"):format(
		count == 1 and who .. " is" or count .. " players are", #ids == 1 and "a quest" or "quests")
	if not win then Build() end
	win.ids = ids
	win.text:SetText(text .. "\n\n" .. table.concat(names, "\n"))
	win:Show()
	PlaySound(SOUNDKIT.TELL_MESSAGE)
	ns.Print(text .. " " .. table.concat(names, ", "))
end

---------------------------------------------------------------- asking
-- V: someone has some of them
net.handlers.V = function(sender, _, id, ids)
	if id ~= asked or not ids then return end
	for quest in ids:gmatch("%d+") do
		quest = tonumber(quest)
		if W.Has(quest) then
			found[quest] = found[quest] or { who = {}, at = GetTime() }
			found[quest].who[sender] = true
		end
	end
end

local function Ask()
	local now = GetTime()
	if now < W.nextAt or not net.started or not Free() or IsInRaid() then return end
	-- No use asking when I couldn't invite anyone.
	if IsInGroup() and (not UnitIsGroupLeader("player") or GetNumGroupMembers() >= 5) then return end
	local list = W.List()
	if #list == 0 then return end
	W.nextAt = now + (net.channelWorks == false and EVERY_SLOW or EVERY) + math.random(30)
	counter = counter + 1
	asked = ("w%x%d"):format(math.random(0x1000, 0xffff), counter)
	net.Broadcast(not ns.db.sameZone, nil, "W", ns.VERSION, asked, table.concat(list, ","), ns.MyMap(), UnitGUID("player"))
end

ns.Timer.NewTicker(2, function()
	if not ns.db then return end
	Ask()
	Tell()
end)
