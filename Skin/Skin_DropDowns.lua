-- AtlasLoot Prettier Journal (OctoWoW) - DropDowns Skin
-- Complete CraftBook Dark-UI Overhaul:
-- 1. Thematic Icons for all Modules, Dungeons, Raids, Professions, Factions, Collections & PvP (+ closed button icon)
-- 2. Clean 2-Column Row Layout (Left: Icon + Name + Forever Gem | Right: Current Zone Dot + Wishlist Stars + Level Range)
-- 3. CraftBook Category Headers with Gold Divider Line & Active Gold Left-Bar (replaces legacy radio circle)
-- 4. Immersive Instance Info-Card Tooltip (Boss list, Map availability, Wishlist items, Level range)
-- 5. Side-by-Side 2-Column Popup Layout for multi-category dropdowns (OctoWoW Dungeons | Classic Dungeons)
-- 6. Integrated Live Quick-Filter Search Bar at the top of open dropdowns (filters by Instance, Level, or Boss name)

local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

-- Uniform background color for popups: Dark Charcoal matching CraftBook
local POPUP_BG_COLOR = { 0.05, 0.05, 0.07, 0.97 }
local UNIFIED_DROPDOWN_WIDTH = 216
local ROW_HEIGHT = 19
local HEADER_HEIGHT = 24

-- =========================================================================
-- 1. Thematic Icon Database for Modules, Dungeons, Raids & Categories
-- =========================================================================
local DROPDOWN_ENTRY_ICONS = {
    -- Top-Level Modules
    ["AtlasLootJournal_DungeonsAndRaids"] = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ["AtlasLootJournal_Crafting"]         = "Interface\\Icons\\Trade_BlackSmithing",
    ["AtlasLootJournal_Factions"]         = "Interface\\Icons\\INV_BannerPVP_02",
    ["AtlasLootJournal_Collections"]      = "Interface\\Icons\\INV_Box_01",
    ["AtlasLootJournal_CommerceAuthority"] = "Interface\\Icons\\INV_Potion_41",
    ["AtlasLootJournal_PvP"]              = "Interface\\Icons\\INV_Sword_39",
    ["AtlasLootJournal_LevelZones"]       = "Interface\\Icons\\INV_Misc_Map02",
    ["AtlasLootJournal_Resources"]        = "Interface\\Icons\\Trade_Mining",
    ["AtlasLootJournal_Trainers"]         = "Interface\\Icons\\INV_Misc_Book_09",
    ["AtlasLootJournal_Vendors"]          = "Interface\\Icons\\INV_Misc_Coin_01",
    ["AtlasLootJournal_GearSearch"]       = "Interface\\Icons\\INV_Chest_Plate06",
    ["AtlasLootJournal_Quests"]           = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga",

    -- QuestBrowser Sub-Categories
    ["forever"]                           = "Interface\\Icons\\INV_Misc_Gem_Sapphire_02",
    ["in_log"]                            = "Interface\\Icons\\INV_Misc_Book_08",

    -- GearSearch Sub-Categories (Slots)
    ["ALL"]                               = "Interface\\Icons\\INV_Chest_Plate06",
    ["HEAD"]                              = "Interface\\Icons\\INV_Helmet_08",
    ["NECK"]                              = "Interface\\Icons\\INV_Jewelry_Necklace_07",
    ["SHOULDER"]                          = "Interface\\Icons\\INV_Shoulder_23",
    ["BACK"]                              = "Interface\\Icons\\INV_Misc_Cape_18",
    ["CHEST"]                             = "Interface\\Icons\\INV_Chest_Chain_03",
    ["WRIST"]                             = "Interface\\Icons\\INV_Bracer_07",
    ["HANDS"]                             = "Interface\\Icons\\INV_Gauntlets_05",
    ["WAIST"]                             = "Interface\\Icons\\INV_Belt_04",
    ["LEGS"]                              = "Interface\\Icons\\INV_Pants_03",
    ["FEET"]                              = "Interface\\Icons\\INV_Boots_05",
    ["FINGER"]                            = "Interface\\Icons\\INV_Jewelry_Ring_03",
    ["TRINKET"]                           = "Interface\\Icons\\INV_Jewelry_Talisman_07",
    ["MAINHAND"]                          = "Interface\\Icons\\INV_Sword_39",
    ["OFFHAND"]                           = "Interface\\Icons\\INV_Shield_06",
    ["RANGED"]                            = "Interface\\Icons\\INV_Weapon_Bow_07",
    ["SHIRT"]                             = "Interface\\Icons\\INV_Shirt_05",
    ["TABARD"]                            = "Interface\\Icons\\INV_Shirt_GuildTabard_01",

    -- LevelZones Sub-Categories
    ["zones"]                             = "Interface\\Icons\\INV_Misc_Map02",
    ["dungeons"]                          = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ["pvp"]                               = "Interface\\Icons\\INV_Sword_39",

    -- Resources Sub-Categories
    ["mining"]                            = "Interface\\Icons\\Trade_Mining",
    ["herbalism"]                         = "Interface\\Icons\\Trade_Herbalism",
    ["skinning"]                          = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
    ["fishing"]                           = "Interface\\Icons\\Trade_Fishing",
    ["materials"]                         = "Interface\\Icons\\INV_Fabric_PurpleFire_01",

    -- Trainers & Vendors Sub-Categories
    ["gathering"]                         = "Interface\\Icons\\Trade_Mining",
    ["crafting"]                          = "Interface\\Icons\\Trade_BlackSmithing",
    ["classes"]                           = "Interface\\Icons\\INV_Misc_Book_09",
    ["services"]                          = "Interface\\Icons\\Ability_Mount_RidingHorse",
    ["all"]                               = "Interface\\Icons\\INV_Misc_Coin_01",
    ["cooking_fishing"]                   = "Interface\\Icons\\INV_Misc_Food_15",
    ["reagents"]                          = "Interface\\Icons\\INV_Misc_Dust_02",
    ["ammo_emblems"]                      = "Interface\\Icons\\INV_Ammo_Arrow_02",

    -- Donjons OctoWoW
    ["FrostmaneHollow"]             = "Interface\\Icons\\INV_Misc_Head_Troll_01",
    ["WindhornCanyon"]              = "Interface\\Icons\\INV_Misc_Horn_01",
    ["DragonmawRetreat"]            = "Interface\\Icons\\INV_Misc_Head_Orc_01",
    ["CrescentGrove"]               = "Interface\\Icons\\INV_Staff_30",
    ["StormwroughtRuins"]           = "Interface\\Icons\\INV_Misc_Shell_01",
    ["GilneasCity"]                 = "Interface\\Icons\\INV_Crown_01",
    ["HateforgeQuarry"]             = "Interface\\Icons\\INV_Pick_02",
    ["KarazhanCrypt"]               = "Interface\\Icons\\INV_Misc_Bone_ElfSkull_01",
    ["TheBlackMorass"]              = "Interface\\Icons\\INV_Misc_PocketWatch_01",
    ["StormwindVault"]              = "Interface\\Icons\\INV_Misc_Key_13",

    -- Classic Dungeons
    ["Ragefire"]                  = "Interface\\Icons\\Spell_Fire_LavaSpawn",
    ["WailingCaverns"]            = "Interface\\Icons\\Spell_Nature_GuardianWard",
    ["TheDeadmines"]              = "Interface\\Icons\\INV_Sword_24",
    ["ShadowfangKeep"]            = "Interface\\Icons\\Spell_Shadow_ChillTouch",
    ["BlackfathomDeeps"]          = "Interface\\Icons\\INV_Misc_Head_Murloc_01",
    ["TheStockade"]               = "Interface\\Icons\\INV_Misc_Bandana_03",
    ["Gnomeregan"]                = "Interface\\Icons\\INV_Gizmo_02",
    ["RazorfenKraul"]             = "Interface\\Icons\\INV_Misc_Head_Quillboar_01",
    ["ScarletMonasteryGraveyard"] = "Interface\\Icons\\Spell_Shadow_RaiseDead",
    ["ScarletMonasteryLibrary"]   = "Interface\\Icons\\INV_Misc_Book_09",
    ["ScarletMonasteryArmory"]    = "Interface\\Icons\\INV_Shoulder_23",
    ["ScarletMonasteryCathedral"] = "Interface\\Icons\\Spell_Holy_Resurrection",
    ["RazorfenDowns"]             = "Interface\\Icons\\Spell_Shadow_AnimateDead",
    ["Uldaman"]                   = "Interface\\Icons\\INV_Misc_StoneTablet_05",
    ["Zul'Farrak"]                = "Interface\\Icons\\INV_Sword_41",
    ["Maraudon"]                  = "Interface\\Icons\\Spell_Nature_EarthBind",
    ["TheTempleOfAtal'Hakkar"]    = "Interface\\Icons\\INV_Misc_Head_Dragon_Green",
    ["BlackrockDepths"]           = "Interface\\Icons\\INV_Hammer_05",
    ["LowerBlackrockSpire"]       = "Interface\\Icons\\INV_Misc_Head_Orc_01",
    ["UpperBlackrockSpire"]       = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
    ["DireMaulEast"]              = "Interface\\Icons\\Spell_Nature_ForceOfNature",
    ["DireMaulWest"]              = "Interface\\Icons\\Spell_Arcane_StarFire",
    ["DireMaulNorth"]             = "Interface\\Icons\\INV_Crown_02",
    ["Scholomance"]               = "Interface\\Icons\\Spell_Shadow_ShadeTrueSight",
    ["Stratholme"]                = "Interface\\Icons\\Spell_Shadow_DeathPact",

    -- Raids OctoWoW, monstres rares et raids classiques
    ["LowerKarazhanHalls"]          = "Interface\\Icons\\INV_Misc_Book_05",
    ["EmeraldSanctum"]              = "Interface\\Icons\\INV_Misc_Gem_Emerald_02",
    ["TowerOfKarazhan"]             = "Interface\\Icons\\INV_Misc_Orb_05",
    ["OctoRaresLow"]                = "Interface\\Icons\\INV_Misc_Head_Tiger_01",
    ["OctoRaresHigh"]               = "Interface\\Icons\\INV_Misc_Bone_Skull_02",
    ["WorldBosses"]         = "Interface\\Icons\\INV_Misc_Head_Dragon_Blue",
    ["MoltenCore"]          = "Interface\\Icons\\Spell_Fire_Incinerate",
    ["Onyxia"]              = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ["Zul'Gurub"]           = "Interface\\Icons\\INV_ZulGurubTrinket",
    ["BlackwingLair"]       = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
    ["TheRuinsofAhnQiraj"]  = "Interface\\Icons\\INV_QirajIdol_Strife",
    ["TheTempleofAhnQiraj"] = "Interface\\Icons\\INV_Misc_AhnQirajTrinket_05",
    ["Naxxramas"]           = "Interface\\Icons\\Spell_Shadow_AbominationExplosion",

    -- Crafting Professions
    ["Alchemy"]        = "Interface\\Icons\\Trade_Alchemy",
    ["Blacksmithing"]  = "Interface\\Icons\\Trade_BlackSmithing",
    ["Enchanting"]     = "Interface\\Icons\\Trade_Engraving",
    ["Engineering"]    = "Interface\\Icons\\Trade_Engineering",
    ["Tailoring"]      = "Interface\\Icons\\Trade_Tailoring",
    ["Leatherworking"] = "Interface\\Icons\\INV_Misc_ArmorKit_17",
    ["Mining"]         = "Interface\\Icons\\Trade_Mining",
    ["Herbalism"]      = "Interface\\Icons\\Trade_Herbalism",
    ["Cooking"]        = "Interface\\Icons\\INV_Misc_Food_15",
    ["FirstAid"]       = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
    ["Fishing"]        = "Interface\\Icons\\Trade_Fishing",
    ["RoguePoisons"]   = "Interface\\Icons\\Ability_Poisons",
    ["Jewelcrafting"]  = "Interface\\Icons\\INV_Misc_Gem_01",
    ["Cooldowns"]      = "Interface\\Icons\\INV_Misc_PocketWatch_01",

    -- Factions
    ["ArgentDawn"]               = "Interface\\Icons\\INV_Jewelry_Talisman_07",
    ["Timbermaw"]                = "Interface\\Icons\\INV_Misc_Horn_01",
    ["ThoriumBrotherhood"]       = "Interface\\Icons\\INV_Ingot_Mithril",
    ["CenarionCircle"]           = "Interface\\Icons\\Ability_Racial_Ultravision",
    ["ZandalarTribe"]            = "Interface\\Icons\\INV_Misc_Coin_08",
    ["BroodOfNozdormu"]          = "Interface\\Icons\\INV_Jewelry_Ring_40",
    ["HydraxianWaterlords"]      = "Interface\\Icons\\Spell_Frost_SummonWaterElemental",
    ["BloodsailBuccaneers"]      = "Interface\\Icons\\INV_Helmet_66",
    ["WintersaberTrainers"]      = "Interface\\Icons\\Ability_Mount_PinkTiger",
    ["GelkisClanCentaur"]        = "Interface\\Icons\\INV_Misc_Foot_Centaur",
    ["MagramClanCentaur"]        = "Interface\\Icons\\INV_Misc_Foot_Centaur",
    ["SilvermoonRemnant"]           = "Interface\\Icons\\INV_Misc_Gem_Sapphire_02",
    ["RevantuskTrolls"]             = "Interface\\Icons\\INV_Misc_Head_Troll_01",
    ["Dalaran"]                     = "Interface\\Icons\\Spell_Arcane_PortalDalaran",
    ["WildhammerClan"]              = "Interface\\Icons\\Ability_Mount_Gryphon_01",
    ["DurotarLaborUnion"]           = "Interface\\Icons\\INV_Gizmo_02",
    ["EarthenRing"]                 = "Interface\\Icons\\Spell_Nature_EarthBindTotem",
    ["WardensOfTime"]               = "Interface\\Icons\\INV_Misc_PocketWatch_01",
    ["DraeneiExiles"]               = "Interface\\Icons\\INV_Misc_Gem_Diamond_02",
    ["BloodRing"]                   = "Interface\\Icons\\INV_Sword_48",
    ["SanvTribe"]                   = "Interface\\Icons\\INV_Misc_Gem_Amethyst_02",
    ["MorogaiTribe"]                = "Interface\\Icons\\INV_Misc_Gem_Amethyst_01",
    ["Syndicate"]                   = "Interface\\Icons\\INV_Misc_Bandana_03",
    ["Stormwind"]                   = "Interface\\Icons\\INV_BannerPVP_02",
    ["Ironforge"]                   = "Interface\\Icons\\INV_Hammer_09",
    ["Darnassus"]                   = "Interface\\Icons\\INV_Staff_30",
    ["Gnomeregan"]                  = "Interface\\Icons\\INV_Gizmo_02",
    ["Theramore"]                   = "Interface\\Icons\\INV_Shield_06",
    ["Orgrimmar"]                   = "Interface\\Icons\\INV_BannerPVP_01",
    ["Undercity"]                   = "Interface\\Icons\\INV_Misc_Bone_Skull_02",
    ["ThunderBluff"]                = "Interface\\Icons\\INV_Misc_Horn_01",
    ["DarkspearTrolls"]             = "Interface\\Icons\\INV_Misc_Head_Troll_01",
    ["Shendralar"]               = "Interface\\Icons\\INV_Misc_Book_11",
    ["DarkmoonFaire"]            = "Interface\\Icons\\INV_Misc_Ticket_Darkmoon_01",
    ["Ravenholdt"]               = "Interface\\Icons\\Ability_Rogue_Disguise",
    ["SteamwheedleCartel"]       = "Interface\\Icons\\INV_Misc_Coin_02",

    -- Guide des consommables
    ["Flasks"]                      = "Interface\\Icons\\INV_Potion_41",
    ["ElixirsOffence"]              = "Interface\\Icons\\INV_Potion_32",
    ["ElixirsDefence"]              = "Interface\\Icons\\INV_Potion_66",
    ["Potions"]                     = "Interface\\Icons\\INV_Potion_54",
    ["Food"]                        = "Interface\\Icons\\INV_Misc_Food_15",
    ["WeaponOils"]                  = "Interface\\Icons\\INV_Stone_SharpeningStone_05",
    ["Gems"]                        = "Interface\\Icons\\INV_Misc_Gem_Emerald_02",
    ["Buckles"]                     = "Interface\\Icons\\INV_Belt_10",
    ["Survival"]                    = "Interface\\Icons\\Spell_Fire_Fire",

    -- Collections
    ["OctoToys"]            = "Interface\\Icons\\INV_Misc_Toy_07",
    ["TierSets"]            = "Interface\\Icons\\INV_Chest_Chain_03",
    ["DungeonSets"]         = "Interface\\Icons\\INV_Helmet_08",
    ["OctoSets"]            = "Interface\\Icons\\INV_Misc_Rune_01",
    ["ZGSets"]              = "Interface\\Icons\\INV_Jewelry_Necklace_19",
    ["AQSets"]              = "Interface\\Icons\\INV_Shoulder_35",
    ["MiscSets"]            = "Interface\\Icons\\INV_Chest_Cloth_21",
    ["WorldEpics"]          = "Interface\\Icons\\INV_Sword_27",
    ["Mounts"]              = "Interface\\Icons\\Ability_Mount_RidingHorse",
    ["Companions"]          = "Interface\\Icons\\INV_Box_PetCarrier_01",
    ["Tabards"]             = "Interface\\Icons\\INV_Shirt_GuildTabard_01",
    ["Legendarys"]          = "Interface\\Icons\\INV_Hammer_Unique_Sulfuras",
    ["Darkmoon"]            = "Interface\\Icons\\INV_Misc_Ticket_Darkmoon_01",
    ["GurubashiArena"]      = "Interface\\Icons\\INV_Box_02",
    ["FishingExtravaganza"] = "Interface\\Icons\\INV_Fishingpole_02",
    ["LunarFestival"]       = "Interface\\Icons\\INV_Misc_ElvenCoins",
    ["Valentineday"]        = "Interface\\Icons\\INV_ValentinesBoxOfChocolates02",
    ["Noblegarden"]         = "Interface\\Icons\\INV_Egg_03",
    ["ChildrensWeek"]       = "Interface\\Icons\\INV_Misc_Toy_07",
    ["MidsummerFestival"]   = "Interface\\Icons\\INV_SummerFest_FireFlower",
    ["HarvestFestival"]     = "Interface\\Icons\\INV_Misc_Food_33",
    ["Halloween"]           = "Interface\\Icons\\INV_Misc_Food_59",
    ["WinterVeil"]          = "Interface\\Icons\\INV_Holiday_Christmas_Present_01",
    ["ElementalInvasions"]  = "Interface\\Icons\\Spell_Fire_Elemental_Totem",
    ["SilithusAbyssal"]     = "Interface\\Icons\\INV_Jewelry_Ring_AhnQiraj_03",
    ["AQOpening"]           = "Interface\\Icons\\INV_Misc_QirajiCrystal_05",
    ["ScourgeInvasion"]     = "Interface\\Icons\\INV_Jewelry_Talisman_13",

    -- PvP
    ["OctoSeasonSets"]    = "Interface\\Icons\\INV_Helmet_06",
    ["OctoSeasonWeapons"] = "Interface\\Icons\\INV_Sword_11",
    ["OctoBloodRing"]     = "Interface\\Icons\\INV_Sword_48",
    ["AlteracValley"]    = "Interface\\Icons\\INV_Jewelry_Necklace_21",
    ["WarsongGulch"]     = "Interface\\Icons\\INV_Misc_Rune_07",
    ["ArathiBasin"]      = "Interface\\Icons\\INV_Jewelry_Amulet_07",
    ["ClassSets"]        = "Interface\\Icons\\INV_Helmet_06",
    ["Armor"]         = "Interface\\Icons\\INV_Chest_Plate02",
    ["Weapons"]       = "Interface\\Icons\\INV_Sword_11",
    ["PvPMounts"]     = "Interface\\Icons\\Ability_Mount_BlackPanther",
    ["Insignia"]      = "Interface\\Icons\\INV_Jewelry_TrinketPVP_01",
}

-- Identifiants de carte des instances propres à OctoWoW. La base de données du serveur ne les donne pas :
-- l'instance en cours est donc reconnue par son nom (voir GetCurrentPlayerInstanceKey).
local OCTO_MAP_ID_TO_KEY = {}

local RAID_KEYWORDS = {
    "raid",       -- enUS, enGB, frFR, ptBR
    "schlachtzug",-- deDE (Schlachtzug)
    "schlachtzüg",-- deDE (Schlachtzüge)
    "banda",      -- esES, esMX (Bandas)
    "рейд",       -- ruRU (Рейды)
    "incursion",  -- itIT (Incursioni)
    "공격대",      -- koKR
    "团队",       -- zhCN
    "團隊",       -- zhTW
}

