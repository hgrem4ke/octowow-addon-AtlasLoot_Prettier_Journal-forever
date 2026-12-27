-- AtlasLoot Prettier Journal (OctoWoW) - Interactive Dungeon Map & Boss Position System
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local MapFrame = {}
Prettier.MapFrame = MapFrame

-- Map AtlasLoot instance keys -> ForeverDungeonJournal keys (for dynamic fallback/sync)
local AL_TO_FDJ_KEY = {
    ["Ragefire"]                  = "Ragefire Chasm",
    ["WailingCaverns"]            = "Wailing Caverns",
    ["TheDeadmines"]              = "The Deadmines",
    ["ShadowfangKeep"]            = "Shadowfang Keep",
    ["BlackfathomDeeps"]          = "Blackfathom Deeps",
    ["TheStockade"]               = "The Stockade",
    ["Gnomeregan"]                = "Gnomeregan",
    ["RazorfenKraul"]             = "Razorfen Kraul",
    ["ScarletMonasteryGraveyard"] = "Scarlet Monastery: Graveyard",
    ["ScarletMonasteryLibrary"]   = "Scarlet Monastery: Library",
    ["ScarletMonasteryArmory"]    = "Scarlet Monastery: Armory",
    ["ScarletMonasteryCathedral"] = "Scarlet Monastery: Cathedral",
    ["RazorfenDowns"]             = "Razorfen Downs",
    ["Uldaman"]                   = "Uldaman",
    ["Zul'Farrak"]                = "Zul'Farrak",
    ["Maraudon"]                  = "Maraudon",
    ["TheTempleOfAtal'Hakkar"]    = "Sunken Temple",
    ["BlackrockDepths"]           = "Blackrock Depths",
    ["DireMaulEast"]              = "Dire Maul: East",
    ["DireMaulWest"]              = "Dire Maul: West",
    ["DireMaulNorth"]             = "Dire Maul: North",
    ["LowerBlackrockSpire"]       = "Lower Blackrock Spire",
    ["UpperBlackrockSpire"]       = "Upper Blackrock Spire",
    ["Scholomance"]               = "Scholomance",
}

