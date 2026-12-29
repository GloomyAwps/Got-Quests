-- Reading the quest log.
local _, ns = ...

local function InRange(target, level)
	local min, max = target.min or 0, target.max or 0
	return (min == 0 or level >= min) and (max == 0 or level <= max)
end

-- Quests in my log that fit the target and that the game allows me to share,
-- as { id, level, xp, money }.
function ns.ShareableFor(target)
	local quests, header = {}, ""
	for i = 1, (C_QuestLog.GetNumQuestLogEntries()) do
		local info = C_QuestLog.GetInfo(i)
		if info then
			if info.isHeader then
				header = info.title
			elseif not info.isHidden and not info.isTask and InRange(target, info.level or 0)
				and C_QuestLog.IsPushableQuest(info.questID) then
				local _, objectives = GetQuestLogQuestText(i)
				if ns.TargetMatches(target, header, info.title, objectives, info.questID) then
					table.insert(quests, { id = info.questID, level = info.level or 0,
						xp = GetQuestLogRewardXP(info.questID) or 0, money = GetQuestLogRewardMoney(info.questID) or 0 })
				end
			end
		end
	end
	return quests
end

function ns.NeedQuest(id)
	return not C_QuestLog.IsOnQuest(id) and not C_QuestLog.IsQuestFlaggedCompleted(id)
end

function ns.FreeQuestSlots()
	local _, count = C_QuestLog.GetNumQuestLogEntries()
	return math.max(0, C_QuestLog.GetMaxNumQuestsCanAccept() - (count or 0))
end

local requested = {}
local function Load(id)
	if not requested[id] then
		requested[id] = true
		C_QuestLog.RequestLoadQuestByID(id)
	end
end

-- Rewards for me. The helper's numbers are only a stand-in until the game has loaded
-- the quest, because XP can depend on the character's level. Third result: money still loading.
function ns.Rewards(q)
	if q.record then -- from the built-in list
		local money = ns.browser.Money(q.record)
		if not money then ns.browser.Want(q.record) end
		return ns.browser.XP(q.record), money or q.money or 0, money == nil and q.money == nil and not ns.browser.GaveUp(q.record)
	end
	if HaveQuestRewardData(q.id) then
		local xp, money = GetQuestLogRewardXP(q.id) or 0, GetQuestLogRewardMoney(q.id) or 0
		if xp > 0 or money > 0 then return xp, money end
	else
		Load(q.id)
	end
	return q.xp or 0, q.money or 0
end

function ns.PassesFilter(q, target)
	if target and (target.kind == "Q" or target.kind == "L") then return true end -- asked for by name
	if q.record and not ns.db.useMinMoney then -- don't ask the server for gold nobody wants to know
		return not ns.db.useMinXP or ns.browser.XP(q.record) >= ns.db.minXP
	end
	local xp, money, unknown = ns.Rewards(q)
	return (not ns.db.useMinXP or xp >= ns.db.minXP)
		and (not ns.db.useMinMoney or (not unknown and money >= ns.db.minMoney)), unknown
end

-- "1g 50s", "50s", "3 silver" or a plain number of gold (0.03 or 0,03) -> copper
function ns.ParseMoney(text)
	text = (text or ""):lower():gsub(",", ".")
	if tonumber(text) then return math.floor(tonumber(text) * 10000 + 0.5) end
	local total = 0
	for amount, unit in text:gmatch("(%d*%.?%d+)%s*([gsc])") do
		total = total + tonumber(amount) * (unit == "g" and 10000 or unit == "s" and 100 or 1)
	end
	return math.floor(total + 0.5)
end

-- Money with the game's own gold, silver and copper coin icons, for display.
function ns.CoinText(copper)
	return C_CurrencyInfo.GetCoinTextureString(copper, 12)
end

-- Money as plain text such as "1g 20s", for boxes you can type in.
function ns.FormatMoney(copper)
	local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
	local out = {}
	if g > 0 then table.insert(out, g .. "g") end
	if s > 0 then table.insert(out, s .. "s") end
	if c > 0 then table.insert(out, c .. "c") end
	return table.concat(out, " ")
end

function ns.QuestTitle(id)
	local title = C_QuestLog.GetTitleForQuestID(id)
	if title and title ~= "" then return title end
	local r = ns.browser and ns.browser.Record(id)
	if r then return r.name end
	Load(id)
	return "Quest #" .. id
end

ns.On("QUEST_DATA_LOAD_RESULT", function(id, ok)
	if ok and requested[id] and ns.Refresh then ns.Refresh() end
end)
