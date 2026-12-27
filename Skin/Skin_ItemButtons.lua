-- AtlasLoot Prettier Journal (OctoWoW) - Item Buttons & Grid Skin (Clean Borderless Style)
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local function CleanButtonBackgrounds(btn)
    if not btn then return end

    -- 1. Permanently suppress button background
    if btn.background then
        btn.background:SetTexture(nil)
        btn.background:SetAlpha(0)
        btn.background:Hide()
        if not btn.background.__prettier_Hooked then
            btn.background.__prettier_Hooked = true
            hooksecurefunc(btn.background, "Show", function(self)
                self:SetAlpha(0)
            end)
            hooksecurefunc(btn.background, "SetColorTexture", function(self)
                self:SetAlpha(0)
            end)
        end
    end

    -- 2. Permanently suppress highlight background
    if btn.highlightBg then
        btn.highlightBg:SetTexture(nil)
        btn.highlightBg:SetAlpha(0)
        btn.highlightBg:Hide()
        if not btn.highlightBg.__prettier_Hooked then
            btn.highlightBg.__prettier_Hooked = true
            hooksecurefunc(btn.highlightBg, "Show", function(self)
                self:SetAlpha(0)
            end)
        end
    end

    -- 3. Remove any border lines
    if btn.__prettierBorders then
        for _, line in pairs(btn.__prettierBorders) do
            line:Hide()
        end
    end
    if btn.__iconBorder then
        for _, line in pairs(btn.__iconBorder) do
            line:Hide()
        end
    end
end

local function UpdateSubButtonBadges(targetBtn, iconWidget)
    if not targetBtn or not iconWidget then return end
    local itemID = targetBtn.ItemID
    if not itemID and targetBtn.ItemString then
        itemID = tonumber(string.match(targetBtn.ItemString, "item:(%d+)"))
    end

    if not targetBtn.__prettierWishStar then
        local star = targetBtn:CreateTexture(nil, "OVERLAY", nil, 6)
        star:SetSize(12, 12)
        star:SetPoint("TOPRIGHT", iconWidget, "TOPRIGHT", 3, 3)
        star:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
        star:Hide()
        targetBtn.__prettierWishStar = star
    end

    if not targetBtn.__prettierOwnedCheck then
        local chk = targetBtn:CreateTexture(nil, "OVERLAY", nil, 6)
        chk:SetSize(12, 12)
        chk:SetPoint("BOTTOMLEFT", iconWidget, "BOTTOMLEFT", -2, -2)
        chk:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
        chk:Hide()
        targetBtn.__prettierOwnedCheck = chk
    end

    local Wishlist = Prettier.Wishlist
    if itemID and Wishlist and targetBtn:IsShown() then
        local inList = Wishlist:IsItemInWishlist(itemID)
        if inList then
            targetBtn.__prettierWishStar:Show()
            local _, isOwned = Wishlist:GetItemOwnership(itemID)
            if isOwned then
                targetBtn.__prettierOwnedCheck:Show()
            else
                targetBtn.__prettierOwnedCheck:Hide()
            end
        else
            targetBtn.__prettierWishStar:Hide()
            targetBtn.__prettierOwnedCheck:Hide()
        end
    else
        targetBtn.__prettierWishStar:Hide()
        targetBtn.__prettierOwnedCheck:Hide()
    end
end

local function UpdateButtonTextVerticalAlignment(btn)
    if not btn or not btn.icon or not btn.name then return end
    btn.icon:ClearAllPoints()
    btn.icon:SetPoint("LEFT", btn, "LEFT", 1, 0)

    local extraText = btn.extra and btn.extra:GetText()
    local hasExtra = (extraText and extraText ~= "") or (btn.enhancedDesc and btn.enhancedDesc:IsShown())

    btn.name:ClearAllPoints()
    if hasExtra then
        btn.name:SetPoint("TOPLEFT", btn.icon, "TOPRIGHT", 5, -1)
        if btn.name.SetJustifyV then btn.name:SetJustifyV("TOP") end
        btn.name:SetHeight(12)
        if btn.extra then
            btn.extra:ClearAllPoints()
            btn.extra:SetPoint("TOPLEFT", btn.name, "BOTTOMLEFT", 0, -1)
        end
    else
        btn.name:SetPoint("LEFT", btn.icon, "RIGHT", 6, 0)
        if btn.name.SetJustifyV then btn.name:SetJustifyV("MIDDLE") end
        btn.name:SetHeight(26)
    end
