-- Searchable list of every quest in the game.
-- Levels, areas and XP come from the built-in QuestData.lua. Money and objectives come from
-- the game itself, which loads them bit by bit.
local _, ns = ...
local T = ns.Theme

local B = { sort = "level", descending = false, text = "", area = nil, min = 0, max = 0,
	minXP = 0, minMoney = 0, mine = true, hideDone = true, shareable = false }
ns.browser = B

local records, results = {}, {}
local byId = {}

-- Quests that aren't tied to a place are grouped by these IDs instead.
local SORTS = {
	[-1] = "Epic", [-22] = "Seasonal", [-24] = "Herbalism", [-61] = "Warlock", [-81] = "Warrior",
	[-82] = "Shaman", [-101] = "Fishing", [-121] = "Blacksmithing", [-141] = "Paladin", [-161] = "Mage",
	[-162] = "Rogue", [-181] = "Alchemy", [-182] = "Leatherworking", [-201] = "Engineering",
	[-261] = "Hunter", [-262] = "Priest", [-263] = "Druid", [-264] = "Tailoring", [-284] = "Special",
	[-304] = "Cooking", [-324] = "First Aid", [-344] = "Legendary", [-364] = "Darkmoon Faire",
	[-365] = "Ahn'Qiraj War", [-366] = "Lunar Festival", [-367] = "Reputation", [-368] = "Invasion",
	[-369] = "Midsummer",
}

-- Race masks go past 32 bits on Forever, so test bits with plain arithmetic.
local function HasBit(mask, bit)
	return math.floor(mask / bit) % 2 == 1
end

---------------------------------------------------------------- loading
local function AreaName(zone)
	if not zone or zone == 0 then return "Other" end
	if zone < 0 then return SORTS[zone] or "Other" end
	local name = C_Map.GetAreaInfo(zone)
	return name and name ~= "" and name or "Other"
end

-- Race masks use one bit per race; the two Skyborne races sit far above the rest.
local function RaceBit(raceID)
	if raceID == 95 then return 2 ^ 32 elseif raceID == 96 then return 2 ^ 33 end
	return 2 ^ ((raceID or 1) - 1)
end

local function LoadAll()
	local _, _, raceID = UnitRace("player")
	local _, _, classID = UnitClass("player")
	local raceBit, classBit = RaceBit(raceID), 2 ^ ((classID or 1) - 1)
	local horde = UnitFactionGroup("player") == "Horde"
	local otherSide = horde and "1" or "2"
	local areaNames, areas, seen, n = {}, {}, {}, 0

	for _, block in ipairs(ns.questData) do
		for line in block:gmatch("[^\n]+") do
			local id, name, level, need, zone, xp, races, classes, side, share, giver, hordeGiver, leadsTo, oneOf, allOf = strsplit("|", line)
			zone, races, classes = tonumber(zone) or 0, tonumber(races) or 0, tonumber(classes) or 0
			local area = areaNames[zone]
			if not area then
				area = AreaName(zone)
				areaNames[zone] = area
				if not seen[area] then
					seen[area] = true
					table.insert(areas, area)
				end
			end
			if horde and hordeGiver and hordeGiver ~= "" then giver = hordeGiver end
			local r = { id = tonumber(id), name = name, level = tonumber(level) or 0,
				need = tonumber(need) or 0, area = area, base = tonumber(xp) or 0,
				mine = side ~= otherSide and (races == 0 or HasBit(races, raceBit))
					and (classes == 0 or HasBit(classes, classBit)),
				giver = giver ~= "" and giver or nil, share = share == "1" or (share == "?" and "maybe"),
				otherSide = side == otherSide,
				oneOf = oneOf ~= "" and oneOf or nil, allOf = allOf ~= "" and allOf or nil,
				zone = zone, leadsTo = leadsTo ~= "" and leadsTo or nil,
				search = (name .. " " .. area):lower() }
			if ns.db.canShare[r.id] ~= nil then r.share = ns.db.canShare[r.id] end
			table.insert(records, r)
			byId[r.id] = r
			n = n + 1
			B.loaded = n
			if n % 50 == 0 and debugprofilestop() - B.sliceStart > 8 then coroutine.yield() end
		end
	end
	ns.questData = nil -- the text isn't needed any more
	table.sort(areas)
	B.areas = areas
end

