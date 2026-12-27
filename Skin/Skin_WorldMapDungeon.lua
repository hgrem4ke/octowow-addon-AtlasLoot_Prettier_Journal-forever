-- Atlasloot Classic Forever Prettier - Custom WorldMap Dungeon Detail View
-- Replaces/upgrades the WorldMap dungeon view (standalone & OpenMap) with interactive boss pins,
-- clean patched dungeon maps, boss portraits, live boss loot tables, and localized dungeon quests.
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local WMD = {}
Prettier.WorldMapDungeon = WMD

local HEAD_H = 38
local SIDE_W = 320
local FOOTER_H = 42

local QUALITY_COLORS = {
    [0] = { 0.62, 0.62, 0.62, "ff9d9d9d" },
    [1] = { 1.00, 1.00, 1.00, "ffffffff" },
    [2] = { 0.12, 1.00, 0.00, "ff1eff00" },
    [3] = { 0.00, 0.44, 0.87, "ff0070dd" },
    [4] = { 0.64, 0.21, 0.93, "ffa335ee" },
    [5] = { 1.00, 0.50, 0.00, "ffff8000" },
    [6] = { 0.90, 0.80, 0.50, "ffe6cc80" },
}

local EQUIP_LOC_NAMES = {
    INVTYPE_HEAD           = _G.INVTYPE_HEAD or "Head",
    INVTYPE_NECK           = _G.INVTYPE_NECK or "Neck",
    INVTYPE_SHOULDER       = _G.INVTYPE_SHOULDER or "Shoulder",
    INVTYPE_BODY           = _G.INVTYPE_BODY or "Shirt",
    INVTYPE_CHEST          = _G.INVTYPE_CHEST or "Chest",
    INVTYPE_ROBE           = _G.INVTYPE_ROBE or "Chest",
    INVTYPE_WAIST          = _G.INVTYPE_WAIST or "Waist",
    INVTYPE_LEGS           = _G.INVTYPE_LEGS or "Legs",
    INVTYPE_FEET           = _G.INVTYPE_FEET or "Feet",
    INVTYPE_WRIST          = _G.INVTYPE_WRIST or "Wrist",
    INVTYPE_HAND           = _G.INVTYPE_HAND or "Hands",
    INVTYPE_FINGER         = _G.INVTYPE_FINGER or "Finger",
    INVTYPE_TRINKET        = _G.INVTYPE_TRINKET or "Trinket",
    INVTYPE_CLOAK          = _G.INVTYPE_CLOAK or "Back",
    INVTYPE_WEAPON         = _G.INVTYPE_WEAPON or "One-Hand",
    INVTYPE_SHIELD         = _G.INVTYPE_SHIELD or "Off Hand",
    INVTYPE_2HWEAPON       = _G.INVTYPE_2HWEAPON or "Two-Hand",
    INVTYPE_WEAPONMAINHAND = _G.INVTYPE_WEAPONMAINHAND or "Main Hand",
    INVTYPE_WEAPONOFFHAND  = _G.INVTYPE_WEAPONOFFHAND or "Off Hand",
    INVTYPE_HOLDABLE       = _G.INVTYPE_HOLDABLE or "Held In Off-hand",
    INVTYPE_RANGED         = _G.INVTYPE_RANGED or "Ranged",
    INVTYPE_THROWN         = _G.INVTYPE_THROWN or "Thrown",
    INVTYPE_RANGEDRIGHT    = _G.INVTYPE_RANGEDRIGHT or "Ranged",
    INVTYPE_RELIC          = _G.INVTYPE_RELIC or "Relic",
    INVTYPE_TABARD         = _G.INVTYPE_TABARD or "Tabard",
    INVTYPE_BAG            = _G.INVTYPE_BAG or "Bag",
}

local ROUNDED_BACKDROP = {
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 12,
    edgeSize = 12,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
}

local ROUNDED_SMALL_BACKDROP = {
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 10,
    edgeSize = 10,
    insets = { left = 2, right = 2, top = 2, bottom = 2 },
}

local function ApplyRoundedBox(frame, small, bgR, bgG, bgB, bgA, brR, brG, brB, brA)
    if not frame.SetBackdrop and _G.BackdropTemplateMixin then
        Mixin(frame, _G.BackdropTemplateMixin)
        if frame.OnBackdropLoaded then
            pcall(frame.OnBackdropLoaded, frame)
        end
    end
    if frame.SetBackdrop then
        frame:SetBackdrop(small and ROUNDED_SMALL_BACKDROP or ROUNDED_BACKDROP)
        frame:SetBackdropColor(bgR or 0.10, bgG or 0.08, bgB or 0.06, bgA or 0.94)
        frame:SetBackdropBorderColor(brR or 0.62, brG or 0.49, brB or 0.24, brA or 0.92)
    end
end

local function SafeSetFont(fs, size, flags)
    if not fs or not fs.GetFont then return end
    local fontPath = fs:GetFont() or _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    pcall(fs.SetFont, fs, fontPath, size or 12, flags or "")
end

local function SafeGetItemInfo(itemID)
    if not itemID then return nil end
    local fnGetInfo = (_G.C_Item and _G.C_Item.GetItemInfo) or _G.GetItemInfo
    if fnGetInfo then
        local itemName, itemLink, itemQuality, itemLevel, itemMinLevel, itemType, itemSubType, itemStackCount, itemEquipLoc, itemTexture = fnGetInfo(itemID)
        if itemName then
            return itemName, itemLink, itemQuality, itemLevel, itemMinLevel, itemType, itemSubType, itemStackCount, itemEquipLoc, itemTexture
        end
    end
    if _G.C_Item and _G.C_Item.RequestLoadItemDataByID then
        pcall(_G.C_Item.RequestLoadItemDataByID, itemID)
    end
    return nil
end

local function GetLocalizedUI(key, deText, enText)
    local L = Prettier.L
    if L and L[key] and L[key] ~= key then return L[key] end
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    if loc == "deDE" then return deText end
    return enText
end

local function GetInstanceDisplayInfo(dataID, iniTab)
    local rawName = (iniTab and iniTab.GetName and iniTab:GetName()) or (iniTab and iniTab.name) or tostring(dataID or "")
    local cleanName, levelBadge = rawName, nil
    if Prettier.ParseDropDownEntryName then
        cleanName, levelBadge = Prettier:ParseDropDownEntryName(rawName, dataID)
    end
    -- Strip any remaining "(xx - yy)" or colored level range from cleanName so it never duplicates levelBadge
    if type(cleanName) == "string" then
        cleanName = cleanName:gsub("%s*|c%x%x%x%x%x%x%x%x%(%d+%s*%-%s*[^%)]+%)%|r", "")
        cleanName = cleanName:gsub("%s*%(%s*|c%x%x%x%x%x%x%x%x%d+|r%s*%-%s*|c%x%x%x%x%x%x%x%x%d+|r%s*%)", "")
        cleanName = cleanName:gsub("%s*%(%d+%s*%-%s*%d+%)", "")
        cleanName = cleanName:match("^%s*(.-)%s*$") or cleanName
    end
    if not levelBadge and iniTab and iniTab.LevelRange then
        local lr = iniTab.LevelRange
        local lo, hi = lr[2] or lr[1], lr[3] or lr[2]
        if lo and hi then
            levelBadge = string.format("|cffffd100(%d - %d)|r", lo, hi)
        end
    end
    return cleanName, levelBadge
end

local function CreateRoundedActionButton(parent, width, height, text, iconPath)
    local btn = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetSize(width or 120, height or 26)
    btn:RegisterForClicks("AnyUp")
    ApplyRoundedBox(btn, true, 0.13, 0.10, 0.06, 0.96, 0.76, 0.60, 0.26, 0.95)

    local sheen = btn:CreateTexture(nil, "BACKGROUND", nil, 1)
    sheen:SetPoint("TOPLEFT", btn, "TOPLEFT", 3, -3)
    sheen:SetPoint("TOPRIGHT", btn, "TOPRIGHT", -3, -3)
    sheen:SetHeight(math.floor((height or 26) * 0.42))
    sheen:SetColorTexture(0.95, 0.78, 0.30, 0.10)
    btn.sheen = sheen

    if iconPath then
        local ic = btn:CreateTexture(nil, "ARTWORK")
        ic:SetSize(14, 14)
        ic:SetPoint("LEFT", btn, "LEFT", 8, 0)
        ic:SetTexture(iconPath)
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        btn.icon = ic
    end

    local lbl = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    if btn.icon then
        lbl:SetPoint("LEFT", btn.icon, "RIGHT", 6, 0)
        lbl:SetJustifyH("LEFT")
    else
        lbl:SetPoint("CENTER", 0, 0)
        lbl:SetJustifyH("CENTER")
    end
    lbl:SetWordWrap(false)
    lbl:SetTextColor(1.0, 0.85, 0.22)
    lbl:SetText(text or "")
    btn.label = lbl

    function btn:AutoFitWidth(minW, padRight)
        local rPad = padRight or 8
        local tw = (self.label.GetUnboundedStringWidth and self.label:GetUnboundedStringWidth()) or self.label:GetStringWidth() or 0
        if tw <= 0 and self.label:GetText() then
            tw = string.len(self.label:GetText()) * 6.5
        end
        local extra = self.icon and (8 + 14 + 6 + rPad) or (rPad * 2)
        self:SetWidth(math.max(minW or 0, math.ceil(tw + extra)))
    end
    btn:AutoFitWidth(0, 8)
    btn:HookScript("OnShow", function(self)
        self:AutoFitWidth(self.__minFitW or 0, self.__padRight or 8)
    end)

    btn:SetScript("OnEnter", function(self)
        ApplyRoundedBox(self, true, 0.24, 0.18, 0.10, 0.98, 1.00, 0.86, 0.25, 1.00)
        self.sheen:SetColorTexture(1.0, 0.85, 0.30, 0.18)
        self.label:SetTextColor(1.0, 0.97, 0.76)
        if self.tooltipTitle then
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(self.tooltipTitle, 1, 0.82, 0)
            if self.tooltipText then
                GameTooltip:AddLine(self.tooltipText, 0.85, 0.85, 0.88, true)
            end
            GameTooltip:Show()
        end
    end)
    btn:SetScript("OnLeave", function(self)
        ApplyRoundedBox(self, true, 0.13, 0.10, 0.06, 0.96, 0.76, 0.60, 0.26, 0.95)
        self.sheen:SetColorTexture(0.95, 0.78, 0.30, 0.10)
        self.label:SetTextColor(1.0, 0.85, 0.22)
        GameTooltip:Hide()
    end)

    return btn
end

-- =========================================================================
-- State & Core Frame Creation
-- =========================================================================
WMD.dataID = nil
WMD.currentFloor = 1
WMD.selectedBossIdx = 1
WMD.activeTab = "bosses" -- "bosses" | "loot" | "quests" | "floors"
WMD.questFactionFilter = "all"
WMD.zoom = 1
WMD.panX = 0
WMD.panY = 0
WMD.userChoseWorldMap = false
WMD.bannerDismissedForKey = nil

function WMD:IsBannerEnabled()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    return not (db and db.showWorldMapDungeonBanner == false)
end

