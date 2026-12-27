-- AtlasLoot Prettier Journal - Options Dialog
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local optionsDialog = nil

local function CreateStyledButton(parent, width, height, text, onClick)
    local btn = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetSize(width, height)
    Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("CENTER", 0, 0)
    label:SetText(text)
    label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    label:SetShadowOffset(1, -1)
    btn.label = label

    btn:SetScript("OnEnter", function(self)
        if not self.isActivePhase then
            self:SetBackdropColor(unpack(Colors.ElementHover))
            self:SetBackdropBorderColor(unpack(Colors.BorderLight))
        end
    end)
    btn:SetScript("OnLeave", function(self)
        if not self.isActivePhase then
            self:SetBackdropColor(unpack(Colors.Element))
            self:SetBackdropBorderColor(unpack(Colors.Border))
        end
    end)
    if onClick then
        btn:SetScript("OnClick", onClick)
    end
    return btn
end

function Prettier:SetUITheme(themeKey)
    themeKey = (themeKey == "dark") and "dark" or "shop"
    _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
    _G.AtlasLoot_Prettier_StandaloneDB.uiTheme = themeKey

    if self.ApplyThemeTokens then
        self:ApplyThemeTokens(themeKey)
    end
    if Utils and Utils.RefreshAllBackdrops then
        Utils.RefreshAllBackdrops()
    end

    self:ApplySkin()
    if self.RefreshDropDownHeaders then
        self:RefreshDropDownHeaders()
    end
    if self.Wishlist and self.Wishlist.RefreshTheme then
        self.Wishlist:RefreshTheme()
    end
    if self.LevelZones and self.LevelZones.RefreshTheme then
        self.LevelZones:RefreshTheme()
    end
    if self.Resources and self.Resources.RefreshTheme then
        self.Resources:RefreshTheme()
    end
    if self.Trainers and self.Trainers.RefreshTheme then
        self.Trainers:RefreshTheme()
    end
    if self.Vendors and self.Vendors.RefreshTheme then
        self.Vendors:RefreshTheme()
    end
    if self.GearSearch and self.GearSearch.RefreshTheme then
        self.GearSearch:RefreshTheme()
    end
    if self.UpdateNavBackButton then
        self:UpdateNavBackButton()
    end
    if self.QuestFrame and self.QuestFrame.IsShown and self.QuestFrame:IsShown() and self.QuestFrame.RefreshQuestList then
        self.QuestFrame:RefreshQuestList(true)
    end
    if optionsDialog and optionsDialog.RefreshDialogTheme then
        optionsDialog:RefreshDialogTheme()
    end
end

function Prettier:SetDarkAccentColor(r, g, b)
    r = math.max(0, math.min(1, tonumber(r) or 0.22))
    g = math.max(0, math.min(1, tonumber(g) or 0.88))
    b = math.max(0, math.min(1, tonumber(b) or 0.68))
    _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
    _G.AtlasLoot_Prettier_StandaloneDB.darkAccentColor = { r, g, b }
    self:SetUITheme(self:GetUITheme())
end

function Prettier:ResetDarkAccentColor()
    if _G.AtlasLoot_Prettier_StandaloneDB then
        _G.AtlasLoot_Prettier_StandaloneDB.darkAccentColor = nil
    end
    self:SetUITheme(self:GetUITheme())
end

-- Clean up legacy language override from SavedVariables (addon now always follows WoW client locale)
local langCleanupFrame = CreateFrame("Frame")
langCleanupFrame:RegisterEvent("PLAYER_LOGIN")
langCleanupFrame:SetScript("OnEvent", function(self)
    self:UnregisterEvent("PLAYER_LOGIN")
    if _G.AtlasLoot_Prettier_StandaloneDB and _G.AtlasLoot_Prettier_StandaloneDB.language ~= nil then
        _G.AtlasLoot_Prettier_StandaloneDB.language = nil
    end
end)

local function StripColorCodes(str)
    if not str or type(str) ~= "string" then return "" end
    return (str:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))
end

local function OpenDarkAccentColorPicker()
    local cpf = _G.ColorPickerFrame
    if not cpf then return end

    if Prettier:GetUITheme() ~= "dark" then
        Prettier:SetUITheme("dark")
    end

    local prevR, prevG, prevB = Prettier:GetDarkAccentColor()

    local function OnColorChanged()
        local newR, newG, newB = prevR, prevG, prevB
        if cpf.GetColorRGB then
            newR, newG, newB = cpf:GetColorRGB()
        elseif cpf.Content and cpf.Content.ColorPicker and cpf.Content.ColorPicker.GetColorRGB then
            newR, newG, newB = cpf.Content.ColorPicker:GetColorRGB()
        end
        if newR and newG and newB then
            Prettier:SetDarkAccentColor(newR, newG, newB)
        end
    end

    local function OnCancel(previousValues)
        local r, g, b = prevR, prevG, prevB
        if type(previousValues) == "table" and previousValues.r and previousValues.g and previousValues.b then
            r, g, b = previousValues.r, previousValues.g, previousValues.b
        end
        Prettier:SetDarkAccentColor(r, g, b)
    end

    cpf:SetFrameStrata("FULLSCREEN_DIALOG")
    cpf:SetFrameLevel(250)

    if cpf.SetupColorPickerAndShow then
        local info = {
            r = prevR,
            g = prevG,
            b = prevB,
            hasOpacity = false,
            swatchFunc = OnColorChanged,
            func = OnColorChanged,
            cancelFunc = OnCancel,
        }
        cpf:SetupColorPickerAndShow(info)
    else
        cpf:Hide()
        cpf.func = nil
        cpf.cancelFunc = nil
        cpf.opacityFunc = nil
        cpf.hasOpacity = false
        cpf.previousValues = { r = prevR, g = prevG, b = prevB }
        if cpf.SetColorRGB then
            cpf:SetColorRGB(prevR, prevG, prevB)
        end
        cpf.func = OnColorChanged
        cpf.cancelFunc = OnCancel
        cpf:Show()
    end
