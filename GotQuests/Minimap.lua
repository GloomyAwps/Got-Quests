-- Minimap button. Left-click opens Got Quests?, right-click the quest list, drag to move.
local _, ns = ...

local button

local function Place()
	local angle = math.rad(ns.db.minimapAngle)
	local radius = Minimap:GetWidth() / 2 + 6
	button:ClearAllPoints()
	button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function FollowCursor()
	local x, y = GetCursorPosition()
	local scale = Minimap:GetEffectiveScale()
	local cx, cy = Minimap:GetCenter()
	ns.db.minimapAngle = math.deg(math.atan2(y / scale - cy, x / scale - cx)) % 360
	Place()
end

local function ShowTooltip(self)
	GameTooltip:SetOwner(self, "ANCHOR_LEFT")
	GameTooltip:SetText("Got Quests?")
	GameTooltip:AddLine("Left-click: request quests", 1, 1, 1)
	GameTooltip:AddLine("Right-click: all quests", 1, 1, 1)
	GameTooltip:AddLine("Drag: move this button", 1, 1, 1)
	GameTooltip:AddLine("/gq minimap hides it", 0.6, 0.6, 0.6)
	GameTooltip:Show()
end

ns.On("PLAYER_LOGIN", function()
	button = CreateFrame("Button", "GotQuestsMinimapButton", Minimap)
	button:SetSize(32, 32)
	button:SetFrameStrata("MEDIUM")
	button:SetFrameLevel(8)
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	button:RegisterForDrag("LeftButton")

	local icon = button:CreateTexture(nil, "ARTWORK")
	icon:SetAllPoints()
	icon:SetTexture(ns.LOGO)
	button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")

	button:SetScript("OnClick", function(_, which)
		GameTooltip:Hide()
		if which == "RightButton" then ns.ToggleBrowser() else ns.Toggle() end
	end)
	button:SetScript("OnDragStart", function(self)
		GameTooltip:Hide()
		self:SetScript("OnUpdate", FollowCursor)
	end)
	button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
	button:SetScript("OnEnter", ShowTooltip)
	button:SetScript("OnLeave", function() GameTooltip:Hide() end)

	Place()
	button:SetShown(not ns.db.minimapHidden)
end)

function ns.ToggleMinimapButton()
	ns.db.minimapHidden = not ns.db.minimapHidden
	button:SetShown(not ns.db.minimapHidden)
	ns.Print(ns.db.minimapHidden and "Minimap button hidden. Type |cffffff00/gq minimap|r to bring it back." or "Minimap button shown.")
end
