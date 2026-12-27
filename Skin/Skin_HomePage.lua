-- AtlasLoot Prettier Journal - Startseite / Home Dashboard ("Startseite")
-- Full-width visual launcher listing all 12 Journal modules in a 4x3 artwork card grid
-- with live character info, Wishlist/Quest quick-stats, and "Show on open" preference.
local addonName, Prettier = ...
if Prettier.HomePage and Prettier.HomePage.__loaded then return end

Prettier.HomePage = Prettier.HomePage or {}
local HomePage = Prettier.HomePage
HomePage.__loaded = true

local Utils, Media, Colors
local function EnsureThemeRefs()
    Utils = Prettier.Utils
    Media = Prettier.Media
    Colors = Media and Media.Colors
    return Utils ~= nil and Media ~= nil and Colors ~= nil
end

local function SafeSetFont(fs, size, flags)
    if not fs or not fs.SetFont then return end
    local fontPath = (fs.GetFont and fs:GetFont()) or (Media and Media.FONT_DEFAULT) or _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    if flags and flags ~= "" then
        pcall(fs.SetFont, fs, fontPath, size or 11, flags)
    else
        pcall(fs.SetFont, fs, fontPath, size or 11)
    end
end

-- =========================================================================
-- 1. 12-Language Localization Table
-- =========================================================================
local HOME_LOCALES = {
    enUS = {
        HomeBtnLabel     = "Home",
        HomeBtnTipTitle  = "Start Page (All Modules)",
        HomeBtnTipSub    = "Opens the overview of all 12 Journal modules.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Select a module to explore OctoWoW",
        PlayerInfoFmt    = "%s  •  Level %d %s  •  %s",
        OpenOnShowLabel  = "Show on open",
        OpenOnShowTip    = "Automatically show the Start Page when opening the Journal (unless you are inside a dungeon).",
        PillWishlistFmt  = "Wishlist: %d",
        PillQuestsFmt    = "In Log: %d",
        CardClickHint    = "|cffffd100Click:|r Open module",
    },
    deDE = {
        HomeBtnLabel     = "Startseite",
        HomeBtnTipTitle  = "Startseite (Alle Module)",
        HomeBtnTipSub    = "Öffnet die Übersicht aller 12 Journal-Module.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Wähle ein Modul für OctoWoW",
        PlayerInfoFmt    = "%s  •  Stufe %d %s  •  %s",
        OpenOnShowLabel  = "Beim Öffnen zeigen",
        OpenOnShowTip    = "Zeigt beim Öffnen des Journals automatisch die Startseite (außer du befindest dich in einem Dungeon).",
        PillWishlistFmt  = "Wunschliste: %d",
        PillQuestsFmt    = "Im Log: %d",
        CardClickHint    = "|cffffd100Klick:|r Modul öffnen",
    },
    frFR = {
        HomeBtnLabel     = "Accueil",
        HomeBtnTipTitle  = "Page d'accueil (Tous les modules)",
        HomeBtnTipSub    = "Ouvre l'aperçu des 12 modules du Journal.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Sélectionnez un module pour OctoWoW",
        PlayerInfoFmt    = "%s  •  Niveau %d %s  •  %s",
        OpenOnShowLabel  = "Afficher à l'ouverture",
        OpenOnShowTip    = "Affiche automatiquement la page d'accueil à l'ouverture du Journal.",
        PillWishlistFmt  = "Souhaits : %d",
        PillQuestsFmt    = "Journal : %d",
        CardClickHint    = "|cffffd100Clic :|r Ouvrir le module",
    },
    esES = {
        HomeBtnLabel     = "Inicio",
        HomeBtnTipTitle  = "Página de inicio (Todos los módulos)",
        HomeBtnTipSub    = "Abre la vista general de los 12 módulos del Diario.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Selecciona un módulo para OctoWoW",
        PlayerInfoFmt    = "%s  •  Nivel %d %s  •  %s",
        OpenOnShowLabel  = "Mostrar al abrir",
        OpenOnShowTip    = "Muestra automáticamente la página de inicio al abrir el Diario.",
        PillWishlistFmt  = "Deseos: %d",
        PillQuestsFmt    = "En registro: %d",
        CardClickHint    = "|cffffd100Clic:|r Abrir módulo",
    },
    ruRU = {
        HomeBtnLabel     = "Главная",
        HomeBtnTipTitle  = "Главная страница (Все модули)",
        HomeBtnTipSub    = "Открывает обзор всех 12 модулей Журнала.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Выберите модуль для OctoWoW",
        PlayerInfoFmt    = "%s  •  Уровень %d %s  •  %s",
        OpenOnShowLabel  = "При открытии",
        OpenOnShowTip    = "Автоматически показывать главную страницу при открытии Журнала.",
        PillWishlistFmt  = "Желаемое: %d",
        PillQuestsFmt    = "В журнале: %d",
        CardClickHint    = "|cffffd100Клик:|r Открыть модуль",
    },
    ptBR = {
        HomeBtnLabel     = "Início",
        HomeBtnTipTitle  = "Página Inicial (Todos os módulos)",
        HomeBtnTipSub    = "Abre a visão geral de todos os 12 módulos do Diário.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Selecione um módulo para OctoWoW",
        PlayerInfoFmt    = "%s  •  Nível %d %s  •  %s",
        OpenOnShowLabel  = "Mostrar ao abrir",
        OpenOnShowTip    = "Mostra automaticamente a página inicial ao abrir o Diário.",
        PillWishlistFmt  = "Desejos: %d",
        PillQuestsFmt    = "Ativas: %d",
        CardClickHint    = "|cffffd100Clique:|r Abrir módulo",
    },
    itIT = {
        HomeBtnLabel     = "Home",
        HomeBtnTipTitle  = "Pagina iniziale (Tutti i moduli)",
        HomeBtnTipSub    = "Apre la panoramica di tutti i 12 moduli del Diario.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "Seleziona un modulo per OctoWoW",
        PlayerInfoFmt    = "%s  •  Livello %d %s  •  %s",
        OpenOnShowLabel  = "Mostra all'apertura",
        OpenOnShowTip    = "Mostra automaticamente la pagina iniziale all'apertura del Diario.",
        PillWishlistFmt  = "Desideri: %d",
        PillQuestsFmt    = "Nel registro: %d",
        CardClickHint    = "|cffffd100Clic:|r Apri modulo",
    },
    koKR = {
        HomeBtnLabel     = "홈",
        HomeBtnTipTitle  = "시작 페이지 (모든 모듈)",
        HomeBtnTipSub    = "12개의 저널 모듈 전체 보기를 엽니다.",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "OctoWoW 모듈을 선택하세요",
        PlayerInfoFmt    = "%s  •  레벨 %d %s  •  %s",
        OpenOnShowLabel  = "열 때 표시",
        OpenOnShowTip    = "저널을 열 때 시작 페이지를 자동으로 표시합니다.",
        PillWishlistFmt  = "위시리스트: %d",
        PillQuestsFmt    = "진행 중: %d",
        CardClickHint    = "|cffffd100클릭:|r 모듈 열기",
    },
    zhCN = {
        HomeBtnLabel     = "首页",
        HomeBtnTipTitle  = "起始页（所有模块）",
        HomeBtnTipSub    = "打开全部 12 个日志模块的总览页面。",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "选择一个模块探索 OctoWoW",
        PlayerInfoFmt    = "%s  •  等级 %d %s  •  %s",
        OpenOnShowLabel  = "打开时显示",
        OpenOnShowTip    = "打开日志时自动显示起始页（在地下城内除外）。",
        PillWishlistFmt  = "愿望清单: %d",
        PillQuestsFmt    = "进行中: %d",
        CardClickHint    = "|cffffd100点击：|r打开模块",
    },
    zhTW = {
        HomeBtnLabel     = "首頁",
        HomeBtnTipTitle  = "起始頁（所有模組）",
        HomeBtnTipSub    = "開啟全部 12 個日誌模組的總覽頁面。",
        HeaderTitle      = "AtlasLoot Prettier Journal",
        HeaderSubtitle   = "選擇一個模組探索 OctoWoW",
        PlayerInfoFmt    = "%s  •  等級 %d %s  •  %s",
        OpenOnShowLabel  = "開啟時顯示",
        OpenOnShowTip    = "開啟日誌時自動顯示起始頁（在地城內除外）。",
        PillWishlistFmt  = "願望清單: %d",
        PillQuestsFmt    = "進行中: %d",
        CardClickHint    = "|cffffd100點擊：|r開啟模組",
    },
}
HOME_LOCALES.enGB = HOME_LOCALES.enUS
HOME_LOCALES.esMX = HOME_LOCALES.esES

