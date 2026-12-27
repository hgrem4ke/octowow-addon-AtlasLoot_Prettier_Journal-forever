-- Atlasloot Classic Forever Prettier - Controls & Navigation Skin (Options-Style Stepper & Native SearchBox)
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

-- =========================================================================
-- Universal Cross-Module Navigation History ("Zurück" / Back Button)
-- =========================================================================
Prettier.navHistory = Prettier.navHistory or {}

local NAV_BACK_LOCALES = {
    deDE = { btn = "Zurück",   ttTitle = "Zurück zu: %s",       ttHint = "|cffffd100Linksklick:|r Zurück zur vorherigen Ansicht" },
    enUS = { btn = "Back",     ttTitle = "Back to: %s",         ttHint = "|cffffd100Left-Click:|r Return to previous view" },
    frFR = { btn = "Retour",   ttTitle = "Retour vers : %s",    ttHint = "|cffffd100Clic gauche :|r Revenir à la vue précédente" },
    esES = { btn = "Atrás",    ttTitle = "Volver a: %s",        ttHint = "|cffffd100Clic izquierdo:|r Volver a la vista anterior" },
    esMX = { btn = "Atrás",    ttTitle = "Volver a: %s",        ttHint = "|cffffd100Clic izquierdo:|r Volver a la vista anterior" },
    ruRU = { btn = "Назад",    ttTitle = "Назад к: %s",         ttHint = "|cffffd100ЛКМ:|r Вернуться к предыдущему окну" },
    ptBR = { btn = "Voltar",   ttTitle = "Voltar para: %s",     ttHint = "|cffffd100Clique esquerdo:|r Voltar à visão anterior" },
    itIT = { btn = "Indietro", ttTitle = "Torna a: %s",         ttHint = "|cffffd100Clic sinistro:|r Torna alla schermata precedente" },
    koKR = { btn = "뒤로",     ttTitle = "돌아가기: %s",        ttHint = "|cffffd100좌클릭:|r 이전 화면으로 돌아가기" },
    zhCN = { btn = "返回",     ttTitle = "返回至: %s",          ttHint = "|cffffd100左键点击:|r 返回上一视图" },
    zhTW = { btn = "返回",     ttTitle = "返回至: %s",          ttHint = "|cffffd100左鍵點擊:|r 返回上一視圖" },
}

local function GetNavBackLocale()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    if loc == "enGB" then loc = "enUS" end
    return NAV_BACK_LOCALES[loc] or NAV_BACK_LOCALES.enUS
end

function Prettier:UpdateNavBackButton()
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if not contentFrame then return end

    local backBtn = contentFrame.__prettierBackBtn
    local hasHistory = self.navHistory and #self.navHistory > 0

    if backBtn then
        local lbl = backBtn.label or backBtn.Label
        if lbl then
            lbl:SetText(GetNavBackLocale().btn)
            local lblW = lbl:GetStringWidth() or 42
            backBtn:SetWidth(math.max(64, lblW + 20))
        end
        if hasHistory then
            backBtn:Show()
        else
            backBtn:Hide()
        end
    end

    if contentFrame.title then
        contentFrame.title:ClearAllPoints()
        if hasHistory and backBtn and backBtn:IsShown() then
            backBtn:ClearAllPoints()
            backBtn:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 10, -10)
            local leftOffset = 10 + (backBtn:GetWidth() or 64) + 10
            contentFrame.title:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", leftOffset, -9)
            contentFrame.title:SetPoint("BOTTOMRIGHT", contentFrame, "TOPRIGHT", -12, -33)
        else
            contentFrame.title:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 12, -9)
            contentFrame.title:SetPoint("BOTTOMRIGHT", contentFrame, "TOPRIGHT", -12, -33)
        end
    end
end

function Prettier:PushNavHistory(state)
    if not state or not state.module then return end
    self.navHistory = self.navHistory or {}
    self.navHistory[#self.navHistory + 1] = state
    self:UpdateNavBackButton()
end

function Prettier:ClearNavHistory()
    if self.navHistory and #self.navHistory > 0 then
        wipe(self.navHistory)
    end
    self:UpdateNavBackButton()
end

function Prettier:NavigateBack()
    local AtlasLoot = _G.AtlasLootJournal
    if AtlasLoot and AtlasLoot.Button and AtlasLoot.Button.ExtraItemFrame_ClearFrame then
        AtlasLoot.Button:ExtraItemFrame_ClearFrame()
    end
    if not self.navHistory or #self.navHistory == 0 then
        self:UpdateNavBackButton()
        return
    end

    local state = table.remove(self.navHistory)
    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)

    if state.module == "HomePage" and self.HomePage then
        self.HomePage:Show()
    elseif state.module == "LevelZones" and self.LevelZones then
        if state.selectedEntry then
            self.LevelZones.selectedEntry = state.selectedEntry
        end
        self.LevelZones:Show(state.category or "zones")
        if state.searchText ~= nil and self.LevelZones.leftMainPanel and self.LevelZones.leftMainPanel.searchBox then
            self.LevelZones.leftMainPanel.searchBox:SetText(state.searchText)
        end
    elseif state.module == "QuestBrowser" and self.QuestBrowser then
        if state.selectedInstance then
            self.QuestBrowser.selectedInstance = state.selectedInstance
        end
        if state.selectedQuest then
            self.QuestBrowser.selectedQuest = state.selectedQuest
        end
        self.QuestBrowser:Show(state.category or "all")
        if state.searchText ~= nil and self.QuestBrowser.leftMainPanel and self.QuestBrowser.leftMainPanel.searchBox then
            self.QuestBrowser.leftMainPanel.searchBox:SetText(state.searchText)
        end
    elseif state.module == "Resources" and self.Resources then
        if state.category then
            self.Resources.selectedCategory = state.category
        end
        self.Resources.selectedResource = state.selectedResource
        self.Resources.selectedZone = state.selectedZone
        self.Resources:Show(state.category)
        if state.selectedResource then
            self.Resources:RenderSelectedResourceDetails(state.selectedResource, state.selectedZone)
        end
    elseif state.module == "Trainers" and self.Trainers then
        if state.faction then
            self.Trainers.activeFaction = state.faction
        end
        self.Trainers:Show(state.category or "gathering")
        if state.searchText ~= nil and self.Trainers.searchBox then
            self.Trainers.searchBox:SetText(state.searchText)
        end
        if state.selectedTrainer and state.selectedGroup then
            self.Trainers:SelectTrainer(state.selectedTrainer, state.selectedGroup)
        end
    elseif state.module == "Vendors" and self.Vendors then
        if state.faction then
            self.Vendors.activeFaction = state.faction
        end
        self.Vendors:Show(state.category or "all")
        if state.reagentSearchText ~= nil and self.Vendors.reagentSearchBox then
            self.Vendors.reagentSearchBox:SetText(state.reagentSearchText)
        end
        if state.locationSearchText ~= nil and self.Vendors.locationSearchBox then
            self.Vendors.locationSearchBox:SetText(state.locationSearchText)
        end
        if state.selectedItem then
            self.Vendors:SelectVendorEntry(state.selectedItem, state.selectedVendor)
        end
    elseif state.module == "GearSearch" and self.GearSearch then
        if state.levelMode then self.GearSearch.levelMode = state.levelMode end
        if state.usableOnly ~= nil then self.GearSearch.usableOnly = state.usableOnly end
        if state.selectedSubtype then self.GearSearch.selectedSubtype = state.selectedSubtype end
        if state.selectedQualities then
            local qCopy = {}
            for k, v in pairs(state.selectedQualities) do
                if v then qCopy[k] = true end
            end
            self.GearSearch.selectedQualities = qCopy
        end
        if state.selectedSources then
            local sCopy = {}
            for k, v in pairs(state.selectedSources) do
                if v then sCopy[k] = true end
            end
            self.GearSearch.selectedSources = sCopy
        end
        if state.sortMode then self.GearSearch.sortMode = state.sortMode end
        self.GearSearch:Show(state.selectedSlot or "ALL")
        if state.searchText ~= nil and self.GearSearch.searchBox then
            self.GearSearch.searchBox:SetText(state.searchText)
        end
    elseif state.module == "Journal" then
        local AtlasLoot = _G.AtlasLootJournal
        local GUI = AtlasLoot and AtlasLoot.GUI
        local frame = GUI and GUI.frame
        local dbSel = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
        if frame and dbSel and state.selectedModule then
            local function RestoreJournalState()
                dbSel[1] = state.selectedModule
                if state.selectedSubCat then
                    dbSel[2] = state.selectedSubCat
                end
                if frame.subCatSelect and state.selectedSubCat then
                    frame.subCatSelect:SetSelected(state.selectedSubCat)
                end
                if state.selectedBoss then
                    if state.isExtra and frame.extra then
                        frame.extra:SetSelected(state.selectedBoss)
                    elseif frame.boss then
                        frame.boss:SetSelected(state.selectedBoss)
                    else
                        dbSel[3] = state.selectedBoss
                    end
                end
                if frame.difficulty and state.selectedDiff and frame.difficulty.SetSelected then
                    pcall(frame.difficulty.SetSelected, frame.difficulty, state.selectedDiff)
                end
                if GUI.ItemFrame and GUI.ItemFrame.Refresh then
                    GUI.ItemFrame:Refresh(true)
                end
                self:UpdateNavBackButton()
            end

            if dbSel[1] ~= state.selectedModule then
                dbSel[1] = state.selectedModule
                if state.selectedSubCat then
                    dbSel[2] = state.selectedSubCat
                end
                if frame.moduleSelect then
                    frame.moduleSelect:SetSelected(state.selectedModule)
                end
                if C_Timer and C_Timer.After then
                    C_Timer.After(0.05, RestoreJournalState)
                else
                    RestoreJournalState()
                end
            else
                RestoreJournalState()
            end
        end
    end

    self:UpdateNavBackButton()
end

local function RestoreSpellbookPageArrow(btn, isNext)
    if not btn then return end
    if btn.SetBackdrop then btn:SetBackdrop(nil) end
    if btn.__prettierBg then btn.__prettierBg:Hide() end
    if btn.__prettierBorders then
        for _, l in pairs(btn.__prettierBorders) do l:Hide() end
    end
    if btn.__prettierTxt then
        btn.__prettierTxt:SetText("")
        btn.__prettierTxt:Hide()
    end
    if btn.icon then
        btn.icon:SetTexture(nil)
        btn.icon:Hide()
    end

    local prefix = isNext and "NextPage" or "PrevPage"
    btn:SetNormalTexture("Interface\\Buttons\\UI-SpellbookIcon-"..prefix.."-Up")
    btn:SetPushedTexture("Interface\\Buttons\\UI-SpellbookIcon-"..prefix.."-Down")
    btn:SetDisabledTexture("Interface\\Buttons\\UI-SpellbookIcon-"..prefix.."-Disabled")
    btn:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
