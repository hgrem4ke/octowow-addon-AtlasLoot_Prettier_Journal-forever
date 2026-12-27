-- Atlasloot Classic Forever Prettier - Wishlist System (Integrated Side Panel & Context Menu)
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local Wishlist = {}
Prettier.Wishlist = Wishlist

-- Localization
local L = Prettier.L
Wishlist.L = L

-- Helper to identify character (cached once resolved)
local cachedCharKey = nil
local function GetCharacterKey()
    if cachedCharKey then return cachedCharKey end
    local name = UnitName("player")
    local realm = GetRealmName()
    if name and name ~= "" and name ~= UNKNOWN and realm and realm ~= "" then
        cachedCharKey = name .. " - " .. realm
        return cachedCharKey
    elseif name and name ~= "" then
        return name
    end
    return "Default"
end

-- Helper to sanitize location strings (remove texture tags, colors, level ranges, counters)
local locationTextCache = {}
local function CleanLocationText(text)
    if not text or text == "" then return "" end
    local cached = locationTextCache[text]
    if cached then return cached end

    local raw = text
    -- Remove UI texture escape sequences: |TInterface\...:x:y...|t
    text = string.gsub(text, "|T.-|t", "")
    -- Remove color formatting: |cXXXXXXXX and |r
    text = string.gsub(text, "|c%x%x%x%x%x%x%x%x", "")
    text = string.gsub(text, "|r", "")
    -- Remove level ranges in parentheses e.g. (17 - 21) or (60)
    text = string.gsub(text, "%(%s*%d+[%s%-]*%d*%s*%)", "")
    -- Remove page / count indicators like * 1 or #1
    text = string.gsub(text, "%*%s*%d+", "")
    -- Normalize whitespace
    text = string.gsub(text, "%s+", " ")
    text = string.gsub(text, "^%s+", "")
    text = string.gsub(text, "%s+$", "")
    -- Remove leading or trailing dashes
    text = string.gsub(text, "^%s*%-+%s*", "")
    text = string.gsub(text, "%s*%-+%s*$", "")

    locationTextCache[raw] = text
    return text
end