-- Start loading. Work is spread over frames so the game doesn't freeze.
function B.Load()
	if B.state then return end
	B.state, B.loaded = "loading", 0
	local co = coroutine.create(LoadAll)
	local function step()
		B.sliceStart = debugprofilestop()
		local ok, err = coroutine.resume(co)
		if not ok then
			B.state, B.message = "failed", "The quest list could not be loaded: " .. tostring(err)
		elseif coroutine.status(co) == "dead" then
			B.state = "ready"
			B.LearnFromLog()
			B.Query()
			if ns.Refresh then ns.Refresh() end
			ns.map.Refresh()
		else
			ns.Timer.After(0, step)
		end
		B.Refresh()
	end
	step()
end

---------------------------------------------------------------- rewards
-- XP at my level. Forever pays 100, 80, 60 then 50% as a quest falls behind me.
function B.XP(r)
	local mine = UnitLevel("player")
	-- Not in the built-in data: use the game's own number, which is 0 until it has loaded.
	if r.base == 0 then return GetQuestLogRewardXP(r.id) or 0 end
	if mine >= 60 then return r.base end
	local share = math.max(5, math.min(10, 2 * (r.level - mine) + 20))
	if share == 10 then return r.base end
	local xp = r.base * share / 10
	local step = xp <= 100 and 5 or xp <= 500 and 10 or xp <= 1000 and 25 or 50
	return math.floor(xp / step + 0.5) * step
end

-- Copper, or nil while the game hasn't told us yet.
local money, asked, queue = {}, {}, {}
function B.Money(r)
	if money[r.id] then return money[r.id] end
	local amount = GetQuestLogRewardMoney(r.id) or 0
	if amount > 0 or HaveQuestRewardData(r.id) then
		money[r.id] = amount
		return amount
	end
end

function B.LoadMoney()
	local sent = 0
	while B.queueAt and B.queueAt <= #queue and sent < 2 do
		local r = queue[B.queueAt]
		B.queueAt = B.queueAt + 1
		if not asked[r.id] and not B.Money(r) then
			asked[r.id] = true
			C_QuestLog.RequestLoadQuestByID(r.id)
			sent = sent + 1
		end
	end
end

-- Ask the game for one quest's money soon. Used by the request window.
local wanted = {}
function B.Want(r)
	if not asked[r.id] then
		asked[r.id] = true
		table.insert(wanted, r.id)
	end
end

ns.On("QUEST_DATA_LOAD_RESULT", function(id)
	if asked[id] then B.dirty, B.moneyArrived = true, true end
end)

function B.Record(id) return byId[id] end

-- r.share is true, false or "maybe": the data doesn't say for most quests that are new in
-- Forever. The game does know for quests in someone's log, so remember what we find out.
function B.Learn(id, canShare)
	ns.db.canShare[id] = canShare
	if byId[id] then byId[id].share = canShare end
end

function B.LearnFromLog()
	for i = 1, (C_QuestLog.GetNumQuestLogEntries()) do
		local info = C_QuestLog.GetInfo(i)
		if info and not info.isHeader and byId[info.questID] and byId[info.questID].share == "maybe" then
			B.Learn(info.questID, C_QuestLog.IsPushableQuest(info.questID) and true or false)
		end
	end
end
ns.On("QUEST_ACCEPTED", function() ns.Timer.After(1, B.LearnFromLog) end)

-- The unfinished quest that directly blocks this one, or nil if I can start it.
local function Blocker(r)
	if r.allOf then
		for id in r.allOf:gmatch("%d+") do
			local p = byId[tonumber(id)]
			if p and not C_QuestLog.IsQuestFlaggedCompleted(p.id) then return p end
		end
	end
	if r.oneOf then -- any one of these is enough
		local first
		for id in r.oneOf:gmatch("%d+") do
			id = tonumber(id)
			if C_QuestLog.IsQuestFlaggedCompleted(id) then return end
			local p = byId[id]
			if p and (not first or (p.mine and not first.mine)) then first = p end
		end
		return first
	end
end

-- Earlier quests still to do, nearest first. The last one is where to start or continue.
function B.ChainBefore(r)
	local steps, seen = {}, { [r.id] = true }
	local step = Blocker(r)
	while step and not seen[step.id] do
		seen[step.id] = true
		table.insert(steps, step)
		if C_QuestLog.IsOnQuest(step.id) then break end
		step = Blocker(step)
	end
	return steps
end

