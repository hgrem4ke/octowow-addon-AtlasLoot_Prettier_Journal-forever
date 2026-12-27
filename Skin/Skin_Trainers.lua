-- AtlasLoot Prettier Journal - Lehrer & Dienste (Trainers & Services across Azeroth)
-- Complete Interactive Guide for Gathering, Crafting, Class, Weapon, Riding, Portal & Service Trainers
-- Includes World Map Pin + Waypoint integration, Faction Filter, Live Search, Spoken TTS & 12-Locale Support
local addonName, Prettier = ...
if Prettier.Trainers then return end

local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local Trainers = {}
Prettier.Trainers = Trainers

local TL = Prettier.TrainerLocales or {}
local TrainerData = Prettier.TrainerData or {}

-- =========================================================================
-- 1. Constants & Helper Functions
-- =========================================================================
local FACTION_ICONS = {
    ALL      = "Interface\\Icons\\INV_Misc_Map_01",
    Alliance = "Interface\\TargetingFrame\\UI-PVP-ALLIANCE",
    Horde    = "Interface\\TargetingFrame\\UI-PVP-HORDE",
    Neutral  = "Interface\\Icons\\INV_Misc_Coin_01",
}

local RANK_COLORS = {
    ["Fachmann"]         = { 1.00, 0.82, 0.00, "|cffffd100" }, -- Gold (Artisan 300)
    ["Meister"]          = { 1.00, 0.50, 0.00, "|cffff8000" }, -- Orange (Master)
    ["Spezialisierung"]  = { 0.25, 0.85, 1.00, "|cff40d9ff" }, -- Cyan (Specialization)
    ["Experte"]          = { 0.64, 0.21, 0.93, "|cffa335ee" }, -- Purple (Expert 225)
    ["Geselle"]          = { 0.12, 1.00, 0.00, "|cff1eff00" }, -- Green (Journeyman 150)
    ["Lehrling"]         = { 0.75, 0.75, 0.75, "|cffc0c0c0" }, -- Gray (Apprentice 75)
    ["Klassenlehrer"]    = { 0.92, 0.92, 0.95, "|cffebebef" }, -- Crisp White
    ["Waffenlehrer"]     = { 1.00, 0.82, 0.25, "|cffffd140" }, -- Warm Gold
    ["Reitlehrer"]       = { 0.40, 0.85, 1.00, "|cff66d9ff" }, -- Sky Blue
    ["Portallehrer"]     = { 0.45, 0.75, 1.00, "|cff73bfff" }, -- Arcane Blue
    ["Tierausbilder"]    = { 0.67, 0.83, 0.45, "|cffabd473" }, -- Hunter Green
    ["Dämonenausbilder"] = { 0.72, 0.52, 0.95, "|cffb885f2" }, -- Warlock Violet
    ["Rüstmeister"]      = { 0.95, 0.75, 0.55, "|cfff2bf8c" }, -- Tan
    ["Mode"]             = { 0.85, 0.45, 0.95, "|cffd973f2" }, -- Void Pink
}

local CAPITAL_PARENT_ZONE = {
    ["Sturmwind"]      = "Wald von Elwynn",
    ["Eisenschmiede"]  = "Dun Morogh",
    ["Darnassus"]      = "Teldrassil",
    ["Orgrimmar"]      = "Durotar",
    ["Unterstadt"]     = "Tirisfal",
    ["Donnerfels"]     = "Mulgore",
    ["Uldaman"]        = "Ödland",
}

local BUTTON_BACKDROP = {
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = false,
    tileSize = 16,
    edgeSize = 10,
    insets = { left = 2, right = 2, top = 2, bottom = 2 },
}

function Trainers:GetRankColor(rank)
    local info = RANK_COLORS[rank]
    if info then
        return info[1], info[2], info[3], info[4]
    end
    return 0.9, 0.9, 0.9, "|cffe5e5e5"
end

function Trainers:GetShortRankLabel(rank)
    if not rank then return "" end
    local key = "RANK_SHORT_" .. rank:gsub("ä", "ae")
    if TL[key] and TL[key] ~= key then
        return TL[key]
    end
    return TL[rank] or rank
end

function Trainers:GetFullRankLabel(rank)
    if not rank then return "" end
    return TL[rank] or rank
end

function Trainers:GetLocalizedGroupTitle(group)
    if not group then return "" end
    return TL[group.titleKey] or group.titleKey or ""
end

function Trainers:GetLocalizedTrainerName(trainer)
    if not trainer then return "" end
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    if loc == "deDE" then
        return trainer.name or trainer.name_en or ""
    end
    return trainer.name_en or trainer.name or ""
end

function Trainers:GetLocalizedZoneName(zoneName)
    if not zoneName or zoneName == "" then return "" end
    if TrainerData and TrainerData.GetLocalizedCityName then
        local cityLoc = TrainerData:GetLocalizedCityName(zoneName)
        if cityLoc and cityLoc ~= "" then
            return cityLoc
        end
    end
    if Prettier.Resources and Prettier.Resources.GetLocalizedZoneName then
        local loc = Prettier.Resources:GetLocalizedZoneName(zoneName)
        if loc and loc ~= "" then
            return loc
        end
    end
    if Prettier.LevelZones and Prettier.LevelZones.GetLocalizedZoneName then
        local meta = Prettier.Resources and Prettier.Resources:GetZoneMetadata(zoneName)
        local loc = Prettier.LevelZones:GetLocalizedZoneName(meta or zoneName)
        if loc and loc ~= "" then
            return loc
        end
    end
    return tostring(zoneName)
end

function Trainers:GetLocalizedSubZone(subZone)
    if not subZone or subZone == "" then return "" end
    if TrainerData and TrainerData.GetLocalizedSubZone then
        return TrainerData:GetLocalizedSubZone(subZone) or tostring(subZone)
    end
    return tostring(subZone)
end

-- =========================================================================
-- 2. World Map Pulsing Pin & Waypoint System
-- =========================================================================
local mapPinFrame = nil

local function GetOrCreateWorldMapPin()
    if mapPinFrame then return mapPinFrame end
    if not _G.WorldMapFrame then return nil end

    local canvas = (_G.WorldMapFrame.GetCanvas and _G.WorldMapFrame:GetCanvas())
        or (_G.WorldMapFrame.ScrollContainer and _G.WorldMapFrame.ScrollContainer.Child)
        or _G.WorldMapDetailFrame
        or _G.WorldMapButton

    if not canvas then return nil end

    local pin = CreateFrame("Button", "AtlasLootJournal_TrainerMapPin", canvas)
    pin:SetSize(32, 32)
    pin:SetFrameStrata("HIGH")
    pin:SetFrameLevel(2000)

    -- Outer pulsing golden glow ring
    local glow = pin:CreateTexture(nil, "BACKGROUND")
    glow:SetSize(46, 46)
    glow:SetPoint("CENTER")
    glow:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    glow:SetBlendMode("ADD")
    glow:SetVertexColor(1.0, 0.85, 0.15, 0.90)
    pin.glow = glow

    -- Main Trainer / Map Pin Icon
    local tex = pin:CreateTexture(nil, "ARTWORK")
    tex:SetSize(22, 22)
    tex:SetPoint("CENTER")
    tex:SetTexture("Interface\\Minimap\\Tracking\\Profession")
    pin.icon = tex

    -- Gold Border Ring
    local ring = pin:CreateTexture(nil, "OVERLAY")
    ring:SetSize(34, 34)
    ring:SetPoint("CENTER", 4, -4)
    ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    pin.ring = ring

    local elapsedAcc = 0
    pin:SetScript("OnUpdate", function(self, elapsed)
        elapsedAcc = elapsedAcc + elapsed
        local wave = 0.5 + 0.5 * math.sin(elapsedAcc * 5.0)
        local scale = 0.92 + 0.20 * wave
        self.glow:SetSize(42 * scale, 42 * scale)
        self.glow:SetAlpha(0.55 + 0.45 * wave)

        if self.targetMapID and _G.WorldMapFrame and _G.WorldMapFrame.GetMapID then
            local curMapID = _G.WorldMapFrame:GetMapID()
            if curMapID and curMapID ~= self.targetMapID then
                self:SetAlpha(0)
                self:EnableMouse(false)
            else
                self:SetAlpha(1)
                self:EnableMouse(true)
            end
        end
    end)

    pin:SetScript("OnEnter", function(self)
        if not self.trainerData then return end
        local t = self.trainerData
        local g = self.groupData
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(t.name, 1.0, 0.82, 0.0)
        if g then
            local _, _, _, hex = Trainers:GetRankColor(t.rank)
            GameTooltip:AddLine(string.format("%s - %s%s|r", Trainers:GetLocalizedGroupTitle(g), hex, Trainers:GetFullRankLabel(t.rank)), 0.9, 0.9, 0.9)
        end
        local locZone = Trainers:GetLocalizedZoneName(t.zone)
        local locSub = Trainers:GetLocalizedSubZone(t.subZone)
        if locSub ~= "" then
            GameTooltip:AddLine(string.format("%s (%s)", locZone, locSub), 0.7, 0.85, 1.0)
        else
            GameTooltip:AddLine(locZone, 0.7, 0.85, 1.0)
        end
        GameTooltip:AddLine(string.format("%s %.1f, %.1f", TL.DETAIL_COORDS or "Coords:", t.x or 0, t.y or 0), 0.2, 1.0, 0.2)
        GameTooltip:Show()
    end)
    pin:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    mapPinFrame = pin
    return pin
end

function Trainers:ShowTrainerOnMap(trainer, group)
    if not trainer or not trainer.mapID then return end
    local mapID = trainer.mapID
    local normX = (trainer.x or 50) / 100
    local normY = (trainer.y or 50) / 100

    -- 1. Open WorldMapFrame to trainer's zone
    if _G.ShowUIPanel and _G.WorldMapFrame then
        if not _G.WorldMapFrame:IsShown() then
            pcall(_G.ShowUIPanel, _G.WorldMapFrame)
        end
        if _G.WorldMapFrame.SetMapID then
            pcall(_G.WorldMapFrame.SetMapID, _G.WorldMapFrame, mapID)
        end
    elseif _G.ToggleWorldMap then
        pcall(_G.ToggleWorldMap)
        if _G.WorldMapFrame and _G.WorldMapFrame.SetMapID then
            pcall(_G.WorldMapFrame.SetMapID, _G.WorldMapFrame, mapID)
        end
    end

    -- 2. Set Native Blizzard User Waypoint + SuperTrack if supported
    if _G.C_Map and _G.C_Map.SetUserWaypoint and _G.UiMapPoint and _G.UiMapPoint.CreateFromCoordinates then
        local okCan, canSet = pcall(_G.C_Map.CanSetUserWaypointOnMap, mapID)
        if not okCan or canSet ~= false then
            pcall(function()
                local pt = _G.UiMapPoint.CreateFromCoordinates(mapID, normX, normY)
                _G.C_Map.SetUserWaypoint(pt)
                if _G.C_SuperTrack and _G.C_SuperTrack.SetSuperTrackedUserWaypoint then
                    _G.C_SuperTrack.SetSuperTrackedUserWaypoint(true)
                end
            end)
        end
    end

    -- 3. Add TomTom Waypoint if TomTom is installed
    if _G.TomTom and _G.TomTom.AddWaypoint then
        local groupTitle = group and self:GetLocalizedGroupTitle(group) or ""
        local title = (groupTitle ~= "") and string.format("%s (%s)", trainer.name, groupTitle) or trainer.name
        pcall(function()
            _G.TomTom:AddWaypoint(mapID, normX, normY, {
                title = title,
                persistent = false,
                minimap = true,
                world = true,
            })
        end)
    end

    -- 4. Position our Custom Pulsing Golden Pin on the WorldMap Canvas
    local pin = GetOrCreateWorldMapPin()
    if pin then
        local canvas = pin:GetParent()
        if canvas then
            local cWidth = canvas:GetWidth() or 1002
            local cHeight = canvas:GetHeight() or 668
            if cWidth <= 10 and _G.WorldMapFrame and _G.WorldMapFrame.ScrollContainer and _G.WorldMapFrame.ScrollContainer.Child then
                canvas = _G.WorldMapFrame.ScrollContainer.Child
                pin:SetParent(canvas)
                cWidth = canvas:GetWidth() or 1002
                cHeight = canvas:GetHeight() or 668
            end
            pin.targetMapID = mapID
            pin.trainerData = trainer
            pin.groupData = group
            if group and group.icon then
                pin.icon:SetTexture(group.icon)
                pin.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            else
                pin.icon:SetTexture("Interface\\Minimap\\Tracking\\Profession")
                pin.icon:SetTexCoord(0, 1, 0, 1)
            end
            pin:ClearAllPoints()
            pin:SetPoint("CENTER", canvas, "TOPLEFT", cWidth * normX, -cHeight * normY)
            pin:Show()
        end
    end

    -- 5. Print helpful confirmation in chat
    local groupTitle = group and self:GetLocalizedGroupTitle(group) or (TL[trainer.rank] or "")
    local msgFmt = TL.MAP_PIN_ANNOUNCEMENT or "|cffFFD100AtlasLoot Journal:|r %s (%s) marked on World Map |cff00ff00(%.1f, %.1f)|r."
    print(string.format(msgFmt, trainer.name, groupTitle, trainer.x or 0, trainer.y or 0))
end

function Trainers:PostTrainerToChat(trainer, group)
    if not trainer then return end
    local groupTitle = group and self:GetLocalizedGroupTitle(group) or ""
    local rankTitle = self:GetShortRankLabel(trainer.rank)
    local locZone = self:GetLocalizedZoneName(trainer.zone)
    local locSub = self:GetLocalizedSubZone(trainer.subZone)
    local locText = (locSub ~= "") and string.format("%s - %s", locZone, locSub) or locZone
    local text = string.format(
        "AtlasLoot Journal: %s (%s - %s) — %s [%.1f, %.1f]",
        trainer.name,
        groupTitle,
        rankTitle,
        locText,
        trainer.x or 0,
        trainer.y or 0
    )
    local editBox = _G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow()
    if editBox then
        editBox:Insert(text)
    elseif _G.ChatFrame_OpenChat then
        _G.ChatFrame_OpenChat(text)
    end
end