-- Deduplicate legacy bare-name ("Bankira") or no-space ("Bankira-Realm") character keys
local cleanedDuplicates = false
local function CleanupDuplicateCharacters(db)
    if cleanedDuplicates or not db or type(db.characters) ~= "table" then return end
    local curRealm = GetRealmName()
    if not curRealm or curRealm == "" then return end
    cleanedDuplicates = true

    local function MergeListInto(targetKey, srcKey)
        if targetKey == srcKey then return end
        local src = db.characters[srcKey]
        if type(src) ~= "table" then return end
        db.characters[targetKey] = db.characters[targetKey] or { wishlist = {} }
        local dstList = db.characters[targetKey].wishlist
        if type(dstList) ~= "table" then
            dstList = {}
            db.characters[targetKey].wishlist = dstList
        end
        local seen = {}
        for _, it in ipairs(dstList) do
            if it and it.itemID then seen[it.itemID] = true end
        end
        if type(src.wishlist) == "table" then
            for _, it in ipairs(src.wishlist) do
                if it and it.itemID and not seen[it.itemID] then
                    seen[it.itemID] = true
                    table.insert(dstList, it)
                end
            end
        end
        db.characters[srcKey] = nil
    end

    -- Collect keys first so we can mutate db.characters safely
    local allKeys = {}
    for k in pairs(db.characters) do
        allKeys[#allKeys + 1] = k
    end

    -- Pass 1: Normalize "Name-Realm" -> "Name - Realm"
    for _, k in ipairs(allKeys) do
        if type(k) == "string" and db.characters[k] then
            if not k:find(" - ", 1, true) and k:find("-", 1, true) then
                local n, r = k:match("^([^%-]+)%-(.+)$")
                if n and r then
                    n = n:gsub("^%s+", ""):gsub("%s+$", "")
                    r = r:gsub("^%s+", ""):gsub("%s+$", "")
                    if n ~= "" and r ~= "" then
                        MergeListInto(n .. " - " .. r, k)
                    end
                end
            end
        end
    end

    -- Pass 2: Merge bare "Name" (no realm) into matching "Name - Realm" (or current realm)
    local byName = {}
    for k in pairs(db.characters) do
        if type(k) == "string" and k:find(" - ", 1, true) then
            local n = k:match("^([^%-]+)")
            if n then
                n = n:gsub("%s+$", "")
                byName[n] = byName[n] or k
            end
        end
    end
    local bareKeys = {}
    for k in pairs(db.characters) do
        if type(k) == "string" and k ~= "Default" and not k:find(" - ", 1, true) then
            bareKeys[#bareKeys + 1] = k
        end
    end
    for _, bare in ipairs(bareKeys) do
        local target = byName[bare] or (bare .. " - " .. curRealm)
        MergeListInto(target, bare)
    end
end

-- Database Initialization (Per-Character Storage + Standalone Migration)
function Wishlist:InitDB()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if type(db) ~= "table" then
        db = {}
        _G.AtlasLoot_Prettier_StandaloneDB = db
    end
    db.characters = db.characters or {}

    CleanupDuplicateCharacters(db)

    local charKey = GetCharacterKey()
    if not db.characters[charKey] then
        db.characters[charKey] = {
            wishlist = {}
        }
    end

    -- Backward-compatibility Migration:
    -- If an older version stored items globally in db.wishlist, copy them to this character
    if db.wishlist and type(db.wishlist) == "table" and #db.wishlist > 0 then
        for _, item in ipairs(db.wishlist) do
            table.insert(db.characters[charKey].wishlist, item)
        end
        db.wishlist = nil
    end

    if not self.selectedCharKey or not db.characters[self.selectedCharKey] then
        self.selectedCharKey = charKey
    end

    local targetChar = db.characters[self.selectedCharKey] or db.characters[charKey]
    targetChar.wishlist = targetChar.wishlist or {}
    return targetChar.wishlist
end

function Wishlist:GetCurrentCharacterKey()
    return GetCharacterKey()
end

function Wishlist:RemoveCharacter(charKey)
    self:InitDB()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    local curKey = GetCharacterKey()
    if not charKey or charKey == curKey or not db or not db.characters or not db.characters[charKey] then
        return false
    end
    db.characters[charKey] = nil
    if self.selectedCharKey == charKey then
        self.selectedCharKey = curKey
    end
    if self.panel and self.panel:IsShown() and self.RefreshPanel then
        self:RefreshPanel()
    end
    return true
end

function Wishlist:RemoveEmptyCharacters()
    self:InitDB()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    local curKey = GetCharacterKey()
    if not db or not db.characters then return 0 end
    local removed = 0
    local toDelete = {}
    for k, v in pairs(db.characters) do
        if k ~= curKey then
            local cnt = (type(v) == "table" and type(v.wishlist) == "table") and #v.wishlist or 0
            if cnt == 0 then
                toDelete[#toDelete + 1] = k
            end
        end
    end
    for _, k in ipairs(toDelete) do
        db.characters[k] = nil
        if self.selectedCharKey == k then
            self.selectedCharKey = curKey
        end
        removed = removed + 1
    end
    if removed > 0 and self.panel and self.panel:IsShown() and self.RefreshPanel then
        self:RefreshPanel()
    end
    return removed
end

function Wishlist:GetActiveCharKey()
    self:InitDB()
    return self.selectedCharKey or GetCharacterKey()
end

function Wishlist:GetCharacterKeys()
    self:InitDB()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    local currentKey = GetCharacterKey()
    local keys = { currentKey }
    local otherKeys = {}
    if db and db.characters then
        for k, v in pairs(db.characters) do
            if k ~= currentKey and type(v) == "table" and type(v.wishlist) == "table" then
                table.insert(otherKeys, k)
            end
        end
    end
    table.sort(otherKeys)
    for _, k in ipairs(otherKeys) do
        table.insert(keys, k)
    end
    return keys
end

function Wishlist:GetItems(charKey)
    self:InitDB()
    if charKey then
        local db = _G.AtlasLoot_Prettier_StandaloneDB
        if db and db.characters and db.characters[charKey] and db.characters[charKey].wishlist then
            return db.characters[charKey].wishlist
        end
        return {}
    end
    return self:InitDB()
end

function Wishlist:IsItemInWishlist(itemID, charKey)
    if not itemID then return false, nil end
    local list = self:GetItems(charKey)
    for idx, it in ipairs(list) do
        if it.itemID == itemID then
            return true, idx
        end
    end
    return false, nil
end

function Wishlist:GetCharactersWithItem(itemID)
    if not itemID then return false, nil end
    self:InitDB()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if not db or not db.characters then return false, nil end

    local currentKey = GetCharacterKey()
    local onCurrent = false
    local altNames = {}

    for k, charData in pairs(db.characters) do
        if type(charData) == "table" and type(charData.wishlist) == "table" then
            for _, it in ipairs(charData.wishlist) do
                if it.itemID == itemID then
                    if k == currentKey then
                        onCurrent = true
                    else
                        local shortName = string.match(k, "^(.-)%s*%-%s*") or k
                        table.insert(altNames, shortName)
                    end
                    break
                end
            end
        end
    end

    if #altNames > 1 then
        table.sort(altNames)
    end
    return onCurrent, (#altNames > 0 and table.concat(altNames, ", ") or nil)
end

function Wishlist:GetItemOwnership(itemID)
    if not itemID then return false, false end
    local fnEquipped = (C_Item and C_Item.IsEquippedItem) or _G.IsEquippedItem
    local fnCount = (C_Item and C_Item.GetItemCount) or _G.GetItemCount

    local isEquipped = fnEquipped and fnEquipped(itemID) or false
    local count = fnCount and fnCount(itemID, true) or 0
    local isOwned = isEquipped or (count and count > 0) or false
    return isEquipped, isOwned
end

function Wishlist:AddItem(data)
    if not data or not data.itemID then return end
    local list = self:GetItems()
    local exists, idx = self:IsItemInWishlist(data.itemID)
    if exists then
        -- Update location data in case it changed
        list[idx] = data
    else
        table.insert(list, data)
    end

    local qualityColor = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[data.quality or 1]
    local hex = qualityColor and qualityColor.hex or "|cffffffff"
    print(string.format(L.ItemAdded, hex..(data.name or "Item").."|r"))

    if self.sidePanel and self.sidePanel:IsShown() then
        self:RefreshPanel()
    end
    if Prettier.RefreshItemButtonIndicators then
        Prettier:RefreshItemButtonIndicators()
    end
end

function Wishlist:RemoveItem(itemID)
    if not itemID then return end
    local list = self:GetItems()
    local exists, idx = self:IsItemInWishlist(itemID)
    if exists then
        local removed = table.remove(list, idx)
        local qualityColor = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[removed.quality or 1]
        local hex = qualityColor and qualityColor.hex or "|cffffffff"
        print(string.format(L.ItemRemoved, hex..(removed.name or "Item").."|r"))

        if self.sidePanel and self.sidePanel:IsShown() then
            self:RefreshPanel()
        end
        if Prettier.RefreshItemButtonIndicators then
            Prettier:RefreshItemButtonIndicators()
        end
    end
end

-- =========================================================================
-- Tooltip Integration & Loot / Ownership Event Tracker
-- =========================================================================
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

local function OnTooltipSetItemHook(tooltip, data)
    if not tooltip then return end
    if tooltip.IsForbidden and tooltip:IsForbidden() then return end

    local rawId = (type(data) == "table" and UnwrapPlain(data.id)) or nil
    local itemID = rawId and tonumber(rawId) or nil
    if not itemID and tooltip.GetItem then
        local ok, _, link = pcall(tooltip.GetItem, tooltip)
        link = ok and UnwrapPlain(link) or nil
        if type(link) == "string" then
            itemID = tonumber(string.match(link, "item:(%d+)"))
        end
    end
    if not itemID then return end

    -- Prevent duplicate lines within the same tooltip lifecycle
    if tooltip.__prettierLastWishItemID == itemID and tooltip:IsShown() then
        local ttName = tooltip.GetName and UnwrapPlain(tooltip:GetName())
        local numLines = (tooltip.NumLines and UnwrapPlain(tooltip:NumLines())) or 0
        if ttName and type(numLines) == "number" then
            for i = math.max(1, numLines - 4), numLines do
                local leftLine = _G[ttName .. "TextLeft" .. i]
                local txt = leftLine and UnwrapPlain(leftLine:GetText())
                if type(txt) == "string" and (txt == L.OnYourWishlist or string.find(txt, "|TInterface\\TargetingFrame\\UI%-RaidTargetingIcon_1")) then
                    return
                end
            end
        else
            return
        end
    end
    tooltip.__prettierLastWishItemID = itemID

    local onCurrent, altNames = Wishlist:GetCharactersWithItem(itemID)
    if onCurrent or altNames then
        if onCurrent then
            tooltip:AddLine(L.OnYourWishlist)
        end
        if altNames then
            tooltip:AddLine(string.format(L.OnAltWishlist, altNames))
        end
        if tooltip:IsShown() then
            tooltip:Show()
        end
    end
end

local function SafeHookTooltip(tt, viaProcessor)
    if not tt or not tt.HookScript or tt.__prettierWishHooked then return end
    tt.__prettierWishHooked = true

    if not viaProcessor and (not tt.HasScript or tt:HasScript("OnTooltipSetItem")) then
        pcall(tt.HookScript, tt, "OnTooltipSetItem", OnTooltipSetItemHook)
    end
    if not tt.HasScript or tt:HasScript("OnTooltipCleared") then
        pcall(tt.HookScript, tt, "OnTooltipCleared", function(self)
            self.__prettierLastWishItemID = nil
        end)
    end
    if not tt.HasScript or tt:HasScript("OnHide") then
        pcall(tt.HookScript, tt, "OnHide", function(self)
            self.__prettierLastWishItemID = nil
        end)
    end
end

function Wishlist:InitTooltipAndEvents()
    local viaProcessor = false
    if not self.__eventsInitialized then
        self.__eventsInitialized = true

        if _G.TooltipDataProcessor and _G.TooltipDataProcessor.AddTooltipPostCall
            and _G.Enum and _G.Enum.TooltipDataType and _G.Enum.TooltipDataType.Item then
            viaProcessor = pcall(_G.TooltipDataProcessor.AddTooltipPostCall, _G.Enum.TooltipDataType.Item, OnTooltipSetItemHook)
        end
        self.__viaTooltipProcessor = viaProcessor

        SafeHookTooltip(_G.GameTooltip, viaProcessor)
        SafeHookTooltip(_G.ItemRefTooltip, viaProcessor)
        SafeHookTooltip(_G["AtlasLootJournalTooltip"], viaProcessor)
    else
        viaProcessor = self.__viaTooltipProcessor
    end

    -- Also hook AtlasLoot custom tooltip if created later
    local AtlasLoot = _G.AtlasLootJournal
    if AtlasLoot and AtlasLoot.Tooltip and AtlasLoot.Tooltip.GetTooltip then
        local alTT = AtlasLoot.Tooltip.GetTooltip()
        if alTT then
            SafeHookTooltip(alTT, viaProcessor)
        end
    end
    if self.__evtFrameCreated then return end
    self.__evtFrameCreated = true

    local evtFrame = CreateFrame("Frame")
    evtFrame:RegisterEvent("CHAT_MSG_LOOT")
    evtFrame:RegisterEvent("BAG_UPDATE_DELAYED")
    evtFrame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
    evtFrame:SetScript("OnEvent", function(_, event, rawMsg)
        local msg = UnwrapPlain(rawMsg)
        if event == "CHAT_MSG_LOOT" and type(msg) == "string" then
            -- Match only self-looted items (check if message contains item link)
            local okM, itemLink = pcall(function()
                return string.match(msg, "(|c%x+|Hitem:%d+:.-|h%[.-%]|h|r)") or string.match(msg, "(|Hitem:%d+:.-|h%[.-%]|h)")
            end)
            itemLink = okM and UnwrapPlain(itemLink) or nil
            if itemLink then
                local itemID = tonumber(string.match(itemLink, "item:(%d+)"))
                if itemID and Wishlist:IsItemInWishlist(itemID, GetCharacterKey()) then
                    -- Verify the player actually received it (or now owns it in bags after brief delay)
                    local prevOwned = evtFrame.__lastOwnedCount and evtFrame.__lastOwnedCount[itemID]
                    local fnCount = (C_Item and C_Item.GetItemCount) or _G.GetItemCount
                    local curCount = fnCount and fnCount(itemID, false) or 0
                    if C_Timer and C_Timer.After then
                        C_Timer.After(0.35, function()
                            local newCount = fnCount and fnCount(itemID, false) or 0
                            local selfPrefix = (_G.LOOT_ITEM_SELF and string.gsub(_G.LOOT_ITEM_SELF, "%%s.*", "")) or "You receive loot"
                            if newCount > (prevOwned or curCount) or (selfPrefix ~= "" and string.find(msg, selfPrefix, 1, true)) then
                                print(string.format(L.WishlistItemLooted, itemLink))
                                if PlaySound then
                                    PlaySound(SOUNDKIT and SOUNDKIT.UI_EPICLOOT_TOAST or 888)
                                end
                            end
                            evtFrame.__lastOwnedCount = evtFrame.__lastOwnedCount or {}
                            evtFrame.__lastOwnedCount[itemID] = newCount
                        end)
                    end
                end
            end
        elseif event == "BAG_UPDATE_DELAYED" or event == "PLAYER_EQUIPMENT_CHANGED" then
            if Wishlist.sidePanel and Wishlist.sidePanel:IsShown() then
                Wishlist:RefreshPanel()
            end
            if Prettier.RefreshItemButtonIndicators then
                Prettier:RefreshItemButtonIndicators()
            end
        end
    end)
    self.eventFrame = evtFrame
end

-- =========================================================================
-- 1-Click Navigation to Item Drop Location
-- =========================================================================
function Wishlist:NavigateToItem(item)
    if not item then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local frame = AtlasLoot.GUI.frame

    if not frame:IsShown() then
        frame:Show()
    end

    -- Ensure Map / Quest overlays are hidden so the ItemFrame is visible
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:Hide()
    end
    if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
        Prettier.QuestFrame:Hide()
    end
    if AtlasLoot.GUI.ItemFrame and AtlasLoot.GUI.ItemFrame.Show then
        AtlasLoot.GUI.ItemFrame:Show(true)
    end

    local targetInstance = item.instance or item.subCat

    local function ApplyNavigation()
        local sel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
        if sel then
            -- Pre-set target instance/boss/diff BEFORE switching module so LoadAtlasLootModule
            -- never falls back to the first subcategory (e.g. Alchemy) when loading Crafting!
            if targetInstance then sel[2] = targetInstance end
            if item.boss then sel[3] = item.boss end
            if item.diff then sel[4] = item.diff end
            sel[5] = item.page or 0
        end

        -- 1. Select Module (e.g. DungeonsAndRaids, Crafting, etc.)
        if item.module and frame.moduleSelect then
            if (sel and sel[1] ~= item.module) or frame.moduleSelect.selectedId ~= item.module then
                frame.moduleSelect:SetSelected(item.module)
            end
        end

        -- 2. Select Instance / SubCat
        if targetInstance and frame.subCatSelect then
            frame.subCatSelect:SetSelected(targetInstance)
        end

        -- 3. Select Boss (check both main boss list and extra list)
        if item.boss then
            local selectedInExtra = false
            if frame.extra and frame.extra.data then
                for _, entry in ipairs(frame.extra.data) do
                    if entry and entry.id == item.boss then
                        frame.extra:SetSelected(item.boss)
                        selectedInExtra = true
                        break
                    end
                end
            end
            if not selectedInExtra and frame.boss then
                frame.boss:SetSelected(item.boss)
            end
        end

        -- 4. Select Difficulty
        if item.diff and frame.difficulty then
            frame.difficulty:SetSelected(item.diff)
        end

        -- 5. Page & Force Refresh (with skipProtect = true)
        if AtlasLoot.GUI.ItemFrame then
            if sel then
                sel[5] = item.page or 0
            end
            AtlasLoot.GUI.ItemFrame:Refresh(true)
        end

        if Prettier.SkinDropDowns then
            Prettier:SkinDropDowns()
        end
        if Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end
        if Prettier.RefreshItemButtonIndicators then
            Prettier:RefreshItemButtonIndicators()
        end
    end

    ApplyNavigation()
end

-- =========================================================================
-- Context Menu on Item Right-Click
-- =========================================================================
local function GetItemMetadata(btn)
    if not btn then return nil end
    local itemID = btn.ItemID
    local itemString = btn.ItemString
    if not itemID and not itemString then return nil end

    local fnGetInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
    local name, _, quality, _, _, _, _, _, _, texture
    if fnGetInfo then
        name, _, quality, _, _, _, _, _, _, texture = fnGetInfo(itemString or itemID)
    end
    if not name and btn.name then
        name = btn.name:GetText()
    end
    if not texture and btn.icon then
        texture = btn.icon:GetTexture()
    end

    local AtlasLoot = _G.AtlasLootJournal
    local sel = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    local subCatName = ""
    local bossName = ""

    if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame then
        local cf = AtlasLoot.GUI.frame.contentFrame
        if cf and cf.title then
            bossName = cf.title.txt or cf.title:GetText() or ""
        end
        if AtlasLoot.GUI.frame.subCatSelect and AtlasLoot.GUI.frame.subCatSelect.frame and AtlasLoot.GUI.frame.subCatSelect.frame.label then
            local txt = AtlasLoot.GUI.frame.subCatSelect.frame.label:GetText() or ""
            if txt ~= "" and not Prettier.IsDungeonPlaceholder(txt) then
                subCatName = txt
            end
        end
        if subCatName == "" and AtlasLoot.GUI.frame.raidSelect and AtlasLoot.GUI.frame.raidSelect.frame and AtlasLoot.GUI.frame.raidSelect.frame.label then
            local txt = AtlasLoot.GUI.frame.raidSelect.frame.label:GetText() or ""
            if txt ~= "" and not Prettier.IsRaidPlaceholder(txt) then
                subCatName = txt
            end
        end
    end

    subCatName = CleanLocationText(subCatName)
    bossName = CleanLocationText(bossName)

    local locationText = ""
    if subCatName ~= "" and bossName ~= "" then
        locationText = subCatName.." - "..bossName
    elseif bossName ~= "" then
        locationText = bossName
    elseif subCatName ~= "" then
        locationText = subCatName
    end

    return {
        itemID = itemID,
        itemString = itemString or (itemID and ("item:"..itemID)),
        name = name or "Unknown Item",
        icon = texture or "Interface\\Icons\\INV_Misc_QuestionMark",
        quality = quality or btn.Quality or 1,
        module = sel and sel[1],
        instance = sel and sel[2],
        subCat = sel and sel[2],
        boss = sel and sel[3],
        diff = sel and sel[4],
        page = sel and sel[5] or 0,
        dropLocation = locationText,
    }
end

function Wishlist:ShowContextMenu(btn)
    local itemData = (btn and btn.__prettierWishlistData) or GetItemMetadata(btn)
    if not itemData or not itemData.itemID then return end

    if not self.contextMenu then
        local menu = CreateFrame("Frame", "AtlasLootJournal_Prettier_WishlistMenu", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        menu:SetSize(220, 100)
        menu:SetFrameStrata("FULLSCREEN_DIALOG")
        menu:SetFrameLevel(180)
        menu:SetClampedToScreen(true)
        menu:EnableMouse(true)

        menu:SetBackdrop(Media.Backdrops.Inset)
        menu:SetBackdropColor(unpack(Colors.Surface))
        menu:SetBackdropBorderColor(unpack(Colors.Border))

        -- Title / Item Name
        local title = menu:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        title:SetPoint("TOPLEFT", menu, "TOPLEFT", 10, -8)
        title:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -10, -8)
        title:SetJustifyH("LEFT")
        title:SetWordWrap(false)
        menu.title = title

        -- Subtitle (Location)
        local sub = menu:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
        sub:SetPoint("TOPRIGHT", title, "BOTTOMRIGHT", 0, -2)
        sub:SetJustifyH("LEFT")
        sub:SetWordWrap(false)
        sub:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.8)
        menu.sub = sub

        -- Action Button (Add / Remove)
        local btnAction = CreateFrame("Button", nil, menu, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btnAction:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", -2, -6)
        btnAction:SetPoint("TOPRIGHT", sub, "BOTTOMRIGHT", 2, -6)
        btnAction:SetHeight(22)
        btnAction:SetBackdrop(Media.Backdrops.Button)
        btnAction:SetBackdropColor(unpack(Colors.Element))
        btnAction:SetBackdropBorderColor(unpack(Colors.Border))

        local btnActionText = btnAction:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        btnActionText:SetPoint("CENTER", btnAction, "CENTER", 0, 0)
        btnActionText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        btnAction.text = btnActionText

        btnAction:SetScript("OnEnter", function(self)
            self:SetBackdropColor(unpack(Colors.ElementHover))
            self:SetBackdropBorderColor(unpack(Colors.BorderLight))
        end)
        btnAction:SetScript("OnLeave", function(self)
            self:SetBackdropColor(unpack(Colors.Element))
            self:SetBackdropBorderColor(unpack(Colors.Border))
        end)
        btnAction:SetScript("OnClick", function()
            local data = menu.itemData
            if data and data.itemID then
                if menu.isInList then
                    Wishlist:RemoveItem(data.itemID)
                else
                    Wishlist:AddItem(data)
                end
            end
            menu:Hide()
        end)
        menu.btnAction = btnAction

        -- View Wishlist Button
        local btnView = CreateFrame("Button", nil, menu, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btnView:SetPoint("TOPLEFT", btnAction, "BOTTOMLEFT", 0, -3)
        btnView:SetPoint("TOPRIGHT", btnAction, "BOTTOMRIGHT", 0, -3)
        btnView:SetHeight(20)
        btnView:SetBackdrop(Media.Backdrops.Button)
        btnView:SetBackdropColor(unpack(Colors.Element))
        btnView:SetBackdropBorderColor(unpack(Colors.Border))

        local btnViewText = btnView:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        btnViewText:SetPoint("CENTER", btnView, "CENTER", 0, 0)
        btnViewText:SetText(L.Open)
        btnViewText:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
        btnView.text = btnViewText

        btnView:SetScript("OnEnter", function(self)
            self:SetBackdropColor(unpack(Colors.ElementHover))
            self:SetBackdropBorderColor(unpack(Colors.BorderLight))
        end)
        btnView:SetScript("OnLeave", function(self)
            self:SetBackdropColor(unpack(Colors.Element))
            self:SetBackdropBorderColor(unpack(Colors.Border))
        end)
        btnView:SetScript("OnClick", function()
            menu:Hide()
            Wishlist:ToggleSidePanel(true)
        end)
        menu.btnView = btnView

        -- Non-blocking outside-click detector (avoids fullscreen UIParent button eating clicks/taint)
        menu:SetScript("OnUpdate", function(self)
            if not self:IsShown() then return end
            if self.__justOpened then
                local isDown = IsMouseButtonDown and (IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton") or IsMouseButtonDown(1) or IsMouseButtonDown(2))
                if not isDown then
                    self.__justOpened = false
                end
                return
            end
            local isMouseDown = IsMouseButtonDown and (IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton") or IsMouseButtonDown(1) or IsMouseButtonDown(2))
            if isMouseDown then
                local isOverMenu = self.IsMouseOver and self:IsMouseOver()
                if not isOverMenu then
                    self:Hide()
                end
            end
        end)

        -- Close on clicking elsewhere or escape
        menu:SetScript("OnHide", function(self)
            self.itemData = nil
            self.__justOpened = false
        end)

        tinsert(UISpecialFrames, "AtlasLootJournal_Prettier_WishlistMenu")
        self.contextMenu = menu
    end

    local menu = self.contextMenu
    menu.itemData = itemData
    menu.__justOpened = true

    local qualityColor = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[itemData.quality or 1]
    local hex = qualityColor and qualityColor.hex or "|cffffffff"
    menu.title:SetText(hex..itemData.name.."|r")
    local cleanLoc = CleanLocationText(itemData.dropLocation)
    menu.sub:SetText(cleanLoc ~= "" and cleanLoc or "AtlasLoot")

    local inList = self:IsItemInWishlist(itemData.itemID)
    menu.isInList = inList
    if inList then
        menu.btnAction.text:SetText(L.Remove)
    else
        menu.btnAction.text:SetText(L.Add)
    end

    -- Position directly at the mouse cursor
    menu:ClearAllPoints()
    local cursorX, cursorY = GetCursorPosition()
    local scale = UIParent:GetEffectiveScale()
    if cursorX and cursorY and scale and scale > 0 then
        menu:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", (cursorX / scale) + 4, (cursorY / scale) - 4)
    else
        menu:SetPoint("TOPLEFT", btn, "BOTTOMRIGHT", 2, -2)
    end
    menu:Show()
end

-- =========================================================================
-- Category Classification & Filtering Engine (with O(1) Memory Cache)
-- =========================================================================
Wishlist.currentCategory = "ALL"
local itemCategoryCache = {}

function Wishlist:GetItemCategory(itemID)
    if not itemID then return "MISC" end
    local cached = itemCategoryCache[itemID]
    if cached then return cached end

    -- 1. Try C_Item.GetItemInfoInstant / GetItemInfoInstant
    local itemEquipLoc, itemClassID
    local fnInstant = (C_Item and C_Item.GetItemInfoInstant) or _G.GetItemInfoInstant
    if fnInstant then
        local _, _, _, eqLoc, _, cID = fnInstant(itemID)
        itemEquipLoc = eqLoc
        itemClassID = cID
    end

    if itemClassID == 2 or itemClassID == (Enum and Enum.ItemClass and Enum.ItemClass.Weapon) or itemClassID == _G.LE_ITEM_CLASS_WEAPON then
        itemCategoryCache[itemID] = "WEAPONS"
        return "WEAPONS"
    elseif itemClassID == 4 or itemClassID == (Enum and Enum.ItemClass and Enum.ItemClass.Armor) or itemClassID == _G.LE_ITEM_CLASS_ARMOR then
        itemCategoryCache[itemID] = "ARMOR"
        return "ARMOR"
    end

    -- 2. Fallback to C_Item.GetItemInfo / GetItemInfo
    if not itemEquipLoc or itemEquipLoc == "" or not itemClassID then
        local fnInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
        if fnInfo then
            local _, _, _, _, _, _, _, _, eqLoc, _, _, cID = fnInfo(itemID)
            if not itemEquipLoc or itemEquipLoc == "" then itemEquipLoc = eqLoc end
            if not itemClassID then itemClassID = cID end
        end
    end

    if itemClassID == 2 or itemClassID == _G.LE_ITEM_CLASS_WEAPON then
        itemCategoryCache[itemID] = "WEAPONS"
        return "WEAPONS"
    end
    if itemClassID == 4 or itemClassID == _G.LE_ITEM_CLASS_ARMOR then
        itemCategoryCache[itemID] = "ARMOR"
        return "ARMOR"
    end

    if itemEquipLoc and itemEquipLoc ~= "" and itemEquipLoc ~= "INVTYPE_NON_EQUIP" then
        local resolved = "ARMOR"
        if itemEquipLoc == "INVTYPE_WEAPON"
            or itemEquipLoc == "INVTYPE_2HWEAPON"
            or itemEquipLoc == "INVTYPE_WEAPONMAINHAND"
            or itemEquipLoc == "INVTYPE_WEAPONOFFHAND"
            or itemEquipLoc == "INVTYPE_RANGED"
            or itemEquipLoc == "INVTYPE_RANGEDRIGHT"
            or itemEquipLoc == "INVTYPE_THROWN" then
            resolved = "WEAPONS"
        end
        itemCategoryCache[itemID] = resolved
        return resolved
    end

    -- Only cache MISC if itemClassID was actually returned (so uncached items can re-evaluate once loaded)
    if itemClassID ~= nil then
        itemCategoryCache[itemID] = "MISC"
    end
    return "MISC"
end

function Wishlist:GetCategorizedItems()
    local allItems = self:GetItems()
    local weapons = {}
    local armor = {}
    local misc = {}

    for _, it in ipairs(allItems) do
        local cat = self:GetItemCategory(it.itemID)
        if cat == "WEAPONS" then
            table.insert(weapons, it)
        elseif cat == "ARMOR" then
            table.insert(armor, it)
        else
            table.insert(misc, it)
        end
    end

    local counts = {
        ALL = #allItems,
        WEAPONS = #weapons,
        ARMOR = #armor,
        MISC = #misc,
    }

    local activeFilter = self.currentCategory or "ALL"
    local result = {}

    if activeFilter == "WEAPONS" then
        result = weapons
    elseif activeFilter == "ARMOR" then
        result = armor
    elseif activeFilter == "MISC" then
        result = misc
    else
        -- "ALL": Grouped by category (Weapons first, Armor second, Misc third)
        for _, it in ipairs(weapons) do table.insert(result, it) end
        for _, it in ipairs(armor) do table.insert(result, it) end
        for _, it in ipairs(misc) do table.insert(result, it) end
    end

    return result, counts
end

-- =========================================================================
-- Wishlist Side Panel UI
-- =========================================================================
function Wishlist:CreateSidePanel()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame

    if self.sidePanel then return self.sidePanel end

    local panel = CreateFrame("Frame", "AtlasLootJournal_Prettier_WishlistPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    panel:ClearAllPoints()
    panel:SetPoint("TOPLEFT", mainFrame, "TOPRIGHT", 4, 0)
    panel:SetPoint("BOTTOMLEFT", mainFrame, "BOTTOMRIGHT", 4, 0)
    panel:SetWidth(294)
    panel:SetFrameLevel(mainFrame:GetFrameLevel() + 2)

    panel:SetBackdrop(Media.Backdrops.Inset)
    panel:SetBackdropColor(unpack(Colors.Surface))
    panel:SetBackdropBorderColor(unpack(Colors.Border))

    -- Header Title
    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightLarge")
    title:SetPoint("TOPLEFT", panel, "TOPLEFT", 12, -10)
    title:SetText(L.Wishlist)
    title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    title:SetShadowOffset(1, -1)
    title:SetShadowColor(0, 0, 0, 1.0)
    panel.title = title

    -- Counter text
    local countText = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    countText:SetPoint("LEFT", title, "RIGHT", 8, 0)
    countText:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.8)
    panel.countText = countText

    -- Close Button
    local closeBtn = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
    closeBtn:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -4, -4)
    closeBtn:SetSize(26, 26)
    closeBtn:SetScript("OnClick", function() panel:Hide() end)

    -- Top Divider Line
    local sep = panel:CreateTexture(nil, "ARTWORK")
    sep:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, -34)
    sep:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -8, -34)
    sep:SetHeight(1)
    sep:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.4)

    -- Character Switcher Dropdown Button (Left half of filter row)
    local charBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_WishlistCharDropDown", panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    charBtn:SetPoint("TOPLEFT", panel, "TOPLEFT", 10, -38)
    charBtn:SetWidth(134)
    charBtn:SetHeight(22)
    charBtn:SetBackdrop(Media.Backdrops.Button)
    charBtn:SetBackdropColor(unpack(Colors.Element))
    charBtn:SetBackdropBorderColor(unpack(Colors.Border))

    local charLabel = charBtn:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    charLabel:SetPoint("LEFT", charBtn, "LEFT", 8, 0)
    charLabel:SetPoint("RIGHT", charBtn, "RIGHT", -22, 0)
    charLabel:SetJustifyH("LEFT")
    charLabel:SetWordWrap(false)
    charLabel:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
    charBtn.label = charLabel

    local charArrow = charBtn:CreateTexture(nil, "ARTWORK")
    charArrow:SetSize(16, 16)
    charArrow:SetPoint("RIGHT", charBtn, "RIGHT", -3, 0)
    charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    charBtn.arrow = charArrow

    local charMenu = CreateFrame("Frame", "AtlasLootJournal_Prettier_WishlistCharMenu", panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    charMenu:SetPoint("TOPLEFT", charBtn, "BOTTOMLEFT", 0, -2)
    charMenu:SetWidth(190)
    charMenu:SetHeight(30)
    charMenu:SetFrameStrata("FULLSCREEN_DIALOG")
    charMenu:SetFrameLevel(panel:GetFrameLevel() + 55)
    charMenu:SetClampedToScreen(true)
    charMenu:EnableMouse(true)
    charMenu:SetBackdrop(Media.Backdrops.Popup)
    charMenu:SetBackdropColor(Colors.Surface[1], Colors.Surface[2], Colors.Surface[3], 0.98)
    charMenu:SetBackdropBorderColor(unpack(Colors.Border))
    charMenu:Hide()
    charBtn.menu = charMenu
    charMenu.rows = {}

    charMenu:SetScript("OnShow", function()
        charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
    end)
    charMenu:SetScript("OnHide", function()
        charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    end)
    charMenu:SetScript("OnUpdate", function(self)
        if not self:IsShown() then return end
        local isMouseDown = IsMouseButtonDown and (IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton") or IsMouseButtonDown(1) or IsMouseButtonDown(2))
        if isMouseDown then
            local isOverMenu = self.IsMouseOver and self:IsMouseOver()
            local isOverButton = charBtn.IsMouseOver and charBtn:IsMouseOver()
            if not isOverMenu and not isOverButton then
                self:Hide()
            end
        end
    end)

    local function PopulateCharMenu()
        local keys = Wishlist:GetCharacterKeys()
        local activeChar = Wishlist:GetActiveCharKey()
        local prevCharRow = nil

        for idx, cKey in ipairs(keys) do
            local r = charMenu.rows[idx]
            if not r then
                r = CreateFrame("Button", nil, charMenu)
                r:SetHeight(22)
                r:SetPoint("LEFT", charMenu, "LEFT", 4, 0)
                r:SetPoint("RIGHT", charMenu, "RIGHT", -4, 0)
                r:SetFrameStrata("FULLSCREEN_DIALOG")
                r:SetFrameLevel(charMenu:GetFrameLevel() + 5)
                r:EnableMouse(true)
                r:RegisterForClicks("LeftButtonUp")

                local hl = r:CreateTexture(nil, "HIGHLIGHT")
                hl:SetAllPoints(r)
                hl:SetColorTexture(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 0.8)
                r:SetHighlightTexture(hl)

                local selBg = r:CreateTexture(nil, "BACKGROUND")
                selBg:SetAllPoints(r)
                selBg:SetColorTexture(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.6)
                selBg:Hide()
                r.selBg = selBg

                local rText = r:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
                rText:SetPoint("LEFT", r, "LEFT", 8, 0)
                rText:SetPoint("RIGHT", r, "RIGHT", -8, 0)
                rText:SetJustifyH("LEFT")
                rText:SetWordWrap(false)
                r.text = rText

                r:SetScript("OnEnter", function(self)
                    self.text:SetTextColor(1, 1, 1, 1.0)
                end)
                r:SetScript("OnLeave", function(self)
                    if Wishlist:GetActiveCharKey() == self.charKey then
                        self.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    else
                        self.text:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.9)
                    end
                end)
                r:SetScript("OnClick", function(self)
                    Wishlist.selectedCharKey = self.charKey
                    charMenu:Hide()
                    Wishlist:RefreshPanel()
                    if Prettier.RefreshItemButtonIndicators then
                        Prettier:RefreshItemButtonIndicators()
                    end
                end)

                charMenu.rows[idx] = r
            end

            r:ClearAllPoints()
            r:SetPoint("LEFT", charMenu, "LEFT", 4, 0)
            r:SetPoint("RIGHT", charMenu, "RIGHT", -4, 0)
            if not prevCharRow then
                r:SetPoint("TOPLEFT", charMenu, "TOPLEFT", 4, -4)
            else
                r:SetPoint("TOPLEFT", prevCharRow, "BOTTOMLEFT", 0, -1)
            end
            prevCharRow = r

            r.charKey = cKey
            local itemsForChar = Wishlist:GetItems(cKey)
            local shortName = string.match(cKey, "^(.-)%s*%-%s*") or cKey
            r.text:SetText(shortName .. " (" .. #itemsForChar .. ")")
            if activeChar == cKey then
                r.selBg:Show()
                r.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            else
                r.selBg:Hide()
                r.text:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.9)
            end
            r:Show()
        end

        for idx = #keys + 1, #charMenu.rows do
            charMenu.rows[idx]:Hide()
        end

        charMenu:SetHeight(math.max(30, (#keys * 23) + 8))
    end

    charBtn:SetScript("OnClick", function()
        if charMenu:IsShown() then
            charMenu:Hide()
        else
            if panel.categoryDropdown and panel.categoryDropdown.menu then
                panel.categoryDropdown.menu:Hide()
            end
            PopulateCharMenu()
            charMenu:Show()
        end
    end)
    charBtn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(unpack(Colors.ElementHover))
        self:SetBackdropBorderColor(unpack(Colors.BorderLight))
        charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Highlight")
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L.CharacterSelectTooltip, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    charBtn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(unpack(Colors.Element))
        self:SetBackdropBorderColor(unpack(Colors.Border))
        GameTooltip:Hide()
        if charMenu:IsShown() then
            charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
        else
            charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
        end
    end)
    panel.charDropdown = charBtn

    -- Category Dropdown Button (Right half of filter row)
    local ddBtn = CreateFrame("Button", "AtlasLootJournal_Prettier_WishlistCategoryDropDown", panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    ddBtn:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -10, -38)
    ddBtn:SetWidth(134)
    ddBtn:SetHeight(22)
    ddBtn:SetBackdrop(Media.Backdrops.Button)
    ddBtn:SetBackdropColor(unpack(Colors.Element))
    ddBtn:SetBackdropBorderColor(unpack(Colors.Border))

    local ddLabel = ddBtn:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    ddLabel:SetPoint("LEFT", ddBtn, "LEFT", 8, 0)
    ddLabel:SetPoint("RIGHT", ddBtn, "RIGHT", -22, 0)
    ddLabel:SetJustifyH("LEFT")
    ddLabel:SetWordWrap(false)
    ddLabel:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    ddBtn.label = ddLabel

    -- Arrow Texture
    local arrow = ddBtn:CreateTexture(nil, "ARTWORK")
    arrow:SetSize(16, 16)
    arrow:SetPoint("RIGHT", ddBtn, "RIGHT", -3, 0)
    arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    ddBtn.arrow = arrow

    -- Dropdown Menu Frame (parented to panel to avoid button hit-test issues)
    local menu = CreateFrame("Frame", "AtlasLootJournal_Prettier_WishlistCategoryMenu", panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    menu:SetPoint("TOPRIGHT", ddBtn, "BOTTOMRIGHT", 0, -2)
    menu:SetWidth(160)
    menu:SetHeight(98)
    menu:SetFrameStrata("FULLSCREEN_DIALOG")
    menu:SetFrameLevel(panel:GetFrameLevel() + 50)
    menu:SetClampedToScreen(true)
    menu:EnableMouse(true)
    menu:SetBackdrop(Media.Backdrops.Popup)
    menu:SetBackdropColor(Colors.Surface[1], Colors.Surface[2], Colors.Surface[3], 0.98)
    menu:SetBackdropBorderColor(unpack(Colors.Border))
    menu:Hide()
    ddBtn.menu = menu

    menu:SetScript("OnShow", function(self)
        arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
    end)
    menu:SetScript("OnHide", function(self)
        arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    end)

    -- Click outside detection without blocking frames
    menu:SetScript("OnUpdate", function(self)
        if not self:IsShown() then return end
        local isMouseDown = IsMouseButtonDown and (IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton") or IsMouseButtonDown(1) or IsMouseButtonDown(2))
        if isMouseDown then
            local isOverMenu = self.IsMouseOver and self:IsMouseOver()
            local isOverButton = ddBtn.IsMouseOver and ddBtn:IsMouseOver()
            if not isOverMenu and not isOverButton then
                self:Hide()
            end
        end
    end)

    menu.rows = {}
    local catDefs = {
        { key = "ALL", label = L.CategoryAll },
        { key = "WEAPONS", label = L.CategoryWeapons },
        { key = "ARMOR", label = L.CategoryArmor },
        { key = "MISC", label = L.CategoryMisc },
    }

    local prevRow = nil
    for _, def in ipairs(catDefs) do
        local row = CreateFrame("Button", nil, menu)
        row:SetHeight(22)
        row:SetPoint("LEFT", menu, "LEFT", 4, 0)
        row:SetPoint("RIGHT", menu, "RIGHT", -4, 0)
        row:SetFrameStrata("FULLSCREEN_DIALOG")
        row:SetFrameLevel(menu:GetFrameLevel() + 5)
        row:EnableMouse(true)
        row:RegisterForClicks("LeftButtonUp")

        if not prevRow then
            row:SetPoint("TOPLEFT", menu, "TOPLEFT", 4, -4)
        else
            row:SetPoint("TOPLEFT", prevRow, "BOTTOMLEFT", 0, -1)
        end
        prevRow = row

        -- Native Highlight Texture
        local hl = row:CreateTexture(nil, "HIGHLIGHT")
        hl:SetAllPoints(row)
        hl:SetColorTexture(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 0.8)
        row:SetHighlightTexture(hl)

        -- Active Background Texture
        local selBg = row:CreateTexture(nil, "BACKGROUND")
        selBg:SetAllPoints(row)
        selBg:SetColorTexture(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.6)
        selBg:Hide()
        row.selBg = selBg

        local rowText = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        rowText:SetPoint("LEFT", row, "LEFT", 8, 0)
        rowText:SetPoint("RIGHT", row, "RIGHT", -8, 0)
        rowText:SetJustifyH("LEFT")
        row.text = rowText

        row.catKey = def.key
        row.baseLabel = def.label

        row:SetScript("OnEnter", function(self)
            self.text:SetTextColor(1, 1, 1, 1.0)
        end)
        row:SetScript("OnLeave", function(self)
            if Wishlist.currentCategory == self.catKey then
                self.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            else
                self.text:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.9)
            end
        end)
        row:SetScript("OnClick", function(self)
            Wishlist.currentCategory = self.catKey
            menu:Hide()
            Wishlist:RefreshPanel()
        end)

        menu.rows[def.key] = row
    end

    ddBtn:SetScript("OnClick", function()
        if menu:IsShown() then
            menu:Hide()
        else
            if charMenu:IsShown() then
                charMenu:Hide()
            end
            local _, counts = Wishlist:GetCategorizedItems()
            local activeCat = Wishlist.currentCategory or "ALL"
            for k, r in pairs(menu.rows) do
                local c = counts[k] or 0
                r.text:SetText(r.baseLabel .. " (" .. c .. ")")
                if activeCat == k then
                    r.selBg:Show()
                    r.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                else
                    r.selBg:Hide()
                    r.text:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.9)
                end
            end
            menu:Show()
        end
    end)

    ddBtn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(unpack(Colors.ElementHover))
        self:SetBackdropBorderColor(unpack(Colors.BorderLight))
        arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Highlight")
    end)
    ddBtn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(unpack(Colors.Element))
        self:SetBackdropBorderColor(unpack(Colors.Border))
        if menu:IsShown() then
            arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
        else
            arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
        end
    end)

    panel:HookScript("OnHide", function()
        menu:Hide()
        charMenu:Hide()
        arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
        charArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    end)

    panel.categoryDropdown = ddBtn

    -- Bottom Divider Line (below filter buttons)
    local sep2 = panel:CreateTexture(nil, "ARTWORK")
    sep2:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, -63)
    sep2:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -8, -63)
    sep2:SetHeight(1)
    sep2:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.4)

    -- Empty State Label
    local emptyText = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    emptyText:SetPoint("CENTER", panel, "CENTER", 0, 10)
    emptyText:SetPoint("LEFT", panel, "LEFT", 20, 0)
    emptyText:SetPoint("RIGHT", panel, "RIGHT", -20, 0)
    emptyText:SetJustifyH("CENTER")
    emptyText:SetTextColor(Colors.TextMuted[1], Colors.TextMuted[2], Colors.TextMuted[3], 0.8)
    emptyText:SetText(L.Empty)
    panel.emptyText = emptyText

    -- Scroll Container (Original Blizzard FauxScrollFrame with native UI ScrollBar)
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_WishlistScroll", panel, "FauxScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, -66)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -28, 8)
    panel.scrollFrame = scrollFrame

    local scrollBar = _G["AtlasLootJournal_Prettier_WishlistScrollScrollBar"]
    if scrollBar then
        scrollBar:ClearAllPoints()
        scrollBar:SetPoint("TOPLEFT", scrollFrame, "TOPRIGHT", 6, -16)
        scrollBar:SetPoint("BOTTOMLEFT", scrollFrame, "BOTTOMRIGHT", 6, 16)
    end

    -- Row Pool (each row = 38px high + 2px spacing)
    panel.rows = {}
    panel.numDisplayItems = 0
    local ROW_HEIGHT = 38
    local SCROLL_STEP = 40
    local MAX_ROWS = 14

    local function OnScrollWheel(self, delta)
        if (panel.numDisplayItems or 0) <= MAX_ROWS then return end
        local sb = _G["AtlasLootJournal_Prettier_WishlistScrollScrollBar"]
        if sb and sb:IsShown() and sb:IsMouseEnabled() then
            local current = sb:GetValue()
            sb:SetValue(current - (delta * SCROLL_STEP))
        end
    end

    panel:EnableMouseWheel(true)
    panel:SetScript("OnMouseWheel", OnScrollWheel)
    scrollFrame:EnableMouseWheel(true)
    scrollFrame:SetScript("OnMouseWheel", OnScrollWheel)

    for i = 1, MAX_ROWS do
        local row = CreateFrame("Button", nil, panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(ROW_HEIGHT)
        if i == 1 then
            row:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, -66)
            row:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -28, -66)
        else
            row:SetPoint("TOPLEFT", panel.rows[i - 1], "BOTTOMLEFT", 0, -2)
            row:SetPoint("TOPRIGHT", panel.rows[i - 1], "BOTTOMRIGHT", 0, -2)
        end
        row:EnableMouseWheel(true)
        row:SetScript("OnMouseWheel", OnScrollWheel)
        row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

        row:SetBackdrop(Media.Backdrops.Row)
        row:SetBackdropColor(unpack(Colors.Element))
        row:SetBackdropBorderColor(unpack(Colors.Border))

        -- Icon
        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("LEFT", row, "LEFT", 5, 0)
        icon:SetSize(28, 28)
        Utils.CropIcon(icon)
        row.icon = icon

        -- Ownership Checkmark Badge (Green Check on bottom-right of icon)
        local ownedIcon = row:CreateTexture(nil, "OVERLAY")
        ownedIcon:SetSize(14, 14)
        ownedIcon:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT", 3, -3)
        ownedIcon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
        ownedIcon:Hide()
        row.ownedIcon = ownedIcon

        -- Delete button (X)
        local delBtn = CreateFrame("Button", nil, row)
        delBtn:SetPoint("RIGHT", row, "RIGHT", -4, 0)
        delBtn:SetSize(20, 20)
        local delText = delBtn:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        delText:SetPoint("CENTER", delBtn, "CENTER", 0, 0)
        delText:SetText("|cffff5555×|r")
        delBtn.text = delText

        delBtn:SetScript("OnEnter", function(self)
            self.text:SetText("|cffff0000×|r")
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(L.DeleteTooltip, 1, 1, 1)
            GameTooltip:Show()
        end)
        delBtn:SetScript("OnLeave", function(self)
            self.text:SetText("|cffff5555×|r")
            GameTooltip:Hide()
        end)
        delBtn:SetScript("OnClick", function(self)
            local parentRow = self:GetParent()
            if parentRow and parentRow.itemData and parentRow.itemData.itemID then
                Wishlist:RemoveItem(parentRow.itemData.itemID)
            end
        end)
        row.delBtn = delBtn

        -- Item Name
        local name = row:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        name:SetPoint("TOPLEFT", icon, "TOPRIGHT", 6, -1)
        name:SetPoint("RIGHT", delBtn, "LEFT", -4, 0)
        name:SetHeight(15)
        name:SetJustifyH("LEFT")
        name:SetWordWrap(false)
        row.name = name

        -- Location subtitle with colored category badge
        local sub = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        sub:SetPoint("TOPLEFT", name, "BOTTOMLEFT", 0, -2)
        sub:SetPoint("RIGHT", delBtn, "LEFT", -4, 0)
        sub:SetHeight(13)
        sub:SetJustifyH("LEFT")
        sub:SetWordWrap(false)
        sub:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.8)
        row.sub = sub

        -- Row Scripting
        row:SetScript("OnEnter", function(self)
            self:SetBackdropColor(unpack(Colors.ElementHover))
            self:SetBackdropBorderColor(unpack(Colors.BorderLight))
            if self.itemData then
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                if self.itemData.itemString then
                    GameTooltip:SetHyperlink(self.itemData.itemString)
                elseif self.itemData.itemID then
                    GameTooltip:SetItemByID(self.itemData.itemID)
                end

                local isEq, isOwn = Wishlist:GetItemOwnership(self.itemData.itemID)
                if isEq then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(L.ItemEquipped)
                elseif isOwn then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(L.ItemOwned)
                end

                local cleanLoc = CleanLocationText(self.itemData.dropLocation)
                if cleanLoc ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(string.format(L.DropLocation, cleanLoc), Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], true)
                end

                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(L.WishlistRowHint, 1, 1, 1, true)
                GameTooltip:Show()
            end
        end)

        row:SetScript("OnLeave", function(self)
            self:SetBackdropColor(unpack(Colors.Element))
            self:SetBackdropBorderColor(unpack(Colors.Border))
            GameTooltip:Hide()
        end)

        row:SetScript("OnClick", function(self, mouseBtn)
            if not self.itemData then return end
            local it = self.itemData

            if mouseBtn == "RightButton" then
                if it.itemID then
                    Wishlist:RemoveItem(it.itemID)
                end
                return
            end

            -- Obtain full hyperlink for Shift+Click / Ctrl+Click
            local fnGetInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
            local _, itemLink
            if fnGetInfo then
                _, itemLink = fnGetInfo(it.itemString or it.itemID)
            end
            itemLink = itemLink or it.itemString or (it.itemID and ("item:" .. it.itemID))

            if IsShiftKeyDown() and itemLink then
                if ChatEdit_InsertLink and ChatEdit_InsertLink(itemLink) then
                    return
                elseif HandleModifiedItemClick and HandleModifiedItemClick(itemLink) then
                    return
                end
            elseif IsControlKeyDown() and itemLink then
                if DressUpItemLink then
                    DressUpItemLink(itemLink)
                    return
                elseif HandleModifiedItemClick and HandleModifiedItemClick(itemLink) then
                    return
                end
            end

            Wishlist:NavigateToItem(it)
        end)

        row:Hide()
        panel.rows[i] = row
    end

    scrollFrame:SetScript("OnVerticalScroll", function(self, offset)
        FauxScrollFrame_OnVerticalScroll(self, offset, SCROLL_STEP, function()
            Wishlist:RefreshPanel()
        end)
    end)

    panel:SetScript("OnShow", function(self)
        self:RegisterEvent("GET_ITEM_INFO_RECEIVED")
        Wishlist:RefreshPanel()
    end)

    panel:HookScript("OnHide", function(self)
        self:UnregisterEvent("GET_ITEM_INFO_RECEIVED")
    end)

    panel:SetScript("OnEvent", function(self, event)
        if event == "GET_ITEM_INFO_RECEIVED" and self:IsShown() then
            if not self.__itemInfoPending then
                self.__itemInfoPending = true
                if C_Timer and C_Timer.After then
                    C_Timer.After(0.15, function()
                        self.__itemInfoPending = false
                        if self:IsShown() then
                            Wishlist:RefreshPanel()
                        end
                    end)
                else
                    self.__itemInfoPending = false
                    Wishlist:RefreshPanel()
                end
            end
        end
    end)

    -- Hide sidepanel if main frame hides
    mainFrame:HookScript("OnHide", function()
        panel:Hide()
    end)

    panel:Hide()
    self.sidePanel = panel
    return panel
