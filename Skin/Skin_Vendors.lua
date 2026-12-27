-- AtlasLoot Prettier Journal - Vendors ("Händler") Module
-- Displays all OctoWoW vendor reagents, materials, tools, class reagents, ammo & emblems
local addonName, Prettier = ...
if Prettier.Vendors and Prettier.Vendors.__loaded then return end

Prettier.Vendors = Prettier.Vendors or {}
local Vendors = Prettier.Vendors
Vendors.__loaded = true

local Utils, Media, Colors
local function EnsureThemeRefs()
    Utils = Prettier.Utils
    Media = Prettier.Media
    Colors = Media and Media.Colors
    return Utils ~= nil and Media ~= nil and Colors ~= nil
end

Vendors.activeCategory = "all"
Vendors.activeFaction = "ALL"
Vendors.reagentSearchText = ""
Vendors.locationSearchText = ""
Vendors.expandedItems = {}
Vendors.selectedItem = nil
Vendors.selectedVendor = nil
Vendors.headerButtons = {}
Vendors.vendorButtons = {}

local CATEGORY_ORDER = { "all", "crafting", "cooking_fishing", "reagents", "ammo_emblems" }

local CATEGORY_ICONS = {
    all             = "Interface\\Icons\\INV_Misc_Coin_01",
    crafting        = "Interface\\Icons\\Trade_BlackSmithing",
    cooking_fishing = "Interface\\Icons\\INV_Misc_Food_15",
    reagents        = "Interface\\Icons\\INV_Misc_Dust_02",
    ammo_emblems    = "Interface\\Icons\\INV_Ammo_Arrow_02",
}

local FACTION_ICONS = {
    ALL      = "Interface\\Icons\\INV_Misc_GroupLooking",
    Alliance = "Interface\\TargetingFrame\\UI-PVP-ALLIANCE",
    Horde    = "Interface\\TargetingFrame\\UI-PVP-HORDE",
    Neutral  = "Interface\\Icons\\INV_Misc_Coin_02",
}

local ZONE_TO_MAP_ID = {
    -- Hauptstädte
    ["sturmwind"] = 1453, ["stormwind"] = 1453, ["stormwind city"] = 1453,
    ["eisenschmiede"] = 1455, ["ironforge"] = 1455, ["alt-eisenschmiede"] = 1455, ["old ironforge"] = 1455,
    ["darnassus"] = 1457,
    ["orgrimmar"] = 1454,
    ["donnerfels"] = 1456, ["thunder bluff"] = 1456,
    ["unterstadt"] = 1458, ["undercity"] = 1458,
    -- Östliche Königreiche
    ["wald von elwynn"] = 1429, ["elwynn forest"] = 1429, ["nordhaintal"] = 1429, ["northshire valley"] = 1429,
    ["westfall"] = 1436,
    ["rotkammgebirge"] = 1433, ["redridge mountains"] = 1433,
    ["dämmerwald"] = 1431, ["daemmerwald"] = 1431, ["duskwood"] = 1431,
    ["loch modan"] = 1432,
    ["sumpfland"] = 1437, ["wetlands"] = 1437,
    ["dun morogh"] = 1426, ["eisklammtal"] = 1426, ["coldridge valley"] = 1426,
    ["alteracgebirge"] = 1416, ["alterac mountains"] = 1416,
    ["arathihochland"] = 1417, ["arathi highlands"] = 1417,
    ["ödland"] = 1418, ["oedland"] = 1418, ["badlands"] = 1418,
    ["brennende steppe"] = 1428, ["burning steppes"] = 1428,
    ["sengende schlucht"] = 1427, ["searing gorge"] = 1427,
    ["östliche pestländer"] = 1423, ["oestliche pestlaender"] = 1423, ["eastern plaguelands"] = 1423,
    ["westliche pestländer"] = 1422, ["westliche pestlaender"] = 1422, ["western plaguelands"] = 1422,
    ["hinterland"] = 1425, ["the hinterlands"] = 1425,
    ["vorgebirge von hillsbrad"] = 1424, ["hillsbrad foothills"] = 1424,
    ["silberwald"] = 1421, ["silverpine forest"] = 1421,
    ["tirisfal"] = 1420, ["tirisfal glades"] = 1420,
    ["schlingendorntal"] = 1434, ["stranglethorn vale"] = 1434, ["schlingendorntal (beutebucht)"] = 1434, ["stranglethorn vale (booty bay)"] = 1434,
    ["sümpfe des elends"] = 1435, ["suempfe des elends"] = 1435, ["swamp of sorrows"] = 1435,
    ["verwüstete lande"] = 1419, ["verwuestete lande"] = 1419, ["blasted lands"] = 1419,
    ["gebirgspass der totenwinde"] = 1430, ["deadwind pass"] = 1430,
    ["schwarzfelstiefe"] = 1428, ["blackrock depths"] = 1428,
    -- Kalimdor
    ["das brachland"] = 1413, ["the barrens"] = 1413, ["das brachland (ratschet)"] = 1413, ["the barrens (ratchet)"] = 1413,
    ["durotar"] = 1411,
    ["mulgore"] = 1412,
    ["dunkelküste"] = 1439, ["dunkelkueste"] = 1439, ["darkshore"] = 1439,
    ["teldrassil"] = 1438,
    ["ashenvale"] = 1440, ["eschental"] = 1440,
    ["steinkrallengebirge"] = 1442, ["stonetalon mountains"] = 1442,
    ["desolace"] = 1443,
    ["feralas"] = 1444,
    ["marschen von dustwallow"] = 1445, ["düstermarschen"] = 1445, ["dustwallow marsh"] = 1445,
    ["tausend nadeln"] = 1441, ["thousand needles"] = 1441,
    ["tanaris"] = 1446, ["tanaris (gadgetzan)"] = 1446,
    ["un'goro-krater"] = 1449, ["ungoro-krater"] = 1449, ["krater von un'goro"] = 1449, ["un'goro crater"] = 1449,
    ["silithus"] = 1451,
    ["winterspring"] = 1452, ["winterquell"] = 1452, ["winterspring (ewige warte)"] = 1452, ["winterspring (everlook)"] = 1452,
    ["teufelswald"] = 1448, ["felwood"] = 1448,
    ["moonglade"] = 1450, ["mondlichtung"] = 1450,
    ["azshara"] = 1447,
}

local function GetVendorLocaleTable()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or "enUS"
    if loc == "enGB" then loc = "enUS" end
    if loc == "esMX" then loc = "esES" end
    local VL = Prettier.VendorLocales or {}
    return VL[loc] or VL["enUS"] or VL["deDE"] or {}
end

local function IsGermanLocale()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or "enUS"
    return loc == "deDE"
end

function Vendors:GetCategoryLabel(catId)
    local L = GetVendorLocaleTable()
    if catId == "all" then return L.CatAll or "All Goods"
    elseif catId == "crafting" then return L.CatCrafting or "Trade Goods & Tools"
    elseif catId == "cooking_fishing" then return L.CatCookingFishing or "Cooking & Fishing"
    elseif catId == "reagents" then return L.CatReagents or "Class & Poisons"
    elseif catId == "ammo_emblems" then return L.CatAmmoEmblems or "Ammo"
    end
    return catId
end

function Vendors:GetCategoryOrder()
    return CATEGORY_ORDER
end

function Vendors:GetCategoryIcons()
    return CATEGORY_ICONS
end