local function IsRaidCategoryName(catName)
    if not catName or catName == "" then return false end
    local lower = string.lower(catName)
    for i = 1, #RAID_KEYWORDS do
        if string.find(lower, RAID_KEYWORDS[i], 1, true) or string.find(catName, RAID_KEYWORDS[i], 1, true) then
            return true
        end
    end
    return false
end

local function GetEntryIcon(entryId, isRaid)
    if entryId and DROPDOWN_ENTRY_ICONS[entryId] then
        return DROPDOWN_ENTRY_ICONS[entryId]
    end
    if isRaid then
        return "Interface\\Icons\\INV_Misc_Head_Dragon_01"
    end
    return "Interface\\Icons\\INV_Misc_Map_01"
end

-- =========================================================================
-- 2. String Parsing & Wishlist / Active Instance Helpers
-- =========================================================================
local function NormalizeZoneName(str)
    if not str or type(str) ~= "string" then return "" end
    str = string.gsub(str, "|T.-|t", "")
    str = string.gsub(str, "|c%x%x%x%x%x%x%x%x", "")
    str = string.gsub(str, "|r", "")
    str = string.lower(str)
    str = string.gsub(str, "^the%s+", "")
    str = string.gsub(str, "^der%s+", "")
    str = string.gsub(str, "^die%s+", "")
    str = string.gsub(str, "^das%s+", "")
    str = string.gsub(str, "[%p%s]+", "")
    return str
end

-- Splits an AtlasLoot entry name into: cleanName, levelBadge, hasForeverIcon
local parsedNameCache = {}
local function ParseDropDownEntryName(rawName, entryId)
    if not rawName or type(rawName) ~= "string" then
        return tostring(entryId or ""), nil, false
    end
    local cacheKey = rawName .. "::" .. tostring(entryId or "")
    local cached = parsedNameCache[cacheKey]
    if cached then
        return cached[1], cached[2], cached[3]
    end

    local hasForever = false
    local work = rawName

    -- Remove embedded Forevergreen, ForeverLogo, or ltn4 texture tags
    work = string.gsub(work, "%s*|T[^|]*Forevergreen[^|]*|t%s*", " ")
    work = string.gsub(work, "%s*|T[^|]*ForeverLogo[^|]*|t%s*", " ")
    work = string.gsub(work, "%s*|T[^|]*ltn4[^|]*|t%s*", " ")

    -- Extract colored or plain level range at the end, e.g. "|cffff0000(13 - 18)|r" or "(13 - 18)" or "(60+)"
    local levelBadge = string.match(work, "(|c%x%x%x%x%x%x%x%x%(%d+[^%)]*%)%|r)%s*$")
    if levelBadge then
        work = string.gsub(work, "%s*|c%x%x%x%x%x%x%x%x%(%d+[^%)]*%)%|r%s*$", "")
    else
        levelBadge = string.match(work, "(%(%d+[^%)]*%))%s*$")
        if levelBadge then
            work = string.gsub(work, "%s*%(%d+[^%)]*%)%s*$", "")
            levelBadge = "|cffffd100" .. levelBadge .. "|r"
        end
    end

    -- Trim whitespace
    work = string.gsub(work, "^%s+", "")
    work = string.gsub(work, "%s+$", "")
    if work == "" then work = rawName end

    parsedNameCache[cacheKey] = { work, levelBadge, hasForever }
    return work, levelBadge, hasForever
end

