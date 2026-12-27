-- AtlasLoot Prettier Journal - Handwerkswaren, Ressourcen & Materialien Guide
-- Complete integration of Mining, Herbalism, Skinning, Fishing & Crafting Materials across all 12 WoW locales
local addonName, Prettier = ...
if Prettier.Resources then return end

local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local Resources = {}
Prettier.Resources = Resources

local RL = Prettier.ResourceLocales or {}
local ResourceData = Prettier.ResourceData or {}

-- =========================================================================
-- 1. Profession Skill Detection (All 12 WoW Locales)
-- =========================================================================
local PROFESSION_SKILL_IDS = {
    mining         = 186,
    herbalism      = 182,
    skinning       = 393,
    fishing        = 356,
    materials      = 197, -- Tailoring (optional bonus display)
    blacksmithing  = 164,
    engineering    = 202,
    leatherworking = 165,
    tailoring      = 197,
    alchemy        = 171,
    enchanting     = 333,
    cooking        = 185,
    firstaid       = 129,
    jewelcrafting  = 755, -- OctoWoW
    survival       = 142, -- OctoWoW
}

local PROFESSION_LOCALE_NAMES = {
    mining = {
        "Bergbau", "Mining", "Minage", "Minería", "Mineração", "Estrazione",
        "Горное дело", "채광", "采矿", "採礦",
    },
    herbalism = {
        "Kräuterkunde", "Herbalism", "Herboristerie", "Herboristería", "Herborismo", "Erbalismo",
        "Травничество", "약초채집", "草药学", "草藥學",
    },
    skinning = {
        "Kürschnerei", "Skinning", "Dépeçage", "Desuello", "Esfolamento", "Scuoiatura",
        "Снятие шкур", "무두질", "剥皮", "剝皮",
    },
    fishing = {
        "Angeln", "Fishing", "Pêche", "Pesca",
        "Рыбная ловля", "낚시", "钓鱼", "釣魚",
    },
    materials = {
        "Schneiderei", "Tailoring", "Couture", "Sastrería", "Alfaiataria", "Sartoria",
        "Портняжное дело", "재봉술", "裁缝", "裁縫",
    },
    blacksmithing = {
        "Schmiedekunst", "Blacksmithing", "Forge", "Herrería", "Ferraria", "Forgiatura",
        "Кузнечное дело", "대장기술", "锻造", "鍛造",
    },
    engineering = {
        "Ingenieurskunst", "Engineering", "Ingénierie", "Ingeniería", "Engenharia", "Ingegneria",
        "Инженерное дело", "기계공학", "工程学", "工程學",
    },
    leatherworking = {
        "Lederverarbeitung", "Leatherworking", "Travail du cuir", "Peletería", "Couraria", "Conciatura",
        "Кожевничество", "가죽세공", "制皮", "製皮",
    },
    tailoring = {
        "Schneiderei", "Tailoring", "Couture", "Sastrería", "Alfaiataria", "Sartoria",
        "Портняжное дело", "재봉술", "裁缝", "裁縫",
    },
    alchemy = {
        "Alchimie", "Alchemie", "Alchemy", "Alchimia", "Alquimia",
        "Алхимия", "연금술", "炼金术", "鍊金術",
    },
    enchanting = {
        "Verzauberkunst", "Enchanting", "Enchantement", "Encantamiento", "Encantamento", "Incantamento",
        "Наложение чар", "마법부여", "附魔",
    },
    cooking = {
        "Kochkunst", "Cooking", "Cuisine", "Cocina", "Culinária", "Cucina",
        "Кулинария", "요리", "烹饪", "烹飪",
    },
    firstaid = {
        "Erste Hilfe", "First Aid", "Secourisme", "Primeros auxilios", "Primeiros Socorros", "Primo Soccorso",
        "Первая помощь", "응급치료", "急救",
    },
    -- Métiers propres à OctoWoW
    jewelcrafting = {
        "Juwelierskunst", "Jewelcrafting", "Joaillerie", "Joyería", "Joalheria", "Oreficeria",
        "Ювелирное дело", "보석세공", "珠宝加工", "珠寶設計",
    },
    survival = {
        "Überleben", "Survival", "Survival & Gardening", "Survival and Gardening", "Gardening", "Survie", "Supervivencia", "Sobrevivência", "Sopravvivenza",
        "Выживание", "생존", "生存",
    },
}

local CATEGORY_ICONS = {
    mining    = "Interface\\Icons\\Trade_Mining",
    herbalism = "Interface\\Icons\\Trade_Herbalism",
    skinning  = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
    fishing   = "Interface\\Icons\\Trade_Fishing",
    materials = "Interface\\Icons\\INV_Fabric_PurpleFire_01",
}

function Resources:GetPlayerProfessionSkill(profKey)
    local names = PROFESSION_LOCALE_NAMES[profKey]
    if not names then return nil, nil end

    -- 1. Classic Skill Line API (GetNumSkillLines / GetSkillLineInfo)
    if _G.GetNumSkillLines and _G.GetSkillLineInfo then
        local numSkills = _G.GetNumSkillLines() or 0
        for i = 1, numSkills do
            local skillName, isHeader, _, skillRank, _, skillModifier, skillMaxRank = _G.GetSkillLineInfo(i)
            if not isHeader and skillName then
                for _, validName in ipairs(names) do
                    if skillName == validName or string.lower(skillName) == string.lower(validName) then
                        local effectiveRank = (skillRank or 0) + (skillModifier or 0)
                        return effectiveRank, skillMaxRank or 300, skillName
                    end
                end
            end
        end
    end

    -- 2. Modern / Hybrid GetProfessions API
    if _G.GetProfessions and _G.GetProfessionInfo then
        local targetLineID = PROFESSION_SKILL_IDS[profKey]
        local p1, p2, arch, fish, cook, firstAid = _G.GetProfessions()
        local indices = { p1, p2, arch, fish, cook, firstAid }
        for _, idx in ipairs(indices) do
            if idx then
                local name, _, rank, maxRank, _, _, skillLine, rankMod = _G.GetProfessionInfo(idx)
                if targetLineID and skillLine == targetLineID then
                    return (rank or 0) + (rankMod or 0), maxRank or 300, name
                end
                if name then
                    for _, validName in ipairs(names) do
                        if name == validName or string.lower(name) == string.lower(validName) then
                            return (rank or 0) + (rankMod or 0), maxRank or 300, name
                        end
                    end
                end
            end
        end
    end

    -- 3. C_TradeSkillUI Fallback
    if _G.C_TradeSkillUI and _G.C_TradeSkillUI.GetAllProfessionTradeSkillLines then
        local targetLineID = PROFESSION_SKILL_IDS[profKey]
        local ok, lines = pcall(_G.C_TradeSkillUI.GetAllProfessionTradeSkillLines)
        if ok and type(lines) == "table" then
            for _, lineID in ipairs(lines) do
                if lineID == targetLineID and _G.C_TradeSkillUI.GetProfessionInfoBySkillLineID then
                    local okInfo, info = pcall(_G.C_TradeSkillUI.GetProfessionInfoBySkillLineID, lineID)
                    if okInfo and type(info) == "table" and (info.maxSkillLevel or 0) > 0 then
                        return info.skillLevel or 0, info.maxSkillLevel or 300, info.professionName
                    end
                end
            end
        end
    end

    return nil, nil, nil
end

-- =========================================================================
-- 2. Zone & Resource Name Localization Helpers
-- =========================================================================
local ZoneLevelLookup = nil
local function EnsureZoneLevelLookup()
    if ZoneLevelLookup then return ZoneLevelLookup end
    ZoneLevelLookup = {}
    local lzData = Prettier.LevelZones and Prettier.LevelZones.ZoneData
    if lzData then
        for _, secList in pairs(lzData) do
            if type(secList) == "table" then
                for _, z in ipairs(secList) do
                    if z and z.name and not ZoneLevelLookup[z.name] then
                        ZoneLevelLookup[z.name] = z
                    end
                end
            end
        end
    end
    return ZoneLevelLookup
end

function Resources:GetZoneMetadata(zoneName)
    local lookup = EnsureZoneLevelLookup()
    return zoneName and lookup[zoneName] or nil
end

function Resources:GetLocalizedResourceName(item)
    if not item then return "" end
    if RL[item.name] then
        return RL[item.name]
    end
    return item.name or ""
end

function Resources:GetResourceIcon(item, catKey)
    if not item then
        return CATEGORY_ICONS[catKey] or "Interface\\Icons\\INV_Misc_QuestionMark"
    end
    if item.itemID then
        if _G.GetItemInfoInstant then
            local _, _, _, _, iconTex = _G.GetItemInfoInstant(item.itemID)
            if iconTex then return iconTex end
        end
        if _G.GetItemIcon then
            local iconTex = _G.GetItemIcon(item.itemID)
            if iconTex then return iconTex end
        end
        if _G.C_Item and _G.C_Item.GetItemIconByID then
            local iconTex = _G.C_Item.GetItemIconByID(item.itemID)
            if iconTex then return iconTex end
        end
    end
    return item.icon or CATEGORY_ICONS[catKey] or "Interface\\Icons\\INV_Misc_QuestionMark"
end

function Resources:GetLocalizedZoneName(zone)
    if not zone then return "" end
    if type(zone) == "string" then
        local meta = self:GetZoneMetadata(zone)
        if meta and Prettier.LevelZones and Prettier.LevelZones.GetLocalizedZoneName then
            return Prettier.LevelZones:GetLocalizedZoneName(meta) or zone
        end
        if Prettier.LevelZones and Prettier.LevelZones.GetLocalizedZoneName then
            local loc = Prettier.LevelZones:GetLocalizedZoneName(zone)
            if loc and loc ~= "" then return loc end
        end
        return RL[zone] or zone
    end
    -- IMPORTANT FIX: If the zone is a dungeon/raid instance (e.g. "Die Höhlen des Wehklagens" with mapID 1413)
    -- or a custom OctoWoW zone, do NOT call C_Map.GetMapInfo(1413) directly because that returns
    -- the parent outdoor zone ("Das Brachland"), causing duplicate "Das Brachland" entries!
    local zName = zone.name or ""
    local meta = self:GetZoneMetadata(zName)
    if zone.isInstance or (meta and meta.nplayers ~= nil) then
        if Prettier.LevelZones and Prettier.LevelZones.GetLocalizedZoneName then
            return Prettier.LevelZones:GetLocalizedZoneName({
                name = zName,
                mapID = zone.mapID,
                nplayers = (meta and meta.nplayers) or 5,
            }) or zName
        end
        return RL[zName] or zName
    end

    if Prettier.LevelZones and Prettier.LevelZones.GetLocalizedZoneName then
        return Prettier.LevelZones:GetLocalizedZoneName(meta or zone) or zName
    end

    if zone.mapID and C_Map and C_Map.GetMapInfo then
        local info = C_Map.GetMapInfo(zone.mapID)
        if info and info.name and info.name ~= "" then
            return info.name
        end
    end
    return RL[zName] or zName
