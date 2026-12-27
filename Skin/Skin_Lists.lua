-- Atlasloot Classic Forever Prettier - Lists Skin (Boss, Difficulty, Extra)
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local function SkinSelectButton(btn)
    if not btn then return end
    if not btn.__isSkinnedByPrettier then
        btn.__isSkinnedByPrettier = true

        -- Hover Highlight
        local hl = btn:CreateTexture(nil, "HIGHLIGHT")
        hl:SetAllPoints(btn)
        btn:SetHighlightTexture(hl)
        btn.__prettierHl = hl

        -- Checked Texture
        local chk = btn:CreateTexture(nil, "OVERLAY", nil, 1)
        chk:SetPoint("TOPLEFT", btn, "TOPLEFT", 0, 0)
        chk:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", 0, 0)
        btn:SetCheckedTexture(chk)
        btn.__prettierChk = chk

        -- Active indicator line on the left
        local leftLine = btn:CreateTexture(nil, "OVERLAY", nil, 2)
        leftLine:SetPoint("TOPLEFT", btn, "TOPLEFT", 0, 0)
        leftLine:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 0, 0)
        leftLine:SetWidth(3)
        leftLine:Hide()
        btn.__prettierLeftLine = leftLine

        -- Left Padding for Labels (so active left bar never overlaps text)
        if btn.label then
            btn.label:ClearAllPoints()
            btn.label:SetPoint("TOPLEFT", btn, "TOPLEFT", 10, 0)
            btn.label:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -20, 0)
            btn.label:SetShadowOffset(1, -1)
            btn.label:SetShadowColor(0, 0, 0, 1.0)
        end

        hooksecurefunc(btn, "SetChecked", function(self, checked)
            if self.__prettierLeftLine then
                if checked and self:GetChecked() then
                    self.__prettierLeftLine:Show()
                else
                    self.__prettierLeftLine:Hide()
                end
            end
        end)

        btn:HookScript("OnHide", function(self)
            if self.__prettierLeftLine then
                self.__prettierLeftLine:Hide()
            end
        end)

        btn:HookScript("OnClick", function(self, mouseButton)
            local AtlasLoot = _G.AtlasLootJournal
            local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
            if IsAltKeyDown and IsAltKeyDown() and mainFrame and self.obj == mainFrame.boss and self.info and self.info.id then
                if self.obj.selected and self.info.id == self.obj.selected[2] then
                    self:SetChecked(true)
                else
                    self:SetChecked(false)
                end
                local delta = (mouseButton == "RightButton") and -1 or 1
                if Prettier.AdjustBossKillCount then
                    Prettier:AdjustBossKillCount(self.info.id, delta)
                end
                if self.GetScript and self:GetScript("OnEnter") then
                    self:GetScript("OnEnter")(self)
                end
                return
            end

            if self.obj and self.obj.buttons then
                local selId = self.obj.selected and self.obj.selected[2]
                for _, b in pairs(self.obj.buttons) do
                    local isSel = (selId ~= nil and b.info and b.info.id == selId)
                    b:SetChecked(isSel)
                    if b.__prettierLeftLine then
                        if isSel then b.__prettierLeftLine:Show() else b.__prettierLeftLine:Hide() end
                    end
                end
            end

            -- If user clicks a boss/extra row while in Quests mode, exit Quests mode and show Boss Loot
            if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                Prettier.QuestFrame:Hide()
                if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
                    AtlasLoot.GUI.ItemFrame:Show()
                end
            end
        end)

        btn:HookScript("OnEnter", function(self)
            local AtlasLoot = _G.AtlasLootJournal
            local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
            local selState = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
            if mainFrame and self.obj == mainFrame.boss and selState and selState[1] == "AtlasLootJournal_DungeonsAndRaids" and self.info and self.info.id then
                local kills = Prettier.GetBossKillCount and Prettier:GetBossKillCount(selState[2], self.info.id)
                local tt = self.obj and self.obj.ttSource
                if tt and kills ~= nil then
                    local L = Prettier.L or {}
                    tt:AddLine(" ")
                    tt:AddLine(string.format(L.BossKillsTooltipLine or "Erlegt: |cffffffff%d|r", kills), 1, 0.82, 0)
                    tt:AddLine(L.BossKillsTooltipHint or "|cffffd100Alt + Linksklick:|r +1   •   |cffffd100Alt + Rechtsklick:|r -1", 0.75, 0.75, 0.78)
                    tt:Show()
                end
            end
        end)
    end

    if btn.__prettierHl then
        btn.__prettierHl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.10)
    end
    if btn.__prettierChk then
        btn.__prettierChk:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.18)
    end
    if btn.__prettierLeftLine then
        btn.__prettierLeftLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if btn.label then
        btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