-- Returns count and list of Wishlist items belonging to a specific instance/subCategory ID
local function GetWishlistItemsForInstance(entryId)
    if not entryId or not Prettier.Wishlist or not Prettier.Wishlist.GetItems then
        return 0, nil
    end
    local items = Prettier.Wishlist:GetItems()
    if not items or #items == 0 then return 0, nil end

    local matches = nil
    local count = 0
    for i = 1, #items do
        local it = items[i]
        if it and (it.subCat == entryId or it.instance == entryId) then
            count = count + 1
            if not matches then matches = {} end
            matches[#matches + 1] = it
        end
    end
    return count, matches
end

-- Returns the instance key the player is currently standing inside (if any)
local function GetCurrentPlayerInstanceKey()
    local inInstance, instanceType = IsInInstance()
    if not inInstance or (instanceType ~= "party" and instanceType ~= "raid") then
        return nil
    end
    local instName, _, _, _, _, _, _, instMapID = GetInstanceInfo()
    if instMapID and OCTO_MAP_ID_TO_KEY[instMapID] then
        return OCTO_MAP_ID_TO_KEY[instMapID]
    end
    local AtlasLoot = _G.AtlasLootJournal
    if AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.AutoSelect and AtlasLoot.Data.AutoSelect.GetCurrrentPlayerData then
        local _, foundInst = AtlasLoot.Data.AutoSelect:GetCurrrentPlayerData()
        if foundInst then return foundInst end
    end
    if instName and AtlasLoot and AtlasLoot.ItemDB then
        local normInst = NormalizeZoneName(instName)
        local modData = AtlasLoot.ItemDB:Get("AtlasLootJournal_DungeonsAndRaids")
        local modList = AtlasLoot.ItemDB:GetModuleList("AtlasLootJournal_DungeonsAndRaids")
        if modData and modList and normInst ~= "" then
            for i = 1, #modList do
                local key = modList[i]
                local ini = modData[key]
                if type(ini) == "table" then
                    if instMapID and ini.InstanceID and ini.InstanceID == instMapID then
                        return key
                    end
                    local rawName = (ini.GetName and ini:GetName(true)) or ini.name or ""
                    local normIni = NormalizeZoneName(rawName)
                    if normIni ~= "" and (normIni == normInst or string.find(normInst, normIni, 1, true) or string.find(normIni, normInst, 1, true)) then
                        return key
                    end
                end
            end
        end
    end
    return nil
end

-- =========================================================================
-- 3. Backdrop & Color Locking Helpers
-- =========================================================================
local function NeutralizeCategoryColors(data)
    if not data or type(data) ~= "table" then return end
    for i = 1, #data do
        local catTab = data[i]
        if catTab and catTab.info then
            catTab.info.bgColor = POPUP_BG_COLOR
        end
    end
end

local function SetLockedBackdropColor(frame, color)
    if not frame or not frame.SetBackdropColor then return end
    frame.__prettier_settingColor = true
    frame:SetBackdropColor(unpack(color))
    frame.__prettier_settingColor = false
end

local function SetLockedBorderColor(frame, color)
    if not frame or not frame.SetBackdropBorderColor then return end
    frame.__prettier_settingBorder = true
    frame:SetBackdropBorderColor(unpack(color))
    frame.__prettier_settingBorder = false
end

-- Updates a closed dropdown button (icon + left label + right badge)
local function UpdateClosedDropDownVisuals(dd, entryId, rawText, isPlaceholder, isRaid)
    if not dd or not dd.frame then return end
    local frame = dd.frame

    -- Ensure icon & rightLabel exist on closed dropdown button
    if not frame.__prettierIconBox then
        local iconBox = CreateFrame("Frame", nil, frame)
        iconBox:SetSize(16, 16)
        iconBox:SetPoint("LEFT", frame, "LEFT", 6, 0)

        local icon = iconBox:CreateTexture(nil, "ARTWORK")
        icon:SetAllPoints(iconBox)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        frame.__prettierIconBox = iconBox
        frame.__prettierIcon = icon
        frame.__prettierIconBorder = Utils.ApplyIconBorder(icon, nil, 16)

        local rightLbl = frame:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        rightLbl:SetPoint("RIGHT", frame, "RIGHT", -25, 0)
        rightLbl:SetJustifyH("RIGHT")
        rightLbl:SetJustifyV("MIDDLE")
        rightLbl:SetWordWrap(false)
        frame.__prettierRightLabel = rightLbl
    end

    local cleanName, levelBadge, hasForever = ParseDropDownEntryName(rawText or (frame.label and frame.label:GetText()) or "", entryId)
    local iconTex = GetEntryIcon(entryId, isRaid)
    if isPlaceholder then
        iconTex = isRaid and "Interface\\Icons\\INV_Misc_Head_Dragon_01" or "Interface\\Icons\\INV_Misc_Map_01"
    end

    frame.__prettierIcon:SetTexture(iconTex)
    frame.__prettierIconBox:Show()

    local rightParts = {}
    if not isPlaceholder and entryId then
        local wishCount = GetWishlistItemsForInstance(entryId)
        if wishCount > 0 then
            rightParts[#rightParts + 1] = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:11:11:0:0|t|cffffd100" .. wishCount .. "|r"
        end
        if levelBadge then
            rightParts[#rightParts + 1] = levelBadge
        end
    end

    local rightText = table.concat(rightParts, " ")
    frame.__prettierRightLabel:SetText(rightText)

    if frame.label then
        frame.label:ClearAllPoints()
        frame.label:SetPoint("LEFT", frame.__prettierIconBox, "RIGHT", 6, 0)
        if rightText ~= "" then
            frame.label:SetPoint("RIGHT", frame.__prettierRightLabel, "LEFT", -4, 0)
        else
            frame.label:SetPoint("RIGHT", frame, "RIGHT", -25, 0)
        end
        frame.label:SetJustifyH("LEFT")
        frame.label:SetWordWrap(false)

        local displayLeft = cleanName
        if hasForever and not isPlaceholder then
            displayLeft = displayLeft .. " |TInterface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ForeverLogo:11:11:0:0|t"
        end
        if not frame.__prettier_settingLabel then
            frame.__prettier_settingLabel = true
            frame.label:SetText(displayLeft)
            frame.__prettier_settingLabel = false
        end

        if isPlaceholder then
            frame.label:SetTextColor(Colors.TextMuted[1], Colors.TextMuted[2], Colors.TextMuted[3], 0.9)
        else
            frame.label:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
        end
    end
end

-- =========================================================================
-- 4. Immersive Instance / Category Tooltip on Dropdown Hover
-- =========================================================================
local allCatFrames = {}

local function ShowEnhancedDropDownTooltip(btn)
    if not btn or not btn.info then return end
    local entry = btn.info
    local entryId = entry.id
    local L = Prettier.L
    local cleanName, levelBadge, hasForever = ParseDropDownEntryName(entry.name or entry.tt_title or entryId, entryId)
    local rawCatName = (btn.cat and btn.cat.info and btn.cat.info.name) or ""
    local catName = (_G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText and _G.AtlasLootJournal.TranslateText(rawCatName)) or rawCatName
    local isRaid = IsRaidCategoryName and IsRaidCategoryName(catName) or false
    local iconTex = GetEntryIcon(entryId, isRaid)

    -- Anchor tooltip inside the window: to the LEFT of the button if in the 3rd (rightmost) column, or to the RIGHT for columns 1 & 2
    GameTooltip:SetOwner(btn, "ANCHOR_NONE")
    GameTooltip:ClearAllPoints()
    if btn.__prettierGridCol and btn.__prettierGridCol >= 3 then
        GameTooltip:SetPoint("TOPRIGHT", btn, "TOPLEFT", -8, 0)
    else
        GameTooltip:SetPoint("TOPLEFT", btn, "TOPRIGHT", 8, 0)
    end
    GameTooltip:ClearLines()

    -- Header Line: Icon + Name (left) | Category Type (right)
    local titleLeft = string.format("|T%s:18:18:0:0:64:64:5:59:5:59|t  %s", iconTex, cleanName)
    if hasForever then
        titleLeft = titleLeft .. " |TInterface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ForeverLogo:12:12:0:0|t"
    end
    if catName ~= "" then
        GameTooltip:AddDoubleLine(titleLeft, catName, 1, 0.82, 0, 0.55, 0.78, 0.95)
    else
        GameTooltip:AddLine(titleLeft, 1, 0.82, 0)
    end

    -- Current Instance Banner
    local curZoneKey = GetCurrentPlayerInstanceKey()
    if curZoneKey and curZoneKey == entryId then
        GameTooltip:AddLine(L.DropDownCurrentZoneBanner, 0.2, 1.0, 0.2)
    end

    -- Level Range
    local rawTTText = (entry.tt_text and _G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText and _G.AtlasLootJournal.TranslateText(entry.tt_text)) or entry.tt_text
    local rawLevel = levelBadge or (rawTTText and string.match(rawTTText, "^%s*(%(?%d+[^%\n]*%)?)"))
    if rawLevel and rawLevel ~= "" then
        GameTooltip:AddLine(string.format(L.DropDownLevelRange, rawLevel), 0.85, 0.85, 0.88)
    elseif rawTTText and rawTTText ~= "" and rawTTText ~= entry.name and rawTTText ~= cleanName then
        GameTooltip:AddLine(rawTTText, 0.80, 0.80, 0.82, true)
    end

    -- Interactive Map Availability
    if Prettier.MapFrame and Prettier.MapFrame.HasMapForInstance and Prettier.MapFrame:HasMapForInstance(entryId) then
        GameTooltip:AddLine("|TInterface\\WorldMap\\UI-WorldMap-MicroButton-Up:13:13:0:0:32:64:4:28:30:58|t " .. L.DropDownMapAvailable, 0.2, 0.8, 1.0)
    end

    -- Boss List Preview (if entry belongs to currently loaded module)
    local AtlasLoot = _G.AtlasLootJournal
    local curMod = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1]
    local modData = curMod and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
    local iniTab = modData and modData[entryId]
    if iniTab and iniTab.items and #iniTab.items > 0 then
        local bossNames = {}
        for i = 1, #iniTab.items do
            local bTab = iniTab.items[i]
            if bTab and not bTab.ExtraList and iniTab.GetNameForItemTable then
                local bName = iniTab:GetNameForItemTable(i)
                if bName and bName ~= "" then
                    bName = string.gsub(bName, "|T.-|t", "")
                    bName = string.gsub(bName, "^%s*(.-)%s*$", "%1")
                    if bName ~= "" then
                        bossNames[#bossNames + 1] = bName
                    end
                end
            end
        end
        if #bossNames > 0 then
            GameTooltip:AddLine(" ")
            local isDungeonsOrRaids = (curMod == "AtlasLootJournal_DungeonsAndRaids")
            local listHeaderFmt = isDungeonsOrRaids and L.DropDownBossesCount or (L.DropDownCategoriesCount or L.DropDownBossesCount)
            GameTooltip:AddLine(string.format(listHeaderFmt, #bossNames), 1, 0.82, 0)
            local maxShow = math.min(#bossNames, 10)
            for i = 1, maxShow do
                GameTooltip:AddLine("  |cff888888•|r " .. bossNames[i], 0.90, 0.90, 0.92)
            end
            if #bossNames > maxShow then
                GameTooltip:AddLine(string.format("  |cff777777+ %d ...|r", #bossNames - maxShow), 0.6, 0.6, 0.6)
            end
        end
    end

    -- Wishlist Items in this Instance
    local wishCount, wishList = GetWishlistItemsForInstance(entryId)
    if wishCount > 0 and wishList then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:0|t " .. string.format(L.DropDownWishlistHeader, wishCount), 1, 0.82, 0)
        local maxWish = math.min(#wishList, 6)
        for i = 1, maxWish do
            local wItem = wishList[i]
            local qColor = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[wItem.quality or 1]
            local hex = (qColor and qColor.hex) or "|cffffffff"
            local wIcon = wItem.icon or "Interface\\Icons\\INV_Misc_QuestionMark"
            local _, isOwned = Prettier.Wishlist:GetItemOwnership(wItem.itemID)
            local ownedTag = isOwned and " |TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t" or ""
            GameTooltip:AddLine(string.format("  |T%s:13:13:0:0:64:64:5:59:5:59|t %s%s|r%s", wIcon, hex, wItem.name or ("Item #" .. tostring(wItem.itemID)), ownedTag), 1, 1, 1)
        end
        if #wishList > maxWish then
            GameTooltip:AddLine(string.format("  |cff777777+ %d ...|r", #wishList - maxWish), 0.6, 0.6, 0.6)
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(L.DropDownClickToSelect, 0.65, 0.65, 0.70)
    GameTooltip:Show()
end

-- Returns true if an entry matches the quick-filter query (by Instance Name, Level, or Boss Name)
local function EntryMatchesFilter(entry, queryLower)
    if not queryLower or queryLower == "" then return true end
    if not entry then return false end

    local rawName = entry.name or entry.id or ""
    local cleanName, levelBadge = ParseDropDownEntryName(rawName, entry.id)
    if string.find(string.lower(cleanName), queryLower, 1, true) then
        return true
    end
    if levelBadge and string.find(string.lower(levelBadge), queryLower, 1, true) then
        return true
    end
    if entry.id and string.find(string.lower(tostring(entry.id)), queryLower, 1, true) then
        return true
    end

    -- Also check boss names inside this instance!
    local AtlasLoot = _G.AtlasLootJournal
    local curMod = AtlasLoot and AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1]
    local modData = curMod and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
    local iniTab = modData and entry.id and modData[entry.id]
    if iniTab and iniTab.items then
        for i = 1, #iniTab.items do
            local bTab = iniTab.items[i]
            if bTab and iniTab.GetNameForItemTable then
                local bName = iniTab:GetNameForItemTable(i)
                if bName and string.find(string.lower(bName), queryLower, 1, true) then
                    return true
                end
            end
        end
    end
    return false
end

-- =========================================================================
-- 5. In-Window Mega-Menu Container & 3-Column Balanced Grid Layout Engine
-- =========================================================================
local equalizeScheduled = false
local megaMenuPanel = nil
local currentFilterText = ""
local EqualizeDropDownCatFrames

local MEGA_WIDTH = 876
local MEGA_HEADER_HEIGHT = 34
local MEGA_OUTER_PAD = 8
local MEGA_COL_GAP = 7
local MEGA_COL_WIDTH = 282 -- (8 + 282 + 7 + 282 + 7 + 282 + 8 = 876)
local MEGA_BG_COLOR = { 0.04, 0.04, 0.06, 0.98 }
local ACTIVE_DD_BG_COLOR = { 0.20, 0.17, 0.11, 0.98 }
local MODULE_TILE_HEIGHT = 142

local MODULE_TILE_THEMES = {
    ["AtlasLootJournal_DungeonsAndRaids"] = {
        banner = "Interface\\TalentFrame\\MageFire-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
        subKey = "ModuleSubDungeons",
    },
    ["AtlasLootJournal_Crafting"] = {
        banner = "Interface\\TalentFrame\\ShamanEnhancement-TopLeft",
        icon   = "Interface\\Icons\\Trade_BlackSmithing",
        subKey = "ModuleSubCrafting",
    },
    ["AtlasLootJournal_Factions"] = {
        banner = "Interface\\TalentFrame\\DruidBalance-TopLeft",
        icon   = "Interface\\Icons\\INV_BannerPVP_02",
        subKey = "ModuleSubFactions",
    },
    ["AtlasLootJournal_PvP"] = {
        banner = "Interface\\TalentFrame\\WarriorFury-TopLeft",
        icon   = "Interface\\Icons\\INV_Sword_39",
        subKey = "ModuleSubPvP",
    },
    ["AtlasLootJournal_Collections"] = {
        banner = "Interface\\TalentFrame\\MageArcane-TopLeft",
        icon   = "Interface\\Icons\\INV_Box_01",
        subKey = "ModuleSubCollections",
    },
    ["AtlasLootJournal_CommerceAuthority"] = {
        banner = "Interface\\TalentFrame\\PaladinProtection-TopLeft",
        icon   = "Interface\\Icons\\INV_Potion_41",
        subKey = "ModuleSubCommerceAuthority",
    },
    ["AtlasLootJournal_LevelZones"] = {
        banner = "Interface\\TalentFrame\\HunterSurvival-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Map02",
        subKey = "ModuleSubLevelZones",
    },
    ["AtlasLootJournal_Resources"] = {
        banner = "Interface\\TalentFrame\\RogueAssassination-TopLeft",
        icon   = "Interface\\Icons\\Trade_Mining",
        subKey = "ModuleSubResources",
    },
    ["AtlasLootJournal_Trainers"] = {
        banner = "Interface\\TalentFrame\\PaladinHoly-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Book_09",
        subKey = "ModuleSubTrainers",
    },
    ["AtlasLootJournal_Vendors"] = {
        banner = "Interface\\TalentFrame\\RogueCombat-TopLeft",
        icon   = "Interface\\Icons\\INV_Misc_Coin_01",
        subKey = "ModuleSubVendors",
     },
    ["AtlasLootJournal_GearSearch"] = {
        banner = "Interface\\TalentFrame\\WarriorArms-TopLeft",
        icon   = "Interface\\Icons\\INV_Chest_Plate06",
        subKey = "ModuleSubGearSearch",
    },
    ["AtlasLootJournal_Quests"] = {
        banner = "Interface\\TalentFrame\\PriestDiscipline-TopLeft",
        icon   = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga",
        noCrop = true,
        subKey = "ModuleSubQuests",
    },
}

local function UpdateActiveDropDownButtonHighlight(activeFrame)
    local mf = (_G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.frame) or _G["AtlasLootJournal_GUI-Frame"]
    if not mf then return end
    local ddFrames = {
        mf.moduleSelect and mf.moduleSelect.frame,
        mf.subCatSelect and mf.subCatSelect.frame,
        mf.raidSelect and mf.raidSelect.frame,
    }
    for i = 1, 3 do
        local f = ddFrames[i]
        if f then
            if activeFrame and f == activeFrame then
                f.__prettier_isOpenActive = true
                SetLockedBackdropColor(f, Colors.ElementActive)
                SetLockedBorderColor(f, Colors.BorderLight)
            else
                f.__prettier_isOpenActive = false
                SetLockedBackdropColor(f, Colors.Element)
                SetLockedBorderColor(f, Colors.Border)
            end
        end
    end
end

local function CloseActiveDropDown()
    for cf in pairs(allCatFrames) do
        if cf and cf:IsShown() then
            local p = cf:GetParent()
            if p and p.par and p.par.Clear then
                p.par:Clear()
                break
            end
            cf:Hide()
        end
    end
    if megaMenuPanel then
        megaMenuPanel:Hide()
    end
    UpdateActiveDropDownButtonHighlight(nil)
    GameTooltip:Hide()
end

local function GetOrCreateMegaMenuPanel(mainFrame)
    if megaMenuPanel then
        if mainFrame and megaMenuPanel:GetParent() ~= mainFrame then
            megaMenuPanel:SetParent(mainFrame)
        end
        return megaMenuPanel
    end

    local parent = mainFrame or UIParent
    local panel = CreateFrame("Frame", "AtlasLootJournal_Prettier_MegaMenu", parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    panel:SetWidth(MEGA_WIDTH)
    panel:SetHeight(240)
    panel:SetFrameStrata("TOOLTIP")
    panel:SetFrameLevel(90)
    panel:EnableMouse(true)
    Utils.SetInsetBackdrop(panel, MEGA_BG_COLOR, Colors.BorderLight)

    -- Header Icon + Title on the Left
    local titleIcon = panel:CreateTexture(nil, "ARTWORK", nil, 2)
    titleIcon:SetSize(16, 16)
    titleIcon:SetPoint("TOPLEFT", panel, "TOPLEFT", 13, -9)
    titleIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    titleIcon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
    panel.titleIcon = titleIcon
    panel.titleIconBorder = Utils.ApplyIconBorder(titleIcon, nil, 16)

    local titleText = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    titleText:SetPoint("LEFT", titleIcon, "RIGHT", 9, 0)
    titleText:SetJustifyH("LEFT")
    titleText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    panel.titleText = titleText

    -- Close Button ('×') on the Far Right of the Mega-Menu Header
    local closeBtn = CreateFrame("Button", nil, panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(22, 22)
    closeBtn:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -8, -6)
    Utils.SetInsetBackdrop(closeBtn, Colors.Element, Colors.Border)
    local closeLbl = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    closeLbl:SetPoint("CENTER", 0, 0)
    closeLbl:SetText("|cffff5555×|r")
    closeBtn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(unpack(Colors.ElementHover))
        self:SetBackdropBorderColor(unpack(Colors.AccentGold))
    end)
    closeBtn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(unpack(Colors.Element))
        self:SetBackdropBorderColor(unpack(Colors.Border))
    end)
    closeBtn:SetScript("OnClick", CloseActiveDropDown)
    panel.closeBtn = closeBtn

    -- Integrated Quick-Filter Search Box in the Mega-Menu Header (to the left of closeBtn)
    local searchBoxFrame = CreateFrame("Frame", "AtlasLootJournal_Prettier_DropDownSearchBar", panel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchBoxFrame:SetSize(250, 22)
    searchBoxFrame:SetPoint("RIGHT", closeBtn, "LEFT", -6, 0)
    Utils.SetInsetBackdrop(searchBoxFrame, Colors.Element, Colors.Border)

    local searchIcon = searchBoxFrame:CreateTexture(nil, "ARTWORK")
    searchIcon:SetSize(12, 12)
    searchIcon:SetPoint("LEFT", searchBoxFrame, "LEFT", 7, 0)
    searchIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    searchIcon:SetVertexColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.9)

    local eb = CreateFrame("EditBox", nil, searchBoxFrame)
    eb:SetPoint("LEFT", searchIcon, "RIGHT", 5, 0)
    eb:SetPoint("RIGHT", searchBoxFrame, "RIGHT", -20, 0)
    eb:SetHeight(20)
    eb:SetFontObject("GameFontHighlightSmall")
    eb:SetAutoFocus(false)
    eb:SetTextInsets(2, 2, 0, 0)

    local placeholder = eb:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    placeholder:SetPoint("LEFT", eb, "LEFT", 2, 0)
    placeholder:SetText(Prettier.L.DropDownFilterPlaceholder or "Filtern...")
    placeholder:SetTextColor(0.55, 0.55, 0.60, 0.85)
    searchBoxFrame.placeholder = placeholder

    local clearBtn = CreateFrame("Button", nil, searchBoxFrame)
    clearBtn:SetSize(13, 13)
    clearBtn:SetPoint("RIGHT", searchBoxFrame, "RIGHT", -5, 0)
    local clearTex = clearBtn:CreateTexture(nil, "ARTWORK")
    clearTex:SetAllPoints()
    clearTex:SetTexture("Interface\\Common\\UI-StopButton")
    clearTex:SetVertexColor(0.75, 0.75, 0.75, 0.85)
    clearBtn:Hide()

    clearBtn:SetScript("OnClick", function()
        eb:SetText("")
        eb:ClearFocus()
    end)

    eb:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
    end)
    eb:SetScript("OnEnterPressed", function(self)
        self:ClearFocus()
    end)
    eb:SetScript("OnTextChanged", function(self, userInput)
        local txt = self:GetText() or ""
        if txt == "" then
            placeholder:Show()
            clearBtn:Hide()
        else
            placeholder:Hide()
            clearBtn:Show()
        end
        currentFilterText = string.lower(string.gsub(txt, "^%s*(.-)%s*$", "%1"))
        if userInput then
            EqualizeDropDownCatFrames()
        end
    end)

    -- Header Bottom Divider Line
    local headerDiv = panel:CreateTexture(nil, "ARTWORK")
    headerDiv:SetHeight(1)
    headerDiv:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, -MEGA_HEADER_HEIGHT)
    headerDiv:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -8, -MEGA_HEADER_HEIGHT)
    headerDiv:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.35)
    panel.headerDiv = headerDiv

    -- Outside-click auto-close detector
    panel:SetScript("OnUpdate", function(self)
        if not self:IsShown() then return end
        if IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton") then
            if not self.__mouseDown then
                self.__mouseDown = true
                local overMenu = self:IsMouseOver()
                if not overMenu then
                    for cf in pairs(allCatFrames) do
                        if cf and cf:IsShown() and cf:IsMouseOver() then
                            overMenu = true
                            break
                        end
                    end
                end
                local mf = _G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.frame
                if not overMenu and mf then
                    if (mf.moduleSelect and mf.moduleSelect.frame and mf.moduleSelect.frame:IsMouseOver())
                        or (mf.subCatSelect and mf.subCatSelect.frame and mf.subCatSelect.frame:IsMouseOver())
                        or (mf.raidSelect and mf.raidSelect.frame and mf.raidSelect.frame:IsMouseOver()) then
                        overMenu = true
                    end
                end
                if not overMenu then
                    CloseActiveDropDown()
                end
            end
        else
            self.__mouseDown = false
        end
    end)

    panel.searchBoxFrame = searchBoxFrame
    panel.editBox = eb
    panel:Hide()
    megaMenuPanel = panel
    return panel
end

-- Styles and populates a single dropdown button row in 2-column CraftBook style
local function FormatDropDownButtonRow(btn, catFrame, buttonWidth, curZoneKey, gridColIndex)
    if not btn or not btn.info then return end
    local entry = btn.info
    local entryId = entry.id
    local parentDD = catFrame and catFrame:GetParent() and catFrame:GetParent().par
    local isLevelZonesShown = Prettier.LevelZones and Prettier.LevelZones:IsShown()
    local isResourcesShown = Prettier.Resources and Prettier.Resources:IsShown()
    local isTrainersShown = Prettier.Trainers and Prettier.Trainers:IsShown()
    local isVendorsShown = Prettier.Vendors and Prettier.Vendors:IsShown()
    local isGearSearchShown = Prettier.GearSearch and Prettier.GearSearch:IsShown()
    local isQuestsShown = Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown()
    local isCustomModShown = isLevelZonesShown or isResourcesShown or isTrainersShown or isVendorsShown or isGearSearchShown or isQuestsShown
    local isSelected = (parentDD and parentDD.selectedId and parentDD.selectedId == entryId)
        or ((not isCustomModShown) and _G.AtlasLootJournal and _G.AtlasLootJournal.db and _G.AtlasLootJournal.db.GUI and _G.AtlasLootJournal.db.GUI.selected and (
            _G.AtlasLootJournal.db.GUI.selected[1] == entryId or _G.AtlasLootJournal.db.GUI.selected[2] == entryId
        ))
    local isCurrentInstance = (curZoneKey ~= nil and curZoneKey == entryId)

    -- Hide any 5-tile card elements if this button was previously used in Module Select
    btn.__prettierIsModuleTile = false
    if btn.__prettierTileOuterBorder then btn.__prettierTileOuterBorder:Hide() end
    if btn.__prettierTileInnerBg then btn.__prettierTileInnerBg:Hide() end
    if btn.__prettierTileBanner then btn.__prettierTileBanner:Hide() end
    if btn.__prettierTileBannerLine then btn.__prettierTileBannerLine:Hide() end
    if btn.__prettierIconMat then btn.__prettierIconMat:Hide() end
    if btn.__prettierTileSub then btn.__prettierTileSub:Hide() end

    btn.__prettierGridCol = gridColIndex or 1
    btn:SetHeight(ROW_HEIGHT)
    btn:SetWidth(buttonWidth)

    -- Hide legacy radio check circle
    if btn.check then
        btn.check:Hide()
        btn.check:SetAlpha(0)
    end

    -- Ensure CraftBook active background & left gold/emerald indicator bar exist
    if not btn.__prettierActiveBg then
        local activeBg = btn:CreateTexture(nil, "BACKGROUND", nil, 1)
        activeBg:SetAllPoints(btn)
        btn.__prettierActiveBg = activeBg

        local leftLine = btn:CreateTexture(nil, "OVERLAY", nil, 2)
        leftLine:SetPoint("TOPLEFT", btn, "TOPLEFT", 0, -1)
        leftLine:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 0, 1)
        leftLine:SetWidth(2)
        btn.__prettierLeftLine = leftLine

        local iconBorder = btn:CreateTexture(nil, "OVERLAY", nil, 2)
        btn.__prettierIconBorder = iconBorder

        local rightLabel = btn:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        rightLabel:SetPoint("RIGHT", btn, "RIGHT", -4, 0)
        rightLabel:SetJustifyH("RIGHT")
        rightLabel:SetJustifyV("MIDDLE")
        rightLabel:SetWordWrap(false)
        btn.__prettierRightLabel = rightLabel
    end

    -- Restore row geometry for leftLine
    btn.__prettierLeftLine:ClearAllPoints()
    btn.__prettierLeftLine:SetPoint("TOPLEFT", btn, "TOPLEFT", 0, -1)
    btn.__prettierLeftLine:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 0, 1)
    btn.__prettierLeftLine:SetWidth(2)

    -- Thematic Icon (15x15 cropped inside Blizzard UI-Quickslot2 icon frame)
    local catName = (catFrame and catFrame.info and catFrame.info.name) or ""
    local isRaid = IsRaidCategoryName(catName)
    local iconTex = entry.icon or GetEntryIcon(entryId, isRaid)
    if btn.icon then
        btn.icon:ClearAllPoints()
        btn.icon:SetPoint("LEFT", btn, "LEFT", 6, 0)
        btn.icon:SetSize(15, 15)
        btn.icon:SetDrawLayer("ARTWORK", 2)
        btn.icon:SetTexture(iconTex)
        if iconTex == "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga" or iconTex == "Interface\\GossipFrame\\AvailableQuestIcon" then
            btn.icon:SetTexCoord(0, 1, 0, 1)
        else
            btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
        btn.icon:Show()
        btn.__prettierIconBorder = Utils.ApplyIconBorder(btn.icon, btn.__prettierIconBorder, 15)
    end

    -- Parse left name & right metadata
    local cleanName, levelBadge, hasForever = ParseDropDownEntryName(entry.name or entryId, entryId)
    local wishCount = GetWishlistItemsForInstance(entryId)

    local rightParts = {}
    if isCurrentInstance then
        rightParts[#rightParts + 1] = "|cff00ff00●|r"
    end
    if wishCount > 0 then
        rightParts[#rightParts + 1] = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:11:11:0:0|t|cffffd100" .. wishCount .. "|r"
    end
    if levelBadge then
        rightParts[#rightParts + 1] = levelBadge
    end
    local rightStr = table.concat(rightParts, " ")
    btn.__prettierRightLabel:SetText(rightStr)
    btn.__prettierRightLabel:Show()

    -- Left Label (Instance/Category Name + Forever Emerald Badge)
    if btn.label then
        btn.label:ClearAllPoints()
        btn.label:SetPoint("LEFT", btn.icon or btn, btn.icon and "RIGHT" or "LEFT", 7, 0)
        if rightStr ~= "" then
            btn.label:SetPoint("RIGHT", btn.__prettierRightLabel, "LEFT", -6, 0)
        else
            btn.label:SetPoint("RIGHT", btn, "RIGHT", -6, 0)
        end
        btn.label:SetHeight(ROW_HEIGHT)
        btn.label:SetJustifyH("LEFT")
        btn.label:SetJustifyV("MIDDLE")
        btn.label:SetWordWrap(false)

        local leftStr = cleanName
        if hasForever then
            leftStr = leftStr .. " |TInterface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ForeverLogo:11:11:0:0|t"
        end
        btn.label:SetText(leftStr)
    end

    -- Selected / Current Instance / Normal Visual State
    if isSelected then
        btn.__prettierActiveBg:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.16)
        btn.__prettierActiveBg:Show()
        btn.__prettierLeftLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        btn.__prettierLeftLine:Show()
        if btn.label then
            btn.label:SetTextColor(1.0, 0.86, 0.15, 1.0)
        end
    elseif isCurrentInstance then
        btn.__prettierActiveBg:SetColorTexture(0.10, 0.65, 0.25, 0.14)
        btn.__prettierActiveBg:Show()
        btn.__prettierLeftLine:SetColorTexture(0.20, 0.95, 0.35, 1.0)
        btn.__prettierLeftLine:Show()
        if btn.label then
            btn.label:SetTextColor(0.45, 1.0, 0.55, 1.0)
        end
    else
        btn.__prettierActiveBg:Hide()
        btn.__prettierLeftLine:Hide()
        if btn.label then
            btn.label:SetTextColor(0.92, 0.92, 0.94, 1.0)
        end
    end

    -- Hook Immersive Tooltip
    btn:SetScript("OnEnter", ShowEnhancedDropDownTooltip)
    btn:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
end

-- Formats a button as a rich RPG Feature Card Tile for the 6-Column Module Select Grid
local function FormatModuleTileCard(btn, catFrame, tileWidth, tileHeight, tileIdx, totalTiles)
    if not btn or not btn.info then return end
    local entry = btn.info
    local entryId = entry.id
    local parentDD = catFrame and catFrame:GetParent() and catFrame:GetParent().par
    local isLevelZonesShown = Prettier.LevelZones and Prettier.LevelZones:IsShown()
    local isResourcesShown = Prettier.Resources and Prettier.Resources:IsShown()
    local isTrainersShown = Prettier.Trainers and Prettier.Trainers:IsShown()
    local isVendorsShown = Prettier.Vendors and Prettier.Vendors:IsShown()
    local isGearSearchShown = Prettier.GearSearch and Prettier.GearSearch:IsShown()
    local isQuestsShown = Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown()
    local isSelected
    if entryId == "AtlasLootJournal_LevelZones" then
        isSelected = isLevelZonesShown or (parentDD and parentDD.selectedId == "AtlasLootJournal_LevelZones")
    elseif entryId == "AtlasLootJournal_Resources" then
        isSelected = isResourcesShown or (parentDD and parentDD.selectedId == "AtlasLootJournal_Resources")
    elseif entryId == "AtlasLootJournal_Trainers" then
        isSelected = isTrainersShown or (parentDD and parentDD.selectedId == "AtlasLootJournal_Trainers")
    elseif entryId == "AtlasLootJournal_Vendors" then
        isSelected = isVendorsShown or (parentDD and parentDD.selectedId == "AtlasLootJournal_Vendors")
    elseif entryId == "AtlasLootJournal_GearSearch" then
        isSelected = isGearSearchShown or (parentDD and parentDD.selectedId == "AtlasLootJournal_GearSearch")
    elseif entryId == "AtlasLootJournal_Quests" then
        isSelected = isQuestsShown or (parentDD and parentDD.selectedId == "AtlasLootJournal_Quests")
    else
        isSelected = (not isLevelZonesShown) and (not isResourcesShown) and (not isTrainersShown) and (not isVendorsShown) and (not isGearSearchShown) and (not isQuestsShown) and (
            (parentDD and parentDD.selectedId and parentDD.selectedId == entryId)
            or (_G.AtlasLootJournal and _G.AtlasLootJournal.db and _G.AtlasLootJournal.db.GUI and _G.AtlasLootJournal.db.GUI.selected and (
                _G.AtlasLootJournal.db.GUI.selected[1] == entryId
            ))
        )
    end

    btn.__prettierIsModuleTile = true
    local colsInRow = (totalTiles and totalTiles >= 8) and math.ceil(totalTiles / 2) or (totalTiles or 5)
    local colOneBased = ((tileIdx - 1) % colsInRow) + 1
    btn.__prettierGridCol = (colOneBased >= 4) and 3 or 1
    btn:SetSize(tileWidth, tileHeight)

    if btn.check then
        btn.check:Hide()
        btn.check:SetAlpha(0)
    end

    -- Ensure base row textures exist first
    if not btn.__prettierActiveBg then
        FormatDropDownButtonRow(btn, catFrame, tileWidth, nil, 1)
    end
    btn.__prettierIsModuleTile = true
    btn:SetSize(tileWidth, tileHeight)
    if btn.__prettierRightLabel then
        btn.__prettierRightLabel:Hide()
    end

    -- Create Tile-specific Artwork & Card Frame layers once
    if not btn.__prettierTileOuterBorder then
        local outerBorder = btn:CreateTexture(nil, "BACKGROUND", nil, -2)
        outerBorder:SetAllPoints(btn)
        btn.__prettierTileOuterBorder = outerBorder

        local innerBg = btn:CreateTexture(nil, "BACKGROUND", nil, -1)
        innerBg:SetPoint("TOPLEFT", btn, "TOPLEFT", 1, -1)
        innerBg:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -1, 1)
        innerBg:SetColorTexture(0.08, 0.08, 0.11, 0.98)
        btn.__prettierTileInnerBg = innerBg

        local banner = btn:CreateTexture(nil, "BACKGROUND", nil, 0)
        banner:SetPoint("TOPLEFT", btn, "TOPLEFT", 1, -1)
        banner:SetPoint("TOPRIGHT", btn, "TOPRIGHT", -1, -1)
        banner:SetHeight(68)
        banner:SetTexCoord(0.06, 0.94, 0.10, 0.64)
        btn.__prettierTileBanner = banner

        local bannerLine = btn:CreateTexture(nil, "ARTWORK", nil, 1)
        bannerLine:SetPoint("TOPLEFT", banner, "BOTTOMLEFT", 0, 0)
        bannerLine:SetPoint("TOPRIGHT", banner, "BOTTOMRIGHT", 0, 0)
        bannerLine:SetHeight(1)
        btn.__prettierTileBannerLine = bannerLine

        local iconMat = btn:CreateTexture(nil, "ARTWORK", nil, 2)
        iconMat:SetSize(40, 40)
        iconMat:SetColorTexture(0.05, 0.05, 0.07, 1.0)
        btn.__prettierIconMat = iconMat

        local subText = btn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        subText:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 5, 11)
        subText:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -5, 11)
        subText:SetJustifyH("CENTER")
        subText:SetJustifyV("MIDDLE")
        subText:SetWordWrap(false)
        if subText.SetMaxLines then subText:SetMaxLines(1) end
        btn.__prettierTileSub = subText
    end

    local theme = MODULE_TILE_THEMES[entryId]
    local bannerTex = (theme and theme.banner) or "Interface\\TalentFrame\\MageFire-TopLeft"
    local iconTex = (theme and theme.icon) or entry.icon or GetEntryIcon(entryId, false)
    local subLabel = (theme and theme.subKey and Prettier.L[theme.subKey]) or ""

    btn.__prettierTileOuterBorder:Show()
    btn.__prettierTileInnerBg:Show()
    btn.__prettierTileBanner:SetTexture(bannerTex)
    btn.__prettierTileBanner:Show()
    btn.__prettierTileBannerLine:Show()

    -- Center 36x36 Medallion Icon overlapping the artwork banner bottom edge
    if btn.icon then
        btn.icon:ClearAllPoints()
        btn.icon:SetPoint("CENTER", btn, "TOP", 0, -64)
        btn.icon:SetSize(36, 36)
        btn.icon:SetDrawLayer("ARTWORK", 3)
        btn.icon:SetTexture(iconTex)
        if theme and theme.noCrop then
            btn.icon:SetTexCoord(0, 1, 0, 1)
        else
            btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
        btn.icon:Show()
        btn.__prettierIconBorder = Utils.ApplyIconBorder(btn.icon, btn.__prettierIconBorder, 36)
    end

    btn.__prettierIconMat:ClearAllPoints()
    btn.__prettierIconMat:SetSize(38, 38)
    btn.__prettierIconMat:SetPoint("CENTER", btn, "TOP", 0, -64)
    btn.__prettierIconMat:Show()

    -- Top Active Gold Bar across the card
    btn.__prettierLeftLine:ClearAllPoints()
    btn.__prettierLeftLine:SetPoint("TOPLEFT", btn, "TOPLEFT", 1, -1)
    btn.__prettierLeftLine:SetPoint("TOPRIGHT", btn, "TOPRIGHT", -1, -1)
    btn.__prettierLeftLine:SetHeight(2)

    -- Helper to fit single-line text cleanly inside tileWidth without wrapping
    local function FitSingleLineFont(fs, text, maxW, baseSize, minSize)
        if not fs then return end
        local fontPath, _, fontFlags = fs:GetFont()
        fontPath = fontPath or "Fonts\\FRIZQT__.TTF"
        fs:SetWordWrap(false)
        if fs.SetMaxLines then fs:SetMaxLines(1) end
        local size = baseSize
        fs:SetFont(fontPath, size, fontFlags or "")
        fs:SetText(text)
        while size > minSize and (fs:GetStringWidth() or 0) > maxW do
            size = size - 0.5
            fs:SetFont(fontPath, size, fontFlags or "")
        end
    end

    local maxTextW = math.max(80, (tileWidth or 140) - 10)

    -- Centered Single-Line Module Title & Single-Line Subtitle
    local cleanName = ParseDropDownEntryName(entry.name or entryId, entryId)
    if btn.label then
        btn.label:ClearAllPoints()
        btn.label:SetPoint("TOPLEFT", btn, "TOPLEFT", 5, -94)
        btn.label:SetPoint("TOPRIGHT", btn, "TOPRIGHT", -5, -94)
        btn.label:SetHeight(18)
        btn.label:SetJustifyH("CENTER")
        btn.label:SetJustifyV("MIDDLE")
        FitSingleLineFont(btn.label, cleanName, maxTextW, 11.5, 8.5)
    end

    btn.__prettierTileSub:ClearAllPoints()
    btn.__prettierTileSub:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 5, 11)
    btn.__prettierTileSub:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -5, 11)
    btn.__prettierTileSub:SetHeight(15)
    FitSingleLineFont(btn.__prettierTileSub, subLabel, maxTextW, 10, 7.5)
    btn.__prettierTileSub:Show()

    -- Apply Selected vs Normal Visual State
    local function ApplyTileVisualState(hovered)
        if isSelected then
            btn.__prettierTileOuterBorder:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            btn.__prettierTileInnerBg:SetColorTexture(0.14, 0.12, 0.08, 0.98)
            btn.__prettierTileBanner:SetAlpha(hovered and 1.0 or 0.90)
            btn.__prettierTileBannerLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.70)
            btn.__prettierLeftLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            btn.__prettierLeftLine:Show()
            btn.__prettierActiveBg:Hide()
            if btn.label then
                btn.label:SetTextColor(1.0, 0.86, 0.15, 1.0)
            end
            btn.__prettierTileSub:SetTextColor(0.88, 0.80, 0.55, 1.0)
        elseif hovered then
            btn.__prettierTileOuterBorder:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 1.0)
            btn.__prettierTileInnerBg:SetColorTexture(0.12, 0.12, 0.15, 0.98)
            btn.__prettierTileBanner:SetAlpha(0.92)
            btn.__prettierTileBannerLine:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.65)
            btn.__prettierLeftLine:Hide()
            btn.__prettierActiveBg:Hide()
            if btn.label then
                btn.label:SetTextColor(1.0, 0.95, 0.75, 1.0)
            end
            btn.__prettierTileSub:SetTextColor(0.82, 0.82, 0.86, 1.0)
        else
            btn.__prettierTileOuterBorder:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.85)
            btn.__prettierTileInnerBg:SetColorTexture(0.08, 0.08, 0.11, 0.98)
            btn.__prettierTileBanner:SetAlpha(0.62)
            btn.__prettierTileBannerLine:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.45)
            btn.__prettierLeftLine:Hide()
            btn.__prettierActiveBg:Hide()
            if btn.label then
                btn.label:SetTextColor(0.93, 0.93, 0.96, 1.0)
            end
            btn.__prettierTileSub:SetTextColor(0.65, 0.65, 0.72, 0.95)
        end
    end

    ApplyTileVisualState(false)

    btn:SetScript("OnEnter", function(self)
        ApplyTileVisualState(true)
        ShowEnhancedDropDownTooltip(self)
    end)
    btn:SetScript("OnLeave", function()
        ApplyTileVisualState(false)
        GameTooltip:Hide()
    end)