end

local function UpdateButtonWishlistBadge(btn)
    if not btn then return end
    UpdateButtonTextVerticalAlignment(btn)
    if btn.icon then
        UpdateSubButtonBadges(btn, btn.icon)
    end
    if btn.secButton and btn.secButton.icon then
        UpdateSubButtonBadges(btn.secButton, btn.secButton.icon)
    end
end

local function SkinExtraItemSubButton(b)
    if not b then return end
    local sec = b.secButton or b
    if not sec.__prettierExtraSkinned then
        sec.__prettierExtraSkinned = true
        if sec.icon then
            Utils.CropIcon(sec.icon)
        end
        sec:SetHighlightTexture(Media.BLANK)
        local hl = sec:GetHighlightTexture()
        if hl then
            hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.14)
        end
        sec:RegisterForClicks("AnyUp")
        sec:HookScript("OnClick", function(self, mouseBtn)
            if mouseBtn == "RightButton" and not IsShiftKeyDown() and not IsControlKeyDown() and not IsAltKeyDown() then
                if Prettier.Wishlist then
                    Prettier.Wishlist:ShowContextMenu(self)
                end
            end
        end)
    end
    if sec.icon then
        UpdateSubButtonBadges(sec, sec.icon)
    end
end

local function SkinExtraItemPopupFrame(popup)
    if not popup then return end
    Prettier.extraItemPopup = popup
    if not popup.SetBackdrop and _G.BackdropTemplateMixin then
        Mixin(popup, _G.BackdropTemplateMixin)
        if popup.OnBackdropLoaded then popup:OnBackdropLoaded() end
    end
    if popup.SetBackdrop then
        popup:SetBackdrop(Media.Backdrops.Popup)
        popup:SetBackdropColor(Colors.Surface[1], Colors.Surface[2], Colors.Surface[3], 0.98)
        popup:SetBackdropBorderColor(unpack(Colors.Border))
    end
    if popup.ShownContainer then
        for i = 1, #popup.ShownContainer do
            SkinExtraItemSubButton(popup.ShownContainer[i])
        end
    end
    if popup.Refresh and not popup.__prettierRefreshHooked then
        popup.__prettierRefreshHooked = true
        hooksecurefunc(popup, "Refresh", function(self)
            SkinExtraItemPopupFrame(self)
        end)
    end
end

local function IsButtonVisiblyPopulated(b)
    if not b or not b:IsShown() then return false end
    local txt = b.name and b.name:GetText()
    local tex = b.icon and b.icon:GetTexture()
    local extra = b.extra and b.extra:GetText()
    return (txt and txt ~= "") or (tex ~= nil) or (extra and extra ~= "")
end