end

function Wishlist:RefreshTheme()
    local panel = self.sidePanel
    if not panel then return end

    panel:SetBackdrop(Media.Backdrops.Inset)
    panel:SetBackdropColor(unpack(Colors.Background))
    panel:SetBackdropBorderColor(unpack(Colors.Border))

    if panel.title then
        panel.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if panel.charDropdown then
        panel.charDropdown:SetBackdrop(Media.Backdrops.Button)
        panel.charDropdown:SetBackdropColor(unpack(Colors.Element))
        panel.charDropdown:SetBackdropBorderColor(unpack(Colors.Border))
        if panel.charDropdown.menu then
            panel.charDropdown.menu:SetBackdrop(Media.Backdrops.Popup)
            panel.charDropdown.menu:SetBackdropColor(Colors.Surface[1], Colors.Surface[2], Colors.Surface[3], 0.98)
            panel.charDropdown.menu:SetBackdropBorderColor(unpack(Colors.Border))
        end
    end
    if panel.categoryDropdown then
        panel.categoryDropdown:SetBackdrop(Media.Backdrops.Button)
        panel.categoryDropdown:SetBackdropColor(unpack(Colors.Element))
        panel.categoryDropdown:SetBackdropBorderColor(unpack(Colors.Border))
        if panel.categoryDropdown.label then
            panel.categoryDropdown.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
        if panel.categoryDropdown.menu then
            panel.categoryDropdown.menu:SetBackdrop(Media.Backdrops.Popup)
            panel.categoryDropdown.menu:SetBackdropColor(Colors.Surface[1], Colors.Surface[2], Colors.Surface[3], 0.98)
            panel.categoryDropdown.menu:SetBackdropBorderColor(unpack(Colors.Border))
        end
    end
    if panel.rows then
        for _, r in ipairs(panel.rows) do
            r:SetBackdrop(Media.Backdrops.Row)
            r:SetBackdropColor(unpack(Colors.Element))
            r:SetBackdropBorderColor(unpack(Colors.Border))
        end
    end
    if panel:IsShown() then
        self:RefreshPanel()
    end