local function GetHT(key)
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    local tab = HOME_LOCALES[loc] or HOME_LOCALES.enUS
    return tab[key] or HOME_LOCALES.enUS[key] or key
end

function HomePage:GetText(key)
    return GetHT(key)
end

-- =========================================================================
-- 2. Module Definitions (All 12 Modules in 4x3 Grid)
-- =========================================================================
local MODULE_CARDS = {
    {
        id     = "AtlasLootJournal_DungeonsAndRaids",
        banner = "Interface\\TalentFrame\\MageFire-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
        subKey = "ModuleSubDungeons",
        getLabel = function(AL) return AL["Dungeons and Raids"] end,
        getDesc  = function(AL) return AL["Notes-DungeonsAndRaids"] or Prettier.L.ModuleSubDungeons end,
    },
    {
        id     = "AtlasLootJournal_Quests",
        banner = "Interface\\TalentFrame\\PriestDiscipline-TopLeft",
        icon   = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga",
        noCrop = true,
        subKey = "ModuleSubQuests",
        getLabel = function() return Prettier.L.QuestBrowser or "Quests" end,
        getDesc  = function() return Prettier.L.ModuleSubQuests end,
    },
    {
        id     = "AtlasLootJournal_GearSearch",
        banner = "Interface\\TalentFrame\\WarriorArms-TopLeft",
        icon   = "Interface\\Icons\\INV_Chest_Plate06",
        subKey = "ModuleSubGearSearch",
        getLabel = function() return Prettier.L.GearSearch or "Gear Search" end,
        getDesc  = function() return Prettier.L.ModuleSubGearSearch end,
    },
    {
        id     = "AtlasLootJournal_LevelZones",
        banner = "Interface\\TalentFrame\\HunterSurvival-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Map02",
        subKey = "ModuleSubLevelZones",
        getLabel = function() return Prettier.L.LevelZones or "Leveling Zones" end,
        getDesc  = function() return Prettier.L.ModuleSubLevelZones end,
    },
    {
        id     = "AtlasLootJournal_Crafting",
        banner = "Interface\\TalentFrame\\WarriorFury-TopLeft",
        icon   = "Interface\\Icons\\Trade_BlackSmithing",
        subKey = "ModuleSubCrafting",
        getLabel = function(AL) return AL["Crafting"] end,
        getDesc  = function(AL) return AL["Notes-Crafting"] or Prettier.L.ModuleSubCrafting end,
    },
    {
        id     = "AtlasLootJournal_Factions",
        banner = "Interface\\TalentFrame\\PaladinCombat-TopLeft",
        icon   = "Interface\\Icons\\INV_BannerPVP_02",
        subKey = "ModuleSubFactions",
        getLabel = function(AL) return AL["Factions"] end,
        getDesc  = function(AL) return AL["Notes-Factions"] or Prettier.L.ModuleSubFactions end,
    },
    {
        id     = "AtlasLootJournal_PvP",
        banner = "Interface\\TalentFrame\\WarriorProtection-TopLeft",
        icon   = "Interface\\Icons\\INV_Sword_39",
        subKey = "ModuleSubPvP",
        getLabel = function(AL) return AL["PvP"] end,
        getDesc  = function(AL) return AL["Notes-PvP"] or Prettier.L.ModuleSubPvP end,
    },
    {
        id     = "AtlasLootJournal_Collections",
        banner = "Interface\\TalentFrame\\MageArcane-TopLeft",
        icon   = "Interface\\Icons\\INV_Box_01",
        subKey = "ModuleSubCollections",
        getLabel = function(AL) return AL["Collections"] end,
        getDesc  = function(AL) return AL["Notes-Collections"] or Prettier.L.ModuleSubCollections end,
    },
    {
        id     = "AtlasLootJournal_CommerceAuthority",
        banner = "Interface\\TalentFrame\\PaladinProtection-TopLeft",
        icon   = "Interface\\Icons\\INV_Potion_54",
        subKey = "ModuleSubCommerceAuthority",
        getLabel = function(AL) return Prettier.L.CommerceAuthority or "Consumables Guide" end,
        getDesc  = function(AL) return AL["Notes-ConsumablesGuide"] end,
    },
    {
        id     = "AtlasLootJournal_Resources",
        banner = "Interface\\TalentFrame\\RogueAssassination-TopLeft",
        icon   = "Interface\\Icons\\Trade_Mining",
        subKey = "ModuleSubResources",
        getLabel = function() return Prettier.L.Resources or "Resources" end,
        getDesc  = function() return Prettier.L.ModuleSubResources end,
    },
    {
        id     = "AtlasLootJournal_Trainers",
        banner = "Interface\\TalentFrame\\PaladinHoly-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Book_09",
        subKey = "ModuleSubTrainers",
        getLabel = function() return Prettier.L.Trainers or "Trainers & Services" end,
        getDesc  = function() return Prettier.L.ModuleSubTrainers end,
    },
    {
        id     = "AtlasLootJournal_Vendors",
        banner = "Interface\\TalentFrame\\RogueCombat-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Coin_01",
        subKey = "ModuleSubVendors",
        getLabel = function() return Prettier.L.Vendors or "Vendors" end,
        getDesc  = function() return Prettier.L.ModuleSubVendors end,
    },
}

