-- AtlasLoot Prettier Journal (OctoWoW) - Info & Credits Overlay Dialog
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal

local Media = Prettier.Media
local Colors = Media.Colors

local copyDialog = nil
local infoDialog = nil

--------------------------------------------------------------------------------
-- URL Copy Dialog (Modal popup with Ctrl+C instructions)
--------------------------------------------------------------------------------
function Prettier.ShowCopyDialog(titleText, url, iconTexture)
    if not copyDialog then
        local cd = CreateFrame("Frame", "AtlasLootJournal_Prettier_CopyDialog", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        cd:SetSize(430, 145)
        cd:SetPoint("CENTER", UIParent, "CENTER", 0, 50)
        cd:SetFrameStrata("FULLSCREEN_DIALOG")
        cd:SetFrameLevel(200)
        cd:EnableMouse(true)
        cd:SetClampedToScreen(true)

        -- Allow closing with Escape key
        _G.tinsert(_G.UISpecialFrames, "AtlasLootJournal_Prettier_CopyDialog")

        cd:SetBackdrop(Media.Backdrops.Popup)
        cd:SetBackdropColor(0.06, 0.06, 0.08, 0.98)
        cd:SetBackdropBorderColor(unpack(Colors.Border))

        -- Close button in top-right corner
        local close = CreateFrame("Button", nil, cd, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", cd, "TOPRIGHT", -4, -4)
        close:SetSize(24, 24)
        close:SetScript("OnClick", function()
            cd:Hide()
        end)

        -- Icon Frame (top-left)
        local iconBox = CreateFrame("Frame", nil, cd, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        iconBox:SetSize(28, 28)
        iconBox:SetPoint("TOPLEFT", cd, "TOPLEFT", 14, -14)
        iconBox:SetBackdrop(Media.Backdrops.Row)
        iconBox:SetBackdropColor(0.04, 0.04, 0.06, 1)
        iconBox:SetBackdropBorderColor(unpack(Colors.Border))

        local icon = iconBox:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("TOPLEFT", 2, -2)
        icon:SetPoint("BOTTOMRIGHT", -2, 2)
        icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        cd.icon = icon

        -- Title next to icon
        local title = cd:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        title:SetPoint("LEFT", iconBox, "RIGHT", 8, 0)
        title:SetPoint("RIGHT", close, "LEFT", -4, 0)
        title:SetJustifyH("LEFT")
        title:SetTextColor(1, 0.82, 0, 1)
        title:SetShadowOffset(1, -1)
        cd.title = title

        -- Subtitle / Instruction text
        local instruct = cd:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        instruct:SetPoint("TOPLEFT", iconBox, "BOTTOMLEFT", 0, -10)
        instruct:SetPoint("RIGHT", cd, "RIGHT", -14, 0)
        instruct:SetJustifyH("LEFT")
        instruct:SetTextColor(1, 1, 1, 0.95)
        instruct:SetShadowOffset(1, -1)
        cd.instruct = instruct

        -- EditBox container
        local eb = CreateFrame("EditBox", nil, cd, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        eb:SetSize(402, 24)
        eb:SetPoint("TOPLEFT", instruct, "BOTTOMLEFT", 0, -8)
        eb:SetFontObject("GameFontHighlight")
        eb:SetAutoFocus(false)
        eb:SetMultiLine(false)
        eb:SetTextInsets(8, 8, 0, 0)

        eb:SetBackdrop(Media.Backdrops.Small)
        eb:SetBackdropColor(0.03, 0.03, 0.04, 0.95)
        eb:SetBackdropBorderColor(0.35, 0.35, 0.40, 0.85)

        eb:SetScript("OnEscapePressed", function()
            cd:Hide()
        end)
        eb:SetScript("OnEnterPressed", function()
            cd:Hide()
        end)
        eb:SetScript("OnTextChanged", function(self, userInput)
            if userInput and cd.__url and self:GetText() ~= cd.__url then
                self:SetText(cd.__url)
                self:HighlightText()
            end
        end)
        cd.editBox = eb

        -- Red "Schließen" Button
        local closeBtn = CreateFrame("Button", nil, cd, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        closeBtn:SetSize(110, 22)
        closeBtn:SetPoint("BOTTOM", cd, "BOTTOM", 0, 12)
        closeBtn:SetBackdrop(Media.Backdrops.Small)
        closeBtn:SetBackdropColor(0.48, 0.06, 0.06, 0.95)
        closeBtn:SetBackdropBorderColor(0.85, 0.20, 0.20, 0.90)

        local closeText = closeBtn:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        closeText:SetPoint("CENTER", 0, 0)
        closeText:SetText(Prettier.L.CopyDialogClose or "Schließen")
        closeText:SetTextColor(1, 0.82, 0, 1)
        closeText:SetShadowOffset(1, -1)
        closeBtn.text = closeText

        closeBtn:SetScript("OnEnter", function(self)
            self:SetBackdropColor(0.68, 0.10, 0.10, 1.0)
            self:SetBackdropBorderColor(1.0, 0.35, 0.35, 1.0)
        end)
        closeBtn:SetScript("OnLeave", function(self)
            self:SetBackdropColor(0.48, 0.06, 0.06, 0.95)
            self:SetBackdropBorderColor(0.85, 0.20, 0.20, 0.90)
        end)
        closeBtn:SetScript("OnClick", function()
            cd:Hide()
        end)

        cd:SetScript("OnShow", function(self)
            self.instruct:SetText(Prettier.L.CopyDialogInstruct or "Drücke Strg+C, um den Link in die Zwischenablage zu kopieren:")
            self.editBox:SetText(self.__url or "")
            self.editBox:SetFocus()
            self.editBox:HighlightText()
        end)

        copyDialog = cd
    end

    copyDialog.__url = url
    copyDialog.title:SetText(titleText or "")
    copyDialog.icon:SetTexture(iconTexture or "Interface\\Icons\\inv_misc_spyglass_02")
    copyDialog.instruct:SetText(Prettier.L.CopyDialogInstruct or "Drücke Strg+C, um den Link in die Zwischenablage zu kopieren:")
    copyDialog.editBox:SetText(url or "")
    copyDialog:Show()
    copyDialog.editBox:SetFocus()
    copyDialog.editBox:HighlightText()
end

--------------------------------------------------------------------------------
-- Helper: Create a Community/Link Button with left icon and centered text
--------------------------------------------------------------------------------
local function CreateLinkButton(parent, width, height, iconTexture, text, onClick)
    local btn = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetSize(width, height)
    btn:SetBackdrop(Media.Backdrops.Small)
    btn:SetBackdropColor(unpack(Colors.ElementHover))
    btn:SetBackdropBorderColor(unpack(Colors.BorderLight))

    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetSize(height - 8, height - 8)
    icon:SetPoint("LEFT", btn, "LEFT", 5, 0)
    icon:SetTexture(iconTexture)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    btn.icon = icon

    local label = btn:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    label:SetPoint("CENTER", btn, "CENTER", 8, 0)
    label:SetText(text)
    label:SetTextColor(0.95, 0.95, 0.95, 1)
    label:SetShadowOffset(1, -1)
    label:SetShadowColor(0, 0, 0, 1)
    btn.label = label

    btn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(unpack(Colors.ElementActive))
        self:SetBackdropBorderColor(unpack(Colors.AccentGold))
    end)
    btn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(unpack(Colors.ElementHover))
        self:SetBackdropBorderColor(unpack(Colors.BorderLight))
    end)
    btn:SetScript("OnClick", onClick)

    return btn
end

--------------------------------------------------------------------------------
-- Info & Credits Overlay Window (with Optional Localized AtlasLoot Timeline)
--------------------------------------------------------------------------------
function Prettier.CreateInfoDialog()
    if infoDialog then return infoDialog end

    local L = Prettier.L or {}
    local frame = CreateFrame("Frame", "AtlasLootJournal_Prettier_InfoDialog", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    frame:SetSize(480, 412)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetFrameLevel(170)
    frame:SetToplevel(true)
    frame:EnableMouse(true)
    frame:SetClampedToScreen(true)

    -- Register with UISpecialFrames so Escape key closes it
    _G.tinsert(_G.UISpecialFrames, "AtlasLootJournal_Prettier_InfoDialog")

    frame:SetBackdrop(Media.Backdrops.Popup)
    frame:SetBackdropColor(0.07, 0.07, 0.09, 0.98)
    frame:SetBackdropBorderColor(unpack(Colors.Border))

    -- Header Title
    local title = frame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    title:SetPoint("TOP", frame, "TOP", 0, -12)
    title:SetText(L.InfoTitle or "AtlasLoot Prettier Journal")
    title:SetTextColor(unpack(Colors.AccentGold))
    title:SetShadowOffset(1, -1)
    frame.title = title

    -- Top-Right Close Button
    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
    close:SetSize(24, 24)
    close:SetScript("OnClick", function()
        frame:Hide()
    end)

    ----------------------------------------------------------------------------
    -- Top View Switcher Tabs: [ Credits & Links ]  |  [ Historie / Timeline ]
    ----------------------------------------------------------------------------
    local tabCredits = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    tabCredits:SetSize(222, 24)
    tabCredits:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -34)
    tabCredits:SetBackdrop(Media.Backdrops.Small)

    local tabCreditsLabel = tabCredits:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tabCreditsLabel:SetPoint("CENTER", 0, 0)
    tabCreditsLabel:SetText("|TInterface\\Icons\\inv_misc_book_09:13:13:0:0:64:64:5:59:5:59|t  " .. (L.InfoTabCredits or "Credits & Links"))
    tabCredits.label = tabCreditsLabel

    local tabTimeline = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    tabTimeline:SetSize(222, 24)
    tabTimeline:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, -34)
    tabTimeline:SetBackdrop(Media.Backdrops.Small)

    local tabTimelineLabel = tabTimeline:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tabTimelineLabel:SetPoint("CENTER", 0, 0)
    tabTimelineLabel:SetText("|TInterface\\Icons\\INV_Misc_PocketWatch_01:13:13:0:0:64:64:5:59:5:59|t  " .. (L.InfoTabTimeline or "Historie / Timeline"))
    tabTimeline.label = tabTimelineLabel

    ----------------------------------------------------------------------------
    -- VIEW 1: Credits & Support Cards Container
    ----------------------------------------------------------------------------
    local creditsView = CreateFrame("Frame", nil, frame)
    creditsView:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -64)
    creditsView:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
    frame.creditsView = creditsView

    -- Card 1: AtlasLoot Prettier Journal & Classic AtlasLoot Enhanced Heritage
    local card1 = CreateFrame("Frame", nil, creditsView, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    card1:SetSize(452, 164)
    card1:SetPoint("TOP", creditsView, "TOP", 0, -4)
    card1:SetBackdrop(Media.Backdrops.Small)
    card1:SetBackdropColor(unpack(Colors.Element))
    card1:SetBackdropBorderColor(0.40, 0.35, 0.22, 0.8)

    local c1Title = card1:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    c1Title:SetPoint("TOPLEFT", card1, "TOPLEFT", 12, -10)
    c1Title:SetText("|TInterface\\Icons\\inv_misc_book_09:15:15:0:0|t  " .. (L.InfoAtlasLootHeader or "AtlasLoot Prettier Journal"))
    c1Title:SetTextColor(unpack(Colors.AccentGold))
    c1Title:SetShadowOffset(1, -1)

    local c1Author = card1:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    c1Author:SetPoint("TOPRIGHT", card1, "TOPRIGHT", -12, -10)
    c1Author:SetText(L.InfoAtlasLootAuthor or "Standalone Edition von |cffffd100bitekenny.com|r")
    c1Author:SetTextColor(0.85, 0.85, 0.85, 1)
    c1Author:SetShadowOffset(1, -1)

    local c1Desc = card1:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    c1Desc:SetPoint("TOPLEFT", c1Title, "BOTTOMLEFT", 0, -8)
    c1Desc:SetPoint("RIGHT", card1, "RIGHT", -12, 0)
    c1Desc:SetJustifyH("LEFT")
    c1Desc:SetJustifyV("TOP")
    c1Desc:SetWordWrap(true)
    c1Desc:SetSpacing(2)
    c1Desc:SetText(L.InfoAtlasLootDesc or "")
    c1Desc:SetTextColor(0.90, 0.90, 0.92, 1)
    c1Desc:SetShadowOffset(1, -1)

    local showTimelineBtn = CreateLinkButton(card1, 428, 24, "Interface\\Icons\\INV_Misc_PocketWatch_01", L.InfoTimelineBtnShow or "AtlasLoot Timeline anzeigen (2005 – Heute)", function()
        frame:SetActiveTab("timeline")
    end)
    showTimelineBtn:SetPoint("BOTTOM", card1, "BOTTOM", 0, 10)

    -- Card 2: bitekenny.com Support & Community Card
    local card2 = CreateFrame("Frame", nil, creditsView, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    card2:SetSize(452, 160)
    card2:SetPoint("TOP", card1, "BOTTOM", 0, -10)
    card2:SetBackdrop(Media.Backdrops.Small)
    card2:SetBackdropColor(unpack(Colors.Element))
    card2:SetBackdropBorderColor(0.40, 0.35, 0.22, 0.8)

    local c2Title = card2:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    c2Title:SetPoint("TOP", card2, "TOP", 0, -10)
    c2Title:SetText(L.InfoSupportTitle or "Made with |TInterface\\Icons\\INV_ValentinesChocolate01:14:14:0:0|t by bitekenny.com")
    c2Title:SetTextColor(unpack(Colors.AccentGold))
    c2Title:SetShadowOffset(1, -1)

    local c2Sub = card2:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    c2Sub:SetPoint("TOP", c2Title, "BOTTOM", 0, -5)
    c2Sub:SetPoint("LEFT", card2, "LEFT", 14, 0)
    c2Sub:SetPoint("RIGHT", card2, "RIGHT", -14, 0)
    c2Sub:SetJustifyH("CENTER")
    c2Sub:SetWordWrap(true)
    c2Sub:SetSpacing(2)
    c2Sub:SetText(L.InfoSupportSub or "Unterstütze die Weiterentwicklung auf Ko-fi oder besuche unsere Website für Neuigkeiten & Updates!")
    c2Sub:SetTextColor(0.92, 0.92, 0.95, 1)
    c2Sub:SetShadowOffset(1, -1)

    local kofiBtn = CreateLinkButton(card2, 210, 26, "Interface\\Icons\\inv_drink_04", L.InfoKofiBtn or "Auf Ko-fi unterstützen", function()
        Prettier.ShowCopyDialog(
            L.CopyTitleKofi or "Ko-fi - bitekenny.com",
            "https://ko-fi.com/streambuddies",
            "Interface\\Icons\\inv_misc_spyglass_02"
        )
    end)
    kofiBtn:SetPoint("TOPLEFT", card2, "TOPLEFT", 12, -78)

    local webBtn = CreateLinkButton(card2, 210, 26, "Interface\\Icons\\inv_misc_spyglass_02", L.InfoWebsiteBtn or "bitekenny.com", function()
        Prettier.ShowCopyDialog(
            L.CopyTitleWebsite or "bitekenny.com Website",
            "https://bitekenny.com",
            "Interface\\Icons\\inv_misc_spyglass_02"
        )
    end)
    webBtn:SetPoint("TOPRIGHT", card2, "TOPRIGHT", -12, -78)

    local curseBtn = CreateLinkButton(card2, 428, 26, "Interface\\Icons\\spell_fire_flamebolt", L.InfoCurseForgeBtn or "Weitere Addons auf CurseForge", function()
        Prettier.ShowCopyDialog(
            L.CopyTitleCurseForge or "CurseForge - bitekenny.com",
            "https://www.curseforge.com/members/streambuddies/projects",
            "Interface\\Icons\\spell_fire_flamebolt"
        )
    end)
    curseBtn:SetPoint("TOP", kofiBtn, "BOTTOM", 0, -8)
    curseBtn:SetPoint("LEFT", card2, "LEFT", 12, 0)
    curseBtn:SetPoint("RIGHT", card2, "RIGHT", -12, 0)

    ----------------------------------------------------------------------------
    -- VIEW 2: Localized Visual Timeline (2005 – Today)
    ----------------------------------------------------------------------------
    local timelineView = CreateFrame("Frame", nil, frame)
    timelineView:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -64)
    timelineView:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
    timelineView:Hide()
    frame.timelineView = timelineView

    local timelineCard = CreateFrame("Frame", nil, timelineView, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    timelineCard:SetPoint("TOPLEFT", timelineView, "TOPLEFT", 14, -4)
    timelineCard:SetPoint("BOTTOMRIGHT", timelineView, "BOTTOMRIGHT", -14, 42)
    timelineCard:SetBackdrop(Media.Backdrops.Small)
    timelineCard:SetBackdropColor(0.05, 0.05, 0.07, 0.96)
    timelineCard:SetBackdropBorderColor(0.40, 0.35, 0.22, 0.8)

    local milestones = {
        { title = L.InfoTimelineT1, year = L.InfoTimelineY1, desc = L.InfoTimelineD1 },
        { title = L.InfoTimelineT2, year = L.InfoTimelineY2, desc = L.InfoTimelineD2 },
        { title = L.InfoTimelineT3, year = L.InfoTimelineY3, desc = L.InfoTimelineD3 },
        { title = L.InfoTimelineT4, year = L.InfoTimelineY4, desc = L.InfoTimelineD4 },
        { title = L.InfoTimelineT5, year = L.InfoTimelineY5, desc = L.InfoTimelineD5 },
    }

    local nodeWidgets = {}
    local prevDesc = nil
    local textWidth = 392

    for i, m in ipairs(milestones) do
        -- 1. Hollow Circle Ring Node (○) on the left timeline axis
        local ringOuter = timelineCard:CreateTexture(nil, "ARTWORK", nil, 2)
        ringOuter:SetSize(11, 11)
        ringOuter:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
        ringOuter:SetVertexColor(0.78, 0.78, 0.82, 0.95)

        local ringInner = timelineCard:CreateTexture(nil, "ARTWORK", nil, 3)
        ringInner:SetSize(7, 7)
        ringInner:SetPoint("CENTER", ringOuter, "CENTER", 0, 0)
        ringInner:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
        ringInner:SetVertexColor(0.05, 0.05, 0.07, 1.0)

        -- 2. Milestone Title (Bold White)
        local mTitle = timelineCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        if i == 1 then
            mTitle:SetPoint("TOPLEFT", timelineCard, "TOPLEFT", 38, -14)
        else
            mTitle:SetPoint("TOPLEFT", prevDesc, "BOTTOMLEFT", 0, -14)
        end
        mTitle:SetWidth(textWidth)
        mTitle:SetJustifyH("LEFT")
        mTitle:SetTextColor(1.0, 1.0, 1.0, 1.0)
        mTitle:SetText(m.title or "")

        ringOuter:SetPoint("CENTER", mTitle, "LEFT", -18, 0)

        -- 3. Milestone Year / Date Subtitle
        local mYear = timelineCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        mYear:SetPoint("TOPLEFT", mTitle, "BOTTOMLEFT", 0, -2)
        mYear:SetWidth(textWidth)
        mYear:SetJustifyH("LEFT")
        mYear:SetTextColor(0.82, 0.76, 0.58, 0.95)
        mYear:SetText(m.year or "")

        -- 4. Milestone Description Body
        local mDesc = timelineCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        mDesc:SetPoint("TOPLEFT", mYear, "BOTTOMLEFT", 0, -4)
        mDesc:SetWidth(textWidth)
        mDesc:SetJustifyH("LEFT")
        mDesc:SetJustifyV("TOP")
        mDesc:SetWordWrap(true)
        mDesc:SetSpacing(2)
        mDesc:SetTextColor(0.90, 0.90, 0.92, 1.0)
        mDesc:SetText(m.desc or "")

        nodeWidgets[i] = { ring = ringOuter, title = mTitle, year = mYear, desc = mDesc }
        prevDesc = mDesc
    end

    -- Create vertical dotted connector lines between consecutive ring nodes
    timelineCard.dots = {}
    local function LayoutTimelineConnectors()
        for _, d in ipairs(timelineCard.dots) do d:Hide() end
        local dotIdx = 0
        for i = 1, #nodeWidgets - 1 do
            local topRing = nodeWidgets[i].ring
            local botRing = nodeWidgets[i + 1].ring
            local topY = topRing:GetBottom()
            local botY = botRing:GetTop()
            if topY and botY and topY > botY then
                local dist = topY - botY - 4
                local numDots = math.max(2, math.floor(dist / 4))
                for s = 1, numDots do
                    dotIdx = dotIdx + 1
                    local dot = timelineCard.dots[dotIdx]
                    if not dot then
                        dot = timelineCard:CreateTexture(nil, "ARTWORK", nil, 1)
                        dot:SetSize(1.5, 1.5)
                        dot:SetColorTexture(0.60, 0.60, 0.65, 0.75)
                        timelineCard.dots[dotIdx] = dot
                    end
                    dot:ClearAllPoints()
                    dot:SetPoint("TOP", topRing, "BOTTOM", 0, -2 - (s - 1) * 4)
                    dot:Show()
                end
            end
        end
    end

    local backToCreditsBtn = CreateLinkButton(timelineView, 452, 26, "Interface\\Icons\\inv_misc_book_09", L.InfoTimelineBtnHide or "Zurück zu Credits & Links", function()
        frame:SetActiveTab("credits")
    end)
    backToCreditsBtn:SetPoint("BOTTOM", timelineView, "BOTTOM", 0, 10)

    ----------------------------------------------------------------------------
    -- Tab Switching Logic (Dynamic Dialog Height & Active Tab Highlighting)
    ----------------------------------------------------------------------------
    function frame:SetActiveTab(mode)
        local isTimeline = (mode == "timeline")
        if isTimeline then
            creditsView:Hide()
            timelineView:Show()
            -- Compute dynamic height for the 5 localized timeline entries
            local totalTextH = 28
            for i = 1, #nodeWidgets do
                local nw = nodeWidgets[i]
                local th = nw.title:GetStringHeight() or 14
                local yh = nw.year:GetStringHeight() or 12
                local dh = nw.desc:GetStringHeight() or 36
                totalTextH = totalTextH + th + 2 + yh + 4 + dh + (i < #nodeWidgets and 14 or 0)
            end
            frame:SetHeight(math.max(460, math.ceil(totalTextH + 116)))
            tabTimeline:SetBackdropColor(unpack(Colors.ElementActive))
            tabTimeline:SetBackdropBorderColor(unpack(Colors.AccentGold))
            tabTimeline.label:SetTextColor(unpack(Colors.AccentGold))
            tabCredits:SetBackdropColor(unpack(Colors.Element))
            tabCredits:SetBackdropBorderColor(unpack(Colors.Border))
            tabCredits.label:SetTextColor(0.80, 0.80, 0.82, 1.0)
            if C_Timer and C_Timer.After then
                C_Timer.After(0, LayoutTimelineConnectors)
            else
                LayoutTimelineConnectors()
            end
        else
            timelineView:Hide()
            creditsView:Show()
            frame:SetHeight(412)
            tabCredits:SetBackdropColor(unpack(Colors.ElementActive))
            tabCredits:SetBackdropBorderColor(unpack(Colors.AccentGold))
            tabCredits.label:SetTextColor(unpack(Colors.AccentGold))
            tabTimeline:SetBackdropColor(unpack(Colors.Element))
            tabTimeline:SetBackdropBorderColor(unpack(Colors.Border))
            tabTimeline.label:SetTextColor(0.80, 0.80, 0.82, 1.0)
        end
    end

    tabCredits:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
        frame:SetActiveTab("credits")
    end)
    tabTimeline:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
        frame:SetActiveTab("timeline")
    end)

    frame:SetActiveTab("credits")

    ----------------------------------------------------------------------------
    -- Modal Click-Outside Catcher & Background Soft-Fade (No black overlay!)
    ----------------------------------------------------------------------------
    local clickCatcher = CreateFrame("Button", "AtlasLootJournal_Prettier_InfoClickCatcher", UIParent)
    clickCatcher:SetFrameStrata("FULLSCREEN_DIALOG")
    clickCatcher:SetFrameLevel(150)
    clickCatcher:EnableMouse(true)
    clickCatcher:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    clickCatcher:SetScript("OnClick", function()
        frame:Hide()
    end)
    clickCatcher:Hide()
    frame.clickCatcher = clickCatcher

    -- Helper to softly fade/desaturate underlying AtlasLoot content without any black overlay or cut lines
    local function SetBackgroundBlurred(isBlurred)
        local AtlasLoot = _G.AtlasLootJournal
        local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
        if not mainFrame then return end

        local targetAlpha = isBlurred and 0.25 or 1.0
        local function ApplyFade(sf)
            if sf and sf.SetAlpha then
                sf:SetAlpha(targetAlpha)
            end
        end

        local cf = mainFrame.contentFrame
        ApplyFade(cf)
        ApplyFade(AtlasLoot.GUI.ItemFrame and AtlasLoot.GUI.ItemFrame.frame)
        ApplyFade(AtlasLoot.GUI.ModelFrame and AtlasLoot.GUI.ModelFrame.frame)
        ApplyFade(AtlasLoot.GUI.SoundFrame and AtlasLoot.GUI.SoundFrame.frame)
        ApplyFade(cf and cf.clasFilterButton)
        ApplyFade(cf and cf.searchBox)
        ApplyFade(cf and cf.nextPageButton)
        ApplyFade(cf and cf.prevPageButton)
        ApplyFade(cf and cf.mapButton)
        ApplyFade(mainFrame.subCatSelect and mainFrame.subCatSelect.frame)
        local isCustomRight = (Prettier.LevelZones and Prettier.LevelZones:IsShown())
            or (Prettier.Resources and Prettier.Resources:IsShown())
            or (Prettier.Trainers and Prettier.Trainers:IsShown())
            or (Prettier.Vendors and Prettier.Vendors:IsShown())
            or (Prettier.GearSearch and Prettier.GearSearch:IsShown())
            or (Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown())
            or false

        ApplyFade(mainFrame.moduleSelect and mainFrame.moduleSelect.frame)
        ApplyFade(mainFrame.raidSelect and mainFrame.raidSelect.frame)
        if isCustomRight then
            if mainFrame.difficulty and mainFrame.difficulty.frame then mainFrame.difficulty.frame:SetAlpha(0) end
            if mainFrame.boss and mainFrame.boss.frame then mainFrame.boss.frame:SetAlpha(0) end
            if mainFrame.extra and mainFrame.extra.frame then mainFrame.extra.frame:SetAlpha(0) end
            ApplyFade(Prettier.LevelZones and Prettier.LevelZones.rightDetailPanel)
            ApplyFade(Prettier.Resources and Prettier.Resources.rightDetailPanel)
            ApplyFade(Prettier.Trainers and Prettier.Trainers.rightDetailPanel)
            ApplyFade(Prettier.Vendors and Prettier.Vendors.rightDetailPanel)
            ApplyFade(Prettier.GearSearch and Prettier.GearSearch.rightDetailPanel)
            ApplyFade(Prettier.QuestBrowser and Prettier.QuestBrowser.rightDetailPanel)
        else
            ApplyFade(mainFrame.difficulty and mainFrame.difficulty.frame)
            if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                if mainFrame.boss and mainFrame.boss.frame then mainFrame.boss.frame:SetAlpha(0) end
            else
                ApplyFade(mainFrame.boss and mainFrame.boss.frame)
            end
            ApplyFade(mainFrame.extra and mainFrame.extra.frame)
        end
        ApplyFade(_G["AtlasLootJournal_Prettier_LeftQuestList"])
        ApplyFade(_G["AtlasLootJournal_Prettier_QuestBox"])
        ApplyFade(mainFrame.__rightSearchRow)
        ApplyFade(mainFrame.__rightMiddleBar)
        ApplyFade(mainFrame.__viewStepper)
        ApplyFade(_G["AtlasLootJournal_Prettier_MapFrame"])
        ApplyFade(_G["AtlasLootJournal-ExtraItemFrame"])

        if mainFrame.gameVersionLogo and mainFrame.gameVersionLogo.SetDesaturated then
            mainFrame.gameVersionLogo:SetDesaturated(isBlurred and true or false)
        end
        if not isBlurred and Prettier.SyncRightSidebarVisibility then
            Prettier:SyncRightSidebarVisibility()
        end
        if not isBlurred and Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end

        if isBlurred and mainFrame:IsShown() then
            clickCatcher:ClearAllPoints()
            clickCatcher:SetAllPoints(mainFrame)
            clickCatcher:SetScale(mainFrame:GetScale() or 1.0)
            clickCatcher:Show()
        else
            clickCatcher:Hide()
        end
    end

    frame:SetScript("OnShow", function()
        SetBackgroundBlurred(true)
    end)
    frame:SetScript("OnHide", function()
        SetBackgroundBlurred(false)
    end)

    frame:Hide()
    infoDialog = frame
    return infoDialog
end

--------------------------------------------------------------------------------
-- Public API: Toggle Info Dialog
--------------------------------------------------------------------------------
function Prettier.ToggleInfoDialog()
    local dlg = Prettier.CreateInfoDialog()
    if dlg:IsShown() then
        dlg:Hide()
    else
        -- Center on main frame if available, otherwise UIParent
        local mainFrame = _G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.frame
        if mainFrame then
            if not mainFrame.__prettierInfoHideHooked then
                mainFrame.__prettierInfoHideHooked = true
                mainFrame:HookScript("OnHide", function()
                    if infoDialog and infoDialog:IsShown() then
                        infoDialog:Hide()
                    end
                    if copyDialog and copyDialog:IsShown() then
                        copyDialog:Hide()
                    end
                end)
            end
        end
        if mainFrame and mainFrame:IsShown() then
            dlg:ClearAllPoints()
            dlg:SetPoint("CENTER", mainFrame, "CENTER", 0, 0)
        else
            dlg:ClearAllPoints()
            dlg:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        end
        dlg:Show()
    end
end