end

function Resources:GetCategoryTitle(catKey)
    if catKey == "mining" then return RL.TAB_MINING or "Mining"
    elseif catKey == "herbalism" then return RL.TAB_HERBALISM or "Herbalism"
    elseif catKey == "skinning" then return RL.TAB_SKINNING or "Skinning"
    elseif catKey == "fishing" then return RL.TAB_FISHING or "Fishing"
    elseif catKey == "materials" then return RL.TAB_MATERIALS or "Materials"
    end
    return RL.HEADER_RESOURCES_TITLE or "Resources"
end

function Resources:GetCountUnitLabel(catKey)
    if catKey == "fishing" then
        return RL.SPOTS_UNIT or "Spots"
    elseif catKey == "materials" then
        return RL.MOBS_UNIT or "Sources"
    end
    return RL.NODES_UNIT or "Nodes"
end

-- =========================================================================
-- 3. Persistent State & SavedVariables Helpers
-- =========================================================================
Resources.selectedCategory = "mining"
Resources.onlyGatherable = false
Resources.searchQuery = ""
Resources.selectedResource = nil
Resources.selectedZone = nil
Resources.accordionState = {}

local function LoadSavedState()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if type(db) == "table" then
        if db.resourcesCategory and ResourceData[db.resourcesCategory] then
            Resources.selectedCategory = db.resourcesCategory
        end
        if db.resourcesOnlyGatherable ~= nil then
            Resources.onlyGatherable = (db.resourcesOnlyGatherable == true or db.resourcesOnlyGatherable == 1)
        end
        if type(db.resourcesAccordionState) == "table" then
            for k, v in pairs(db.resourcesAccordionState) do
                Resources.accordionState[k] = (v == true)
            end
        end
    end
end

local function SaveState()
    if type(_G.AtlasLoot_Prettier_StandaloneDB) ~= "table" then
        _G.AtlasLoot_Prettier_StandaloneDB = {}
    end
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    db.resourcesCategory = Resources.selectedCategory
    db.resourcesOnlyGatherable = Resources.onlyGatherable
    db.resourcesAccordionState = Resources.accordionState
end

-- =========================================================================
-- 4. World Map, Zone Guide & AtlasLoot Navigation Actions
-- =========================================================================
function Resources:ShowZoneOnWorldMap(zone)
    if not zone then return end
    local meta = self:GetZoneMetadata(zone.name)
    local target = {
        name = zone.name,
        mapID = zone.mapID or (meta and meta.mapID),
        x = zone.x or (meta and meta.x),
        y = zone.y or (meta and meta.y),
        location = (meta and meta.location) or nil,
        nplayers = zone.isInstance and ((meta and meta.nplayers) or 5) or (meta and meta.nplayers),
    }
    if Prettier.LevelZones and Prettier.LevelZones.ShowZoneOnWorldMap then
        Prettier.LevelZones:ShowZoneOnWorldMap(target)
    end
end

function Resources:OpenZoneOrLoot(zone)
    if not zone then return end
    local meta = self:GetZoneMetadata(zone.name)
    local atlasMod = zone.atlasMod or (meta and meta.atlasMod)
    local atlasKey = zone.atlasKey or (meta and meta.atlasKey)

    if self:IsShown() and Prettier.PushNavHistory then
        Prettier:PushNavHistory({
            module = "Resources",
            label = RL.HEADER_RESOURCES_TITLE or "Ressourcen",
            subLabel = self.selectedResource and self:GetLocalizedResourceName(self.selectedResource) or self:GetLocalizedZoneName(zone),
            category = self.selectedCategory,
            selectedResource = self.selectedResource,
            selectedZone = self.selectedZone or zone,
        })
    end

    if (zone.isInstance or (meta and meta.nplayers)) and atlasMod and atlasKey then
        if Prettier.LevelZones and Prettier.LevelZones.OpenInAtlasLoot then
            self:Hide()
            Prettier.LevelZones:OpenInAtlasLoot({
                atlasMod = atlasMod,
                atlasKey = atlasKey,
            })
            return
        end
    end

    -- Outdoor zone: open directly in LevelZones ("Levelgebiete") module and select that zone!
    if Prettier.LevelZones then
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        self:Hide()
        if meta then
            Prettier.LevelZones.selectedEntry = meta
            local cat = "zones"
            if meta.nplayers then
                cat = (type(meta.nplayers) == "string") and "pvp" or "dungeons"
            end
            Prettier.LevelZones:Show(cat)
        else
            Prettier.LevelZones:Show("zones")
        end
    end
end

