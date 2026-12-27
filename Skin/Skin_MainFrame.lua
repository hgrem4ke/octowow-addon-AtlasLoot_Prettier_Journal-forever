-- Atlasloot Classic Forever Prettier - Main Frame Skin (Blizzard Standard Frame without black void)
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

function Prettier:SkinMainFrame()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    local frame = AtlasLoot.GUI.frame or _G["AtlasLootJournal_GUI-Frame"]
    if not frame then return end

    -- 1. Permanently remove AtlasLoot's default black square backdrop and set window dimensions
    frame:SetSize(920, 604)
    if frame.SetBackdrop and not frame.__prettierBackdropNeutralized then
        frame.__prettierBackdropNeutralized = true
        frame:SetBackdrop(nil)
        frame.SetBackdrop = function() end
        frame.SetBackdropColor = function() end
        frame.SetBackdropBorderColor = function() end
    end

    -- Restore persisted window scale if saved in DB
    local savedScale = _G.AtlasLoot_Prettier_StandaloneDB and _G.AtlasLoot_Prettier_StandaloneDB.windowScale
    if type(savedScale) == "number" and savedScale >= 0.60 and savedScale <= 1.50 then
        if math.abs((frame:GetScale() or 1.0) - savedScale) >= 0.005 then
            frame:SetScale(savedScale)
        end
        if AtlasLoot.db and AtlasLoot.db.GUI then
            AtlasLoot.db.GUI.mainFrame = AtlasLoot.db.GUI.mainFrame or {}
            AtlasLoot.db.GUI.mainFrame.scale = savedScale
        end
    end

    -- 2. Main Window Outer Frame: Supports "shop" (Blizzard Shop / Tavern) and "dark" (Translucent Black Flat UI)
    local isDarkTheme = (Prettier:GetUITheme() == "dark")

    if not frame.__prettierPortraitFrame then
        local pf = CreateFrame("Frame", "AtlasLootJournal_Prettier_PortraitFrame", frame)
        pf:SetAllPoints(frame)
        pf:SetFrameLevel(math.max(0, frame:GetFrameLevel() - 1))
        frame.__prettierPortraitFrame = pf

        -- 2a. Complete Original Blizzard Shop Frame + Top-Left W Emblem + Tavern Background (1:1 Pixel Mapping, Zero Stretching)
        local bg = pf:CreateTexture(nil, "BACKGROUND", nil, -5)
        bg:SetPoint("TOPLEFT", pf, "TOPLEFT", -2, 3)
        bg:SetPoint("BOTTOMRIGHT", pf, "BOTTOMRIGHT", 0, 0)
        bg:SetTexture(Media.SHOP_BACKGROUND or "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ShopBackground.tga")
        bg:SetTexCoord(0, 922 / 1024, 0, 607 / 1024)
        bg:SetHorizTile(false)
        bg:SetVertTile(false)
        bg:SetVertexColor(1, 1, 1, 1)
        pf.__prettierShopBg = bg

        -- 2b. Modern Translucent Black Flat Frame (Ellesmere / Dark UI Style)
        local darkFrame = CreateFrame("Frame", nil, pf)
        darkFrame:SetAllPoints(pf)
        darkFrame:SetFrameLevel(pf:GetFrameLevel())

        -- Outer 1px pitch-black shadow border
        local darkOuter = darkFrame:CreateTexture(nil, "BACKGROUND", nil, -7)
        darkOuter:SetPoint("TOPLEFT", darkFrame, "TOPLEFT", -1, 1)
        darkOuter:SetPoint("BOTTOMRIGHT", darkFrame, "BOTTOMRIGHT", 1, -1)
        darkOuter:SetColorTexture(0.0, 0.0, 0.0, 0.95)

        -- Main Translucent Matte Black Background
        local darkBg = darkFrame:CreateTexture(nil, "BACKGROUND", nil, -5)
        darkBg:SetAllPoints(darkFrame)
        darkBg:SetColorTexture(0.03, 0.04, 0.05, 0.86)
        darkFrame.bg = darkBg

        -- Crisp 1px inner slate border around entire window
        Utils.CreateBorderLines(darkFrame, { 0.14, 0.18, 0.21, 0.92 }, 0)

        -- Top Sleek Header Bar (24px high)
        local darkHeader = darkFrame:CreateTexture(nil, "BACKGROUND", nil, -3)
        darkHeader:SetPoint("TOPLEFT", darkFrame, "TOPLEFT", 1, -1)
        darkHeader:SetPoint("TOPRIGHT", darkFrame, "TOPRIGHT", -1, -1)
        darkHeader:SetHeight(23)
        darkHeader:SetColorTexture(0.015, 0.02, 0.025, 0.95)

        local darkHeaderLine = darkFrame:CreateTexture(nil, "BORDER", nil, 5)
        darkHeaderLine:SetPoint("TOPLEFT", darkFrame, "TOPLEFT", 1, -24)
        darkHeaderLine:SetPoint("TOPRIGHT", darkFrame, "TOPRIGHT", -1, -24)
        darkHeaderLine:SetHeight(1)
        darkHeaderLine:SetColorTexture(0.14, 0.18, 0.21, 0.92)

        darkFrame:Hide()
        pf.__prettierDarkFrame = darkFrame

        -- 2c. Centered Header Title (with 1px extra top padding so cap-height is vertically centered in the top bar)
        local titleText = pf:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        titleText:SetPoint("TOP", pf, "TOP", 0, -4)
        titleText:SetText("|cffffd100AtlasLoot Journal|r")
        titleText:SetShadowOffset(1, -1)
        titleText:SetShadowColor(0, 0, 0, 1)
        pf.TitleText = titleText

        -- 2d. Top-Right Close Button Hitbox & Highlight
        local closeBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_ShopCloseBtn", frame)
        closeBtn:SetSize(17, 17)
        closeBtn:SetPoint("TOPRIGHT", pf, "TOPRIGHT", -1, -1)
        closeBtn:SetFrameLevel(frame:GetFrameLevel() + 25)
        closeBtn:EnableMouse(true)
        closeBtn:RegisterForClicks("LeftButtonUp")

        local closeHl = closeBtn:CreateTexture(nil, "HIGHLIGHT")
        closeHl:SetAllPoints(closeBtn)
        closeHl:SetColorTexture(1.0, 0.65, 0.25, 0.28)
        closeBtn.closeHl = closeHl

        -- Minimalist crisp 'X' label for Dark UI mode
        local darkX = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        darkX:SetPoint("CENTER", closeBtn, "CENTER", 0, 0)
        darkX:SetText("|cffccccccX|r")
        darkX:Hide()
        closeBtn.darkX = darkX

        closeBtn:SetScript("OnEnter", function(self)
            if self.darkX and self.darkX:IsShown() then
                self.darkX:SetText("X")
                self.darkX:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
        end)
        closeBtn:SetScript("OnLeave", function(self)
            if self.darkX and self.darkX:IsShown() then
                self.darkX:SetText("X")
                self.darkX:SetTextColor(0.80, 0.80, 0.80, 1.0)
            end
        end)

        closeBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_CLOSE or 851)
            frame:Hide()
        end)
        pf.CloseButton = closeBtn

        -- 2e. Dungeon Tracker Quick-Toggle Button (anchored directly above Wishlist in 2x2 toolbar grid)
        local TRACKER_BG        = { 0.08, 0.20, 0.16, 0.94 }
        local TRACKER_BORDER    = { 0.24, 0.68, 0.52, 0.95 }
        local TRACKER_BG_HOVER  = { 0.12, 0.30, 0.24, 0.98 }
        local TRACKER_BDR_HOVER = { 0.42, 0.92, 0.72, 1.00 }
        local TRACKER_TEXT_RGB  = { 0.43, 0.94, 0.75, 1.00 }

        local trackerBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_HeaderTrackerBtn", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        trackerBtn:SetSize(104, 25)
        trackerBtn:SetFrameLevel(frame:GetFrameLevel() + 25)
        trackerBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        Utils.SetBackdrop(trackerBtn, Media.Backdrops.Inset, TRACKER_BG, TRACKER_BORDER)

        local trTxt = trackerBtn:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        trTxt:SetPoint("CENTER", 0, 0)
        trTxt:SetText("|TInterface\\Icons\\INV_Misc_PocketWatch_01:13:13:0:-1:64:64:5:59:5:59|t " .. (Prettier.L.TrackerBtnLabel or "Tracker"))
        trTxt:SetTextColor(TRACKER_TEXT_RGB[1], TRACKER_TEXT_RGB[2], TRACKER_TEXT_RGB[3], 1.0)
        trTxt:SetShadowOffset(1, -1)
        trTxt:SetShadowColor(0, 0, 0, 1.0)
        trackerBtn.Text = trTxt

        trackerBtn:SetScript("OnEnter", function(selfBtn)
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Inset, TRACKER_BG_HOVER, TRACKER_BDR_HOVER)
            GameTooltip:SetOwner(selfBtn, "ANCHOR_BOTTOMRIGHT")
            GameTooltip:SetText(Prettier.L.TrackerBtnTooltipTitle or "Dungeon Tracker", 0.43, 0.94, 0.75)
            GameTooltip:AddLine(Prettier.L.TrackerBtnTooltipSub or "Opens or closes the Live Dungeon Tracker window (Timer, Boss Portraits, Raw Gold, XP & Loot List).", 0.9, 0.9, 0.9, true)
            GameTooltip:Show()
        end)
        trackerBtn:SetScript("OnLeave", function(selfBtn)
            GameTooltip:Hide()
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Inset, TRACKER_BG, TRACKER_BORDER)
        end)
        trackerBtn:SetScript("OnClick", function(_, mouseBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            if mouseBtn == "RightButton" and Prettier.DungeonTracker and Prettier.DungeonTracker.ToggleStats then
                Prettier.DungeonTracker:ToggleStats()
            elseif Prettier.DungeonTracker and Prettier.DungeonTracker.Toggle then
                Prettier.DungeonTracker:Toggle()
            end
        end)
        pf.TrackerButton = trackerBtn

        -- 2f. Dungeon Statistics & Run History Button (anchored directly above Options in 2x2 toolbar grid)
        local statsBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_HeaderStatsBtn", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        statsBtn:SetSize(92, 25)
        statsBtn:SetFrameLevel(frame:GetFrameLevel() + 25)
        Utils.SetBackdrop(statsBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

        local stTxt = statsBtn:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        stTxt:SetPoint("CENTER", 0, 0)
        stTxt:SetText("|TInterface\\Icons\\INV_Misc_Book_09:13:13:0:-1:64:64:5:59:5:59|t " .. (Prettier.L.TrackerStatsBtnLabel or "Statistics"))
        stTxt:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        stTxt:SetShadowOffset(1, -1)
        stTxt:SetShadowColor(0, 0, 0, 1.0)
        statsBtn.Text = stTxt

        statsBtn:SetScript("OnEnter", function(selfBtn)
            selfBtn:SetBackdropColor(unpack(Colors.ElementHover))
            selfBtn:SetBackdropBorderColor(unpack(Colors.BorderLight))
            GameTooltip:SetOwner(selfBtn, "ANCHOR_BOTTOMRIGHT")
            GameTooltip:SetText(Prettier.L.TrackerStatsBtnTooltipTitle or "Dungeon Statistics & History", 1, 0.82, 0)
            GameTooltip:AddLine(Prettier.L.TrackerStatsBtnTooltipSub or "Opens the Dungeon Run History & Statistics (where and when you ran dungeons, looted items, sorting & deleting).", 0.9, 0.9, 0.9, true)
            GameTooltip:Show()
        end)
        statsBtn:SetScript("OnLeave", function(selfBtn)
            GameTooltip:Hide()
            selfBtn:SetBackdropColor(unpack(Colors.Element))
            selfBtn:SetBackdropBorderColor(unpack(Colors.Border))
        end)
        statsBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            if Prettier.DungeonTracker and Prettier.DungeonTracker.ToggleStats then
                Prettier.DungeonTracker:ToggleStats()
            end
        end)
        pf.StatsButton = statsBtn

        -- 2g. Home / Start Page Button (anchored left of Statistics on top toolbar row)
        local homeBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_HeaderHomeBtn", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        homeBtn:SetSize(96, 25)
        homeBtn:SetFrameLevel(frame:GetFrameLevel() + 25)
        Utils.SetBackdrop(homeBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

        local hmTxt = homeBtn:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        hmTxt:SetPoint("CENTER", 0, 0)
        local hmLabel = (Prettier.HomePage and Prettier.HomePage.GetText and Prettier.HomePage:GetText("HomeBtnLabel")) or "Home"
        hmTxt:SetText("|TInterface\\Icons\\INV_Misc_Rune_01:13:13:0:-1:64:64:5:59:5:59|t " .. hmLabel)
        hmTxt:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        hmTxt:SetShadowOffset(1, -1)
        hmTxt:SetShadowColor(0, 0, 0, 1.0)
        homeBtn.Text = hmTxt

        homeBtn:SetScript("OnEnter", function(selfBtn)
            selfBtn:SetBackdropColor(unpack(Colors.ElementHover))
            selfBtn:SetBackdropBorderColor(unpack(Colors.BorderLight))
            local title = (Prettier.HomePage and Prettier.HomePage.GetText and Prettier.HomePage:GetText("HomeBtnTipTitle")) or "Start Page (All Modules)"
            local sub = (Prettier.HomePage and Prettier.HomePage.GetText and Prettier.HomePage:GetText("HomeBtnTipSub")) or "Opens the overview of all 12 Journal modules."
            GameTooltip:SetOwner(selfBtn, "ANCHOR_BOTTOMRIGHT")
            GameTooltip:SetText(title, 1, 0.82, 0)
            GameTooltip:AddLine(sub, 0.9, 0.9, 0.9, true)
            GameTooltip:Show()
        end)
        homeBtn:SetScript("OnLeave", function(selfBtn)
            GameTooltip:Hide()
            selfBtn:SetBackdropColor(unpack(Colors.Element))
            selfBtn:SetBackdropBorderColor(unpack(Colors.Border))
        end)
        homeBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            if Prettier.HomePage and Prettier.HomePage.Toggle then
                Prettier.HomePage:Toggle()
            end
        end)
        pf.HomeButton = homeBtn
    end

    -- Apply active theme visuals to main window frame
    local pf = frame.__prettierPortraitFrame
    if pf then
        if not Prettier.EnableDungeonTracker then
            if pf.TrackerButton then pf.TrackerButton:Hide() end
            if pf.StatsButton then pf.StatsButton:Hide() end
        end
        if isDarkTheme then
            if pf.__prettierShopBg then
                pf.__prettierShopBg:Hide()
            end
            if pf.__prettierDarkFrame then
                pf.__prettierDarkFrame:Show()
            end
            if pf.TitleText then
                pf.TitleText:ClearAllPoints()
                pf.TitleText:SetPoint("TOP", pf, "TOP", 0, -7)
                pf.TitleText:SetText("AtlasLoot Journal")
                pf.TitleText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
            if pf.CloseButton then
                pf.CloseButton:SetSize(22, 22)
                pf.CloseButton:ClearAllPoints()
                pf.CloseButton:SetPoint("TOPRIGHT", pf, "TOPRIGHT", -2, -1)
                if pf.CloseButton.closeHl then
                    pf.CloseButton.closeHl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.18)
                end
                if pf.CloseButton.darkX then
                    pf.CloseButton.darkX:SetText("X")
                    pf.CloseButton.darkX:SetTextColor(0.80, 0.80, 0.80, 1.0)
                    pf.CloseButton.darkX:Show()
                end
            end
        else
            if pf.__prettierDarkFrame then
                pf.__prettierDarkFrame:Hide()
            end
            if pf.__prettierShopBg then
                pf.__prettierShopBg:SetTexture(Media.SHOP_BACKGROUND or "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ShopBackground.tga")
                pf.__prettierShopBg:SetTexCoord(0, 922 / 1024, 0, 607 / 1024)
                pf.__prettierShopBg:Show()
                pf.__prettierShopBg:SetAlpha(1)
            end
            if pf.TitleText then
                pf.TitleText:ClearAllPoints()
                pf.TitleText:SetPoint("TOP", pf, "TOP", 0, -4)
                pf.TitleText:SetText("|cffffd100AtlasLoot Journal|r")
            end
            if pf.CloseButton then
                pf.CloseButton:SetSize(17, 17)
                pf.CloseButton:ClearAllPoints()
                pf.CloseButton:SetPoint("TOPRIGHT", pf, "TOPRIGHT", -1, -1)
                if pf.CloseButton.closeHl then
                    pf.CloseButton.closeHl:SetColorTexture(1.0, 0.65, 0.25, 0.28)
                end
                if pf.CloseButton.darkX then
                    pf.CloseButton.darkX:Hide()
                end
            end
        end
    end

    -- Hide the old AtlasLoot CloseButton so only the header close button is used
    if frame.CloseButton and frame.__prettierPortraitFrame and frame.__prettierPortraitFrame.CloseButton then
        frame.CloseButton:Hide()
        frame.CloseButton:SetAlpha(0)
        frame.CloseButton:EnableMouse(false)
    end

    -- Wishlist Button on top-right toolbar row (aligned with the 3 DropDowns at Y = -48, Height = 26)
    local closeBtn = (frame.__prettierPortraitFrame and frame.__prettierPortraitFrame.CloseButton) or frame.CloseButton
    local btnLabel = Prettier.L.Wishlist
    local starIcon = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:-1|t"
    local btnFormattedText = starIcon .. " " .. btnLabel

    if not frame.__wishlistBtn then
        local wBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_WishlistBtn", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        wBtn:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -22, -51)
        wBtn:SetSize(104, 25)
        wBtn:EnableMouse(true)
        wBtn:RegisterForClicks("LeftButtonUp")

        local topLevel = math.max(
            frame:GetFrameLevel() or 1,
            (frame.titleFrame and frame.titleFrame:GetFrameLevel() or 0),
            (closeBtn and closeBtn:GetFrameLevel() or 0)
        )
        wBtn:SetFrameStrata(frame:GetFrameStrata())
        wBtn:SetFrameLevel(topLevel + 25)

        Utils.SetBackdrop(wBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

        local wText = wBtn:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        wText:SetPoint("CENTER", wBtn, "CENTER", 0, 0)
        wText:SetText(btnFormattedText)
        wText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        wText:SetShadowOffset(1, -1)
        wText:SetShadowColor(0, 0, 0, 1.0)
        wBtn.text = wText

        wBtn:SetScript("OnEnter", function(self)
            self:SetBackdropColor(unpack(Colors.ElementHover))
            self:SetBackdropBorderColor(unpack(Colors.BorderLight))
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
            GameTooltip:AddLine(starIcon .. " " .. ((Prettier.L and Prettier.L.Wishlist) or "Wishlist"), 1, 0.82, 0)
            GameTooltip:AddLine(Prettier.L.ToggleTooltip, 1, 1, 1, true)
            GameTooltip:Show()
        end)
        wBtn:SetScript("OnLeave", function(self)
            self:SetBackdropColor(unpack(Colors.Element))
            self:SetBackdropBorderColor(unpack(Colors.Border))
            GameTooltip:Hide()
        end)
        wBtn:SetScript("OnClick", function()
            if Prettier.Wishlist then
                Prettier.Wishlist:ToggleSidePanel()
            end
        end)

        frame.__wishlistBtn = wBtn
    elseif frame.__wishlistBtn then
        local topLevel = math.max(
            frame:GetFrameLevel() or 1,
            (frame.titleFrame and frame.titleFrame:GetFrameLevel() or 0),
            (closeBtn and closeBtn:GetFrameLevel() or 0)
        )
        frame.__wishlistBtn:SetFrameStrata(frame:GetFrameStrata())
        frame.__wishlistBtn:SetFrameLevel(topLevel + 25)
        frame.__wishlistBtn:Show()
        frame.__wishlistBtn:ClearAllPoints()
        frame.__wishlistBtn:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -22, -51)
        frame.__wishlistBtn:SetSize(104, 25)
        Utils.SetBackdrop(frame.__wishlistBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        if frame.__wishlistBtn.text then
            frame.__wishlistBtn.text:SetText(btnFormattedText)
            frame.__wishlistBtn.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end

    -- Options Button next to Wishlist Button on top toolbar row (Y = -48, Height = 26)
    local optionsLabel = (Prettier.L and Prettier.L.Options) or "Options"
    local optionsIcon = "|TInterface\\Buttons\\UI-OptionsButton:14:14:0:0|t"
    local optionsFormattedText = optionsIcon .. " " .. optionsLabel

    if not frame.__infoBtn and frame.__wishlistBtn then
        local iBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_InfoBtn", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        iBtn:SetPoint("RIGHT", frame.__wishlistBtn, "LEFT", -6, 0)
        iBtn:SetSize(92, 25)
        iBtn:EnableMouse(true)
        iBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")

        local topLevel = math.max(
            frame:GetFrameLevel() or 1,
            (frame.titleFrame and frame.titleFrame:GetFrameLevel() or 0),
            (closeBtn and closeBtn:GetFrameLevel() or 0)
        )
        iBtn:SetFrameStrata(frame:GetFrameStrata())
        iBtn:SetFrameLevel(topLevel + 25)

        Utils.SetBackdrop(iBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

        local iText = iBtn:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        iText:SetPoint("CENTER", iBtn, "CENTER", 0, 0)
        iText:SetText(optionsFormattedText)
        iText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        iText:SetShadowOffset(1, -1)
        iText:SetShadowColor(0, 0, 0, 1.0)
        iBtn.text = iText

        iBtn:SetScript("OnEnter", function(self)
            self:SetBackdropColor(unpack(Colors.ElementHover))
            self:SetBackdropBorderColor(unpack(Colors.BorderLight))
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
            GameTooltip:AddLine(optionsIcon .. " " .. ((Prettier.L and Prettier.L.Options) or "Options"), 1, 0.82, 0)
            local subText = (Prettier.L and Prettier.L.OptionsTooltipSub)
                or "Open settings for Minimap button, BiS Phase, Class filter & Honor Calculator."
            GameTooltip:AddLine(subText, 1, 1, 1, true)
            GameTooltip:Show()
        end)
        iBtn:SetScript("OnLeave", function(self)
            self:SetBackdropColor(unpack(Colors.Element))
            self:SetBackdropBorderColor(unpack(Colors.Border))
            GameTooltip:Hide()
        end)
        iBtn:SetScript("OnClick", function(_, button)
            if button == "RightButton" and Prettier.ToggleInfoDialog then
                Prettier.ToggleInfoDialog()
            elseif Prettier.ToggleOptionsDialog then
                Prettier.ToggleOptionsDialog()
            elseif Prettier.ToggleInfoDialog then
                Prettier.ToggleInfoDialog()
            end
        end)

        frame.__infoBtn = iBtn
    elseif frame.__infoBtn and frame.__wishlistBtn then
        local topLevel = math.max(
            frame:GetFrameLevel() or 1,
            (frame.titleFrame and frame.titleFrame:GetFrameLevel() or 0),
            (closeBtn and closeBtn:GetFrameLevel() or 0)
        )
        frame.__infoBtn:SetFrameStrata(frame:GetFrameStrata())
        frame.__infoBtn:SetFrameLevel(topLevel + 25)
        frame.__infoBtn:Show()
        frame.__infoBtn:ClearAllPoints()
        frame.__infoBtn:SetPoint("RIGHT", frame.__wishlistBtn, "LEFT", -6, 0)
        frame.__infoBtn:SetSize(92, 25)
        Utils.SetBackdrop(frame.__infoBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        if frame.__infoBtn.text then
            frame.__infoBtn.text:SetText(optionsFormattedText)
            frame.__infoBtn.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end

    -- Position Statistics (above Options) & Tracker (above Wishlist) in matching 2x2 toolbar grid
    if pf and Prettier.EnableDungeonTracker then
        local topLevel = math.max(
            frame:GetFrameLevel() or 1,
            (frame.titleFrame and frame.titleFrame:GetFrameLevel() or 0),
            (closeBtn and closeBtn:GetFrameLevel() or 0)
        )
        if pf.TrackerButton and frame.__wishlistBtn then
            local trBtn = pf.TrackerButton
            trBtn:SetFrameStrata(frame:GetFrameStrata())
            trBtn:SetFrameLevel(topLevel + 25)
            trBtn:ClearAllPoints()
            trBtn:SetPoint("BOTTOM", frame.__wishlistBtn, "TOP", 0, 3)
            trBtn:SetSize(104, 25)
            Utils.SetBackdrop(trBtn, Media.Backdrops.Inset, { 0.08, 0.20, 0.16, 0.94 }, { 0.24, 0.68, 0.52, 0.95 })
            if trBtn.Text then
                trBtn.Text:SetText("|TInterface\\Icons\\INV_Misc_PocketWatch_01:13:13:0:-1:64:64:5:59:5:59|t " .. (Prettier.L.TrackerBtnLabel or "Tracker"))
                trBtn.Text:SetTextColor(0.43, 0.94, 0.75, 1.0)
            end
            trBtn:Show()
        end
        if pf.StatsButton and frame.__infoBtn then
            local stBtn = pf.StatsButton
            stBtn:SetFrameStrata(frame:GetFrameStrata())
            stBtn:SetFrameLevel(topLevel + 25)
            stBtn:ClearAllPoints()
            stBtn:SetPoint("BOTTOM", frame.__infoBtn, "TOP", 0, 3)
            stBtn:SetSize(92, 25)
            Utils.SetBackdrop(stBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)
            if stBtn.Text then
                stBtn.Text:SetText("|TInterface\\Icons\\INV_Misc_Book_09:13:13:0:-1:64:64:5:59:5:59|t " .. (Prettier.L.TrackerStatsBtnLabel or "Statistics"))
                stBtn.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
            stBtn:Show()
        end
        if pf.HomeButton then
            local hmBtn = pf.HomeButton
            hmBtn:SetFrameStrata(frame:GetFrameStrata())
            hmBtn:SetFrameLevel(topLevel + 25)
            hmBtn:ClearAllPoints()
            if pf.StatsButton and pf.StatsButton:IsShown() then
                hmBtn:SetPoint("RIGHT", pf.StatsButton, "LEFT", -6, 0)
            elseif frame.__infoBtn then
                hmBtn:SetPoint("BOTTOM", frame.__infoBtn, "TOP", 0, 3)
            else
                hmBtn:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -228, -23)
            end
            hmBtn:SetSize(96, 25)
            Utils.SetBackdrop(hmBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)
            if hmBtn.Text then
                local hmLabel = (Prettier.HomePage and Prettier.HomePage.GetText and Prettier.HomePage:GetText("HomeBtnLabel")) or "Home"
                hmBtn.Text:SetText("|TInterface\\Icons\\INV_Misc_Rune_01:13:13:0:-1:64:64:5:59:5:59|t " .. hmLabel)
                hmBtn.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
            hmBtn:Show()
        end
    end

    -- 3. Title Frame Cleanup (Hide AtlasLoot's legacy internal title bar, version text & yellow info button)
    if frame.titleFrame then
        local title = frame.titleFrame
        if title.SetBackdrop then
            title:SetBackdrop(nil)
        end
        if title.__prettierBg then
            title.__prettierBg:Hide()
        end
        if title.__prettierBorders then
            for _, line in pairs(title.__prettierBorders) do
                line:Hide()
            end
        end
        if title.text then
            title.text:SetText("")
            title.text:Hide()
        end
        if title.version then
            title.version:SetText("")
            title.version:SetAlpha(0)
            title.version:Hide()
        end
        if title.newVersion then
            title.newVersion:SetText("")
            title.newVersion:SetAlpha(0)
            title.newVersion:Hide()
        end
        if title.infoButton then
            title.infoButton:SetAlpha(0)
            title.infoButton:EnableMouse(false)
            title.infoButton:Hide()
        end
        title:SetAlpha(0)
        title:Hide()
    end

    -- 4. Hide redundant Game Version Button & Logo below the Portrait Medallion
    if frame.gameVersionButton then
        local gvBtn = frame.gameVersionButton
        gvBtn:ClearAllPoints()
        gvBtn:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        gvBtn:SetAlpha(0)
        gvBtn:EnableMouse(false)
        gvBtn:Hide()
        if not gvBtn.__prettierHideHooked then
            gvBtn.__prettierHideHooked = true
            hooksecurefunc(gvBtn, "Show", function(self)
                self:SetAlpha(0)
                self:Hide()
            end)
        end
    end
    if frame.gameVersionLogo then
        frame.gameVersionLogo:SetAlpha(0)
        frame.gameVersionLogo:Hide()
    end

    -- 5. Window Scale Grip (Bottom Right Grip: Drag = Scale, RightClick = Reset)
    -- Helper: Clamps scale and position so the window never goes below the bottom edge;
    -- once the bottom edge touches the screen bottom, scaling continues upwards to the top edge.
    local function ApplyScaleAndClampToScreen(targetFrame, desiredScale, refScreenLeft, refScreenTop)
        local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
        local uipW = (UIParent and UIParent.GetWidth and UIParent:GetWidth()) or 1920
        local uipH = (UIParent and UIParent.GetHeight and UIParent:GetHeight()) or 1080
        local screenW = uipW * uipScale
        local screenH = uipH * uipScale

        local baseW = targetFrame:GetWidth() or 920
        local baseH = targetFrame:GetHeight() or 650

        local margin = 8 * uipScale
        local minBottom = margin
        local maxTop = screenH - margin
        local minLeft = margin
        local maxRight = screenW - margin

        local maxScaleH = (maxTop - minBottom) / (baseH * uipScale)
        local maxScaleW = (maxRight - minLeft) / (baseW * uipScale)
        local maxAllowedScale = math.max(0.60, math.min(1.50, maxScaleH, maxScaleW))

        local newScale = math.max(0.60, math.min(maxAllowedScale, desiredScale or 1.0))
        newScale = math.min(maxAllowedScale, math.floor(newScale * 100 + 0.5) / 100)

        local effScaleNow = targetFrame:GetEffectiveScale() or (newScale * uipScale)
        local curLeft = refScreenLeft or ((targetFrame:GetLeft() or 100) * effScaleNow)
        local curTop = refScreenTop or ((targetFrame:GetTop() or (uipH - 50)) * effScaleNow)

        local winW = baseW * newScale * uipScale
        local winH = baseH * newScale * uipScale

        -- Bottom border reached -> pin bottom to minBottom and grow upwards towards maxTop
        if (curTop - winH) < minBottom then
            curTop = minBottom + winH
        end
        if curTop > maxTop then
            curTop = maxTop
        end

        -- Right/Left screen bounds clamping
        if (curLeft + winW) > maxRight then
            curLeft = maxRight - winW
        end
        if curLeft < minLeft then
            curLeft = minLeft
        end

        local anchorX = (curLeft / uipScale) / newScale
        local anchorY = (curTop / uipScale) / newScale

        targetFrame:SetScale(newScale)
        targetFrame:ClearAllPoints()
        targetFrame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)

        return newScale, curLeft, curTop
    end

    if frame.SetClampedToScreen then
        frame:SetClampedToScreen(true)
    end
    if frame.GetLeft and frame.GetTop and frame:GetLeft() and frame:GetTop() then
        ApplyScaleAndClampToScreen(frame, frame:GetScale() or 1.0)
    end
    if frame.HookScript and not frame.__prettierScaleClampHooked then
        frame.__prettierScaleClampHooked = true
        frame:HookScript("OnShow", function(self)
            if self.GetLeft and self.GetTop and self:GetLeft() and self:GetTop() then
                ApplyScaleAndClampToScreen(self, self:GetScale() or 1.0)
            end
        end)
    end

    if not frame.__scaleGrip then
        local scaleGrip = CreateFrame("Button", "AtlasLootJournal_Prettier_ScaleGrip", frame)
        scaleGrip:SetSize(18, 18)
        scaleGrip:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -4, 4)
        scaleGrip:SetFrameLevel(frame:GetFrameLevel() + 25)
        scaleGrip:EnableMouse(true)
        scaleGrip:RegisterForClicks("LeftButtonDown", "LeftButtonUp", "RightButtonUp")

        local gripTex = scaleGrip:CreateTexture(nil, "ARTWORK")
        gripTex:SetSize(16, 16)
        gripTex:SetPoint("BOTTOMRIGHT", scaleGrip, "BOTTOMRIGHT", 0, 0)
        gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
        scaleGrip.tex = gripTex

        local function UpdateScaleTooltip(self)
            local cur = math.floor((frame:GetScale() or 1.0) * 100 + 0.5)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(Prettier.L and Prettier.L.WindowScaleTitle or "Scale Window", 1, 0.82, 0)
            GameTooltip:AddLine(string.format(Prettier.L and Prettier.L.WindowScaleCurrent or "Current Scale: |cffffffff%d%%|r", cur), 0.9, 0.9, 0.9)
            GameTooltip:AddLine(Prettier.L and Prettier.L.WindowScaleDesc or "Left-Click & Drag: Scale (60% - 150%)\nRight-Click: Reset to 100%", 0.7, 0.7, 0.7)
            GameTooltip:Show()
        end

        scaleGrip:SetScript("OnEnter", function(self)
            gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
            UpdateScaleTooltip(self)
        end)
        scaleGrip:SetScript("OnLeave", function(self)
            if not self.isScaling then
                gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
            end
            GameTooltip:Hide()
        end)

        scaleGrip:SetScript("OnMouseDown", function(self, button)
            if button == "LeftButton" then
                self.isScaling = true
                gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")

                local startScale = frame:GetScale() or 1.0
                local startCursorX, startCursorY = GetCursorPosition()
                local effScale = frame:GetEffectiveScale() or 1.0
                local initScreenLeft = (frame:GetLeft() or 0) * effScale
                local initScreenTop = (frame:GetTop() or 0) * effScale

                local baseWidth = frame:GetWidth() or 920
                local baseHeight = frame:GetHeight() or 650

                self:SetScript("OnUpdate", function()
                    if not self.isScaling then return end
                    local curX, curY = GetCursorPosition()
                    local uipScale = UIParent:GetEffectiveScale() or 1.0

                    local dScaleX = (curX - startCursorX) / (baseWidth * uipScale)
                    local dScaleY = (startCursorY - curY) / (baseHeight * uipScale)
                    local desiredScale = startScale + dScaleX + dScaleY

                    ApplyScaleAndClampToScreen(frame, desiredScale, initScreenLeft, initScreenTop)

                    if GameTooltip:IsOwned(self) then
                        UpdateScaleTooltip(self)
                    end
                end)
            elseif button == "RightButton" then
                -- Right-click: Reset scale to 1.0 (100%)
                local effScale = frame:GetEffectiveScale() or 1.0
                local screenLeft = (frame:GetLeft() or 0) * effScale
                local screenTop = (frame:GetTop() or 0) * effScale

                local newScale = ApplyScaleAndClampToScreen(frame, 1.0, screenLeft, screenTop)

                local AtlasLoot = _G.AtlasLootJournal
                if AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI then
                    AtlasLoot.db.GUI.mainFrame = AtlasLoot.db.GUI.mainFrame or {}
                    AtlasLoot.db.GUI.mainFrame.scale = newScale
                    local a, b, c, d, e = frame:GetPoint()
                    AtlasLoot.db.GUI.point = { a, nil, c, d, e }
                end
                if _G.AtlasLoot_Prettier_StandaloneDB then
                    _G.AtlasLoot_Prettier_StandaloneDB.windowScale = newScale
                end

                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF or 857)

                if GameTooltip:IsOwned(self) then
                    GameTooltip:ClearLines()
                    GameTooltip:AddLine(Prettier.L and Prettier.L.WindowScaleTitle or "Scale Window", 1, 0.82, 0)
                    GameTooltip:AddLine(Prettier.L and Prettier.L.WindowScaleReset or "Scale reset to |cffffffff100%|r.", 0.2, 1, 0.2)
                    GameTooltip:AddLine(Prettier.L and Prettier.L.WindowScaleDesc or "Left-Click & Drag: Scale (60% - 150%)\nRight-Click: Reset to 100%", 0.7, 0.7, 0.7)
                    GameTooltip:Show()
                end
            end
        end)

        scaleGrip:SetScript("OnMouseUp", function(self, button)
            if button == "LeftButton" and self.isScaling then
                self.isScaling = false
                self:SetScript("OnUpdate", nil)
                gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")

                local curScale = frame:GetScale()
                local AtlasLoot = _G.AtlasLootJournal
                if AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI then
                    AtlasLoot.db.GUI.mainFrame = AtlasLoot.db.GUI.mainFrame or {}
                    AtlasLoot.db.GUI.mainFrame.scale = curScale
                    local a, b, c, d, e = frame:GetPoint()
                    AtlasLoot.db.GUI.point = { a, nil, c, d, e }
                end
                if _G.AtlasLoot_Prettier_StandaloneDB then
                    _G.AtlasLoot_Prettier_StandaloneDB.windowScale = curScale
                end
            end
        end)

        scaleGrip:SetScript("OnHide", function(self)
            if self.isScaling then
                self.isScaling = false
                self:SetScript("OnUpdate", nil)
                gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
            end
        end)

        frame.__scaleGrip = scaleGrip
    end

    -- 6. Bottom-Left Database & Information Status Date + Version Label
    local statusDate = Prettier.DataStatusDate or "23.11.2026"
    local statusVersion = Prettier.Version or "1.0.12"
    local statusFmt = (Prettier.L and Prettier.L.DataStatusLabel) or "Data Status: |cffffffff%s|r"
    local statusTextStr = string.format(statusFmt, statusDate) .. "  |cff888888•|r  |cffffd100v" .. tostring(statusVersion) .. "|r"

    if not frame.__dataStatusBtn then
        local statusBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_DataStatusBtn", frame)
        statusBtn:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 22, 4)
        statusBtn:SetHeight(22)
        statusBtn:SetFrameLevel(frame:GetFrameLevel() + 25)
        statusBtn:EnableMouse(true)
        statusBtn:RegisterForClicks("LeftButtonUp")

        local statusIcon = statusBtn:CreateTexture(nil, "OVERLAY")
        statusIcon:SetSize(20, 20)
        statusIcon:SetPoint("LEFT", statusBtn, "LEFT", 0, 0)
        statusIcon:SetTexture("Interface\\Common\\Help-i")
        statusIcon:SetTexCoord(0.18, 0.82, 0.18, 0.82)
        statusBtn.icon = statusIcon

        local statusFs = statusBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        statusFs:SetPoint("LEFT", statusIcon, "RIGHT", 4, 0)
        statusFs:SetJustifyH("LEFT")
        statusFs:SetText(statusTextStr)
        statusFs:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
        statusFs:SetShadowOffset(1, -1)
        statusFs:SetShadowColor(0, 0, 0, 1.0)
        statusBtn.text = statusFs

        local textW = (statusFs.GetStringWidth and statusFs:GetStringWidth()) or 180
        statusBtn:SetWidth(math.max(150, math.ceil(textW + 28)))

        statusBtn:SetScript("OnEnter", function(self)
            if self.text then
                self.text:SetTextColor(1.0, 0.92, 0.45, 1.0)
            end
            local dStr = Prettier.DataStatusDate or "22.11.2026"
            local vStr = Prettier.Version or "1.0.10"
            local ttTitle = (Prettier.L and Prettier.L.DataStatusTooltipTitle) or "Database & Information Status"
            local ttSubFmt = (Prettier.L and Prettier.L.DataStatusTooltipSub)
                or "Version: |cffffffffv%s|r\nLoot, Quest & Map Data Status: |cffffd100%s|r"
            local ttClick = (Prettier.L and Prettier.L.DataStatusClickHint)
                or "Click to view the Data Changelog & newly added items."
            GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(ttTitle, 1, 0.82, 0)
            GameTooltip:AddLine(string.format(ttSubFmt, vStr, dStr), 0.90, 0.90, 0.92, true)
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine("|cff44dd88" .. ttClick .. "|r", 1, 1, 1, true)
            GameTooltip:Show()
        end)
        statusBtn:SetScript("OnLeave", function(self)
            if self.text then
                self.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
            end
            GameTooltip:Hide()
        end)
        statusBtn:SetScript("OnClick", function()
            if Prettier.ToggleChangelogDialog then
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                Prettier.ToggleChangelogDialog()
            elseif Prettier.ToggleInfoDialog then
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                Prettier.ToggleInfoDialog()
            end
        end)

        frame.__dataStatusBtn = statusBtn
    else
        local statusBtn = frame.__dataStatusBtn
        statusBtn:SetFrameLevel(frame:GetFrameLevel() + 25)
        statusBtn:ClearAllPoints()
        statusBtn:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 22, 4)
        statusBtn:SetHeight(22)
        if statusBtn.text then
            statusBtn.text:SetText(statusTextStr)
            statusBtn.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
            local textW = (statusBtn.text.GetStringWidth and statusBtn.text:GetStringWidth()) or 180
            statusBtn:SetWidth(math.max(150, math.ceil(textW + 28)))
        end
        statusBtn:Show()
    end
end