-- =========================================================================
-- 3. Preference & Stats Helpers
-- =========================================================================
function HomePage:IsOpenOnShowEnabled()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if db and db.openHomeOnShow == false then
        return false
    end
    return true
end

function HomePage:SetOpenOnShowEnabled(val)
    _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
    _G.AtlasLoot_Prettier_StandaloneDB.openHomeOnShow = val and true or false
end

local function CountWishlistItems()
    local wl = Prettier.Wishlist
    if wl and wl.GetActiveList then
        local list = wl:GetActiveList()
        if type(list) == "table" then
            local c = 0
            for _ in pairs(list) do c = c + 1 end
            return c
        end
    end
    return 0
end

local function CountActiveInstanceQuestsInLog()
    local qd = Prettier.QuestData
    if not qd or not qd.INSTANCE_QUESTS then return 0 end
    local seen = {}
    local c = 0
    for _, list in pairs(qd.INSTANCE_QUESTS) do
        if type(list) == "table" then
            for _, q in ipairs(list) do
                if q.id and not seen[q.id] then
                    seen[q.id] = true
                    if qd:IsQuestInLog(q.id) then
                        c = c + 1
                    end
                end
            end
        end
    end
    return c
end

-- =========================================================================
-- 4. Open Module from Start Page
-- =========================================================================
function HomePage:OpenModule(moduleId)
    if not moduleId then return end
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end

    if Prettier.PushNavHistory then
        Prettier:PushNavHistory({
            module = "HomePage",
            label = GetHT("HomeBtnLabel"),
        })
    end

    PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
    self:Hide()

    if mainFrame.moduleSelect and mainFrame.moduleSelect.SetSelected then
        mainFrame.moduleSelect:SetSelected(moduleId)
    end