-- =========================================================================
-- 5. Tooltips for Resource Header Rows & Zone Sub-Rows
-- =========================================================================
local function ShowResourceHeaderTooltip(btn, item, catKey, curSkill, maxSkill)
    if not btn or not item or not GameTooltip then return end
    local displayName = Resources:GetLocalizedResourceName(item)
    local pLevel = UnitLevel and UnitLevel("player") or 60

    GameTooltip:SetOwner(btn, "ANCHOR_RIGHT")
    GameTooltip:ClearLines()
    GameTooltip:AddLine(displayName, 1.0, 0.82, 0.0)
    GameTooltip:AddLine(Resources:GetCategoryTitle(catKey), 0.65, 0.65, 0.65)
    GameTooltip:AddLine(" ")

    if (item.minSkill or 0) > 0 then
        local r, g, b = 1.0, 0.82, 0.0
        if curSkill then
            if curSkill >= item.minSkill then
                r, g, b = 0.28, 0.95, 0.28
            else
                r, g, b = 1.0, 0.28, 0.28
            end
        end
        GameTooltip:AddDoubleLine(RL.DETAIL_REQ_SKILL or "Required Skill:", tostring(item.minSkill), 0.8, 0.8, 0.8, r, g, b)
        local skillStr = curSkill and string.format("%d / %d", curSkill, maxSkill or 300) or (RL.NOT_LEARNED or "Not learned")
        GameTooltip:AddDoubleLine(RL.DETAIL_YOUR_SKILL or "Your Skill:", skillStr, 0.8, 0.8, 0.8, r, g, b)
    elseif item.reqLevel then
        local r, g, b = (pLevel >= item.reqLevel) and 0.28 or 1.0, (pLevel >= item.reqLevel) and 0.95 or 0.28, 0.28
        GameTooltip:AddDoubleLine(RL.DETAIL_REQ_LEVEL or "Recommended Level:", string.format(RL.LEVEL_FMT or "Level %d+", item.reqLevel), 0.8, 0.8, 0.8, r, g, b)
    end

    local usedByText = item.usedBy and (RL[item.usedBy] or item.usedBy)
    if usedByText and usedByText ~= "" then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(usedByText, 0.90, 0.86, 0.76, true)
    end

    if item.zones and #item.zones > 0 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(string.format(RL.DETAIL_TOP_ZONES_HEADER or "Farming Zones (%d):", #item.zones), 1.0, 0.82, 0.0)
        local unitLbl = Resources:GetCountUnitLabel(catKey)
        local maxShow = math.min(#item.zones, 5)
        for i = 1, maxShow do
            local z = item.zones[i]
            local zName = Resources:GetLocalizedZoneName(z)
            GameTooltip:AddDoubleLine("  • " .. zName, string.format("%d %s", z.count or 0, unitLbl), 0.92, 0.92, 0.92, 1.0, 0.82, 0.0)
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(RL.CLICK_RESOURCE_HINT or "", 0.75, 0.75, 0.75, true)
    GameTooltip:Show()
end

local function ShowOriginalItemTooltip(owner, item, catKey, curSkill, maxSkill)
    if not owner or not item or not GameTooltip then return end
    local itemID = item.itemID
    if not itemID then
        ShowResourceHeaderTooltip(owner, item, catKey, curSkill, maxSkill)
        return
    end

    if _G.C_Item and _G.C_Item.RequestLoadItemDataByID then
        pcall(_G.C_Item.RequestLoadItemDataByID, itemID)
    end

    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    GameTooltip:ClearLines()
    if GameTooltip.SetItemByID then
        GameTooltip:SetItemByID(itemID)
    else
        local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
        local _, itemLink = fnInfo and fnInfo(itemID) or nil, nil
        GameTooltip:SetHyperlink(itemLink or ("item:" .. tostring(itemID)))
    end
    GameTooltip:Show()
end

local function HandleResourceItemModifiedClick(item)
    if not item or not item.itemID then return false end
    local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
    local _, itemLink = fnInfo and fnInfo(item.itemID) or nil, nil
    if itemLink and HandleModifiedItemClick and IsModifiedClick() then
        return HandleModifiedItemClick(itemLink)
    end
    return false
end

local function ShowZoneSubRowTooltip(row, zone, item, catKey)
    if not row or not zone or not GameTooltip then return end
    local zName = Resources:GetLocalizedZoneName(zone)
    local resName = Resources:GetLocalizedResourceName(item)
    local unitLbl = Resources:GetCountUnitLabel(catKey)
    local meta = Resources:GetZoneMetadata(zone.name)
    local pLevel = UnitLevel and UnitLevel("player") or 60

    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:ClearLines()
    GameTooltip:AddLine(zName, 1.0, 0.82, 0.0)
    GameTooltip:AddLine(resName, 0.65, 0.82, 1.0)
    GameTooltip:AddLine(" ")

    GameTooltip:AddDoubleLine(unitLbl .. ":", tostring(zone.count or 0), 0.8, 0.8, 0.8, 1.0, 0.82, 0.0)

    if meta and meta.min and meta.max then
        local r, g, b = 1.0, 0.82, 0.0
        if Prettier.LevelZones and Prettier.LevelZones.GetLevelStatusColor then
            r, g, b = Prettier.LevelZones:GetLevelStatusColor(meta.min, meta.max, pLevel, false)
        end
        local lvlStr = (meta.min == meta.max) and tostring(meta.min) or string.format("%d - %d", meta.min, meta.max)
        GameTooltip:AddDoubleLine("Level:", lvlStr, 0.8, 0.8, 0.8, r, g, b)
    end

    if Prettier.GetZoneLore then
        local shortLore = Prettier:GetZoneLore(zone.name)
        if shortLore and shortLore ~= "" then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(shortLore, 0.90, 0.86, 0.76, true)
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(RL.CLICK_ZONE_HINT or "", 0.75, 0.75, 0.75, true)
    GameTooltip:Show()
end

-- =========================================================================
-- 6. Right-Side Detail Panel Renderer & Spoken Audio Integration
-- =========================================================================
function Resources:ResolveSpokenAudioTarget(zone)
    if not zone then return nil, nil end
    if Prettier.LevelZones and Prettier.LevelZones.ResolveSpokenAudioTarget then
        local meta = self:GetZoneMetadata(zone.name)
        return Prettier.LevelZones:ResolveSpokenAudioTarget({
            name = zone.name,
            mapID = zone.mapID or (meta and meta.mapID),
        })
    end
    local SP = _G.SpokenPlaces
    if not SP or not SP.HasAudio then return nil, nil end
    if zone.mapID and SP:HasAudio(zone.mapID, nil) then
        return zone.mapID, nil
    end
    return nil, nil
end

function Resources:EnsureSpokenCallbackRegistered()
    if self.spokenCallbackRegistered then return end
    local SP = _G.SpokenPlaces
    if SP and SP.OnAudioChanged then
        self.spokenCallbackRegistered = true
        SP:OnAudioChanged(function()
            if Resources.rightDetailPanel and Resources.rightDetailPanel:IsShown() then
                Resources:RefreshSpokenPlayButton()
            end
        end)
    elseif _G.Spoken and _G.Spoken.RegisterCallback then
        self.spokenCallbackRegistered = true
        _G.Spoken:RegisterCallback("AUDIO_CHANGED", function()
            if Resources.rightDetailPanel and Resources.rightDetailPanel:IsShown() then
                Resources:RefreshSpokenPlayButton()
            end
        end)
    end
end

function Resources:RefreshSpokenPlayButton()
    local panel = self.rightDetailPanel
    if not panel or not panel.loreHeaderRow then return end
    local headerRow = panel.loreHeaderRow

    self:EnsureSpokenCallbackRegistered()

    if not panel.spokenPlayBtn and _G.Spoken and _G.Spoken.CreateRoundButton then
        local roundBtn = _G.Spoken:CreateRoundButton(headerRow, "play")
        roundBtn:SetPoint("RIGHT", headerRow, "RIGHT", -2, 0)
        roundBtn:SetScript("OnClick", function(selfBtn)
            if Prettier.LevelZones and Prettier.LevelZones.OnSpokenPlayButtonClick then
                Prettier.LevelZones:OnSpokenPlayButtonClick(selfBtn)
                Resources:RefreshSpokenPlayButton()
            end
        end)
        roundBtn:SetScript("OnEnter", function(selfBtn)
            if Prettier.LevelZones and Prettier.LevelZones.OnSpokenPlayButtonEnter then
                Prettier.LevelZones:OnSpokenPlayButtonEnter(selfBtn)
            end
        end)
        roundBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        panel.spokenPlayBtn = roundBtn
        if panel.fallbackSpokenBtn then
            panel.fallbackSpokenBtn:Hide()
        end
    end

    local btn = panel.spokenPlayBtn or panel.fallbackSpokenBtn
    if not btn then return end

    local audioMapID, audioAreaKey = self:ResolveSpokenAudioTarget(self.selectedZone)
    if not audioMapID then
        btn.audioMapID = nil
        btn.audioAreaKey = nil
        btn:Hide()
        return
    end

    btn.audioMapID = audioMapID
    btn.audioAreaKey = audioAreaKey
    local state = "play"
    if Prettier.LevelZones and Prettier.LevelZones.GetSpokenPlayState then
        state = Prettier.LevelZones:GetSpokenPlayState(audioMapID, audioAreaKey)
    end
    btn.spokenState = state

    if btn.SetState then
        btn:SetState(state)
    end
    if btn.SetPlaying then
        btn:SetPlaying(state == "stop")
    end
    if btn.UpdateFallbackVisual then
        btn:UpdateFallbackVisual(state)
    end
    btn:Show()
end

function Resources:RenderSelectedResourceDetails(item, selectedZone)
    local rp = self.rightDetailPanel
    if not rp then return end

    local accentHex = (Prettier.GetAccentHex and Prettier:GetAccentHex()) or "|cffffd100"
    if rp.title then
        rp.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if rp.icon then
        rp.iconBorder = Utils.ApplyIconBorder(rp.icon, rp.iconBorder, 32)
    end
    if rp.loreDivider then
        rp.loreDivider:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.45)
    end
    if rp.loreHeaderTitle then
        rp.loreHeaderTitle:SetText(accentHex .. (RL.DETAIL_USED_BY_HEADER or "Crafting & Profession Uses:") .. "|r")
    end
    if rp.actionBtn and rp.actionBtn.Label then
        rp.actionBtn.Label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end

    local catKey = self.selectedCategory or "mining"
    if not item then
        local list = ResourceData[catKey]
        item = list and list[1]
    end
    if not item then return end

    if not selectedZone and item.zones and #item.zones > 0 then
        selectedZone = item.zones[1]
    end
    self.selectedResource = item
    self.selectedZone = selectedZone

    local displayName = self:GetLocalizedResourceName(item)
    local catTitle = self:GetCategoryTitle(catKey)
    local curSkill, maxSkill = self:GetPlayerProfessionSkill(catKey)
    local pLevel = UnitLevel and UnitLevel("player") or 60

    rp.icon:SetTexture(self:GetResourceIcon(item, catKey))
    rp.title:SetText(displayName)

    if (item.minSkill or 0) > 0 then
        rp.subTitle:SetText(string.format("%s  •  %s", catTitle, string.format(RL.SKILL_FMT or "Skill %d", item.minSkill)))
    elseif item.reqLevel then
        rp.subTitle:SetText(string.format("%s  •  %s", catTitle, string.format(RL.LEVEL_FMT or "Level %d+", item.reqLevel)))
    else
        rp.subTitle:SetText(catTitle)
    end

    -- Top Metadata Lines
    local metaLines = {}
    if (item.minSkill or 0) > 0 then
        local hex = accentHex
        local statusTxt = RL.NOT_LEARNED or "Not learned"
        if curSkill then
            if curSkill >= item.minSkill then
                hex = "|cff47f247"
                statusTxt = RL.DETAIL_STATUS_READY or "Can be gathered now"
            else
                hex = "|cffff4747"
                statusTxt = string.format(RL.DETAIL_STATUS_LOW or "Need %d more points", item.minSkill - curSkill)
            end
        end
        metaLines[#metaLines + 1] = string.format("%s%s|r %s%d|r", accentHex, RL.DETAIL_REQ_SKILL or "Required Skill:", hex, item.minSkill)
        local yourSkillTxt = curSkill and string.format("%s%d / %d|r", hex, curSkill, maxSkill or 300) or ("|cffff5555" .. (RL.NOT_LEARNED or "Not learned") .. "|r")
        metaLines[#metaLines + 1] = string.format("%s%s|r %s", accentHex, RL.DETAIL_YOUR_SKILL or "Your Skill:", yourSkillTxt)
        metaLines[#metaLines + 1] = string.format("%s%s|r %s%s|r", accentHex, RL.DETAIL_STATUS or "Status:", hex, statusTxt)
    else
        local reqLvl = item.reqLevel or 1
        local hex = (pLevel >= reqLvl) and "|cff47f247" or "|cffff4747"
        local statusTxt = (pLevel >= reqLvl) and (RL.DETAIL_STATUS_READY or "Can be farmed now") or string.format(RL.DETAIL_STATUS_LEVEL_LOW or "Recommended from Level %d", reqLvl)
        metaLines[#metaLines + 1] = string.format("%s%s|r %s%s|r", accentHex, RL.DETAIL_REQ_LEVEL or "Recommended Level:", hex, string.format(RL.LEVEL_FMT or "Level %d+", reqLvl))
        metaLines[#metaLines + 1] = string.format("%s%s|r %s%s|r", accentHex, RL.DETAIL_STATUS or "Status:", hex, statusTxt)
    end

    if selectedZone then
        local zName = self:GetLocalizedZoneName(selectedZone)
        local unitLbl = self:GetCountUnitLabel(catKey)
        metaLines[#metaLines + 1] = string.format("%s%s|r |cff00ccff%s|r |cffaaaaaa(%d %s)|r", accentHex, RL.DETAIL_SELECTED_ZONE or "Selected Zone:", zName, selectedZone.count or 0, unitLbl)
    end

    rp.infoText:SetText(table.concat(metaLines, "\n"))

    -- Scrollable Crafting Uses, Selected Zone Lore & Full Zone List
    local bodyLines = {}
    local usedByText = item.usedBy and (RL[item.usedBy] or item.usedBy)
    if usedByText and usedByText ~= "" then
        bodyLines[#bodyLines + 1] = "|cffffedd6" .. usedByText .. "|r"
        bodyLines[#bodyLines + 1] = " "
    end

    if selectedZone and Prettier.GetZoneLore then
        local shortLore = Prettier:GetZoneLore(selectedZone.name)
        if shortLore and shortLore ~= "" then
            local selZName = self:GetLocalizedZoneName(selectedZone)
            bodyLines[#bodyLines + 1] = "|cff00ccff" .. selZName .. ":|r |cffebe3d2" .. shortLore .. "|r"
            bodyLines[#bodyLines + 1] = " "
        end
    end

    self:RefreshSpokenPlayButton()

    if item.zones and #item.zones > 0 then
        local unitLbl = self:GetCountUnitLabel(catKey)
        bodyLines[#bodyLines + 1] = accentHex .. string.format(RL.DETAIL_TOP_ZONES_HEADER or "Farming Zones & Instances (%d):", #item.zones) .. "|r"
        for i = 1, #item.zones do
            local z = item.zones[i]
            local zName = self:GetLocalizedZoneName(z)
            local meta = self:GetZoneMetadata(z.name)
            local lvlPart = ""
            if meta and meta.min and meta.max then
                local rStr = (meta.min == meta.max) and tostring(meta.min) or string.format("%d-%d", meta.min, meta.max)
                lvlPart = string.format(" |cff888888[%s]|r", rStr)
            end
            local isSel = (selectedZone and selectedZone.name == z.name)
            local prefix = isSel and ("  |cff00ff00•|r " .. accentHex) or "  |cff888888•|r |cffe6e6e6"
            local instTag = z.isInstance and (" |cff00ccff(" .. (RL.INSTANCE_BADGE or "Instance") .. ")|r") or ""
            bodyLines[#bodyLines + 1] = string.format("%s%s|r%s%s — %s%d %s|r", prefix, zName, instTag, lvlPart, accentHex, z.count or 0, unitLbl)
        end
    end

    rp.loreText:SetText(table.concat(bodyLines, "\n"))
    local textHeight = rp.loreText:GetStringHeight() or 120
    local childH = math.max(120, textHeight + 16)
    rp.loreScrollChild:SetHeight(childH)
    if rp.loreScrollFrame then
        rp.loreScrollFrame:SetVerticalScroll(0)
        local visH = rp.loreScrollFrame:GetHeight()
        if not visH or visH <= 10 then visH = 200 end
        Utils.UpdateScrollBar(rp.loreScrollFrame, childH, visH)
    end

    -- Configure Bottom Action Buttons
    if rp.mapBtn then
        rp.mapBtn.targetZone = selectedZone
        rp.mapBtn:SetShown(selectedZone ~= nil)
    end
    if rp.actionBtn then
        rp.actionBtn.targetZone = selectedZone
        if selectedZone then
            local meta = self:GetZoneMetadata(selectedZone.name)
            local hasLoot = (selectedZone.isInstance or (meta and meta.nplayers)) and (selectedZone.atlasKey or (meta and meta.atlasKey))
            if hasLoot then
                rp.actionBtn.Label:SetText("|TInterface\\Icons\\INV_Misc_Head_Dragon_01:12:12:0:0:64:64:5:59:5:59|t " .. (RL.DETAIL_OPEN_LOOT_BTN or "Instance Loot"))
            else
                rp.actionBtn.Label:SetText("|TInterface\\Icons\\INV_Misc_Map02:12:12:0:0:64:64:5:59:5:59|t " .. (RL.DETAIL_OPEN_ZONE_BTN or "Zone Guide"))
            end
            rp.actionBtn:Show()
        else
            rp.actionBtn:Hide()
        end
    end
end

-- =========================================================================
-- 7. Left Accordion List Renderer
-- =========================================================================
function Resources:RenderAccordion()
    local panel = self.leftMainPanel
    if not panel or not panel.accordionContainer then return end

    local catKey = self.selectedCategory or "mining"
    local curSkill, maxSkill = self:GetPlayerProfessionSkill(catKey)
    local pLevel = UnitLevel and UnitLevel("player") or 60
    local accentHex = (Prettier.GetAccentHex and Prettier:GetAccentHex()) or "|cffffd100"

    -- 1. Update Category Tab Highlights
    if panel.tabButtons then
        for key, btn in pairs(panel.tabButtons) do
            if key == catKey then
                btn.isActive = true
                Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
                btn.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
            else
                btn.isActive = false
                Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)
                btn.Text:SetTextColor(0.75, 0.75, 0.78, 1)
            end
        end
    end

    -- 2. Update Profession Skill / Level Status Text & Filter Checkbox
    if panel.statusText then
        local catTitle = self:GetCategoryTitle(catKey)
        if catKey == "materials" then
            if curSkill then
                panel.statusText:SetText(string.format("%s%s:|r |cff47f247%d|r / %d   |cffaaaaaa(%s %d)|r", accentHex, RL.CHAR_LEVEL_STATUS or "Level", pLevel, 60, RL.TAB_MATERIALS or "Tailoring", curSkill))
            else
                panel.statusText:SetText(string.format("%s%s|r |cff47f247%d|r", accentHex, RL.CHAR_LEVEL_STATUS or "Character Level:", pLevel))
            end
        else
            if curSkill then
                panel.statusText:SetText(string.format("%s%s:|r |cff47f247%d|r |cffffffff/ %d|r", accentHex, catTitle, curSkill, maxSkill or 300))
            else
                panel.statusText:SetText(string.format("%s%s:|r |cffff4747%s|r", accentHex, catTitle, RL.NOT_LEARNED or "Not learned"))
            end
        end
    end

    if panel.filterCheck then
        panel.filterCheck:SetChecked(self.onlyGatherable)
    end

    -- 3. Build Filtered Resource & Zone List
    local rawList = ResourceData[catKey] or {}
    local queryLower = string.lower(self.searchQuery or "")
    local isSearching = (queryLower ~= "")

    local container = panel.accordionContainer
    container.headers = container.headers or {}
    container.rows = container.rows or {}

    for _, h in ipairs(container.headers) do h:Hide() end
    for _, r in ipairs(container.rows) do r:Hide() end

    local sfWidth = (panel.scrollFrame and panel.scrollFrame:GetWidth()) or 512
    if sfWidth <= 50 then sfWidth = 512 end
    container:SetWidth(sfWidth)
    panel.scrollChild:SetWidth(sfWidth)

    local yOffset = 2
    local headerIdx = 0
    local rowIdx = 0
    local firstVisibleResource = nil
    local firstVisibleZone = nil
    local unitLbl = self:GetCountUnitLabel(catKey)

    for _, item in ipairs(rawList) do
        local canGather = true
        if self.onlyGatherable then
            if (item.minSkill or 0) > 0 then
                if curSkill and curSkill < item.minSkill then
                    canGather = false
                end
            elseif item.reqLevel and pLevel < item.reqLevel then
                canGather = false
            end
        end

        if canGather then
            local displayName = self:GetLocalizedResourceName(item)
            local nameMatches = (not isSearching) or (string.find(string.lower(displayName), queryLower, 1, true) ~= nil) or (string.find(string.lower(item.name or ""), queryLower, 1, true) ~= nil)

            local matchingZones = {}
            if item.zones then
                for _, z in ipairs(item.zones) do
                    local zLocal = self:GetLocalizedZoneName(z)
                    if nameMatches or (isSearching and (string.find(string.lower(zLocal), queryLower, 1, true) ~= nil or string.find(string.lower(z.name or ""), queryLower, 1, true) ~= nil)) then
                        matchingZones[#matchingZones + 1] = z
                    end
                end
            end

            if #matchingZones > 0 then
                if not firstVisibleResource then
                    firstVisibleResource = item
                    firstVisibleZone = matchingZones[1]
                end

                headerIdx = headerIdx + 1
                local header = container.headers[headerIdx]
                if not header then
                    header = CreateFrame("Button", nil, container, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    header:SetHeight(26)
                    Utils.SetBackdrop(header, Media.Backdrops.Row, Colors.Element, Colors.Border)

                    local leftBar = header:CreateTexture(nil, "OVERLAY")
                    leftBar:SetPoint("TOPLEFT", header, "TOPLEFT", 2, -2)
                    leftBar:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 2, 2)
                    leftBar:SetWidth(3)
                    leftBar:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    leftBar:Hide()
                    header.LeftBar = leftBar

                    local icon = header:CreateTexture(nil, "ARTWORK")
                    icon:SetSize(18, 18)
                    icon:SetPoint("LEFT", header, "LEFT", 8, 0)
                    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                    header.Icon = icon
                    header.IconBorder = Utils.ApplyIconBorder(icon, nil, 18)

                    local iconHitBtn = CreateFrame("Button", nil, header)
                    iconHitBtn:SetSize(22, 22)
                    iconHitBtn:SetPoint("CENTER", icon, "CENTER", 0, 0)
                    iconHitBtn:SetFrameLevel(header:GetFrameLevel() + 5)
                    iconHitBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
                    header.IconHitBtn = iconHitBtn

                    local hTitle = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                    hTitle:SetPoint("LEFT", icon, "RIGHT", 9, 0)
                    hTitle:SetJustifyH("LEFT")
                    hTitle:SetWordWrap(false)
                    hTitle:SetShadowColor(0, 0, 0, 0.95)
                    hTitle:SetShadowOffset(1, -1)
                    header.TitleText = hTitle

                    local hToggle = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                    hToggle:SetPoint("RIGHT", header, "RIGHT", -8, 0)
                    hToggle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.95)
                    header.ToggleSign = hToggle

                    local hSkill = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    hSkill:SetPoint("RIGHT", hToggle, "LEFT", -8, 0)
                    hSkill:SetJustifyH("RIGHT")
                    header.SkillText = hSkill

                    hTitle:SetPoint("RIGHT", hSkill, "LEFT", -8, 0)
                    container.headers[headerIdx] = header
                end

                header:ClearAllPoints()
                header:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -yOffset)
                header:SetWidth(sfWidth)

                local stateKey = catKey .. "_" .. (item.id or item.name)
                local isExpanded = isSearching or (self.accordionState[stateKey] == true)
                local isSelectedRes = (self.selectedResource == item)

                if isSelectedRes or isExpanded then
                    Utils.SetBackdrop(header, Media.Backdrops.Row, Colors.ElementActive, Colors.BorderLight)
                else
                    Utils.SetBackdrop(header, Media.Backdrops.Row, Colors.Element, Colors.Border)
                end

                if header.LeftBar then
                    header.LeftBar:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    header.LeftBar:SetShown(isSelectedRes)
                end
                if header.Icon then
                    header.IconBorder = Utils.ApplyIconBorder(header.Icon, header.IconBorder, 18)
                end
                if header.ToggleSign then
                    header.ToggleSign:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.95)
                end

                header.Icon:SetTexture(self:GetResourceIcon(item, catKey))
                header.TitleText:SetText(displayName)
                if isSelectedRes then
                    header.TitleText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
                else
                    header.TitleText:SetTextColor(0.95, 0.95, 0.97, 1)
                end

                if (item.minSkill or 0) > 0 then
                    header.SkillText:SetText(string.format(RL.SKILL_FMT or "Skill %d", item.minSkill))
                    if curSkill then
                        if curSkill >= item.minSkill then
                            header.SkillText:SetTextColor(0.28, 0.95, 0.28, 1)
                        else
                            header.SkillText:SetTextColor(1.0, 0.28, 0.28, 1)
                        end
                    else
                        header.SkillText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
                    end
                elseif item.reqLevel then
                    header.SkillText:SetText(string.format(RL.LEVEL_FMT or "Level %d+", item.reqLevel))
                    if pLevel >= item.reqLevel then
                        header.SkillText:SetTextColor(0.28, 0.95, 0.28, 1)
                    else
                        header.SkillText:SetTextColor(1.0, 0.28, 0.28, 1)
                    end
                else
                    header.SkillText:SetText("")
                end

                header.ToggleSign:SetText(isExpanded and "—" or "+")

                header:SetScript("OnEnter", function(selfBtn)
                    Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                    Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                    ShowResourceHeaderTooltip(selfBtn, item, catKey, curSkill, maxSkill)
                end)
                header:SetScript("OnLeave", function(selfBtn)
                    if selfBtn.IconHitBtn and selfBtn.IconHitBtn:IsMouseOver() then
                        return
                    end
                    if Resources.selectedResource == item or isExpanded then
                        Utils.SetBackgroundColor(selfBtn, Colors.ElementActive)
                        Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                    else
                        Utils.SetBackgroundColor(selfBtn, Colors.Element)
                        Utils.SetBorderColor(selfBtn, Colors.Border)
                    end
                    GameTooltip:Hide()
                end)
                header:SetScript("OnClick", function()
                    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                    Resources.selectedResource = item
                    Resources.selectedZone = matchingZones[1]
                    if not isSearching then
                        Resources.accordionState[stateKey] = not Resources.accordionState[stateKey]
                        SaveState()
                    end
                    Resources:RenderAccordion()
                end)

                if header.IconHitBtn then
                    header.IconHitBtn:SetFrameLevel(header:GetFrameLevel() + 5)
                    header.IconHitBtn:SetScript("OnEnter", function(selfIconBtn)
                        Utils.SetBackgroundColor(header, Colors.ElementHover)
                        Utils.SetBorderColor(header, Colors.BorderLight)
                        ShowOriginalItemTooltip(selfIconBtn, item, catKey, curSkill, maxSkill)
                    end)
                    header.IconHitBtn:SetScript("OnLeave", function()
                        if header:IsMouseOver() then
                            Utils.SetBackgroundColor(header, Colors.ElementHover)
                            Utils.SetBorderColor(header, Colors.BorderLight)
                            ShowResourceHeaderTooltip(header, item, catKey, curSkill, maxSkill)
                        else
                            if Resources.selectedResource == item or isExpanded then
                                Utils.SetBackgroundColor(header, Colors.ElementActive)
                                Utils.SetBorderColor(header, Colors.BorderLight)
                            else
                                Utils.SetBackgroundColor(header, Colors.Element)
                                Utils.SetBorderColor(header, Colors.Border)
                            end
                            GameTooltip:Hide()
                        end
                    end)
                    header.IconHitBtn:SetScript("OnClick", function(_, mouseButton)
                        if HandleResourceItemModifiedClick(item) then
                            return
                        end
                        if header:GetScript("OnClick") then
                            header:GetScript("OnClick")(header, mouseButton)
                        end
                    end)
                end

                header:Show()
                yOffset = yOffset + 28

                if isExpanded then
                    for _, zone in ipairs(matchingZones) do
                        rowIdx = rowIdx + 1
                        local row = container.rows[rowIdx]
                        if not row then
                            row = CreateFrame("Button", nil, container)
                            row:SetHeight(22)
                            row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                            local selBg = row:CreateTexture(nil, "BACKGROUND")
                            selBg:SetAllPoints()
                            selBg:SetColorTexture(1.0, 0.82, 0.0, 0.14)
                            selBg:Hide()
                            row.SelectedBg = selBg

                            local selBar = row:CreateTexture(nil, "OVERLAY")
                            selBar:SetPoint("TOPLEFT", row, "TOPLEFT", 12, -2)
                            selBar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 12, 2)
                            selBar:SetWidth(2)
                            selBar:SetColorTexture(1.0, 0.82, 0.0, 1.0)
                            selBar:Hide()
                            row.SelectedBar = selBar

                            local hl = row:CreateTexture(nil, "HIGHLIGHT")
                            hl:SetAllPoints()
                            hl:SetColorTexture(1.0, 0.82, 0.0, 0.08)
                            row.Highlight = hl

                            local zName = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                            zName:SetPoint("LEFT", row, "LEFT", 20, 0)
                            zName:SetJustifyH("LEFT")
                            zName:SetWordWrap(false)
                            zName:SetShadowColor(0, 0, 0, 0.90)
                            zName:SetShadowOffset(1, -1)
                            row.NameText = zName

                            local zCount = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                            zCount:SetPoint("RIGHT", row, "RIGHT", -10, 0)
                            zCount:SetJustifyH("RIGHT")
                            zCount:SetShadowColor(0, 0, 0, 0.90)
                            zCount:SetShadowOffset(1, -1)
                            row.CountText = zCount

                            zName:SetPoint("RIGHT", zCount, "LEFT", -8, 0)
                            container.rows[rowIdx] = row
                        end

                        row:ClearAllPoints()
                        row:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -yOffset)
                        row:SetWidth(sfWidth)

                        local zDisplay = self:GetLocalizedZoneName(zone)
                        local meta = self:GetZoneMetadata(zone.name)
                        if zone.isInstance then
                            zDisplay = zDisplay .. " |cff00ccff[" .. (RL.INSTANCE_BADGE or "Instance") .. "]|r"
                        end
                        if meta and meta.isOcto then
                            zDisplay = zDisplay .. " |cff2fd6c3[Octo]|r"
                        end

                        row.NameText:SetText(zDisplay)
                        row.NameText:SetTextColor(0.92, 0.92, 0.95, 1)

                        local lvlPart = ""
                        if meta and meta.min and meta.max then
                            local rStr = (meta.min == meta.max) and tostring(meta.min) or string.format("%d-%d", meta.min, meta.max)
                            lvlPart = string.format("|cff777777(%s)|r  ", rStr)
                        end
                        row.CountText:SetText(string.format("%s%s%d|r |cffaaaaaa%s|r", lvlPart, accentHex, zone.count or 0, unitLbl))

                        local isSelectedZone = (self.selectedResource == item and self.selectedZone == zone)
                        if row.SelectedBg then
                            row.SelectedBg:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.14)
                            row.SelectedBg:SetShown(isSelectedZone)
                        end
                        if row.SelectedBar then
                            row.SelectedBar:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                            row.SelectedBar:SetShown(isSelectedZone)
                        end
                        if row.Highlight then
                            row.Highlight:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.08)
                        end

                        row.resourceItem = item
                        row.zoneEntry = zone

                        row:SetScript("OnEnter", function(selfBtn)
                            ShowZoneSubRowTooltip(selfBtn, zone, item, catKey)
                        end)
                        row:SetScript("OnLeave", function()
                            GameTooltip:Hide()
                        end)
                        row:SetScript("OnClick", function(_, button)
                            Resources.selectedResource = item
                            Resources.selectedZone = zone
                            for _, rBtn in ipairs(container.rows) do
                                local active = (rBtn:IsShown() and rBtn.resourceItem == item and rBtn.zoneEntry == zone)
                                if rBtn.SelectedBg then rBtn.SelectedBg:SetShown(active) end
                                if rBtn.SelectedBar then rBtn.SelectedBar:SetShown(active) end
                            end
                            Resources:RenderSelectedResourceDetails(item, zone)
                            if button == "RightButton" then
                                if zone.isInstance and zone.atlasKey then
                                    Resources:OpenZoneOrLoot(zone)
                                else
                                    Resources:ShowZoneOnWorldMap(zone)
                                end
                            else
                                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                            end
                        end)

                        row:Show()
                        yOffset = yOffset + 22
                    end
                    yOffset = yOffset + 4
                end
            end
        end
    end

    if headerIdx == 0 then
        rowIdx = rowIdx + 1
        local noMatchRow = container.rows[rowIdx]
        if not noMatchRow then
            noMatchRow = CreateFrame("Button", nil, container)
            noMatchRow:SetHeight(28)
            noMatchRow.NameText = noMatchRow:CreateFontString(nil, "OVERLAY", "GameFontDisable")
            noMatchRow.NameText:SetPoint("LEFT", noMatchRow, "LEFT", 12, 0)
            noMatchRow.CountText = noMatchRow:CreateFontString(nil, "OVERLAY", "GameFontDisable")
            noMatchRow.CountText:SetPoint("RIGHT", noMatchRow, "RIGHT", -10, 0)
            container.rows[rowIdx] = noMatchRow
        end
        noMatchRow:ClearAllPoints()
        noMatchRow:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -8)
        noMatchRow:SetWidth(sfWidth)
        noMatchRow.NameText:SetText(RL.SEARCH_NO_MATCH or "No matching resources found.")
        noMatchRow.NameText:SetTextColor(0.65, 0.60, 0.52, 1)
        noMatchRow.CountText:SetText("")
        noMatchRow:EnableMouse(false)
        noMatchRow:Show()
        yOffset = 40
    end

    local totalHeight = math.max(100, yOffset + 12)
    container:SetHeight(totalHeight)
    panel.scrollChild:SetHeight(totalHeight)

    local visibleH = panel.scrollFrame and panel.scrollFrame:GetHeight()
    if not visibleH or visibleH <= 10 then visibleH = 365 end
    local needsScroll = Utils.UpdateScrollBar(panel.scrollFrame, totalHeight, visibleH)
    local availW = (panel.scrollFrame and panel.scrollFrame:GetWidth()) or 0
    if availW <= 100 then availW = 504 end
    availW = math.floor(availW)
    local finalWidth = needsScroll and (availW - 12) or availW
    container:SetWidth(finalWidth)
    panel.scrollChild:SetWidth(finalWidth)
    for i = 1, headerIdx do
        if container.headers[i] then
            container.headers[i]:SetWidth(finalWidth)
        end
    end
    for i = 1, rowIdx do
        if container.rows[i] then
            container.rows[i]:SetWidth(finalWidth)
        end
    end

    -- Ensure Right Detail Panel shows current selection or first visible resource
    if not self.selectedResource or (self.selectedResource and not firstVisibleResource) then
        self.selectedResource = firstVisibleResource
        self.selectedZone = firstVisibleZone
    else
        -- Verify selectedResource belongs to active category
        local belongs = false
        for _, it in ipairs(rawList) do
            if it == self.selectedResource then
                belongs = true
                break
            end
        end
        if not belongs then
            self.selectedResource = firstVisibleResource
            self.selectedZone = firstVisibleZone
        end
    end
    self:RenderSelectedResourceDetails(self.selectedResource or firstVisibleResource, self.selectedZone or firstVisibleZone)
end

-- =========================================================================
-- 8. Frame Construction (Left Main Panel + Right Detail Panel)
-- =========================================================================
local function SetUnderlyingRightPanelsHidden(isHidden)
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility(isHidden)
        return
    end
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end

    local widgets = {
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
    for _, w in ipairs(widgets) do
        if w then
            w:SetAlpha(isHidden and 0 or 1)
        end
    end
end

function Resources:Create()
    if self.leftMainPanel and self.rightDetailPanel then
        return self.leftMainPanel
    end

    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    LoadSavedState()

    -- ---------------------------------------------------------------------
    -- A. Left Main Panel (Inside contentFrame: 5 Category Tabs, Skill Status, Search & Accordion)
    -- ---------------------------------------------------------------------
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_ResourcesBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    leftPanel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    leftPanel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    leftPanel:SetFrameLevel(contentFrame:GetFrameLevel() + 22)
    leftPanel:EnableMouse(true)
    leftPanel:Hide()
    Utils.SetBackdrop(leftPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.leftMainPanel = leftPanel

    local topControlBox = CreateFrame("Frame", nil, leftPanel)
    topControlBox:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 10, -8)
    topControlBox:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -10, -8)
    topControlBox:SetHeight(82)
    leftPanel.topControlBox = topControlBox

    -- Row 1: 5 Left-Aligned Category Tabs (Bergbau | Kräuterkunde | Kürschnerei | Angeln | Materialien)
    leftPanel.tabButtons = {}
    local tabDefs = {
        { key = "mining",    label = RL.TAB_MINING or "Mining",       icon = CATEGORY_ICONS.mining },
        { key = "herbalism", label = RL.TAB_HERBALISM or "Herbalism", icon = CATEGORY_ICONS.herbalism },
        { key = "skinning",  label = RL.TAB_SKINNING or "Skinning",   icon = CATEGORY_ICONS.skinning },
        { key = "fishing",   label = RL.TAB_FISHING or "Fishing",     icon = CATEGORY_ICONS.fishing },
        { key = "materials", label = RL.TAB_MATERIALS or "Materials", icon = CATEGORY_ICONS.materials },
    }
    local tabW = 100
    local tabH = 22
    local tabGap = 4

    for i, tab in ipairs(tabDefs) do
        local tBtn = CreateFrame("Button", nil, topControlBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        tBtn:SetSize(tabW, tabH)
        local xOffset = (i - 1) * (tabW + tabGap)
        tBtn:SetPoint("TOPLEFT", topControlBox, "TOPLEFT", xOffset, 0)

        Utils.SetBackdrop(tBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        local tText = tBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        tText:SetWordWrap(false)
        tText:SetText(tab.label)
        tText:SetJustifyH("CENTER")
        local maxTextW = tabW - 22
        if (tText:GetStringWidth() or 0) > maxTextW then
            tText:SetWidth(maxTextW)
        end
        tText:SetPoint("CENTER", tBtn, "CENTER", 8, 0)
        tText:SetShadowColor(0, 0, 0, 0.95)
        tText:SetShadowOffset(1, -1)
        tBtn.Text = tText

        local tIcon = tBtn:CreateTexture(nil, "ARTWORK")
        tIcon:SetSize(13, 13)
        tIcon:SetPoint("RIGHT", tText, "LEFT", -6, 0)
        tIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        tIcon:SetTexture(tab.icon)
        tBtn.Icon = tIcon
        tBtn.IconBorder = Utils.ApplyIconBorder(tIcon, nil, 13)

        tBtn:SetScript("OnEnter", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                selfBtn.Text:SetTextColor(1.0, 1.0, 1.0, 1)
            end
        end)
        tBtn:SetScript("OnLeave", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBackgroundColor(selfBtn, Colors.Element)
                Utils.SetBorderColor(selfBtn, Colors.Border)
                selfBtn.Text:SetTextColor(0.75, 0.75, 0.78, 1)
            end
        end)
        tBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            Resources:SelectCategory(tab.key)
        end)

        leftPanel.tabButtons[tab.key] = tBtn
    end

    -- Row 2: Live Profession Skill Status on Left + "Nur sammelbare / passende" Checkbox on Right
    local statusText = topControlBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    statusText:SetPoint("TOPLEFT", topControlBox, "TOPLEFT", 2, -34)
    statusText:SetTextColor(0.95, 0.95, 0.95, 1)
    statusText:SetShadowColor(0, 0, 0, 0.95)
    statusText:SetShadowOffset(1, -1)
    leftPanel.statusText = statusText

    local filterCheck = CreateFrame("CheckButton", "AtlasLootJournal_Prettier_ResourceFilterCheck", topControlBox, "UICheckButtonTemplate")
    filterCheck:SetSize(20, 20)

    local checkLabel = _G[filterCheck:GetName() .. "Text"] or filterCheck:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    checkLabel:ClearAllPoints()
    checkLabel:SetPoint("LEFT", filterCheck, "RIGHT", 4, 0)
    checkLabel:SetFontObject("GameFontHighlightSmall")
    checkLabel:SetTextColor(0.90, 0.88, 0.82, 1)
    checkLabel:SetText(RL.ONLY_GATHERABLE or "Only gatherable")
    checkLabel:SetShadowColor(0, 0, 0, 0.90)
    checkLabel:SetShadowOffset(1, -1)
    filterCheck.Text = checkLabel

    local labelW = checkLabel:GetStringWidth() or 130
    filterCheck:SetPoint("TOPRIGHT", topControlBox, "TOPRIGHT", -(labelW + 8), -31)
    leftPanel.filterCheck = filterCheck

    local function ToggleGatherableFilter()
        Resources.onlyGatherable = not Resources.onlyGatherable
        SaveState()
        if Resources.onlyGatherable then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        else
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF or 857)
        end
        Resources:RenderAccordion()
    end

    filterCheck:SetScript("OnClick", ToggleGatherableFilter)

    local labelBtn = CreateFrame("Button", nil, topControlBox)
    labelBtn:SetPoint("TOPLEFT", checkLabel, "TOPLEFT", -2, 2)
    labelBtn:SetPoint("BOTTOMRIGHT", checkLabel, "BOTTOMRIGHT", 4, -2)
    labelBtn:SetScript("OnClick", ToggleGatherableFilter)
    labelBtn:SetScript("OnEnter", function()
        if filterCheck:GetScript("OnEnter") then
            filterCheck:GetScript("OnEnter")(filterCheck)
        end
    end)
    labelBtn:SetScript("OnLeave", function()
        if filterCheck:GetScript("OnLeave") then
            filterCheck:GetScript("OnLeave")(filterCheck)
        end
    end)

    filterCheck:SetScript("OnEnter", function(selfBtn)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_TOPRIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(RL.TOOLTIP_FILTER_TITLE or "Filter by Skill / Level", 1.0, 0.82, 0.0)
        GameTooltip:AddLine(RL.TOOLTIP_FILTER_DESC or "", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    filterCheck:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    -- Row 3: Live Quick Search Bar ("Ressource, Material oder Gebiet suchen...")
    local searchBoxFrame = CreateFrame("Frame", nil, topControlBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchBoxFrame:SetPoint("TOPLEFT", topControlBox, "TOPLEFT", 0, -58)
    searchBoxFrame:SetPoint("TOPRIGHT", topControlBox, "TOPRIGHT", 0, -58)
    searchBoxFrame:SetHeight(22)
    Utils.SetBackdrop(searchBoxFrame, Media.Backdrops.Small, Colors.SurfaceDark, Colors.Border)

    local searchIcon = searchBoxFrame:CreateTexture(nil, "ARTWORK")
    searchIcon:SetSize(13, 13)
    searchIcon:SetPoint("LEFT", searchBoxFrame, "LEFT", 6, 0)
    searchIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    searchIcon:SetVertexColor(0.72, 0.72, 0.75, 0.85)

    local searchEditBox = CreateFrame("EditBox", nil, searchBoxFrame)
    searchEditBox:SetAutoFocus(false)
    searchEditBox:SetFontObject("GameFontHighlightSmall")
    searchEditBox:SetPoint("TOPLEFT", searchBoxFrame, "TOPLEFT", 22, -2)
    searchEditBox:SetPoint("BOTTOMRIGHT", searchBoxFrame, "BOTTOMRIGHT", -22, 2)
    searchEditBox:SetMaxLetters(45)
    searchEditBox:SetTextInsets(2, 2, 0, 0)

    local searchPlaceholder = searchEditBox:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    searchPlaceholder:SetPoint("LEFT", searchEditBox, "LEFT", 2, 0)
    searchPlaceholder:SetText(RL.SEARCH_PLACEHOLDER or "Search resource, material or zone...")
    searchPlaceholder:SetTextColor(0.52, 0.54, 0.56, 0.85)
    leftPanel.searchPlaceholder = searchPlaceholder

    local clearBtn = CreateFrame("Button", nil, searchBoxFrame)
    clearBtn:SetSize(14, 14)
    clearBtn:SetPoint("RIGHT", searchBoxFrame, "RIGHT", -5, 0)
    local clearTex = clearBtn:CreateTexture(nil, "ARTWORK")
    clearTex:SetAllPoints()
    clearTex:SetTexture("Interface\\Common\\UI-Searchbox-Clear")
    clearTex:SetVertexColor(0.7, 0.7, 0.7, 0.8)
    clearBtn:Hide()

    clearBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        searchEditBox:SetText("")
        searchEditBox:ClearFocus()
    end)

    searchEditBox:SetScript("OnEditFocusGained", function()
        Utils.SetBorderColor(searchBoxFrame, Colors.AccentGold)
    end)
    searchEditBox:SetScript("OnEditFocusLost", function()
        Utils.SetBorderColor(searchBoxFrame, Colors.Border)
    end)
    searchEditBox:SetScript("OnEscapePressed", function(selfBox)
        selfBox:ClearFocus()
    end)
    searchEditBox:SetScript("OnEnterPressed", function(selfBox)
        selfBox:ClearFocus()
    end)
    searchEditBox:SetScript("OnTextChanged", function(selfBox)
        local text = selfBox:GetText() or ""
        local trimmed = text:match("^%s*(.-)%s*$") or ""
        Resources.searchQuery = trimmed
        if trimmed ~= "" then
            searchPlaceholder:Hide()
            clearBtn:Show()
        else
            searchPlaceholder:Show()
            clearBtn:Hide()
        end
        Resources:RenderAccordion()
    end)
    leftPanel.searchEditBox = searchEditBox

    -- ScrollFrame for Accordion
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_ResourcesScroll", leftPanel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", topControlBox, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -12, 8)
    leftPanel.scrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_ResourcesScrollScrollBar"]
    if sb then
        scrollFrame.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(7)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(516, 100)
    scrollFrame:SetScrollChild(scrollChild)
    leftPanel.scrollChild = scrollChild

    local accordionContainer = CreateFrame("Frame", nil, scrollChild)
    accordionContainer:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, 0)
    accordionContainer:SetSize(516, 100)
    leftPanel.accordionContainer = accordionContainer

    -- ---------------------------------------------------------------------
    -- B. Right Detail & Quick-Action Panel (Covers Right Sidebar when Resources is active)
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_ResourcesDetailPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPanel:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -22, -82)
    rightPanel:SetPoint("BOTTOM", contentFrame, "BOTTOM", 0, 0)
    rightPanel:SetWidth(320)
    rightPanel:SetFrameLevel(mainFrame:GetFrameLevel() + 25)
    rightPanel:EnableMouse(true)
    rightPanel:Hide()
    Utils.SetBackdrop(rightPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.rightDetailPanel = rightPanel

    local headerCard = CreateFrame("Frame", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerCard:SetPoint("TOPLEFT", rightPanel, "TOPLEFT", 8, -8)
    headerCard:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", -8, -8)
    headerCard:SetHeight(48)
    Utils.SetBackdrop(headerCard, Media.Backdrops.Row, Colors.Element, Colors.Border)
    rightPanel.headerCard = headerCard

    local icon = headerCard:CreateTexture(nil, "ARTWORK")
    icon:SetSize(32, 32)
    icon:SetPoint("LEFT", headerCard, "LEFT", 9, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    icon:SetTexture("Interface\\Icons\\Trade_Mining")
    rightPanel.icon = icon
    rightPanel.iconBorder = Utils.ApplyIconBorder(icon, nil, 32)

    local detailIconHitBtn = CreateFrame("Button", nil, headerCard)
    detailIconHitBtn:SetSize(36, 36)
    detailIconHitBtn:SetPoint("CENTER", icon, "CENTER", 0, 0)
    detailIconHitBtn:SetFrameLevel(headerCard:GetFrameLevel() + 5)
    detailIconHitBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    detailIconHitBtn:SetScript("OnEnter", function(selfIconBtn)
        local curItem = Resources.selectedResource
        if curItem then
            local catKey = Resources.selectedCategory or "mining"
            local curSkill, maxSkill = Resources:GetPlayerProfessionSkill(catKey)
            ShowOriginalItemTooltip(selfIconBtn, curItem, catKey, curSkill, maxSkill)
        end
    end)
    detailIconHitBtn:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
    detailIconHitBtn:SetScript("OnClick", function()
        HandleResourceItemModifiedClick(Resources.selectedResource)
    end)
    rightPanel.iconHitBtn = detailIconHitBtn

    local rTitle = headerCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    rTitle:SetPoint("TOPLEFT", icon, "TOPRIGHT", 9, -1)
    rTitle:SetPoint("RIGHT", headerCard, "RIGHT", -8, 0)
    rTitle:SetJustifyH("LEFT")
    rTitle:SetWordWrap(false)
    rTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    rightPanel.title = rTitle

    local rSub = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    rSub:SetPoint("BOTTOMLEFT", icon, "BOTTOMRIGHT", 9, 1)
    rSub:SetPoint("RIGHT", headerCard, "RIGHT", -8, 0)
    rSub:SetJustifyH("LEFT")
    rSub:SetWordWrap(false)
    rSub:SetTextColor(0.75, 0.75, 0.78, 1.0)
    rightPanel.subTitle = rSub

    local infoText = rightPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    infoText:SetPoint("TOPLEFT", headerCard, "BOTTOMLEFT", 4, -10)
    infoText:SetPoint("TOPRIGHT", headerCard, "BOTTOMRIGHT", -4, -10)
    infoText:SetJustifyH("LEFT")
    infoText:SetJustifyV("TOP")
    if infoText.SetSpacing then infoText:SetSpacing(3) end
    rightPanel.infoText = infoText

    local loreDivider = rightPanel:CreateTexture(nil, "ARTWORK")
    loreDivider:SetHeight(1)
    loreDivider:SetPoint("TOPLEFT", infoText, "BOTTOMLEFT", 0, -8)
    loreDivider:SetPoint("TOPRIGHT", infoText, "BOTTOMRIGHT", 0, -8)
    loreDivider:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.45)
    rightPanel.loreDivider = loreDivider

    local loreHeaderRow = CreateFrame("Frame", nil, rightPanel)
    loreHeaderRow:SetHeight(24)
    loreHeaderRow:SetPoint("TOPLEFT", loreDivider, "BOTTOMLEFT", 0, -4)
    loreHeaderRow:SetPoint("TOPRIGHT", loreDivider, "BOTTOMRIGHT", 0, -4)
    rightPanel.loreHeaderRow = loreHeaderRow

    local loreHeaderTitle = loreHeaderRow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    loreHeaderTitle:SetPoint("LEFT", loreHeaderRow, "LEFT", 0, 0)
    loreHeaderTitle:SetJustifyH("LEFT")
    loreHeaderTitle:SetText("|cffffd100" .. (RL.DETAIL_USED_BY_HEADER or "Crafting & Profession Uses:") .. "|r")
    rightPanel.loreHeaderTitle = loreHeaderTitle

    if _G.Spoken and _G.Spoken.CreateRoundButton then
        local spokenPlayBtn = _G.Spoken:CreateRoundButton(loreHeaderRow, "play")
        spokenPlayBtn:SetPoint("RIGHT", loreHeaderRow, "RIGHT", -2, 0)
        spokenPlayBtn:Hide()
        spokenPlayBtn:SetScript("OnClick", function(selfBtn)
            if Prettier.LevelZones and Prettier.LevelZones.OnSpokenPlayButtonClick then
                Prettier.LevelZones:OnSpokenPlayButtonClick(selfBtn)
                Resources:RefreshSpokenPlayButton()
            end
        end)
        spokenPlayBtn:SetScript("OnEnter", function(selfBtn)
            if Prettier.LevelZones and Prettier.LevelZones.OnSpokenPlayButtonEnter then
                Prettier.LevelZones:OnSpokenPlayButtonEnter(selfBtn)
            end
        end)
        spokenPlayBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        rightPanel.spokenPlayBtn = spokenPlayBtn
    else
        local fallbackBtn = CreateFrame("Button", nil, loreHeaderRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        fallbackBtn:SetSize(22, 22)
        fallbackBtn:SetPoint("RIGHT", loreHeaderRow, "RIGHT", -2, 0)
        Utils.SetBackdrop(fallbackBtn, Media.Backdrops.Row, { 0.14, 0.11, 0.08, 0.95 }, { 0.72, 0.55, 0.25, 0.90 })
        local fbIcon = fallbackBtn:CreateTexture(nil, "ARTWORK")
        fbIcon:SetSize(12, 12)
        fbIcon:SetPoint("CENTER", 1, 0)
        fbIcon:SetTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
        fallbackBtn.icon = fbIcon
        function fallbackBtn:UpdateFallbackVisual(state)
            if state == "stop" then
                self.icon:SetTexture("Interface\\TimeManager\\PauseButton")
                Utils.SetBorderColor(self, { 0.35, 0.90, 0.45, 1.0 })
            else
                self.icon:SetTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
                Utils.SetBorderColor(self, { 0.72, 0.55, 0.25, 0.90 })
            end
        end
        fallbackBtn:Hide()
        fallbackBtn:SetScript("OnClick", function(selfBtn)
            if Prettier.LevelZones and Prettier.LevelZones.OnSpokenPlayButtonClick then
                Prettier.LevelZones:OnSpokenPlayButtonClick(selfBtn)
                Resources:RefreshSpokenPlayButton()
            end
        end)
        fallbackBtn:SetScript("OnEnter", function(selfBtn)
            if Prettier.LevelZones and Prettier.LevelZones.OnSpokenPlayButtonEnter then
                Prettier.LevelZones:OnSpokenPlayButtonEnter(selfBtn)
            end
        end)
        fallbackBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        rightPanel.fallbackSpokenBtn = fallbackBtn
    end

    local loreScrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_ResourcesLoreScroll", rightPanel, "UIPanelScrollFrameTemplate")
    loreScrollFrame:SetPoint("TOPLEFT", loreHeaderRow, "BOTTOMLEFT", 0, -4)
    loreScrollFrame:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 40)
    rightPanel.loreScrollFrame = loreScrollFrame

    local loreSb = loreScrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_ResourcesLoreScrollScrollBar"]
    if loreSb then
        loreScrollFrame.ScrollBar = loreSb
        loreSb.__prettierCustomAnchors = true
        loreSb:ClearAllPoints()
        loreSb:SetPoint("TOPRIGHT", loreScrollFrame, "TOPRIGHT", 0, 0)
        loreSb:SetPoint("BOTTOMRIGHT", loreScrollFrame, "BOTTOMRIGHT", 0, 0)
        loreSb:SetWidth(7)
        Utils.SkinScrollBar(loreSb)
    end

    local loreScrollChild = CreateFrame("Frame", nil, loreScrollFrame)
    loreScrollChild:SetSize(282, 120)
    loreScrollFrame:SetScrollChild(loreScrollChild)
    rightPanel.loreScrollChild = loreScrollChild

    local loreText = loreScrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    loreText:SetPoint("TOPLEFT", loreScrollChild, "TOPLEFT", 0, 0)
    loreText:SetWidth(280)
    loreText:SetJustifyH("LEFT")
    loreText:SetJustifyV("TOP")
    if loreText.SetSpacing then loreText:SetSpacing(3) end
    rightPanel.loreText = loreText

    -- Bottom Action Button 1: Show on World Map
    local mapBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapBtn:SetSize(148, 26)
    mapBtn:SetPoint("BOTTOMLEFT", rightPanel, "BOTTOMLEFT", 8, 8)
    Utils.SetBackdrop(mapBtn, Media.Backdrops.Row, { 0.14, 0.19, 0.14, 0.98 }, { 0.30, 0.65, 0.35, 0.95 })
    local mapLbl = mapBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    mapLbl:SetPoint("CENTER", 0, 0)
    mapLbl:SetText("|TInterface\\WorldMap\\UI-World-Icon:12:12:0:0|t " .. (RL.DETAIL_SHOW_MAP_BTN or "Show on World Map"))
    mapLbl:SetTextColor(0.45, 1.0, 0.55, 1.0)
    rightPanel.mapLbl = mapLbl
    mapBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, { 0.20, 0.30, 0.20, 1.0 })
        Utils.SetBorderColor(selfBtn, { 0.45, 0.90, 0.50, 1.0 })
    end)
    mapBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, { 0.14, 0.19, 0.14, 0.98 })
        Utils.SetBorderColor(selfBtn, { 0.30, 0.65, 0.35, 0.95 })
    end)
    mapBtn:SetScript("OnClick", function(selfBtn)
        if selfBtn.targetZone then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            Resources:ShowZoneOnWorldMap(selfBtn.targetZone)
        end
    end)
    rightPanel.mapBtn = mapBtn

    -- Bottom Action Button 2: Open Instance Loot or Zone Guide
    local actionBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    actionBtn:SetSize(148, 26)
    actionBtn:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 8)
    Utils.SetBackdrop(actionBtn, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
    local actionLbl = actionBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    actionLbl:SetPoint("CENTER", 0, 0)
    actionLbl:SetText("|TInterface\\Icons\\INV_Misc_Map02:12:12:0:0:64:64:5:59:5:59|t " .. (RL.DETAIL_OPEN_ZONE_BTN or "Zone Guide"))
    actionLbl:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    actionBtn.Label = actionLbl
    actionBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        Utils.SetBorderColor(selfBtn, Colors.BorderLight)
    end)
    actionBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementActive)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
    end)
    actionBtn:SetScript("OnClick", function(selfBtn)
        if selfBtn.targetZone then
            Resources:OpenZoneOrLoot(selfBtn.targetZone)
        end
    end)
    rightPanel.actionBtn = actionBtn

    -- Live skill/level event listener
    if not self.eventFrame then
        local ef = CreateFrame("Frame")
        ef:RegisterEvent("SKILL_LINES_CHANGED")
        ef:RegisterEvent("CHAT_MSG_SKILL")
        ef:RegisterEvent("PLAYER_LEVEL_UP")
        ef:SetScript("OnEvent", function()
            if Resources:IsShown() then
                Resources:RenderAccordion()
            end
        end)
        self.eventFrame = ef
    end

    leftPanel.Refresh = function() Resources:RenderAccordion() end
    leftPanel.Clear = function() end
    return leftPanel
