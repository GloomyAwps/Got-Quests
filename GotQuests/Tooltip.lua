-- What you see when pointing at a quest: description, rewards, who starts it and its chain.
local _, ns = ...
local B = ns.browser

local WHITE, MUTED, TEAL, ORANGE = { 1, 1, 1 }, { 0.62, 0.72, 0.78 }, { 0.37, 0.89, 0.82 }, { 1, 0.6, 0.36 }

-- Our own popup instead of the game's shared one: you can move the mouse onto it, and the
-- shared one is then free to show the gear reward you point at.
local LINGER = 0.35 -- seconds it stays after the mouse left, to give time to get there
local SWITCH = 0.15 -- seconds on another quest before it changes, so crossing one is fine
local tip
local items = {} -- buttons lying over the gear lines
local used = 0
local state = {} -- owner, over (mouse is on the owner), lastOver, pending
local Open

local function Line(text, color, wrap)
	tip:AddLine(text, color[1], color[2], color[3], wrap)
end

local function ShowItem(b)
	b.glow:Show()
	GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
	GameTooltip:SetHyperlink("item:" .. b.item)
	GameTooltip:Show()
end

local function HideItem(b)
	b.glow:Hide()
	if GameTooltip:IsOwned(b) then GameTooltip:Hide() end
end

local function ClearItems()
	for i = 1, used do
		HideItem(items[i])
		items[i]:Hide()
	end
	used = 0
end

-- Make the line that was just added a gear reward to point at.
local function MakeItem(itemID)
	local line = _G[tip:GetName() .. "TextLeft" .. tip:NumLines()]
	if not line then return end
	used = used + 1
	local b = items[used]
	if not b then
		b = CreateFrame("Button", nil, tip)
		b.glow = b:CreateTexture(nil, "BACKGROUND")
		b.glow:SetAllPoints()
		b.glow:SetColorTexture(1, 0.78, 0.35, 0.18)
		b:SetScript("OnEnter", ShowItem)
		b:SetScript("OnLeave", HideItem)
		-- Like items elsewhere: Shift-click links it in chat, Ctrl-click tries it on.
		b:SetScript("OnClick", function(self)
			local _, link = C_Item.GetItemInfo(self.item)
			if link and HandleModifiedItemClick then HandleModifiedItemClick(link) end
		end)
		items[used] = b
	end
	b.item = itemID
	b.glow:Hide()
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", line, "TOPLEFT", 0, 1)
	b:SetPoint("BOTTOM", line, "BOTTOM", 0, -1)
	b:SetPoint("RIGHT", tip, "RIGHT", -8, 0)
	b:Show()
end

local function Close()
	state.owner, state.over, state.pending = nil, nil, nil
	if tip then tip:Hide() end
end

local function Watch()
	local now = GetTime()
	if not (state.owner and state.owner:IsVisible()) then return Close() end
	local wait = state.pending
	if wait and now >= wait.at then return Open(wait.owner, wait.record, wait.current) end
	-- The space between the quest and the popup counts as the popup.
	local left, right = state.side == "RIGHT" and -40 or -4, state.side == "LEFT" and 40 or 4
	if state.over or tip:IsMouseOver(4, -4, left, right) then
		state.lastOver = now
	elseif now - state.lastOver > LINGER then
		Close()
	end
end

local function Create()
	tip = CreateFrame("GameTooltip", "GotQuestsTooltip", UIParent, "GameTooltipTemplate")
	tip:SetFrameStrata("TOOLTIP")
	tip:SetClampedToScreen(true)
	tip:EnableMouse(true)
	local watcher = CreateFrame("Frame", nil, tip)
	watcher:SetScript("OnUpdate", ns.Guarded(Watch))
	tip.watcher = watcher
	tip:HookScript("OnHide", ClearItems)
end