-- =========================================================================
-- 3. Spoken Addon Voiceover Helper (Zone Lore Audio)
-- =========================================================================
function Trainers:ResolveSpokenAudioTarget(trainer)
    if not trainer or not trainer.zone then return nil, nil end
    local meta = Prettier.Resources and Prettier.Resources:GetZoneMetadata(trainer.zone)
    if Prettier.LevelZones and Prettier.LevelZones.ResolveSpokenAudioTarget then
        return Prettier.LevelZones:ResolveSpokenAudioTarget({
            name = trainer.zone,
            mapID = trainer.mapID or (meta and meta.mapID),
        })
    end
    local SP = _G.SpokenPlaces
    if not SP or not SP.HasAudio then return nil, nil end
    local mID = trainer.mapID or (meta and meta.mapID)
    if mID and SP:HasAudio(mID, nil) then
        return mID, nil
    end
    return nil, nil
end

function Trainers:EnsureSpokenCallbackRegistered()
    if self.spokenCallbackRegistered then return end
    local SP = _G.SpokenPlaces
    if SP and SP.OnAudioChanged then
        self.spokenCallbackRegistered = true
        SP:OnAudioChanged(function()
            if Trainers.rightDetailPanel and Trainers.rightDetailPanel:IsShown() then
                Trainers:RefreshSpokenPlayButton()
            end
        end)
    elseif _G.Spoken and _G.Spoken.RegisterCallback then
        self.spokenCallbackRegistered = true
        _G.Spoken:RegisterCallback("AUDIO_CHANGED", function()
            if Trainers.rightDetailPanel and Trainers.rightDetailPanel:IsShown() then
                Trainers:RefreshSpokenPlayButton()
            end
        end)
    end
end

function Trainers:RefreshSpokenPlayButton()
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
                Trainers:RefreshSpokenPlayButton()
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
    end

    local btn = panel.spokenPlayBtn
    if not btn then return end

    local audioMapID, audioAreaKey = self:ResolveSpokenAudioTarget(self.selectedTrainer)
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
    btn:Show()
end

-- =========================================================================
-- 4. State & SubCat Dropdown Synchronization
-- =========================================================================
Trainers.activeCategory = "gathering"
Trainers.activeFaction = "ALL"
Trainers.searchText = ""
Trainers.expandedGroups = {}
Trainers.groupButtons = {}
Trainers.trainerButtons = {}
Trainers.selectedTrainer = nil
Trainers.selectedGroup = nil
Trainers.selectedSpec = nil
Trainers.selectedSpecGroup = nil
Trainers.specExpandedInitialized = false

local function StyleTabButtonState(btn, isSelected)
    if not btn then return end
    btn.isActive = isSelected
    if isSelected then
        Utils.SetBackgroundColor(btn, Colors.ElementActive)
        Utils.SetBorderColor(btn, Colors.AccentGold)
        if btn.label then
            btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    else
        Utils.SetBackgroundColor(btn, Colors.Element)
        Utils.SetBorderColor(btn, Colors.Border)
        if btn.label then
            btn.label:SetTextColor(Colors.TextMuted[1], Colors.TextMuted[2], Colors.TextMuted[3], 1.0)
        end
    end
end

function Trainers:SelectCategory(catKey, skipDropdownSync)
    if not catKey then catKey = "gathering" end
    self.activeCategory = catKey

    if self.tabButtons then
        for key, btn in pairs(self.tabButtons) do
            StyleTabButtonState(btn, key == catKey)
        end
    end

    if not skipDropdownSync and Prettier.SyncTrainersSubDropDown then
        Prettier:SyncTrainersSubDropDown(catKey)
    end

    if self.scrollFrame then
        self.scrollFrame:SetVerticalScroll(0)
    end

    self:RefreshList(true)
end

function Trainers:SelectFaction(facKey)
    if not facKey then facKey = "ALL" end
    self.activeFaction = facKey

    if self.factionButtons then
        for key, btn in pairs(self.factionButtons) do
            StyleTabButtonState(btn, key == facKey)
        end
    end

    self:RefreshList(false)
    if self.activeCategory == "specializations" and self.selectedSpec then
        self:SelectSpecialization(self.selectedSpec, self.selectedSpecGroup)
    end
end