end

-- =========================================================================
-- 5. UI Creation
-- =========================================================================
function HomePage:Create()
    if not EnsureThemeRefs() then return nil end
    if self.frame then return self.frame end

    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return nil end

    -- Full-width container covering contentFrame + right sidebar (keeping top dropdowns, toolbar & bottom bar visible)
    local panel = CreateFrame("Frame", "AtlasLootJournal_Prettier_HomePage", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    panel:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 20, -82)
    panel:SetPoint("BOTTOMRIGHT", mainFrame, "BOTTOMRIGHT", -22, 34)
    panel:SetFrameLevel(mainFrame:GetFrameLevel() + 30)
    panel:EnableMouse(true)
    panel:Hide()
    Utils.SetBackdrop(panel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.frame = panel

    -- Top Welcome Banner
    local banner = CreateFrame("Frame", nil, panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    banner:SetPoint("TOPLEFT", panel, "TOPLEFT", 12, -10)
    banner:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -10)
    banner:SetHeight(56)
    Utils.SetBackdrop(banner, Media.Backdrops.Row, Colors.Element, Colors.Border)
    panel.Banner = banner

    local bIcon = banner:CreateTexture(nil, "ARTWORK")
    bIcon:SetSize(34, 34)
    bIcon:SetPoint("LEFT", banner, "LEFT", 12, 0)
    bIcon:SetTexture(Media.MINIMAP_ICON or "Interface\\Icons\\INV_Misc_Book_08")
    bIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    banner.Icon = bIcon
    banner.IconBorder = Utils.ApplyIconBorder(bIcon, nil, 34)

    local bTitle = banner:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    bTitle:SetPoint("TOPLEFT", bIcon, "TOPRIGHT", 11, 2)
    SafeSetFont(bTitle, 14, "")
    bTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    bTitle:SetShadowOffset(1, -1)
    bTitle:SetShadowColor(0, 0, 0, 0.95)
    banner.Title = bTitle

    local bSub = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bSub:SetPoint("TOPLEFT", bTitle, "BOTTOMLEFT", 0, -4)
    SafeSetFont(bSub, 10, "")
    bSub:SetTextColor(0.78, 0.76, 0.72, 1.0)
    banner.SubTitle = bSub

    -- Right-side Quick Controls inside Welcome Banner: [Show on open] + [In Log pill] + [Wishlist pill]
    local cbBtn = CreateFrame("Button", nil, banner, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    cbBtn:SetSize(142, 22)
    cbBtn:SetPoint("TOPRIGHT", banner, "TOPRIGHT", -10, -7)
    Utils.SetBackdrop(cbBtn, Media.Backdrops.Small, Colors.Surface, Colors.Border)
    local cbBox = cbBtn:CreateTexture(nil, "ARTWORK")
    cbBox:SetSize(12, 12)
    cbBox:SetPoint("LEFT", cbBtn, "LEFT", 6, 0)
    cbBtn.Check = cbBox
    local cbLbl = cbBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    cbLbl:SetPoint("LEFT", cbBox, "RIGHT", 6, 0)
    cbLbl:SetPoint("RIGHT", cbBtn, "RIGHT", -6, 0)
    cbLbl:SetJustifyH("LEFT")
    SafeSetFont(cbLbl, 10, "")
    cbBtn.Label = cbLbl
    cbBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
        GameTooltip:SetText(GetHT("OpenOnShowLabel"), 1, 0.82, 0)
        GameTooltip:AddLine(GetHT("OpenOnShowTip"), 0.88, 0.88, 0.88, true)
        GameTooltip:Show()
    end)
    cbBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.Border)
        GameTooltip:Hide()
    end)
    cbBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        HomePage:SetOpenOnShowEnabled(not HomePage:IsOpenOnShowEnabled())
        HomePage:RefreshBannerInfo()
    end)
    banner.OpenOnShowBtn = cbBtn

    local questPill = CreateFrame("Button", nil, banner, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    questPill:SetSize(102, 18)
    questPill:SetPoint("BOTTOMRIGHT", banner, "BOTTOMRIGHT", -10, 6)
    Utils.SetBackdrop(questPill, Media.Backdrops.Small, { 0.08, 0.17, 0.24, 0.92 }, { 0.24, 0.60, 0.82, 0.85 })
    local qpLbl = questPill:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    qpLbl:SetPoint("CENTER")
    SafeSetFont(qpLbl, 9, "")
    qpLbl:SetTextColor(0.45, 0.88, 1.0, 1.0)
    questPill.Label = qpLbl
    questPill:SetScript("OnEnter", function(selfBtn) Utils.SetBorderColor(selfBtn, Colors.AccentGold) end)
    questPill:SetScript("OnLeave", function(selfBtn) Utils.SetBorderColor(selfBtn, { 0.24, 0.60, 0.82, 0.85 }) end)
    questPill:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
        HomePage:Hide()
        if Prettier.QuestBrowser then
            Prettier.QuestBrowser:Show("in_log")
        end
    end)
    banner.QuestPill = questPill

    local wishPill = CreateFrame("Button", nil, banner, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    wishPill:SetSize(108, 18)
    wishPill:SetPoint("RIGHT", questPill, "LEFT", -6, 0)
    Utils.SetBackdrop(wishPill, Media.Backdrops.Small, { 0.20, 0.15, 0.06, 0.92 }, { 0.72, 0.56, 0.24, 0.85 })
    local wpLbl = wishPill:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    wpLbl:SetPoint("CENTER")
    SafeSetFont(wpLbl, 9, "")
    wpLbl:SetTextColor(1.0, 0.85, 0.35, 1.0)
    wishPill.Label = wpLbl
    wishPill:SetScript("OnEnter", function(selfBtn) Utils.SetBorderColor(selfBtn, Colors.AccentGold) end)
    wishPill:SetScript("OnLeave", function(selfBtn) Utils.SetBorderColor(selfBtn, { 0.72, 0.56, 0.24, 0.85 }) end)
    wishPill:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if Prettier.Wishlist then
            Prettier.Wishlist:ToggleSidePanel()
        end
    end)
    banner.WishPill = wishPill

    -- 4 x 3 Module Cards Grid
    local gridContainer = CreateFrame("Frame", nil, panel)
    gridContainer:SetPoint("TOPLEFT", banner, "BOTTOMLEFT", 0, -10)
    gridContainer:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -12, 10)
    panel.Grid = gridContainer

    local cols = 4
    local gapX = 10
    local gapY = 10
    local cardW = 206
    local cardH = 122

    local CARD_DEFAULT_BG     = { 0.16, 0.12, 0.07, 0.98 }
    local CARD_DEFAULT_BDR    = { 0.76, 0.60, 0.28, 0.95 }
    local CARD_HOVER_BG       = { 0.26, 0.19, 0.10, 1.00 }
    local CARD_HOVER_BDR      = { 1.00, 0.92, 0.55, 1.00 }
    local CARD_DARK_DEF_BG    = { 0.10, 0.12, 0.15, 0.96 }
    local CARD_DARK_DEF_BDR   = { 0.42, 0.50, 0.60, 0.92 }
    local CARD_DARK_HOV_BG    = { 0.16, 0.20, 0.26, 1.00 }
    local CARD_DARK_HOV_BDR   = { 0.65, 0.85, 1.00, 1.00 }

    local function ApplyCardDefaultVisual(btn)
        local isDark = (Prettier.GetUITheme and Prettier:GetUITheme() == "dark")
        Utils.SetBackgroundColor(btn, isDark and CARD_DARK_DEF_BG or CARD_DEFAULT_BG)
        Utils.SetBorderColor(btn, isDark and CARD_DARK_DEF_BDR or CARD_DEFAULT_BDR)
        btn.Art:SetVertexColor(0.96, 0.96, 0.98, 1.0)
        btn.ArtLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.92)
        btn.Title:SetTextColor(1.0, 0.90, 0.62, 1.0)
        btn.Sub:SetTextColor(0.80, 0.77, 0.72, 0.96)
        if btn.HoverGlow then btn.HoverGlow:Hide() end
    end

    local function ApplyCardHoverVisual(btn)
        local isDark = (Prettier.GetUITheme and Prettier:GetUITheme() == "dark")
        Utils.SetBackgroundColor(btn, isDark and CARD_DARK_HOV_BG or CARD_HOVER_BG)
        Utils.SetBorderColor(btn, isDark and CARD_DARK_HOV_BDR or CARD_HOVER_BDR)
        btn.Art:SetVertexColor(1.0, 1.0, 1.0, 1.0)
        btn.ArtLine:SetColorTexture(1.0, 0.94, 0.62, 1.0)
        btn.Title:SetTextColor(1.0, 0.98, 0.84, 1.0)
        btn.Sub:SetTextColor(0.95, 0.92, 0.85, 1.0)
        if btn.HoverGlow then btn.HoverGlow:Show() end
    end

    panel.Cards = {}
    for idx, def in ipairs(MODULE_CARDS) do
        local col = (idx - 1) % cols
        local row = math.floor((idx - 1) / cols)

        local card = CreateFrame("Button", nil, gridContainer, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        card:SetSize(cardW, cardH)
        card:SetPoint("TOPLEFT", gridContainer, "TOPLEFT", col * (cardW + gapX), -row * (cardH + gapY))
        card.def = def
        Utils.SetBackdrop(card, Media.Backdrops.Row, CARD_DEFAULT_BG, CARD_DEFAULT_BDR)

        -- Artwork Banner (top 54px)
        local art = card:CreateTexture(nil, "BACKGROUND", nil, 1)
        art:SetPoint("TOPLEFT", card, "TOPLEFT", 2, -2)
        art:SetPoint("TOPRIGHT", card, "TOPRIGHT", -2, -2)
        art:SetHeight(54)
        art:SetTexture(def.banner)
        art:SetTexCoord(0.06, 0.94, 0.10, 0.62)
        art:SetVertexColor(0.96, 0.96, 0.98, 1.0)
        card.Art = art

        local hoverGlow = card:CreateTexture(nil, "OVERLAY")
        hoverGlow:SetPoint("TOPLEFT", card, "TOPLEFT", 2, -2)
        hoverGlow:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -2, 2)
        hoverGlow:SetColorTexture(1.0, 0.84, 0.35, 0.12)
        hoverGlow:SetBlendMode("ADD")
        hoverGlow:Hide()
        card.HoverGlow = hoverGlow

        local artLine = card:CreateTexture(nil, "ARTWORK", nil, 1)
        artLine:SetPoint("TOPLEFT", art, "BOTTOMLEFT", 0, 0)
        artLine:SetPoint("TOPRIGHT", art, "BOTTOMRIGHT", 0, 0)
        artLine:SetHeight(1)
        artLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.92)
        card.ArtLine = artLine

        -- Framed Medallion Icon overlapping banner edge (no oversized black square mat)
        if def.noCrop then
            local iconBg = card:CreateTexture(nil, "ARTWORK", nil, 2)
            iconBg:SetSize(32, 32)
            iconBg:SetPoint("CENTER", card, "TOP", 0, -54)
            iconBg:SetColorTexture(0.08, 0.06, 0.04, 0.96)
            card.IconMat = iconBg
        end

        local icon = card:CreateTexture(nil, "ARTWORK", nil, 3)
        icon:SetSize(36, 36)
        icon:SetPoint("CENTER", card, "TOP", 0, -54)
        icon:SetTexture(def.icon)
        if def.noCrop then
            icon:SetTexCoord(0, 1, 0, 1)
        else
            icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
        card.Icon = icon
        card.IconBorder = Utils.ApplyIconBorder(icon, nil, 36)

        -- Title & Subtitle
        local titleFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        titleFS:SetPoint("TOPLEFT", card, "TOPLEFT", 8, -79)
        titleFS:SetPoint("TOPRIGHT", card, "TOPRIGHT", -8, -79)
        titleFS:SetJustifyH("CENTER")
        titleFS:SetWordWrap(false)
        SafeSetFont(titleFS, 12, "")
        titleFS:SetTextColor(1.0, 0.90, 0.62, 1.0)
        titleFS:SetShadowOffset(1, -1)
        titleFS:SetShadowColor(0, 0, 0, 0.95)
        card.Title = titleFS

        local subFS = card:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        subFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -4)
        subFS:SetPoint("TOPRIGHT", titleFS, "BOTTOMRIGHT", 0, -4)
        subFS:SetJustifyH("CENTER")
        subFS:SetWordWrap(false)
        SafeSetFont(subFS, 10, "")
        subFS:SetTextColor(0.80, 0.77, 0.72, 0.96)
        card.Sub = subFS

        card.ApplyDefaultVisual = ApplyCardDefaultVisual
        card:SetScript("OnEnter", function(selfBtn)
            ApplyCardHoverVisual(selfBtn)
            local AL = _G.AtlasLootJournal and _G.AtlasLootJournal.Locales or {}
            local lbl = (def.getLabel and def.getLabel(AL)) or def.id
            local desc = (def.getDesc and def.getDesc(AL)) or ""
            GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
            GameTooltip:SetText(lbl, 1, 0.82, 0)
            if desc and desc ~= "" then
                GameTooltip:AddLine(desc, 0.90, 0.90, 0.90, true)
            end
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(GetHT("CardClickHint"), 0.85, 0.85, 0.85)
            GameTooltip:Show()
        end)
        card:SetScript("OnLeave", function(selfBtn)
            GameTooltip:Hide()
            ApplyCardDefaultVisual(selfBtn)
        end)
        card:SetScript("OnClick", function()
            HomePage:OpenModule(def.id)
        end)

        panel.Cards[idx] = card
    end

    self:RefreshContent()
    return panel