end

local function SkinSelectWidget(sel, point, relFrame, relPoint, x, y)
    if not sel or not sel.frame then return end

    local scrollFrame = sel.frame

    -- Symmetrical Repositioning (Left column = 22, matching Professions UI)
    if point and relFrame and relPoint then
        scrollFrame:ClearAllPoints()
        scrollFrame:SetPoint(point, relFrame, relPoint, x, y)
        if sel.SetWidth then
            sel:SetWidth(320)
        else
            scrollFrame:SetWidth(320)
        end
    end

    -- Apply active theme Inset Backdrop
    Utils.SetInsetBackdrop(scrollFrame, Colors.Surface, Colors.Border)

    if not sel.frame.__isSkinnedByPrettier then
        sel.frame.__isSkinnedByPrettier = true

        -- ScrollBar Styling
        if scrollFrame.scrollbar then
            Utils.SkinScrollBar(scrollFrame.scrollbar)
        end
    end

    -- Skin Buttons
    local buttonList = sel.buttons or sel.Buttons
    if buttonList then
        for _, btn in pairs(buttonList) do
            SkinSelectButton(btn)
        end
    end

    -- Hook scrollbar value change so newly scrolled buttons keep their skin & search badges
    if scrollFrame.scrollbar and not scrollFrame.scrollbar.__prettier_Scroll_Hooked then
        scrollFrame.scrollbar.__prettier_Scroll_Hooked = true
        scrollFrame.scrollbar:HookScript("OnValueChanged", function()
            local btns = sel.buttons or sel.Buttons
            if btns then
                for _, btn in pairs(btns) do
                    SkinSelectButton(btn)
                    if btn.label then
                        btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    end
                    if btn:GetChecked() then
                        if btn.__prettierLeftLine then btn.__prettierLeftLine:Show() end
                    else
                        if btn.__prettierLeftLine then btn.__prettierLeftLine:Hide() end
                    end
                end
            end
            if Prettier.ApplyBossSearchBadges then
                Prettier:ApplyBossSearchBadges()
            end
        end)
    end

    -- Hook dynamically added buttons or updates
    if sel.UpdateContent and not sel.__prettier_UpdateContent_Hooked then
        sel.__prettier_UpdateContent_Hooked = true
        hooksecurefunc(sel, "UpdateContent", function(self)
            local btns = self.buttons or self.Buttons
            if btns then
                for _, btn in pairs(btns) do
                    SkinSelectButton(btn)
                    if btn.label then
                        btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    end
                    if btn:GetChecked() then
                        if btn.__prettierLeftLine then btn.__prettierLeftLine:Show() end
                    else
                        if btn.__prettierLeftLine then btn.__prettierLeftLine:Hide() end
                    end
                end
            end
            if Prettier.ApplyBossSearchBadges then
                Prettier:ApplyBossSearchBadges()
            end
        end)
    end

    if sel.SetSelected and not sel.__prettier_SetSelected_Hooked then
        sel.__prettier_SetSelected_Hooked = true
        hooksecurefunc(sel, "SetSelected", function(self)
            local btns = self.buttons or self.Buttons
            if btns then
                local selId = self.selected and self.selected[2]
                for _, btn in pairs(btns) do
                    SkinSelectButton(btn)
                    local isSel = (selId ~= nil and btn.info and btn.info.id == selId)
                    if btn.__prettierLeftLine then
                        if isSel then btn.__prettierLeftLine:Show() else btn.__prettierLeftLine:Hide() end
                    end
                end
            end
            if Prettier.ApplyBossSearchBadges then
                Prettier:ApplyBossSearchBadges()
            end
        end)
    end

    if sel.Update and not sel.__prettier_Update_Hooked then
        sel.__prettier_Update_Hooked = true
        hooksecurefunc(sel, "Update", function(self)
            if self.frame and self.frame.scrollbar then
                Utils.SkinScrollBar(self.frame.scrollbar)
            end
            local btns = self.buttons or self.Buttons
            if btns then
                for _, btn in pairs(btns) do
                    SkinSelectButton(btn)
                    if btn.label then
                        -- Enforce warm Blizzard gold
                        btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    end
                    if btn:GetChecked() then
                        if btn.__prettierLeftLine then btn.__prettierLeftLine:Show() end
                    else
                        if btn.__prettierLeftLine then btn.__prettierLeftLine:Hide() end
                    end
                end
            end
            if Prettier.ApplyBossSearchBadges then
                Prettier:ApplyBossSearchBadges()
            end
        end)
    end