end

function Prettier.CreateOptionsDialog()
    if optionsDialog then return optionsDialog end

    local L = Prettier.L or {}
    local AtlasLoot = _G.AtlasLootJournal
    local AL = (AtlasLoot and AtlasLoot.Locales) or {}

    local frame = CreateFrame("Frame", "AtlasLootJournal_Prettier_OptionsDialog", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    frame:SetSize(486, 498)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetFrameLevel(160)
    frame:SetToplevel(true)
    frame:EnableMouse(true)
    frame:SetMovable(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    frame:SetClampedToScreen(true)

    _G.tinsert(_G.UISpecialFrames, "AtlasLootJournal_Prettier_OptionsDialog")

    Utils.SetBackdrop(frame, Media.Backdrops.Popup, Colors.Background, Colors.Border)

    -- Top Header Title
    local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -14)
    title:SetText(StripColorCodes(L.OptionsDialogTitle or "AtlasLoot Prettier Journal – Options"))
    title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)

    -- Close Button
    local closeBtn = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    closeBtn:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
    closeBtn:SetSize(26, 26)
    closeBtn:SetScript("OnClick", function() frame:Hide() end)

    local sepTop = frame:CreateTexture(nil, "ARTWORK")
    sepTop:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -40)
    sepTop:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, -40)
    sepTop:SetHeight(1)
    sepTop:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.5)

    -- =========================================================================
    -- SECTION 1: Oberfläche & Minimap
    -- =========================================================================
    local sec1Title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    sec1Title:SetPoint("TOPLEFT", frame, "TOPLEFT", 18, -50)
    sec1Title:SetText(StripColorCodes(L.OptionsSecInterface or "Interface & Minimap"))
    sec1Title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)

    -- 1a. Minimap Button Checkbox
    local mmCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    mmCheck:SetSize(24, 24)
    mmCheck:SetPoint("TOPLEFT", sec1Title, "BOTTOMLEFT", -2, -6)

    local mmLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    mmLabel:SetPoint("LEFT", mmCheck, "RIGHT", 4, 0)
    mmLabel:SetText(L.OptionsShowMinimap or "Show Minimap Button")

    mmCheck:SetScript("OnClick", function(self)
        local shown = self:GetChecked() and true or false
        local al = _G.AtlasLootJournal
        if al and al.db and al.db.minimap then
            al.db.minimap.shown = shown
            al.db.minimap.hide = not shown
        end
        local LibStub = _G.LibStub
        local ALButton = LibStub and LibStub("LibDBIcon-1.0", true)
        if ALButton then
            if shown then
                ALButton:Show("AtlasLootPrettierJournal")
            else
                ALButton:Hide("AtlasLootPrettierJournal")
            end
        elseif al and al.MiniMapButton and al.MiniMapButton.Options_Toggle then
            al.MiniMapButton.Options_Toggle()
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.mmCheck = mmCheck

    -- 1a2. Show Dungeon/Farm Tracker Minimap Button
    local trackerMmCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    trackerMmCheck:SetSize(24, 24)
    trackerMmCheck:SetPoint("LEFT", mmCheck, "LEFT", 228, 0)

    local trackerMmLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    trackerMmLabel:SetPoint("LEFT", trackerMmCheck, "RIGHT", 4, 0)
    trackerMmLabel:SetText(L.OptionsShowTrackerMinimap or ((GetLocale and GetLocale() == "deDE") and "Tracker Minimap-Button" or "Tracker Minimap Button"))

    trackerMmCheck:SetScript("OnClick", function(self)
        local shown = self:GetChecked() and true or false
        _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
        _G.AtlasLoot_Prettier_StandaloneDB.trackerMinimap = _G.AtlasLoot_Prettier_StandaloneDB.trackerMinimap or { hide = false, minimapPos = 195 }
        _G.AtlasLoot_Prettier_StandaloneDB.trackerMinimap.hide = not shown
        if Prettier.DungeonTracker and Prettier.DungeonTracker.SetMinimapButtonShown then
            Prettier.DungeonTracker:SetMinimapButtonShown(shown)
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.trackerMmCheck = trackerMmCheck
    frame.trackerMmLabel = trackerMmLabel
    if not Prettier.EnableDungeonTracker then
        trackerMmCheck:Hide()
        trackerMmLabel:Hide()
    end

    -- 1b. Window Scale Controls
    local scaleLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    scaleLabel:SetPoint("TOPLEFT", mmCheck, "BOTTOMLEFT", 4, -10)
    scaleLabel:SetText(L.OptionsWindowScale or "Window Scale:")

    local scaleValueText = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    scaleValueText:SetWidth(54)
    scaleValueText:SetJustifyH("CENTER")
    frame.scaleValueText = scaleValueText

    local function SetMainWindowScale(newScale)
        local mainFrame = _G["AtlasLootJournal_GUI-Frame"]
        newScale = math.max(0.60, math.min(1.50, math.floor(newScale * 20 + 0.5) / 20))
        if mainFrame then
            mainFrame:SetScale(newScale)
        end
        _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
        _G.AtlasLoot_Prettier_StandaloneDB.windowScale = newScale
        local al = _G.AtlasLootJournal
        if al and al.db and al.db.GUI then
            al.db.GUI.mainFrame = al.db.GUI.mainFrame or {}
            al.db.GUI.mainFrame.scale = newScale
        end
        scaleValueText:SetText(string.format("|cffffffff%d%%|r", math.floor(newScale * 100 + 0.5)))
    end

    local btnMinus = CreateStyledButton(frame, 26, 22, "–", function()
        local mainFrame = _G["AtlasLootJournal_GUI-Frame"]
        local cur = (mainFrame and mainFrame:GetScale()) or 1.0
        SetMainWindowScale(cur - 0.05)
    end)
    btnMinus:SetPoint("LEFT", scaleLabel, "RIGHT", 12, 0)

    scaleValueText:SetPoint("LEFT", btnMinus, "RIGHT", 4, 0)

    local btnPlus = CreateStyledButton(frame, 26, 22, "+", function()
        local mainFrame = _G["AtlasLootJournal_GUI-Frame"]
        local cur = (mainFrame and mainFrame:GetScale()) or 1.0
        SetMainWindowScale(cur + 0.05)
    end)
    btnPlus:SetPoint("LEFT", scaleValueText, "RIGHT", 4, 0)

    local btnResetScale = CreateStyledButton(frame, 64, 22, "100%", function()
        SetMainWindowScale(1.0)
    end)
    btnResetScale:SetPoint("LEFT", btnPlus, "RIGHT", 8, 0)

    -- 1c. UI Style / Theme Selector ("shop" vs "dark")
    local themeLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    themeLabel:SetPoint("TOPLEFT", scaleLabel, "BOTTOMLEFT", 0, -14)
    themeLabel:SetText(L.OptionsUIThemeLabel or "UI Style / Theme:")

    local themeBtns = {}
    local function RefreshThemeButtons()
        local curTheme = Prettier:GetUITheme()
        for tKey, tBtn in pairs(themeBtns) do
            local isActive = (tKey == curTheme)
            tBtn.isActivePhase = isActive
            if isActive then
                Utils.SetBackdrop(tBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
                if tBtn.label then
                    tBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                end
            else
                Utils.SetBackdrop(tBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
                if tBtn.label then
                    tBtn.label:SetTextColor(0.85, 0.85, 0.85, 1.0)
                end
            end
        end
    end
    frame.RefreshThemeButtons = RefreshThemeButtons

    local btnThemeShop = CreateStyledButton(frame, 148, 22, L.OptionsThemeShop or "Blizzard Shop (Tavern)", function()
        Prettier:SetUITheme("shop")
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    btnThemeShop:SetPoint("LEFT", themeLabel, "RIGHT", 12, 0)
    themeBtns["shop"] = btnThemeShop

    local btnThemeDark = CreateStyledButton(frame, 172, 22, L.OptionsThemeDark or "Translucent Black (Dark UI)", function()
        Prettier:SetUITheme("dark")
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    btnThemeDark:SetPoint("LEFT", btnThemeShop, "RIGHT", 6, 0)
    themeBtns["dark"] = btnThemeDark

    -- 1d. Dark UI Text & Active Accent ColorPicker (Only shown when Dark UI is active)
    local darkColorRow = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    darkColorRow:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -174)
    darkColorRow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -174)
    darkColorRow:SetHeight(36)
    Utils.SetBackdrop(darkColorRow, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
    frame.darkColorRow = darkColorRow

    local darkColorLabel = darkColorRow:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    darkColorLabel:SetPoint("LEFT", darkColorRow, "LEFT", 10, 0)
    darkColorLabel:SetText(L.OptionsDarkColorLabel or "Text & Accent Color (Dark UI):")

    local btnDarkColorReset = CreateStyledButton(darkColorRow, 76, 24, L.OptionsDarkColorReset or "Standard", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if _G.ColorPickerFrame and _G.ColorPickerFrame:IsShown() then
            _G.ColorPickerFrame:Hide()
        end
        Prettier:ResetDarkAccentColor()
    end)
    btnDarkColorReset:SetPoint("RIGHT", darkColorRow, "RIGHT", -8, 0)

    local btnDarkColorPick = CreateFrame("Button", nil, darkColorRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btnDarkColorPick:SetSize(186, 24)
    btnDarkColorPick:SetPoint("RIGHT", btnDarkColorReset, "LEFT", -6, 0)
    Utils.SetBackdrop(btnDarkColorPick, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local swatchBorder = btnDarkColorPick:CreateTexture(nil, "BACKGROUND")
    swatchBorder:SetSize(16, 16)
    swatchBorder:SetPoint("LEFT", btnDarkColorPick, "LEFT", 8, 0)
    swatchBorder:SetColorTexture(0, 0, 0, 0.95)

    local swatchTex = btnDarkColorPick:CreateTexture(nil, "ARTWORK")
    swatchTex:SetSize(14, 14)
    swatchTex:SetPoint("CENTER", swatchBorder, "CENTER", 0, 0)
    swatchTex:SetColorTexture(0.22, 0.88, 0.68, 1.0)
    btnDarkColorPick.swatch = swatchTex

    local pickLabel = btnDarkColorPick:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    pickLabel:SetPoint("LEFT", swatchBorder, "RIGHT", 6, 0)
    pickLabel:SetPoint("RIGHT", btnDarkColorPick, "RIGHT", -6, 0)
    pickLabel:SetJustifyH("CENTER")
    if pickLabel.SetWordWrap then
        pickLabel:SetWordWrap(false)
    end
    pickLabel:SetShadowOffset(1, -1)
    btnDarkColorPick.label = pickLabel

    local function UpdateDarkColorSwatch()
        local r, g, b = Prettier:GetDarkAccentColor()
        swatchTex:SetColorTexture(r, g, b, 1.0)
        local hexStr = string.format("#%02X%02X%02X", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
        pickLabel:SetText((L.OptionsDarkColorPick or "Farbe wählen") .. " (" .. hexStr .. ")")
        pickLabel:SetTextColor(r, g, b, 1.0)
    end

    btnDarkColorPick:SetScript("OnEnter", function(self)
        self:SetBackdropColor(unpack(Colors.ElementHover))
        self:SetBackdropBorderColor(unpack(Colors.BorderLight))
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.OptionsDarkColorTooltip or "Schrift- & Akzentfarbe (Schwarz-Transparent)", Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3])
        GameTooltip:AddLine(L.OptionsDarkColorTooltipSub or "Öffnet den Colorpicker, um die Schriftfarbe sowie die Hervorhebungsfarbe aktiver Buttons für den Stil „Schwarz-Transparent (Dark UI)“ frei anzupassen.", 0.88, 0.88, 0.90, true)
        GameTooltip:Show()
    end)
    btnDarkColorPick:SetScript("OnLeave", function(self)
        self:SetBackdropColor(unpack(Colors.Element))
        self:SetBackdropBorderColor(unpack(Colors.Border))
        GameTooltip:Hide()
    end)
    btnDarkColorPick:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        OpenDarkAccentColorPicker()
    end)

    local sepMid1 = frame:CreateTexture(nil, "ARTWORK")
    sepMid1:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -218)
    sepMid1:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, -218)
    sepMid1:SetHeight(1)
    sepMid1:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.35)

    -- =========================================================================
    -- SECTION 2: Journal & Anzeige-Optionen (Native AtlasLootJournal.db)
    -- =========================================================================
    local sec2Title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    sec2Title:SetPoint("TOPLEFT", frame, "TOPLEFT", 18, -228)
    sec2Title:SetText(StripColorCodes(AL["AtlasLoot"] or "AtlasLoot Prettier Journal"))
    sec2Title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)

    local function RefreshLootView()
        local al = _G.AtlasLootJournal
        if al and al.GUI then
            if al.GUI.OnLevelRangeRefresh then
                al.GUI.OnLevelRangeRefresh()
            end
            if al.GUI.ItemFrame and al.GUI.ItemFrame.Refresh and al.GUI.frame and al.GUI.frame:IsShown() then
                al.GUI.ItemFrame:Refresh(true)
            end
        end
    end

    -- 2a. Show Drop Rate
    local dropCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    dropCheck:SetSize(24, 24)
    dropCheck:SetPoint("TOPLEFT", sec2Title, "BOTTOMLEFT", -2, -6)

    local dropLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    dropLabel:SetPoint("LEFT", dropCheck, "RIGHT", 4, 0)
    dropLabel:SetText(AL["Show drop rate if available."] or "Show drop rate if available.")

    dropCheck:SetScript("OnClick", function(self)
        local al = _G.AtlasLootJournal
        if al and al.db then
            al.db.showDropRate = self:GetChecked() and true or false
            RefreshLootView()
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.dropCheck = dropCheck

    -- 2b. Show Level Range
    local lvlCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    lvlCheck:SetSize(24, 24)
    lvlCheck:SetPoint("TOPLEFT", dropCheck, "BOTTOMLEFT", 0, -4)

    local lvlLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    lvlLabel:SetPoint("LEFT", lvlCheck, "RIGHT", 4, 0)
    lvlLabel:SetText(AL["Show level range if available."] or "Show level range if available.")

    lvlCheck:SetScript("OnClick", function(self)
        local al = _G.AtlasLootJournal
        if al and al.db then
            al.db.showLvlRange = self:GetChecked() and true or false
            RefreshLootView()
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.lvlCheck = lvlCheck

    -- 2c. Auto Select Instance
    local autoCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    autoCheck:SetSize(24, 24)
    autoCheck:SetPoint("TOPLEFT", lvlCheck, "BOTTOMLEFT", 0, -4)

    local autoLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    autoLabel:SetPoint("LEFT", autoCheck, "RIGHT", 4, 0)
    autoLabel:SetText(AL["Enable auto selection of instances if available."] or "Enable auto selection of instances if available.")

    autoCheck:SetScript("OnClick", function(self)
        local al = _G.AtlasLootJournal
        if al and al.db then
            al.db.enableAutoSelect = self:GetChecked() and true or false
            if al.Data and al.Data.AutoSelect and al.Data.AutoSelect.RefreshOptions then
                al.Data.AutoSelect:RefreshOptions()
            end
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.autoCheck = autoCheck

    -- 2d. Show Item Level in Tooltip
    local ilvlCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    ilvlCheck:SetSize(24, 24)
    ilvlCheck:SetPoint("TOPLEFT", autoCheck, "BOTTOMLEFT", 0, -4)

    local ilvlLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    ilvlLabel:SetPoint("LEFT", ilvlCheck, "RIGHT", 4, 0)
    ilvlLabel:SetText(AL["Show Item level."] or "Show Item level.")

    ilvlCheck:SetScript("OnClick", function(self)
        local al = _G.AtlasLootJournal
        if al and al.db then
            al.db.showItemLvlInTT = self:GetChecked() and true or false
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.ilvlCheck = ilvlCheck

    -- 2e. Show World Map Dungeon Banner
    local worldMapBannerCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    worldMapBannerCheck:SetSize(24, 24)
    worldMapBannerCheck:SetPoint("TOPLEFT", ilvlCheck, "BOTTOMLEFT", 0, -4)

    local worldMapBannerLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    worldMapBannerLabel:SetPoint("LEFT", worldMapBannerCheck, "RIGHT", 4, 0)
    worldMapBannerLabel:SetText(L.OptionsShowWorldMapBanner or "Show World Map Dungeon Banner")

    worldMapBannerCheck:SetScript("OnClick", function(self)
        _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
        local enabled = self:GetChecked() and true or false
        _G.AtlasLoot_Prettier_StandaloneDB.showWorldMapDungeonBanner = enabled
        if Prettier.WorldMapDungeon then
            if not enabled then
                if Prettier.WorldMapDungeon.worldMapBanner then
                    Prettier.WorldMapDungeon.worldMapBanner:Hide()
                end
            else
                Prettier.WorldMapDungeon.bannerDismissedForKey = nil
                if Prettier.WorldMapDungeon.UpdateWorldMapBanner then
                    Prettier.WorldMapDungeon:UpdateWorldMapBanner()
                end
            end
        end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.worldMapBannerCheck = worldMapBannerCheck
    frame.worldMapBannerLabel = worldMapBannerLabel

    -- 2f. Auto-Open Dungeon Tracker on Dungeon Entry + Quick Toggle Button
    local trackerAutoCheck = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    trackerAutoCheck:SetSize(24, 24)
    trackerAutoCheck:SetPoint("TOPLEFT", worldMapBannerCheck, "BOTTOMLEFT", 0, -4)

    local trackerAutoLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    trackerAutoLabel:SetPoint("LEFT", trackerAutoCheck, "RIGHT", 4, 0)
    trackerAutoLabel:SetText(L.OptionsAutoOpenTracker or "Dungeon-Tracker beim Betreten eines Dungeons automatisch öffnen")

    trackerAutoCheck:SetScript("OnClick", function(self)
        _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
        _G.AtlasLoot_Prettier_StandaloneDB.autoOpenDungeonTracker = self:GetChecked() and true or false
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end)
    frame.trackerAutoCheck = trackerAutoCheck
    frame.trackerAutoLabel = trackerAutoLabel
    if not Prettier.EnableDungeonTracker then
        trackerAutoCheck:Hide()
        trackerAutoLabel:Hide()
    end

    -- 2f. Wishlist Character Management (Remove specific character or clear empty (0) characters)
    local wishCharRow = CreateFrame("Frame", nil, frame)
    wishCharRow:SetPoint("TOPLEFT", frame, "TOPLEFT", 18, -366)
    wishCharRow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -18, -366)
    wishCharRow:SetHeight(24)

    local wishCharLabel = wishCharRow:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    wishCharLabel:SetPoint("LEFT", wishCharRow, "LEFT", 0, 0)
    wishCharLabel:SetText(L.OptionsWishlistChars or "Wishlist Characters:")
    frame.wishCharLabel = wishCharLabel

    local selectedRemChar = nil
    local wishCharDD = CreateFrame("Button", nil, wishCharRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    wishCharDD:SetSize(145, 22)
    wishCharDD:SetPoint("LEFT", wishCharLabel, "RIGHT", 6, 0)
    Utils.SetBackdrop(wishCharDD, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local wishCharDDText = wishCharDD:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    wishCharDDText:SetPoint("LEFT", wishCharDD, "LEFT", 6, 0)
    wishCharDDText:SetPoint("RIGHT", wishCharDD, "RIGHT", -16, 0)
    wishCharDDText:SetJustifyH("LEFT")
    wishCharDDText:SetWordWrap(false)
    wishCharDD.label = wishCharDDText
    local wishCharArrow = wishCharDD:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    wishCharArrow:SetPoint("RIGHT", wishCharDD, "RIGHT", -5, 0)
    wishCharArrow:SetText("v")
    wishCharArrow:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)

    local btnRemChar = CreateFrame("Button", nil, wishCharRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btnRemChar:SetSize(74, 22)
    btnRemChar:SetPoint("LEFT", wishCharDD, "RIGHT", 5, 0)
    Utils.SetBackdrop(btnRemChar, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local btnRemCharLbl = btnRemChar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btnRemCharLbl:SetPoint("CENTER")
    btnRemChar.label = btnRemCharLbl

    local btnClearEmpty = CreateFrame("Button", nil, wishCharRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btnClearEmpty:SetSize(72, 22)
    btnClearEmpty:SetPoint("LEFT", btnRemChar, "RIGHT", 5, 0)
    Utils.SetBackdrop(btnClearEmpty, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local btnClearEmptyLbl = btnClearEmpty:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btnClearEmptyLbl:SetPoint("CENTER")
    btnClearEmpty.label = btnClearEmptyLbl

    local wishCharMenu = CreateFrame("Frame", "AtlasLootJournal_Prettier_OptionsWishCharMenu", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    wishCharMenu:SetFrameStrata("TOOLTIP")
    wishCharMenu:SetFrameLevel((frame:GetFrameLevel() or 100) + 60)
    wishCharMenu:SetClampedToScreen(true)
    wishCharMenu:EnableMouse(true)
    Utils.SetBackdrop(wishCharMenu, Media.Backdrops.Popup, { 0.06, 0.05, 0.05, 0.98 }, Colors.AccentGold)
    wishCharMenu.buttons = {}
    wishCharMenu:Hide()

    local wishCharScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_OptionsWishCharScroll", wishCharMenu, "UIPanelScrollFrameTemplate")
    wishCharScroll:SetPoint("TOPLEFT", wishCharMenu, "TOPLEFT", 5, -5)
    wishCharScroll:SetPoint("BOTTOMRIGHT", wishCharMenu, "BOTTOMRIGHT", -5, 5)
    local wcsb = wishCharScroll.ScrollBar or _G["AtlasLootJournal_Prettier_OptionsWishCharScrollScrollBar"]
    if wcsb then
        wishCharScroll.ScrollBar = wcsb
        wcsb.__prettierCustomAnchors = true
        wcsb:ClearAllPoints()
        wcsb:SetPoint("TOPRIGHT", wishCharScroll, "TOPRIGHT", 0, 0)
        wcsb:SetPoint("BOTTOMRIGHT", wishCharScroll, "BOTTOMRIGHT", 0, 0)
        wcsb:SetWidth(6)
        Utils.SkinScrollBar(wcsb)
    end
    local wishCharScrollChild = CreateFrame("Frame", nil, wishCharScroll)
    wishCharScrollChild:SetSize(170, 100)
    wishCharScroll:SetScrollChild(wishCharScrollChild)
    wishCharMenu.ScrollFrame = wishCharScroll
    wishCharMenu.ScrollChild = wishCharScrollChild

    local function GetRemovableWishlistChars()
        local wl = Prettier.Wishlist
        if not wl or not wl.GetCharacterKeys then return {} end
        local allKeys = wl:GetCharacterKeys()
        local curKey = wl.GetCurrentCharacterKey and wl:GetCurrentCharacterKey() or allKeys[1]
        local rawList = {}
        local nameCounts = {}
        for _, k in ipairs(allKeys) do
            if k ~= curKey then
                local cnt = #(wl:GetItems(k) or {})
                local shortName = (k:match("^([^%-]+)") or k):gsub("%s+$", "")
                local realmPart = k:match("%-%s*(.+)$")
                nameCounts[shortName] = (nameCounts[shortName] or 0) + 1
                rawList[#rawList + 1] = { key = k, shortName = shortName, realm = realmPart, count = cnt }
            end
        end
        local list = {}
        for _, entry in ipairs(rawList) do
            local disp = entry.shortName
            if nameCounts[entry.shortName] > 1 and entry.realm and entry.realm ~= "" then
                disp = entry.shortName .. " - " .. entry.realm
            end
            list[#list + 1] = { key = entry.key, label = disp .. " (" .. entry.count .. ")", count = entry.count }
        end
        return list
    end

    local function RefreshWishlistCharControls()
        local list = GetRemovableWishlistChars()
        local found = false
        for _, item in ipairs(list) do
            if item.key == selectedRemChar then
                found = true
                wishCharDDText:SetText(item.label)
                break
            end
        end
        if not found then
            if #list > 0 then
                selectedRemChar = list[1].key
                wishCharDDText:SetText(list[1].label)
            else
                selectedRemChar = nil
                wishCharDDText:SetText(L.OptionsNoOtherChars or "No other characters")
            end
        end
        local hasAny = (#list > 0)
        wishCharDD:SetEnabled(hasAny)
        wishCharDD:SetAlpha(hasAny and 1.0 or 0.5)
        btnRemChar:SetEnabled(selectedRemChar ~= nil)
        btnRemChar:SetAlpha(selectedRemChar ~= nil and 1.0 or 0.45)

        local emptyCnt = 0
        for _, item in ipairs(list) do
            if item.count == 0 then emptyCnt = emptyCnt + 1 end
        end
        btnClearEmpty:SetEnabled(emptyCnt > 0)
        btnClearEmpty:SetAlpha(emptyCnt > 0 and 1.0 or 0.45)
    end

    wishCharDD:SetScript("OnClick", function(selfBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if wishCharMenu:IsShown() then
            wishCharMenu:Hide()
            return
        end
        local list = GetRemovableWishlistChars()
        if #list == 0 then return end
        for i = 1, #wishCharMenu.buttons do
            wishCharMenu.buttons[i]:Hide()
        end
        local rowH = 20
        local pad = 5
        local w = 185
        local totalH = #list * rowH
        local maxH = 180
        local menuH = math.min(maxH, totalH) + pad * 2
        local needsScroll = (totalH > maxH)
        local rowW = needsScroll and (w - 10) or w

        for i, item in ipairs(list) do
            local b = wishCharMenu.buttons[i]
            if not b then
                b = CreateFrame("Button", nil, wishCharMenu.ScrollChild)
                b:SetHeight(rowH)
                local hl = b:CreateTexture(nil, "HIGHLIGHT")
                hl:SetAllPoints()
                hl:SetColorTexture(1, 0.82, 0, 0.16)
                local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                t:SetPoint("LEFT", b, "LEFT", 6, 0)
                t:SetPoint("RIGHT", b, "RIGHT", -6, 0)
                t:SetJustifyH("LEFT")
                t:SetWordWrap(false)
                b.text = t
                b:SetScript("OnClick", function(sb)
                    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                    selectedRemChar = sb.charKey
                    wishCharMenu:Hide()
                    RefreshWishlistCharControls()
                end)
                wishCharMenu.buttons[i] = b
            end
            b.charKey = item.key
            b.text:SetText(item.label)
            b:SetWidth(rowW)
            b:ClearAllPoints()
            b:SetPoint("TOPLEFT", wishCharMenu.ScrollChild, "TOPLEFT", 0, -((i - 1) * rowH))
            b:Show()
        end

        wishCharMenu:SetFrameStrata("TOOLTIP")
        wishCharMenu:SetFrameLevel((frame:GetFrameLevel() or 100) + 60)
        wishCharMenu:SetSize(w + pad * 2, menuH)
        wishCharMenu.ScrollChild:SetSize(rowW, math.max(10, totalH))
        Utils.UpdateScrollBar(wishCharMenu.ScrollFrame, totalH, menuH - pad * 2)
        if wishCharMenu.ScrollFrame.SetVerticalScroll then
            wishCharMenu.ScrollFrame:SetVerticalScroll(0)
        end
        wishCharMenu:ClearAllPoints()
        wishCharMenu:SetPoint("TOPLEFT", selfBtn, "BOTTOMLEFT", 0, -2)
        wishCharMenu:Show()
        wishCharMenu:Raise()
    end)

    btnRemChar:SetScript("OnClick", function()
        if selectedRemChar and Prettier.Wishlist and Prettier.Wishlist.RemoveCharacter then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            Prettier.Wishlist:RemoveCharacter(selectedRemChar)
            selectedRemChar = nil
            wishCharMenu:Hide()
            RefreshWishlistCharControls()
        end
    end)

    btnClearEmpty:SetScript("OnClick", function()
        if Prettier.Wishlist and Prettier.Wishlist.RemoveEmptyCharacters then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            Prettier.Wishlist:RemoveEmptyCharacters()
            selectedRemChar = nil
            wishCharMenu:Hide()
            RefreshWishlistCharControls()
        end
    end)

    frame:HookScript("OnHide", function()
        wishCharMenu:Hide()
    end)
    frame.RefreshWishlistCharControls = RefreshWishlistCharControls

    -- =========================================================================
    -- SECTION 3: Hinweis zu OctoWoW-Gegenständen
    -- =========================================================================
    local infoBox = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    infoBox:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -382)
    infoBox:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -382)
    infoBox:SetHeight(88)
    Utils.SetBackdrop(infoBox, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)

    local infoTitle = infoBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    infoTitle:SetPoint("TOPLEFT", infoBox, "TOPLEFT", 10, -9)
    infoTitle:SetText(StripColorCodes(L.OptionsDiscoveryTitle or "Note on OctoWoW Items:"))
    infoTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)

    local infoDesc = infoBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    infoDesc:SetPoint("TOPLEFT", infoTitle, "BOTTOMLEFT", 0, -6)
    infoDesc:SetPoint("BOTTOMRIGHT", infoBox, "BOTTOMRIGHT", -10, 8)
    infoDesc:SetJustifyH("LEFT")
    infoDesc:SetJustifyV("TOP")
    infoDesc:SetTextColor(0.88, 0.88, 0.88, 1)
    infoDesc:SetText(L.OptionsDiscoveryDesc
        or "Items that exist only on |cff2fd6c3OctoWoW|r are included in this database and marked [Octo]. Until your game client has received an item from the server, the name, quality and icon stored in the addon are shown.")

    -- =========================================================================
    -- Bottom Buttons: [Credits & Links] on left, [Close] on right
    -- =========================================================================
    local creditsBtn = CreateStyledButton(frame, 136, 24, "|TInterface\\Common\\Help-i:14:14:0:0|t " .. (L.OptionsCreditsLinksBtn or "Credits & Links"), function()
        frame:Hide()
        if Prettier.ToggleInfoDialog then
            Prettier.ToggleInfoDialog()
        end
    end)
    creditsBtn:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 16, 14)

    local doneBtn = CreateStyledButton(frame, 110, 24, L.Close or "Close", function()
        frame:Hide()
    end)
    doneBtn:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, 14)

    function frame:RefreshDialogLocale()
        title:SetText(StripColorCodes(L.OptionsDialogTitle or "AtlasLoot Prettier Journal – Options"))
        sec1Title:SetText(StripColorCodes(L.OptionsSecInterface or "Interface & Minimap"))
        mmLabel:SetText(L.OptionsShowMinimap or "Show Minimap Button")
        if trackerMmLabel then
            trackerMmLabel:SetText(L.OptionsShowTrackerMinimap or ((GetLocale and GetLocale() == "deDE") and "Tracker Minimap-Button" or "Tracker Minimap Button"))
        end
        scaleLabel:SetText(L.OptionsWindowScale or "Window Scale:")
        themeLabel:SetText(L.OptionsUIThemeLabel or "UI Style / Theme:")
        if btnThemeShop.label then
            btnThemeShop.label:SetText(L.OptionsThemeShop or "Blizzard Shop (Tavern)")
        end
        if btnThemeDark.label then
            btnThemeDark.label:SetText(L.OptionsThemeDark or "Translucent Black (Dark UI)")
        end
        darkColorLabel:SetText(L.OptionsDarkColorLabel or "Text & Accent Color (Dark UI):")
        if btnDarkColorReset.label then
            btnDarkColorReset.label:SetText(L.OptionsDarkColorReset or "Standard")
        end
        UpdateDarkColorSwatch()
        sec2Title:SetText(StripColorCodes(AL["AtlasLoot"] or "AtlasLoot Prettier Journal"))
        dropLabel:SetText(AL["Show drop rate if available."] or "Show drop rate if available.")
        lvlLabel:SetText(AL["Show level range if available."] or "Show level range if available.")
        autoLabel:SetText(AL["Enable auto selection of instances if available."] or "Enable auto selection of instances if available.")
        ilvlLabel:SetText(AL["Show Item level."] or "Show Item level.")
        if worldMapBannerLabel then
            worldMapBannerLabel:SetText(L.OptionsShowWorldMapBanner or "Show World Map Dungeon Banner")
        end
        trackerAutoLabel:SetText(L.OptionsAutoOpenTracker or "Dungeon-Tracker beim Betreten eines Dungeons automatisch öffnen")
        infoTitle:SetText(StripColorCodes(L.OptionsDiscoveryTitle or "Note on OctoWoW Items:"))
        infoDesc:SetText(L.OptionsDiscoveryDesc
            or "Items that exist only on |cff2fd6c3OctoWoW|r are included in this database and marked [Octo]. Until your game client has received an item from the server, the name, quality and icon stored in the addon are shown.")
        if creditsBtn.label then
            creditsBtn.label:SetText("|TInterface\\Common\\Help-i:14:14:0:0|t " .. (L.OptionsCreditsLinksBtn or "Credits & Links"))
        end
        if doneBtn.label then
            doneBtn.label:SetText(L.Close or "Close")
        end
        if wishCharLabel then
            wishCharLabel:SetText(L.OptionsWishlistChars or "Wishlist Characters:")
        end
        if btnRemChar.label then
            btnRemChar.label:SetText(L.OptionsRemoveChar or "Remove")
        end
        if btnClearEmpty.label then
            btnClearEmpty.label:SetText(L.OptionsClearEmptyChars or "Clear (0)")
        end
        RefreshWishlistCharControls()
    end

    function frame:RefreshDialogTheme()
        local isDark = (Prettier:GetUITheme() == "dark")
        local trackerOffset = Prettier.EnableDungeonTracker and 0 or 28
        if isDark then
            darkColorRow:Show()
            sepMid1:ClearAllPoints()
            sepMid1:SetPoint("TOPLEFT", self, "TOPLEFT", 14, -220)
            sepMid1:SetPoint("TOPRIGHT", self, "TOPRIGHT", -14, -220)
            sec2Title:ClearAllPoints()
            sec2Title:SetPoint("TOPLEFT", self, "TOPLEFT", 18, -230)
            wishCharRow:ClearAllPoints()
            wishCharRow:SetPoint("TOPLEFT", self, "TOPLEFT", 18, -422 + trackerOffset)
            wishCharRow:SetPoint("TOPRIGHT", self, "TOPRIGHT", -18, -422 + trackerOffset)
            infoBox:ClearAllPoints()
            infoBox:SetPoint("TOPLEFT", self, "TOPLEFT", 16, -456 + trackerOffset)
            infoBox:SetPoint("TOPRIGHT", self, "TOPRIGHT", -16, -456 + trackerOffset)
            self:SetHeight(600 - trackerOffset)
        else
            darkColorRow:Hide()
            if _G.ColorPickerFrame and _G.ColorPickerFrame:IsShown() then
                _G.ColorPickerFrame:Hide()
            end
            sepMid1:ClearAllPoints()
            sepMid1:SetPoint("TOPLEFT", self, "TOPLEFT", 14, -174)
            sepMid1:SetPoint("TOPRIGHT", self, "TOPRIGHT", -14, -174)
            sec2Title:ClearAllPoints()
            sec2Title:SetPoint("TOPLEFT", self, "TOPLEFT", 18, -184)
            wishCharRow:ClearAllPoints()
            wishCharRow:SetPoint("TOPLEFT", self, "TOPLEFT", 18, -376 + trackerOffset)
            wishCharRow:SetPoint("TOPRIGHT", self, "TOPRIGHT", -18, -376 + trackerOffset)
            infoBox:ClearAllPoints()
            infoBox:SetPoint("TOPLEFT", self, "TOPLEFT", 16, -410 + trackerOffset)
            infoBox:SetPoint("TOPRIGHT", self, "TOPRIGHT", -16, -410 + trackerOffset)
            self:SetHeight(554 - trackerOffset)
        end

        Utils.SetBackdrop(self, Media.Backdrops.Popup, Colors.Background, Colors.Border)
        Utils.SetBackdrop(darkColorRow, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
        Utils.SetBackdrop(infoBox, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
        sepTop:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.5)
        sepMid1:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.35)
        title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        sec1Title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        sec2Title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        infoTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        for _, b in ipairs({ btnMinus, btnPlus, btnResetScale, btnDarkColorReset, creditsBtn, doneBtn, wishCharDD, btnRemChar, btnClearEmpty }) do
            Utils.SetBackdrop(b, Media.Backdrops.Small, Colors.Element, Colors.Border)
            if b.label then
                b.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
        end
        wishCharDDText:SetTextColor(1, 1, 1, 1)
        Utils.SetBackdrop(btnDarkColorPick, Media.Backdrops.Small, Colors.Element, Colors.Border)
        UpdateDarkColorSwatch()
        RefreshThemeButtons()
    end

    frame:SetScript("OnShow", function(self)
        local al = _G.AtlasLootJournal
        local mmShown = true
        if al and al.db and al.db.minimap then
            mmShown = not al.db.minimap.hide and (al.db.minimap.shown ~= false)
        end
        self.mmCheck:SetChecked(mmShown)

        if self.trackerMmCheck then
            if Prettier.EnableDungeonTracker then
                self.trackerMmCheck:Show()
                if self.trackerMmLabel then self.trackerMmLabel:Show() end
                local tDb = _G.AtlasLoot_Prettier_StandaloneDB and _G.AtlasLoot_Prettier_StandaloneDB.trackerMinimap
                local tShown = (not tDb) or (tDb.hide ~= true)
                self.trackerMmCheck:SetChecked(tShown)
            else
                self.trackerMmCheck:Hide()
                if self.trackerMmLabel then self.trackerMmLabel:Hide() end
            end
        end

        local mainFrame = _G["AtlasLootJournal_GUI-Frame"]
        local curScale = (mainFrame and mainFrame:GetScale()) or 1.0
        self.scaleValueText:SetText(string.format("|cffffffff%d%%|r", math.floor(curScale * 100 + 0.5)))

        if al and al.db then
            self.dropCheck:SetChecked(al.db.showDropRate ~= false)
            self.lvlCheck:SetChecked(al.db.showLvlRange ~= false)
            self.autoCheck:SetChecked(al.db.enableAutoSelect ~= false)
            self.ilvlCheck:SetChecked(al.db.showItemLvlInTT ~= false)
        end
        if self.worldMapBannerCheck then
            local showBanner = not (_G.AtlasLoot_Prettier_StandaloneDB and _G.AtlasLoot_Prettier_StandaloneDB.showWorldMapDungeonBanner == false)
            self.worldMapBannerCheck:SetChecked(showBanner)
        end
        if self.trackerAutoCheck then
            if Prettier.EnableDungeonTracker then
                self.trackerAutoCheck:Show()
                if self.trackerAutoLabel then self.trackerAutoLabel:Show() end
                local autoTracker = (_G.AtlasLoot_Prettier_StandaloneDB ~= nil) and (_G.AtlasLoot_Prettier_StandaloneDB.autoOpenDungeonTracker == true)
                self.trackerAutoCheck:SetChecked(autoTracker)
            else
                self.trackerAutoCheck:Hide()
                if self.trackerAutoLabel then self.trackerAutoLabel:Hide() end
            end
        end
        self:RefreshDialogLocale()
        self:RefreshDialogTheme()
    end)

    frame:Hide()
    optionsDialog = frame
    return frame
end

function Prettier.ToggleOptionsDialog()
    local dlg = Prettier.CreateOptionsDialog()
    if dlg:IsShown() then
        dlg:Hide()
    else
        dlg:SetFrameStrata("FULLSCREEN_DIALOG")
        dlg:SetFrameLevel(160)
        dlg:Show()
        if dlg.Raise then
            dlg:Raise()
        end
    end
end

function Prettier:SkinBiSFooter()
    local parentFrame = _G["AtlasLootJournal_GUI-Frame"]
    if parentFrame then
        parentFrame:SetHeight(604)
    end
end