end

local function KillAtlasLootTexture(tex)
    if not tex then return end
    tex:SetTexture(nil)
    tex:SetColorTexture(0, 0, 0, 0)
    tex:SetAlpha(0)
    tex:Hide()
    if not tex.__prettierHooked then
        tex.__prettierHooked = true
        hooksecurefunc(tex, "Show", function(self)
            self:SetAlpha(0)
            self:Hide()
        end)
        hooksecurefunc(tex, "SetAlpha", function(self, a)
            if a and a > 0 then
                self:SetAlpha(0)
            end
        end)
        hooksecurefunc(tex, "SetColorTexture", function(self)
            if self:GetAlpha() > 0 then
                self:SetAlpha(0)
            end
        end)
        hooksecurefunc(tex, "SetTexture", function(self)
            if self:GetAlpha() > 0 then
                self:SetAlpha(0)
            end
        end)
    end
end

function Prettier:UpdateViewStepperDisplay()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local frame = AtlasLoot.GUI.frame

    if Prettier.MapFrame and Prettier.MapFrame.UpdateHeaderMapButton then
        Prettier.MapFrame:UpdateHeaderMapButton()
    end
    if Prettier.QuestFrame and Prettier.QuestFrame.OnContentRefresh then
        Prettier.QuestFrame:OnContentRefresh()
    end

    local tabBar = frame.__viewTabBar
    if not tabBar or not tabBar.tabs then return end

    local contentFrame = frame.contentFrame
    if not contentFrame then return end

    local isQuestShown = Prettier.QuestFrame and Prettier.QuestFrame:IsShown()
    local isMapShown = Prettier.MapFrame and Prettier.MapFrame:IsShown()
    local isModelShown = AtlasLoot.GUI.ModelFrame and AtlasLoot.GUI.ModelFrame.frame and AtlasLoot.GUI.ModelFrame.frame:IsShown()

    local hasModel = (contentFrame.modelButton and contentFrame.modelButton:IsShown())
        or (AtlasLoot.GUI.ModelFrame and (AtlasLoot.GUI.ModelFrame.DisplayIDs or AtlasLoot.GUI.ModelFrame.EncounterJournalID))
    local hasMap = Prettier.MapFrame and Prettier.MapFrame:HasMapForCurrentInstance()
    local hasQuests = Prettier.QuestData and Prettier.QuestData:HasQuestsForCurrentInstance()

    local activeMode = "items"
    if isQuestShown then
        activeMode = "quests"
    elseif isMapShown then
        activeMode = "map"
    elseif isModelShown then
        activeMode = "model"
    end

    local L = Prettier.L or {}
    local tabLabels = {
        items  = L.Items or "Items",
        model  = L.Model or "Models",
        map    = "|TInterface\\Icons\\INV_Misc_Map02:12:12:0:0:64:64:5:59:5:59|t " .. (L.Map or "Karte"),
        quests = "|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0:64:64:5:59:5:59|t " .. (L.Quests or "Quests"),
    }

    local tabEnabled = {
        items  = true,
        model  = hasModel and true or false,
        map    = hasMap and true or false,
        quests = hasQuests and true or false,
    }

    for modeKey, btn in pairs(tabBar.tabs) do
        if btn.label and tabLabels[modeKey] then
            btn.label:SetText(tabLabels[modeKey])
        end

        local enabled = tabEnabled[modeKey]
        local isActive = (activeMode == modeKey)
        btn.isActiveTab = isActive

        if enabled then
            btn:Enable()
            btn:SetAlpha(1.0)
            if isActive then
                Utils.SetBackdrop(btn, Media.Backdrops.Inset, Colors.ElementActive, Colors.AccentGold)
                if btn.label then
                    btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                end
            else
                Utils.SetBackdrop(btn, Media.Backdrops.Inset, Colors.Element, Colors.Border)
                if btn.label then
                    btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                end
            end
        else
            btn:Disable()
            btn:SetAlpha(0.40)
            Utils.SetBackdrop(
                btn,
                Media.Backdrops.Inset,
                { Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.45 },
                { Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.40 }
            )
            if btn.label then
                btn.label:SetTextColor(0.50, 0.50, 0.50, 1.0)
            end
        end
    end

    self:SyncRightSidebarVisibility()
end

function Prettier:SyncRightSidebarVisibility(forceHidden)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end

    local isCustomModuleShown = forceHidden
    if isCustomModuleShown == nil then
        isCustomModuleShown = (Prettier.LevelZones and Prettier.LevelZones:IsShown())
            or (Prettier.Resources and Prettier.Resources:IsShown())
            or (Prettier.Trainers and Prettier.Trainers:IsShown())
            or (Prettier.Vendors and Prettier.Vendors:IsShown())
            or (Prettier.GearSearch and Prettier.GearSearch:IsShown())
            or (Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown())
            or (Prettier.HomePage and Prettier.HomePage:IsShown())
            or false
    end

    if isCustomModuleShown and AtlasLoot.Button and AtlasLoot.Button.ExtraItemFrame_ClearFrame then
        AtlasLoot.Button:ExtraItemFrame_ClearFrame()
    end

    local alphaWidgets = {
        mainFrame.difficulty and mainFrame.difficulty.frame,
        mainFrame.boss and mainFrame.boss.frame,
        mainFrame.extra and mainFrame.extra.frame,
        mainFrame.__rightSearchRow,
        mainFrame.__rightSearchBar,
        mainFrame.__rightMiddleBar,
        mainFrame.__viewTabBar,
        mainFrame.contentFrame and mainFrame.contentFrame.searchBox,
        mainFrame.contentFrame and mainFrame.contentFrame.clasFilterButton,
    }
    for _, w in ipairs(alphaWidgets) do
        if w then
            w:SetAlpha(isCustomModuleShown and 0 or 1)
        end
    end

    local hideableBars = {
        mainFrame.__rightSearchRow,
        mainFrame.__rightMiddleBar,
        mainFrame.__viewTabBar,
        mainFrame.contentFrame and mainFrame.contentFrame.searchBox,
        mainFrame.contentFrame and mainFrame.contentFrame.clasFilterButton,
    }
    for _, bar in ipairs(hideableBars) do
        if bar then
            if isCustomModuleShown then
                bar:Hide()
            else
                bar:Show()
            end
        end
    end
end