end

-- Lays out the 5 Module buttons as a horizontal 5-Card Tile Grid inside CatFrame 1
local function LayoutModuleTilesCatFrame(catFrame, frameWidth)
    catFrame.__prettier_settingWidth = true
    catFrame:SetWidth(frameWidth)

    -- Hide inner category label & vertical dividers so the 5 tiles sit cleanly in the frame
    if catFrame.label then
        catFrame.label:Hide()
    end
    if catFrame.__prettierDivider then
        catFrame.__prettierDivider:Hide()
    end
    if catFrame.__prettierColDividers then
        for _, div in pairs(catFrame.__prettierColDividers) do
            div:Hide()
        end
    end

    local totalBtnCount = catFrame.buttons and #catFrame.buttons or 0
    local numTiles = math.max(1, totalBtnCount)
    local padX = 8
    local padY = 8

    -- When 8+ module tiles exist, use a balanced 2-row x 4-column grid so every tile stays wide & readable
    local colsPerRow = (numTiles >= 8) and math.ceil(numTiles / 2) or numTiles
    local numRows = math.ceil(numTiles / colsPerRow)
    local tileGap = (colsPerRow >= 7) and 6 or 8
    local tileWidth = math.floor((frameWidth - (padX * 2) - (colsPerRow - 1) * tileGap) / colsPerRow)

    for idx = 1, totalBtnCount do
        local btn = catFrame.buttons[idx]
        if btn then
            local colIdx = ((idx - 1) % colsPerRow)
            local rowIdx = math.floor((idx - 1) / colsPerRow)
            FormatModuleTileCard(btn, catFrame, tileWidth, MODULE_TILE_HEIGHT, idx, numTiles)
            local xOffset = padX + colIdx * (tileWidth + tileGap)
            local yOffset = -padY - rowIdx * (MODULE_TILE_HEIGHT + tileGap)
            btn:ClearAllPoints()
            btn:SetPoint("TOPLEFT", catFrame, "TOPLEFT", xOffset, yOffset)
            btn:Show()
        end
    end

    local finalHeight = (numRows * MODULE_TILE_HEIGHT) + ((numRows - 1) * tileGap) + (padY * 2)
    catFrame:SetHeight(finalHeight)
    catFrame.__prettier_settingWidth = false
    return finalHeight
end

-- Formats a CatFrame with 1, 2, or 3 internal sub-columns and returns its required height
local function LayoutCatFrameInternal(catFrame, frameWidth, numSubCols, startGridCol, curZoneKey)
    catFrame.__prettier_settingWidth = true
    catFrame:SetWidth(frameWidth)

    if catFrame.label and catFrame.info and catFrame.info.name and catFrame.info.name ~= "" then
        catFrame.label:Show()
    end
    local hasHeader = catFrame.label and catFrame.label:IsShown()
    local topStart = hasHeader and -HEADER_HEIGHT or -6
    local totalBtnCount = catFrame.buttons and #catFrame.buttons or 0

    -- Collect matching buttons
    local matchingBtns = {}
    if catFrame.buttons then
        for i = 1, totalBtnCount do
            local btn = catFrame.buttons[i]
            if btn then
                if EntryMatchesFilter(btn.info, currentFilterText) then
                    matchingBtns[#matchingBtns + 1] = btn
                else
                    btn:Hide()
                end
            end
        end
    end

    local visibleBtnCount = #matchingBtns
    local rowsPerCol = math.max(1, math.ceil(visibleBtnCount / numSubCols))
    local subColGap = 6
    local subColWidth = math.floor((frameWidth - 10 - (numSubCols - 1) * subColGap) / numSubCols)

    local maxRowUsed = 0
    for idx, btn in ipairs(matchingBtns) do
        local subColIdx = math.min(numSubCols, math.floor((idx - 1) / rowsPerCol) + 1)
        local rowIdx = ((idx - 1) % rowsPerCol) + 1
        if rowIdx > maxRowUsed then maxRowUsed = rowIdx end

        local xOffset = 5 + (subColIdx - 1) * (subColWidth + subColGap)
        local yOffset = topStart - (rowIdx - 1) * ROW_HEIGHT
        local gridCol = startGridCol + (subColIdx - 1)

        FormatDropDownButtonRow(btn, catFrame, subColWidth, curZoneKey, gridCol)
        btn:ClearAllPoints()
        btn:SetPoint("TOPLEFT", catFrame, "TOPLEFT", xOffset, yOffset)
        btn:Show()
    end

    -- Manage vertical sub-column dividers inside this CatFrame
    if not catFrame.__prettierColDividers then
        catFrame.__prettierColDividers = {}
    end
    for d = 1, 2 do
        local div = catFrame.__prettierColDividers[d]
        if d <= (numSubCols - 1) and visibleBtnCount > 0 then
            if not div then
                div = catFrame:CreateTexture(nil, "ARTWORK")
                div:SetWidth(1)
                div:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.18)
                catFrame.__prettierColDividers[d] = div
            end
            local divX = 5 + d * subColWidth + (d - 0.5) * subColGap
            div:ClearAllPoints()
            div:SetPoint("TOPLEFT", catFrame, "TOPLEFT", divX, topStart - 2)
            div:SetPoint("BOTTOMLEFT", catFrame, "BOTTOMLEFT", divX, 6)
            div:Show()
        elseif div then
            div:Hide()
        end
    end

    -- Style Category Header + Entry Count + Gold Divider Line
    if hasHeader then
        local baseHeaderTitle = (catFrame.info and catFrame.info.name) or catFrame.label:GetText() or ""
        catFrame.label:ClearAllPoints()
        catFrame.label:SetPoint("TOPLEFT", catFrame, "TOPLEFT", 8, -5)
        catFrame.label:SetPoint("RIGHT", catFrame, "RIGHT", -8, 0)
        catFrame.label:SetJustifyH("LEFT")
        catFrame.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        if currentFilterText ~= "" then
            catFrame.label:SetText(string.format("%s |cff888888(%d/%d)|r", baseHeaderTitle, visibleBtnCount, totalBtnCount))
        else
            catFrame.label:SetText(string.format("%s |cff888888(%d)|r", baseHeaderTitle, totalBtnCount))
        end

        if not catFrame.__prettierDivider then
            local div = catFrame:CreateTexture(nil, "ARTWORK")
            div:SetHeight(1)
            div:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.35)
            catFrame.__prettierDivider = div
        end
        catFrame.__prettierDivider:ClearAllPoints()
        catFrame.__prettierDivider:SetPoint("TOPLEFT", catFrame, "TOPLEFT", 6, -20)
        catFrame.__prettierDivider:SetPoint("TOPRIGHT", catFrame, "TOPRIGHT", -6, -20)
        catFrame.__prettierDivider:Show()
    elseif catFrame.__prettierDivider then
        catFrame.__prettierDivider:Hide()
    end

    local finalHeight = math.abs(topStart) + (maxRowUsed * ROW_HEIGHT) + 6
    if visibleBtnCount == 0 then
        finalHeight = hasHeader and (HEADER_HEIGHT + 8) or 14
    end
    catFrame:SetHeight(finalHeight)
    catFrame.__prettier_settingWidth = false
    return finalHeight, visibleBtnCount, totalBtnCount
end

EqualizeDropDownCatFrames = function()
    equalizeScheduled = false
    local visibleCats = {}

    for i = 1, 25 do
        local f = _G["AtlasLootJournal-DropDown-CatFrame"..i]
        if f then
            allCatFrames[f] = true
            if f:IsShown() then
                visibleCats[#visibleCats + 1] = f
            end
        end
    end

    if #visibleCats == 0 then
        if megaMenuPanel then
            megaMenuPanel:Hide()
        end
        UpdateActiveDropDownButtonHighlight(nil)
        return
    end

    local parentFrame = visibleCats[1]:GetParent()
    local mainFrame = (_G.AtlasLootJournal and _G.AtlasLootJournal.GUI and _G.AtlasLootJournal.GUI.frame) or _G["AtlasLootJournal_GUI-Frame"]
    local curZoneKey = GetCurrentPlayerInstanceKey()

    local mega = GetOrCreateMegaMenuPanel(mainFrame)
    if mega.searchBoxFrame and mega.searchBoxFrame.placeholder then
        mega.searchBoxFrame.placeholder:SetText(Prettier.L.DropDownFilterPlaceholder or "Filter...")
    end

    -- Reset filter text if the Mega-Menu just opened for a different dropdown button
    if not mega:IsShown() or mega.__lastParent ~= parentFrame then
        mega.__lastParent = parentFrame
        currentFilterText = ""
        if mega.editBox then
            mega.editBox:SetText("")
            mega.editBox:ClearFocus()
        end
    end

    -- Anchor Mega-Menu strictly inside mainFrame (X=22 to X=-22 -> 876px wide, Y=-76 right below dropdown bar)
    mega:ClearAllPoints()
    if mainFrame then
        mega:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 22, -76)
        local mfWidth = mainFrame:GetWidth() or 920
        mega:SetWidth(mfWidth - 44)
    else
        mega:SetPoint("TOPLEFT", parentFrame, "BOTTOMLEFT", 0, -2)
        mega:SetWidth(MEGA_WIDTH)
    end
    mega:SetFrameStrata("TOOLTIP")
    mega:SetFrameLevel(90)

    -- Highlight the open dropdown button's background (no underline bar)
    UpdateActiveDropDownButtonHighlight(parentFrame)

    -- Determine active dropdown title & icon for Mega-Menu header
    local totalEntries = 0
    for _, cf in ipairs(visibleCats) do
        totalEntries = totalEntries + (cf.buttons and #cf.buttons or 0)
    end

    local ddTitle = (parentFrame and parentFrame.title and parentFrame.title:GetText()) or ""
    if ddTitle == "" and parentFrame and parentFrame.label then
        ddTitle = parentFrame.label:GetText() or ""
    end
    local headerIconTex = "Interface\\Icons\\INV_Misc_Map_01"
    if parentFrame and parentFrame.__prettierIcon and parentFrame.__prettierIcon:GetTexture() then
        headerIconTex = parentFrame.__prettierIcon:GetTexture()
    end
    mega.titleIcon:SetTexture(headerIconTex)
    mega.titleText:SetText(string.format("%s  |cff888888(%d)|r", ddTitle, totalEntries))

    local isModuleDropdown = (mainFrame and mainFrame.moduleSelect and parentFrame == mainFrame.moduleSelect.frame)
    if mega.searchBoxFrame then
        if isModuleDropdown then
            mega.searchBoxFrame:Hide()
        else
            mega.searchBoxFrame:Show()
        end
    end

    -- Calculate 3-Column Balanced Grid (or 5-Column Module Tile Grid) inside the Mega-Menu
    local usableWidth = (mega:GetWidth() or MEGA_WIDTH) - (MEGA_OUTER_PAD * 2)
    local col1Width = math.floor((usableWidth - (MEGA_COL_GAP * 2)) / 3)
    local col2SpanWidth = usableWidth - col1Width - MEGA_COL_GAP
    local halfWidth = math.floor((usableWidth - MEGA_COL_GAP) / 2)
    local cardTopY = -(MEGA_HEADER_HEIGHT + 6)
    local maxCardHeight = 0

    if #visibleCats == 1 and isModuleDropdown then
        -- First Dropdown ("Modul auswählen"): 5-Column RPG Feature Tile Grid with Artwork Banners!
        local cf = visibleCats[1]
        local h = LayoutModuleTilesCatFrame(cf, usableWidth)
        maxCardHeight = h
        cf:ClearAllPoints()
        cf:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD, cardTopY)
    elseif #visibleCats == 1 then
        -- Single Category (e.g. Factions, PvP):
        -- Span full Mega-Menu inner width and flow buttons into 3 balanced sub-columns!
        local cf = visibleCats[1]
        local subCols = (totalEntries >= 7) and 3 or ((totalEntries >= 4) and 2 or 1)
        local h = LayoutCatFrameInternal(cf, usableWidth, subCols, 1, curZoneKey)
        maxCardHeight = h
        cf:ClearAllPoints()
        cf:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD, cardTopY)
    elseif #visibleCats == 2 then
        -- Two Categories (e.g. Dungeons: OctoWoW Dungeons + Classic Dungeons, or Collections):
        local cf1 = visibleCats[1]
        local cf2 = visibleCats[2]
        local count1 = cf1.buttons and #cf1.buttons or 0
        local count2 = cf2.buttons and #cf2.buttons or 0

        if count2 > 12 and count1 <= 14 then
            -- Asymmetric 1 + 2 Column Split:
            -- Cat 1 (OctoWoW Dungeons) gets Column 1 (282px)
            -- Cat 2 (Classic Dungeons 25) gets Columns 2 & 3 (571px, 2 internal sub-columns of 13 + 12 rows!)
            local h1 = LayoutCatFrameInternal(cf1, col1Width, 1, 1, curZoneKey)
            local h2 = LayoutCatFrameInternal(cf2, col2SpanWidth, 2, 2, curZoneKey)
            maxCardHeight = math.max(h1, h2)
            cf1:SetHeight(maxCardHeight)
            cf2:SetHeight(maxCardHeight)

            cf1:ClearAllPoints()
            cf1:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD, cardTopY)

            cf2:ClearAllPoints()
            cf2:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD + col1Width + MEGA_COL_GAP, cardTopY)
        elseif count1 > 12 and count2 <= 14 then
            -- Cat 1 gets 2 columns, Cat 2 gets 1 column
            local h1 = LayoutCatFrameInternal(cf1, col2SpanWidth, 2, 1, curZoneKey)
            local h2 = LayoutCatFrameInternal(cf2, col1Width, 1, 3, curZoneKey)
            maxCardHeight = math.max(h1, h2)
            cf1:SetHeight(maxCardHeight)
            cf2:SetHeight(maxCardHeight)

            cf1:ClearAllPoints()
            cf1:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD, cardTopY)

            cf2:ClearAllPoints()
            cf2:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD + col2SpanWidth + MEGA_COL_GAP, cardTopY)
        else
            -- Both categories fit cleanly side-by-side in 2 equal halves
            local h1 = LayoutCatFrameInternal(cf1, halfWidth, (count1 > 13) and 2 or 1, 1, curZoneKey)
            local h2 = LayoutCatFrameInternal(cf2, halfWidth, (count2 > 13) and 2 or 1, 3, curZoneKey)
            maxCardHeight = math.max(h1, h2)
            cf1:SetHeight(maxCardHeight)
            cf2:SetHeight(maxCardHeight)

            cf1:ClearAllPoints()
            cf1:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD, cardTopY)

            cf2:ClearAllPoints()
            cf2:SetPoint("TOPLEFT", mega, "TOPLEFT", MEGA_OUTER_PAD + halfWidth + MEGA_COL_GAP, cardTopY)
        end
    else
        -- Three or More Categories (e.g. Raids: OctoWoW Raids | 20-Man Raids | 40-Man Raids):
        -- Place across 3 equal columns (282px each) inside the Mega-Menu!
        local colHeights = { 0, 0, 0 }
        local colBottomFrames = { nil, nil, nil }

        for idx, cf in ipairs(visibleCats) do
            local colIdx = ((idx - 1) % 3) + 1
            local h = LayoutCatFrameInternal(cf, col1Width, 1, colIdx, curZoneKey)
            cf:ClearAllPoints()
            if idx <= 3 then
                local xPos = MEGA_OUTER_PAD + (colIdx - 1) * (col1Width + MEGA_COL_GAP)
                cf:SetPoint("TOPLEFT", mega, "TOPLEFT", xPos, cardTopY)
                colHeights[colIdx] = h
                colBottomFrames[colIdx] = cf
            else
                -- Stack any 4th+ category into the shortest column
                local minCol = 1
                if colHeights[2] < colHeights[minCol] then minCol = 2 end
                if colHeights[3] < colHeights[minCol] then minCol = 3 end
                cf:SetPoint("TOPLEFT", colBottomFrames[minCol], "BOTTOMLEFT", 0, -4)
                colHeights[minCol] = colHeights[minCol] + h + 4
                colBottomFrames[minCol] = cf
            end
        end

        maxCardHeight = math.max(colHeights[1], colHeights[2], colHeights[3])
        if #visibleCats == 3 then
            for i = 1, 3 do
                visibleCats[i]:SetHeight(maxCardHeight)
            end
        end
    end

    mega:SetHeight(MEGA_HEADER_HEIGHT + 6 + maxCardHeight + MEGA_OUTER_PAD)
    mega:Show()
