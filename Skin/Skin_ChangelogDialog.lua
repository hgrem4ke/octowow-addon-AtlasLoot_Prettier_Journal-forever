-- AtlasLoot Prettier Journal - Interactive Database Changelog & New Items Overlay
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal

local Media = Prettier.Media
local Colors = Media.Colors

local changelogDialog = nil
local mainFrameHooked = false

local SafeGetItemInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
local SafeGetItemIconByID = (C_Item and C_Item.GetItemIconByID) or _G.GetItemIcon
local SafeRequestItemData = C_Item and C_Item.RequestLoadItemDataByID

local ITEM_QUALITY_COLORS_FALLBACK = {
    [0] = { 0.62, 0.62, 0.62 },
    [1] = { 1.00, 1.00, 1.00 },
    [2] = { 0.12, 1.00, 0.00 },
    [3] = { 0.00, 0.44, 0.87 },
    [4] = { 0.64, 0.21, 0.93 },
    [5] = { 1.00, 0.50, 0.00 },
}

local LOCALE_SUFFIX_MAP = {
    deDE = "DE",
    frFR = "FR",
    esES = "ES",
    esMX = "ES",
    ptBR = "PT",
    itIT = "IT",
    ruRU = "RU",
    koKR = "KR",
    zhCN = "CN",
    zhTW = "TW",
}

local function GetActiveChangelogLocale()
    local activeLoc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale())
        or (AtlasLoot and AtlasLoot.GetActiveLocale and AtlasLoot.GetActiveLocale())
        or (GetLocale and GetLocale())
        or "enUS"
    if activeLoc == "enGB" then activeLoc = "enUS" end
    return activeLoc
end

local function GetLocalizedField(tbl, key)
    if not tbl then return "" end
    local loc = GetActiveChangelogLocale()
    if tbl.i18n and tbl.i18n[loc] and tbl.i18n[loc][key] ~= nil then
        return tbl.i18n[loc][key]
    end
    if loc == "esMX" and tbl.i18n and tbl.i18n.esES and tbl.i18n.esES[key] ~= nil then
        return tbl.i18n.esES[key]
    end
    local suffix = LOCALE_SUFFIX_MAP[loc]
    if suffix and tbl[key .. suffix] ~= nil then
        return tbl[key .. suffix]
    end
    return tbl[key] or tbl[key .. "DE"] or ""
end

local function GetQualityColor(quality)
    if quality and _G.ITEM_QUALITY_COLORS and _G.ITEM_QUALITY_COLORS[quality] then
        local c = _G.ITEM_QUALITY_COLORS[quality]
        return c.r, c.g, c.b
    end
    local fb = ITEM_QUALITY_COLORS_FALLBACK[quality or 1] or ITEM_QUALITY_COLORS_FALLBACK[1]
    return fb[1], fb[2], fb[3]
end

local function CountEntryItems(entry)
    local count = 0
    if entry and entry.sections then
        for _, sec in ipairs(entry.sections) do
            if sec.items then
                count = count + #sec.items
            end
        end
    end
    return count
end

