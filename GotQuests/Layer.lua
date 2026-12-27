-- Layers. Busy zones exist in several copies, and people on different copies can't see each
-- other. Sharing is always tried first; this is for when that doesn't get through. Grouping moves members to the leader's layer, but only after a
-- countdown or once they agree to refresh. These helpers let the rest of the addon wait for it.
local _, ns = ...
local T = ns.Theme

local L = {}
ns.Layer = L

-- Why I can't see a group member: "LAYER" (will sort itself out), "RULES" (a different kind of
-- server rules, so it never will outside dungeons), or nil when nothing is in the way.
function L.Apart(unit)
	local reason = unit and UnitPhaseReason(unit)
	if reason == nil or ns.IsSecret(reason) then return end
	if reason == Enum.PhaseReason.RuleSet then return "RULES" end
	return "LAYER"
end

-- Is the game about to move me?
local function Pending()
	local left = GetEvictionTimeRemaining()
	return left ~= nil and not ns.IsSecret(left) and left > 0
end
L.Pending = Pending

---------------------------------------------------------------- the prompt
local win, dismissed, since
local PATIENCE = 15 -- seconds to see whether sharing works anyway

local function Build()
	win = T.Window("GotQuestsLayerFrame", "Different layer", 380, 176, "DIALOG")
	win:SetPoint("TOP", 0, -140)
	win.text = T.Label(win.body, "", "small")
	win.text:SetPoint("TOPLEFT", 24, -40)
	win.text:SetWidth(332)
	win.text:SetJustifyH("LEFT")
	win.now = T.Button(win.body, "Refresh now", 156, 28, true)
	win.now:SetPoint("TOPLEFT", 26, -96)
	win.now:SetScript("OnClick", function()
		if InCombatLockdown() then return ns.Print("You can refresh once you're out of combat.") end
		if Pending() then C_PlayerInteractionManager.ShardTransferConfirm() end
		win:Hide()
	end)
	win.later = T.Button(win.body, "Later", 156, 28)
	win.later:SetPoint("TOPLEFT", 198, -96)
	win.later:SetScript("OnClick", function() win:Hide() end)
end

-- Who I'm waiting to meet, and what to say about it. Nil when it doesn't matter.
local function Reason()
	local unit, name, what = ns.HelpingUnit()
	if unit then
		return unit, ("%s needs your %squests but is on another layer. Refresh to move to theirs. It also happens by itself when the game's countdown ends."):format(name, what)
	end
	unit, name = ns.requester.WaitingFor()
	if unit then
		return unit, ("%s has quests for you but is on another layer. Refresh to move to your group's layer. It also happens by itself when the game's countdown ends."):format(name)
	end
end

-- Only the person the game wants to move gets the prompt, once per meeting.
ns.Timer.NewTicker(1, function()
	local unit, text = Reason()
	local needed = unit and L.Apart(unit) == "LAYER" and Pending()
	if not needed then
		if win and win:IsShown() then win:Hide() end
		if not unit then dismissed = nil end
		since = nil
		return
	end
	since = since or GetTime()
	if GetTime() - since < PATIENCE then return end
	local guid = UnitGUID(unit)
	if dismissed == guid then return end
	dismissed = guid
	if not win then Build() end
	win.text:SetText(text)
	win:Show()
end)
