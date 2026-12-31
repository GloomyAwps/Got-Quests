-- The look of the addon: navy, gold and teal, to match the logo.
-- Every window, button, box and menu is built here instead of from Blizzard's templates.
local _, ns = ...

local T = {}
ns.Theme = T

local ART = "Interface\\AddOns\\GotQuests\\Art\\"

T.gold = { 1, 0.84, 0.42 }
T.text = { 0.90, 0.95, 0.96 }
T.white = { 1, 1, 1 }
T.yellow = { 1, 0.93, 0.30 }
T.orange = { 1, 0.60, 0.12 }
T.muted = { 0.50, 0.65, 0.72 }
T.teal = { 0.37, 0.89, 0.82 }
T.green = { 0.49, 0.86, 0.42 }
T.red = { 1, 0.42, 0.34 }
T.dark = { 0.16, 0.08, 0.01 }

-- A texture whose corners keep their shape at any size.
local function Slice(frame, file, margin, layer)
	local t = frame:CreateTexture(nil, layer or "BACKGROUND")
	t:SetTexture(ART .. file)
	t:SetTextureSliceMargins(margin, margin, margin, margin)
	t:SetAllPoints()
	return t
end

-- Give a plain frame one of the theme's backgrounds.
function T.Skin(frame, name) return Slice(frame, name, 7) end

function T.Label(parent, text, size, color)
	local f = parent:CreateFontString(nil, "OVERLAY", size == "large" and "GameFontNormalLarge"
		or size == "normal" and "GameFontNormal" or "GameFontNormalSmall")
	f:SetTextColor(unpack(color or T.text))
	f:SetText(text or "")
	return f
end

function T.Window(name, title, width, height, strata)
	local w = CreateFrame("Frame", name, UIParent)
	w:Hide()
	w:SetSize(width, height)
	w:SetFrameStrata(strata)
	w:SetToplevel(true)
	w:SetMovable(true)
	w:SetClampedToScreen(true)
	w:EnableMouse(true)
	w:RegisterForDrag("LeftButton")
	w:SetScript("OnDragStart", w.StartMoving)
	w:SetScript("OnDragStop", w.StopMovingOrSizing)
	table.insert(UISpecialFrames, name) -- Escape closes it
	Slice(w, "Window", 20)

	local caption = T.Label(w, title, "large", T.gold)
	caption:SetPoint("TOP", 0, -13)
	local line = w:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 0.78, 0.35, 0.35)
	line:SetHeight(1)
	line:SetPoint("TOPLEFT", 10, -37)
	line:SetPoint("TOPRIGHT", -10, -37)

	local badge = CreateFrame("Frame", nil, w)
	badge:SetSize(58, 58)
	badge:SetPoint("TOPLEFT", -16, 18)
	badge:SetFrameLevel(w:GetFrameLevel() + 20)
	local logo = badge:CreateTexture(nil, "ARTWORK")
	logo:SetAllPoints()
	logo:SetTexture(ns.LOGO)

	-- Hides the window directly. Blizzard's own close button refuses to close addon
	-- windows during combat.
	local close = CreateFrame("Button", nil, w)
	close:SetSize(24, 24)
	close:SetPoint("TOPRIGHT", -9, -8)
	close:SetFrameLevel(w:GetFrameLevel() + 20)
	close:SetNormalTexture(ART .. "Close")
	close:SetHighlightTexture(ART .. "CloseHover", "BLEND")
	close:SetScript("OnClick", function() w:Hide() end)
	w.close = close

	local footer = T.Label(w, "Developed by Gloomy Awps  -  v" .. ns.RELEASE, "small", T.muted)
	footer:SetPoint("BOTTOM", 0, 14)
	w.footer = footer

	-- Content is placed in here, below the title.
	w.body = CreateFrame("Frame", nil, w)
	w.body:SetPoint("TOPLEFT", 0, -14)
	w.body:SetPoint("BOTTOMRIGHT")
	return w
end

-- Windows that take each other's place, so they feel like pages of one window.
local pages = {}
function T.AddPage(w) table.insert(pages, w) end

function T.ShownPage()
	for _, w in ipairs(pages) do if w:IsShown() then return w end end
end