end

local function ScheduleEqualizeDropDownCatFrames()
    if equalizeScheduled then return end
    equalizeScheduled = true
    if C_Timer and C_Timer.After then
        C_Timer.After(0, EqualizeDropDownCatFrames)
    else
        EqualizeDropDownCatFrames()
    end
end

local function SkinCatFrame(frame)
    if not frame then return end
    allCatFrames[frame] = true

    if not frame.__isSkinnedByPrettier then
        frame.__isSkinnedByPrettier = true
        frame.__prettier_naturalWidth = frame:GetWidth()

        Utils.SetInsetBackdrop(frame, POPUP_BG_COLOR, Colors.Border)

        if not frame.__prettier_WidthHooked then
            frame.__prettier_WidthHooked = true
            hooksecurefunc(frame, "SetWidth", function(self, width)
                if self.__prettier_settingWidth then return end
                self.__prettier_naturalWidth = width
                if self:IsShown() then
                    ScheduleEqualizeDropDownCatFrames()
                end
            end)
        end

        if not frame.__prettier_Color_Hooked then
            frame.__prettier_Color_Hooked = true
            hooksecurefunc(frame, "SetBackdropColor", function(self)
                if not self.__prettier_settingColor then
                    SetLockedBackdropColor(self, POPUP_BG_COLOR)
                end
            end)
        end

        if not frame.__prettier_Border_Hooked then
            frame.__prettier_Border_Hooked = true
            hooksecurefunc(frame, "SetBackdropBorderColor", function(self)
                if not self.__prettier_settingBorder then
                    SetLockedBorderColor(self, Colors.Border)
                end
            end)
        end

        frame:HookScript("OnShow", function(self)
            SetLockedBackdropColor(self, POPUP_BG_COLOR)
            SetLockedBorderColor(self, Colors.Border)
            EqualizeDropDownCatFrames()
            ScheduleEqualizeDropDownCatFrames()
        end)

        frame:HookScript("OnHide", function()
            ScheduleEqualizeDropDownCatFrames()
        end)
    end

    Utils.SetInsetBackdrop(frame, POPUP_BG_COLOR, Colors.Border)
    SetLockedBackdropColor(frame, POPUP_BG_COLOR)
    SetLockedBorderColor(frame, Colors.Border)
end

local function SkinDropDownButton(btn)
    if not btn then return end
    if not btn.__isSkinnedByPrettier then
        btn.__isSkinnedByPrettier = true
        btn:SetHighlightTexture(Media.BLANK)
    end
    local hl = btn:GetHighlightTexture()
    if hl then
        hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.14)
    end
end

-- Hook CreateFrame globally with fast plain-text prefix filter
if not Prettier.__CreateFrame_Hooked then
    Prettier.__CreateFrame_Hooked = true
    hooksecurefunc("CreateFrame", function(frameType, name)
        if name and type(name) == "string" and string.find(name, "AtlasLootJournal-DropDown-", 1, true) then
            if string.find(name, "AtlasLootJournal-DropDown-CatFrame", 1, true) then
                local frame = _G[name]
                if frame then
                    SkinCatFrame(frame)
                end
            elseif string.find(name, "AtlasLootJournal-DropDown-Button", 1, true) then
                local btn = _G[name]
                if btn then
                    SkinDropDownButton(btn)
                end
            end
        end
    end)
end

local function SkinDropDownWidget(dd, isModule, isRaidWidget)
    if not dd or not dd.frame then return end

    local frame = dd.frame
    if not frame.__isSkinnedByPrettier then
        frame.__isSkinnedByPrettier = true

        Utils.SetInsetBackdrop(frame, Colors.Element, Colors.Border)

        if not frame.__prettier_BackdropColor_Hooked then
            frame.__prettier_BackdropColor_Hooked = true
            hooksecurefunc(frame, "SetBackdropColor", function(self)
                if not self.__prettier_settingColor then
                    SetLockedBackdropColor(self, self.__prettier_isOpenActive and Colors.ElementActive or Colors.Element)
                end
            end)
        end

        if not frame.__prettier_BorderColor_Hooked then
            frame.__prettier_BorderColor_Hooked = true
            hooksecurefunc(frame, "SetBackdropBorderColor", function(self)
                if not self.__prettier_settingBorder then
                    SetLockedBorderColor(self, self.__prettier_isOpenActive and Colors.BorderLight or Colors.Border)
                end
            end)
        end

        SetLockedBackdropColor(frame, Colors.Element)
        SetLockedBorderColor(frame, Colors.Border)

        if not dd.__prettier_SetSelected_Hooked then
            dd.__prettier_SetSelected_Hooked = true
            hooksecurefunc(dd, "SetSelected", function(self, id)
                if self.frame then
                    SetLockedBackdropColor(self.frame, self.frame.__prettier_isOpenActive and Colors.ElementActive or Colors.Element)
                    SetLockedBorderColor(self.frame, self.frame.__prettier_isOpenActive and Colors.BorderLight or Colors.Border)
                    local rawTxt = self.frame.label and self.frame.label:GetText() or ""
                    UpdateClosedDropDownVisuals(self, id, rawTxt, false, isRaidWidget)
                end
            end)
        end

        local arrow = frame.button
        if arrow then
            arrow:ClearAllPoints()
            arrow:SetPoint("RIGHT", frame, "RIGHT", 1, 0)
            arrow:SetSize(24, 24)

            arrow:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
            arrow:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
            arrow:SetDisabledTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Disabled")
            arrow:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight")

            local nt = arrow:GetNormalTexture()
            if nt then nt:SetAlpha(1) end
            local pt = arrow:GetPushedTexture()
            if pt then pt:SetAlpha(1) end

            if arrow.__chevron then
                arrow.__chevron:SetText("")
                arrow.__chevron:Hide()
            end
            if arrow.__arrowBg then
                arrow.__arrowBg:Hide()
            end
            if arrow.__prettierBorders then
                for _, l in pairs(arrow.__prettierBorders) do l:Hide() end
            end

            arrow:HookScript("OnClick", function()
                EqualizeDropDownCatFrames()
                ScheduleEqualizeDropDownCatFrames()
                if Prettier.HookDropDownMenuPopups then
                    Prettier:HookDropDownMenuPopups()
                end
            end)
        end

        frame:HookScript("OnEnter", function(self)
            SetLockedBackdropColor(self, self.__prettier_isOpenActive and Colors.ElementActive or Colors.ElementHover)
            SetLockedBorderColor(self, Colors.BorderLight)
        end)
        frame:HookScript("OnLeave", function(self)
            SetLockedBackdropColor(self, self.__prettier_isOpenActive and Colors.ElementActive or Colors.Element)
            SetLockedBorderColor(self, self.__prettier_isOpenActive and Colors.BorderLight or Colors.Border)
        end)
        frame:HookScript("OnClick", function()
            EqualizeDropDownCatFrames()
            ScheduleEqualizeDropDownCatFrames()
            if Prettier.HookDropDownMenuPopups then
                Prettier:HookDropDownMenuPopups()
            end
        end)
        if dd.Toggle then
            hooksecurefunc(dd, "Toggle", function()
                EqualizeDropDownCatFrames()
                ScheduleEqualizeDropDownCatFrames()
                if Prettier.HookDropDownMenuPopups then
                    Prettier:HookDropDownMenuPopups()
                end
            end)
        end
    end

    Utils.SetInsetBackdrop(frame, frame.__prettier_isOpenActive and Colors.ElementActive or Colors.Element, frame.__prettier_isOpenActive and Colors.BorderLight or Colors.Border)
    SetLockedBackdropColor(frame, frame.__prettier_isOpenActive and Colors.ElementActive or Colors.Element)
    SetLockedBorderColor(frame, frame.__prettier_isOpenActive and Colors.BorderLight or Colors.Border)

    if frame.__prettierIcon then
        frame.__prettierIconBorder = Utils.ApplyIconBorder(frame.__prettierIcon, frame.__prettierIconBorder, 16)
    end
    if frame.title then
        frame.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
end

local function GetRaidTitle()
    return Prettier.L.Raids
end

local function GetDungeonTitle()
    return Prettier.L.Dungeons
end

local function EnrichCategoryEntries(catTab, isRaid)
    if not catTab then return end
    for j = 1, #catTab do
        local entry = catTab[j]
        if entry and entry.id then
            entry.icon = entry.icon or GetEntryIcon(entry.id, isRaid)
        end
    end
end

local function GetRaidCategoryPriority(catName)
    if not catName then return 99 end
    local lower = string.lower(catName)
    if string.find(lower, "octowow", 1, true) then
        return 1
    elseif string.find(lower, "20", 1, true) then
        return 2
    elseif string.find(lower, "40", 1, true) then
        return 3
    end
    return 4
end

local function FilterCategories(data)
    if not data then return nil, nil end
    local dungeonData = {}
    local raidData = {}

    for i = 1, #data do
        local catTab = data[i]
        if catTab.info then
            catTab.info.bgColor = POPUP_BG_COLOR
        end

        local catName = (catTab and catTab.info and catTab.info.name) or ""
        if IsRaidCategoryName(catName) then
            EnrichCategoryEntries(catTab, true)
            raidData[#raidData + 1] = catTab
        else
            EnrichCategoryEntries(catTab, false)
            dungeonData[#dungeonData + 1] = catTab
        end
    end

    -- Sort Raid categories logically: OctoWoW Raids (Col 1) -> 20-Man Raids (Col 2) -> 40-Man Raids (Col 3)
    if #raidData > 1 then
        table.sort(raidData, function(a, b)
            local nameA = (a and a.info and a.info.name) or ""
            local nameB = (b and b.info and b.info.name) or ""
            return GetRaidCategoryPriority(nameA) < GetRaidCategoryPriority(nameB)
        end)
    end

    return dungeonData, raidData
end

local function FindEntry(catList, id)
    if not catList or not id then return nil end
    for _, cat in ipairs(catList) do
        for _, entry in ipairs(cat) do
            if entry.id == id or tostring(entry.id) == tostring(id) then
                return entry
            end
        end
    end
    return nil
end

function Prettier:RefreshDropDownHeaders()
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end

    for _, dd in ipairs({ mainFrame.moduleSelect, mainFrame.subCatSelect, mainFrame.raidSelect }) do
        if dd and dd.frame and dd.frame.title then
            dd.frame.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    end

    if mainFrame.moduleSelect and mainFrame.moduleSelect.selectedId then
        local entry = FindEntry(mainFrame.moduleSelect.data, mainFrame.moduleSelect.selectedId)
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, mainFrame.moduleSelect.selectedId, entry and entry.name, false, false)
    end
    if mainFrame.subCatSelect then
        local selId = mainFrame.subCatSelect.selectedId
        if selId then
            local entry = FindEntry(mainFrame.subCatSelect.__prettier_currentDungeons or mainFrame.subCatSelect.data, selId)
            UpdateClosedDropDownVisuals(mainFrame.subCatSelect, selId, entry and entry.name, false, false)
        else
            UpdateClosedDropDownVisuals(mainFrame.subCatSelect, nil, GetDungeonTitle(), true, false)
        end
    end
    if mainFrame.raidSelect and mainFrame.raidSelect.frame and mainFrame.raidSelect.frame:IsShown() then
        local selId = mainFrame.raidSelect.selectedId
        if selId then
            local entry = FindEntry(mainFrame.subCatSelect and mainFrame.subCatSelect.__prettier_currentRaids, selId)
            UpdateClosedDropDownVisuals(mainFrame.raidSelect, selId, entry and entry.name, false, true)
        else
            UpdateClosedDropDownVisuals(mainFrame.raidSelect, nil, GetRaidTitle(), true, true)
        end
    end
end

local function BuildLevelZonesSubCatData()
    local effLoc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    local isDE = (effLoc == "deDE")
    local ZL = (Prettier.LevelZones and Prettier.LevelZones.ZL) or {}
    return {
        {
            info = {
                name = Prettier.L.LevelZones or (isDE and "Levelgebiete" or "Leveling Zones"),
                bgColor = POPUP_BG_COLOR,
            },
            {
                id = "zones",
                name = isDE and "Zonen (Östliche Königreiche & Kalimdor)" or ((ZL.TAB_ZONES or "Zones") .. " (" .. (ZL.EASTERN_KINGDOMS or "Eastern Kingdoms") .. " & " .. (ZL.KALIMDOR or "Kalimdor") .. ")"),
                tt_title = ZL.TAB_ZONES or (isDE and "Zonen" or "Zones"),
                tt_text = isDE and "Alle 44 Levelgebiete in den Östlichen Königreichen und Kalimdor (inkl. OctoWoW-Zonen)." or "All 44 leveling zones in Eastern Kingdoms and Kalimdor (including OctoWoW zones).",
                icon = "Interface\\Icons\\INV_Misc_Map02",
            },
            {
                id = "dungeons",
                name = isDE and "Instanzen (Dungeons & Schlachtzüge)" or ((ZL.TAB_DUNGEONS or "Instances") .. " (Dungeons & Raids)"),
                tt_title = ZL.TAB_DUNGEONS or (isDE and "Instanzen" or "Instances"),
                tt_text = isDE and "Alle 31 Dungeons (5-10er) und 9 Schlachtzüge mit Eingangs-Koordinaten, Quests & direkter Beute-Vorschau." or "All 31 Dungeons (5-10 player) and 9 Raids with entrance coordinates, quests & direct loot preview.",
                icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
            },
            {
                id = "pvp",
                name = isDE and "PvP (Schlachtfelder)" or ((ZL.TAB_PVP or "PvP") .. " (" .. (ZL.UNIT_PVP or "Battlegrounds") .. ")"),
                tt_title = ZL.PVP_TITLE or (isDE and "Schlachtfelder & PvP" or "Battlegrounds & PvP"),
                tt_text = isDE and "Warsongschlucht, Arathibecken, Alteractal und Darkspear-Inseln." or "Warsong Gulch, Arathi Basin, Alterac Valley, and Darkspear Islands.",
                icon = "Interface\\Icons\\INV_Sword_39",
            },
        },
    }
end

function Prettier:SyncLevelZonesSubDropDown(activeCat)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.subCatSelect then return end
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect

    local catKey = activeCat or (Prettier.LevelZones and Prettier.LevelZones.selectedCategory) or "zones"
    local lzData = BuildLevelZonesSubCatData()

    subCatSelect.__prettier_currentDungeons = nil
    subCatSelect.__prettier_currentRaids = nil

    if subCatSelect.__prettier_origSetData then
        subCatSelect.__prettier_origSetData(subCatSelect, lzData, nil)
    end
    subCatSelect.selectedId = catKey
    subCatSelect:SetTitle(Prettier.L.LevelZones or "Leveling Zones")

    local selEntry = FindEntry(lzData, catKey)
    if selEntry then
        UpdateClosedDropDownVisuals(subCatSelect, catKey, selEntry.name, false, false)
    end

    if raidSelect and raidSelect.origSetData then
        raidSelect.origSetData(raidSelect, nil)
    end
    if raidSelect and raidSelect.frame then
        raidSelect.frame:Hide()
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect.selectedId = "AtlasLootJournal_LevelZones"
        local modEntry = FindEntry(mainFrame.moduleSelect.data, "AtlasLootJournal_LevelZones")
        local modLabel = Prettier.L.LevelZones or (modEntry and modEntry.name) or "Leveling Zones"
        if modEntry then modEntry.name = modLabel end
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, "AtlasLootJournal_LevelZones", modLabel, false, false)
    end
end

local function BuildResourcesSubCatData()
    local RL = Prettier.ResourceLocales or {}
    return {
        {
            info = {
                name = RL.HEADER_RESOURCES_TITLE or "Resources & Materials",
                bgColor = POPUP_BG_COLOR,
            },
            {
                id = "mining",
                name = RL.DD_MINING_NAME or "Mining (Ores & Stone)",
                tt_title = RL.TAB_MINING or "Mining",
                tt_text = RL.DD_MINING_DESC or "",
                icon = "Interface\\Icons\\Trade_Mining",
            },
            {
                id = "herbalism",
                name = RL.DD_HERBALISM_NAME or "Herbalism (Herbs & Lotus)",
                tt_title = RL.TAB_HERBALISM or "Herbalism",
                tt_text = RL.DD_HERBALISM_DESC or "",
                icon = "Interface\\Icons\\Trade_Herbalism",
            },
            {
                id = "skinning",
                name = RL.DD_SKINNING_NAME or "Skinning (Leather, Hides & Scales)",
                tt_title = RL.TAB_SKINNING or "Skinning",
                tt_text = RL.DD_SKINNING_DESC or "",
                icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
            },
            {
                id = "fishing",
                name = RL.DD_FISHING_NAME or "Fishing (Fish, Eels & Squid)",
                tt_title = RL.TAB_FISHING or "Fishing",
                tt_text = RL.DD_FISHING_DESC or "",
                icon = "Interface\\Icons\\Trade_Fishing",
            },
            {
                id = "materials",
                name = RL.DD_MATERIALS_NAME or "Cloth & Crafting Materials",
                tt_title = RL.TAB_MATERIALS or "Materials",
                tt_text = RL.DD_MATERIALS_DESC or "",
                icon = "Interface\\Icons\\INV_Fabric_PurpleFire_01",
            },
        },
    }
end

function Prettier:SyncResourcesSubDropDown(activeCat)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.subCatSelect then return end
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect

    local catKey = activeCat or (Prettier.Resources and Prettier.Resources.selectedCategory) or "mining"
    local resData = BuildResourcesSubCatData()

    subCatSelect.__prettier_currentDungeons = nil
    subCatSelect.__prettier_currentRaids = nil

    if subCatSelect.__prettier_origSetData then
        subCatSelect.__prettier_origSetData(subCatSelect, resData, nil)
    end
    subCatSelect.selectedId = catKey
    subCatSelect:SetTitle(Prettier.L.Resources or "Resources")

    local selEntry = FindEntry(resData, catKey)
    if selEntry then
        UpdateClosedDropDownVisuals(subCatSelect, catKey, selEntry.name, false, false)
    end

    if raidSelect and raidSelect.origSetData then
        raidSelect.origSetData(raidSelect, nil)
    end
    if raidSelect and raidSelect.frame then
        raidSelect.frame:Hide()
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect.selectedId = "AtlasLootJournal_Resources"
        local modEntry = FindEntry(mainFrame.moduleSelect.data, "AtlasLootJournal_Resources")
        local modLabel = Prettier.L.Resources or (modEntry and modEntry.name) or "Resources"
        if modEntry then modEntry.name = modLabel end
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, "AtlasLootJournal_Resources", modLabel, false, false)
    end