-- Complete Dungeon Map & Boss Coordinate Database keyed by AtlasLoot instance key
local DUNGEON_MAPS = {

    -- =========================================================================
    -- Classic Dungeons
    -- =========================================================================
    ["Ragefire"] = {
        floors = {
            {
                uiMapID = 213,
                tiles = "Interface\\WorldMap\\Ragefire\\Ragefire1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Ragefire1_s1", x0 = 0.5259, y0 = 0.2725, x1 = 0.5599, y1 = 0.3234 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Ragefire1_s2", x0 = 0.3752, y0 = 0.5584, x1 = 0.4092, y1 = 0.6093 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Ragefire1_s3", x0 = 0.6806, y0 = 0.6213, x1 = 0.7146, y1 = 0.6722 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Ragefire1_s4", x0 = 0.3253, y0 = 0.7904, x1 = 0.3593, y1 = 0.8413 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Ragefire1_1",  x0 = 0.0150, y0 = 0.0120, x1 = 0.5948, y1 = 0.1497 },
                },
            },
        },
        entrance = { floor = 1, x = 0.610, y = 0.075, angle = 200 },
        bosses = {
            { bossIndex = 3, npcID = 11517, name = "Oggleflint",             floor = 1, x = 0.561, y = 0.378 },
            { bossIndex = 1, npcID = 11520, name = "Taragaman the Hungerer", floor = 1, x = 0.405, y = 0.570 },
            { bossIndex = 2, npcID = 11518, name = "Jergosh the Invoker",    floor = 1, x = 0.340, y = 0.815 },
            { bossIndex = 4, npcID = 11519, name = "Bazzalan",               floor = 1, x = 0.422, y = 0.842 },
        },
    },
    ["WailingCaverns"] = {
        floors = {
            {
                uiMapID = 279,
                tiles = "Interface\\WorldMap\\WailingCaverns\\WailingCaverns1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\WailingCaverns1_s2", x0 = 0.1786, y0 = 0.3783, x1 = 0.1998, y1 = 0.4186 },
                },
            },
        },
        entrance = { floor = 1, x = 0.465, y = 0.590, angle = 200 },
        bosses = {
            { bossIndex = 2, npcID = 3671, name = "Lady Anacondra",        floor = 1, x = 0.295, y = 0.325 },
            { bossIndex = 3, npcID = 3653, name = "Kresh",                 floor = 1, x = 0.385, y = 0.350 },
            { bossIndex = 1, npcID = 3669, name = "Lord Cobrahn",          floor = 1, x = 0.155, y = 0.570 },
            { bossIndex = 4, npcID = 3670, name = "Lord Pythas",           floor = 1, x = 0.620, y = 0.657 },
            { bossIndex = 5, npcID = 3674, name = "Skum",                  floor = 1, x = 0.622, y = 0.734 },
            { bossIndex = 9, npcID = 5912, name = "Deviate Faerie Dragon", floor = 1, x = 0.580, y = 0.600 },
            { bossIndex = 6, npcID = 3673, name = "Lord Serpentis",        floor = 1, x = 0.615, y = 0.535 },
            { bossIndex = 7, npcID = 5775, name = "Verdan the Everliving", floor = 1, x = 0.545, y = 0.460 },
            { bossIndex = 8, npcID = 3654, name = "Mutanus the Devourer",  floor = 1, x = 0.345, y = 0.130 },
        },
    },
    ["TheDeadmines"] = {
        floors = {
            {
                uiMapID = 291,
                tiles = "Interface\\WorldMap\\TheDeadmines\\TheDeadmines1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheDeadmines1_s1", x0 = 0.3313, y0 = 0.5898, x1 = 0.3653, y1 = 0.6407 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheDeadmines1_s2", x0 = 0.4721, y0 = 0.8413, x1 = 0.5060, y1 = 0.8922 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheDeadmines1_1",  x0 = 0.3194, y0 = 0.0150, x1 = 0.6996, y1 = 0.1347 },
                },
            },
            {
                uiMapID = 292,
                tiles = "Interface\\WorldMap\\TheDeadmines\\TheDeadmines2_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheDeadmines2_s1", x0 = 0.1088, y0 = 0.7365, x1 = 0.1427, y1 = 0.7874 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheDeadmines2_s2", x0 = 0.5908, y0 = 0.3428, x1 = 0.6248, y1 = 0.3937 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheDeadmines2_s3", x0 = 0.5650, y0 = 0.4160, x1 = 0.6110, y1 = 0.4840, alpha = 1.0 },
                },
            },
        },
        entrance = { floor = 1, x = 0.295, y = 0.135, angle = -15 },
        transitions = {
            { floor = 1, to = 2, x = 0.615, y = 0.610 },
        },
        bosses = {
            { bossIndex = 1, npcID = 644,  name = "Rhahk'Zor",         floor = 1, x = 0.365, y = 0.610 },
            { bossIndex = 2, npcID = 3586, name = "Miner Johnson",     floor = 1, x = 0.535, y = 0.520 },
            { bossIndex = 4, npcID = 642,  name = "Sneed's Shredder",  floor = 1, x = 0.475, y = 0.865 },
            { bossIndex = 3, npcID = 643,  name = "Sneed",             floor = 1, x = 0.535, y = 0.865 },
            { bossIndex = 5, npcID = 1763, name = "Gilnid",            floor = 2, x = 0.122, y = 0.755 },
            { bossIndex = 6, npcID = 646,  name = "Mr. Smite",         floor = 2, x = 0.515, y = 0.170 },
            { bossIndex = 7, npcID = 647,  name = "Captain Greenskin", floor = 2, x = 0.575, y = 0.350 },
            { bossIndex = 8, npcID = 639,  name = "Edwin VanCleef",    floor = 2, x = 0.605, y = 0.452 },
            { bossIndex = 9, npcID = 645,  name = "Cookie",            floor = 2, x = 0.665, y = 0.430 },
        },
    },
    ["ShadowfangKeep"] = {
        floors = {
            {
                uiMapID = 310,
                tiles = "Interface\\WorldMap\\ShadowfangKeep\\ShadowfangKeep1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ShadowfangKeep1_s1", x0 = 0.2525, y0 = 0.5554, x1 = 0.2864, y1 = 0.6063 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ShadowfangKeep1_s2", x0 = 0.6497, y0 = 0.6961, x1 = 0.6836, y1 = 0.7470 },
                },
            },
            {
                uiMapID = 316,
                tiles = "Interface\\WorldMap\\ShadowfangKeep\\ShadowfangKeep7_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ShadowfangKeep7_s1", x0 = 0.5659, y0 = 0.8024, x1 = 0.5998, y1 = 0.8533 },
                },
            },
            {
                uiMapID = 315,
                tiles = "Interface\\WorldMap\\ShadowfangKeep\\ShadowfangKeep6_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ShadowfangKeep6_s1", x0 = 0.6677, y0 = 0.3084, x1 = 0.7016, y1 = 0.3593 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ShadowfangKeep6_s2", x0 = 0.5289, y0 = 0.6018, x1 = 0.5629, y1 = 0.6527 },
                },
            },
        },
        entrance = { floor = 1, x = 0.705, y = 0.605, angle = 0 },
        transitions = {
            { floor = 1, to = 2, x = 0.145, y = 0.864 },
            { floor = 2, to = 3, x = 0.515, y = 0.915 },
        },
        bosses = {
            { bossIndex = 1,  npcID = 3914, name = "Rethilgore",                 floor = 1, x = 0.670, y = 0.715 },
            { bossIndex = 2,  npcID = 3865, name = "Fel Steed / Shadow Charger", floor = 1, x = 0.345, y = 0.635 },
            { bossIndex = 3,  npcID = 3886, name = "Razorclaw the Butcher",      floor = 1, x = 0.327, y = 0.447 },
            { bossIndex = 4,  npcID = 3887, name = "Baron Silverlaine",          floor = 1, x = 0.162, y = 0.807 },
            { bossIndex = 5,  npcID = 4278, name = "Commander Springvale",       floor = 1, x = 0.270, y = 0.580 },
            { bossIndex = 7,  npcID = 3872, name = "Deathsworn Captain",         floor = 2, x = 0.630, y = 0.525 },
            { bossIndex = 6,  npcID = 4279, name = "Odo the Blindwatcher",       floor = 2, x = 0.583, y = 0.828 },
            { bossIndex = 9,  npcID = 4274, name = "Fenrus the Devourer",        floor = 3, x = 0.546, y = 0.627 },
            { bossIndex = 8,  npcID = 4627, name = "Arugal's Voidwalker",        floor = 3, x = 0.492, y = 0.710 },
            { bossIndex = 10, npcID = 3927, name = "Wolf Master Nandos",         floor = 3, x = 0.590, y = 0.533 },
            { bossIndex = 11, npcID = 4275, name = "Archmage Arugal",            floor = 3, x = 0.685, y = 0.334 },
        },
    },
    ["BlackfathomDeeps"] = {
        floors = {
            {
                uiMapID = 221,
                tiles = "Interface\\WorldMap\\BlackFathomDeeps\\BlackFathomDeeps1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps1_s1", x0 = 0.0818, y0 = 0.3728, x1 = 0.1158, y1 = 0.4237 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps1_s2", x0 = 0.3114, y0 = 0.5793, x1 = 0.3453, y1 = 0.6302 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps1_s3", x0 = 0.5289, y0 = 0.5479, x1 = 0.5629, y1 = 0.5988 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps1_1",  x0 = 0.2146, y0 = 0.0075, x1 = 0.4391, y1 = 0.1093 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps1_2",  x0 = 0.4691, y0 = 0.0075, x1 = 0.8044, y1 = 0.1093 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps1_3",  x0 = 0.4242, y0 = 0.0075, x1 = 0.4890, y1 = 0.0719 },
                },
            },
            {
                uiMapID = 222,
                tiles = "Interface\\WorldMap\\BlackFathomDeeps\\BlackFathomDeeps2_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps2_s1", x0 = 0.5090, y0 = 0.7934, x1 = 0.5429, y1 = 0.8443 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps2_s2", x0 = 0.8263, y0 = 0.8398, x1 = 0.8603, y1 = 0.8907 },
                },
            },
            {
                uiMapID = 223,
                tiles = "Interface\\WorldMap\\BlackFathomDeeps\\BlackFathomDeeps3_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\BlackFathomDeeps3_s1", x0 = 0.5569, y0 = 0.2799, x1 = 0.5908, y1 = 0.3308 },
                },
            },
        },
        entrance = { floor = 1, x = 0.455, y = 0.085, angle = -20 },
        transitions = {
            { floor = 1, to = 2, x = 0.615, y = 0.700 },
            { floor = 2, to = 3, x = 0.470, y = 0.700 },
        },
        bosses = {
            { bossIndex = 1, npcID = 4887,  name = "Ghamoo-ra",            floor = 1, x = 0.325, y = 0.605 },
            { bossIndex = 2, npcID = 4831,  name = "Lady Sarevess",        floor = 1, x = 0.110, y = 0.385 },
            { bossIndex = 3, npcID = 6243,  name = "Gelihast",             floor = 1, x = 0.540, y = 0.575 },
            { bossIndex = 8, npcID = 12902, name = "Lorgus Jett",          floor = 2, x = 0.325, y = 0.700 },
            { bossIndex = 4, npcID = 12876, name = "Baron Aquanis",        floor = 2, x = 0.420, y = 0.720 },
            { bossIndex = 5, npcID = 4832,  name = "Twilight Lord Kelris", floor = 2, x = 0.525, y = 0.810 },
            { bossIndex = 7, npcID = 4829,  name = "Aku'mai",              floor = 2, x = 0.855, y = 0.860 },
            { bossIndex = 6, npcID = 4830,  name = "Old Serra'kis",        floor = 3, x = 0.585, y = 0.290 },
        },
    },
    ["TheStockade"] = {
        floors = {
            {
                uiMapID = 225,
                tiles = "Interface\\WorldMap\\TheStockade\\TheStockade1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\TheStockade1_s1", x0 = 0.7685, y0 = 0.4311, x1 = 0.8024, y1 = 0.4820 },
                },
            },
        },
        entrance = { floor = 1, x = 0.500, y = 0.815, angle = 0 },
        bosses = {
            { bossIndex = 1, npcID = 1696, name = "Targorr the Dread",   floor = 1, x = 0.440, y = 0.445 },
            { bossIndex = 2, npcID = 1666, name = "Kam Deepfury",        floor = 1, x = 0.500, y = 0.190 },
            { bossIndex = 3, npcID = 1717, name = "Hamhock",             floor = 1, x = 0.215, y = 0.255 },
            { bossIndex = 4, npcID = 1663, name = "Dextren Ward",        floor = 1, x = 0.320, y = 0.380 },
            { bossIndex = 5, npcID = 1716, name = "Bazil Thredd",        floor = 1, x = 0.780, y = 0.455 },
            { bossIndex = 6, npcID = 1720, name = "Bruegal Ironknuckle", floor = 1, x = 0.735, y = 0.575 },
        },
    },
    ["Gnomeregan"] = {
        floors = {
            {
                uiMapID = 226,
                tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Gnomeregan1_s1", x0 = 0.7595, y0 = 0.6452, x1 = 0.7934, y1 = 0.6961 },
                },
            },
            {
                uiMapID = 227,
                tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan2_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Gnomeregan2_s1", x0 = 0.7435, y0 = 0.4431, x1 = 0.7774, y1 = 0.4940 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Gnomeregan2_s2", x0 = 0.2275, y0 = 0.6587, x1 = 0.2615, y1 = 0.7096 },
                },
            },
            {
                uiMapID = 228,
                tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan3_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Gnomeregan3_s1", x0 = 0.4172, y0 = 0.8578, x1 = 0.4511, y1 = 0.9087 },
                },
            },
            {
                uiMapID = 229,
                tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan4_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\Gnomeregan4_s1", x0 = 0.2984, y0 = 0.2740, x1 = 0.3323, y1 = 0.3249 },
                },
            },
        },
        entrance = { floor = 1, x = 0.642, y = 0.278, angle = 0 },
        transitions = {
            { floor = 1, to = 2, x = 0.545, y = 0.409 },
            { floor = 1, to = 2, x = 0.487, y = 0.877 },
            { floor = 2, to = 3, x = 0.435, y = 0.813 },
            { floor = 3, to = 4, x = 0.370, y = 0.720 },
            { floor = 4, to = 3, x = 0.440, y = 0.726 },
        },
        bosses = {
            { bossIndex = 2, npcID = 7361, name = "Grubbis",               floor = 1, x = 0.776, y = 0.671 },
            { bossIndex = 3, npcID = 7079, name = "Viscous Fallout",       floor = 2, x = 0.760, y = 0.469 },
            { bossIndex = 4, npcID = 6235, name = "Electrocutioner 6000",  floor = 2, x = 0.245, y = 0.684 },
            { bossIndex = 5, npcID = 6229, name = "Crowd Pummeler 9-60",   floor = 3, x = 0.434, y = 0.883 },
            { bossIndex = 6, npcID = 6228, name = "Dark Iron Ambassador",  floor = 3, x = 0.380, y = 0.780 },
            { bossIndex = 7, npcID = 7800, name = "Mekgineer Thermaplugg", floor = 4, x = 0.315, y = 0.299 },
        },
    },
    ["RazorfenKraul"] = {
        floors = {
            {
                uiMapID = 301,
                tiles = "Interface\\WorldMap\\RazorfenKraul\\RazorfenKraul1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\RazorfenKraul1_s1", x0 = 0.2036, y0 = 0.2874, x1 = 0.2375, y1 = 0.3383 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\RazorfenKraul1_s2", x0 = 0.5589, y0 = 0.2874, x1 = 0.5928, y1 = 0.3383 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\RazorfenKraul1_s3", x0 = 0.8593, y0 = 0.3937, x1 = 0.8932, y1 = 0.4446 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\RazorfenKraul1_s4", x0 = 0.7914, y0 = 0.4955, x1 = 0.8253, y1 = 0.5464 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\RazorfenKraul1_s5", x0 = 0.0649, y0 = 0.6602, x1 = 0.0988, y1 = 0.7111 },
                },
            },
        },
        entrance = { floor = 1, x = 0.714, y = 0.840, angle = 180 },
        bosses = {
            { bossIndex = 9, npcID = 6168, name = "Roogug",                floor = 1, x = 0.646, y = 0.430 },
            { bossIndex = 1, npcID = 4424, name = "Aggem Thorncurse",      floor = 1, x = 0.808, y = 0.521 },
            { bossIndex = 2, npcID = 4428, name = "Death Speaker Jargba",  floor = 1, x = 0.876, y = 0.419 },
            { bossIndex = 8, npcID = 4842, name = "Earthcaller Halmgar",   floor = 1, x = 0.498, y = 0.473 },
            { bossIndex = 3, npcID = 4420, name = "Overlord Ramtusk",      floor = 1, x = 0.576, y = 0.313 },
            { bossIndex = 7, npcID = 4421, name = "Charlga Razorflank",    floor = 1, x = 0.221, y = 0.313 },
            { bossIndex = 5, npcID = 4422, name = "Agathelos the Raging",  floor = 1, x = 0.082, y = 0.686 },
        },
    },
    ["ScarletMonasteryGraveyard"] = {
        floors = {
            {
                uiMapID = 302,
                tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery1_",
                patches = {
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ScarletMonastery1_s1", x0 = 0.2285, y0 = 0.5404, x1 = 0.2625, y1 = 0.5913 },
                    { tex = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MapPatches\\ScarletMonastery1_s2", x0 = 0.7066, y0 = 0.5749, x1 = 0.7405, y1 = 0.6257 },
                },
            },
        },
        entrance = { floor = 1, x = 0.841, y = 0.831, angle = 180 },
        bosses = {
            { bossIndex = 1, npcID = 3983, name = "Interrogator Vishas", floor = 1, x = 0.724, y = 0.600 },
            { bossIndex = 2, npcID = 6490, name = "Azshir the Sleepless", floor = 1, x = 0.430, y = 0.560 },
            { bossIndex = 3, npcID = 6488, name = "Fallen Champion",     floor = 1, x = 0.490, y = 0.620 },
            { bossIndex = 4, npcID = 6489, name = "Ironspine",           floor = 1, x = 0.370, y = 0.500 },
            { bossIndex = 5, npcID = 4543, name = "Bloodmage Thalnos",   floor = 1, x = 0.246, y = 0.566 },
        },
    },
    ["ScarletMonasteryLibrary"] = {
        floors = {
            { uiMapID = 303, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery2_" },
        },
        bosses = {
            { bossIndex = 1, npcID = 3974, name = "Houndmaster Loksey", floor = 1, x = 0.302, y = 0.846 },
            { bossIndex = 2, npcID = 6487, name = "Arcanist Doan",      floor = 1, x = 0.835, y = 0.740 },
        },
    },
    ["ScarletMonasteryArmory"] = {
        floors = {
            { uiMapID = 304, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery3_" },
        },
        entrance = { floor = 1, x = 0.610, y = 0.945, angle = 0 },
        bosses = {
            { bossIndex = 1, npcID = 3975, name = "Herod", floor = 1, x = 0.785, y = 0.118 },
        },
    },
    ["ScarletMonasteryCathedral"] = {
        floors = {
            { uiMapID = 305, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery4_" },
        },
        entrance = { floor = 1, x = 0.618, y = 0.915, angle = 0 },
        bosses = {
            { bossIndex = 1, npcID = 4542, name = "High Inquisitor Fairbanks",  floor = 1, x = 0.555, y = 0.250 },
            { bossIndex = 2, npcID = 3976, name = "Scarlet Commander Mograine", floor = 1, x = 0.490, y = 0.285 },
            { bossIndex = 3, npcID = 3977, name = "High Inquisitor Whitemane",  floor = 1, x = 0.490, y = 0.165 },
        },
    },
    ["RazorfenDowns"] = {
        floors = {
            { uiMapID = 300, tiles = "Interface\\WorldMap\\RazorfenDowns\\RazorfenDowns1_" },
        },
        entrance = { floor = 1, x = 0.234, y = 0.185, angle = 90 },
        bosses = {
            { bossIndex = 1, npcID = 7355, name = "Tuten'kash",               floor = 1, x = 0.589, y = 0.342 },
            { bossIndex = 2, npcID = 7357, name = "Mordresh Fire Eye",        floor = 1, x = 0.860, y = 0.467 },
            { bossIndex = 3, npcID = 8567, name = "Glutton",                  floor = 1, x = 0.345, y = 0.664 },
            { bossIndex = 5, npcID = 7358, name = "Amnennar the Coldbringer", floor = 1, x = 0.455, y = 0.582 },
        },
    },
    ["Uldaman"] = {
        floors = {
            { uiMapID = 230, tiles = "Interface\\WorldMap\\Uldaman\\Uldaman1_" },
            { uiMapID = 231, tiles = "Interface\\WorldMap\\Uldaman\\Uldaman2_" },
        },
        entrance = { floor = 1, x = 0.679, y = 0.725, angle = 0 },
        bosses = {
            { bossIndex = 2,  npcID = 6906, name = "Baelog",               floor = 1, x = 0.584, y = 0.920 },
            { bossIndex = 4,  npcID = 6910, name = "Revelosh",             floor = 1, x = 0.534, y = 0.725 },
            { bossIndex = 5,  npcID = 7228, name = "Ironaya",              floor = 1, x = 0.372, y = 0.739 },
            { bossIndex = 7,  npcID = 7206, name = "Ancient Stone Keeper", floor = 1, x = 0.475, y = 0.440 },
            { bossIndex = 8,  npcID = 7291, name = "Galgann Firehammer",   floor = 1, x = 0.267, y = 0.327 },
            { bossIndex = 9,  npcID = 4854, name = "Grimlok",              floor = 1, x = 0.219, y = 0.256 },
            { bossIndex = 10, npcID = 2748, name = "Archaedas",            floor = 2, x = 0.553, y = 0.504 },
        },
    },
    ["Zul'Farrak"] = {
        floors = {
            { texture = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ZulFarrakMap", texBottom = 683 / 1024 },
        },
        entrance = { floor = 1, x = 0.552, y = 0.880, angle = 0 },
        bosses = {
            { bossIndex = 1,  npcID = 8127,  name = "Antu'sul",              floor = 1, x = 0.646, y = 0.276 },
            { bossIndex = 4,  npcID = 7271,  name = "Witch Doctor Zum'rah",  floor = 1, x = 0.442, y = 0.176 },
            { bossIndex = 6,  npcID = 7275,  name = "Shadowpriest Sezz'ziz", floor = 1, x = 0.296, y = 0.174 },
            { bossIndex = 7,  npcID = 10081, name = "Dustwraith",            floor = 1, x = 0.310, y = 0.160 },
            { bossIndex = 11, npcID = 7273,  name = "Gahz'rilla",            floor = 1, x = 0.312, y = 0.414 },
            { bossIndex = 12, npcID = 7267,  name = "Chief Ukorz Sandscalp", floor = 1, x = 0.422, y = 0.329 },
            { bossIndex = 3,  npcID = 10080, name = "Sandarr Dunereaver",    floor = 1, x = 0.524, y = 0.428 },
            { bossIndex = 13, npcID = 10082, name = "Zerillis",              floor = 1, x = 0.548, y = 0.401 },
        },
    },
    ["Maraudon"] = {
        floors = {
            { uiMapID = 280, tiles = "Interface\\WorldMap\\Maraudon\\Maraudon1_" },
            { uiMapID = 281, tiles = "Interface\\WorldMap\\Maraudon\\Maraudon2_" },
        },
        entrance = { floor = 1, x = 0.618, y = 0.281, angle = 0 },
        bosses = {
            { bossIndex = 2,  npcID = 13282, name = "Noxxion",               floor = 1, x = 0.362, y = 0.098 },
            { bossIndex = 3,  npcID = 12258, name = "Razorlash",             floor = 1, x = 0.166, y = 0.344 },
            { bossIndex = 5,  npcID = 12236, name = "Lord Vyletongue",       floor = 1, x = 0.378, y = 0.704 },
            { bossIndex = 6,  npcID = 12237, name = "Meshlok the Harvester", floor = 1, x = 0.246, y = 0.874 },
            { bossIndex = 7,  npcID = 12225, name = "Celebras the Cursed",   floor = 2, x = 0.245, y = 0.143 },
            { bossIndex = 8,  npcID = 12203, name = "Landslide",             floor = 2, x = 0.408, y = 0.487 },
            { bossIndex = 9,  npcID = 13601, name = "Tinkerer Gizlock",      floor = 2, x = 0.484, y = 0.686 },
            { bossIndex = 10, npcID = 13596, name = "Rotgrip",               floor = 2, x = 0.413, y = 0.817 },
            { bossIndex = 11, npcID = 12201, name = "Princess Theradras",    floor = 2, x = 0.258, y = 0.788 },
        },
    },
    ["TheTempleOfAtal'Hakkar"] = {
        floors = {
            { uiMapID = 220, tiles = "Interface\\WorldMap\\TheTempleOfAtalHakkar\\TheTempleOfAtalHakkar1_" },
        },
        bosses = {
            { bossIndex = 2,  npcID = 8580, name = "Atal'alarion",          floor = 1, x = 0.500, y = 0.500 },
            { bossIndex = 4,  npcID = 8443, name = "Avatar of Hakkar",      floor = 1, x = 0.243, y = 0.459 },
            { bossIndex = 5,  npcID = 5710, name = "Jammal'an the Prophet", floor = 1, x = 0.760, y = 0.370 },
            { bossIndex = 6,  npcID = 5711, name = "Ogom the Wretched",     floor = 1, x = 0.780, y = 0.385 },
            { bossIndex = 7,  npcID = 5721, name = "Dreamscythe",           floor = 1, x = 0.430, y = 0.865 },
            { bossIndex = 8,  npcID = 5720, name = "Weaver",                floor = 1, x = 0.478, y = 0.830 },
            { bossIndex = 10, npcID = 5719, name = "Morphaz",               floor = 1, x = 0.461, y = 0.845 },
            { bossIndex = 9,  npcID = 5722, name = "Hazzas",                floor = 1, x = 0.448, y = 0.851 },
            { bossIndex = 11, npcID = 5709, name = "Shade of Eranikus",     floor = 1, x = 0.686, y = 0.874 },
        },
    },
    ["BlackrockDepths"] = {
        floors = {
            { uiMapID = 242, tiles = "Interface\\WorldMap\\BlackrockDepths\\BlackrockDepths1_" },
            { uiMapID = 243, tiles = "Interface\\WorldMap\\BlackrockDepths\\BlackrockDepths2_" },
        },
        entrance = { floor = 1, x = 0.329, y = 0.794, angle = 0 },
        bosses = {
            { bossIndex = 2,  npcID = 9018, name = "High Interrogator Gerstahn", floor = 1, x = 0.474, y = 0.922 },
            { bossIndex = 1,  npcID = 9025, name = "Lord Roccor",                floor = 1, x = 0.556, y = 0.670 },
            { bossIndex = 3,  npcID = 9319, name = "Houndmaster Grebmar",        floor = 1, x = 0.535, y = 0.573 },
            { bossIndex = 17, npcID = 9016, name = "Bael'Gar",                   floor = 1, x = 0.251, y = 0.534 },
            { bossIndex = 16, npcID = 9017, name = "Lord Incendius",             floor = 1, x = 0.564, y = 0.311 },
            { bossIndex = 15, npcID = 9056, name = "Fineous Darkvire",           floor = 1, x = 0.635, y = 0.211 },
            { bossIndex = 4,  npcID = 9027, name = "Gorosh the Dervish",         floor = 2, x = 0.530, y = 0.868 },
            { bossIndex = 5,  npcID = 9028, name = "Grizzle",                    floor = 2, x = 0.547, y = 0.883 },
            { bossIndex = 6,  npcID = 9029, name = "Eviscerator",                floor = 2, x = 0.547, y = 0.913 },
            { bossIndex = 7,  npcID = 9030, name = "Ok'thor the Breaker",        floor = 2, x = 0.530, y = 0.928 },
            { bossIndex = 8,  npcID = 9031, name = "Anub'shiah",                 floor = 2, x = 0.513, y = 0.913 },
            { bossIndex = 9,  npcID = 9032, name = "Hedrum the Creeper",         floor = 2, x = 0.513, y = 0.883 },
            { bossIndex = 10, npcID = 9024, name = "Pyromancer Loregrain",       floor = 2, x = 0.549, y = 0.948 },
            { bossIndex = 12, npcID = 9041, name = "Warder Stilgiss",            floor = 2, x = 0.602, y = 0.659 },
            { bossIndex = 18, npcID = 9033, name = "General Angerforge",         floor = 2, x = 0.363, y = 0.823 },
            { bossIndex = 19, npcID = 8983, name = "Golem Lord Argelmach",       floor = 2, x = 0.364, y = 0.651 },
            { bossIndex = 20, npcID = 9537, name = "Guzzler",                    floor = 2, x = 0.491, y = 0.680 },
            { bossIndex = 21, npcID = 9502, name = "Phalanx",                    floor = 2, x = 0.458, y = 0.564 },
            { bossIndex = 22, npcID = 9156, name = "Ambassador Flamelash",       floor = 2, x = 0.538, y = 0.485 },
            { bossIndex = 24, npcID = 9034, name = "Chest of The Seven",         floor = 2, x = 0.538, y = 0.247 },
            { bossIndex = 25, npcID = 9938, name = "Magmus",                     floor = 2, x = 0.796, y = 0.118 },
            { bossIndex = 26, npcID = 8929, name = "Princess Moira Bronzebeard", floor = 2, x = 0.920, y = 0.110 },
            { bossIndex = 27, npcID = 9019, name = "Emperor Dagran Thaurissan",  floor = 2, x = 0.909, y = 0.118 },
        },
    },
    ["DireMaulEast"] = {
        floors = {
            { uiMapID = 240, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul6_" },
            { uiMapID = 239, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul5_" },
        },
        entrance = { floor = 1, x = 0.281, y = 0.554, angle = 180 },
        bosses = {
            { bossIndex = 2, npcID = 11490, name = "Zevrim Thornhoof",      floor = 1, x = 0.575, y = 0.743 },
            { bossIndex = 3, npcID = 13280, name = "Hydrospawn",            floor = 1, x = 0.536, y = 0.715 },
            { bossIndex = 5, npcID = 11492, name = "Alzzin the Wildshaper", floor = 1, x = 0.566, y = 0.288 },
            { bossIndex = 4, npcID = 14327, name = "Lethtendris",           floor = 2, x = 0.438, y = 0.481 },
        },
    },
    ["DireMaulWest"] = {
        floors = {
            { uiMapID = 236, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul2_" },
            { uiMapID = 237, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul3_" },
            { uiMapID = 238, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul4_" },
        },
        entrance = { floor = 1, x = 0.935, y = 0.507, angle = 180, labelPos = "top" },
        bosses = {
            { bossIndex = 1, npcID = 11489, name = "Tendris Warpwood",   floor = 1, x = 0.336, y = 0.536 },
            { bossIndex = 2, npcID = 11488, name = "Illyanna Ravenoak",  floor = 1, x = 0.203, y = 0.776 },
            { bossIndex = 3, npcID = 11487, name = "Magister Kalendris", floor = 2, x = 0.338, y = 0.450 },
            { bossIndex = 4, npcID = 11467, name = "Tsu'zee",            floor = 2, x = 0.322, y = 0.143 },
            { bossIndex = 5, npcID = 11496, name = "Immol'thar",         floor = 3, x = 0.349, y = 0.575 },
            { bossIndex = 6, npcID = 11486, name = "Prince Tortheldrin", floor = 3, x = 0.622, y = 0.231 },
        },
    },
    ["DireMaulNorth"] = {
        floors = {
            { uiMapID = 235, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul1_" },
        },
        entrance = { floor = 1, x = 0.717, y = 0.924, angle = 0 },
        bosses = {
            { bossIndex = 1, npcID = 14326, name = "Guard Mol'dar",         floor = 1, x = 0.695, y = 0.760 },
            { bossIndex = 2, npcID = 14322, name = "Stomper Kreeg",         floor = 1, x = 0.612, y = 0.692 },
            { bossIndex = 3, npcID = 14321, name = "Guard Fengus",          floor = 1, x = 0.494, y = 0.780 },
            { bossIndex = 4, npcID = 14323, name = "Guard Slip'kik",        floor = 1, x = 0.266, y = 0.571 },
            { bossIndex = 6, npcID = 14325, name = "Captain Kromcrush",     floor = 1, x = 0.318, y = 0.506 },
            { bossIndex = 7, npcID = 14324, name = "Cho'Rush the Observer", floor = 1, x = 0.300, y = 0.290 },
            { bossIndex = 8, npcID = 11501, name = "King Gordok",           floor = 1, x = 0.319, y = 0.229 },
        },
    },
    ["Stratholme"] = {
        -- Floor 1: Living Side (Crusaders' Square), Floor 2: Undead Side (The Gauntlet)
        floors = {
            { uiMapID = 317, tiles = "Interface\\WorldMap\\Stratholme\\Stratholme1_" },
            { uiMapID = 318, tiles = "Interface\\WorldMap\\Stratholme\\Stratholme2_" },
        },
        entrances = {
            { floor = 1, x = 0.675, y = 0.877, angle = 0 },
            { floor = 2, x = 0.658, y = 0.902, angle = 0 },
        },
        bosses = {
            { bossIndex = 1,  npcID = 10393, name = "Skul",                   floor = 1, x = 0.574, y = 0.652 },
            { bossIndex = 3,  npcID = 11058, name = "Ezra Grimm",             floor = 1, x = 0.640, y = 0.720 },
            { bossIndex = 4,  npcID = 10558, name = "Hearthsinger Forresten", floor = 1, x = 0.605, y = 0.327 },
            { bossIndex = 5,  npcID = 10516, name = "The Unforgiven",         floor = 1, x = 0.734, y = 0.204 },
            { bossIndex = 7,  npcID = 10808, name = "Timmy the Cruel",        floor = 1, x = 0.495, y = 0.180 },
            { bossIndex = 6,  npcID = 11143, name = "Postmaster Malown",      floor = 1, x = 0.558, y = 0.684 },
            { bossIndex = 10, npcID = 10997, name = "Cannon Master Willey",   floor = 1, x = 0.042, y = 0.510 },
            { bossIndex = 11, npcID = 10811, name = "Archivist Galford",      floor = 1, x = 0.272, y = 0.750 },
            { bossIndex = 12, npcID = 10812, name = "Balnazzar",              floor = 1, x = 0.204, y = 0.818 },
            { bossIndex = 13, npcID = 10435, name = "Magistrate Barthilas",   floor = 2, x = 0.566, y = 0.161 },
            { bossIndex = 14, npcID = 10809, name = "Stonespine",             floor = 2, x = 0.649, y = 0.489 },
            { bossIndex = 17, npcID = 10437, name = "Nerub'enkan",            floor = 2, x = 0.572, y = 0.461 },
            { bossIndex = 15, npcID = 10436, name = "Baroness Anastari",      floor = 2, x = 0.745, y = 0.469 },
            { bossIndex = 18, npcID = 10438, name = "Maleki the Pallid",      floor = 2, x = 0.674, y = 0.227 },
            { bossIndex = 19, npcID = 10439, name = "Ramstein the Gorger",    floor = 2, x = 0.456, y = 0.198 },
            { bossIndex = 20, npcID = 10440, name = "Baron Rivendare",        floor = 2, x = 0.372, y = 0.199 },
        },
    },
    ["Scholomance"] = {
        floors = {
            { uiMapID = 306, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD1_" },
            { uiMapID = 307, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD2_" },
            { uiMapID = 308, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD3_" },
            { uiMapID = 309, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD4_" },
        },
        entrance = { floor = 1, x = 0.390, y = 0.652, angle = 0 },
        bosses = {
            { bossIndex = 2,  npcID = 10506, name = "Kirtonos the Herald",      floor = 2, x = 0.495, y = 0.043 },
            { bossIndex = 6,  npcID = 10433, name = "Marduk Blackpool",         floor = 2, x = 0.444, y = 0.639 },
            { bossIndex = 7,  npcID = 10432, name = "Vectus",                   floor = 2, x = 0.482, y = 0.662 },
            { bossIndex = 4,  npcID = 11622, name = "Rattlegore",               floor = 3, x = 0.313, y = 0.646 },
            { bossIndex = 9,  npcID = 10505, name = "Instructor Malicia",       floor = 3, x = 0.721, y = 0.706 },
            { bossIndex = 10, npcID = 11261, name = "Doctor Theolen Krastinov", floor = 3, x = 0.889, y = 0.462 },
            { bossIndex = 11, npcID = 10901, name = "Lorekeeper Polkelt",       floor = 3, x = 0.720, y = 0.225 },
            { bossIndex = 8,  npcID = 10508, name = "Ras Frostwhisper",         floor = 4, x = 0.406, y = 0.884 },
            { bossIndex = 12, npcID = 10507, name = "The Ravenian",             floor = 4, x = 0.675, y = 0.521 },
            { bossIndex = 13, npcID = 10504, name = "Lord Alexei Barov",        floor = 4, x = 0.844, y = 0.308 },
            { bossIndex = 14, npcID = 10502, name = "Lady Illucia Barov",       floor = 4, x = 0.670, y = 0.061 },
            { bossIndex = 15, npcID = 1853,  name = "Darkmaster Gandling",      floor = 4, x = 0.682, y = 0.302 },
        },
    },
}

-- Exterior Zone Map Tile Fallbacks (used if C_Map.GetMapArtLayerTextures is unavailable)
local ZONE_MAP_TILES_FALLBACK = {
    [1413] = "Interface\\WorldMap\\Barrens\\Barrens",
    [1416] = "Interface\\WorldMap\\Alterac\\Alterac",
    [1418] = "Interface\\WorldMap\\Badlands\\Badlands",
    [1420] = "Interface\\WorldMap\\Tirisfal\\Tirisfal",
    [1421] = "Interface\\WorldMap\\Silverpine\\Silverpine",
    [1422] = "Interface\\WorldMap\\WesternPlaguelands\\WesternPlaguelands",
    [1423] = "Interface\\WorldMap\\EasternPlaguelands\\EasternPlaguelands",
    [1426] = "Interface\\WorldMap\\DunMorogh\\DunMorogh",
    [1427] = "Interface\\WorldMap\\SearingGorge\\SearingGorge",
    [1428] = "Interface\\WorldMap\\BurningSteppes\\BurningSteppes",
    [1434] = "Interface\\WorldMap\\Stranglethorn\\Stranglethorn",
    [1435] = "Interface\\WorldMap\\SwampOfSorrows\\SwampOfSorrows",
    [1436] = "Interface\\WorldMap\\Westfall\\Westfall",
    [1437] = "Interface\\WorldMap\\Wetlands\\Wetlands",
    [1440] = "Interface\\WorldMap\\Ashenvale\\Ashenvale",
    [1443] = "Interface\\WorldMap\\Desolace\\Desolace",
    [1444] = "Interface\\WorldMap\\Feralas\\Feralas",
    [1445] = "Interface\\WorldMap\\Dustwallow\\Dustwallow",
    [1446] = "Interface\\WorldMap\\Tanaris\\Tanaris",
    [1447] = "Interface\\WorldMap\\Azshara\\Azshara",
    [1449] = "Interface\\WorldMap\\UngoroCrater\\UngoroCrater",
    [1453] = "Interface\\WorldMap\\Stormwind\\Stormwind",
    [1454] = "Interface\\WorldMap\\Ogrimmar\\Ogrimmar",
    [1455] = "Interface\\WorldMap\\Ironforge\\Ironforge",
}

-- Exterior / Approach Entrance Coordinates on Zone Maps keyed by AtlasLoot instance key
local DUNGEON_OUTER_ENTRANCES = {
    ["Ragefire"] = {
        mapID = 1454, x = 0.526, y = 0.490,
        label = "Ragefire Chasm Entrance",
        detail = "Dungeon entrance in the Cleft of Shadow",
    },
    ["WailingCaverns"] = {
        mapID = 1413, x = 0.460, y = 0.364,
        label = "Wailing Caverns Entrance",
        detail = "Cave entrance at Lushwater Oasis",
    },
    ["TheDeadmines"] = {
        mapID = 1436, x = 0.425, y = 0.717,
        label = "The Deadmines Entrance",
        detail = "Dungeon entrance in Moonbrook",
    },
    ["ShadowfangKeep"] = {
        mapID = 1421, x = 0.448, y = 0.678,
        label = "Shadowfang Keep Entrance",
        detail = "Dungeon entrance north of Pyrewood Village",
    },
    ["BlackfathomDeeps"] = {
        mapID = 1440, x = 0.145, y = 0.142,
        label = "Blackfathom Deeps Entrance",
        detail = "Dungeon entrance on the Zoram Strand",
    },
    ["TheStockade"] = {
        mapID = 1453, x = 0.524, y = 0.700,
        label = "The Stockade Entrance",
        detail = "Dungeon entrance in Stormwind's Canal District",
    },
    ["Gnomeregan"] = {
        mapID = 1426, x = 0.243, y = 0.398,
        label = "Gnomeregan Entrance",
        detail = "Take the elevator down in north-west Dun Morogh, then keep left through the tunnels to the portal",
    },
    ["RazorfenKraul"] = {
        mapID = 1413, x = 0.429, y = 0.902,
        label = "Razorfen Kraul Entrance",
        detail = "Southern Barrens, at the end of the thorny corridor",
    },
    ["ScarletMonasteryGraveyard"] = {
        mapID = 1420, x = 0.826, y = 0.338,
        label = "Scarlet Monastery Entrance",
        detail = "Inside the Scarlet Monastery courtyard; the Graveyard is the portal on the right",
    },
    ["ScarletMonasteryLibrary"] = {
        mapID = 1420, x = 0.826, y = 0.338,
        label = "Scarlet Monastery Entrance",
        detail = "Inside the Scarlet Monastery; the Library has its own portal door",
    },
    ["ScarletMonasteryArmory"] = {
        mapID = 1420, x = 0.826, y = 0.338,
        label = "Scarlet Monastery Entrance",
        detail = "Inside the Scarlet Monastery; the Armory door needs The Scarlet Key from the Library",
    },
    ["ScarletMonasteryCathedral"] = {
        mapID = 1420, x = 0.826, y = 0.338,
        label = "Scarlet Monastery Entrance",
        detail = "Inside the Scarlet Monastery; the Cathedral door needs The Scarlet Key from the Library",
    },
    ["RazorfenDowns"] = {
        mapID = 1413, x = 0.500, y = 0.920,
        label = "Razorfen Downs Entrance",
        detail = "Far south of the Barrens, at the border with Thousand Needles: through the thorny tunnel to the entrance",
    },
    ["Uldaman"] = {
        mapID = 1418, x = 0.443, y = 0.120,
        label = "Uldaman Entrance",
        detail = "Northern Badlands: through the excavation cave north of Angor Fortress to the stone door at the back",
    },
    ["Zul'Farrak"] = {
        mapID = 1446, x = 0.387, y = 0.200,
        label = "Zul'Farrak Entrance",
        detail = "North-west Tanaris, at the gate of the troll city",
    },
    ["Maraudon"] = {
        mapID = 1443, x = 0.291, y = 0.625,
        label = "Maraudon Entrance",
        detail = "Western Desolace: through the Valley of Spears into the cave mouth below the Maraudon cliffs",
    },
    ["TheTempleOfAtal'Hakkar"] = {
        mapID = 1435, x = 0.695, y = 0.535,
        label = "Sunken Temple Entrance",
        detail = "Swamp of Sorrows: dive into the Pool of Tears and follow the stairs down to the temple door",
    },
    ["BlackrockDepths"] = {
        mapID = 1427, x = 0.348, y = 0.840,
        label = "Blackrock Depths Entrance",
        detail = "Blackrock Mountain, between Searing Gorge and the Burning Steppes: take the chain down from the Blackrock Spire ledge and follow the lower path to the Depths portal",
    },
    ["LowerBlackrockSpire"] = {
        mapID = 1427, x = 0.348, y = 0.840,
        label = "Lower Blackrock Spire Entrance",
        detail = "Blackrock Mountain, between Searing Gorge and the Burning Steppes: climb to the upper ledge to the Blackrock Spire portal",
    },
    ["UpperBlackrockSpire"] = {
        mapID = 1427, x = 0.348, y = 0.840,
        label = "Upper Blackrock Spire Entrance",
        detail = "Blackrock Mountain, between Searing Gorge and the Burning Steppes: climb to the upper ledge to the Blackrock Spire portal, then through Lower Blackrock Spire to the sealed door",
    },
    ["DireMaulEast"] = {
        mapID = 1444, x = 0.590, y = 0.450,
        label = "Dire Maul Entrance",
        detail = "Central Feralas, inside the ruins of Eldre'Thalas: the East wing is reached through the Broken Commons and the gate on the east side",
    },
    ["DireMaulWest"] = {
        mapID = 1444, x = 0.590, y = 0.450,
        label = "Dire Maul Entrance",
        detail = "Central Feralas, inside the ruins of Eldre'Thalas: the West wing door, opened with the Crescent Key",
    },
    ["DireMaulNorth"] = {
        mapID = 1444, x = 0.590, y = 0.450,
        label = "Dire Maul Entrance",
        detail = "Central Feralas, inside the ruins of Eldre'Thalas: the North (Gordok) wing door, opened with the Crescent Key",
    },
    ["Scholomance"] = {
        mapID = 1422, x = 0.697, y = 0.732,
        label = "Scholomance Entrance",
        detail = "Caer Darrow, the island in Darrowmere Lake, Western Plaguelands: the crypt door at the back of the keep",
    },
    ["Stratholme"] = {
        mapID = 1423, x = 0.300, y = 0.150,
        label = "Stratholme Main Gate",
        detail = "North-west Eastern Plaguelands: the main gate of Stratholme (30.0, 15.0) & service entrance (44.0, 19.0)",
        extraEntrances = {
            {
                mapID = 1423, x = 0.440, y = 0.190,
                label = "Stratholme Service Entrance",
                detail = "North of the Eastern Plaguelands: the service entrance on the east side of the city",
            },
        },
    },
    -- OctoWoW (https://octowow.st/db/)
    ["CrescentGrove"] = {
        mapID = 1440, x = 0.515, y = 0.776,
        label = "Crescent Grove Entrance",
        detail = "Southern Ashenvale",
    },
    ["StormwindVault"] = {
        mapID = 1453, x = 0.556, y = 0.441,
        label = "Stormwind Vault Entrance",
        detail = "In Stormwind City",
    },
    ["HateforgeQuarry"] = {
        mapID = 1428, x = 0.972, y = 0.585,
        label = "Hateforge Quarry Entrance",
        detail = "Eastern edge of the Burning Steppes",
    },
    ["KarazhanCrypt"] = {
        mapID = 1430, x = 0.391, y = 0.721,
        label = "Karazhan Crypt Entrance",
        detail = "Next to Karazhan, in Deadwind Pass",
    },
    ["Onyxia"] = {
        mapID = 1445, x = 0.525, y = 0.761,
        label = "Onyxia's Lair Entrance",
        detail = "Wyrmbog, southern Dustwallow Marsh: the cave entrance guarded by dragonkin",
    },
}

local QUALITY_HEX = {
    [0] = "ff9d9d9d",
    [1] = "ffffffff",
    [2] = "ff1eff00",
    [3] = "ff0070dd",
    [4] = "ffa335ee",
    [5] = "ffff8000",
}

local function SafeSetFont(fs, size, flags)
    if not fs or not fs.SetFont then return end
    local fontPath = (fs.GetFont and fs:GetFont()) or Media.FONT_DEFAULT or _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    if flags and flags ~= "" then
        pcall(fs.SetFont, fs, fontPath, size or 11, flags)
    else
        pcall(fs.SetFont, fs, fontPath, size or 11)
    end
end

local function CleanBossText(str)
    if not str or type(str) ~= "string" then return "" end
    str = string.gsub(str, "|T.-|t", "")
    str = string.gsub(str, "|c%x%x%x%x%x%x%x%x", "")
    str = string.gsub(str, "|r", "")
    return string.gsub(str, "^%s*(.-)%s*$", "%1")
end

local function NormalizeName(str)
    if not str or type(str) ~= "string" then return "" end
    str = CleanBossText(str)
    str = string.lower(str)
    return string.gsub(str, "[%p%s]+", "")
end

-- Resolves map data for the currently selected AtlasLoot instance
function MapFrame:GetCurrentMapData()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.db or not AtlasLoot.db.GUI or not AtlasLoot.db.GUI.selected then
        return nil, nil, nil
    end
    local sel = AtlasLoot.db.GUI.selected
    local curMod, curInst, curBoss = sel[1], sel[2], sel[3] or 1
    if curMod ~= "AtlasLootJournal_DungeonsAndRaids" or not curInst then
        return nil, nil, nil
    end

    local mapData = DUNGEON_MAPS[curInst]
    if not mapData then
        -- Check if ForeverDungeonJournal added map data dynamically
        local fdj = _G.ForeverDungeonJournal_NS
        local fdjKey = AL_TO_FDJ_KEY[curInst]
        if fdj and fdj.DUNGEON_MAPS and fdjKey and fdj.DUNGEON_MAPS[fdjKey] then
            mapData = fdj.DUNGEON_MAPS[fdjKey]
        end
    end

    if not mapData or not mapData.floors or #mapData.floors == 0 then
        return nil, nil, nil
    end

    local moduleData = AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get(curMod)
    local iniTab = moduleData and moduleData[curInst]
    return mapData, curInst, iniTab, curBoss, sel[4] or 1
end

function MapFrame:HasMapForInstance(instKey)
    if not instKey then return false end
    local mapData = DUNGEON_MAPS[instKey]
    if not mapData then
        local fdj = _G.ForeverDungeonJournal_NS
        local fdjKey = AL_TO_FDJ_KEY[instKey]
        if fdj and fdj.DUNGEON_MAPS and fdjKey and fdj.DUNGEON_MAPS[fdjKey] then
            mapData = fdj.DUNGEON_MAPS[fdjKey]
        end
    end
    return (mapData and mapData.floors and #mapData.floors > 0) and true or false
end

function MapFrame:HasMapForCurrentInstance()
    local mapData = self:GetCurrentMapData()
    return mapData ~= nil
end

-- Localized Approach Descriptions for Dungeon Entrances across all 12 official Blizzard languages (enUS is default)
local DUNGEON_ENTRANCE_LOCALES = {
    ["deDE"] = {
        ["Ragefire"]                  = "Dungeoneingang in der Kluft der Schatten unterhalb von Orgrimmar",
        ["WailingCaverns"]            = "Höhleneingang in der Blühenden Oase südwestlich des Wegekreuzes im Brachland",
        ["TheDeadmines"]              = "Dungeoneingang durch das Scheunendach im Südwesten von Mondbruch (Westfall)",
        ["ShadowfangKeep"]            = "Dungeoneingang auf dem Hügel nördlich von Lohenscheit im Silberwald",
        ["BlackfathomDeeps"]          = "Dungeoneingang in den versunkenen Tempelruinen am Zoramstrand im Nordwesten des Eschentals",
        ["TheStockade"]               = "Dungeoneingang im Kanaldistrikt von Sturmwind",
        ["Gnomeregan"]                = "Mit dem Aufzug im Nordwesten von Dun Morogh hinabfahren und links durch die Uhrwerkgänge bis zum Portal folgen",
        ["RazorfenKraul"]             = "Südliches Brachland, am Ende der dornigen Schlucht nördlich des Großen Aufzugs",
        ["ScarletMonasteryGraveyard"] = "Im Innenhof des Scharlachroten Klosters im Nordosten von Tirisfal (rechtes Portal)",
        ["ScarletMonasteryLibrary"]   = "Im Innenhof des Scharlachroten Klosters (eigenes Portal zur Bibliothek)",
        ["ScarletMonasteryArmory"]    = "Im Scharlachroten Kloster; das Tor zur Waffenkammer benötigt den Scharlachroten Schlüssel aus der Bibliothek",
        ["ScarletMonasteryCathedral"] = "Im Scharlachroten Kloster; das Tor zur Kathedrale benötigt den Scharlachroten Schlüssel aus der Bibliothek",
        ["RazorfenDowns"]             = "Ganz im Süden des Brachlands an der Grenze zu Tausend Nadeln: durch den Dornentunnel zum Eingang",
        ["Uldaman"]                   = "Nördliches Ödland: durch die Ausgrabungshöhle nördlich der Festung Angor bis zum Steintor am Ende",
        ["Zul'Farrak"]                = "Nordwestliches Tanaris, am Haupttor der Trollstadt westlich von Gadgetzan",
        ["Maraudon"]                  = "Westliches Desolace: durch das Tal der Speere in den Höhleneingang unterhalb der Klippen von Maraudon",
        ["TheTempleOfAtal'Hakkar"]    = "Sümpfe des Elends: im Tränenteich abtauchen und den Stufen hinab bis zum Tempeltor folgen",
        ["BlackrockDepths"]           = "Schwarzfels (zwischen Sengender Schlucht und Brennender Steppe): über die Kette hinab zum unteren Pfad und weiter zum Portal der Schwarzfelstiefen",
        ["LowerBlackrockSpire"]       = "Schwarzfels (zwischen Sengender Schlucht und Brennender Steppe): über den oberen Vorsprung zum Portal der Schwarzfelsspitze",
        ["UpperBlackrockSpire"]       = "Schwarzfels: über den oberen Vorsprung in die Schwarzfelsspitze und links die Stufen hinauf zum versiegelten Tor",
        ["DireMaulEast"]              = "Zentrales Feralas in den Ruinen von Eldre'Thalas: Zugang zum Ostflügel über die Zerbrochenen Allmenden auf der Ostseite",
        ["DireMaulWest"]              = "Zentrales Feralas in den Ruinen von Eldre'Thalas: Westflügel-Tor (wird mit dem Mondsichelschlüssel geöffnet)",
        ["DireMaulNorth"]             = "Zentrales Feralas in den Ruinen von Eldre'Thalas: Nordflügel-Tor der Gordok (wird mit dem Mondsichelschlüssel geöffnet)",
        ["Scholomance"]               = "Caer Darrow auf der Insel im Darrowmeresee (Westliche Pestländer): durch die Kryptatür an der Rückseite der Festung",
        ["Stratholme"]                = "Nordwestliche Östliche Pestländer: Haupttor von Stratholme (30.0, 15.0) & Dienstboteneingang im Osten (44.0, 19.0)",
    },
    ["frFR"] = {
        ["CrescentGrove"]             = "Au sud d'Orneval",
        ["StormwindVault"]            = "Dans la cité de Hurlevent",
        ["HateforgeQuarry"]           = "Bord est des steppes Ardentes",
        ["KarazhanCrypt"]             = "À côté de Karazhan, au défilé de Deuillevent",
        ["Onyxia"]                    = "Tourbière des wyrms, au sud du marais d'Âprefange : la grotte gardée par des draconides",
        ["Ragefire"]                  = "Entrée du donjon dans la Faille de l'Ombre sous Orgrimmar",
        ["WailingCaverns"]            = "Entrée de la grotte à l'oasis des Eaux-Vertes dans les Tarides",
        ["TheDeadmines"]              = "Entrée du donjon à Ruisselune (Marche de l'Ouest)",
        ["ShadowfangKeep"]            = "Entrée du donjon au nord du village de Bois-du-Bûcher (Forêt des Pins-Argentés)",
        ["BlackfathomDeeps"]          = "Entrée du donjon sur la grève de Zoram (Orneval)",
        ["TheStockade"]               = "Entrée du donjon dans le quartier des Canaux de Hurlevent",
        ["Gnomeregan"]                = "Prenez l'ascenseur au nord-ouest de Dun Morogh puis gardez la gauche dans les tunnels jusqu'au portail",
        ["RazorfenKraul"]             = "Sud des Tarides, au bout du couloir d'épines",
        ["ScarletMonasteryGraveyard"] = "Dans la cour du Monastère écarlate (portail de droite)",
        ["ScarletMonasteryLibrary"]   = "Dans la cour du Monastère écarlate (portail de la Bibliothèque)",
        ["ScarletMonasteryArmory"]    = "Dans le Monastère écarlate ; la porte de l'Armurerie nécessite la Clé écarlate",
        ["ScarletMonasteryCathedral"] = "Dans le Monastère écarlate ; la porte de la Cathédrale nécessite la Clé écarlate",
        ["RazorfenDowns"]             = "Extrême sud des Tarides, à la frontière des Mille Pointes, à travers le tunnel d'épines",
        ["Uldaman"]                   = "Nord des Terres ingrates : à travers la grotte de fouilles au nord de la forteresse d'Angor",
        ["Zul'Farrak"]                = "Nord-ouest de Tanaris, devant la porte de la cité trolle",
        ["Maraudon"]                  = "Ouest de Désolace : à travers la vallée des Lances jusqu'à l'entrée de la grotte sous les falaises de Maraudon",
        ["TheTempleOfAtal'Hakkar"]    = "Marais des Chagrins : plongez dans le Bassin des Larmes et suivez les marches jusqu'à la porte du temple",
        ["BlackrockDepths"]           = "Mont Rochenoire : descendez par la chaîne jusqu'au chemin inférieur menant au portail des Profondeurs",
        ["LowerBlackrockSpire"]       = "Mont Rochenoire : montez sur la corniche supérieure jusqu'au portail du Pic Rochenoire",
        ["UpperBlackrockSpire"]       = "Mont Rochenoire : par le portail du Pic Rochenoire puis jusqu'à la porte scellée",
        ["DireMaulEast"]              = "Centre de Féralas, dans les ruines d'Eldre'Thalas (aile Est)",
        ["DireMaulWest"]              = "Centre de Féralas, dans les ruines d'Eldre'Thalas (aile Ouest, ouverte avec la Clé en croissant)",
        ["DireMaulNorth"]             = "Centre de Féralas, dans les ruines d'Eldre'Thalas (aile Nord, ouverte avec la Clé en croissant)",
        ["Scholomance"]               = "Caer Darrow, sur l'île du lac Darrowmere (Maleterres de l'Ouest) : porte de la crypte à l'arrière du donjon",
        ["Stratholme"]                = "Nord des Maleterres de l'Est : grande porte de Stratholme (30.0, 15.0) et entrée de service (44.0, 19.0)",
    },
    ["esES"] = {
        ["Ragefire"]                  = "Entrada de la mazmorra en el Circo de las Sombras bajo Orgrimmar",
        ["WailingCaverns"]            = "Entrada de la cueva en el Oasis Aguaverde en Los Baldíos",
        ["TheDeadmines"]              = "Entrada de la mazmorra en Arroyo de la Luna (Páramos de Poniente)",
        ["ShadowfangKeep"]            = "Entrada de la mazmorra al norte de la Aldea Piroleña (Bosque de Argénteos)",
        ["BlackfathomDeeps"]          = "Entrada de la mazmorra en la Ensenada de Zoram (Vallefresno)",
        ["TheStockade"]               = "Entrada de la mazmorra en el Distrito de los Canales de Ventormenta",
        ["Gnomeregan"]                = "Toma el ascensor en el noroeste de Dun Morogh y mantente a la izquierda por los túneles hasta el portal",
        ["RazorfenKraul"]             = "Sur de Los Baldíos, al final del corredor de espinas",
        ["ScarletMonasteryGraveyard"] = "En el patio del Monasterio Escarlata (portal de la derecha)",
        ["ScarletMonasteryLibrary"]   = "En el patio del Monasterio Escarlata (portal de la Biblioteca)",
        ["ScarletMonasteryArmory"]    = "En el Monasterio Escarlata; la puerta de la Armería requiere la Llave Escarlata",
        ["ScarletMonasteryCathedral"] = "En el Monasterio Escarlata; la puerta de la Catedral requiere la Llave Escarlata",
        ["RazorfenDowns"]             = "Extremo sur de Los Baldíos, en la frontera con Las Mil Agujas, a través del túnel de espinas",
        ["Uldaman"]                   = "Norte de las Tierras Inhóspitas: a través de la cueva de excavación al norte de la Fortaleza de Angor",
        ["Zul'Farrak"]                = "Noroeste de Tanaris, frente a la puerta de la ciudad trol",
        ["Maraudon"]                  = "Oeste de Desolace: a través del Valle de las Lanzas hacia la entrada de la cueva bajo los acantilados de Maraudon",
        ["TheTempleOfAtal'Hakkar"]    = "Pantano de las Penas: sumérgete en la Charca de las Lágrimas y baja las escaleras hasta la puerta del templo",
        ["BlackrockDepths"]           = "Montaña Roca Negra: baja por la cadena hacia el camino inferior hasta el portal de las Profundidades",
        ["LowerBlackrockSpire"]       = "Montaña Roca Negra: sube a la cornisa superior hasta el portal de la Cumbre de Roca Negra",
        ["UpperBlackrockSpire"]       = "Montaña Roca Negra: entra por la Cumbre de Roca Negra hasta la puerta sellada",
        ["DireMaulEast"]              = "Centro de Feralas, en las ruinas de Eldre'Thalas (ala Este)",
        ["DireMaulWest"]              = "Centro de Feralas, en las ruinas de Eldre'Thalas (ala Oeste, requiere la Llave creciente)",
        ["DireMaulNorth"]             = "Centro de Feralas, en las ruinas de Eldre'Thalas (ala Norte, requiere la Llave creciente)",
        ["Scholomance"]               = "Caer Darrow, en la isla del Lago Darrowmere (Tierras de la Peste del Oeste): puerta de la cripta detrás de la fortaleza",
        ["Stratholme"]                = "Norte de las Tierras de la Peste del Este: puerta principal de Stratholme (30.0, 15.0) y entrada de servicio (44.0, 19.0)",
    },
    ["ruRU"] = {
        ["Ragefire"]                  = "Вход в подземелье в Расселине Теней под Оргриммаром",
        ["WailingCaverns"]            = "Вход в пещеру у Цветущего оазиса в Степях",
        ["TheDeadmines"]              = "Вход в подземелье в Луноречье (Западный Край)",
        ["ShadowfangKeep"]            = "Вход в подземелье к северу от деревни Погребальных Костров (Серебряный бор)",
        ["BlackfathomDeeps"]          = "Вход в подземелье на взморье Зорам (Ясеневый лес)",
        ["TheStockade"]               = "Вход в подземелье в Квартале Каналов Штормграда",
        ["Gnomeregan"]                = "Спуститесь на лифте на северо-западе Дун Морога и держитесь левой стороны туннелей до портала",
        ["RazorfenKraul"]             = "Южные Степи, в конце тернистого ущелья к северу от Великого подъемника",
        ["ScarletMonasteryGraveyard"] = "Во дворе Монастыря Алого ордена (правый портал)",
        ["ScarletMonasteryLibrary"]   = "Во дворе Монастыря Алого ордена (портал Библиотеки)",
        ["ScarletMonasteryArmory"]    = "В Монастыре Алого ордена; для двери Оружейной нужен Алый ключ из Библиотеки",
        ["ScarletMonasteryCathedral"] = "В Монастыре Алого ордена; для двери Собора нужен Алый ключ из Библиотеки",
        ["RazorfenDowns"]             = "На самом юге Степей, на границе с Тысячей Игл, через тернистый туннель ко входу",
        ["Uldaman"]                   = "Север Бесплодных земель: через пещеру раскопок к северу от крепости Ангор до каменных врат",
        ["Zul'Farrak"]                = "Северо-запад Танариса, у ворот города троллей к западу от Прибамбасска",
        ["Maraudon"]                  = "Запад Пустошей: через Долину Копий ко входу в пещеру под утесами Мародона",
        ["TheTempleOfAtal'Hakkar"]    = "Болото Печали: нырните в Пруд Слез и спуститесь по ступеням к дверям храма",
        ["BlackrockDepths"]           = "Черная гора: спуститесь по цепи на нижнюю тропу к порталу Глубин Черной горы",
        ["LowerBlackrockSpire"]       = "Черная гора: поднимитесь на верхний уступ к порталу Пика Черной горы",
        ["UpperBlackrockSpire"]       = "Черная гора: через портал Пика Черной горы к запечатанным вратам",
        ["DireMaulEast"]              = "Центральный Фералас, в руинах Эльдре'Таласа (восточное крыло)",
        ["DireMaulWest"]              = "Центральный Фералас, в руинах Эльдре'Таласа (западное крыло, открывается Серповидным ключом)",
        ["DireMaulNorth"]             = "Центральный Фералас, в руинах Эльдре'Таласа (северное крыло Гордока, открывается Серповидным ключом)",
        ["Scholomance"]               = "Каэр Дарроу на острове озера Дарроумир (Западные Чумные земли): дверь склепа за крепостью",
        ["Stratholme"]                = "Север Восточных Чумных земель: главные врата Стратхольма (30.0, 15.0) и черный ход (44.0, 19.0)",
    },
    ["ptBR"] = {
        ["Ragefire"]                  = "Entrada da masmorra no Circo das Sombras sob Orgrimmar",
        ["WailingCaverns"]            = "Entrada da caverna no Oásis das Águas Claras nos Sertões",
        ["TheDeadmines"]              = "Entrada da masmorra em Arroio da Lua (Cerro Oeste)",
        ["ShadowfangKeep"]            = "Entrada da masmorra ao norte do Vilarejo Lenha Verde (Floresta de Pinhaprata)",
        ["BlackfathomDeeps"]          = "Entrada da masmorra na Praia de Zoram (Vale Gris)",
        ["TheStockade"]               = "Entrada da masmorra no Distrito dos Canais de Ventobravo",
        ["Gnomeregan"]                = "Pegue o elevador no noroeste de Dun Morogh e mantenha-se à esquerda pelos túneis até o portal",
        ["RazorfenKraul"]             = "Sul dos Sertões, no final do corredor de espinhos",
        ["ScarletMonasteryGraveyard"] = "No pátio do Monastério Escarlate (portal à direita)",
        ["ScarletMonasteryLibrary"]   = "No pátio do Monastério Escarlate (portal da Biblioteca)",
        ["ScarletMonasteryArmory"]    = "No Monastério Escarlate; a porta do Arsenal requer a Chave Escarlate",
        ["ScarletMonasteryCathedral"] = "No Monastério Escarlate; a porta da Catedral requer a Chave Escarlate",
        ["RazorfenDowns"]             = "Extremo sul dos Sertões, na fronteira com Mil Agulhas, através do túnel de espinhos",
        ["Uldaman"]                   = "Norte dos Ermos: através da caverna de escavação ao norte da Fortaleza Angor",
        ["Zul'Farrak"]                = "Noroeste de Tanaris, no portão da cidade trólica",
        ["Maraudon"]                  = "Oeste de Desolação: através do Vale das Lanças até a entrada da caverna sob os penhascos de Maraudon",
        ["TheTempleOfAtal'Hakkar"]    = "Pântano das Mágoas: mergulhe no Poço das Lágrimas e siga as escadas até a porta do templo",
        ["BlackrockDepths"]           = "Montanha Rocha Negra: desça pela corrente até o caminho inferior para o portal do Abismo Rocha Negra",
        ["LowerBlackrockSpire"]       = "Montanha Rocha Negra: suba até a borda superior para o portal do Pico da Rocha Negra",
        ["UpperBlackrockSpire"]       = "Montanha Rocha Negra: pelo portal do Pico da Rocha Negra até a porta selada",
        ["DireMaulEast"]              = "Centro de Feralas, nas ruínas de Eldre'Thalas (ala Leste)",
        ["DireMaulWest"]              = "Centro de Feralas, nas ruínas de Eldre'Thalas (ala Oeste, aberta com a Chave Crescente)",
        ["DireMaulNorth"]             = "Centro de Feralas, nas ruínas de Eldre'Thalas (ala Norte, aberta com a Chave Crescente)",
        ["Scholomance"]               = "Caer Darrow, na ilha do Lago Darrowmere (Terras Pestilentas Ocidentais): porta da cripta atrás da fortaleza",
        ["Stratholme"]                = "Norte das Terras Pestilentas Orientais: portão principal de Stratholme (30.0, 15.0) e entrada de serviço (44.0, 19.0)",
    },
    ["itIT"] = {
        ["Ragefire"]                  = "Ingresso della spedizione nel Burrone delle Ombre sotto Orgrimmar",
        ["WailingCaverns"]            = "Ingresso della caverna nell'Oasi delle Acque Rigogliose nelle Savane",
        ["TheDeadmines"]              = "Ingresso della spedizione a Ruscelloluna (Marche Occidentali)",
        ["ShadowfangKeep"]            = "Ingresso della spedizione a nord del Villaggio di Rovonero (Selva Pinargento)",
        ["BlackfathomDeeps"]          = "Ingresso della spedizione sulla Riva di Zoram (Valtetrea)",
        ["TheStockade"]               = "Ingresso della spedizione nel Distretto dei Canali di Roccavento",
        ["Gnomeregan"]                = "Prendi l'ascensore nel nord-ovest di Dun Morogh e tieni la sinistra nei tunnel fino al portale",
        ["RazorfenKraul"]             = "Sud delle Savane, alla fine del corridoio di spine",
        ["ScarletMonasteryGraveyard"] = "Nel cortile del Monastero Scarlatto (portale di destra)",
        ["ScarletMonasteryLibrary"]   = "Nel cortile del Monastero Scarlatto (portale della Biblioteca)",
        ["ScarletMonasteryArmory"]    = "Nel Monastero Scarlatto; la porta dell'Armeria richiede la Chiave Scarlatta",
        ["ScarletMonasteryCathedral"] = "Nel Monastero Scarlatto; la porta della Cattedrale richiede la Chiave Scarlatta",
        ["RazorfenDowns"]             = "Estremo sud delle Savane, al confine con Millepicchi, attraverso il tunnel di spine",
        ["Uldaman"]                   = "Nord delle Maleterre: attraverso la grotta di scavo a nord della Fortezza di Angor",
        ["Zul'Farrak"]                = "Nord-ovest di Tanaris, davanti al cancello della città dei troll",
        ["Maraudon"]                  = "Ovest di Desolanda: attraverso la Valle delle Lance fino all'ingresso della grotta sotto le scogliere di Maraudon",
        ["TheTempleOfAtal'Hakkar"]    = "Palude del Dolore: immergiti nella Pozza delle Lacrime e segui i gradini fino alla porta del tempio",
        ["BlackrockDepths"]           = "Montagna Roccia Nera: scendi lungo la catena fino al sentiero inferiore per il portale dei Sotterranei",
        ["LowerBlackrockSpire"]       = "Montagna Roccia Nera: sali sulla sporgenza superiore fino al portale dei Bastioni",
        ["UpperBlackrockSpire"]       = "Montagna Roccia Nera: attraverso il portale dei Bastioni fino alla porta sigillata",
        ["DireMaulEast"]              = "Centro di Feralas, nelle rovine di Eldre'Thalas (ala Est)",
        ["DireMaulWest"]              = "Centro di Feralas, nelle rovine di Eldre'Thalas (ala Ovest, aperta con la Chiave Crescente)",
        ["DireMaulNorth"]             = "Centro di Feralas, nelle rovine di Eldre'Thalas (ala Nord, aperta con la Chiave Crescente)",
        ["Scholomance"]               = "Caer Darrow, sull'isola del Lago Darrowmere (Terre Infette Occidentali): porta della cripta sul retro della fortezza",
        ["Stratholme"]                = "Nord delle Terre Infette Orientali: cancello principale di Stratholme (30.0, 15.0) e ingresso di servizio (44.0, 19.0)",
    },
    ["koKR"] = {
        ["Ragefire"]                  = "오그리마 지하 어둠의 골짜기에 있는 던전 입구",
        ["WailingCaverns"]            = "불모의 땅 십자로 남서쪽 메마른 오아시스의 동굴 입구",
        ["TheDeadmines"]              = "서부 몰락지대 문브룩 남서쪽 헛간을 통한 던전 입구",
        ["ShadowfangKeep"]            = "은빛소나무 숲 장작나무 마을 북쪽 언덕 위 던전 입구",
        ["BlackfathomDeeps"]          = "잿빛골짜기 북서쪽 조람 해안의 수중 사원 폐허 입구",
        ["TheStockade"]               = "스톰윈드 운하 지구에 있는 던전 입구",
        ["Gnomeregan"]                = "던 모로 북서쪽 승강기를 타고 내려간 뒤 왼쪽 터널을 따라 차원문으로 이동",
        ["RazorfenKraul"]             = "남부 불모의 땅 가시 덩굴 협곡 끝",
        ["ScarletMonasteryGraveyard"] = "티리스팔 숲 북동쪽 붉은십자군 수도원 안뜰 (오른쪽 차원문)",
        ["ScarletMonasteryLibrary"]   = "붉은십자군 수도원 안뜰 (도서관 전용 차원문)",
        ["ScarletMonasteryArmory"]    = "붉은십자군 수도원 내부 (도서관에서 얻는 붉은십자군 열쇠 필요)",
        ["ScarletMonasteryCathedral"] = "붉은십자군 수도원 내부 (도서관에서 얻는 붉은십자군 열쇠 필요)",
        ["RazorfenDowns"]             = "불모의 땅 최남단 버섯구름 봉우리 경계의 가시 덩굴 터널 안쪽",
        ["Uldaman"]                   = "황야의 땅 북부 앙고르 요새 북쪽 발굴 동굴 안쪽",
        ["Zul'Farrak"]                = "타나리스 북서쪽 트롤 도시 정문",
        ["Maraudon"]                  = "잊혀진 땅 서부 창들의 계곡을 지나 마라우돈 절벽 아래 동굴 입구",
        ["TheTempleOfAtal'Hakkar"]    = "슬픔의 늪 눈물의 연못 속으로 잠수하여 사원 계단 아래 문으로 이동",
        ["BlackrockDepths"]           = "검은바위 산 사슬을 타고 아래쪽 길을 따라 검은바위 나락 차원문으로 이동",
        ["LowerBlackrockSpire"]       = "검은바위 산 위쪽 난간을 따라 검은바위 첨탑 차원문으로 이동",
        ["UpperBlackrockSpire"]       = "검은바위 첨탑 차원문으로 진입한 뒤 봉인된 문으로 이동",
        ["DireMaulEast"]              = "페랄라스 중앙 엘드레탈라스 폐허 (동쪽 지구)",
        ["DireMaulWest"]              = "페랄라스 중앙 엘드레탈라스 폐허 (서쪽 지구, 초승달 열쇠 필요)",
        ["DireMaulNorth"]             = "페랄라스 중앙 엘드레탈라스 폐허 (북쪽 지구, 초승달 열쇠 필요)",
        ["Scholomance"]               = "서부 역병지대 다로우미어 호수의 카엘 다로우 요새 뒤편 납골당 문",
        ["Stratholme"]                = "동부 역병지대 북부 스트라솔름 정문 (30.0, 15.0) 및 후문 (44.0, 19.0)",
    },
    ["zhCN"] = {
        ["Ragefire"]                  = "奥格瑞玛下方暗影裂口内的副本入口",
        ["WailingCaverns"]            = "贫瘠之地十字路口西南甜水绿洲的洞穴入口",
        ["TheDeadmines"]              = "西部荒野月溪镇西南部谷仓内的副本入口",
        ["ShadowfangKeep"]            = "银松森林焚木村北面山上的副本入口",
        ["BlackfathomDeeps"]          = "灰谷西北部佐拉姆海岸水下神殿废墟入口",
        ["TheStockade"]               = "暴风城运河区的副本入口",
        ["Gnomeregan"]                = "在丹莫罗西北部乘升降梯向下，沿左侧隧道前往传送门",
        ["RazorfenKraul"]             = "贫瘠之地南部荆棘峡谷尽头",
        ["ScarletMonasteryGraveyard"] = "提瑞斯法林地东北部血色修道院庭院内（右侧传送门）",
        ["ScarletMonasteryLibrary"]   = "血色修道院庭院内（图书馆传送门）",
        ["ScarletMonasteryArmory"]    = "血色修道院内；军械库大门需要来自图书馆的血色十字军钥匙",
        ["ScarletMonasteryCathedral"] = "血色修道院内；大教堂大门需要来自图书馆的血色十字军钥匙",
        ["RazorfenDowns"]             = "贫瘠之地最南端与千针石林交界处，穿过荆棘隧道到达入口",
        ["Uldaman"]                   = "荒芜之地北部：穿过安戈尔要塞北面的挖掘洞穴到达尽头石门",
        ["Zul'Farrak"]                = "塔纳利斯西北部巨魔城市大门处",
        ["Maraudon"]                  = "凄凉之地西部：穿过长矛谷进入玛拉顿悬崖下的洞口",
        ["TheTempleOfAtal'Hakkar"]    = "悲伤沼泽：潜入泪水之池并沿台阶向下到达神庙大门",
        ["BlackrockDepths"]           = "黑石山：沿铁链下到下层小径前往黑石深渊传送门",
        ["LowerBlackrockSpire"]       = "黑石山：爬上上层平台前往黑石塔传送门",
        ["UpperBlackrockSpire"]       = "黑石山：进入黑石塔传送门后前往封印大门",
        ["DireMaulEast"]              = "菲拉斯中部埃德雷萨拉斯废墟（东区）",
        ["DireMaulWest"]              = "菲拉斯中部埃德雷萨拉斯废墟（西区，需月牙钥匙开启）",
        ["DireMaulNorth"]             = "菲拉斯中部埃德雷萨拉斯废墟（北区戈多克议会，需月牙钥匙开启）",
        ["Scholomance"]               = "西瘟疫之地达隆米尔湖凯尔达隆岛：要塞后方的地窖门",
        ["Stratholme"]                = "东瘟疫之地北部：斯坦索姆正门 (30.0, 15.0) 与后门 (44.0, 19.0)",
    },
    ["zhTW"] = {
        ["Ragefire"]                  = "奧格瑪下方暗影裂口內的副本入口",
        ["WailingCaverns"]            = "貧瘠之地十字路口西南甜水綠洲的洞穴入口",
        ["TheDeadmines"]              = "西部荒野月溪鎮西南部穀倉內的副本入口",
        ["ShadowfangKeep"]            = "銀松森林焚木村北面山上的副本入口",
        ["BlackfathomDeeps"]          = "梣谷西北部佐拉姆海岸水下神殿廢墟入口",
        ["TheStockade"]               = "暴風城運河區的副本入口",
        ["Gnomeregan"]                = "在丹莫洛西北部乘升降梯向下，沿左側隧道前往傳送門",
        ["RazorfenKraul"]             = "貧瘠之地南部荊棘峽谷盡頭",
        ["ScarletMonasteryGraveyard"] = "提瑞斯法林地東北部血色修道院庭院內（右側傳送門）",
        ["ScarletMonasteryLibrary"]   = "血色修道院庭院內（圖書館傳送門）",
        ["ScarletMonasteryArmory"]    = "血色修道院內；軍械庫大門需要來自圖書館的血色十字軍鑰匙",
        ["ScarletMonasteryCathedral"] = "血色修道院內；大教堂大門需要來自圖書館的血色十字軍鑰匙",
        ["RazorfenDowns"]             = "貧瘠之地最南端與千針石林交界處，穿過荊棘隧道到達入口",
        ["Uldaman"]                   = "荒蕪之地北部：穿過安戈爾要塞北面的挖掘洞穴到達盡頭石門",
        ["Zul'Farrak"]                = "塔納利斯西北部食人妖城市大門處",
        ["Maraudon"]                  = "淒涼之地西部：穿過長矛谷進入瑪拉頓懸崖下的洞口",
        ["TheTempleOfAtal'Hakkar"]    = "悲傷沼澤：潛入淚水之池並沿台階向下到達神廟大門",
        ["BlackrockDepths"]           = "黑石山：沿鐵鏈下到下層小徑前往黑石深淵傳送門",
        ["LowerBlackrockSpire"]       = "黑石山：爬上上層平台前往黑石塔傳送門",
        ["UpperBlackrockSpire"]       = "黑石山：進入黑石塔傳送門後前往封印大門",
        ["DireMaulEast"]              = "菲拉斯中部埃德雷薩拉斯廢墟（東區）",
        ["DireMaulWest"]              = "菲拉斯中部埃德雷薩拉斯廢墟（西區，需月牙鑰匙開啟）",
        ["DireMaulNorth"]             = "菲拉斯中部埃德雷薩拉斯廢墟（北區戈多克議會，需月牙鑰匙開啟）",
        ["Scholomance"]               = "西瘟疫之地達隆米爾湖凱爾達隆島：要塞後方的地窖門",
        ["Stratholme"]                = "東瘟疫之地北部：斯坦索姆正門 (30.0, 15.0) 與後門 (44.0, 19.0)",
    },
}
DUNGEON_ENTRANCE_LOCALES["esMX"] = DUNGEON_ENTRANCE_LOCALES["esES"]

function MapFrame:GetOuterEntrance(instKey)
    if not instKey then return nil end
    local outer = DUNGEON_OUTER_ENTRANCES[instKey]
    if not outer then
        local fdj = _G.ForeverDungeonJournal_NS
        local fdjKey = AL_TO_FDJ_KEY[instKey]
        if fdj and fdj.DB and fdjKey and fdj.DB[fdjKey] and fdj.DB[fdjKey].entrance then
            outer = fdj.DB[fdjKey].entrance
        end
    end
    if not outer then return nil end
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    local locTable = DUNGEON_ENTRANCE_LOCALES[loc]
    local localizedDetail = (locTable and locTable[instKey]) or outer.detail
    if localizedDetail ~= outer.detail then
        local copy = {}
        for k, v in pairs(outer) do copy[k] = v end
        copy.detail = localizedDetail
        return copy
    end
    return outer
end

local function LocalizeMapFreeText(text)
    if not text or text == "" then return "" end
    local QuestData = Prettier.QuestData
    if QuestData and QuestData.LocalizeFreeText then
        return QuestData:LocalizeFreeText(text)
    end
    return text
end

local function GetZoneNameByMapID(mapID)
    if not mapID then return "" end
    if _G.C_Map and _G.C_Map.GetMapInfo then
        local ok, info = pcall(_G.C_Map.GetMapInfo, mapID)
        if ok and info and info.name and info.name ~= "" then
            return info.name
        end
    end
    return ""
end

local function OpenEntranceOnWorldMap(ent, instTitle)
    if not ent or not ent.mapID or not ent.x or not ent.y then return end
    local zoneName = GetZoneNameByMapID(ent.mapID)
    local locLabel = LocalizeMapFreeText(ent.label or instTitle or Prettier.L.MapEntranceButton or "Instance Entrance")
    local locDetail = LocalizeMapFreeText(ent.detail or "")
    local loc = {
        mapID = ent.mapID,
        x = ent.x,
        y = ent.y,
        label = locLabel,
        zone = zoneName,
        detail = locDetail,
        markerType = "dungeon",
    }
    if Prettier.QuestFrame and Prettier.QuestFrame.ShowLocationOnWorldMap then
        Prettier.QuestFrame:ShowLocationOnWorldMap(loc, locLabel, locDetail ~= "" and locDetail or nil, false)
    elseif _G.C_Map and _G.C_Map.OpenWorldMap then
        pcall(_G.C_Map.OpenWorldMap, ent.mapID)
    end
end

-- Resolves the AtlasLoot bossIndex (1..N) for a mapBoss pin (matches by npcID and name first so reordered tables never mismatch)
local function ResolveBossIndex(mapBoss, iniTab)
    if not iniTab or not iniTab.items then return mapBoss.bossIndex end
    if mapBoss.npcID then
        for i = 1, #iniTab.items do
            local bTab = iniTab.items[i]
            if bTab and bTab.npcID then
                if type(bTab.npcID) == "table" then
                    for _, idVal in ipairs(bTab.npcID) do
                        if idVal == mapBoss.npcID then return i end
                    end
                elseif bTab.npcID == mapBoss.npcID then
                    return i
                end
            end
        end
    end
    if mapBoss.name then
        local normPin = NormalizeName(mapBoss.name)
        for i = 1, #iniTab.items do
            local bTab = iniTab.items[i]
            if bTab then
                local rawName = (iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(i, true)) or bTab.name or ""
                local engName = bTab.englishName or ""
                if NormalizeName(rawName) == normPin or (engName ~= "" and NormalizeName(engName) == normPin) then
                    return i
                end
            end
        end
    end
    if mapBoss.bossIndex and iniTab.items[mapBoss.bossIndex] then
        return mapBoss.bossIndex
    end
    return nil
end

local function GetBossListDisplayNumber(iniTab, targetBIdx, fallbackNum)
    if not iniTab or not iniTab.items or not targetBIdx then
        return fallbackNum or 1
    end
    local num = 0
    for i = 1, #iniTab.items do
        local bTab = iniTab.items[i]
        if type(bTab) == "table" and not bTab.ExtraList then
            num = num + 1
            if i == targetBIdx then
                return num
            end
        end
    end
    return fallbackNum or targetBIdx
end
MapFrame.GetBossListDisplayNumber = GetBossListDisplayNumber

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

-- Checks if any item dropped by a boss is on the player's Wishlist or matches search
local function InspectBossLootStatus(iniTab, bIdx, diffID, searchQuery)
    local hasWishlist = false
    local matchCount = 0
    if not iniTab or not iniTab.items or not bIdx or not iniTab.items[bIdx] then
        return false, 0
    end
    local bossTab = iniTab.items[bIdx]
    local lootList = bossTab[diffID]
    if not lootList then
        for k, v in pairs(bossTab) do
            if type(k) == "number" and type(v) == "table" then
                lootList = v
                break
            end
        end
    end
    if not lootList then return false, 0 end

    local Wishlist = Prettier.Wishlist
    local q = (searchQuery and searchQuery ~= "") and string.lower(searchQuery) or nil

    for i = 1, #lootList do
        local entry = lootList[i]
        if entry then
            local rawID = entry[2]
            local itemID = type(rawID) == "number" and rawID > 0 and rawID or nil
            if itemID then
                if not hasWishlist and Wishlist and Wishlist.GetItemInfo and Wishlist:GetItemInfo(itemID) then
                    hasWishlist = true
                end
                if q then
                    local itemName = SafeGetItemInfo(itemID)
                    if itemName and string.find(string.lower(itemName), q, 1, true) then
                        matchCount = matchCount + 1
                    end
                end
            end
        end
    end
    return hasWishlist, matchCount
end

-- Populates rich Tooltip when hovering a Boss Pin on the Map
local function ShowBossPinTooltip(pin)
    GameTooltip:SetOwner(pin, "ANCHOR_RIGHT", 4, 0)
    GameTooltip:ClearLines()

    local bName = pin.bossName or "Boss"
    GameTooltip:AddLine(bName, 1.0, 0.82, 0.0)

    local iniTab = pin.iniTab
    local bIdx = pin.bossIndex
    local diffID = pin.diffID or 1
    if iniTab and iniTab.items and bIdx and iniTab.items[bIdx] then
        local bossTab = iniTab.items[bIdx]
        if bossTab.Level then
            local lvlText = type(bossTab.Level) == "table" and (bossTab.Level[1] .. "-" .. bossTab.Level[2]) or tostring(bossTab.Level)
            GameTooltip:AddLine((_G.LEVEL or "Level") .. " " .. lvlText, 0.7, 0.7, 0.75)
        end

        local lootList = bossTab[diffID]
        if not lootList then
            for k, v in pairs(bossTab) do
                if type(k) == "number" and type(v) == "table" then
                    lootList = v
                    break
                end
            end
        end

        if lootList and #lootList > 0 then
            GameTooltip:AddLine(" ")
            local shownItems = 0
            local Wishlist = Prettier.Wishlist
            for i = 1, #lootList do
                local entry = lootList[i]
                local itemID = entry and type(entry[2]) == "number" and entry[2] > 0 and entry[2] or nil
                if itemID then
                    local itemName, _, itemQuality, _, _, _, _, _, _, itemTexture = SafeGetItemInfo(itemID)
                    if itemName then
                        shownItems = shownItems + 1
                        if shownItems <= 8 then
                            local hex = QUALITY_HEX[itemQuality or 1] or "ffffffff"
                            local iconStr = itemTexture and ("|T" .. itemTexture .. ":14:14:0:0:64:64:5:59:5:59|t ") or ""
                            local badgeStr = ""
                            if Wishlist then
                                if Wishlist.GetItemInfo and Wishlist:GetItemInfo(itemID) then
                                    badgeStr = badgeStr .. " |TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12:0:0|t"
                                end
                                if Wishlist.GetItemOwnership then
                                    local isOwned = Wishlist:GetItemOwnership(itemID)
                                    if isOwned then
                                        badgeStr = badgeStr .. " |TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t"
                                    end
                                end
                            end
                            GameTooltip:AddLine(iconStr .. "|c" .. hex .. itemName .. "|r" .. badgeStr)
                        end
                    end
                end
            end
            if shownItems > 8 then
                GameTooltip:AddLine(string.format("+ %d ...", shownItems - 8), 0.6, 0.6, 0.6)
            end
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(Prettier.L.MapPinHint, 0.85, 0.85, 0.85)
    GameTooltip:Show()
end

-- Verified CreatureDisplayID lookup by numeric NPC ID (Classic + OctoWoW)
local STATIC_DISPLAY_IDS = {
    -- Hall of Thanes
    [261306] = 142826, -- Faldrim Anvilmar
    [261316] = 1070,   -- Magmatus / Infurnus
    [261311] = 142840, -- Plunder
    [261319] = 142837, -- Durgen Dirgehammer
    -- Ruins of Lordaeron
    [250660] = 144188, -- The Baron
    [250483] = 144189, -- Witherfang
    [250631] = 138667, -- The Abandoned
    [256097] = 144170, -- Bjork
    [250657] = 144175, -- Rath'mael
    [256035] = 139455, -- Viktor the Vile
    -- Excavation Site: Wetlands
    [260322] = 144209, -- Saltspine
    [260325] = 144210, -- Shadetooth
    [260326] = 144224, -- Relic Guardian
    [260808] = 9010,   -- Highland Horror
    -- City of Dalaran
    [247126] = 145787, -- Atrexis the Grave Knight
    [245999] = 129891, -- Arcane Anomaly
    [246003] = 129894, -- Fel Ancient
    [246017] = 129954, -- Unstable Sentinel
    [246008] = 129895, -- Mana Devourer
    [246016] = 129900, -- Arcanic Enigma
    [247032] = 130235, -- Lyn the Ignored
    [246020] = 130061, -- Shade of the Archmage
    -- Ragefire Chasm
    [11517] = 11611, [11520] = 7970, [11518] = 11429, [11519] = 2007,
    -- Wailing Caverns
    [3669] = 4213, [3671] = 4313, [3653] = 5126, [3670] = 4214, [3674] = 4203,
    [3673] = 4215, [5775] = 4256, [3654] = 4088, [5912] = 1267,
    -- The Deadmines
    [644] = 14403, [3586] = 556, [642] = 1269, [643] = 7125, [1763] = 7124,
    [646] = 2026, [647] = 7113, [639] = 2029, [645] = 1305,
    -- Shadowfang Keep
    [3914] = 524, [3864] = 1951, [3886] = 524, [3887] = 3222, [4278] = 3223,
    [4279] = 522, [3872] = 3224, [4627] = 1131, [4274] = 2352, [3927] = 11179, [4275] = 2353,
    -- Blackfathom Deeps
    [4887] = 5027, [4831] = 4979, [6243] = 1773, [12902] = 12822,
    [12876] = 110, [4830] = 1816, [4832] = 4939, [4829] = 2837,
    -- The Stockade
    [1696] = 517, [1666] = 825, [1717] = 3250, [1663] = 2149, [1716] = 1621, [1720] = 2142,
    -- Gnomeregan
    [7361] = 144378, [7079] = 5497, [6235] = 6915, [6229] = 6774, [7800] = 6980, [6228] = 6669,
    -- Razorfen Kraul
    [6168] = 6110, [4424] = 6097, [4428] = 4644, [4420] = 4652,
    [4422] = 2450, [4421] = 4642, [4425] = 4735, [4842] = 6102,
    -- Scarlet Monastery
    [3983] = 2044, [6490] = 5534, [6488] = 5230, [6489] = 5231, [4543] = 11396,
    [3974] = 2040, [6487] = 5266, [3975] = 2041, [4542] = 2605, [3976] = 2042, [3977] = 2043,
    -- Razorfen Downs
    [7355] = 7845, [7357] = 8055, [8567] = 7864, [7354] = 11382, [7356] = 6124, [7358] = 7971,
    -- Uldaman
    [6910] = 5945, [6906] = 5710, [7228] = 6089, [7206] = 10798, [7291] = 6059, [4854] = 11165, [2748] = 5988,
    -- Zul'Farrak
    [8127] = 7353, [7271] = 6434, [7275] = 6441, [7273] = 7271, [10082] = 9293,
    [10080] = 9291, [10081] = 9292, [7797] = 6687, [7267] = 6439,
    -- Maraudon
    [13282] = 11172, [12258] = 12389, [12236] = 12334, [12237] = 9014, [12225] = 12350,
    [12203] = 12293, [13601] = 7125, [13596] = 13589, [12201] = 12292,
    -- Sunken Temple
    [8580] = 7873, [5721] = 7553, [5720] = 6375, [8443] = 8053, [5710] = 6708,
    [5711] = 6709, [5719] = 7975, [5722] = 9584, [5709] = 7806,
    -- Blackrock Depths
    [9018] = 8761, [9025] = 5781, [9319] = 9212, [9027] = 8760, [9028] = 7873, [9029] = 523,
    [9030] = 11538, [9031] = 3004, [9032] = 8271, [9024] = 8762, [9056] = 8704, [9041] = 9089,
    [9017] = 1204, [9016] = 12162, [9033] = 8756, [8983] = 8759, [9537] = 8658, [9502] = 8177,
    [9543] = 8667, [9499] = 8652, [9156] = 8329, [8923] = 8270, [9039] = 8687, [9938] = 12162,
    [8929] = 8705, [9019] = 8807,
    -- Lower Blackrock Spire
    [9219] = 11574, [9218] = 11576, [9217] = 11578, [9196] = 11565, [9236] = 9732,
    [9237] = 9733, [10596] = 9929, [10376] = 9755, [10584] = 11583, [9596] = 9668,
    [9736] = 9738, [10220] = 9567, [10268] = 9564, [9718] = 11809, [9568] = 8711,
    -- Upper Blackrock Spire
    [9816] = 2172, [10264] = 9581, [10509] = 9686, [10899] = 10222, [10339] = 9806,
    [10429] = 9778, [10430] = 10193, [16042] = 14308, [10363] = 10115,
    -- Dire Maul
    [11490] = 11335, [13280] = 5489, [14327] = 14378, [11492] = 14416,
    [11489] = 14383, [11488] = 11270, [11467] = 11250, [11487] = 14384,
    [11496] = 14173, [14506] = 14556, [11486] = 11256,
    [14326] = 11561, [14322] = 11545, [14321] = 11561, [14323] = 11561,
    [14325] = 11564, [14324] = 11537, [11501] = 11583,
    -- Scholomance
    [10506] = 143673, [10503] = 11073, [11622] = 12073, [10433] = 10248, [10432] = 2606,
    [10508] = 7919, [10505] = 11069, [11261] = 10901, [10901] = 11492, [10507] = 10433,
    [10504] = 11072, [10502] = 11835, [1853] = 11070,
    -- Stratholme
    [10393] = 2606, [11058] = 10475, [10558] = 10482, [10516] = 10771, [10808] = 571, [11143] = 10669,
    [10997] = 10674, [10811] = 10544, [10813] = 10691, [10812] = 10691,
    [10809] = 7856, [10435] = 10433, [10437] = 9793, [10436] = 10698,
    [10438] = 10546, [10439] = 12818, [10440] = 10729,
}

-- Bundled pre-rendered circular boss portraits (Interface\AddOns\AtlasLoot_Prettier_Journal\Media\Portraits\<displayID>)
local BAKED_PORTRAITS_PATH = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\Portraits\\"
local BAKED_PORTRAITS = {
    [110]=true, [200]=true, [414]=true, [487]=true, [517]=true, [519]=true, [522]=true, [523]=true, [524]=true, [545]=true, [556]=true, [559]=true,
    [571]=true, [612]=true, [807]=true, [825]=true, [960]=true, [1035]=true, [1045]=true, [1065]=true, [1088]=true, [1131]=true, [1204]=true, [1267]=true,
    [1269]=true, [1305]=true, [1337]=true, [1339]=true, [1621]=true, [1693]=true, [1773]=true, [1816]=true, [1951]=true, [2007]=true, [2021]=true, [2026]=true,
    [2029]=true, [2040]=true, [2041]=true, [2042]=true, [2043]=true, [2044]=true, [2078]=true, [2142]=true, [2149]=true, [2172]=true, [2314]=true, [2316]=true,
    [2317]=true, [2318]=true, [2347]=true, [2349]=true, [2352]=true, [2353]=true, [2424]=true, [2426]=true, [2438]=true, [2440]=true, [2447]=true, [2450]=true,
    [2460]=true, [2462]=true, [2463]=true, [2476]=true, [2497]=true, [2499]=true, [2501]=true, [2507]=true, [2511]=true, [2514]=true, [2522]=true, [2603]=true,
    [2605]=true, [2606]=true, [2837]=true, [2875]=true, [3004]=true, [3024]=true, [3222]=true, [3223]=true, [3224]=true, [3250]=true, [3942]=true, [4065]=true,
    [4088]=true, [4203]=true, [4211]=true, [4213]=true, [4214]=true, [4215]=true, [4256]=true, [4313]=true, [4642]=true, [4644]=true, [4652]=true, [4735]=true,
    [4764]=true, [4939]=true, [4972]=true, [4973]=true, [4975]=true, [4979]=true, [5027]=true, [5047]=true, [5126]=true, [5230]=true, [5231]=true, [5233]=true,
    [5266]=true, [5285]=true, [5489]=true, [5497]=true, [5534]=true, [5710]=true, [5781]=true, [5945]=true, [5988]=true, [6059]=true, [6078]=true, [6089]=true,
    [6097]=true, [6102]=true, [6110]=true, [6124]=true, [6195]=true, [6350]=true, [6374]=true, [6375]=true, [6433]=true, [6434]=true, [6439]=true, [6441]=true,
    [6669]=true, [6671]=true, [6685]=true, [6687]=true, [6690]=true, [6696]=true, [6698]=true, [6699]=true, [6700]=true, [6701]=true, [6702]=true, [6707]=true,
    [6708]=true, [6709]=true, [6774]=true, [6841]=true, [6915]=true, [6980]=true, [7109]=true, [7112]=true, [7113]=true, [7114]=true, [7124]=true, [7125]=true,
    [7271]=true, [7353]=true, [7533]=true, [7534]=true, [7549]=true, [7550]=true, [7552]=true, [7553]=true, [7555]=true, [7806]=true, [7845]=true, [7847]=true,
    [7848]=true, [7856]=true, [7864]=true, [7873]=true, [7914]=true, [7919]=true, [7970]=true, [7971]=true, [7975]=true, [8053]=true, [8055]=true, [8177]=true,
    [8270]=true, [8271]=true, [8329]=true, [8652]=true, [8658]=true, [8667]=true, [8681]=true, [8687]=true, [8704]=true, [8705]=true, [8711]=true, [8756]=true,
    [8759]=true, [8760]=true, [8761]=true, [8762]=true, [8782]=true, [8803]=true, [8807]=true, [8812]=true, [8894]=true, [9010]=true, [9014]=true, [9089]=true,
    [9212]=true, [9233]=true, [9291]=true, [9292]=true, [9293]=true, [9564]=true, [9567]=true, [9581]=true, [9584]=true, [9633]=true, [9656]=true, [9660]=true,
    [9668]=true, [9686]=true, [9732]=true, [9733]=true, [9734]=true, [9738]=true, [9755]=true, [9758]=true, [9760]=true, [9778]=true, [9783]=true, [9785]=true,
    [9786]=true, [9788]=true, [9793]=true, [9806]=true, [9929]=true, [10032]=true, [10115]=true, [10193]=true, [10222]=true, [10248]=true, [10315]=true, [10433]=true,
    [10458]=true, [10475]=true, [10482]=true, [10484]=true, [10490]=true, [10495]=true, [10497]=true, [10500]=true, [10504]=true, [10509]=true, [10515]=true, [10516]=true,
    [10530]=true, [10534]=true, [10542]=true, [10544]=true, [10546]=true, [10626]=true, [10632]=true, [10669]=true, [10674]=true, [10691]=true, [10698]=true, [10728]=true,
    [10729]=true, [10751]=true, [10771]=true, [10798]=true, [10901]=true, [11069]=true, [11070]=true, [11071]=true, [11072]=true, [11073]=true, [11124]=true, [11126]=true,
    [11155]=true, [11161]=true, [11165]=true, [11172]=true, [11177]=true, [11179]=true, [11250]=true, [11256]=true, [11270]=true, [11315]=true, [11335]=true, [11345]=true,
    [11382]=true, [11396]=true, [11397]=true, [11429]=true, [11489]=true, [11492]=true, [11537]=true, [11538]=true, [11545]=true, [11561]=true, [11564]=true, [11565]=true,
    [11574]=true, [11576]=true, [11578]=true, [11579]=true, [11582]=true, [11583]=true, [11611]=true, [11809]=true, [11835]=true, [12073]=true, [12074]=true, [12162]=true,
    [12235]=true, [12292]=true, [12293]=true, [12334]=true, [12350]=true, [12389]=true, [12818]=true, [12819]=true, [12822]=true, [12929]=true, [13109]=true, [13489]=true,
    [13589]=true, [14173]=true, [14253]=true, [14254]=true, [14272]=true, [14308]=true, [14378]=true, [14383]=true, [14384]=true, [14403]=true, [14416]=true, [14424]=true,
    [14556]=true, [14591]=true, [15981]=true, [15997]=true, [16003]=true, [16018]=true, [16020]=true, [17273]=true, [129891]=true, [129894]=true, [129895]=true, [129900]=true,
    [129945]=true, [129954]=true, [130061]=true, [130102]=true, [130208]=true, [130218]=true, [130220]=true, [130223]=true, [130224]=true, [130235]=true, [130427]=true, [130432]=true,
    [130436]=true, [130440]=true, [130447]=true, [131644]=true, [138667]=true, [138722]=true, [138843]=true, [139455]=true, [140001]=true, [140092]=true, [140708]=true, [141215]=true,
    [141217]=true, [141218]=true, [141219]=true, [141443]=true, [142144]=true, [142245]=true, [142322]=true, [142457]=true, [142826]=true, [142837]=true, [142840]=true, [142989]=true,
    [143035]=true, [143039]=true, [143040]=true, [143063]=true, [143122]=true, [143142]=true, [143673]=true, [143832]=true, [144022]=true, [144023]=true, [144170]=true, [144175]=true,
    [144188]=true, [144189]=true, [144209]=true, [144210]=true, [144224]=true, [144356]=true, [144378]=true, [144475]=true, [144487]=true, [144511]=true, [144514]=true, [144515]=true,
    [145398]=true, [145404]=true, [145787]=true, [145808]=true, [145809]=true, [147098]=true,
    [6829]=true, [16000]=true, [144671]=true, [145448]=true,
}

-- Sets Boss Portrait Texture on a Pin (100% circular)
local function ApplyBossPinPortrait(portraitTex, mapBoss, iniTab, bIdx)
    local bossTab = iniTab and iniTab.items and bIdx and iniTab.items[bIdx]
    local npcID = mapBoss.npcID or (bossTab and (type(bossTab.npcID) == "table" and bossTab.npcID[1] or bossTab.npcID))
    local displayID = mapBoss.displayID
        or (npcID and STATIC_DISPLAY_IDS[npcID])
        or (bossTab and bossTab.DisplayIDs and bossTab.DisplayIDs[1] and bossTab.DisplayIDs[1][1])

    if not displayID and npcID then
        local fdj = _G.ForeverDungeonJournal_NS
        if fdj and fdj.STATIC_DISPLAY_IDS and fdj.STATIC_DISPLAY_IDS[npcID] then
            displayID = fdj.STATIC_DISPLAY_IDS[npcID]
        end
    end

    -- Enrich AtlasLoot boss entry so 3D Model View & Target Detection also work for custom bosses
    if bossTab then
        if displayID and not bossTab.DisplayIDs then
            bossTab.DisplayIDs = { { displayID, bossTab.name or mapBoss.name } }
        end
        if npcID and not bossTab.npcID then
            bossTab.npcID = npcID
        end
    end

    if displayID and BAKED_PORTRAITS[displayID] then
        portraitTex:SetTexture(BAKED_PORTRAITS_PATH .. displayID)
        portraitTex:SetTexCoord(0, 1, 0, 1)
        return
    end

    if displayID and SetPortraitTextureFromCreatureDisplayID then
        local ok = pcall(SetPortraitTextureFromCreatureDisplayID, portraitTex, displayID)
        local tex = ok and portraitTex:GetTexture()
        if tex and tex ~= 0 and tex ~= "" then
            portraitTex:SetTexCoord(0, 1, 0, 1)
            return
        end
    end

    if mapBoss.customIcon then
        portraitTex:SetTexture(mapBoss.customIcon)
        portraitTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        return
    end

    portraitTex:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_8")
    portraitTex:SetTexCoord(0, 1, 0, 1)
end

function MapFrame:PositionHolder()
    local frame = self.frame
    if not frame or not frame.holder then return end
    local holder = frame.holder
    local hw, hh = holder:GetWidth() or 0, holder:GetHeight() or 0
    local maxX, maxY = 0, 0
    if (self.zoom or 1) > 1.001 then
        maxX, maxY = hw * 0.45, hh * 0.45
    end
    self.panX = math.max(-maxX, math.min(maxX, self.panX or 0))
    self.panY = math.max(-maxY, math.min(maxY, self.panY or 0))
    holder:ClearAllPoints()
    holder:SetPoint("CENTER", frame, "CENTER", self.panX, self.panY)
end

function MapFrame:ResetZoom()
    self.zoom = 1
    self.panX = 0
    self.panY = 0
end

function MapFrame:Create()
    if self.frame then return self.frame end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return nil end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame
    if not contentFrame then return nil end

    local frame = CreateFrame("Frame", "AtlasLootJournal_Prettier_MapFrame", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    frame:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    frame:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    frame:SetFrameLevel(contentFrame:GetFrameLevel() + 5)
    if frame.SetClipsChildren then
        frame:SetClipsChildren(true)
    end
    frame:EnableMouse(true)
    frame:EnableMouseWheel(true)
    frame:Hide()

    -- Subtle inner map canvas background
    local bg = frame:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0.05, 0.05, 0.06, 0.95)
    frame.bg = bg

    -- Map Art Holder (3:2 aspect ratio, zoomable & pannable)
    local holder = CreateFrame("Frame", nil, frame)
    holder:SetPoint("CENTER", frame, "CENTER", 0, 0)
    if holder.SetClipsChildren then
        holder:SetClipsChildren(true)
    end
    frame.holder = holder
    frame.tiles = {}
    frame.bossPins = {}
    frame.floorButtons = {}
    frame.entrances = {}
    frame.transitions = {}

    -- Subtle bottom-right zoom/pan hint
    local hintLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hintLabel:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -8, 6)
    SafeSetFont(hintLabel, 10, "OUTLINE")
    hintLabel:SetTextColor(0.70, 0.70, 0.75, 0.85)
    hintLabel:SetText(Prettier.L.MapZoomHint)
    frame.hintLabel = hintLabel

    -- Zoom & Pan scripts
    frame:SetScript("OnMouseWheel", function(f, delta)
        local oldZoom = self.zoom or 1
        local newZoom = math.max(1, math.min(3.5, oldZoom * (delta > 0 and 1.22 or 0.82)))
        if math.abs(newZoom - oldZoom) < 0.001 then return end

        local scale = f:GetEffectiveScale()
        local cx, cy = GetCursorPosition()
        local left, bottom = f:GetLeft() or 0, f:GetBottom() or 0
        local mx = cx / scale - left - (f:GetWidth() or 0) / 2
        local my = cy / scale - bottom - (f:GetHeight() or 0) / 2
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
        local scale = f:GetEffectiveScale()
        local cx, cy = GetCursorPosition()
        self.panX = d.px + (cx / scale - d.x)
        self.panY = d.py + (cy / scale - d.y)
        self:PositionHolder()
    end

    frame:SetScript("OnMouseDown", function(f, button)
        if button == "RightButton" then
            if (self.zoom or 1) > 1.001 then
                self:ResetZoom()
                self:RenderMap(self.currentFloor, true)
            end
            return
        end
        if button ~= "LeftButton" or (self.zoom or 1) <= 1.001 then return end
        local scale = f:GetEffectiveScale()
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

    frame:SetScript("OnMouseUp", function(f, button)
        if button == "LeftButton" then StopDrag(f) end
    end)
    frame:SetScript("OnHide", function(f)
        StopDrag(f)
        Prettier:UpdateViewStepperDisplay()
        MapFrame:UpdateHeaderMapButton()
    end)
    frame:SetScript("OnShow", function()
        Prettier:UpdateViewStepperDisplay()
        MapFrame:UpdateHeaderMapButton()
    end)

    -- AtlasLoot contentFrame.shownFrame interface methods
    frame.Refresh = function(_, forceUpdate)
        MapFrame:Refresh(forceUpdate)
    end
    frame.Clear = function()
        frame:Hide()
    end
    frame.OnSearchTextChanged = function(msg)
        if Prettier.UpdateInstanceSearch then
            Prettier:UpdateInstanceSearch(msg)
        end
        MapFrame:RenderMap(MapFrame.currentFloor, true)
    end
    frame.OnSearch = function(msg)
        if Prettier.ShowCrossBossSearchResults and msg and msg ~= "" then
            MapFrame:Hide()
            if AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
                AtlasLoot.GUI.ItemFrame:Show(true)
            end
            Prettier:ShowCrossBossSearchResults(msg)
        end
    end
    frame.OnSearchClear = function()
        if Prettier.UpdateInstanceSearch then
            Prettier:UpdateInstanceSearch("")
        end
        MapFrame:RenderMap(MapFrame.currentFloor, true)
    end

    self.frame = frame
    self.zoom = 1
    self.panX = 0
    self.panY = 0
    frame.Refresh = function() MapFrame:Refresh() end
    frame.Clear = function() end
    return frame
end

function MapFrame:GetTile(index)
    local tiles = self.frame.tiles
    local t = tiles[index]
    if not t then
        t = self.frame.holder:CreateTexture(nil, "ARTWORK")
        tiles[index] = t
    end
    t:ClearAllPoints()
    return t
end

function MapFrame:ClearTiles()
    if not self.frame or not self.frame.tiles then return end
    for _, tile in pairs(self.frame.tiles) do
        tile:Hide()
    end
end

-- Bundled full-map copies (Interface\AddOns\AtlasLoot_Prettier_Journal\Media\Maps\<Name>, patches already baked in)
local BUNDLED_MAP_COPIES = {}
for name in ([[
    BlackFathomDeeps1 BlackFathomDeeps2 BlackFathomDeeps3 BlackrockDepths1
    BlackrockDepths2 DireMaul1 DireMaul2 DireMaul3 DireMaul4 DireMaul5
    DireMaul6 Gnomeregan1 Gnomeregan2 Gnomeregan3 Gnomeregan4 Maraudon1
    Maraudon2 Ragefire1 RazorfenDowns1 RazorfenKraul1 ScarletMonastery1
    ScarletMonastery2 ScarletMonastery3 ScarletMonastery4 ShadowfangKeep1
    ShadowfangKeep6 ShadowfangKeep7 Stratholme1 Stratholme2 TheDeadmines1
    TheDeadmines2 TheStockade1 TheTempleOfAtalHakkar1 Uldaman1 Uldaman2
    WailingCaverns1
]]):gmatch("%S+") do
    BUNDLED_MAP_COPIES[name] = true
end

function MapFrame:GetBundledMapCopy(floorData)
    local tiles = type(floorData) == "table" and floorData.tiles
    local name = type(tiles) == "string" and tiles:match("([^\\]+)_$")
    if name and BUNDLED_MAP_COPIES[name] then
        return "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\Maps\\" .. name
    end
    return nil
end

local mapArtIDCache = {}
local function NormMapName(s)
    if type(s) ~= "string" then return nil end
    return (s:lower():gsub("[^%w\128-\255]", ""))
end

local function ClientMapHasArt(id)
    if not (C_Map and C_Map.GetMapArtLayers and C_Map.GetMapArtLayerTextures) then return false end
    local ok, layers = pcall(C_Map.GetMapArtLayers, id)
    if not ok or type(layers) ~= "table" or not layers[1] then return false end
    local ok2, tex = pcall(C_Map.GetMapArtLayerTextures, id, 1)
    return ok2 and type(tex) == "table" and #tex > 0
end

function MapFrame:FindMapArtID(instKey, floorData, floorIndex)
    if not (C_Map and C_Map.GetMapInfo and C_Map.GetMapArtLayers and C_Map.GetMapArtLayerTextures) then
        return nil
    end
    if type(instKey) ~= "string" then return nil end

    local found = mapArtIDCache[instKey]
    if found == nil then
        local wanted = {}
        local fdjName = AL_TO_FDJ_KEY[instKey]
        local baseFdj = type(fdjName) == "string" and fdjName:gsub("^.-:%s*", "") or nil
        local AtlasLoot = _G.AtlasLootJournal
        local moduleData = AtlasLoot and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get("AtlasLootJournal_DungeonsAndRaids")
        local iniTab = moduleData and moduleData[instKey]
        local locName = iniTab and ((iniTab.GetName and iniTab:GetName()) or iniTab.name) or nil
        if type(locName) == "string" then
            locName = locName:gsub("|T.-|t", ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("%s*%(%d+%s*%-%s*%d+%)", "")
        end
        local baseLoc = type(locName) == "string" and locName:gsub("^.-:%s*", "") or nil

        for _, n in ipairs({ instKey, fdjName, baseFdj, locName, baseLoc }) do
            local k = NormMapName(n)
            if k and k ~= "" then wanted[k] = true end
        end

        found = {}
        for id = 1, 3000 do
            local ok, info = pcall(C_Map.GetMapInfo, id)
            if ok and type(info) == "table" and wanted[NormMapName(info.name) or ""] and ClientMapHasArt(id) then
                found[#found + 1] = id
            end
        end
        mapArtIDCache[instKey] = found
    end

    local wantFileID = floorData and floorData.tiles and type(GetFileIDFromPath) == "function"
        and GetFileIDFromPath(floorData.tiles .. "1")
    if wantFileID and wantFileID ~= 0 then
        for _, id in ipairs(found) do
            local ok, tex = pcall(C_Map.GetMapArtLayerTextures, id, 1)
            if ok and type(tex) == "table" and tex[1] == wantFileID then
                return id
            end
        end
        return nil
    end
    return found[floorIndex or 1] or found[1]
end

function MapFrame:RenderFloorArtwork(holder, getTileFn, floorData, artW, artH, instKey, floorIndex)
    if not holder or not getTileFn or not floorData then return end

    if floorData.texture then
        local t = getTileFn(1)
        t:SetAllPoints(holder)
        t:SetTexture(floorData.texture)
        t:SetTexCoord(0, floorData.texRight or 1, 0, floorData.texBottom or 1)
        t:SetDrawLayer("ARTWORK", 0)
        t:Show()
        return
    end

    local apiTextures, apiLayer
    local usedCopy = false

    if floorData.uiMapID and C_Map and C_Map.GetMapArtLayers and C_Map.GetMapArtLayerTextures then
        for attempt = 1, 2 do
            local mapID = floorData.uiMapID
            if attempt == 2 then
                mapID = self:FindMapArtID(instKey, floorData, floorIndex)
            end
            if not mapID or (attempt == 2 and mapID == floorData.uiMapID) then break end
            local okL, layers = pcall(C_Map.GetMapArtLayers, mapID)
            if okL and type(layers) == "table" and layers[1] then
                local okT, textures = pcall(C_Map.GetMapArtLayerTextures, mapID, 1)
                if okT and type(textures) == "table" and #textures > 0 then
                    apiLayer, apiTextures = layers[1], textures
                    break
                end
            end
        end
    end

    if apiTextures and apiLayer then
        local layerW = tonumber(apiLayer.layerWidth) or 1002
        local layerH = tonumber(apiLayer.layerHeight) or 668
        local tileW = tonumber(apiLayer.tileWidth) or 256
        local tileH = tonumber(apiLayer.tileHeight) or 256
        local cols = math.max(1, math.ceil(layerW / tileW))
        local scaleX, scaleY = artW / layerW, artH / layerH
        local unloaded = false
        for i = 1, #apiTextures do
            local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
            local t = getTileFn(i)
            t:SetSize(tileW * scaleX, tileH * scaleY)
            t:SetPoint("TOPLEFT", holder, "TOPLEFT", col * tileW * scaleX, -row * tileH * scaleY)
            local loaded = t:SetTexture(apiTextures[i])
            if (loaded == false or (t.GetTextureFileID and not t:GetTextureFileID())) and floorData.tiles then
                loaded = t:SetTexture(floorData.tiles .. i)
            end
            if loaded == false or (t.GetTextureFileID and not t:GetTextureFileID()) then
                unloaded = true
            end
            t:SetTexCoord(0, 1, 0, 1)
            t:SetDrawLayer("ARTWORK", 0)
            t:Show()
        end

        local copy = unloaded and self:GetBundledMapCopy(floorData)
        if copy then
            for i = 2, #apiTextures do
                getTileFn(i):Hide()
            end
            local t = getTileFn(1)
            t:SetAllPoints(holder)
            t:SetTexture(copy)
            t:SetTexCoord(0, 1002 / 1024, 0, 668 / 1024)
            t:SetDrawLayer("ARTWORK", 0)
            t:Show()
            usedCopy = true
        end
    elseif floorData.tiles then
        local scale = artW / 1002
        local first = getTileFn(1)
        local loadedFirst = first:SetTexture(floorData.tiles .. 1)
        local artMissing = (loadedFirst == false) or (first.GetTextureFileID and not first:GetTextureFileID()) or false
        local copy = artMissing and self:GetBundledMapCopy(floorData)
        if copy then
            usedCopy = true
            first:SetAllPoints(holder)
            first:SetTexture(copy)
            first:SetTexCoord(0, 1002 / 1024, 0, 668 / 1024)
            first:SetDrawLayer("ARTWORK", 0)
            first:Show()
            for i = 2, 12 do
                getTileFn(i):Hide()
            end
        elseif artMissing then
            first:SetAllPoints(holder)
            first:SetColorTexture(0.42, 0.33, 0.20, 1)
            first:SetDrawLayer("ARTWORK", 0)
            first:Show()
            for i = 2, 12 do
                getTileFn(i):Hide()
            end
        else
            for i = 1, 12 do
                local col, row = (i - 1) % 4, math.floor((i - 1) / 4)
                local t = getTileFn(i)
                t:SetSize(256 * scale, 256 * scale)
                t:SetPoint("TOPLEFT", holder, "TOPLEFT", col * 256 * scale, -row * 256 * scale)
                t:SetTexture(floorData.tiles .. i)
                t:SetTexCoord(0, 1, 0, 1)
                t:SetDrawLayer("ARTWORK", 0)
                t:Show()
            end
        end
    else
        local copy = self:GetBundledMapCopy(floorData)
        if copy then
            usedCopy = true
            local t = getTileFn(1)
            t:SetAllPoints(holder)
            t:SetTexture(copy)
            t:SetTexCoord(0, 1002 / 1024, 0, 668 / 1024)
            t:SetDrawLayer("ARTWORK", 0)
            t:Show()
        end
    end

    -- Render parchment patches over printed skull markers / banners (bundled copies already have them baked in)
    if not usedCopy and floorData.patches then
        for pIdx, patch in ipairs(floorData.patches) do
            local t = getTileFn(16 + pIdx)
            t:SetDrawLayer("ARTWORK", 1)
            t:SetPoint("TOPLEFT", holder, "TOPLEFT", patch.x0 * artW, -patch.y0 * artH)
            t:SetPoint("BOTTOMRIGHT", holder, "TOPLEFT", patch.x1 * artW, -patch.y1 * artH)
            t:SetTexture(patch.tex)
            t:SetTexCoord(0, 1, 0, 1)
            t:SetAlpha(patch.alpha or 1)
            t:Show()
        end
    end
end

function MapFrame:RenderMap(requestedFloor, keepZoom)
    local frame = self:Create()
    if not frame then return end

    local mapData, curInst, iniTab, selectedBossIdx, diffID = self:GetCurrentMapData()
    if not mapData then
        -- Current instance has no map -> return to ItemFrame cleanly
        self:Hide()
        local AtlasLoot = _G.AtlasLootJournal
        if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
            AtlasLoot.GUI.ItemFrame:Show(true)
        end
        return
    end

    local outerEntrance = self:GetOuterEntrance(curInst)

    -- Update contentFrame title to Instance Name + Boss Name (or Entrance Title)
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    local cleanInstTitle = curInst or ""
    if iniTab then
        cleanInstTitle = (iniTab.GetName and iniTab:GetName()) or iniTab.name or curInst
        cleanInstTitle = string.gsub(cleanInstTitle, "|T.-ltn4.-|t", "")
    end

    local floors = mapData.floors or {}
    local floorIndex = requestedFloor

    -- If instance changed or no explicit floor was clicked, auto-select the floor of the currently selected boss!
    if self.lastInst ~= curInst then
        self.lastInst = curInst
        keepZoom = false
        floorIndex = nil
    end

    if not floorIndex then
        floorIndex = (mapData.entrance and mapData.entrance.floor) or 1
        if selectedBossIdx and mapData.bosses then
            for _, mb in ipairs(mapData.bosses) do
                local bIdx = ResolveBossIndex(mb, iniTab)
                if bIdx == selectedBossIdx and mb.floor then
                    floorIndex = mb.floor
                    break
                end
            end
        end
    end

    local isEntranceMap = (floorIndex == "entrance" and outerEntrance ~= nil)
    if not isEntranceMap then
        floorIndex = tonumber(floorIndex) or 1
        floorIndex = math.max(1, math.min(#floors, floorIndex))
    end
    self.currentFloor = floorIndex

    if contentFrame and contentFrame.title and iniTab then
        if isEntranceMap then
            local entSub = Prettier.L.MapEntranceButton or "Instance Entrance"
            contentFrame.title:SetText(cleanInstTitle .. " — " .. entSub)
        else
            local bossTitle = (iniTab.GetNameForItemTable and selectedBossIdx and iniTab:GetNameForItemTable(selectedBossIdx)) or ""
            if bossTitle ~= "" then
                contentFrame.title:SetText(cleanInstTitle .. " — " .. bossTitle)
            else
                contentFrame.title:SetText(cleanInstTitle)
            end
        end
    end

    if not keepZoom then
        self:ResetZoom()
    end

    local floorData
    if isEntranceMap and outerEntrance then
        floorData = {
            uiMapID = outerEntrance.mapID,
            tiles = ZONE_MAP_TILES_FALLBACK[outerEntrance.mapID],
        }
    else
        floorData = floors[floorIndex]
    end
    if not floorData then return end

    self:ClearTiles()

    local holder = frame.holder
    local availW = math.max(240, (frame:GetWidth() or 528) - 8)
    local availH = math.max(180, (frame:GetHeight() or 458) - 8)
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

    -- 1. Render Map Artwork (Custom TGA texture, C_Map, WorldMap tiles, or Bundled Media\Maps fallback)
    self:RenderFloorArtwork(holder, function(idx) return self:GetTile(idx) end, floorData, artW, artH, curInst, floorIndex)

    -- 2. Render Top-Left Map Mode & Multi-Floor Switcher Buttons (Instance Map / Floors + Instance Entrance Map)
    local switcherTabs = {}
    local mapIconPrefix = "|TInterface\\Icons\\INV_Misc_Map02:12:12:0:0:64:64:4:60:4:60|t "
    local entIconPrefix = "|TInterface\\Minimap\\POIIcons:12:12:0:0:128:128:0:16:0:16|t "
    if #floors == 1 then
        switcherTabs[#switcherTabs + 1] = {
            floorIndex = 1,
            text = mapIconPrefix .. (Prettier.L.MapInstanceButton or "Instance Map"),
        }
    else
        for i = 1, #floors do
            switcherTabs[#switcherTabs + 1] = {
                floorIndex = i,
                text = (i == 1 and mapIconPrefix or "") .. string.format(Prettier.L.MapFloor, i),
            }
        end
    end
    if outerEntrance then
        switcherTabs[#switcherTabs + 1] = {
            floorIndex = "entrance",
            text = entIconPrefix .. (Prettier.L.MapEntranceButton or "Instance Entrance"),
        }
    end

    local floorBtns = frame.floorButtons
    local curBtnX = 8
    for i = 1, math.max(#switcherTabs, #floorBtns) do
        local btn = floorBtns[i]
        local tabInfo = switcherTabs[i]
        if tabInfo and (#switcherTabs > 1) then
            if not btn then
                btn = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                Utils.SetInsetBackdrop(btn, Colors.Element, Colors.Border)
                local lbl = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                lbl:SetPoint("CENTER", 0, 0)
                if lbl.SetWordWrap then lbl:SetWordWrap(false) end
                SafeSetFont(lbl, 11, "OUTLINE")
                btn.label = lbl

                btn:SetScript("OnClick", function(b)
                    MapFrame:ResetZoom()
                    MapFrame:RenderMap(b.floorIndex, false)
                end)
                btn:SetScript("OnEnter", function(b)
                    if b.floorIndex ~= MapFrame.currentFloor then
                        Utils.SetBackgroundColor(b, Colors.ElementHover)
                        Utils.SetBorderColor(b, Colors.BorderLight)
                    end
                end)
                btn:SetScript("OnLeave", function(b)
                    if b.floorIndex ~= MapFrame.currentFloor then
                        Utils.SetBackgroundColor(b, Colors.Element)
                        Utils.SetBorderColor(b, Colors.Border)
                    end
                end)
                floorBtns[i] = btn
            end
            btn.floorIndex = tabInfo.floorIndex
            btn.label:SetText(tabInfo.text)
            local textW = btn.label:GetStringWidth() or 70
            local btnW = math.max(80, math.ceil(textW + 18))
            btn:SetSize(btnW, 22)
            btn:ClearAllPoints()
            btn:SetPoint("TOPLEFT", frame, "TOPLEFT", curBtnX, -6)
            btn:SetFrameLevel(holder:GetFrameLevel() + 35)
            curBtnX = curBtnX + btnW + 6

            if tabInfo.floorIndex == floorIndex then
                Utils.SetBackgroundColor(btn, Colors.ElementActive)
                Utils.SetBorderColor(btn, Colors.AccentGold)
                btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
            else
                Utils.SetBackgroundColor(btn, Colors.Element)
                Utils.SetBorderColor(btn, Colors.Border)
                btn.label:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
            end
            btn:Show()
        elseif btn then
            btn:Hide()
        end
    end

    -- Top-Right "Show on World Map" button when viewing the Instance Entrance Map
    if isEntranceMap and outerEntrance then
        local wmBtn = frame.worldMapBtn
        if not wmBtn then
            wmBtn = CreateFrame("Button", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            Utils.SetInsetBackdrop(wmBtn, { 0.08, 0.20, 0.14, 0.95 }, { 0.25, 0.70, 0.45, 0.90 })
            local wmLbl = wmBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            wmLbl:SetPoint("CENTER", 0, 0)
            if wmLbl.SetWordWrap then wmLbl:SetWordWrap(false) end
            SafeSetFont(wmLbl, 10, "OUTLINE")
            wmLbl:SetTextColor(0.45, 1.0, 0.65, 1.0)
            wmBtn.label = wmLbl
            wmBtn:SetScript("OnEnter", function(b)
                Utils.SetBackgroundColor(b, { 0.12, 0.30, 0.20, 1.0 })
                Utils.SetBorderColor(b, { 0.40, 0.95, 0.60, 1.0 })
                GameTooltip:SetOwner(b, "ANCHOR_LEFT")
                GameTooltip:SetText(Prettier.L.QuestShowOnMap or "Show on Map", 0.45, 1.0, 0.65)
                if b.outerEntrance and b.outerEntrance.detail then
                    GameTooltip:AddLine(LocalizeMapFreeText(b.outerEntrance.detail), 0.90, 0.90, 0.92, true)
                end
                GameTooltip:Show()
            end)
            wmBtn:SetScript("OnLeave", function(b)
                Utils.SetBackgroundColor(b, { 0.08, 0.20, 0.14, 0.95 })
                Utils.SetBorderColor(b, { 0.25, 0.70, 0.45, 0.90 })
                GameTooltip:Hide()
            end)
            wmBtn:SetScript("OnClick", function(b)
                if b.outerEntrance then
                    OpenEntranceOnWorldMap(b.outerEntrance, b.instTitle)
                end
            end)
            frame.worldMapBtn = wmBtn
        end
        wmBtn.outerEntrance = outerEntrance
        wmBtn.instTitle = cleanInstTitle
        wmBtn.label:SetText("|TInterface\\Buttons\\UI-MicroButton-World-Up:13:13:0:-2:32:64:4:28:30:58|t " .. (Prettier.L.QuestShowOnMap or "Show on Map"))
        local wmTextW = wmBtn.label:GetStringWidth() or 110
        wmBtn:SetSize(math.max(118, math.ceil(wmTextW + 18)), 22)
        wmBtn:ClearAllPoints()
        wmBtn:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -6)
        wmBtn:SetFrameLevel(holder:GetFrameLevel() + 35)
        wmBtn:Show()
    elseif frame.worldMapBtn then
        frame.worldMapBtn:Hide()
    end

    -- Bottom Approach Description Banner when viewing the Instance Entrance Map
    if isEntranceMap and outerEntrance then
        local banner = frame.entranceBanner
        if not banner then
            banner = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            Utils.SetInsetBackdrop(banner, { 0.04, 0.05, 0.07, 0.92 }, Colors.Border)
            local bText = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            bText:SetPoint("TOPLEFT", banner, "TOPLEFT", 8, -4)
            bText:SetPoint("BOTTOMRIGHT", banner, "BOTTOMRIGHT", -8, 4)
            bText:SetJustifyH("LEFT")
            bText:SetJustifyV("MIDDLE")
            SafeSetFont(bText, 10, "OUTLINE")
            banner.text = bText
            frame.entranceBanner = banner
        end
        local zoneName = GetZoneNameByMapID(outerEntrance.mapID)
        local coordStr = string.format("(%.1f, %.1f)", (outerEntrance.x or 0) * 100, (outerEntrance.y or 0) * 100)
        local detailStr = LocalizeMapFreeText(outerEntrance.detail or "")
        local headerPart = "|cff55ff88" .. (zoneName ~= "" and (zoneName .. " " .. coordStr) or coordStr) .. "|r"
        if detailStr ~= "" then
            banner.text:SetText(headerPart .. "  |cff888890•|r  |cffe5e5ea" .. detailStr .. "|r")
        else
            banner.text:SetText(headerPart)
        end
        banner:ClearAllPoints()
        banner:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 8, 22)
        banner:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -8, 22)
        banner:SetHeight(26)
        banner:SetFrameLevel(holder:GetFrameLevel() + 35)
        banner:Show()
    elseif frame.entranceBanner then
        frame.entranceBanner:Hide()
    end

    -- 3. Render Entrance Marker(s) (Interior Dungeon Entrance OR Exterior Zone Entrance Pin)
    local entList = {}
    if isEntranceMap and outerEntrance then
        entList[#entList + 1] = outerEntrance
        if outerEntrance.extraEntrances then
            for _, extra in ipairs(outerEntrance.extraEntrances) do
                entList[#entList + 1] = extra
            end
        end
    else
        local rawEnts = mapData.entrances or (mapData.entrance and { mapData.entrance }) or {}
        for _, ent in ipairs(rawEnts) do
            if (ent.floor or 1) == floorIndex then
                entList[#entList + 1] = ent
            end
        end
    end

    local entShown = 0
    for _, ent in ipairs(entList) do
        entShown = entShown + 1
        local e = frame.entrances[entShown]
        if not e then
            e = CreateFrame("Button", nil, holder)
            e:RegisterForClicks("LeftButtonUp", "RightButtonUp")

            e.pulse = e:CreateTexture(nil, "BACKGROUND")
            e.pulse:SetPoint("CENTER")
            e.pulse:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
            e.pulse:SetBlendMode("ADD")
            e.pulse:SetVertexColor(0.35, 1.0, 0.55, 0.85)
            e.pulse:Hide()

            e.icon = e:CreateTexture(nil, "ARTWORK", nil, 2)
            e.icon:SetAllPoints()
            local ok = e.icon.SetAtlas and pcall(e.icon.SetAtlas, e.icon, "Dungeon", false)
            if not ok then
                e.icon:SetTexture("Interface\\Minimap\\POIIcons")
                e.icon:SetTexCoord(0, 0.125, 0, 0.125)
            end

            e.border = e:CreateTexture(nil, "OVERLAY", nil, 3)
            e.border:SetPoint("CENTER", e, "CENTER", 0, 0)
            e.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
            e.border:SetTexCoord(0, 0.6, 0, 0.6)
            e.border:Hide()

            e.label = e:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            SafeSetFont(e.label, 11, "OUTLINE")
            e.label:SetTextColor(0.35, 1.0, 0.55, 1.0)

            e:SetScript("OnEnter", function(selfPin)
                GameTooltip:SetOwner(selfPin, "ANCHOR_RIGHT")
                if selfPin.isOuterEntrance and selfPin.entData then
                    local ed = selfPin.entData
                    local titleTxt = LocalizeMapFreeText(ed.label or Prettier.L.MapEntranceButton or "Instance Entrance")
                    local zName = GetZoneNameByMapID(ed.mapID)
                    local cTxt = string.format("(%.1f, %.1f)", (ed.x or 0) * 100, (ed.y or 0) * 100)
                    GameTooltip:SetText(titleTxt, 0.35, 1.0, 0.55)
                    if zName ~= "" then
                        GameTooltip:AddLine(zName .. " " .. cTxt, 0.65, 0.85, 1.0)
                    else
                        GameTooltip:AddLine(cTxt, 0.65, 0.85, 1.0)
                    end
                    if ed.detail and ed.detail ~= "" then
                        GameTooltip:AddLine(LocalizeMapFreeText(ed.detail), 0.92, 0.92, 0.95, true)
                    end
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(Prettier.L.MapEntranceWorldMapHint or "|cffffd100Left-Click:|r Show on World Map", 0.85, 0.85, 0.85)
                else
                    GameTooltip:SetText(Prettier.L.MapEntrance or "Entrance", 0.35, 1.0, 0.55)
                    if selfPin.hasOuterMap then
                        GameTooltip:AddLine(Prettier.L.MapEntranceButton or "Instance Entrance", 0.85, 0.85, 0.90)
                    end
                end
                GameTooltip:Show()
            end)
            e:SetScript("OnLeave", function()
                GameTooltip:Hide()
            end)
            e:SetScript("OnClick", function(selfPin)
                if selfPin.isOuterEntrance and selfPin.entData then
                    OpenEntranceOnWorldMap(selfPin.entData, selfPin.instTitle)
                elseif selfPin.hasOuterMap then
                    MapFrame:ResetZoom()
                    MapFrame:RenderMap("entrance", false)
                end
            end)

            frame.entrances[entShown] = e
        end

        e.isOuterEntrance = isEntranceMap
        e.entData = ent
        e.instTitle = cleanInstTitle
        e.hasOuterMap = (outerEntrance ~= nil)

        if isEntranceMap then
            e:SetSize(28, 28)
            e.pulse:SetSize(46, 46)
            e.pulse:Show()
            e.border:SetSize(42, 42)
            e.border:Show()
            e:SetFrameLevel(holder:GetFrameLevel() + 26)
            e:ClearAllPoints()
            e:SetPoint("CENTER", holder, "TOPLEFT", ent.x * artW, -(ent.y * artH))

            local coordText = string.format("(%.1f, %.1f)", (ent.x or 0) * 100, (ent.y or 0) * 100)
            local pinLabel = Prettier.L.MapEntrance or "Entrance"
            if #entList > 1 and ent.label then
                pinLabel = LocalizeMapFreeText(ent.label)
            end
            e.label:SetText(pinLabel .. " " .. coordText)
            e.label:ClearAllPoints()
            e.label:SetPoint("TOP", e, "BOTTOM", 0, -3)
        else
            e:SetSize(22, 22)
            e.pulse:Hide()
            e.border:Hide()
            e:SetFrameLevel(holder:GetFrameLevel() + 12)
            e:ClearAllPoints()
            e:SetPoint("CENTER", holder, "TOPLEFT", ent.x * artW, -(ent.y * artH))
            e.label:SetText(Prettier.L.MapEntrance)
            e.label:ClearAllPoints()
            local rad = math.rad(ent.angle or 0)
            if ent.labelPos == "top" then
                e.label:SetPoint("BOTTOM", e, "TOP", 0, 2)
            elseif math.cos(rad) < -0.3 then
                e.label:SetPoint("RIGHT", e, "LEFT", -3, 0)
            else
                e.label:SetPoint("LEFT", e, "RIGHT", 3, 0)
            end
        end
        e:Show()
    end
    for i = entShown + 1, #frame.entrances do
        frame.entrances[i]:Hide()
    end

    -- 4. Render Floor Transition Markers
    local trShown = 0
    for _, tr in ipairs((not isEntranceMap and mapData.transitions) or {}) do
        if tr.floor == floorIndex and floors[tr.to] then
            trShown = trShown + 1
            local tBtn = frame.transitions[trShown]
            if not tBtn then
                tBtn = CreateFrame("Button", nil, holder)
                tBtn.icon = tBtn:CreateTexture(nil, "OVERLAY", nil, 3)
                tBtn.icon:SetAllPoints()
                local hasLadder = GetFileIDFromPath and GetFileIDFromPath("Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\LevelLadder")
                if hasLadder then
                    tBtn.icon:SetTexture("Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\LevelLadder")
                else
                    tBtn.icon:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomInButton-Up")
                end
                tBtn.label = tBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                SafeSetFont(tBtn.label, 10, "OUTLINE")
                tBtn.label:SetTextColor(0.35, 1.0, 0.35, 1.0)
                tBtn.label:SetPoint("BOTTOM", tBtn, "TOP", 0, 1)
                tBtn:SetScript("OnClick", function(b)
                    if b.toFloor then
                        MapFrame:ResetZoom()
                        MapFrame:RenderMap(b.toFloor, false)
                    end
                end)
                tBtn:SetScript("OnEnter", function(b)
                    GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
                    GameTooltip:SetText(string.format(Prettier.L.MapFloor, b.toFloor or 1), 0.35, 1.0, 0.35)
                    GameTooltip:Show()
                end)
                tBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
                frame.transitions[trShown] = tBtn
            end
            tBtn.toFloor = tr.to
            tBtn:SetSize(26, 26)
            tBtn:SetFrameLevel(holder:GetFrameLevel() + 14)
            tBtn:ClearAllPoints()
            tBtn:SetPoint("CENTER", holder, "TOPLEFT", tr.x * artW, -(tr.y * artH))
            tBtn.label:SetText(string.format(Prettier.L.MapFloor, tr.to))
            tBtn:Show()
        end
    end
    for i = trShown + 1, #frame.transitions do
        frame.transitions[i]:Hide()
    end

    -- 5. Render Interactive Boss Pins
    local searchBox = contentFrame and contentFrame.searchBox
    local searchQuery = (searchBox and searchBox:GetText()) or ""
    local pinShown = 0
    local basePinSize = math.max(26, math.floor(baseH * 0.082))

    for orderIdx, mapBoss in ipairs((not isEntranceMap and mapData.bosses) or {}) do
        if (mapBoss.floor or 1) == floorIndex then
            pinShown = pinShown + 1
            local pin = frame.bossPins[pinShown]
            if not pin then
                pin = CreateFrame("Button", nil, holder)
                pin:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                -- Dark circular backing (100% round disc, no square corners!)
                pin.bg = pin:CreateTexture(nil, "BACKGROUND")
                pin.bg:SetAllPoints()
                pin.bg:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
                pin.bg:SetVertexColor(0.05, 0.05, 0.06, 0.90)

                -- Boss Portrait / Skull Icon (masked to a 100% round circle)
                pin.portrait = pin:CreateTexture(nil, "ARTWORK")
                pin.portrait:SetAllPoints(pin)
                if pin.CreateMaskTexture then
                    local mask = pin:CreateMaskTexture()
                    mask:SetAllPoints(pin.portrait)
                    mask:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
                    pin.portrait:AddMaskTexture(mask)
                    pin.mask = mask
                end

                -- Soft circular inner glow on hover / selected
                pin.innerGlow = pin:CreateTexture(nil, "OVERLAY", nil, 1)
                pin.innerGlow:SetAllPoints(pin)
                pin.innerGlow:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
                pin.innerGlow:SetBlendMode("ADD")
                pin.innerGlow:SetVertexColor(1.0, 0.85, 0.15, 0.22)
                pin.innerGlow:Hide()

                -- Classic Gold Tracking Ring
                pin.border = pin:CreateTexture(nil, "OVERLAY", nil, 2)
                pin.border:SetPoint("CENTER", pin, "CENTER", 0, 0)
                pin.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
                pin.border:SetTexCoord(0, 0.6, 0, 0.6)

                -- Circular Selected / Hover Boss Glow Ring (100% round, no square edges!)
                pin.glow = pin:CreateTexture(nil, "OVERLAY", nil, 4)
                pin.glow:SetPoint("CENTER", pin, "CENTER", 0, 0)
                pin.glow:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
                pin.glow:SetTexCoord(0, 0.6, 0, 0.6)
                pin.glow:SetBlendMode("ADD")
                pin.glow:SetVertexColor(1.0, 0.85, 0.15, 0.95)
                pin.glow:Hide()

                -- Wishlist Gold Star Badge (top-right)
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

                -- Boss Order Number Badge (bottom-left)
                pin.numText = pin:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                pin.numText:SetPoint("BOTTOMLEFT", pin, "BOTTOMLEFT", -2, -2)
                SafeSetFont(pin.numText, 10, "OUTLINE")
                pin.numText:SetTextColor(1.0, 0.85, 0.2, 1.0)

                -- Boss Name Label (below pin)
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
                    ShowBossPinTooltip(p)
                end)
                pin:SetScript("OnLeave", function(p)
                    if not p.isSelected then
                        p.glow:Hide()
                        if p.innerGlow then p.innerGlow:Hide() end
                    end
                    GameTooltip:Hide()
                end)
                pin:SetScript("OnClick", function(p, button)
                    local bIdx = p.bossIndex
                    if not bIdx then return end
                    local guiFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
                    if button == "RightButton" then
                        -- Right-Click: Select boss in the right-hand Boss list while staying on the Map
                        if guiFrame and guiFrame.boss then
                            guiFrame.boss:SetSelected(bIdx)
                        end
                        MapFrame:RenderMap(MapFrame.currentFloor, true)
                    else
                        -- Left-Click: Select boss and jump straight to its Loot table!
                        MapFrame:Hide()
                        if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
                            AtlasLoot.GUI.ItemFrame:Show(true)
                        end
                        if guiFrame and guiFrame.boss then
                            guiFrame.boss:SetSelected(bIdx)
                        end
                    end
                end)

                frame.bossPins[pinShown] = pin
            end

            local bIdx = ResolveBossIndex(mapBoss, iniTab)
            local isSelected = (bIdx and bIdx == selectedBossIdx)
            local AL = AtlasLoot and AtlasLoot.Locales
            local localizedBossName = (bIdx and iniTab and iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx))
                or (AL and mapBoss.name and AL[mapBoss.name])
                or mapBoss.name
                or "Boss"
            localizedBossName = CleanBossText(localizedBossName)

            local hasWishlist, searchHits = InspectBossLootStatus(iniTab, bIdx, diffID, searchQuery)

            local isKilled = (Prettier.DungeonTracker and Prettier.DungeonTracker.IsBossKilledInActiveRun
                and Prettier.DungeonTracker:IsBossKilledInActiveRun(curInst, bIdx)) or false

            pin.bossIndex = bIdx
            pin.bossName = localizedBossName
            pin.iniTab = iniTab
            pin.diffID = diffID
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

            ApplyBossPinPortrait(pin.portrait, mapBoss, iniTab, bIdx)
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

            local dispNum = GetBossListDisplayNumber(iniTab, bIdx, orderIdx)
            pin.numText:SetText(tostring(dispNum))
            if hasWishlist then
                pin.star:Show()
            else
                pin.star:Hide()
            end

            if isSelected then
                pin.glow:SetVertexColor(0.25, 1.0, 0.35, 0.95)
                pin.glow:Show()
                if pin.innerGlow then
                    pin.innerGlow:SetVertexColor(0.25, 1.0, 0.35, 0.20)
                    pin.innerGlow:Show()
                end
                pin.nameLabel:SetTextColor(0.25, 1.0, 0.35, 1.0)
            else
                pin.glow:SetVertexColor(1.0, 0.85, 0.20, 0.95)
                pin.glow:Hide()
                if pin.innerGlow then
                    pin.innerGlow:SetVertexColor(1.0, 0.85, 0.20, 0.22)
                    pin.innerGlow:Hide()
                end
                if isKilled then
                    pin.nameLabel:SetTextColor(0.62, 0.62, 0.65, 0.85)
                else
                    pin.nameLabel:SetTextColor(1.0, 0.92, 0.72, 0.95)
                end
            end

            if searchQuery ~= "" then
                if searchHits > 0 then
                    pin:SetAlpha(1.0)
                    pin.nameLabel:SetText(localizedBossName .. string.format(" |cff00ff00[%d]|r", searchHits))
                    pin.glow:SetVertexColor(0.2, 1.0, 0.2, 0.95)
                    pin.glow:Show()
                    if pin.innerGlow then
                        pin.innerGlow:SetVertexColor(0.2, 1.0, 0.2, 0.20)
                        pin.innerGlow:Show()
                    end
                else
                    pin:SetAlpha(0.40)
                    pin.nameLabel:SetText(localizedBossName)
                end
            else
                pin:SetAlpha(1.0)
                pin.nameLabel:SetText(localizedBossName)
            end

            pin:ClearAllPoints()
            pin:SetPoint("CENTER", holder, "TOPLEFT", mapBoss.x * artW, -(mapBoss.y * artH))
            pin:Show()
        end
    end

    for i = pinShown + 1, #frame.bossPins do
        frame.bossPins[i]:Hide()
    end
end

function MapFrame:Show()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    if not self:HasMapForCurrentInstance() then return end
    if Prettier.HomePage and Prettier.HomePage:IsShown() then Prettier.HomePage:Hide() end
    if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then Prettier.QuestFrame:Hide() end

    local frame = self:Create()
    if not frame then return end

    local contentFrame = AtlasLoot.GUI.frame.contentFrame
    if AtlasLoot.GUI.HideContentFrame then
        AtlasLoot.GUI:HideContentFrame()
    end

    frame:Show()
    contentFrame.shownFrame = frame
    self:Refresh()
    Prettier:UpdateViewStepperDisplay()
    self:UpdateHeaderMapButton()
end

function MapFrame:Hide()
    if self.frame and self.frame:IsShown() then
        self.frame:Hide()
    end
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if contentFrame and contentFrame.shownFrame == self.frame then
        contentFrame.shownFrame = nil
    end
    Prettier:UpdateViewStepperDisplay()
    self:UpdateHeaderMapButton()
end

function MapFrame:IsShown()
    return self.frame and self.frame:IsShown() or false
end

function MapFrame:Toggle()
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

function MapFrame:Refresh(forceUpdate)
    if not self:IsShown() then return end
    if not self:HasMapForCurrentInstance() then
        self:Hide()
        local AtlasLoot = _G.AtlasLootJournal
        if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
            AtlasLoot.GUI.ItemFrame:Show(true)
        end
        return
    end
    self:RenderMap(nil, false)
end

-- Creates/updates the quick-toggle "[ Map / Items ]" button in contentFrame's top-right header
function MapFrame:UpdateHeaderMapButton()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local contentFrame = AtlasLoot.GUI.frame.contentFrame
    if not contentFrame then return end
    if contentFrame.__prettierMapBtn then contentFrame.__prettierMapBtn:Hide() end
    if contentFrame.__prettierQuestBtn then contentFrame.__prettierQuestBtn:Hide() end
end

function MapFrame:GetMapDataForInstance(instKey)
    if not instKey then return nil, nil end
    local mapData = DUNGEON_MAPS[instKey]
    if not mapData then
        local fdj = _G.ForeverDungeonJournal_NS
        local fdjKey = AL_TO_FDJ_KEY[instKey]
        if fdj and fdj.DUNGEON_MAPS and fdjKey and fdj.DUNGEON_MAPS[fdjKey] then
            mapData = fdj.DUNGEON_MAPS[fdjKey]
        end
    end
    local AtlasLoot = _G.AtlasLootJournal
    local moduleData = AtlasLoot and AtlasLoot.ItemDB and AtlasLoot.ItemDB:Get("AtlasLootJournal_DungeonsAndRaids")
    local iniTab = moduleData and moduleData[instKey]
    return mapData, iniTab
end

MapFrame.ResolveBossIndex = ResolveBossIndex
MapFrame.ApplyBossPinPortrait = ApplyBossPinPortrait
MapFrame.ShowBossPinTooltip = ShowBossPinTooltip
MapFrame.InspectBossLootStatus = InspectBossLootStatus
MapFrame.CleanBossText = CleanBossText
