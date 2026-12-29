-- Feedback window. Addons can't open a web page, so this gives people a link and a ready-made
-- report to copy. The report holds nothing that identifies the player.
local ADDON, ns = ...
local T = ns.Theme

local win

local function Meta(key) return C_AddOns.GetAddOnMetadata(ADDON, key) or "?" end

function ns.BugReport()
	local version, build = GetBuildInfo()
	local map = C_Map.GetMapInfo(ns.MyMap())
	local _, class = UnitClass("player")
	local req = ns.requester.Get()
	local out = {
		"Got Quests? " .. ns.RELEASE,
		("Game: %s (%s), %s"):format(version, build, GetLocale()),
		("Character: level %d %s, %s"):format(UnitLevel("player"), class or "?", UnitFactionGroup("player") or "?"),
		("Zone: %s"):format(map and map.name or "?"),
		("Network: %s, channel messages %s"):format(ns.net.Describe(), tostring(ns.net.ChannelWorks())),
		"Chat: " .. ns.chatResult,
	}
	if req then
		local count = {}
		for _, q in pairs(req.quests) do count[q.state] = (count[q.state] or 0) + 1 end
		local parts = {}
		for state, n in pairs(count) do table.insert(parts, state .. " " .. n) end
		table.sort(parts)
		-- The status can name a helper, who shouldn't end up in a public comment.
		local status = req.status or ""
		for sender in pairs(req.helpers) do
			local from, to = status:find(sender, 1, true)
			if from then status = status:sub(1, from - 1) .. "(helper)" .. status:sub(to + 1) end
		end
		table.insert(out, ("Last request: %s [%s] %s"):format(ns.TargetName(req.target), table.concat(parts, ", "), status))
	end
	local e = ns.db.lastError
	table.insert(out, e and ("Last error (%s, version %s): %s"):format(e.time, e.version, e.text) or "Last error: none")
	table.insert(out, "")
	table.insert(out, "What happened: ")
	return table.concat(out, "\n")
end

-- A box whose text can be selected and copied but not changed.
local function CopyBox(parent, width, height, multiline)
	local holder = CreateFrame("Frame", nil, parent)
	holder:SetSize(width, height)
	T.Skin(holder, "Field")
	local e = CreateFrame("EditBox", nil, holder)
	e:SetPoint("TOPLEFT", 8, multiline and -8 or 0)
	e:SetPoint("BOTTOMRIGHT", -8, multiline and 8 or 0)
	e:SetFontObject(GameFontHighlightSmall)
	e:SetAutoFocus(false)
	e:SetMultiLine(multiline or false)
	function e:Fill(text)
		self.original = text
		self:SetText(text)
		self:SetCursorPosition(0)
	end
	e:SetScript("OnTextChanged", function(self, byUser)
		if byUser and self.original then
			self:SetText(self.original)
			self:HighlightText()
		end
	end)
	e:SetScript("OnEditFocusGained", function(self)
		self:HighlightText()
		if holder.button then holder.button:ShowState("ready") end
	end)
	e:SetScript("OnEditFocusLost", function(self)
		self:HighlightText(0, 0)
		if holder.button and holder.button.state == "ready" then holder.button:ShowState() end
	end)
	-- The game does the copying itself; this only notices it so we can say so.
	e:SetScript("OnKeyDown", function(_, key)
		if key == "C" and (IsControlKeyDown() or IsMetaKeyDown()) and holder.button then
			holder.button:ShowState("copied")
		end
	end)
	e:SetScript("OnMouseUp", function(self) self:HighlightText() end)
	e:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	holder:EnableMouse(true)
	holder:SetScript("OnMouseDown", function() e:SetFocus() end)
	holder.box = e
	return holder
end

-- Addons aren't allowed to write to the clipboard, so this selects the text and asks for
-- the one key press that has to come from the player.
local function CopyButton(parent, box, label)
	local b = T.Button(parent, label, 104, 22)
	box.button = b
	function b:ShowState(state)
		self.state = state
		self:SetActive(state ~= nil)
		self:SetText(state == "ready" and "Press Ctrl+C" or state == "copied" and "Copied!" or label)
		if state == "copied" then
			ns.Timer.After(2, function()
				if self.state == "copied" then self:ShowState() end
			end)
		end
	end
	b:SetScript("OnClick", function()
		box.box:SetFocus()
		box.box:HighlightText()
		b:ShowState("ready")
	end)
	return b
end

local function Build()
	win = T.Window("GotQuestsFeedbackFrame", "Feedback", 470, 388, "DIALOG")
	win:SetPoint("CENTER")
	local function Text(text, y, color)
		local f = T.Label(win.body, text, "small", color)
		f:SetPoint("TOPLEFT", 24, y)
		f:SetWidth(422)
		f:SetJustifyH("LEFT")
		return f
	end
	Text("Found a bug or have an idea? Leave a comment on the Got Quests? page. Press a copy button, then Ctrl+C.", -36)
	Text("1. Open this page in your browser", -72, T.gold)
	win.link = CopyBox(win.body, 422, 26)
	win.link:SetPoint("TOPLEFT", 24, -94)
	win.copyLink = CopyButton(win.body, win.link, "Copy link")
	win.copyLink:SetPoint("TOPLEFT", 342, -67)
	Text("2. Paste this into your comment and say what happened", -136, T.gold)
	win.report = CopyBox(win.body, 422, 168, true)
	win.report:SetPoint("TOPLEFT", 24, -158)
	win.copyReport = CopyButton(win.body, win.report, "Copy report")
	win.copyReport:SetPoint("TOPLEFT", 342, -131)
end

function ns.ShowFeedback()
	if not win then Build() end
	if win:IsShown() then return win:Hide() end
	win.link.box:Fill(Meta("X-Website"))
	win.report.box:Fill(ns.BugReport())
	win:Show()
	win.link.box:SetFocus() -- ready for Ctrl+C right away
end

-- Small button for the bottom corner of a page.
function ns.AddFeedbackButton(window)
	local b = T.Button(window, "Feedback", 80, 22)
	b:SetPoint("BOTTOMRIGHT", -14, 10)
	b:SetScript("OnClick", ns.ShowFeedback)
	window.feedback = b
end