---------------------------------------------------------------- description
local summaries
local function Summary(id)
	if not summaries then -- unpack the built-in text the first time it's needed
		summaries = {}
		for _, block in ipairs(ns.questText or {}) do
			for key, text in block:gmatch("(%d+)|([^\n]+)") do summaries[tonumber(key)] = text end
		end
		ns.questText = nil
	end
	return summaries[id]
end

-- The game's own text for a quest link, which also covers new quests and other languages.
local function LinkText(id)
	local data = C_TooltipInfo and C_TooltipInfo.GetHyperlink("quest:" .. id)
	local out = {}
	for i, line in ipairs(data and data.lines or {}) do
		local text = line.leftText
		if i > 1 and text and not ns.IsSecret(text) and strtrim(text) ~= "" then
			if text:find("^ ?%- ") then break end -- the objectives, listed separately below
			table.insert(out, strtrim(text))
		end
	end
	-- A single short line is only a label such as "You are on this quest".
	local best
	for _, text in ipairs(out) do
		if #text > 25 and (not best or #text > #best) then best = text end
	end
	return best
end

local function AddDescription(id)
	local index = C_QuestLog.GetLogIndexForQuestID(id)
	local story, summary
	if index then story, summary = GetQuestLogQuestText(index) end
	if not summary or summary == "" then
		local english = GetLocale() == "enUS" or GetLocale() == "enGB"
		summary = (english and Summary(id)) or LinkText(id) or Summary(id)
	end
	if summary and summary ~= "" then Line(summary, WHITE, true) end
	if story and story ~= "" then
		if #story > 400 then story = story:sub(1, 400):gsub("%s+%S*$", "") .. "..." end
		Line(" ", WHITE)
		Line(story, MUTED, true)
	end
	for _, o in ipairs(C_QuestLog.GetQuestObjectives(id) or {}) do
		if o.text and strtrim(o.text) ~= "" then Line("- " .. o.text, MUTED, true) end
	end
	return summary ~= nil and summary ~= ""
end

---------------------------------------------------------------- rewards
-- Returns false while an item is still loading.
local function AddItems(id, title, count, info)
	local complete, shown = true, false
	for i = 1, count(id) or 0 do
		local name, icon, amount, quality, _, itemID = info(i, id)
		if (not name or name == "") and itemID then
			C_Item.RequestLoadItemDataByID(itemID)
			complete = false
		end
		if not shown then
			Line(title, MUTED)
			shown = true
		end
		local r, g, b = C_Item.GetItemQualityColor(quality or 1)
		local text = (name and name ~= "") and name or "Loading item..."
		if amount and amount > 1 then text = text .. " x" .. amount end
		if icon then text = ("|T%s:16|t %s"):format(icon, text) end
		tip:AddLine("  " .. text, r, g, b)
		if itemID then MakeItem(itemID) end
	end
	return complete, shown
end

-- Returns false while the game is still loading the rewards.
local function AddRewards(r, giveUp)
	local id = r.id
	Line(" ", WHITE)
	Line("Rewards", TEAL)
	local any = false
	local xp, money = B.XP(r), B.Money(r)
	if xp > 0 then
		Line(("  %s XP"):format(BreakUpLargeNumbers(xp)), WHITE)
		any = true
	end
	if money and money > 0 then
		Line("  " .. ns.CoinText(money), WHITE)
		any = true
	end
	if not HaveQuestRewardData(id) then
		C_QuestLog.RequestLoadQuestByID(id)
		if giveUp then
			if not any then Line("  Not known", MUTED) end
		else
			Line("  Loading...", MUTED)
		end
		return false
	end
	local ok1, some1 = AddItems(id, "  You will receive:", GetNumQuestLogRewards, GetQuestLogRewardInfo)
	local ok2, some2 = AddItems(id, "  Choose one of:", GetNumQuestLogChoices, GetQuestLogChoiceInfo)
	for _, spellID in ipairs(C_QuestInfoSystem.GetQuestRewardSpells(id) or {}) do
		local spell = spellID > 0 and C_QuestInfoSystem.GetQuestRewardSpellInfo(id, spellID)
		if spell and spell.name then
			Line("  Spell: " .. spell.name, WHITE)
			any = true
		end
	end
	if some1 or some2 then Line("  Move the mouse onto an item to see what it does.", MUTED) end
	if not (any or some1 or some2) then Line("  None", MUTED) end
	return ok1 and ok2