-- Every quest my character can do that belongs to a request target. `anyone` includes
-- quests for other factions, races and classes.
function B.ForTarget(target, anyone)
	local out = {}
	local d = target.kind == "D" and ns.dungeonByKey[target.value]
	local areas = {}
	for _, id in ipairs(d and d.areas or {}) do areas[id] = true end
	local want = target.kind == "T" and ns.Normalize(target.value)
	if want and #want < 3 then return out end
	local min, max = target.min or 0, target.max or 0
	for _, r in ipairs(records) do
		if (r.mine or anyone) and (min == 0 or r.level >= min) and (max == 0 or r.level <= max) then
			local ok
			if d then
				ok = areas[r.zone] or r.leadsTo == target.value
			elseif target.kind == "Z" then
				ok = ns.ZoneMatches(target.value, ns.Normalize(r.area))
			elseif target.kind == "Q" then
				ok = r.id == tonumber(target.value)
			elseif target.kind == "L" then
				ok = ("," .. target.value .. ","):find("," .. r.id .. ",", 1, true) ~= nil
			elseif target.kind == "P" then
				ok = ns.InLoop(target.value, r.id)
			elseif want then
				ok = ns.Normalize(r.search):find(want, 1, true) ~= nil
			else
				ok = min > 0 or max > 0
			end
			if ok then table.insert(out, r) end
		end
	end
	return out
end

---------------------------------------------------------------- searching
local function Compare(a, b)
	local x, y = a.key, b.key
	if x ~= y then
		if B.descending then return x > y end
		return x < y
	end
	if a.level ~= b.level then return a.level < b.level end
	return a.id < b.id
end

function B.Query()
	results, queue = {}, {}
	B.unknownMoney = 0
	local words = {}
	for word in B.text:lower():gmatch("%S+") do table.insert(words, word) end
	local min, max = B.min, B.max > 0 and B.max or 999
	if min > max then min, max = max, min end
	for _, r in ipairs(records) do
		local ok = r.level >= min and r.level <= max and (not B.area or r.area == B.area)
			and (not B.mine or r.mine) and (not B.shareable or r.share)
			and (B.minXP == 0 or B.XP(r) >= B.minXP)
			and not (B.hideDone and C_QuestLog.IsQuestFlaggedCompleted(r.id))
		if ok then
			for _, word in ipairs(words) do
				if not r.search:find(word, 1, true) then ok = false break end
			end
		end
		if ok then
			local m = B.Money(r)
			table.insert(queue, r)
			if not m then B.unknownMoney = B.unknownMoney + 1 end
			if B.minMoney == 0 or (m and m >= B.minMoney) then
				if B.sort == "xp" then r.key = B.XP(r)
				elseif B.sort == "money" then r.key = m or -1
				else r.key = r[B.sort] end
				table.insert(results, r)
			end
		end
	end
	B.queueAt = 1
	table.sort(results, Compare)
	return results
end

---------------------------------------------------------------- window
local ROW, VISIBLE = 20, 17
local win, chosen
local COLUMNS = {
	{ "level", "Level", 8, 50 }, { "name", "Quest", 62, 258 }, { "area", "Area", 324, 176 },
	{ "xp", "XP", 504, 74 }, { "money", "Gold", 582, 126 },
}