end

local function BuildTrainersSubCatData()
    local TL = Prettier.TrainerLocales or {}
    return {
        {
            info = {
                name = TL.MODULE_TITLE or "Trainers & Services",
                bgColor = POPUP_BG_COLOR,
            },
            {
                id = "gathering",
                name = TL.TAB_GATHERING or "Gathering Professions",
                tt_title = TL.TAB_GATHERING or "Gathering",
                tt_text = TL.MODULE_SUBTITLE or "",
                icon = "Interface\\Icons\\Trade_Mining",
            },
            {
                id = "crafting",
                name = TL.TAB_CRAFTING or "Crafting & Secondary Professions",
                tt_title = TL.TAB_CRAFTING or "Crafting",
                tt_text = TL.MODULE_SUBTITLE or "",
                icon = "Interface\\Icons\\Trade_BlackSmithing",
            },
            {
                id = "classes",
                name = TL.TAB_CLASSES or "Class Trainers & Weapon Masters",
                tt_title = TL.TAB_CLASSES or "Class Trainers",
                tt_text = TL.MODULE_SUBTITLE or "",
                icon = "Interface\\Icons\\INV_Misc_Book_09",
            },
            {
                id = "services",
                name = TL.TAB_SERVICES or "Riding, Portals, Pets & City Services",
                tt_title = TL.TAB_SERVICES or "Riding & Services",
                tt_text = TL.MODULE_SUBTITLE or "",
                icon = "Interface\\Icons\\Ability_Mount_RidingHorse",
            },
            {
                id = "specializations",
                name = (Prettier.SpecializationData and Prettier.SpecializationData:GetLabel("TAB_FULL")) or TL.TAB_SPECIALIZATIONS or "Profession Specializations",
                tt_title = (Prettier.SpecializationData and Prettier.SpecializationData:GetLabel("TAB_FULL")) or "Specializations",
                tt_text = (Prettier.SpecializationData and Prettier.SpecializationData:GetLabel("TAB_DESC")) or "",
                icon = "Interface\\Icons\\INV_Misc_ArmorKit_17",
            },
        },
    }
end

function Prettier:SyncTrainersSubDropDown(activeCat)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.subCatSelect then return end
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect

    local catKey = activeCat or (Prettier.Trainers and Prettier.Trainers.activeCategory) or "gathering"
    local trnData = BuildTrainersSubCatData()

    subCatSelect.__prettier_currentDungeons = nil
    subCatSelect.__prettier_currentRaids = nil

    if subCatSelect.__prettier_origSetData then
        subCatSelect.__prettier_origSetData(subCatSelect, trnData, nil)
    end
    subCatSelect.selectedId = catKey
    subCatSelect:SetTitle(Prettier.L.Trainers or "Trainers & Services")

    local selEntry = FindEntry(trnData, catKey)
    if selEntry then
        UpdateClosedDropDownVisuals(subCatSelect, catKey, selEntry.name, false, false)
    end

    if raidSelect and raidSelect.origSetData then
        raidSelect.origSetData(raidSelect, nil)
    end
    if raidSelect and raidSelect.frame then
        raidSelect.frame:Hide()
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect.selectedId = "AtlasLootJournal_Trainers"
        local modEntry = FindEntry(mainFrame.moduleSelect.data, "AtlasLootJournal_Trainers")
        local modLabel = Prettier.L.Trainers or (modEntry and modEntry.name) or "Trainers & Services"
        if modEntry then modEntry.name = modLabel end
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, "AtlasLootJournal_Trainers", modLabel, false, false)
    end
end

local function BuildVendorsSubCatData()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or "enUS"
    if loc == "enGB" then loc = "enUS" end
    if loc == "esMX" then loc = "esES" end
    local VL = (Prettier.VendorLocales and (Prettier.VendorLocales[loc] or Prettier.VendorLocales["enUS"] or Prettier.VendorLocales["deDE"])) or {}
    return {
        [1] = {
            info = {
                name = VL.ModuleTitle or Prettier.L.Vendors or "Vendors",
                bgColor = POPUP_BG_COLOR,
            },
            {
                id = "all",
                name = VL.CatAll or "All Goods",
                tt_title = VL.CatAll or "All Goods",
                tt_text = VL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Coin_01",
            },
            {
                id = "crafting",
                name = VL.CatCrafting or "Trade Goods & Tools",
                tt_title = VL.CatCrafting or "Trade Goods & Tools",
                tt_text = VL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\Trade_BlackSmithing",
            },
            {
                id = "cooking_fishing",
                name = VL.CatCookingFishing or "Cooking & Fishing",
                tt_title = VL.CatCookingFishing or "Cooking & Fishing",
                tt_text = VL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Food_15",
            },
            {
                id = "reagents",
                name = VL.CatReagents or "Class & Poisons",
                tt_title = VL.CatReagents or "Class & Poisons",
                tt_text = VL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Dust_02",
            },
            {
                id = "ammo_emblems",
                name = VL.CatAmmoEmblems or "Ammo & Emblems",
                tt_title = VL.CatAmmoEmblems or "Ammo & Emblems",
                tt_text = VL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Ammo_Arrow_02",
            },
        },
    }
end

function Prettier:SyncVendorsSubDropDown(activeCat)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.subCatSelect then return end
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect

    local catKey = activeCat or (Prettier.Vendors and Prettier.Vendors.activeCategory) or "all"
    local vndData = BuildVendorsSubCatData()

    subCatSelect.__prettier_currentDungeons = nil
    subCatSelect.__prettier_currentRaids = nil

    if subCatSelect.__prettier_origSetData then
        subCatSelect.__prettier_origSetData(subCatSelect, vndData, nil)
    end
    subCatSelect.selectedId = catKey
    subCatSelect:SetTitle(Prettier.L.Vendors or "Vendors")

    local selEntry = FindEntry(vndData, catKey)
    if selEntry then
        UpdateClosedDropDownVisuals(subCatSelect, catKey, selEntry.name, false, false)
    end

    if raidSelect and raidSelect.origSetData then
        raidSelect.origSetData(raidSelect, nil)
    end
    if raidSelect and raidSelect.frame then
        raidSelect.frame:Hide()
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect.selectedId = "AtlasLootJournal_Vendors"
        local modEntry = FindEntry(mainFrame.moduleSelect.data, "AtlasLootJournal_Vendors")
        local modLabel = Prettier.L.Vendors or (modEntry and modEntry.name) or "Vendors"
        if modEntry then modEntry.name = modLabel end
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, "AtlasLootJournal_Vendors", modLabel, false, false)
    end
end

local function BuildGearSearchSubCatData()
    local gs = Prettier.GearSearch
    local order = (gs and gs.GetSubDropDownOrder and gs:GetSubDropDownOrder()) or { "ALL" }
    local cat = {
        info = {
            name = Prettier.L.GearSearch or "Gear Search",
            bgColor = { 0.85, 0.70, 0.25, 1 },
        }
    }
    for _, slotKey in ipairs(order) do
        local label = (gs and gs.GetSlotLabel and gs:GetSlotLabel(slotKey)) or slotKey
        cat[#cat + 1] = {
            id = slotKey,
            name = label,
            tt_title = label,
        }
    end
    return { cat }
end

function Prettier:SyncGearSearchSubDropDown(activeSlot)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.subCatSelect then return end
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect

    local slotKey = activeSlot or (Prettier.GearSearch and Prettier.GearSearch.selectedSlot) or "ALL"
    local gsData = BuildGearSearchSubCatData()

    subCatSelect.__prettier_currentDungeons = nil
    subCatSelect.__prettier_currentRaids = nil

    if subCatSelect.__prettier_origSetData then
        subCatSelect.__prettier_origSetData(subCatSelect, gsData, nil)
    end
    subCatSelect.selectedId = slotKey
    subCatSelect:SetTitle(Prettier.L.GearSearch or "Gear Search")

    local selEntry = FindEntry(gsData, slotKey)
    if selEntry then
        UpdateClosedDropDownVisuals(subCatSelect, slotKey, selEntry.name, false, false)
    end

    if raidSelect and raidSelect.origSetData then
        raidSelect.origSetData(raidSelect, nil)
    end
    if raidSelect and raidSelect.frame then
        raidSelect.frame:Hide()
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect.selectedId = "AtlasLootJournal_GearSearch"
        local modEntry = FindEntry(mainFrame.moduleSelect.data, "AtlasLootJournal_GearSearch")
        local modLabel = Prettier.L.GearSearch or (modEntry and modEntry.name) or "Gear Search"
        if modEntry then modEntry.name = modLabel end
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, "AtlasLootJournal_GearSearch", modLabel, false, false)
    end
end

local function BuildQuestsSubCatData()
    local qb = Prettier.QuestBrowser
    local QL = (qb and qb.GetLocaleTable and qb:GetLocaleTable()) or {}
    return {
        {
            info = {
                name = Prettier.L.QuestBrowser or QL.ModuleTitle or "Quests",
                bgColor = { 0.85, 0.70, 0.25, 1 },
            },
            {
                id = "all",
                name = QL.CatAll or "All",
                tt_title = QL.CatAll or "All",
                tt_text = QL.ModuleSubtitle or "",
                icon = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga",
            },
            {
                id = "dungeons",
                name = QL.CatDungeons or "Dungeons",
                tt_title = QL.CatDungeons or "Dungeons",
                tt_text = QL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Key_03",
            },
            {
                id = "forever",
                name = QL.CatForever or "OctoWoW",
                tt_title = QL.CatForever or "OctoWoW",
                tt_text = QL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Gem_Sapphire_02",
            },
            {
                id = "raids",
                name = QL.CatRaids or "Raids",
                tt_title = QL.CatRaids or "Raids",
                tt_text = QL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
            },
            {
                id = "in_log",
                name = QL.CatInLog or "In Log",
                tt_title = QL.CatInLog or "In Log",
                tt_text = QL.ModuleSubtitle or "",
                icon = "Interface\\Icons\\INV_Misc_Book_08",
            },
        },
    }
end

function Prettier:SyncQuestsSubDropDown(activeCat)
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame or not mainFrame.subCatSelect then return end
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect

    local catKey = activeCat or (Prettier.QuestBrowser and Prettier.QuestBrowser.activeCategory) or "all"
    local qData = BuildQuestsSubCatData()

    subCatSelect.__prettier_currentDungeons = nil
    subCatSelect.__prettier_currentRaids = nil

    if subCatSelect.__prettier_origSetData then
        subCatSelect.__prettier_origSetData(subCatSelect, qData, nil)
    end
    subCatSelect.selectedId = catKey
    subCatSelect:SetTitle(Prettier.L.QuestBrowser or "Quests")

    local selEntry = FindEntry(qData, catKey)
    if selEntry then
        UpdateClosedDropDownVisuals(subCatSelect, catKey, selEntry.name, false, false)
    end

    if raidSelect and raidSelect.origSetData then
        raidSelect.origSetData(raidSelect, nil)
    end
    if raidSelect and raidSelect.frame then
        raidSelect.frame:Hide()
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect.selectedId = "AtlasLootJournal_Quests"
        local modEntry = FindEntry(mainFrame.moduleSelect.data, "AtlasLootJournal_Quests")
        local modLabel = Prettier.L.QuestBrowser or (modEntry and modEntry.name) or "Quests"
        if modEntry then modEntry.name = modLabel end
        UpdateClosedDropDownVisuals(mainFrame.moduleSelect, "AtlasLootJournal_Quests", modLabel, false, false)
    end
end

function Prettier:RefreshDropDownsLocale()
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end
    local AL = AtlasLoot.Locales

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect:SetTitle(AL["Select Module"])
        local mData = mainFrame.moduleSelect.data
        if mData then
            if mData[1] and mData[1].info then
                mData[1].info.name = AL["Modules"]
            end
            local modLabelMap = {
                ["AtlasLootJournal_DungeonsAndRaids"] = AL["Dungeons and Raids"],
                ["AtlasLootJournal_Crafting"]         = AL["Crafting"],
                ["AtlasLootJournal_Factions"]         = AL["Factions"],
                ["AtlasLootJournal_PvP"]              = AL["PvP"],
                ["AtlasLootJournal_Collections"]      = AL["Collections"],
                ["AtlasLootJournal_CommerceAuthority"] = Prettier.L.CommerceAuthority or AL["Commerce Authority"],
                ["AtlasLootJournal_LevelZones"]       = Prettier.L.LevelZones,
                ["AtlasLootJournal_Resources"]        = Prettier.L.Resources,
                ["AtlasLootJournal_Trainers"]         = Prettier.L.Trainers,
                ["AtlasLootJournal_Vendors"]          = Prettier.L.Vendors,
                ["AtlasLootJournal_GearSearch"]       = Prettier.L.GearSearch,
                ["AtlasLootJournal_Quests"]           = Prettier.L.QuestBrowser,
            }
            local modSubMap = {
                ["AtlasLootJournal_DungeonsAndRaids"] = AL["Notes-DungeonsAndRaids"] or Prettier.L.ModuleSubDungeons,
                ["AtlasLootJournal_Crafting"]         = AL["Notes-Crafting"] or Prettier.L.ModuleSubCrafting,
                ["AtlasLootJournal_Factions"]         = AL["Notes-Factions"] or Prettier.L.ModuleSubFactions,
                ["AtlasLootJournal_PvP"]              = AL["Notes-PvP"] or Prettier.L.ModuleSubPvP,
                ["AtlasLootJournal_Collections"]      = AL["Notes-Collections"] or Prettier.L.ModuleSubCollections,
                ["AtlasLootJournal_CommerceAuthority"] = AL["Notes-ConsumablesGuide"] or Prettier.L.ModuleSubCommerceAuthority,
                ["AtlasLootJournal_LevelZones"]       = Prettier.L.ModuleSubLevelZones,
                ["AtlasLootJournal_Resources"]        = Prettier.L.ModuleSubResources,
                ["AtlasLootJournal_Trainers"]         = Prettier.L.ModuleSubTrainers,
                ["AtlasLootJournal_Vendors"]          = Prettier.L.ModuleSubVendors,
                ["AtlasLootJournal_GearSearch"]       = Prettier.L.ModuleSubGearSearch,
                ["AtlasLootJournal_Quests"]           = Prettier.L.ModuleSubQuests,
            }
            for _, cat in ipairs(mData) do
                for _, entry in ipairs(cat) do
                    if entry.id and modLabelMap[entry.id] then
                        entry.name = modLabelMap[entry.id]
                        entry.tt_title = modLabelMap[entry.id]
                        if modSubMap[entry.id] then
                            entry.tt_text = modSubMap[entry.id]
                        end
                    end
                end
            end
        end
    end

    if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
        self:SyncLevelZonesSubDropDown()
    elseif Prettier.Resources and Prettier.Resources:IsShown() then
        self:SyncResourcesSubDropDown()
    elseif Prettier.Trainers and Prettier.Trainers:IsShown() then
        self:SyncTrainersSubDropDown()
    elseif Prettier.Vendors and Prettier.Vendors:IsShown() then
        self:SyncVendorsSubDropDown()
    elseif Prettier.GearSearch and Prettier.GearSearch:IsShown() then
        Prettier.GearSearch:RefreshLocale()
        self:SyncGearSearchSubDropDown()
    elseif Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown() then
        Prettier.QuestBrowser:RefreshLocale()
        self:SyncQuestsSubDropDown()
    else
        local sel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
        local curMod = (sel and sel[1]) or (mainFrame.moduleSelect and mainFrame.moduleSelect.selectedId)
        local prevSubCat = sel and sel[2]
        local prevBoss = sel and sel[3]
        local prevDiff = sel and sel[4]
        local prevPage = sel and sel[5]
        if curMod and mainFrame.moduleSelect and mainFrame.moduleSelect.__prettier_origButtonClick then
            mainFrame.moduleSelect.__prettier_origButtonClick(mainFrame.moduleSelect, curMod)
            if sel and prevSubCat and sel[2] == prevSubCat then
                if prevBoss and prevBoss > 0 then
                    local moduleData = AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
                    local bossEntry = moduleData and moduleData[prevSubCat] and moduleData[prevSubCat].items and moduleData[prevSubCat].items[prevBoss]
                    if bossEntry then
                        if bossEntry.ExtraList and mainFrame.extra and mainFrame.extra.SetSelected then
                            mainFrame.extra:SetSelected(prevBoss)
                        elseif mainFrame.boss and mainFrame.boss.SetSelected then
                            mainFrame.boss:SetSelected(prevBoss)
                        end
                    end
                end
                if prevDiff and mainFrame.difficulty and mainFrame.difficulty.SetSelected then
                    mainFrame.difficulty:SetSelected(prevDiff)
                end
                if prevPage then
                    sel[5] = prevPage
                end
            end
        end
    end
    if Prettier.HomePage and Prettier.HomePage.RefreshLocale then
        Prettier.HomePage:RefreshLocale()
    end
    self:RefreshDropDownHeaders()
    if self.ApplyBossSearchBadges then
        self:ApplyBossSearchBadges()
    end
end