end

---------------------------------------------------------------- the whole thing
local function Fill(r, giveUp)
	ClearItems()
	tip:SetText(ns.QuestTitle(r.id), 1, 0.84, 0.42)
	Line(("Level %d, available from level %d"):format(r.level, r.need), MUTED)
	Line(r.area, MUTED)
	Line(" ", WHITE)
	local described = AddDescription(r.id)
	local rewarded = AddRewards(r, giveUp)
	Line(" ", WHITE)
	if r.giver then Line("Starts with " .. r.giver, { 0.6, 0.8, 1 }) end
	if r.share == "maybe" then
		Line("New in Forever: not known yet if this can be shared", { 1, 0.85, 0.5 }, true)
	elseif not r.share then
		Line("Can't be shared", { 1, 0.4, 0.4 })
	end
	local chain = C_QuestLog.IsQuestFlaggedCompleted(r.id) and {} or B.ChainBefore(r)
	if #chain > 0 then
		Line("Do these first:", ORANGE)
		for i = #chain, 1, -1 do
			local doing = C_QuestLog.IsOnQuest(chain[i].id) and " (you're on this)" or ""
			Line(("%d. %s%s"):format(#chain - i + 1, chain[i].name, doing), { 1, 0.85, 0.7 })
		end
		local first = chain[#chain]
		if first.giver then Line(("Next step: see %s, %s"):format(first.giver, first.area), { 0.6, 0.8, 1 }) end
	end
	tip:Show()
	return described and rewarded
end

function Open(owner, r, current)
	if not tip then Create() end
	state.owner, state.record, state.over, state.pending, state.lastOver = owner, r, true, nil, GetTime()
	tip:SetOwner(owner, "ANCHOR_NONE")
	tip:SetMinimumWidth(260)
	local tries = 0
	local function update()
		if tries > 0 and not (state.owner == owner and tip:IsShown() and owner:IsVisible() and current() == r) then return end
		if tries > 0 then tip:ClearLines() end
		tries = tries + 1
		-- Descriptions and rewards may still be on their way from the server.
		local complete = Fill(r, tries >= 8)
		-- Right beside the quest, so the mouse can go straight there.
		local scale = tip:GetEffectiveScale()
		local room = UIParent:GetWidth() * UIParent:GetEffectiveScale() - (owner:GetRight() or 0) * owner:GetEffectiveScale()
		state.side = room > (tip:GetWidth() + 30) * scale and "RIGHT" or "LEFT"
		tip:ClearAllPoints()
		if state.side == "RIGHT" then
			tip:SetPoint("TOPLEFT", owner, "TOPRIGHT", 24, 8)
		else
			tip:SetPoint("TOPRIGHT", owner, "TOPLEFT", -10, 8)
		end
		if not complete and tries < 8 then ns.Timer.After(0.4, update) end
	end
	update()
end

-- `current` returns the quest the owner shows now, since rows are reused while scrolling.
function B.Tooltip(owner, r, current)
	if not r then return end
	if tip and tip:IsShown() and state.owner then
		if state.owner == owner and state.record == r then
			state.over, state.pending = true, nil
			return
		elseif state.owner ~= owner then
			state.pending = { owner = owner, record = r, current = current, at = GetTime() + SWITCH }
			return
		end
	end
	Open(owner, r, current)
end

-- The mouse left a quest. The popup closes by itself unless the mouse is on its way there.
function B.LeaveTooltip(owner)
	if state.pending and state.pending.owner == owner then state.pending = nil end
	if state.owner == owner then state.over, state.lastOver = false, GetTime() end
end