end

function Prettier:SkinLists()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    local mainFrame = AtlasLoot.GUI.frame or _G["AtlasLootJournal_GUI-Frame"]
    if not mainFrame then return end

    -- 1. Difficulty Frame (Top Right: -22, -82) - Sits at the exact same height as contentFrame on the left
    if mainFrame.difficulty then
        SkinSelectWidget(mainFrame.difficulty, "TOPRIGHT", mainFrame, "TOPRIGHT", -22, -82)
    end

    -- 2. Search & Filter Bar (Between Difficulty and Middle Controls Bar)
    if not mainFrame.__rightSearchRow then
        local searchRow = CreateFrame("Frame", "AtlasLootJournal_Prettier_RightSearchRow", mainFrame)
        mainFrame.__rightSearchRow = searchRow
    end
    local searchRow = mainFrame.__rightSearchRow
    if mainFrame.difficulty and mainFrame.difficulty.frame then
        searchRow:ClearAllPoints()
        searchRow:SetPoint("TOPLEFT", mainFrame.difficulty.frame, "BOTTOMLEFT", 0, -10)
        searchRow:SetPoint("TOPRIGHT", mainFrame.difficulty.frame, "BOTTOMRIGHT", 0, -10)
        searchRow:SetHeight(24)
        searchRow:Show()
    end

    -- 3. Middle Controls Bar (Between Search Row and Bosses: holds [Items][Models][Karte][Quests] Tabs)
    if not mainFrame.__rightMiddleBar then
        local bar = CreateFrame("Frame", "AtlasLootJournal_Prettier_RightMiddleBar", mainFrame)
        mainFrame.__rightMiddleBar = bar
    end
    local bar = mainFrame.__rightMiddleBar
    if searchRow then
        bar:ClearAllPoints()
        bar:SetPoint("TOPLEFT", searchRow, "BOTTOMLEFT", 0, -8)
        bar:SetPoint("TOPRIGHT", searchRow, "BOTTOMRIGHT", 0, -8)
        bar:SetHeight(24)
        bar:Show()
    elseif mainFrame.difficulty and mainFrame.difficulty.frame then
        bar:ClearAllPoints()
        bar:SetPoint("TOPLEFT", mainFrame.difficulty.frame, "BOTTOMLEFT", 0, -10)
        bar:SetPoint("TOPRIGHT", mainFrame.difficulty.frame, "BOTTOMRIGHT", 0, -10)
        bar:SetHeight(24)
        bar:Show()
    end

    -- 4. Boss Frame (Below Middle Controls Bar: 16 entries = 280px height)
    if mainFrame.boss then
        if not mainFrame.boss.__prettier_NumEntrys_Hooked then
            mainFrame.boss.__prettier_NumEntrys_Hooked = true
            local orig_SetNumEntrys = mainFrame.boss.SetNumEntrys
            mainFrame.boss.SetNumEntrys = function(self, num)
                -- 16 entries: perfectly aligns extra/Trash frame with contentFrame bottom
                local target = (num and num > 16) and 16 or (num or 16)
                return orig_SetNumEntrys(self, target)
            end
        end
        mainFrame.boss:SetNumEntrys(16)
    end

    if mainFrame.boss and mainFrame.__rightMiddleBar then
        SkinSelectWidget(mainFrame.boss, "TOPLEFT", mainFrame.__rightMiddleBar, "BOTTOMLEFT", 0, -9)
    elseif mainFrame.boss and mainFrame.difficulty and mainFrame.difficulty.frame then
        SkinSelectWidget(mainFrame.boss, "TOPLEFT", mainFrame.difficulty.frame, "BOTTOMLEFT", 0, -14)
    end

    -- 5. Extra Frame (Below Boss: Gap = 10, bottom aligns exactly flush at Y = -582 with contentFrame)
    if mainFrame.extra and mainFrame.boss and mainFrame.boss.frame then
        SkinSelectWidget(mainFrame.extra, "TOPLEFT", mainFrame.boss.frame, "BOTTOMLEFT", 0, -10)
    end

    if Prettier.ApplyBossSearchBadges then
        Prettier:ApplyBossSearchBadges()
    end
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility()
    end
end