end

-- =========================================================================
-- 6. Refresh Content, Theme & Locale
-- =========================================================================
function HomePage:RefreshBannerInfo()
    local panel = self.frame
    if not panel or not panel.Banner then return end
    local banner = panel.Banner

    banner.Title:SetText(GetHT("HeaderTitle"))

    local pName = (UnitName and UnitName("player")) or "Adventurer"
    local pLevel = (UnitLevel and UnitLevel("player")) or 60
    local pClass = (UnitClass and select(1, UnitClass("player"))) or ""
    local pZone = (GetRealZoneText and GetRealZoneText()) or (GetZoneText and GetZoneText()) or "Azeroth"
    if pZone == "" then pZone = "Azeroth" end
    banner.SubTitle:SetText(string.format(GetHT("PlayerInfoFmt"), pName, pLevel, pClass, pZone))

    local isOn = self:IsOpenOnShowEnabled()
    banner.OpenOnShowBtn.Label:SetText(GetHT("OpenOnShowLabel"))
    if isOn then
        banner.OpenOnShowBtn.Check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
        banner.OpenOnShowBtn.Check:SetVertexColor(0.45, 0.96, 0.55, 1.0)
        banner.OpenOnShowBtn.Label:SetTextColor(0.92, 0.90, 0.85, 1.0)
    else
        banner.OpenOnShowBtn.Check:SetTexture("Interface\\RaidFrame\\ReadyCheck-NotReady")
        banner.OpenOnShowBtn.Check:SetVertexColor(0.65, 0.65, 0.68, 0.75)
        banner.OpenOnShowBtn.Label:SetTextColor(0.65, 0.65, 0.68, 0.90)
    end

    banner.WishPill.Label:SetText(string.format(GetHT("PillWishlistFmt"), CountWishlistItems()))
    banner.QuestPill.Label:SetText(string.format(GetHT("PillQuestsFmt"), CountActiveInstanceQuestsInLog()))