end

-- =========================================================================
-- 9. Show / Hide / IsShown / SelectCategory Public API
-- =========================================================================
function Resources:SelectCategory(catKey)
    if not ResourceData[catKey] then return end
    self.selectedCategory = catKey
    self.selectedResource = nil
    self.selectedZone = nil
    SaveState()
    if self:IsShown() then
        self:RenderAccordion()
    end
    if Prettier.SyncResourcesSubDropDown then
        Prettier:SyncResourcesSubDropDown(catKey)
    end
end

function Resources:GetHeaderTitle()
    return (RL.HEADER_RESOURCES_TITLE or "Resources & Materials") .. "  |cff888888—  " .. (RL.HEADER_RESOURCES_SUBTITLE or "") .. "|r"
end

function Resources:Show(optionalCategory)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
        Prettier.LevelZones:Hide()
    end
    if Prettier.Trainers and Prettier.Trainers:IsShown() then
        Prettier.Trainers:Hide()
    end
    if Prettier.Vendors and Prettier.Vendors:IsShown() then
        Prettier.Vendors:Hide()
    end
    if Prettier.GearSearch and Prettier.GearSearch:IsShown() then
        Prettier.GearSearch:Hide()
    end
    if Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown() then
        Prettier.QuestBrowser:Hide()
    end
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:Hide()
    end
    if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
        Prettier.QuestFrame:Hide()
    end

    local leftPanel = self:Create()
    if not leftPanel or not self.rightDetailPanel then return end

    if optionalCategory and ResourceData[optionalCategory] then
        self.selectedCategory = optionalCategory
        self.selectedResource = nil
        self.selectedZone = nil
        SaveState()
    end

    if AtlasLoot.GUI.HideContentFrame then
        AtlasLoot.GUI:HideContentFrame()
    end

    leftPanel:Show()
    self.rightDetailPanel:Show()
    contentFrame.shownFrame = leftPanel
    SetUnderlyingRightPanelsHidden(true)

    if contentFrame and contentFrame.title then
        if not self.savedBossTitle then
            self.savedBossTitle = contentFrame.title:GetText()
        end
        contentFrame.title:SetText(self:GetHeaderTitle())
    end

    self:RenderAccordion()
    if Prettier.SyncResourcesSubDropDown then
        Prettier:SyncResourcesSubDropDown(self.selectedCategory)
    end