local function SetupCategorySplitting(mainFrame)
    local moduleSelect = mainFrame.moduleSelect
    local subCatSelect = mainFrame.subCatSelect
    local raidSelect = mainFrame.raidSelect
    if not subCatSelect or not raidSelect then return end

    if moduleSelect and moduleSelect.ButtonOnClick and not moduleSelect.__prettier_origButtonClick then
        moduleSelect.__prettier_origButtonClick = moduleSelect.ButtonOnClick
        moduleSelect:SetButtonOnClick(function(self, id, arg, userClick)
            if Prettier.HomePage and Prettier.HomePage:IsShown() then
                Prettier.HomePage:Hide()
            end
            if mainFrame and not mainFrame:IsShown() then
                Prettier.__suppressHomePageUntil = (GetTime and GetTime() or 0) + 0.15
            end
            if userClick and Prettier.ClearNavHistory then
                Prettier:ClearNavHistory()
            end
            if id == "AtlasLootJournal_LevelZones" then
                if Prettier.Resources and Prettier.Resources:IsShown() then
                    Prettier.Resources:Hide()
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
                if Prettier.LevelZones then
                    Prettier.LevelZones:Show()
                end
                Prettier:SyncLevelZonesSubDropDown()
                return
            elseif id == "AtlasLootJournal_Resources" then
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
                if Prettier.Resources then
                    Prettier.Resources:Show()
                end
                Prettier:SyncResourcesSubDropDown()
                return
            elseif id == "AtlasLootJournal_Trainers" then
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
                if Prettier.Trainers then
                    Prettier.Trainers:Show()
                end
                Prettier:SyncTrainersSubDropDown()
                return
            elseif id == "AtlasLootJournal_Vendors" then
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
                if Prettier.Vendors then
                    Prettier.Vendors:Show()
                end
                Prettier:SyncVendorsSubDropDown()
                return
            elseif id == "AtlasLootJournal_GearSearch" then
                if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
                    Prettier.LevelZones:Hide()
                end
                if Prettier.Resources and Prettier.Resources:IsShown() then
                    Prettier.Resources:Hide()
                end
                if Prettier.Trainers and Prettier.Trainers:IsShown() then
                    Prettier.Trainers:Hide()
                end
                if Prettier.Vendors and Prettier.Vendors:IsShown() then
                    Prettier.Vendors:Hide()
                end
                if Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown() then
                    Prettier.QuestBrowser:Hide()
                end
                if Prettier.GearSearch then
                    Prettier.GearSearch:Show()
                end
                Prettier:SyncGearSearchSubDropDown()
                return
            elseif id == "AtlasLootJournal_Quests" then
                if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
                    Prettier.LevelZones:Hide()
                end
                if Prettier.Resources and Prettier.Resources:IsShown() then
                    Prettier.Resources:Hide()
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
                if Prettier.QuestBrowser then
                    Prettier.QuestBrowser:Show()
                end
                Prettier:SyncQuestsSubDropDown()
                return
            end
            if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
                Prettier.LevelZones:Hide()
            end
            if Prettier.Resources and Prettier.Resources:IsShown() then
                Prettier.Resources:Hide()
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
            local origModClick = self.__prettier_origButtonClick
            if origModClick then
                origModClick(self, id, arg, userClick)
            end
        end)
    end

    if subCatSelect.ButtonOnClick and not subCatSelect.__prettier_origButtonClick then
        subCatSelect.__prettier_origButtonClick = subCatSelect.ButtonOnClick
    end

    if not subCatSelect.__prettier_Split_Hooked then
        subCatSelect.__prettier_Split_Hooked = true

        local origSetData = subCatSelect.SetData
        subCatSelect.__prettier_origSetData = origSetData

        subCatSelect.SetData = function(self, data, startValue)
            if not data then
                origSetData(self, nil)
                if raidSelect and raidSelect.origSetData then
                    raidSelect.origSetData(raidSelect, nil)
                end
                if raidSelect and raidSelect.frame then
                    raidSelect.frame:Hide()
                end
                return
            end

            NeutralizeCategoryColors(data)

            local activeMod = (AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1])
                or (mainFrame.moduleSelect and mainFrame.moduleSelect.selectedId)
            local allowDualRaidSplit = (activeMod == "AtlasLootJournal_DungeonsAndRaids")

            local dungeonData, raidData
            if allowDualRaidSplit then
                dungeonData, raidData = FilterCategories(data)
            end

            if allowDualRaidSplit and raidData and #raidData > 0 then
                self.__prettier_currentDungeons = dungeonData
                self.__prettier_currentRaids = raidData

                origSetData(self, dungeonData, nil)
                self:SetTitle(GetDungeonTitle())

                if raidSelect.origSetData then
                    raidSelect.origSetData(raidSelect, raidData, nil)
                end
                raidSelect:SetTitle(GetRaidTitle())
                raidSelect.frame:Show()

                local inRaidEntry = FindEntry(raidData, startValue)
                local inDungeonEntry = FindEntry(dungeonData, startValue)

                local clickHandler = self.__prettier_origButtonClick or self.ButtonOnClick

                local function SafeClickHandler(target, id, arg)
                    if not clickHandler or not id then return end
                    local curMod = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1]
                    local mData = curMod and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
                    if mData and mData[id] then
                        clickHandler(target, id, arg)
                    end
                end

                if inRaidEntry then
                    raidSelect.selectedId = startValue
                    UpdateClosedDropDownVisuals(raidSelect, startValue, inRaidEntry.name or startValue, false, true)
                    self.selectedId = nil
                    UpdateClosedDropDownVisuals(self, nil, GetDungeonTitle(), true, false)
                    SafeClickHandler(self, startValue)
                elseif inDungeonEntry then
                    self.selectedId = startValue
                    UpdateClosedDropDownVisuals(self, startValue, inDungeonEntry.name or startValue, false, false)
                    raidSelect.selectedId = nil
                    UpdateClosedDropDownVisuals(raidSelect, nil, GetRaidTitle(), true, true)
                    SafeClickHandler(self, startValue)
                else
                    local defaultId = dungeonData[1] and dungeonData[1][1] and dungeonData[1][1].id
                    if defaultId then
                        local entry = FindEntry(dungeonData, defaultId)
                        self.selectedId = defaultId
                        UpdateClosedDropDownVisuals(self, defaultId, entry and entry.name or defaultId, false, false)
                        SafeClickHandler(self, defaultId)
                    else
                        UpdateClosedDropDownVisuals(self, nil, GetDungeonTitle(), true, false)
                    end
                    UpdateClosedDropDownVisuals(raidSelect, nil, GetRaidTitle(), true, true)
                end
            else
                -- Other modules (Crafting, Collections, Factions, PvP)
                self.__prettier_currentDungeons = nil
                self.__prettier_currentRaids = nil
                for i = 1, #data do
                    EnrichCategoryEntries(data[i], false)
                end

                -- Update dropdown title to the active module's name (e.g. "Berufe", "Fraktionen", "Sammlungen", "PvP", "Commerce Authority") instead of "Dungeons"
                local curMod = (AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1])
                    or (mainFrame.moduleSelect and mainFrame.moduleSelect.selectedId)
                if curMod and mainFrame.moduleSelect then
                    mainFrame.moduleSelect.selectedId = curMod
                end
                local modEntry = mainFrame.moduleSelect and FindEntry(mainFrame.moduleSelect.data, curMod)
                if modEntry and modEntry.name then
                    local cleanModTitle = ParseDropDownEntryName(modEntry.name, curMod)
                    self:SetTitle(cleanModTitle)
                    UpdateClosedDropDownVisuals(mainFrame.moduleSelect, curMod, modEntry.name, false, false)
                end

                origSetData(self, data, startValue)
                local selEntry = FindEntry(data, startValue or self.selectedId)
                if selEntry then
                    UpdateClosedDropDownVisuals(self, selEntry.id, selEntry.name, false, false)
                end
                if raidSelect and raidSelect.origSetData then
                    raidSelect.origSetData(raidSelect, nil)
                end
                if raidSelect and raidSelect.frame then
                    raidSelect.frame:Hide()
                end
            end
        end

        -- Synchronize clicks for Dungeons (or LevelZones / Resources categories when active)
        subCatSelect:SetButtonOnClick(function(self, id, arg, userClick)
            if Prettier.HomePage and Prettier.HomePage:IsShown() then
                Prettier.HomePage:Hide()
            end
            if mainFrame and not mainFrame:IsShown() then
                Prettier.__suppressHomePageUntil = (GetTime and GetTime() or 0) + 0.15
            end
            if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
                if id == "zones" or id == "dungeons" or id == "pvp" then
                    Prettier.LevelZones:SelectCategory(id)
                end
                return
            end
            if Prettier.Resources and Prettier.Resources:IsShown() then
                if id == "mining" or id == "herbalism" or id == "skinning" or id == "fishing" or id == "materials" then
                    Prettier.Resources:SelectCategory(id)
                end
                return
            end
            if Prettier.Trainers and Prettier.Trainers:IsShown() then
                if id == "gathering" or id == "crafting" or id == "classes" or id == "services" then
                    Prettier.Trainers:SelectCategory(id)
                end
                return
            end
            if Prettier.Vendors and Prettier.Vendors:IsShown() then
                if id == "all" or id == "crafting" or id == "cooking_fishing" or id == "reagents" or id == "ammo_emblems" then
                    Prettier.Vendors:SelectCategory(id)
                end
                return
            end
            if Prettier.GearSearch and Prettier.GearSearch:IsShown() then
                if id then
                    Prettier.GearSearch:SelectSlot(id)
                end
                return
            end
            if Prettier.QuestBrowser and Prettier.QuestBrowser:IsShown() then
                if id == "all" or id == "dungeons" or id == "forever" or id == "raids" or id == "in_log" then
                    Prettier.QuestBrowser:SelectCategory(id)
                end
                return
            end
            local clickHandler = subCatSelect.__prettier_origButtonClick
            if clickHandler and id then
                local curMod = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1]
                local mData = curMod and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
                if mData and mData[id] then
                    clickHandler(self, id, arg)
                end
            end
            if raidSelect and raidSelect.frame and raidSelect.frame:IsShown() then
                raidSelect.selectedId = nil
                UpdateClosedDropDownVisuals(raidSelect, nil, GetRaidTitle(), true, true)
            end
        end)

        -- Synchronize clicks for Raids
        raidSelect:SetButtonOnClick(function(self, id, arg, userClick)
            if Prettier.HomePage and Prettier.HomePage:IsShown() then
                Prettier.HomePage:Hide()
            end
            if mainFrame and not mainFrame:IsShown() then
                Prettier.__suppressHomePageUntil = (GetTime and GetTime() or 0) + 0.15
            end
            local clickHandler = subCatSelect.__prettier_origButtonClick
            if clickHandler and id then
                local curMod = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1]
                local mData = curMod and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
                if mData and mData[id] then
                    clickHandler(subCatSelect, id, arg)
                end
            end
            if subCatSelect and subCatSelect.frame and subCatSelect.frame:IsShown() then
                subCatSelect.selectedId = nil
                UpdateClosedDropDownVisuals(subCatSelect, nil, GetDungeonTitle(), true, false)
            end
        end)

        -- Synchronize SetSelected bidirectionally between Dungeons and Raids
        local origSetSelected = subCatSelect.SetSelected
        subCatSelect.SetSelected = function(self, id, userClick)
            local raidEntry = self.__prettier_currentRaids and FindEntry(self.__prettier_currentRaids, id)
            if raidEntry then
                if raidSelect then
                    raidSelect:SetSelected(raidEntry.id, userClick)
                    self.selectedId = nil
                    UpdateClosedDropDownVisuals(self, nil, GetDungeonTitle(), true, false)
                end
                return
            end

            local dungEntry = self.__prettier_currentDungeons and FindEntry(self.__prettier_currentDungeons, id)
            local finalId = dungEntry and dungEntry.id or id
            origSetSelected(self, finalId, userClick)
            if dungEntry then
                UpdateClosedDropDownVisuals(self, finalId, dungEntry.name or finalId, false, false)
            else
                local anyEntry = FindEntry(self.data, finalId)
                UpdateClosedDropDownVisuals(self, finalId, anyEntry and anyEntry.name or finalId, false, false)
            end
            if raidSelect and raidSelect.frame and raidSelect.frame:IsShown() then
                raidSelect.selectedId = nil
                UpdateClosedDropDownVisuals(raidSelect, nil, GetRaidTitle(), true, true)
            end
        end

        local origRaidSetSelected = raidSelect.SetSelected
        raidSelect.SetSelected = function(self, id, userClick)
            local dungEntry = subCatSelect.__prettier_currentDungeons and FindEntry(subCatSelect.__prettier_currentDungeons, id)
            if dungEntry then
                subCatSelect:SetSelected(dungEntry.id, userClick)
                return
            end

            local raidEntry = subCatSelect.__prettier_currentRaids and FindEntry(subCatSelect.__prettier_currentRaids, id)
            local finalId = raidEntry and raidEntry.id or id
            origRaidSetSelected(self, finalId, userClick)
            if raidEntry then
                UpdateClosedDropDownVisuals(self, finalId, raidEntry.name or finalId, false, true)
            end
            if subCatSelect and subCatSelect.frame and subCatSelect.frame:IsShown() then
                subCatSelect.selectedId = nil
                UpdateClosedDropDownVisuals(subCatSelect, nil, GetDungeonTitle(), true, false)
            end
        end
    end
end

function Prettier:SkinDropDowns()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    local mainFrame = AtlasLoot.GUI.frame or _G["AtlasLootJournal_GUI-Frame"]
    if not mainFrame then return end

    -- 1. Hide redundant GameVersion logo below Portrait Medallion 
    if mainFrame.gameVersionButton then
        local gv = mainFrame.gameVersionButton
        gv:ClearAllPoints()
        gv:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -5000, -5000)
        gv:SetAlpha(0)
        gv:EnableMouse(false)
        gv:Hide()
        if not gv.__prettierHideHooked then
            gv.__prettierHideHooked = true
            hooksecurefunc(gv, "Show", function(self)
                self:SetAlpha(0)
                self:Hide()
            end)
        end
    end
    if mainFrame.gameVersionLogo then
        mainFrame.gameVersionLogo:SetAlpha(0)
        mainFrame.gameVersionLogo:Hide()
    end

    -- 2. First DropDown: Module Select ("Modul auswählen", aligned flush with contentFrame at X = 22)
    if mainFrame.moduleSelect and mainFrame.moduleSelect.frame then
        SkinDropDownWidget(mainFrame.moduleSelect, true, false)
        local mf = mainFrame.moduleSelect.frame
        mf:ClearAllPoints()
        mf:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 22, -48)
        mf:SetWidth(UNIFIED_DROPDOWN_WIDTH)
        mf:SetHeight(26)
        if mainFrame.moduleSelect.SetWidth then
            mainFrame.moduleSelect:SetWidth(UNIFIED_DROPDOWN_WIDTH)
        end

        if mainFrame.moduleSelect.data then
            NeutralizeCategoryColors(mainFrame.moduleSelect.data)
            for i = 1, #mainFrame.moduleSelect.data do
                EnrichCategoryEntries(mainFrame.moduleSelect.data[i], false)
            end
            local curMod = mainFrame.moduleSelect.selectedId or (AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1])
            local modEntry = FindEntry(mainFrame.moduleSelect.data, curMod)
            if modEntry then
                UpdateClosedDropDownVisuals(mainFrame.moduleSelect, curMod, modEntry.name, false, false)
            end
        end
    end

    -- 3. Second DropDown: Dungeons ("Dungeons", to the right of Module Select)
    if mainFrame.subCatSelect and mainFrame.subCatSelect.frame then
        SkinDropDownWidget(mainFrame.subCatSelect, false, false)
        local sf = mainFrame.subCatSelect.frame
        sf:ClearAllPoints()
        if mainFrame.moduleSelect and mainFrame.moduleSelect.frame then
            sf:SetPoint("LEFT", mainFrame.moduleSelect.frame, "RIGHT", 8, 0)
        else
            sf:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 353, -48)
        end
        sf:SetWidth(UNIFIED_DROPDOWN_WIDTH)
        sf:SetHeight(26)
        if mainFrame.subCatSelect.SetWidth then
            mainFrame.subCatSelect:SetWidth(UNIFIED_DROPDOWN_WIDTH)
        end
    end

    -- 4. Third DropDown: Raids ("Raids und Schlachtzüge", to the right of Dungeons)
    if not mainFrame.raidSelect then
        mainFrame.raidSelect = AtlasLoot.GUI:CreateDropDown()
        mainFrame.raidSelect.frame:SetParent(mainFrame)
        mainFrame.raidSelect.origSetData = mainFrame.raidSelect.SetData
    end
    if mainFrame.raidSelect and mainFrame.raidSelect.frame then
        SkinDropDownWidget(mainFrame.raidSelect, false, true)
        local rf = mainFrame.raidSelect.frame
        rf:ClearAllPoints()
        if mainFrame.subCatSelect and mainFrame.subCatSelect.frame then
            rf:SetPoint("LEFT", mainFrame.subCatSelect.frame, "RIGHT", 8, 0)
        else
            rf:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 586, -48)
        end
        rf:SetWidth(UNIFIED_DROPDOWN_WIDTH)
        rf:SetHeight(26)
        if mainFrame.raidSelect.SetWidth then
            mainFrame.raidSelect:SetWidth(UNIFIED_DROPDOWN_WIDTH)
        end
    end

    -- 5. Initialize Category Splitting hook
    SetupCategorySplitting(mainFrame)

    local curModule = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[1]
    local moduleData = curModule and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curModule)
    if moduleData and mainFrame.subCatSelect and mainFrame.subCatSelect.data and not mainFrame.subCatSelect.__prettier_didInitialSplit then
        local currentData = mainFrame.subCatSelect.data
        local selectedId = mainFrame.subCatSelect.selectedId or (AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected and AtlasLoot.db.GUI.selected[2])
        mainFrame.subCatSelect.__prettier_didInitialSplit = true
        mainFrame.subCatSelect:SetData(currentData, selectedId)
    else
        if Prettier.HomePage and Prettier.HomePage.RefreshLocale then
        Prettier.HomePage:RefreshLocale()
    end
    self:RefreshDropDownHeaders()
    end

    if AtlasLoot.GUI.CreateDropDown and not AtlasLoot.GUI.__prettier_CreateDropDown_Hooked then
        AtlasLoot.GUI.__prettier_CreateDropDown_Hooked = true
        hooksecurefunc(AtlasLoot.GUI, "CreateDropDown", function()
            Prettier:HookDropDownMenuPopups()
        end)
    end

    self:HookDropDownMenuPopups()
end

function Prettier:HookDropDownMenuPopups()
    local fIndex = 1
    while true do
        local cat = _G["AtlasLootJournal-DropDown-CatFrame"..fIndex]
        if not cat then break end
        SkinCatFrame(cat)
        fIndex = fIndex + 1
    end

    local bIndex = 1
    while true do
        local btn = _G["AtlasLootJournal-DropDown-Button"..bIndex]
        if not btn then break end
        SkinDropDownButton(btn)
        bIndex = bIndex + 1
    end
end

-- =========================================================================
-- Auto-Select Current Dungeon / Raid & Boss on Open
-- =========================================================================
function Prettier:AutoSelectCurrentInstance()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local frame = AtlasLoot.GUI.frame
    if not frame:IsShown() then return end

    local inInstance, instanceType = IsInInstance()
    if not inInstance or (instanceType ~= "party" and instanceType ~= "raid") then
        return
    end

    if AtlasLoot.db then
        AtlasLoot.db.enableAutoSelect = true
        AtlasLoot.db.enableAutoSelectBoss = true
    end

    local targetMod = "AtlasLootJournal_DungeonsAndRaids"
    local moduleData = AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(targetMod)
    if not moduleData then
        if AtlasLoot.Loader and AtlasLoot.Loader.LoadModule then
            AtlasLoot.Loader:LoadModule(targetMod, function()
                if C_Timer and C_Timer.After then
                    C_Timer.After(0.05, function()
                        Prettier:AutoSelectCurrentInstance()
                    end)
                else
                    Prettier:AutoSelectCurrentInstance()
                end
            end, true)
        end
        return
    end

    local foundMod, foundInst, foundBoss
    if AtlasLoot.Data and AtlasLoot.Data.AutoSelect and AtlasLoot.Data.AutoSelect.GetCurrrentPlayerData then
        foundMod, foundInst, foundBoss = AtlasLoot.Data.AutoSelect:GetCurrrentPlayerData()
    end

    local instName, _, _, _, _, _, _, instMapID = GetInstanceInfo()
    local realZone = GetRealZoneText and GetRealZoneText() or ""
    local subZone = GetSubZoneText and GetSubZoneText() or ""
    local normInst = NormalizeZoneName(instName)
    local normReal = NormalizeZoneName(realZone)
    local normSub = NormalizeZoneName(subZone)

    if not foundInst and instMapID and OCTO_MAP_ID_TO_KEY[instMapID] and moduleData[OCTO_MAP_ID_TO_KEY[instMapID]] then
        foundMod = targetMod
        foundInst = OCTO_MAP_ID_TO_KEY[instMapID]
    end

    if not foundInst and moduleData then
        local moduleList = AtlasLoot.ItemDB:GetModuleList(targetMod)
        if moduleList then
            for i = 1, #moduleList do
                local key = moduleList[i]
                local iniTab = moduleData[key]
                if type(iniTab) == "table" then
                    if instMapID and iniTab.InstanceID and iniTab.InstanceID == instMapID then
                        foundMod = targetMod
                        foundInst = key
                        break
                    end
                    if iniTab.MapID and C_Map and C_Map.GetAreaInfo then
                        local areaName = C_Map.GetAreaInfo(iniTab.MapID)
                        local normArea = NormalizeZoneName(areaName)
                        if normArea ~= "" and (normArea == normInst or normArea == normReal) then
                            foundMod = targetMod
                            foundInst = key
                            break
                        end
                    end
                    local rawIniName = (iniTab.GetName and iniTab:GetName(true)) or iniTab.name or ""
                    local normIni = NormalizeZoneName(rawIniName)
                    if normIni ~= "" then
                        if normIni == normInst or normIni == normReal
                            or (normInst ~= "" and (string.find(normInst, normIni, 1, true) or string.find(normIni, normInst, 1, true)))
                            or (normReal ~= "" and (string.find(normReal, normIni, 1, true) or string.find(normIni, normReal, 1, true))) then
                            foundMod = targetMod
                            foundInst = key
                            break
                        end
                    end
                end
            end
        end
    end

    if not foundInst then return end
    foundMod = foundMod or targetMod

    local iniTab = moduleData[foundInst]
    if iniTab and iniTab.items and not foundBoss then
        local targetNpcID = nil
        local targetName = UnitExists and UnitExists("target") and UnitName("target") or nil
        if targetName and _G.issecretvalue and _G.issecretvalue(targetName) then
            targetName = nil
        end
        if UnitGUID and UnitExists and UnitExists("target") then
            local guid = UnitGUID("target")
            if guid and not (_G.issecretvalue and _G.issecretvalue(guid)) then
                local _, _, _, _, _, npcIDStr = strsplit("-", guid)
                targetNpcID = tonumber(npcIDStr)
            end
        end
        local normTarget = NormalizeZoneName(targetName)

        for bIdx = 1, #iniTab.items do
            local bTab = iniTab.items[bIdx]
            if bTab then
                if targetNpcID and bTab.npcID then
                    if type(bTab.npcID) == "table" then
                        for _, idVal in ipairs(bTab.npcID) do
                            if idVal == targetNpcID then
                                foundBoss = bIdx
                                break
                            end
                        end
                    elseif bTab.npcID == targetNpcID then
                        foundBoss = bIdx
                    end
                end
                if not foundBoss and iniTab.GetNameForItemTable then
                    local bName = iniTab:GetNameForItemTable(bIdx, true) or bTab.name or ""
                    local normBoss = NormalizeZoneName(bName)
                    if normBoss ~= "" then
                        if (normTarget ~= "" and normBoss == normTarget) or (normSub ~= "" and normBoss == normSub) then
                            foundBoss = bIdx
                        end
                    end
                end
                if foundBoss then break end
            end
        end
    end

    local dbSel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    if not dbSel then return end

    local function ApplyInstanceSelection()
        if not frame.subCatSelect then return end
        if dbSel[2] ~= foundInst or (frame.subCatSelect.selectedId ~= foundInst and (not frame.raidSelect or frame.raidSelect.selectedId ~= foundInst)) then
            dbSel[2] = foundInst
            frame.subCatSelect:SetSelected(foundInst)
        end
        if foundBoss and frame.boss and dbSel[3] ~= foundBoss then
            frame.boss:SetSelected(foundBoss)
        end
    end

    if dbSel[1] ~= foundMod then
        dbSel[1] = foundMod
        dbSel[2] = foundInst
        if frame.moduleSelect then
            frame.moduleSelect:SetSelected(foundMod)
        end
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, ApplyInstanceSelection)
        else
            ApplyInstanceSelection()
        end
    else
        ApplyInstanceSelection()
    end