function Prettier:ReflowItemButtons()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end
    local itemFrame = AtlasLoot.GUI.ItemFrame
    local cf = AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if not itemFrame or not itemFrame.frame or not itemFrame.frame.ItemButtons or not cf then return end

    local buttons = itemFrame.frame.ItemButtons
    local leftVisible = {}
    local rightVisible = {}

    -- Fixed slot grid (like the original AtlasLoot layout): every button keeps its own row,
    -- empty slots stay as gaps. Collapsing empty slots caused overlapping entries, because
    -- item data loads asynchronously and "empty" buttons were later filled while all of them
    -- were still anchored on top of each other at the first row.
    for i = 1, 30 do
        local b = buttons[i]
        if b then
            b:ClearAllPoints()
            if i == 1 then
                b:SetPoint("TOPLEFT", cf, "TOPLEFT", 8, -36)
            elseif i == 16 then
                b:SetPoint("TOPLEFT", cf, "TOPLEFT", 276, -36)
            else
                b:SetPoint("TOPLEFT", buttons[i - 1], "BOTTOMLEFT", 0, -2)
            end
            b:EnableMouse(true)

            if IsButtonVisiblyPopulated(b) then
                if i <= 15 then
                    leftVisible[#leftVisible + 1] = b
                else
                    rightVisible[#rightVisible + 1] = b
                end
                UpdateButtonWishlistBadge(b)
            end
        end
    end

    -- Adjust width if there is only a single Dummy placeholder in row 1
    if #leftVisible == 1 and #rightVisible == 0 then
        local b1 = leftVisible[1]
        local isDummy = b1.__atlaslootinfo and b1.__atlaslootinfo.type and b1.__atlaslootinfo.type[1] == "Dummy"
        local btnW = isDummy and 500 or 256
        local txtW = isDummy and 460 or 215
        b1:SetWidth(btnW)
        if b1.name then b1.name:SetWidth(txtW) end
        if b1.extra then b1.extra:SetWidth(txtW) end
    else
        for i = 1, #buttons do
            local b = buttons[i]
            if b then
                b:SetWidth(256)
                if b.name then b.name:SetWidth(215) end
                if b.extra then b.extra:SetWidth(215) end
            end
        end
    end
end

function Prettier:RefreshItemButtonIndicators()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    local itemFrame = AtlasLoot.GUI.ItemFrame
    if itemFrame and itemFrame.frame and itemFrame.frame.ItemButtons then
        for i = 1, #itemFrame.frame.ItemButtons do
            UpdateButtonWishlistBadge(itemFrame.frame.ItemButtons[i])
        end
        Prettier:ReflowItemButtons()
    end

    local extraPopup = Prettier.extraItemPopup or _G["AtlasLootJournal-ExtraItemFrame"]
    if extraPopup and extraPopup:IsShown() and extraPopup.ShownContainer then
        for i = 1, #extraPopup.ShownContainer do
            SkinExtraItemSubButton(extraPopup.ShownContainer[i])
        end
    end

    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:RenderMap(Prettier.MapFrame.currentFloor, true)
    end
    if Prettier.QuestFrame and Prettier.QuestFrame.RefreshRewardWishlistBadges then
        Prettier.QuestFrame:RefreshRewardWishlistBadges()
    end
    if Prettier.RefreshDropDownHeaders then
        Prettier:RefreshDropDownHeaders()
    end
end

local function SkinItemButton(btn)
    if not btn or btn.__isSkinnedByPrettier then return end
    btn.__isSkinnedByPrettier = true

    -- Clean all backgrounds and borders
    CleanButtonBackgrounds(btn)

    -- Symmetrical sizing so 2 columns with 8px margin fit within contentFrame
    btn:SetWidth(256)
    if btn.name then
        btn.name:SetWidth(215)
    end
    if btn.extra then
        btn.extra:SetWidth(215)
    end

    -- Row Hover: Subtle translucent gold highlight only on mouseover
    btn:SetHighlightTexture(Media.BLANK)
    local hl = btn:GetHighlightTexture()
    if hl then
        hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.08)
    end

    -- Icon: Clean crop without any borders
    if btn.icon then
        Utils.CropIcon(btn.icon)
    end

    -- Secondary button (crafting/prices)
    if btn.secButton then
        local sec = btn.secButton
        if sec.icon then
            Utils.CropIcon(sec.icon)
        end
        sec:SetHighlightTexture(Media.BLANK)
        local secHl = sec:GetHighlightTexture()
        if secHl then
            secHl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.12)
        end
        if not sec.__prettierWishlistHooked then
            sec.__prettierWishlistHooked = true
            sec:HookScript("OnClick", function(self, button)
                if button == "RightButton" and not IsShiftKeyDown() and not IsControlKeyDown() and not IsAltKeyDown() then
                    if Prettier.Wishlist then
                        Prettier.Wishlist:ShowContextMenu(self)
                    end
                end
            end)
        end
    end

    -- Typography
    if btn.name then
        btn.name:SetShadowOffset(1, -1)
        btn.name:SetShadowColor(0, 0, 0, 1.0)
        if not btn.name.__prettierAlignHooked then
            btn.name.__prettierAlignHooked = true
            hooksecurefunc(btn.name, "SetText", function()
                UpdateButtonTextVerticalAlignment(btn)
            end)
        end
    end
    if btn.extra then
        btn.extra:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
        btn.extra:SetShadowOffset(1, -1)
        btn.extra:SetShadowColor(0, 0, 0, 1.0)
        if not btn.extra.__prettierAlignHooked then
            btn.extra.__prettierAlignHooked = true
            hooksecurefunc(btn.extra, "SetText", function()
                UpdateButtonTextVerticalAlignment(btn)
            end)
        end
    end

    -- Wishlist Right-Click Context Menu
    if not btn.__prettierWishlistHooked then
        btn.__prettierWishlistHooked = true
        btn:HookScript("OnClick", function(self, button)
            if button == "RightButton" and not IsShiftKeyDown() and not IsControlKeyDown() and not IsAltKeyDown() then
                if Prettier.Wishlist then
                    Prettier.Wishlist:ShowContextMenu(self)
                end
            end
        end)
    end

    UpdateButtonWishlistBadge(btn)