function T.Swap(to)
	for _, from in ipairs(pages) do
		if from ~= to and from:IsShown() then
			local left, top = from:GetLeft(), from:GetTop()
			if left and top then
				to:ClearAllPoints()
				to:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
			end
			from:Hide()
		end
	end
	to:Show()
end

-- Close whichever page is open. Returns whether there was one.
function T.ClosePages()
	for _, w in ipairs(pages) do
		if w:IsShown() then
			w:Hide()
			return true
		end
	end
	return false
end

-- Recessed panel behind a list.
function T.Panel(parent, x, y, width, height)
	local p = CreateFrame("Frame", nil, parent)
	p:SetPoint("TOPLEFT", x, y)
	p:SetSize(width, height)
	Slice(p, "Inset", 10)
	return p
end

function T.Button(parent, text, width, height, primary)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(width, height)
	b.skin = Slice(b, "Button", 9)
	b.label = T.Label(b, text, "small")
	b.label:SetPoint("CENTER", 0, 0)
	function b:Paint()
		local base = (primary or self.active) and "Primary" or "Button"
		local lit = self.enabled and self.hover
		self.skin:SetTexture(ART .. base .. (not self.enabled and "Off" or lit and "Hover" or ""))
		local c = not self.enabled and T.muted or base == "Primary" and T.dark or lit and T.gold or T.text
		self.label:SetTextColor(unpack(c))
		self.label:SetShadowColor(0, 0, 0, c == T.dark and 0 or 1) -- shadows blur dark text
	end
	function b:SetText(t) self.label:SetText(t) end
	function b:SetUsable(on)
		self.enabled = on and true or false
		self:EnableMouse(self.enabled)
		if not self.enabled then self.hover = false end
		self:Paint()
	end
	function b:SetActive(on)
		self.active = on
		self:Paint()
	end
	b:SetScript("OnEnter", function(self) self.hover = true self:Paint() end)
	b:SetScript("OnLeave", function(self) self.hover = false self:Paint() end)
	b:SetScript("OnMouseDown", function(self) self.label:SetPoint("CENTER", self.nudge or 0, -1) end)
	b:SetScript("OnMouseUp", function(self) self.label:SetPoint("CENTER", self.nudge or 0, 0) end)
	b:SetUsable(true)
	return b
end

-- Back to the main menu, where that menu has its tabs.
function T.BackButton(w)
	w.back = T.Button(w.body, "Back", 80, 24)
	w.back:SetPoint("TOPLEFT", 14, -34)
	w.back:SetScript("OnClick", function() ns.ShowMain() end)
	w.back.nudge = 6 -- leave room for the arrow
	w.back.label:SetPoint("CENTER", 6, 0)
	local arrow = w.back:CreateTexture(nil, "ARTWORK")
	arrow:SetTexture(ART .. "Arrow")
	arrow:SetSize(14, 14)
	arrow:SetPoint("RIGHT", w.back.label, "LEFT", -3, 0)
	arrow:SetRotation(-math.pi / 2) -- points left
end

function T.Check(parent, label, checked, onChange, tip)
	local c = CreateFrame("CheckButton", nil, parent)
	c:SetSize(18, 18)
	Slice(c, "Field", 7)
	c:SetCheckedTexture(ART .. "Tick")
	c.label = T.Label(c, label)
	c.label:SetPoint("LEFT", c, "RIGHT", 6, 0)
	c:SetHitRectInsets(0, -c.label:GetStringWidth() - 8, 0, 0)
	c:SetChecked(checked)
	c:SetScript("OnClick", function(self) onChange(self:GetChecked() and true or false) end)
	c:SetScript("OnEnter", function(self)
		self.label:SetTextColor(unpack(T.gold))
		if not tip then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(label)
		GameTooltip:AddLine(tip, 1, 1, 1, true)
		GameTooltip:Show()
	end)
	c:SetScript("OnLeave", function(self)
		self.label:SetTextColor(unpack(T.text))
		GameTooltip:Hide()
	end)
	return c
end

