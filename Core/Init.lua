-- AtlasLoot Prettier Standalone - Core Initialization & Hook Engine
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_LOGIN")

function Prettier:ApplySkin()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    if self.ApplyThemeTokens and self.GetUITheme then
        self:ApplyThemeTokens(self:GetUITheme())
    end

    -- Only proceed if GUI exists or has been created
    if not AtlasLoot.GUI.frame then return end

    -- 1. Main Frame
    self:SkinMainFrame()

    -- 2. DropDowns
    self:SkinDropDowns()

    -- 3. Lists (Boss, Difficulty, Extra)
    self:SkinLists()

    -- 4. Content Controls & Navigation
    self:SkinControls()

    -- 5. Item Buttons & Grid
    self:SkinItemButtons()

    -- 6. Instance & Raid Quests Box
    if self.SkinQuestFrame then
        local ok, err = pcall(self.SkinQuestFrame, self)
        if not ok and _G.DEFAULT_CHAT_FRAME then
            _G.DEFAULT_CHAT_FRAME:AddMessage("|cffff5555[AtlasLoot Prettier QuestFrame Error]|r " .. tostring(err))
        end
    end

    -- 6b-6e3. Custom Modules: Lazy-created on first Show(); only refresh theme here if already created
    local lazyModules = {
        { mod = self.LevelZones,   check = "leftMainPanel" },
        { mod = self.Resources,    check = "leftMainPanel" },
        { mod = self.Trainers,     check = "leftMainPanel" },
        { mod = self.Vendors,      check = "leftMainPanel" },
        { mod = self.QuestBrowser, check = "leftMainPanel" },
        { mod = self.HomePage,      check = "frame" },
        { mod = self.CraftingSpecs, check = "panel" },
    }
    for _, entry in ipairs(lazyModules) do
        local m = entry.mod
        if m and m[entry.check] and m.RefreshTheme then
            pcall(m.RefreshTheme, m)
        end
    end

    if self.CraftingSpecs and self.CraftingSpecs.Init then
        pcall(self.CraftingSpecs.Init, self.CraftingSpecs)
    end

    -- 6f. Live Dungeon Run Tracker HUD
    if self.EnableDungeonTracker and self.DungeonTracker and self.DungeonTracker.Init then
        pcall(self.DungeonTracker.Init, self.DungeonTracker)
        if self.DungeonTracker.frame and self.DungeonTracker.frame:IsShown() and self.DungeonTracker.RefreshUI then
            pcall(self.DungeonTracker.RefreshUI, self.DungeonTracker)
        end
    end

    -- 7. BiS Integration
    self:SkinBiSFooter()
    self.__skinAppliedOnce = true
end

local hooksInitialized = false

local function HookMainFrameOnShow(frame)
    if not frame or frame.__prettierOnShowHooked then return end
    frame.__prettierOnShowHooked = true
    frame:HookScript("OnShow", function()
        if not Prettier.__skinAppliedOnce then
            Prettier:ApplySkin()
        end
        local isInInst = IsInInstance and select(1, IsInInstance())
        if Prettier.AutoSelectCurrentInstance then
            Prettier:AutoSelectCurrentInstance()
        end
        local now = GetTime and GetTime() or 0
        local suppressHome = Prettier.__suppressHomePageOnNextShow
            or (Prettier.__suppressHomePageUntil and now <= Prettier.__suppressHomePageUntil)
        Prettier.__suppressHomePageOnNextShow = nil
        Prettier.__suppressHomePageUntil = nil
        if suppressHome then
            if Prettier.HomePage and Prettier.HomePage:IsShown() then
                Prettier.HomePage:Hide()
            end
        elseif not isInInst and Prettier.HomePage and Prettier.HomePage.IsOpenOnShowEnabled and Prettier.HomePage:IsOpenOnShowEnabled() then
            Prettier.HomePage:Show()
        end
    end)
end

local function InitHooks()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot then return end

    -- Neutralize background renderer early so it never paints pitch-black boxes
    if AtlasLoot.GUI and not AtlasLoot.GUI.__prettierBgNeutralized then
        AtlasLoot.GUI.__prettierBgNeutralized = true
        AtlasLoot.GUI.RefreshContentBackGround = function() end
    end

    if not hooksInitialized and AtlasLoot.GUI and AtlasLoot.GUI.Create then
        hooksInitialized = true
        hooksecurefunc(AtlasLoot.GUI, "Create", function()
            Prettier:ApplySkin()
            HookMainFrameOnShow(AtlasLoot.GUI.frame)
            if Prettier.AutoSelectCurrentInstance then
                Prettier:AutoSelectCurrentInstance()
            end
        end)
    end

    -- If frame is already created
    if AtlasLoot.GUI and AtlasLoot.GUI.frame then
        Prettier:ApplySkin()
        HookMainFrameOnShow(AtlasLoot.GUI.frame)
        if Prettier.AutoSelectCurrentInstance then
            Prettier:AutoSelectCurrentInstance()
        end
    end
end

-- Install hooks immediately at load time so GUI:Create() on ADDON_LOADED is caught
InitHooks()

f:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 == addonName then
            if Prettier.Wishlist then
                Prettier.Wishlist:InitDB()
            end
            InitHooks()
        end
    elseif event == "PLAYER_LOGIN" then
        if Prettier.Wishlist then
            Prettier.Wishlist:InitDB()
        end
        InitHooks()
        if Prettier.EnsureAddonCompartmentRegistered then
            Prettier:EnsureAddonCompartmentRegistered()
        end
        self:UnregisterEvent("ADDON_LOADED")
        self:UnregisterEvent("PLAYER_LOGIN")
    end
end)

-- =========================================================================
-- Blizzard Addon Compartment & Minimap Integration
-- =========================================================================
function _G.AtlasLootPrettierStandalone_OnCompartmentClick(addonNameOrFrame, buttonName)
    local AtlasLoot = _G.AtlasLootJournal
    if buttonName == "RightButton" then
        if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and not AtlasLoot.GUI.frame:IsShown() then
            if AtlasLoot.SlashCommands then
                AtlasLoot.SlashCommands:Run("")
            end
        end
        if Prettier.Wishlist and Prettier.Wishlist.ToggleSidePanel then
            Prettier.Wishlist:ToggleSidePanel()
        elseif AtlasLoot and AtlasLoot.Addons and AtlasLoot.Addons:GetAddon("Favourites") then
            AtlasLoot.Addons:GetAddon("Favourites").GUI:Toggle()
        end
    elseif IsShiftKeyDown() then
        if Prettier.ToggleOptionsDialog then
            Prettier.ToggleOptionsDialog()
        elseif AtlasLoot and AtlasLoot.SlashCommands then
            AtlasLoot.SlashCommands:Run("options")
        end
    else
        if AtlasLoot and AtlasLoot.SlashCommands then
            AtlasLoot.SlashCommands:Run("")
        elseif AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.Toggle then
            AtlasLoot.GUI:Toggle()
        end
    end
end

function _G.AtlasLootPrettierStandalone_OnCompartmentEnter(addonNameOrFrame, menuButtonFrame)
    local owner = menuButtonFrame or (type(addonNameOrFrame) == "table" and addonNameOrFrame) or UIParent
    GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
    GameTooltip:ClearLines()
    GameTooltip:AddDoubleLine("|cffffd100AtlasLoot|r |cff00ccffPrettier Journal|r", "|cff888888v" .. (Prettier.Version or "1.0.05") .. "|r")
    local L = Prettier.L or {}
    GameTooltip:AddLine(L.CompartmentLeftClick or "|cffffd100Left-Click:|r Toggle Main Window", 0.9, 0.9, 0.9)
    GameTooltip:AddLine(L.CompartmentRightClick or "|cffffd100Right-Click:|r Toggle Wishlist", 0.9, 0.9, 0.9)
    GameTooltip:AddLine(L.CompartmentShiftClick or "|cffffd100Shift + Left-Click:|r Open Options", 0.9, 0.9, 0.9)
    GameTooltip:Show()
end

function _G.AtlasLootPrettierStandalone_OnCompartmentLeave()
    GameTooltip:Hide()
end

function Prettier:EnsureAddonCompartmentRegistered()
    local acf = _G.AddonCompartmentFrame
    if not acf or type(acf.RegisterAddon) ~= "function" then return end

    if type(acf.registeredAddons) == "table" then
        for _, entry in ipairs(acf.registeredAddons) do
            if type(entry) == "table" and (
                entry.text == addonName
                or (type(entry.text) == "string" and string.find(entry.text, "Prettier Journal", 1, true))
                or entry.func == _G.AtlasLootPrettierStandalone_OnCompartmentClick
            ) then
                return
            end
        end
    end

    acf:RegisterAddon({
        text = "|cffffd100AtlasLoot|r |cff00ccffPrettier Journal|r |cff888888[by bitekenny]|r",
        icon = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MinimapIcon.tga",
        notCheckable = true,
        registerForAnyClick = true,
        func = function(btn, menuInputData, menu)
            local mouseBtn = (menuInputData and menuInputData.buttonName) or "LeftButton"
            _G.AtlasLootPrettierStandalone_OnCompartmentClick(addonName, mouseBtn)
        end,
        funcOnEnter = function(btn)
            _G.AtlasLootPrettierStandalone_OnCompartmentEnter(addonName, btn)
        end,
        funcOnLeave = function(btn)
            _G.AtlasLootPrettierStandalone_OnCompartmentLeave(addonName, btn)
        end,
    })
end

-- Slash Command for manual refresh or diagnostics
SLASH_ATLASLOOTPRETTIERJOURNAL1 = "/aljprettier"
SLASH_ATLASLOOTPRETTIERJOURNAL2 = "/atlasjournalprettier"
SlashCmdList["ATLASLOOTPRETTIERJOURNAL"] = function(msg)
    Prettier:ApplySkin()
    print(Prettier.L and Prettier.L.SkinRefreshed or "|cff00ccff[AtlasLoot Prettier Journal]|r Skin refreshed.")
end
