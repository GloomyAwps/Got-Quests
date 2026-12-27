-- First launch: ask whether to help other players. Nothing happens until this is answered.
local _, ns = ...
local T = ns.Theme

local win

local function Choose(help, autoJoin)
	ns.db.asked, ns.db.help, ns.db.autoJoin = true, help, autoJoin
	win:Hide()
	ns.Print("Saved. Type |cffffff00/gq|r to request quests or change this.")
	if ns.Refresh then ns.Refresh() end
end

local function Build()
	win = T.Window("GotQuestsWelcomeFrame", "Welcome to Got Quests?", 430, 258, "DIALOG")
	win:SetPoint("CENTER", 0, 80)
	local text = T.Label(win.body, "When someone asks for quests you have, you can join their group, share them, and leave again.\n\nThis never happens in combat, in dungeons, or while you're in a group. Would you like to help?", "small")
	text:SetPoint("TOPLEFT", 24, -38)
	text:SetWidth(382)
	text:SetJustifyH("LEFT")
	local function Option(label, y, primary, help, autoJoin)
		local b = T.Button(win.body, label, 300, 28, primary)
		b:SetPoint("TOP", 0, y)
		b:SetScript("OnClick", function() Choose(help, autoJoin) end)
		return b
	end
	win.auto = Option("Yes, join and share automatically", -112, true, true, true)
	win.manual = Option("Yes, but show me the invite first", -144, false, true, false)
	win.never = Option("No thanks", -176, false, false, false)
end

function ns.ShowWelcome()
	if ns.db.asked or InCombatLockdown() or ns.Restricted() then return end
	if not win then Build() end
	win:Show()
end

ns.On("PLAYER_LOGIN", function() ns.Timer.After(5, ns.ShowWelcome) end)