function T.Input(parent, width, letters, numeric, onChange)
	local e = CreateFrame("EditBox", nil, parent)
	e:SetSize(width, 22)
	Slice(e, "Field", 7)
	e:SetFontObject(GameFontHighlightSmall)
	e:SetTextInsets(7, 7, 0, 0)
	e:SetAutoFocus(false)
	e:SetMaxLetters(letters)
	if numeric then e:SetNumeric(true) end
	e:SetScript("OnTextChanged", function(self, user) onChange(strtrim(self:GetText() or ""), user) end)
	e:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
	e:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	return e
end

-- Make a box understand money: while typing it shows the amount in coins, and afterwards it
-- spells the amount out, so 0.03 turns into 3s.
function T.Money(e)
	local function Explain()
		local copper = ns.ParseMoney(e:GetText())
		GameTooltip:SetOwner(e, "ANCHOR_TOP")
		if copper > 0 then
			GameTooltip:SetText("At least " .. ns.CoinText(copper))
		else
			GameTooltip:SetText("Smallest money reward")
			GameTooltip:AddLine("A plain number is gold: 0.03 is 3 silver. You can also type 3s, 50c or 1g 20s.", 1, 1, 1, true)
		end
		GameTooltip:Show()
	end
	e:HookScript("OnTextChanged", function(_, user) if user then Explain() end end)
	e:HookScript("OnEditFocusGained", Explain)
	e:HookScript("OnEditFocusLost", function(self)
		GameTooltip:Hide()
		self:SetText(ns.FormatMoney(ns.ParseMoney(self:GetText())))
	end)
	return e
end

-- What the name colors mean, in one row or two. `count` leaves out the last ones.
function T.Legend(parent, oneRow, count)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(oneRow and 440 or 236, oneRow and 16 or 28)
	for i, l in ipairs({
		{ "Not started", T.white, 0, 0, 0 }, { "In progress", T.yellow, 80, 0, 80 }, { "Complete", T.green, 160, 0, 160 },
		{ "Level too low", T.red, 0, -14, 230 }, { "Not your faction", T.orange, 80, -14, 320 },
	}) do
		if i > (count or 5) then break end
		T.Label(f, l[1], "small", l[2]):SetPoint("TOPLEFT", oneRow and l[5] or l[3], oneRow and 0 or l[4])
	end
	function f:Update() self:SetShown(ns.db.legend and not ns.db.plain) end
	return f
end

-- Scrolling area with a slim bar on its right edge. Put rows in .child.
function T.Scroll(parent, width, height, step)
	local s = CreateFrame("ScrollFrame", nil, parent)
	s:SetSize(width, height)
	s.rows = {}
	s.child = CreateFrame("Frame", nil, s)
	s.child:SetSize(width, 1)
	s:SetScrollChild(s.child)

	local bar = CreateFrame("Slider", nil, s)
	bar:SetOrientation("VERTICAL")
	bar:EnableMouse(true)
	bar:SetWidth(12)
	bar:SetPoint("TOPLEFT", s, "TOPRIGHT", 2, 0)
	bar:SetPoint("BOTTOMLEFT", s, "BOTTOMRIGHT", 2, 0)
	local track = bar:CreateTexture(nil, "BACKGROUND")
	track:SetColorTexture(0, 0, 0, 0.35)
	track:SetPoint("TOP")
	track:SetPoint("BOTTOM")
	track:SetWidth(4)
	bar:SetThumbTexture(ART .. "Thumb")
	local thumb = bar:GetThumbTexture()
	thumb:SetTextureSliceMargins(4, 5, 4, 5)
	thumb:SetSize(12, 32)
	bar:SetMinMaxValues(0, 0)
	bar:SetValue(0)
	bar:Hide()
	s.bar = bar

	bar:SetScript("OnValueChanged", function(_, value) s:SetVerticalScroll(value) end)
	s:SetScript("OnVerticalScroll", function(self, offset)
		bar:SetValue(offset)
		if self.OnMoved then self.OnMoved() end
	end)
	s:SetScript("OnScrollRangeChanged", function(self, _, range)
		range = range or 0
		bar:SetMinMaxValues(0, range)
		bar:SetShown(range > 1)
		thumb:SetHeight(math.max(24, height * height / (height + range)))
		if self:GetVerticalScroll() > range then self:SetVerticalScroll(range) end
	end)
	s:EnableMouseWheel(true)
	s:SetScript("OnMouseWheel", function(self, delta)
		local to = self:GetVerticalScroll() - delta * (step or 66)
		self:SetVerticalScroll(math.max(0, math.min(self:GetVerticalScrollRange(), to)))
	end)
	return s