end

function Resources:Hide()
    if not self:IsShown() then return end
    if self.leftMainPanel then
        self.leftMainPanel:Hide()
    end
    if self.rightDetailPanel then
        self.rightDetailPanel:Hide()
    end
    SetUnderlyingRightPanelsHidden(false)

    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if contentFrame and contentFrame.shownFrame == self.leftMainPanel then
        contentFrame.shownFrame = nil
    end
    if self.savedBossTitle and contentFrame and contentFrame.title then
        contentFrame.title:SetText(self.savedBossTitle)
    end
    self.savedBossTitle = nil

    if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
        AtlasLoot.GUI.ItemFrame:Show(true)
    end
end

function Resources:IsShown()
    return self.leftMainPanel and self.leftMainPanel:IsShown() or false
end

function Resources:RefreshLocale()
    if Prettier.ApplyResourceLocale then
        Prettier:ApplyResourceLocale()
    end
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    local lp = self.leftMainPanel
    if lp.tabButtons then
        local tabMap = {
            mining = RL.TAB_MINING or "Mining",
            herbalism = RL.TAB_HERBALISM or "Herbalism",
            skinning = RL.TAB_SKINNING or "Skinning",
            fishing = RL.TAB_FISHING or "Fishing",
            materials = RL.TAB_MATERIALS or "Materials",
        }
        for k, lbl in pairs(tabMap) do
            local btn = lp.tabButtons[k]
            if btn and btn.Text then
                btn.Text:SetWidth(0)
                btn.Text:SetText(lbl)
                local maxTextW = 78
                if (btn.Text:GetStringWidth() or 0) > maxTextW then
                    btn.Text:SetWidth(maxTextW)
                end
            end
        end
    end
    if lp.filterCheck and lp.filterCheck.Text then
        lp.filterCheck.Text:SetText(RL.ONLY_GATHERABLE or "Only gatherable")
        local labelW = lp.filterCheck.Text:GetStringWidth() or 130
        lp.filterCheck:ClearAllPoints()
        lp.filterCheck:SetPoint("TOPRIGHT", lp.topControlBox, "TOPRIGHT", -(labelW + 8), -31)
    end
    if lp.searchPlaceholder then
        lp.searchPlaceholder:SetText(RL.SEARCH_PLACEHOLDER or "Search resource, material or zone...")
    end
    local rp = self.rightDetailPanel
    if rp.mapLbl then
        rp.mapLbl:SetText("|TInterface\\WorldMap\\UI-World-Icon:12:12:0:0|t " .. (RL.DETAIL_SHOW_MAP_BTN or "Show on World Map"))
    end
    if self:IsShown() then
        local AtlasLoot = _G.AtlasLootJournal
        local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
        if contentFrame and contentFrame.title then
            contentFrame.title:SetText(self:GetHeaderTitle())
        end
        self:RenderAccordion()
    end
end

function Resources:RefreshTheme()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    if self.leftMainPanel.scrollFrame and self.leftMainPanel.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.leftMainPanel.scrollFrame.ScrollBar)
    end
    if self.rightDetailPanel.loreScrollFrame and self.rightDetailPanel.loreScrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.rightDetailPanel.loreScrollFrame.ScrollBar)
    end
    if self:IsShown() then
        self:RenderAccordion()
    end
end

function Prettier:SkinResources()
    if Prettier.Resources then
        Prettier.Resources:Create()
        Prettier.Resources:RefreshTheme()
    end
end