end

function HomePage:RefreshContent()
    local panel = self.frame
    if not panel then return end
    self:RefreshBannerInfo()

    local AL = (_G.AtlasLootJournal and _G.AtlasLootJournal.Locales) or {}
    for _, card in ipairs(panel.Cards or {}) do
        local def = card.def
        if def then
            local lbl = (def.getLabel and def.getLabel(AL)) or def.id
            local sub = (def.subKey and Prettier.L and Prettier.L[def.subKey]) or ""
            card.Title:SetText(lbl)
            card.Sub:SetText(sub)
        end
    end
end

function HomePage:RefreshLocale()
    self:RefreshContent()
    local mainFrame = _G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.frame
    local pf = mainFrame and mainFrame.__prettierPortraitFrame
    if pf and pf.HomeButton and pf.HomeButton.Text then
        pf.HomeButton.Text:SetText("|TInterface\\Icons\\INV_Misc_Rune_01:13:13:0:-1:64:64:5:59:5:59|t " .. GetHT("HomeBtnLabel"))
    end
end

function HomePage:RefreshTheme()
    if not EnsureThemeRefs() then return end
    local panel = self.frame
    if not panel then return end
    local isDark = (Prettier.GetUITheme and Prettier:GetUITheme() == "dark")
    local panelBg = isDark and { 0.03, 0.04, 0.05, 0.98 } or { 0.06, 0.04, 0.03, 0.98 }
    Utils.SetBackdrop(panel, Media.Backdrops.Row, panelBg, Colors.Border)
    if panel.Banner then
        Utils.SetBackdrop(panel.Banner, Media.Backdrops.Row, Colors.Element, Colors.Border)
    end
    for _, card in ipairs(panel.Cards or {}) do
        if card.ApplyDefaultVisual then
            card.ApplyDefaultVisual(card)
        end
    end