end

function Wishlist:RefreshPanel()
    local panel = self.sidePanel
    if not panel or not panel:IsShown() then return end

    local displayItems, counts = self:GetCategorizedItems()
    local numItems = #displayItems
    panel.numDisplayItems = numItems

    panel.countText:SetText(string.format(L.ItemsCount, counts.ALL))

    -- Update Character Switcher Dropdown Label
    if panel.charDropdown and panel.charDropdown.label then
        local activeChar = self:GetActiveCharKey()
        local shortChar = string.match(activeChar, "^(.-)%s*%-%s*") or activeChar
        panel.charDropdown.label:SetText(shortChar)
    end

    -- Update Category Dropdown Label
    local activeCat = self.currentCategory or "ALL"
    local activeLabel = L.CategoryAll
    if activeCat == "WEAPONS" then
        activeLabel = L.CategoryWeapons
    elseif activeCat == "ARMOR" then
        activeLabel = L.CategoryArmor
    elseif activeCat == "MISC" then
        activeLabel = L.CategoryMisc
    end
    local curCatCount = counts[activeCat] or 0
    if panel.categoryDropdown and panel.categoryDropdown.label then
        panel.categoryDropdown.label:SetText(activeLabel .. " (" .. curCatCount .. ")")
    end

    -- If dropdown menu is open, update row counts live
    if panel.categoryDropdown and panel.categoryDropdown.menu and panel.categoryDropdown.menu:IsShown() then
        for k, r in pairs(panel.categoryDropdown.menu.rows) do
            local c = counts[k] or 0
            r.text:SetText(r.baseLabel .. " (" .. c .. ")")
            if activeCat == k then
                r.selBg:Show()
                r.text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            else
                r.selBg:Hide()
                r.text:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 0.9)
            end
        end
    end

    if counts.ALL == 0 then
        panel.emptyText:Show()
        panel.emptyText:SetText(L.Empty)
    elseif numItems == 0 then
        panel.emptyText:Show()
        panel.emptyText:SetText(L.EmptyCategory)
    else
        panel.emptyText:Hide()
    end

    local SCROLL_STEP = 40
    local MAX_ROWS = #panel.rows
    FauxScrollFrame_Update(panel.scrollFrame, numItems, MAX_ROWS, SCROLL_STEP)

    -- Standard Blizzard UI behavior: Always keep scrollbar and track visible
    local scrollFrame = panel.scrollFrame
    local scrollBarName = scrollFrame:GetName() .. "ScrollBar"
    local scrollBar = _G[scrollBarName]
    local upBtn = _G[scrollBarName .. "ScrollUpButton"]
    local downBtn = _G[scrollBarName .. "ScrollDownButton"]
    local thumb = _G[scrollBarName .. "ThumbTexture"]

    scrollFrame:Show()
    if scrollBar then
        scrollBar:Show()
        if numItems <= MAX_ROWS then
            scrollBar:SetMinMaxValues(0, 0)
            scrollBar:SetValue(0)
            scrollBar:EnableMouse(false)
            if upBtn then upBtn:Disable() end
            if downBtn then downBtn:Disable() end
            if thumb then thumb:Hide() end
        else
            scrollBar:EnableMouse(true)
            if thumb then thumb:Show() end
            local curVal = scrollBar:GetValue() or 0
            local _, maxVal = scrollBar:GetMinMaxValues()
            if upBtn then
                if curVal <= 0 then
                    upBtn:Disable()
                else
                    upBtn:Enable()
                end
            end
            if downBtn then
                if curVal >= (maxVal or 0) then
                    downBtn:Disable()
                else
                    downBtn:Enable()
                end
            end
        end
    end

    local offset = FauxScrollFrame_GetOffset(panel.scrollFrame)

    for i = 1, MAX_ROWS do
        local row = panel.rows[i]
        local idx = offset + i
        if idx <= numItems then
            local it = displayItems[idx]
            row.itemData = it

            -- Self-heal uncached item metadata once available from WoW client cache
            if it.itemID and (not it.name or it.name == "Unknown Item" or not it.icon or it.icon == "Interface\\Icons\\INV_Misc_QuestionMark") then
                local fnGetInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
                if fnGetInfo then
                    local cName, _, cQuality, _, _, _, _, _, _, cTex = fnGetInfo(it.itemString or it.itemID)
                    if cName and cName ~= "" then it.name = cName end
                    if cQuality then it.quality = cQuality end
                    if cTex then it.icon = cTex end
                end
            end

            row.icon:SetTexture(it.icon or "Interface\\Icons\\INV_Misc_QuestionMark")

            -- Show green ownership badge if owned or equipped
            if row.ownedIcon then
                local _, isOwn = self:GetItemOwnership(it.itemID)
                if isOwn then
                    row.ownedIcon:Show()
                else
                    row.ownedIcon:Hide()
                end
            end

            local qColor = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[it.quality or 1]
            local hex = qColor and qColor.hex or "|cffffffff"
            row.name:SetText(hex..(it.name or "Item").."|r")

            local cleanLoc = CleanLocationText(it.dropLocation)
            local itemCat = Wishlist:GetItemCategory(it.itemID)
            local catTag = "|cffffd100[" .. L.CategoryWeapons .. "]|r"
            if itemCat == "ARMOR" then
                catTag = "|cff00ccff[" .. L.CategoryArmor .. "]|r"
            elseif itemCat == "MISC" then
                catTag = "|cffaaaaaa[" .. L.CategoryMisc .. "]|r"
            end

            local subText = catTag .. " " .. (cleanLoc ~= "" and cleanLoc or "AtlasLoot")
            row.sub:SetText(subText)

            row:Show()
        else
            row.itemData = nil
            if row.ownedIcon then row.ownedIcon:Hide() end
            row:Hide()
        end
    end
end

function Wishlist:ToggleSidePanel(forceShow)
    local isNew = (self.sidePanel == nil)
    local panel = self.sidePanel or self:CreateSidePanel()
    if not panel then return end

    if isNew or forceShow or not panel:IsShown() then
        panel:Show()
        self:RefreshPanel()
    else
        panel:Hide()
    end
end

-- Initialize Tooltip hooks & Loot / Bag Events
Wishlist:InitTooltipAndEvents()