local function Row(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(716, ROW)
	T.RowSkin(b)
	b.cells = {}
	for _, c in ipairs(COLUMNS) do
		local f = T.Label(b)
		f:SetPoint("LEFT", c[3], 0)
		f:SetWidth(c[4])
		f:SetJustifyH("LEFT")
		f:SetWordWrap(false)
		b.cells[c[1]] = f
	end
	b:SetScript("OnClick", function(self)
		chosen = self.record
		B.Refresh()
	end)
	b:SetScript("OnEnter", function(self) B.Tooltip(self, self.record, function() return self.record end) end)
	b:SetScript("OnLeave", function() GameTooltip:SetMinimumWidth(0) GameTooltip:Hide() end)
	return b
end

local function Search()
	if B.state ~= "ready" then return end
	B.Query()
	win.scroll:SetVerticalScroll(0)
	B.Refresh()
end

local function AreaOptions()
	local out = { { "", "All areas" } }
	for _, name in ipairs(B.areas or {}) do table.insert(out, { name, name }) end
	return out
end

local function Build()
	win = T.Window("GotQuestsBrowserFrame", "All Quests", 762, 584, "HIGH")
	win:SetPoint("CENTER")
	T.AddPage(win)
	ns.AddFeedbackButton(win)
	T.BackButton(win)
	win.count = T.Label(win.body, "", "small", T.muted)
	win.count:SetPoint("TOPRIGHT", -18, -40)
	-- Everything else goes below that row
	local body = CreateFrame("Frame", nil, win.body)
	body:SetPoint("TOPLEFT", 0, -30)
	body:SetPoint("BOTTOMRIGHT")

	local function Text(text, x, y, size, color)
		local f = T.Label(body, text, size, color)
		f:SetPoint("TOPLEFT", x, y)
		return f
	end
	local function Box(x, y, width, letters, numeric, apply)
		local e = T.Input(body, width, letters, numeric, function(text)
			apply(text)
			-- Wait for a pause in typing before searching thousands of quests.
			win.typing = (win.typing or 0) + 1
			local mark = win.typing
			ns.Timer.After(0.25, function() if win.typing == mark then Search() end end)
		end)
		e:SetPoint("TOPLEFT", x, y)
		return e
	end
	local function Check(key, label, x, y)
		T.Check(body, label, B[key], function(on)
			B[key] = on
			Search()
		end):SetPoint("TOPLEFT", x, y)
	end

	Text("Search", 18, -42, "small", T.muted)
	win.search = Box(64, -36, 196, 50, false, function(t) B.text = t end)
	Text("Area", 276, -42, "small", T.muted)
	win.area = T.Dropdown(body, 190, AreaOptions, function() return B.area or "" end, function(value)
		B.area = value ~= "" and value or nil
		Search()
	end)
	win.area:SetPoint("TOPLEFT", 308, -36)
	Text("Levels", 516, -42, "small", T.muted)
	Box(560, -36, 36, 2, true, function(t) B.min = tonumber(t) or 0 end)
	Text("to", 602, -42, "small", T.muted)
	Box(620, -36, 36, 2, true, function(t) B.max = tonumber(t) or 0 end)

	Text("Min XP", 18, -70, "small", T.muted)
	Box(64, -64, 60, 6, true, function(t) B.minXP = tonumber(t) or 0 end)
	Text("Min gold", 138, -70, "small", T.muted)
	Box(192, -64, 68, 12, false, function(t) B.minMoney = ns.ParseMoney(t) end)
	Check("mine", "For my character", 276, -66)
	Check("hideDone", "Hide completed", 420, -66)
	Check("shareable", "Shareable only", 560, -66)

	T.Panel(body, 14, -94, 734, 366)
	win.headers = {}
	for _, c in ipairs(COLUMNS) do
		local h = CreateFrame("Button", nil, body)
		h:SetSize(c[4], 18)
		h:SetPoint("TOPLEFT", 16 + c[3], -97)
		h.text = T.Label(h)
		h.text:SetPoint("LEFT")
		h.arrow = h:CreateTexture(nil, "ARTWORK")
		h.arrow:SetTexture("Interface\\AddOns\\GotQuests\\Art\\Arrow")
		h.arrow:SetSize(12, 12)
		h.arrow:SetPoint("LEFT", h.text, "RIGHT", 3, 0)
		h:SetScript("OnClick", function()
			if B.sort == c[1] then
				B.descending = not B.descending
			else
				B.sort, B.descending = c[1], c[1] == "xp" or c[1] == "money" -- best rewards first
			end
			Search()
		end)
		win.headers[c[1]] = h
	end
	local line = body:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 0.78, 0.35, 0.3)
	line:SetSize(722, 1)
	line:SetPoint("TOPLEFT", 20, -115)

	local scroll = T.Scroll(body, 716, ROW * VISIBLE, ROW * 3)
	scroll:SetPoint("TOPLEFT", 16, -117)
	scroll.OnMoved = function() B.Draw() end
	win.scroll, win.child, win.rows = scroll, scroll.child, {}
	-- Only the rows on screen exist; they are reused while scrolling.
	for i = 1, VISIBLE + 1 do win.rows[i] = Row(scroll.child) end

	win.message = T.Label(body, "", "normal", T.muted)
	win.message:SetPoint("CENTER")
	win.message:SetWidth(480)
	win.detail = Text("", 18, -468, "normal", T.gold)
	win.detail:SetWidth(410)
	win.detail:SetJustifyH("LEFT")
	win.detail:SetWordWrap(false)
	win.why = Text("", 18, -486)
	win.nearby = ns.AskNearbyButton(body, 120, 28, function()
		return chosen and { kind = "Q", value = tostring(chosen.id) }
	end)
	win.nearby:SetPoint("TOPLEFT", 440, -467)
	win.button = T.Button(body, "Request this quest", 180, 28, true)
	win.button:SetPoint("TOPLEFT", 568, -467)
	win.button:SetScript("OnClick", function()
		if not chosen then return end
		ns.Request({ kind = "Q", value = tostring(chosen.id) })
	end)
