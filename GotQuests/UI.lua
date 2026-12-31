-- Window and slash command.
local _, ns = ...
local R = ns.requester
local T = ns.Theme

local ROW = 22
local ui, selected
local filterText = ""
local view = "dungeons"
local levelMin, levelMax = 0, 0

local function WithLevels(target)
	local min, max = levelMin, levelMax
	if max > 0 and min > max then min, max = max, min end
	return { kind = target.kind, value = target.value, min = min, max = max, label = target.label }
end

local STATE = {
	found = "|cff80a6b8Waiting|r", sharing = "|cffffd76bSharing...|r",
	got = "|cffffed4dReceived|r", failed = "|cffff7a5cSkipped|r",
	-- Known quests nobody has been asked for yet, or that nobody had
	ready = "|cffffffffCan request|r", maybe = "|cffffe9b0Can try|r", none = "|cff80a6b8Nobody had it|r", asking = "|cff80a6b8Asking...|r",
	have = "|cffffed4dYou have it|r", done = "|cff7ddb6bCompleted|r",
	low = "|cffff7a5cLevel too low|r", barred = "|cff80a6b8Not available|r", chain = "|cffff9a5cChain not started|r", chaining = "|cffffb347Chain started|r",
}

local function SetRowCount(list, count, factory)
	for i = #list.rows + 1, count do
		local row = factory(list.child)
		row:SetPoint("TOPLEFT", 0, -(i - 1) * (list.rowHeight or ROW))
		list.rows[i] = row
	end
	for i, row in ipairs(list.rows) do row:SetShown(i <= count) end
	list.child:SetHeight(math.max(1, count * (list.rowHeight or ROW)))
end