end

-- =========================================================================
-- 7. Show / Hide / Toggle Lifecycle
-- =========================================================================
function HomePage:IsShown()
    return (self.frame and self.frame:IsShown()) or false
end

function HomePage:Show()
    if not EnsureThemeRefs() then return end
    local panel = self:Create()
    if not panel then return end

    -- Close any open Set / ExtraItemFrame popup overlay
    local AtlasLoot = _G.AtlasLootJournal
    if AtlasLoot and AtlasLoot.Button and AtlasLoot.Button.ExtraItemFrame_ClearFrame then
        AtlasLoot.Button:ExtraItemFrame_ClearFrame()
    end

    -- Hide any active custom modules cleanly
    if Prettier.LevelZones and Prettier.LevelZones:IsShown() then Prettier.LevelZones:Hide() end
    if Prettier.Resources and Prettier.Resources:IsShown() then Prettier.Resources:Hide() end
    if Prettier.Trainers and Prettier.Trainers:IsShown() then Prettier.Trainers:Hide() end
    if Prettier.Vendors and Prettier.Vendors:IsShown() then Prettier.Vendors:Hide() end
    if Prettier.GearSearch and Prettier.GearSearch:IsShown() then Prettier.GearSearch:Hide() end
    if Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown() then Prettier.QuestBrowser:Hide() end
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then Prettier.MapFrame:Hide() end
    if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then Prettier.QuestFrame:Hide() end
    if Prettier.CraftingSpecs and Prettier.CraftingSpecs:IsShown() then Prettier.CraftingSpecs:Hide() end

    self:RefreshTheme()
    self:RefreshContent()
    panel:Show()
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility(true)
    end
    if Prettier.UpdateNavBackButton then
        Prettier:UpdateNavBackButton()
    end
end

function HomePage:Hide()
    if not self:IsShown() then return end
    if self.frame then
        self.frame:Hide()
    end
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility()
    end
end

function HomePage:Toggle()
    if self:IsShown() then
        self:Hide()
    else
        self:Show()
    end
end

function Prettier:SkinHomePage()
    if Prettier.HomePage then
        Prettier.HomePage:Create()
        Prettier.HomePage:RefreshTheme()
        Prettier.HomePage:RefreshLocale()
    end
end