end

-- Highlight and selection for a clickable row.
function T.RowSkin(row)
	row.selected = row:CreateTexture(nil, "BACKGROUND")
	row.selected:SetAllPoints()
	row.selected:SetColorTexture(1, 0.78, 0.30, 0.22)
	row.selected:Hide()
	local hover = row:CreateTexture(nil, "HIGHLIGHT")
	hover:SetAllPoints()
	hover:SetColorTexture(0.37, 0.89, 0.82, 0.16)
end

-- Drop-down menu. options() returns { { value, label }, ... }.
function T.Dropdown(parent, width, options, get, set)
	local ROW = 20
	local d = CreateFrame("Button", nil, parent)
	d:SetSize(width, 22)
	Slice(d, "Field", 7)
	d.label = T.Label(d)
	d.label:SetPoint("LEFT", 8, 0)
	d.label:SetPoint("RIGHT", -20, 0)
	d.label:SetJustifyH("LEFT")
	d.label:SetWordWrap(false)
	local arrow = d:CreateTexture(nil, "ARTWORK")
	arrow:SetTexture(ART .. "Arrow")
	arrow:SetSize(14, 14)
	arrow:SetPoint("RIGHT", -5, -1)

	local menu, catcher
	local function Close()
		if menu then menu:Hide() catcher:Hide() end
	end

	function d:Update()
		local current = get()
		for _, o in ipairs(options()) do
			if o[1] == current then return self.label:SetText(o[2]) end
		end
	end

	local function Open()
		if not menu then
			-- Clicking anywhere else closes the menu.
			catcher = CreateFrame("Button", nil, d)
			catcher:SetAllPoints(UIParent)
			catcher:SetFrameStrata("FULLSCREEN_DIALOG")
			catcher:SetFrameLevel(1)
			catcher:SetScript("OnClick", Close)
			menu = CreateFrame("Frame", nil, d)
			menu:SetFrameStrata("FULLSCREEN_DIALOG")
			menu:SetFrameLevel(10)
			menu:EnableMouse(true)
			menu:SetPoint("TOPLEFT", d, "BOTTOMLEFT", 0, -2)
			Slice(menu, "Inset", 10)
			menu.rows = {}
		end
		local list = options()
		local shown = math.min(#list, 14)
		if not menu.scroll or menu.count ~= shown then
			if menu.scroll then menu.scroll:Hide() end
			menu.scroll, menu.rows, menu.count = T.Scroll(menu, width - 22, shown * ROW, ROW * 3), {}, shown
			menu.scroll:SetPoint("TOPLEFT", 4, -5)
		end
		menu:SetSize(width, shown * ROW + 10)
		for i, o in ipairs(list) do
			local row = menu.rows[i]
			if not row then
				row = CreateFrame("Button", nil, menu.scroll.child)
				row:SetSize(width - 22, ROW)
				row:SetPoint("TOPLEFT", 0, -(i - 1) * ROW)
				T.RowSkin(row)
				row.label = T.Label(row)
				row.label:SetPoint("LEFT", 6, 0)
				row.label:SetPoint("RIGHT", -4, 0)
				row.label:SetJustifyH("LEFT")
				row.label:SetWordWrap(false)
				menu.rows[i] = row
			end
			row.label:SetText(o[2])
			row.selected:SetShown(o[1] == get())
			row:SetScript("OnClick", function()
				Close()
				set(o[1])
				d:Update()
			end)
			row:Show()
		end
		for i = #list + 1, #menu.rows do menu.rows[i]:Hide() end
		menu.scroll.child:SetHeight(math.max(1, #list * ROW))
		menu.scroll:SetVerticalScroll(0)
		catcher:Show()
		menu:Show()
	end

	d:SetScript("OnClick", function()
		if menu and menu:IsShown() then Close() else Open() end
	end)
	d:SetScript("OnHide", Close)
	d:SetScript("OnEnter", function(self) self.label:SetTextColor(unpack(T.gold)) end)
	d:SetScript("OnLeave", function(self) self.label:SetTextColor(unpack(T.text)) end)
	return d
end