local function DungeonRow(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(218, ROW)
	T.RowSkin(b)
	b.level = T.Label(b, "", "small", T.muted)
	b.level:SetPoint("RIGHT", -6, 0)
	b.name = T.Label(b, "", "small")
	b.name:SetPoint("LEFT", 6, 0)
	b.name:SetPoint("RIGHT", b.level, "LEFT", -4, 0)
	b.name:SetJustifyH("LEFT")
	b.name:SetWordWrap(false)
	b:SetScript("OnEnter", function(self)
		if self.target.kind == "A" then return end
		local progress, done, have, total = ns.browser.Progress(self.target)
		if not total then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(self.name:GetText())
		local theirs = ns.browser.NotForUs(self.target)
		if theirs then
			local ours = UnitFactionGroup("player") or "?"
			GameTooltip:AddLine(theirs == "all" and ("No quests for the %s here"):format(ours)
				or ("Nearly all quests here are for the %s"):format(ours == "Horde" and "Alliance" or "Horde"), unpack(T.orange))
			if theirs == "all" then return GameTooltip:Show() end
		end
		GameTooltip:AddLine(total == 0 and "No quests for you here" or ("%d of %d quests completed"):format(done, total),
			unpack(progress == "done" and T.green or T.text))
		if have > 0 then GameTooltip:AddLine(("%d in your log"):format(have), unpack(T.yellow)) end
		if (self.online or 0) > 0 then GameTooltip:AddLine(("%d you could get from players online"):format(self.online), unpack(T.teal)) end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b:SetScript("OnClick", function(self)
		selected = self.target
		ns.Refresh()
	end)
	return b
end

local ticked = {} -- [questID] = true, for "Request selected"

local function QuestRow(parent)
	local f = CreateFrame("Button", nil, parent)
	f:SetSize(306, 34)
	T.RowSkin(f)
	local rule = f:CreateTexture(nil, "BACKGROUND")
	rule:SetColorTexture(0.37, 0.89, 0.82, 0.10)
	rule:SetHeight(1)
	rule:SetPoint("BOTTOMLEFT", 4, 0)
	rule:SetPoint("BOTTOMRIGHT", -4, 0)
	f.box = T.Check(f, "", false, function(on)
		ticked[f.id] = on or nil
		ns.Refresh()
	end)
	f.box:SetPoint("LEFT", 6, 0)
	f.state = T.Label(f)
	f.state:SetPoint("TOPRIGHT", -6, -4)
	f.title = T.Label(f, "", "small", T.gold)
	f.title:SetPoint("TOPLEFT", 30, -4)
	f.title:SetPoint("RIGHT", f.state, "LEFT", -6, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)
	f.note = T.Label(f, "", "small", T.muted)
	f.note:SetPoint("TOPLEFT", 30, -18)
	f.note:SetPoint("RIGHT", -6, 0)
	f.note:SetJustifyH("LEFT")
	f.note:SetWordWrap(false)
	f:SetScript("OnClick", function(self)
		if not self.canTick then return end
		ticked[self.id] = not ticked[self.id] or nil
		ns.Refresh()
	end)
	f:SetScript("OnEnter", function(self)
		ns.browser.Tooltip(self, ns.browser.Record(self.id), function() return ns.browser.Record(self.id) end)
	end)
	f:SetScript("OnLeave", ns.browser.LeaveTooltip)
	return f
end

local SORTS = {
	{ "progress", "Progress" }, { "xp", "Most XP" }, { "money", "Most gold" },
	{ "level", "Level" }, { "name", "Name" },
}

local function Build()
	ui = T.Window("GotQuestsFrame", "Got Quests?", 616, 582, "HIGH")
	T.AddPage(ui)
	ns.AddFeedbackButton(ui)
	ui:SetPoint("CENTER")
	local body = ui.body

	local function Label(text, x, y, size, color)
		local f = T.Label(body, text, size, color)
		f:SetPoint("TOPLEFT", x, y)
		return f
	end
	local function Input(x, y, width, letters, numeric, onChange)
		local e = T.Input(body, width, letters, numeric, function(text, typed)
			if not ui.ready then return end
			onChange(text, typed)
			ns.Refresh()
		end)
		e:SetPoint("TOPLEFT", x, y)
		return e
	end
	local function CheckBox(key, label, tip, x, y)
		ui.checks[key] = T.Check(body, label, ns.db[key], function(on)
			ns.db[key] = on
			if key == "help" or key == "autoJoin" then ns.db.asked = true end
			if key == "plain" then ns.follow.Refresh() end
			ns.Refresh()
		end, tip)
		ui.checks[key]:SetPoint("TOPLEFT", x, y)
	end
	ui.checks = {}
	-- Typing an amount switches its filter on, and emptying the box switches it off.
	local function Switch(key, on)
		ns.db[key] = on
		ui.checks[key]:SetChecked(on)
	end

	-- Left: what to ask for
	ui.tabs = {}
	local tabX = 14
	for _, t in ipairs({ { "dungeons", "Dungeons", 66 }, { "areas", "Areas", 50 }, { "map", "Map", 44 }, { "all", "All quests", 78 } }) do
		local b = T.Button(body, t[2], t[3], 24)
		b:SetPoint("TOPLEFT", tabX, -34)
		tabX = tabX + t[3] + 2
		b:SetScript("OnClick", function()
			if t[1] == "all" then return ns.ToggleBrowser() end
			if t[1] == "map" then return ns.ShowMap() end
			view = t[1]
			ui.list:SetVerticalScroll(0)
			ns.Refresh()
		end)
		if t[1] == "map" then b:HookScript("OnEnter", ns.Guarded(ns.map.Prepare)) end
		ui.tabs[t[1]] = b
	end
	Label("Search dungeons or quests", 16, -64, "small", T.muted)
	CheckBox("onlineOnly", "Online only", "Only show quests that another player with the addon has right now and can share with you, and the dungeons and areas with such quests.\n\nPlayers with an older version of the addon aren't counted.", 172, -59)
	Input(14, -78, 244, 50, false, function(text) filterText = text end)
	T.Panel(body, 14, -104, 244, 238)
	ui.list = T.Scroll(body, 218, 230)
	ui.list:SetPoint("TOPLEFT", 18, -108)
	-- What the dungeon colors mean, along the bottom of the list
	ui.legend = T.Legend(body)
	ui.legend:SetPoint("TOPLEFT", 24, -311)
	local rule = ui.legend:CreateTexture(nil, "ARTWORK")
	rule:SetColorTexture(0.37, 0.89, 0.82, 0.25)
	rule:SetSize(232, 1)
	rule:SetPoint("TOPLEFT", -4, 5)

	-- Right: results
	ui.heading = Label("", 270, -34, "large", T.gold)
	ui.heading:SetWidth(330)
	ui.heading:SetJustifyH("LEFT")
	ui.heading:SetWordWrap(false)
	ui.status = Label("", 270, -54)
	ui.status:SetWidth(330)
	ui.status:SetJustifyH("LEFT")
	Label("Sort by", 270, -84, "small", T.muted)
	ui.sort = T.Dropdown(body, 100, function() return SORTS end, function() return ns.db.sort end, function(key)
		ns.db.sort = key
		ns.Refresh()
	end)
	ui.sort:SetPoint("TOPLEFT", 316, -78)
	ui.hidden = Label("", 424, -84, "small", T.muted)
	-- Quests nobody has right now: get told when someone does
	ui.keep = T.Button(body, "Keep looking", 104, 22)
	ui.keep:SetPoint("TOPLEFT", 498, -78)
	ui.keep:SetScript("OnClick", function()
		local ids = #ui.chosen > 0 and ui.chosen or ui.open
		local added = ns.watch.Add(ids)
		if added > 0 then
			ns.Print("Looking for %d quests. You'll be told when someone online has one.", added)
		end
		ns.Refresh()
	end)
	ui.keep:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText("Keep looking")
		GameTooltip:AddLine(#ui.chosen > 0 and "Look for the ticked quests in the background." or "Look for all the quests you could request here, in the background.", 1, 1, 1, true)
		GameTooltip:AddLine("You'll be told when someone online has one. Nobody is invited until you say so.", 0.62, 0.72, 0.78, true)
		GameTooltip:Show()
	end)
	ui.keep:HookScript("OnLeave", function() GameTooltip:Hide() end)
	T.Panel(body, 268, -104, 334, 238)
	ui.quests = T.Scroll(body, 306, 230)
	ui.quests.rowHeight = 34
	ui.quests:SetPoint("TOPLEFT", 272, -108)

	-- Filters
	Label("Quest levels", 16, -358)
	ui.minLevel = Input(92, -352, 36, 2, true, function(text) levelMin = tonumber(text) or 0 end)
	Label("to", 134, -358, "small", T.muted)
	ui.maxLevel = Input(152, -352, 36, 2, true, function(text) levelMax = tonumber(text) or 0 end)
	Label("blank = any", 196, -358, "small", T.muted)
	ui.some = T.Button(body, "Request selected", 164, 26, true)
	ui.some:SetPoint("TOPLEFT", 268, -350)
	ui.some:SetScript("OnClick", function()
		if R.Active() then
			R.Finish("Request cancelled.")
		elseif selected and #ui.chosen > 0 then
			R.Start({ kind = "L", value = table.concat(ui.chosen, ","), min = 0, max = 0,
				label = ns.TargetName(selected), from = WithLevels(selected) })
		end
		ns.Refresh()
	end)
	ui.button = T.Button(body, "Request all", 164, 26, true)
	ui.button:SetPoint("TOPLEFT", 438, -350)
	ui.button:SetScript("OnClick", function()
		if selected and ns.db.onlineOnly and #ui.open > 0 then -- just the ones in the list
			R.Start({ kind = "L", value = table.concat(ui.open, ",", 1, math.min(#ui.open, 20)), min = 0, max = 0,
				label = ns.TargetName(selected), from = WithLevels(selected) })
		elseif selected then
			R.Start(WithLevels(selected))
		end
		ns.Refresh()
	end)
	-- For groups: hand out my own quests, no addon needed on their side
	ui.share = T.Button(body, "Share mine", 106, 24)
	ui.share:SetPoint("TOPLEFT", 268, -382)
	ui.share:SetScript("OnClick", function()
		if ns.sharer.active then ns.sharer.Stop() elseif selected then ns.sharer.Start(WithLevels(selected)) end
		ns.Refresh()
	end)
	-- What to ask people for: the ticked quests, or else all the ones I could get here
	local function Wanted()
		if not selected then return end
		if #ui.chosen > 0 then return { kind = "L", value = table.concat(ui.chosen, ",") } end
		if #ui.open > 0 then
			local place = selected.kind == "D" or selected.kind == "Z" or selected.kind == "P"
			return { kind = "L", value = table.concat(ui.open, ","), forName = place and ns.TargetName(selected) or nil }
		end
		return WithLevels(selected)
	end
	ui.nearby = ns.AskNearbyButton(body, 106, 24, Wanted)
	ui.nearby:SetPoint("TOPLEFT", 380, -382)
	ui.ask = T.Dropdown(body, 110, ns.ChatPlaces, function() end, function(place)
		if Wanted() then ns.AskInChat(Wanted(), place) end
	end)
	ui.ask:SetSize(110, 24)
	ui.ask:SetPoint("TOPLEFT", 492, -382)
	ui.ask.label:SetText("Ask in chat")
	ui.ask:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText("Ask in chat")
		GameTooltip:AddLine(selected and "Pick a channel to say:" or "Pick a dungeon or area first.", 1, 1, 1, true)
		if selected then GameTooltip:AddLine(ns.ChatMessage(Wanted()), 0.6, 0.9, 0.85, true) end
		GameTooltip:Show()
	end)
	ui.ask:SetScript("OnLeave", function() GameTooltip:Hide() end)

	CheckBox("useMinXP", "Min XP", "Only show and request quests that award at least this much XP.", 16, -386)
	local xp = Input(82, -384, 42, 6, true, function(text, typed)
		ns.db.minXP = tonumber(text) or 0
		if typed then Switch("useMinXP", ns.db.minXP > 0) end
	end)
	CheckBox("useMinMoney", "Min gold", "Only show and request quests that award at least this much money. A plain number means gold, so 0.03 is 3 silver. You can also type 3s, 50c or 1g 20s.", 130, -386)
	local money = T.Money(Input(213, -384, 45, 12, false, function(text, typed)
		ns.db.minMoney = ns.ParseMoney(text)
		if typed then Switch("useMinMoney", ns.db.minMoney > 0) end
	end))
	ui.minMoney = money
	if ns.db.minXP > 0 then xp:SetText(tostring(ns.db.minXP)) end
	if ns.db.minMoney > 0 then money:SetText(ns.FormatMoney(ns.db.minMoney)) end

	-- Settings
	local line = body:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 0.78, 0.35, 0.25)
	line:SetSize(584, 1)
	line:SetPoint("TOP", 0, -420)
	CheckBox("help", "Help other players", "Offer your quests when someone requests them. You never join anyone while in combat, in a dungeon or in a group. People already in your party can ask at any time.", 16, -430)
	CheckBox("autoJoin", "Join their group automatically", "When you help, accept the invite without asking. When off, you get the normal invite window.", 16, -454)
	CheckBox("sameZone", "Only invite helpers in my zone", "Group members can share quests from any distance, so you normally want this off. Turn it on to only group with people in your zone.", 304, -430)
	CheckBox("release", "Helpers auto-leave when done", "On: players who joined to share quests with you leave your group by themselves once your request ends.\n\nOff: they stay, so you can run the dungeon together.\n\nNobody is kicked, and people who were already in your group always stay.", 304, -454)

	CheckBox("legend", "Show color legend", "Explains the name colors under the list, on the All quests page and on the map.", 16, -478)
	CheckBox("plain", "Plain white names", "Show all dungeon, area and quest names in white instead of coloring them by your progress.", 304, -478)

	-- Block list: pick a name to block or unblock it
	ui.block = T.Dropdown(body, 180, function()
		local out = {}
		local last = ns.lastHelped
		if last and not ns.db.blocked[last.guid] then table.insert(out, { last.guid, "Block " .. last.name }) end
		for guid, name in pairs(ns.db.blocked) do table.insert(out, { guid, "Unblock " .. name }) end
		if #out == 0 then out[1] = { false, "Nobody to block yet" } end
		return out
	end, function() end, function(guid)
		if not guid then return end
		if ns.db.blocked[guid] then ns.Unblock(guid) else ns.Block(guid, ns.lastHelped.name) end
	end)
	ui.block:SetPoint("TOPLEFT", 14, -504)
	ui.block.label:SetText("Blocked players")
	-- What I'm still looking for: pick one to stop
	ui.looking = T.Dropdown(body, 290, function()
		local out = {}
		local list = ns.watch.List()
		for _, id in ipairs(list) do table.insert(out, { id, "Stop looking for " .. ns.QuestTitle(id) }) end
		if #list > 1 then table.insert(out, 1, { "all", "Stop looking for all of them" }) end
		if #out == 0 then out[1] = { false, "Use Keep looking when nobody has a quest" } end
		return out
	end, function() end, function(id)
		if id == "all" then ns.watch.Clear() elseif id then ns.watch.Remove(id) end
	end)
	ui.looking:SetPoint("TOPLEFT", 304, -504)
	ui.online = T.Label(ui, "", "small", T.muted)
	ui.online:SetPoint("BOTTOMLEFT", 18, 14)
	ui.chosen, ui.open = {}, {}
	ui.ready = true
end

local function Targets()
	local out, want = {}, ns.Normalize(filterText)
	local function add(kind, value, name, min, max)
		table.insert(out, { target = { kind = kind, value = value }, name = name, min = min, max = max })
	end
	if view == "areas" then
		if want == "" then
			local here = GetRealZoneText()
			if here and here ~= "" then add("Z", ns.ZoneKey(here) or here, "Here: " .. here) end
			add("A", "*", "Any area (set levels below)")
		end
		for _, z in ipairs(ns.zones) do
			local name = ns.ZoneName(z.name)
			if want == "" or ns.Normalize(name):find(want, 1, true) then add("Z", z.name, name, z.min, z.max) end
		end
	else
		for _, d in ipairs(ns.dungeons) do
			local name = ns.DungeonName(d)
			if want == "" or ns.Normalize(name):find(want, 1, true) or d.key:lower() == want then
				add("D", d.key, name, d.min, d.max)
			end
		end
	end
	if #want >= 3 then add("T", filterText, 'Any quest: "' .. filterText .. '"') end
	return out
end

local ORDER = { sharing = 1, found = 2, ready = 3, maybe = 3.5, asking = 3, got = 4, failed = 5, none = 6, low = 8, barred = 8.5, chaining = 6.5, chain = 7, have = 9, done = 10 }
local MAX_ROWS = 100

-- The built-in quests for a target. Cached, because it means looking through thousands.
local known, knownKey = {}, nil
local function Known(target)
	local B = ns.browser
	if B.state ~= "ready" then return {} end
	local key = table.concat({ target.kind, target.value, target.min or 0, target.max or 0 }, "^")
	if key ~= knownKey then
		known, knownKey = B.ForTarget(target), key
	end
	return known
end

-- What I could do about a quest from the built-in list.
local function Preview(r)
	local state
	if C_QuestLog.IsOnQuest(r.id) then state = "have"
	elseif C_QuestLog.IsQuestFlaggedCompleted(r.id) then state = "done"
	else
		local chain = ns.browser.ChainBefore(r)
		if #chain > 0 then
			local first = chain[#chain]
			local onIt = C_QuestLog.IsOnQuest(first.id)
			-- If the next step itself follows earlier quests, those are already done.
			local started = onIt or first.oneOf or first.allOf
			return { id = r.id, level = r.level, state = started and "chaining" or "chain", record = r, first = first,
				note = ("%d to do first. %s: %s"):format(#chain, onIt and "Now" or "Next", first.name) }
		end
		local why = UnitLevel("player") >= r.need and ns.browser.Barrier(r)
		if why then return { id = r.id, level = r.level, state = "barred", record = r, note = why } end
		state = UnitLevel("player") < r.need and "low" or r.share == "maybe" and "maybe" or "ready"
	end
	return { id = r.id, level = r.level, state = state, record = r }
end

ns.Preview = Preview

-- Quests I could take right now that someone online can share, as a set of IDs.
local function OnlineForMe()
	local out = {}
	for id in pairs(ns.online.All()) do
		local r = ns.browser.Record(id)
		if r and r.mine then
			local state = Preview(r).state
			if state == "ready" or state == "maybe" then out[id] = true end
		end
	end
	return out
end

local function Sorter(a, b)
	local by = ns.db.sort
	local x, y
	if by == "xp" then
		y, x = ns.Rewards(a), ns.Rewards(b)
	elseif by == "money" then
		y, x = select(2, ns.Rewards(a)), select(2, ns.Rewards(b))
	elseif by == "level" then
		x, y = a.level or 0, b.level or 0
	elseif by == "name" then
		x, y = ns.QuestTitle(a.id), ns.QuestTitle(b.id)
	else
		x, y = ORDER[a.state] or 5, ORDER[b.state] or 5
	end
	if x ~= y then return x < y end
	if a.level ~= b.level then return (a.level or 0) < (b.level or 0) end
	return a.id < b.id
end

local function LevelText(target)
	local min, max = target.min or 0, target.max or 0
	if min == 0 and max == 0 then return "" end
	return (" (%s-%s)"):format(min > 0 and min or 1, max > 0 and max or 60)
end

function ns.Refresh()
	if not ui or not ui.ready or not ui:IsShown() then return end
	local targets = Targets()
	local forMe = OnlineForMe()
	for i = #targets, 1, -1 do
		local t = targets[i]
		t.online = ns.browser.CountIn(t.target, forMe)
		if ns.db.onlineOnly and t.online == 0 and (t.target.kind == "D" or t.target.kind == "Z") then table.remove(targets, i) end
	end
	for key, tab in pairs(ui.tabs) do tab:SetActive(key == view) end
	ui.sort:Update()
	for key, box in pairs(ui.checks) do box:SetChecked(ns.db[key]) end
	-- Grey out what doesn't fit the level filter, or my own level when there is none.
	local range = WithLevels({})
	local low, high = range.min, range.max
	if low == 0 and high == 0 then low, high = UnitLevel("player"), UnitLevel("player") end
	if high == 0 then high = 60 end
	ui.legend:Update()
	ui.list:SetHeight(ui.legend:IsShown() and 194 or 230)
	SetRowCount(ui.list, #targets, DungeonRow)
	for i, t in ipairs(targets) do
		local row = ui.list.rows[i]
		row.target = t.target
		row.name:SetText(t.name)
		row.online = t.online
		row.level:SetText(ns.db.onlineOnly and t.online > 0 and ("|cff5fe3d2%d online|r"):format(t.online) or t.min and (t.min .. "-" .. t.max) or "")
		row.name:SetTextColor(unpack(ns.PlaceColor(t.target, t.min)))
		row.selected:SetShown(selected ~= nil and selected.kind == t.target.kind and selected.value == t.target.value)
	end

	local req, active = R.Get(), R.Active()
	-- Results stay up for a minute, then the list goes back to normal.
	if req and not active and GetTime() - req.endedAt > 60 then req = nil end
	local shown = active and req.target or (selected and WithLevels(selected)) or (req and req.target)
	local origin = req and (req.target.from or req.target) -- where hand-picked quests came from
	if active then shown = origin end
	local showReq = req and shown and origin.kind == shown.kind and origin.value == shown.value
		and origin.min == shown.min and origin.max == shown.max
	ui.heading:SetText(shown and (ns.TargetName(shown) .. (shown.kind == "P" and " (your loop)" or "") .. LevelText(shown)) or "Pick a dungeon or area")

	local list, hidden, loading = {}, 0, 0
	local count = { ready = 0, maybe = 0, have = 0, done = 0, chain = 0, chaining = 0, solo = 0 }
	local listed = {}
	local function add(q, always)
		if listed[q.id] then return end
		listed[q.id] = true
		local passes, unknown = ns.PassesFilter(q, shown)
		if ns.db.onlineOnly and not forMe[q.id] then passes = false end
		if unknown and ns.db.useMinMoney then loading = loading + 1 end
		if always or passes then
			table.insert(list, q)
			if count[q.state] then count[q.state] = count[q.state] + 1 end
		else
			hidden = hidden + 1
		end
	end
	local picky = showReq and req.target.kind == "L" -- only some quests were asked for
	local function addKnown(r)
		if listed[r.id] then return end
		local q = Preview(r)
		if showReq and (q.state == "ready" or q.state == "maybe") and (not picky or ns.TargetMatches(req.target, "", "", "", r.id)) then
			q.state = active and "asking" or "none"
		end
		add(q)
		return q
	end
	if showReq then
		-- Quests already received stay visible whatever the filter says.
		for _, q in pairs(req.quests) do add(q, q.state == "got") end
	end
	local starts = {}
	for _, r in ipairs(shown and Known(shown) or {}) do
		if r.share then
			local q = addKnown(r)
			if q and q.first and q.first.share then table.insert(starts, q) end
		else
			count.solo = count.solo + 1
		end
	end
	-- For chains that begin elsewhere, also list the step to do next.
	for _, q in ipairs(starts) do
		if not listed[q.first.id] and q.first.mine then
			local step = addKnown(q.first)
			if step then step.note = "Leads to " .. q.record.name end
		end
	end
	table.sort(list, Sorter)

	local mine = shown and #ns.ShareableFor(shown) or 0
	if ns.sharer.active or (ns.sharer.status and not showReq and ns.sharer.target and shown
		and ns.sharer.target.kind == shown.kind and ns.sharer.target.value == shown.value) then
		ui.status:SetText(ns.sharer.status or "Sharing...")
	elseif showReq then
		ui.status:SetText(req.status or "")
	elseif shown and shown.kind == "A" and shown.min == 0 and shown.max == 0 then
		ui.status:SetText("Enter quest levels below to search every area.")
	elseif shown and ns.browser.state ~= "ready" then
		ui.status:SetText("Loading quests...")
	elseif shown and ns.db.onlineOnly then
		local lists = ns.online.Lists()
		ui.status:SetText(#list > 0 and ("%d you can get from players online right now."):format(#list)
			or lists == 0 and "Nobody online has told us their quests yet."
			or ("None of the %d players checked has these right now."):format(lists))
	elseif shown then
		local text = ("%d to request, %d in your log, %d completed"):format(count.ready + count.maybe, count.have, count.done)
		local waiting = count.chain + count.chaining
		if waiting > 0 then text = text .. (", %d waiting on a chain"):format(waiting) end
		if count.solo > 0 then text = text .. (". %d more can't be shared."):format(count.solo) end
		if #list == 0 and hidden == 0 and count.solo == 0 then
			-- Say why it's empty rather than just showing zeros.
			local all, other = ns.browser.ForTarget(shown, true), 0
			for _, r in ipairs(all) do if r.otherSide then other = other + 1 end end
			if #all == 0 then
				text = "No quests found for this."
			elseif other == #all then
				text = ("All %d quests here are for the %s."):format(#all,
					UnitFactionGroup("player") == "Horde" and "Alliance" or "Horde")
			else
				text = ("None of the %d quests here are for your faction, race or class."):format(#all)
			end
		end
		ui.status:SetText(text)
	else
		ui.status:SetText("Players with Got Quests? will share their quests with you, wherever they are.")
	end
	if #list > MAX_ROWS then
		hidden = hidden + #list - MAX_ROWS
		for i = #list, MAX_ROWS + 1, -1 do list[i] = nil end
	end
	ui.hidden:SetText(loading > 0 and "Loading..." or hidden > 0 and (hidden .. " not shown") or "")
	SetRowCount(ui.quests, #list, QuestRow)
	ui.chosen, ui.open = {}, {}
	for i, q in ipairs(list) do
		local row = ui.quests.rows[i]
		row.id = q.id
		row.canTick = not active and (q.state == "ready" or q.state == "maybe" or q.state == "none"
			or (q.state == "failed" and q.again))
		row.box:SetShown(row.canTick)
		row.box:SetChecked(row.canTick and ticked[q.id])
		row.selected:SetShown(row.canTick and ticked[q.id] or false)
		if row.canTick then table.insert(ui.open, q.id) end
		if row.canTick and ticked[q.id] and #ui.chosen < 20 then table.insert(ui.chosen, q.id) end
		row.title:SetTextColor(unpack(ns.QuestColor(q.id)))
		row.title:SetText(ns.QuestTitle(q.id))
		row.state:SetText(row.canTick and forMe[q.id] and ("|cff5fe3d2%d online|r"):format(ns.online.Count(q.id))
			or row.canTick and ns.watch.Has(q.id) and "|cff5fe3d2Looking...|r" or STATE[q.state])
		local xp, money = ns.Rewards(q)
		local note = ("Level %d"):format(q.level or 0)
		if not q.first and xp > 0 then note = ("%s   %s XP"):format(note, BreakUpLargeNumbers(xp)) end
		if money > 0 and not q.first then note = note .. "   " .. ns.CoinText(money) end
		if q.state == "none" and q.record.giver and not q.note then
			note = note .. "   from " .. q.record.giver
		end
		row.note:SetText(q.note and (note .. "   |cffff9a5c" .. q.note .. "|r") or note)
	end
	ui.some:SetText(active and "Cancel request"
		or #ui.chosen > 0 and ("Request selected (%d)"):format(#ui.chosen) or "Request selected")
	local wait = active and 0 or R.Wait()
	ui.some:SetUsable(active or (#ui.chosen > 0 and wait == 0 and not ns.sharer.active))
	ui.button:SetText(wait > 0 and ("Ready in %ds"):format(wait) or "Request all")
	ui.button:SetUsable(selected ~= nil and not active and wait == 0 and not ns.sharer.active)
	ui.nearby:SetUsable(selected ~= nil)
	local new = false -- something here that isn't being looked for yet?
	for _, id in ipairs(#ui.chosen > 0 and ui.chosen or ui.open) do new = new or not ns.watch.Has(id) end
	ui.keep:SetUsable(new and not active)
	local looking = #ns.watch.List()
	ui.looking.label:SetText(looking == 0 and "Not looking for any quests" or ("Looking for %d quest%s"):format(looking, looking == 1 and "" or "s"))
	local online = ns.net.online
	ui.online:SetText(not online and (ns.net.onlineAt and "Can't see who is online right now" or "Looking for players...") or online == 0 and "No other players found yet"
		or ("%d other player%s online"):format(online, online == 1 and "" or "s"))
	ui.share:SetText(ns.sharer.active and "Stop" or mine > 0 and ("Share mine (%d)"):format(mine) or "Share mine")
	ui.share:SetUsable(ns.sharer.active or (mine > 0 and IsInGroup() and not active))
end

ns.Refresh = ns.Guarded(ns.Refresh)

-- Count down to the next request, and clear old results, without needing a click.
local counting
ns.Timer.NewTicker(1, function()
	local req = R.Get()
	local busy = req ~= nil and not R.Active() and GetTime() - req.endedAt < 63
	if busy or counting then ns.Refresh() end
	counting = busy
end)

-- Show the main menu, in place of the quest list if that is open.
function ns.ShowMain()
	if not ns.db then return end
	ns.browser.Load()
	if not ui then Build() end
	T.Swap(ui)
	ns.Refresh()
	ns.net.Count(ns.Refresh)
end

-- Keep the number of players online up to date while the menu is open.
ns.Timer.NewTicker(15, function()
	if ui and ui:IsShown() then ns.net.Count(ns.Refresh) end
end)

function ns.AnyPageShown() return T.ShownPage() ~= nil end
function ns.MenuShown() return ui ~= nil and ui:IsShown() end

-- Open the addon, or close whichever page is showing.
local function Toggle()
	if not T.ClosePages() then ns.ShowMain() end
end

-- Open the main menu with something picked on another page.
function ns.ShowTarget(target)
	ns.ShowMain()
	levelMin, levelMax = 0, 0
	ui.minLevel:SetText("")
	ui.maxLevel:SetText("")
	selected = target
	ns.Refresh()
end

-- Start a request from another page and show its progress.
function ns.Request(target)
	ns.ShowTarget(target)
	R.Start(WithLevels(target))
	ns.Refresh()
end

ns.Toggle = Toggle
function GotQuests_OnCompartmentClick() Toggle() end

SLASH_GOTQUESTS1 = "/gq"
SLASH_GOTQUESTS2 = "/gotquests"
SlashCmdList.GOTQUESTS = function(msg)
	msg = strtrim(msg or "")
	if msg == "" then return Toggle() end
	if msg == "cancel" then return R.Finish("Request cancelled.") end
	if msg == "list" or msg:match("^list ") then return ns.ToggleBrowser(msg:match("^list%s+(.+)")) end
	if msg == "map" then return ns.ShowMap() end
	if msg == "help" then
		ns.db.asked = false
		return ns.ShowWelcome()
	end
	if msg == "bug" or msg == "feedback" then return ns.ShowFeedback() end
	if msg == "collect" then return ns.browser.Collect() end
	if msg == "minimap" then return ns.ToggleMinimapButton() end
	if msg == "debug" then
		local net = ns.net
		ns.Print("Looking for players...")
		if ns.Restricted() then return ns.Print("Not possible right now (combat or dungeon rules).") end
		return net.Count(function()
			ns.Refresh()
			ns.Print("%s, version %s, channel messages=%s, queued=%d", net.Describe(), ns.RELEASE, tostring(net.ChannelWorks()), #net.queue)
		end)
	end
	-- "/gq westfall 10-15", "/gq dm" or "/gq 10-15"
	local name, min, max = msg:match("^(.-)%s*(%d+)%s*%-%s*(%d+)$")
	if name then msg = name end
	min, max = tonumber(min) or 0, tonumber(max) or 0
	local want = ns.Normalize(msg)
	selected = nil
	if want == "" then selected = { kind = "A", value = "*" } end
	for _, d in ipairs(ns.dungeons) do
		if d.key:lower() == want or ns.Normalize(ns.DungeonName(d)) == want then
			selected = { kind = "D", value = d.key }
		end
	end
	if not selected and ns.ZoneKey(msg) then selected = { kind = "Z", value = ns.ZoneKey(msg) } end
	selected = selected or { kind = "T", value = msg }
	view = selected.kind == "D" and "dungeons" or "areas"
	ns.ShowMain()
	levelMin, levelMax = min, max
	ui.minLevel:SetText(min > 0 and tostring(min) or "")
	ui.maxLevel:SetText(max > 0 and tostring(max) or "")
	R.Start(WithLevels(selected))
	ns.Refresh()
end

-- Keep the "you have it" marks and the share button up to date.
for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "GROUP_ROSTER_UPDATE", "PLAYER_LEVEL_UP" }) do
	ns.On(event, function() ns.Refresh() end)
end