end

-- =========================================================================
-- 10. World Map & OpenMap Dungeon View Integration ("Open in AtlasLoot Prettier")
-- =========================================================================
local OPENMAP_INSTANCE_MAP = {
    -- English OpenMap names (inst[2])
    ["ragefire chasm"]                 = { id = "Ragefire" },
    ["wailing caverns"]                = { id = "WailingCaverns" },
    ["deadmines"]                      = { id = "TheDeadmines" },
    ["the deadmines"]                  = { id = "TheDeadmines" },
    ["shadowfang keep"]                = { id = "ShadowfangKeep" },
    ["blackfathom deeps"]              = { id = "BlackfathomDeeps" },
    ["the stockade"]                   = { id = "TheStockade" },
    ["stormwind stockade"]             = { id = "TheStockade" },
    ["gnomeregan"]                     = { id = "Gnomeregan" },
    ["razorfen kraul"]                 = { id = "RazorfenKraul" },
    ["scarlet monastery"]              = { id = "ScarletMonastery" },
    ["scarlet monastery - graveyard"]  = { id = "ScarletMonastery", wing = "graveyard", firstBoss = 1 },
    ["scarlet monastery - library"]    = { id = "ScarletMonastery", wing = "library",   firstBoss = 4 },
    ["scarlet monastery - armory"]     = { id = "ScarletMonastery", wing = "armory",    firstBoss = 6 },
    ["scarlet monastery - cathedral"]  = { id = "ScarletMonastery", wing = "cathedral", firstBoss = 7 },
    ["razorfen downs"]                 = { id = "RazorfenDowns" },
    ["uldaman"]                        = { id = "Uldaman" },
    ["zul'farrak"]                     = { id = "Zul'Farrak" },
    ["zulfarrak"]                      = { id = "Zul'Farrak" },
    ["maraudon"]                       = { id = "Maraudon" },
    ["temple of atal'hakkar"]          = { id = "TheTempleOfAtal'Hakkar" },
    ["the temple of atal'hakkar"]      = { id = "TheTempleOfAtal'Hakkar" },
    ["sunken temple"]                  = { id = "TheTempleOfAtal'Hakkar" },
    ["blackrock depths"]               = { id = "BlackrockDepths" },
    ["dire maul"]                      = { id = "DireMaulEast" },
    ["dire maul - east"]               = { id = "DireMaulEast" },
    ["dire maul (east)"]               = { id = "DireMaulEast" },
    ["dire maul - west"]               = { id = "DireMaulWest" },
    ["dire maul (west)"]               = { id = "DireMaulWest" },
    ["dire maul - north"]              = { id = "DireMaulNorth" },
    ["dire maul (north)"]              = { id = "DireMaulNorth" },
    ["scholomance"]                    = { id = "Scholomance" },
    ["stratholme"]                     = { id = "Stratholme" },
    ["stratholme - main gate"]         = { id = "Stratholme", firstBoss = 1 },
    ["stratholme - service entrance"]  = { id = "Stratholme", firstBoss = 11 },
    ["lower blackrock spire"]          = { id = "LowerBlackrockSpire" },
    ["upper blackrock spire"]          = { id = "UpperBlackrockSpire" },
    ["blackrock spire"]                = { id = "LowerBlackrockSpire" },
    ["onyxia's lair"]                  = { id = "OnyxiasLair" },
    ["onyxias lair"]                   = { id = "OnyxiasLair" },
    ["molten core"]                    = { id = "MoltenCore" },
    ["blackwing lair"]                 = { id = "BlackwingLair" },
    ["zul'gurub"]                      = { id = "Zul'Gurub" },
    ["zulgurub"]                       = { id = "Zul'Gurub" },
    ["ruins of ahn'qiraj"]             = { id = "TheRuinsofAhnQiraj" },
    ["the ruins of ahn'qiraj"]         = { id = "TheRuinsofAhnQiraj" },
    ["temple of ahn'qiraj"]            = { id = "TheTempleofAhnQiraj" },
    ["ahn'qiraj temple"]               = { id = "TheTempleofAhnQiraj" },
    ["the temple of ahn'qiraj"]        = { id = "TheTempleofAhnQiraj" },
    ["naxxramas"]                      = { id = "Naxxramas" },
    -- Donjons et raids OctoWoW
    ["frostmane hollow"]               = { id = "FrostmaneHollow" },
    ["windhorn canyon"]                = { id = "WindhornCanyon" },
    ["dragonmaw retreat"]              = { id = "DragonmawRetreat" },
    ["crescent grove"]                 = { id = "CrescentGrove" },
    ["the crescent grove"]             = { id = "CrescentGrove" },
    ["stormwrought ruins"]             = { id = "StormwroughtRuins" },
    ["gilneas city"]                   = { id = "GilneasCity" },
    ["gilneas"]                        = { id = "GilneasCity" },
    ["hateforge quarry"]               = { id = "HateforgeQuarry" },
    ["karazhan crypt"]                 = { id = "KarazhanCrypt" },
    ["the black morass"]               = { id = "TheBlackMorass" },
    ["black morass"]                   = { id = "TheBlackMorass" },
    ["caverns of time: black morass"]  = { id = "TheBlackMorass" },
    ["stormwind vault"]                = { id = "StormwindVault" },
    ["lower karazhan halls"]           = { id = "LowerKarazhanHalls" },
    ["lower karazhan"]                 = { id = "LowerKarazhanHalls" },
    ["emerald sanctum"]                = { id = "EmeraldSanctum" },
    ["tower of karazhan"]              = { id = "TowerOfKarazhan" },
    ["upper karazhan halls"]           = { id = "TowerOfKarazhan" },
    ["karazhan"]                       = { id = "TowerOfKarazhan" },
}

local OPENMAP_ID_MAP = {
    [389]  = "Ragefire",
    [43]   = "WailingCaverns",
    [36]   = "TheDeadmines",
    [33]   = "ShadowfangKeep",
    [48]   = "BlackfathomDeeps",
    [34]   = "TheStockade",
    [90]   = "Gnomeregan",
    [47]   = "RazorfenKraul",
    [189]  = "ScarletMonastery",
    [129]  = "RazorfenDowns",
    [70]   = "Uldaman",
    [209]  = "Zul'Farrak",
    [349]  = "Maraudon",
    [109]  = "TheTempleOfAtal'Hakkar",
    [230]  = "BlackrockDepths",
    [429]  = "DireMaulEast",
    [289]  = "Scholomance",
    [329]  = "Stratholme",
    [229]  = "LowerBlackrockSpire",
    [249]  = "OnyxiasLair",
    [409]  = "MoltenCore",
    [469]  = "BlackwingLair",
    [309]  = "Zul'Gurub",
    [509]  = "TheRuinsofAhnQiraj",
    [531]  = "TheTempleofAhnQiraj",
    [533]  = "Naxxramas",
}

function Prettier:ResolveAtlasLootInstance(instOrName, mapID)
    local rawName = nil
    local instID = tonumber(mapID)
    if type(instOrName) == "table" then
        instID = instID or tonumber(instOrName[1]) or tonumber(instOrName.mapID)
        rawName = instOrName[2] or instOrName.name or instOrName.englishName
    elseif type(instOrName) == "string" then
        rawName = instOrName
    end

    if rawName and rawName ~= "" then
        local lower = string.lower((rawName:gsub("^%s+", ""):gsub("%s+$", "")))
        local direct = OPENMAP_INSTANCE_MAP[lower]
        if direct then
            return direct.id, direct.firstBoss
        end
        local norm = NormalizeZoneName(rawName)
        if norm ~= "" then
            for k, v in pairs(OPENMAP_INSTANCE_MAP) do
                if NormalizeZoneName(k) == norm then
                    return v.id, v.firstBoss
                end
            end
            for dataID, aliases in pairs(INSTANCE_ZONE_MAP) do
                for _, alias in ipairs(aliases) do
                    if NormalizeZoneName(alias) == norm then
                        return dataID, nil
                    end
                end
            end
        end
    end

    if instID and OPENMAP_ID_MAP[instID] then
        return OPENMAP_ID_MAP[instID], nil
    end

    return nil, nil
end

function Prettier:OpenInstanceFromWorldMap(dataID, viewMode, bossQuery)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end
    if not dataID then return end

    if not AtlasLoot.GUI.frame then
        pcall(function() AtlasLoot.GUI:Create() end)
    end
    local frame = AtlasLoot.GUI.frame or _G["AtlasLootJournal_GUI-Frame"]
    if not frame then return end

    if frame.SetFrameStrata then
        frame:SetFrameStrata("DIALOG")
        if Prettier.SkinMainFrame then
            Prettier:SkinMainFrame()
        end
    end
    if not frame.__prettierStrataResetHooked then
        frame.__prettierStrataResetHooked = true
        frame:HookScript("OnHide", function(self)
            if self.GetFrameStrata and self:GetFrameStrata() == "DIALOG" then
                self:SetFrameStrata("MEDIUM")
                if Prettier.SkinMainFrame then
                    Prettier:SkinMainFrame()
                end
            end
        end)
    end
    if not frame:IsShown() then
        Prettier.__suppressHomePageOnNextShow = true
        frame:Show()
    end
    if Prettier.HomePage and Prettier.HomePage:IsShown() then
        Prettier.HomePage:Hide()
    end
    if frame.Raise then
        frame:Raise()
    end

    local targetMod = "AtlasLootJournal_DungeonsAndRaids"
    local moduleData = AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(targetMod)
    local iniTab = moduleData and moduleData[dataID]

    local foundBoss = nil
    if type(bossQuery) == "number" then
        foundBoss = bossQuery
    elseif type(bossQuery) == "string" and bossQuery ~= "" and iniTab and iniTab.items then
        -- Strip leading "1.  " numbering or color codes from OpenMap boss rows
        local cleanQuery = bossQuery:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
        cleanQuery = cleanQuery:gsub("^%s*%d+%.%s*", "")
        local normQuery = NormalizeZoneName(cleanQuery)
        if normQuery ~= "" then
            for bIdx = 1, #iniTab.items do
                local bTab = iniTab.items[bIdx]
                if bTab then
                    local bNameEn = bTab.englishName or bTab.name or (iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx, true)) or ""
                    local bNameLoc = (iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx)) or bTab.name or bNameEn
                    local normEn = NormalizeZoneName(bNameEn)
                    local normLoc = NormalizeZoneName(bNameLoc)
                    if (normEn ~= "" and (normEn == normQuery or string.find(normEn, normQuery, 1, true) or string.find(normQuery, normEn, 1, true)))
                        or (normLoc ~= "" and (normLoc == normQuery or string.find(normLoc, normQuery, 1, true) or string.find(normQuery, normLoc, 1, true))) then
                        foundBoss = bIdx
                        break
                    end
                end
            end
        end
    end

    local dbSel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected
    if not dbSel then return end

    local function FinalizeOpen()
        if not frame.subCatSelect then return end
        if Prettier.HomePage and Prettier.HomePage:IsShown() then
            Prettier.HomePage:Hide()
        end
        if dbSel[2] ~= dataID or (frame.subCatSelect.selectedId ~= dataID and (not frame.raidSelect or frame.raidSelect.selectedId ~= dataID)) then
            dbSel[2] = dataID
            frame.subCatSelect:SetSelected(dataID)
        end
        if foundBoss and frame.boss then
            frame.boss:SetSelected(foundBoss)
        end
        if viewMode == "quests" then
            if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
                Prettier.MapFrame:Hide()
            end
            if Prettier.QuestFrame then
                Prettier.QuestFrame:Show()
            end
        elseif viewMode == "map" then
            if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                Prettier.QuestFrame:Hide()
            end
            if Prettier.MapFrame then
                Prettier.MapFrame:Show()
            end
        else
            if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
                Prettier.QuestFrame:Hide()
            end
            if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
                Prettier.MapFrame:Hide()
            end
            local contentFrame = frame.contentFrame
            if contentFrame and contentFrame.itemsButton and contentFrame.itemsButton:GetScript("OnClick") then
                contentFrame.itemsButton:GetScript("OnClick")(contentFrame.itemsButton)
            elseif AtlasLoot.GUI.ItemFrame then
                AtlasLoot.GUI.ItemFrame:Show(true)
            end
        end
        if Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end
        if frame.Raise then
            frame:Raise()
        end
    end

    if dbSel[1] ~= targetMod then
        dbSel[1] = targetMod
        dbSel[2] = dataID
        if frame.moduleSelect then
            frame.moduleSelect:SetSelected(targetMod)
        end
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, FinalizeOpen)
        else
            FinalizeOpen()
        end
    else
        FinalizeOpen()
    end
end

local PRETTIER_ROUNDED_BTN_BACKDROP = {
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 14,
    edgeSize = 14,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
}

local PRETTIER_ROUNDED_ICON_BACKDROP = {
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 10,
    edgeSize = 10,
    insets = { left = 2, right = 2, top = 2, bottom = 2 },
}

local function ApplyRoundedBackdrop(frame, backdrop, bgR, bgG, bgB, bgA, borderR, borderG, borderB, borderA)
    if not frame.SetBackdrop and _G.BackdropTemplateMixin then
        Mixin(frame, _G.BackdropTemplateMixin)
        if frame.OnBackdropLoaded then
            pcall(frame.OnBackdropLoaded, frame)
        end
    end
    if frame.SetBackdrop then
        frame:SetBackdrop(backdrop)
        frame:SetBackdropColor(bgR, bgG, bgB, bgA)
        frame:SetBackdropBorderColor(borderR, borderG, borderB, borderA)
    end
end

local function CreatePrettierOpenButton(parent, width, height)
    local btn = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetSize(width or 230, height or 30)
    btn:RegisterForClicks("AnyUp")

    ApplyRoundedBackdrop(
        btn,
        PRETTIER_ROUNDED_BTN_BACKDROP,
        0.12, 0.09, 0.06, 0.96,
        0.78, 0.62, 0.28, 0.98
    )

    -- Subtle warm top inner sheen (inset by 4px so it stays strictly inside rounded corners)
    local sheen = btn:CreateTexture(nil, "BACKGROUND", nil, 1)
    sheen:SetPoint("TOPLEFT", btn, "TOPLEFT", 4, -4)
    sheen:SetPoint("TOPRIGHT", btn, "TOPRIGHT", -4, -4)
    sheen:SetHeight(math.floor((height or 30) * 0.42))
    sheen:SetColorTexture(0.95, 0.78, 0.30, 0.10)
    btn.sheen = sheen

    -- Rounded Framed Dungeon/Addon Icon on the left
    local iconWrap = CreateFrame("Frame", nil, btn, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    iconWrap:SetSize(22, 22)
    iconWrap:SetPoint("LEFT", btn, "LEFT", 6, 0)
    ApplyRoundedBackdrop(
        iconWrap,
        PRETTIER_ROUNDED_ICON_BACKDROP,
        0.04, 0.03, 0.02, 1.0,
        0.82, 0.66, 0.30, 0.95
    )
    btn.iconWrap = iconWrap

    local iconTex = iconWrap:CreateTexture(nil, "ARTWORK")
    iconTex:SetPoint("TOPLEFT", iconWrap, "TOPLEFT", 2, -2)
    iconTex:SetPoint("BOTTOMRIGHT", iconWrap, "BOTTOMRIGHT", -2, 2)
    iconTex:SetTexture("Interface\\Icons\\INV_Box_01")
    iconTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    btn.iconTex = iconTex

    -- Right-side chevron indicator
    local arrow = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    arrow:SetPoint("RIGHT", btn, "RIGHT", -8, 0)
    arrow:SetText("")
    arrow:Hide()
    btn.arrow = arrow

    -- Optional Wishlist Star Badge on the right
    local wishText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    wishText:SetPoint("RIGHT", btn, "RIGHT", -8, 0)
    wishText:SetText("")
    btn.wishText = wishText

    -- Main Label
    local label = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    label:SetPoint("LEFT", iconWrap, "RIGHT", 6, 0)
    label:SetPoint("RIGHT", wishText, "LEFT", -3, 0)
    label:SetJustifyH("LEFT")
    label:SetWordWrap(false)
    label:SetTextColor(1.0, 0.85, 0.22)
    btn.label = label

    btn:SetScript("OnMouseDown", function(self)
        self.label:SetPoint("LEFT", self.iconWrap, "RIGHT", 7, -1)
    end)
    btn:SetScript("OnMouseUp", function(self)
        self.label:SetPoint("LEFT", self.iconWrap, "RIGHT", 6, 0)
    end)

    btn:SetScript("OnEnter", function(self)
        if self.SetBackdropColor then
            self:SetBackdropColor(0.24, 0.18, 0.10, 0.98)
            self:SetBackdropBorderColor(1.00, 0.86, 0.25, 1.00)
        end
        if self.iconWrap and self.iconWrap.SetBackdropBorderColor then
            self.iconWrap:SetBackdropBorderColor(1.00, 0.88, 0.35, 1.00)
        end
        self.sheen:SetColorTexture(1.0, 0.85, 0.30, 0.18)
        self.label:SetTextColor(1.0, 0.97, 0.76)
        self.arrow:SetText("|cffffffff»|r")

        local L = Prettier.L
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("|TInterface\\Icons\\INV_Box_01:14:14:0:0:64:64:5:59:5:59|t AtlasLoot Prettier Journal", 1, 0.82, 0)
        if self.instDisplayName and self.instDisplayName ~= "" then
            GameTooltip:AddLine(self.instDisplayName, 0.92, 0.92, 0.95)
        end
        if self.wishCount and self.wishCount > 0 then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine("|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:0|t " .. string.format(L.DropDownWishlistHeader, self.wishCount), 1, 0.82, 0)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L.WorldMapOpenAtlasLootTooltip or "Click: Open in AtlasLoot Prettier Journal", 0.35, 0.95, 0.45)
        GameTooltip:Show()
    end)

    btn:SetScript("OnLeave", function(self)
        self.label:SetPoint("LEFT", self.iconWrap, "RIGHT", 6, 0)
        if self.SetBackdropColor then
            self:SetBackdropColor(0.12, 0.09, 0.06, 0.96)
            self:SetBackdropBorderColor(0.78, 0.62, 0.28, 0.98)
        end
        if self.iconWrap and self.iconWrap.SetBackdropBorderColor then
            self.iconWrap:SetBackdropBorderColor(0.82, 0.66, 0.30, 0.95)
        end
        self.sheen:SetColorTexture(0.95, 0.78, 0.30, 0.10)
        self.label:SetTextColor(1.0, 0.85, 0.22)
        self.arrow:SetText("|cffffd100»|r")
        GameTooltip:Hide()
    end)

    return btn
end

function Prettier:GetCurrentPlayerInstanceKey()
    return GetCurrentPlayerInstanceKey()
end

function Prettier:GetInstanceIcon(entryId, isRaid)
    return GetEntryIcon(entryId, isRaid)
end

function Prettier:GetDropDownEntryIcon(entryId, isRaid)
    return GetEntryIcon(entryId, isRaid)
end

function Prettier:GetWishlistItemsForInstance(entryId)
    return GetWishlistItemsForInstance(entryId)
end

function Prettier:ParseDropDownEntryName(rawName, entryId)
    return ParseDropDownEntryName(rawName, entryId)
end

function Prettier:CreatePrettierOpenButton(parent, width, height)
    return CreatePrettierOpenButton(parent, width, height)
end