--------------------------------------------------------------------------------
-- Soft-Fade Main Frame Content while Overlay is open (matches InfoDialog)
--------------------------------------------------------------------------------
local function SetMainFrameDimmed(dimmed)
    local mainFrame = _G["AtlasLootJournal_GUI-Frame"] or _G["AtlasLoot_GUI-Frame"]
    if not mainFrame then return end
    local alpha = dimmed and 0.25 or 1.0
    local isCustomRight = (Prettier.LevelZones and Prettier.LevelZones:IsShown())
        or (Prettier.Resources and Prettier.Resources:IsShown())
        or (Prettier.Trainers and Prettier.Trainers:IsShown())
        or (Prettier.Vendors and Prettier.Vendors:IsShown())
        or (Prettier.GearSearch and Prettier.GearSearch:IsShown())
        or (Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown())
        or false
    local isQuestShown = Prettier.QuestFrame and Prettier.QuestFrame:IsShown() or false

    local targets = {
        mainFrame.contentFrame,
        AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame and AtlasLoot.GUI.ItemFrame.frame,
        AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ModelFrame and AtlasLoot.GUI.ModelFrame.frame,
        Prettier.LevelZones and Prettier.LevelZones.rightDetailPanel,
        Prettier.Resources and Prettier.Resources.rightDetailPanel,
        Prettier.Trainers and Prettier.Trainers.rightDetailPanel,
        Prettier.Vendors and Prettier.Vendors.rightDetailPanel,
        Prettier.GearSearch and Prettier.GearSearch.rightDetailPanel,
        Prettier.QuestBrowser and Prettier.QuestBrowser.rightDetailPanel,
    }
    if not isCustomRight then
        targets[#targets + 1] = mainFrame.difficulty and mainFrame.difficulty.frame
        targets[#targets + 1] = mainFrame.extra and mainFrame.extra.frame
        if not isQuestShown then
            targets[#targets + 1] = mainFrame.boss and mainFrame.boss.frame
        end
    end
    for _, f in ipairs(targets) do
        if f and f.SetAlpha then
            f:SetAlpha(alpha)
        end
    end
    if not dimmed and Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility()
    end
end

--------------------------------------------------------------------------------
-- Navigate Main Window directly to the exact Loot Location (Module + Instance + Boss + Page)
--------------------------------------------------------------------------------
local function FindItemInInstance(iniData, targetItemID)
    if not iniData or not iniData.items or not targetItemID then return nil end
    for bossIdx, bossTab in ipairs(iniData.items) do
        if type(bossTab) == "table" then
            for diffKey, diffList in pairs(bossTab) do
                if type(diffKey) == "number" and type(diffList) == "table" then
                    for _, entry in ipairs(diffList) do
                        if type(entry) == "table" and entry[2] == targetItemID then
                            local slot = tonumber(entry[1]) or 1
                            local page = slot > 100 and math.floor((slot - 1) / 100) or 0
                            return bossIdx, diffKey, page
                        end
                    end
                end
            end
        end
    end
    return nil
end

local function JumpToItemSource(moduleName, instanceKey, itemID)
    if not AtlasLoot or not AtlasLoot.GUI then return end

    -- Ensure target module is loaded in ItemDB
    if moduleName and AtlasLoot.Loader and AtlasLoot.Loader.LoadModule then
        pcall(AtlasLoot.Loader.LoadModule, AtlasLoot.Loader, moduleName)
    end

    local resolvedInstance = instanceKey
    local resolvedBoss = 1
    local resolvedDiff = 1
    local resolvedPage = 0

    local moduleData = moduleName and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(moduleName)
    if moduleData and itemID then
        if resolvedInstance and moduleData[resolvedInstance] then
            local b, d, p = FindItemInInstance(moduleData[resolvedInstance], itemID)
            if b then
                resolvedBoss, resolvedDiff, resolvedPage = b, d, p
            end
        end
        -- Fallback: search all instances in module if not found in hinted instance
        if not resolvedInstance or (resolvedBoss == 1 and resolvedInstance and moduleData[resolvedInstance]) then
            local checkB = resolvedInstance and moduleData[resolvedInstance] and FindItemInInstance(moduleData[resolvedInstance], itemID)
            if not checkB then
                for k, ini in pairs(moduleData) do
                    if type(ini) == "table" and ini.items then
                        local b, d, p = FindItemInInstance(ini, itemID)
                        if b then
                            resolvedInstance, resolvedBoss, resolvedDiff, resolvedPage = k, b, d, p
                            break
                        end
                    end
                end
            end
        end
    end

    -- Use battle-tested Wishlist:NavigateToItem when available (handles Map/Quest hide, module switch, boss/extra selection & page)
    if Prettier.Wishlist and Prettier.Wishlist.NavigateToItem then
        Prettier.Wishlist:NavigateToItem({
            itemID = itemID,
            module = moduleName,
            instance = resolvedInstance,
            boss = resolvedBoss,
            diff = resolvedDiff,
            page = resolvedPage,
        })
        return
    end

    -- Standalone fallback
    local frame = AtlasLoot.GUI.frame
    local db = AtlasLoot.db and AtlasLoot.db.GUI
    if not frame or not db or not db.selected then return end

    db.selected[1] = moduleName
    db.selected[2] = resolvedInstance
    db.selected[3] = resolvedBoss
    db.selected[4] = resolvedDiff
    db.selected[5] = resolvedPage

    if frame.moduleSelect and moduleName then
        pcall(frame.moduleSelect.SetSelected, frame.moduleSelect, moduleName)
    end
    if frame.subCatSelect and resolvedInstance then
        pcall(frame.subCatSelect.SetSelected, frame.subCatSelect, resolvedInstance)
    end
    if frame.boss and resolvedBoss then
        pcall(frame.boss.SetSelected, frame.boss, resolvedBoss)
    end
    if AtlasLoot.GUI.ItemFrame and AtlasLoot.GUI.ItemFrame.Refresh then
        pcall(AtlasLoot.GUI.ItemFrame.Refresh, AtlasLoot.GUI.ItemFrame, true)
    end
end

--------------------------------------------------------------------------------
-- Widget Pools (Zero frame leaks on tab switches & item cache updates)
--------------------------------------------------------------------------------
local function AcquireHeader(dialog, index)
    local pool = dialog.headerPool
    local h = pool[index]
    if not h then
        h = CreateFrame("Frame", nil, dialog.scrollChild)
        h:SetHeight(24)

        local icon = h:CreateTexture(nil, "ARTWORK")
        icon:SetSize(16, 16)
        icon:SetPoint("LEFT", h, "LEFT", 2, 1)
        icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        h.icon = icon

        local text = h:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        text:SetPoint("LEFT", icon, "RIGHT", 6, 0)
        text:SetPoint("RIGHT", h, "RIGHT", -4, 0)
        text:SetJustifyH("LEFT")
        text:SetTextColor(unpack(Colors.AccentGold))
        text:SetShadowOffset(1, -1)
        h.text = text

        local line = h:CreateTexture(nil, "ARTWORK")
        line:SetHeight(1)
        line:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT", 0, 1)
        line:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", 0, 1)
        line:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.55)
        h.line = line

        pool[index] = h
    end
    h:Show()
    return h
end

local function AcquireNote(dialog, index)
    local pool = dialog.notePool
    local n = pool[index]
    if not n then
        n = CreateFrame("Frame", nil, dialog.scrollChild)
        local bullet = n:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        bullet:SetPoint("TOPLEFT", n, "TOPLEFT", 6, -1)
        bullet:SetText("|cffffd100•|r")
        n.bullet = bullet

        local text = n:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        text:SetPoint("TOPLEFT", n, "TOPLEFT", 18, -1)
        text:SetJustifyH("LEFT")
        text:SetJustifyV("TOP")
        text:SetWordWrap(true)
        text:SetSpacing(2)
        text:SetTextColor(0.90, 0.90, 0.92, 1)
        n.text = text

        pool[index] = n
    end
    n:Show()
    return n
end

local function RefreshItemCardVisual(card)
    local itemID = card.__itemID
    if not itemID then return end

    local name, link, quality, _, _, _, _, _, _, iconTex = SafeGetItemInfo(itemID)
    if not iconTex and SafeGetItemIconByID then
        iconTex = SafeGetItemIconByID(itemID)
    end
    if not name and SafeRequestItemData then
        SafeRequestItemData(itemID)
    end

    card.icon:SetTexture(iconTex or "Interface\\Icons\\INV_Misc_QuestionMark")
    local displayName = name or card.__fallbackName or ("Item #" .. tostring(itemID))
    card.nameText:SetText(displayName)

    if quality then
        local r, g, b = GetQualityColor(quality)
        card.nameText:SetTextColor(r, g, b, 1)
        card.iconFrame:SetBackdropBorderColor(r * 0.85, g * 0.85, b * 0.85, 0.95)
    else
        card.nameText:SetTextColor(0.92, 0.92, 0.94, 1)
        card.iconFrame:SetBackdropBorderColor(unpack(Colors.Border))
    end
    card.__itemLink = link
end

local function AcquireItemCard(dialog, index)
    local pool = dialog.itemPool
    local card = pool[index]
    if not card then
        card = CreateFrame("Button", nil, dialog.scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        card:SetSize(252, 36)
        card:SetBackdrop(Media.Backdrops.Row)
        card:SetBackdropColor(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.92)
        card:SetBackdropBorderColor(0.32, 0.28, 0.20, 0.80)
        card:RegisterForClicks("LeftButtonUp", "RightButtonUp")

        local iconFrame = CreateFrame("Frame", nil, card, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        iconFrame:SetSize(28, 28)
        iconFrame:SetPoint("LEFT", card, "LEFT", 4, 0)
        iconFrame:SetBackdrop(Media.Backdrops.Row)
        iconFrame:SetBackdropColor(0.03, 0.03, 0.04, 1)
        iconFrame:SetBackdropBorderColor(unpack(Colors.Border))
        card.iconFrame = iconFrame

        local icon = iconFrame:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("TOPLEFT", 2, -2)
        icon:SetPoint("BOTTOMRIGHT", -2, 2)
        icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        card.icon = icon

        local nameText = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameText:SetPoint("TOPLEFT", iconFrame, "TOPRIGHT", 6, -1)
        nameText:SetPoint("RIGHT", card, "RIGHT", -6, 0)
        nameText:SetJustifyH("LEFT")
        nameText:SetWordWrap(false)
        nameText:SetShadowOffset(1, -1)
        card.nameText = nameText

        local subText = card:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        subText:SetPoint("BOTTOMLEFT", iconFrame, "BOTTOMRIGHT", 6, 1)
        subText:SetPoint("RIGHT", card, "RIGHT", -6, 0)
        subText:SetJustifyH("LEFT")
        subText:SetWordWrap(false)
        subText:SetTextColor(0.68, 0.68, 0.72, 1)
        card.subText = subText

        card:SetScript("OnEnter", function(self)
            self:SetBackdropColor(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 1.0)
            self:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.95)
            if self.__itemID then
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetItemByID(self.__itemID)
                local L = Prettier.L or {}
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(L.ChangelogItemHint or "Left-Click: Open Source  |  Shift-Click: Chat  |  Ctrl-Click: DressUp", 0.65, 0.85, 1.0, true)
                GameTooltip:Show()
            end
        end)

        card:SetScript("OnLeave", function(self)
            self:SetBackdropColor(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.92)
            self:SetBackdropBorderColor(0.32, 0.28, 0.20, 0.80)
            GameTooltip:Hide()
        end)

        card:SetScript("OnClick", function(self, button)
            local itemID = self.__itemID
            if not itemID then return end
            local _, link = SafeGetItemInfo(itemID)
            link = link or self.__itemLink

            if IsShiftKeyDown() and link and _G.ChatEdit_InsertLink then
                _G.ChatEdit_InsertLink(link)
                return
            end
            if IsControlKeyDown() and link and _G.DressUpItemLink then
                _G.DressUpItemLink(link)
                return
            end
            if button == "LeftButton" and (self.__module or self.__instance) then
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                if changelogDialog then
                    changelogDialog:Hide()
                end
                JumpToItemSource(self.__module, self.__instance, itemID)
            end
        end)

        pool[index] = card
    end
    card:Show()
    return card
end

--------------------------------------------------------------------------------
-- Render Active Version Tab Content
--------------------------------------------------------------------------------
local function RenderChangelogVersion(dialog, entryIndex)
    local entries = Prettier.ChangelogEntries or {}
    local entry = entries[entryIndex]
    if not entry then return end
    dialog.activeIndex = entryIndex

    -- Update version dropdown button & list visual states
    if dialog.versionDropdownLabel then
        dialog.versionDropdownLabel:SetText("|cffffd100v" .. tostring(entry.version) .. "|r  |cffb8b8c0(" .. tostring(entry.date) .. ")|r")
    end
    if dialog.versionPrevBtn then
        dialog.versionPrevBtn:SetEnabled(entryIndex < #entries)
        dialog.versionPrevBtn:SetAlpha(entryIndex < #entries and 1.0 or 0.4)
    end
    if dialog.versionNextBtn then
        dialog.versionNextBtn:SetEnabled(entryIndex > 1)
        dialog.versionNextBtn:SetAlpha(entryIndex > 1 and 1.0 or 0.4)
    end
    if dialog.dropdownRows then
        for idx, row in ipairs(dialog.dropdownRows) do
            local isActive = (idx == entryIndex)
            if isActive then
                row:SetBackdropColor(Colors.ElementActive[1], Colors.ElementActive[2], Colors.ElementActive[3], 1.0)
                row:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.95)
                row.label:SetTextColor(1.0, 0.88, 0.35, 1.0)
            else
                row:SetBackdropColor(0.08, 0.08, 0.10, 0.95)
                row:SetBackdropBorderColor(0.24, 0.21, 0.16, 0.55)
                row.label:SetTextColor(0.86, 0.86, 0.90, 1.0)
            end
        end
    end
    if dialog.versionDropdownMenu and dialog.versionDropdownMenu:IsShown() then
        dialog.versionDropdownMenu:Hide()
    end

    -- Update header banner
    local L = Prettier.L or {}
    local itemCount = CountEntryItems(entry)
    local itemsBadge = ""
    if itemCount > 0 then
        local fmt = L.ChangelogItemsCount or "%d new items"
        itemsBadge = "   |cff44dd88[" .. string.format(fmt, itemCount) .. "]|r"
    end
    dialog.verTitle:SetText("|cffffd100v" .. tostring(entry.version) .. "|r  |cffaaaaaa(" .. tostring(entry.date) .. ")|r" .. itemsBadge)
    dialog.verSummary:SetText(GetLocalizedField(entry, "summary"))

    -- Hide all pooled widgets before re-layout
    for _, h in ipairs(dialog.headerPool) do h:Hide() end
    for _, n in ipairs(dialog.notePool) do n:Hide() end
    for _, c in ipairs(dialog.itemPool) do c:Hide() end

    local scrollChild = dialog.scrollChild
    local contentW = 512
    local y = -6
    local hIdx, nIdx, cIdx = 0, 0, 0

    for _, sec in ipairs(entry.sections or {}) do
        -- Section Header
        hIdx = hIdx + 1
        local hdr = AcquireHeader(dialog, hIdx)
        hdr:ClearAllPoints()
        hdr:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 2, y)
        hdr:SetWidth(contentW - 4)
        hdr.icon:SetTexture(sec.icon or "Interface\\Icons\\INV_Misc_Book_09")
        hdr.text:SetText(GetLocalizedField(sec, "title"))
        y = y - 28

        -- Notes (Bullet list)
        local notes = GetLocalizedField(sec, "notes")
        if type(notes) == "table" then
            for _, noteStr in ipairs(notes) do
                nIdx = nIdx + 1
                local nf = AcquireNote(dialog, nIdx)
                nf:ClearAllPoints()
                nf:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 2, y)
                nf:SetWidth(contentW - 4)
                nf.text:SetWidth(contentW - 28)
                nf.text:SetHeight(0)
                nf.text:SetText(noteStr)
                local h = math.max(16, math.ceil((nf.text:GetStringHeight() or 14) + 6))
                nf:SetHeight(h)
                y = y - h - 3
            end
            y = y - 4
        end

        -- 2-Column Item Cards Grid
        if sec.items and #sec.items > 0 then
            local col = 0
            local colW = 252
            local gapX = 6
            local rowH = 38
            for _, item in ipairs(sec.items) do
                cIdx = cIdx + 1
                local card = AcquireItemCard(dialog, cIdx)
                card.__itemID = item.id
                card.__fallbackName = item.name
                card.__module = item.module or sec.module
                card.__instance = item.instance or sec.instance
                card.__itemLink = nil
                card.subText:SetText(item.source or "")
                RefreshItemCardVisual(card)

                card:ClearAllPoints()
                card:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 2 + col * (colW + gapX), y)

                col = col + 1
                if col >= 2 then
                    col = 0
                    y = y - rowH
                end
            end
            if col > 0 then
                y = y - rowH
            end
            y = y - 6
        end
    end

    scrollChild:SetHeight(math.max(300, -y + 12))
    dialog.scrollFrame:SetVerticalScroll(0)
    dialog.activeItemCardsCount = cIdx
end

--------------------------------------------------------------------------------
-- Create & Show Changelog Overlay
--------------------------------------------------------------------------------
local function CreateChangelogDialog()
    local L = Prettier.L or {}
    local frame = CreateFrame("Frame", "AtlasLootJournal_Prettier_ChangelogDialog", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    frame:SetSize(566, 486)
    frame:SetFrameStrata("DIALOG")
    frame:SetFrameLevel(165)
    frame:SetToplevel(true)
    frame:EnableMouse(true)
    frame:SetClampedToScreen(true)
    frame:Hide()

    _G.tinsert(_G.UISpecialFrames, "AtlasLootJournal_Prettier_ChangelogDialog")

    frame:SetBackdrop(Media.Backdrops.Popup)
    frame:SetBackdropColor(0.06, 0.06, 0.08, 0.98)
    frame:SetBackdropBorderColor(unpack(Colors.Border))

    -- Top Header Title
    local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -12)
    title:SetText("|TInterface\\Common\\Help-i:16:16:0:-1|t  " .. (L.ChangelogTitle or "Data Changelog & New Items"))
    title:SetTextColor(unpack(Colors.AccentGold))
    title:SetShadowOffset(1, -1)
    frame.title = title

    -- Close Button
    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
    close:SetSize(24, 24)
    close:SetScript("OnClick", function()
        frame:Hide()
    end)

    -- Version Selector Bar (Dropdown + Prev/Next buttons)
    local entries = Prettier.ChangelogEntries or {}
    frame.dropdownRows = {}

    local ddBtn = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    ddBtn:SetSize(280, 24)
    ddBtn:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -38)
    ddBtn:SetBackdrop(Media.Backdrops.Small)
    ddBtn:SetBackdropColor(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.96)
    ddBtn:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.85)

    local ddLabel = ddBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    ddLabel:SetPoint("LEFT", ddBtn, "LEFT", 10, 0)
    ddLabel:SetPoint("RIGHT", ddBtn, "RIGHT", -24, 0)
    ddLabel:SetJustifyH("LEFT")
    ddLabel:SetWordWrap(false)
    ddLabel:SetShadowOffset(1, -1)
    frame.versionDropdownLabel = ddLabel

    local ddArrow = ddBtn:CreateTexture(nil, "ARTWORK")
    ddArrow:SetSize(16, 16)
    ddArrow:SetPoint("RIGHT", ddBtn, "RIGHT", -5, 0)
    ddArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    ddBtn.arrow = ddArrow

    -- Dropdown Popup Menu + Click-outside Catcher
    local ddCatcher = CreateFrame("Button", nil, frame)
    ddCatcher:SetAllPoints(frame)
    ddCatcher:SetFrameLevel(frame:GetFrameLevel() + 18)
    ddCatcher:Hide()

    local ddMenu = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    ddMenu:SetWidth(280)
    ddMenu:SetPoint("TOPLEFT", ddBtn, "BOTTOMLEFT", 0, -2)
    ddMenu:SetFrameLevel(frame:GetFrameLevel() + 20)
    ddMenu:SetBackdrop(Media.Backdrops.Popup)
    ddMenu:SetBackdropColor(0.06, 0.06, 0.08, 0.99)
    ddMenu:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.95)
    ddMenu:EnableMouse(true)
    ddMenu:Hide()
    frame.versionDropdownMenu = ddMenu

    local maxVisibleRows = 8
    local rowH = 24
    local rowGap = 2
    local totalEntries = #entries
    local visibleRows = math.min(math.max(totalEntries, 1), maxVisibleRows)
    local menuH = visibleRows * (rowH + rowGap) + 10
    ddMenu:SetHeight(menuH)

    local ddScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_ChangelogVersionScroll", ddMenu, "UIPanelScrollFrameTemplate")
    ddScroll:SetPoint("TOPLEFT", ddMenu, "TOPLEFT", 5, -5)
    ddScroll:SetPoint("BOTTOMRIGHT", ddMenu, "BOTTOMRIGHT", totalEntries > maxVisibleRows and -24 or -5, 5)
    if ddScroll.ScrollBar and totalEntries <= maxVisibleRows then
        ddScroll.ScrollBar:Hide()
    end

    local ddScrollChild = CreateFrame("Frame", nil, ddScroll)
    local rowW = totalEntries > maxVisibleRows and 246 or 268
    ddScrollChild:SetWidth(rowW)
    ddScrollChild:SetHeight(math.max(rowH, totalEntries * (rowH + rowGap)))
    ddScroll:SetScrollChild(ddScrollChild)

    for idx, entry in ipairs(entries) do
        local row = CreateFrame("Button", nil, ddScrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetSize(rowW, rowH)
        row:SetPoint("TOPLEFT", ddScrollChild, "TOPLEFT", 0, -((idx - 1) * (rowH + rowGap)))
        row:SetBackdrop(Media.Backdrops.Small)
        row:SetBackdropColor(0.08, 0.08, 0.10, 0.95)
        row:SetBackdropBorderColor(0.24, 0.21, 0.16, 0.55)

        local lbl = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lbl:SetPoint("LEFT", row, "LEFT", 8, 0)
        lbl:SetPoint("RIGHT", row, "RIGHT", -56, 0)
        lbl:SetJustifyH("LEFT")
        lbl:SetWordWrap(false)
        lbl:SetText("v" .. tostring(entry.version) .. "  (" .. tostring(entry.date) .. ")")
        lbl:SetShadowOffset(1, -1)
        row.label = lbl

        local count = CountEntryItems(entry)
        if count > 0 then
            local badge = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
            badge:SetPoint("RIGHT", row, "RIGHT", -8, 0)
            badge:SetJustifyH("RIGHT")
            badge:SetText("|cff44dd88+" .. tostring(count) .. "|r")
            row.badge = badge
        end

        row:SetScript("OnEnter", function(self)
            if frame.activeIndex ~= idx then
                self:SetBackdropColor(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 1.0)
                self:SetBackdropBorderColor(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.95)
            end
        end)
        row:SetScript("OnLeave", function(self)
            if frame.activeIndex ~= idx then
                self:SetBackdropColor(0.08, 0.08, 0.10, 0.95)
                self:SetBackdropBorderColor(0.24, 0.21, 0.16, 0.55)
            end
        end)
        row:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            ddMenu:Hide()
            RenderChangelogVersion(frame, idx)
        end)

        frame.dropdownRows[idx] = row
    end

    ddMenu:SetScript("OnShow", function() ddCatcher:Show() end)
    ddMenu:SetScript("OnHide", function() ddCatcher:Hide() end)
    ddCatcher:SetScript("OnClick", function() ddMenu:Hide() end)

    ddBtn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 1.0)
        self:SetBackdropBorderColor(1.0, 0.88, 0.35, 1.0)
    end)
    ddBtn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.96)
        self:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.85)
    end)
    ddBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if ddMenu:IsShown() then
            ddMenu:Hide()
        else
            ddMenu:Show()
        end
    end)

    -- Quick Newer / Older Version Navigation Buttons next to Dropdown
    local function CreateNavBtn(symbol, anchorTo, xOff, onClickFn)
        local b = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        b:SetSize(26, 24)
        b:SetPoint("LEFT", anchorTo, "RIGHT", xOff, 0)
        b:SetBackdrop(Media.Backdrops.Small)
        b:SetBackdropColor(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.95)
        b:SetBackdropBorderColor(0.40, 0.35, 0.24, 0.85)
        local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        t:SetPoint("CENTER", 0, 0)
        t:SetText(symbol)
        t:SetTextColor(1.0, 0.88, 0.35, 1.0)
        b:SetScript("OnEnter", function(self)
            if self:IsEnabled() then
                self:SetBackdropColor(Colors.ElementHover[1], Colors.ElementHover[2], Colors.ElementHover[3], 1.0)
                self:SetBackdropBorderColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            end
        end)
        b:SetScript("OnLeave", function(self)
            self:SetBackdropColor(Colors.Element[1], Colors.Element[2], Colors.Element[3], 0.95)
            self:SetBackdropBorderColor(0.40, 0.35, 0.24, 0.85)
        end)
        b:SetScript("OnClick", onClickFn)
        return b
    end

    frame.versionNextBtn = CreateNavBtn("<", ddBtn, 6, function()
        local cur = frame.activeIndex or 1
        if cur > 1 then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            RenderChangelogVersion(frame, cur - 1)
        end
    end)
    frame.versionPrevBtn = CreateNavBtn(">", frame.versionNextBtn, 4, function()
        local cur = frame.activeIndex or 1
        if cur < #entries then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            RenderChangelogVersion(frame, cur + 1)
        end
    end)

    local countHint = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    countHint:SetPoint("RIGHT", frame, "TOPRIGHT", -16, -50)
    countHint:SetJustifyH("RIGHT")
    countHint:SetTextColor(0.68, 0.68, 0.72, 1)
    local verCountFmt = (L and L.ChangelogVersionsCount) or "%d Versions"
    countHint:SetText(string.format(verCountFmt, #entries))
    frame.countHint = countHint

    -- Version Summary Box
    local summaryBox = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    summaryBox:SetSize(538, 48)
    summaryBox:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -68)
    summaryBox:SetBackdrop(Media.Backdrops.Small)
    summaryBox:SetBackdropColor(0.09, 0.09, 0.12, 0.95)
    summaryBox:SetBackdropBorderColor(0.40, 0.35, 0.22, 0.85)

    local verTitle = summaryBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    verTitle:SetPoint("TOPLEFT", summaryBox, "TOPLEFT", 10, -7)
    verTitle:SetPoint("RIGHT", summaryBox, "RIGHT", -10, 0)
    verTitle:SetJustifyH("LEFT")
    verTitle:SetShadowOffset(1, -1)
    frame.verTitle = verTitle

    local verSummary = summaryBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    verSummary:SetPoint("TOPLEFT", verTitle, "BOTTOMLEFT", 0, -4)
    verSummary:SetPoint("RIGHT", summaryBox, "RIGHT", -10, 0)
    verSummary:SetJustifyH("LEFT")
    verSummary:SetWordWrap(true)
    verSummary:SetTextColor(0.84, 0.84, 0.88, 1)
    frame.verSummary = verSummary

    -- Scrollable Content Container
    local listBg = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    listBg:SetPoint("TOPLEFT", summaryBox, "BOTTOMLEFT", 0, -6)
    listBg:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -14, 38)
    listBg:SetBackdrop(Media.Backdrops.Small)
    listBg:SetBackdropColor(0.04, 0.04, 0.06, 0.96)
    listBg:SetBackdropBorderColor(0.32, 0.28, 0.20, 0.85)

    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_ChangelogScroll", listBg, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", listBg, "TOPLEFT", 6, -6)
    scrollFrame:SetPoint("BOTTOMRIGHT", listBg, "BOTTOMRIGHT", -24, 6)
    frame.scrollFrame = scrollFrame

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetWidth(512)
    scrollChild:SetHeight(300)
    scrollFrame:SetScrollChild(scrollChild)
    frame.scrollChild = scrollChild

    frame.headerPool = {}
    frame.notePool = {}
    frame.itemPool = {}
    frame.activeItemCardsCount = 0

    -- Bottom Footer Hint + Close Button
    local footerHint = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    footerHint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 16, 13)
    footerHint:SetText(L.ChangelogFooterHint or "Left-Click item: Open Source  •  Shift-Click: Chat  •  Ctrl-Click: DressUp")
    footerHint:SetTextColor(0.68, 0.68, 0.72, 1)

    local closeBtn = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(96, 22)
    closeBtn:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -14, 9)
    closeBtn:SetBackdrop(Media.Backdrops.Small)
    closeBtn:SetBackdropColor(0.48, 0.06, 0.06, 0.95)
    closeBtn:SetBackdropBorderColor(0.85, 0.20, 0.20, 0.90)

    local closeBtnText = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    closeBtnText:SetPoint("CENTER", 0, 0)
    closeBtnText:SetText(L.CopyDialogClose or "Close")
    closeBtnText:SetTextColor(1, 0.82, 0, 1)
    closeBtn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(0.68, 0.10, 0.10, 1.0)
        self:SetBackdropBorderColor(1.0, 0.35, 0.35, 1.0)
    end)
    closeBtn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(0.48, 0.06, 0.06, 0.95)
        self:SetBackdropBorderColor(0.85, 0.20, 0.20, 0.90)
    end)
    closeBtn:SetScript("OnClick", function()
        frame:Hide()
    end)

    -- Live item cache healing when uncached item data arrives from server
    local refreshPending = false
    frame:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    frame:SetScript("OnEvent", function(self, event)
        if event == "GET_ITEM_INFO_RECEIVED" and self:IsShown() and not refreshPending then
            refreshPending = true
            C_Timer.After(0.15, function()
                refreshPending = false
                if self:IsShown() then
                    for i = 1, (self.activeItemCardsCount or 0) do
                        local card = self.itemPool[i]
                        if card and card:IsShown() then
                            RefreshItemCardVisual(card)
                        end
                    end
                end
            end)
        end
    end)

    frame:SetScript("OnShow", function(self)
        local curL = Prettier.L or {}
        if self.title then
            self.title:SetText("|TInterface\\Common\\Help-i:16:16:0:-1|t  " .. (curL.ChangelogTitle or "Data Changelog & New Items"))
        end
        if self.countHint then
            local entries = Prettier.ChangelogEntries or {}
            self.countHint:SetText(string.format(curL.ChangelogVersionsCount or "%d Versions", #entries))
        end
        SetMainFrameDimmed(true)
        RenderChangelogVersion(self, self.activeIndex or 1)
    end)

    frame:SetScript("OnHide", function(self)
        if self.versionDropdownMenu then
            self.versionDropdownMenu:Hide()
        end
        SetMainFrameDimmed(false)
    end)

    return frame
end

function Prettier.ToggleChangelogDialog()
    if not changelogDialog then
        changelogDialog = CreateChangelogDialog()
    end

    local mainFrame = _G["AtlasLootJournal_GUI-Frame"] or _G["AtlasLoot_GUI-Frame"]
    if mainFrame and not mainFrameHooked then
        mainFrameHooked = true
        mainFrame:HookScript("OnHide", function()
            if changelogDialog and changelogDialog:IsShown() then
                changelogDialog:Hide()
            end
        end)
    end

    if changelogDialog:IsShown() then
        changelogDialog:Hide()
    else
        changelogDialog:ClearAllPoints()
        if mainFrame and mainFrame:IsShown() then
            changelogDialog:SetPoint("CENTER", mainFrame, "CENTER", 0, 0)
        else
            changelogDialog:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
        end
        changelogDialog:Show()
    end
end