end

function B.Draw()
	local first = math.floor((win.scroll:GetVerticalScroll() or 0) / ROW)
	for i, row in ipairs(win.rows) do
		local r = results[first + i]
		row.record = r
		row:SetShown(r ~= nil)
		if r then
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", 0, -(first + i - 1) * ROW)
			local m, xp = B.Money(r), B.XP(r)
			row.cells.level:SetText(tostring(r.level))
			row.cells.name:SetText(r.name)
			row.cells.area:SetText(r.area)
			row.cells.xp:SetText(xp > 0 and BreakUpLargeNumbers(xp) or "-")
			row.cells.money:SetText(m == nil and "..." or m > 0 and ns.CoinText(m) or "-")
			if C_QuestLog.IsQuestFlaggedCompleted(r.id) then
				row.cells.name:SetTextColor(unpack(T.muted))
			elseif C_QuestLog.IsOnQuest(r.id) then
				row.cells.name:SetTextColor(unpack(T.teal))
			else
				row.cells.name:SetTextColor(unpack(T.gold))
			end
			row.selected:SetShown(chosen == r)
		end
	end
end

local function WhyNot(r)
	if C_QuestLog.IsOnQuest(r.id) then return "You already have this quest." end
	if C_QuestLog.IsQuestFlaggedCompleted(r.id) then return "You have completed this quest." end
	if not r.share then return "This quest can't be shared. Pick it up from the quest giver." end
	if not r.mine then return "This quest isn't available to your race, class or faction." end
	local chain = B.ChainBefore(r)
	if #chain > 0 then return ("You need to finish %s first."):format(chain[1].name) end
	if UnitLevel("player") < r.need then return ("You need to be level %d for this quest."):format(r.need) end
end

function B.Refresh()
	if not win or not win:IsShown() then return end
	for _, c in ipairs(COLUMNS) do
		local h, on = win.headers[c[1]], B.sort == c[1]
		h.text:SetText(c[2])
		h.text:SetTextColor(unpack(on and T.gold or T.teal))
		h.arrow:SetShown(on)
		h.arrow:SetRotation(B.descending and 0 or math.pi) -- down: highest first
	end
	if B.state == "ready" then
		win.message:SetText(#results == 0 and "No quests match." or "")
		local text = BreakUpLargeNumbers(#results) .. " quests"
		if B.unknownMoney > 0 then
			text = ("%s   (still loading gold rewards for %d)"):format(text, B.unknownMoney)
		end
		win.count:SetText(text)
	else
		win.message:SetText(B.message or ("Loading quests... %d"):format(B.loaded or 0))
		win.count:SetText("")
	end
	win.area:Update()
	win.child:SetHeight(math.max(1, #results * ROW))
	B.Draw()
	local why = chosen and WhyNot(chosen)
	win.detail:SetText(chosen and chosen.name or "Click a quest to request it.")
	win.why:SetText(chosen and (why or (chosen.giver and "Starts with " .. chosen.giver) or "") or "")
	win.button:SetUsable(chosen ~= nil and not why)
	win.nearby:SetUsable(chosen ~= nil and not why)
end

function ns.ToggleBrowser(text)
	if not win then
		Build()
	elseif win:IsShown() and not text then
		return win:Hide()
	end
	T.Swap(win) -- takes the main menu's place
	B.Load()
	if text then
		B.text = text
		win.search:SetText(text)
		Search()
	end
	B.Refresh()
end

ns.Timer.NewTicker(0.1, function()
	if win and win:IsShown() and B.state == "ready" then B.LoadMoney() end
	local id = table.remove(wanted, 1)
	if id then C_QuestLog.RequestLoadQuestByID(id) end
end)
ns.Timer.NewTicker(1.5, function()
	if B.moneyArrived then
		B.moneyArrived = false
		ns.Refresh()
		ns.map.Refresh()
	end
	if B.dirty and win and win:IsShown() and B.state == "ready" then
		B.dirty = false
		-- Rewards arrived: re-sort, but keep our place in the loading queue.
		local at, old = B.queueAt, queue
		B.Query()
		queue, B.queueAt = old, at
		B.Refresh()
	end
end)
