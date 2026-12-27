-- Following a route: a checklist in travel order, with an arrow to the next stop.
local _, ns = ...
local T = ns.Theme
local RT = ns.route

local F = {}
ns.follow = F

local win
local steps = {}
local auto -- start by itself when the current route request brings in quests

-- The route being followed, kept between sessions per character. It is a copy, so another
-- route can be planned on the map meanwhile.
local function Saved()
	return ns.db.follow and ns.db.follow[UnitGUID("player")]
end

local function Save(route)
	ns.db.follow = ns.db.follow or {}
	ns.db.follow[UnitGUID("player")] = route
end

function F.Active() return Saved() ~= nil end

local function Done(step)
	local route = Saved()
	return route and route.ticked[step.key] or false
end

function F.Current()
	for _, step in ipairs(steps) do
		if not Done(step) then return step end
	end
end

---------------------------------------------------------------- the window
local function Row(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(248, 20)
	T.RowSkin(b)
	b.box = T.Check(b, "", false, function() b:Click() end)
	b.box:SetPoint("LEFT", 2, 0)
	b.box:EnableMouse(false)
	b.text = T.Label(b, "", "small")
	b.text:SetPoint("LEFT", 26, 0)
	b.text:SetPoint("RIGHT", -4, 0)
	b.text:SetJustifyH("LEFT")
	b.text:SetWordWrap(false)
	b:SetScript("OnClick", function(self)
		local route = Saved()
		if not route then return end
		route.ticked[self.step.key] = not route.ticked[self.step.key] or nil
		F.Refresh()
	end)
	b:SetScript("OnEnter", function(self)
		ns.browser.Tooltip(self, ns.browser.Record(self.step.id), function() return ns.browser.Record(self.step.id) end)
	end)
	b:SetScript("OnLeave", function() GameTooltip:SetMinimumWidth(0) GameTooltip:Hide() end)
	return b
end

-- What's left of a quest, in the game's own words.
local function Left(id)
	for _, o in ipairs(C_QuestLog.GetQuestObjectives(id) or {}) do
		if not o.finished and o.text and o.text ~= "" then return o.text end
	end
end

-- Where I am, in the same coordinates as the route.
local function Me()
	local map = ns.MyMap()
	local at = C_Map.GetPlayerMapPosition(map, "player")
	if at then return RT.ToWorld(map, at.x * 1000, at.y * 1000) end
end

-- Point the arrow at the nearest spot for the current step.
local function Point()
	local step = win.step
	local c, x, y = Me()
	local best, tx, ty
	for _, p in ipairs(step and c and step.spots or {}) do
		if p.c == c then
			local far = (p.x - x) ^ 2 + (p.y - y) ^ 2
			if not best or far < best then best, tx, ty = far, p.x, p.y end
		end
	end
	local facing = best and GetPlayerFacing()
	if ns.IsSecret(facing) then facing = nil end
	local yards = best and math.sqrt(best)
	win.arrow:SetShown(facing ~= nil and yards > 15)
	if facing then
		-- World x grows to the west and y to the north; facing turns left from north.
		win.arrow:SetRotation(math.atan2(tx - x, ty - y) - facing)
	end
	win.distance:SetText(not step and "" or yards and (yards <= 15 and "You're here" or ("%d yards"):format(yards))
		or c and "On another continent" or "")
end

local function Build()
	win = T.Window("GotQuestsFollowFrame", "Your route", 290, 262, "MEDIUM")
	table.remove(UISpecialFrames) -- this one stays open when Escape is pressed
	win:SetPoint("RIGHT", -60, 40)
	win.footer:Hide()
	win.close:SetScript("OnClick", function() F.Stop("You stopped following your route. Press Follow on the map to pick it up again.") end)
	local body = win.body
	win.arrow = body:CreateTexture(nil, "ARTWORK")
	win.arrow:SetTexture("Interface\\AddOns\\GotQuests\\Art\\Pointer")
	win.arrow:SetSize(40, 40)
	win.arrow:SetPoint("CENTER", body, "TOPLEFT", 40, -58)
	local function Line(y, size, color)
		local f = T.Label(body, "", size, color)
		f:SetPoint("TOPLEFT", 72, y)
		f:SetWidth(202)
		f:SetJustifyH("LEFT")
		f:SetWordWrap(false)
		return f
	end
	win.what = Line(-34, "normal", T.gold)
	win.detail = Line(-51, "small", T.text)
	win.distance = Line(-66, "small", T.teal)
	T.Panel(body, 10, -86, 270, 152)
	win.list = T.Scroll(body, 248, 144)
	win.list:SetPoint("TOPLEFT", 14, -90)
	win:SetScript("OnUpdate", ns.Guarded(function(self, elapsed)
		self.wait = (self.wait or 0) - elapsed
		if self.wait <= 0 then
			self.wait = 0.05
			Point()
		end
	end))
end

function F.Refresh()
	local route = Saved()
	if not route then
		if win then win:Hide() end
		return
	end
	ns.browser.Load() -- for quest names and tooltips
	steps = RT.Steps(route)
	if #steps == 0 then return F.Stop("Your route is done. Nothing left to do on it!") end
	if not win then Build() end
	win.step = F.Current()
	win.what:SetText(win.step and (win.step.kind == "in" and "Hand in" or "Go do") or "All ticked off")
	win.detail:SetText(win.step and (win.step.kind == "do" and Left(win.step.id) or ns.QuestTitle(win.step.id)) or "")
	local parts, part = {}, {} -- quests with several places to go get "1 of 2"
	for _, step in ipairs(steps) do
		if step.kind == "do" then parts[step.id] = (parts[step.id] or 0) + 1 end
	end
	for i, step in ipairs(steps) do
		local row = win.list.rows[i]
		if not row then
			row = Row(win.list.child)
			row:SetPoint("TOPLEFT", 0, -(i - 1) * 20)
			win.list.rows[i] = row
		end
		row.step = step
		row.box:SetChecked(Done(step))
		row.selected:SetShown(step == win.step)
		local text = (step.kind == "in" and "Hand in: " or "Do: ") .. ns.QuestTitle(step.id)
		if step.kind == "do" and parts[step.id] > 1 then
			part[step.id] = (part[step.id] or 0) + 1
			text = ("%s (%d of %d)"):format(text, part[step.id], parts[step.id])
		end
		row.text:SetText(text)
		row.text:SetTextColor(unpack(Done(step) and T.muted or step.kind == "in" and T.teal or T.text))
		row:Show()
	end
	for i = #steps + 1, #win.list.rows do win.list.rows[i]:Hide() end
	win.list.child:SetHeight(#steps * 20)
	win:Show()
end

---------------------------------------------------------------- starting and stopping
-- Follow the route that is on the map now.
function F.Start()
	local points = {}
	for i, p in ipairs(RT.points) do points[i] = { c = p.c, x = p.x, y = p.y } end
	local route = { points = points, width = RT.width, handIn = RT.handIn, ticked = {} }
	if #RT.Steps(route) == 0 then
		return ns.Print("None of the quests in your log are on this route yet. Request some first.")
	end
	Save(route)
	F.Refresh()
end

function F.Stop(message)
	Save(nil)
	steps = {}
	if win then win:Hide() end
	if message then ns.Print(message) end
	ns.map.Refresh()
end

-- Start once the request for this route is over, if it brought anything.
function F.AfterRequest() auto = true end

ns.Timer.NewTicker(1, function()
	if not auto or ns.requester.Active() then return end
	auto = false
	local req = ns.requester.Get()
	for _, q in pairs(req and req.quests or {}) do
		if q.state == "got" then return F.Start() end
	end
end)

for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_LOG_UPDATE" }) do
	-- These come in bursts, so wait for the last one.
	ns.On(event, function()
		if F.soon or not ns.db or not F.Active() then return end
		F.soon = true
		ns.Timer.After(0.5, function()
			F.soon = false
			if F.Active() then F.Refresh() end
		end)
	end)
end

ns.On("PLAYER_LOGIN", function()
	ns.Timer.After(6, function() if F.Active() then F.Refresh() end end)
end)
