-- Atlasloot Classic Forever Prettier - Dungeon & Raid Quest View (Right Quest List over Bosses + Left Full Details)
local addonName, Prettier = ...
if Prettier.QuestFrame then return end
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local QuestFrame = {}
Prettier.QuestFrame = QuestFrame

local QUALITY_HEX = {
    [0] = "ff9d9d9d",
    [1] = "ffffffff",
    [2] = "ff1eff00",
    [3] = "ff0070dd",
    [4] = "ffa335ee",
    [5] = "ffff8000",
}

-- Crisp inline Blizzard textures (never rely on Unicode font glyphs that render as boxes in FRIZQT__.TTF)
local ICON_COMPLETED = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t"
local ICON_IN_LOG    = "|TInterface\\GossipFrame\\ActiveQuestIcon:12:12:0:0|t"
local ICON_AVAILABLE = "|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t"
local ICON_LOCKED    = "|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0:64:64:0:64:0:64:255:140:50|t"
local ICON_BULLET    = "|TInterface\\COMMON\\Indicator-Yellow:10:10:0:0|t"

local function ShowQuestLegendTooltip(owner, anchor)
    local Loc = Prettier.L or {}
    GameTooltip:SetOwner(owner, anchor or "ANCHOR_TOP")
    GameTooltip:SetText(Loc.QuestLegendTitle or "Quest Status & Symbols (Legend)", 1.0, 0.82, 0.0)
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(ICON_COMPLETED .. "  " .. (Loc.QuestLegendCompleted or "|cff2ecc71Completed / Done|r — Already turned in"), 0.88, 0.88, 0.88, true)
    GameTooltip:AddLine(ICON_IN_LOG .. "  " .. (Loc.QuestLegendReady or "|cff45f57aReady|r — In Quest Log & ready to turn in"), 0.88, 0.88, 0.88, true)
    GameTooltip:AddLine(ICON_IN_LOG .. "  " .. (Loc.QuestLegendInLog or "|cff45d9ffIn Log|r — Active in your Quest Log"), 0.88, 0.88, 0.88, true)
    GameTooltip:AddLine(ICON_AVAILABLE .. "  " .. (Loc.QuestLegendAvailable or "|cffffd100Available / Open|r — Ready to accept"), 0.88, 0.88, 0.88, true)
    GameTooltip:AddLine(ICON_LOCKED .. "  " .. (Loc.QuestLegendLocked or "|cffff9933Prereq / Locked|r — Earlier chain quest(s) required"), 0.88, 0.88, 0.88, true)
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(Loc.QuestLegendChainHint or "|cffffd1007/7 (Step 7/7):|r Position in the quest chain, NOT completed count.\n|cffffd100(0/15):|r Number of completed instance quests.", 0.78, 0.82, 0.88, true)
    GameTooltip:Show()
end

local function SafeSetFont(fs, size, flags)
    if not fs or not fs.SetFont then return end
    local fontPath = (fs.GetFont and fs:GetFont()) or Media.FONT_DEFAULT or _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    if flags and flags ~= "" then
        pcall(fs.SetFont, fs, fontPath, size or 11, flags)
    else
        pcall(fs.SetFont, fs, fontPath, size or 11)
    end
end