function WMD:EnsureFrames()
    local worldMap = _G["WorldMapFrame"]
    if not worldMap or not worldMap.ScrollContainer then return nil end
    local sc = worldMap.ScrollContainer

    if self.mainView and self.sidePanel and self.worldMapBanner then
        return self.mainView, self.sidePanel, self.worldMapBanner
    end

    -- 1. Floating Banner on the WorldMap (shown when inside a dungeon and viewing the WorldMap,
    --    or when the user switched from Dungeon View to WorldMap so they can jump right back!)
    local banner = CreateFrame("Button", "AtlasLootPrettier_WorldMapDungeonBanner", sc, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    banner:SetSize(330, 32)
    banner:SetPoint("TOP", sc, "TOP", 0, -10)
    banner:SetFrameStrata("DIALOG")
    banner:SetFrameLevel(math.min((sc:GetFrameLevel() or 10) + 9500, 9900))
    ApplyRoundedBox(banner, false, 0.10, 0.08, 0.05, 0.96, 0.85, 0.68, 0.28, 0.98)
    banner:Hide()

    local bSheen = banner:CreateTexture(nil, "BACKGROUND", nil, 1)
    bSheen:SetPoint("TOPLEFT", 4, -4)
    bSheen:SetPoint("TOPRIGHT", -4, -4)
    bSheen:SetHeight(13)
    bSheen:SetColorTexture(1.0, 0.85, 0.30, 0.12)
    banner.sheen = bSheen

    local bIconWrap = CreateFrame("Frame", nil, banner, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    bIconWrap:SetSize(22, 22)
    bIconWrap:SetPoint("LEFT", banner, "LEFT", 7, 0)
    ApplyRoundedBox(bIconWrap, true, 0.04, 0.03, 0.02, 1.0, 0.82, 0.66, 0.30, 0.95)
    local bIcon = bIconWrap:CreateTexture(nil, "ARTWORK")
    bIcon:SetPoint("TOPLEFT", 2, -2)
    bIcon:SetPoint("BOTTOMRIGHT", -2, 2)
    bIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    banner.icon = bIcon

    local bClose = CreateFrame("Button", nil, banner)
    bClose:SetSize(20, 20)
    bClose:SetPoint("RIGHT", banner, "RIGHT", -6, 0)
    bClose:SetFrameLevel(banner:GetFrameLevel() + 2)
    local bCloseBg = bClose:CreateTexture(nil, "BACKGROUND")
    bCloseBg:SetAllPoints()
    bCloseBg:SetColorTexture(1.0, 0.82, 0.25, 0.0)
    bClose.bg = bCloseBg
    local bCloseText = bClose:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    bCloseText:SetPoint("CENTER", 0, 1)
    bCloseText:SetText("×")
    bCloseText:SetTextColor(0.82, 0.72, 0.45)
    bClose.label = bCloseText
    bClose:SetScript("OnEnter", function(self)
        self.bg:SetColorTexture(0.85, 0.22, 0.18, 0.40)
        self.label:SetTextColor(1.0, 1.0, 1.0)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(GetLocalizedUI("WMD_BannerCloseTitle", "Banner ausblenden", "Hide Banner"), 1, 0.82, 0)
        GameTooltip:AddLine(GetLocalizedUI("WMD_BannerCloseSub", "Blendet dieses Banner aus. Kann in den Optionen dauerhaft deaktiviert werden.", "Hides this banner. Can be permanently disabled in Options."), 0.85, 0.85, 0.88, true)
        GameTooltip:Show()
    end)
    bClose:SetScript("OnLeave", function(self)
        self.bg:SetColorTexture(1.0, 0.82, 0.25, 0.0)
        self.label:SetTextColor(0.82, 0.72, 0.45)
        GameTooltip:Hide()
    end)
    bClose:SetScript("OnClick", function()
        WMD.bannerDismissedForKey = banner.dataID or true
        WMD.lastOpenedDataID = nil
        banner:Hide()
        GameTooltip:Hide()
    end)
    banner.closeBtn = bClose

    local bText = banner:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    bText:SetPoint("LEFT", bIconWrap, "RIGHT", 7, 0)
    bText:SetPoint("RIGHT", bClose, "LEFT", -4, 0)
    bText:SetJustifyH("LEFT")
    bText:SetWordWrap(false)
    bText:SetTextColor(1.0, 0.86, 0.25)
    banner.label = bText

    banner:SetScript("OnEnter", function(self)
        ApplyRoundedBox(self, false, 0.22, 0.16, 0.09, 0.98, 1.0, 0.86, 0.28, 1.0)
        self.label:SetTextColor(1.0, 0.97, 0.78)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(GetLocalizedUI("WMD_BannerTipTitle", "Dungeon-Detailansicht öffnen", "Open Dungeon Detail View"), 1, 0.82, 0)
        GameTooltip:AddLine(GetLocalizedUI("WMD_BannerTipSub", "Klicken, um wieder zur interaktiven Dungeonkarte mit Boss-Pins, Beute und Quests zu wechseln.", "Click to switch back to the interactive dungeon map with boss pins, loot, and quests."), 0.85, 0.85, 0.88, true)
        GameTooltip:Show()
    end)
    banner:SetScript("OnLeave", function(self)
        ApplyRoundedBox(self, false, 0.10, 0.08, 0.05, 0.96, 0.85, 0.68, 0.28, 0.98)
        self.label:SetTextColor(1.0, 0.86, 0.25)
        GameTooltip:Hide()
    end)
    banner:SetScript("OnClick", function(self)
        local targetID = self.dataID or (Prettier.GetCurrentPlayerInstanceKey and Prettier:GetCurrentPlayerInstanceKey())
        if targetID then
            WMD.userChoseWorldMap = false
            WMD:Open(targetID)
        end
    end)
    self.worldMapBanner = banner

    -- 2. Main Dungeon Map View (covers WorldMapFrame.ScrollContainer)
    local mainView = CreateFrame("Frame", "AtlasLootPrettier_WorldMapDungeonView", sc, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mainView:SetAllPoints(sc)
    mainView:SetFrameLevel(math.min((sc:GetFrameLevel() or 10) + 9000, 9850))
    mainView:EnableMouse(true)
    mainView:EnableMouseWheel(true)
    if mainView.SetClipsChildren then mainView:SetClipsChildren(true) end
    mainView:Hide()

    local bg = mainView:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0.05, 0.04, 0.03, 0.97)

    -- Top Header Bar inside mainView
    local topBar = CreateFrame("Frame", nil, mainView, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    topBar:SetPoint("TOPLEFT", 0, 0)
    topBar:SetPoint("TOPRIGHT", 0, 0)
    topBar:SetHeight(HEAD_H)
    topBar:SetFrameLevel(mainView:GetFrameLevel() + 30)
    topBar:EnableMouse(true)
    local topBg = topBar:CreateTexture(nil, "BACKGROUND")
    topBg:SetAllPoints()
    topBg:SetColorTexture(0.09, 0.07, 0.05, 0.98)
    local topRule = topBar:CreateTexture(nil, "ARTWORK")
    topRule:SetPoint("BOTTOMLEFT")
    topRule:SetPoint("BOTTOMRIGHT")
    topRule:SetHeight(1)
    topRule:SetColorTexture(0.68, 0.52, 0.26, 0.90)
    mainView.topBar = topBar

    -- Left: Dungeon Icon + Title + Level Badge
    local instIconWrap = CreateFrame("Frame", nil, topBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    instIconWrap:SetSize(24, 24)
    instIconWrap:SetPoint("LEFT", topBar, "LEFT", 10, 0)
    ApplyRoundedBox(instIconWrap, true, 0.04, 0.03, 0.02, 1.0, 0.82, 0.66, 0.30, 0.95)
    local instIcon = instIconWrap:CreateTexture(nil, "ARTWORK")
    instIcon:SetPoint("TOPLEFT", 2, -2)
    instIcon:SetPoint("BOTTOMRIGHT", -2, 2)
    instIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    mainView.instIcon = instIcon

    local instTitle = topBar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    instTitle:SetPoint("LEFT", instIconWrap, "RIGHT", 8, 0)
    SafeSetFont(instTitle, 14, "OUTLINE")
    instTitle:SetTextColor(1.0, 0.84, 0.20)
    mainView.instTitle = instTitle

    -- Center: Multi-floor switcher buttons container
    local floorBar = CreateFrame("Frame", nil, topBar)
    floorBar:SetSize(260, 26)
    floorBar:SetPoint("CENTER", topBar, "CENTER", -40, 0)
    mainView.floorBar = floorBar
    mainView.floorBtns = {}

    -- Right: "Weltkarte anzeigen" Button, "Im Journal öffnen" Button
    local worldMapBtn = CreateRoundedActionButton(
        topBar,
        88,
        26,
        GetLocalizedUI("WMD_ShowWorldMap", "Weltkarte", "World Map"),
        "Interface\\Icons\\INV_Misc_Map02"
    )
    worldMapBtn.__minFitW = 0
    worldMapBtn.__padRight = 8
    worldMapBtn:AutoFitWidth(0, 8)
    worldMapBtn:SetPoint("RIGHT", topBar, "RIGHT", -8, 0)
    worldMapBtn.tooltipTitle = GetLocalizedUI("WMD_ShowWorldMapTitle", "Zur Weltkarte wechseln", "Switch to World Map")
    worldMapBtn.tooltipText = GetLocalizedUI("WMD_ShowWorldMapDesc", "Blendet die Dungeon-Detailansicht aus und zeigt die normale Weltkarte (oder Rechtsklick auf die Karte).", "Hides the dungeon detail view and shows the normal World Map (or right-click the map).")
    worldMapBtn:SetScript("OnClick", function()
        WMD:SwitchToWorldMap()
    end)
    mainView.worldMapBtn = worldMapBtn

    local openJournalTopBtn = CreateRoundedActionButton(
        topBar,
        130,
        26,
        GetLocalizedUI("WMD_OpenJournalTop", "AtlasLoot Prettier", "AtlasLoot Prettier"),
        "Interface\\Icons\\INV_Box_01"
    )
    openJournalTopBtn.__minFitW = 0
    openJournalTopBtn.__padRight = 8
    openJournalTopBtn:AutoFitWidth(0, 8)
    openJournalTopBtn:SetPoint("RIGHT", worldMapBtn, "LEFT", -6, 0)
    openJournalTopBtn.tooltipTitle = "AtlasLoot Prettier Journal"
    openJournalTopBtn.tooltipText = GetLocalizedUI("WMD_OpenJournalTopDesc", "Öffnet diesen Dungeon direkt im großen AtlasLoot Prettier Journal (inkl. 3D-Modelle, BiS & Wunschliste).", "Opens this dungeon directly in the full AtlasLoot Prettier Journal (including 3D models, BiS & Wishlist).")
    openJournalTopBtn:SetScript("OnClick", function()
        local mode = (WMD.activeTab == "quests") and "quests" or "items"
        Prettier:OpenInstanceFromWorldMap(WMD.dataID, mode, WMD.selectedBossIdx)
    end)
    mainView.openJournalTopBtn = openJournalTopBtn

    -- Clipped Map Viewport below topBar
    local port = CreateFrame("Frame", nil, mainView)
    port:SetPoint("TOPLEFT", mainView, "TOPLEFT", 0, -HEAD_H)
    port:SetPoint("BOTTOMRIGHT", mainView, "BOTTOMRIGHT", 0, 0)
    if port.SetClipsChildren then port:SetClipsChildren(true) end
    mainView.port = port

    local holder = CreateFrame("Frame", nil, port)
    holder:SetPoint("CENTER", port, "CENTER", 0, 0)
    if holder.SetClipsChildren then holder:SetClipsChildren(true) end
    mainView.holder = holder
    mainView.tiles = {}
    mainView.bossPins = {}
    mainView.entrances = {}
    mainView.transitions = {}

    -- Bottom-left hint on map canvas
    local mapHint = port:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    mapHint:SetPoint("BOTTOMLEFT", port, "BOTTOMLEFT", 10, 8)
    SafeSetFont(mapHint, 11, "OUTLINE")
    mapHint:SetTextColor(0.80, 0.78, 0.72, 0.90)
    mapHint:SetText(GetLocalizedUI("WMD_MapHint", "Mausrad: Zoom  •  Ziehen: Bewegen  •  Pin-Klick: Boss-Beute  •  Rechtsklick: Zur Weltkarte", "Scroll: Zoom  •  Drag: Pan  •  Click Pin: Boss Loot  •  Right-Click: World Map"))
    mainView.mapHint = mapHint

    -- Map Zoom & Pan Interaction
    mainView:SetScript("OnMouseWheel", function(_, delta)
        local oldZoom = self.zoom or 1
        local newZoom = math.max(1, math.min(3.5, oldZoom * (delta > 0 and 1.22 or 0.82)))
        if math.abs(newZoom - oldZoom) < 0.001 then return end

        local scale = port:GetEffectiveScale()
        local cx, cy = GetCursorPosition()
        local left, bottom = port:GetLeft() or 0, port:GetBottom() or 0
        local mx = cx / scale - left - (port:GetWidth() or 0) / 2
        local my = cy / scale - bottom - (port:GetHeight() or 0) / 2
        local ratio = newZoom / oldZoom
        self.panX = mx - (mx - (self.panX or 0)) * ratio
        self.panY = my - (my - (self.panY or 0)) * ratio
        if newZoom <= 1.001 then
            self.panX, self.panY = 0, 0
        end
        self.zoom = newZoom
        self:RenderMap(self.currentFloor, true)
    end)

    local function StopDrag(f)
        if not f.__dragStart then return end
        f.__dragStart = nil
        f:SetScript("OnUpdate", nil)
        if ResetCursor then pcall(ResetCursor) end
    end

    local function DragOnUpdate(f)
        local d = f.__dragStart
        if not d then
            f:SetScript("OnUpdate", nil)
            return
        end
        if not IsMouseButtonDown("LeftButton") then
            StopDrag(f)
            return
        end
        local scale = port:GetEffectiveScale()
        local cx, cy = GetCursorPosition()
        self.panX = d.px + (cx / scale - d.x)
        self.panY = d.py + (cy / scale - d.y)
        self:PositionHolder()
    end

    mainView:SetScript("OnMouseDown", function(f, button)
        if button == "RightButton" then
            if (self.zoom or 1) > 1.001 then
                self.zoom, self.panX, self.panY = 1, 0, 0
                self:RenderMap(self.currentFloor, true)
            else
                self:SwitchToWorldMap()
            end
            return
        end
        if button ~= "LeftButton" then return end
        local scale = port:GetEffectiveScale()
        local cx, cy = GetCursorPosition()
        f.__dragStart = {
            x = cx / scale,
            y = cy / scale,
            px = self.panX or 0,
            py = self.panY or 0,
        }
        f:SetScript("OnUpdate", DragOnUpdate)
        if SetCursor then pcall(SetCursor, "Interface\\CURSOR\\UI-Cursor-Move") end
    end)

    mainView:SetScript("OnMouseUp", function(f, button)
        if button == "LeftButton" then StopDrag(f) end
    end)
    mainView:HookScript("OnHide", function(f)
        StopDrag(f)
        f:SetScript("OnUpdate", nil)
    end)

    port:SetScript("OnSizeChanged", function()
        if mainView:IsShown() then
            self:RenderMap(self.currentFloor, true)
        end
    end)

    -- 3. Right-Hand Side Panel (docked in WorldMapFrame.QuestLog or right edge of mainView)
    local sidePanel = CreateFrame("Frame", "AtlasLootPrettier_WorldMapDungeonSide", worldMap, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    sidePanel:SetWidth(SIDE_W)
    sidePanel:EnableMouse(true)
    sidePanel:EnableMouseWheel(true)
    sidePanel:Hide()

    local sideBg = sidePanel:CreateTexture(nil, "BACKGROUND", nil, -8)
    sideBg:SetAllPoints()
    sideBg:SetColorTexture(0.06, 0.05, 0.04, 0.98)

    local sideBorder = CreateFrame("Frame", nil, sidePanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    sideBorder:SetPoint("TOPLEFT", 0, 0)
    sideBorder:SetPoint("BOTTOMRIGHT", 0, 0)
    ApplyRoundedBox(sideBorder, false, 0.07, 0.06, 0.05, 0.96, 0.66, 0.50, 0.25, 0.90)
    sidePanel.borderBox = sideBorder

    -- Side Panel Header: Title + Level Range
    local sTitle = sideBorder:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    sTitle:SetPoint("TOPLEFT", 10, -9)
    sTitle:SetJustifyH("LEFT")
    sTitle:SetWordWrap(false)
    SafeSetFont(sTitle, 14, "OUTLINE")
    sTitle:SetTextColor(1.0, 0.84, 0.20)
    sidePanel.title = sTitle

    local sSub = sideBorder:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    sSub:SetPoint("TOPRIGHT", -10, -11)
    sSub:SetJustifyH("RIGHT")
    SafeSetFont(sSub, 11, "")
    sidePanel.sub = sSub
    sTitle:SetPoint("RIGHT", sSub, "LEFT", -6, 0)

    -- Segmented Tab Bar: Bosse | Beute | Quests | Etagen
    local tabBar = CreateFrame("Frame", nil, sideBorder)
    tabBar:SetPoint("TOPLEFT", 8, -32)
    tabBar:SetPoint("TOPRIGHT", -8, -32)
    tabBar:SetHeight(26)
    sidePanel.tabBar = tabBar
    sidePanel.tabs = {}

    local tabDefs = {
        { key = "bosses", label = GetLocalizedUI("WMD_TabBosses", "Bosse", "Bosses"),  icon = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull" },
        { key = "loot",   label = GetLocalizedUI("WMD_TabLoot",   "Beute", "Loot"),    icon = "Interface\\Icons\\INV_Misc_Bag_10" },
        { key = "quests", label = GetLocalizedUI("WMD_TabQuests", "Quests", "Quests"), icon = "Interface\\GossipFrame\\AvailableQuestIcon" },
        { key = "floors", label = GetLocalizedUI("WMD_TabFloors", "Ebenen", "Floors"), icon = "Interface\\Icons\\INV_Misc_Map02" },
    }

    for i, td in ipairs(tabDefs) do
        local tb = CreateFrame("Button", nil, tabBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        tb:SetHeight(24)
        tb.key = td.key
        tb.baseLabel = td.label
        tb.iconPath = td.icon
        ApplyRoundedBox(tb, true, 0.12, 0.10, 0.07, 0.95, 0.50, 0.38, 0.18, 0.85)

        local lbl = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        lbl:SetPoint("CENTER", 0, 0)
        lbl:SetWordWrap(false)
        SafeSetFont(lbl, 11, "")
        tb.label = lbl

        tb:SetScript("OnClick", function(btn)
            if PlaySound and SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB then
                PlaySound(SOUNDKIT.IG_CHARACTER_INFO_TAB)
            end
            self.activeTab = btn.key
            self:RefreshSidePanel()
        end)
        tb:SetScript("OnEnter", function(btn)
            if self.activeTab ~= btn.key then
                ApplyRoundedBox(btn, true, 0.20, 0.16, 0.10, 0.98, 0.85, 0.68, 0.28, 0.95)
            end
        end)
        tb:SetScript("OnLeave", function(btn)
            if self.activeTab ~= btn.key then
                ApplyRoundedBox(btn, true, 0.12, 0.10, 0.07, 0.95, 0.50, 0.38, 0.18, 0.85)
            end
        end)
        sidePanel.tabs[i] = tb
    end

    local tabRule = sideBorder:CreateTexture(nil, "ARTWORK")
    tabRule:SetPoint("TOPLEFT", 8, -58)
    tabRule:SetPoint("TOPRIGHT", -8, -58)
    tabRule:SetHeight(1)
    tabRule:SetColorTexture(0.66, 0.49, 0.28, 0.55)

    -- Optional Sub-Header Bar (used in "Beute" tab for Boss Selector `< 1. Boss >` and in "Quests" tab for Faction Filter)
    local subBar = CreateFrame("Frame", nil, sideBorder, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    subBar:SetPoint("TOPLEFT", 8, -61)
    subBar:SetPoint("TOPRIGHT", -8, -61)
    subBar:SetHeight(30)
    ApplyRoundedBox(subBar, true, 0.11, 0.09, 0.06, 0.95, 0.55, 0.42, 0.20, 0.85)
    subBar:Hide()
    sidePanel.subBar = subBar

    -- Boss Selector widgets inside subBar (for "Beute" tab)
    local prevBossBtn = CreateFrame("Button", nil, subBar)
    prevBossBtn:SetSize(22, 22)
    prevBossBtn:SetPoint("LEFT", subBar, "LEFT", 4, 0)
    prevBossBtn:SetNormalTexture("Interface\\Buttons\\UI-SpellbookIcon-PrevPage-Up")
    prevBossBtn:SetPushedTexture("Interface\\Buttons\\UI-SpellbookIcon-PrevPage-Down")
    prevBossBtn:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    prevBossBtn:SetScript("OnClick", function()
        self:StepSelectedBoss(-1)
    end)
    subBar.prevBossBtn = prevBossBtn

    local nextBossBtn = CreateFrame("Button", nil, subBar)
    nextBossBtn:SetSize(22, 22)
    nextBossBtn:SetPoint("RIGHT", subBar, "RIGHT", -4, 0)
    nextBossBtn:SetNormalTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
    nextBossBtn:SetPushedTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Down")
    nextBossBtn:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    nextBossBtn:SetScript("OnClick", function()
        self:StepSelectedBoss(1)
    end)
    subBar.nextBossBtn = nextBossBtn

    local bossSelIcon = subBar:CreateTexture(nil, "ARTWORK")
    bossSelIcon:SetSize(20, 20)
    bossSelIcon:SetPoint("LEFT", prevBossBtn, "RIGHT", 4, 0)
    subBar.bossSelIcon = bossSelIcon

    local bossSelText = subBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    bossSelText:SetPoint("LEFT", bossSelIcon, "RIGHT", 6, 0)
    bossSelText:SetPoint("RIGHT", nextBossBtn, "LEFT", -4, 0)
    bossSelText:SetJustifyH("LEFT")
    bossSelText:SetWordWrap(false)
    SafeSetFont(bossSelText, 12, "")
    bossSelText:SetTextColor(1.0, 0.85, 0.25)
    subBar.bossSelText = bossSelText

    -- ScrollFrame for rows (clean slim scrollbar on outer right edge, auto-hidden when not needed)
    local scroll = CreateFrame("ScrollFrame", "AtlasLootPrettier_WMD_ScrollFrame", sideBorder, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 8, -64)
    scroll:SetPoint("BOTTOMRIGHT", -8, FOOTER_H + 6)

    local sb = scroll.ScrollBar or _G["AtlasLootPrettier_WMD_ScrollFrameScrollBar"]
    if sb then
        scroll.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(6)
        if Utils and Utils.SkinScrollBar then
            Utils.SkinScrollBar(sb)
        end
        sb:Hide()
    end

    scroll:HookScript("OnScrollRangeChanged", function(sf, _, yrange)
        local bar = sf.ScrollBar
        if not bar then return end
        yrange = yrange or sf:GetVerticalScrollRange() or 0
        if sf.__needsScroll and yrange > 1 then
            bar:Show()
        else
            sf:SetVerticalScroll(0)
            bar:Hide()
        end
    end)

    local child = CreateFrame("Frame", nil, scroll)
    child:SetWidth(SIDE_W - 16)
    child:SetHeight(1)
    scroll:SetScrollChild(child)
    sidePanel.scroll = scroll
    sidePanel.child = child
    sidePanel.bossRows = {}
    sidePanel.lootRows = {}
    sidePanel.questRows = {}
    sidePanel.floorRows = {}

    -- Sticky Bottom Button: "In AtlasLoot Prettier öffnen"
    if Prettier.CreatePrettierOpenButton then
        local footerBtn = Prettier:CreatePrettierOpenButton(sideBorder, SIDE_W - 16, 30)
        footerBtn:SetPoint("BOTTOMLEFT", sideBorder, "BOTTOMLEFT", 8, 7)
        footerBtn:SetPoint("BOTTOMRIGHT", sideBorder, "BOTTOMRIGHT", -8, 7)
        sidePanel.footerBtn = footerBtn
    end

    self.mainView = mainView
    self.sidePanel = sidePanel

    -- Listen for item info loads and quest log changes to live-refresh rows
    if not self.itemEventFrame then
        local ef = CreateFrame("Frame")
        ef:RegisterEvent("GET_ITEM_INFO_RECEIVED")
        ef:RegisterEvent("QUEST_LOG_UPDATE")
        ef:SetScript("OnEvent", function()
            if self.sidePanel and self.sidePanel:IsShown() and (self.activeTab == "loot" or self.activeTab == "quests") then
                if not self.__pendingItemRefresh and C_Timer and C_Timer.After then
                    self.__pendingItemRefresh = true
                    C_Timer.After(0.12, function()
                        self.__pendingItemRefresh = false
                        if self.sidePanel and self.sidePanel:IsShown() then
                            self:RefreshSidePanel()
                        end
                    end)
                end
            end
        end)
        self.itemEventFrame = ef
    end

    return mainView, sidePanel, banner
end

-- =========================================================================
-- Layout & Docking Management
-- =========================================================================
function WMD:DockPanels()
    local worldMap = _G["WorldMapFrame"]
    if not worldMap or not worldMap.ScrollContainer then return end
    local sc = worldMap.ScrollContainer
    local mainView, sidePanel = self:EnsureFrames()
    if not mainView or not sidePanel then return end

    local openMapView = _G["OpenMapDungeonView"]
    local log = worldMap.QuestLog
    local logVisible = log and log:IsVisible()

    mainView:ClearAllPoints()
    mainView:SetAllPoints(sc)
    local targetLevel = math.min((sc:GetFrameLevel() or 10) + 9000, 9850)
    if openMapView and openMapView:IsShown() then
        targetLevel = math.min((openMapView:GetFrameLevel() or 9000) + 30, 9880)
        -- Hide OpenMap's own side panel & hint so ours takes over cleanly without visual overlap
        if openMapView.side then openMapView.side:SetAlpha(0) end
        if openMapView.hint then openMapView.hint:Hide() end
    end
    mainView:SetFrameLevel(targetLevel)

    sidePanel:ClearAllPoints()
    if logVisible then
        local anchor = log.ContentsAnchor or log
        sidePanel:SetParent(log)
        sidePanel:SetPoint("TOPLEFT", anchor, "TOPLEFT", 0, 0)
        sidePanel:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", 0, 0)
        sidePanel:SetFrameLevel(math.min((log:GetFrameLevel() or 100) + 650, 9850))
        mainView.port:ClearAllPoints()
        mainView.port:SetPoint("TOPLEFT", mainView, "TOPLEFT", 0, -HEAD_H)
        mainView.port:SetPoint("BOTTOMRIGHT", mainView, "BOTTOMRIGHT", 0, 0)
    else
        -- QuestLog is hidden/minimized -> dock sidePanel inside the right side of mainView!
        sidePanel:SetParent(mainView)
        sidePanel:SetWidth(SIDE_W)
        sidePanel:SetPoint("TOPRIGHT", mainView, "TOPRIGHT", 0, -HEAD_H)
        sidePanel:SetPoint("BOTTOMRIGHT", mainView, "BOTTOMRIGHT", 0, 0)
        sidePanel:SetFrameLevel(mainView:GetFrameLevel() + 25)
        mainView.port:ClearAllPoints()
        mainView.port:SetPoint("TOPLEFT", mainView, "TOPLEFT", 0, -HEAD_H)
        mainView.port:SetPoint("BOTTOMRIGHT", mainView, "BOTTOMRIGHT", -SIDE_W, 0)
    end
end

local hookedFrames = setmetatable({}, { __mode = "k" })
local settingTitleText = setmetatable({}, { __mode = "k" })

function WMD:UpdateWorldMapWindowTitle()
    local worldMap = _G["WorldMapFrame"]
    if not worldMap then return end

    local bf = worldMap.BorderFrame
    local tc = (bf and bf.TitleContainer) or worldMap.TitleContainer
    local titleFS = (bf and bf.TitleText)
        or (tc and tc.TitleText)
        or _G["WorldMapFrameTitleText"]
        or _G["WorldMapFrameBorderFrameTitleText"]
        or worldMap.TitleText
        or (worldMap.GetTitleText and worldMap:GetTitleText())

    if not titleFS then
        local containers = { tc, bf, worldMap }
        for _, c in ipairs(containers) do
            if c and (not c.IsForbidden or not c:IsForbidden()) and c.GetRegions then
                for _, reg in ipairs({ c:GetRegions() }) do
                    if reg and (not reg.IsForbidden or not reg:IsForbidden()) and reg.GetObjectType and reg:GetObjectType() == "FontString" and reg.GetText then
                        local txt = reg:GetText()
                        if type(txt) == "string" and (
                            txt == (_G.MAP_AND_QUEST_LOG or "")
                            or txt == (_G.WORLD_MAP or "")
                            or txt:find("Karte & Questlog", 1, true)
                            or txt:find("Map & Quest Log", 1, true)
                        ) then
                            titleFS = reg
                            break
                        end
                    end
                end
            end
            if titleFS then break end
        end
    end

    if not titleFS or not titleFS.GetText or not titleFS.SetText then return end

    local suffix = " | AtlasLoot Prettier Journal"
    local function EnsureSuffix(fs)
        if settingTitleText[fs] then return end
        local cur = fs:GetText()
        if type(cur) ~= "string" or cur == "" then
            cur = _G.MAP_AND_QUEST_LOG or _G.WORLD_MAP or "Karte & Questlog"
        end
        if not cur:find("AtlasLoot Prettier Journal", 1, true) then
            settingTitleText[fs] = true
            fs:SetText(cur .. suffix)
            settingTitleText[fs] = nil
        end
    end

    EnsureSuffix(titleFS)

    if not hookedFrames[titleFS] then
        hookedFrames[titleFS] = true
        hooksecurefunc(titleFS, "SetText", function(fs)
            EnsureSuffix(fs)
        end)
    end
end

function WMD:UpdateWorldMapBanner()
    local worldMap = _G["WorldMapFrame"]
    if not worldMap or not worldMap:IsShown() then return end
    self:SuppressExternalDungeonMapAddons()
    self:UpdateWorldMapWindowTitle()
    local _, _, banner = self:EnsureFrames()
    if not banner then return end

    if not self:IsBannerEnabled() then
        banner:Hide()
        return
    end

    if self.mainView and self.mainView:IsShown() then
        banner:Hide()
        return
    end

    local instKey = (Prettier.GetCurrentPlayerInstanceKey and Prettier:GetCurrentPlayerInstanceKey()) or self.lastOpenedDataID
    if not instKey or self.bannerDismissedForKey == instKey then
        banner:Hide()
        return
    end

    local _, iniTab = Prettier.MapFrame:GetMapDataForInstance(instKey)
    if not iniTab then
        banner:Hide()
        return
    end

    local cleanName = GetInstanceDisplayInfo(instKey, iniTab)
    banner.dataID = instKey
    banner.icon:SetTexture(Prettier:GetInstanceIcon(instKey))
    banner.label:SetText(string.format(
        GetLocalizedUI("WMD_BannerFormat", "Dungeon-Detailansicht: |cffffffff%s|r", "Dungeon Detail View: |cffffffff%s|r"),
        cleanName
    ))
    local textW = banner.label:GetStringWidth() or 200
    banner:SetWidth(math.min(460, math.max(260, math.ceil(textW + 84))))
    banner:Show()
end

function WMD:SwitchToWorldMap()
    self.userChoseWorldMap = true
    if self.mainView then self.mainView:Hide() end
    if self.sidePanel then self.sidePanel:Hide() end

    local openMapView = _G["OpenMapDungeonView"]
    if openMapView and openMapView:IsShown() then
        if openMapView.side then openMapView.side:SetAlpha(1) end
        openMapView:Hide()
    end

    self:UpdateWorldMapBanner()
end

function WMD:Hide()
    if self.mainView then self.mainView:Hide() end
    if self.sidePanel then self.sidePanel:Hide() end
    local openMapView = _G["OpenMapDungeonView"]
    if openMapView and openMapView.side then
        openMapView.side:SetAlpha(1)
    end
end

function WMD:Open(dataID, initialTab, bossIdx)
    if not dataID or self.__isClosingWorldMap then return false end
    local MapFrame = Prettier.MapFrame
    if not MapFrame or not MapFrame.GetMapDataForInstance then return false end

    local mapData, iniTab = MapFrame:GetMapDataForInstance(dataID)
    if not iniTab then return false end

    local worldMap = _G["WorldMapFrame"]
    if not worldMap or not worldMap:IsShown() then return false end

    self:SuppressExternalDungeonMapAddons()
    self:UpdateWorldMapWindowTitle()
    self:EnsureFrames()
    if self.worldMapBanner then self.worldMapBanner:Hide() end

    local instanceChanged = (self.dataID ~= dataID)
    self.dataID = dataID
    self.lastOpenedDataID = dataID
    self.bannerDismissedForKey = nil
    self.mapData = mapData
    self.iniTab = iniTab

    if instanceChanged then
        self.currentFloor = (mapData and mapData.entrance and mapData.entrance.floor) or 1
        self.selectedBossIdx = bossIdx or 1
        self.zoom = 1
        self.panX = 0
        self.panY = 0
        self.activeTab = initialTab or "bosses"
    else
        if bossIdx then self.selectedBossIdx = bossIdx end
        if initialTab then self.activeTab = initialTab end
    end

    -- Ensure selectedBossIdx points to a valid boss
    if iniTab.items and (not iniTab.items[self.selectedBossIdx]) then
        self.selectedBossIdx = 1
    end

    -- If a specific boss was selected, jump to its floor
    if mapData and mapData.bosses and self.selectedBossIdx then
        for _, mb in ipairs(mapData.bosses) do
            if MapFrame.ResolveBossIndex(mb, iniTab) == self.selectedBossIdx and mb.floor then
                self.currentFloor = mb.floor
                break
            end
        end
    end

    self:DockPanels()
    self.mainView:Show()
    self.sidePanel:Show()
    self:RenderMap(self.currentFloor, true)
    self:RefreshSidePanel()
    return true
end

function WMD:StepSelectedBoss(delta)
    local iniTab = self.iniTab
    if not iniTab or not iniTab.items or #iniTab.items == 0 then return end
    local maxIdx = #iniTab.items
    local newIdx = ((self.selectedBossIdx - 1 + delta) % maxIdx) + 1
    self.selectedBossIdx = newIdx

    if self.mapData and self.mapData.bosses then
        for _, mb in ipairs(self.mapData.bosses) do
            if Prettier.MapFrame.ResolveBossIndex(mb, iniTab) == newIdx and mb.floor then
                self.currentFloor = mb.floor
                break
            end
        end
    end

    self:RenderMap(self.currentFloor, true)
    self:RefreshSidePanel()
end

-- =========================================================================
-- Left Side: Interactive Dungeon Map & Boss Portrait Pins
-- =========================================================================
function WMD:PositionHolder()
    local mainView = self.mainView
    if not mainView or not mainView.holder or not mainView.port then return end
    local holder = mainView.holder
    local hw, hh = holder:GetWidth() or 0, holder:GetHeight() or 0
    local maxX, maxY = 0, 0
    if (self.zoom or 1) > 1.001 then
        maxX, maxY = hw * 0.45, hh * 0.45
    end
    self.panX = math.max(-maxX, math.min(maxX, self.panX or 0))
    self.panY = math.max(-maxY, math.min(maxY, self.panY or 0))
    holder:ClearAllPoints()
    holder:SetPoint("CENTER", mainView.port, "CENTER", self.panX, self.panY)
end

function WMD:GetTile(index)
    local tiles = self.mainView.tiles
    local t = tiles[index]
    if not t then
        t = self.mainView.holder:CreateTexture(nil, "ARTWORK")
        tiles[index] = t
    end
    t:ClearAllPoints()
    return t
end

function WMD:ClearTiles()
    if not self.mainView or not self.mainView.tiles then return end
    for _, tile in pairs(self.mainView.tiles) do
        tile:Hide()
    end
end

function WMD:RenderMap(requestedFloor, keepZoom)
    local mainView = self.mainView
    if not mainView or not mainView:IsShown() then return end

    local MapFrame = Prettier.MapFrame
    local mapData, iniTab = self.mapData, self.iniTab
    local dataID = self.dataID

    -- Update Top Bar Title, Icon & Action Button widths
    local cleanName, levelBadge = GetInstanceDisplayInfo(dataID, iniTab)
    mainView.instIcon:SetTexture(Prettier:GetInstanceIcon(dataID))
    mainView.instTitle:SetText(cleanName .. (levelBadge and ("  " .. levelBadge) or ""))
    if mainView.worldMapBtn and mainView.worldMapBtn.AutoFitWidth then
        mainView.worldMapBtn:AutoFitWidth(0, 8)
    end
    if mainView.openJournalTopBtn and mainView.openJournalTopBtn.AutoFitWidth then
        mainView.openJournalTopBtn:AutoFitWidth(0, 8)
    end

    local floors = (mapData and mapData.floors) or {}
    local floorIndex = tonumber(requestedFloor) or self.currentFloor or 1
    if #floors > 0 then
        floorIndex = math.max(1, math.min(#floors, floorIndex))
    else
        floorIndex = 1
    end
    self.currentFloor = floorIndex

    if not keepZoom then
        self.zoom, self.panX, self.panY = 1, 0, 0
    end

    -- Render Floor Switcher Buttons in topBar if multi-floor
    local floorBtns = mainView.floorBtns
    local curX = 0
    for i = 1, math.max(#floors, #floorBtns) do
        local fb = floorBtns[i]
        if i <= #floors and #floors > 1 then
            if not fb then
                fb = CreateRoundedActionButton(mainView.floorBar, 82, 24, "")
                fb:SetScript("OnClick", function(b)
                    self.zoom, self.panX, self.panY = 1, 0, 0
                    self:RenderMap(b.floorIndex, false)
                    if self.activeTab == "floors" then
                        self:RefreshSidePanel()
                    end
                end)
                floorBtns[i] = fb
            end
            fb.floorIndex = i
            fb.label:SetText(string.format(Prettier.L.MapFloor or "Ebene %d", i))
            local tw = math.max(76, math.ceil((fb.label:GetStringWidth() or 54) + 18))
            fb:SetSize(tw, 24)
            fb:ClearAllPoints()
            fb:SetPoint("LEFT", mainView.floorBar, "LEFT", curX, 0)
            curX = curX + tw + 6
            if i == floorIndex then
                ApplyRoundedBox(fb, true, 0.26, 0.20, 0.10, 0.98, 1.00, 0.84, 0.22, 1.00)
                fb.label:SetTextColor(1.0, 0.95, 0.65)
            else
                ApplyRoundedBox(fb, true, 0.12, 0.09, 0.06, 0.92, 0.55, 0.42, 0.20, 0.85)
                fb.label:SetTextColor(0.80, 0.75, 0.62)
            end
            fb:Show()
        elseif fb then
            fb:Hide()
        end
    end
    if curX > 0 then
        mainView.floorBar:SetWidth(curX - 6)
        mainView.floorBar:Show()
    else
        mainView.floorBar:Hide()
    end

    self:ClearTiles()

    local port = mainView.port
    local holder = mainView.holder
    local availW = math.max(280, (port:GetWidth() or 680) - 8)
    local availH = math.max(200, (port:GetHeight() or 460) - 8)
    local aspect = 3 / 2
    local baseW, baseH = availW, availW / aspect
    if baseH > availH then
        baseH = availH
        baseW = availH * aspect
    end
    baseW, baseH = math.floor(baseW), math.floor(baseH)
    local zoom = self.zoom or 1
    local artW, artH = math.floor(baseW * zoom), math.floor(baseH * zoom)

    holder:SetSize(artW, artH)
    self:PositionHolder()

    local floorData = floors[floorIndex]
    if not floorData then
        for _, p in ipairs(mainView.bossPins) do p:Hide() end
        for _, e in ipairs(mainView.entrances) do e:Hide() end
        for _, tr in ipairs(mainView.transitions) do tr:Hide() end
        return
    end

    -- 1. Render Map Artwork (Custom TGA texture, C_Map, WorldMap tiles, or Bundled Media\Maps fallback)
    if MapFrame and MapFrame.RenderFloorArtwork then
        MapFrame:RenderFloorArtwork(holder, function(idx) return self:GetTile(idx) end, floorData, artW, artH, dataID, floorIndex)
    end

    -- 2. Render Instance Entrance Marker
    local entList = {}
    if mapData.entrance then entList[1] = mapData.entrance end
    if mapData.entrances then
        for _, e in ipairs(mapData.entrances) do entList[#entList + 1] = e end
    end
    local entShown = 0
    for _, ent in ipairs(entList) do
        if (ent.floor or 1) == floorIndex then
            entShown = entShown + 1
            local ePin = mainView.entrances[entShown]
            if not ePin then
                ePin = CreateFrame("Frame", nil, holder)
                ePin.icon = ePin:CreateTexture(nil, "OVERLAY", nil, 3)
                ePin.icon:SetAllPoints()
                ePin.icon:SetTexture("Interface\\Minimap\\MinimapArrow")
                ePin.icon:SetVertexColor(0.25, 1.0, 0.35, 1.0)
                ePin.label = ePin:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                SafeSetFont(ePin.label, 10, "OUTLINE")
                ePin.label:SetTextColor(0.25, 1.0, 0.35, 1.0)
                mainView.entrances[entShown] = ePin
            end
            ePin:SetSize(28, 28)
            ePin:SetFrameLevel(holder:GetFrameLevel() + 14)
            ePin:ClearAllPoints()
            ePin:SetPoint("CENTER", holder, "TOPLEFT", ent.x * artW, -(ent.y * artH))
            if ePin.icon.SetRotation then
                ePin.icon:SetRotation(math.rad(ent.angle or 0))
            end
            ePin.label:ClearAllPoints()
            if ent.labelPos == "top" then
                ePin.label:SetPoint("BOTTOM", ePin, "TOP", 0, 1)
            else
                ePin.label:SetPoint("TOP", ePin, "BOTTOM", 0, -1)
            end
            ePin.label:SetText(ent.label or Prettier.L.MapEntrance or "Eingang")
            ePin:Show()
        end
    end
    for i = entShown + 1, #mainView.entrances do
        mainView.entrances[i]:Hide()
    end

    -- 3. Render Floor Transition Markers
    local trShown = 0
    for _, tr in ipairs(mapData.transitions or {}) do
        if tr.floor == floorIndex and floors[tr.to] then
            trShown = trShown + 1
            local tBtn = mainView.transitions[trShown]
            if not tBtn then
                tBtn = CreateFrame("Button", nil, holder)
                tBtn.icon = tBtn:CreateTexture(nil, "OVERLAY", nil, 3)
                tBtn.icon:SetAllPoints()
                local hasLadder = GetFileIDFromPath and GetFileIDFromPath("Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\LevelLadder")
                tBtn.icon:SetTexture(hasLadder and "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\LevelLadder" or "Interface\\Minimap\\UI-Minimap-ZoomInButton-Up")
                tBtn.label = tBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                SafeSetFont(tBtn.label, 10, "OUTLINE")
                tBtn.label:SetTextColor(0.35, 1.0, 0.35, 1.0)
                tBtn.label:SetPoint("BOTTOM", tBtn, "TOP", 0, 1)
                tBtn:SetScript("OnClick", function(b)
                    if b.toFloor then
                        self.zoom, self.panX, self.panY = 1, 0, 0
                        self:RenderMap(b.toFloor, false)
                    end
                end)
                mainView.transitions[trShown] = tBtn
            end
            tBtn.toFloor = tr.to
            tBtn:SetSize(26, 26)
            tBtn:SetFrameLevel(holder:GetFrameLevel() + 15)
            tBtn:ClearAllPoints()
            tBtn:SetPoint("CENTER", holder, "TOPLEFT", tr.x * artW, -(tr.y * artH))
            tBtn.label:SetText(string.format(Prettier.L.MapFloor or "Ebene %d", tr.to))
            tBtn:Show()
        end
    end
    for i = trShown + 1, #mainView.transitions do
        mainView.transitions[i]:Hide()
    end

    -- 4. Render Interactive Boss Portrait Pins
    local pinShown = 0
    local basePinSize = math.max(28, math.floor(baseH * 0.082))
    local AL = AtlasLoot and AtlasLoot.Locales

    for orderIdx, mapBoss in ipairs(mapData.bosses or {}) do
        if (mapBoss.floor or 1) == floorIndex then
            pinShown = pinShown + 1
            local pin = mainView.bossPins[pinShown]
            if not pin then
                pin = CreateFrame("Button", nil, holder)
                pin:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                pin.bg = pin:CreateTexture(nil, "BACKGROUND")
                pin.bg:SetAllPoints()
                pin.bg:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
                pin.bg:SetVertexColor(0.05, 0.05, 0.06, 0.90)

                pin.portrait = pin:CreateTexture(nil, "ARTWORK")
                pin.portrait:SetAllPoints(pin)
                if pin.CreateMaskTexture then
                    local mask = pin:CreateMaskTexture()
                    mask:SetAllPoints(pin.portrait)
                    mask:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
                    pin.portrait:AddMaskTexture(mask)
                end

                pin.innerGlow = pin:CreateTexture(nil, "OVERLAY", nil, 1)
                pin.innerGlow:SetAllPoints(pin)
                pin.innerGlow:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
                pin.innerGlow:SetBlendMode("ADD")
                pin.innerGlow:SetVertexColor(1.0, 0.85, 0.15, 0.22)
                pin.innerGlow:Hide()

                pin.border = pin:CreateTexture(nil, "OVERLAY", nil, 2)
                pin.border:SetPoint("CENTER", pin, "CENTER", 0, 0)
                pin.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
                pin.border:SetTexCoord(0, 0.6, 0, 0.6)

                pin.glow = pin:CreateTexture(nil, "OVERLAY", nil, 4)
                pin.glow:SetPoint("CENTER", pin, "CENTER", 0, 0)
                pin.glow:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
                pin.glow:SetTexCoord(0, 0.6, 0, 0.6)
                pin.glow:SetBlendMode("ADD")
                pin.glow:SetVertexColor(1.0, 0.85, 0.15, 0.95)
                pin.glow:Hide()

                pin.star = pin:CreateTexture(nil, "OVERLAY", nil, 6)
                pin.star:SetSize(13, 13)
                pin.star:SetPoint("TOPRIGHT", pin, "TOPRIGHT", 3, 3)
                pin.star:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
                pin.star:Hide()

                -- Killed Boss Red Cross-Out (X) over Portrait
                pin.killedCross = pin:CreateTexture(nil, "OVERLAY", nil, 5)
                pin.killedCross:SetPoint("CENTER", pin, "CENTER", 0, 0)
                pin.killedCross:SetTexture("Interface\\RAIDFRAME\\ReadyCheck-NotReady")
                pin.killedCross:Hide()

                pin.numText = pin:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                pin.numText:SetPoint("BOTTOMLEFT", pin, "BOTTOMLEFT", -2, -2)
                SafeSetFont(pin.numText, 10, "OUTLINE")
                pin.numText:SetTextColor(1.0, 0.85, 0.2, 1.0)

                pin.nameLabel = pin:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                pin.nameLabel:SetPoint("TOP", pin, "BOTTOM", 0, -1)
                SafeSetFont(pin.nameLabel, 10, "OUTLINE")

                -- Strikethrough line across boss name when killed
                pin.nameStrike = pin:CreateTexture(nil, "OVERLAY", nil, 6)
                pin.nameStrike:SetHeight(1.5)
                pin.nameStrike:SetPoint("LEFT", pin.nameLabel, "LEFT", -2, 0)
                pin.nameStrike:SetPoint("RIGHT", pin.nameLabel, "RIGHT", 2, 0)
                pin.nameStrike:SetTexture("Interface\\Buttons\\WHITE8X8")
                pin.nameStrike:SetVertexColor(0.95, 0.25, 0.25, 0.90)
                pin.nameStrike:Hide()

                pin:SetScript("OnEnter", function(p)
                    p.glow:Show()
                    if p.innerGlow then p.innerGlow:Show() end
                    if MapFrame.ShowBossPinTooltip then
                        MapFrame.ShowBossPinTooltip(p)
                    end
                end)
                pin:SetScript("OnLeave", function(p)
                    if not p.isSelected then
                        p.glow:Hide()
                        if p.innerGlow then p.innerGlow:Hide() end
                    end
                    GameTooltip:Hide()
                end)
                pin:SetScript("OnClick", function(p, button)
                    if not p.bossIndex then return end
                    self.selectedBossIdx = p.bossIndex
                    if button == "RightButton" then
                        Prettier:OpenInstanceFromWorldMap(self.dataID, "items", p.bossIndex)
                        return
                    end
                    self:RenderMap(self.currentFloor, true)
                    self:RefreshSidePanel()
                end)

                mainView.bossPins[pinShown] = pin
            end

            local bIdx = MapFrame.ResolveBossIndex(mapBoss, iniTab)
            local isSelected = (bIdx and bIdx == self.selectedBossIdx)
            local localizedBossName = (bIdx and iniTab and iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx))
                or (AL and mapBoss.name and AL[mapBoss.name])
                or mapBoss.name
                or "Boss"
            if MapFrame.CleanBossText then
                localizedBossName = MapFrame.CleanBossText(localizedBossName)
            end

            local hasWishlist = false
            if MapFrame.InspectBossLootStatus then
                hasWishlist = MapFrame.InspectBossLootStatus(iniTab, bIdx, 1, "")
            end

            local isKilled = (Prettier.DungeonTracker and Prettier.DungeonTracker.IsBossKilledInActiveRun
                and Prettier.DungeonTracker:IsBossKilledInActiveRun(self.dataID, bIdx)) or false

            pin.bossIndex = bIdx
            pin.bossName = localizedBossName
            pin.iniTab = iniTab
            pin.diffID = 1
            pin.isSelected = isSelected
            pin.isKilled = isKilled

            local pinSize = isSelected and math.floor(basePinSize * 1.18) or basePinSize
            pin:SetSize(pinSize, pinSize)
            pin.border:SetSize(pinSize * 1.56, pinSize * 1.56)
            pin.glow:SetSize(pinSize * 1.56, pinSize * 1.56)
            if pin.killedCross then
                pin.killedCross:SetSize(math.floor(pinSize * 0.88), math.floor(pinSize * 0.88))
            end
            pin:SetFrameLevel(holder:GetFrameLevel() + (isSelected and 28 or 18))

            if MapFrame.ApplyBossPinPortrait then
                MapFrame.ApplyBossPinPortrait(pin.portrait, mapBoss, iniTab, bIdx)
            end
            if pin.portrait.SetDesaturated then
                pin.portrait:SetDesaturated(isKilled)
            end
            if isKilled then
                pin.portrait:SetVertexColor(0.55, 0.55, 0.55, 0.90)
                if pin.killedCross then pin.killedCross:Show() end
                if pin.nameStrike then pin.nameStrike:Show() end
            else
                pin.portrait:SetVertexColor(1.0, 1.0, 1.0, 1.0)
                if pin.killedCross then pin.killedCross:Hide() end
                if pin.nameStrike then pin.nameStrike:Hide() end
            end

            local dispNum = (MapFrame.GetBossListDisplayNumber and MapFrame.GetBossListDisplayNumber(iniTab, bIdx, orderIdx)) or bIdx or orderIdx
            pin.numText:SetText(tostring(dispNum))
            pin.star:SetShown(hasWishlist and true or false)

            if isSelected then
                pin.glow:SetVertexColor(0.25, 1.0, 0.35, 0.95)
                pin.glow:Show()
                pin.innerGlow:SetVertexColor(0.25, 1.0, 0.35, 0.20)
                pin.innerGlow:Show()
                pin.nameLabel:SetTextColor(0.25, 1.0, 0.35, 1.0)
            else
                pin.glow:SetVertexColor(1.0, 0.85, 0.20, 0.95)
                pin.glow:Hide()
                pin.innerGlow:SetVertexColor(1.0, 0.85, 0.20, 0.22)
                pin.innerGlow:Hide()
                if isKilled then
                    pin.nameLabel:SetTextColor(0.62, 0.62, 0.65, 0.85)
                else
                    pin.nameLabel:SetTextColor(1.0, 0.92, 0.72, 0.95)
                end
            end
            pin.nameLabel:SetText(localizedBossName)

            pin:ClearAllPoints()
            pin:SetPoint("CENTER", holder, "TOPLEFT", mapBoss.x * artW, -(mapBoss.y * artH))
            pin:Show()
        end
    end

    for i = pinShown + 1, #mainView.bossPins do
        mainView.bossPins[i]:Hide()
    end
end

-- =========================================================================
-- Right Side: Tabbed Side Panel (Bosse | Beute | Quests | Ebenen)
-- =========================================================================
function WMD:ApplyScrollLayout(totalHeight, topOffset, activeRows)
    local sidePanel = self.sidePanel
    if not sidePanel or not sidePanel.scroll or not sidePanel.child then return end
    local scroll = sidePanel.scroll
    local child = sidePanel.child
    local sb = scroll.ScrollBar
    local border = sidePanel.borderBox or sidePanel

    local panelW = sidePanel:GetWidth() or SIDE_W
    local panelH = sidePanel:GetHeight() or 460
    local bottomOffset = FOOTER_H + 6
    local visibleH = math.max(100, panelH - topOffset - bottomOffset)
    local needsScroll = (totalHeight or 0) > (visibleH + 2)
    scroll.__needsScroll = needsScroll

    local rightInset = needsScroll and 16 or 8
    local rowWidth = math.max(220, panelW - 8 - rightInset)

    scroll:ClearAllPoints()
    scroll:SetPoint("TOPLEFT", border, "TOPLEFT", 8, -topOffset)
    scroll:SetPoint("BOTTOMRIGHT", border, "BOTTOMRIGHT", -rightInset, bottomOffset)

    child:SetWidth(rowWidth)
    child:SetHeight(math.max(1, totalHeight or 1))

    if type(activeRows) == "table" then
        for _, r in ipairs(activeRows) do
            if r and r:IsShown() then
                r:SetWidth(rowWidth)
            end
        end
    end

    if sb then
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", border, "TOPRIGHT", -6, -(topOffset + 2))
        sb:SetPoint("BOTTOMRIGHT", border, "BOTTOMRIGHT", -6, bottomOffset + 2)
        if needsScroll then
            sb:Show()
        else
            scroll:SetVerticalScroll(0)
            sb:Hide()
        end
    else
        scroll:SetVerticalScroll(0)
    end
end

function WMD:RefreshSidePanel()
    local sidePanel = self.sidePanel
    if not sidePanel or not sidePanel:IsShown() then return end

    local MapFrame = Prettier.MapFrame
    local dataID, iniTab, mapData = self.dataID, self.iniTab, self.mapData
    if not dataID or not iniTab then return end

    local cleanName, levelBadge = GetInstanceDisplayInfo(dataID, iniTab)
    sidePanel.title:SetText(cleanName)
    sidePanel.sub:SetText(levelBadge or "")

    local hasMultiFloors = (mapData and mapData.floors and #mapData.floors > 1) and true or false
    if self.activeTab == "floors" and not hasMultiFloors then
        self.activeTab = "bosses"
    end

    -- Layout segmented tabs
    local tabCount = hasMultiFloors and 4 or 3
    local availTabW = (sidePanel:GetWidth() or SIDE_W) - 16
    local tabGap = 4
    local singleW = math.floor((availTabW - (tabCount - 1) * tabGap) / tabCount)

    for i, tb in ipairs(sidePanel.tabs) do
        local isShown = (i <= 3) or (i == 4 and hasMultiFloors)
        if isShown then
            local w = (i == tabCount) and (availTabW - (tabCount - 1) * (singleW + tabGap)) or singleW
            tb:SetWidth(w)
            tb:ClearAllPoints()
            tb:SetPoint("LEFT", sidePanel.tabBar, "LEFT", (i - 1) * (singleW + tabGap), 0)
            local isActive = (tb.key == self.activeTab)
            if isActive then
                ApplyRoundedBox(tb, true, 0.25, 0.19, 0.09, 0.98, 1.00, 0.84, 0.22, 1.00)
                tb.label:SetTextColor(1.0, 0.94, 0.55)
            else
                ApplyRoundedBox(tb, true, 0.12, 0.10, 0.07, 0.95, 0.50, 0.38, 0.18, 0.85)
                tb.label:SetTextColor(0.82, 0.78, 0.68)
            end
            tb.label:SetText(string.format("|T%s:12:12:0:0|t %s", tb.iconPath, tb.baseLabel))
            tb:Show()
        else
            tb:Hide()
        end
    end

    -- Hide all row pools first
    for _, r in ipairs(sidePanel.bossRows) do r:Hide() end
    for _, r in ipairs(sidePanel.lootRows) do r:Hide() end
    for _, r in ipairs(sidePanel.questRows) do r:Hide() end
    for _, r in ipairs(sidePanel.floorRows) do r:Hide() end

    local child = sidePanel.child
    local initialRowWidth = math.max(220, (sidePanel:GetWidth() or SIDE_W) - 16)

    if self.activeTab == "loot" then
        sidePanel.subBar:Show()
        self:ApplyScrollLayout(1, 94, sidePanel.lootRows)
        self:RenderLootTab(child, initialRowWidth)
    else
        sidePanel.subBar:Hide()
        if self.activeTab == "bosses" then
            self:ApplyScrollLayout(1, 61, sidePanel.bossRows)
            self:RenderBossesTab(child, initialRowWidth)
        elseif self.activeTab == "quests" then
            self:ApplyScrollLayout(1, 61, sidePanel.questRows)
            self:RenderQuestsTab(child, initialRowWidth)
        elseif self.activeTab == "floors" then
            self:ApplyScrollLayout(1, 61, sidePanel.floorRows)
            self:RenderFloorsTab(child, initialRowWidth)
        end
    end

    -- Update bottom sticky "In AtlasLoot Prettier öffnen" button
    local footerBtn = sidePanel.footerBtn
    if footerBtn then
        local L = Prettier.L
        footerBtn.dataID = dataID
        footerBtn.firstBoss = self.selectedBossIdx
        footerBtn.instDisplayName = cleanName
        footerBtn.iconTex:SetTexture(Prettier:GetInstanceIcon(dataID))

        local wishCount = Prettier.GetWishlistItemsForInstance and Prettier:GetWishlistItemsForInstance(dataID) or 0
        footerBtn.wishCount = wishCount
        if wishCount and wishCount > 0 then
            footerBtn.wishText:SetText("|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:0|t|cffffd100" .. wishCount .. "|r")
        else
            footerBtn.wishText:SetText("")
        end

        local targetMode = "items"
        if self.activeTab == "quests" then
            targetMode = "quests"
            footerBtn.label:SetText(L.WorldMapOpenAtlasLootQuests or "Quests in AtlasLoot Prettier öffnen")
        elseif self.activeTab == "loot" then
            targetMode = "items"
            footerBtn.label:SetText(L.WorldMapOpenAtlasLootLoot or "Beute in AtlasLoot Prettier öffnen")
        else
            targetMode = "items"
            footerBtn.label:SetText(L.WorldMapOpenAtlasLoot or "In AtlasLoot Prettier öffnen")
        end

        footerBtn:SetScript("OnClick", function()
            Prettier:OpenInstanceFromWorldMap(dataID, targetMode, self.selectedBossIdx)
        end)
        footerBtn:Show()
    end
end

function WMD:FindMapBossEntry(bossIdx)
    if not self.mapData or not self.mapData.bosses then return nil end
    local MapFrame = Prettier.MapFrame
    for _, mb in ipairs(self.mapData.bosses) do
        if MapFrame.ResolveBossIndex(mb, self.iniTab) == bossIdx then
            return mb
        end
    end
    return nil
end

function WMD:RenderBossesTab(child, rowWidth)
    local iniTab = self.iniTab
    local MapFrame = Prettier.MapFrame
    if not iniTab or not iniTab.items then
        self:ApplyScrollLayout(1, 61, self.sidePanel.bossRows)
        return
    end

    local y = 0
    local rowIdx = 0
    local bossNum = 0

    for bIdx, bTab in ipairs(iniTab.items) do
        if type(bTab) == "table" then
            rowIdx = rowIdx + 1
            local row = self.sidePanel.bossRows[rowIdx]
            if not row then
                row = CreateFrame("Button", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                row:SetHeight(32)
                row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                local iconWrap = CreateFrame("Frame", nil, row)
                iconWrap:SetSize(24, 24)
                iconWrap:SetPoint("LEFT", row, "LEFT", 6, 0)
                local portrait = iconWrap:CreateTexture(nil, "ARTWORK")
                portrait:SetAllPoints(iconWrap)
                if iconWrap.CreateMaskTexture then
                    local mask = iconWrap:CreateMaskTexture()
                    mask:SetAllPoints(portrait)
                    mask:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
                    portrait:AddMaskTexture(mask)
                end
                local ring = iconWrap:CreateTexture(nil, "OVERLAY")
                ring:SetSize(36, 36)
                ring:SetPoint("CENTER", iconWrap, "CENTER", 0, 0)
                ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
                ring:SetTexCoord(0, 0.6, 0, 0.6)
                row.portrait = portrait

                local killedCross = iconWrap:CreateTexture(nil, "OVERLAY", nil, 5)
                killedCross:SetSize(18, 18)
                killedCross:SetPoint("CENTER", iconWrap, "CENTER", 0, 0)
                killedCross:SetTexture("Interface\\RAIDFRAME\\ReadyCheck-NotReady")
                killedCross:Hide()
                row.killedCross = killedCross

                local rightText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                rightText:SetPoint("RIGHT", row, "RIGHT", -8, 0)
                rightText:SetJustifyH("RIGHT")
                SafeSetFont(rightText, 11, "")
                row.rightText = rightText

                local leftText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                leftText:SetPoint("LEFT", iconWrap, "RIGHT", 8, 0)
                leftText:SetPoint("RIGHT", rightText, "LEFT", -6, 0)
                leftText:SetJustifyH("LEFT")
                leftText:SetWordWrap(false)
                SafeSetFont(leftText, 12, "")
                row.leftText = leftText

                local nameStrike = row:CreateTexture(nil, "OVERLAY", nil, 5)
                nameStrike:SetHeight(1.5)
                nameStrike:SetPoint("LEFT", leftText, "LEFT", 0, 0)
                nameStrike:SetTexture("Interface\\Buttons\\WHITE8X8")
                nameStrike:SetVertexColor(0.95, 0.25, 0.25, 0.85)
                nameStrike:Hide()
                row.nameStrike = nameStrike

                row:SetScript("OnEnter", function(r)
                    ApplyRoundedBox(r, true, 0.22, 0.17, 0.10, 0.98, 0.95, 0.78, 0.25, 0.98)
                    if MapFrame.ShowBossPinTooltip then
                        MapFrame.ShowBossPinTooltip(r)
                    end
                end)
                row:SetScript("OnLeave", function(r)
                    if r.bossIndex == self.selectedBossIdx then
                        ApplyRoundedBox(r, true, 0.18, 0.14, 0.08, 0.96, 0.85, 0.68, 0.25, 0.95)
                    else
                        ApplyRoundedBox(r, true, 0.10, 0.08, 0.06, 0.90, 0.42, 0.33, 0.18, 0.75)
                    end
                    GameTooltip:Hide()
                end)
                row:SetScript("OnClick", function(r, button)
                    self.selectedBossIdx = r.bossIndex
                    local mb = self:FindMapBossEntry(r.bossIndex)
                    if mb and mb.floor then
                        self.currentFloor = mb.floor
                    end
                    self:RenderMap(self.currentFloor, true)
                    if button == "RightButton" then
                        Prettier:OpenInstanceFromWorldMap(self.dataID, "items", r.bossIndex)
                    else
                        -- Only activate/highlight the boss in the list and on the map;
                        -- user switches to "Beute" tab when they want to see the loot list
                        self:RefreshSidePanel()
                    end
                end)

                self.sidePanel.bossRows[rowIdx] = row
            end

            local rawBossName = (iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx)) or bTab.name or "Boss"
            if MapFrame.CleanBossText then
                rawBossName = MapFrame.CleanBossText(rawBossName)
            end

            local isExtra = bTab.ExtraList and true or false
            if not isExtra then
                bossNum = bossNum + 1
            end

            local mb = self:FindMapBossEntry(bIdx) or { npcID = bTab.npcID, name = bTab.name }
            if isExtra then
                row.portrait:SetTexture("Interface\\Icons\\INV_Box_01")
                row.portrait:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            elseif MapFrame.ApplyBossPinPortrait then
                MapFrame.ApplyBossPinPortrait(row.portrait, mb, iniTab, bIdx)
            end

            local isKilled = (not isExtra and Prettier.DungeonTracker and Prettier.DungeonTracker.IsBossKilledInActiveRun
                and Prettier.DungeonTracker:IsBossKilledInActiveRun(self.dataID, bIdx)) or false

            if row.portrait.SetDesaturated then
                row.portrait:SetDesaturated(isKilled)
            end
            if isKilled then
                row.portrait:SetVertexColor(0.55, 0.55, 0.55, 0.90)
                if row.killedCross then row.killedCross:Show() end
            else
                row.portrait:SetVertexColor(1.0, 1.0, 1.0, 1.0)
                if row.killedCross then row.killedCross:Hide() end
            end

            local hasWishlist = MapFrame.InspectBossLootStatus and MapFrame.InspectBossLootStatus(iniTab, bIdx, 1, "") or false
            local kills = (not isExtra and Prettier.GetBossKillCount and Prettier:GetBossKillCount(self.dataID, bIdx)) or nil

            local prefix = isExtra and "|cffaaaaaa•|r " or string.format("|cffffd100%d.|r ", bossNum)
            row.leftText:SetText(prefix .. rawBossName)

            local badges = {}
            if hasWishlist then
                badges[#badges + 1] = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:0|t"
            end
            if kills ~= nil then
                badges[#badges + 1] = (kills > 0) and ("|cff999999(" .. kills .. ")|r") or "|cff666666(0)|r"
            end
            row.rightText:SetText(table.concat(badges, " "))

            row.bossIndex = bIdx
            row.bossName = rawBossName
            row.iniTab = iniTab
            row.diffID = 1

            if bIdx == self.selectedBossIdx then
                ApplyRoundedBox(row, true, 0.18, 0.14, 0.08, 0.96, 0.85, 0.68, 0.25, 0.95)
                row.leftText:SetTextColor(1.0, 0.95, 0.65)
            else
                ApplyRoundedBox(row, true, 0.10, 0.08, 0.06, 0.90, 0.42, 0.33, 0.18, 0.75)
                if isKilled then
                    row.leftText:SetTextColor(0.58, 0.58, 0.60)
                else
                    row.leftText:SetTextColor(0.95, 0.92, 0.85)
                end
            end

            row:SetWidth(rowWidth)
            if row.nameStrike then
                if isKilled then
                    local textW = math.min(math.ceil(row.leftText:GetStringWidth() or 80), math.max(40, rowWidth - 82))
                    row.nameStrike:SetWidth(textW)
                    row.nameStrike:Show()
                else
                    row.nameStrike:Hide()
                end
            end
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
            row:Show()
            y = y + 35
        end
    end

    self:ApplyScrollLayout(math.max(1, y), 61, self.sidePanel.bossRows)
end

function WMD:RenderLootTab(child, rowWidth)
    local iniTab = self.iniTab
    local MapFrame = Prettier.MapFrame
    local bIdx = self.selectedBossIdx or 1
    local bTab = iniTab and iniTab.items and iniTab.items[bIdx]

    -- Update subBar Boss Header
    local subBar = self.sidePanel.subBar
    local rawBossName = (iniTab and iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx)) or (bTab and bTab.name) or "Boss"
    if MapFrame.CleanBossText then
        rawBossName = MapFrame.CleanBossText(rawBossName)
    end
    local mb = self:FindMapBossEntry(bIdx) or { npcID = bTab and bTab.npcID, name = rawBossName }
    if MapFrame.ApplyBossPinPortrait then
        MapFrame.ApplyBossPinPortrait(subBar.bossSelIcon, mb, iniTab, bIdx)
    end
    subBar.bossSelText:SetText(string.format("|cffffd100%d.|r %s", bIdx, rawBossName))

    local items = AtlasLoot and AtlasLoot.ItemDB and AtlasLoot.ItemDB:GetItemTable("AtlasLootJournal_DungeonsAndRaids", self.dataID, bIdx, 1)
    if type(items) ~= "table" and bTab then
        for k, v in pairs(bTab) do
            if type(k) == "number" and type(v) == "table" then
                items = v
                break
            end
        end
    end

    local y = 0
    local rowIdx = 0
    local Wishlist = Prettier.Wishlist
    local Droprate = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Droprate
    local bossNpcID = bTab and (type(bTab.npcID) == "table" and bTab.npcID[1] or bTab.npcID)

    for _, entry in ipairs(items or {}) do
        if type(entry) == "table" then
            local rawVal = entry[2]
            local itemID = nil
            if type(rawVal) == "number" and rawVal > 0 then
                local Prof = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Profession
                if Prof and Prof.IsProfessionSpell and Prof.IsProfessionSpell(rawVal) then
                    itemID = Prof.GetCreatedItemID and Prof.GetCreatedItemID(rawVal)
                else
                    itemID = rawVal
                end
            elseif type(rawVal) == "string" then
                itemID = tonumber(string.match(rawVal, "i(%d+)")) or tonumber(string.match(rawVal, "item:(%d+)"))
            end

            local isHeader = (not itemID) and (type(entry[4]) == "string" and entry[4] ~= "")
            if itemID or isHeader then
                rowIdx = rowIdx + 1
                local row = self.sidePanel.lootRows[rowIdx]
                if not row then
                    row = CreateFrame("Button", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    row:SetHeight(34)
                    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                    local iconBox = CreateFrame("Frame", nil, row, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    iconBox:SetSize(26, 26)
                    iconBox:SetPoint("LEFT", row, "LEFT", 5, 0)
                    ApplyRoundedBox(iconBox, true, 0.03, 0.03, 0.03, 1.0, 0.5, 0.5, 0.5, 1.0)
                    row.iconBox = iconBox

                    local icon = iconBox:CreateTexture(nil, "ARTWORK")
                    icon:SetPoint("TOPLEFT", 2, -2)
                    icon:SetPoint("BOTTOMRIGHT", -2, 2)
                    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                    row.icon = icon

                    local rightBadge = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    rightBadge:SetPoint("RIGHT", row, "RIGHT", -7, 0)
                    rightBadge:SetJustifyH("RIGHT")
                    SafeSetFont(rightBadge, 11, "")
                    row.rightBadge = rightBadge

                    local nameText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    nameText:SetPoint("TOPLEFT", iconBox, "TOPRIGHT", 7, -1)
                    nameText:SetPoint("RIGHT", rightBadge, "LEFT", -4, 0)
                    nameText:SetJustifyH("LEFT")
                    nameText:SetWordWrap(false)
                    SafeSetFont(nameText, 12, "")
                    row.nameText = nameText

                    local subText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    subText:SetPoint("BOTTOMLEFT", iconBox, "BOTTOMRIGHT", 7, 1)
                    subText:SetPoint("RIGHT", rightBadge, "LEFT", -4, 0)
                    subText:SetJustifyH("LEFT")
                    subText:SetWordWrap(false)
                    SafeSetFont(subText, 10, "")
                    subText:SetTextColor(0.68, 0.66, 0.62)
                    row.subText = subText

                    row:SetScript("OnEnter", function(r)
                        ApplyRoundedBox(r, true, 0.20, 0.16, 0.10, 0.98, 0.90, 0.72, 0.25, 0.95)
                        if r.itemID then
                            GameTooltip:SetOwner(r, "ANCHOR_LEFT")
                            GameTooltip:SetHyperlink("item:" .. r.itemID)
                            GameTooltip:AddLine(" ")
                            GameTooltip:AddLine(GetLocalizedUI("WMD_LootTipHint", "|cffffd100Rechtsklick:|r Wunschliste  •  |cffffd100Shift-Klick:|r Chat-Link  •  |cffffd100Strg-Klick:|r Anprobe", "|cffffd100Right-Click:|r Wishlist  •  |cffffd100Shift-Click:|r Chat Link  •  |cffffd100Ctrl-Click:|r Dress Up"), 0.75, 0.75, 0.78)
                            GameTooltip:Show()
                        end
                    end)
                    row:SetScript("OnLeave", function(r)
                        ApplyRoundedBox(r, true, 0.10, 0.08, 0.06, 0.92, 0.40, 0.32, 0.18, 0.75)
                        GameTooltip:Hide()
                    end)
                    row:SetScript("OnClick", function(r, button)
                        if not r.itemID then return end
                        local _, itemLink = SafeGetItemInfo(r.itemID)
                        if IsShiftKeyDown() and itemLink and ChatEdit_InsertLink then
                            ChatEdit_InsertLink(itemLink)
                            return
                        elseif IsControlKeyDown() and itemLink and DressUpItemLink then
                            DressUpItemLink(itemLink)
                            return
                        elseif button == "RightButton" or IsAltKeyDown() then
                            if Wishlist and Wishlist.ToggleItem then
                                Wishlist:ToggleItem(r.itemID, r.bossName, self.dataID, self.selectedBossIdx)
                                self:RenderMap(self.currentFloor, true)
                                self:RefreshSidePanel()
                            end
                            return
                        end
                        Prettier:OpenInstanceFromWorldMap(self.dataID, "items", self.selectedBossIdx)
                    end)

                    self.sidePanel.lootRows[rowIdx] = row
                end

                row.itemID = itemID
                row.bossName = rawBossName
                ApplyRoundedBox(row, true, 0.10, 0.08, 0.06, 0.92, 0.40, 0.32, 0.18, 0.75)

                if isHeader then
                    row:SetHeight(24)
                    row.iconBox:Hide()
                    row.nameText:ClearAllPoints()
                    row.nameText:SetPoint("LEFT", row, "LEFT", 6, 0)
                    row.nameText:SetText("|cffffd100" .. tostring(entry[4]) .. "|r")
                    row.subText:SetText("")
                    row.rightBadge:SetText("")
                else
                    row:SetHeight(34)
                    row.iconBox:Show()
                    row.nameText:ClearAllPoints()
                    row.nameText:SetPoint("TOPLEFT", row.iconBox, "TOPRIGHT", 7, -1)
                    row.nameText:SetPoint("RIGHT", row.rightBadge, "LEFT", -4, 0)

                    local itemName, _, itemQuality, _, _, itemType, itemSubType, _, itemEquipLoc, itemTexture = SafeGetItemInfo(itemID)
                    local qInfo = QUALITY_COLORS[itemQuality or 1] or QUALITY_COLORS[1]
                    ApplyRoundedBox(row.iconBox, true, 0.03, 0.03, 0.03, 1.0, qInfo[1], qInfo[2], qInfo[3], 0.95)
                    row.icon:SetTexture(itemTexture or "Interface\\Icons\\INV_Misc_QuestionMark")

                    if itemName then
                        row.nameText:SetText("|c" .. qInfo[4] .. itemName .. "|r")
                    else
                        row.nameText:SetText("|cff999999Item #" .. tostring(itemID) .. "...|r")
                    end

                    local subParts = {}
                    if itemEquipLoc and EQUIP_LOC_NAMES[itemEquipLoc] then
                        subParts[#subParts + 1] = EQUIP_LOC_NAMES[itemEquipLoc]
                    end
                    if itemSubType and itemSubType ~= "" then
                        subParts[#subParts + 1] = itemSubType
                    elseif itemType and itemType ~= "" then
                        subParts[#subParts + 1] = itemType
                    end
                    if Droprate and bossNpcID then
                        local dr = Droprate:GetData(bossNpcID, itemID)
                        if dr and dr > 0 then
                            subParts[#subParts + 1] = string.format("|cffffd100%.1f%%|r", dr)
                        end
                    end
                    row.subText:SetText(table.concat(subParts, ", "))

                    local badges = {}
                    if Wishlist and Wishlist.GetItemInfo and Wishlist:GetItemInfo(itemID) then
                        badges[#badges + 1] = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:0|t"
                    end
                    if Wishlist and Wishlist.GetItemOwnership and Wishlist:GetItemOwnership(itemID) then
                        badges[#badges + 1] = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t"
                    end
                    row.rightBadge:SetText(table.concat(badges, " "))
                end

                row:SetWidth(rowWidth)
                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
                row:Show()
                y = y + (isHeader and 26 or 37)
            end
        end
    end

    self:ApplyScrollLayout(math.max(1, y), 94, self.sidePanel.lootRows)
end

function WMD:RenderQuestsTab(child, rowWidth)
    local QuestData = Prettier.QuestData
    local quests = QuestData and QuestData.GetInstanceQuests and QuestData:GetInstanceQuests(self.dataID) or {}
    local playerFaction = UnitFactionGroup and UnitFactionGroup("player") or "Alliance"
    local playerLevel = UnitLevel and UnitLevel("player") or 60
    local L = Prettier.L or {}

    local y = 0
    local rowIdx = 0

    -- Collect and sort quests so active (in log) and open quests are immediately visible alongside completed quests
    local entries = {}
    for origIdx, q in ipairs(quests) do
        local f = q.faction or "Neutral"
        if f == "Neutral" or f == "Both" or f == playerFaction or self.questFactionFilter == "all" then
            local status = (QuestData and QuestData.GetQuestStatus and QuestData:GetQuestStatus(q)) or { state = "AVAILABLE" }
            local prio = 2
            if status.state == "READY" then
                prio = 1
            elseif status.state == "IN_LOG" then
                prio = 1
            elseif status.state == "AVAILABLE" then
                prio = 2
            elseif status.state == "CHAIN_LOCKED" then
                prio = 3
            elseif status.state == "COMPLETED" then
                prio = 4
            end
            entries[#entries + 1] = {
                quest = q,
                status = status,
                prio = prio,
                level = tonumber(q.level) or 60,
                origIdx = origIdx,
            }
        end
    end

    table.sort(entries, function(a, b)
        if a.prio ~= b.prio then return a.prio < b.prio end
        if a.level ~= b.level then return a.level < b.level end
        return a.origIdx < b.origIdx
    end)

    for _, item in ipairs(entries) do
        local q = item.quest
        local status = item.status
        rowIdx = rowIdx + 1
        local row = self.sidePanel.questRows[rowIdx]
        if not row then
            row = CreateFrame("Button", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            row:SetHeight(56)
            row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

            local statusText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            statusText:SetPoint("TOPRIGHT", row, "TOPRIGHT", -7, -6)
            statusText:SetJustifyH("RIGHT")
            statusText:SetWordWrap(false)
            SafeSetFont(statusText, 10, "")
            row.statusText = statusText

            local titleText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            titleText:SetPoint("TOPLEFT", row, "TOPLEFT", 7, -6)
            titleText:SetPoint("RIGHT", statusText, "LEFT", -6, 0)
            titleText:SetJustifyH("LEFT")
            titleText:SetWordWrap(false)
            SafeSetFont(titleText, 12, "")
            row.titleText = titleText

            local mapBtn = CreateRoundedActionButton(
                row,
                56,
                20,
                GetLocalizedUI("WMD_QuestMapShort", "Karte", "Map"),
                "Interface\\Icons\\INV_Misc_Map02"
            )
            mapBtn.__minFitW = 0
            mapBtn.__padRight = 7
            mapBtn:AutoFitWidth(0, 7)
            mapBtn:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -6, 5)
            mapBtn:SetScript("OnClick", function(b)
                local parentRow = b:GetParent()
                local loc = parentRow.startLoc or parentRow.turninLoc
                if loc and Prettier.QuestFrame and Prettier.QuestFrame.ShowLocationOnWorldMap then
                    self:SwitchToWorldMap()
                    Prettier.QuestFrame:ShowLocationOnWorldMap(
                        loc,
                        parentRow.questTitle,
                        parentRow.turninNPC,
                        parentRow.startLoc == nil
                    )
                else
                    Prettier:OpenInstanceFromWorldMap(self.dataID, "quests")
                end
            end)
            row.mapBtn = mapBtn

            local metaText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            metaText:SetPoint("TOPLEFT", titleText, "BOTTOMLEFT", 0, -3)
            metaText:SetPoint("RIGHT", row, "RIGHT", -7, 0)
            metaText:SetJustifyH("LEFT")
            metaText:SetWordWrap(false)
            SafeSetFont(metaText, 10, "")
            metaText:SetTextColor(0.82, 0.78, 0.68)
            row.metaText = metaText

            local objText = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            objText:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 7, 6)
            objText:SetPoint("RIGHT", mapBtn, "LEFT", -6, 0)
            objText:SetJustifyH("LEFT")
            objText:SetWordWrap(false)
            SafeSetFont(objText, 10, "")
            objText:SetTextColor(0.68, 0.68, 0.72)
            row.objText = objText

            row:SetScript("OnEnter", function(r)
                ApplyRoundedBox(r, true, 0.20, 0.16, 0.10, 0.98, 0.95, 0.78, 0.25, 0.98)
                local qObj = r.quest
                if not qObj then return end
                GameTooltip:SetOwner(r, "ANCHOR_LEFT")
                GameTooltip:ClearLines()
                GameTooltip:AddLine(r.questTitle or "Quest", 1, 0.82, 0, true)
                if r.statusTooltipLine then
                    GameTooltip:AddLine(r.statusTooltipLine, 1, 1, 1, true)
                end
                local lvl = qObj.level or 60
                local minLvl = qObj.requires or qObj.minLevel or lvl
                GameTooltip:AddLine(string.format(L.QuestLevelFormat or "Stufe %s (ab St. %s)", tostring(lvl), tostring(minLvl)), 0.75, 0.75, 0.80)

                if r.pickupNPC and r.pickupNPC ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine("|cffffd100" .. (L.QuestStartsAt or "Start:") .. "|r |cffffffff" .. r.pickupNPC .. "|r", 0.90, 0.80, 0.50, true)
                end
                if r.turninNPC and r.turninNPC ~= "" then
                    GameTooltip:AddLine("|cff66e680" .. (L.QuestTurnInAt or "Abgabe:") .. "|r |cffffffff" .. r.turninNPC .. "|r", 0.90, 0.80, 0.50, true)
                end
                if r.objectiveFull and r.objectiveFull ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine("|cffffd100" .. (L.QuestObjectiveHeader or "Ziel:") .. "|r", 1, 0.82, 0)
                    GameTooltip:AddLine(r.objectiveFull, 0.92, 0.92, 0.95, true)
                end
                if r.progressLines and #r.progressLines > 0 then
                    GameTooltip:AddLine(" ")
                    for _, pl in ipairs(r.progressLines) do
                        local pText = type(pl) == "table" and pl.text or tostring(pl)
                        local pDone = type(pl) == "table" and pl.finished or false
                        if pText and pText ~= "" then
                            if pDone then
                                GameTooltip:AddLine("|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t " .. pText, 0.35, 0.95, 0.55, true)
                            else
                                GameTooltip:AddLine("• " .. pText, 0.45, 0.88, 1.0, true)
                            end
                        end
                    end
                end
                if QuestData and QuestData.GetPrereqChain then
                    local chain = QuestData:GetPrereqChain(qObj.id)
                    if chain and #chain > 1 then
                        GameTooltip:AddLine(" ")
                        GameTooltip:AddLine("|cffffd100" .. GetLocalizedUI("WMD_QuestChainHeader", "Questreihe:", "Quest Chain:") .. "|r", 1, 0.82, 0)
                        for sIdx, step in ipairs(chain) do
                            local sIcon = step.completed and "|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t"
                                or (step.inLog and "|TInterface\\GossipFrame\\ActiveQuestIcon:11:11:0:0|t" or "|TInterface\\GossipFrame\\AvailableQuestIcon:11:11:0:0|t")
                            local sCol = step.completed and "|cff2ecc71" or (step.inLog and "|cff00ccff" or "|cffcccccc")
                            GameTooltip:AddLine(string.format("%s %d. %s%s|r", sIcon, sIdx, sCol, step.name or "Quest"), 0.9, 0.9, 0.9, true)
                        end
                    end
                end
                if qObj.rewardItems and #qObj.rewardItems > 0 then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine("|cffffd100" .. (L.QuestRewardsHeader or "Belohnungen:") .. "|r", 1, 0.82, 0)
                    for _, ri in ipairs(qObj.rewardItems) do
                        local itemID = ri[1]
                        local itemName, itemLink, itemQuality = SafeGetItemInfo(itemID)
                        if itemLink then
                            GameTooltip:AddLine("• " .. itemLink, 1, 1, 1)
                        else
                            local qCol = QUALITY_COLORS[ri[3] or itemQuality or 2] or QUALITY_COLORS[2]
                            local fbName = (QuestData and QuestData.LocalizeFreeText and QuestData:LocalizeFreeText(ri[2])) or ri[2] or ("Item #" .. tostring(itemID))
                            GameTooltip:AddLine("• |c" .. qCol[4] .. fbName .. "|r", 1, 1, 1)
                        end
                    end
                end
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(GetLocalizedUI("WMD_QuestClickHint", "|cff55ee77Klick:|r Im AtlasLoot Prettier Quest-Fenster öffnen", "|cff55ee77Click:|r Open in AtlasLoot Prettier Quest View"), 0.70, 0.85, 0.75)
                GameTooltip:Show()
            end)
            row:SetScript("OnLeave", function(r)
                local st = r.statusState
                if st == "COMPLETED" then
                    ApplyRoundedBox(r, true, 0.08, 0.11, 0.08, 0.90, 0.25, 0.55, 0.30, 0.78)
                elseif st == "READY" then
                    ApplyRoundedBox(r, true, 0.08, 0.13, 0.12, 0.95, 0.28, 0.82, 0.55, 0.92)
                elseif st == "IN_LOG" then
                    ApplyRoundedBox(r, true, 0.08, 0.12, 0.16, 0.95, 0.30, 0.70, 0.98, 0.92)
                elseif st == "CHAIN_LOCKED" then
                    ApplyRoundedBox(r, true, 0.12, 0.09, 0.06, 0.94, 0.80, 0.52, 0.22, 0.88)
                else
                    ApplyRoundedBox(r, true, 0.12, 0.09, 0.05, 0.94, 0.78, 0.62, 0.25, 0.90)
                end
                GameTooltip:Hide()
            end)
            row:SetScript("OnClick", function(r, button)
                if button == "RightButton" and Prettier.QuestFrame and Prettier.QuestFrame.ToggleShareMenu then
                    Prettier.QuestFrame:ToggleShareMenu(r, r.quest)
                    return
                end
                Prettier:OpenInstanceFromWorldMap(self.dataID, "quests")
            end)

            self.sidePanel.questRows[rowIdx] = row
        end

        local qID = q.id
        local qTitle = (QuestData and QuestData.GetQuestField and QuestData:GetQuestField(qID, "name", q.name or q.title))
            or q.name or q.title or ("Quest #" .. tostring(qID or rowIdx))
        local pickupNPC = (QuestData and QuestData.GetQuestField and QuestData:GetQuestField(qID, "pickup", q.pickup)) or q.pickup or ""
        local turninNPC = (QuestData and QuestData.GetQuestField and QuestData:GetQuestField(qID, "turnin", q.turnin)) or q.turnin or ""
        local objectiveFull = (QuestData and QuestData.GetQuestField and QuestData:GetQuestField(qID, "objective", q.objective)) or q.objective or ""
        local startLoc = QuestData and QuestData.GetQuestStartMap and QuestData:GetQuestStartMap(q) or nil
        local turninLoc = QuestData and QuestData.GetQuestTurninMap and QuestData:GetQuestTurninMap(q) or nil

        local lvl = tonumber(q.level) or 60
        local minLvl = tonumber(q.requires or q.minLevel) or lvl

        local statusIcon = "|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t"
        local titleColor = "|cffffd100"
        local statusBadge = ""
        local statusTip = ""

        if status.state == "COMPLETED" then
            statusIcon = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t"
            titleColor = "|cff7be092"
            statusBadge = "|cff2ecc71" .. GetLocalizedUI("WMD_QStatusDone", "Erledigt", "Completed") .. "|r"
            statusTip = statusIcon .. " " .. statusBadge
            ApplyRoundedBox(row, true, 0.08, 0.11, 0.08, 0.90, 0.25, 0.55, 0.30, 0.78)
        elseif status.state == "READY" then
            statusIcon = "|TInterface\\GossipFrame\\ActiveQuestIcon:12:12:0:0|t"
            titleColor = "|cff55ff88"
            statusBadge = "|cff2ecc71" .. GetLocalizedUI("WMD_QStatusReady", "Im Log (Fertig)", "In Log (Ready)") .. "|r"
            statusTip = statusIcon .. " " .. statusBadge
            ApplyRoundedBox(row, true, 0.08, 0.13, 0.12, 0.95, 0.28, 0.82, 0.55, 0.92)
        elseif status.state == "IN_LOG" then
            statusIcon = "|TInterface\\GossipFrame\\ActiveQuestIcon:12:12:0:0|t"
            titleColor = "|cff66dcff"
            statusBadge = "|cff00ccff" .. GetLocalizedUI("WMD_QStatusInLog", "Im Questlog", "In Quest Log") .. "|r"
            statusTip = statusIcon .. " " .. statusBadge
            ApplyRoundedBox(row, true, 0.08, 0.12, 0.16, 0.95, 0.30, 0.70, 0.98, 0.92)
        elseif status.state == "CHAIN_LOCKED" then
            statusIcon = "|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t"
            titleColor = "|cffffb84d"
            statusBadge = string.format("|cffff9933" .. GetLocalizedUI("WMD_QStatusChain", "Offen • Vorquest (%d/%d)", "Open • Prereq (%d/%d)") .. "|r", status.chainDone or 0, status.chainTotal or 1)
            statusTip = statusIcon .. " " .. statusBadge
            ApplyRoundedBox(row, true, 0.12, 0.09, 0.06, 0.94, 0.80, 0.52, 0.22, 0.88)
        else
            if playerLevel < minLvl then
                statusBadge = string.format("|cffff5555" .. GetLocalizedUI("WMD_QStatusMinLvl", "Offen (ab St. %d)", "Open (Lv %d)") .. "|r", minLvl)
            else
                statusBadge = "|cffffd100" .. GetLocalizedUI("WMD_QStatusOpen", "Offen", "Open") .. "|r"
            end
            statusTip = statusIcon .. " " .. statusBadge
            ApplyRoundedBox(row, true, 0.12, 0.09, 0.05, 0.94, 0.78, 0.62, 0.25, 0.90)
        end

        row.quest = q
        row.questTitle = qTitle
        row.pickupNPC = pickupNPC
        row.turninNPC = turninNPC
        row.objectiveFull = objectiveFull
        row.statusState = status.state
        row.statusTooltipLine = statusTip
        row.progressLines = status.progress
        row.startLoc = startLoc
        row.turninLoc = turninLoc

        row.statusText:SetText(statusBadge)
        row.titleText:SetText(string.format("%s %s[%d] %s|r", statusIcon, titleColor, lvl, qTitle))

        local metaParts = {}
        metaParts[#metaParts + 1] = string.format(GetLocalizedUI("WMD_QMinLvlShort", "Ab St. %d", "Min Lv %d"), minLvl)
        if pickupNPC ~= "" then
            metaParts[#metaParts + 1] = GetLocalizedUI("WMD_QStartShort", "Start:", "Start:") .. " |cffffffff" .. pickupNPC .. "|r"
        end
        row.metaText:SetText(table.concat(metaParts, "  •  "))

        local hasMapLoc = (startLoc or turninLoc) and true or false
        row.mapBtn:SetShown(hasMapLoc)
        if hasMapLoc and row.mapBtn.AutoFitWidth then
            row.mapBtn:AutoFitWidth(0, 7)
        end
        row.objText:ClearAllPoints()
        row.objText:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 7, 6)
        if hasMapLoc then
            row.objText:SetPoint("RIGHT", row.mapBtn, "LEFT", -6, 0)
        else
            row.objText:SetPoint("RIGHT", row, "RIGHT", -7, 0)
        end

        local formattedProgress = {}
        if type(status.progress) == "table" then
            for _, pEntry in ipairs(status.progress) do
                local pText = type(pEntry) == "table" and pEntry.text or tostring(pEntry or "")
                local pDone = type(pEntry) == "table" and pEntry.finished or false
                if pText and pText ~= "" then
                    formattedProgress[#formattedProgress + 1] = (pDone and "|cff2ecc71" or "|cff66dcff") .. pText .. "|r"
                end
            end
        end

        if #formattedProgress > 0 then
            row.objText:SetText(table.concat(formattedProgress, "  •  "))
        elseif status.state == "CHAIN_LOCKED" and status.openStep and status.openStep.name then
            row.objText:SetText("|cffffaa44" .. GetLocalizedUI("WMD_QNextStep", "Vorquest: ", "Prereq: ") .. "|cffffffff" .. status.openStep.name .. "|r")
        elseif objectiveFull ~= "" then
            local oneLineObj = objectiveFull:gsub("[\r\n]+", " ")
            row.objText:SetText(oneLineObj)
        elseif turninNPC ~= "" then
            row.objText:SetText((L.QuestTurnInAt or "Abgabe:") .. " " .. turninNPC)
        else
            row.objText:SetText("")
        end

        row:SetWidth(rowWidth)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
        row:Show()
        y = y + 59
    end

    self:ApplyScrollLayout(math.max(1, y), 61, self.sidePanel.questRows)
end

function WMD:RenderFloorsTab(child, rowWidth)
    local floors = (self.mapData and self.mapData.floors) or {}
    local y = 0
    for i = 1, #floors do
        local row = self.sidePanel.floorRows[i]
        if not row then
            row = CreateRoundedActionButton(child, rowWidth, 32, "", "Interface\\Icons\\INV_Misc_Map02")
            row:SetScript("OnClick", function(r)
                self.zoom, self.panX, self.panY = 1, 0, 0
                self:RenderMap(r.floorIndex, false)
                self:RefreshSidePanel()
            end)
            self.sidePanel.floorRows[i] = row
        end
        row.floorIndex = i
        row.label:SetText(string.format(Prettier.L.MapFloor or "Ebene %d", i))
        if i == self.currentFloor then
            ApplyRoundedBox(row, true, 0.24, 0.18, 0.09, 0.98, 1.0, 0.84, 0.22, 1.0)
        else
            ApplyRoundedBox(row, true, 0.10, 0.08, 0.06, 0.92, 0.42, 0.33, 0.18, 0.75)
        end
        row:SetWidth(rowWidth)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
        row:Show()
        y = y + 36
    end
    self:ApplyScrollLayout(math.max(1, y), 61, self.sidePanel.floorRows)
end

-- =========================================================================
-- Hooks for OpenMapDungeonView, ForeverDungeonJournal & WorldMapFrame
-- =========================================================================
function WMD:SuppressExternalDungeonMapAddons()
    -- 1. Suppress ForeverDungeonJournal's WorldMap overlay & "Weltkarte" / "Dungeonkarte" toggle button
    local fdj = _G.ForeverDungeonJournal_NS
    if fdj then
        if fdj.DetachWorldMapOverlay then
            pcall(fdj.DetachWorldMapOverlay)
        end
        if not fdj.__prettierWorldMapNeutralized then
            fdj.__prettierWorldMapNeutralized = true
            fdj.RefreshWorldMapOverlay = function()
                if fdj.DetachWorldMapOverlay then
                    pcall(fdj.DetachWorldMapOverlay)
                end
                local t = _G["ForeverDungeonJournalWorldMapToggle"]
                if t and t.Hide then t:Hide() end
            end
        end
    end

    local toggle = _G["ForeverDungeonJournalWorldMapToggle"]
    if toggle then
        if not toggle.__prettierSuppressed then
            toggle.__prettierSuppressed = true
            toggle:SetAlpha(0)
            toggle:EnableMouse(false)
            toggle:HookScript("OnShow", function(btn)
                btn:Hide()
            end)
            toggle.Show = function(btn)
                btn:Hide()
            end
        end
        toggle:Hide()
    end

    -- Also hide any Scarlet Monastery wing buttons created on WorldMapFrame by ForeverDungeonJournal
    local worldMap = _G["WorldMapFrame"]
    if worldMap and worldMap.GetChildren then
        for _, child in ipairs({ worldMap:GetChildren() }) do
            if child and (not child.IsForbidden or not child:IsForbidden()) then
                local okWing, hasWing = pcall(rawget, child, "fdjWing")
                if okWing and hasWing ~= nil then
                    if not child.__prettierSuppressed then
                        child.__prettierSuppressed = true
                        child:SetAlpha(0)
                        child:EnableMouse(false)
                        child:HookScript("OnShow", function(btn) btn:Hide() end)
                        child.Show = function(btn) btn:Hide() end
                    end
                    child:Hide()
                end
            end
        end
    end
end

function WMD:HookOpenMapDungeonView()
    local view = _G["OpenMapDungeonView"]
    if not view or hookedFrames[view] then return end
    hookedFrames[view] = true

    local function SyncFromOpenMap()
        local worldMap = _G["WorldMapFrame"]
        if self.__isClosingWorldMap or not worldMap or not worldMap:IsShown() then
            self:Hide()
            return
        end
        if not view:IsShown() or (view.IsVisible and not view:IsVisible()) then
            self:Hide()
            self:UpdateWorldMapBanner()
            return
        end
        local inst = view.inst
        local dataID, firstBoss = Prettier:ResolveAtlasLootInstance(inst)
        if dataID then
            self.userChoseWorldMap = false
            self:Open(dataID, nil, firstBoss)
        end
    end

    view:HookScript("OnShow", function()
        if C_Timer and C_Timer.After then
            C_Timer.After(0, SyncFromOpenMap)
        else
            SyncFromOpenMap()
        end
    end)
    view:HookScript("OnHide", function()
        self:Hide()
        local worldMap = _G["WorldMapFrame"]
        if self.__isClosingWorldMap or not worldMap or not worldMap:IsShown() then return end
        if C_Timer and C_Timer.After then
            C_Timer.After(0, function()
                if not self.__isClosingWorldMap and worldMap:IsShown() then
                    self:UpdateWorldMapBanner()
                end
            end)
        else
            self:UpdateWorldMapBanner()
        end
    end)
    if view.side and view.side.LightThumbs then
        hooksecurefunc(view.side, "LightThumbs", function()
            local worldMap = _G["WorldMapFrame"]
            if not self.__isClosingWorldMap and worldMap and worldMap:IsShown() and view:IsShown() and (not view.IsVisible or view:IsVisible()) then
                SyncFromOpenMap()
            end
        end)
    end

    local worldMap = _G["WorldMapFrame"]
    if worldMap and worldMap:IsShown() and view:IsShown() then
        SyncFromOpenMap()
    end
end

function WMD:HookWorldMap()
    local worldMap = _G["WorldMapFrame"]
    if not worldMap or hookedFrames[worldMap] then return end
    hookedFrames[worldMap] = true

    local closeBtn = (worldMap.BorderFrame and worldMap.BorderFrame.CloseButton)
        or _G["WorldMapFrameCloseButton"]
        or worldMap.CloseButton
    if closeBtn and closeBtn.HookScript and not hookedFrames[closeBtn] then
        hookedFrames[closeBtn] = true
        closeBtn:HookScript("OnClick", function()
            self.__isClosingWorldMap = true
            self.userChoseWorldMap = false
            self:Hide()
            local openMapView = _G["OpenMapDungeonView"]
            if openMapView and openMapView:IsShown() then
                openMapView:Hide()
            end
            if worldMap:IsShown() and not InCombatLockdown() then
                if HideUIPanel then
                    pcall(HideUIPanel, worldMap)
                end
                if worldMap:IsShown() then
                    pcall(worldMap.Hide, worldMap)
                end
            end
            if C_Timer and C_Timer.After then
                C_Timer.After(0.05, function()
                    self.__isClosingWorldMap = false
                end)
            else
                self.__isClosingWorldMap = false
            end
        end)
    end

    if worldMap:IsShown() then
        self:UpdateWorldMapWindowTitle()
    end

    worldMap:HookScript("OnShow", function()
        self.__isClosingWorldMap = false
        self:SuppressExternalDungeonMapAddons()
        self:UpdateWorldMapWindowTitle()
        self:HookOpenMapDungeonView()
        if C_Timer and C_Timer.After then
            C_Timer.After(0.12, function()
                if self.__isClosingWorldMap or not worldMap:IsShown() then return end
                self:SuppressExternalDungeonMapAddons()
                local openMapView = _G["OpenMapDungeonView"]
                if openMapView and openMapView:IsShown() then
                    self:HookOpenMapDungeonView()
                    return
                end
                local curInstKey = Prettier.GetCurrentPlayerInstanceKey and Prettier:GetCurrentPlayerInstanceKey()
                if curInstKey and not self.userChoseWorldMap then
                    self:Open(curInstKey)
                else
                    self:UpdateWorldMapBanner()
                end
            end)
        end
    end)

    worldMap:HookScript("OnHide", function()
        self.__isClosingWorldMap = true
        self.userChoseWorldMap = false
        self.lastOpenedDataID = nil
        self:Hide()
        if self.worldMapBanner then self.worldMapBanner:Hide() end
        if C_Timer and C_Timer.After then
            C_Timer.After(0, function()
                self.__isClosingWorldMap = false
            end)
        else
            self.__isClosingWorldMap = false
        end
    end)

    if worldMap.QuestLog then
        worldMap.QuestLog:HookScript("OnShow", function()
            if self.__isClosingWorldMap or not worldMap:IsShown() then return end
            if self.mainView and self.mainView:IsShown() then
                self:DockPanels()
                self:RenderMap(self.currentFloor, true)
                self:RefreshSidePanel()
            end
        end)
        worldMap.QuestLog:HookScript("OnHide", function()
            if self.__isClosingWorldMap or not worldMap:IsShown() then return end
            if self.mainView and self.mainView:IsShown() then
                self:DockPanels()
                self:RenderMap(self.currentFloor, true)
                self:RefreshSidePanel()
            end
        end)
    end
end

do
    local watcher = CreateFrame("Frame")
    watcher:RegisterEvent("PLAYER_ENTERING_WORLD")
    watcher:RegisterEvent("ZONE_CHANGED_NEW_AREA")
    watcher:RegisterEvent("ADDON_LOADED")
    watcher:SetScript("OnEvent", function(_, event)
        if event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
            WMD.userChoseWorldMap = false
            WMD.lastOpenedDataID = nil
            WMD.bannerDismissedForKey = nil
            if WMD.worldMapBanner and WMD.worldMapBanner:IsShown() then
                WMD:UpdateWorldMapBanner()
            end
        end
        WMD:SuppressExternalDungeonMapAddons()
        WMD:HookWorldMap()
        if _G["OpenMapDungeonView"] then
            WMD:HookOpenMapDungeonView()
        end
    end)

    hooksecurefunc("CreateFrame", function(_, name)
        if name == "OpenMapDungeonView" then
            if C_Timer and C_Timer.After then
                C_Timer.After(0, function()
                    WMD:HookOpenMapDungeonView()
                end)
            else
                WMD:HookOpenMapDungeonView()
            end
        elseif name == "ForeverDungeonJournalWorldMapToggle" then
            if C_Timer and C_Timer.After then
                C_Timer.After(0, function()
                    WMD:SuppressExternalDungeonMapAddons()
                end)
            else
                WMD:SuppressExternalDungeonMapAddons()
            end
        end
    end)
end