local function FormatMoneyString(copper)
    if not copper or copper <= 0 then
        local L = GetVendorLocaleTable()
        return "|cff9a9a9a" .. (L.DetailPriceFree or "Spezial") .. "|r"
    end
    local gold = math.floor(copper / 10000)
    local silver = math.floor((copper % 10000) / 100)
    local cop = copper % 100
    local parts = {}
    if gold > 0 then
        parts[#parts + 1] = string.format("|cffffffff%d|r|TInterface\\MoneyFrame\\UI-GoldIcon:11:11:1:0|t", gold)
    end
    if silver > 0 or (gold > 0 and cop > 0) then
        parts[#parts + 1] = string.format("|cffffffff%d|r|TInterface\\MoneyFrame\\UI-SilverIcon:11:11:1:0|t", silver)
    end
    if cop > 0 or (gold == 0 and silver == 0) then
        parts[#parts + 1] = string.format("|cffffffff%d|r|TInterface\\MoneyFrame\\UI-CopperIcon:11:11:1:0|t", cop)
    end
    return table.concat(parts, " ")
end

local function ResolveMapIDForZone(zoneName)
    if not zoneName or zoneName == "" then return nil end
    local lower = string.lower(zoneName)
    if ZONE_TO_MAP_ID[lower] then
        return ZONE_TO_MAP_ID[lower]
    end
    local clean = lower:gsub("%s*%b()", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if ZONE_TO_MAP_ID[clean] then
        return ZONE_TO_MAP_ID[clean]
    end
    local VD = Prettier.VendorData
    if VD then
        local en = VD.zoneTranslationsEN and VD.zoneTranslationsEN[zoneName]
        if en and ZONE_TO_MAP_ID[string.lower(en)] then
            return ZONE_TO_MAP_ID[string.lower(en)]
        end
        local de = VD.zoneTranslationsDE and VD.zoneTranslationsDE[zoneName]
        if de and ZONE_TO_MAP_ID[string.lower(de)] then
            return ZONE_TO_MAP_ID[string.lower(de)]
        end
    end
    return nil
end

local function GetLiveItemIcon(itemData)
    if itemData and itemData.id then
        local liveIcon
        if C_Item and C_Item.GetItemIconByID then
            liveIcon = C_Item.GetItemIconByID(itemData.id)
        elseif GetItemIcon then
            liveIcon = GetItemIcon(itemData.id)
        end
        if liveIcon and liveIcon ~= "" and liveIcon ~= 134400 then
            return liveIcon
        end
    end
    return (itemData and itemData.icon) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

function Vendors:MarkVendorOnMap(vendor, itemData)
    if not vendor then return end
    local VD = Prettier.VendorData
    local locZone = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(vendor.zone)) or vendor.zone or ""
    local locTag = (VD and VD.GetLocalizedTag and VD.GetLocalizedTag(vendor.tag)) or vendor.tag or ""
    local itemName = (VD and VD.GetLocalizedItemName and itemData and VD.GetLocalizedItemName(itemData)) or (itemData and itemData.name) or ""
    local mapID = ResolveMapIDForZone(vendor.zone)
    local x = tonumber(vendor.x) or 0
    local y = tonumber(vendor.y) or 0

    -- Use Trainers World Map Pin if available (shares the same clean pulsing WorldMapFrame pin)
    if Prettier.Trainers and Prettier.Trainers.MarkTrainerOnWorldMap and mapID and x > 0 and y > 0 then
        local pseudoGroup = {
            icon = GetLiveItemIcon(itemData) or "Interface\\Icons\\INV_Misc_Coin_01",
            nameDE = itemName ~= "" and (itemName .. " (" .. (locTag ~= "" and locTag or "Händler") .. ")") or (locTag ~= "" and locTag or "Händler"),
            nameEN = itemName ~= "" and (itemName .. " (" .. (locTag ~= "" and locTag or "Vendor") .. ")") or (locTag ~= "" and locTag or "Vendor"),
        }
        local pseudoTrainer = {
            name = vendor.name,
            titleDE = locTag ~= "" and locTag or "Händler",
            titleEN = locTag ~= "" and locTag or "Vendor",
            zoneDE = locZone,
            zoneEN = locZone,
            mapID = mapID,
            x = x,
            y = y,
            faction = vendor.faction or "Neutral",
        }
        Prettier.Trainers:MarkTrainerOnWorldMap(pseudoTrainer, pseudoGroup)
        return
    end

    if mapID and OpenWorldMap then
        OpenWorldMap(mapID)
    elseif ToggleWorldMap then
        ToggleWorldMap()
        if mapID and WorldMapFrame and WorldMapFrame.SetMapID then
            WorldMapFrame:SetMapID(mapID)
        end
    end

    if mapID and x > 0 and y > 0 then
        if C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
            local canSet = true
            if C_Map.CanSetUserWaypointOnMap then
                local ok, res = pcall(C_Map.CanSetUserWaypointOnMap, mapID)
                if ok and res == false then canSet = false end
            end
            if canSet then
                pcall(function()
                    local pt = UiMapPoint.CreateFromCoordinates(mapID, x / 100, y / 100)
                    C_Map.SetUserWaypoint(pt)
                    if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                        C_SuperTrack.SetSuperTrackedUserWaypoint(true)
                    end
                end)
            end
        end
        if _G.TomTom and _G.TomTom.AddWaypoint then
            pcall(function()
                _G.TomTom:AddWaypoint(mapID, x / 100, y / 100, {
                    title = vendor.name .. (itemName ~= "" and (" - " .. itemName) or ""),
                    persistent = false,
                    minimap = true,
                    world = true,
                })
            end)
        end
    end

    local L = GetVendorLocaleTable()
    print(string.format(L.MapMarkedMsg or "|cff00ccff[AtlasLoot Prettier]|r Händler markiert: |cffffd100%s|r — %s (%.1f, %.1f)", vendor.name or "?", locZone, x, y))
end

local function PostVendorToChat(vendor, itemData)
    if not vendor then return end
    local VD = Prettier.VendorData
    local itemName = (VD and VD.GetLocalizedItemName and itemData and VD.GetLocalizedItemName(itemData)) or (itemData and itemData.name) or "Item"
    local itemLink = nil
    if itemData and itemData.id then
        if C_Item and C_Item.GetItemInfo then
            local _, link = C_Item.GetItemInfo(itemData.id)
            itemLink = link
        elseif GetItemInfo then
            local _, link = GetItemInfo(itemData.id)
            itemLink = link
        end
    end
    local locZone = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(vendor.zone)) or vendor.zone or ""
    local locTag = (VD and VD.GetLocalizedTag and VD.GetLocalizedTag(vendor.tag)) or vendor.tag or ""
    local coords = (vendor.x and vendor.y and (vendor.x > 0 or vendor.y > 0)) and string.format(" (%.1f, %.1f)", vendor.x, vendor.y) or ""
    local tagStr = (locTag ~= "") and (" <" .. locTag .. ">") or ""
    local msg = string.format("%s — %s%s, %s%s", itemLink or itemName, vendor.name or "?", tagStr, locZone, coords)
    local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
    if editBox and editBox:IsShown() then
        editBox:Insert(msg)
    else
        print("|cff00ccff[AtlasLoot Prettier]|r " .. msg)
    end
end

local function TokenMatchesItem(itemData, token)
    if not itemData or not token or token == "" then return true end
    local VD = Prettier.VendorData
    local nameDE = string.lower(itemData.name or "")
    local nameEN = string.lower(itemData.nameEN or "")
    local locName = string.lower((VD and VD.GetLocalizedItemName and VD.GetLocalizedItemName(itemData)) or "")
    if string.find(nameDE, token, 1, true) or string.find(nameEN, token, 1, true) or string.find(locName, token, 1, true) then
        return true
    end
    if string.find(tostring(itemData.id or ""), token, 1, true) then
        return true
    end
    local catDE = string.lower(itemData.category or "")
    local catEN = string.lower((VD and VD.GetLocalizedCategory and VD.GetLocalizedCategory(itemData.category)) or "")
    if string.find(catDE, token, 1, true) or string.find(catEN, token, 1, true) then
        return true
    end
    if itemData.usedBy and VD and VD.ProfNames then
        for _, u in ipairs(itemData.usedBy) do
            local pInfo = VD.ProfNames[u.prof]
            if pInfo then
                if string.find(string.lower(pInfo.deDE or ""), token, 1, true) or string.find(string.lower(pInfo.enUS or ""), token, 1, true) then
                    return true
                end
            end
            if u.recipes then
                for _, r in ipairs(u.recipes) do
                    if string.find(string.lower(r.name or ""), token, 1, true) then
                        return true
                    end
                end
            end
        end
    end
    return false
end

local function TokenMatchesVendor(vendor, token)
    if not vendor or not token or token == "" then return true end
    local VD = Prettier.VendorData
    local name = string.lower(vendor.name or "")
    local zoneDE = string.lower(vendor.zone or "")
    local zoneEN = string.lower((VD and VD.zoneTranslationsEN and VD.zoneTranslationsEN[vendor.zone]) or "")
    local tagDE = string.lower(vendor.tag or "")
    local tagEN = string.lower((VD and VD.tagTranslationsEN and VD.tagTranslationsEN[vendor.tag]) or "")
    if string.find(name, token, 1, true)
        or string.find(zoneDE, token, 1, true)
        or string.find(zoneEN, token, 1, true)
        or string.find(tagDE, token, 1, true)
        or string.find(tagEN, token, 1, true) then
        return true
    end
    return false
end

function Vendors:GetFilteredItemsAndVendors()
    local VD = Prettier.VendorData
    if not VD or not VD.items then return {}, 0 end

    local activeCat = self.activeCategory or "all"
    local activeFac = self.activeFaction or "ALL"

    local reagentTokens = {}
    for w in string.gmatch(string.lower(self.reagentSearchText or ""), "%S+") do
        reagentTokens[#reagentTokens + 1] = w
    end

    local locationTokens = {}
    for w in string.gmatch(string.lower(self.locationSearchText or ""), "%S+") do
        locationTokens[#locationTokens + 1] = w
    end

    local results = {}
    local totalVendors = 0

    for _, itemData in pairs(VD.items) do
        local itemCat = itemData.groupCat or (VD.GetCategoryBucket and VD.GetCategoryBucket(itemData)) or "crafting"
        local catMatch = (activeCat == "all") or (itemCat == activeCat)
        if catMatch then
            local rMatch = true
            for _, tok in ipairs(reagentTokens) do
                if not TokenMatchesItem(itemData, tok) then
                    rMatch = false
                    break
                end
            end
            if rMatch then
                local matchingVendors = {}
                for _, v in ipairs(itemData.vendors or {}) do
                    local fMatch = (activeFac == "ALL") or (v.faction == activeFac)
                    if fMatch then
                        local lMatch = true
                        for _, tok in ipairs(locationTokens) do
                            if not TokenMatchesVendor(v, tok) then
                                lMatch = false
                                break
                            end
                        end
                        if lMatch then
                            matchingVendors[#matchingVendors + 1] = v
                        end
                    end
                end

                if #matchingVendors > 0 then
                    table.sort(matchingVendors, function(a, b)
                        local zA = (VD.GetLocalizedZone and VD.GetLocalizedZone(a.zone)) or a.zone or ""
                        local zB = (VD.GetLocalizedZone and VD.GetLocalizedZone(b.zone)) or b.zone or ""
                        if zA ~= zB then
                            return zA < zB
                        end
                        return (a.name or "") < (b.name or "")
                    end)
                    results[#results + 1] = {
                        item = itemData,
                        vendors = matchingVendors,
                    }
                    totalVendors = totalVendors + #matchingVendors
                end
            end
        end
    end

    table.sort(results, function(a, b)
        local nA = (VD.GetLocalizedItemName and VD.GetLocalizedItemName(a.item)) or a.item.name or ""
        local nB = (VD.GetLocalizedItemName and VD.GetLocalizedItemName(b.item)) or b.item.name or ""
        return nA < nB
    end)

    return results, totalVendors
end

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

local function LayoutCenteredIconButton(btn, iconTex, textStr, iconSize, texCoordTbl)
    EnsureThemeRefs()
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
    if Utils and Utils.ApplyIconBorder then
        btn.iconBorder = Utils.ApplyIconBorder(btn.icon, btn.iconBorder, iconSize)
    end

    btn.label:ClearAllPoints()
    btn.label:SetPoint("LEFT", btn.icon, "RIGHT", 5, 0)
    btn.label:SetWidth(0)
    btn.label:SetText(textStr)

    local textW = btn.label:GetStringWidth() or 40
    local maxTextW = math.max(20, (btn:GetWidth() or 95) - iconSize - 12)
    if textW > maxTextW then
        btn.label:SetWidth(maxTextW)
        textW = maxTextW
    end
    btn.contentHolder:SetWidth(iconSize + 5 + textW)
    btn.contentHolder:ClearAllPoints()
    btn.contentHolder:SetPoint("CENTER", btn, "CENTER", 0, 0)
end

local function StyleTabButtonState(btn, isActive)
    if not btn or not EnsureThemeRefs() then return end
    btn.isActive = isActive
    if isActive then
        Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
        if btn.label then
            btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    else
        Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        if btn.label then
            btn.label:SetTextColor(0.80, 0.78, 0.72, 1.0)
        end
    end
end

local function ShowItemRowTooltip(owner, itemData)
    if not itemData then return end
    local L = GetVendorLocaleTable()
    local VD = Prettier.VendorData
    local itemName = (VD and VD.GetLocalizedItemName and VD.GetLocalizedItemName(itemData)) or itemData.name or "Item"
    local catName = (VD and VD.GetLocalizedCategory and VD.GetLocalizedCategory(itemData.category)) or itemData.category or ""
    local priceStr = FormatMoneyString(itemData.price)

    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    GameTooltip:ClearLines()
    GameTooltip:AddLine("|T" .. tostring(GetLiveItemIcon(itemData)) .. ":18:18:0:0:64:64:5:59:5:59|t " .. itemName, 1, 0.82, 0)
    GameTooltip:AddDoubleLine(L.DetailCategory or "Kategorie:", catName, 0.75, 0.75, 0.75, 1, 1, 1)
    GameTooltip:AddDoubleLine(L.DetailPrice or "Händlerpreis:", priceStr, 0.75, 0.75, 0.75, 1, 1, 1)

    local bestVendor = VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(itemData.id, true)
    if bestVendor then
        local locZone = (VD.GetLocalizedZone and VD.GetLocalizedZone(bestVendor.zone)) or bestVendor.zone or ""
        local coords = (bestVendor.x and bestVendor.y and (bestVendor.x > 0 or bestVendor.y > 0)) and string.format(" (%.1f, %.1f)", bestVendor.x, bestVendor.y) or ""
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L.DetailNearestNPC or "Nächster Händler (Empfohlen):", 0, 0.8, 1)
        GameTooltip:AddLine("• " .. (bestVendor.name or "?") .. " — " .. locZone .. coords, 0.25, 1, 0.45)
    end

    if itemData.usedBy and #itemData.usedBy > 0 then
        local isDE = IsGermanLocale()
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L.DetailUsedBy or "Used in Professions & Recipes:", 1, 0.82, 0)
        for _, u in ipairs(itemData.usedBy) do
            local pInfo = VD and VD.ProfNames and VD.ProfNames[u.prof]
            local pName = (pInfo and (isDE and pInfo.deDE or ((_G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText and _G.AtlasLootJournal.TranslateText(pInfo.enUS)) or pInfo.enUS))) or u.prof
            local recFmt = L.RecipesCountFmt or (isDE and "%d Rezepte" or "%d Recipes")
            GameTooltip:AddDoubleLine("• " .. pName, string.format(recFmt, u.count or #(u.recipes or {})), 0.85, 0.85, 0.85, 0, 0.8, 1)
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(L.HeaderTooltipHint or "|cffffd100Left-Click:|r Expand/collapse vendor list & view details", 0.75, 0.75, 0.75, true)
    GameTooltip:Show()
end

function Vendors:SelectItem(itemData, vendor)
    if not itemData then return end
    self.selectedItem = itemData
    self.selectedVendor = vendor
    self:RenderRightDetailPanel()
end

function Vendors:SelectVendorEntry(itemData, vendor)
    self:SelectItem(itemData, vendor)
    if self:IsShown() then
        self:RefreshList()
    end
end

function Vendors:SelectCategory(catKey)
    if not catKey or catKey == "" then catKey = "all" end
    self.activeCategory = catKey
    if Prettier.SyncVendorsSubDropDown then
        Prettier:SyncVendorsSubDropDown(catKey)
    end
    if self:IsShown() then
        self:UpdateHeaderTitle()
        self:UpdateCategoryTabsVisuals()
        self:RefreshList()
    end
end

function Vendors:Create()
    if not EnsureThemeRefs() then return nil end
    if self.leftMainPanel and self.rightDetailPanel then
        return self.leftMainPanel
    end

    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame
    local L = GetVendorLocaleTable()

    -- ---------------------------------------------------------------------
    -- A. Left Main Panel (Inside contentFrame: 5 Category Tabs, Faction Filter, Dual Search & Accordion)
    -- ---------------------------------------------------------------------
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_VendorsBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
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

    -- Row 1: 5 Category Tab Buttons
    leftPanel.catTabs = {}
    local numCats = #CATEGORY_ORDER
    local tabGap = 5
    local totalTabW = 516
    local tabW = math.floor((totalTabW - (numCats - 1) * tabGap) / numCats)

    for idx, catId in ipairs(CATEGORY_ORDER) do
        local tab = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        tab:SetSize(tabW, 22)
        tab:SetPoint("TOPLEFT", topBox, "TOPLEFT", (idx - 1) * (tabW + tabGap), 0)
        tab.catId = catId
        Utils.SetBackdrop(tab, Media.Backdrops.Small, Colors.Element, Colors.Border)

        LayoutCenteredIconButton(tab, CATEGORY_ICONS[catId] or "Interface\\Icons\\INV_Misc_Coin_01", self:GetCategoryLabel(catId), 13, nil)
        StyleTabButtonState(tab, self.activeCategory == catId)

        tab:SetScript("OnEnter", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                if selfBtn.label then
                    selfBtn.label:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
                end
            end
        end)
        tab:SetScript("OnLeave", function(selfBtn)
            if not selfBtn.isActive then
                StyleTabButtonState(selfBtn, false)
            end
        end)
        tab:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            Vendors:SelectCategory(selfBtn.catId)
        end)

        leftPanel.catTabs[idx] = tab
    end

    -- Row 2: Faction Filter Bar ("Fraktion: [Alle] [Allianz] [Horde] [Neutral]" + Counter)
    local facLabel = topBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    facLabel:SetPoint("TOPLEFT", topBox, "TOPLEFT", 2, -35)
    facLabel:SetText(L.FilterFaction or "Fraktion:")
    facLabel:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    leftPanel.FacLabel = facLabel

    leftPanel.facBtns = {}
    local facDefs = {
        { key = "ALL",      labelKey = "FactionAll",      fallback = "Alle",    icon = FACTION_ICONS.ALL,      coords = { 0.08, 0.92, 0.08, 0.92 } },
        { key = "Alliance", labelKey = "FactionAlliance", fallback = "Allianz", icon = FACTION_ICONS.Alliance, coords = { 0, 0.6, 0, 0.6 } },
        { key = "Horde",    labelKey = "FactionHorde",    fallback = "Horde",   icon = FACTION_ICONS.Horde,    coords = { 0, 0.6, 0, 0.6 } },
        { key = "Neutral",  labelKey = "FactionNeutral",  fallback = "Neutral", icon = FACTION_ICONS.Neutral,  coords = { 0.08, 0.92, 0.08, 0.92 } },
    }
    local facBtnW = 76
    for idx, fDef in ipairs(facDefs) do
        local fBtn = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        fBtn:SetSize(facBtnW, 20)
        fBtn:SetPoint("LEFT", facLabel, "RIGHT", 8 + (idx - 1) * (facBtnW + 5), 0)
        fBtn.facKey = fDef.key
        fBtn.facDef = fDef
        Utils.SetBackdrop(fBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        LayoutCenteredIconButton(fBtn, fDef.icon, L[fDef.labelKey] or fDef.fallback, 12, fDef.coords)
        StyleTabButtonState(fBtn, self.activeFaction == fDef.key)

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
        fBtn:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            Vendors.activeFaction = selfBtn.facKey
            Vendors:UpdateFactionButtonsVisuals()
            Vendors:RefreshList()
        end)

        leftPanel.facBtns[idx] = fBtn
    end

    local countText = topBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    countText:SetPoint("TOPRIGHT", topBox, "TOPRIGHT", -2, -35)
    countText:SetJustifyH("RIGHT")
    countText:SetTextColor(0.75, 0.75, 0.82, 1.0)
    leftPanel.CountText = countText

    -- Row 3: Dual Search Boxes (Reagenz / Material & Standort / Händler)
    local function CreateStyledSearchBox(parent, isLocation)
        local searchFrame = CreateFrame("Frame", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        searchFrame:SetHeight(22)
        Utils.SetBackdrop(searchFrame, Media.Backdrops.Small, Colors.SurfaceDark, Colors.Border)

        local sIcon = searchFrame:CreateTexture(nil, "OVERLAY")
        sIcon:SetSize(13, 13)
        sIcon:SetPoint("LEFT", searchFrame, "LEFT", 7, 0)
        sIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
        sIcon:SetVertexColor(0.7, 0.7, 0.7)

        local box = CreateFrame("EditBox", nil, searchFrame)
        box:SetPoint("TOPLEFT", searchFrame, "TOPLEFT", 24, 0)
        box:SetPoint("BOTTOMRIGHT", searchFrame, "BOTTOMRIGHT", -22, 0)
        box:SetFontObject("ChatFontNormal")
        box:SetAutoFocus(false)
        box.Container = searchFrame

        local placeholder = box:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
        placeholder:SetPoint("LEFT", box, "LEFT", 2, 0)
        placeholder:SetPoint("RIGHT", box, "RIGHT", -2, 0)
        placeholder:SetJustifyH("LEFT")
        placeholder:SetWordWrap(false)
        box.Placeholder = placeholder

        local clearBtn = CreateFrame("Button", nil, searchFrame)
        clearBtn:SetSize(14, 14)
        clearBtn:SetPoint("RIGHT", searchFrame, "RIGHT", -5, 0)
        clearBtn:SetNormalTexture("Interface\\FriendsFrame\\ClearBroadcastIcon")
        clearBtn:Hide()
        clearBtn:SetScript("OnClick", function()
            box:SetText("")
            box:ClearFocus()
        end)
        box.ClearBtn = clearBtn

        box:SetScript("OnEditFocusGained", function()
            Utils.SetBorderColor(searchFrame, Colors.AccentGold)
        end)
        box:SetScript("OnEditFocusLost", function()
            Utils.SetBorderColor(searchFrame, Colors.Border)
        end)
        box:SetScript("OnEscapePressed", function(selfBox)
            selfBox:ClearFocus()
        end)
        box:SetScript("OnEnterPressed", function(selfBox)
            selfBox:ClearFocus()
        end)
        box:SetScript("OnTextChanged", function(selfBox)
            local txt = selfBox:GetText() or ""
            if txt ~= "" then
                selfBox.Placeholder:Hide()
                selfBox.ClearBtn:Show()
            else
                selfBox.Placeholder:Show()
                selfBox.ClearBtn:Hide()
            end
            if isLocation then
                Vendors.locationSearchText = txt
            else
                Vendors.reagentSearchText = txt
            end
            Vendors:RefreshList()
        end)
        return box, searchFrame
    end

    local searchReagent, searchReagentFrame = CreateStyledSearchBox(topBox, false)
    searchReagentFrame:SetPoint("BOTTOMLEFT", topBox, "BOTTOMLEFT", 0, 0)
    searchReagentFrame:SetPoint("BOTTOMRIGHT", topBox, "BOTTOM", -4, 0)
    leftPanel.SearchReagent = searchReagent
    self.reagentSearchBox = searchReagent

    local searchLocation, searchLocationFrame = CreateStyledSearchBox(topBox, true)
    searchLocationFrame:SetPoint("BOTTOMLEFT", topBox, "BOTTOM", 4, 0)
    searchLocationFrame:SetPoint("BOTTOMRIGHT", topBox, "BOTTOMRIGHT", 0, 0)
    leftPanel.SearchLocation = searchLocation
    self.locationSearchBox = searchLocation

    -- ScrollFrame for Vendor Items Accordion
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_VendorsScrollFrame", leftPanel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", topBox, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -12, 8)
    leftPanel.ScrollFrame = scrollFrame
    self.scrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_VendorsScrollFrameScrollBar"]
    if sb then
        scrollFrame.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(6)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(492, 400)
    scrollFrame:SetScrollChild(scrollChild)
    leftPanel.ScrollChild = scrollChild
    self.scrollChild = scrollChild

    local emptyText = scrollFrame:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    emptyText:SetPoint("CENTER", scrollFrame, "CENTER", 0, 10)
    emptyText:Hide()
    leftPanel.EmptyText = emptyText

    -- ---------------------------------------------------------------------
    -- B. Right Detail & Quick-Action Panel (Covers Right Sidebar when Vendors is active)
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_VendorsDetailPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPanel:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -22, -82)
    rightPanel:SetPoint("BOTTOM", contentFrame, "BOTTOM", 0, 0)
    rightPanel:SetWidth(320)
    rightPanel:SetFrameLevel(mainFrame:GetFrameLevel() + 25)
    rightPanel:EnableMouse(true)
    rightPanel:Hide()
    Utils.SetBackdrop(rightPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.rightDetailPanel = rightPanel

    -- Header Card
    local headerCard = CreateFrame("Frame", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerCard:SetPoint("TOPLEFT", rightPanel, "TOPLEFT", 8, -8)
    headerCard:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", -8, -8)
    headerCard:SetHeight(52)
    Utils.SetBackdrop(headerCard, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
    rightPanel.HeaderCard = headerCard

    local headerIconBtn = CreateFrame("Button", nil, headerCard)
    headerIconBtn:SetSize(32, 32)
    headerIconBtn:SetPoint("LEFT", headerCard, "LEFT", 9, 0)
    local hIcon = headerIconBtn:CreateTexture(nil, "ARTWORK")
    hIcon:SetAllPoints()
    hIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    headerCard.Icon = hIcon
    headerCard.IconBorder = Utils.ApplyIconBorder(hIcon, nil, 32)
    headerCard.IconBtn = headerIconBtn

    headerIconBtn:SetScript("OnEnter", function(selfBtn)
        local item = Vendors.selectedItem
        if item and item.id then
            GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
            if GameTooltip.SetItemByID then
                GameTooltip:SetItemByID(item.id)
            else
                GameTooltip:SetHyperlink("item:" .. tostring(item.id))
            end
            GameTooltip:Show()
        end
    end)
    headerIconBtn:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    local hTitle = headerCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    hTitle:SetPoint("TOPLEFT", headerIconBtn, "TOPRIGHT", 9, -1)
    hTitle:SetPoint("RIGHT", headerCard, "RIGHT", -36, 0)
    hTitle:SetJustifyH("LEFT")
    hTitle:SetWordWrap(false)
    hTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    headerCard.Title = hTitle

    local hSub = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hSub:SetPoint("BOTTOMLEFT", headerIconBtn, "BOTTOMRIGHT", 9, 1)
    hSub:SetPoint("RIGHT", headerCard, "RIGHT", -36, 0)
    hSub:SetJustifyH("LEFT")
    hSub:SetWordWrap(false)
    hSub:SetTextColor(0.80, 0.78, 0.72, 1)
    headerCard.SubTitle = hSub

    -- Spoken TTS Button
    local ttsBtn = CreateFrame("Button", nil, headerCard, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    ttsBtn:SetSize(24, 24)
    ttsBtn:SetPoint("RIGHT", headerCard, "RIGHT", -8, 0)
    Utils.SetBackdrop(ttsBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local ttsIcon = ttsBtn:CreateTexture(nil, "ARTWORK")
    ttsIcon:SetSize(14, 14)
    ttsIcon:SetPoint("CENTER", 0, 0)
    ttsIcon:SetTexture("Interface\\Common\\VoiceChat-Speaker")
    ttsBtn.Icon = ttsIcon
    ttsBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(IsGermanLocale() and "Händler & Gegenstand vorlesen (Spoken)" or "Read Vendor & Item Aloud (Spoken)", 1, 0.82, 0)
        GameTooltip:Show()
    end)
    ttsBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        GameTooltip:Hide()
    end)
    ttsBtn:SetScript("OnClick", function()
        if not Vendors.selectedItem then return end
        local VD = Prettier.VendorData
        local itemName = (VD and VD.GetLocalizedItemName and VD.GetLocalizedItemName(Vendors.selectedItem)) or Vendors.selectedItem.name or ""
        local v = Vendors.selectedVendor or (VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(Vendors.selectedItem.id, true))
        local text = itemName
        if v then
            local zName = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(v.zone)) or v.zone or ""
            local tName = (VD and VD.GetLocalizedTag and VD.GetLocalizedTag(v.tag)) or v.tag or ""
            text = string.format("%s. %s %s in %s.", itemName, v.name or "", tName, zName)
        end
        if _G.Spoken and _G.Spoken.Speak then
            _G.Spoken:Speak(text)
        elseif C_VoiceChat and C_VoiceChat.SpeakText then
            C_VoiceChat.SpeakText(0, text, Enum and Enum.VoiceTtsDestination and Enum.VoiceTtsDestination.LocalPlayback or 1, 0, 100)
        end
    end)
    headerCard.TTSBtn = ttsBtn

    -- ScrollFrame for Details
    local detailScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_VendorsDetailScroll", rightPanel, "UIPanelScrollFrameTemplate")
    detailScroll:SetPoint("TOPLEFT", headerCard, "BOTTOMLEFT", 2, -10)
    detailScroll:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 42)
    rightPanel.DetailScroll = detailScroll

    local detailScrollBar = detailScroll.ScrollBar or _G["AtlasLootJournal_Prettier_VendorsDetailScrollScrollBar"]
    if detailScrollBar then
        detailScroll.ScrollBar = detailScrollBar
        detailScrollBar.__prettierCustomAnchors = true
        detailScrollBar:ClearAllPoints()
        detailScrollBar:SetPoint("TOPRIGHT", detailScroll, "TOPRIGHT", 0, 0)
        detailScrollBar:SetPoint("BOTTOMRIGHT", detailScroll, "BOTTOMRIGHT", 0, 0)
        detailScrollBar:SetWidth(7)
        Utils.SkinScrollBar(detailScrollBar)
    end

    local detailChild = CreateFrame("Frame", nil, detailScroll)
    detailChild:SetSize(280, 320)
    detailScroll:SetScrollChild(detailChild)
    rightPanel.DetailChild = detailChild

    local detailText = detailChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detailText:SetPoint("TOPLEFT", detailChild, "TOPLEFT", 2, -2)
    detailText:SetWidth(276)
    detailText:SetJustifyH("LEFT")
    detailText:SetJustifyV("TOP")
    if detailText.SetSpacing then detailText:SetSpacing(3) end
    detailChild.Text = detailText

    -- Bottom Action Buttons ("Auf Weltkarte zeigen" & "Gebiets-Guide")
    local mapBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapBtn:SetSize(148, 26)
    mapBtn:SetPoint("BOTTOMLEFT", rightPanel, "BOTTOMLEFT", 8, 8)
    Utils.SetBackdrop(mapBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.10, 0.95 }, { 0.25, 0.80, 0.30, 0.85 })
    LayoutCenteredIconButton(mapBtn, "Interface\\Icons\\INV_Misc_Map_01", L.ShowOnMap or "Auf Weltkarte zeigen", 14, nil)
    mapBtn.label:SetTextColor(0.35, 1.0, 0.40, 1.0)
    mapBtn:SetScript("OnClick", function()
        if not Vendors.selectedItem then return end
        local VD = Prettier.VendorData
        local v = Vendors.selectedVendor or (VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(Vendors.selectedItem.id, true))
        if v then
            Vendors:MarkVendorOnMap(v, Vendors.selectedItem)
        end
    end)
    rightPanel.MapBtn = mapBtn

    local zoneBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    zoneBtn:SetSize(148, 26)
    zoneBtn:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 8)
    Utils.SetBackdrop(zoneBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
    LayoutCenteredIconButton(zoneBtn, "Interface\\Icons\\INV_Misc_Map02", L.ShowZoneGuide or "Gebiets-Guide", 14, nil)
    zoneBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    zoneBtn:SetScript("OnClick", function()
        if not Vendors.selectedItem or not Prettier.LevelZones then return end
        local VD = Prettier.VendorData
        local v = Vendors.selectedVendor or (VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(Vendors.selectedItem.id, true))
        if not v or not v.zone then return end
        local locZone = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(v.zone)) or v.zone
        if Prettier.PushNavHistory then
            Prettier:PushNavHistory({
                module = "Vendors",
                label = L.ModuleTitle or "Händler",
                subLabel = (VD and VD.GetLocalizedItemName and VD.GetLocalizedItemName(Vendors.selectedItem)) or Vendors.selectedItem.name,
                category = Vendors.activeCategory,
                faction = Vendors.activeFaction,
                reagentSearchText = Vendors.reagentSearchText,
                locationSearchText = Vendors.locationSearchText,
                selectedItem = Vendors.selectedItem,
                selectedVendor = Vendors.selectedVendor,
            })
        end
        Vendors:Hide()
        local cleanZone = locZone:gsub("%s*%b()", "")
        local meta = Prettier.Resources and Prettier.Resources:GetZoneMetadata(cleanZone)
        if meta then
            Prettier.LevelZones.selectedEntry = meta
        end
        Prettier.LevelZones:Show("zones")
        if not meta and Prettier.LevelZones.leftMainPanel and Prettier.LevelZones.leftMainPanel.searchBox then
            Prettier.LevelZones.leftMainPanel.searchBox:SetText(cleanZone)
        end
    end)
    rightPanel.ZoneBtn = zoneBtn

    leftPanel.Refresh = function() Vendors:RefreshList() end
    leftPanel.Clear = function() end
    return leftPanel
end

function Vendors:RenderRightDetailPanel()
    if not EnsureThemeRefs() then return end
    if not self.rightDetailPanel then
        self:Create()
    end
    local rightPanel = self.rightDetailPanel
    if not rightPanel then return end

    local L = GetVendorLocaleTable()
    local VD = Prettier.VendorData
    local item = self.selectedItem

    if rightPanel.MapBtn then
        LayoutCenteredIconButton(rightPanel.MapBtn, "Interface\\Icons\\INV_Misc_Map_01", L.ShowOnMap or "Auf Weltkarte zeigen", 14, nil)
        rightPanel.MapBtn.label:SetTextColor(0.35, 1.0, 0.40, 1.0)
    end
    if rightPanel.ZoneBtn then
        LayoutCenteredIconButton(rightPanel.ZoneBtn, "Interface\\Icons\\INV_Misc_Map02", L.ShowZoneGuide or "Gebiets-Guide", 14, nil)
        rightPanel.ZoneBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end

    if not item then
        rightPanel.HeaderCard.Icon:SetTexture("Interface\\Icons\\INV_Misc_Coin_01")
        rightPanel.HeaderCard.Title:SetText(L.ModuleTitle or "Händler")
        rightPanel.HeaderCard.SubTitle:SetText(L.ModuleSubtitle or "")
        rightPanel.DetailChild.Text:SetText("")
        rightPanel.DetailChild:SetHeight(100)
        return
    end

    local itemName = (VD and VD.GetLocalizedItemName and VD.GetLocalizedItemName(item)) or item.name or "Item"
    local catName = (VD and VD.GetLocalizedCategory and VD.GetLocalizedCategory(item.category)) or item.category or ""
    local priceStr = FormatMoneyString(item.price)

    rightPanel.HeaderCard.Icon:SetTexture(GetLiveItemIcon(item))
    rightPanel.HeaderCard.Title:SetText(itemName)
    rightPanel.HeaderCard.SubTitle:SetText(catName .. "  •  " .. priceStr)

    local bestVendor = (VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(item.id, true)) or (item.vendors and item.vendors[1])
    local activeVendor = self.selectedVendor or bestVendor

    local lines = {}
    lines[#lines + 1] = string.format("|cffffd100%s|r |cffffffff%s|r", L.DetailCategory or "Kategorie:", catName)
    lines[#lines + 1] = string.format("|cffffd100%s|r %s", L.DetailPrice or "Händlerpreis:", priceStr)

    -- Faction count breakdown
    local countA, countH, countN = 0, 0, 0
    for _, v in ipairs(item.vendors or {}) do
        if v.faction == "Alliance" then countA = countA + 1
        elseif v.faction == "Horde" then countH = countH + 1
        else countN = countN + 1 end
    end
    lines[#lines + 1] = string.format(
        "|cffffd100%s|r |cff4a9eff%s: %d|r  •  |cffff5050%s: %d|r  •  |cffffd100%s: %d|r",
        string.format(L.VendorsCount or "%d Verkäufer", #(item.vendors or {})),
        L.FactionAlliance or "Allianz", countA,
        L.FactionHorde or "Horde", countH,
        L.FactionNeutral or "Neutral", countN
    )

    if activeVendor then
        lines[#lines + 1] = " "
        local isBest = (bestVendor and activeVendor.name == bestVendor.name and activeVendor.zone == bestVendor.zone)
        local headerLabel = (self.selectedVendor and not isBest) and (L.DetailSelectedNPC or "Ausgewählter Händler:") or (L.DetailNearestNPC or "Nächster Händler (Empfohlen):")
        lines[#lines + 1] = "|cff00ccff" .. headerLabel .. "|r"

        local facColor = "|cffffd100"
        local facLabel = L.FactionNeutral or "Neutral"
        if activeVendor.faction == "Alliance" then
            facColor = "|cff4a9eff"
            facLabel = L.FactionAlliance or "Allianz"
        elseif activeVendor.faction == "Horde" then
            facColor = "|cffff5050"
            facLabel = L.FactionHorde or "Horde"
        end
        local locTag = (VD and VD.GetLocalizedTag and VD.GetLocalizedTag(activeVendor.tag)) or activeVendor.tag or ""
        local locZone = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(activeVendor.zone)) or activeVendor.zone or ""
        lines[#lines + 1] = string.format("• |cffffffff%s|r %s", activeVendor.name or "?", locTag ~= "" and ("|cff9a9a9a<" .. locTag .. ">|r") or "")
        lines[#lines + 1] = string.format("• |cffffd100%s|r |cff00ccff%s|r", L.DetailZone or "Gebiet:", locZone)
        if activeVendor.x and activeVendor.y and (activeVendor.x > 0 or activeVendor.y > 0) then
            lines[#lines + 1] = string.format("• |cffffd100%s|r |cffffffff%.1f, %.1f|r", L.DetailCoords or "Koordinaten:", activeVendor.x, activeVendor.y)
        end
        lines[#lines + 1] = string.format("• |cffffd100%s|r %s%s|r", L.DetailFaction or "Fraktion:", facColor, facLabel)
    end

    -- Crafting Professions & Recipes Usage
    lines[#lines + 1] = " "
    lines[#lines + 1] = "|cffffd100" .. (L.DetailUsedBy or "Used in Professions & Recipes:") .. "|r"
    if item.usedBy and #item.usedBy > 0 then
        local isDE = IsGermanLocale()
        for _, u in ipairs(item.usedBy) do
            local pInfo = VD and VD.ProfNames and VD.ProfNames[u.prof]
            local pName = (pInfo and (isDE and pInfo.deDE or ((_G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText and _G.AtlasLootJournal.TranslateText(pInfo.enUS)) or pInfo.enUS))) or u.prof
            local pIcon = (pInfo and pInfo.icon) or "Interface\\Icons\\Trade_BlackSmithing"
            lines[#lines + 1] = string.format("|T%s:14:14:0:0:64:64:5:59:5:59|t |cff00ccff%s|r |cff9a9a9a(%d)|r", pIcon, pName, u.count or #(u.recipes or {}))
            local shown = 0
            for _, r in ipairs(u.recipes or {}) do
                shown = shown + 1
                if shown <= 8 then
                    local rName = (VD and VD.GetLocalizedRecipeName and VD.GetLocalizedRecipeName(r)) or r.name or "?"
                    lines[#lines + 1] = string.format("   |cff888888[%s]|r |cffffffff%s|r |cffaaaaaa(%dx)|r", tostring(r.skill or "?"), rName, r.qty or 1)
                end
            end
            if (u.count or 0) > shown then
                lines[#lines + 1] = "   |cff888888" .. string.format(L.DetailRecipesMore or "... and %d more recipes", (u.count or 0) - shown) .. "|r"
            end
        end
    else
        lines[#lines + 1] = "|cffaaaaaa" .. (L.DetailNoRecipes or "Directly usable tool, class reagent, ammunition, or specialty item.") .. "|r"
    end

    local fullText = table.concat(lines, "\n")
    rightPanel.DetailChild.Text:SetText(fullText)
    local textH = rightPanel.DetailChild.Text:GetStringHeight() or 220
    local totalDetailH = math.max(120, textH + 16)
    rightPanel.DetailChild:SetHeight(totalDetailH)

    if rightPanel.DetailScroll then
        local visH = rightPanel.DetailScroll:GetHeight()
        if not visH or visH <= 10 then visH = 260 end
        Utils.UpdateScrollBar(rightPanel.DetailScroll, totalDetailH, visH)
    end
end

function Vendors:LayoutCategoryTabs()
    if not EnsureThemeRefs() then return end
    local panel = self.leftMainPanel
    if not panel or not panel.catTabs then return end
    for _, tab in ipairs(panel.catTabs) do
        LayoutCenteredIconButton(tab, CATEGORY_ICONS[tab.catId] or "Interface\\Icons\\INV_Misc_Coin_01", self:GetCategoryLabel(tab.catId), 13, nil)
        StyleTabButtonState(tab, self.activeCategory == tab.catId)
    end
end

function Vendors:UpdateCategoryTabsVisuals()
    if not EnsureThemeRefs() then return end
    local panel = self.leftMainPanel
    if not panel or not panel.catTabs then return end
    for _, tab in ipairs(panel.catTabs) do
        StyleTabButtonState(tab, self.activeCategory == tab.catId)
    end
end

function Vendors:UpdateFactionButtonsVisuals()
    if not EnsureThemeRefs() then return end
    local panel = self.leftMainPanel
    if not panel or not panel.facBtns then return end
    local L = GetVendorLocaleTable()
    if panel.FacLabel then
        panel.FacLabel:SetText(L.FilterFaction or "Fraktion:")
        panel.FacLabel:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    end
    for _, fBtn in ipairs(panel.facBtns) do
        local fDef = fBtn.facDef
        if fDef then
            LayoutCenteredIconButton(fBtn, fDef.icon, L[fDef.labelKey] or fDef.fallback, 12, fDef.coords)
        end
        StyleTabButtonState(fBtn, self.activeFaction == fBtn.facKey)
    end
    if panel.SearchReagent and panel.SearchReagent.Placeholder then
        panel.SearchReagent.Placeholder:SetText(L.SearchReagent or "Reagenz / Material suchen...")
    end
    if panel.SearchLocation and panel.SearchLocation.Placeholder then
        panel.SearchLocation.Placeholder:SetText(L.SearchLocation or "Standort / Händler suchen...")
    end
end

function Vendors:AcquireHeaderButton(index)
    EnsureThemeRefs()
    local panel = self.leftMainPanel
    local scrollChild = panel.ScrollChild
    local btn = self.headerButtons[index]
    if not btn then
        btn = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetHeight(34)

        local leftAccent = btn:CreateTexture(nil, "OVERLAY")
        leftAccent:SetWidth(3)
        leftAccent:SetPoint("TOPLEFT", btn, "TOPLEFT", 1, -1)
        leftAccent:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 1, 1)
        leftAccent:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        leftAccent:Hide()
        btn.LeftAccent = leftAccent

        -- Framed Item Icon + Dedicated IconHitBtn for Original Item Tooltip
        local iconHitBtn = CreateFrame("Button", nil, btn)
        iconHitBtn:SetSize(24, 24)
        iconHitBtn:SetPoint("LEFT", btn, "LEFT", 8, 0)
        iconHitBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        local icon = iconHitBtn:CreateTexture(nil, "ARTWORK")
        icon:SetAllPoints()
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        btn.Icon = icon
        btn.IconBorder = Utils.ApplyIconBorder(icon, nil, 24)
        btn.IconHitBtn = iconHitBtn

        iconHitBtn:SetScript("OnEnter", function(selfIconBtn)
            local parentBtn = selfIconBtn:GetParent()
            if parentBtn and parentBtn.itemData and parentBtn.itemData.id then
                GameTooltip:SetOwner(selfIconBtn, "ANCHOR_RIGHT")
                if GameTooltip.SetItemByID then
                    GameTooltip:SetItemByID(parentBtn.itemData.id)
                else
                    GameTooltip:SetHyperlink("item:" .. tostring(parentBtn.itemData.id))
                end
                GameTooltip:Show()
            end
        end)
        iconHitBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        iconHitBtn:SetScript("OnClick", function(selfIconBtn, mouseBtn)
            local parentBtn = selfIconBtn:GetParent()
            if IsShiftKeyDown() and parentBtn and parentBtn.itemData and parentBtn.itemData.id then
                local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
                local _, link = fnInfo and fnInfo(parentBtn.itemData.id) or nil, nil
                local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
                if link and editBox and editBox:IsShown() then
                    editBox:Insert(link)
                    return
                end
            end
            if parentBtn and parentBtn:GetScript("OnClick") then
                parentBtn:GetScript("OnClick")(parentBtn, mouseBtn)
            end
        end)

        local title = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        title:SetPoint("TOPLEFT", iconHitBtn, "TOPRIGHT", 9, 1)
        title:SetJustifyH("LEFT")
        title:SetWordWrap(false)
        btn.Title = title

        local subTitle = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        subTitle:SetPoint("BOTTOMLEFT", iconHitBtn, "BOTTOMRIGHT", 9, -1)
        subTitle:SetJustifyH("LEFT")
        subTitle:SetWordWrap(false)
        btn.SubTitle = subTitle

        -- Nearest-Vendor Pin Button (CraftBook's golden diamond "Waypoint-MapPin-Tracked", right of title/subTitle, vertically centered)
        local pinBtn = CreateFrame("Button", nil, btn)
        pinBtn:SetSize(18, 18)
        pinBtn:SetPoint("LEFT", iconHitBtn, "RIGHT", 120, 0)
        pinBtn:SetFrameLevel((btn:GetFrameLevel() or 5) + 5)
        local pinTex = pinBtn:CreateTexture(nil, "ARTWORK")
        pinTex:SetSize(16, 16)
        pinTex:SetPoint("CENTER", pinBtn, "CENTER", 0, 0)
        if C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo("Waypoint-MapPin-Tracked") then
            pinTex:SetAtlas("Waypoint-MapPin-Tracked")
        else
            pinTex:SetTexture("Interface\\Icons\\INV_Misc_Coin_01")
            pinTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
        pinBtn.Tex = pinTex

        local pinHl = pinBtn:CreateTexture(nil, "HIGHLIGHT")
        pinHl:SetAllPoints(pinBtn)
        pinHl:SetTexture("Interface\\Buttons\\UI-Common-MouseHilight")
        pinHl:SetBlendMode("ADD")
        pinBtn:SetScript("OnEnter", function(selfPin)
            local parentBtn = selfPin:GetParent()
            local itemData = parentBtn and parentBtn.itemData
            if not itemData then return end
            local VD = Prettier.VendorData
            local L = GetVendorLocaleTable()
            local bestV = VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(itemData.id, true)
            GameTooltip:SetOwner(selfPin, "ANCHOR_RIGHT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(L.NearestPinTooltip or "Nächsten Händler auf der Weltkarte markieren", 1, 0.82, 0)
            if bestV then
                local zName = (VD.GetLocalizedZone and VD.GetLocalizedZone(bestV.zone)) or bestV.zone or ""
                local coords = (bestV.x and bestV.y and (bestV.x > 0 or bestV.y > 0)) and string.format(" (%.1f, %.1f)", bestV.x, bestV.y) or ""
                GameTooltip:AddLine(string.format("%s — %s%s", bestV.name or "?", zName, coords), 0.25, 1, 0.45)
            end
            GameTooltip:Show()
        end)
        pinBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        pinBtn:SetScript("OnClick", function(selfPin)
            local parentBtn = selfPin:GetParent()
            local itemData = parentBtn and parentBtn.itemData
            if not itemData then return end
            local VD = Prettier.VendorData
            local bestV = VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(itemData.id, true)
            if bestV then
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                Vendors:SelectItem(itemData, bestV)
                Vendors:MarkVendorOnMap(bestV, itemData)
            end
        end)
        btn.PinBtn = pinBtn

        local priceText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        priceText:SetPoint("RIGHT", btn, "RIGHT", -28, 0)
        priceText:SetJustifyH("RIGHT")
        btn.PriceText = priceText

        local expandSign = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        expandSign:SetPoint("RIGHT", btn, "RIGHT", -10, 0)
        expandSign:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        btn.ExpandSign = expandSign

        btn:SetScript("OnEnter", function(selfBtn)
            EnsureThemeRefs()
            local isSel = (Vendors.selectedItem and selfBtn.itemData and Vendors.selectedItem.id == selfBtn.itemData.id)
            if not isSel then
                Utils.SetBackdrop(selfBtn, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            end
            ShowItemRowTooltip(selfBtn, selfBtn.itemData)
        end)
        btn:SetScript("OnLeave", function(selfBtn)
            EnsureThemeRefs()
            GameTooltip:Hide()
            local isSel = (Vendors.selectedItem and selfBtn.itemData and Vendors.selectedItem.id == selfBtn.itemData.id)
            if isSel then
                Utils.SetBackdrop(selfBtn, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
            else
                Utils.SetBackdrop(selfBtn, Media.Backdrops.Row, Colors.Element, Colors.Border)
            end
        end)
        btn:SetScript("OnClick", function(selfBtn)
            if not selfBtn.itemData then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local id = selfBtn.itemData.id
            Vendors.expandedItems[id] = not Vendors.expandedItems[id]
            local VD = Prettier.VendorData
            local bestV = VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(id, true)
            Vendors:SelectItem(selfBtn.itemData, bestV)
            Vendors:RefreshList()
        end)

        self.headerButtons[index] = btn
    end
    return btn
end

function Vendors:AcquireVendorButton(index)
    EnsureThemeRefs()
    local panel = self.leftMainPanel
    local scrollChild = panel.ScrollChild
    local btn = self.vendorButtons[index]
    if not btn then
        btn = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetHeight(23)

        local rightText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        rightText:SetPoint("RIGHT", btn, "RIGHT", -10, 0)
        rightText:SetJustifyH("RIGHT")
        rightText:SetWordWrap(false)
        btn.RightText = rightText

        local nearestPinTex = btn:CreateTexture(nil, "OVERLAY")
        nearestPinTex:SetSize(14, 14)
        nearestPinTex:SetPoint("RIGHT", rightText, "LEFT", -5, 0)
        if C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo("Waypoint-MapPin-Tracked") then
            nearestPinTex:SetAtlas("Waypoint-MapPin-Tracked")
        else
            nearestPinTex:SetTexture("Interface\\Icons\\INV_Misc_Coin_01")
            nearestPinTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
        nearestPinTex:Hide()
        btn.NearestPinTex = nearestPinTex

        local leftText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        leftText:SetPoint("LEFT", btn, "LEFT", 12, 0)
        leftText:SetPoint("RIGHT", nearestPinTex, "LEFT", -8, 0)
        leftText:SetJustifyH("LEFT")
        leftText:SetWordWrap(false)
        btn.LeftText = leftText

        btn:SetScript("OnEnter", function(selfBtn)
            EnsureThemeRefs()
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            local v = selfBtn.vendorData
            if not v then return end
            local VD = Prettier.VendorData
            local L = GetVendorLocaleTable()
            local locZone = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(v.zone)) or v.zone or ""
            local locTag = (VD and VD.GetLocalizedTag and VD.GetLocalizedTag(v.tag)) or v.tag or ""
            GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(v.name or "?", 1, 0.82, 0)
            if locTag ~= "" then
                GameTooltip:AddLine("<" .. locTag .. ">", 0.75, 0.75, 0.75)
            end
            GameTooltip:AddDoubleLine(L.DetailZone or "Gebiet:", locZone, 0.75, 0.75, 0.75, 0, 0.8, 1)
            if v.x and v.y and (v.x > 0 or v.y > 0) then
                GameTooltip:AddDoubleLine(L.DetailCoords or "Koordinaten:", string.format("%.1f, %.1f", v.x, v.y), 0.75, 0.75, 0.75, 1, 1, 1)
            end
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(L.RowTooltipHint or "|cffffd100Linksklick:|r Auf Karte markieren & Details  |cffffd100Shift-Klick:|r In Chat posten", 0.8, 0.8, 0.8, true)
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", function(selfBtn)
            GameTooltip:Hide()
            Vendors:ApplyVendorRowStyle(selfBtn)
        end)
        btn:SetScript("OnClick", function(selfBtn)
            if not selfBtn.vendorData or not selfBtn.itemData then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            if IsShiftKeyDown() then
                PostVendorToChat(selfBtn.vendorData, selfBtn.itemData)
                return
            end
            Vendors:SelectItem(selfBtn.itemData, selfBtn.vendorData)
            Vendors:MarkVendorOnMap(selfBtn.vendorData, selfBtn.itemData)
            Vendors:RefreshList()
        end)

        self.vendorButtons[index] = btn
    end
    return btn
end

function Vendors:ApplyVendorRowStyle(btn)
    if not btn or not btn.vendorData or not EnsureThemeRefs() then return end
    local isSelectedVendor = (self.selectedVendor and self.selectedItem and btn.itemData
        and self.selectedItem.id == btn.itemData.id
        and self.selectedVendor.name == btn.vendorData.name
        and self.selectedVendor.zone == btn.vendorData.zone)
    if isSelectedVendor then
        Utils.SetBackdrop(btn, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
    elseif btn.isBestVendor then
        Utils.SetBackdrop(btn, Media.Backdrops.Row, { 0.08, 0.19, 0.09, 0.88 }, { 0.22, 0.55, 0.25, 0.85 })
    else
        Utils.SetBackdrop(btn, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    end
end

function Vendors:RefreshList()
    if not EnsureThemeRefs() then return end
    local panel = self:Create()
    if not panel then return end

    local scrollChild = panel.ScrollChild

    for _, b in ipairs(self.headerButtons) do b:Hide() end
    for _, b in ipairs(self.vendorButtons) do b:Hide() end

    local L = GetVendorLocaleTable()
    local VD = Prettier.VendorData
    local filteredList, totalVendors = self:GetFilteredItemsAndVendors()

    panel.CountText:SetText(string.format(L.ItemsCount or "%d Waren (%d Verkäufer)", #filteredList, totalVendors))

    if #filteredList == 0 then
        panel.EmptyText:SetText(L.EmptyFilter or "Keine passenden Händlerwaren für diesen Filter gefunden.")
        panel.EmptyText:Show()
        scrollChild:SetHeight(120)
        Utils.UpdateScrollBar(panel.ScrollFrame, 120, 365)
        return
    end
    panel.EmptyText:Hide()

    -- Default selection if none or if current selection is not in the filtered list
    local selectedInFiltered = false
    if self.selectedItem then
        for _, entry in ipairs(filteredList) do
            if entry.item and entry.item.id == self.selectedItem.id then
                selectedInFiltered = true
                break
            end
        end
    end
    if not selectedInFiltered then
        local first = filteredList[1].item
        local bestV = VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(first.id, true)
        self.selectedItem = first
        self.selectedVendor = bestV
        self:RenderRightDetailPanel()
    end

    local hasLocationFilter = (self.locationSearchText and self.locationSearchText:gsub("%s+", "") ~= "")
    local yOffset = 0
    local hIdx = 0
    local vIdx = 0

    for _, entry in ipairs(filteredList) do
        local itemData = entry.item
        local vList = entry.vendors
        hIdx = hIdx + 1
        local hBtn = self:AcquireHeaderButton(hIdx)
        hBtn.itemData = itemData
        hBtn.filteredVendors = vList
        hBtn:ClearAllPoints()
        hBtn:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, yOffset)

        local isSelected = (self.selectedItem and self.selectedItem.id == itemData.id)
        local isExpanded = self.expandedItems[itemData.id] or (hasLocationFilter and #filteredList <= 25)

        if isSelected then
            Utils.SetBackdrop(hBtn, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
            hBtn.LeftAccent:Show()
            hBtn.Title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        else
            Utils.SetBackdrop(hBtn, Media.Backdrops.Row, Colors.Element, Colors.Border)
            hBtn.LeftAccent:Hide()
            hBtn.Title:SetTextColor(1, 1, 1, 1)
        end

        hBtn.Icon:SetTexture(GetLiveItemIcon(itemData))
        local itemName = (VD and VD.GetLocalizedItemName and VD.GetLocalizedItemName(itemData)) or itemData.name or "Item"
        hBtn.Title:SetWidth(0)
        hBtn.Title:SetText(itemName)

        local vCountStr = (#vList == 1) and (L.VendorsCountSingle or "1 Verkäufer") or string.format(L.VendorsCount or "%d Verkäufer", #vList)
        hBtn.SubTitle:SetWidth(0)
        hBtn.SubTitle:SetText("|cffffd100" .. vCountStr .. "|r")

        local titleW = hBtn.Title:GetStringWidth() or 80
        local subW = hBtn.SubTitle:GetStringWidth() or 60
        local maxAllowedW = 300
        if titleW > maxAllowedW then
            hBtn.Title:SetWidth(maxAllowedW)
            titleW = maxAllowedW
        end
        local blockW = math.max(titleW, subW)
        if hBtn.PinBtn then
            hBtn.PinBtn:ClearAllPoints()
            hBtn.PinBtn:SetPoint("LEFT", hBtn.IconHitBtn, "RIGHT", 9 + blockW + 8, 0)
        end

        hBtn.PriceText:SetText(FormatMoneyString(itemData.price))
        hBtn.ExpandSign:SetText(isExpanded and "—" or "+")
        hBtn:Show()

        yOffset = yOffset - 36

        if isExpanded then
            local bestV = VD and VD.GetBestVendorForPlayer and VD.GetBestVendorForPlayer(itemData.id, true)
            for _, v in ipairs(vList) do
                vIdx = vIdx + 1
                local vBtn = self:AcquireVendorButton(vIdx)
                vBtn.itemData = itemData
                vBtn.vendorData = v
                vBtn.isBestVendor = (bestV and v.name == bestV.name and v.zone == bestV.zone) and true or false
                vBtn:ClearAllPoints()
                vBtn:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 8, yOffset)

                local facPrefix = "|cffffd100[" .. (L.FactionNeutral or "Neutral") .. "]|r "
                if v.faction == "Alliance" then
                    facPrefix = "|cff4a9eff[" .. (L.FactionAlliance or "Allianz") .. "]|r "
                elseif v.faction == "Horde" then
                    facPrefix = "|cffff5050[" .. (L.FactionHorde or "Horde") .. "]|r "
                end

                local locTag = (VD and VD.GetLocalizedTag and VD.GetLocalizedTag(v.tag)) or v.tag or ""
                local tagStr = (locTag ~= "") and (" |cff9a9a9a<" .. locTag .. ">|r") or ""
                vBtn.LeftText:SetText(facPrefix .. "|cffffffff" .. (v.name or "?") .. "|r" .. tagStr)

                local locZone = (VD and VD.GetLocalizedZone and VD.GetLocalizedZone(v.zone)) or v.zone or ""
                vBtn.RightText:SetText("|cff00ccff" .. locZone .. "|r")
                if vBtn.NearestPinTex then
                    if vBtn.isBestVendor then
                        vBtn.NearestPinTex:Show()
                    else
                        vBtn.NearestPinTex:Hide()
                    end
                end

                self:ApplyVendorRowStyle(vBtn)
                vBtn:Show()
                yOffset = yOffset - 24
            end
            yOffset = yOffset - 4
        end
    end

    local totalHeight = math.max(100, math.abs(yOffset) + 12)
    scrollChild:SetHeight(totalHeight)

    local visibleH = panel.ScrollFrame and panel.ScrollFrame:GetHeight()
    if not visibleH or visibleH <= 10 then visibleH = 365 end
    local needsScroll = Utils.UpdateScrollBar(panel.ScrollFrame, totalHeight, visibleH)
    local availW = (panel.ScrollFrame and panel.ScrollFrame:GetWidth()) or 0
    if availW <= 100 then availW = 504 end
    availW = math.floor(availW)
    local finalWidth = needsScroll and (availW - 12) or availW
    scrollChild:SetWidth(finalWidth)

    for i = 1, hIdx do
        if self.headerButtons[i] then
            self.headerButtons[i]:SetWidth(finalWidth)
        end
    end
    for i = 1, vIdx do
        if self.vendorButtons[i] then
            self.vendorButtons[i]:SetWidth(finalWidth - 8)
        end
    end
end

function Vendors:GetHeaderTitle()
    local L = GetVendorLocaleTable()
    local catLabel = self:GetCategoryLabel(self.activeCategory or "all")
    return string.format("|cffffd100%s|r  |cff888888—  %s|r", L.ModuleTitle or "Händler", catLabel)
end

function Vendors:UpdateHeaderTitle()
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if not contentFrame or not contentFrame.title then return end
    contentFrame.title:SetText(self:GetHeaderTitle())
end

function Vendors:IsShown()
    return (self.leftMainPanel and self.leftMainPanel:IsShown()) or false
end

function Vendors:Show(optionalCategory)
    if not EnsureThemeRefs() then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    -- Hide other custom modules first
    if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
        Prettier.LevelZones:Hide()
    end
    if Prettier.Resources and Prettier.Resources:IsShown() then
        Prettier.Resources:Hide()
    end
    if Prettier.Trainers and Prettier.Trainers:IsShown() then
        Prettier.Trainers:Hide()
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

    if self.Init then
        self:Init()
    end
    local leftPanel = self:Create()
    if not leftPanel or not self.rightDetailPanel then return end

    if optionalCategory and optionalCategory ~= "" then
        self.activeCategory = optionalCategory
    elseif not self.activeCategory then
        self.activeCategory = "all"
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

    self:LayoutCategoryTabs()
    self:UpdateFactionButtonsVisuals()
    self:RefreshList()
    self:RenderRightDetailPanel()

    if Prettier.SyncVendorsSubDropDown then
        Prettier:SyncVendorsSubDropDown(self.activeCategory)
    end
    if Prettier.UpdateNavBackButton then
        Prettier:UpdateNavBackButton()
    end
end

function Vendors:Hide()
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

function Vendors:RefreshLocale()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    self:LayoutCategoryTabs()
    self:UpdateFactionButtonsVisuals()
    if self:IsShown() then
        self:UpdateHeaderTitle()
        self:RefreshList()
        self:RenderRightDetailPanel()
    end
end

function Vendors:RefreshTheme()
    if not EnsureThemeRefs() then return end
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    self:LayoutCategoryTabs()
    self:UpdateFactionButtonsVisuals()
    if self.scrollFrame and self.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.scrollFrame.ScrollBar)
    end
    if self.rightDetailPanel.DetailScroll and self.rightDetailPanel.DetailScroll.ScrollBar then
        Utils.SkinScrollBar(self.rightDetailPanel.DetailScroll.ScrollBar)
    end
    if self:IsShown() then
        self:RefreshList()
        self:RenderRightDetailPanel()
    end
end

function Prettier:SkinVendors()
    if Prettier.Vendors then
        Prettier.Vendors:Init()
        Prettier.Vendors:Create()
        Prettier.Vendors:RefreshTheme()
    end
end

-- =========================================================================
-- Live Merchant Auto-Scanner (MERCHANT_SHOW / MERCHANT_UPDATE)
-- =========================================================================
local function MergeExternalScannedVendors(sourceTable)
    local VD = Prettier.VendorData
    if not sourceTable or not VD or not VD.items then return end
    local excluded = { [2319] = true, [785] = true }
    for itemID, scannedItem in pairs(sourceTable) do
        if not excluded[itemID] and VD.items[itemID] and scannedItem.vendors then
            local liveItem = VD.items[itemID]
            for _, sv in ipairs(scannedItem.vendors) do
                local exists = false
                for _, lv in ipairs(liveItem.vendors) do
                    if string.lower(lv.name or "") == string.lower(sv.name or "")
                        and string.lower(lv.zone or "") == string.lower(sv.zone or "") then
                        exists = true
                        if (not lv.x or lv.x == 0) and sv.x and sv.x > 0 then
                            lv.x = sv.x
                            lv.y = sv.y
                        end
                        break
                    end
                end
                if not exists then
                    liveItem.vendors[#liveItem.vendors + 1] = sv
                end
            end
        end
    end
end

function Vendors:Init()
    if self.__scannerInitialized then return end
    self.__scannerInitialized = true

    if _G.STBU_CraftBookDB and _G.STBU_CraftBookDB.scannedVendors then
        MergeExternalScannedVendors(_G.STBU_CraftBookDB.scannedVendors)
    end
    if _G.AtlasLoot_Prettier_StandaloneDB and _G.AtlasLoot_Prettier_StandaloneDB.scannedVendors then
        MergeExternalScannedVendors(_G.AtlasLoot_Prettier_StandaloneDB.scannedVendors)
    end

    local scanner = CreateFrame("Frame")
    scanner:RegisterEvent("PLAYER_LOGIN")
    scanner:RegisterEvent("MERCHANT_SHOW")
    scanner:SetScript("OnEvent", function(_, event)
        if event == "PLAYER_LOGIN" then
            if _G.STBU_CraftBookDB and _G.STBU_CraftBookDB.scannedVendors then
                MergeExternalScannedVendors(_G.STBU_CraftBookDB.scannedVendors)
            end
            if _G.AtlasLoot_Prettier_StandaloneDB and _G.AtlasLoot_Prettier_StandaloneDB.scannedVendors then
                MergeExternalScannedVendors(_G.AtlasLoot_Prettier_StandaloneDB.scannedVendors)
            end
        elseif event == "MERCHANT_SHOW" then
            if C_Timer and C_Timer.After then
                C_Timer.After(0.25, function()
                    Vendors:ScanCurrentMerchant()
                end)
            end
        end
    end)
end

function Vendors:ScanCurrentMerchant()
    local VD = Prettier.VendorData
    if not VD or not VD.items or not MerchantFrame or not MerchantFrame:IsShown() then return end
    local npcName = UnitName("npc") or UnitName("target")
    if not npcName or npcName == "" then return end

    local numItems = (C_MerchantFrame and C_MerchantFrame.GetNumItems and C_MerchantFrame.GetNumItems())
        or (GetMerchantNumItems and GetMerchantNumItems()) or 0
    if numItems <= 0 then return end

    local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    local zone = (GetZoneText and GetZoneText()) or "Unknown"
    local x, y = 0, 0
    if mapID and C_Map then
        if C_Map.GetMapInfo then
            local info = C_Map.GetMapInfo(mapID)
            if info and info.name then zone = info.name end
        end
        if C_Map.GetPlayerMapPosition then
            local ok, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
            if ok and pos and pos.x and pos.y and (pos.x > 0 or pos.y > 0) then
                x = math.floor(pos.x * 1000 + 0.5) / 10
                y = math.floor(pos.y * 1000 + 0.5) / 10
            end
        end
    end
    if VD.zoneTranslationsDE and VD.zoneTranslationsDE[zone] then
        zone = VD.zoneTranslationsDE[zone]
    end

    local fac = UnitFactionGroup("npc") or UnitFactionGroup("target")
    local reaction = UnitReaction("player", "npc") or UnitReaction("player", "target") or 5
    local faction = (fac == "Alliance" or fac == "Horde") and (reaction >= 5 and fac or "Neutral") or "Neutral"

    local addedAny = false
    for i = 1, numItems do
        local link = (C_MerchantFrame and C_MerchantFrame.GetItemLink and C_MerchantFrame.GetItemLink(i))
            or (GetMerchantItemLink and GetMerchantItemLink(i))
        local itemID = link and tonumber(link:match("item:(%d+)"))
        if itemID and VD.items[itemID] then
            local numAvail = -1
            if C_MerchantFrame and C_MerchantFrame.GetItemInfo then
                local info = C_MerchantFrame.GetItemInfo(i)
                if info and info.numAvailable ~= nil then numAvail = info.numAvailable end
            elseif GetMerchantItemInfo then
                local _, _, _, _, lAvail = GetMerchantItemInfo(i)
                if lAvail ~= nil then numAvail = lAvail end
            end
            if numAvail == -1 or (VD.IsStandardVendorReagent and VD.IsStandardVendorReagent(itemID)) then
                local liveItem = VD.items[itemID]
                local exists = false
                for _, lv in ipairs(liveItem.vendors) do
                    if string.lower(lv.name or "") == string.lower(npcName)
                        and string.lower(lv.zone or "") == string.lower(zone) then
                        exists = true
                        if (not lv.x or lv.x == 0) and x > 0 then
                            lv.x = x
                            lv.y = y
                        end
                        break
                    end
                end
                if not exists then
                    local newEntry = {
                        name = npcName,
                        zone = zone,
                        x = x,
                        y = y,
                        faction = faction,
                        tag = "Handwerkswaren",
                    }
                    liveItem.vendors[#liveItem.vendors + 1] = newEntry
                    _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
                    _G.AtlasLoot_Prettier_StandaloneDB.scannedVendors = _G.AtlasLoot_Prettier_StandaloneDB.scannedVendors or {}
                    _G.AtlasLoot_Prettier_StandaloneDB.scannedVendors[itemID] = _G.AtlasLoot_Prettier_StandaloneDB.scannedVendors[itemID] or { vendors = {} }
                    table.insert(_G.AtlasLoot_Prettier_StandaloneDB.scannedVendors[itemID].vendors, newEntry)
                    addedAny = true
                end
            end
        end
    end

    if addedAny and self:IsShown() then
        self:RefreshList()
        self:RenderRightDetailPanel()
    end
end