local function FormatMoneyString(copper)
    copper = tonumber(copper) or 0
    if copper <= 0 then return nil end
    if _G.GetCoinTextureString then
        local ok, str = pcall(_G.GetCoinTextureString, copper)
        if ok and str and str ~= "" then return str end
    end
    local gold = math.floor(copper / 10000)
    local silver = math.floor((copper % 10000) / 100)
    local remCopper = copper % 100
    local parts = {}
    if gold > 0 then parts[#parts + 1] = string.format("|cffffd700%dg|r", gold) end
    if silver > 0 then parts[#parts + 1] = string.format("|cffc7c7cf%ds|r", silver) end
    if remCopper > 0 then parts[#parts + 1] = string.format("|cffeda55f%dc|r", remCopper) end
    return table.concat(parts, " ")
end

-- =========================================================================
-- 0. Clean Scrollbar Helper (Positioned at outer right edge & auto-hidden when not needed)
-- =========================================================================
local function SetupQuestScrollBar(scrollFrame, containerFrame, topAnchorFrame)
    if not scrollFrame then return end
    local scrollbar = scrollFrame.ScrollBar or (scrollFrame:GetName() and _G[scrollFrame:GetName() .. "ScrollBar"])
    if not scrollbar then return end
    scrollFrame.ScrollBar = scrollbar
    scrollbar.__prettierCustomAnchors = true

    scrollbar:ClearAllPoints()
    if topAnchorFrame then
        scrollbar:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", -1, -2)
        scrollbar:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", -1, 2)
        scrollbar:SetWidth(6)
    else
        scrollbar:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", -1, -2)
        scrollbar:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", -1, 2)
        scrollbar:SetWidth(7)
    end

    Utils.SkinScrollBar(scrollbar)
end

local function UpdateQuestScrollBar(scrollFrame, contentHeight, visibleHeight)
    if not scrollFrame then return false end
    return Utils.UpdateScrollBar(scrollFrame, contentHeight, visibleHeight)
end

-- Helper to completely hide underlying Boss List (prevents boss names & coin icons from bleeding through)
local function SetUnderlyingBossListHidden(isHidden)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.boss or not mainFrame.boss.frame then return end
    local bossFrame = mainFrame.boss.frame

    if not mainFrame.boss.__prettierQuestAlphaHooked then
        mainFrame.boss.__prettierQuestAlphaHooked = true
        if mainFrame.boss.Update then
            hooksecurefunc(mainFrame.boss, "Update", function()
                if QuestFrame:IsShown() and mainFrame.boss and mainFrame.boss.frame then
                    mainFrame.boss.frame:SetAlpha(0)
                end
            end)
        end
    end

    if isHidden then
        bossFrame:SetAlpha(0)
    else
        bossFrame:SetAlpha(1)
    end
end

-- =========================================================================
-- 1. Standalone World Map Quest Pin System
-- =========================================================================
local worldMapPin = nil

local function EnsureWorldMapPin()
    if worldMapPin then return worldMapPin end
    if not _G.WorldMapFrame then return nil end

    local canvas = (_G.WorldMapFrame.GetCanvas and _G.WorldMapFrame:GetCanvas())
        or (_G.WorldMapFrame.ScrollContainer and _G.WorldMapFrame.ScrollContainer.Child)
        or _G.WorldMapFrame

    local pin = CreateFrame("Button", "AtlasLootJournal_Prettier_WorldMapQuestPin", canvas)
    pin:SetSize(32, 32)
    pin:SetFrameStrata("HIGH")
    pin:SetFrameLevel(2000)
    pin:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    pin:Hide()

    local pulse = pin:CreateTexture(nil, "BACKGROUND")
    pulse:SetSize(40, 40)
    pulse:SetPoint("CENTER", pin, "CENTER", 0, 0)
    pulse:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    pulse:SetTexCoord(0, 0.6, 0, 0.6)
    pulse:SetBlendMode("ADD")
    pulse:SetVertexColor(1.0, 0.85, 0.15, 0.85)
    pin.pulse = pulse

    local bg = pin:CreateTexture(nil, "BORDER")
    bg:SetSize(24, 24)
    bg:SetPoint("CENTER", pin, "CENTER", 0, 0)
    bg:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
    bg:SetVertexColor(0.06, 0.06, 0.09, 0.94)
    pin.bg = bg

    local border = pin:CreateTexture(nil, "ARTWORK", nil, 2)
    border:SetSize(36, 36)
    border:SetPoint("CENTER", pin, "CENTER", 0, 0)
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetTexCoord(0, 0.6, 0, 0.6)
    pin.border = border

    local icon = pin:CreateTexture(nil, "OVERLAY", nil, 2)
    icon:SetSize(16, 16)
    icon:SetPoint("CENTER", pin, "CENTER", 0, 0)
    icon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
    pin.icon = icon

    local labelPill = CreateFrame("Frame", nil, pin, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    Utils.SetBackdrop(labelPill, Media.Backdrops.Small, { 0.06, 0.06, 0.09, 0.92 }, Colors.Border)
    pin.labelBg = labelPill

    local label = labelPill:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("TOP", pin, "BOTTOM", 0, -4)
    SafeSetFont(label, 11, "OUTLINE")
    label:SetTextColor(1.0, 0.85, 0.15, 1.0)
    pin.label = label

    labelPill:SetPoint("TOPLEFT", label, "TOPLEFT", -6, 3)
    labelPill:SetPoint("BOTTOMRIGHT", label, "BOTTOMRIGHT", 6, -3)

    local elapsedAcc = 0
    pin:SetScript("OnUpdate", function(self, elapsed)
        elapsedAcc = elapsedAcc + (elapsed or 0.016)
        local scale = 1.0 + 0.14 * math.sin(elapsedAcc * 5.0)
        self.pulse:SetSize(38 * scale, 38 * scale)
        self.pulse:SetAlpha(0.55 + 0.35 * math.sin(elapsedAcc * 5.0))

        if self.targetMapID and _G.WorldMapFrame and _G.WorldMapFrame.GetMapID then
            local curMapID = _G.WorldMapFrame:GetMapID()
            if curMapID ~= self.targetMapID then
                self.pulse:Hide()
                self.bg:Hide()
                self.border:Hide()
                self.icon:Hide()
                self.label:Hide()
                self.labelBg:Hide()
                return
            else
                self.pulse:Show()
                self.bg:Show()
                self.border:Show()
                self.icon:Show()
                self.label:Show()
                self.labelBg:Show()
            end
        end

        local parentCanvas = self:GetParent()
        if parentCanvas and self.normX and self.normY then
            local w = parentCanvas:GetWidth() or 0
            local h = parentCanvas:GetHeight() or 0
            if w > 10 and h > 10 then
                self:ClearAllPoints()
                self:SetPoint("CENTER", parentCanvas, "TOPLEFT", self.normX * w, -self.normY * h)
            end
        end
    end)

    pin:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.questTitle or (Prettier.L and Prettier.L.Quests) or "Quest", 1, 0.82, 0)
        if self.npcLabel and self.npcLabel ~= "" then
            GameTooltip:AddLine(self.npcLabel, 0.95, 0.95, 0.95, true)
        end
        if self.zoneLabel and self.zoneLabel ~= "" then
            GameTooltip:AddLine(self.zoneLabel, 0.65, 0.85, 1.0, true)
        end
        if self.turnInLabel and self.turnInLabel ~= "" then
            local L = Prettier.L or {}
            GameTooltip:AddLine((L.QuestTurnInAt or "Turn in:") .. " " .. self.turnInLabel, 0.75, 0.95, 0.75, true)
        end
        local L = Prettier.L or {}
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L.QuestMapPinRightClickRemove or "Right-Click: Remove marker", 0.65, 0.65, 0.65)
        GameTooltip:Show()
    end)
    pin:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
    pin:SetScript("OnClick", function(self, button)
        if button == "RightButton" then
            self:Hide()
            GameTooltip:Hide()
        end
    end)

    worldMapPin = pin
    return pin
end

function QuestFrame:ShowLocationOnWorldMap(loc, questTitle, turnInText, isTurnInPin)
    if not loc or not loc.mapID or not loc.x or not loc.y then return end
    local L = Prettier.L or {}
    local QuestData = Prettier.QuestData

    local rawLabel = loc.label or ""
    local rawZone = loc.zone or ""
    local rawSubzone = loc.subzone or ""
    if QuestData and QuestData.LocalizeFreeText then
        rawLabel = QuestData:LocalizeFreeText(rawLabel)
        rawZone = QuestData:LocalizeFreeText(rawZone)
        rawSubzone = QuestData:LocalizeFreeText(rawSubzone)
    end

    local mainFrame = _G["AtlasLootJournal_GUI-Frame"]
    if mainFrame and mainFrame.GetFrameStrata and mainFrame:GetFrameStrata() == "DIALOG" then
        mainFrame:SetFrameStrata("MEDIUM")
        if Prettier.SkinMainFrame then
            Prettier:SkinMainFrame()
        end
    end

    if Prettier.WorldMapDungeon and Prettier.WorldMapDungeon.SwitchToWorldMap then
        Prettier.WorldMapDungeon:SwitchToWorldMap()
    end

    if _G.C_Map and _G.C_Map.OpenWorldMap then
        pcall(_G.C_Map.OpenWorldMap, loc.mapID)
    elseif _G.OpenWorldMap then
        pcall(_G.OpenWorldMap, loc.mapID)
    elseif _G.ToggleWorldMap then
        if not (_G.WorldMapFrame and _G.WorldMapFrame:IsShown()) then
            pcall(_G.ToggleWorldMap)
        end
    end

    if _G.WorldMapFrame then
        if not _G.WorldMapFrame:IsShown() and _G.ShowUIPanel then
            pcall(_G.ShowUIPanel, _G.WorldMapFrame)
        end
        if _G.WorldMapFrame.SetMapID then
            pcall(_G.WorldMapFrame.SetMapID, _G.WorldMapFrame, loc.mapID)
        end
        if _G.WorldMapFrame.Raise then
            pcall(_G.WorldMapFrame.Raise, _G.WorldMapFrame)
        end
    end

    local pin = EnsureWorldMapPin()
    if pin then
        local canvas = (_G.WorldMapFrame and _G.WorldMapFrame.GetCanvas and _G.WorldMapFrame:GetCanvas())
            or (_G.WorldMapFrame and _G.WorldMapFrame.ScrollContainer and _G.WorldMapFrame.ScrollContainer.Child)
            or _G.WorldMapFrame
        if canvas and pin:GetParent() ~= canvas then
            pin:SetParent(canvas)
        end

        local rawX = tonumber(loc.x) or 0.5
        local rawY = tonumber(loc.y) or 0.5
        local normX = (rawX > 1.0) and (rawX / 100.0) or rawX
        local normY = (rawY > 1.0) and (rawY / 100.0) or rawY
        local pctX  = normX * 100.0
        local pctY  = normY * 100.0

        pin.targetMapID = loc.mapID
        pin.normX = normX
        pin.normY = normY
        pin.questTitle = questTitle or rawLabel
        pin.npcLabel = rawLabel
        pin.turnInLabel = turnInText

        local zoneStr = rawZone
        if rawSubzone and rawSubzone ~= "" and rawSubzone ~= rawZone then
            zoneStr = (zoneStr ~= "" and (zoneStr .. " - " .. rawSubzone)) or rawSubzone
        end
        zoneStr = string.format("%s (%.1f, %.1f)", zoneStr ~= "" and zoneStr or "Map", pctX, pctY)
        pin.zoneLabel = zoneStr

        pin.icon:SetTexCoord(0, 1, 0, 1)
        if loc.markerType == "dungeon" then
            local ok = pin.icon.SetAtlas and pcall(pin.icon.SetAtlas, pin.icon, "Dungeon", false)
            if not ok then
                pin.icon:SetTexture("Interface\\Minimap\\POIIcons")
                pin.icon:SetTexCoord(0, 0.125, 0, 0.125)
            end
        elseif isTurnInPin then
            pin.icon:SetTexture("Interface\\GossipFrame\\ActiveQuestIcon")
        else
            pin.icon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
        end

        pin.label:SetText(questTitle or rawLabel or "Quest")
        pin:Show()
    end

    local rawX = tonumber(loc.x) or 0.5
    local rawY = tonumber(loc.y) or 0.5
    local pctX = (rawX > 1.0) and rawX or (rawX * 100.0)
    local pctY = (rawY > 1.0) and rawY or (rawY * 100.0)
    local chatLocation = rawLabel ~= "" and rawLabel or (questTitle or "Quest")
    if rawZone ~= "" then
        chatLocation = chatLocation .. " - " .. rawZone
    end
    chatLocation = string.format("%s (%.1f, %.1f)", chatLocation, pctX, pctY)
    local msgFmt = L.QuestMapMarkedChat or "|cff00ccff[AtlasLoot Prettier]|r Quest marker placed on World Map: |cffffd100%s|r"
    print(string.format(msgFmt, chatLocation))
end

-- =========================================================================
-- 2. Wishlist Badge & Item Card Helpers for Quest Rewards
-- =========================================================================
local function UpdateRewardCardBadges(card)
    if not card or not card.icon then return end
    local itemID = card.ItemID
    local Wishlist = Prettier.Wishlist
    if itemID and Wishlist and card:IsShown() then
        if Wishlist:IsItemInWishlist(itemID) then
            card.wishStar:Show()
            local _, isOwned = Wishlist:GetItemOwnership(itemID)
            if isOwned then
                card.ownedCheck:Show()
            else
                card.ownedCheck:Hide()
            end
        else
            card.wishStar:Hide()
            card.ownedCheck:Hide()
        end
    else
        card.wishStar:Hide()
        card.ownedCheck:Hide()
    end
end

local function PopulateRewardCardItem(card, itemEntry, fallbackText)
    local itemID, fallbackName, fallbackQuality, extraSubText
    if type(itemEntry) == "table" then
        itemID = tonumber(itemEntry[1] or itemEntry.id)
        fallbackName = itemEntry[2] or itemEntry.name
        fallbackQuality = tonumber(itemEntry[3] or itemEntry.quality)
        if type(itemEntry[4]) == "string" then
            extraSubText = itemEntry[4]
        elseif type(itemEntry[5]) == "string" then
            extraSubText = itemEntry[5]
        end
    else
        itemID = tonumber(itemEntry)
    end
    if itemID and itemID <= 0 then itemID = nil end
    if Prettier.QuestData and Prettier.QuestData.LocalizeFreeText then
        if extraSubText and extraSubText ~= "" then
            extraSubText = Prettier.QuestData:LocalizeFreeText(extraSubText)
        end
        if fallbackName and fallbackName ~= "" then
            fallbackName = Prettier.QuestData:LocalizeFreeText(fallbackName)
        end
    end

    card.ItemID = itemID
    card.ItemString = itemID and ("item:" .. tostring(itemID)) or nil

    if not itemID then
        card.icon:SetTexture("Interface\\Icons\\INV_Misc_Note_01")
        Utils.CropIcon(card.icon)
        card.name:SetText(fallbackName or fallbackText or "")
        card.name:SetTextColor(0.95, 0.88, 0.65, 1.0)
        card.subText:SetText(extraSubText or "")
        UpdateRewardCardBadges(card)
        return
    end

    local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
    local itemName, itemLink, itemQuality, itemLevel, _, itemType, itemSubType, _, itemEquipLoc, itemTexture
    if type(fnInfo) == "function" then
        itemName, itemLink, itemQuality, itemLevel, _, itemType, itemSubType, _, itemEquipLoc, itemTexture = fnInfo(itemID)
    end

    if itemTexture then
        card.icon:SetTexture(itemTexture)
    elseif C_Item and C_Item.GetItemIconByID then
        card.icon:SetTexture(C_Item.GetItemIconByID(itemID) or "Interface\\Icons\\INV_Misc_QuestionMark")
    else
        card.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
    end
    Utils.CropIcon(card.icon)

    if itemName then
        local qHex = QUALITY_HEX[itemQuality or fallbackQuality or 1] or "ffffffff"
        card.name:SetText("|c" .. qHex .. itemName .. "|r")
        local subParts = {}
        if extraSubText and extraSubText ~= "" then
            subParts[#subParts + 1] = extraSubText
        else
            if itemEquipLoc and itemEquipLoc ~= "" and _G[itemEquipLoc] then
                subParts[#subParts + 1] = _G[itemEquipLoc]
            elseif itemSubType and itemSubType ~= "" then
                subParts[#subParts + 1] = itemSubType
            end
            if itemLevel and itemLevel > 1 then
                subParts[#subParts + 1] = "iLvl " .. tostring(itemLevel)
            end
        end
        card.subText:SetText(table.concat(subParts, " • "))
    else
        local qHex = QUALITY_HEX[fallbackQuality or 1] or "ffffffff"
        local dispName = fallbackName or fallbackText or ("Item #" .. tostring(itemID))
        card.name:SetText("|c" .. qHex .. dispName .. "|r")
        card.subText:SetText(extraSubText or ("ID: " .. tostring(itemID)))
        if C_Item and C_Item.RequestLoadItemDataByID then
            pcall(C_Item.RequestLoadItemDataByID, itemID)
        end
        if C_Timer and C_Timer.After and type(fnInfo) == "function" then
            C_Timer.After(0.4, function()
                if card:IsShown() and card.ItemID == itemID then
                    local n2, _, q2, ilvl2, _, _, sub2, _, eq2, tex2 = fnInfo(itemID)
                    if n2 then
                        if tex2 then card.icon:SetTexture(tex2) end
                        local qHex2 = QUALITY_HEX[q2 or fallbackQuality or 1] or "ffffffff"
                        card.name:SetText("|c" .. qHex2 .. n2 .. "|r")
                        if not extraSubText or extraSubText == "" then
                            local sp = {}
                            if eq2 and eq2 ~= "" and _G[eq2] then sp[#sp + 1] = _G[eq2]
                            elseif sub2 and sub2 ~= "" then sp[#sp + 1] = sub2 end
                            if ilvl2 and ilvl2 > 1 then sp[#sp + 1] = "iLvl " .. tostring(ilvl2) end
                            card.subText:SetText(table.concat(sp, " • "))
                        end
                    end
                end
            end)
        end
    end

    UpdateRewardCardBadges(card)
end

local function CreateInteractiveItemCard(parent)
    local card = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    card:SetSize(248, 32)
    card:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    Utils.SetBackdrop(card, Media.Backdrops.Row, Colors.Element, Colors.Border)

    local icon = card:CreateTexture(nil, "ARTWORK")
    icon:SetSize(26, 26)
    icon:SetPoint("LEFT", card, "LEFT", 4, 0)
    Utils.CropIcon(icon)
    card.icon = icon

    local wishStar = card:CreateTexture(nil, "OVERLAY", nil, 6)
    wishStar:SetSize(12, 12)
    wishStar:SetPoint("TOPRIGHT", icon, "TOPRIGHT", 3, 3)
    wishStar:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
    wishStar:Hide()
    card.wishStar = wishStar

    local ownedCheck = card:CreateTexture(nil, "OVERLAY", nil, 6)
    ownedCheck:SetSize(12, 12)
    ownedCheck:SetPoint("BOTTOMLEFT", icon, "BOTTOMLEFT", -2, -2)
    ownedCheck:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
    ownedCheck:Hide()
    card.ownedCheck = ownedCheck

    local name = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    name:SetPoint("TOPLEFT", icon, "TOPRIGHT", 6, -1)
    name:SetPoint("RIGHT", card, "RIGHT", -6, 0)
    name:SetJustifyH("LEFT")
    if name.SetWordWrap then name:SetWordWrap(false) end
    SafeSetFont(name, 11)
    card.name = name

    local subText = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subText:SetPoint("BOTTOMLEFT", icon, "BOTTOMRIGHT", 6, 1)
    subText:SetPoint("RIGHT", card, "RIGHT", -6, 0)
    subText:SetJustifyH("LEFT")
    if subText.SetWordWrap then subText:SetWordWrap(false) end
    SafeSetFont(subText, 9)
    subText:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
    card.subText = subText

    card:SetScript("OnEnter", function(self)
        Utils.SetBackgroundColor(self, Colors.ElementHover)
        Utils.SetBorderColor(self, Colors.BorderLight)
        if self.ItemID then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink("item:" .. tostring(self.ItemID))
            GameTooltip:Show()
        elseif self.tooltipText then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(self.tooltipTitle or "Info", 1, 0.82, 0)
            GameTooltip:AddLine(self.tooltipText, 0.9, 0.9, 0.9, true)
            GameTooltip:Show()
        end
    end)
    card:SetScript("OnLeave", function(self)
        Utils.SetBackgroundColor(self, Colors.Element)
        Utils.SetBorderColor(self, Colors.Border)
        GameTooltip:Hide()
    end)
    card:SetScript("OnClick", function(self, button)
        if not self.ItemID then return end
        local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
        local _, itemLink
        if type(fnInfo) == "function" then
            _, itemLink = fnInfo(self.ItemID)
        end
        itemLink = itemLink or ("item:" .. tostring(self.ItemID))

        if button == "RightButton" and not IsShiftKeyDown() and not IsControlKeyDown() and not IsAltKeyDown() then
            if Prettier.Wishlist then
                Prettier.Wishlist:ShowContextMenu(self)
            end
        elseif button == "LeftButton" then
            if IsShiftKeyDown() and _G.ChatEdit_InsertLink then
                _G.ChatEdit_InsertLink(itemLink)
            elseif IsControlKeyDown() and _G.DressUpItemLink then
                _G.DressUpItemLink(itemLink)
            end
        end
    end)

    return card
end

-- =========================================================================
-- 3. Create Right-Side Quest List Panel (Replaces Boss List) & Left-Side Details Panel (Inside contentFrame)
-- =========================================================================
function QuestFrame:Create()
    if self.frame and self.leftPanel then return self.frame end

    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame
    local L = Prettier.L or {}

    local playerFaction = UnitFactionGroup and UnitFactionGroup("player")
    if playerFaction == "Alliance" then
        self.factionFilter = "Alliance"
    elseif playerFaction == "Horde" then
        self.factionFilter = "Horde"
    else
        self.factionFilter = "ALL"
    end

    -- ---------------------------------------------------------------------
    -- A. Quest List Panel (Exact same position & size as Boss List on the right: 320x280)
    -- ---------------------------------------------------------------------
    local bossFrame = mainFrame.boss and mainFrame.boss.frame
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_LeftQuestList", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    if bossFrame then
        leftPanel:SetAllPoints(bossFrame)
        leftPanel:SetFrameLevel(bossFrame:GetFrameLevel() + 20)
    elseif mainFrame.__rightMiddleBar then
        leftPanel:SetPoint("TOPLEFT", mainFrame.__rightMiddleBar, "BOTTOMLEFT", 0, -9)
        leftPanel:SetSize(320, 280)
    else
        leftPanel:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -22, -210)
        leftPanel:SetSize(320, 280)
    end
    leftPanel:EnableMouse(true)
    leftPanel:Hide()
    -- 100% solid background so nothing ever bleeds through
    Utils.SetInsetBackdrop(leftPanel, { 0.05, 0.05, 0.07, 1.0 }, Colors.Border)
    self.leftPanel = leftPanel

    -- Top Filter Bar inside Quest List: [ Quests (X/Y) ]   [Alle] [Allianz] [Horde]
    local filterHeader = CreateFrame("Frame", nil, leftPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    filterHeader:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 4, -4)
    filterHeader:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -4, -4)
    filterHeader:SetHeight(22)
    Utils.SetBackdrop(filterHeader, Media.Backdrops.Row, { 0.10, 0.10, 0.13, 0.98 }, Colors.Border)
    leftPanel.header = filterHeader

    local hIcon = filterHeader:CreateTexture(nil, "ARTWORK")
    hIcon:SetSize(13, 13)
    hIcon:SetPoint("LEFT", filterHeader, "LEFT", 5, 0)
    hIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")

    local hTitle = filterHeader:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hTitle:SetPoint("LEFT", hIcon, "RIGHT", 4, 0)
    SafeSetFont(hTitle, 10)
    hTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    hTitle:SetText(L.Quests or "Quests")
    filterHeader.title = hTitle

    -- Compact [?] hover legend button right next to "Quests (X/Y)"
    local listLegendBtn = CreateFrame("Button", nil, filterHeader, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    listLegendBtn:SetSize(16, 16)
    listLegendBtn:SetPoint("LEFT", hTitle, "RIGHT", 5, 0)
    Utils.SetBackdrop(listLegendBtn, Media.Backdrops.Row, { 0.14, 0.14, 0.18, 0.95 }, { 0.45, 0.45, 0.55, 0.85 })
    local listLegendText = listLegendBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    listLegendText:SetPoint("CENTER", listLegendBtn, "CENTER", 0, 0)
    SafeSetFont(listLegendText, 10)
    listLegendText:SetTextColor(1.0, 0.85, 0.25, 1.0)
    listLegendText:SetText("?")
    listLegendBtn:SetScript("OnEnter", function(self)
        Utils.SetBackgroundColor(self, { 0.22, 0.20, 0.12, 1.0 })
        Utils.SetBorderColor(self, Colors.AccentGold)
        ShowQuestLegendTooltip(self, "ANCHOR_LEFT")
    end)
    listLegendBtn:SetScript("OnLeave", function(self)
        Utils.SetBackgroundColor(self, { 0.14, 0.14, 0.18, 0.95 })
        Utils.SetBorderColor(self, { 0.45, 0.45, 0.55, 0.85 })
        GameTooltip:Hide()
    end)
    filterHeader.legendBtn = listLegendBtn

    local filterDefs = {
        { key = "Horde",    label = L.QuestFilterHorde or "Horde",       icon = "Interface\\TargetingFrame\\UI-PVP-Horde" },
        { key = "Alliance", label = L.QuestFilterAlliance or "Alliance", icon = "Interface\\TargetingFrame\\UI-PVP-Alliance" },
        { key = "ALL",      label = L.QuestFilterAll or "All",           icon = nil },
    }
    leftPanel.filterBtns = {}
    local prevAnchor = nil
    for _, def in ipairs(filterDefs) do
        local fBtn = CreateFrame("Button", nil, filterHeader, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        fBtn.filterKey = def.key
        Utils.SetBackdrop(fBtn, Media.Backdrops.Row, Colors.Element, Colors.Border)

        local fLabel = fBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        SafeSetFont(fLabel, 9)
        fLabel:SetText(def.label)
        fBtn.label = fLabel

        if def.icon then
            local fIcon = fBtn:CreateTexture(nil, "ARTWORK")
            fIcon:SetSize(12, 12)
            fIcon:SetPoint("LEFT", fBtn, "LEFT", 3, 0)
            fIcon:SetTexture(def.icon)
            fIcon:SetTexCoord(0.08, 0.62, 0.05, 0.60)
            fBtn.icon = fIcon
            fLabel:SetPoint("LEFT", fIcon, "RIGHT", 2, 0)
        else
            fLabel:SetPoint("CENTER", fBtn, "CENTER", 0, 0)
        end

        local textW = fLabel:GetStringWidth() or 28
        local btnW = def.icon and (textW + 20) or (textW + 12)
        fBtn:SetSize(math.max(32, math.ceil(btnW)), 16)
        if not prevAnchor then
            fBtn:SetPoint("RIGHT", filterHeader, "RIGHT", -3, 0)
        else
            fBtn:SetPoint("RIGHT", prevAnchor, "LEFT", -2, 0)
        end
        prevAnchor = fBtn

        fBtn:SetScript("OnClick", function(self)
            QuestFrame.factionFilter = self.filterKey
            QuestFrame:RefreshQuestList()
        end)
        fBtn:SetScript("OnEnter", function(self)
            if QuestFrame.factionFilter ~= self.filterKey then
                Utils.SetBackgroundColor(self, Colors.ElementHover)
                Utils.SetBorderColor(self, Colors.BorderLight)
            end
        end)
        fBtn:SetScript("OnLeave", function()
            QuestFrame:UpdateFilterButtonStyles()
        end)

        leftPanel.filterBtns[def.key] = fBtn
    end

    -- Scrollable Quest List inside leftPanel (Full width to -4, scrollbar cleanly at right edge & auto-hidden)
    local listScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_QuestListScroll", leftPanel, "UIPanelScrollFrameTemplate")
    listScroll:SetPoint("TOPLEFT", filterHeader, "BOTTOMLEFT", 0, -4)
    listScroll:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -4, 4)
    SetupQuestScrollBar(listScroll, leftPanel, filterHeader)
    leftPanel.scroll = listScroll

    local listChild = CreateFrame("Frame", nil, listScroll)
    listChild:SetSize(312, 1)
    listScroll:SetScrollChild(listChild)
    leftPanel.listChild = listChild
    leftPanel.rows = {}

    local emptyText = leftPanel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    emptyText:SetPoint("CENTER", leftPanel, "CENTER", 0, -10)
    emptyText:SetWidth(270)
    emptyText:SetJustifyH("CENTER")
    SafeSetFont(emptyText, 11)
    emptyText:SetText(L.QuestNoQuestsForFaction or "No quests for this filter.")
    emptyText:Hide()
    leftPanel.emptyText = emptyText

    -- ---------------------------------------------------------------------
    -- B. Full Quest Details Panel (Inside contentFrame on the left: 528x460)
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_QuestBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPanel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    rightPanel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    rightPanel:SetFrameLevel(contentFrame:GetFrameLevel() + 20)
    rightPanel:EnableMouse(true)
    rightPanel:Hide()
    Utils.SetBackdrop(rightPanel, Media.Backdrops.Row, { 0.06, 0.06, 0.08, 0.98 }, Colors.Border)
    self.frame = rightPanel

    -- Detail Top Header (Quest Title, Meta Status, and [Auf Karte anzeigen] Button)
    local detailHeader = CreateFrame("Frame", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detailHeader:SetPoint("TOPLEFT", rightPanel, "TOPLEFT", 6, -6)
    detailHeader:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", -6, -6)
    detailHeader:SetHeight(44)
    Utils.SetBackdrop(detailHeader, Media.Backdrops.Row, { 0.11, 0.11, 0.14, 0.98 }, Colors.Border)
    rightPanel.detailHeader = detailHeader

    -- [Auf Karte anzeigen] Button on top-right of detailHeader (always single-line, aligned with chain buttons)
    local mapPinBtn = CreateFrame("Button", nil, detailHeader, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapPinBtn:SetSize(132, 20)
    mapPinBtn:SetPoint("TOPRIGHT", detailHeader, "TOPRIGHT", -4, -5)
    mapPinBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    Utils.SetBackdrop(mapPinBtn, Media.Backdrops.Row, { 0.14, 0.19, 0.14, 0.98 }, { 0.30, 0.65, 0.35, 0.95 })
    rightPanel.mapPinBtn = mapPinBtn

    local pinIcon = mapPinBtn:CreateTexture(nil, "ARTWORK")
    pinIcon:SetSize(12, 12)
    pinIcon:SetPoint("LEFT", mapPinBtn, "LEFT", 6, 0)
    pinIcon:SetTexture("Interface\\WorldMap\\UI-World-Icon")
    mapPinBtn.icon = pinIcon

    local pinLabel = mapPinBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    pinLabel:SetPoint("LEFT", pinIcon, "RIGHT", 4, 0)
    pinLabel:SetJustifyH("LEFT")
    if pinLabel.SetWordWrap then pinLabel:SetWordWrap(false) end
    if pinLabel.SetNonSpaceWrap then pinLabel:SetNonSpaceWrap(false) end
    SafeSetFont(pinLabel, 10)
    pinLabel:SetTextColor(0.45, 1.0, 0.55, 1.0)
    pinLabel:SetText(L.QuestShowOnMap or "Show on Map")
    mapPinBtn.label = pinLabel

    local pinTextW = (pinLabel.GetUnboundedStringWidth and pinLabel:GetUnboundedStringWidth()) or pinLabel:GetStringWidth() or 100
    mapPinBtn:SetWidth(math.max(132, math.ceil(pinTextW + 26)))

    mapPinBtn:SetScript("OnEnter", function(self)
        Utils.SetBackgroundColor(self, { 0.20, 0.30, 0.20, 1.0 })
        Utils.SetBorderColor(self, { 0.45, 0.90, 0.50, 1.0 })
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L.QuestShowOnMap or "Show on Map", 0.45, 1.0, 0.55)
        if self.targetLoc then
            local QuestData = Prettier.QuestData
            local npc = (QuestData and QuestData:LocalizeFreeText(self.targetLoc.label)) or self.targetLoc.label or ""
            local rawX = tonumber(self.targetLoc.x) or 0.5
            local rawY = tonumber(self.targetLoc.y) or 0.5
            local pctX = (rawX > 1.0) and rawX or (rawX * 100.0)
            local pctY = (rawY > 1.0) and rawY or (rawY * 100.0)
            if npc ~= "" then
                GameTooltip:AddLine(string.format("%s (%.1f, %.1f)", npc, pctX, pctY), 1, 0.85, 0.2, true)
            end
        end
        GameTooltip:AddLine(L.QuestShowOnMapTooltip or "Opens the World Map and marks the quest giver location.", 0.85, 0.85, 0.85, true)
        GameTooltip:Show()
    end)
    mapPinBtn:SetScript("OnLeave", function(self)
        Utils.SetBackgroundColor(self, { 0.14, 0.19, 0.14, 0.98 })
        Utils.SetBorderColor(self, { 0.30, 0.65, 0.35, 0.95 })
        GameTooltip:Hide()
    end)
    mapPinBtn:SetScript("OnClick", function(self, button)
        if button == "RightButton" and self.turninLoc then
            QuestFrame:ShowLocationOnWorldMap(self.turninLoc, self.questTitle, self.turnInText, true)
        elseif self.targetLoc then
            QuestFrame:ShowLocationOnWorldMap(self.targetLoc, self.questTitle, self.turnInText, self.isTurnInOnly)
        end
    end)

    -- [Teilen ▾] (Share Quest) Button in detailHeader (anchored left of mapPinBtn or top-right when mapPinBtn is hidden)
    local shareBtn = CreateFrame("Button", nil, detailHeader, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    shareBtn:SetSize(74, 20)
    shareBtn:SetPoint("RIGHT", mapPinBtn, "LEFT", -5, 0)
    shareBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    Utils.SetBackdrop(shareBtn, Media.Backdrops.Row, { 0.12, 0.17, 0.24, 0.98 }, { 0.28, 0.56, 0.85, 0.95 })
    rightPanel.shareBtn = shareBtn

    local shareIcon = shareBtn:CreateTexture(nil, "ARTWORK")
    shareIcon:SetSize(12, 12)
    shareIcon:SetPoint("LEFT", shareBtn, "LEFT", 6, 0)
    shareIcon:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-Chat-Up")
    shareIcon:SetTexCoord(0.18, 0.82, 0.18, 0.82)
    shareBtn.icon = shareIcon

    local shareLabel = shareBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    shareLabel:SetPoint("LEFT", shareIcon, "RIGHT", 4, 0)
    shareLabel:SetJustifyH("LEFT")
    if shareLabel.SetWordWrap then shareLabel:SetWordWrap(false) end
    if shareLabel.SetNonSpaceWrap then shareLabel:SetNonSpaceWrap(false) end
    SafeSetFont(shareLabel, 10)
    shareLabel:SetTextColor(0.50, 0.85, 1.0, 1.0)
    shareLabel:SetText(L.QuestShareBtn or "Share")
    shareBtn.label = shareLabel

    local shareTextW = (shareLabel.GetUnboundedStringWidth and shareLabel:GetUnboundedStringWidth()) or shareLabel:GetStringWidth() or 48
    shareBtn:SetWidth(math.max(64, math.ceil(shareTextW + 24)))

    shareBtn:SetScript("OnEnter", function(self)
        Utils.SetBackgroundColor(self, { 0.16, 0.24, 0.35, 1.0 })
        Utils.SetBorderColor(self, { 0.42, 0.78, 1.0, 1.0 })
        local Loc = Prettier.L or {}
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(Loc.QuestShareTooltipTitle or "Share Quest in Chat", 0.50, 0.85, 1.0)
        GameTooltip:AddLine(Loc.QuestShareTooltipDesc or "|cffffd100Left-Click:|r Open Share Menu (Party, Raid, Guild, Say)\n|cffffd100Shift + Left-Click:|r Quick-Share to Group / Chat", 0.88, 0.88, 0.88, true)
        GameTooltip:Show()
    end)
    shareBtn:SetScript("OnLeave", function(self)
        Utils.SetBackgroundColor(self, { 0.12, 0.17, 0.24, 0.98 })
        Utils.SetBorderColor(self, { 0.28, 0.56, 0.85, 0.95 })
        GameTooltip:Hide()
    end)
    shareBtn:SetScript("OnClick", function(self, button)
        if not self.questData then return end
        if IsShiftKeyDown() and button == "LeftButton" then
            QuestFrame:ShareQuest(self.questData, "AUTO")
        else
            QuestFrame:ToggleShareMenu(self, self.questData)
        end
    end)

    -- Quest Title in detailHeader
    local qTitle = detailHeader:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    qTitle:SetPoint("TOPLEFT", detailHeader, "TOPLEFT", 5, -6)
    qTitle:SetPoint("RIGHT", shareBtn, "LEFT", -8, 0)
    qTitle:SetJustifyH("LEFT")
    if qTitle.SetWordWrap then qTitle:SetWordWrap(false) end
    SafeSetFont(qTitle, 13)
    qTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    detailHeader.qTitle = qTitle

    -- Compact [? Legende] hover pill in bottom-right of detailHeader
    local detailLegendBtn = CreateFrame("Button", nil, detailHeader, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detailLegendBtn:SetSize(64, 16)
    detailLegendBtn:SetPoint("BOTTOMRIGHT", detailHeader, "BOTTOMRIGHT", -4, 4)
    Utils.SetBackdrop(detailLegendBtn, Media.Backdrops.Row, { 0.14, 0.14, 0.18, 0.95 }, { 0.42, 0.42, 0.52, 0.85 })
    local detailLegendLabel = detailLegendBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detailLegendLabel:SetPoint("CENTER", detailLegendBtn, "CENTER", 0, 0)
    if detailLegendLabel.SetWordWrap then detailLegendLabel:SetWordWrap(false) end
    SafeSetFont(detailLegendLabel, 9)
    detailLegendLabel:SetTextColor(1.0, 0.85, 0.30, 1.0)
    detailLegendLabel:SetText("?  " .. (L.QuestLegendBtn or "Legend"))
    detailLegendBtn.label = detailLegendLabel
    local legW = (detailLegendLabel.GetUnboundedStringWidth and detailLegendLabel:GetUnboundedStringWidth()) or detailLegendLabel:GetStringWidth() or 46
    detailLegendBtn:SetWidth(math.max(58, math.ceil(legW + 14)))
    detailLegendBtn:SetScript("OnEnter", function(self)
        Utils.SetBackgroundColor(self, { 0.22, 0.20, 0.12, 1.0 })
        Utils.SetBorderColor(self, Colors.AccentGold)
        ShowQuestLegendTooltip(self, "ANCHOR_TOP")
    end)
    detailLegendBtn:SetScript("OnLeave", function(self)
        Utils.SetBackgroundColor(self, { 0.14, 0.14, 0.18, 0.95 })
        Utils.SetBorderColor(self, { 0.42, 0.42, 0.52, 0.85 })
        GameTooltip:Hide()
    end)
    rightPanel.legendBtn = detailLegendBtn

    -- Quest Meta line (Level, MinLevel, Faction, Status)
    local qMeta = detailHeader:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    qMeta:SetPoint("BOTTOMLEFT", detailHeader, "BOTTOMLEFT", 5, 6)
    qMeta:SetPoint("RIGHT", detailLegendBtn, "LEFT", -6, 0)
    qMeta:SetJustifyH("LEFT")
    if qMeta.SetWordWrap then qMeta:SetWordWrap(false) end
    SafeSetFont(qMeta, 11)
    detailHeader.qMeta = qMeta

    -- Detail ScrollFrame (Exact 516px usable width matching detailHeader left & right borders!)
    local detailScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_QuestDetailScroll", rightPanel, "UIPanelScrollFrameTemplate")
    detailScroll:SetPoint("TOPLEFT", detailHeader, "BOTTOMLEFT", 0, -6)
    detailScroll:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -6, 6)
    SetupQuestScrollBar(detailScroll, rightPanel, detailHeader)
    rightPanel.scroll = detailScroll

    local detailChild = CreateFrame("Frame", nil, detailScroll)
    detailChild:SetSize(516, 1)
    detailScroll:SetScrollChild(detailChild)
    rightPanel.detailChild = detailChild

    detailChild.textBlocks = {}
    detailChild.chainButtons = {}
    detailChild.rewardCards = {}
    detailChild.starterCard = CreateInteractiveItemCard(detailChild)
    detailChild.starterCard:SetWidth(516)
    detailChild.starterCard:Hide()

    -- Live Quest Log Events
    if not self.eventFrame then
        local ef = CreateFrame("Frame")
        ef:RegisterEvent("QUEST_LOG_UPDATE")
        ef:RegisterEvent("QUEST_ACCEPTED")
        ef:RegisterEvent("QUEST_TURNED_IN")
        local pendingUpdate = false
        ef:SetScript("OnEvent", function()
            if not QuestFrame:IsShown() then return end
            if pendingUpdate then return end
            pendingUpdate = true
            if C_Timer and C_Timer.After then
                C_Timer.After(0.25, function()
                    pendingUpdate = false
                    if QuestFrame:IsShown() then
                        QuestFrame:RefreshQuestList(true)
                    end
                end)
            else
                pendingUpdate = false
                QuestFrame:RefreshQuestList(true)
            end
        end)
        self.eventFrame = ef
    end

    self:UpdateFilterButtonStyles()
    rightPanel.Refresh = function() QuestFrame:OnContentRefresh() end
    rightPanel.Clear = function() end
    return rightPanel
end

function QuestFrame:UpdateFilterButtonStyles()
    if not self.leftPanel or not self.leftPanel.filterBtns then return end
    for key, btn in pairs(self.leftPanel.filterBtns) do
        if key == self.factionFilter then
            Utils.SetBackgroundColor(btn, Colors.ElementActive)
            Utils.SetBorderColor(btn, Colors.AccentGold)
            if btn.label then
                btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
        else
            Utils.SetBackgroundColor(btn, Colors.Element)
            Utils.SetBorderColor(btn, Colors.Border)
            if btn.label then
                btn.label:SetTextColor(0.75, 0.75, 0.75, 1.0)
            end
        end
    end
end

-- =========================================================================
-- 3b. Quest Sharing Engine (Chat Links, Party / Raid / Guild & Quest Log Push)
-- =========================================================================
local function StripChatFormatting(str)
    if not str or str == "" then return "" end
    local s = tostring(str)
    s = s:gsub("|T.-|t", "")
    s = s:gsub("|c%x%x%x%x%x%x%x%x", "")
    s = s:gsub("|r", "")
    s = s:gsub("[\r\n]+", " ")
    s = s:gsub("%s+", " ")
    return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function SafeTruncateUTF8(str, maxBytes)
    if not str or #str <= maxBytes then return str end
    local cut = maxBytes - 3
    while cut > 1 do
        local b = string.byte(str, cut)
        -- If byte is ASCII (<128) or a leading byte of a multi-byte char (>=192), wait: we want the byte BEFORE a leading byte or ASCII!
        local nextB = string.byte(str, cut + 1)
        if not nextB or nextB < 128 or nextB >= 192 then
            break
        end
        cut = cut - 1
    end
    return string.sub(str, 1, cut) .. "..."
end

local preloadedQuests = {}
local function PreloadQuestForLink(questID)
    local realID = math.abs(tonumber(questID) or 0)
    if realID <= 0 or preloadedQuests[realID] then return end
    preloadedQuests[realID] = true
    if _G.C_QuestLog and _G.C_QuestLog.RequestLoadQuestByID then
        pcall(_G.C_QuestLog.RequestLoadQuestByID, realID)
    end
    if _G.GetQuestLink then
        pcall(_G.GetQuestLink, realID)
    end
end

local function FindQuestLogIndexForQuest(questID, questTitle)
    local realID = math.abs(tonumber(questID) or 0)
    if realID > 0 and _G.C_QuestLog and _G.C_QuestLog.GetLogIndexForQuestID then
        local ok, idx = pcall(_G.C_QuestLog.GetLogIndexForQuestID, realID)
        if ok and idx and idx > 0 then
            return idx
        end
    end
    if realID > 0 and _G.GetQuestLogIndexByID then
        local ok, idx = pcall(_G.GetQuestLogIndexByID, realID)
        if ok and idx and idx > 0 then
            return idx
        end
    end
    local cleanTarget = questTitle and StripChatFormatting(questTitle):lower() or nil
    if _G.C_QuestLog and _G.C_QuestLog.GetNumQuestLogEntries and _G.C_QuestLog.GetInfo then
        local ok, numEntries = pcall(_G.C_QuestLog.GetNumQuestLogEntries)
        numEntries = (ok and tonumber(numEntries)) or 0
        for i = 1, numEntries do
            local okInfo, info = pcall(_G.C_QuestLog.GetInfo, i)
            if okInfo and type(info) == "table" and not info.isHeader then
                if realID > 0 and info.questID == realID then
                    return i
                end
                if cleanTarget and info.title and StripChatFormatting(info.title):lower() == cleanTarget then
                    return i
                end
            end
        end
    end
    if _G.GetNumQuestLogEntries and _G.GetQuestLogTitle then
        local numEntries = _G.GetNumQuestLogEntries() or 0
        for i = 1, numEntries do
            local title, _, _, isHeader, _, _, _, qID = _G.GetQuestLogTitle(i)
            if not isHeader then
                if realID > 0 and qID == realID then
                    return i
                end
                if cleanTarget and title and StripChatFormatting(title):lower() == cleanTarget then
                    return i
                end
            end
        end
    end
    return nil
end

local function GetOfficialQuestLink(questID, questTitle, questLevel)
    local realID = math.abs(tonumber(questID) or 0)
    local logIdx = FindQuestLogIndexForQuest(realID, questTitle)
    -- In Warcraft Forever (Build 70862), GetQuestLink(questID) takes questID directly (NOT logIdx!)
    -- and queries QuestCache. Always call GetQuestLink(realID) FIRST!
    if realID > 0 and _G.GetQuestLink then
        if _G.C_QuestLog and _G.C_QuestLog.RequestLoadQuestByID then
            pcall(_G.C_QuestLog.RequestLoadQuestByID, realID)
        end
        local ok, link = pcall(_G.GetQuestLink, realID)
        if ok and type(link) == "string" and link:find("|Hquest:", 1, true) then
            return link, logIdx, true
        end
    end
    if logIdx and logIdx ~= realID and _G.GetQuestLink then
        local ok, link = pcall(_G.GetQuestLink, logIdx)
        if ok and type(link) == "string" and link:find("|Hquest:", 1, true) then
            return link, logIdx, true
        end
    end
    if realID > 0 and questTitle and questTitle ~= "" then
        return string.format("|cffffff00|Hquest:%d:-1|h[%s]|h|r", realID, questTitle), logIdx, false
    end
    return nil, logIdx, false
end

local function FindAnyQuestByAbsID(absID)
    if not absID or not Prettier.QuestData then return nil end
    local QD = Prettier.QuestData
    if QD.INSTANCE_QUESTS then
        for instKey, qList in pairs(QD.INSTANCE_QUESTS) do
            if type(qList) == "table" then
                for i = 1, #qList do
                    local q = qList[i]
                    if q and math.abs(tonumber(q.id) or 0) == absID then
                        return q, instKey
                    end
                end
            end
        end
    end
    if QD.PREREQ_DETAILS then
        for id, det in pairs(QD.PREREQ_DETAILS) do
            if math.abs(tonumber(id) or 0) == absID and type(det) == "table" then
                return {
                    id = id,
                    name = det.name,
                    level = det.level,
                    requires = det.requires,
                    faction = det.faction,
                    pickup = det.pickup,
                    turnin = det.turnin,
                    objective = det.objective,
                    description = det.description,
                    note = det.note,
                    rewardItems = det.rewardItems,
                    rewardSummary = det.rewardSummary,
                }, nil
            end
        end
    end
    return nil, nil
end

-- Post-hook SetItemRef via hooksecurefunc (NEVER overwrite _G.SetItemRef directly to avoid tainting ChatFrame!)
-- When clicking ANY quest hyperlink |Hquest:id:level|h[Title]|h in chat, this populates ItemRefTooltip
-- with full Quest Details (Start, Turn-in, Objective & Rewards).
if not QuestFrame.__questHyperlinkHooked and _G.hooksecurefunc then
    QuestFrame.__questHyperlinkHooked = true
    _G.hooksecurefunc("SetItemRef", function(link, text, button, chatFrame)
        if type(link) ~= "string" or link:sub(1, 6) ~= "quest:" then return end
        if _G.IsModifiedClick and _G.IsModifiedClick("CHATLINK") then return end
        if not _G.ItemRefTooltip then return end

        local qIDStr, qLvlStr = link:match("^quest:(%-?%d+):?(%-?%d*)")
        local absID = math.abs(tonumber(qIDStr) or 0)
        local qData = (absID > 0) and FindAnyQuestByAbsID(absID) or nil
        if not qData then return end

        local QuestData = Prettier.QuestData
        local L = Prettier.L or {}
        local tip = _G.ItemRefTooltip

        if _G.ShowUIPanel then
            _G.ShowUIPanel(tip)
        else
            tip:Show()
        end
        if not tip:IsShown() then
            tip:SetOwner(UIParent, "ANCHOR_PRESERVE")
        end
        tip:ClearLines()

        local rawTitle = (QuestData and QuestData:GetQuestField(qData.id, "name", qData.name or qData.title))
            or qData.name or qData.title
            or (text and text:match("%[(.-)%]"))
            or ("Quest #" .. tostring(absID))
        local lvl = tonumber(qData.level) or tonumber(qLvlStr) or 60
        local minLvl = tonumber(qData.requires or qData.minLevel) or lvl

        tip:AddLine(rawTitle, 1.0, 0.82, 0.0, true)
        tip:AddLine(string.format(L.QuestLevelFormat or "Level %s (Min %s)", tostring(lvl), tostring(minLvl)), 0.75, 0.75, 0.78, true)

        local pickup = QuestData and QuestData:GetQuestField(qData.id, "pickup", qData.pickup) or qData.pickup
        if pickup and pickup ~= "" then
            tip:AddLine(" ")
            tip:AddLine("|cffffd100" .. (L.QuestStartsAt or "Starts at:") .. "|r " .. pickup, 1.0, 1.0, 1.0, true)
        end

        local turnin = QuestData and QuestData:GetQuestField(qData.id, "turnin", qData.turnin) or qData.turnin
        if turnin and turnin ~= "" then
            tip:AddLine("|cff66e680" .. (L.QuestTurnInAt or "Turn in:") .. "|r " .. turnin, 1.0, 1.0, 1.0, true)
        end

        local objective = QuestData and QuestData:GetQuestField(qData.id, "objective", qData.objective) or qData.objective
        if objective and objective ~= "" then
            tip:AddLine(" ")
            tip:AddLine("|cffffd100" .. (L.QuestObjectiveHeader or "Objective:") .. "|r", 1.0, 0.82, 0.0, true)
            tip:AddLine(objective, 0.92, 0.92, 0.92, true)
        end

        local desc = QuestData and QuestData:GetQuestField(qData.id, "description", qData.description) or qData.description
        if desc and desc ~= "" then
            tip:AddLine(" ")
            tip:AddLine(desc, 0.80, 0.80, 0.82, true)
        end

        if qData.rewardItems and #qData.rewardItems > 0 then
            tip:AddLine(" ")
            tip:AddLine("|cffffd100" .. (L.QuestRewardsHeader or "Rewards:") .. "|r", 1.0, 0.82, 0.0, true)
            for rIdx = 1, #qData.rewardItems do
                local rItem = qData.rewardItems[rIdx]
                local itemID = rItem and rItem[1]
                local fallbackName = rItem and rItem[2]
                local _, itemLink = nil, nil
                if itemID and _G.GetItemInfo then
                    _, itemLink = _G.GetItemInfo(itemID)
                end
                tip:AddLine("• " .. (itemLink or fallbackName or ("Item #" .. tostring(itemID))), 0.9, 0.9, 0.9, true)
            end
        end

        tip:Show()
    end)
end

-- Convert plain-text quest tags like [[18] Die Defiasbruderschaft (166)] or [18] [Die Defiasbruderschaft (166)]
-- in incoming/outgoing chat messages into clickable yellow WoW quest hyperlinks |cffffff00|Hquest:166:18|h[...]|h|r!
-- This guarantees 100% clickable quest links without tainting ChatEdit_SendText or triggering SendChatMessage blocks,
-- AND is 100% compatible with Questie's [[lvl] Name (id)] chat link format!
local function ConvertChatTextQuestTagsToHyperlinks(msg)
    if type(msg) ~= "string" then return msg end
    if msg:find("|Hquest:", 1, true) then return msg end
    -- Pattern 1: [[18] Quest Title (166)]
    local replaced = msg:gsub("%[%[(%d+)%] ([^%[%]]-) %((%-?%d+)%)%]", function(lvl, title, qid)
        local cleanID = math.abs(tonumber(qid) or 0)
        if cleanID > 0 then
            return string.format("|cffffff00|Hquest:%d:%s|h[[%s] %s]|h|r", cleanID, lvl, lvl, title)
        end
    end)
    -- Pattern 2: [18] [Quest Title (166)]
    replaced = replaced:gsub("%[(%d+)%] %[([^%[%]]-) %((%-?%d+)%)%]", function(lvl, title, qid)
        local cleanID = math.abs(tonumber(qid) or 0)
        if cleanID > 0 then
            return string.format("[%s] |cffffff00|Hquest:%d:%s|h[%s]|h|r", lvl, cleanID, lvl, title)
        end
    end)
    return replaced
end

if not QuestFrame.__chatFilterRegistered and _G.ChatFrame_AddMessageEventFilter then
    QuestFrame.__chatFilterRegistered = true
    local chatEvents = {
        "CHAT_MSG_SAY",
        "CHAT_MSG_YELL",
        "CHAT_MSG_PARTY",
        "CHAT_MSG_PARTY_LEADER",
        "CHAT_MSG_RAID",
        "CHAT_MSG_RAID_LEADER",
        "CHAT_MSG_RAID_WARNING",
        "CHAT_MSG_INSTANCE_CHAT",
        "CHAT_MSG_INSTANCE_CHAT_LEADER",
        "CHAT_MSG_GUILD",
        "CHAT_MSG_OFFICER",
        "CHAT_MSG_WHISPER",
        "CHAT_MSG_WHISPER_INFORM",
        "CHAT_MSG_CHANNEL",
    }
    local function QuestChatMessageFilter(_, _, msg, ...)
        if type(_G.issecretvalue) == "function" then
            local okS, isSec = pcall(_G.issecretvalue, msg)
            if okS and isSec then return false, msg, ... end
        end
        if type(msg) == "string" then
            local okF, hasTag = pcall(function()
                return msg:find("%(%d+%)%]") or msg:find("%(%-%d+%)%]")
            end)
            if okF and hasTag then
                local newMsg = ConvertChatTextQuestTagsToHyperlinks(msg)
                if newMsg ~= msg then
                    return false, newMsg, ...
                end
            end
        end
        return false, msg, ...
    end
    for i = 1, #chatEvents do
        _G.ChatFrame_AddMessageEventFilter(chatEvents[i], QuestChatMessageFilter)
    end
end

function QuestFrame:BuildQuestShareMessage(quest)
    if not quest then return "", false end
    local QuestData = Prettier.QuestData
    local qID = quest.id
    local realID = math.abs(tonumber(qID) or 0)
    local rawTitle = (QuestData and QuestData:GetQuestField(qID, "name", quest.name or quest.title)) or quest.name or quest.title or ("Quest #" .. tostring(realID))
    local qTitle = StripChatFormatting(rawTitle)
    local lvl = tonumber(quest.level) or 60

    local officialLink, _, isNative = GetOfficialQuestLink(qID, qTitle, lvl)
    if officialLink then
        return officialLink, isNative
    end
    return string.format("[%s]", qTitle), false
end

function QuestFrame:InsertQuestIntoChatInput(text)
    if not text or text == "" then return end
    local insertFn = (_G.ChatFrameUtil and _G.ChatFrameUtil.InsertLink) or _G.ChatEdit_InsertLink
    local activeBox = _G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow()
    if activeBox and activeBox:IsShown() and insertFn then
        if insertFn(text) then
            return
        end
    end
    -- Open chat input first so ChatEdit_InsertLink registers the hyperlink natively in the active editbox
    if _G.ChatFrame_OpenChat then
        _G.ChatFrame_OpenChat("")
    else
        local fallbackBox = (_G.ChatEdit_ChooseBoxForSend and _G.ChatEdit_ChooseBoxForSend())
            or (_G.ChatEdit_GetLastActiveWindow and _G.ChatEdit_GetLastActiveWindow())
        if fallbackBox and not fallbackBox:IsShown() and _G.ChatEdit_ActivateChat then
            _G.ChatEdit_ActivateChat(fallbackBox)
        end
    end
    if insertFn and insertFn(text) then
        return
    end
    local editBox = (_G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow())
        or (_G.ChatEdit_ChooseBoxForSend and _G.ChatEdit_ChooseBoxForSend())
        or (_G.ChatEdit_GetLastActiveWindow and _G.ChatEdit_GetLastActiveWindow())
    if editBox then
        if not editBox:IsShown() and _G.ChatEdit_ActivateChat then
            _G.ChatEdit_ActivateChat(editBox)
        end
        local cur = editBox:GetText() or ""
        if cur ~= "" and not cur:match("%s$") then
            editBox:Insert(" " .. text)
        else
            editBox:Insert(text)
        end
    end
end

function QuestFrame:ShareQuest(quest, mode, isRetry)
    if not quest then return end
    local L = Prettier.L or {}
    local QuestData = Prettier.QuestData
    local qID = quest.id
    local realID = math.abs(tonumber(qID) or 0)
    local qTitle = StripChatFormatting((QuestData and QuestData:GetQuestField(qID, "name", quest.name or quest.title)) or quest.name or quest.title or "Quest")
    local _, logIdx, isNative = GetOfficialQuestLink(qID, qTitle, quest.level)

    if mode == "PUSH_LOG" then
        if logIdx and _G.SelectQuestLogEntry and _G.QuestLogPushQuest then
            _G.SelectQuestLogEntry(logIdx)
            _G.QuestLogPushQuest()
            print(string.format(L.QuestPushedLogMsg or "|cff00ccff[AtlasLoot Prettier Journal]|r Sharing quest from Quest Log with your party: |cffffd100%s|r", qTitle))
        end
        return
    end

    -- If QuestCache hasn't finished loading realID from the server yet, wait 0.18s once so GetQuestLink(realID)
    -- returns the genuine client-signed quest hyperlink!
    if not isNative and not isRetry and realID > 0 and _G.C_Timer and _G.C_Timer.After then
        PreloadQuestForLink(realID)
        _G.C_Timer.After(0.18, function()
            self:ShareQuest(quest, mode, true)
        end)
        return
    end

    local msg = self:BuildQuestShareMessage(quest)

    if mode == "CHAT_INPUT" then
        self:InsertQuestIntoChatInput(msg)
        return
    end

    if mode == "AUTO" then
        local activeEditBox = _G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow()
        if activeEditBox and activeEditBox:IsVisible() then
            self:InsertQuestIntoChatInput(msg)
            return
        end
        if _G.IsInRaid and _G.IsInRaid() then
            mode = "RAID"
        elseif _G.IsInGroup and _G.LE_PARTY_CATEGORY_INSTANCE and _G.IsInGroup(_G.LE_PARTY_CATEGORY_INSTANCE) then
            mode = "INSTANCE_CHAT"
        elseif _G.IsInGroup and _G.IsInGroup() then
            mode = "PARTY"
        else
            self:InsertQuestIntoChatInput(msg)
            return
        end
    end

    if mode == "RAID" then
        if not (_G.IsInRaid and _G.IsInRaid()) then
            print("|cff00ccff[AtlasLoot Prettier Journal]|r " .. (L.QuestShareNotInRaid or "Not in a Raid"))
            self:InsertQuestIntoChatInput(msg)
            return
        end
        _G.SendChatMessage(msg, "RAID")
    elseif mode == "INSTANCE_CHAT" then
        if not (_G.IsInGroup and _G.LE_PARTY_CATEGORY_INSTANCE and _G.IsInGroup(_G.LE_PARTY_CATEGORY_INSTANCE)) then
            mode = "PARTY"
        else
            _G.SendChatMessage(msg, "INSTANCE_CHAT")
            return
        end
    end

    if mode == "PARTY" then
        if not (_G.IsInGroup and _G.IsInGroup()) then
            print("|cff00ccff[AtlasLoot Prettier Journal]|r " .. (L.QuestShareNotInParty or "Not in a Party"))
            self:InsertQuestIntoChatInput(msg)
            return
        end
        _G.SendChatMessage(msg, "PARTY")
        -- If quest is also in the player's Quest Log, push the native quest share invitation as well!
        if logIdx and _G.SelectQuestLogEntry and _G.QuestLogPushQuest and _G.GetQuestLogPushable then
            _G.SelectQuestLogEntry(logIdx)
            if _G.GetQuestLogPushable() then
                _G.QuestLogPushQuest()
            end
        end
    elseif mode == "GUILD" then
        if not (_G.IsInGuild and _G.IsInGuild()) then
            print("|cff00ccff[AtlasLoot Prettier Journal]|r " .. (L.QuestShareNotInGuild or "Not in a Guild"))
            self:InsertQuestIntoChatInput(msg)
            return
        end
        _G.SendChatMessage(msg, "GUILD")
    end
end

function QuestFrame:ToggleShareMenu(anchorBtn, quest)
    if not quest then return end
    local L = Prettier.L or {}
    local QuestData = Prettier.QuestData

    if not self.shareMenu then
        local menu = CreateFrame("Frame", "AtlasLootJournal_Prettier_QuestShareMenu", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        menu:SetSize(236, 170)
        menu:SetFrameStrata("TOOLTIP")
        menu:SetFrameLevel(250)
        menu:EnableMouse(true)
        Utils.SetBackdrop(menu, Media.Backdrops.Standard, { 0.07, 0.08, 0.10, 0.98 }, Colors.AccentGold)
        menu:Hide()

        local title = menu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        title:SetPoint("TOPLEFT", menu, "TOPLEFT", 10, -8)
        title:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -10, -8)
        title:SetJustifyH("LEFT")
        if title.SetWordWrap then title:SetWordWrap(false) end
        SafeSetFont(title, 11)
        title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        menu.title = title

        local divider = menu:CreateTexture(nil, "ARTWORK")
        divider:SetHeight(1)
        divider:SetPoint("TOPLEFT", menu, "TOPLEFT", 8, -24)
        divider:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -8, -24)
        divider:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.85)

        menu.items = {}
        menu:SetScript("OnUpdate", function(self)
            if not self:IsShown() then return end
            if _G.IsMouseButtonDown and (_G.IsMouseButtonDown("LeftButton") or _G.IsMouseButtonDown("RightButton")) then
                if not self:IsMouseOver() and (not self.anchorBtn or not self.anchorBtn:IsMouseOver()) then
                    self:Hide()
                end
            end
        end)

        self.shareMenu = menu
    end

    local menu = self.shareMenu
    if menu:IsShown() and menu.currentQuestID == quest.id and menu.anchorBtn == anchorBtn then
        menu:Hide()
        return
    end

    menu.currentQuestID = quest.id
    menu.anchorBtn = anchorBtn

    local qID = quest.id
    local qTitle = StripChatFormatting((QuestData and QuestData:GetQuestField(qID, "name", quest.name or quest.title)) or quest.name or quest.title or "Quest")
    menu.title:SetText(string.format(L.QuestShareMenuTitle or "Share Quest: %s", qTitle))

    local inParty = (_G.IsInGroup and _G.IsInGroup()) or false
    local inRaid = (_G.IsInRaid and _G.IsInRaid()) or false
    local inInstance = (_G.IsInGroup and _G.LE_PARTY_CATEGORY_INSTANCE and _G.IsInGroup(_G.LE_PARTY_CATEGORY_INSTANCE)) or false
    local inGuild = (_G.IsInGuild and _G.IsInGuild()) or false
    local _, logIdx = GetOfficialQuestLink(qID, qTitle)

    local options = {
        { label = L.QuestShareParty or "Share to Party (/p)", mode = "PARTY", enabled = inParty, color = { 0.45, 0.78, 1.0 } },
        { label = L.QuestShareRaid or "Share to Raid (/ra)", mode = "RAID", enabled = inRaid, color = { 1.0, 0.55, 0.20 } },
    }
    if inInstance then
        options[#options + 1] = { label = L.QuestShareInstance or "Share to Instance (/i)", mode = "INSTANCE_CHAT", enabled = true, color = { 1.0, 0.65, 0.25 } }
    end
    options[#options + 1] = { label = L.QuestShareGuild or "Share to Guild (/g)", mode = "GUILD", enabled = inGuild, color = { 0.35, 0.95, 0.45 } }
    options[#options + 1] = { label = L.QuestShareInsertChat or "Insert into Chat Input", mode = "CHAT_INPUT", enabled = true, color = { 1.0, 0.85, 0.25 } }

    if logIdx and inParty then
        options[#options + 1] = { label = L.QuestSharePushLog or "Push Quest to Party (Quest Log)", mode = "PUSH_LOG", enabled = true, color = { 0.40, 0.95, 0.80 } }
    end

    local rowH = 22
    local maxW = 220
    for i = 1, #options do
        local opt = options[i]
        local item = menu.items[i]
        if not item then
            item = CreateFrame("Button", nil, menu, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            item:SetHeight(rowH - 2)
            Utils.SetBackdrop(item, Media.Backdrops.Row, { 0.12, 0.13, 0.16, 0.95 }, Colors.Border)

            local txt = item:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            txt:SetPoint("LEFT", item, "LEFT", 8, 0)
            txt:SetPoint("RIGHT", item, "RIGHT", -8, 0)
            txt:SetJustifyH("LEFT")
            if txt.SetWordWrap then txt:SetWordWrap(false) end
            SafeSetFont(txt, 11)
            item.text = txt

            item:SetScript("OnEnter", function(self)
                if self.optEnabled then
                    Utils.SetBackgroundColor(self, Colors.ElementHover)
                    Utils.SetBorderColor(self, Colors.AccentGold)
                end
            end)
            item:SetScript("OnLeave", function(self)
                Utils.SetBackgroundColor(self, self.optEnabled and { 0.12, 0.13, 0.16, 0.95 } or { 0.08, 0.08, 0.10, 0.70 })
                Utils.SetBorderColor(self, Colors.Border)
            end)
            item:SetScript("OnClick", function(self)
                menu:Hide()
                if self.questRef and self.optMode then
                    QuestFrame:ShareQuest(self.questRef, self.optMode)
                end
            end)
            menu.items[i] = item
        end

        item.questRef = quest
        item.optMode = opt.mode
        item.optEnabled = opt.enabled
        item.text:SetText(opt.label)
        if opt.enabled then
            item.text:SetTextColor(opt.color[1], opt.color[2], opt.color[3], 1.0)
            Utils.SetBackgroundColor(item, { 0.12, 0.13, 0.16, 0.95 })
        else
            item.text:SetTextColor(0.45, 0.45, 0.48, 0.85)
            Utils.SetBackgroundColor(item, { 0.08, 0.08, 0.10, 0.70 })
        end
        Utils.SetBorderColor(item, Colors.Border)

        local w = (item.text.GetUnboundedStringWidth and item.text:GetUnboundedStringWidth()) or item.text:GetStringWidth() or 180
        if w + 32 > maxW then maxW = math.ceil(w + 32) end
        item:Show()
    end

    for i = #options + 1, #menu.items do
        menu.items[i]:Hide()
    end

    menu:SetSize(maxW, 32 + (#options * rowH))
    for i = 1, #options do
        local item = menu.items[i]
        item:ClearAllPoints()
        item:SetPoint("TOPLEFT", menu, "TOPLEFT", 6, -28 - ((i - 1) * rowH))
        item:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -6, -28 - ((i - 1) * rowH))
    end

    menu:ClearAllPoints()
    if anchorBtn then
        menu:SetPoint("TOPRIGHT", anchorBtn, "BOTTOMRIGHT", 0, -2)
    else
        menu:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end
    menu:Show()
end

-- =========================================================================
-- 4. Render Quest List (Right Panel) & Selected Quest Details (Left Panel)
-- =========================================================================
local function AcquireTextBlock(detailChild, idx, width)
    local block = detailChild.textBlocks[idx]
    if not block then
        block = detailChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        block:SetJustifyH("LEFT")
        block:SetJustifyV("TOP")
        if block.SetWordWrap then block:SetWordWrap(true) end
        SafeSetFont(block, 11)
        detailChild.textBlocks[idx] = block
    end
    block:ClearAllPoints()
    block:SetWidth(width or 516)
    block:Show()
    return block
end

local function AcquireChainStepButton(detailChild, idx, width)
    local btn = detailChild.chainButtons[idx]
    if not btn then
        local L = Prettier.L or {}
        btn = CreateFrame("Button", nil, detailChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(width or 516, 24)
        Utils.SetBackdrop(btn, Media.Backdrops.Row, { 0.10, 0.10, 0.13, 0.95 }, Colors.Border)

        -- Right-side dedicated [Auf Karte anzeigen] button on each chain row (always single-line, aligned with detailHeader.mapPinBtn)
        local mapBtn = CreateFrame("Button", nil, btn, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        mapBtn:SetSize(132, 18)
        mapBtn:SetPoint("RIGHT", btn, "RIGHT", -4, 0)
        mapBtn:SetFrameLevel(btn:GetFrameLevel() + 3)
        Utils.SetBackdrop(mapBtn, Media.Backdrops.Row, { 0.14, 0.19, 0.14, 0.98 }, { 0.30, 0.65, 0.35, 0.95 })
        btn.mapBtn = mapBtn

        local pinIcon = mapBtn:CreateTexture(nil, "ARTWORK")
        pinIcon:SetSize(12, 12)
        pinIcon:SetPoint("LEFT", mapBtn, "LEFT", 6, 0)
        pinIcon:SetTexture("Interface\\WorldMap\\UI-World-Icon")
        mapBtn.icon = pinIcon

        local mapLabel = mapBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        mapLabel:SetPoint("LEFT", pinIcon, "RIGHT", 4, 0)
        mapLabel:SetJustifyH("LEFT")
        if mapLabel.SetWordWrap then mapLabel:SetWordWrap(false) end
        if mapLabel.SetNonSpaceWrap then mapLabel:SetNonSpaceWrap(false) end
        SafeSetFont(mapLabel, 10)
        mapLabel:SetTextColor(0.45, 1.0, 0.55, 1.0)
        mapLabel:SetText(L.QuestShowOnMap or "Show on Map")
        mapBtn.label = mapLabel

        local mapTextW = (mapLabel.GetUnboundedStringWidth and mapLabel:GetUnboundedStringWidth()) or mapLabel:GetStringWidth() or 100
        mapBtn:SetWidth(math.max(132, math.ceil(mapTextW + 26)))

        mapBtn:SetScript("OnEnter", function(self)
            Utils.SetBackgroundColor(self, { 0.20, 0.30, 0.20, 1.0 })
            Utils.SetBorderColor(self, { 0.45, 0.90, 0.50, 1.0 })
            local parentBtn = self:GetParent()
            local s = parentBtn and parentBtn.stepData
            local Loc = Prettier.L or {}
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(Loc.QuestShowOnMap or "Show on Map", 0.45, 1.0, 0.55)
            if s and s.startMap then
                local QuestData = Prettier.QuestData
                local npc = (QuestData and QuestData:LocalizeFreeText(s.startMap.label)) or s.startMap.label or s.pickup or ""
                local rawX = tonumber(s.startMap.x) or 0.5
                local rawY = tonumber(s.startMap.y) or 0.5
                local pctX = (rawX > 1.0) and rawX or (rawX * 100.0)
                local pctY = (rawY > 1.0) and rawY or (rawY * 100.0)
                if npc ~= "" then
                    GameTooltip:AddLine(string.format("%s (%.1f, %.1f)", npc, pctX, pctY), 1, 0.85, 0.2, true)
                end
            end
            GameTooltip:AddLine(Loc.QuestShowOnMapTooltip or "Opens the World Map and marks the quest giver location.", 0.85, 0.85, 0.85, true)
            GameTooltip:Show()
        end)
        mapBtn:SetScript("OnLeave", function(self)
            Utils.SetBackgroundColor(self, { 0.14, 0.19, 0.14, 0.98 })
            Utils.SetBorderColor(self, { 0.30, 0.65, 0.35, 0.95 })
            GameTooltip:Hide()
        end)
        mapBtn:SetScript("OnClick", function(self)
            local parentBtn = self:GetParent()
            if parentBtn and parentBtn.stepData and parentBtn.stepData.startMap then
                QuestFrame:ShowLocationOnWorldMap(parentBtn.stepData.startMap, parentBtn.stepData.name, parentBtn.stepData.turnin, false)
            end
        end)

        -- Compact status pill on each chain step row (Erledigt / Fertig / Im Log / Offen / Gesperrt)
        local statusBadge = CreateFrame("Frame", nil, btn, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        statusBadge:SetSize(56, 16)
        statusBadge:SetPoint("RIGHT", mapBtn, "LEFT", -6, 0)
        statusBadge:SetFrameLevel(btn:GetFrameLevel() + 2)
        Utils.SetBackdrop(statusBadge, Media.Backdrops.Row, { 0.14, 0.14, 0.18, 0.94 }, { 0.40, 0.40, 0.48, 0.85 })
        local statusBadgeText = statusBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        statusBadgeText:SetPoint("CENTER", statusBadge, "CENTER", 0, 0)
        statusBadgeText:SetJustifyH("CENTER")
        if statusBadgeText.SetWordWrap then statusBadgeText:SetWordWrap(false) end
        SafeSetFont(statusBadgeText, 9)
        statusBadge.text = statusBadgeText
        btn.statusBadge = statusBadge

        local text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        text:SetPoint("LEFT", btn, "LEFT", 5, 0)
        text:SetPoint("RIGHT", statusBadge, "LEFT", -6, 0)
        text:SetJustifyH("LEFT")
        if text.SetWordWrap then text:SetWordWrap(false) end
        SafeSetFont(text, 11)
        btn.text = text

        btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        btn:SetScript("OnEnter", function(self)
            Utils.SetBackgroundColor(self, Colors.ElementHover)
            Utils.SetBorderColor(self, Colors.BorderLight)
            if self.stepData then
                local s = self.stepData
                local Loc = Prettier.L or {}
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                local roleSuffix = ""
                if s.role == "CURRENT" then
                    roleSuffix = "  |cffffd100(" .. (Loc.QuestChainCurrentTag or "Current") .. ")|r"
                elseif s.role == "FOLLOWUP" then
                    roleSuffix = "  |cff7ec8e3(" .. (Loc.QuestChainFollowupTag or "Follow-up") .. ")|r"
                elseif s.index == 1 then
                    roleSuffix = "  |cffffb833(" .. (Loc.QuestChainStartTag or "Start") .. ")|r"
                end
                GameTooltip:SetText(string.format("%d. %s%s", s.index or 1, s.name or "Quest", roleSuffix), 1, 0.82, 0)
                if s.completed then
                    GameTooltip:AddLine(ICON_COMPLETED .. "  " .. (Loc.QuestAlreadyCompleted or "Quest already completed"), 0.35, 0.92, 0.50, true)
                elseif self.stepState == "READY" then
                    GameTooltip:AddLine(ICON_IN_LOG .. "  " .. (Loc.QuestStatusReady or "Ready to Turn In!"), 0.35, 0.95, 0.55, true)
                elseif s.inLog then
                    GameTooltip:AddLine(ICON_IN_LOG .. "  " .. (Loc.QuestAlreadyInLog or "Quest is currently in your Quest Log"), 0.45, 0.88, 1.0, true)
                elseif self.stepState == "LOCKED" then
                    GameTooltip:AddLine(ICON_LOCKED .. "  " .. (Loc.QuestStepStatusLockedTooltip or "Locked — complete earlier quest(s) in the chain first"), 1.0, 0.65, 0.25, true)
                else
                    GameTooltip:AddLine(ICON_AVAILABLE .. "  " .. (Loc.QuestStepStatusAvailableTooltip or "Available — can be accepted directly"), 1.0, 0.85, 0.25, true)
                end
                if s.level then
                    GameTooltip:AddLine(string.format(Loc.QuestLevelFormat or "Level %d (Min %d)", s.level, s.minLevel or s.level), 0.8, 0.8, 0.8)
                end
                if s.pickup and s.pickup ~= "" then
                    GameTooltip:AddLine((Loc.QuestStartsAt or "Starts at:") .. " |cffffffff" .. s.pickup .. "|r", 1, 0.85, 0.3, true)
                end
                if s.turnin and s.turnin ~= "" then
                    GameTooltip:AddLine((Loc.QuestTurnInAt or "Turn in at:") .. " |cffffffff" .. s.turnin .. "|r", 0.6, 1.0, 0.6, true)
                end
                if s.objective and s.objective ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(s.objective, 0.9, 0.9, 0.9, true)
                end
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(Loc.QuestRowShareHint or "|cffffd100Shift-Click:|r Chat Link   •   |cffffd100Right-Click:|r Share Quest", 0.65, 0.82, 1.0, true)
                GameTooltip:Show()
            end
        end)
        btn:SetScript("OnLeave", function(self)
            Utils.SetBackgroundColor(self, self.defaultBgColor or (self.isCurrentQuest and Colors.ElementActive or { 0.10, 0.10, 0.13, 0.95 }))
            Utils.SetBorderColor(self, self.defaultBorderColor or (self.isCurrentQuest and Colors.AccentGold or Colors.Border))
            GameTooltip:Hide()
        end)
        -- Left-Click displays quest details (or selects quest in list if in same instance); Shift+Left-Click quick-shares; Right-Click opens Share Menu!
        btn:SetScript("OnClick", function(self, button)
            if not self.stepData then return end
            local s = self.stepData
            local stepQuest = {
                id = s.id,
                name = s.name,
                level = s.level,
                requires = s.minLevel or s.level,
                pickup = s.pickup,
                turnin = s.turnin,
                objective = s.objective,
                startMap = s.startMap,
            }
            if button == "RightButton" then
                QuestFrame:ToggleShareMenu(self, stepQuest)
                return
            elseif IsShiftKeyDown() then
                QuestFrame:ShareQuest(stepQuest, "AUTO")
                return
            end
            local stepID = s.id
            if s.inCurrentInstance and stepID then
                QuestFrame.selectedQuestID = stepID
                QuestFrame.activeChainStepID = nil
            elseif stepID == QuestFrame.selectedQuestID then
                QuestFrame.activeChainStepID = nil
            else
                QuestFrame.activeChainStepID = stepID
            end
            QuestFrame:RefreshQuestList(true)
        end)

        detailChild.chainButtons[idx] = btn
    end
    if btn.mapBtn and btn.mapBtn.label then
        local L = Prettier.L or {}
        btn.mapBtn.label:SetText(L.QuestShowOnMap or "Show on Map")
        local mapTextW = (btn.mapBtn.label.GetUnboundedStringWidth and btn.mapBtn.label:GetUnboundedStringWidth()) or btn.mapBtn.label:GetStringWidth() or 100
        btn.mapBtn:SetWidth(math.max(132, math.ceil(mapTextW + 26)))
    end
    btn:ClearAllPoints()
    btn:SetWidth(width or 516)
    btn:Show()
    return btn
end

local function FindFullQuestByID(questID)
    if not questID or not Prettier.QuestData or not Prettier.QuestData.INSTANCE_QUESTS then return nil end
    for _, qList in pairs(Prettier.QuestData.INSTANCE_QUESTS) do
        if type(qList) == "table" then
            for i = 1, #qList do
                if qList[i] and qList[i].id == questID then
                    return qList[i]
                end
            end
        end
    end
    return nil
end

function QuestFrame:RenderSelectedQuestDetails(baseQuest)
    if not self.frame then return end
    local rightPanel = self.frame
    local detailHeader = rightPanel.detailHeader
    local detailChild = rightPanel.detailChild
    local detailScroll = rightPanel.scroll
    local QuestData = Prettier.QuestData
    local L = Prettier.L or {}

    for i = 1, #detailChild.textBlocks do detailChild.textBlocks[i]:Hide() end
    for i = 1, #detailChild.chainButtons do detailChild.chainButtons[i]:Hide() end
    for i = 1, #detailChild.rewardCards do detailChild.rewardCards[i]:Hide() end
    if detailChild.starterCard then detailChild.starterCard:Hide() end

    if not baseQuest or not QuestData then
        detailHeader.qTitle:SetText(L.Quests or "Quests")
        detailHeader.qMeta:SetText("")
        rightPanel.mapPinBtn:Hide()
        if rightPanel.shareBtn then
            rightPanel.shareBtn.questData = nil
            rightPanel.shareBtn:Hide()
        end
        detailChild:SetHeight(10)
        UpdateQuestScrollBar(detailScroll, 10, 404)
        return
    end

    local baseQID = baseQuest.id
    local _, curInstKey = QuestData:GetCurrentInstanceQuests()
    local fullChain = QuestData.GetFullChain and QuestData:GetFullChain(baseQID, self.factionFilter, curInstKey) or nil
    local chainSteps = fullChain and fullChain.steps or nil
    PreloadQuestForLink(baseQID)
    if chainSteps then
        for i = 1, #chainSteps do
            if chainSteps[i] and chainSteps[i].id then
                PreloadQuestForLink(chainSteps[i].id)
            end
        end
    end

    -- Determine whether the user clicked an external step in the chain or is viewing the base quest
    local quest = baseQuest
    local viewedChainIdx = fullChain and fullChain.currentIndex or nil
    if self.activeChainStepID and self.activeChainStepID ~= baseQID and chainSteps then
        for i = 1, #chainSteps do
            local step = chainSteps[i]
            if step and step.id == self.activeChainStepID then
                local fullQ = step.fullQuest or FindFullQuestByID(step.id)
                local det = step.details or (QuestData.PREREQ_DETAILS and QuestData.PREREQ_DETAILS[step.id]) or {}
                viewedChainIdx = i
                quest = {
                    id = step.id,
                    name = step.name or (fullQ and fullQ.name) or det.name,
                    level = step.level or (fullQ and fullQ.level) or det.level or baseQuest.level,
                    requires = step.minLevel or (fullQ and fullQ.requires) or det.requires or step.level or baseQuest.requires,
                    faction = (fullQ and fullQ.faction) or det.faction or baseQuest.faction,
                    pickup = step.pickup or (fullQ and fullQ.pickup) or det.pickup,
                    turnin = step.turnin or (fullQ and fullQ.turnin) or det.turnin,
                    objective = step.objective or (fullQ and fullQ.objective) or det.objective,
                    description = (fullQ and fullQ.description) or det.description,
                    note = (fullQ and fullQ.note) or det.note,
                    startItem = (fullQ and fullQ.startItem) or det.startItem,
                    noteItem = (fullQ and fullQ.noteItem) or det.noteItem,
                    startMap = step.startMap or (fullQ and fullQ.startMap) or det.map,
                    turninMap = (fullQ and fullQ.turninMap) or det.turninMap,
                    xp = (fullQ and fullQ.xp) or det.xp,
                    money = (fullQ and fullQ.money) or det.money,
                    rewardSummary = (fullQ and fullQ.rewardSummary) or det.rewardSummary,
                    rewardItems = (fullQ and fullQ.rewardItems) or det.rewardItems,
                    noteRewardItems = (fullQ and fullQ.noteRewardItems) or det.noteRewardItems,
                }
                break
            end
        end
    end

    local qID = quest.id
    local qTitle = QuestData:GetQuestField(qID, "name", quest.name or quest.title) or ("Quest #" .. tostring(qID))
    local status = QuestData:GetQuestStatus(quest)

    detailHeader.qTitle:SetText(qTitle)
    detailHeader.qTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)

    local lvl = quest.level or 60
    local minLvl = quest.requires or quest.minLevel or lvl
    local lvlStr = string.format(L.QuestLevelFormat or "Level %d (Min %d)", lvl, minLvl)

    local facStr = ""
    if quest.faction == "Alliance" then
        facStr = "|cff4a9eff" .. (L.QuestFilterAlliance or "Alliance") .. "|r"
    elseif quest.faction == "Horde" then
        facStr = "|cffff4a4a" .. (L.QuestFilterHorde or "Horde") .. "|r"
    else
        facStr = "|cffcccccc" .. (L.QuestFilterAll or "Both") .. "|r"
    end

    -- Status string with crisp Blizzard texture icons (no missing Unicode glyphs!)
    local statusStr = ""
    if status.state == "COMPLETED" then
        statusStr = ICON_COMPLETED .. " |cff2ecc71" .. (L.QuestStatusCompleted or "Completed") .. "|r"
    elseif status.state == "READY" then
        statusStr = ICON_IN_LOG .. " |cff2ecc71" .. (L.QuestStatusReady or "Ready to Turn In") .. "|r"
    elseif status.state == "IN_LOG" then
        statusStr = ICON_IN_LOG .. " |cff00ccff" .. (L.QuestStatusInLog or "In Quest Log") .. "|r"
    elseif status.state == "CHAIN_LOCKED" then
        statusStr = ICON_LOCKED .. " |cffff9933" .. string.format(L.QuestStatusChainLocked or "Prereq (%d/%d)", status.chainDone or 0, status.chainTotal or 1) .. "|r"
    else
        statusStr = ICON_AVAILABLE .. " |cffffd100" .. (L.QuestStatusAvailable or "Available") .. "|r"
    end

    local chainMetaStr = ""
    if fullChain and fullChain.totalSteps and fullChain.totalSteps > 1 then
        local stepPos = viewedChainIdx or fullChain.currentIndex or 1
        if stepPos == 1 then
            chainMetaStr = "   •   |cffffc94d" .. string.format(L.QuestChainMetaStartFormat or "Start (Step %d/%d)", stepPos, fullChain.totalSteps) .. "|r"
        else
            chainMetaStr = "   •   |cffffb833" .. string.format(L.QuestChainMetaFormat or "Step %d/%d", stepPos, fullChain.totalSteps) .. "|r"
        end
    end

    if rightPanel.legendBtn and rightPanel.legendBtn.label then
        rightPanel.legendBtn.label:SetText("?  " .. (L.QuestLegendBtn or "Legend"))
        local legW = (rightPanel.legendBtn.label.GetUnboundedStringWidth and rightPanel.legendBtn.label:GetUnboundedStringWidth()) or rightPanel.legendBtn.label:GetStringWidth() or 46
        rightPanel.legendBtn:SetWidth(math.max(58, math.ceil(legW + 14)))
    end

    detailHeader.qMeta:SetText(lvlStr .. "   •   " .. facStr .. "   •   " .. statusStr .. chainMetaStr)

    local startLoc = QuestData:GetQuestStartMap(quest)
    local turninLoc = QuestData:GetQuestTurninMap(quest)
    local rawTurnin = QuestData:GetQuestField(qID, "turnin", quest.turnin)
    local mapBtn = rightPanel.mapPinBtn
    local shareBtn = rightPanel.shareBtn

    if startLoc or turninLoc then
        if mapBtn.label then
            mapBtn.label:SetText(L.QuestShowOnMap or "Show on Map")
            local pinTextW = (mapBtn.label.GetUnboundedStringWidth and mapBtn.label:GetUnboundedStringWidth()) or mapBtn.label:GetStringWidth() or 100
            mapBtn:SetWidth(math.max(132, math.ceil(pinTextW + 26)))
        end
        mapBtn.targetLoc = startLoc or turninLoc
        mapBtn.turninLoc = turninLoc
        mapBtn.isTurnInOnly = (not startLoc and turninLoc ~= nil)
        mapBtn.questTitle = qTitle
        mapBtn.turnInText = rawTurnin
        mapBtn:Show()
    else
        mapBtn.targetLoc = nil
        mapBtn.turninLoc = nil
        mapBtn:Hide()
    end

    if shareBtn then
        if shareBtn.label then
            shareBtn.label:SetText(L.QuestShareBtn or "Share")
            local shareTextW = (shareBtn.label.GetUnboundedStringWidth and shareBtn.label:GetUnboundedStringWidth()) or shareBtn.label:GetStringWidth() or 48
            shareBtn:SetWidth(math.max(64, math.ceil(shareTextW + 24)))
        end
        shareBtn.questData = quest
        shareBtn:ClearAllPoints()
        if mapBtn:IsShown() then
            shareBtn:SetPoint("RIGHT", mapBtn, "LEFT", -5, 0)
        else
            shareBtn:SetPoint("TOPRIGHT", detailHeader, "TOPRIGHT", -4, -5)
        end
        shareBtn:Show()
    end

    local yOffset = -6
    local textIdx = 0
    local chainIdx = 0
    local rewardIdx = 0

    local function AddParagraph(text, fontSize, r, g, b, spacingBefore)
        if not text or text == "" then return end
        yOffset = yOffset - (spacingBefore or 5)
        textIdx = textIdx + 1
        local fs = AcquireTextBlock(detailChild, textIdx, 506)
        SafeSetFont(fs, fontSize or 11)
        fs:SetTextColor(r or 0.9, g or 0.9, b or 0.9, 1.0)
        fs:SetPoint("TOPLEFT", detailChild, "TOPLEFT", 5, yOffset)
        fs:SetText(text)
        local h = fs:GetStringHeight() or 15
        yOffset = yOffset - h - 3
    end

    -- 1. Pickup & Turn-in
    local pickupText = QuestData:GetQuestField(qID, "pickup", quest.pickup)
    if pickupText and pickupText ~= "" then
        AddParagraph("|cffffd100" .. (L.QuestStartsAt or "Starts at:") .. "|r |cffffffff" .. pickupText .. "|r", 11, 1, 1, 1, 2)
    end

    local starterItemID = quest.startItem or quest.noteItem
    if starterItemID and detailChild.starterCard then
        yOffset = yOffset - 4
        local sCard = detailChild.starterCard
        sCard:ClearAllPoints()
        sCard:SetPoint("TOPLEFT", detailChild, "TOPLEFT", 0, yOffset)
        PopulateRewardCardItem(sCard, starterItemID, pickupText)
        sCard:Show()
        yOffset = yOffset - 36
    end

    if rawTurnin and rawTurnin ~= "" then
        AddParagraph("|cff66e680" .. (L.QuestTurnInAt or "Turn in at:") .. "|r |cffffffff" .. rawTurnin .. "|r", 11, 1, 1, 1, 2)
    end

    -- 2. Full Quest Chain (Prerequisites -> Current -> Follow-ups; Click row = Switch/Preview; Right button = World Map)
    if fullChain and chainSteps and #chainSteps > 1 then
        local stepPos = viewedChainIdx or fullChain.currentIndex or 1
        local completedInChain = fullChain.completedCount or 0
        local firstOpenIdx = fullChain.firstIncompleteIndex
        local chainHeaderText = string.format(L.QuestChainFullProgressHeader or "Quest Chain — Step %d of %d (%d/%d completed):", stepPos, #chainSteps, completedInChain, #chainSteps)
        AddParagraph("|cffffb833" .. chainHeaderText .. "|r", 11, 1, 0.72, 0.2, 8)
        for i = 1, #chainSteps do
            local step = chainSteps[i]
            chainIdx = chainIdx + 1
            local cBtn = AcquireChainStepButton(detailChild, chainIdx, 516)
            cBtn:SetPoint("TOPLEFT", detailChild, "TOPLEFT", 0, yOffset - 1)
            cBtn.stepData = step

            local isViewingThisStep = (qID == step.id)
            cBtn.isCurrentQuest = isViewingThisStep

            local stepReady = false
            if step.inLog and step.id and QuestData.GetQuestObjectivesProgress then
                local _, allDone = QuestData:GetQuestObjectivesProgress(step.id)
                stepReady = allDone == true
            end

            local stepState = "OPEN"
            if step.completed then
                stepState = "DONE"
            elseif stepReady then
                stepState = "READY"
            elseif step.inLog then
                stepState = "IN_LOG"
            elseif firstOpenIdx and i > firstOpenIdx then
                stepState = "LOCKED"
            end
            cBtn.stepState = stepState

            local defaultBg = { 0.10, 0.10, 0.13, 0.95 }
            local defaultBorder = Colors.Border
            if isViewingThisStep then
                defaultBg = Colors.ElementActive
                defaultBorder = Colors.AccentGold
            elseif stepState == "DONE" then
                defaultBg = { 0.07, 0.10, 0.08, 0.92 }
                defaultBorder = { 0.18, 0.32, 0.22, 0.80 }
            elseif stepState == "READY" or stepState == "IN_LOG" then
                defaultBg = { 0.08, 0.12, 0.16, 0.95 }
                defaultBorder = { 0.22, 0.44, 0.58, 0.85 }
            end
            cBtn.defaultBgColor = defaultBg
            cBtn.defaultBorderColor = defaultBorder
            Utils.SetBackgroundColor(cBtn, defaultBg)
            Utils.SetBorderColor(cBtn, defaultBorder)

            local stepIcon = ICON_AVAILABLE
            local stepColor = isViewingThisStep and "|cffffd100" or "|cffdddddd"
            local badgeText, badgeBg, badgeBorder, badgeFg
            if stepState == "DONE" then
                stepIcon = ICON_COMPLETED
                stepColor = isViewingThisStep and "|cffffd100" or "|cff8aa892"
                badgeText = L.QuestStepStatusDone or "Done"
                badgeBg = { 0.08, 0.22, 0.12, 0.94 }
                badgeBorder = { 0.24, 0.68, 0.36, 0.85 }
                badgeFg = { 0.42, 0.95, 0.55, 1.0 }
            elseif stepState == "READY" then
                stepIcon = ICON_IN_LOG
                stepColor = isViewingThisStep and "|cffffd100" or "|cff45f57a"
                badgeText = L.QuestReadyBadge or "Ready"
                badgeBg = { 0.08, 0.25, 0.14, 0.95 }
                badgeBorder = { 0.28, 0.82, 0.44, 0.90 }
                badgeFg = { 0.45, 0.98, 0.60, 1.0 }
            elseif stepState == "IN_LOG" then
                stepIcon = ICON_IN_LOG
                stepColor = isViewingThisStep and "|cffffd100" or "|cff66d9ff"
                badgeText = L.QuestInLogBadge or "In Log"
                badgeBg = { 0.08, 0.19, 0.26, 0.94 }
                badgeBorder = { 0.24, 0.62, 0.82, 0.85 }
                badgeFg = { 0.45, 0.88, 1.0, 1.0 }
            elseif stepState == "LOCKED" then
                stepIcon = ICON_LOCKED
                stepColor = isViewingThisStep and "|cffffd100" or "|cffc8a88a"
                badgeText = L.QuestStepStatusLocked or "Locked"
                badgeBg = { 0.22, 0.12, 0.06, 0.94 }
                badgeBorder = { 0.72, 0.42, 0.18, 0.82 }
                badgeFg = { 1.0, 0.68, 0.32, 1.0 }
            else
                stepIcon = ICON_AVAILABLE
                stepColor = isViewingThisStep and "|cffffd100" or "|cffffffff"
                badgeText = L.QuestStepStatusOpen or "Open"
                badgeBg = { 0.22, 0.18, 0.06, 0.94 }
                badgeBorder = { 0.82, 0.66, 0.22, 0.85 }
                badgeFg = { 1.0, 0.86, 0.32, 1.0 }
            end

            local lvlPrefix = step.level and string.format((isViewingThisStep and "|cffffd100[%d]|r " or (step.completed and "|cff6e8575[%d]|r " or "|cff999999[%d]|r ")), step.level) or ""
            local roleTag = ""
            if isViewingThisStep then
                roleTag = "  |cffffd100(" .. (L.QuestChainCurrentTag or "Current") .. ")|r"
            elseif i == 1 then
                roleTag = "  |cffffb833(" .. (L.QuestChainStartTag or "Start") .. ")|r"
            elseif step.role == "FOLLOWUP" then
                roleTag = "  |cff7ec8e3(" .. (L.QuestChainFollowupTag or "Follow-up") .. ")|r"
            end

            local rightAnchor = cBtn
            local rightPad = -6
            if step.startMap then
                cBtn.mapBtn:Show()
                rightAnchor = cBtn.mapBtn
                rightPad = -5
            else
                cBtn.mapBtn:Hide()
            end

            if cBtn.statusBadge then
                cBtn.statusBadge.text:SetText(badgeText)
                Utils.SetBackgroundColor(cBtn.statusBadge, badgeBg)
                Utils.SetBorderColor(cBtn.statusBadge, badgeBorder)
                cBtn.statusBadge.text:SetTextColor(badgeFg[1], badgeFg[2], badgeFg[3], badgeFg[4])
                local bW = (cBtn.statusBadge.text.GetUnboundedStringWidth and cBtn.statusBadge.text:GetUnboundedStringWidth()) or cBtn.statusBadge.text:GetStringWidth() or 42
                cBtn.statusBadge:SetWidth(math.max(48, math.ceil(bW + 12)))
                cBtn.statusBadge:ClearAllPoints()
                if rightAnchor == cBtn then
                    cBtn.statusBadge:SetPoint("RIGHT", cBtn, "RIGHT", -5, 0)
                else
                    cBtn.statusBadge:SetPoint("RIGHT", rightAnchor, "LEFT", rightPad, 0)
                end
                cBtn.statusBadge:Show()
                rightAnchor = cBtn.statusBadge
                rightPad = -6
            end

            cBtn.text:ClearAllPoints()
            cBtn.text:SetPoint("LEFT", cBtn, "LEFT", 5, 0)
            if rightAnchor == cBtn then
                cBtn.text:SetPoint("RIGHT", cBtn, "RIGHT", -8, 0)
            else
                cBtn.text:SetPoint("RIGHT", rightAnchor, "LEFT", rightPad, 0)
            end
            cBtn.text:SetText(string.format("%s  %d. %s%s%s|r%s", stepIcon, i, lvlPrefix, stepColor, step.name or "Quest", roleTag))
            yOffset = yOffset - 26
        end
        yOffset = yOffset - 2
    end

    -- 3. Objective & Live Progress
    local objectiveText = QuestData:GetQuestField(qID, "objective", quest.objective)
    local liveProgress = status.progress
    if (objectiveText and objectiveText ~= "") or (liveProgress and #liveProgress > 0) then
        AddParagraph("|cffffd100" .. (L.QuestObjectiveHeader or "Objective & Progress:") .. "|r", 11, 1, 0.82, 0, 8)
        if objectiveText and objectiveText ~= "" then
            AddParagraph(objectiveText, 11, 0.92, 0.92, 0.92, 2)
        end
        if liveProgress and #liveProgress > 0 then
            for i = 1, #liveProgress do
                local obj = liveProgress[i]
                if obj and obj.text and obj.text ~= "" then
                    local iconPrefix = obj.finished and (ICON_COMPLETED .. " |cff2ecc71") or (ICON_BULLET .. " |cff00ccff")
                    AddParagraph(iconPrefix .. obj.text .. "|r", 11, 1, 1, 1, 2)
                end
            end
        end
    end

    -- 4. Quest Description
    local learned = QuestData:GetLearnedQuestText(qID)
    local descText = (learned and learned.description) or quest.description
    if descText and descText ~= "" and descText ~= objectiveText then
        AddParagraph("|cffffd100" .. (L.QuestDescriptionHeader or "Quest Text:") .. "|r", 11, 1, 0.82, 0, 8)
        AddParagraph(descText, 11, 0.82, 0.82, 0.85, 2)
    end

    -- 5. Notes
    local noteText = QuestData:GetQuestField(qID, "note", quest.note)
    if noteText and noteText ~= "" then
        AddParagraph("|cffffb833" .. (L.QuestNotesHeader or "Notes:") .. "|r", 11, 1, 0.72, 0.2, 8)
        AddParagraph("|cffe6d299" .. noteText .. "|r", 11, 0.9, 0.82, 0.6, 2)
    end

    -- 6. Rewards (2-Column Grid of Interactive Reward Cards!)
    local rewardItems = quest.rewardItems or {}
    local noteRewardItems = quest.noteRewardItems or {}
    local staticReward = QuestData:GetStaticRewardSummary(quest)

    local hasAnyReward = (#rewardItems > 0) or (#noteRewardItems > 0)
        or (staticReward and ((staticReward.xp and staticReward.xp > 0) or (staticReward.money and staticReward.money > 0) or (staticReward.summaryText and staticReward.summaryText ~= "")))

    local rewardStartY = nil
    local allItems = {}
    if hasAnyReward then
        AddParagraph("|cffffd100" .. (L.QuestRewardsHeader or "Rewards:") .. "|r", 11, 1, 0.82, 0, 8)

        if staticReward then
            local summaryParts = {}
            if staticReward.xp and staticReward.xp > 0 then
                summaryParts[#summaryParts + 1] = string.format("|cffb388ff%d XP|r", staticReward.xp)
            end
            if staticReward.money and staticReward.money > 0 then
                local mStr = FormatMoneyString(staticReward.money)
                if mStr then summaryParts[#summaryParts + 1] = mStr end
            end
            if staticReward.summaryText and staticReward.summaryText ~= "" then
                summaryParts[#summaryParts + 1] = "|cff66ccff" .. staticReward.summaryText .. "|r"
            end
            if #summaryParts > 0 then
                AddParagraph(table.concat(summaryParts, "   •   "), 11, 0.9, 0.9, 0.9, 2)
            end
        end

        local seenItems = {}
        local function CollectItemList(list)
            for _, entry in ipairs(list) do
                local idKey = type(entry) == "table" and (entry[1] or entry.id or entry[2]) or entry
                if idKey and not seenItems[idKey] then
                    seenItems[idKey] = true
                    allItems[#allItems + 1] = entry
                end
            end
        end
        CollectItemList(rewardItems)
        CollectItemList(noteRewardItems)

        if #allItems > 0 then
            yOffset = yOffset - 4
            rewardStartY = yOffset
            local totalRows = math.ceil(#allItems / 2)
            yOffset = yOffset - totalRows * 35
        end
    end

    local totalHeight = math.abs(yOffset) + 10
    UpdateQuestScrollBar(detailScroll, totalHeight, 404)
    local rowWidth = 516

    for i = 1, textIdx do
        if detailChild.textBlocks[i] then
            detailChild.textBlocks[i]:SetWidth(rowWidth - 10)
        end
    end
    for i = 1, chainIdx do
        if detailChild.chainButtons[i] then
            detailChild.chainButtons[i]:SetWidth(rowWidth)
        end
    end
    if detailChild.starterCard and detailChild.starterCard:IsShown() then
        detailChild.starterCard:SetWidth(rowWidth)
    end

    if #allItems > 0 and rewardStartY then
        local cardWidth = math.floor((rowWidth - 6) / 2)
        for i, itemEntry in ipairs(allItems) do
            rewardIdx = rewardIdx + 1
            local card = detailChild.rewardCards[rewardIdx]
            if not card then
                card = CreateInteractiveItemCard(detailChild)
                detailChild.rewardCards[rewardIdx] = card
            end
            card:SetSize(cardWidth, 32)
            local col = (i - 1) % 2
            local row = math.floor((i - 1) / 2)
            card:ClearAllPoints()
            card:SetPoint("TOPLEFT", detailChild, "TOPLEFT", col * (cardWidth + 6), rewardStartY - row * 35)
            PopulateRewardCardItem(card, itemEntry)
            card:Show()
        end
    end

    detailChild:SetHeight(math.max(10, totalHeight))
end

function QuestFrame:RefreshRewardWishlistBadges()
    if not self.frame or not self.frame:IsShown() then return end
    local detailChild = self.frame.detailChild
    if not detailChild then return end
    if detailChild.starterCard and detailChild.starterCard:IsShown() then
        UpdateRewardCardBadges(detailChild.starterCard)
    end
    if detailChild.rewardCards then
        for i = 1, #detailChild.rewardCards do
            local card = detailChild.rewardCards[i]
            if card and card:IsShown() then
                UpdateRewardCardBadges(card)
            end
        end
    end
end

function QuestFrame:RefreshQuestList(preserveSelection)
    if self.__inRefresh then return end
    local QuestData = Prettier.QuestData
    if not QuestData then return end
    self.__inRefresh = true

    local allQuests, curInstKey = QuestData:GetCurrentInstanceQuests()
    if not allQuests or #allQuests == 0 then
        self.__inRefresh = false
        if self:IsShown() then
            self:Hide()
            local AtlasLoot = _G.AtlasLootJournal
            if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
                AtlasLoot.GUI.ItemFrame:Show(true)
            end
        end
        return
    end

    local rightPanel = self:Create()
    if not rightPanel or not self.leftPanel then
        self.__inRefresh = false
        return
    end

    local mainFrame = _G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.frame
    local bossFrame = mainFrame and mainFrame.boss and mainFrame.boss.frame
    if bossFrame then
        self.leftPanel:ClearAllPoints()
        self.leftPanel:SetAllPoints(bossFrame)
        self.leftPanel:SetFrameLevel(bossFrame:GetFrameLevel() + 20)
    end
    if self:IsShown() then
        SetUnderlyingBossListHidden(true)
    end

    self:UpdateFilterButtonStyles()

    local filtered = {}
    local totalCount = 0
    local doneCount = 0

    for i = 1, #allQuests do
        local q = allQuests[i]
        if q and q.id then
            PreloadQuestForLink(q.id)
        end
        local matchesFaction = (self.factionFilter == "ALL")
            or (q.faction == "Both")
            or (not q.faction)
            or (q.faction == self.factionFilter)
        if matchesFaction then
            filtered[#filtered + 1] = q
            totalCount = totalCount + 1
            if QuestData:IsQuestCompleted(q.id) then
                doneCount = doneCount + 1
            end
        end
    end

    -- Group quests belonging to the same in-dungeon chain together in sequential step order (1 -> 2 -> 3)
    local chainInfoByID = {}
    local visibleIDSet = {}
    for i = 1, #filtered do
        local q = filtered[i]
        visibleIDSet[q.id] = true
        chainInfoByID[q.id] = QuestData.GetFullChain and QuestData:GetFullChain(q.id, self.factionFilter, curInstKey) or nil
    end

    local groupedByRoot = {}
    local ordered = {}
    local placedIDs = {}
    for i = 1, #filtered do
        local q = filtered[i]
        local ci = chainInfoByID[q.id]
        if ci and ci.rootID then
            local bucket = groupedByRoot[ci.rootID]
            if not bucket then
                bucket = {}
                groupedByRoot[ci.rootID] = bucket
            end
            bucket[#bucket + 1] = q
        end
    end
    for _, bucket in pairs(groupedByRoot) do
        if #bucket > 1 then
            table.sort(bucket, function(a, b)
                local ca = chainInfoByID[a.id]
                local cb = chainInfoByID[b.id]
                local ia = (ca and ca.currentIndex) or 999
                local ib = (cb and cb.currentIndex) or 999
                if ia ~= ib then return ia < ib end
                return (a.id or 0) < (b.id or 0)
            end)
        end
    end
    for i = 1, #filtered do
        local q = filtered[i]
        if not placedIDs[q.id] then
            local ci = chainInfoByID[q.id]
            local bucket = ci and ci.rootID and groupedByRoot[ci.rootID]
            if bucket and #bucket > 1 then
                for bIdx = 1, #bucket do
                    local bq = bucket[bIdx]
                    if not placedIDs[bq.id] then
                        placedIDs[bq.id] = true
                        ordered[#ordered + 1] = bq
                    end
                end
            else
                placedIDs[q.id] = true
                ordered[#ordered + 1] = q
            end
        end
    end
    filtered = ordered

    local L = Prettier.L or {}
    self.leftPanel.header.title:SetText(string.format("%s (%d/%d)", L.Quests or "Quests", doneCount, totalCount))
    self.leftPanel.header.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)

    -- Update contentFrame top title so it shows "Instanz-Quests (X/Y abgeschlossen)" instead of the old boss name
    local contentFrame = mainFrame and mainFrame.contentFrame
    if self:IsShown() and contentFrame and contentFrame.title then
        local currentTitle = contentFrame.title:GetText()
        local questHeaderTitle = string.format(L.QuestsHeaderTitle or "Instance Quests (%d/%d Completed)", doneCount, totalCount)
        if not self.savedBossTitle and currentTitle and currentTitle ~= questHeaderTitle then
            self.savedBossTitle = currentTitle
        end
        if currentTitle ~= questHeaderTitle then
            contentFrame.title:SetText(questHeaderTitle)
        end
    end

    local listChild = self.leftPanel.listChild
    local listScroll = self.leftPanel.scroll
    local rows = self.leftPanel.rows

    if #filtered == 0 then
        for i = 1, #rows do rows[i]:Hide() end
        self.leftPanel.emptyText:Show()
        UpdateQuestScrollBar(listScroll, 10, 246)
        self:RenderSelectedQuestDetails(nil)
        self.__inRefresh = false
        return
    end
    self.leftPanel.emptyText:Hide()

    local selectedQuest = nil
    if preserveSelection and self.selectedQuestID then
        for i = 1, #filtered do
            if filtered[i].id == self.selectedQuestID then
                selectedQuest = filtered[i]
                break
            end
        end
    end
    if not selectedQuest then
        selectedQuest = filtered[1]
        self.selectedQuestID = selectedQuest and selectedQuest.id or nil
    end

    local rowH = 22
    local contentHeight = #filtered * rowH
    local needsScroll = UpdateQuestScrollBar(listScroll, contentHeight, 246)
    local rowWidth = needsScroll and 298 or 308

    for i = 1, #filtered do
        local q = filtered[i]
        local row = rows[i]
        if not row then
            row = CreateFrame("Button", nil, listChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            row:SetSize(rowWidth, rowH - 1)
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

            local leftLine = row:CreateTexture(nil, "OVERLAY", nil, 2)
            leftLine:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
            leftLine:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
            leftLine:SetWidth(3)
            leftLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            leftLine:Hide()
            row.leftLine = leftLine

            local statusIcon = row:CreateTexture(nil, "ARTWORK")
            statusIcon:SetSize(13, 13)
            statusIcon:SetPoint("LEFT", row, "LEFT", 6, 0)
            row.statusIcon = statusIcon

            local facIcon = row:CreateTexture(nil, "ARTWORK")
            facIcon:SetSize(12, 12)
            facIcon:SetPoint("LEFT", statusIcon, "RIGHT", 3, 0)
            row.facIcon = facIcon

            -- Subtle right-side indicator pill when quest is currently in the player's Quest Log
            local inLogBadge = CreateFrame("Frame", nil, row, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            inLogBadge:SetSize(52, 15)
            inLogBadge:SetPoint("RIGHT", row, "RIGHT", -4, 0)
            Utils.SetBackdrop(inLogBadge, Media.Backdrops.Row, { 0.08, 0.20, 0.28, 0.92 }, { 0.25, 0.65, 0.85, 0.80 })
            inLogBadge:Hide()
            row.inLogBadge = inLogBadge

            local badgeIcon = inLogBadge:CreateTexture(nil, "ARTWORK")
            badgeIcon:SetSize(10, 10)
            badgeIcon:SetPoint("LEFT", inLogBadge, "LEFT", 4, 0)
            badgeIcon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
            badgeIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            inLogBadge.icon = badgeIcon

            local badgeText = inLogBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            badgeText:SetPoint("LEFT", badgeIcon, "RIGHT", 3, 0)
            badgeText:SetJustifyH("LEFT")
            if badgeText.SetWordWrap then badgeText:SetWordWrap(false) end
            SafeSetFont(badgeText, 9)
            badgeText:SetTextColor(0.45, 0.88, 1.0, 1.0)
            inLogBadge.text = badgeText

            -- Compact right-side chain pill badge (e.g. "Start 1/2", "2/2", "3/3") for ALL chain quests
            local chainBadge = CreateFrame("Frame", nil, row, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            chainBadge:SetSize(34, 15)
            chainBadge:SetPoint("RIGHT", row, "RIGHT", -4, 0)
            Utils.SetBackdrop(chainBadge, Media.Backdrops.Row, { 0.22, 0.16, 0.06, 0.94 }, { 0.85, 0.65, 0.22, 0.85 })
            chainBadge:Hide()
            row.chainBadge = chainBadge

            local chainBadgeText = chainBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            chainBadgeText:SetPoint("CENTER", chainBadge, "CENTER", 0, 0)
            chainBadgeText:SetJustifyH("CENTER")
            if chainBadgeText.SetWordWrap then chainBadgeText:SetWordWrap(false) end
            SafeSetFont(chainBadgeText, 9)
            chainBadgeText:SetTextColor(1.0, 0.85, 0.30, 1.0)
            chainBadge.text = chainBadgeText

            local text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            text:SetPoint("LEFT", facIcon, "RIGHT", 4, 0)
            text:SetPoint("RIGHT", row, "RIGHT", -6, 0)
            text:SetJustifyH("LEFT")
            if text.SetWordWrap then text:SetWordWrap(false) end
            SafeSetFont(text, 11)
            row.text = text

            row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
            row:SetScript("OnClick", function(self, button)
                if not self.quest then return end
                if button == "RightButton" then
                    QuestFrame.selectedQuestID = self.quest.id
                    QuestFrame.activeChainStepID = nil
                    QuestFrame:RefreshQuestList(true)
                    QuestFrame:ToggleShareMenu(self, self.quest)
                    return
                elseif IsShiftKeyDown() then
                    QuestFrame:ShareQuest(self.quest, "AUTO")
                    return
                end
                QuestFrame.selectedQuestID = self.quest.id
                QuestFrame.activeChainStepID = nil
                QuestFrame:RefreshQuestList(true)
            end)
            row:SetScript("OnEnter", function(self)
                if QuestFrame.selectedQuestID ~= self.quest.id then
                    Utils.SetBackgroundColor(self, Colors.ElementHover)
                    Utils.SetBorderColor(self, Colors.BorderLight)
                end
                local Loc = Prettier.L or {}
                GameTooltip:SetOwner(self, "ANCHOR_LEFT")
                if self.isCompleted then
                    GameTooltip:SetText(self.questTitle or "Quest", 0.70, 0.70, 0.72)
                    GameTooltip:AddLine(ICON_COMPLETED .. "  " .. (Loc.QuestAlreadyCompleted or "Quest already completed"), 0.55, 0.90, 0.60, true)
                elseif self.isInLog then
                    GameTooltip:SetText(self.questTitle or "Quest", 0.40, 0.85, 1.0)
                    if self.isReady then
                        GameTooltip:AddLine(ICON_COMPLETED .. "  " .. (Loc.QuestStatusReady or "Ready to Turn In!"), 0.35, 0.95, 0.55, true)
                    else
                        GameTooltip:AddLine(ICON_IN_LOG .. "  " .. (Loc.QuestAlreadyInLog or "Quest is currently in your Quest Log"), 0.45, 0.88, 1.0, true)
                    end
                    if self.questProgress and #self.questProgress > 0 then
                        for pIdx = 1, #self.questProgress do
                            local obj = self.questProgress[pIdx]
                            if obj and obj.text and obj.text ~= "" then
                                local cR, cG, cB = 0.80, 0.85, 0.90
                                if obj.finished then cR, cG, cB = 0.45, 0.95, 0.55 end
                                GameTooltip:AddLine("• " .. obj.text, cR, cG, cB, true)
                            end
                        end
                    end
                elseif self.isChainLocked then
                    GameTooltip:SetText(self.questTitle or "Quest", 1.0, 0.72, 0.35)
                    GameTooltip:AddLine(ICON_LOCKED .. "  " .. string.format(Loc.QuestStatusChainLocked or "Prereq (%d/%d)", self.chainDone or 0, self.chainTotal or 1), 1.0, 0.62, 0.25, true)
                    if self.openStepName and self.openStepName ~= "" then
                        GameTooltip:AddLine("• " .. string.format(Loc.QuestNextPrereqHint or "Next step: %s", self.openStepName), 0.92, 0.85, 0.65, true)
                    end
                else
                    GameTooltip:SetText(self.questTitle or "Quest", 1.0, 0.82, 0.0)
                    GameTooltip:AddLine(ICON_AVAILABLE .. "  " .. (Loc.QuestStepStatusAvailableTooltip or "Available — can be accepted directly"), 1.0, 0.88, 0.35, true)
                end
                if self.chainInfo and self.chainInfo.steps and #self.chainInfo.steps > 1 then
                    local ci = self.chainInfo
                    local firstOpen = ci.firstIncompleteIndex
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(string.format(Loc.QuestChainTooltipProgressHeader or "Quest Chain — Step %d of %d (%d/%d completed):", ci.currentIndex or 1, ci.totalSteps or #ci.steps, ci.completedCount or 0, ci.totalSteps or #ci.steps), 1.0, 0.78, 0.25, true)
                    for sIdx = 1, #ci.steps do
                        local st = ci.steps[sIdx]
                        local isLockedStep = (not st.completed and not st.inLog and firstOpen and sIdx > firstOpen)
                        local sIcon = st.completed and ICON_COMPLETED or (st.inLog and ICON_IN_LOG or (isLockedStep and ICON_LOCKED or ICON_AVAILABLE))
                        local stTag = st.completed and (Loc.QuestStepStatusDone or "Done")
                            or (st.inLog and (Loc.QuestInLogBadge or "In Log"))
                            or (isLockedStep and (Loc.QuestStepStatusLocked or "Locked"))
                            or (Loc.QuestStepStatusOpen or "Open")
                        local isThis = (self.quest and st.id == self.quest.id)
                        local sLine = string.format("%s %d. %s  [%s]", sIcon, sIdx, st.name or "Quest", stTag)
                        if isThis then
                            GameTooltip:AddLine(sLine .. "  (" .. (Loc.QuestChainCurrentTag or "Current") .. ")", 1.0, 0.85, 0.20, true)
                        elseif st.completed then
                            GameTooltip:AddLine(sLine, 0.45, 0.88, 0.55, true)
                        elseif st.inLog then
                            GameTooltip:AddLine(sLine, 0.45, 0.88, 1.0, true)
                        elseif isLockedStep then
                            GameTooltip:AddLine(sLine, 0.85, 0.65, 0.48, true)
                        else
                            GameTooltip:AddLine(sLine, 0.92, 0.92, 0.95, true)
                        end
                    end
                end
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(Loc.QuestRowShareHint or "|cffffd100Shift-Click:|r Chat Link   •   |cffffd100Right-Click:|r Share Quest", 0.65, 0.82, 1.0, true)
                GameTooltip:Show()
            end)
            row:SetScript("OnLeave", function(self)
                if QuestFrame.selectedQuestID ~= self.quest.id then
                    if self.isCompleted then
                        Utils.SetBackgroundColor(self, { 0.06, 0.06, 0.08, 0.85 })
                        Utils.SetBorderColor(self, { 0.18, 0.18, 0.20, 0.75 })
                    elseif self.isInLog then
                        Utils.SetBackgroundColor(self, { 0.08, 0.12, 0.16, 0.94 })
                        Utils.SetBorderColor(self, { 0.22, 0.44, 0.58, 0.85 })
                    else
                        Utils.SetBackgroundColor(self, Colors.Element)
                        Utils.SetBorderColor(self, Colors.Border)
                    end
                end
                GameTooltip:Hide()
            end)

            rows[i] = row
        end

        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", listChild, "TOPLEFT", 2, -((i - 1) * rowH))
        row:SetWidth(rowWidth)
        row.quest = q

        local status = QuestData:GetQuestStatus(q)
        local isCompleted = (status.state == "COMPLETED")
        local isReady = (status.state == "READY")
        local isInLog = (status.state == "IN_LOG" or isReady)
        local isChainLocked = (status.state == "CHAIN_LOCKED")
        local chainInfo = chainInfoByID[q.id]
        row.isCompleted = isCompleted
        row.isInLog = isInLog
        row.isReady = isReady
        row.isChainLocked = isChainLocked
        row.chainDone = status.chainDone
        row.chainTotal = status.chainTotal
        row.openStepName = status.openStep and status.openStep.name or nil
        row.chainInfo = chainInfo
        row.questProgress = status.progress

        -- Check if an earlier step of this chain is also in the visible instance quest list -> indent as tree child
        local isIndentedChild = false
        if chainInfo and chainInfo.steps and chainInfo.currentIndex and chainInfo.currentIndex > 1 then
            for sIdx = 1, chainInfo.currentIndex - 1 do
                local prevStep = chainInfo.steps[sIdx]
                if prevStep and prevStep.id and visibleIDSet[prevStep.id] then
                    isIndentedChild = true
                    break
                end
            end
        end

        row.statusIcon:ClearAllPoints()
        if isIndentedChild then
            row.statusIcon:SetPoint("LEFT", row, "LEFT", 14, 0)
        else
            row.statusIcon:SetPoint("LEFT", row, "LEFT", 6, 0)
        end

        if isCompleted then
            row.statusIcon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
            row.statusIcon:SetVertexColor(0.35, 0.92, 0.48, 0.95)
        elseif isInLog then
            row.statusIcon:SetTexture("Interface\\GossipFrame\\ActiveQuestIcon")
            row.statusIcon:SetVertexColor(1, 1, 1, 1)
        elseif isChainLocked then
            row.statusIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
            row.statusIcon:SetVertexColor(1.0, 0.55, 0.2, 0.9)
        else
            row.statusIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
            row.statusIcon:SetVertexColor(1, 1, 1, 1)
        end

        -- Configure right-side pills: [chainBadge] [inLogBadge]
        local rightAnchor = row
        local rightOffset = -6

        if row.inLogBadge then
            if isInLog then
                local badgeLabel = isReady and (L.QuestReadyBadge or "Ready") or (L.QuestInLogBadge or "In Log")
                row.inLogBadge.text:SetText(badgeLabel)
                if isReady then
                    Utils.SetBackgroundColor(row.inLogBadge, { 0.08, 0.24, 0.14, 0.92 })
                    Utils.SetBorderColor(row.inLogBadge, { 0.28, 0.78, 0.42, 0.85 })
                    row.inLogBadge.text:SetTextColor(0.45, 0.98, 0.60, 1.0)
                else
                    Utils.SetBackgroundColor(row.inLogBadge, { 0.08, 0.19, 0.26, 0.92 })
                    Utils.SetBorderColor(row.inLogBadge, { 0.24, 0.62, 0.82, 0.80 })
                    row.inLogBadge.text:SetTextColor(0.45, 0.88, 1.0, 1.0)
                end
                local bTextW = (row.inLogBadge.text.GetUnboundedStringWidth and row.inLogBadge.text:GetUnboundedStringWidth()) or row.inLogBadge.text:GetStringWidth() or 28
                row.inLogBadge:SetWidth(math.max(42, math.ceil(bTextW + 21)))
                row.inLogBadge:ClearAllPoints()
                row.inLogBadge:SetPoint("RIGHT", row, "RIGHT", -4, 0)
                row.inLogBadge:Show()
                rightAnchor = row.inLogBadge
                rightOffset = -4
            else
                row.inLogBadge:Hide()
            end
        end

        if row.chainBadge then
            if chainInfo and chainInfo.totalSteps and chainInfo.totalSteps > 1 then
                local stepIdx = chainInfo.currentIndex or 1
                local stepTotal = chainInfo.totalSteps
                local chainLabel
                if chainInfo.isChainStart and not isInLog then
                    chainLabel = string.format("%s %d/%d", L.QuestChainStartTag or "Start", stepIdx, stepTotal)
                else
                    chainLabel = string.format("%d/%d", stepIdx, stepTotal)
                end
                row.chainBadge.text:SetText(chainLabel)
                if isCompleted then
                    Utils.SetBackgroundColor(row.chainBadge, { 0.10, 0.10, 0.12, 0.85 })
                    Utils.SetBorderColor(row.chainBadge, { 0.28, 0.28, 0.32, 0.75 })
                    row.chainBadge.text:SetTextColor(0.55, 0.55, 0.58, 1.0)
                elseif isChainLocked then
                    Utils.SetBackgroundColor(row.chainBadge, { 0.24, 0.13, 0.06, 0.94 })
                    Utils.SetBorderColor(row.chainBadge, { 0.82, 0.48, 0.20, 0.85 })
                    row.chainBadge.text:SetTextColor(1.0, 0.72, 0.35, 1.0)
                elseif chainInfo.isChainStart then
                    Utils.SetBackgroundColor(row.chainBadge, { 0.22, 0.17, 0.05, 0.94 })
                    Utils.SetBorderColor(row.chainBadge, { 0.88, 0.70, 0.22, 0.90 })
                    row.chainBadge.text:SetTextColor(1.0, 0.86, 0.30, 1.0)
                else
                    Utils.SetBackgroundColor(row.chainBadge, { 0.16, 0.14, 0.08, 0.92 })
                    Utils.SetBorderColor(row.chainBadge, { 0.65, 0.55, 0.25, 0.82 })
                    row.chainBadge.text:SetTextColor(0.95, 0.82, 0.45, 1.0)
                end
                local cTextW = (row.chainBadge.text.GetUnboundedStringWidth and row.chainBadge.text:GetUnboundedStringWidth()) or row.chainBadge.text:GetStringWidth() or 22
                row.chainBadge:SetWidth(math.max(28, math.ceil(cTextW + 10)))
                row.chainBadge:ClearAllPoints()
                if rightAnchor == row then
                    row.chainBadge:SetPoint("RIGHT", row, "RIGHT", -4, 0)
                else
                    row.chainBadge:SetPoint("RIGHT", rightAnchor, "LEFT", -3, 0)
                end
                row.chainBadge:Show()
                rightAnchor = row.chainBadge
                rightOffset = -5
            else
                row.chainBadge:Hide()
            end
        end

        row.text:ClearAllPoints()
        row.text:SetPoint("LEFT", row.facIcon, "RIGHT", 4, 0)
        if rightAnchor == row then
            row.text:SetPoint("RIGHT", row, "RIGHT", -6, 0)
        else
            row.text:SetPoint("RIGHT", rightAnchor, "LEFT", rightOffset, 0)
        end

        if q.faction == "Alliance" then
            row.facIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-Alliance")
            row.facIcon:SetTexCoord(0.08, 0.62, 0.05, 0.60)
            row.facIcon:Show()
        elseif q.faction == "Horde" then
            row.facIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-Horde")
            row.facIcon:SetTexCoord(0.08, 0.62, 0.05, 0.60)
            row.facIcon:Show()
        else
            row.facIcon:SetTexture("Interface\\COMMON\\Indicator-Yellow")
            row.facIcon:SetTexCoord(0, 1, 0, 1)
            row.facIcon:Show()
        end
        if row.facIcon.SetDesaturated then
            row.facIcon:SetDesaturated(isCompleted)
        end
        if isCompleted then
            row.facIcon:SetVertexColor(0.60, 0.60, 0.60, 0.65)
        else
            row.facIcon:SetVertexColor(1, 1, 1, 1)
        end

        local qTitle = QuestData:GetQuestField(q.id, "name", q.name or q.title) or ("Quest #" .. tostring(q.id))
        row.questTitle = qTitle
        if isCompleted then
            row.text:SetText(string.format("|cff6e6e73[%d]|r |cff808085%s|r", q.level or 60, qTitle))
        else
            local titleColor = "|cffffffff"
            if status.state == "IN_LOG" or status.state == "READY" then
                titleColor = "|cff66d9ff"
            elseif status.state == "CHAIN_LOCKED" then
                titleColor = "|cffe6b88a"
            end
            row.text:SetText(string.format("|cffffd100[%d]|r %s%s|r", q.level or 60, titleColor, qTitle))
        end

        local isSelected = (selectedQuest and selectedQuest.id == q.id)
        if isSelected then
            Utils.SetBackgroundColor(row, Colors.ElementActive)
            Utils.SetBorderColor(row, Colors.AccentGold)
            row.leftLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            row.leftLine:Show()
        elseif isCompleted then
            Utils.SetBackgroundColor(row, { 0.06, 0.06, 0.08, 0.85 })
            Utils.SetBorderColor(row, { 0.18, 0.18, 0.20, 0.75 })
            row.leftLine:Hide()
        elseif isInLog then
            Utils.SetBackgroundColor(row, { 0.08, 0.12, 0.16, 0.94 })
            Utils.SetBorderColor(row, { 0.22, 0.44, 0.58, 0.85 })
            if isReady then
                row.leftLine:SetColorTexture(0.30, 0.88, 0.45, 0.90)
            else
                row.leftLine:SetColorTexture(0.25, 0.72, 0.95, 0.90)
            end
            row.leftLine:Show()
        else
            Utils.SetBackgroundColor(row, Colors.Element)
            Utils.SetBorderColor(row, Colors.Border)
            row.leftLine:Hide()
        end

        row:Show()
    end

    for i = #filtered + 1, #rows do
        rows[i]:Hide()
    end

    listChild:SetHeight(math.max(10, contentHeight))
    self:RenderSelectedQuestDetails(selectedQuest)
    self.__inRefresh = false
end

-- =========================================================================
-- 5. Show / Hide / Toggle / OnContentRefresh API
-- =========================================================================
function QuestFrame:Show()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local QuestData = Prettier.QuestData
    if not QuestData or not QuestData:HasQuestsForCurrentInstance() then return end

    if Prettier.HomePage and Prettier.HomePage:IsShown() then
        Prettier.HomePage:Hide()
    end
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:Hide()
    end

    local rightPanel = self:Create()
    if not rightPanel or not self.leftPanel then return end

    local contentFrame = AtlasLoot.GUI.frame.contentFrame
    if AtlasLoot.GUI.HideContentFrame then
        AtlasLoot.GUI:HideContentFrame()
    end

    local _, curInstKey = QuestData:GetCurrentInstanceQuests()
    local instanceChanged = (self.lastInstanceKey ~= curInstKey)
    self.lastInstanceKey = curInstKey

    SetUnderlyingBossListHidden(true)
    self.leftPanel:Show()
    rightPanel:Show()
    contentFrame.shownFrame = rightPanel

    self:RefreshQuestList(not instanceChanged)
    Prettier:UpdateViewStepperDisplay()
end

function QuestFrame:Hide()
    if self.shareMenu and self.shareMenu:IsShown() then
        self.shareMenu:Hide()
    end
    SetUnderlyingBossListHidden(false)
    if self.leftPanel and self.leftPanel:IsShown() then
        self.leftPanel:Hide()
    end
    if self.frame and self.frame:IsShown() then
        self.frame:Hide()
    end
    local restoredTitle = self.savedBossTitle
    self.savedBossTitle = nil
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if contentFrame and contentFrame.shownFrame == self.frame then
        contentFrame.shownFrame = nil
    end
    if restoredTitle and contentFrame and contentFrame.title then
        self.__inRefresh = true
        contentFrame.title:SetText(restoredTitle)
        self.__inRefresh = false
    end
    Prettier:UpdateViewStepperDisplay()
end

function QuestFrame:IsShown()
    return self.frame and self.frame:IsShown() or false
end

function QuestFrame:Toggle()
    if self:IsShown() then
        self:Hide()
        local AtlasLoot = _G.AtlasLootJournal
        if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
            AtlasLoot.GUI.ItemFrame:Show(true)
        end
    else
        self:Show()
    end
end

function QuestFrame:UpdateHeaderQuestButton()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local contentFrame = AtlasLoot.GUI.frame.contentFrame
    if contentFrame and contentFrame.__prettierQuestBtn then
        contentFrame.__prettierQuestBtn:Hide()
    end
end

function QuestFrame:OnContentRefresh()
    if self.__inRefresh then return end
    local QuestData = Prettier.QuestData
    if not QuestData or not QuestData:HasQuestsForCurrentInstance() then
        if self:IsShown() then
            self:Hide()
            local AtlasLoot = _G.AtlasLootJournal
            if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
                AtlasLoot.GUI.ItemFrame:Show(true)
            end
        end
        return
    end

    if self:IsShown() then
        local _, curInstKey = QuestData:GetCurrentInstanceQuests()
        local instanceChanged = (self.lastInstanceKey ~= curInstKey)
        self.lastInstanceKey = curInstKey
        self:RefreshQuestList(not instanceChanged)
    end
end

function Prettier:SkinQuestFrame()
    if Prettier.QuestFrame then
        Prettier.QuestFrame:Create()
        Prettier.QuestFrame:OnContentRefresh()
    end
end