local function SetupViewModeStepper(frame)
    local bar = frame.__rightMiddleBar
    if not bar then return end

    -- Hide legacy arrow stepper if it existed
    if frame.__viewStepper then
        frame.__viewStepper:Hide()
    end

    if not frame.__viewTabBar then
        local tabBar = CreateFrame("Frame", "AtlasLootJournal_Prettier_ViewTabBar", bar)
        tabBar:SetAllPoints(bar)
        tabBar.tabs = {}
        frame.__viewTabBar = tabBar

        local L = Prettier.L or {}
        local modeOrder = {
            { key = "items",  text = L.Items  or "Items" },
            { key = "model",  text = L.Model  or "Models" },
            { key = "map",    text = "|TInterface\\Icons\\INV_Misc_Map02:12:12:0:0:64:64:5:59:5:59|t " .. (L.Map or "Karte") },
            { key = "quests", text = "|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t " .. (L.Quests or "Quests") },
        }

        local btnWidth = 77
        local btnGap = 4

        local function ActivateViewMode(targetMode)
            local contentFrame = frame.contentFrame
            if not contentFrame then return end
            local AtlasLoot = _G.AtlasLootJournal
            if not AtlasLoot or not AtlasLoot.GUI then return end

            if targetMode == "quests" then
                if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
                    Prettier.MapFrame:Hide()
                end
                if Prettier.QuestFrame then
                    Prettier.QuestFrame:Show()
                end
            elseif targetMode == "map" then
                if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                    Prettier.QuestFrame:Hide()
                end
                if Prettier.MapFrame then
                    Prettier.MapFrame:Show()
                end
            elseif targetMode == "model" then
                if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                    Prettier.QuestFrame:Hide()
                end
                if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
                    Prettier.MapFrame:Hide()
                end
                if contentFrame.modelButton and contentFrame.modelButton:GetScript("OnClick") then
                    contentFrame.modelButton:GetScript("OnClick")(contentFrame.modelButton)
                elseif AtlasLoot.GUI.ModelFrame then
                    AtlasLoot.GUI.ModelFrame:Show()
                end
            else
                -- "items"
                if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                    Prettier.QuestFrame:Hide()
                end
                if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
                    Prettier.MapFrame:Hide()
                end
                if contentFrame.itemsButton and contentFrame.itemsButton:GetScript("OnClick") then
                    contentFrame.itemsButton:GetScript("OnClick")(contentFrame.itemsButton)
                elseif AtlasLoot.GUI.ItemFrame then
                    AtlasLoot.GUI.ItemFrame:Show(true)
                end
            end

            Prettier:UpdateViewStepperDisplay()
        end

        for i, def in ipairs(modeOrder) do
            local btn = CreateFrame("Button", nil, tabBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            btn:SetSize(btnWidth, 24)
            btn:SetPoint("LEFT", tabBar, "LEFT", (i - 1) * (btnWidth + btnGap), 0)
            btn.modeKey = def.key
            Utils.SetBackdrop(btn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

            local curHl = btn:GetHighlightTexture()
            if curHl then curHl:SetTexture(nil); curHl:SetAlpha(0) end

            local label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            label:SetPoint("CENTER", 0, 0)
            if label.SetWordWrap then label:SetWordWrap(false) end
            label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            label:SetShadowOffset(1, -1)
            label:SetShadowColor(0, 0, 0, 1.0)
            label:SetText(def.text)
            btn.label = label

            btn:SetScript("OnEnter", function(self)
                if self:IsEnabled() and not self.isActiveTab then
                    Utils.SetBackgroundColor(self, Colors.ElementHover)
                    Utils.SetBorderColor(self, Colors.BorderLight)
                    if self.label then self.label:SetTextColor(1, 1, 0.85, 1) end
                end
            end)
            btn:SetScript("OnLeave", function(self)
                if self:IsEnabled() and not self.isActiveTab then
                    Utils.SetBackgroundColor(self, Colors.Element)
                    Utils.SetBorderColor(self, Colors.Border)
                    if self.label then
                        self.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    end
                end
            end)
            btn:SetScript("OnClick", function(self)
                if not self:IsEnabled() then return end
                ActivateViewMode(self.modeKey)
            end)

            tabBar.tabs[def.key] = btn
        end
    else
        local tabBar = frame.__viewTabBar
        tabBar:SetParent(bar)
        tabBar:ClearAllPoints()
        tabBar:SetAllPoints(bar)
        tabBar:Show()
    end

    Prettier:UpdateViewStepperDisplay()
end

local function SkinClassSelectionFrame(sf, cf)
    if not sf or not cf then return end

    -- 1. Open downwards cleanly below the class filter button
    sf:ClearAllPoints()
    sf:SetPoint("TOPLEFT", cf, "BOTTOMLEFT", 0, -4)
    sf:SetFrameStrata("TOOLTIP")
    sf:SetFrameLevel(cf:GetFrameLevel() + 50)

    -- 2. Modern Inset Backdrop
    if not sf.SetBackdrop and _G.BackdropTemplateMixin then
        Mixin(sf, _G.BackdropTemplateMixin)
        if sf.OnBackdropLoaded then sf:OnBackdropLoaded() end
    end
    if sf.SetBackdrop then
        if not sf.__prettierBackdropSet then
            sf.__prettierBackdropSet = true
            sf:SetBackdrop(Media.Backdrops.Inset)
        end
        sf:SetBackdropColor(unpack(Colors.Surface))
        sf:SetBackdropBorderColor(unpack(Colors.Border))
    end

    -- 3. Enhance class buttons: vibrant colors, crisp icons, 100% full opacity (no dimming)
    if sf.buttons then
        for i = 1, #sf.buttons do
            local b = sf.buttons[i]
            if b then
                b:SetAlpha(1.0)
                if not b.__prettierAlphaHooked then
                    b.__prettierAlphaHooked = true
                    hooksecurefunc(b, "SetAlpha", function(s, a)
                        if a and a < 1.0 then
                            s:SetAlpha(1.0)
                        end
                    end)
                end

                local className = b.className
                local classColor = (C_ClassColor and C_ClassColor.GetClassColor and C_ClassColor.GetClassColor(className)) or (RAID_CLASS_COLORS and RAID_CLASS_COLORS[className]) or { r = 1, g = 1, b = 1 }

                if not b.SetBackdrop and _G.BackdropTemplateMixin then
                    Mixin(b, _G.BackdropTemplateMixin)
                    if b.OnBackdropLoaded then b:OnBackdropLoaded() end
                end
                if b.SetBackdrop then
                    if not b.__prettierBackdropSet then
                        b.__prettierBackdropSet = true
                        b:SetBackdrop(Media.Backdrops.Row)
                    end

                    local isSelected = (cf.selectedClassName == className)
                    if isSelected then
                        b:SetBackdropColor(classColor.r * 0.35, classColor.g * 0.35, classColor.b * 0.35, 1.0)
                        b:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    else
                        b:SetBackdropColor(classColor.r * 0.15, classColor.g * 0.15, classColor.b * 0.15, 0.95)
                        b:SetBackdropBorderColor(unpack(Colors.Border))
                    end
                end

                if b.icon then
                    Utils.CropIcon(b.icon)
                    b.icon:ClearAllPoints()
                    b.icon:SetPoint("LEFT", b, "LEFT", 2, 0)
                end

                if b.text then
                    b.text:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE")
                    b.text:SetTextColor(classColor.r, classColor.g, classColor.b, 1.0)
                    b.text:SetShadowOffset(1, -1)
                    b.text:SetShadowColor(0, 0, 0, 1.0)
                    b.text:ClearAllPoints()
                    b.text:SetPoint("LEFT", b.icon, "RIGHT", 4, 0)
                end

                b:SetHighlightTexture(Media.BLANK)
                local hl = b:GetHighlightTexture()
                if hl then
                    hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.15)
                end
            end
        end
    end
end

local ZERO_BG_COLOR = { r = 0, g = 0, b = 0, a = 0 }

function Prettier:SkinControls()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end

    -- Neutralize AtlasLoot's background renderer so it cannot paint pitch-black boxes
    if AtlasLoot.GUI.RefreshContentBackGround and not AtlasLoot.GUI.__prettierBgNeutralized then
        AtlasLoot.GUI.__prettierBgNeutralized = true
        AtlasLoot.GUI.RefreshContentBackGround = function() end
    end

    -- Zero out DB colors that AtlasLoot uses to paint black backgrounds
    if AtlasLoot.db and AtlasLoot.db.GUI then
        if AtlasLoot.db.GUI.content then
            AtlasLoot.db.GUI.content.bgColor = ZERO_BG_COLOR
            AtlasLoot.db.GUI.content.showBgImage = false
        end
        if AtlasLoot.db.GUI.contentTopBar then
            AtlasLoot.db.GUI.contentTopBar.bgColor = ZERO_BG_COLOR
        end
        if AtlasLoot.db.GUI.contentBottomBar then
            AtlasLoot.db.GUI.contentBottomBar.bgColor = ZERO_BG_COLOR
        end
    end

    local frame = AtlasLoot.GUI.frame
    local contentFrame = frame.contentFrame
    if not contentFrame then return end

    -- 1. Symmetrical Margins & Spacing (Left=22, Top=-82, Width=540, Height=500)
    contentFrame:ClearAllPoints()
    contentFrame:SetPoint("TOPLEFT", frame, "TOPLEFT", 22, -82)
    contentFrame:SetWidth(540)
    contentFrame:SetHeight(500)

    -- 2. Apply active theme Inset Backdrop to contentFrame
    Utils.SetBackdrop(contentFrame, Media.Backdrops.Inset, Colors.Surface, Colors.Border)

    -- 3. Permanently suppress internal AtlasLoot background textures (no black box, no blue bar)
    KillAtlasLootTexture(contentFrame.topBG)
    KillAtlasLootTexture(contentFrame.downBG)
    KillAtlasLootTexture(contentFrame.itemBG)
    if contentFrame.map then
        KillAtlasLootTexture(contentFrame.map)
        if contentFrame.map.overlay then
            KillAtlasLootTexture(contentFrame.map.overlay)
        end
    end

    if contentFrame.downBG then
        contentFrame.downBG:ClearAllPoints()
        contentFrame.downBG:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        contentFrame.downBG:SetSize(0, 0)
    end
    if contentFrame.topBG then
        contentFrame.topBG:ClearAllPoints()
        contentFrame.topBG:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        contentFrame.topBG:SetSize(0, 0)
    end
    if contentFrame.itemBG then
        contentFrame.itemBG:SetSize(0, 0)
    end

    -- Re-anchor ItemFrame.frame to contentFrame directly rather than itemBG
    local itemFrame = AtlasLoot.GUI.ItemFrame
    if itemFrame and itemFrame.frame then
        itemFrame.frame:ClearAllPoints()
        itemFrame.frame:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 0, -30)
        itemFrame.frame:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", 0, 0)
    end

    -- Remove any old 1px flat border lines so only the authentic rounded corners show
    if contentFrame.__prettierBorders then
        for _, line in pairs(contentFrame.__prettierBorders) do
            line:Hide()
        end
    end

    -- 4. Back Button ("Zurück") & Title Typography (Warm Blizzard Gold: 1.0, 0.85, 0.15)
    if not contentFrame.__prettierBackBtn then
        local navLoc = GetNavBackLocale()
        local backBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_NavBackBtn", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        backBtn:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 10, -10)
        backBtn:SetHeight(22)
        backBtn:SetFrameLevel(contentFrame:GetFrameLevel() + 30)
        backBtn:Hide()

        Utils.SetBackdrop(backBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)

        local bLabel = backBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        bLabel:SetPoint("CENTER", backBtn, "CENTER", 0, 0)
        bLabel:SetJustifyH("CENTER")
        bLabel:SetJustifyV("MIDDLE")
        bLabel:SetWordWrap(false)
        bLabel:SetText(navLoc.btn or "Back")
        bLabel:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        bLabel:SetShadowOffset(1, -1)
        bLabel:SetShadowColor(0, 0, 0, 1.0)
        backBtn.label = bLabel

        local textW = math.max(36, bLabel:GetStringWidth() or 42)
        backBtn:SetWidth(math.max(64, textW + 20))

        backBtn:SetScript("OnEnter", function(selfBtn)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
            Utils.SetBorderColor(selfBtn, Colors.AccentGold)
            selfBtn.label:SetTextColor(1.0, 1.0, 1.0, 1.0)

            local topState = Prettier.navHistory and Prettier.navHistory[#Prettier.navHistory]
            if topState then
                local nl = GetNavBackLocale()
                GameTooltip:SetOwner(selfBtn, "ANCHOR_TOPLEFT")
                GameTooltip:ClearLines()
                local targetText = topState.label or topState.module or ""
                if topState.subLabel and topState.subLabel ~= "" then
                    targetText = targetText .. " (" .. topState.subLabel .. ")"
                end
                GameTooltip:AddLine(string.format(nl.ttTitle or "Back to: %s", targetText), Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3])
                GameTooltip:AddLine(nl.ttHint or "Left-Click: Return to previous view", 0.9, 0.9, 0.9, true)
                GameTooltip:Show()
            end
        end)
        backBtn:SetScript("OnLeave", function(selfBtn)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementActive)
            Utils.SetBorderColor(selfBtn, Colors.AccentGold)
            selfBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            GameTooltip:Hide()
        end)
        backBtn:SetScript("OnClick", function()
            Prettier:NavigateBack()
        end)

        contentFrame.__prettierBackBtn = backBtn
    else
        local backBtn = contentFrame.__prettierBackBtn
        Utils.SetBackdrop(backBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
        if backBtn.label then
            backBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end

    if contentFrame.title then
        contentFrame.title:SetJustifyH("LEFT")
        contentFrame.title:SetJustifyV("MIDDLE")
        if contentFrame.title.SetWordWrap then
            contentFrame.title:SetWordWrap(false)
        end
        contentFrame.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        contentFrame.title:SetShadowOffset(1, -1)
        contentFrame.title:SetShadowColor(0, 0, 0, 1.0)
        
        if not contentFrame.title.__prettierHooked then
            contentFrame.title.__prettierHooked = true
            hooksecurefunc(contentFrame.title, "SetText", function(self, text)
                if not self.__prettierUpdatingTitle then
                    local expectedTitle = nil
                    if Prettier.Trainers and Prettier.Trainers:IsShown() and Prettier.Trainers.GetHeaderTitle then
                        expectedTitle = Prettier.Trainers:GetHeaderTitle()
                    elseif Prettier.Resources and Prettier.Resources:IsShown() and Prettier.Resources.GetHeaderTitle then
                        expectedTitle = Prettier.Resources:GetHeaderTitle()
                    elseif Prettier.LevelZones and Prettier.LevelZones:IsShown() and Prettier.LevelZones.GetHeaderTitle then
                        expectedTitle = Prettier.LevelZones:GetHeaderTitle()
                    elseif Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown() and Prettier.QuestBrowser.GetHeaderTitle then
                        expectedTitle = Prettier.QuestBrowser:GetHeaderTitle()
                    end
                    if expectedTitle and text ~= expectedTitle then
                        self.__prettierUpdatingTitle = true
                        self:SetText(expectedTitle)
                        self.__prettierUpdatingTitle = false
                        return
                    end
                end
                self:SetJustifyH("LEFT")
                self:SetJustifyV("MIDDLE")
                self:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                Prettier:UpdateNavBackButton()
                Prettier:UpdateViewStepperDisplay()
            end)
        end
    end
    Prettier:UpdateNavBackButton()

    -- 5. Middle Controls Bar (in right column between "Normal" and Bosses)
    if not frame.__rightMiddleBar then
        local bar = CreateFrame("Frame", "AtlasLootJournal_Prettier_RightMiddleBar", frame)
        frame.__rightMiddleBar = bar
    end
    local bar = frame.__rightMiddleBar

    -- 5a. Options-style Stepper for switching between Items and Model
    SetupViewModeStepper(frame)

    -- Move old standalone buttons off-screen (Stepper handles their triggers)
    if contentFrame.itemsButton then
        contentFrame.itemsButton:ClearAllPoints()
        contentFrame.itemsButton:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        contentFrame.itemsButton:SetAlpha(0)
    end
    if contentFrame.modelButton then
        contentFrame.modelButton:ClearAllPoints()
        contentFrame.modelButton:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        contentFrame.modelButton:SetAlpha(0)
        if not contentFrame.modelButton.__prettier_StepperHooked then
            contentFrame.modelButton.__prettier_StepperHooked = true
            contentFrame.modelButton:HookScript("OnShow", function() Prettier:UpdateViewStepperDisplay() end)
            contentFrame.modelButton:HookScript("OnHide", function() Prettier:UpdateViewStepperDisplay() end)
        end
    end

    -- 5b. Hide Boss-Switch / Page Turn Arrows (◀ and ▶) as requested
    if contentFrame.nextPageButton then
        local nb = contentFrame.nextPageButton
        nb:ClearAllPoints()
        nb:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        nb:SetAlpha(0)
        nb:Hide()
        if not nb.__prettierHideHooked then
            nb.__prettierHideHooked = true
            hooksecurefunc(nb, "Show", function(self)
                self:SetAlpha(0)
                self:Hide()
            end)
        end
    end

    if contentFrame.prevPageButton then
        local pb = contentFrame.prevPageButton
        pb:ClearAllPoints()
        pb:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        pb:SetAlpha(0)
        pb:Hide()
        if not pb.__prettierHideHooked then
            pb.__prettierHideHooked = true
            hooksecurefunc(pb, "Show", function(self)
                self:SetAlpha(0)
                self:Hide()
            end)
        end
    end

    -- 6. Right Search & Filter Row (Above Arrows Bar)
    local searchRow = frame.__rightSearchRow
    local sb = contentFrame.searchBox
    local cf = contentFrame.clasFilterButton
    local cp = contentFrame.contentPhaseButton

    if searchRow then
        -- 6a. Class Filter Button (Left of search row, 5px padding, original Blizzard icon border)
        if cf then
            cf:SetParent(searchRow)
            cf:ClearAllPoints()
            cf:SetPoint("LEFT", searchRow, "LEFT", 5, 0)
            cf:SetSize(22, 22)

            -- Remove any custom 1px flat border lines
            if cf.__prettierBorders then
                for _, l in pairs(cf.__prettierBorders) do l:Hide() end
            end

            -- Authentic Blizzard Action/Icon Border (UI-Quickslot2)
            if not cf.__blizzBorder then
                local border = cf:CreateTexture(nil, "OVERLAY")
                border:SetTexture("Interface\\Buttons\\UI-Quickslot2")
                cf.__blizzBorder = border
            end
            cf.__blizzBorder:ClearAllPoints()
            cf.__blizzBorder:SetPoint("CENTER", cf, "CENTER", 0, 0)
            cf.__blizzBorder:SetSize(37, 37)
            cf.__blizzBorder:Show()

            if cf.texture then Utils.CropIcon(cf.texture) end

            -- Hook right-click class selection menu so it opens downwards with full clarity
            if not cf.__prettierRightClickHooked then
                cf.__prettierRightClickHooked = true
                cf:HookScript("OnClick", function(self, mouseButton)
                    if mouseButton ~= "LeftButton" and self.selectionFrame then
                        SkinClassSelectionFrame(self.selectionFrame, self)
                        if not self.selectionFrame.__prettierOnShowHooked then
                            self.selectionFrame.__prettierOnShowHooked = true
                            self.selectionFrame:HookScript("OnShow", function(sf)
                                SkinClassSelectionFrame(sf, self)
                            end)
                        end
                    end
                end)
            end

            if cf.selectionFrame then
                SkinClassSelectionFrame(cf.selectionFrame, cf)
            end

            cf:Show()
        end

        -- 6b. Hide Content Phase Button ("6") permanently so SearchBox spans the full right width
        if cp then
            if AtlasLoot and AtlasLoot.db and AtlasLoot.db.ContentPhase then
                AtlasLoot.db.ContentPhase.enableOnItems = false
            end
            cp:ClearAllPoints()
            cp:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
            cp:SetAlpha(0)
            cp:Hide()
            if not cp.__prettierHideHooked then
                cp.__prettierHideHooked = true
                hooksecurefunc(cp, "Show", function(self)
                    self:SetAlpha(0)
                    self:Hide()
                end)
            end
        end

        -- 6c. SearchBox (Blizzard style in "shop" theme, Flat Dark input box in "dark" theme) + Cross-Boss Search
        if sb then
            sb:SetParent(searchRow)
            local isDark = (Prettier:GetUITheme() == "dark")

            if isDark then
                if sb.Left then sb.Left:SetAlpha(0); sb.Left:Hide() end
                if sb.Right then sb.Right:SetAlpha(0); sb.Right:Hide() end
                if sb.Middle then sb.Middle:SetAlpha(0); sb.Middle:Hide() end
                if not sb.__prettierDarkBox then
                    local darkBox = CreateFrame("Frame", nil, sb, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    darkBox:SetPoint("TOPLEFT", sb, "TOPLEFT", -4, 0)
                    darkBox:SetPoint("BOTTOMRIGHT", sb, "BOTTOMRIGHT", 0, 0)
                    darkBox:SetFrameLevel(math.max(0, sb:GetFrameLevel() - 1))
                    sb.__prettierDarkBox = darkBox
                end
                Utils.SetBackdrop(sb.__prettierDarkBox, Media.Backdrops.Inset, Colors.Element, Colors.Border)
                sb.__prettierDarkBox:Show()
            else
                if sb.__prettierDarkBox then
                    sb.__prettierDarkBox:Hide()
                end
                if sb.Left then sb.Left:SetAlpha(1); sb.Left:Show() end
                if sb.Right then sb.Right:SetAlpha(1); sb.Right:Show() end
                if sb.Middle then sb.Middle:SetAlpha(1); sb.Middle:Show() end
            end

            if sb.searchIcon then sb.searchIcon:Show(); sb.searchIcon:SetAlpha(1) end
            if sb.clearButton then sb.clearButton:SetAlpha(1) end
            if sb.Instructions then
                sb.Instructions:SetTextColor(0.65, 0.65, 0.65, 1)
                local al = _G.AtlasLootJournal
                if al and al.Locales then
                    sb.Instructions:SetText(al.Locales["Search"] or "Search")
                end
            end

            sb:ClearAllPoints()
            if cf then
                sb:SetPoint("LEFT", cf, "RIGHT", 12, 0)
            else
                sb:SetPoint("LEFT", searchRow, "LEFT", 6, 0)
            end
            sb:SetPoint("RIGHT", searchRow, "RIGHT", -2, 0)
            sb:SetHeight(22)
            sb:Show()

            if not sb.__prettierSearchHooked then
                sb.__prettierSearchHooked = true
                sb:HookScript("OnEnter", function(self)
                    GameTooltip:SetOwner(self, "ANCHOR_TOP")
                    GameTooltip:SetText(Prettier.L.SearchTooltipHint, 1, 1, 1, 1, true)
                    GameTooltip:Show()
                end)
                sb:HookScript("OnLeave", function()
                    GameTooltip:Hide()
                end)
                sb:HookScript("OnTextChanged", function(self)
                    local txt = self:GetText()
                    Prettier:UpdateInstanceSearch(txt)
                end)
                sb:HookScript("OnEnterPressed", function(self)
                    local txt = self:GetText()
                    if txt and txt ~= "" then
                        Prettier:ShowCrossBossSearchResults(txt)
                    end
                    self:ClearFocus()
                end)
                sb:HookScript("OnEscapePressed", function(self)
                    Prettier:UpdateInstanceSearch(nil)
                end)
                if sb.clearButton then
                    sb.clearButton:HookScript("OnClick", function()
                        Prettier:UpdateInstanceSearch(nil)
                    end)
                end
                sb:HookScript("OnShow", function(self)
                    if (Prettier.LevelZones and Prettier.LevelZones:IsShown())
                        or (Prettier.Resources and Prettier.Resources:IsShown())
                        or (Prettier.Trainers and Prettier.Trainers:IsShown())
                        or (Prettier.Vendors and Prettier.Vendors:IsShown())
                        or (Prettier.GearSearch and Prettier.GearSearch:IsShown())
                        or (Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown()) then
                        self:SetAlpha(0)
                        self:Hide()
                    end
                end)
            end
        end
    end

    -- 7. Skin & Re-anchor 3D ModelFrame and SoundFrame to contentFrame
    Prettier:SkinModelAndSoundFrames(contentFrame)
    Prettier:SyncRightSidebarVisibility()

    -- Hook ItemFrame / ModelFrame switches to update stepper
    if not frame.__prettier_FramesHooked then
        frame.__prettier_FramesHooked = true
        if AtlasLoot.GUI.ItemFrame then
            hooksecurefunc(AtlasLoot.GUI.ItemFrame, "Show", function() Prettier:UpdateViewStepperDisplay() end)
            if AtlasLoot.GUI.ItemFrame.Refresh then
                hooksecurefunc(AtlasLoot.GUI.ItemFrame, "Refresh", function() Prettier:UpdateViewStepperDisplay() end)
            end
            if AtlasLoot.GUI.ItemFrame.OnSearchClear then
                hooksecurefunc(AtlasLoot.GUI.ItemFrame, "OnSearchClear", function()
                    Prettier:UpdateInstanceSearch(nil)
                end)
            end
        end
        if AtlasLoot.GUI.ModelFrame then
            hooksecurefunc(AtlasLoot.GUI.ModelFrame, "Show", function()
                Prettier:SkinModelAndSoundFrames(contentFrame)
                Prettier:UpdateViewStepperDisplay()
            end)
        end
        if AtlasLoot.GUI.SoundFrame then
            hooksecurefunc(AtlasLoot.GUI.SoundFrame, "Show", function()
                Prettier:SkinModelAndSoundFrames(contentFrame)
            end)
        end
    end
end

-- =========================================================================
-- 3D ModelFrame & SoundFrame Anchoring & Dark-UI Skinning
-- =========================================================================
local STATIC_NPC_LEVELS = {
    -- Shadowfang Keep / SM / RFD / Maraudon / BRD / Dire Maul / Scholo / Strat special bosses
    [14682] = 27, -- Sever
    [14693] = 35, -- Scorn
    [14695] = 60, -- Lord Blackwood
    [14684] = 60, -- Balzaphon
    [14690] = 60, -- Revanchion
    [14697] = 40, -- Lady Falther'ess
    [14686] = 40, -- Lady Falther'ess
    [8696]  = 36, -- Henry Stern
    [13738] = 48, -- Veng
    [13739] = 48, -- Maraudos
    [13718] = 43, -- The Nameless Prophet
    [13742] = 44, -- Kolk
    [13741] = 45, -- Gelk
    [13740] = 46, -- Magra
    [16080] = 60, -- Mor Grayhoof
    [16042] = 62, -- Lord Valthalak
    [16097] = 59, -- Isalien
    [16118] = 60, -- Kormok
    [14506] = 62, -- Lord Hel'nurath
    [14371] = 60, -- Shen'dralar Provisioner
}

local function GetDifficultyColorRGB(numLevel, isSkull)
    if isSkull then
        return 1.0, 0.28, 0.28
    end
    if type(numLevel) == "number" and numLevel > 0 then
        if _G.GetQuestDifficultyColor then
            local c = _G.GetQuestDifficultyColor(numLevel)
            if c and c.r then
                return c.r, c.g, c.b
            end
        end
        local playerLvl = (_G.UnitLevel and _G.UnitLevel("player")) or 60
        local diff = numLevel - playerLvl
        if diff >= 5 then
            return 1.0, 0.20, 0.20
        elseif diff >= 3 then
            return 1.0, 0.50, 0.25
        elseif diff >= -2 then
            return 1.0, 0.85, 0.10
        elseif diff >= -8 then
            return 0.25, 0.85, 0.25
        else
            return 0.62, 0.62, 0.65
        end
    end
    return Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3]
end

local function ResolveModelBossLevelInfo(mf, creatureBtn)
    if not mf then return nil end
    local AtlasLoot = _G.AtlasLootJournal
    local rawLevel = mf.bossLevel
    local specialType = mf.specialType
    local dataID = mf.dataID
    local bossID = mf.bossID
    local npcID = mf.npcID

    if AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected then
        local sel = AtlasLoot.db.GUI.selected
        local modName = sel[1]
        dataID = dataID or sel[2]
        bossID = bossID or sel[3]
        if modName and dataID and bossID and AtlasLoot.ItemDB and AtlasLoot.ItemDB.Get then
            local modData = AtlasLoot.ItemDB:Get(modName)
            local iniTab = modData and modData[dataID]
            local bTab = iniTab and iniTab.items and iniTab.items[bossID]
            if bTab then
                if rawLevel == nil then rawLevel = bTab.Level end
                if specialType == nil then specialType = bTab.specialType end
                if npcID == nil then npcID = bTab.npcID end
            end
        end
    end

    local primaryNpc = type(npcID) == "table" and npcID[1] or npcID
    local cIdx = (creatureBtn and creatureBtn.creatureIndex) or (mf.SelectedCreature and mf.SelectedCreature.creatureIndex) or 1
    if type(npcID) == "table" and npcID[cIdx] then
        primaryNpc = npcID[cIdx]
    end

    if not rawLevel and primaryNpc and STATIC_NPC_LEVELS[primaryNpc] then
        rawLevel = STATIC_NPC_LEVELS[primaryNpc]
    end

    -- Check ForeverDungeonJournal BOSS_LEVELS if still nil
    if not rawLevel and _G.ForeverDungeonJournal_NS and _G.ForeverDungeonJournal_NS.BOSS_LEVELS then
        local bName = (creatureBtn and creatureBtn.name) or (mf.SelectedCreature and mf.SelectedCreature.name)
        if bName then
            local cleanName = tostring(bName):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
            for _, instTbl in pairs(_G.ForeverDungeonJournal_NS.BOSS_LEVELS) do
                if type(instTbl) == "table" and instTbl[cleanName] then
                    rawLevel = tonumber(instTbl[cleanName]) or instTbl[cleanName]
                    break
                end
            end
        end
    end

    -- Check if Raid boss or LevelRange fallback
    local isRaid = (rawLevel == 999) or (dataID == "WorldBosses") or (dataID == "MoltenCore")
        or (dataID == "Onyxia") or (dataID == "Zul'Gurub") or (dataID == "BlackwingLair")
        or (dataID == "TheRuinsofAhnQiraj") or (dataID == "TheTempleofAhnQiraj")
        or (dataID == "Naxxramas") or (dataID == "LowerKarazhanHalls")
        or (dataID == "EmeraldSanctum") or (dataID == "TowerOfKarazhan")

    if not rawLevel then
        if isRaid then
            rawLevel = 999
        elseif type(mf.levelRange) == "table" then
            rawLevel = mf.levelRange[3] or mf.levelRange[2]
        end
    end

    if not rawLevel then return nil end

    local isSkull = (rawLevel == 999)
    local isRare = (specialType == "rare")
    local shortText = "??"
    local numLevel = nil

    if isSkull then
        shortText = "??"
        numLevel = 63
    elseif type(rawLevel) == "table" then
        local totalBtns = (mf.buttons and #mf.buttons) or (mf.frame and mf.frame.buttons and #mf.frame.buttons) or 1
        if totalBtns > 1 and rawLevel[cIdx] then
            numLevel = tonumber(rawLevel[cIdx])
            shortText = tostring(rawLevel[cIdx])
        else
            local l1 = rawLevel[1]
            local l2 = rawLevel[2] or l1
            numLevel = tonumber(l2) or tonumber(l1)
            shortText = (l1 and l2 and l1 ~= l2) and (tostring(l1) .. "-" .. tostring(l2)) or tostring(l1 or "??")
        end
    else
        numLevel = tonumber(rawLevel)
        shortText = tostring(rawLevel)
    end

    local r, g, b = GetDifficultyColorRGB(numLevel, isSkull)
    local hexColor = string.format("|cff%02x%02x%02x", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))

    local effLoc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or "enUS"
    local isDE = (effLoc == "deDE")
    local lvlLabel = isDE and "Stufe" or (_G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText and _G.AtlasLootJournal.TranslateText("Level")) or "Level"
    local rankLabel
    if isSkull then
        rankLabel = "Boss"
    elseif isRare then
        rankLabel = isDE and "Rar-Elite" or "Rare Elite"
    else
        rankLabel = "Elite"
    end

    local fullText = string.format("|cffffd100%s|r %s%s|r |cffb8b8c0•|r |cffffd100%s|r", lvlLabel, hexColor, shortText, rankLabel)
    local tooltipLine = string.format("%s %s%s|r |cffffd100(%s)|r", lvlLabel, hexColor, shortText, rankLabel)

    return {
        shortText   = shortText,
        fullText    = fullText,
        tooltipLine = tooltipLine,
        r           = r,
        g           = g,
        b           = b,
        hexColor    = hexColor,
        isSkull     = isSkull,
        isRare      = isRare,
        numLevel    = numLevel,
    }
end

local function SkinModelCreatureButton(btn)
    if not btn then return end
    local mf = _G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.ModelFrame

    if not btn.__prettierModelSkinned then
        btn.__prettierModelSkinned = true

        -- Compact Level Pill on bottom-right corner of the round Creature Portrait
        local pill = CreateFrame("Frame", nil, btn, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        pill:SetSize(24, 15)
        pill:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -1, 1)
        pill:SetFrameLevel((btn:GetFrameLevel() or 5) + 6)
        Utils.SetBackdrop(pill, Media.Backdrops.Inset, { 0.08, 0.07, 0.06, 0.94 }, Colors.AccentGold)

        local pillTxt = pill:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        pillTxt:SetPoint("CENTER", pill, "CENTER", 0, 0)
        pillTxt:SetShadowOffset(1, -1)
        pill.text = pillTxt
        btn.__levelPill = pill

        btn:HookScript("OnShow", function(self)
            if self.__levelPill then
                self.__levelPill:SetFrameLevel((self:GetFrameLevel() or 5) + 6)
            end
        end)

        btn:HookScript("OnEnter", function(self)
            local mFrame = _G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.ModelFrame
            local info = ResolveModelBossLevelInfo(mFrame, self)
            if info and GameTooltip:IsOwned(self) then
                GameTooltip:AddLine(info.tooltipLine, 1, 1, 1)
                GameTooltip:Show()
            end
        end)
    end

    local info = ResolveModelBossLevelInfo(mf, btn)
    if btn.__levelPill then
        if info then
            btn.__levelPill.text:SetText(info.shortText)
            btn.__levelPill.text:SetTextColor(info.r, info.g, info.b, 1.0)
            local w = math.max(22, math.floor((btn.__levelPill.text:GetStringWidth() or 14) + 10))
            btn.__levelPill:SetWidth(w)
            btn.__levelPill:Show()
        else
            btn.__levelPill:Hide()
        end
    end
end

function Prettier:SkinModelAndSoundFrames(contentFrame)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end
    contentFrame = contentFrame or (AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame)
    if not contentFrame then return end

    -- ModelFrame
    local mf = AtlasLoot.GUI.ModelFrame
    if mf then
        if mf.frame then
            mf.frame:ClearAllPoints()
            mf.frame:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
            mf.frame:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)

            local L = Prettier.L or {}

            -- Top-right mouse control hint
            if not mf.frame.__controlHint then
                local hint = mf.frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                hint:SetPoint("TOPRIGHT", mf.frame, "TOPRIGHT", -10, -8)
                hint:SetJustifyH("RIGHT")
                hint:SetTextColor(0.80, 0.80, 0.82, 0.85)
                hint:SetShadowOffset(1, -1)
                mf.frame.__controlHint = hint
            end
            mf.frame.__controlHint:SetText(L.ModelControlHint or "|cffffd100Wheel:|r Zoom  •  |cffffd100Left-Drag:|r Rotate  •  |cffffd100Right-Drag:|r Pan")

            -- Top-left Boss Level Badge (above the creature portrait medallion on the left)
            if not mf.frame.__bossLevelBadge then
                local lvlBadge = CreateFrame("Frame", "AtlasLootJournal_Prettier_ModelBossLevelBadge", mf.frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                lvlBadge:SetPoint("TOPLEFT", mf.frame, "TOPLEFT", 6, -4)
                lvlBadge:SetHeight(22)
                lvlBadge:SetWidth(126)
                lvlBadge:SetFrameLevel(mf.frame:GetFrameLevel() + 10)
                Utils.SetBackdrop(lvlBadge, Media.Backdrops.Inset, Colors.Element, Colors.Border)

                local bIcon = lvlBadge:CreateTexture(nil, "ARTWORK")
                bIcon:SetSize(14, 14)
                bIcon:SetPoint("LEFT", lvlBadge, "LEFT", 6, 0)
                bIcon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
                lvlBadge.icon = bIcon

                local bTxt = lvlBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                bTxt:SetPoint("LEFT", bIcon, "RIGHT", 5, 0)
                bTxt:SetJustifyH("LEFT")
                if bTxt.SetWordWrap then bTxt:SetWordWrap(false) end
                bTxt:SetShadowOffset(1, -1)
                lvlBadge.text = bTxt

                lvlBadge:EnableMouse(true)
                lvlBadge:SetScript("OnEnter", function(self)
                    Utils.SetBackgroundColor(self, Colors.ElementHover)
                    Utils.SetBorderColor(self, Colors.AccentGold)
                    local selBtn = mf.SelectedCreature or (mf.buttons and mf.buttons[1])
                    local info = ResolveModelBossLevelInfo(mf, selBtn)
                    if info then
                        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                        local bName = (selBtn and selBtn.name) or "Boss"
                        GameTooltip:SetText(bName, 1, 0.82, 0)
                        GameTooltip:AddLine(info.tooltipLine, 1, 1, 1)
                        GameTooltip:Show()
                    end
                end)
                lvlBadge:SetScript("OnLeave", function(self)
                    GameTooltip:Hide()
                    Utils.SetBackgroundColor(self, Colors.Element)
                    Utils.SetBorderColor(self, Colors.Border)
                end)

                mf.frame.__bossLevelBadge = lvlBadge

                mf.frame.__UpdateBossLevelDisplay = function(f)
                    local badge = f.__bossLevelBadge
                    if not badge then return end
                    local selBtn = mf.SelectedCreature or (mf.buttons and mf.buttons[1])
                    local info = ResolveModelBossLevelInfo(mf, selBtn)
                    if info then
                        if info.isSkull then
                            badge.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
                            badge.icon:SetTexCoord(0, 1, 0, 1)
                            badge.icon:SetVertexColor(1, 1, 1, 1)
                        elseif info.isRare then
                            badge.icon:SetTexture("Interface\\Icons\\INV_Misc_Head_Dragon_01")
                            badge.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                            badge.icon:SetVertexColor(0.85, 0.92, 1.0, 1)
                        else
                            badge.icon:SetTexture("Interface\\GroupFrame\\UI-Group-LeaderIcon")
                            badge.icon:SetTexCoord(0, 1, 0, 1)
                            badge.icon:SetVertexColor(1, 0.85, 0.25, 1)
                        end
                        badge.text:SetText(info.fullText)
                        local textW = badge.text:GetStringWidth() or 95
                        badge:SetWidth(math.max(96, math.floor(textW + 30)))
                        badge:Show()
                    else
                        badge:Hide()
                    end

                    local btnList = mf.buttons or (mf.frame and mf.frame.buttons)
                    if btnList then
                        for _, b in pairs(btnList) do
                            SkinModelCreatureButton(b)
                        end
                    end
                end
            end

            -- Bottom 2-Row Animation Preview & Camera Reset Bar (5 columns x 2 rows = 10 buttons, 100px each)
            if not mf.frame.__animBar then
                local animBar = CreateFrame("Frame", "AtlasLootJournal_Prettier_ModelAnimBar", mf.frame)
                animBar:SetPoint("BOTTOMLEFT", mf.frame, "BOTTOMLEFT", 6, 6)
                animBar:SetPoint("BOTTOMRIGHT", mf.frame, "BOTTOMRIGHT", -6, 6)
                animBar:SetHeight(52)
                animBar:SetFrameLevel(mf.frame:GetFrameLevel() + 10)
                mf.frame.__animBar = animBar

                local animDefs = {
                    -- Row 1 (Top Row: 5 buttons)
                    { key = "stand",  labelKey = "ModelAnimStand",  fallback = "Stand",  icon = "Interface\\Icons\\Ability_Warrior_DefensiveStance", anims = { 0 } },
                    { key = "walk",   labelKey = "ModelAnimWalk",   fallback = "Walk",   icon = "Interface\\Icons\\Ability_Tracking",                anims = { 4, 5 } },
                    { key = "run",    labelKey = "ModelAnimRun",    fallback = "Run",    icon = "Interface\\Icons\\Ability_Rogue_Sprint",            anims = { 5, 4 } },
                    { key = "attack", labelKey = "ModelAnimAttack", fallback = "Strike", icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",      anims = { 17, 18, 16, 26 } },
                    { key = "cast",   labelKey = "ModelAnimCast",   fallback = "Cast",   icon = "Interface\\Icons\\Spell_Fire_FireBolt02",           anims = { 53, 54, 19 } },
                    -- Row 2 (Bottom Row: 4 buttons + Reset button in slot 5)
                    { key = "roar",   labelKey = "ModelAnimRoar",   fallback = "Roar",   icon = "Interface\\Icons\\Ability_Racial_BloodRage",        anims = { 55, 74, 68, 71 } },
                    { key = "laugh",  labelKey = "ModelAnimLaugh",  fallback = "Laugh",  icon = "Interface\\Icons\\Spell_Shadow_Charm",              anims = { 70, 60 } },
                    { key = "dance",  labelKey = "ModelAnimDance",  fallback = "Dance",  icon = "Interface\\Icons\\INV_Misc_Ribbon_01",              anims = { 69 } },
                    { key = "die",    labelKey = "ModelAnimDie",    fallback = "Die",    icon = "Interface\\Icons\\Ability_Rogue_FeignDeath",        anims = { 1 } },
                }

                animBar.buttons = {}
                local btnW = 100
                local btnH = 24
                local btnGap = 4

                for i, def in ipairs(animDefs) do
                    local row = math.floor((i - 1) / 5)
                    local col = (i - 1) % 5
                    local btn = CreateFrame("Button", nil, animBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    btn:SetSize(btnW, btnH)
                    btn:SetPoint("TOPLEFT", animBar, "TOPLEFT", col * (btnW + btnGap), -row * (btnH + btnGap))
                    btn.animDef = def
                    btn.variantIdx = 0
                    Utils.SetBackdrop(btn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

                    local icon = btn:CreateTexture(nil, "ARTWORK")
                    icon:SetSize(14, 14)
                    icon:SetPoint("LEFT", btn, "LEFT", 6, 0)
                    icon:SetTexture(def.icon)
                    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                    btn.icon = icon

                    local txt = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    txt:SetPoint("LEFT", icon, "RIGHT", 4, 0)
                    txt:SetPoint("RIGHT", btn, "RIGHT", -4, 0)
                    txt:SetJustifyH("CENTER")
                    if txt.SetWordWrap then txt:SetWordWrap(false) end
                    txt:SetText(L[def.labelKey] or def.fallback)
                    txt:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    txt:SetShadowOffset(1, -1)
                    btn.label = txt

                    btn:SetScript("OnEnter", function(self)
                        if not self.isActiveAnim then
                            Utils.SetBackgroundColor(self, Colors.ElementHover)
                            Utils.SetBorderColor(self, Colors.BorderLight)
                        end
                        GameTooltip:SetOwner(self, "ANCHOR_TOP")
                        GameTooltip:SetText(L[def.labelKey] or def.fallback, 1, 0.82, 0)
                        GameTooltip:AddLine(L.ModelAnimTooltipCycle or "Klicken, um die Animation abzuspielen.", 0.85, 0.85, 0.88, true)
                        GameTooltip:Show()
                    end)
                    btn:SetScript("OnLeave", function(self)
                        GameTooltip:Hide()
                        if mf.frame.__UpdateAnimBarState then
                            mf.frame:__UpdateAnimBarState()
                        end
                    end)
                    btn:SetScript("OnClick", function(self)
                        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                        local validAnims = {}
                        if mf.frame.HasAnimation then
                            for _, aID in ipairs(def.anims) do
                                if mf.frame:HasAnimation(aID) then
                                    validAnims[#validAnims + 1] = aID
                                end
                            end
                        end
                        if #validAnims == 0 then
                            validAnims = def.anims
                        end
                        if mf.frame.__activeAnimKey == def.key then
                            self.variantIdx = (self.variantIdx % #validAnims) + 1
                        else
                            self.variantIdx = 1
                        end
                        local chosenID = validAnims[self.variantIdx] or def.anims[1] or 0
                        if mf.PlayAnimation then
                            mf.PlayAnimation(mf.frame, def.key, chosenID)
                        end
                    end)

                    animBar.buttons[def.key] = btn
                end

                -- Reset Camera & Animation Button in Row 2, Column 5 (100px wide, matching grid)
                local resetBtn = CreateFrame("Button", nil, animBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                resetBtn:SetSize(btnW, btnH)
                resetBtn:SetPoint("TOPLEFT", animBar, "TOPLEFT", 4 * (btnW + btnGap), -(btnH + btnGap))
                Utils.SetBackdrop(resetBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)

                local rIcon = resetBtn:CreateTexture(nil, "ARTWORK")
                rIcon:SetSize(14, 14)
                rIcon:SetPoint("LEFT", resetBtn, "LEFT", 6, 0)
                rIcon:SetTexture("Interface\\Buttons\\UI-RotationLeft-Button-Up")
                rIcon:SetTexCoord(0.18, 0.82, 0.18, 0.82)

                local rTxt = resetBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                rTxt:SetPoint("LEFT", rIcon, "RIGHT", 4, 0)
                rTxt:SetPoint("RIGHT", resetBtn, "RIGHT", -4, 0)
                rTxt:SetJustifyH("CENTER")
                if rTxt.SetWordWrap then rTxt:SetWordWrap(false) end
                rTxt:SetText(L.ModelAnimResetShort or "Reset")
                rTxt:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                rTxt:SetShadowOffset(1, -1)
                resetBtn.label = rTxt

                resetBtn:SetScript("OnEnter", function(self)
                    Utils.SetBackgroundColor(self, Colors.ElementHover)
                    Utils.SetBorderColor(self, Colors.AccentGold)
                    GameTooltip:SetOwner(self, "ANCHOR_TOP")
                    GameTooltip:SetText(L.ModelAnimReset or "Kamera & Animation zurücksetzen", 1, 0.82, 0)
                    GameTooltip:Show()
                end)
                resetBtn:SetScript("OnLeave", function(self)
                    GameTooltip:Hide()
                    Utils.SetBackgroundColor(self, Colors.Element)
                    Utils.SetBorderColor(self, Colors.Border)
                end)
                resetBtn:SetScript("OnClick", function()
                    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                    if mf.ResetCamera then
                        mf.ResetCamera(mf.frame)
                    end
                end)
                animBar.resetBtn = resetBtn

                mf.frame.__UpdateAnimBarState = function(f)
                    local activeKey = f.__activeAnimKey or "stand"
                    for k, b in pairs(animBar.buttons) do
                        local isAct = (k == activeKey)
                        b.isActiveAnim = isAct
                        if isAct then
                            Utils.SetBackdrop(b, Media.Backdrops.Inset, Colors.ElementActive, Colors.AccentGold)
                            if b.label then b.label:SetTextColor(1, 1, 1, 1) end
                        else
                            Utils.SetBackdrop(b, Media.Backdrops.Inset, Colors.Element, Colors.Border)
                            if b.label then b.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1) end
                        end
                    end
                    if animBar.resetBtn then
                        Utils.SetBackdrop(animBar.resetBtn, Media.Backdrops.Inset, Colors.Element, Colors.Border)
                        if animBar.resetBtn.label then
                            animBar.resetBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
                        end
                    end
                end
            end

            if mf.frame.__UpdateAnimBarState then
                mf.frame:__UpdateAnimBarState()
            end
            if mf.frame.__UpdateBossLevelDisplay then
                mf.frame:__UpdateBossLevelDisplay()
            end
        end
        local btnList = mf.buttons or (mf.frame and mf.frame.buttons)
        if btnList then
            for _, b in pairs(btnList) do
                SkinModelCreatureButton(b)
            end
        end
        if mf.AddButton and not mf.__prettierAddBtnHooked then
            mf.__prettierAddBtnHooked = true
            hooksecurefunc(mf, "AddButton", function(self)
                local list = self.buttons or (self.frame and self.frame.buttons)
                if list then
                    for _, b in pairs(list) do
                        SkinModelCreatureButton(b)
                    end
                end
                if self.frame and self.frame.__UpdateBossLevelDisplay then
                    self.frame:__UpdateBossLevelDisplay()
                end
            end)
        end
        if mf.SetDisplayID and not mf.__prettierSetDisplayHooked then
            mf.__prettierSetDisplayHooked = true
            hooksecurefunc(mf, "SetDisplayID", function(self)
                if self.frame and self.frame.__UpdateBossLevelDisplay then
                    self.frame:__UpdateBossLevelDisplay()
                end
            end)
        end
    end

    -- SoundFrame
    local sf = AtlasLoot.GUI.SoundFrame
    if sf and sf.frame then
        sf.frame:ClearAllPoints()
        sf.frame:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
        sf.frame:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
        if sf.frame.scrollbar then
            Utils.SkinScrollBar(sf.frame.scrollbar)
        end
        if sf.buttons then
            for _, b in pairs(sf.buttons) do
                if b and not b.__prettierSoundSkinned then
                    b.__prettierSoundSkinned = true
                    if not b.SetBackdrop and _G.BackdropTemplateMixin then
                        Mixin(b, _G.BackdropTemplateMixin)
                        if b.OnBackdropLoaded then b:OnBackdropLoaded() end
                    end
                    if b.SetBackdrop then
                        b:SetBackdrop(Media.Backdrops.Row)
                        b:SetBackdropColor(unpack(Colors.Element))
                        b:SetBackdropBorderColor(unpack(Colors.Border))
                    end
                end
            end
        end
    end
end

-- =========================================================================
-- Boss Kill Counter & Cross-Boss / Instance-Wide Search Engine
-- =========================================================================
Prettier.activeBossSearchQuery = nil
Prettier.bossSearchMatchCounts = nil
Prettier.bossNpcToKey = nil
Prettier.bossNameToKey = nil

local function NormalizeBossLookupName(str)
    if not str or type(str) ~= "string" then return nil end
    local s = str:gsub("|T.-|t", ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    s = s:gsub("^%s+", ""):gsub("%s+$", "")
    if s == "" then return nil end
    return string.lower(s)
end

local function EnsureBossKillsDB()
    _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
    _G.AtlasLoot_Prettier_StandaloneDB.bossKills = _G.AtlasLoot_Prettier_StandaloneDB.bossKills or {}
    return _G.AtlasLoot_Prettier_StandaloneDB.bossKills
end

local function BuildBossNpcLookup()
    if Prettier.bossNpcToKey and Prettier.bossNameToKey then
        return Prettier.bossNpcToKey, Prettier.bossNameToKey
    end
    local AtlasLoot = _G.AtlasLootJournal
    local moduleData = AtlasLoot and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get("AtlasLootJournal_DungeonsAndRaids")
    if not moduleData then return nil, nil end

    local map = {}
    local nameMap = {}
    for dataID, inst in pairs(moduleData) do
        if type(inst) == "table" and type(inst.items) == "table" then
            for bossID, boss in ipairs(inst.items) do
                if type(boss) == "table" and not boss.ExtraList then
                    local primaryKey = nil
                    if type(boss.npcID) == "number" then
                        primaryKey = "npc:" .. tostring(boss.npcID)
                        map[boss.npcID] = primaryKey
                    elseif type(boss.npcID) == "table" and boss.npcID[1] then
                        primaryKey = "npc:" .. tostring(boss.npcID[1])
                        for _, nID in ipairs(boss.npcID) do
                            if type(nID) == "number" then
                                map[nID] = primaryKey
                            end
                        end
                    else
                        primaryKey = "inst:" .. tostring(dataID) .. ":" .. tostring(bossID)
                    end

                    local rawName = NormalizeBossLookupName(boss.name)
                    if rawName then
                        nameMap[rawName] = primaryKey
                    end
                    local engName = NormalizeBossLookupName(boss.englishName)
                    if engName then
                        nameMap[engName] = primaryKey
                    end
                    if inst.GetNameForItemTable then
                        local locName = NormalizeBossLookupName(inst:GetNameForItemTable(bossID, true))
                        if locName then
                            nameMap[locName] = primaryKey
                        end
                    end
                end
            end
        end
    end
    Prettier.bossNpcToKey = map
    Prettier.bossNameToKey = nameMap
    return map, nameMap
end

function Prettier:GetBossKillKey(dataID, bossID)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.ItemDB then return nil end
    local moduleData = AtlasLoot.ItemDB:Get("AtlasLootJournal_DungeonsAndRaids")
    local boss = moduleData and dataID and moduleData[dataID] and moduleData[dataID].items and moduleData[dataID].items[bossID]
    if not boss or boss.ExtraList then return nil end
    if type(boss.npcID) == "number" then
        return "npc:" .. tostring(boss.npcID)
    elseif type(boss.npcID) == "table" and boss.npcID[1] then
        return "npc:" .. tostring(boss.npcID[1])
    end
    return "inst:" .. tostring(dataID) .. ":" .. tostring(bossID)
end

function Prettier:GetBossKillCount(dataID, bossID)
    local key = self:GetBossKillKey(dataID, bossID)
    if not key then return nil end
    local dbKills = EnsureBossKillsDB()
    local fallbackKey = "inst:" .. tostring(dataID) .. ":" .. tostring(bossID)
    if fallbackKey ~= key and dbKills[fallbackKey] and dbKills[fallbackKey] > 0 then
        dbKills[key] = (dbKills[key] or 0) + dbKills[fallbackKey]
        dbKills[fallbackKey] = nil
    end
    return dbKills[key] or 0
end

function Prettier:AdjustBossKillCount(bossID, delta)
    local AtlasLoot = _G.AtlasLootJournal
    local sel = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    if not sel or sel[1] ~= "AtlasLootJournal_DungeonsAndRaids" or not sel[2] or not bossID then return end
    local key = self:GetBossKillKey(sel[2], bossID)
    if not key then return end
    local cur = self:GetBossKillCount(sel[2], bossID) or 0
    local dbKills = EnsureBossKillsDB()
    dbKills[key] = math.max(0, cur + (delta or 1))
    self:ApplyBossSearchBadges()
end

function Prettier:RecordBossKillOnce(key)
    if not key or key == "" then return false end
    local now = GetTime and GetTime() or 0
    self._recentBossKillTime = self._recentBossKillTime or {}
    if self._recentBossKillTime[key] and (now - self._recentBossKillTime[key] <= 15) then
        return false
    end
    self._recentBossKillTime[key] = now
    local dbKills = EnsureBossKillsDB()
    dbKills[key] = (dbKills[key] or 0) + 1
    if self.ApplyBossSearchBadges then
        pcall(self.ApplyBossSearchBadges, self)
    end
    return true
end

do
    local killTracker = CreateFrame("Frame", "AtlasLootJournal_Prettier_BossKillTracker")
    local recentDeadGUIDs = {}

    -- Note: this client closes COMBAT_LOG_EVENT_* to addons (registering it triggers
    -- an ADDON_ACTION_FORBIDDEN block popup on load). Instead, use UNIT_DIED, PARTY_KILL,
    -- BOSS_KILL, ENCOUNTER_END, CHAT_MSG_COMBAT_HOSTILE_DEATH, and unit death inspection events.
    for _, ev in ipairs({
        "UNIT_DIED",
        "PARTY_KILL",
        "BOSS_KILL",
        "ENCOUNTER_END",
        "CHAT_MSG_COMBAT_HOSTILE_DEATH",
        "NAME_PLATE_UNIT_REMOVED",
        "UNIT_HEALTH",
        "PLAYER_TARGET_CHANGED",
        "UPDATE_MOUSEOVER_UNIT",
        "LOOT_OPENED",
    }) do
        pcall(killTracker.RegisterEvent, killTracker, ev)
    end

    local function ToDeathPattern(globalFmt)
        if type(globalFmt) ~= "string" or globalFmt == "" then return nil end
        local p = globalFmt:gsub("([%(%)%.%+%-%*%?%[%]%^%$])", "%%%1")
        p = p:gsub("%%%d?%$?s", "(.+)")
        return "^" .. p .. "$"
    end
    local patUnitDies = nil
    local patSlainByYou = nil

    local function UnwrapPlain(v)
        if v == nil then return nil end
        if type(_G.issecretvalue) == "function" then
            local okS, isSec = pcall(_G.issecretvalue, v)
            if okS and isSec then return nil end
        end
        local okEq = pcall(function() return v == v end)
        if not okEq then return nil end
        return v
    end

    local function RecordBossDeathByGUIDOrName(destGUID, destName)
        destGUID = UnwrapPlain(destGUID)
        destName = UnwrapPlain(destName)
        local now = GetTime and GetTime() or 0
        if destGUID and recentDeadGUIDs[destGUID] and (now - recentDeadGUIDs[destGUID] < 30) then
            return
        end
        local npcID = nil
        if type(destGUID) == "string" then
            local unitType, _, _, _, _, npcIDStr = strsplit("-", destGUID)
            if unitType == "Creature" or unitType == "Vehicle" then
                npcID = tonumber(npcIDStr)
            elseif unitType ~= nil then
                return
            end
        end
        local lookup, nameLookup = BuildBossNpcLookup()
        local key = (npcID and lookup and lookup[npcID]) or nil
        if not key and type(destName) == "string" and destName ~= "" and nameLookup then
            local cleanDest = NormalizeBossLookupName(destName)
            key = cleanDest and nameLookup[cleanDest]
        end
        if key then
            if destGUID then
                recentDeadGUIDs[destGUID] = now
            end
            Prettier:RecordBossKillOnce(key)
        end
    end

    local function CheckUnitIfDead(unit)
        unit = UnwrapPlain(unit)
        if type(unit) ~= "string" or unit == "" then return end
        local okExists, exists = pcall(UnitExists, unit)
        exists = okExists and UnwrapPlain(exists) or nil
        if not exists then return end
        local okDead, isDead = pcall(UnitIsDead, unit)
        isDead = okDead and UnwrapPlain(isDead) or nil
        if not isDead then return end
        local okG, guid = pcall(UnitGUID, unit)
        local okN, name = pcall(UnitName, unit)
        RecordBossDeathByGUIDOrName(okG and UnwrapPlain(guid) or nil, okN and UnwrapPlain(name) or nil)
    end

    killTracker:SetScript("OnEvent", function(_, event, ...)
        if event == "UNIT_DIED" then
            local destGUID = UnwrapPlain((...))
            if type(destGUID) == "string" then
                RecordBossDeathByGUIDOrName(destGUID, nil)
            end
        elseif event == "PARTY_KILL" then
            local _, rawDestGUID = ...
            local destGUID = UnwrapPlain(rawDestGUID)
            if type(destGUID) == "string" then
                RecordBossDeathByGUIDOrName(destGUID, nil)
            end
        elseif event == "NAME_PLATE_UNIT_REMOVED" then
            local unit = UnwrapPlain((...))
            CheckUnitIfDead(unit)
        elseif event == "UNIT_HEALTH" then
            local unit = UnwrapPlain((...))
            CheckUnitIfDead(unit)
        elseif event == "PLAYER_TARGET_CHANGED" or event == "LOOT_OPENED" then
            CheckUnitIfDead("target")
        elseif event == "UPDATE_MOUSEOVER_UNIT" then
            CheckUnitIfDead("mouseover")
        elseif event == "BOSS_KILL" or event == "ENCOUNTER_END" then
            local encounterName, success
            if event == "BOSS_KILL" then
                local _, name = ...
                encounterName = UnwrapPlain(name)
                success = 1
            else
                local _, name, _, _, s = ...
                encounterName = UnwrapPlain(name)
                success = UnwrapPlain(s)
            end
            if success == 1 and encounterName then
                RecordBossDeathByGUIDOrName(nil, encounterName)
            end
        elseif event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
            local msg = UnwrapPlain((...))
            if type(msg) == "string" and msg ~= "" then
                if patUnitDies == nil then patUnitDies = ToDeathPattern(_G.UNITDIESOTHER) or false end
                if patSlainByYou == nil then patSlainByYou = ToDeathPattern(_G.SELFKILLOTHER) or false end
                local deadName = (patUnitDies and msg:match(patUnitDies))
                    or (patSlainByYou and msg:match(patSlainByYou))
                if type(deadName) == "string" and deadName ~= "" then
                    RecordBossDeathByGUIDOrName(nil, deadName)
                end
            end
        end
    end)
end

local function DoesEntryMatchSearch(entry, query, fnGetInfo)
    if type(entry) ~= "table" then return false, nil end
    local val = entry[2]
    local itemID = nil
    local spellID = nil

    if type(val) == "number" and val > 0 then
        local AtlasLoot = _G.AtlasLootJournal
        local Prof = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Profession
        if Prof and Prof.IsProfessionSpell and Prof.IsProfessionSpell(val) then
            spellID = val
            itemID = Prof.GetCreatedItemID and Prof.GetCreatedItemID(val)
        else
            itemID = val
        end
    elseif type(val) == "string" then
        itemID = tonumber(string.match(val, "i(%d+)")) or tonumber(string.match(val, "item:(%d+)"))
        if not itemID then
            spellID = tonumber(string.match(val, "s(%d+)")) or tonumber(string.match(val, "spell:(%d+)"))
            if spellID then
                local AtlasLoot = _G.AtlasLootJournal
                local Prof = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Profession
                if Prof and Prof.GetCreatedItemID then
                    itemID = Prof.GetCreatedItemID(spellID)
                end
            end
        end
    end

    if itemID and fnGetInfo then
        local iName = fnGetInfo(itemID)
        if iName and string.find(string.lower(iName), query, 1, true) then
            return true, itemID
        end
    end

    if spellID then
        local sName
        if C_Spell and C_Spell.GetSpellInfo then
            local sInfo = C_Spell.GetSpellInfo(spellID)
            sName = sInfo and sInfo.name
        elseif _G.GetSpellInfo then
            sName = _G.GetSpellInfo(spellID)
        end
        if sName and string.find(string.lower(sName), query, 1, true) then
            return true, itemID or spellID
        end
    end

    return false, nil
end

function Prettier:ApplyBossSearchBadges()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame

    local query = self.activeBossSearchQuery
    local counts = self.bossSearchMatchCounts

    local selState = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    local isDungeonsModule = selState and (selState[1] == "AtlasLootJournal_DungeonsAndRaids")
    local currentDataID = selState and selState[2]

    local function FormatBossDisplayName(baseName, bossID, isBossList)
        local text = (AtlasLoot.TranslateText and type(baseName) == "string" and AtlasLoot.TranslateText(baseName)) or baseName
        if query and query ~= "" and counts then
            local c = counts[bossID] or 0
            if c > 0 then
                text = "|cff00ff00[" .. c .. "]|r " .. text
            end
        end
        if isBossList and isDungeonsModule and currentDataID and bossID then
            local kills = Prettier:GetBossKillCount(currentDataID, bossID)
            if kills ~= nil then
                if kills > 0 then
                    text = text .. " |cff999999(" .. kills .. ")|r"
                else
                    text = text .. " |cff666666(0)|r"
                end
            end
        end
        return text
    end

    local function UpdateListButtons(sel, isBossList)
        if not sel then return end
        if sel.data then
            for _, info in ipairs(sel.data) do
                if info then
                    if not info.__prettierBaseName then
                        info.__prettierBaseName = info.name_org or info.name or ""
                    end
                    info.name = FormatBossDisplayName(info.__prettierBaseName, info.id, isBossList)
                end
            end
        end

        local btns = sel.buttons or sel.Buttons
        if not btns then return end
        for _, btn in pairs(btns) do
            if btn and btn:IsShown() and btn.info and btn.label then
                if not btn.info.__prettierBaseName then
                    btn.info.__prettierBaseName = btn.info.name_org or btn.info.name or ""
                end
                local bossID = btn.info.id
                local formatted = FormatBossDisplayName(btn.info.__prettierBaseName, bossID, isBossList)
                btn.label:SetText(formatted)
                btn.label:GetWidth()
                if query and query ~= "" and counts then
                    local c = counts[bossID] or 0
                    btn:SetAlpha(c > 0 and 1.0 or 0.45)
                else
                    btn:SetAlpha(1.0)
                end
            end
        end
    end

    UpdateListButtons(mainFrame.boss, true)
    UpdateListButtons(mainFrame.extra, false)

    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:RenderMap(Prettier.MapFrame.currentFloor, true)
    end
end

function Prettier:UpdateInstanceSearch(rawQuery)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.db or not AtlasLoot.db.GUI then return end

    local query = rawQuery and string.lower(string.gsub(rawQuery, "^%s*(.-)%s*$", "%1")) or ""
    if query == "" then
        self.activeBossSearchQuery = nil
        self.bossSearchMatchCounts = nil
        self:ApplyBossSearchBadges()
        return
    end

    self.activeBossSearchQuery = query
    local counts = {}
    self.bossSearchMatchCounts = counts

    local sel = AtlasLoot.db.GUI.selected
    if not sel or not sel[1] or not sel[2] then return end
    local moduleName, dataID, diffID = sel[1], sel[2], sel[4] or 1

    local fnGetInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
    local moduleData = AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(moduleName)
    if moduleData and moduleData[dataID] and moduleData[dataID].items then
        local bossTables = moduleData[dataID].items
        for bossIdx = 1, #bossTables do
            local items = AtlasLoot.ItemDB:GetItemTable(moduleName, dataID, bossIdx, diffID)
            local matchCount = 0
            if type(items) == "table" then
                for i = 1, #items do
                    local matched = DoesEntryMatchSearch(items[i], query, fnGetInfo)
                    if matched then
                        matchCount = matchCount + 1
                    end
                end
            end
            counts[bossIdx] = matchCount
        end
    end

    self:ApplyBossSearchBadges()
end

function Prettier:ShowCrossBossSearchResults(rawQuery)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.ItemFrame then return end

    local query = rawQuery and string.lower(string.gsub(rawQuery, "^%s*(.-)%s*$", "%1")) or ""
    if query == "" then return end

    local sel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    if not sel or not sel[1] or not sel[2] then return end
    local moduleName, dataID, diffID = sel[1], sel[2], sel[4] or 1

    local moduleData = AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(moduleName)
    if not moduleData or not moduleData[dataID] or not moduleData[dataID].items then return end

    local fnGetInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
    local matches = {}
    local seenIDs = {}

    local bossTables = moduleData[dataID].items
    for bossIdx = 1, #bossTables do
        local items, tableType, diffData = AtlasLoot.ItemDB:GetItemTable(moduleName, dataID, bossIdx, diffID)
        if type(items) == "table" then
            for i = 1, #items do
                local entry = items[i]
                local matched, keyID = DoesEntryMatchSearch(entry, query, fnGetInfo)
                if matched and keyID and not seenIDs[keyID] then
                    seenIDs[keyID] = true
                    table.insert(matches, {
                        entry = entry,
                        tableType = tableType,
                        diffData = diffData,
                    })
                end
            end
        end
    end

    local ItemFrame = AtlasLoot.GUI.ItemFrame
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:Hide()
    end
    ItemFrame:Show(true)
    ItemFrame:ClearItems()

    local buttons = ItemFrame.frame and ItemFrame.frame.ItemButtons
    if buttons then
        local maxDisplay = math.min(#matches, 30)
        for idx = 1, maxDisplay do
            local m = matches[idx]
            local btn = buttons[idx]
            if btn and m then
                if m.diffData then
                    btn:SetDifficultyID(m.diffData.difficultyID)
                    btn:SetPreSet(m.diffData.preset)
                end
                btn:SetNpcID(nil)
                btn:SetContentTable(m.entry, m.tableType)
                btn:SetAlpha(1.0)
            end
        end
    end

    local cf = AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if cf and cf.title then
        cf.title:SetText(string.format(Prettier.L.SearchResultsTitle, rawQuery, #matches))
    end

    if Prettier.RefreshItemButtonIndicators then
        Prettier:RefreshItemButtonIndicators()
    end
end