end

-- ----------------------------------------------------------------------------
-- Changement de page (listes de plus de 30 lignes) : flèches en haut à droite et molette
-- ----------------------------------------------------------------------------
local function GetItemPages()
    local AtlasLoot = _G.AtlasLootJournal
    local sel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    if not sel then return 0, 1 end
    local ok, items = pcall(AtlasLoot.ItemDB.GetItemTable, AtlasLoot.ItemDB, sel[1], sel[2], sel[3], sel[4])
    if not ok or type(items) ~= "table" then return 0, 1 end
    local last = items[#items]
    local maxPos = (type(last) == "table" and tonumber(last[1])) or 1
    return tonumber(sel[5]) or 0, math.floor(maxPos / 100) + 1
end

local function UpdateItemPager()
    local itemFrame = _G.AtlasLootJournal.GUI.ItemFrame
    local pager = itemFrame.frame and itemFrame.frame.__octoPager
    if not pager then return end
    local page, count = GetItemPages()
    pager:SetShown(count > 1)
    pager.prev:SetEnabled(page > 0)
    pager.next:SetEnabled(page < count - 1)
end

local function TurnItemPage(step)
    local AtlasLoot = _G.AtlasLootJournal
    local page, count = GetItemPages()
    local target = page + step
    if target < 0 or target > count - 1 then return end
    AtlasLoot.db.GUI.selected[5] = target
    AtlasLoot.GUI.ItemFrame:Refresh(true)
    UpdateItemPager()
end

local function OnPageWheel(self, delta)
    -- Sur un ensemble, ou avec Ctrl / Maj, la molette sert déjà à l'aperçu
    local info = self.__atlaslootinfo
    if (info and info.type and info.type[1] == "Set") or IsControlKeyDown() or IsShiftKeyDown() then return end
    TurnItemPage(delta > 0 and -1 or 1)
end

local function CreatePageButton(pager, dir, step)
    local btn = CreateFrame("Button", nil, pager)
    btn:SetSize(26, 26)
    local base = "Interface\\Buttons\\UI-SpellbookIcon-" .. dir .. "Page-"
    btn:SetNormalTexture(base .. "Up")
    btn:SetPushedTexture(base .. "Down")
    btn:SetDisabledTexture(base .. "Disabled")
    btn:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    btn:SetScript("OnClick", function() TurnItemPage(step) end)
    return btn
end

local function SetupItemPager(frame, contentFrame)
    if frame.__octoPager or not contentFrame then return end
    local AtlasLoot = _G.AtlasLootJournal
    local pager = CreateFrame("Frame", nil, frame)
    pager:SetSize(56, 26)
    pager:SetPoint("TOPRIGHT", contentFrame, "TOPRIGHT", -8, -7)
    pager:SetFrameLevel(contentFrame:GetFrameLevel() + 30)
    frame.__octoPager = pager
    pager.next = CreatePageButton(pager, "Next", 1)
    pager.next:SetPoint("RIGHT", pager, "RIGHT", 0, 0)
    pager.prev = CreatePageButton(pager, "Prev", -1)
    pager.prev:SetPoint("RIGHT", pager.next, "LEFT", -4, 0)

    frame:EnableMouseWheel(true)
    frame:SetScript("OnMouseWheel", OnPageWheel)
    for i = 1, #(frame.ItemButtons or {}) do
        frame.ItemButtons[i]:HookScript("OnMouseWheel", OnPageWheel)
    end
    hooksecurefunc(AtlasLoot.GUI.ItemFrame, "Refresh", UpdateItemPager)
    hooksecurefunc(AtlasLoot.GUI, "RefreshNextPrevButtons", UpdateItemPager)
    UpdateItemPager()
end

function Prettier:SkinItemButtons()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    -- Ensure AtlasLoot custom tooltip is also hooked for Wishlist info
    if Prettier.Wishlist and Prettier.Wishlist.InitTooltipAndEvents then
        Prettier.Wishlist:InitTooltipAndEvents()
    end

    -- Hook ExtraItemFrame Popup (Tokens, Set-Pieces, Crafting Reagents) & CopyBox (Shift+Right-Click WowHead Link)
    if AtlasLoot.Button then
        if AtlasLoot.Button.ExtraItemFrame_GetFrame and not AtlasLoot.Button.__prettierExtraFrameHooked then
            AtlasLoot.Button.__prettierExtraFrameHooked = true
            local origExtraGetFrame = AtlasLoot.Button.ExtraItemFrame_GetFrame
            AtlasLoot.Button.ExtraItemFrame_GetFrame = function(self, button, itemList)
                local popup = origExtraGetFrame(self, button, itemList)
                local targetPopup = popup or Prettier.extraItemPopup or _G["AtlasLootJournal-ExtraItemFrame"]
                if targetPopup then
                    SkinExtraItemPopupFrame(targetPopup)
                    if C_Timer and C_Timer.After then
                        C_Timer.After(0, function()
                            SkinExtraItemPopupFrame(targetPopup)
                        end)
                    end
                end
                return popup
            end
        end

        if AtlasLoot.Button.CopyBox_Show and not AtlasLoot.Button.__prettierCopyBoxHooked then
            AtlasLoot.Button.__prettierCopyBoxHooked = true
            local origCopyBoxShow = AtlasLoot.Button.CopyBox_Show
            AtlasLoot.Button.CopyBox_Show = function(self, button, text)
                if not text then
                    if _G["AtlasLootJournal-CopyBox"] then _G["AtlasLootJournal-CopyBox"]:Hide() end
                    return
                end
                if Prettier.ShowCopyDialog then
                    if _G["AtlasLootJournal-CopyBox"] then _G["AtlasLootJournal-CopyBox"]:Hide() end
                    local title = "OctoWoW DB"
                    local icon = "Interface\\Icons\\INV_Misc_Book_09"
                    if button then
                        if button.name and button.name.GetText and button.name:GetText() then
                            title = button.name:GetText()
                        elseif button.ItemID then
                            local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
                            local iName, _, _, _, _, _, _, _, _, iTex = fnInfo(button.ItemID)
                            if iName then title = iName end
                            if iTex then icon = iTex end
                        end
                        if button.icon and button.icon.GetTexture and button.icon:GetTexture() then
                            icon = button.icon:GetTexture()
                        end
                    end
                    Prettier.ShowCopyDialog(title, tostring(text), icon)
                else
                    return origCopyBoxShow(self, button, text)
                end
            end
        end
    end

    local itemFrame = AtlasLoot.GUI.ItemFrame
    if not itemFrame or not itemFrame.frame then return end

    local frame = itemFrame.frame
    local contentFrame = AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame

    -- Re-anchor itemFrame.frame to contentFrame
    if contentFrame then
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 0, -30)
        frame:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", 0, 0)
    end

    SetupItemPager(frame, contentFrame)

    -- Skin existing 30 item buttons
    if frame.ItemButtons then
        for i = 1, #frame.ItemButtons do
            SkinItemButton(frame.ItemButtons[i])
        end

        -- Balanced padding: 8px from border and 6px below title (reduced by half)
        if contentFrame then
            local b1 = frame.ItemButtons[1]
            if b1 then
                b1:ClearAllPoints()
                b1:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 8, -36)
            end

            local b16 = frame.ItemButtons[16]
            if b16 then
                b16:ClearAllPoints()
                b16:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 276, -36)
            end
        end
    end

    -- Permanently hide alternating row HeaderLines
    if frame.HeaderLines then
        for i = 1, #frame.HeaderLines do
            local line = frame.HeaderLines[i]
            if line then
                line:SetTexture(nil)
                line:SetColorTexture(0, 0, 0, 0)
                line:SetAlpha(0)
                line:Hide()
                if not line.__prettier_Hooked then
                    line.__prettier_Hooked = true
                    hooksecurefunc(line, "Show", function(self)
                        self:SetAlpha(0)
                        self:Hide()
                    end)
                    hooksecurefunc(line, "SetColorTexture", function(self)
                        if self:GetAlpha() > 0 then
                            self:SetAlpha(0)
                        end
                    end)
                end
            end
        end
    end

    -- Hook ItemFrame:Refresh to continuously enforce zero black background, padded anchors, and Wishlist badges
    if itemFrame.Refresh and not itemFrame.__prettier_Refresh_Hooked then
        itemFrame.__prettier_Refresh_Hooked = true
        hooksecurefunc(itemFrame, "Refresh", function(self)
            local cf = AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
            if self.frame and self.frame.ItemButtons then
                if cf then
                    local b1 = self.frame.ItemButtons[1]
                    if b1 then
                        b1:ClearAllPoints()
                        b1:SetPoint("TOPLEFT", cf, "TOPLEFT", 8, -36)
                    end
                    local b16 = self.frame.ItemButtons[16]
                    if b16 then
                        b16:ClearAllPoints()
                        b16:SetPoint("TOPLEFT", cf, "TOPLEFT", 276, -36)
                    end
                end

                for i = 1, #self.frame.ItemButtons do
                    local b = self.frame.ItemButtons[i]
                    if b then
                        CleanButtonBackgrounds(b)
                        if b.extra then
                            b.extra:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
                        end
                        UpdateButtonWishlistBadge(b)
                    end
                end

                Prettier:ReflowItemButtons()

                -- Also refresh badges on next frame after AtlasLoot finishes async button population
                if C_Timer and C_Timer.After then
                    C_Timer.After(0.05, function()
                        if Prettier.ReflowItemButtons then
                            Prettier:ReflowItemButtons()
                        end
                        if Prettier.RefreshItemButtonIndicators then
                            Prettier:RefreshItemButtonIndicators()
                        end
                        if Prettier.QuestFrame and Prettier.QuestFrame.OnContentRefresh then
                            Prettier.QuestFrame:OnContentRefresh()
                        end
                    end)
                end
            end
            if self.frame and self.frame.HeaderLines then
                for i = 1, #self.frame.HeaderLines do
                    self.frame.HeaderLines[i]:SetAlpha(0)
                    self.frame.HeaderLines[i]:Hide()
                end
            end
        end)
    end

    Prettier:RefreshItemButtonIndicators()
end