-- =========================================================================
-- 5. Right Detail Panel (Trainer Card, Metadata, Notes, Zone Lore + Spoken)
-- =========================================================================
function Trainers:SelectTrainer(trainer, group)
    self.selectedTrainer = trainer
    self.selectedGroup = group
    self.selectedSpec = nil
    self.selectedSpecGroup = nil
    if self.HideSpecRecipeCards and self.rightDetailPanel then
        self:HideSpecRecipeCards(self.rightDetailPanel)
    end

    for _, tBtn in ipairs(self.trainerButtons) do
        if tBtn:IsShown() then
            if tBtn.trainerData == trainer then
                tBtn.selBg:Show()
            else
                tBtn.selBg:Hide()
            end
        end
    end

    local panel = self.rightDetailPanel
    if not panel then return end

    if not trainer or not group then
        panel.icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
        panel.title:SetText(TL.DETAIL_DEFAULT_TITLE or "Trainers & Services")
        panel.subTitle:SetText(TL.DETAIL_DEFAULT_SUB or "")
        panel.infoText:SetText("")
        panel.loreText:SetText("")
        if panel.spokenPlayBtn then panel.spokenPlayBtn:Hide() end
        if panel.mapBtn then panel.mapBtn:Disable() end
        if panel.zoneGuideBtn then panel.zoneGuideBtn:Disable() end
        return
    end

    local groupTitle = self:GetLocalizedGroupTitle(group)
    local _, _, _, rankHex = self:GetRankColor(trainer.rank)
    local fullRank = self:GetFullRankLabel(trainer.rank)
    local locZone = self:GetLocalizedZoneName(trainer.zone)
    local locSub = self:GetLocalizedSubZone(trainer.subZone)
    local zoneMeta = Prettier.Resources and Prettier.Resources:GetZoneMetadata(trainer.zone)
    local lvlSuffix = ""
    if zoneMeta and zoneMeta.min and zoneMeta.max then
        lvlSuffix = string.format(" |cff888888[%d-%d]|r", zoneMeta.min, zoneMeta.max)
    end

    panel.icon:SetTexture(group.icon or "Interface\\Icons\\INV_Misc_Book_09")
    panel.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    panel.title:SetText(self:GetLocalizedTrainerName(trainer))
    panel.subTitle:SetText(string.format("%s  •  %s%s|r", groupTitle, rankHex, fullRank))

    local accentHex = Prettier:GetAccentHex()
    local facLabel = TL.FACTION_NEUTRAL or "Neutral"
    local facColor = accentHex
    local facIconStr = "|TInterface\\Icons\\INV_Misc_Coin_01:13:13:0:0|t "
    if trainer.faction == "Alliance" then
        facLabel = TL.FACTION_ALLIANCE or "Alliance"
        facColor = "|cff4a9eff"
        facIconStr = "|TInterface\\TargetingFrame\\UI-PVP-ALLIANCE:15:15:0:0:64:64:0:38:0:38|t "
    elseif trainer.faction == "Horde" then
        facLabel = TL.FACTION_HORDE or "Horde"
        facColor = "|cffff4040"
        facIconStr = "|TInterface\\TargetingFrame\\UI-PVP-HORDE:15:15:0:0:64:64:0:38:0:38|t "
    end

    local metaLines = {
        string.format("%s%s|r  |cffffffff%s|r", accentHex, TL.DETAIL_PROFESSION or "Category:", groupTitle),
        string.format("%s%s|r  %s%s|r", accentHex, TL.DETAIL_RANK or "Rank:", rankHex, fullRank),
        string.format("%s%s|r  %s%s%s|r", accentHex, TL.DETAIL_FACTION or "Faction:", facIconStr, facColor, facLabel),
    }

    local locDisplay = (locSub ~= "") and string.format("%s — |cffd9d9e6%s|r", locZone .. lvlSuffix, locSub) or (locZone .. lvlSuffix)
    metaLines[#metaLines + 1] = string.format(
        "%s%s|r  |cff00ccff%s|r  |cff00ff00(%.1f, %.1f)|r",
        accentHex,
        TL.DETAIL_ZONE or "Zone:",
        locDisplay,
        trainer.x or 0,
        trainer.y or 0
    )
    panel.infoText:SetText(table.concat(metaLines, "\n"))

    if panel.loreHeaderTitle then
        panel.loreHeaderTitle:SetText(accentHex .. (TL.DETAIL_LORE_HEADER or "Zone Lore") .. " — " .. locZone .. "|r")
    end

    self:RefreshSpokenPlayButton()

    local bodyLines = {}
    if trainer.weaponsKey and TL[trainer.weaponsKey] then
        bodyLines[#bodyLines + 1] = accentHex .. (TL.DETAIL_WEAPONS or "Teaches:") .. "|r"
        bodyLines[#bodyLines + 1] = "|cffe2e2e8" .. TL[trainer.weaponsKey] .. "|r"
        bodyLines[#bodyLines + 1] = " "
    elseif trainer.noteKey and TL[trainer.noteKey] then
        bodyLines[#bodyLines + 1] = accentHex .. (TL.DETAIL_NOTES_HEADER or "Notes:") .. "|r"
        bodyLines[#bodyLines + 1] = "|cffe2e2e8" .. TL[trainer.noteKey] .. "|r"
        local SpecData = Prettier.SpecializationData
        if SpecData and SpecData.GetSpecByNoteKey then
            local specObj, specContent = SpecData:GetSpecByNoteKey(trainer.noteKey, trainer.name)
            if specContent then
                trainer.__matchedSpec = specObj
                bodyLines[#bodyLines + 1] = " "
                bodyLines[#bodyLines + 1] = "|cff40ff60" .. SpecData:GetLabel("HDR_PROS") .. "|r"
                for _, p in ipairs(specContent.pros or {}) do
                    bodyLines[#bodyLines + 1] = "  |cff40ff60+|r |cffe2e2e8" .. p .. "|r"
                end
                bodyLines[#bodyLines + 1] = " "
                bodyLines[#bodyLines + 1] = "|cffff6060" .. SpecData:GetLabel("HDR_CONS") .. "|r"
                for _, c in ipairs(specContent.cons or {}) do
                    bodyLines[#bodyLines + 1] = "  |cffff6060-|r |cffe2e2e8" .. c .. "|r"
                end
            end
        end
        bodyLines[#bodyLines + 1] = " "
    end

    local loreZone = trainer.zone
    local loreText = Prettier.GetZoneLore and Prettier:GetZoneLore(loreZone)
    if (not loreText or loreText == "") and CAPITAL_PARENT_ZONE[loreZone] and Prettier.GetZoneLore then
        loreText = Prettier:GetZoneLore(CAPITAL_PARENT_ZONE[loreZone])
    end
    if loreText and loreText ~= "" then
        bodyLines[#bodyLines + 1] = "|cffe2e2e8" .. loreText .. "|r"
        bodyLines[#bodyLines + 1] = " "
    end

    local otherLines = {}
    for _, t in ipairs(group.trainers or {}) do
        if t ~= trainer and (self.activeFaction == "ALL" or t.faction == "Neutral" or t.faction == self.activeFaction) then
            local _, _, _, rHex = self:GetRankColor(t.rank)
            local tZone = self:GetLocalizedZoneName(t.zone)
            local fDot = accentHex .. "•|r"
            if t.faction == "Alliance" then
                fDot = "|cff4a9eff•|r"
            elseif t.faction == "Horde" then
                fDot = "|cffff4040•|r"
            end
            otherLines[#otherLines + 1] = string.format("  %s |cffffffff%s|r |cff9999a8(%s)|r — %s%s|r", fDot, self:GetLocalizedTrainerName(t), tZone, rHex, self:GetShortRankLabel(t.rank))
        end
    end

    if #otherLines > 0 then
        bodyLines[#bodyLines + 1] = accentHex .. string.format(TL.DETAIL_SAME_GROUP or "Other trainers (%d):", #otherLines) .. "|r"
        for _, line in ipairs(otherLines) do
            bodyLines[#bodyLines + 1] = line
        end
    end

    panel.loreText:SetText(table.concat(bodyLines, "\n"))
    local textHeight = panel.loreText:GetStringHeight() or 120
    local cardsH = 0
    if trainer.__matchedSpec and self.RenderSpecRecipeCards then
        cardsH = self:RenderSpecRecipeCards(panel, panel.loreScrollChild, panel.loreText, trainer.__matchedSpec, 1, 278)
    end
    local childH = math.max(120, textHeight + cardsH + 20)
    panel.loreScrollChild:SetHeight(childH)
    if panel.loreScrollFrame then
        panel.loreScrollFrame:SetVerticalScroll(0)
        local visH = panel.loreScrollFrame:GetHeight()
        if not visH or visH <= 10 then visH = 210 end
        Utils.UpdateScrollBar(panel.loreScrollFrame, childH, visH)
    end

    if panel.mapBtn then panel.mapBtn:Enable() end
    if panel.zoneGuideBtn then panel.zoneGuideBtn:Enable() end
end

function Trainers:PostSpecToChat(spec, sGroup)
    local SpecData = Prettier.SpecializationData
    if not spec or not SpecData then return end
    local content = SpecData:GetSpecContent(spec.id)
    if not content then return end
    local profLabel = sGroup and SpecData:GetLabel(sGroup.titleKey) or ""
    local primary = SpecData:GetPrimaryTrainer(spec, self.activeFaction)
    local locPart = ""
    if primary then
        local locZone = self:GetLocalizedZoneName(primary.zone)
        locPart = string.format(" — %s (%s [%.1f, %.1f])", self:GetLocalizedTrainerName(primary), locZone, primary.x or 0, primary.y or 0)
    end
    local text = string.format(
        "AtlasLoot Journal: %s (%s) — %s%s",
        content.name or spec.id,
        profLabel,
        content.shortTag or "",
        locPart
    )
    local editBox = _G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow()
    if editBox then
        editBox:Insert(text)
    elseif _G.ChatFrame_OpenChat then
        _G.ChatFrame_OpenChat(text)
    end
end

function Trainers:SelectSpecialization(spec, sGroup)
    local SpecData = Prettier.SpecializationData
    self.selectedSpec = spec
    self.selectedSpecGroup = sGroup

    local primaryTrainer = (SpecData and spec) and SpecData:GetPrimaryTrainer(spec, self.activeFaction) or nil
    self.selectedTrainer = primaryTrainer
    self.selectedGroup = sGroup and {
        titleKey = sGroup.titleKey,
        icon = sGroup.icon,
    } or nil

    for _, tBtn in ipairs(self.trainerButtons) do
        if tBtn:IsShown() then
            if tBtn.specData == spec then
                tBtn.selBg:Show()
            else
                tBtn.selBg:Hide()
            end
        end
    end

    local panel = self.rightDetailPanel
    if not panel then return end

    if not spec or not SpecData then
        panel.icon:SetTexture("Interface\\Icons\\INV_Misc_ArmorKit_17")
        panel.title:SetText(SpecData and SpecData:GetLabel("TAB_FULL") or "Specializations")
        panel.subTitle:SetText(SpecData and SpecData:GetLabel("TAB_DESC") or "")
        panel.infoText:SetText("")
        panel.loreText:SetText("")
        if panel.spokenPlayBtn then panel.spokenPlayBtn:Hide() end
        if panel.mapBtn then panel.mapBtn:Disable() end
        if panel.zoneGuideBtn then panel.zoneGuideBtn:Disable() end
        return
    end

    local content = SpecData:GetSpecContent(spec.id)
    if not content then return end

    local profLabel = sGroup and SpecData:GetLabel(sGroup.titleKey) or ""
    local reqStr
    if spec.skillReq and spec.skillReq > 0 then
        reqStr = string.format(SpecData:GetLabel("REQ_FMT"), spec.skillReq, spec.levelReq or 0)
    else
        reqStr = SpecData:GetLabel("REQ_NONE")
    end

    panel.icon:SetTexture(spec.icon or "Interface\\Icons\\INV_Misc_ArmorKit_17")
    panel.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    panel.title:SetText(content.name or spec.id)
    panel.subTitle:SetText(string.format("%s  •  %s%s|r", profLabel, spec.badgeColor or "|cff40d9ff", reqStr))

    local accentHex = Prettier:GetAccentHex()
    local metaLines = {
        string.format("%s%s|r  |cffffffff%s|r", accentHex, SpecData:GetLabel("HDR_PROFESSION"), profLabel),
        string.format("%s%s|r  %s%s|r", accentHex, SpecData:GetLabel("HDR_REQUIREMENTS"), spec.badgeColor or "|cff40d9ff", reqStr),
        string.format("%s%s|r  |cffe2e2e8%s|r", accentHex, SpecData:GetLabel("HDR_RECOMMENDED"), content.recommended or ""),
    }

    if primaryTrainer then
        local locZone = self:GetLocalizedZoneName(primaryTrainer.zone)
        local locSub = self:GetLocalizedSubZone(primaryTrainer.subZone)
        local locDisp = (locSub ~= "") and string.format("%s — %s", locZone, locSub) or locZone
        metaLines[#metaLines + 1] = string.format(
            "%s%s|r  |cffffffff%s|r |cff00ccff(%s)|r |cff00ff00(%.1f, %.1f)|r",
            accentHex,
            SpecData:GetLabel("HDR_TRAINER_LOC"),
            self:GetLocalizedTrainerName(primaryTrainer),
            locDisp,
            primaryTrainer.x or 0,
            primaryTrainer.y or 0
        )
    end
    panel.infoText:SetText(table.concat(metaLines, "\n"))

    if panel.loreHeaderTitle then
        panel.loreHeaderTitle:SetText(accentHex .. SpecData:GetLabel("HDR_OVERVIEW") .. " — " .. (content.name or "") .. "|r")
    end
    if panel.spokenPlayBtn then panel.spokenPlayBtn:Hide() end

    local bodyLines = {}
    if content.overview and content.overview ~= "" then
        bodyLines[#bodyLines + 1] = "|cffe8e8f0" .. content.overview .. "|r"
        bodyLines[#bodyLines + 1] = " "
    end

    if content.pros and #content.pros > 0 then
        bodyLines[#bodyLines + 1] = "|cff40ff60" .. SpecData:GetLabel("HDR_PROS") .. "|r"
        for _, p in ipairs(content.pros) do
            bodyLines[#bodyLines + 1] = "  |cff40ff60+|r |cffe2e2e8" .. p .. "|r"
        end
        bodyLines[#bodyLines + 1] = " "
    end

    if content.cons and #content.cons > 0 then
        bodyLines[#bodyLines + 1] = "|cffff6060" .. SpecData:GetLabel("HDR_CONS") .. "|r"
        for _, c in ipairs(content.cons) do
            bodyLines[#bodyLines + 1] = "  |cffff6060-|r |cffe2e2e8" .. c .. "|r"
        end
        bodyLines[#bodyLines + 1] = " "
    end

    if content.recipes and content.recipes ~= "" then
        bodyLines[#bodyLines + 1] = accentHex .. SpecData:GetLabel("HDR_KEY_RECIPES") .. "|r"
        bodyLines[#bodyLines + 1] = "|cff88d8ff" .. content.recipes .. "|r"
        bodyLines[#bodyLines + 1] = " "
    end

    if content.unlock and content.unlock ~= "" then
        bodyLines[#bodyLines + 1] = accentHex .. SpecData:GetLabel("HDR_UNLOCK") .. "|r"
        bodyLines[#bodyLines + 1] = "|cffe2e2e8" .. content.unlock .. "|r"
    end

    if spec.trainers and #spec.trainers > 0 then
        bodyLines[#bodyLines + 1] = " "
        for _, t in ipairs(spec.trainers) do
            local locZ = self:GetLocalizedZoneName(t.zone)
            local locS = self:GetLocalizedSubZone(t.subZone)
            local fDot = accentHex .. "•|r"
            local fTag = TL.FACTION_NEUTRAL or "Neutral"
            if t.faction == "Alliance" then
                fDot = "|cff4a9eff•|r"
                fTag = "|cff4a9eff" .. (TL.FACTION_ALLIANCE or "Alliance") .. "|r"
            elseif t.faction == "Horde" then
                fDot = "|cffff4040•|r"
                fTag = "|cffff4040" .. (TL.FACTION_HORDE or "Horde") .. "|r"
            else
                fTag = accentHex .. fTag .. "|r"
            end
            local locStr = (locS ~= "") and (locZ .. " - " .. locS) or locZ
            bodyLines[#bodyLines + 1] = string.format(
                "  %s [%s] |cffffffff%s|r — |cff00ccff%s|r |cff00ff00(%.1f, %.1f)|r",
                fDot, fTag, self:GetLocalizedTrainerName(t), locStr, t.x or 0, t.y or 0
            )
        end
    end

    panel.loreText:SetText(table.concat(bodyLines, "\n"))
    local textHeight = panel.loreText:GetStringHeight() or 120
    local cardsH = 0
    if self.RenderSpecRecipeCards then
        cardsH = self:RenderSpecRecipeCards(panel, panel.loreScrollChild, panel.loreText, spec, 1, 278)
    end
    local childH = math.max(120, textHeight + cardsH + 24)
    panel.loreScrollChild:SetHeight(childH)
    if panel.loreScrollFrame then
        panel.loreScrollFrame:SetVerticalScroll(0)
        local visH = panel.loreScrollFrame:GetHeight()
        if not visH or visH <= 10 then visH = 210 end
        Utils.UpdateScrollBar(panel.loreScrollFrame, childH, visH)
    end

    if primaryTrainer then
        if panel.mapBtn then panel.mapBtn:Enable() end
        if panel.zoneGuideBtn then panel.zoneGuideBtn:Enable() end
    else
        if panel.mapBtn then panel.mapBtn:Disable() end
        if panel.zoneGuideBtn then panel.zoneGuideBtn:Disable() end
    end
end

-- =========================================================================
-- 6. Accordion List Rendering & Filtering
-- =========================================================================
local function TrainerMatchesSearch(trainer, group, query)
    if not query or query == "" then return true end
    local q = string.lower(query)

    if trainer.name and string.find(string.lower(trainer.name), q, 1, true) then return true end
    if trainer.name_en and string.find(string.lower(trainer.name_en), q, 1, true) then return true end
    if trainer.zone and string.find(string.lower(trainer.zone), q, 1, true) then return true end
    if trainer.subZone and string.find(string.lower(trainer.subZone), q, 1, true) then return true end

    local locZone = Trainers:GetLocalizedZoneName(trainer.zone)
    if locZone and string.find(string.lower(locZone), q, 1, true) then return true end

    local locSub = Trainers:GetLocalizedSubZone(trainer.subZone)
    if locSub and string.find(string.lower(locSub), q, 1, true) then return true end

    local groupTitle = Trainers:GetLocalizedGroupTitle(group)
    if groupTitle and string.find(string.lower(groupTitle), q, 1, true) then return true end

    local rankLabel = Trainers:GetFullRankLabel(trainer.rank)
    if rankLabel and string.find(string.lower(rankLabel), q, 1, true) then return true end

    if trainer.weaponsKey and TL[trainer.weaponsKey] and string.find(string.lower(TL[trainer.weaponsKey]), q, 1, true) then
        return true
    end
    if trainer.noteKey and TL[trainer.noteKey] and string.find(string.lower(TL[trainer.noteKey]), q, 1, true) then
        return true
    end

    return false
end

function Trainers:GetOrCreateGroupButton(idx)
    if self.groupButtons[idx] then return self.groupButtons[idx] end

    local btn = CreateFrame("Button", nil, self.scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetSize(486, 28)
    Utils.SetBackdrop(btn, Media.Backdrops.Row, Colors.ElementHover, Colors.BorderLight)
    self.groupButtons[idx] = btn

    local leftAccent = btn:CreateTexture(nil, "ARTWORK")
    leftAccent:SetPoint("TOPLEFT", btn, "TOPLEFT", 2, -2)
    leftAccent:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 2, 2)
    leftAccent:SetWidth(3)
    leftAccent:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
    btn.leftAccent = leftAccent

    local icon = btn:CreateTexture(nil, "ARTWORK", nil, 2)
    icon:SetSize(20, 20)
    icon:SetPoint("LEFT", btn, "LEFT", 10, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    btn.icon = icon
    btn.iconBorder = Utils.ApplyIconBorder(icon, nil, 20)

    local title = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("LEFT", icon, "RIGHT", 9, 0)
    title:SetJustifyH("LEFT")
    title:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
    btn.title = title

    local toggleSign = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    toggleSign:SetPoint("RIGHT", btn, "RIGHT", -10, 0)
    toggleSign:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    btn.toggleSign = toggleSign

    local countsText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    countsText:SetPoint("RIGHT", toggleSign, "LEFT", -10, 0)
    countsText:SetJustifyH("RIGHT")
    btn.countsText = countsText

    local skillText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    skillText:SetPoint("RIGHT", countsText, "LEFT", -12, 0)
    skillText:SetJustifyH("RIGHT")
    btn.skillText = skillText

    btn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementActive)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
    end)
    btn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        Utils.SetBorderColor(selfBtn, Colors.BorderLight)
    end)

    self.groupButtons[idx] = btn
    return btn
end

function Trainers:GetOrCreateTrainerButton(idx)
    if self.trainerButtons[idx] then return self.trainerButtons[idx] end

    local btn = CreateFrame("Button", nil, self.scrollChild)
    btn:SetSize(486, 22)

    local bg = btn:CreateTexture(nil, "BACKGROUND", nil, 0)
    bg:SetAllPoints()
    bg:SetColorTexture(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.80)
    btn.bg = bg

    local selBg = btn:CreateTexture(nil, "BACKGROUND", nil, 1)
    selBg:SetAllPoints()
    selBg:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.22)
    selBg:Hide()
    btn.selBg = selBg

    local hl = btn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.14)
    btn.hl = hl

    local nameText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    nameText:SetPoint("LEFT", btn, "LEFT", 14, 0)
    nameText:SetWidth(322)
    nameText:SetJustifyH("LEFT")
    nameText:SetWordWrap(false)
    btn.nameText = nameText

    local facIcon = btn:CreateTexture(nil, "OVERLAY")
    facIcon:SetSize(15, 15)
    facIcon:SetPoint("RIGHT", btn, "RIGHT", -8, 0)
    btn.facIcon = facIcon

    local rankText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    rankText:SetPoint("RIGHT", facIcon, "LEFT", -6, 0)
    rankText:SetJustifyH("RIGHT")
    btn.rankText = rankText

    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:SetScript("OnClick", function(selfBtn, button)
        if selfBtn.specData then
            if IsShiftKeyDown() then
                self:PostSpecToChat(selfBtn.specData, selfBtn.specGroupData)
            else
                self:SelectSpecialization(selfBtn.specData, selfBtn.specGroupData)
                if button == "RightButton" and self.selectedTrainer then
                    self:ShowTrainerOnMap(self.selectedTrainer, self.selectedGroup)
                end
            end
            return
        end
        local t = selfBtn.trainerData
        local g = selfBtn.groupData
        if not t then return end
        if IsShiftKeyDown() then
            self:PostTrainerToChat(t, g)
        else
            self:SelectTrainer(t, g)
            self:ShowTrainerOnMap(t, g)
        end
    end)

    btn:SetScript("OnEnter", function(selfBtn)
        if selfBtn.specData then
            local SpecData = Prettier.SpecializationData
            local spec = selfBtn.specData
            local sGroup = selfBtn.specGroupData
            local content = SpecData and SpecData:GetSpecContent(spec.id)
            if not content then return end
            GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(content.name or spec.id, 1.0, 0.82, 0.0)
            local profLabel = sGroup and SpecData:GetLabel(sGroup.titleKey) or ""
            GameTooltip:AddDoubleLine(SpecData:GetLabel("HDR_PROFESSION"), profLabel, 0.75, 0.75, 0.80, 1.0, 1.0, 1.0)
            local reqStr = (spec.skillReq and spec.skillReq > 0)
                and string.format(SpecData:GetLabel("REQ_FMT"), spec.skillReq, spec.levelReq or 0)
                or SpecData:GetLabel("REQ_NONE")
            GameTooltip:AddDoubleLine(SpecData:GetLabel("HDR_REQUIREMENTS"), reqStr, 0.75, 0.75, 0.80, 0.25, 0.85, 1.0)
            if content.recommended and content.recommended ~= "" then
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(SpecData:GetLabel("HDR_RECOMMENDED"), 1.0, 0.82, 0.0)
                GameTooltip:AddLine(content.recommended, 0.9, 0.9, 0.9, true)
            end
            if content.overview and content.overview ~= "" then
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(content.overview, 0.88, 0.88, 0.92, true)
            end
            GameTooltip:AddLine(" ")
            local cLeft, cRight = strsplit(":", SpecData:GetLabel("TT_CLICK_SPEC"), 2)
            local sLeft, sRight = strsplit(":", SpecData:GetLabel("TT_SHIFT_SPEC"), 2)
            GameTooltip:AddDoubleLine(cLeft or "Left-Click", cRight or "View Pros & Cons", 0.3, 1.0, 0.3, 0.85, 0.85, 0.85)
            GameTooltip:AddDoubleLine(sLeft or "Shift-Click", sRight or "Post in Chat", 0.4, 0.75, 1.0, 0.85, 0.85, 0.85)
            GameTooltip:Show()
            return
        end
        local t = selfBtn.trainerData
        local g = selfBtn.groupData
        if not t then return end
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(self:GetLocalizedTrainerName(t), 1.0, 0.82, 0.0)

        local grpTitle = g and self:GetLocalizedGroupTitle(g) or ""
        local r, gr, b = self:GetRankColor(t.rank)
        GameTooltip:AddDoubleLine(TL.DETAIL_PROFESSION or "Category:", grpTitle, 0.75, 0.75, 0.80, 1.0, 1.0, 1.0)
        GameTooltip:AddDoubleLine(TL.DETAIL_RANK or "Rank:", self:GetFullRankLabel(t.rank), 0.75, 0.75, 0.80, r, gr, b)

        local locZone = self:GetLocalizedZoneName(t.zone)
        local locSub = self:GetLocalizedSubZone(t.subZone)
        GameTooltip:AddDoubleLine(TL.DETAIL_ZONE or "Zone:", locZone, 0.75, 0.75, 0.80, 1.0, 0.82, 0.0)
        if locSub ~= "" then
            GameTooltip:AddDoubleLine(TL.DETAIL_SUBZONE or "Location:", locSub, 0.75, 0.75, 0.80, 0.85, 0.85, 0.92)
        end
        GameTooltip:AddDoubleLine(TL.DETAIL_COORDS or "Coordinates:", string.format("%.1f, %.1f", t.x or 0, t.y or 0), 0.75, 0.75, 0.80, 0.25, 1.0, 0.25)

        if t.weaponsKey and TL[t.weaponsKey] then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(TL.DETAIL_WEAPONS or "Teaches:", 1.0, 0.82, 0.0)
            GameTooltip:AddLine(TL[t.weaponsKey], 0.9, 0.9, 0.9, true)
        elseif t.noteKey and TL[t.noteKey] then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(TL[t.noteKey], 0.9, 0.9, 0.9, true)
        end

        GameTooltip:AddLine(" ")
        local clickHint = TL.TT_CLICK_MAP or "Left-Click:Mark on World Map"
        local shiftHint = TL.TT_SHIFT_CHAT or "Shift-Click:Post in Chat"
        local cLeft, cRight = strsplit(":", clickHint, 2)
        local sLeft, sRight = strsplit(":", shiftHint, 2)
        GameTooltip:AddDoubleLine(cLeft or "Left-Click", cRight or "Show on Map", 0.3, 1.0, 0.3, 0.85, 0.85, 0.85)
        GameTooltip:AddDoubleLine(sLeft or "Shift-Click", sRight or "Post in Chat", 0.4, 0.75, 1.0, 0.85, 0.85, 0.85)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    self.trainerButtons[idx] = btn
    return btn
end

local function SpecMatchesSearch(spec, sGroup, query)
    if not query or query == "" then return true end
    local SpecData = Prettier.SpecializationData
    if not SpecData then return false end
    local q = string.lower(query)
    local content = SpecData:GetSpecContent(spec.id)
    if not content then return false end

    local profLabel = sGroup and SpecData:GetLabel(sGroup.titleKey) or ""
    if string.find(string.lower(profLabel), q, 1, true) then return true end
    if content.name and string.find(string.lower(content.name), q, 1, true) then return true end
    if content.shortTag and string.find(string.lower(content.shortTag), q, 1, true) then return true end
    if content.recommended and string.find(string.lower(content.recommended), q, 1, true) then return true end
    if content.overview and string.find(string.lower(content.overview), q, 1, true) then return true end
    if content.recipes and string.find(string.lower(content.recipes), q, 1, true) then return true end
    if content.unlock and string.find(string.lower(content.unlock), q, 1, true) then return true end
    for _, p in ipairs(content.pros or {}) do
        if string.find(string.lower(p), q, 1, true) then return true end
    end
    for _, c in ipairs(content.cons or {}) do
        if string.find(string.lower(c), q, 1, true) then return true end
    end
    return false
end

function Trainers:RefreshSpecializationsList(autoSelectFirst)
    local SpecData = Prettier.SpecializationData
    if not SpecData then return end

    if not self.specExpandedInitialized then
        self.specExpandedInitialized = true
        for _, sg in ipairs(SpecData.Groups or {}) do
            self.expandedGroups[sg.key] = true
        end
    end

    local isSearching = (self.searchText and self.searchText ~= "")
    local yOffset = -4
    local grpIdx = 1
    local trnIdx = 1
    local totalMatching = 0
    local firstSpec = nil
    local firstGroup = nil

    for _, sGroup in ipairs(SpecData.Groups or {}) do
        local matching = {}
        for _, specId in ipairs(sGroup.specs or {}) do
            local spec = SpecData:GetSpecById(specId)
            if spec and SpecMatchesSearch(spec, sGroup, self.searchText) then
                matching[#matching + 1] = spec
            end
        end

        if #matching > 0 then
            totalMatching = totalMatching + #matching
            if not firstSpec then
                firstSpec = matching[1]
                firstGroup = sGroup
            end

            local gBtn = self:GetOrCreateGroupButton(grpIdx)
            grpIdx = grpIdx + 1

            gBtn:ClearAllPoints()
            gBtn:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 0, yOffset)
            gBtn.icon:SetTexture(sGroup.icon or "Interface\\Icons\\INV_Misc_ArmorKit_17")
            gBtn.title:SetText(SpecData:GetLabel(sGroup.titleKey))

            if sGroup.professionKey and Prettier.Resources and Prettier.Resources.GetPlayerProfessionSkill then
                local rank, maxRank = Prettier.Resources:GetPlayerProfessionSkill(sGroup.professionKey)
                if rank and maxRank then
                    gBtn.skillText:SetText(string.format("|cff00ff00Skill %d/%d|r", rank, maxRank))
                else
                    gBtn.skillText:SetText("")
                end
            else
                gBtn.skillText:SetText("")
            end

            gBtn.countsText:SetText(string.format("%s%d|r", Prettier:GetAccentHex(), #matching))

            local isExpanded = isSearching or self.expandedGroups[sGroup.key]
            gBtn.toggleSign:SetText(isExpanded and "—" or "+")

            gBtn:SetScript("OnClick", function()
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                local nowExpanded = not self.expandedGroups[sGroup.key]
                self.expandedGroups[sGroup.key] = nowExpanded
                if nowExpanded and matching[1] then
                    self:SelectSpecialization(matching[1], sGroup)
                end
                self:RefreshList(false)
            end)

            gBtn:Show()
            yOffset = yOffset - 31

            if isExpanded then
                for rowIdx, spec in ipairs(matching) do
                    local tBtn = self:GetOrCreateTrainerButton(trnIdx)
                    trnIdx = trnIdx + 1

                    tBtn:ClearAllPoints()
                    tBtn:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 0, yOffset)
                    tBtn.trainerData = nil
                    tBtn.groupData = nil
                    tBtn.specData = spec
                    tBtn.specGroupData = sGroup

                    if rowIdx % 2 == 0 then
                        tBtn.bg:SetColorTexture(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 0.72)
                    else
                        tBtn.bg:SetColorTexture(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.72)
                    end

                    if self.selectedSpec == spec then
                        tBtn.selBg:Show()
                    else
                        tBtn.selBg:Hide()
                    end

                    local content = SpecData:GetSpecContent(spec.id)
                    local specName = (content and content.name) or spec.id
                    local shortTag = (content and content.shortTag) or ""
                    if shortTag ~= "" then
                        tBtn.nameText:SetText(string.format("|cffffffff%s|r  |cff9999a8(%s)|r", specName, shortTag))
                    else
                        tBtn.nameText:SetText("|cffffffff" .. specName .. "|r")
                    end

                    if spec.skillReq and spec.skillReq > 0 then
                        tBtn.rankText:SetText(string.format("%sSkill %d • Lv %d|r", spec.badgeColor or "|cff40d9ff", spec.skillReq, spec.levelReq or 0))
                    else
                        tBtn.rankText:SetText("|cffb8b8c4Info|r")
                    end
                    tBtn.rankText:SetTextColor(1, 1, 1, 1)

                    tBtn.facIcon:SetTexture(spec.icon or "Interface\\Icons\\INV_Misc_ArmorKit_17")
                    tBtn.facIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

                    tBtn:Show()
                    yOffset = yOffset - 23
                end
                yOffset = yOffset - 4
            end
        end
    end

    if self.countLabel then
        self.countLabel:SetText(string.format(SpecData:GetLabel("COUNT_FMT"), totalMatching))
    end
    if self.emptyLabel then
        if totalMatching == 0 then
            self.emptyLabel:SetText(TL.NO_RESULTS or "No matching entries found.")
            self.emptyLabel:Show()
        else
            self.emptyLabel:Hide()
        end
    end

    local totalHeight = math.max(100, math.abs(yOffset) + 12)
    self.scrollChild:SetHeight(totalHeight)

    local visibleH = self.scrollFrame and self.scrollFrame:GetHeight()
    if not visibleH or visibleH <= 10 then visibleH = 365 end
    local needsScroll = Utils.UpdateScrollBar(self.scrollFrame, totalHeight, visibleH)
    local availW = (self.scrollFrame and self.scrollFrame:GetWidth()) or 0
    if availW <= 100 then availW = 504 end
    availW = math.floor(availW)
    local finalWidth = needsScroll and (availW - 12) or availW
    self.scrollChild:SetWidth(finalWidth)
    for i = 1, grpIdx - 1 do
        if self.groupButtons[i] then
            self.groupButtons[i]:SetWidth(finalWidth)
        end
    end
    for i = 1, trnIdx - 1 do
        if self.trainerButtons[i] then
            self.trainerButtons[i]:SetWidth(finalWidth)
        end
    end

    if (autoSelectFirst or not self.selectedSpec) and firstSpec then
        self:SelectSpecialization(firstSpec, firstGroup)
    elseif totalMatching == 0 then
        self:SelectSpecialization(nil, nil)
    end
end

function Trainers:RefreshList(autoSelectFirst)
    if not self.leftMainPanel then return end

    for _, b in ipairs(self.groupButtons) do b:Hide() end
    for _, b in ipairs(self.trainerButtons) do b:Hide() end

    if self.activeCategory == "specializations" then
        self:RefreshSpecializationsList(autoSelectFirst)
        return
    end

    local isSearching = (self.searchText and self.searchText ~= "")
    local yOffset = -4
    local grpIdx = 1
    local trnIdx = 1
    local totalMatchingTrainers = 0
    local firstVisibleTrainer = nil
    local firstVisibleGroup = nil

    for _, group in ipairs(TrainerData.Groups or {}) do
        if isSearching or group.category == self.activeCategory then
            local matching = {}
            local countA, countH, countN = 0, 0, 0

            for _, t in ipairs(group.trainers or {}) do
                local facMatch = (self.activeFaction == "ALL")
                    or (t.faction == "Neutral")
                    or (t.faction == self.activeFaction)

                if facMatch and TrainerMatchesSearch(t, group, self.searchText) then
                    matching[#matching + 1] = t
                    if t.faction == "Alliance" then
                        countA = countA + 1
                    elseif t.faction == "Horde" then
                        countH = countH + 1
                    else
                        countN = countN + 1
                    end
                end
            end

            if #matching > 0 then
                totalMatchingTrainers = totalMatchingTrainers + #matching
                if not firstVisibleTrainer then
                    firstVisibleTrainer = matching[1]
                    firstVisibleGroup = group
                end

                local gBtn = self:GetOrCreateGroupButton(grpIdx)
                grpIdx = grpIdx + 1

                gBtn:ClearAllPoints()
                gBtn:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 0, yOffset)
                gBtn.icon:SetTexture(group.icon or "Interface\\Icons\\INV_Misc_Book_09")
                gBtn.title:SetText(self:GetLocalizedGroupTitle(group))

                if group.skillKey and Prettier.Resources and Prettier.Resources.GetPlayerProfessionSkill then
                    local rank, maxRank = Prettier.Resources:GetPlayerProfessionSkill(group.skillKey)
                    if rank and maxRank then
                        gBtn.skillText:SetText(string.format("|cff00ff00Skill %d/%d|r", rank, maxRank))
                    else
                        gBtn.skillText:SetText("")
                    end
                else
                    gBtn.skillText:SetText("")
                end

                local parts = {}
                if countA > 0 then
                    parts[#parts + 1] = string.format("|TInterface\\TargetingFrame\\UI-PVP-ALLIANCE:14:14:0:0:64:64:0:38:0:38|t |cff88bbff%d|r", countA)
                end
                if countH > 0 then
                    parts[#parts + 1] = string.format("|TInterface\\TargetingFrame\\UI-PVP-HORDE:14:14:0:0:64:64:0:38:0:38|t |cffff7777%d|r", countH)
                end
                if countN > 0 then
                    parts[#parts + 1] = string.format("|TInterface\\Icons\\INV_Misc_Coin_01:12:12:0:0|t %s%d|r", Prettier:GetAccentHex(), countN)
                end
                gBtn.countsText:SetText(table.concat(parts, "   "))

                local isExpanded = isSearching or self.expandedGroups[group.key]
                gBtn.toggleSign:SetText(isExpanded and "—" or "+")

                gBtn:SetScript("OnClick", function()
                    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                    local nowExpanded = not self.expandedGroups[group.key]
                    self.expandedGroups[group.key] = nowExpanded
                    if nowExpanded and matching[1] then
                        self:SelectTrainer(matching[1], group)
                    end
                    self:RefreshList(false)
                end)

                gBtn:Show()
                yOffset = yOffset - 31

                if isExpanded then
                    for rowIdx, t in ipairs(matching) do
                        local tBtn = self:GetOrCreateTrainerButton(trnIdx)
                        trnIdx = trnIdx + 1

                        tBtn:ClearAllPoints()
                        tBtn:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 0, yOffset)
                        tBtn.trainerData = t
                        tBtn.groupData = group
                        tBtn.specData = nil
                        tBtn.specGroupData = nil

                        if rowIdx % 2 == 0 then
                            tBtn.bg:SetColorTexture(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 0.72)
                        else
                            tBtn.bg:SetColorTexture(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.72)
                        end

                        if self.selectedTrainer == t then
                            tBtn.selBg:Show()
                        else
                            tBtn.selBg:Hide()
                        end

                        local locZone = self:GetLocalizedZoneName(t.zone)
                        local locSub = self:GetLocalizedSubZone(t.subZone)
                        local locDisplay = (locSub ~= "") and string.format("%s - %s", locZone, locSub) or locZone
                        tBtn.nameText:SetText(string.format("|cffffffff%s|r  |cff888894(%s)|r", self:GetLocalizedTrainerName(t), locDisplay))

                        local r, g, b = self:GetRankColor(t.rank)
                        tBtn.rankText:SetText(self:GetShortRankLabel(t.rank))
                        tBtn.rankText:SetTextColor(r, g, b, 1.0)

                        if t.faction == "Alliance" then
                            tBtn.facIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-ALLIANCE")
                            tBtn.facIcon:SetTexCoord(0, 0.6, 0, 0.6)
                        elseif t.faction == "Horde" then
                            tBtn.facIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-HORDE")
                            tBtn.facIcon:SetTexCoord(0, 0.6, 0, 0.6)
                        else
                            tBtn.facIcon:SetTexture("Interface\\Icons\\INV_Misc_Coin_01")
                            tBtn.facIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                        end

                        tBtn:Show()
                        yOffset = yOffset - 23
                    end
                    yOffset = yOffset - 4
                end
            end
        end
    end

    if self.countLabel then
        self.countLabel:SetText(string.format(TL.TRAINER_COUNT_FMT or "%d Trainers", totalMatchingTrainers))
    end

    if self.emptyLabel then
        if totalMatchingTrainers == 0 then
            self.emptyLabel:SetText(TL.NO_RESULTS or "No matching trainers found.")
            self.emptyLabel:Show()
        else
            self.emptyLabel:Hide()
        end
    end

    local totalHeight = math.max(100, math.abs(yOffset) + 12)
    self.scrollChild:SetHeight(totalHeight)

    local visibleH = self.scrollFrame and self.scrollFrame:GetHeight()
    if not visibleH or visibleH <= 10 then visibleH = 365 end
    local needsScroll = Utils.UpdateScrollBar(self.scrollFrame, totalHeight, visibleH)
    local availW = (self.scrollFrame and self.scrollFrame:GetWidth()) or 0
    if availW <= 100 then availW = 504 end
    availW = math.floor(availW)
    local finalWidth = needsScroll and (availW - 12) or availW
    self.scrollChild:SetWidth(finalWidth)
    for i = 1, grpIdx - 1 do
        if self.groupButtons[i] then
            self.groupButtons[i]:SetWidth(finalWidth)
        end
    end
    for i = 1, trnIdx - 1 do
        if self.trainerButtons[i] then
            self.trainerButtons[i]:SetWidth(finalWidth)
        end
    end

    if (autoSelectFirst or not self.selectedTrainer) and firstVisibleTrainer then
        self:SelectTrainer(firstVisibleTrainer, firstVisibleGroup)
    elseif totalMatchingTrainers == 0 then
        self:SelectTrainer(nil, nil)
    end
end

-- =========================================================================
-- 7. Frame Creation & Layout (Create / SkinTrainers)
-- =========================================================================
local function SetUnderlyingRightPanelsHidden(isHidden)
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility(isHidden)
        return
    end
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

local function LayoutCenteredIconButton(btn, iconTex, textStr, iconSize, texCoordTbl)
    if not btn.contentHolder then
        btn.contentHolder = CreateFrame("Frame", nil, btn)
        btn.contentHolder:SetHeight(iconSize)
    end
    if not btn.icon then
        btn.icon = btn.contentHolder:CreateTexture(nil, "ARTWORK")
    end
    if not btn.label then
        btn.label = btn.contentHolder:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        btn.label:SetJustifyH("LEFT")
        btn.label:SetWordWrap(false)
        btn.label:SetShadowColor(0, 0, 0, 0.95)
        btn.label:SetShadowOffset(1, -1)
    end

    btn.icon:SetSize(iconSize, iconSize)
    btn.icon:ClearAllPoints()
    btn.icon:SetPoint("LEFT", btn.contentHolder, "LEFT", 0, 0)
    btn.icon:SetTexture(iconTex)
    if texCoordTbl then
        btn.icon:SetTexCoord(unpack(texCoordTbl))
    else
        btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    btn.iconBorder = Utils.ApplyIconBorder(btn.icon, btn.iconBorder, iconSize)

    btn.label:ClearAllPoints()
    btn.label:SetPoint("LEFT", btn.icon, "RIGHT", 6, 0)
    btn.label:SetText(textStr)

    local textW = btn.label:GetStringWidth() or 40
    local maxTextW = math.max(24, (btn:GetWidth() or 100) - iconSize - 14)
    if textW > maxTextW then
        btn.label:SetWidth(maxTextW)
        textW = maxTextW
    end
    btn.contentHolder:SetWidth(iconSize + 6 + textW)
    btn.contentHolder:ClearAllPoints()
    btn.contentHolder:SetPoint("CENTER", btn, "CENTER", 0, 0)
end

function Trainers:Create()
    if self.leftMainPanel and self.rightDetailPanel then
        return self.leftMainPanel
    end

    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    -- ---------------------------------------------------------------------
    -- A. Left Main Panel (Inside contentFrame: 4 Category Tabs, Faction Filter, Search & Accordion)
    -- ---------------------------------------------------------------------
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_TrainersBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    leftPanel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    leftPanel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    leftPanel:SetFrameLevel(contentFrame:GetFrameLevel() + 22)
    leftPanel:EnableMouse(true)
    leftPanel:Hide()
    Utils.SetBackdrop(leftPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.leftMainPanel = leftPanel

    local topBox = CreateFrame("Frame", nil, leftPanel)
    topBox:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 10, -8)
    topBox:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -10, -8)
    topBox:SetHeight(82)
    self.topBox = topBox

    -- Row 1: Category Tab Buttons (Centered Icon + Text!)
    self.tabButtons = {}
    local cats = TrainerData.Categories or {}
    local numCats = #cats
    local tabGap = (numCats >= 5) and 4 or 6
    local totalTabW = 516
    local tabW = math.floor((totalTabW - (numCats - 1) * tabGap) / numCats)

    for i, cat in ipairs(cats) do
        local btn = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(tabW, 22)
        btn:SetPoint("TOPLEFT", topBox, "TOPLEFT", (i - 1) * (tabW + tabGap), 0)
        Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        LayoutCenteredIconButton(btn, cat.icon, TL[cat.labelKey] or cat.labelKey, 13, nil)
        StyleTabButtonState(btn, false)

        btn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            Trainers:SelectCategory(cat.key, false)
        end)
        btn:SetScript("OnEnter", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                if selfBtn.label then
                    selfBtn.label:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
                end
            end
            if cat.key == "specializations" and Prettier.SpecializationData then
                GameTooltip:SetOwner(selfBtn, "ANCHOR_TOP")
                GameTooltip:SetText(Prettier.SpecializationData:GetLabel("TAB_FULL"), 1.0, 0.82, 0.0)
                GameTooltip:AddLine(Prettier.SpecializationData:GetLabel("TAB_DESC"), 0.88, 0.88, 0.92, true)
                GameTooltip:Show()
            end
        end)
        btn:SetScript("OnLeave", function(selfBtn)
            if not selfBtn.isActive then
                StyleTabButtonState(selfBtn, false)
            end
            if cat.key == "specializations" then
                GameTooltip:Hide()
            end
        end)

        self.tabButtons[cat.key] = btn
    end

    -- Row 2: Faction Filter Buttons (Left) + Trainer Count (Right)
    local facTitle = topBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    facTitle:SetPoint("TOPLEFT", topBox, "TOPLEFT", 2, -35)
    facTitle:SetText(TL.FACTION_LABEL or "Faction:")
    facTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    self.facTitle = facTitle

    self.factionButtons = {}
    local facDefs = {
        { key = "ALL",      label = TL.FACTION_ALL or "All",           icon = FACTION_ICONS.ALL,      coords = { 0.08, 0.92, 0.08, 0.92 } },
        { key = "Alliance", label = TL.FACTION_ALLIANCE or "Alliance", icon = FACTION_ICONS.Alliance, coords = { 0, 0.6, 0, 0.6 } },
        { key = "Horde",    label = TL.FACTION_HORDE or "Horde",       icon = FACTION_ICONS.Horde,    coords = { 0, 0.6, 0, 0.6 } },
    }
    local facBtnW = 86
    for i, fDef in ipairs(facDefs) do
        local fBtn = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        fBtn:SetSize(facBtnW, 20)
        fBtn:SetPoint("LEFT", facTitle, "RIGHT", 10 + (i - 1) * (facBtnW + 6), 0)
        Utils.SetBackdrop(fBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        LayoutCenteredIconButton(fBtn, fDef.icon, fDef.label, 13, fDef.coords)
        StyleTabButtonState(fBtn, false)

        fBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            Trainers:SelectFaction(fDef.key)
        end)
        fBtn:SetScript("OnEnter", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                if selfBtn.label then
                    selfBtn.label:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
                end
            end
        end)
        fBtn:SetScript("OnLeave", function(selfBtn)
            if not selfBtn.isActive then
                StyleTabButtonState(selfBtn, false)
            end
        end)

        self.factionButtons[fDef.key] = fBtn
    end

    local countLabel = topBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    countLabel:SetPoint("TOPRIGHT", topBox, "TOPRIGHT", -4, -35)
    countLabel:SetTextColor(0.75, 0.75, 0.82, 1.0)
    self.countLabel = countLabel

    -- Row 3: Search Box
    local searchFrame = CreateFrame("Frame", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchFrame:SetPoint("BOTTOMLEFT", topBox, "BOTTOMLEFT", 0, 0)
    searchFrame:SetPoint("BOTTOMRIGHT", topBox, "BOTTOMRIGHT", 0, 0)
    searchFrame:SetHeight(22)
    Utils.SetBackdrop(searchFrame, Media.Backdrops.Small, Colors.SurfaceDark, Colors.Border)
    self.searchFrame = searchFrame

    local searchIcon = searchFrame:CreateTexture(nil, "OVERLAY")
    searchIcon:SetSize(13, 13)
    searchIcon:SetPoint("LEFT", searchFrame, "LEFT", 7, 0)
    searchIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    searchIcon:SetVertexColor(0.7, 0.7, 0.7)

    local searchBox = CreateFrame("EditBox", nil, searchFrame)
    searchBox:SetPoint("TOPLEFT", searchFrame, "TOPLEFT", 24, 0)
    searchBox:SetPoint("BOTTOMRIGHT", searchFrame, "BOTTOMRIGHT", -22, 0)
    searchBox:SetFontObject("ChatFontNormal")
    searchBox:SetAutoFocus(false)

    local placeholder = searchBox:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    placeholder:SetPoint("LEFT", searchBox, "LEFT", 2, 0)
    placeholder:SetText(TL.SEARCH_PLACEHOLDER or "Search trainer, city, profession or weapon...")
    self.searchPlaceholder = placeholder

    local clearBtn = CreateFrame("Button", nil, searchFrame)
    clearBtn:SetSize(14, 14)
    clearBtn:SetPoint("RIGHT", searchFrame, "RIGHT", -5, 0)
    clearBtn:SetNormalTexture("Interface\\FriendsFrame\\ClearBroadcastIcon")
    clearBtn:Hide()
    clearBtn:SetScript("OnClick", function()
        searchBox:SetText("")
        searchBox:ClearFocus()
    end)

    searchBox:SetScript("OnTextChanged", function(selfBox)
        local txt = selfBox:GetText() or ""
        if txt == "" then
            placeholder:Show()
            clearBtn:Hide()
        else
            placeholder:Hide()
            clearBtn:Show()
        end
        Trainers.searchText = txt
        Trainers:RefreshList(true)
    end)
    searchBox:SetScript("OnEscapePressed", function(selfBox) selfBox:ClearFocus() end)
    searchBox:SetScript("OnEnterPressed", function(selfBox) selfBox:ClearFocus() end)
    self.searchBox = searchBox

    -- ScrollFrame for Accordion Trainer List
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_TrainersScrollFrame", leftPanel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", topBox, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -12, 8)
    self.scrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_TrainersScrollFrameScrollBar"]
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
    scrollChild:SetSize(516, 400)
    scrollFrame:SetScrollChild(scrollChild)
    self.scrollChild = scrollChild

    local emptyLabel = scrollFrame:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    emptyLabel:SetPoint("CENTER", scrollFrame, "CENTER", 0, 10)
    emptyLabel:Hide()
    self.emptyLabel = emptyLabel

    -- ---------------------------------------------------------------------
    -- B. Right Detail & Quick-Action Panel (Covers Right Sidebar when Trainers is active)
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_TrainersDetailPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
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
    Utils.SetBackdrop(headerCard, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
    rightPanel.headerCard = headerCard

    local icon = headerCard:CreateTexture(nil, "ARTWORK")
    icon:SetSize(32, 32)
    icon:SetPoint("LEFT", headerCard, "LEFT", 9, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    rightPanel.icon = icon
    rightPanel.iconBorder = Utils.ApplyIconBorder(icon, nil, 32)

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
    loreDivider:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.55)
    rightPanel.loreDivider = loreDivider

    local loreHeaderRow = CreateFrame("Frame", nil, rightPanel)
    loreHeaderRow:SetHeight(24)
    loreHeaderRow:SetPoint("TOPLEFT", loreDivider, "BOTTOMLEFT", 0, -4)
    loreHeaderRow:SetPoint("TOPRIGHT", loreDivider, "BOTTOMRIGHT", 0, -4)
    rightPanel.loreHeaderRow = loreHeaderRow

    local loreHeaderTitle = loreHeaderRow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    loreHeaderTitle:SetPoint("LEFT", loreHeaderRow, "LEFT", 0, 0)
    loreHeaderTitle:SetJustifyH("LEFT")
    loreHeaderTitle:SetText(Prettier:GetAccentHex() .. (TL.DETAIL_LORE_HEADER or "Zone Lore") .. "|r")
    rightPanel.loreHeaderTitle = loreHeaderTitle

    local loreScrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_TrainersLoreScroll", rightPanel, "UIPanelScrollFrameTemplate")
    loreScrollFrame:SetPoint("TOPLEFT", loreHeaderRow, "BOTTOMLEFT", 0, -4)
    loreScrollFrame:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 42)
    rightPanel.loreScrollFrame = loreScrollFrame

    local loreSb = loreScrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_TrainersLoreScrollScrollBar"]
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
    loreScrollChild:SetSize(282, 200)
    loreScrollFrame:SetScrollChild(loreScrollChild)
    rightPanel.loreScrollChild = loreScrollChild

    local loreText = loreScrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    loreText:SetPoint("TOPLEFT", loreScrollChild, "TOPLEFT", 0, -2)
    loreText:SetWidth(280)
    loreText:SetJustifyH("LEFT")
    loreText:SetJustifyV("TOP")
    if loreText.SetSpacing then loreText:SetSpacing(3) end
    rightPanel.loreText = loreText

    -- Bottom Action Buttons (Show on World Map + Open in Zone Guide)
    local mapBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapBtn:SetSize(148, 26)
    mapBtn:SetPoint("BOTTOMLEFT", rightPanel, "BOTTOMLEFT", 8, 8)
    Utils.SetBackdrop(mapBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.10, 0.95 }, { 0.25, 0.80, 0.30, 0.85 })
    LayoutCenteredIconButton(mapBtn, "Interface\\Icons\\INV_Misc_Map_01", TL.BTN_SHOW_ON_MAP or "Show on Map", 14, nil)
    mapBtn.label:SetTextColor(0.35, 1.0, 0.40, 1.0)
    mapBtn:SetScript("OnClick", function()
        if Trainers.selectedTrainer then
            Trainers:ShowTrainerOnMap(Trainers.selectedTrainer, Trainers.selectedGroup)
        end
    end)
    rightPanel.mapBtn = mapBtn

    local zoneGuideBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    zoneGuideBtn:SetSize(148, 26)
    zoneGuideBtn:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 8)
    Utils.SetBackdrop(zoneGuideBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
    LayoutCenteredIconButton(zoneGuideBtn, "Interface\\Icons\\INV_Misc_Map02", TL.BTN_OPEN_ZONE_GUIDE or "Zone Guide", 14, nil)
    zoneGuideBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    zoneGuideBtn:SetScript("OnClick", function()
        local cur = Trainers.selectedTrainer
        if cur and cur.zone and Prettier.LevelZones and Prettier.LevelZones.Show then
            if Prettier.PushNavHistory then
                Prettier:PushNavHistory({
                    module = "Trainers",
                    label = TL.MODULE_TITLE or "Lehrer & Dienste",
                    subLabel = cur.name,
                    category = Trainers.activeCategory,
                    faction = Trainers.activeFaction,
                    searchText = Trainers.searchText,
                    selectedTrainer = Trainers.selectedTrainer,
                    selectedGroup = Trainers.selectedGroup,
                })
            end
            Trainers:Hide()
            local lookupZone = cur.zone
            local meta = Prettier.Resources and Prettier.Resources:GetZoneMetadata(lookupZone)
            if not meta and CAPITAL_PARENT_ZONE[lookupZone] and Prettier.Resources then
                meta = Prettier.Resources:GetZoneMetadata(CAPITAL_PARENT_ZONE[lookupZone])
            end
            if meta then
                Prettier.LevelZones.selectedEntry = meta
            end
            Prettier.LevelZones:Show("zones")
            if not meta and Prettier.LevelZones.leftMainPanel and Prettier.LevelZones.leftMainPanel.searchBox then
                local locZ = Trainers:GetLocalizedZoneName(cur.zone)
                Prettier.LevelZones.leftMainPanel.searchBox:SetText(locZ or cur.zone)
            end
        end
    end)
    rightPanel.zoneGuideBtn = zoneGuideBtn

    leftPanel.Refresh = function() Trainers:RefreshList(false) end
    leftPanel.Clear = function() end
    return leftPanel
end

function Trainers:RefreshLocale()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    local cats = TrainerData.Categories or {}
    if self.tabButtons then
        for _, cat in ipairs(cats) do
            local btn = self.tabButtons[cat.key]
            if btn then
                LayoutCenteredIconButton(btn, cat.icon, TL[cat.labelKey] or cat.labelKey, 13, nil)
                StyleTabButtonState(btn, cat.key == self.activeCategory)
            end
        end
    end
    if self.facTitle then
        self.facTitle:SetText(TL.FACTION_LABEL or "Faction:")
    end
    if self.factionButtons then
        local facDefs = {
            { key = "ALL",      label = TL.FACTION_ALL or "All",           icon = FACTION_ICONS.ALL,      coords = { 0.08, 0.92, 0.08, 0.92 } },
            { key = "Alliance", label = TL.FACTION_ALLIANCE or "Alliance", icon = FACTION_ICONS.Alliance, coords = { 0, 0.6, 0, 0.6 } },
            { key = "Horde",    label = TL.FACTION_HORDE or "Horde",       icon = FACTION_ICONS.Horde,    coords = { 0, 0.6, 0, 0.6 } },
        }
        for _, fDef in ipairs(facDefs) do
            local fBtn = self.factionButtons[fDef.key]
            if fBtn then
                LayoutCenteredIconButton(fBtn, fDef.icon, fDef.label, 13, fDef.coords)
                StyleTabButtonState(fBtn, fDef.key == self.activeFaction)
            end
        end
    end
    if self.searchPlaceholder then
        self.searchPlaceholder:SetText(TL.SEARCH_PLACEHOLDER or "Search trainer, city, profession or weapon...")
    end
    if self.scrollFrame and self.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.scrollFrame.ScrollBar)
    end
    if self.rightDetailPanel then
        local rp = self.rightDetailPanel
        if rp.loreScrollFrame and rp.loreScrollFrame.ScrollBar then
            Utils.SkinScrollBar(rp.loreScrollFrame.ScrollBar)
        end
        if rp.loreHeaderTitle then
            rp.loreHeaderTitle:SetText(Prettier:GetAccentHex() .. (TL.DETAIL_LORE_HEADER or "Zone Lore") .. "|r")
        end
        if rp.mapBtn then
            LayoutCenteredIconButton(rp.mapBtn, "Interface\\Icons\\INV_Misc_Map_01", TL.BTN_SHOW_ON_MAP or "Show on Map", 14, nil)
            rp.mapBtn.label:SetTextColor(0.35, 1.0, 0.40, 1.0)
        end
        if rp.zoneGuideBtn then
            LayoutCenteredIconButton(rp.zoneGuideBtn, "Interface\\Icons\\INV_Misc_Map02", TL.BTN_OPEN_ZONE_GUIDE or "Zone Guide", 14, nil)
            rp.zoneGuideBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end
    if self:IsShown() then
        local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
        if contentFrame and contentFrame.title then
            contentFrame.title:SetText(self:GetHeaderTitle())
        end
        self:RefreshList(false)
        if self.activeCategory == "specializations" and self.selectedSpec then
            self:SelectSpecialization(self.selectedSpec, self.selectedSpecGroup)
        elseif self.selectedTrainer and self.selectedGroup then
            self:SelectTrainer(self.selectedTrainer, self.selectedGroup)
        end
    end
    if Prettier.CraftingSpecs and Prettier.CraftingSpecs.RefreshLocale then
        Prettier.CraftingSpecs:RefreshLocale()
    end
end

function Trainers:GetHeaderTitle()
    return (TL.MODULE_TITLE or "Trainers & Services") .. "  |cff888888—  " .. (TL.MODULE_SUBTITLE or "") .. "|r"
end

function Trainers:RefreshTheme()
    if self.facTitle then
        self.facTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if self.tabButtons then
        for key, btn in pairs(self.tabButtons) do
            StyleTabButtonState(btn, key == self.activeCategory)
        end
    end
    if self.factionButtons then
        for key, btn in pairs(self.factionButtons) do
            StyleTabButtonState(btn, key == self.activeFaction)
        end
    end
    if self.groupButtons then
        for _, gBtn in ipairs(self.groupButtons) do
            if gBtn.leftAccent then
                gBtn.leftAccent:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
            end
            if gBtn.icon then
                gBtn.iconBorder = Utils.ApplyIconBorder(gBtn.icon, gBtn.iconBorder, 20)
            end
            if gBtn.title then
                gBtn.title:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
            end
            if gBtn.toggleSign then
                gBtn.toggleSign:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
        end
    end
    if self.trainerButtons then
        for _, tBtn in ipairs(self.trainerButtons) do
            if tBtn.selBg then
                tBtn.selBg:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.22)
            end
            if tBtn.hl then
                tBtn.hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.14)
            end
        end
    end
    if self.scrollFrame and self.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.scrollFrame.ScrollBar)
    end
    if self.rightDetailPanel then
        local rp = self.rightDetailPanel
        if rp.loreScrollFrame and rp.loreScrollFrame.ScrollBar then
            Utils.SkinScrollBar(rp.loreScrollFrame.ScrollBar)
        end
        if rp.icon then
            rp.iconBorder = Utils.ApplyIconBorder(rp.icon, rp.iconBorder, 32)
        end
        if rp.title then
            rp.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
        if rp.loreDivider then
            rp.loreDivider:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.55)
        end
        if rp.zoneGuideBtn and rp.zoneGuideBtn.label then
            Utils.SetBackgroundColor(rp.zoneGuideBtn, Colors.ElementActive)
            Utils.SetBorderColor(rp.zoneGuideBtn, Colors.AccentGold)
            rp.zoneGuideBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end
    if self:IsShown() then
        self:RefreshList(false)
        if self.activeCategory == "specializations" and self.selectedSpec then
            self:SelectSpecialization(self.selectedSpec, self.selectedSpecGroup)
        elseif self.selectedTrainer and self.selectedGroup then
            self:SelectTrainer(self.selectedTrainer, self.selectedGroup)
        end
    end
end

function Prettier:SkinTrainers()
    if Prettier.Trainers then
        Prettier.Trainers:Create()
        Prettier.Trainers:RefreshTheme()
    end
end

-- =========================================================================
-- 8. Show / Hide / IsShown Public API
-- =========================================================================
function Trainers:Show(optionalCategory)
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
        Prettier.LevelZones:Hide()
    end
    if Prettier.Resources and Prettier.Resources:IsShown() then
        Prettier.Resources:Hide()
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

    self:SelectFaction(self.activeFaction or "ALL")
    self:SelectCategory(optionalCategory or self.activeCategory or "gathering", true)
    if Prettier.SyncTrainersSubDropDown then
        Prettier:SyncTrainersSubDropDown(self.activeCategory)
    end
end

function Trainers:IsShown()
    return (self.leftMainPanel and self.leftMainPanel:IsShown()) or false
end

function Trainers:Hide()
    if not self:IsShown() then return end
    if self.leftMainPanel then
        self.leftMainPanel:Hide()
    end
    if self.rightDetailPanel then
        self.rightDetailPanel:Hide()
    end
    SetUnderlyingRightPanelsHidden(false)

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

-- =========================================================================
-- 9. In-Profession Specializations Panel (Directly inside Crafting Module)
-- =========================================================================
local CraftingSpecs = {}
Prettier.CraftingSpecs = CraftingSpecs

local CRAFTING_PROF_TO_SPECGROUP = {
    Leatherworking = "lw_specs",
    Blacksmithing  = "bs_specs",
    Engineering    = "eng_specs",
    Tailoring      = "other_specs",
    Alchemy        = "other_specs",
    Enchanting     = "other_specs",
}

CraftingSpecs.injectedEntries = {}
CraftingSpecs.specButtons = {}
CraftingSpecs.activeGroupKey = nil
CraftingSpecs.activeSpecId = nil

function CraftingSpecs:InjectIntoCraftingModule()
    local SpecData = Prettier.SpecializationData
    if not SpecData or not AtlasLoot or not AtlasLoot.ItemDB then return end
    local craftingData = AtlasLoot.ItemDB:Get("AtlasLootJournal_Crafting")
    if not craftingData then return end

    local label = "|cff40d9ff" .. SpecData:GetLabel("TAB_FULL") .. "|r"
    local desc = SpecData:GetLabel("TAB_DESC")

    for profKey, groupKey in pairs(CRAFTING_PROF_TO_SPECGROUP) do
        local profData = craftingData[profKey]
        if profData and profData.items then
            local entry = self.injectedEntries[profKey]
            if not entry then
                entry = {
                    name = label,
                    info = desc,
                    ExtraList = true,
                    __specGroupKey = groupKey,
                    [1] = {},
                }
                profData.items[#profData.items + 1] = entry
                self.injectedEntries[profKey] = entry
            else
                entry.name = label
                entry.info = desc
            end
        end
    end
end

function CraftingSpecs:Create()
    if self.panel then return self.panel end
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local contentFrame = AtlasLoot.GUI.frame.contentFrame

    local panel = CreateFrame("Frame", "AtlasLootJournal_Prettier_CraftingSpecsPanel", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    panel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    panel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    panel:SetFrameLevel(contentFrame:GetFrameLevel() + 18)
    panel:EnableMouse(true)
    panel:Hide()
    Utils.SetBackdrop(panel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.panel = panel

    -- Top spec selector bar (supports 1 to 5 specializations cleanly)
    local selectorBar = CreateFrame("Frame", nil, panel)
    selectorBar:SetPoint("TOPLEFT", panel, "TOPLEFT", 10, -8)
    selectorBar:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -10, -8)
    selectorBar:SetHeight(26)
    panel.selectorBar = selectorBar

    -- Header card (Icon + Title + Subtitle + Recommended)
    local headerCard = CreateFrame("Frame", nil, panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerCard:SetPoint("TOPLEFT", selectorBar, "BOTTOMLEFT", 0, -8)
    headerCard:SetPoint("TOPRIGHT", selectorBar, "BOTTOMRIGHT", 0, -8)
    headerCard:SetHeight(64)
    Utils.SetBackdrop(headerCard, Media.Backdrops.Small, Colors.Element, Colors.Border)
    panel.headerCard = headerCard

    local icon = headerCard:CreateTexture(nil, "ARTWORK")
    icon:SetSize(40, 40)
    icon:SetPoint("LEFT", headerCard, "LEFT", 10, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    panel.icon = icon
    panel.iconBorder = Utils.ApplyIconBorder(icon, nil, 40)

    local title = headerCard:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", icon, "TOPRIGHT", 12, 2)
    title:SetPoint("TOPRIGHT", headerCard, "TOPRIGHT", -10, 2)
    title:SetJustifyH("LEFT")
    title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    panel.title = title

    local subTitle = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subTitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -3)
    subTitle:SetPoint("TOPRIGHT", headerCard, "TOPRIGHT", -10, 0)
    subTitle:SetJustifyH("LEFT")
    panel.subTitle = subTitle

    local recText = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    recText:SetPoint("TOPLEFT", subTitle, "BOTTOMLEFT", 0, -3)
    recText:SetPoint("TOPRIGHT", headerCard, "TOPRIGHT", -10, 0)
    recText:SetJustifyH("LEFT")
    recText:SetWordWrap(false)
    panel.recText = recText

    -- Scrollable Body (Overview, Pros, Cons, Recipes, Unlock & Trainers)
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_CraftingSpecsScroll", panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", headerCard, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -22, 42)
    panel.scrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G[scrollFrame:GetName() .. "ScrollBar"]
    if sb then
        scrollFrame.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", 16, 0)
        sb:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", 16, 0)
        sb:SetWidth(7)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(492, 260)
    scrollFrame:SetScrollChild(scrollChild)
    panel.scrollChild = scrollChild

    local bodyText = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bodyText:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 2, -2)
    bodyText:SetWidth(486)
    bodyText:SetJustifyH("LEFT")
    bodyText:SetJustifyV("TOP")
    if bodyText.SetSpacing then bodyText:SetSpacing(3) end
    panel.bodyText = bodyText

    -- Footer Buttons: Show Trainer on Map + Open All Specializations
    local mapBtn = CreateFrame("Button", nil, panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapBtn:SetSize(210, 26)
    mapBtn:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 10, 8)
    Utils.SetBackdrop(mapBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.10, 0.95 }, { 0.25, 0.80, 0.30, 0.85 })
    LayoutCenteredIconButton(mapBtn, "Interface\\Icons\\INV_Misc_Map_01", TL.BTN_SHOW_ON_MAP or "Show on Map", 14, nil)
    mapBtn.label:SetTextColor(0.35, 1.0, 0.40, 1.0)
    mapBtn:SetScript("OnClick", function()
        if CraftingSpecs.primaryTrainer then
            Trainers:ShowTrainerOnMap(CraftingSpecs.primaryTrainer, CraftingSpecs.primaryGroup)
        end
    end)
    panel.mapBtn = mapBtn

    local allSpecsBtn = CreateFrame("Button", nil, panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    allSpecsBtn:SetSize(230, 26)
    allSpecsBtn:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -10, 8)
    Utils.SetBackdrop(allSpecsBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
    LayoutCenteredIconButton(allSpecsBtn, "Interface\\Icons\\INV_Misc_ArmorKit_17", (Prettier.SpecializationData and Prettier.SpecializationData:GetLabel("TAB_FULL")) or "Specializations", 14, nil)
    allSpecsBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    allSpecsBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
        CraftingSpecs:Hide()
        if Prettier.Trainers and Prettier.Trainers.Show then
            Prettier.Trainers:Show("specializations")
        end
    end)
    panel.allSpecsBtn = allSpecsBtn

    return panel
end

function CraftingSpecs:GetOrCreateSpecButton(idx)
    if self.specButtons[idx] then
        return self.specButtons[idx]
    end
    local btn = CreateFrame("Button", nil, self.panel.selectorBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    btn:SetScript("OnClick", function(selfBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
        if selfBtn.specId then
            CraftingSpecs:SelectSpec(selfBtn.specId)
        end
    end)
    btn:SetScript("OnEnter", function(selfBtn)
        if not selfBtn.isActive then
            Utils.SetBorderColor(selfBtn, Colors.BorderLight)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
            if selfBtn.label then
                selfBtn.label:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
            end
        end
    end)
    btn:SetScript("OnLeave", function(selfBtn)
        if not selfBtn.isActive then
            StyleTabButtonState(selfBtn, false)
        end
    end)
    self.specButtons[idx] = btn
    return btn
end

function CraftingSpecs:SelectSpec(specId)
    local SpecData = Prettier.SpecializationData
    if not SpecData or not self.panel then return end
    local spec = SpecData:GetSpecById(specId)
    local content = spec and SpecData:GetSpecContent(spec.id)
    if not spec or not content then return end

    self.activeSpecId = specId
    local sGroup = nil
    for _, sg in ipairs(SpecData.Groups or {}) do
        if sg.key == self.activeGroupKey then
            sGroup = sg
            break
        end
    end

    for _, btn in ipairs(self.specButtons) do
        if btn:IsShown() then
            StyleTabButtonState(btn, btn.specId == specId)
        end
    end

    local panel = self.panel
    local profLabel = sGroup and SpecData:GetLabel(sGroup.titleKey) or ""
    local reqStr = (spec.skillReq and spec.skillReq > 0)
        and string.format(SpecData:GetLabel("REQ_FMT"), spec.skillReq, spec.levelReq or 0)
        or SpecData:GetLabel("REQ_NONE")

    panel.icon:SetTexture(spec.icon or "Interface\\Icons\\INV_Misc_ArmorKit_17")
    panel.title:SetText(content.name or spec.id)
    panel.subTitle:SetText(string.format("%s  •  %s%s|r", profLabel, spec.badgeColor or "|cff40d9ff", reqStr))

    local accentHex = Prettier:GetAccentHex()
    panel.recText:SetText(string.format("%s%s|r  |cffe2e2e8%s|r", accentHex, SpecData:GetLabel("HDR_RECOMMENDED"), content.recommended or ""))

    local bodyLines = {}
    if content.overview and content.overview ~= "" then
        bodyLines[#bodyLines + 1] = accentHex .. SpecData:GetLabel("HDR_OVERVIEW") .. "|r"
        bodyLines[#bodyLines + 1] = "|cffe8e8f0" .. content.overview .. "|r"
        bodyLines[#bodyLines + 1] = " "
    end

    if content.pros and #content.pros > 0 then
        bodyLines[#bodyLines + 1] = "|cff40ff60" .. SpecData:GetLabel("HDR_PROS") .. "|r"
        for _, p in ipairs(content.pros) do
            bodyLines[#bodyLines + 1] = "  |cff40ff60+|r |cffe2e2e8" .. p .. "|r"
        end
        bodyLines[#bodyLines + 1] = " "
    end

    if content.cons and #content.cons > 0 then
        bodyLines[#bodyLines + 1] = "|cffff6060" .. SpecData:GetLabel("HDR_CONS") .. "|r"
        for _, c in ipairs(content.cons) do
            bodyLines[#bodyLines + 1] = "  |cffff6060-|r |cffe2e2e8" .. c .. "|r"
        end
        bodyLines[#bodyLines + 1] = " "
    end

    if content.recipes and content.recipes ~= "" then
        bodyLines[#bodyLines + 1] = accentHex .. SpecData:GetLabel("HDR_KEY_RECIPES") .. "|r"
        bodyLines[#bodyLines + 1] = "|cff88d8ff" .. content.recipes .. "|r"
        bodyLines[#bodyLines + 1] = " "
    end

    if content.unlock and content.unlock ~= "" then
        bodyLines[#bodyLines + 1] = accentHex .. SpecData:GetLabel("HDR_UNLOCK") .. "|r"
        bodyLines[#bodyLines + 1] = "|cffe2e2e8" .. content.unlock .. "|r"
    end

    if spec.trainers and #spec.trainers > 0 then
        bodyLines[#bodyLines + 1] = " "
        for _, t in ipairs(spec.trainers) do
            local locZ = Trainers:GetLocalizedZoneName(t.zone)
            local locS = Trainers:GetLocalizedSubZone(t.subZone)
            local fDot = accentHex .. "•|r"
            local fTag = TL.FACTION_NEUTRAL or "Neutral"
            if t.faction == "Alliance" then
                fDot = "|cff4a9eff•|r"
                fTag = "|cff4a9eff" .. (TL.FACTION_ALLIANCE or "Alliance") .. "|r"
            elseif t.faction == "Horde" then
                fDot = "|cffff4040•|r"
                fTag = "|cffff4040" .. (TL.FACTION_HORDE or "Horde") .. "|r"
            else
                fTag = accentHex .. fTag .. "|r"
            end
            local locStr = (locS ~= "") and (locZ .. " - " .. locS) or locZ
            bodyLines[#bodyLines + 1] = string.format(
                "  %s [%s] |cffffffff%s|r — |cff00ccff%s|r |cff00ff00(%.1f, %.1f)|r",
                fDot, fTag, Trainers:GetLocalizedTrainerName(t), locStr, t.x or 0, t.y or 0
            )
        end
    end

    panel.bodyText:SetText(table.concat(bodyLines, "\n"))
    local textHeight = panel.bodyText:GetStringHeight() or 180
    local cardsH = 0
    if Trainers.RenderSpecRecipeCards then
        cardsH = Trainers:RenderSpecRecipeCards(panel, panel.scrollChild, panel.bodyText, spec, 2, 486)
    end
    local childH = math.max(180, textHeight + cardsH + 24)
    panel.scrollChild:SetHeight(childH)
    if panel.scrollFrame then
        panel.scrollFrame:SetVerticalScroll(0)
        local visH = panel.scrollFrame:GetHeight()
        if not visH or visH <= 10 then visH = 260 end
        Utils.UpdateScrollBar(panel.scrollFrame, childH, visH)
    end

    local primary = SpecData:GetPrimaryTrainer(spec, nil)
    self.primaryTrainer = primary
    self.primaryGroup = sGroup and { titleKey = sGroup.titleKey, icon = sGroup.icon } or nil
    if primary then
        panel.mapBtn:Enable()
    else
        panel.mapBtn:Disable()
    end
end

function CraftingSpecs:Show(groupKey)
    local SpecData = Prettier.SpecializationData
    if not SpecData or not groupKey then return end
    local panel = self:Create()
    if not panel then return end

    local sGroup = nil
    for _, sg in ipairs(SpecData.Groups or {}) do
        if sg.key == groupKey then
            sGroup = sg
            break
        end
    end
    if not sGroup or not sGroup.specs or #sGroup.specs == 0 then
        self:Hide()
        return
    end

    self.activeGroupKey = groupKey

    for _, btn in ipairs(self.specButtons) do
        btn:Hide()
    end

    local specIds = sGroup.specs
    local count = #specIds
    local barW = 516
    local gap = 5
    local rows = (count > 3) and 2 or 1
    local perRow = (rows == 2) and math.ceil(count / 2) or count
    local btnH = 24
    panel.selectorBar:SetHeight(rows * btnH + (rows - 1) * 4)

    for i, sId in ipairs(specIds) do
        local spec = SpecData:GetSpecById(sId)
        local content = spec and SpecData:GetSpecContent(sId)
        if spec and content then
            local btn = self:GetOrCreateSpecButton(i)
            local rowIdx = (rows == 2 and i > perRow) and 1 or 0
            local colIdx = (rowIdx == 0) and (i - 1) or (i - perRow - 1)
            local colsInThisRow = (rowIdx == 0) and perRow or (count - perRow)
            local btnW = math.floor((barW - (colsInThisRow - 1) * gap) / colsInThisRow)

            btn:ClearAllPoints()
            btn:SetSize(btnW, btnH)
            btn:SetPoint("TOPLEFT", panel.selectorBar, "TOPLEFT", colIdx * (btnW + gap), -rowIdx * (btnH + 4))
            btn.specId = sId
            LayoutCenteredIconButton(btn, spec.icon, content.name or sId, 14, nil)
            btn:Show()
        end
    end

    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if contentFrame and contentFrame.title then
        contentFrame.title:SetText(SpecData:GetLabel(sGroup.titleKey) .. "  |cff888888—  " .. SpecData:GetLabel("TAB_FULL") .. "|r")
    end

    panel:Show()
    local targetSpec = specIds[1]
    if self.activeSpecId then
        for _, id in ipairs(specIds) do
            if id == self.activeSpecId then
                targetSpec = id
                break
            end
        end
    end
    self:SelectSpec(targetSpec)
end

function CraftingSpecs:Hide()
    if self.panel then
        if self.panel.scrollFrame and self.panel.scrollFrame.ScrollBar then
            self.panel.scrollFrame.ScrollBar:Hide()
        end
        self.panel:Hide()
    end
end

function CraftingSpecs:IsShown()
    return (self.panel and self.panel:IsShown()) or false
end

function CraftingSpecs:RefreshLocale()
    self:InjectIntoCraftingModule()
    if self.panel then
        if self.panel.mapBtn then
            LayoutCenteredIconButton(self.panel.mapBtn, "Interface\\Icons\\INV_Misc_Map_01", TL.BTN_SHOW_ON_MAP or "Show on Map", 14, nil)
            self.panel.mapBtn.label:SetTextColor(0.35, 1.0, 0.40, 1.0)
        end
        if self.panel.allSpecsBtn and Prettier.SpecializationData then
            LayoutCenteredIconButton(self.panel.allSpecsBtn, "Interface\\Icons\\INV_Misc_ArmorKit_17", Prettier.SpecializationData:GetLabel("TAB_FULL"), 14, nil)
            self.panel.allSpecsBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end
    if self:IsShown() and self.activeGroupKey then
        self:Show(self.activeGroupKey)
    end
end

function CraftingSpecs:RefreshTheme()
    if not self.panel then return end
    Utils.SetBackdrop(self.panel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    if self.panel.headerCard then
        Utils.SetBackdrop(self.panel.headerCard, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end
    if self.panel.title then
        self.panel.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if self.panel.scrollFrame and self.panel.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.panel.scrollFrame.ScrollBar)
    end
    if self.panel.allSpecsBtn and self.panel.allSpecsBtn.label then
        Utils.SetBackgroundColor(self.panel.allSpecsBtn, Colors.ElementActive)
        Utils.SetBorderColor(self.panel.allSpecsBtn, Colors.AccentGold)
        self.panel.allSpecsBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if self:IsShown() and self.activeSpecId then
        self:SelectSpec(self.activeSpecId)
    end
end

local function SyncCraftingSpecsPanel()
    local sel = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    local bossData = sel and AtlasLoot.ItemDB and AtlasLoot.ItemDB:GetBossTable(sel[1], sel[2], sel[3])
    if bossData and bossData.__specGroupKey then
        CraftingSpecs:Show(bossData.__specGroupKey)
    else
        CraftingSpecs:Hide()
    end
end

function CraftingSpecs:Init()
    self:InjectIntoCraftingModule()
    if not AtlasLoot or not AtlasLoot.GUI then return end

    if AtlasLoot.GUI.ItemFrame then
        if AtlasLoot.GUI.ItemFrame.Refresh and not self.__refreshHooked then
            self.__refreshHooked = true
            hooksecurefunc(AtlasLoot.GUI.ItemFrame, "Refresh", SyncCraftingSpecsPanel)
        end
        if AtlasLoot.GUI.ItemFrame.frame and AtlasLoot.GUI.ItemFrame.frame.Refresh and not self.__frameRefreshHooked then
            self.__frameRefreshHooked = true
            hooksecurefunc(AtlasLoot.GUI.ItemFrame.frame, "Refresh", SyncCraftingSpecsPanel)
        end
        if AtlasLoot.GUI.ItemFrame.UpdateFilter and not self.__filterHooked then
            self.__filterHooked = true
            hooksecurefunc(AtlasLoot.GUI.ItemFrame, "UpdateFilter", SyncCraftingSpecsPanel)
        end
    end
    if AtlasLoot.GUI.HideContentFrame and not self.__hideHooked then
        self.__hideHooked = true
        hooksecurefunc(AtlasLoot.GUI, "HideContentFrame", function()
            CraftingSpecs:Hide()
        end)
    end
end

-- Inject immediately on file load so Crafting profession lists already contain the Specialization entry
CraftingSpecs:InjectIntoCraftingModule()

-- =========================================================================
-- 10. Interactive Recipe & Item Cards with Native WoW Tooltips
-- =========================================================================
local function GetSafeQualityColor(quality)
    if C_Item and C_Item.GetItemQualityColor then
        local r, g, b, hex = C_Item.GetItemQualityColor(quality or 1)
        if r then return r, g, b, hex end
    end
    if _G.GetItemQualityColor then
        local r, g, b, hex = _G.GetItemQualityColor(quality or 1)
        if r then return r, g, b, hex end
    end
    return 1, 1, 1, "ffffffff"
end

local function PopulateRecipeCard(card, spellID)
    local Profession = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Profession
    card.spellID = spellID
    card.itemID = (Profession and Profession.GetCreatedItemID and Profession.GetCreatedItemID(spellID)) or nil

    local spellName, spellIcon
    if C_Spell and C_Spell.GetSpellInfo then
        local info = C_Spell.GetSpellInfo(spellID)
        if info then
            spellName, spellIcon = info.name, info.iconID
        elseif C_Spell.RequestLoadSpellData then
            C_Spell.RequestLoadSpellData(spellID)
        end
    end
    if not spellName and _G.GetSpellInfo then
        spellName, _, spellIcon = _G.GetSpellInfo(spellID)
    end

    local itemName, itemLink, itemQuality, itemIcon
    if card.itemID then
        if C_Item and C_Item.GetItemInfo then
            itemName, itemLink, itemQuality, _, _, _, _, _, _, itemIcon = C_Item.GetItemInfo(card.itemID)
        elseif _G.GetItemInfo then
            itemName, itemLink, itemQuality, _, _, _, _, _, _, itemIcon = _G.GetItemInfo(card.itemID)
        end
        if not itemName and C_Item and C_Item.RequestLoadItemDataByID then
            C_Item.RequestLoadItemDataByID(card.itemID)
        end
    end

    card.itemLink = itemLink
    local r, g, b, hex = GetSafeQualityColor(itemQuality or (card.itemID and 1 or 3))
    if not itemQuality and not card.itemID then
        r, g, b, hex = 1.0, 0.82, 0.0, "ffffd100"
    end

    local iconTex = itemIcon or (Profession and Profession.GetIcon and Profession.GetIcon(spellID)) or spellIcon or "Interface\\Icons\\INV_Misc_QuestionMark"
    card.icon:SetTexture(iconTex)
    card.iconBorder:SetColorTexture(r, g, b, 0.90)

    local displayName = itemName or spellName or ("Spell #" .. tostring(spellID))
    card.nameText:SetText("|c" .. (hex or "ffffffff") .. displayName .. "|r")

    local sub = ""
    local SpecData = Prettier.SpecializationData
    if SpecData and SpecData.GetRecipeSourceLines then
        local srcLines = SpecData:GetRecipeSourceLines(spellID)
        if srcLines and srcLines[1] then
            sub = srcLines[1]:gsub("|T.-|t%s*", "")
        end
    end
    if sub == "" and Profession and Profession.GetSpellDescriptionWithRank then
        sub = Profession.GetSpellDescriptionWithRank(spellID, true) or ""
    end
    local octo = _G.AtlasLootJournal and _G.AtlasLootJournal.Octo
    if octo and octo.IsCustomSpell(spellID) and not string.find(sub, "[Octo]", 1, true) then
        sub = octo.BADGE .. " " .. sub
    end
    card.subText:SetText(sub)
end

local function CreateRecipeCard(parent)
    local card = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    card:SetHeight(34)
    Utils.SetBackdrop(card, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local iconBorder = card:CreateTexture(nil, "BORDER")
    iconBorder:SetSize(26, 26)
    iconBorder:SetPoint("LEFT", card, "LEFT", 5, 0)
    iconBorder:SetColorTexture(0.6, 0.6, 0.6, 0.9)
    card.iconBorder = iconBorder

    local icon = card:CreateTexture(nil, "ARTWORK")
    icon:SetSize(24, 24)
    icon:SetPoint("CENTER", iconBorder, "CENTER", 0, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    card.icon = icon

    local nameText = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    nameText:SetPoint("TOPLEFT", iconBorder, "TOPRIGHT", 7, -1)
    nameText:SetPoint("RIGHT", card, "RIGHT", -6, 0)
    nameText:SetJustifyH("LEFT")
    nameText:SetWordWrap(false)
    card.nameText = nameText

    local subText = card:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    subText:SetPoint("BOTTOMLEFT", iconBorder, "BOTTOMRIGHT", 7, 1)
    subText:SetPoint("RIGHT", card, "RIGHT", -6, 0)
    subText:SetJustifyH("LEFT")
    subText:SetWordWrap(false)
    card.subText = subText

    card:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    card:SetScript("OnEnter", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        if not selfBtn.spellID then return end

        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:ClearLines()
        if GameTooltip.SetSpellByID then
            pcall(GameTooltip.SetSpellByID, GameTooltip, selfBtn.spellID)
        end
        if (not GameTooltip.NumLines or GameTooltip:NumLines() == 0) and selfBtn.itemID and GameTooltip.SetItemByID then
            pcall(GameTooltip.SetItemByID, GameTooltip, selfBtn.itemID)
        end

        local Profession = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Profession
        local cdInfo = Profession and Profession.GetCooldownInfo and Profession.GetCooldownInfo(selfBtn.spellID)
        if cdInfo then
            local labels = Profession.GetCooldownLabels and Profession.GetCooldownLabels()
            if labels then
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(labels.HEADER, 1, 0.82, 0)
                if cdInfo.cooldown then
                    GameTooltip:AddDoubleLine(labels.COOLDOWN, cdInfo.cooldown, 0.8, 0.8, 0.8, 1, 0.7, 0.28)
                end
            end
        end
        local SpecData = Prettier.SpecializationData
        if SpecData and SpecData.AppendRecipeSourceToTooltip then
            SpecData:AppendRecipeSourceToTooltip(GameTooltip, selfBtn.spellID)
        end
        if SpecData and SpecData.GetRecipeMapTarget and SpecData:GetRecipeMapTarget(selfBtn.spellID, selfBtn.ownerSpec) then
            local rLeft, rRight = strsplit(":", SpecData:GetLabel("TT_RCLICK_MAP"), 2)
            GameTooltip:AddLine(" ")
            GameTooltip:AddDoubleLine(rLeft or "Right-Click", rRight or "Mark on World Map", 0.3, 1.0, 0.3, 0.85, 0.85, 0.85)
        end
        GameTooltip:Show()
    end)
    card:SetScript("OnLeave", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.Border)
        Utils.SetBackgroundColor(selfBtn, Colors.Element)
        GameTooltip:Hide()
    end)
    card:SetScript("OnClick", function(selfBtn, button)
        if not selfBtn.spellID then return end
        local Profession = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Profession
        if IsShiftKeyDown() then
            local link = (Profession and Profession.GetChatLink and Profession.GetChatLink(selfBtn.spellID)) or selfBtn.itemLink
            if link and AtlasLoot and AtlasLoot.Button and AtlasLoot.Button.AddChatLink then
                AtlasLoot.Button:AddChatLink(link)
            elseif link then
                local eb = _G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow()
                if eb then eb:Insert(link) end
            end
        elseif IsControlKeyDown() then
            if selfBtn.itemLink and _G.DressUpItemLink then
                _G.DressUpItemLink(selfBtn.itemLink)
            end
        elseif button == "RightButton" then
            local SpecData = Prettier.SpecializationData
            local target = SpecData and SpecData.GetRecipeMapTarget and SpecData:GetRecipeMapTarget(selfBtn.spellID, selfBtn.ownerSpec)
            if target then
                local grp = selfBtn.ownerSpec and { titleKey = selfBtn.ownerSpec.groupKey, icon = selfBtn.ownerSpec.icon } or nil
                Trainers:ShowTrainerOnMap(target, grp)
            end
        else
            if Profession and Profession.IsProfessionSpell and Profession.IsProfessionSpell(selfBtn.spellID) and Profession.GetDataForExtraFrame and AtlasLoot.Button and AtlasLoot.Button.ExtraItemFrame_GetFrame then
                local extraData = Profession.GetDataForExtraFrame(selfBtn.spellID)
                if extraData then
                    AtlasLoot.Button:ExtraItemFrame_GetFrame(selfBtn, extraData)
                end
            end
        end
    end)

    return card
end

local recipeCacheListener = nil
local recipeRefreshPending = false

local function EnsureRecipeCacheListener()
    if recipeCacheListener then return end
    recipeCacheListener = CreateFrame("Frame")
    recipeCacheListener:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    if C_Spell and C_Spell.RequestLoadSpellData then
        pcall(recipeCacheListener.RegisterEvent, recipeCacheListener, "SPELL_DATA_LOAD_RESULT")
    end
    recipeCacheListener:SetScript("OnEvent", function()
        if recipeRefreshPending then return end
        local needRefresh = (Trainers.rightDetailPanel and Trainers.rightDetailPanel:IsShown() and Trainers.activeCategory == "specializations")
            or (CraftingSpecs.panel and CraftingSpecs.panel:IsShown())
        if not needRefresh then return end
        recipeRefreshPending = true
        C_Timer.After(0.15, function()
            recipeRefreshPending = false
            if Trainers.rightDetailPanel and Trainers.rightDetailPanel.__recipeCards then
                for _, c in ipairs(Trainers.rightDetailPanel.__recipeCards) do
                    if c:IsShown() and c.spellID then
                        PopulateRecipeCard(c, c.spellID)
                    end
                end
            end
            if CraftingSpecs.panel and CraftingSpecs.panel.__recipeCards then
                for _, c in ipairs(CraftingSpecs.panel.__recipeCards) do
                    if c:IsShown() and c.spellID then
                        PopulateRecipeCard(c, c.spellID)
                    end
                end
            end
        end)
    end)
end

function Trainers:HideSpecRecipeCards(ownerPanel)
    if not ownerPanel then return end
    if ownerPanel.__recipeHeader then
        ownerPanel.__recipeHeader:Hide()
    end
    if ownerPanel.__recipeCards then
        for _, c in ipairs(ownerPanel.__recipeCards) do
            c:Hide()
        end
    end
end

function Trainers:RenderSpecRecipeCards(ownerPanel, scrollChild, anchorText, spec, colCount, availWidth)
    self:HideSpecRecipeCards(ownerPanel)
    if not ownerPanel or not scrollChild or not anchorText or not spec or not spec.recipeSpells or #spec.recipeSpells == 0 then
        return 0
    end

    EnsureRecipeCacheListener()

    local SpecData = Prettier.SpecializationData
    if not ownerPanel.__recipeHeader then
        local hdr = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        hdr:SetJustifyH("LEFT")
        ownerPanel.__recipeHeader = hdr
    end
    local hdr = ownerPanel.__recipeHeader
    hdr:ClearAllPoints()
    hdr:SetPoint("TOPLEFT", anchorText, "BOTTOMLEFT", 0, -12)
    hdr:SetWidth(availWidth)
    hdr:SetText(Prettier:GetAccentHex() .. ((SpecData and SpecData:GetLabel("HDR_KEY_RECIPES")) or "Key Recipes") .. "|r")
    hdr:Show()

    ownerPanel.__recipeCards = ownerPanel.__recipeCards or {}
    local cols = colCount or 1
    local gapX = 6
    local gapY = 5
    local cardW = math.floor((availWidth - (cols - 1) * gapX) / cols)
    local cardH = 34

    for i, spellID in ipairs(spec.recipeSpells) do
        local card = ownerPanel.__recipeCards[i]
        if not card then
            card = CreateRecipeCard(scrollChild)
            ownerPanel.__recipeCards[i] = card
        end
        local rowIdx = math.floor((i - 1) / cols)
        local colIdx = (i - 1) % cols

        card:ClearAllPoints()
        card:SetSize(cardW, cardH)
        card:SetPoint("TOPLEFT", hdr, "BOTTOMLEFT", colIdx * (cardW + gapX), -6 - rowIdx * (cardH + gapY))
        card.ownerSpec = spec
        PopulateRecipeCard(card, spellID)
        card:Show()
    end

    local totalRows = math.ceil(#spec.recipeSpells / cols)
    return 12 + 16 + 6 + totalRows * cardH + math.max(0, totalRows - 1) * gapY
end
