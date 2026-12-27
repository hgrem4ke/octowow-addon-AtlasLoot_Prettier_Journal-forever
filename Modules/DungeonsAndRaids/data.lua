-- If we are on a SoD realm, ignore everything in this file
if C_Seasons and C_Seasons.GetActiveSeason and C_Seasons.GetActiveSeason() == 2 then return end

-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
local _G = getfenv(0)
local string = _G.string
local format = string.format

-- WoW

-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local addonname = "AtlasLootJournal_DungeonsAndRaids"
local AtlasLoot = _G.AtlasLootJournal
local data = AtlasLoot.ItemDB:Add(addonname, 1, AtlasLoot.CLASSIC_VERSION_NUM)

local AL = AtlasLoot.Locales

local GetForVersion = AtlasLoot.ReturnForGameVersion

local NORMAL_DIFF = data:AddDifficulty("NORMAL", nil, nil, nil, true)
local RAID20_DIFF = data:AddDifficulty("20RAID")
local RAID40_DIFF = data:AddDifficulty("40RAID")
local OCTO_DUNGEON_CONTENT = data:AddContentType(AL["OctoWoW Dungeons"], { 0.18, 0.60, 0.58, 1 })
--local LTNX = "|TInterface\\AddOns\\AtlasLoot_Prettier_Journal\\ltn4.tga:18:18:2:0|t"
local LTNX = ""

local ALLIANCE_DIFF, HORDE_DIFF, LOAD_DIFF
if UnitFactionGroup("player") == "Horde" then
	HORDE_DIFF = data:AddDifficulty(FACTION_HORDE, "horde", nil, 1)
	ALLIANCE_DIFF = data:AddDifficulty(FACTION_ALLIANCE, "alliance", nil, 1)
	LOAD_DIFF = HORDE_DIFF
else
	ALLIANCE_DIFF = data:AddDifficulty(FACTION_ALLIANCE, "alliance", nil, 1)
	HORDE_DIFF = data:AddDifficulty(FACTION_HORDE, "horde", nil, 1)
	LOAD_DIFF = ALLIANCE_DIFF
end

local NORMAL_ITTYPE = data:AddItemTableType("Item", "Item")
local SET_ITTYPE = data:AddItemTableType("Set", "Item")

local QUEST_EXTRA_ITTYPE = data:AddExtraItemTableType("Quest")
local PRICE_EXTRA_ITTYPE = data:AddExtraItemTableType("Price")

local DUNGEON_CONTENT = data:AddContentType(AL["Dungeons"], ATLASLOOTJOURNAL_DUNGEON_COLOR)
local OCTO_RAID_CONTENT = data:AddContentType(AL["OctoWoW Raids"], { 0.75, 0.45, 0.20, 1 })
local OCTO_RARE_CONTENT = data:AddContentType(AL["OctoWoW Rares"], { 0.35, 0.45, 0.60, 1 })
local RAID20_CONTENT = data:AddContentType(AL["20 Raids"], ATLASLOOTJOURNAL_RAID20_COLOR)
local RAID40_CONTENT = data:AddContentType(AL["40 Raids"], ATLASLOOTJOURNAL_RAID40_COLOR)

local ATLAS_MODULE_NAME = "Atlas_ClassicWoW"

local BLUE = "|cff6666ff%s|r"
--local GREY = "|cff999999%s|r"
local GREEN = "|cff66cc33%s|r"
local _RED = "|cffcc6666%s|r"
local PURP = "|cff9900ff%s|r"
local WHIT = "|cffffffff%s|r"

local NAME_COLOR, NAME_COLOR_BOSS = "|cffC0C0C0", "|cffC0C0C0"
local NAME_BRD_RING_OF_LAW = NAME_COLOR_BOSS..AL["Ring of Law"]..":|r %s" -- Tempest Keep

local KEYS = {                                                            -- Keys
	name = AL["Keys"],
	TableType = NORMAL_ITTYPE,
	ExtraList = true,
	IgnoreAsSource = true,
	[NORMAL_DIFF] = {
		{ 1,  "INV_Box_01", nil, AL["Key"],  nil },
		{ 2,  16309, },
		{ 3,  12344, },
		{ 4,  17191, },
		{ 5,  7146, },
		{ 6,  12382, },
		{ 7,  6893, },
		{ 8,  11000, },
		{ 9,  11140, },
		{ 10, 18249, },
		{ 11, 13704, },
		{ 12, 11197, },
		{ 13, 18266, },
		{ 14, 18268, },
		{ 15, 13873, },
		{ 16, "INV_Box_01", nil, AL["Misc"], nil },
		{ 17, 19931 },
		{ 18, 18250 },
		{ 19, 9240 },
		{ 20, 17333 },
		{ 21, 22754 },
		{ 22, 13523 },
		{ 23, 18746 },
		{ 24, 18663 },
		{ 25, 19974 },
		{ 26, 7733 },
		{ 27, 10818 },
		{ 29, 22057 },
		{ 30, 21986 },
	},
}

local T1_SET = {
	name = format(AL["Tier %s Sets"], "1"),
	ExtraList = true,
	LoadDifficulty = LOAD_DIFF,
	TableType = SET_ITTYPE,
	IgnoreAsSource = true,
	[ALLIANCE_DIFF] = {
		{ 1,  203 }, -- Warlock
		{ 3,  202 }, -- Priest
		{ 16, 201 }, -- Mage
		{ 5,  204 }, -- Rogue
		{ 20, 205 }, -- Druid
		{ 7,  206 }, -- Hunter
		{ 9,  209 }, -- Warrior
		{ 24, 208 }, -- Paladin
	},

	[HORDE_DIFF] = {
		GetItemsFromDiff = ALLIANCE_DIFF,
		{ 22, 207 }, -- Shaman
		{ 24 }, -- Paladin
	},
}

local T2_SET = {
	name = format(AL["Tier %s Sets"], "2"),
	ExtraList = true,
	LoadDifficulty = LOAD_DIFF,
	TableType = SET_ITTYPE,
	ContentPhase = 3,
	IgnoreAsSource = true,
	[ALLIANCE_DIFF] = {
		{ 1,  212 }, -- Warlock
		{ 3,  211 }, -- Priest
		{ 16, 210 }, -- Mage
		{ 5,  213 }, -- Rogue
		{ 20, 214 }, -- Druid
		{ 7,  215 }, -- Hunter
		{ 9,  218 }, -- Warrior
		{ 24, 217 }, -- Paladin
	},

	[HORDE_DIFF] = {
		GetItemsFromDiff = ALLIANCE_DIFF,
		{ 22, 216 }, -- Shaman
		{ 24 }, -- Paladin
	},
}

local T3_SET = {
	name = format(AL["Tier %s Sets"], "3"),
	ExtraList = true,
	LoadDifficulty = LOAD_DIFF,
	TableType = SET_ITTYPE,
	ContentPhase = 6,
	IgnoreAsSource = true,
	[ALLIANCE_DIFF] = {
		{ 1,  529 }, -- Warlock
		{ 3,  525 }, -- Priest
		{ 16, 526 }, -- Mage
		{ 5,  524 }, -- Rogue
		{ 20, 521 }, -- Druid
		{ 7,  530 }, -- Hunter
		{ 9,  523 }, -- Warrior
		{ 24, 528 }, -- Paladin
	},

	[HORDE_DIFF] = {
		GetItemsFromDiff = ALLIANCE_DIFF,
		{ 22, 527 }, -- Shaman
		{ 24 }, -- Paladin
	},
}

local AQ_SCARABS = { -- AQ40Trash2
	name = AL["Ahn'Qiraj scarabs"],
	ExtraList = true,
	[NORMAL_DIFF] = {
		{ 1,  20876 }, -- Idol of Death
		{ 2,  20879 }, -- Idol of Life
		{ 3,  20875 }, -- Idol of Night
		{ 4,  20878 }, -- Idol of Rebirth
		{ 5,  20881 }, -- Idol of Strife
		{ 6,  20877 }, -- Idol of the Sage
		{ 7,  20874 }, -- Idol of the Sun
		{ 8,  20882 }, -- Idol of War
		{ 10, 21762 }, -- Greater Scarab Coffer Key
		{ 12, 21156 }, -- Scarab Bag
		{ 14, 21230 }, -- Ancient Qiraji Artifact
		{ 16, 20864 }, -- Bone Scarab
		{ 17, 20861 }, -- Bronze Scarab
		{ 18, 20863 }, -- Clay Scarab
		{ 19, 20862 }, -- Crystal Scarab
		{ 20, 20859 }, -- Gold Scarab
		{ 21, 20865 }, -- Ivory Scarab
		{ 22, 20860 }, -- Silver Scarab
		{ 23, 20858 }, -- Stone Scarab
		{ 26, 22203 }, -- Large Obsidian Shard
		{ 27, 22202 }, -- Small Obsidian Shard
		{ 29, 21229 }, -- Qiraji Lord's Insignia
	},
}

local AQ_ENCHANTS = { -- AQEnchants
	name = AL["Ahn'Qiraj enchants"],
	ExtraList = true,
	[NORMAL_DIFF] = {
		{ 1, 20728 }, -- Formula: Enchant Gloves - Frost Power
		{ 2, 20731 }, -- Formula: Enchant Gloves - Superior Agility
		{ 3, 20734 }, -- Formula: Enchant Cloak - Stealth
		{ 4, 20729 }, -- Formula: Enchant Gloves - Fire Power
		{ 5, 20736 }, -- Formula: Enchant Cloak - Dodge
		{ 6, 20730 }, -- Formula: Enchant Gloves - Healing Power
		{ 7, 20727 }, -- Formula: Enchant Gloves - Shadow Power
	},
}

local AQ_OPENING = { -- Keys
	name = AL["AQ opening"],
	TableType = NORMAL_ITTYPE,
	ExtraList = true,
	ContentPhase = 5,
	IgnoreAsSource = true,
	[NORMAL_DIFF] = {
		{ 1,  21138 }, -- Red Scepter Shard
		{ 2,  21529 }, -- Amulet of Shadow Shielding
		{ 3,  21530 }, -- Onyx Embedded Leggings
		{ 5,  21139 }, -- Green Scepter Shard
		{ 6,  21531 }, -- Drake Tooth Necklace
		{ 7,  21532 }, -- Drudge Boots
		{ 9,  21137 }, -- Blue Scepter Shard
		{ 10, 21517 }, -- Gnomish Turban of Psychic Might
		{ 11, 21527 }, -- Darkwater Robes
		{ 12, 21526 }, -- Band of Icy Depths
		{ 13, 21025 }, -- Recipe: Dirge's Kickin' Chimaerok Chops
		{ 16, 21175 }, -- The Scepter of the Shifting Sands
		{ 17, 21176 }, -- Black Qiraji Resonating Crystal
		{ 18, 21523 }, -- Fang of Korialstrasz
		{ 19, 21521 }, -- Runesword of the Red
		{ 20, 21522 }, -- Shadowsong's Sorrow
		{ 21, 21520 }, -- Ravencrest's Legacy
	},
}

local DM_BOOKS = { -- DMBooks
	name = AL["Books"],
	ExtraList = true,
	IgnoreAsSource = true,
	[NORMAL_DIFF] = {
		{ 1,  18401 }, -- Foror's Compendium of Dragon Slaying
		{ 3,  18362 }, -- Holy Bologna: What the Light Won't Tell You
		{ 4,  18358 }, -- The Arcanist's Cookbook
		{ 5,  18360 }, -- Harnessing Shadows
		{ 6,  18356 }, -- Garona: A Study on Stealth and Treachery
		{ 7,  18364 }, -- The Emerald Dream
		{ 8,  18361 }, -- The Greatest Race of Hunters
		{ 9,  18363 }, -- Frost Shock and You
		{ 10, 18359 }, -- The Light and How to Swing It
		{ 11, 18357 }, -- Codex of Defense
		--{ 16, 18348 }, -- Quel'Serrar
		{ 18, 18333 }, -- Libram of Focus
		{ 19, 18334 }, -- Libram of Protection
		{ 20, 18332 }, -- Libram of Rapidity
		{ 22, 11733 }, -- Libram of Constitution
		{ 23, 11736 }, -- Libram of Resilience
		{ 24, 11732 }, -- Libram of Rumination
		{ 25, 11734 }, -- Libram of Tenacity
		{ 26, 11737 }, -- Libram of Voracity
	},
}

data["Ragefire"] = {
	name = C_Map.GetAreaInfo(2437) .. LTNX,
	MapID = 2437,
	InstanceID = 389,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Ragefire",
	AtlasMapFile = "RagefireChasm",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 10, 13, 18 }, { 8, 13, 16 }),
	items = {
		{
			-- RFCTaragaman
			name = AL["Taragaman the Hungerer"],
			npcID = 11520,
			Level = 16,
			DisplayIDs = { { 7970 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 14149 }, -- Subterranean Cape
				{ 2, 14148 }, -- Crystalline Cuffs
				{ 3, 14145 }, -- Cursed Felblade
			},
		},
		{
			-- RFCJergosh
			name = AL["Jergosh the Invoker"],
			npcID = 11518,
			Level = 16,
			DisplayIDs = { { 11429 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 14150 }, -- Robe of Evocation
				{ 2, 14147 }, -- Cavedweller Bracers
				{ 3, 14151 }, -- Chanting Blade
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80111 }, -- Ash-Covered Tunic
			},
		},
		{
			-- RFCOggleflint
			name = AL["Oggleflint"],
			npcID = 11517,
			Level = 16,
			DisplayIDs = { { 11611 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 80702 }, -- Stitched Cloth Vest
				{ 2, 80701 }, -- Dusty Leather Pants
				{ 3, 80700 }, -- Tribal Trogg Club
			},
		},
		{
			-- RFCBazzalan
			name = AL["Bazzalan"],
			npcID = 11519,
			Level = 16,
			DisplayIDs = { { 2007 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 80703 }, -- Heated Leather Belt
				{ 2, 80704 }, -- Lavadrenched Chainmail
				{ 3, 64 }, -- Fiery Cloak
				{ 4, 80705 }, -- Satyr Poker
				{ 5, 5212 }, -- Blazing Wand
			},
		},
	},
}

data["WailingCaverns"] = {
	name = C_Map.GetAreaInfo(718) .. LTNX,
	MapID = 718,
	InstanceID = 43,
	SubAreaIDs = { 15285, 15301, 15294, 15300, 15292, 17731 },
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "WailingCaverns",
	AtlasMapFile = { "CL_WailingCaverns", "CL_WailingCavernsEnt" },
	AtlasMapFile_AL = { "WailingCaverns", "WailingCavernsEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 10, 17, 24 }, { 10, 17, 21 }),
	items = {
		{
			-- WCLordCobrahn
			name = AL["Lord Cobrahn"],
			npcID = 3669,
			Level = 20,
			SubAreaID = 15300,
			DisplayIDs = { { 4213 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 6460 }, -- Cobrahn's Grasp
				{ 2, 10410 }, -- Leggings of the Fang
				{ 4, 6465 }, -- Robe of the Moccasin
				--{ 17, 273088 }, -- {FOREVER} Snake Eye Kaleidoscope
			},
		},
		{
			-- WCLadyAnacondra
			name = AL["Lady Anacondra"],
			npcID = 3671,
			Level = 20,
			DisplayIDs = { { 4313 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 10412 }, -- Belt of the Fang
				{ 3, 5404 }, -- Serpent's Shoulders
				{ 4, 6446 }, -- Snakeskin Bag
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 2190 }, -- Snakeswarm Robe
				{ 18, 2189 }, -- Serpent Scale Mantle
				{ 19, 80709 }, -- Guardian Staff
			},
		},
		{
			-- WCKresh
			name = AL["Kresh"],
			npcID = 3653,
			Level = 20,
			DisplayIDs = { { 5126 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 13245 }, -- Kresh's Back
				{ 3, 6447 }, -- Worn Turtle Shell Shield
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80710 }, -- Turtle Scale Shoulderguards
				{ 18, 910027 }, -- Kresh's Plastron
			},
		},
		{
			-- WCLordPythas
			name = AL["Lord Pythas"],
			npcID = 3670,
			Level = GetForVersion(21, 20),
			SubAreaID = 17731,
			DisplayIDs = { { 4214 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 6472 }, -- Stinging Viper
				{ 3, 6473 }, -- Armor of the Fang
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80711 }, -- Bracers of Wild Growth
			},
		},
		{
			-- WCSkum
			name = AL["Skum"],
			npcID = 3674,
			Level = GetForVersion(21, 20),
			DisplayIDs = { { 4203 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 6449 }, -- Glowing Lizardscale Cloak
				{ 3, 6448 }, -- Tail Spike
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80712 }, -- Charged Leggings
			},
		},
		{
			-- WCLordSerpentis
			name = AL["Lord Serpentis"],
			npcID = 3673,
			Level = GetForVersion(21, 20),
			DisplayIDs = { { 4215 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 6469 }, -- Venomstrike
				{ 3, 5970 }, -- Serpent Gloves
				{ 4, 10411 }, -- Footpads of the Fang
				{ 5, 6459 }, -- Savage Trodders
			},
		},
		{
			-- WCVerdan
			name = AL["Verdan the Everliving"],
			npcID = 5775,
			Level = GetForVersion(21, 20),
			DisplayIDs = { { 4256 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 6630 }, -- Seedcloud Buckler
				{ 2, 6631 }, -- Living Root
				{ 4, 6629 }, -- Sporid Cape
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910036 }, -- Everliving Lotus
			},
		},
		{
			-- WCMutanus
			name = AL["Mutanus the Devourer"],
			npcID = 3654,
			Level = GetForVersion(22, 20),
			SubAreaID = 15294,
			DisplayIDs = { { 4088 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 6461 }, -- Slime-encrusted Pads
				{ 2, 6627 }, -- Mutant Scale Breastplate
				{ 3, 6463 }, -- Deep Fathom Ring
				{ 5, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 6, 81006 }, -- Cowl of the Fang
				{ 7, 910040 }, -- Shallow Fathom Ring
				{ 8, 910029 }, -- Devourer's Crook
				{ 16, 10441 }, -- Glowing Shard
			},
		},
		{
			-- WCDeviateFaerieDragon
			name = AL["Deviate Faerie Dragon"],
			npcID = 5912,
			Level = GetForVersion(19, 20),
			DisplayIDs = { { 1267 } },
			AtlasMapBossID = 10,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 5243 }, -- Firebelcher
				{ 3, 6632 }, -- Feyscale Cloak
			},
		},
		{
			name = AL["Vangros"],
			npcID = 61965,
			Level = 22,
			DisplayIDs = { { 8512 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55374 }, -- Enraging Waistwraps
				{ 2, 55372 }, -- Band of the Claw
				{ 3, 55373 }, -- Idol of the Apex Predator
			},
		},
		{
			name = AL["Zandara Windhoof"],
			npcID = 61968,
			Level = 23,
			DisplayIDs = { { 9429 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55371 }, -- Windborne Sash
				{ 2, 55369 }, -- Kolkar Marauder Gauntlets
				{ 3, 55370 }, -- Totem of Static Charge
			},
		},
		{
			-- WCTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 10413 }, -- Gloves of the Fang
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 55381 }, -- Phytolance
				{ 2, 80807 }, -- Serpent's Bite
			},
		},
	},
}

data["TheDeadmines"] = {
	name = C_Map.GetAreaInfo(1581) .. LTNX,
	MapID = 1581,
	InstanceID = 36,
	SubAreaIDs = { 19444, 19529, 19502, 26104 },
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "TheDeadmines",
	AtlasMapFile_AL = { "TheDeadmines", "TheDeadminesEnt" },
	AtlasMapFile = { "CL_TheDeadmines", "CL_TheDeadminesEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 10, 17, 26 }, { 10, 18, 22 }),
	items = {
		{
			--DMRhahkZor
			name = AL["Rhahk'Zor"],
			npcID = 644,
			Level = 19,
			DisplayIDs = { { 14403 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 872 }, -- Rockslicer
				{ 3, 5187 }, -- Rhahk'Zor's Hammer
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80706 }, -- Ogremight Gauntlets
				{ 18, 9496 }, -- Defias Mage Drape
			},
		},
		{
			--DMMinerJohnson
			name = AL["Miner Johnson"],
			npcID = 3586,
			Level = 19,
			DisplayIDs = { { 556 } },
			specialType = "rare",
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 5443 }, -- Gold-plated Buckler
				{ 3, 5444 }, -- Miner's Cape
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910021 }, -- Lampblack Buckler
			},
		},
		{
			--DMSneed
			name = AL["Sneed"],
			npcID = 643,
			Level = 20,
			SubAreaID = 19529,
			DisplayIDs = { { 7125 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 5194 }, -- Taskmaster Axe
				{ 3, 5195 }, -- Gold-flecked Gloves
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80707 }, -- Operator Boots
			},
		},
		{
			--DMSneedsShredder
			name = AL["Sneed's Shredder"],
			npcID = 642,
			Level = 20,
			DisplayIDs = { { 1269 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 1937 }, -- Buzz Saw
				{ 3, 2169 }, -- Buzzer Blade
			},
		},
		{
			--DMGilnid
			name = AL["Gilnid"],
			npcID = 1763,
			Level = 20,
			SubAreaID = 19502,
			DisplayIDs = { { 7124 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 1156 }, -- Lavishly Jeweled Ring
				{ 3, 5199 }, -- Smelting Pants
			},
		},
		{
			--DMMrSmite
			name = AL["Mr. Smite"],
			npcID = 646,
			Level = 20,
			SubAreaID = 26104,
			DisplayIDs = { { 2026 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 7230 }, -- Smite's Mighty Hammer
				{ 3, 5192 }, -- Thief's Blade
				{ 4, 5196 }, -- Smite's Reaver
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 81007 }, -- Blackened Defias Mask
				{ 18, 910010 }, -- Smite's Mighty Fishing Pole
			},
		},
		{
			--DMCaptainGreenskin
			name = AL["Captain Greenskin"],
			npcID = 647,
			Level = 20,
			DisplayIDs = { { 7113 }, { 2349 }, { 2347 }, { 5207 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 5201 }, -- Emberstone Staff
				{ 3, 10403 }, -- Blackened Defias Belt
				{ 4, 5200 }, -- Impaling Harpoon
			},
		},
		{
			--DMVanCleef
			name = AL["Edwin VanCleef"],
			npcID = 639,
			Level = GetForVersion(21, 20),
			DisplayIDs = { { 2029 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 5193 }, -- Cape of the Brotherhood
				{ 2, 5202 }, -- Corsair's Overshirt
				{ 3, 10399 }, -- Blackened Defias Armor
				{ 4, 5191 }, -- Cruel Barb
				{ 6, 2874 }, -- An Unsent Letter
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 108 }, -- Tattered Defias Rags
				{ 18, 81005 }, -- Spiked Defias Spaulders
				{ 19, 29980 }, -- Broken Stonemason's Guild Signet
			},
		},
		{
			--DMCookie
			name = AL["Cookie"],
			npcID = 645,
			Level = 20,
			DisplayIDs = { { 1305 } },
			specialType = "elite",
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 5198 }, -- Cookie's Stirring Rod
				{ 3, 5197 }, -- Cookie's Tenderizer
				{ 4, 8490 }, -- Cat Carrier (Siamese)
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80708 }, -- Cookie's Apron
				{ 18, 9338 }, -- Murloc Eye on a String
			},
		},
		{
			name = AL["Jared Voss"],
			npcID = 61961,
			Level = 19,
			DisplayIDs = { { 20628 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55377 }, -- Chemist's Shawl
				{ 2, 55375 }, -- Corrosive Vial
				{ 3, 55376 }, -- Mixologist
			},
		},
		{
			name = AL["Masterpiece Harvester"],
			npcID = 61963,
			Level = 20,
			DisplayIDs = { { 548 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55378 }, -- Inventor's Mitts
				{ 2, 55380 }, -- Craftsman's Pants
				{ 3, 55379 }, -- Slag Slugger
			},
		},
		{
			--DMDefiasGunpowder
			name = AL["Defias Gunpowder"],
			ExtraList = true,
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 5397 }, -- Defias Gunpowder
			},
		},
		{
			--DMTrash
			name = AL["Trash Mobs"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 8492 }, -- Parrot Cage (Green Wing Macaw)
				{ 2, 10402 }, -- Blackened Defias Boots
				{ 3, 10401 }, -- Blackened Defias Gloves
				{ 4, 10400 }, -- Blackened Defias Leggings
				{ 5, 1951 }, -- Blackwater Cutlass
				{ 6, 1929 }, -- Silk-threaded Trousers
				{ 7, 1934 }, -- Stonemason Trousers
				{ 8, 1936 }, -- Goblin Screwdriver
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80803 }, -- Goblin Mail Hauberk
				{ 2, 80802 }, -- Goblin Mail Boots
			},
		},
		KEYS,
	},
}

data["ShadowfangKeep"] = {
	name = C_Map.GetAreaInfo(209) .. LTNX,
	MapID = 209,
	InstanceID = 33,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "ShadowfangKeep",
	AtlasMapFile = "CL_ShadowfangKeep",
	AtlasMapFile_AL = "ShadowfangKeep",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 11, 22, 30 }, { 14, 18, 21 }),
	items = {
		{
			-- SFKRethilgore
			name = AL["Rethilgore"],
			npcID = 3914,
			Level = 20,
			DisplayIDs = { { 524 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 5254 }, -- Rugged Spaulders
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80713 }, -- Padded Keeper Tunic
				{ 18, 80714 }, -- Binding Chain
				{ 19, 910081 }, -- Rugged Drape
			},
		},
		{
			-- SFKFelSteed
			name = AL["Fel Steed / Shadow Charger"],
			npcID = { 3865, 3864 },
			Level = GetForVersion({ 19, 20 }, { 18, 19 }),
			DisplayIDs = { { 1952 }, { 1951 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 6341 }, -- Eerie Stable Lantern
				{ 3, 932 }, -- Fel Steed Saddlebags
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910082 }, -- Unstable Lantern
			},
		},
		{
			-- SFKRazorclawtheButcher
			name = AL["Razorclaw the Butcher"],
			npcID = 3886,
			Level = GetForVersion(22, 20),
			DisplayIDs = { { 524 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 1292 }, -- Butcher's Cleaver
				{ 3, 6226 }, -- Bloody Apron
				{ 4, 6633 }, -- Butcher's Slicer
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910083 }, -- Butcher's Band
			},
		},
		{
			-- SFKSilverlaine
			name = AL["Baron Silverlaine"],
			npcID = 3887,
			Level = GetForVersion(24, 20),
			DisplayIDs = { { 3222 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 6321 }, -- Silverlaine's Family Seal
				{ 3, 6323 }, -- Baron's Scepter
				{ 5, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 6, 80715 }, -- Gloves of the Lifted Cup
				{ 7, 910084 }, -- Silverlaine's Family Jewel
				{ 19, "INV_Box_01", nil, AL["Use Scroll on Blade"], nil },
			},
		},
		{
			-- SFKSpringvale
			name = AL["Commander Springvale"],
			npcID = 4278,
			Level = GetForVersion(24, 20),
			DisplayIDs = { { 3223 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 6320 }, -- Commander's Crest
				{ 3, 3191 }, -- Arced War Axe
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80717 }, -- Commander's Greaves
			},
		},
		{
			-- SFKOdotheBlindwatcher
			name = AL["Odo the Blindwatcher"],
			npcID = 4279,
			Level = GetForVersion(24, 21),
			DisplayIDs = { { 522 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 6318 }, -- Odo's Ley Staff
				{ 3, 6319 }, -- Girdle of the Blindwatcher
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910101 }, -- Odo's Remorse
			},
		},
		{
			-- SFKDeathswornCaptain
			name = AL["Deathsworn Captain"],
			npcID = 3872,
			Level = GetForVersion(25, 21),
			DisplayIDs = { { 3224 } },
			specialType = "rare",
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 6642 }, -- Phantom Armor
				{ 3, 6641 }, -- Haunting Blade
			},
		},
		{
			-- SFKArugalsVoidwalker
			name = AL["Arugal's Voidwalker"],
			npcID = 4627,
			Level = GetForVersion({ 24, 25 }, 20),
			DisplayIDs = { { 1131 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 5943 }, -- Rift Bracers
			},
		},
		{
			-- SFKFenrustheDevourer
			name = AL["Fenrus the Devourer"],
			npcID = 4274,
			Level = GetForVersion(25, 21),
			DisplayIDs = { { 2352 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 6340 }, -- Fenrus' Hide
				{ 2, 3230 }, -- Black Wolf Bracers
			},
		},
		{
			-- SFKWolfMasterNandos
			name = AL["Wolf Master Nandos"],
			npcID = 3927,
			Level = GetForVersion(25, 21),
			DisplayIDs = { { 11179 } },
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 3748 }, -- Feline Mantle
				{ 3, 6314 }, -- Wolfmaster Cape
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80716 }, -- Claw of the Worgen
			},
		},
		{
			-- SFKArchmageArugal
			name = AL["Archmage Arugal"],
			npcID = 4275,
			Level = GetForVersion(25, 21),
			DisplayIDs = { { 2353 } },
			AtlasMapBossID = 12,
			[NORMAL_DIFF] = {
				{ 1, 6324 }, -- Robes of Arugal
				{ 2, 6392 }, -- Belt of Arugal
				{ 3, 6220 }, -- Meteor Shard
			},
		},
		{
			name = AL["Prelate Ironmane"],
			npcID = 61969,
			Level = 22,
			DisplayIDs = { { 5548 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55382 }, -- Mitre of the First Light
				{ 2, 55385 }, -- Signet of Faded Sermons
				{ 3, 55383 }, -- Prelate's Sigil
				{ 4, 55384 }, -- Hilt of Radiance
				{ 6, 910013 }, -- Scripture of Ancestral Sermons
				{ 7, 910015 }, -- Prelate's Sacred Texts
			},
		},
		{
			-- SFKTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 2292 }, -- Necrology Robes
				{ 2, 1489 }, -- Gloomshroud Armor
				{ 3, 1974 }, -- Mindthrust Bracers
				{ 4, 2807 }, -- Guillotine Axe
				{ 5, 1482 }, -- Shadowfang
				{ 6, 1935 }, -- Assassin's Blade
				{ 7, 1483 }, -- Face Smasher
				{ 8, 1318 }, -- Night Reaver
				{ 9, 3194 }, -- Black Malice
				{ 10, 2205 }, -- Duskbringer
				{ 11, 1484 }, -- Witching Stave
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 70189, 55334 }, -- Plans: Fangclaw Relic
			},
		},
		{
			-- SFKSever
			name = AL["Sever"],
			npcID = 14682,
			DisplayIDs = { { 1061 } },
			AtlasMapBossID = 7,
			ContentPhase = 6,
			specialType = "scourgeInvasion",
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 23173 }, -- Abomination Skin Leggings
				{ 2, 23171 }, -- The Axe of Severing
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910095 }, -- Sever's Cleaver
			},
		},
		{
			-- SFKJordansHammer
			name = AL["Jordan's Smithing Hammer"],
			ExtraList = true,
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 6895 }, -- Jordan's Smithing Hammer
			},
		},
		{
			-- SFKBookofUr
			name = AL["The Book of Ur"],
			ExtraList = true,
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 6283 }, -- The Book of Ur
			},
		},
	},
}

data["BlackfathomDeeps"] = {
	name = C_Map.GetAreaInfo(719) .. LTNX,
	MapID = 719,
	InstanceID = 48,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "BlackfathomDeeps",
	AtlasMapFile = { "CL_BlackfathomDeepsA", "CL_BlackfathomDeepsEnt" },
	AtlasMapFile_AL = { "BlackfathomDeeps", "BlackfathomDeepsEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 15, 24, 32 }, { 19, 22, 24 }),
	items = {
		{
			-- BFDGhamoora
			name = AL["Ghamoo-ra"],
			npcID = 4887,
			Level = GetForVersion(25, 23),
			DisplayIDs = { { 5027 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 6907 }, -- Tortoise Armor
				{ 3, 6908 }, -- Ghamoo-ra's Bind
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80718 }, -- Ghamoo-ra's Guard
			},
		},
		{
			-- BFDLadySarevess
			name = AL["Lady Sarevess"],
			npcID = 4831,
			Level = GetForVersion(25, 23),
			DisplayIDs = { { 4979 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 888 }, -- Naga Battle Gloves
				{ 3, 3078 }, -- Naga Heartpiercer
				{ 4, 11121 }, -- Darkwater Talwar
			},
		},
		{
			-- BFDGelihast
			name = AL["Gelihast"],
			npcID = 6243,
			Level = GetForVersion(26, 24),
			DisplayIDs = { { 1773 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 6906 }, -- Algae Fists
				{ 3, 6905 }, -- Reef Axe
				{ 5, 1470 }, -- Murloc Skin Bag
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80720 }, -- Deep Striders
			},
		},
		{
			-- BFDBaronAquanis
			name = AL["Baron Aquanis"],
			npcID = 12876,
			Level = GetForVersion(28, 24),
			DisplayIDs = { { 110 } },
			AtlasMapFile = { "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsEnt" },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 16782 }, -- Strange Water Globe
			},
		},
		{
			-- BFDTwilightLordKelris
			name = AL["Twilight Lord Kelris"],
			npcID = 4832,
			Level = GetForVersion(27, 24),
			DisplayIDs = { { 4939 } },
			AtlasMapFile = { "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsEnt" },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 1155 }, -- Rod of the Sleepwalker
				{ 3, 6903 }, -- Gaze Dreamer Pants
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80719 }, -- Pendant of the Deeps
			},
		},
		{
			-- BFDOldSerrakis
			name = AL["Old Serra'kis"],
			npcID = 4830,
			Level = GetForVersion(26, 24),
			DisplayIDs = { { 1816 } },
			AtlasMapFile = { "CL_BlackfathomDeepsC", "CL_BlackfathomDeepsEnt" },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 6901 }, -- Glowing Thresher Cape
				{ 2, 6904 }, -- Bite of Serra'kis
				{ 4, 6902 }, -- Bands of Serra'kis
			},
		},
		{
			-- BFDAkumai
			name = AL["Aku'mai"],
			npcID = 4829,
			Level = GetForVersion(28, 24),
			DisplayIDs = { { 2837 } },
			AtlasMapBossID = 10,
			AtlasMapFile = { "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsEnt" },
			[NORMAL_DIFF] = {
				{ 1, 6911 }, -- Moss Cinch
				{ 2, 6910 }, -- Leech Pants
				{ 3, 6909 }, -- Strike of the Hydra
			},
		},
		{
			name = AL["Velthelaxx the Defiler"],
			npcID = 62530,
			Level = 26,
			DisplayIDs = { { 2013 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58120 }, -- Cowl of Whispering Shadows
				{ 2, 58122 }, -- Bracers of Sinister Rites
				{ 3, 58123 }, -- Felhoof Sabatons
				{ 4, 58121 }, -- Totem of the Corrupted Current
			},
		},
		{
			-- BFDTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 1486 }, -- Tree Bark Jacket
				{ 2, 3416 }, -- Martyr's Chain
				{ 3, 1491 }, -- Ring of Precision
				{ 4, 3414 }, -- Crested Scepter
				{ 5, 1454 }, -- Axe of the Enforcer
				{ 6, 1481 }, -- Grimclaw
				{ 7, 2567 }, -- Evocator's Blade
				{ 8, 3413 }, -- Doomspike
				{ 9, 3417 }, -- Onyx Claymore
				{ 10, 3415 }, -- Staff of the Friar
				{ 11, 2271 }, -- Staff of the Blessed Seer
				{ 12, 2034 }, -- Scholarly Robes
			},
		},
	},
}

data["TheStockade"] = {
	name = C_Map.GetAreaInfo(717) .. LTNX,
	MapID = 717,
	InstanceID = 34,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "TheStockade",
	AtlasMapFile = "CL_TheStockade",
	AtlasMapFile_AL = "TheStockade",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 15, 24, 32 }, { 15, 23, 29 }),
	items = {
		{
			-- SWStTargorrtheDread
			name = AL["Targorr the Dread"],
			npcID = 1696,
			Level = 24,
			DisplayIDs = { { 517 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 80722 }, -- Dreadskull Pauldrons
				{ 2, 80721 }, -- Heavy Prison Cuffs
			},
		},
		{
			-- SWStKamDeepfury
			name = AL["Kam Deepfury"],
			npcID = 1666,
			Level = 27,
			DisplayIDs = { { 825 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 2280 }, -- Kam's Walking Stick
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80723 }, -- Nail on a Plank
			},
		},
		{
			-- SWStHamhock
			name = AL["Hamhock"],
			npcID = 1717,
			Level = 28,
			DisplayIDs = { { 3250 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 80725 }, -- Hamhock's Nose Ring
				{ 2, 80724 }, -- Cell Heater
			},
		},
		{
			-- SWStDextrenWard
			name = AL["Dextren Ward"],
			npcID = 1663,
			Level = 26,
			DisplayIDs = { { 2149 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 80726 }, -- Gravedigger Boots
				{ 2, 80728 }, -- Stormwind Guard Spear
				{ 3, 80727 }, -- Broken Bottle
			},
		},
		{
			-- SWStBazilThredd
			name = AL["Bazil Thredd"],
			npcID = 1716,
			Level = 29,
			DisplayIDs = { { 1621 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 80729 }, -- Standard Issue Tunic
				{ 2, 80730 }, -- Convict Moccasins
				{ 3, 80731 }, -- Runed Hookblade
			},
		},
		{
			-- SWStBruegalIronknuckle
			name = AL["Bruegal Ironknuckle"],
			npcID = 1720,
			Level = 26,
			DisplayIDs = { { 2142 } },
			AtlasMapBossID = 6,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 3228 }, -- Jimmied Handcuffs
				{ 2, 2941 }, -- Prison Shank
				{ 3, 2942 }, -- Iron Knuckles
			},
		},
		{
			-- SWStTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 1076 }, -- Defias Renegade Ring
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80796 }, -- Tattered Cloak of the Insurgency
			},
		},
	},
}

data["Gnomeregan"] = {
	name = C_Map.GetAreaInfo(721) .. LTNX,
	MapID = 721,
	InstanceID = 90,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Gnomeregan",
	AtlasMapFile = { "CL_Gnomeregan", "CL_GnomereganEnt" },
	AtlasMapFile_AL = { "Gnomeregan", "GnomereganEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 19, 29, 38 }, { 15, 25, 28 }),
	items = {
		{
			-- GnTechbot
			name = AL["Techbot"],
			npcID = 6231,
			Level = 26,
			DisplayIDs = { { 7288 } },
			[NORMAL_DIFF] = {
				{ 1, 9444 }, -- Techbot CPU Shell
			},
		},
		{
			-- GnGrubbis
			name = AL["Grubbis"],
			npcID = 7361,
			Level = GetForVersion(32, 28),
			DisplayIDs = { { 144378, AL["Grubbis"] }, { 14353, AL["Chomper"] } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 9445 }, -- Grubbis Paws
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80738 }, -- Basilisk Scale Boots
				{ 18, 80737 }, -- Irradiated Ring
				{ 19, 80739 }, -- Rockbiter
				{ 20, 910090 }, -- Basilisk Blaster
				{ 21, 910089 }, -- Chomper's Chunker
				{ 22, 910094 }, -- Grubbis's Eye on a Stick
			},
		},
		{
			-- GnViscousFallout
			name = AL["Viscous Fallout"],
			npcID = 7079,
			Level = GetForVersion(30, 28),
			DisplayIDs = { { 5497 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 9454 }, -- Acidic Walkers
				{ 2, 9453 }, -- Toxic Revenger
				{ 3, 9452 }, -- Hydrocane
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910092 }, -- Toxic Poker
				{ 18, 910103 }, -- Hydromancer Gemstones
			},
		},
		{
			-- GnElectrocutioner6000
			name = AL["Electrocutioner 6000"],
			npcID = 6235,
			Level = GetForVersion(32, 28),
			DisplayIDs = { { 6915 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 9447 }, -- Electrocutioner Lagnut
				{ 2, 9446 }, -- Electrocutioner Leg
				{ 4, 9448 }, -- Spidertank Oilrag
				{ 6, 6893 }, -- Workshop Key
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910093 }, -- Electrocutioner's Arm
				{ 18, 910117 }, -- Charged Servo
			},
		},
		{
			-- GnCrowdPummeler960
			name = AL["Crowd Pummeler 9-60"],
			npcID = 6229,
			Level = GetForVersion(32, 28),
			DisplayIDs = { { 6774 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 9449 }, -- Manual Crowd Pummeler
				{ 3, 9450 }, -- Gnomebot Operating Boots
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910011 }, -- Little Pummeler
				{ 18, 80740 }, -- Pummeler Gauntlet
				{ 19, 910118 }, -- Manual Crowd Pummeler's Punch-Card
				{ 20, 81275 }, -- Intact Pounder Mainframe
			},
		},
		{
			-- GnDIAmbassador
			name = AL["Dark Iron Ambassador"],
			npcID = 6228,
			Level = GetForVersion(33, 28),
			DisplayIDs = { { 6669 } },
			AtlasMapBossID = 7,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 9455 }, -- Emissary Cuffs
				{ 2, 9456 }, -- Glass Shooter
				{ 3, 9457 }, -- Royal Diplomatic Scepter
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 910097 }, -- Emissary Shooter
			},
		},
		{
			-- GnMekgineerThermaplugg
			name = AL["Mekgineer Thermaplugg"],
			npcID = 7800,
			Level = GetForVersion(34, 28),
			DisplayIDs = { { 6980 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 9492 }, -- Electromagnetic Gigaflux Reactivator
				{ 2, 9461 }, -- Charged Gear
				{ 3, 9458 }, -- Thermaplugg's Central Core
				{ 4, 9459 }, -- Thermaplugg's Left Arm
				{ 6, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 7, 910099 }, -- Thermaplugg's Lower Left Core
				{ 8, 40084, 41328 }, -- Schematic: Precision Jewelers Kit
				{ 16, 4415 }, -- Schematic: Craftsman's Monocle
				--{ 17, 4393 }, -- Craftsman's Monocle
				{ 17, 4413 }, -- Schematic: Discombobulator Ray
				--{ 20, 4388 }, -- Discombobulator Ray
				{ 18, 4411 }, -- Schematic: Flame Deflector
				--{ 23, 4376 }, -- Flame Deflector
				{ 19, 7742 }, -- Schematic: Gnomish Cloaking Device
				--{ 26, 4397 }, -- Gnomish Cloaking Device
				{ 20, 11828 }, -- Schematic: Pet Bombling
				--{ 29, 11825 }, -- Pet Bombling
			},
		},
		{
			-- GnTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 9508 }, -- Mechbuilder's Overalls
				{ 2, 9491 }, -- Hotshot Pilot's Gloves
				{ 3, 9509 }, -- Petrolspill Leggings
				{ 4, 9510 }, -- Caverndeep Trudgers
				{ 5, 9487 }, -- Hi-tech Supergun
				{ 6, 9485 }, -- Vibroblade
				{ 7, 9488 }, -- Oscillating Power Hammer
				{ 8, 9486 }, -- Supercharger Battle Axe
				{ 9, 9490 }, -- Gizmotron Megachopper
				{ 11, 9489 }, -- Gyromatic Icemaker
				{ 12, 11827 }, -- Schematic: Lil' Smoky
				--{ 15, 11826 }, -- Lil' Smoky
				{ 16, 9327 }, -- Security DELTA Data Access Card
				{ 18, 7191 }, -- Fused Wiring
				{ 19, 9308 }, -- Grime-Encrusted Object
				{ 20, 9326 }, -- Grime-Encrusted Ring
				{ 22, 9279 }, -- White Punch Card
				{ 23, 9280 }, -- Yellow Punch Card
				{ 24, 9282 }, -- Blue Punch Card
				{ 25, 9281 }, -- Red Punch Card
				{ 26, 9316 }, -- Prismatic Punch Card
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80804 }, -- Arcane Core
				{ 2, 80798 }, -- Charged Servo Arm
			},
		},
	},
}

data["RazorfenKraul"] = {
	name = C_Map.GetAreaInfo(491) .. LTNX,
	MapID = 491,
	InstanceID = 47,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "RazorfenKraul",
	AtlasMapFile = "CL_RazorfenKraul",
	AtlasMapFile_AL = "RazorfenKraul",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 25, 29, 38 }, { 17, 24, 27 }),
	items = {
		{
			-- RFKAggem
			name = AL["Aggem Thorncurse"],
			npcID = 4424,
			Level = GetForVersion(30, 26),
			DisplayIDs = { { 6097 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 6681 }, -- Thornspike
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80732 }, -- Boar Tamer Gloves
				{ 18, 80733 }, -- Cursed Thornblade
			},
		},
		{
			-- RFKDeathSpeakerJargba
			name = AL["Death Speaker Jargba"],
			npcID = 4428,
			Level = GetForVersion(30, 27),
			DisplayIDs = { { 4644 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 2816 }, -- Death Speaker Scepter
				{ 3, 6685 }, -- Death Speaker Mantle
				{ 4, 6682 }, -- Death Speaker Robes
			},
		},
		{
			-- RFKOverlordRamtusk
			name = AL["Overlord Ramtusk"],
			npcID = 4420,
			Level = GetForVersion(32, 27),
			DisplayIDs = { { 4652 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 6687 }, -- Corpsemaker
				{ 3, 6686 }, -- Tusken Helm
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80734 }, -- Quilguard Legguards
			},
		},
		{
			-- RFKRazorfenSpearhide
			name = AL["Razorfen Spearhide"],
			npcID = 4438,
			Level = GetForVersion({ 29, 30 }, 27),
			DisplayIDs = { { 6078 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 6679 }, -- Armor Piercer
			},
		},
		{
			-- RFKAgathelos
			name = AL["Agathelos the Raging"],
			npcID = 4422,
			Level = GetForVersion(33, 27),
			DisplayIDs = { { 2450 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 6691 }, -- Swinetusk Shank
				{ 3, 6690 }, -- Ferine Leggings
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80736 }, -- Rageboar Harness
				{ 18, 80735 }, -- Warded Boarleather Belt
				{ 19, 69170 }, -- Ivory Boar
			},
		},
		{
			-- RFKBlindHunter
			name = AL["Blind Hunter"],
			npcID = 4425,
			Level = GetForVersion(32, 27),
			DisplayIDs = { { 4735 } },
			AtlasMapBossID = 6,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 6695 }, -- Stygian Bone Amulet
				{ 2, 6697 }, -- Batwing Mantle
				{ 3, 6696 }, -- Nightstalker Bow
			},
		},
		{
			-- RFKCharlgaRazorflank
			name = AL["Charlga Razorflank"],
			npcID = 4421,
			Level = GetForVersion(33, 27),
			DisplayIDs = { { 4642 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 6693 }, -- Agamaggan's Clutch
				{ 2, 6694 }, -- Heart of Agamaggan
				{ 3, 6692 }, -- Pronged Reaver
				{ 16, 17008 }, -- Small Scroll
			},
		},
		{
			-- RFKEarthcallerHalmgar
			name = AL["Earthcaller Halmgar"],
			npcID = 4842,
			Level = GetForVersion(32, 27),
			DisplayIDs = { { 6102 } },
			AtlasMapBossID = 9,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 6689 }, -- Wind Spirit Staff
				{ 3, 6688 }, -- Whisperwind Headdress
			},
		},
		{
			name = AL["Rotthorn"],
			npcID = 62503,
			Level = 32,
			DisplayIDs = { { 1086 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 50800 }, -- Bramblethorn Girdle
				{ 2, 58090 }, -- Seed of Writhing Growth
				{ 3, 58091 }, -- Idol of the Thorned Grove
				{ 4, 58089 }, -- Thornlash Branch
			},
		},
		{
			-- RFKTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 2264 }, -- Mantle of Thieves
				{ 2, 1488 }, -- Avenger's Armor
				{ 3, 4438 }, -- Pugilist Bracers
				{ 4, 1978 }, -- Wolfclaw Gloves
				{ 5, 2039 }, -- Plains Ring
				{ 6, 1727 }, -- Sword of Decay
				{ 7, 776 }, -- Vendetta
				{ 8, 1976 }, -- Slaghammer
				{ 9, 1975 }, -- Pysan's Old Greatsword
				{ 10, 2549 }, -- Staff of the Shade
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80789 }, -- Sharpsight Eyepatch
			},
		},
	},
}

data["ScarletMonasteryGraveyard"] = {
	--name = C_Map.GetAreaInfo(796) .. LTNX,
	MapID = 796,
	InstanceID = 189,
	SubAreaIDs = { 21379, 24000, 23805 },
	--name = C_Map.GetAreaInfo(796).." - "..AL["Graveyard"],
	name = C_Map.GetAreaInfo(796).." - "..AL["Graveyard"] .. LTNX,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "ScarletMonastery",
	AtlasMapFile = { "CL_SMGraveyard", "CL_ScarletMonasteryEnt" },
	AtlasMapFile_AL = { "SMGraveyard", "SMEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 20, 26, 36 }, { 20, 30, 32 }),
	items = {
		-- Graveyard
		{
			-- SMVishas
			name = AL["Interrogator Vishas"],
			npcID = 3983,
			Level = 32,
			DisplayIDs = { { 2044 } },
			SubAreaID = 21379,
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 7682 }, -- Torturing Poker
				{ 3, 7683 }, -- Bloody Brass Knuckles
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80742 }, -- Searing Cowl
				{ 18, 80741 }, -- Torturer's Girdle
			},
		},
		{
			-- SMAzshir
			name = AL["Azshir the Sleepless"],
			npcID = 6490,
			Level = GetForVersion(33, 32),
			DisplayIDs = { { 5534 } },
			SubAreaID = 24000,
			AtlasMapBossID = "1'",
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 7709 }, -- Blighted Leggings
				{ 2, 7708 }, -- Necrotic Wand
				{ 3, 7731 }, -- Ghostshard Talisman
			},
		},
		{
			-- SMFallenChampion
			name = AL["Fallen Champion"],
			npcID = 6488,
			Level = GetForVersion(33, 32),
			DisplayIDs = { { 5230 } },
			specialType = "rare",
			AtlasMapBossID = "1'",
			[NORMAL_DIFF] = {
				{ 1, 7691 }, -- Embalmed Shroud
				{ 2, 7690 }, -- Ebon Vise
				{ 3, 7689 }, -- Morbid Dawn
			},
		},
		{
			-- SMIronspine
			name = AL["Ironspine"],
			npcID = 6489,
			Level = GetForVersion(33, 32),
			DisplayIDs = { { 5231 } },
			AtlasMapBossID = "1'",
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 7688 }, -- Ironspine's Ribcage
				{ 2, 7687 }, -- Ironspine's Fist
				{ 3, 7686 }, -- Ironspine's Eye
			},
		},
		{
			-- SMBloodmageThalnos
			name = AL["Bloodmage Thalnos"],
			npcID = 4543,
			Level = GetForVersion(33, 32),
			SubAreaID = 23805,
			DisplayIDs = { { 11396 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 7685 }, -- Orb of the Forgotten Seer
				{ 3, 7684 }, -- Bloodmage Mantle
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80743 }, -- Darkcaster Gloves
			},
		},
		{
			name = AL["Duke Dreadmoore"],
			npcID = 61972,
			Level = 32,
			DisplayIDs = { { 16607 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55389 }, -- Ghoulskin Treads
				{ 2, 55386 }, -- Harbinger Girdle
				{ 3, 55388 }, -- Slain Sentry's Ring
				{ 4, 55387 }, -- Introduction to the Dark Arts
			},
		},
		{
			-- SMGTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 5819 }, -- Sunblaze Coif
				{ 2, 7727 }, -- Watchman Pauldrons
				{ 3, 7728 }, -- Beguiler Robes
				{ 4, 7754 }, -- Harbinger Boots
				{ 5, 10332 }, -- Scarlet Boots
				{ 6, 2262 }, -- Mark of Kern
				{ 7, 7787 }, -- Resplendent Guardian
				{ 8, 7729 }, -- Chesterfall Musket
				{ 9, 7761 }, -- Steelclaw Reaver
				{ 10, 7752 }, -- Dreamslayer
				{ 11, 8226 }, -- The Butcher
				{ 12, 7786 }, -- Headsplitter
				{ 13, 7753 }, -- Bloodspiller
				{ 14, 7730 }, -- Cobalt Crusher
				{ 16, 10328 }, -- Scarlet Chestpiece
				{ 17, 10329 }, -- Scarlet Belt
				{ 18, 10330 }, -- Scarlet Leggings
				{ 19, 10331 }, -- Scarlet Gauntlets
				{ 20, 10333 }, -- Scarlet Wristguards
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80790 }, -- Attuned Shoulders
				{ 2, 80791 }, -- Robe of Divinity
				{ 3, 80792 }, -- Hushblade
				{ 4, 80794 }, -- Ironfist
				{ 5, 80799 }, -- Wand of Divine Justice
			},
		},
		{
			-- SMScorn
			name = AL["Scorn"],
			npcID = 14693,
			DisplayIDs = { { 16197 } },
			AtlasMapBossID = 1,
			ContentPhase = 6,
			specialType = "scourgeInvasion",
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 23169 }, -- Scorn's Icy Choker
				{ 2, 23170 }, -- The Frozen Clutch
				{ 3, 23168 }, -- Scorn's Focal Dagger
			},
		},
		KEYS,
	},
}

data["ScarletMonasteryLibrary"] = {
	--name = C_Map.GetAreaInfo(796) .. LTNX,
	MapID = 796,
	InstanceID = 189,
	SubAreaIDs = { 21426, 21444, 21420 },
	--name = C_Map.GetAreaInfo(796).." - "..AL["Library"] .. LTNX,
	name = C_Map.GetAreaInfo(796).." - "..AL["Library"] .. LTNX,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "ScarletMonastery",
	AtlasMapFile = { "CL_SMLibrary", "CL_ScarletMonasteryEnt" },
	AtlasMapFile_AL = { "SMLibrary", "SMEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 20, 29, 39 }, { 20, 33, 35 }),
	items = {
		-- Library
		{
			-- SMHoundmasterLoksey
			name = AL["Houndmaster Loksey"],
			npcID = 3974,
			Level = 34,
			SubAreaID = 21444,
			DisplayIDs = { { 2040 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 7710 }, -- Loksey's Training Stick
				{ 3, 7756 }, -- Dog Training Gloves
				{ 4, 3456 }, -- Dog Whistle
			},
		},
		{
			-- SMDoan
			name = AL["Arcanist Doan"],
			npcID = 6487,
			Level = GetForVersion(37, 34),
			SubAreaID = 21420,
			DisplayIDs = { { 5266 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 7714 }, -- Hypnotic Blade
				{ 2, 7713 }, -- Illusionary Rod
				{ 4, 7712 }, -- Mantle of Doan
				{ 5, 7711 }, -- Robe of Doan
			},
		},
		{
			name = AL["Brother Wystan"],
			npcID = 61983,
			Level = 36,
			DisplayIDs = { { 18689 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55472 }, -- Swiftstrike Kilt
				{ 2, 55473 }, -- Pendant of Scarlet Rage
				{ 3, 55470 }, -- Libram of Radiance
				{ 4, 55471 }, -- Wystan's Steel Fist
			},
		},
		{
			-- SMLTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 5819 }, -- Sunblaze Coif
				{ 2, 7755 }, -- Flintrock Shoulders
				{ 3, 7727 }, -- Watchman Pauldrons
				{ 4, 7728 }, -- Beguiler Robes
				{ 5, 7759 }, -- Archon Chestpiece
				{ 6, 7760 }, -- Warchief Kilt
				{ 7, 7754 }, -- Harbinger Boots
				{ 8, 10332 }, -- Scarlet Boots
				{ 9, 1992 }, -- Swampchill Fetish
				{ 10, 2262 }, -- Mark of Kern
				{ 11, 7787 }, -- Resplendent Guardian
				{ 12, 7729 }, -- Chesterfall Musket
				{ 13, 7761 }, -- Steelclaw Reaver
				{ 14, 7752 }, -- Dreamslayer
				{ 15, 8226 }, -- The Butcher
				{ 16, 7786 }, -- Headsplitter
				{ 17, 5756 }, -- Sliverblade
				{ 18, 7736 }, -- Fight Club
				{ 19, 8225 }, -- Tainted Pierce
				{ 20, 7753 }, -- Bloodspiller
				{ 21, 7730 }, -- Cobalt Crusher
				{ 22, 7758 }, -- Ruthless Shiv
				{ 23, 7757 }, -- Windweaver Staff
			},
		},
		{
			name = AL["Doan's Strongbox"],
			ExtraList = true,
			AtlasMapBossID = "1'",
			[NORMAL_DIFF] = {
				{ 1, 7146 }, -- The Scarlet Key
			},
		},
		KEYS,
	},
}

data["ScarletMonasteryArmory"] = {
	MapID = 796,
	InstanceID = 189,
	SubAreaIDs = { 21460, 21455, 21448, 21457 },
	name = C_Map.GetAreaInfo(796).." - "..AL["Armory"],
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "ScarletMonastery",
	AtlasMapFile = { "CL_SMArmory", "CL_ScarletMonasteryEnt" },
	AtlasMapFile_AL = { "SMArmory", "SMEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 20, 32, 42 }, { 20, 35, 37 }),
	items = {
		-- Armory
		{
			-- SMHerod
			name = AL["Herod"],
			npcID = 3975,
			Level = GetForVersion(40, 37),
			SubAreaID = 21448,
			DisplayIDs = { { 2041 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 7719 }, -- Raging Berserker's Helm
				{ 2, 7718 }, -- Herod's Shoulder
				{ 3, 10330 }, -- Scarlet Leggings
				{ 4, 7717 }, -- Ravager
			},
		},
		{
			name = AL["Armory Quartermaster Daghelm"],
			npcID = 61982,
			Level = 38,
			DisplayIDs = { { 18683 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55475 }, -- Cuffs of Evocation
				{ 2, 55476 }, -- Treads of Renewal
				{ 3, 55477 }, -- Loop of Focused Magic
				{ 4, 55474 }, -- Balanced Razor Shivs
			},
		},
		{
			-- SMATrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 5819 }, -- Sunblaze Coif
				{ 2, 7755 }, -- Flintrock Shoulders
				{ 3, 7727 }, -- Watchman Pauldrons
				{ 4, 7728 }, -- Beguiler Robes
				{ 5, 7759 }, -- Archon Chestpiece
				{ 6, 7754 }, -- Harbinger Boots
				{ 7, 10332 }, -- Scarlet Boots
				{ 8, 1992 }, -- Swampchill Fetish
				{ 9, 2262 }, -- Mark of Kern
				{ 10, 7787 }, -- Resplendent Guardian
				{ 11, 7729 }, -- Chesterfall Musket
				{ 12, 7761 }, -- Steelclaw Reaver
				{ 13, 7752 }, -- Dreamslayer
				{ 14, 8226 }, -- The Butcher
				{ 15, 7786 }, -- Headsplitter
				{ 16, 5756 }, -- Sliverblade
				{ 17, 7736 }, -- Fight Club
				{ 18, 8225 }, -- Tainted Pierce
				{ 19, 7753 }, -- Bloodspiller
				{ 20, 7730 }, -- Cobalt Crusher
				{ 21, 7757 }, -- Windweaver Staff
				{ 23, 10333 }, -- Scarlet Wristguards
				{ 24, 10329 }, -- Scarlet Belt
				{ 26, 23192 }, -- Tabard of the Scarlet Crusade
				{ 29, 7758 }, -- Ruthless Shiv
				{ 30, 7760 }, -- Warchief Kilt
			},
		},
		KEYS,
	},
}

data["ScarletMonasteryCathedral"] = {
	MapID = 796,
	InstanceID = 189,
	SubAreaIDs = { 21401, 21410 },
	name = C_Map.GetAreaInfo(796).." - "..AL["Cathedral"],
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "ScarletMonastery",
	AtlasMapFile = { "CL_SMCathedral", "CL_ScarletMonasteryEnt" },
	AtlasMapFile_AL = { "SMCathedral", "SMEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 20, 35, 45 }, { 20, 36, 40 }),
	items = {
		-- Cathedral
		{
			-- SMFairbanks
			name = AL["High Inquisitor Fairbanks"],
			npcID = 4542,
			Level = 40,
			DisplayIDs = { { 2605 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 19507 }, -- Inquisitor's Shawl
				{ 2, 19508 }, -- Branded Leather Bracers
				{ 3, 19509 }, -- Dusty Mail Boots
			},
		},
		{
			-- SMMograine
			name = AL["Scarlet Commander Mograine"],
			npcID = 3976,
			Level = GetForVersion(42, 40),
			DisplayIDs = { { 2042 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 7724 }, -- Gauntlets of Divinity
				{ 2, 10330 }, -- Scarlet Leggings
				{ 3, 7726 }, -- Aegis of the Scarlet Commander
				{ 4, 7723 }, -- Mograine's Might
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 51804 }, -- Libram of the Resolute
			},
		},
		{
			-- SMWhitemane
			name = AL["High Inquisitor Whitemane"],
			npcID = 3977,
			Level = GetForVersion(42, 40),
			DisplayIDs = { { 2043 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 7720 }, -- Whitemane's Chapeau
				{ 2, 7722 }, -- Triune Amulet
				{ 3, 7721 }, -- Hand of Righteousness
				{ 17, 7495 }, -- Captain's Buckler (off hand, shield)
				{ 18, 8157 }, -- Jouster's Chestplate (chest, plate)
			},
		},
		{
			-- SMCTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 5819 }, -- Sunblaze Coif
				{ 2, 7755 }, -- Flintrock Shoulders
				{ 3, 7727 }, -- Watchman Pauldrons
				{ 4, 7728 }, -- Beguiler Robes
				{ 5, 7759 }, -- Archon Chestpiece
				{ 6, 7760 }, -- Warchief Kilt
				{ 7, 7754 }, -- Harbinger Boots
				{ 8, 10332 }, -- Scarlet Boots
				{ 9, 1992 }, -- Swampchill Fetish
				{ 10, 2262 }, -- Mark of Kern
				{ 11, 7787 }, -- Resplendent Guardian
				{ 12, 7729 }, -- Chesterfall Musket
				{ 13, 7761 }, -- Steelclaw Reaver
				{ 14, 7752 }, -- Dreamslayer
				{ 15, 8226 }, -- The Butcher
				{ 16, 7786 }, -- Headsplitter
				{ 17, 5756 }, -- Sliverblade
				{ 18, 7736 }, -- Fight Club
				{ 19, 8225 }, -- Tainted Pierce
				{ 20, 7753 }, -- Bloodspiller
				{ 21, 7730 }, -- Cobalt Crusher
				{ 22, 7758 }, -- Ruthless Shiv
				{ 23, 7757 }, -- Windweaver Staff
				{ 25, 10328 }, -- Scarlet Chestpiece
				{ 26, 10331 }, -- Scarlet Gauntlets
				{ 27, 10329 }, -- Scarlet Belt
			},
		},
		{
			-- Quest Rewards
			name = AL["Quest Rewards - Alliance Only"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 6829 }, -- Sword of Serenity (one-hand, sword)
				{ 2, 6830 }, -- Bonebiter (two-hand, axe)
				{ 3, 6831 }, -- Black Menace (one-hand, dagger)
				{ 4, 11262 }, -- Orb of Lorica (held in off-hand)
			},
		},
		KEYS,
	},
}

data["RazorfenDowns"] = {
	MapID = 722,
	InstanceID = 129,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "RazorfenDowns",
	AtlasMapFile = "CL_RazorfenDowns",
	AtlasMapFile_AL = "RazorfenDowns",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 35, 37, 46 }, { 25, 34, 37 }),
	items = {
		{
			-- RFDTutenkash
			name = AL["Tuten'kash"],
			npcID = 7355,
			Level = GetForVersion(40, 37),
			DisplayIDs = { { 7845 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 10776 }, -- Silky Spider Cape
				{ 2, 10775 }, -- Carapace of Tuten'kash
				{ 3, 10777 }, -- Arachnid Gloves
			},
		},
		{
			-- RFDMordreshFireEye
			name = AL["Mordresh Fire Eye"],
			npcID = 7357,
			Level = GetForVersion(39, 37),
			DisplayIDs = { { 8055 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 10769 }, -- Glowing Eye of Mordresh
				{ 2, 10771 }, -- Deathmage Sash
				{ 3, 10770 }, -- Mordresh's Lifeless Skull
			},
		},
		{
			-- RFDGlutton
			name = AL["Glutton"],
			npcID = 8567,
			Level = GetForVersion(40, 37),
			DisplayIDs = { { 7864 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 10774 }, -- Fleshhide Shoulders
				{ 3, 10772 }, -- Glutton's Cleaver
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80745 }, -- Abomination Crossbow
			},
		},
		{
			-- RFDRagglesnout
			name = AL["Ragglesnout"],
			npcID = 7354,
			Level = GetForVersion(40, 37),
			DisplayIDs = { { 11382 } },
			AtlasMapBossID = 5,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 10768 }, -- Boar Champion's Belt
				{ 2, 10767 }, -- Savage Boar's Guard
				{ 3, 10758 }, -- X'caliboar
			},
		},
		{
			-- RFDAmnennar
			name = AL["Amnennar the Coldbringer"],
			npcID = 7358,
			Level = GetForVersion(41, 37),
			DisplayIDs = { { 7971 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 10763 }, -- Icemetal Barbute
				{ 2, 10762 }, -- Robes of the Lich
				{ 3, 10764 }, -- Deathchill Armor
				{ 4, 10761 }, -- Coldrage Dagger
				{ 6, 10765 }, -- Bonefingers
			},
		},
		{
			-- RFDPlaguemaw
			name = AL["Plaguemaw the Rotting"],
			npcID = 7356,
			Level = GetForVersion(40, 37),
			DisplayIDs = { { 6124 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 10766 }, -- Plaguerot Sprig
				{ 3, 10760 }, -- Swine Fists
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80744 }, -- Plaguemaw's Staff of Rotting
			},
		},
		{
			name = AL["Death Prophet Rakameg"],
			npcID = 62679,
			Level = 39,
			DisplayIDs = { { 6098 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58173 }, -- Thorngorged Fleshgloves
				{ 2, 58175 }, -- Blood-etched Fetish
				{ 3, 58174 }, -- Totem of the Rotten Roots
				{ 4, 58172 }, -- Thornspine
			},
		},
		{
			-- RFDTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 10574 }, -- Corpseshroud
				{ 2, 10581 }, -- Death's Head Vestment
				{ 3, 10583 }, -- Quillward Harness
				{ 4, 10584 }, -- Stormgale Fists
				{ 5, 10578 }, -- Thoughtcast Boots
				{ 6, 10582 }, -- Briar Tredders
				{ 7, 10572 }, -- Freezing Shard
				{ 8, 10567 }, -- Quillshooter
				{ 9, 10571 }, -- Ebony Boneclub
				{ 10, 10570 }, -- Manslayer
				{ 11, 10573 }, -- Boneslasher
			},
		},
		{
			-- RFDLadyF
			name = AL["Lady Falther'ess"],
			npcID = 14686,
			DisplayIDs = { { 10698 } },
			AtlasMapBossID = 2,
			ContentPhase = 6,
			specialType = "scourgeInvasion",
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 23178 }, -- Mantle of Lady Falther'ess
				{ 2, 23177 }, -- Lady Falther'ess' Finger
			},
		},
		{
			-- RFDHenryStern
			name = AL["Henry Stern"],
			npcID = 8696,
			DisplayIDs = { { 8029 } },
			AtlasMapBossID = 2,
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 3826 }, -- Mighty Troll's Blood Potion
				{ 2, 10841 }, -- Goldthorn Tea
			},
		},
	},
}

data["Uldaman"] = {
	MapID = 1337, -- just no...
	InstanceID = 70,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Uldaman",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	AtlasMapFile = { "CL_Uldaman", "CL_UldamanEnt" },
	AtlasMapFile_AL = { "Uldaman", "UldamanEnt" },
	LevelRange = GetForVersion({ 30, 41, 51 }, { 30, 36, 40 }),
	items = {
		{
			-- UldEric
			name = AL["Eric \"The Swift\""],
			npcID = 6907,
			Level = GetForVersion(40, 39),
			DisplayIDs = { { 5708 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 9394 }, -- Horned Viking Helmet
				{ 3, 9398 }, -- Worn Running Boots
				{ 5, 2459 }, -- Swiftness Potion
			},
		},
		{
			-- UldBaelog
			name = AL["Baelog"],
			npcID = 6906,
			Level = GetForVersion(41, 39),
			DisplayIDs = { { 5710 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 9401 }, -- Nordic Longshank
				{ 3, 9399 }, -- Precision Arrow
				{ 5, 9400 }, -- Baelog's Shortbow
			},
		},
		{
			-- UldOlaf
			name = AL["Olaf"],
			npcID = 6908,
			Level = GetForVersion(40, 39),
			DisplayIDs = { { 5709 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 9404 }, -- Olaf's All Purpose Shield
				{ 3, 9403 }, -- Battered Viking Shield
				{ 4, 1177 }, -- Oil of Olaf
			},
		},
		{
			-- UldRevelosh
			name = AL["Revelosh"],
			npcID = 6910,
			Level = GetForVersion(40, 39),
			DisplayIDs = { { 5945 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 9389 }, -- Revelosh's Spaulders
				{ 2, 9388 }, -- Revelosh's Armguards
				{ 3, 9390 }, -- Revelosh's Gloves
				{ 4, 9387 }, -- Revelosh's Boots
				{ 6, 7741 }, -- The Shaft of Tsol
			},
		},
		{
			-- UldIronaya
			name = AL["Ironaya"],
			npcID = 7228,
			Level = GetForVersion(40, 39),
			DisplayIDs = { { 6089 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 9409 }, -- Ironaya's Bracers
				{ 2, 9407 }, -- Stoneweaver Leggings
				{ 3, 9408 }, -- Ironshod Bludgeon
			},
		},
		{
			-- UldObsidianSentinel
			name = AL["Obsidian Sentinel"],
			npcID = 7023,
			Level = GetForVersion(42, 40),
			DisplayIDs = { { 5285 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 8053 }, -- Obsidian Power Source
			},
		},
		{
			-- UldAncientStoneKeeper
			name = AL["Ancient Stone Keeper"],
			npcID = 7206,
			Level = GetForVersion(44, 40),
			DisplayIDs = { { 10798 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 9410 }, -- Cragfists
				{ 3, 9411 }, -- Rockshard Pauldrons
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80746 }, -- Rockshard Guard
			},
		},
		{
			-- UldGalgannFirehammer
			name = AL["Galgann Firehammer"],
			npcID = 7291,
			Level = GetForVersion(45, 40),
			DisplayIDs = { { 6059 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 11310 }, -- Flameseer Mantle
				{ 2, 9412 }, -- Galgann's Fireblaster
				{ 4, 11311 }, -- Emberscale Cape
				{ 5, 9419 }, -- Galgann's Firehammer
			},
		},
		{
			-- UldGrimlok
			name = AL["Grimlok"],
			npcID = 4854,
			Level = GetForVersion(45, 40),
			DisplayIDs = { { 11165 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 9415 }, -- Grimlok's Tribal Vestments
				{ 2, 9416 }, -- Grimlok's Charge
				{ 4, 9414 }, -- Oilskin Leggings
				{ 16, 7670 }, -- Shattered Necklace Sapphire
			},
		},
		{
			-- UldArchaedas
			name = AL["Archaedas"],
			npcID = 2748,
			Level = GetForVersion(47, 40),
			DisplayIDs = { { 5988 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 11118 }, -- Archaedic Stone
				{ 2, 9413 }, -- The Rockpounder
				{ 3, 9418 }, -- Stoneslayer
			},
		},
		{
			-- UldTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 9431 }, -- Papal Fez
				{ 2, 9429 }, -- Miner's Hat of the Deep
				{ 3, 9420 }, -- Adventurer's Pith Helmet
				{ 4, 9430 }, -- Spaulders of a Lost Age
				{ 5, 9397 }, -- Energy Cloak
				{ 6, 9406 }, -- Spirewind Fetter
				{ 7, 9428 }, -- Unearthed Bands
				{ 8, 9432 }, -- Skullplate Bracers
				{ 9, 9396 }, -- Legguards of the Vault
				{ 10, 9393 }, -- Beacon of Hope
				{ 12, 7666 }, -- Shattered Necklace
				--{ 13, 7673 }, -- Talvash's Enhancing Necklace
				{ 16, 9381 }, -- Earthen Rod
				{ 17, 9426 }, -- Monolithic Bow
				{ 18, 9422 }, -- Shadowforge Bushmaster
				{ 19, 9465 }, -- Digmaster 5000
				{ 20, 9384 }, -- Stonevault Shiv
				{ 21, 9386 }, -- Excavator's Brand
				{ 22, 9427 }, -- Stonevault Bonebreaker
				{ 23, 9392 }, -- Annealed Blade
				{ 24, 9424 }, -- Ginn-su Sword
				{ 25, 9383 }, -- Obsidian Cleaver
				{ 26, 9425 }, -- Pendulum of Doom
				{ 27, 9423 }, -- The Jackhammer
				{ 28, 9391 }, -- The Shoveler
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80810 }, -- Lost Defender's Helmet
			},
		},
		{
			-- UldBaelogsChest
			name = AL["Baelog's Chest"],
			ExtraList = true,
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 7740 }, -- Gni'kiv Medallion
			},
		},
		{
			-- UldConspicuousUrn
			name = AL["Conspicuous Urn"],
			ExtraList = true,
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 7671 }, -- Shattered Necklace Topaz
			},
		},
		{
			-- UldShadowforgeCache
			name = AL["Shadowforge Cache"],
			ExtraList = true,
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 7669 }, -- Shattered Necklace Ruby
			},
		},
		{
			-- UldTabletofWill
			name = AL["Tablet of Will"],
			ExtraList = true,
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 5824 }, -- Tablet of Will
			},
		},
	},
}

data["Zul'Farrak"] = {
	MapID = 1176,
	InstanceID = 209,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Zul'Farrak",
	AtlasMapFile = "CL_ZulFarrak",
	AtlasMapFile_AL = "ZulFarrak",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 39, 44, 54 }, { 35, 42, 46 }),
	items = {
		{
			-- ZFAntusul
			name = AL["Antu'sul"],
			npcID = 8127,
			Level = GetForVersion(48, 46),
			DisplayIDs = { { 7353 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 9640 }, -- Vice Grips
				{ 2, 9641 }, -- Lifeblood Amulet
				{ 3, 9639 }, -- The Hand of Antu'sul
				{ 5, 9379 }, -- Sang'thraze the Deflector
			},
		},
		{
			-- ZFThekatheMartyr
			name = AL["Theka the Martyr"],
			npcID = 7272,
			Level = GetForVersion({ 45, 46 }, 46),
			DisplayIDs = { { 6696 } },
			AtlasMapBossID = 2,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 10660 }, -- First Mosh'aru Tablet
			},
		},
		{
			-- ZFSandarrDunereaver
			name = AL["Sandarr Dunereaver"],
			npcID = 10080,
			Level = 45,
			DisplayIDs = { { 9291 } },
			IgnoreAsSource = true,
			--AtlasMapBossID = 2,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 9523, [ATLASLOOTJOURNAL_IT_AMOUNT1] = "2-4" }, -- First Mosh'aru Tablet
			},
		},
		{
			-- ZFWitchDoctorZumrah
			name = AL["Witch Doctor Zum'rah"],
			npcID = 7271,
			Level = 46,
			DisplayIDs = { { 6434 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 18082 }, -- Zum'rah's Vexing Cane
				{ 2, 18083 }, -- Jumanza Grips
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 51803 }, -- Totem of the Endless Flicker
			},
		},
		{
			-- ZFNekrumGutchewer
			name = AL["Nekrum Gutchewer"],
			npcID = 7796,
			Level = GetForVersion({ 45, 46 }, 45),
			DisplayIDs = { { 6690 } },
			AtlasMapBossID = 4,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 9471 }, -- Nekrum's Medallion
			},
		},
		{
			-- ZFSezzziz
			name = AL["Shadowpriest Sezz'ziz"],
			npcID = 7275,
			Level = GetForVersion(47, 46),
			DisplayIDs = { { 6441 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 9470 }, -- Bad Mojo Mask
				{ 2, 9473 }, -- Jinxed Hoodoo Skin
				{ 3, 9474 }, -- Jinxed Hoodoo Kilt
				{ 4, 9475 }, -- Diabolic Skiver
			},
		},
		{
			-- ZFDustwraith
			name = AL["Dustwraith"],
			npcID = 10081,
			Level = GetForVersion(47, 46),
			DisplayIDs = { { 9292 } },
			AtlasMapBossID = 4,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 12471 }, -- Desertwalker Cane
			},
		},
		{
			-- ZFSandfury
			name = AL["Sandfury Executioner"],
			npcID = 7274,
			Level = 46,
			DisplayIDs = { { 6440 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 8444 }, -- Executioner's Key
			},
		},
		{
			-- ZFSergeantBly
			name = AL["Sergeant Bly"],
			npcID = 7604,
			Level = 45,
			DisplayIDs = { { 6433 } },
			AtlasMapBossID = 5,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 8548 }, -- Divino-matic Rod
			},
		},
		{
			-- ZFHydromancerVelratha
			name = AL["Hydromancer Velratha"],
			npcID = 7795,
			Level = 46,
			DisplayIDs = { { 6685 } },
			AtlasMapBossID = 6,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 9234 }, -- Tiara of the Deep
				{ 2, 10661 }, -- Second Mosh'aru Tablet
			},
		},
		{
			-- ZFGahzrilla
			name = AL["Gahz'rilla"],
			npcID = 7273,
			Level = 46,
			DisplayIDs = { { 7271 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 9469 }, -- Gahz'rilla Scale Armor
				{ 3, 9467 }, -- Gahz'rilla Fang
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80747 }, -- Electrified Gloves
			},
		},
		{
			-- ZFChiefUkorzSandscalp
			name = AL["Chief Ukorz Sandscalp"],
			npcID = 7267,
			Level = GetForVersion(48, 46),
			DisplayIDs = { { 6439 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 9479 }, -- Embrace of the Lycan
				{ 2, 9476 }, -- Big Bad Pauldrons
				{ 3, 9478 }, -- Ripsaw
				{ 4, 9477 }, -- The Chief's Enforcer
				{ 6, 11086 }, -- Jang'thraze the Protector
			},
		},
		{
			-- ZFZerillis
			name = AL["Zerillis"],
			npcID = 10082,
			Level = 45,
			DisplayIDs = { { 9293 } },
			AtlasMapBossID = 8,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 12470 }, -- Sandstalker Ankleguards
			},
		},
		{
			name = AL["Zel'jeb the Ancient"],
			npcID = 62495,
			Level = 46,
			DisplayIDs = { { 8390 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58118 }, -- Sash of Ritual Scars
				{ 2, 58119 }, -- Bracers of the Bloodbound
				{ 3, 58117 }, -- Staff of the Bloodbound
				{ 4, 58116 }, -- Bloodstained Fangblade
			},
		},
		{
			name = AL["Champion Razjal the Quick"],
			npcID = 62498,
			Level = 46,
			DisplayIDs = { { 18808 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58092 }, -- Champion's Sandhelm
				{ 2, 58095 }, -- Talisman of the Sandborn
				{ 3, 58093 }, -- Libram of the Farraki Zealot
				{ 4, 58094 }, -- Gilded Blade of Razjal
			},
		},
		{
			-- ZFTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 9512 }, -- Blackmetal Cape
				{ 2, 9484 }, -- Spellshock Leggings
				{ 3, 862 }, -- Runed Ring
				{ 4, 6440 }, -- Brainlash
				{ 5, 9483 }, -- Flaming Incinerator
				{ 6, 2040 }, -- Troll Protector
				{ 7, 5616 }, -- Gutwrencher
				{ 8, 9511 }, -- Bloodletter Scalpel
				{ 9, 9481 }, -- The Minotaur
				{ 10, 9480 }, -- Eyegouger
				{ 11, 9482 }, -- Witch Doctor's Cane
				{ 13, 9243 }, -- Shriveled Heart
			},
		},
	},
}

data["Maraudon"] = {
	MapID = 2100,
	InstanceID = 349,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Maraudon",
	AtlasMapFile = { "CL_Maraudon", "CL_MaraudonEnt" },
	AtlasMapFile_AL = { "Maraudon", "MaraudonEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 25, 46, 55 }, { 30, 43, 48 }),
	items = {
		{
			-- MaraKhanVeng
			name = AL["Veng"],
			npcID = 13738,
			Level = 47,
			DisplayIDs = { { 9418 } },
			AtlasMapBossID = 1,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 17765 }, -- Gem of the Fifth Khan
			},
		},
		{
			-- MaraNoxxion
			name = AL["Noxxion"],
			npcID = 13282,
			Level = GetForVersion(48, 46),
			DisplayIDs = { { 11172 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 17746 }, -- Noxxion's Shackles
				{ 2, 17744 }, -- Heart of Noxxion
				{ 3, 17745 }, -- Noxious Shooter
			},
		},
		{
			-- MaraRazorlash
			name = AL["Razorlash"],
			npcID = 12258,
			Level = GetForVersion(48, 46),
			DisplayIDs = { { 12389 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 17749 }, -- Phytoskin Spaulders
				{ 2, 17748 }, -- Vinerot Sandals
				{ 4, 17750 }, -- Chloromesh Girdle
				{ 5, 17751 }, -- Brusslehide Leggings
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 51802 }, -- Idol of Evergrowth
			},
		},
		{
			-- MaraKhanMaraudos
			name = AL["Maraudos"],
			npcID = 13739,
			Level = 45,
			DisplayIDs = { { 9441 } },
			AtlasMapBossID = 4,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 17764 }, -- Gem of the Fourth Khan
			},
		},
		{
			-- MaraLordVyletongue
			name = AL["Lord Vyletongue"],
			npcID = 12236,
			Level = GetForVersion(47, 44),
			DisplayIDs = { { 12334 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 17755 }, -- Satyrmane Sash
				{ 2, 17754 }, -- Infernal Trickster Leggings
				{ 3, 17752 }, -- Satyr's Lash
			},
		},
		{
			-- MaraMeshlok
			name = AL["Meshlok the Harvester"],
			npcID = 12237,
			Level = 48,
			DisplayIDs = { { 9014 } },
			AtlasMapBossID = 6,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 17767 }, -- Bloomsprout Headpiece
				{ 2, 17741 }, -- Nature's Embrace
				{ 3, 17742 }, -- Fungus Shroud Armor
			},
		},
		{
			-- MaraCelebras
			name = AL["Celebras the Cursed"],
			npcID = 12225,
			Level = GetForVersion(49, 46),
			DisplayIDs = { { 12350 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 17740 }, -- Soothsayer's Headdress
				{ 2, 17739 }, -- Grovekeeper's Drape
				{ 3, 17738 }, -- Claw of Celebras
				{ 17, 14448 }, -- Highborne Bracelets
			},
		},
		{
			-- MaraLandslide
			name = AL["Landslide"],
			npcID = 12203,
			Level = GetForVersion(50, 48),
			DisplayIDs = { { 12293 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 17734 }, -- Helm of the Mountain
				{ 2, 17736 }, -- Rockgrip Gauntlets
				{ 3, 17737 }, -- Cloud Stone
				{ 4, 17943 }, -- Fist of Stone
				{ 17, 15642 }, -- Ironhide Greaves
				{ 18, 14666 }, -- Keeper's Gloves
				{ 19, 14960 }, -- High Chief's Belt
				{ 20, 14794 }, -- Protector Ankleguards
			},
		},
		{
			-- MaraTinkererGizlock
			name = AL["Tinkerer Gizlock"],
			npcID = 13601,
			Level = GetForVersion(50, 48),
			DisplayIDs = { { 7125 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 17718 }, -- Gizlock's Hypertech Buckler
				{ 2, 17717 }, -- Megashot Rifle
				{ 3, 17719 }, -- Inventor's Focal Sword
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 51809, 60099 }, -- Schematic: Hypertech Essentials
				{ 18, 40083, 41327 }, -- Schematic: Jewelry Scope
			},
		},
		{
			-- MaraRotgrip
			name = AL["Rotgrip"],
			npcID = 13596,
			Level = GetForVersion(50, 48),
			DisplayIDs = { { 13589 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 17732 }, -- Rotgrip Mantle
				{ 2, 17728 }, -- Albino Crocscale Boots
				{ 3, 17730 }, -- Gatorbite Axe
				{ 17, 14948 }, -- Bloodforged Chestpiece
				{ 18, 15637 }, -- Formidable Legguards
			},
		},
		{
			-- MaraPrincessTheradras
			name = AL["Princess Theradras"],
			npcID = 12201,
			Level = GetForVersion(51, 48),
			DisplayIDs = { { 12292 } },
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 17780 }, -- Blade of Eternal Darkness
				{ 3, 17715 }, -- Eye of Theradras
				{ 4, 17707 }, -- Gemshard Heart
				{ 5, 17714 }, -- Bracers of the Stone Princess
				{ 6, 17711 }, -- Elemental Rockridge Leggings
				{ 7, 17713 }, -- Blackstone Ring
				{ 8, 17710 }, -- Charstone Dirk
				{ 9, 17766 }, -- Princess Theradras' Scepter
				{ 17, 14922 }, -- Lofty Sabatons
				{ 18, 14904 }, -- Brutish Breastplate
			},
		},
		{
			-- MaraQuest
			name = AL["Quest Rewards"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 17705 }, -- Thrash Blade
				{ 2, 17743 }, -- Resurgence Rod
				{ 3, 17753 }, -- Verdant Keeper's Aim
				{ 4, 17772 }, -- Zealous Shadowshard Pendant
				{ 5, 17773 }, -- Prodigious Shadowshard Pendant
				{ 6, 17768 }, -- Woodseed Hoop
				{ 7, 17770 }, -- Branchclaw Gauntlets
				{ 8, 17778 }, -- Sagebrush Girdle
				{ 9, 17775 }, -- Acumen Robes
				{ 10, 17776 }, -- Sprightring Helm
				{ 11, 17777 }, -- Relentless Chain
				{ 12, 17779 }, -- Hulkstone Pauldrons
				{ 13, 17774 }, -- Mark of the Chosen
			},
		},
		{
			-- MaraNamelesProphet
			name = AL["The Nameless Prophet"],
			npcID = 13718,
			DisplayIDs = { { 9426 } },
			AtlasMapFile = "CL_MaraudonEnt",
			AtlasMapFile_AL = "MaraudonEnt",
			AtlasMapBossID = "*A",
			ExtraList = true,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 17757 }, -- Amulet of Spirits
			},
		},
		{
			-- MaraKhanKolk
			name = AL["Kolk"],
			npcID = 13742,
			DisplayIDs = { { 4860 } },
			AtlasMapFile = "CL_MaraudonEnt",
			AtlasMapFile_AL = "MaraudonEnt",
			AtlasMapBossID = "*1",
			ExtraList = true,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 17761 }, -- Gem of the First Khan
			},
		},
		{
			-- MaraKhanGelk
			name = AL["Gelk"],
			npcID = 13741,
			DisplayIDs = { { 9427 } },
			AtlasMapFile = "CL_MaraudonEnt",
			AtlasMapFile_AL = "MaraudonEnt",
			AtlasMapBossID = "*2",
			ExtraList = true,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 17762 }, -- Gem of the Second Khan
			},
		},
		{
			-- MaraKhanMagra
			name = AL["Magra"],
			npcID = 13740,
			DisplayIDs = { { 9433 } },
			AtlasMapFile = "CL_MaraudonEnt",
			AtlasMapFile_AL = "MaraudonEnt",
			AtlasMapBossID = "*3",
			ExtraList = true,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 17763 }, -- Gem of the Third Khan
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 80755 }, -- Befouled Handwraps
				{ 2, 80756 }, -- Vinebound Headband
				{ 3, 80754 }, -- Earthsong Treaders
				{ 4, 80753 }, -- Vileplate Pauldrons
				{ 5, 80749 }, -- Pysan's Lost Girdle
				{ 6, 80752 }, -- Cape of Unbridled Growth
				{ 7, 62008 }, -- Thornpod
				{ 8, 80751 }, -- Thornclad Warhammer
				{ 9, 80750 }, -- Thornfist
				{ 10, 80748 }, -- Corrupter's Focus
				{ 16, 60780, 65022 }, -- Pattern: Breastplate of the Earth
			},
		},
	},
}

data["TheTempleOfAtal'Hakkar"] = {
	MapID = 1477,
	InstanceID = 109,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "TheTempleOfAtal'Hakkar",
	AtlasMapFile = { "CL_TheSunkenTemple", "CL_TheSunkenTempleEnt" },
	AtlasMapFile_AL = { "TheSunkenTemple", "TheSunkenTempleEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 35, 50, 60 }, { 35, 47, 50 }),
	items = {
		{
			-- STBalconyMinibosses
			name = AL["Balcony Minibosses"],
			npcID = { 5716, 5712, 5717, 5714, 5715, 5713 },
			Level = GetForVersion({ 51, 52 }, { 459, 50 }),
			DisplayIDs = { { 6701 }, { 6699 }, { 6707 }, { 6700 }, { 6702 }, { 6698 } },
			AtlasMapBossID = "C",
			[NORMAL_DIFF] = {
				{ 1, 10783 }, -- Atal'ai Spaulders
				{ 2, 10784 }, -- Atal'ai Breastplate
				{ 3, 10787 }, -- Atal'ai Gloves
				{ 5, 10788 }, -- Atal'ai Girdle
				{ 6, 10785 }, -- Atal'ai Leggings
				{ 7, 10786 }, -- Atal'ai Boots
				{ 9, 20606 }, -- Amber Voodoo Feather
				{ 10, 20607 }, -- Blue Voodoo Feather
				{ 11, 20608 }, -- Green Voodoo Feather
			},
		},
		{
			-- STAtalalarion
			name = AL["Atal'alarion"],
			npcID = 8580,
			Level = GetForVersion(50, 49),
			DisplayIDs = { { 7873 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 10800 }, -- Darkwater Bracers
				{ 2, 10798 }, -- Atal'alarion's Tusk Ring
				{ 3, 10799 }, -- Headspike
			},
		},
		{
			-- STSpawnOfHakkar
			name = AL["Spawn of Hakkar"],
			npcID = 5708,
			Level = GetForVersion(51, 49),
			DisplayIDs = { { 4065 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 10801 }, -- Slitherscale Boots
				{ 3, 10802 }, -- Wingveil Cloak
			},
		},
		{
			-- STAvatarofHakkar
			name = AL["Avatar of Hakkar"],
			npcID = 8443,
			DisplayIDs = { { 8053 } },
			AtlasMapBossID = 3,
			Level = 55,
			[NORMAL_DIFF] = {
				{ 1, 12462 }, -- Embrace of the Wind Serpent
				{ 3, 10843 }, -- Featherskin Cape
				{ 4, 10845 }, -- Warrior's Embrace
				{ 5, 10842 }, -- Windscale Sarong
				{ 6, 10846 }, -- Bloodshot Greaves
				{ 7, 10838 }, -- Might of Hakkar
				{ 8, 10844 }, -- Spire of Hakkar
			},
		},
		{
			-- STJammalan
			name = AL["Jammal'an the Prophet"],
			npcID = 5710,
			Level = GetForVersion(54, 50),
			DisplayIDs = { { 6708 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 10806 }, -- Vestments of the Atal'ai Prophet
				{ 2, 10808 }, -- Gloves of the Atal'ai Prophet
				{ 3, 10807 }, -- Kilt of the Atal'ai Prophet
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 42197 }, -- Plans: Elegant Emerald Gemstone
			},
		},
		{
			-- STOgom
			name = AL["Ogom the Wretched"],
			npcID = 5711,
			Level = GetForVersion(53, 49),
			DisplayIDs = { { 6709 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 10805 }, -- Eater of the Dead
				{ 2, 10803 }, -- Blade of the Wretched
				{ 3, 10804 }, -- Fist of the Damned
			},
		},
		{
			-- STDreamscythe
			name = AL["Dreamscythe"],
			npcID = 5721,
			Level = GetForVersion(53, 50),
			DisplayIDs = { { 7553 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 12465 }, -- Nightfall Drape
				{ 2, 12466 }, -- Dawnspire Cord
				{ 3, 12464 }, -- Bloodfire Talons
				{ 4, 10797 }, -- Firebreather
				{ 5, 12463 }, -- Drakefang Butcher
				{ 6, 12243 }, -- Smoldering Claw
				{ 7, 10795 }, -- Drakeclaw Band
				{ 8, 10796 }, -- Drakestone
			},
		},
		{
			-- STWeaver
			name = AL["Weaver"],
			npcID = 5720,
			Level = GetForVersion(51, 50),
			DisplayIDs = { { 6375 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 12465 }, -- Nightfall Drape
				{ 2, 12466 }, -- Dawnspire Cord
				{ 3, 12464 }, -- Bloodfire Talons
				{ 4, 10797 }, -- Firebreather
				{ 5, 12463 }, -- Drakefang Butcher
				{ 6, 12243 }, -- Smoldering Claw
				{ 7, 10795 }, -- Drakeclaw Band
				{ 8, 10796 }, -- Drakestone
			},
		},
		{
			-- STHazzas
			name = AL["Hazzas"],
			npcID = 5722,
			Level = GetForVersion(53, 50),
			DisplayIDs = { { 9584 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 12465 }, -- Nightfall Drape
				{ 2, 12466 }, -- Dawnspire Cord
				{ 3, 12464 }, -- Bloodfire Talons
				{ 4, 10797 }, -- Firebreather
				{ 5, 12463 }, -- Drakefang Butcher
				{ 6, 12243 }, -- Smoldering Claw
				{ 7, 10795 }, -- Drakeclaw Band
				{ 8, 10796 }, -- Drakestone
			},
		},
		{
			-- STMorphaz
			name = AL["Morphaz"],
			npcID = 5719,
			Level = GetForVersion(52, 50),
			DisplayIDs = { { 7975 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 12465 }, -- Nightfall Drape
				{ 2, 12466 }, -- Dawnspire Cord
				{ 3, 12464 }, -- Bloodfire Talons
				{ 4, 10797 }, -- Firebreather
				{ 5, 12463 }, -- Drakefang Butcher
				{ 6, 12243 }, -- Smoldering Claw
				{ 7, 10795 }, -- Drakeclaw Band
				{ 8, 10796 }, -- Drakestone
			},
		},
		{
			-- STEranikus
			name = AL["Shade of Eranikus"],
			npcID = 5709,
			Level = GetForVersion(55, 50),
			DisplayIDs = { { 7806 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 10847 }, -- Dragon's Call
				{ 3, 10833 }, -- Horns of Eranikus
				{ 4, 10829 }, -- Dragon's Eye
				{ 5, 10836 }, -- Rod of Corrosion
				{ 6, 10835 }, -- Crest of Supremacy
				{ 7, 10837 }, -- Tooth of Eranikus
				{ 8, 10828 }, -- Dire Nail
				{ 10, 10454 }, -- Essence of Eranikus
			},
		},
		{
			-- STTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 10630 }, -- Soulcatcher Halo
				{ 2, 10632 }, -- Slimescale Bracers
				{ 3, 10631 }, -- Murkwater Gauntlets
				{ 4, 10633 }, -- Silvershell Leggings
				{ 5, 10629 }, -- Mistwalker Boots
				{ 6, 10634 }, -- Mindseye Circle
				{ 7, 10624 }, -- Stinging Bow
				{ 8, 10623 }, -- Winter's Bite
				{ 9, 10625 }, -- Stealthblade
				{ 10, 10626 }, -- Ragehammer
				{ 11, 10628 }, -- Deathblow
				{ 12, 10627 }, -- Bludgeon of the Grinning Dog
				{ 16, 10782 }, -- Hakkari Shroud
				{ 17, 10781 }, -- Hakkari Breastplate
				{ 18, 10780 }, -- Mark of Hakkar
				{ 20, 16216 }, -- Formula: Enchant Cloak - Greater Resistance
				{ 21, 15733 }, -- Pattern: Green Dragonscale Leggings
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 70180, 56069 }, -- Plans: Crown of Elegance
			},
		},
	},
}

data["BlackrockDepths"] = {
	MapID = 1584,
	InstanceID = 230,
	SubAreaIDs = {
		26758,
		26761,
		26747,
		26733,
		26755,
		26740,
		26751,
		26759,
		26735,
		26769,
		26768,
		26766,
		26781,
		26765,
		26764,
		26742,
		26750,
		26745,
		26784,
		26749,
	},
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "BlackrockDepths",
	AtlasMapFile = { "CL_BlackrockDepths", "CL_BlackrockMountainEnt" },
	AtlasMapFile_AL = { "BlackrockDepths", "BlackrockMountainEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 42, 52, 60 }, { 40, 48, 56 }),
	items = {
		{
			-- BRDLordRoccor
			name = AL["Lord Roccor"],
			npcID = 9025,
			Level = 51,
			SubAreaID = 26735,
			DisplayIDs = { { 5781 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 22234 }, -- Mantle of Lost Hope
				{ 2, 11632 }, -- Earthslag Shoulders
				{ 3, 11631 }, -- Stoneshell Guard
				{ 4, 22397 }, -- Idol of Ferocity
				{ 5, 11630 }, -- Rockshard Pellets
				{ 7, 11813 }, -- Formula: Smoking Heart of the Mountain
				--{ 8,  11811 }, -- Smoking Heart of the Mountain
			},
		},
		{
			-- BRDHighInterrogatorGerstahn
			name = AL["High Interrogator Gerstahn "],
			npcID = 9018,
			Level = 52,
			SubAreaID = 26733,
			DisplayIDs = { { 8761 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 11626 }, -- Blackveil Cape
				{ 2, 11624 }, -- Kentic Amice
				{ 3, 22240 }, -- Greaves of Withering Despair
				{ 4, 11625 }, -- Enthralled Sphere
				{ 16, 11140 }, -- Prison Cell Key
			},
		},
		{
			-- BRDHoundmaster
			name = AL["Houndmaster Grebmar"],
			npcID = 9319,
			Level = 52,
			SubAreaID = 26735,
			DisplayIDs = { { 9212 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11623 }, -- Spritecaster Cape
				{ 2, 11627 }, -- Fleetfoot Greaves
				{ 3, 11628 }, -- Houndmaster's Bow
				{ 4, 11629 }, -- Houndmaster's Rifle
			},
		},
		-- ## RING START
		{
			-- BRDGorosh
			name = AL["Gorosh the Dervish"],
			nameFormat = NAME_BRD_RING_OF_LAW,
			npcID = 9027,
			Level = GetForVersion(56, 52),
			SubAreaID = 26742,
			DisplayIDs = { { 8760 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11726 }, -- Savage Gladiator Chain
				{ 2, 22271 }, -- Leggings of Frenzied Magic
				{ 3, 22257 }, -- Bloodclot Band
				{ 4, 22266 }, -- Flarethorn
			},
		},
		{
			-- BRDGrizzle
			name = AL["Grizzle"],
			nameFormat = NAME_BRD_RING_OF_LAW,
			npcID = 9028,
			Level = GetForVersion(54, 52),
			DisplayIDs = { { 7873 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11722 }, -- Dregmetal Spaulders
				{ 2, 11703 }, -- Stonewall Girdle
				{ 3, 22270 }, -- Entrenching Boots
				{ 4, 11702 }, -- Grizzle's Skinner
				{ 6, 11610 }, -- Plans: Dark Iron Pulverizer
			},
		},
		{
			-- BRDEviscerator
			name = AL["Eviscerator"],
			nameFormat = NAME_BRD_RING_OF_LAW,
			npcID = 9029,
			Level = GetForVersion(54, 52),
			DisplayIDs = { { 523 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11685 }, -- Splinthide Shoulders
				{ 2, 11679 }, -- Rubicund Armguards
				{ 4, 11686 }, -- Girdle of Beastial Fury
				{ 5, 11730 }, -- Savage Gladiator Grips
			},
		},
		{
			-- BRDOkthor
			name = AL["Ok'thor the Breaker"],
			nameFormat = NAME_BRD_RING_OF_LAW,
			npcID = 9030,
			Level = GetForVersion(54, 53),
			DisplayIDs = { { 11538 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11665 }, -- Ogreseer Fists
				{ 2, 11662 }, -- Ban'thok Sash
				{ 3, 11728 }, -- Savage Gladiator Leggings
				{ 4, 11824 }, -- Cyclopean Band
			},
		},
		{
			-- BRDAnubshiah
			name = AL["Anub'shiah"],
			nameFormat = NAME_BRD_RING_OF_LAW,
			npcID = 9031,
			Level = GetForVersion(54, 52),
			DisplayIDs = { { 3004 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11678 }, -- Carapace of Anub'shiah
				{ 2, 11677 }, -- Graverot Cape
				{ 3, 11675 }, -- Shadefiend Boots
				{ 4, 11731 }, -- Savage Gladiator Greaves
			},
		},
		{
			-- BRDHedrum
			name = AL["Hedrum the Creeper"],
			nameFormat = NAME_BRD_RING_OF_LAW,
			npcID = 9032,
			Level = GetForVersion(53, 52),
			DisplayIDs = { { 8271 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 11633 }, -- Spiderfang Carapace
				{ 2, 11634 }, -- Silkweb Gloves
				{ 3, 11635 }, -- Hookfang Shanker
				{ 4, 11729 }, -- Savage Gladiator Helm
			},
		},
		-- ## RING END
		{
			-- BRDPyromancerLoregrain
			name = AL["Pyromancer Loregrain"],
			npcID = 9024,
			Level = 52,
			SubAreaID = 26745,
			DisplayIDs = { { 8762 } },
			AtlasMapBossID = 7,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 11747 }, -- Flamestrider Robes
				{ 2, 11749 }, -- Searingscale Leggings
				{ 3, 11748 }, -- Pyric Caduceus
				{ 4, 11750 }, -- Kindling Stave
				{ 6, 11207 }, -- Formula: Enchant Weapon - Fiery Weapon
			},
		},
		{
			-- BRDTheVault
			name = AL["Dark Coffer"],
			SubAreaID = 26758,
			npcID = { 9438, 9442, 9443, 9439, 9437, 9441 },
			Level = 54,
			DisplayIDs = { { 8592 }, { 8595 }, { 8596 }, { 8593 }, { 8591 }, { 8594 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, AL["Dark Keeper"], nil },
				{ 2, 11197 }, -- Dark Keeper Key
				{ 5, "INV_Box_01", nil, AL["Secret Safe"], nil },
				{ 6, 22256 }, -- Mana Shaping Handwraps
				{ 7, 22205 }, -- Black Steel Bindings
				{ 8, 22255 }, -- Magma Forged Band
				{ 9, 22254 }, -- Wand of Eternal Light
				{ 10, 11923 }, -- The Hammer of Grace
				{ 16, "INV_Box_01", nil, AL["Relic Coffer"], nil },
				{ 17, 11945 }, -- Dark Iron Ring
				{ 18, 11946 }, -- Fire Opal Necklace
				{ 20, "INV_Box_01", nil, AL["Dark Coffer"], nil },
				{ 21, 11752 }, -- Black Blood of the Tormented
				{ 22, 11751 }, -- Burning Essence
				{ 23, 11753 }, -- Eye of Kajal
			},
		},
		{
			-- BRDWarderStilgiss
			name = AL["Warder Stilgiss"],
			npcID = 9041,
			Level = GetForVersion(56, 54),
			SubAreaID = 26758,
			DisplayIDs = { { 9089 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 11782 }, -- Boreal Mantle
				{ 2, 22241 }, -- Dark Warder's Pauldrons
				{ 3, 11783 }, -- Chillsteel Girdle
				{ 4, 11784 }, -- Arbiter's Blade
			},
		},
		{
			-- BRDVerek
			name = AL["Verek"],
			npcID = 9042,
			Level = GetForVersion(55, 53),
			SubAreaID = 26758,
			DisplayIDs = { { 9019 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 11755 }, -- Verek's Collar
				{ 2, 22242 }, -- Verek's Leash
			},
		},
		{
			-- BRDWatchmanDoomgrip
			name = AL["Watchman Doomgrip"],
			npcID = 9476,
			Level = GetForVersion(55, 54),
			SubAreaID = 26758,
			DisplayIDs = { { 8655 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 22205 }, -- Black Steel Bindings
				{ 2, 22255 }, -- Magma Forged Band
				{ 3, 22256 }, -- Mana Shaping Handwraps
				{ 4, 22254 }, -- Wand of Eternal Light
			},
		},
		{
			-- BRDFineousDarkvire
			name = AL["Fineous Darkvire"],
			npcID = 9056,
			Level = GetForVersion(54, 53),
			SubAreaID = 26759,
			DisplayIDs = { { 8704 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 11839 }, -- Chief Architect's Monocle
				{ 2, 22223 }, -- Foreman's Head Protector
				{ 3, 11842 }, -- Lead Surveyor's Mantle
				{ 4, 11841 }, -- Senior Designer's Pantaloons
				{ 6, 11840 }, -- Master Builder's Shirt
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 56098 }, -- Bottom Half of Advanced Jewelcrafting XI: Hard as Diamonds
			},
		},
		{
			-- BRDLordIncendius
			name = AL["Lord Incendius"],
			npcID = 9017,
			Level = GetForVersion(55, 53),
			SubAreaID = 26750,
			DisplayIDs = { { 1204 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 11766 }, -- Flameweave Cuffs
				{ 2, 11764 }, -- Cinderhide Armsplints
				{ 3, 11765 }, -- Pyremail Wristguards
				{ 4, 11767 }, -- Emberplate Armguards
				{ 6, 19268 }, -- Ace of Elementals
				{ 8, 11768 }, -- Incendic Bracers
			},
		},
		{
			-- BRDBaelGar
			name = AL["Bael'Gar"],
			npcID = 9016,
			Level = GetForVersion(54, 52),
			SubAreaID = 26747,
			DisplayIDs = { { 12162 } },
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 11807 }, -- Sash of the Burning Heart
				{ 2, 11802 }, -- Lavacrest Leggings
				{ 3, 11805 }, -- Rubidium Hammer
				{ 4, 11803 }, -- Force of Magma
			},
		},
		{
			-- BRDGeneralAngerforge
			name = AL["General Angerforge"],
			npcID = 9033,
			Level = GetForVersion(57, 55),
			SubAreaID = 26749,
			DisplayIDs = { { 8756 } },
			AtlasMapBossID = 13,
			[NORMAL_DIFF] = {
				{ 1, 11820 }, -- Royal Decorated Armor
				{ 2, 11821 }, -- Warstrife Leggings
				{ 3, 11810 }, -- Force of Will
				{ 4, 11817 }, -- Lord General's Sword
				{ 5, 11816 }, -- Angerforge's Battle Axe
			},
		},
		{
			-- BRDGolemLordArgelmach
			name = AL["Golem Lord Argelmach"],
			npcID = 8983,
			Level = GetForVersion(57, 55),
			SubAreaID = 26781,
			DisplayIDs = { { 8759 } },
			AtlasMapBossID = 14,
			[NORMAL_DIFF] = {
				{ 1, 11823 }, -- Luminary Kilt
				{ 2, 11822 }, -- Omnicast Boots
				{ 3, 11669 }, -- Naglering
				{ 4, 11819 }, -- Second Wind
			},
		},
		{
			-- BRDGuzzler
			name = AL["Guzzler"],
			SubAreaID = 26751,
			npcID = { 9537, 12944, 9543, 9499 },
			Level = 55,
			DisplayIDs = { { 8658 }, { 14666 }, { 8667 }, { 8652 } },
			AtlasMapBossID = 15,
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, AL["Hurley Blackbreath"], nil },
				{ 2, 11735 }, -- Ragefury Eyepatch
				{ 3, 18043 }, -- Coal Miner Boots
				{ 4, 22275 }, -- Firemoss Boots
				{ 5, 18044 }, -- Hurley's Tankard
				{ 7, "INV_Box_01", nil, AL["Lokhtos Darkbargainer"], nil },
				{ 8, 18592 }, -- Plans: Sulfuron Hammer
				{ 16, "INV_Box_01", nil, AL["Ribbly Screwspigot"], nil },
				{ 17, 11612 }, -- Plans: Dark Iron Plate
				{ 18, 2662 }, -- Ribbly's Quiver
				{ 19, 2663 }, -- Ribbly's Bandolier
				{ 20, 11742 }, -- Wayfarer's Knapsack
				{ 22, "INV_Box_01", nil, AL["Plugger Spazzring"], nil },
				{ 23, 12793 }, -- Mixologist's Tunic
				{ 24, 12791 }, -- Barman Shanker
				{ 25, 18653 }, -- Schematic: Goblin Jumper Cables XL
				{ 26, 13483 }, -- Recipe: Transmute Fire to Earth
				{ 27, 15759 }, -- Pattern: Black Dragonscale Breastplate
				{ 28, 11325 }, -- Dark Iron Ale Mug
				{ 29, 11602 }, -- Grim Guzzler Key
			},
		},
		{
			-- Phalanx
			name = AL["Phalanx"],
			npcID = 9502,
			Level = 55,
			SubAreaID = 26751,
			DisplayIDs = { { 8177 } },
			AtlasMapBossID = 15,
			[NORMAL_DIFF] = {
				{ 1, 22212 }, -- Golem Fitted Pauldrons
				{ 2, 11745 }, -- Fists of Phalanx
				{ 3, 11744 }, -- Bloodfist
				{ 4, 11743 }, -- Rockfist
			},
		},
		{
			-- BRDFlamelash
			name = AL["Ambassador Flamelash"],
			npcID = 9156,
			Level = GetForVersion(57, 55),
			SubAreaID = 26761,
			DisplayIDs = { { 8329 } },
			AtlasMapBossID = 16,
			[NORMAL_DIFF] = {
				{ 1, 11808 }, -- Circle of Flame
				{ 3, 11812 }, -- Cape of the Fire Salamander
				{ 4, 11814 }, -- Molten Fists
				{ 5, 11832 }, -- Burst of Knowledge
				{ 6, 11809 }, -- Flame Wrath
				{ 8, 23320 }, -- Tablet of Flame Shock VI
			},
		},
		{
			-- BRDPanzor
			name = AL["Panzor the Invincible"],
			npcID = 8923,
			Level = GetForVersion(57, 56),
			SubAreaID = 26764,
			DisplayIDs = { { 8270 } },
			AtlasMapBossID = 17,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 22245 }, -- Soot Encrusted Footwear
				{ 2, 11787 }, -- Shalehusk Boots
				{ 3, 11785 }, -- Rock Golem Bulwark
				{ 4, 11786 }, -- Stone of the Earth
			},
		},
		{
			-- BRDTomb
			name = AL["Chest of The Seven"],
			SubAreaID = 26784,
			npcID = { 9034, 9035, 9036, 9037, 9038, 9039, 9040 },
			ObjectID = 169243,
			Level = GetForVersion({ 55, 57 }, { 55, 56 }),
			DisplayIDs = { { 8690 }, { 8686 }, { 8692 }, { 8689 }, { 8691 }, { 8687 }, { 8688 } },
			AtlasMapBossID = 18,
			[NORMAL_DIFF] = {
				{ 1, 11925 }, -- Ghostshroud
				{ 2, 11926 }, -- Deathdealer Breastplate
				{ 3, 11929 }, -- Haunting Specter Leggings
				{ 4, 11927 }, -- Legplates of the Eternal Guardian
				{ 5, 11920 }, -- Wraith Scythe
				{ 6, 11923 }, -- The Hammer of Grace
				{ 7, 11922 }, -- Blood-etched Blade
				{ 8, 11921 }, -- Impervious Giant
			},
		},
		{
			-- BRDMagmus
			name = AL["Magmus"],
			npcID = 9938,
			Level = GetForVersion(57, 56),
			SubAreaID = 26768,
			DisplayIDs = { { 12162 } },
			AtlasMapBossID = 20,
			[NORMAL_DIFF] = {
				{ 1, 11746 }, -- Golem Skull Helm
				{ 2, 11935 }, -- Magmus Stone
				{ 3, 22395 }, -- Totem of Rage
				{ 4, 22400 }, -- Libram of Truth
				{ 5, 22208 }, -- Lavastone Hammer
			},
		},
		{
			-- BRDPrincess
			name = AL["Princess Moira Bronzebeard "],
			npcID = 8929,
			Level = GetForVersion(58, 55),
			SubAreaID = 26769,
			DisplayIDs = { { 8705 } },
			AtlasMapBossID = 21,
			[NORMAL_DIFF] = {
				{ 1, 12557 }, -- Ebonsteel Spaulders
				{ 2, 12554 }, -- Hands of the Exalted Herald
				{ 3, 12556 }, -- High Priestess Boots
				{ 4, 12553 }, -- Swiftwalker Boots
			},
		},
		{
			-- BRDEmperorDagranThaurissan
			name = AL["Emperor Dagran Thaurissan"],
			npcID = 9019,
			Level = GetForVersion(59, 56),
			SubAreaID = 26769,
			DisplayIDs = { { 8807 } },
			AtlasMapBossID = 21,
			[NORMAL_DIFF] = {
				{ 1, 11684 }, -- Ironfoe
				{ 3, 11933 }, -- Imperial Jewel
				{ 4, 11930 }, -- The Emperor's New Cape
				{ 5, 11924 }, -- Robes of the Royal Crown
				{ 6, 22204 }, -- Wristguards of Renown
				{ 7, 22207 }, -- Sash of the Grand Hunt
				{ 8, 11934 }, -- Emperor's Seal
				{ 9, 11815 }, -- Hand of Justice
				{ 10, 11928 }, -- Thaurissan's Royal Scepter
				{ 11, 11931 }, -- Dreadforge Retaliator
				{ 12, 11932 }, -- Guiding Stave of Wisdom
				{ 14, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 15, 56104 }, -- Bottom Half of Advanced Gemology I
				{ 16, 12033 }, -- Thaurissan Family Jewels
			},
		},
		{
			-- BRDTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 12549 }, -- Braincage
				{ 2, 12552 }, -- Blisterbane Wrap
				{ 3, 12551 }, -- Stoneshield Cloak
				{ 4, 12542 }, -- Funeral Pyre Vestment
				{ 5, 12546 }, -- Aristocratic Cuffs
				{ 6, 12550 }, -- Runed Golem Shackles
				{ 7, 12547 }, -- Mar Alom's Grip
				{ 8, 12555 }, -- Battlechaser's Greaves
				{ 9, 12527 }, -- Ribsplitter
				{ 10, 12531 }, -- Searing Needle
				{ 11, 12535 }, -- Doomforged Straightedge
				{ 12, 12528 }, -- The Judge's Gavel
				{ 13, 12532 }, -- Spire of the Stoneshaper
				{ 16, 15781 }, -- Pattern: Black Dragonscale Leggings
				{ 17, 15770 }, -- Pattern: Black Dragonscale Shoulders
				{ 19, 11611 }, -- Plans: Dark Iron Sunderer
				{ 20, 11614 }, -- Plans: Dark Iron Mail
				{ 21, 11615 }, -- Plans: Dark Iron Shoulders
				{ 23, 16048 }, -- Schematic: Dark Iron Rifle
				{ 24, 16053 }, -- Schematic: Master Engineer's Goggles
				{ 25, 16049 }, -- Schematic: Dark Iron Bomb
				{ 26, 18654 }, -- Schematic: Gnomish Alarm-O-Bot
				{ 27, 18661 }, -- Schematic: World Enlarger
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 70162, 56013 }, -- Plans: Flawless Black Gemstone
			},
		},
		{
			-- BRDBSPlans
			name = AL["Plans"],
			ExtraList = true,
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 11614 }, -- Plans: Dark Iron Mail
				{ 2, 11615 }, -- Plans: Dark Iron Shoulders
			},
		},
		{
			-- BRDTheldren
			name = AL["Theldren"].." - "..format(AL["Tier %s Sets"], "0.5"),
			npcID = 16059,
			DisplayIDs = { { 15981 } },
			AtlasMapBossID = 6,
			Level = 60,
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 22305 }, -- Ironweave Mantle
				{ 2, 22330 }, -- Shroud of Arcane Mastery
				{ 3, 22318 }, -- Malgen's Long Bow
				{ 4, 22317 }, -- Lefty's Brass Knuckle
			},
		},
	},
}

data["LowerBlackrockSpire"] = {
	name = AL["Lower Blackrock Spire"],
	MapID = 1583,
	InstanceID = 229,
	SubAreaIDs = { 26683, 26718, 26711, 26713, 26686, 32528, 26688 },
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "LowerBlackrockSpire",
	AtlasMapFile = { "CL_BlackrockSpireLower", "CL_BlackrockMountainEnt" },
	AtlasMapFile_AL = { "BlackrockSpireLower", "BlackrockMountainEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 48, 55, 60 }, { 45, 54, 60 }),
	items = {
		{
			-- LBRSFelguard
			name = AL["Burning Felguard"],
			npcID = 10263,
			Level = { 56, 57 },
			DisplayIDs = { { 5047 } },
			AtlasMapBossID = 1,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13181 }, -- Demonskin Gloves
				{ 2, 13182 }, -- Phase Blade
			},
		},
		{
			-- LBRSSpirestoneButcher
			name = AL["Spirestone Butcher"],
			npcID = 9219,
			Level = 57,
			DisplayIDs = { { 11574 } },
			AtlasMapBossID = 4,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 12608 }, -- Butcher's Apron
				{ 2, 13286 }, -- Rivenspike
			},
		},
		{
			-- LBRSOmokk
			name = AL["Highlord Omokk"],
			npcID = 9196,
			Level = GetForVersion(59, 57),
			SubAreaID = 26713,
			DisplayIDs = { { 11565 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 16670 }, -- Boots of Elements
				{ 3, 13166 }, -- Slamshot Shoulders
				{ 4, 13168 }, -- Plate of the Shaman King
				{ 5, 13170 }, -- Skyshroud Leggings
				{ 6, 13169 }, -- Tressermane Leggings
				{ 7, 13167 }, -- Fist of Omokk
				{ 8, 12336 }, -- Gemstone of Spirestone
				{ 16, 12534 }, -- Omokk's Head
			},
		},
		{
			-- LBRSSpirestoneBattleLord
			name = AL["Spirestone Battle Lord"],
			npcID = 9218,
			Level = 58,
			DisplayIDs = { { 11576 } },
			AtlasMapBossID = 6,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13284 }, -- Swiftdart Battleboots
				{ 2, 13285 }, -- The Nicker
			},
		},
		{
			-- LBRSSpirestoneLordMagus
			name = AL["Spirestone Lord Magus"],
			npcID = 9217,
			Level = { 57, 58 },
			DisplayIDs = { { 11578 } },
			AtlasMapBossID = 6,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13282 }, -- Ogreseer Tower Boots
				{ 2, 13283 }, -- Magus Ring
				{ 3, 13261 }, -- Globe of D'sak
			},
		},
		{
			-- LBRSVosh
			name = AL["Shadow Hunter Vosh'gajin"],
			npcID = 9236,
			Level = 58,
			SubAreaID = 26688,
			DisplayIDs = { { 9732 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 16712 }, -- Shadowcraft Gloves
				{ 3, 13257 }, -- Demonic Runed Spaulders
				{ 4, 12626 }, -- Funeral Cuffs
				{ 5, 13255 }, -- Trueaim Gauntlets
				{ 6, 12653 }, -- Riphook
				{ 7, 12651 }, -- Blackcrow
				{ 8, 12654 }, -- Doomshot
			},
		},
		{
			-- LBRSVoone
			name = AL["War Master Voone"],
			npcID = 9237,
			Level = GetForVersion(59, 58),
			SubAreaID = 26688,
			DisplayIDs = { { 9733 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 16676 }, -- Beaststalker's Gloves
				{ 3, 13177 }, -- Talisman of Evasion
				{ 4, 13179 }, -- Brazecore Armguards
				{ 5, 22231 }, -- Kayser's Boots of Precision
				{ 6, 13173 }, -- Flightblade Throwing Axe
				{ 7, 12582 }, -- Keris of Zul'Serak
				{ 9, 12335 }, -- Gemstone of Smolderthorn
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 13175 }, -- Voone's Twitchbow
			},
		},
		{
			-- LBRSGrimaxe
			name = AL["Bannok Grimaxe"],
			npcID = 9596,
			Level = 59,
			DisplayIDs = { { 9668 } },
			AtlasMapBossID = 12,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 12637 }, -- Backusarian Gauntlets
				{ 2, 12634 }, -- Chiselbrand Girdle
				{ 3, 12621 }, -- Demonfork
				{ 5, 12838 }, -- Plans: Arcanite Reaper
				--{ 6,  12784 }, -- Arcanite Reaper
			},
		},
		{
			-- LBRSSmolderweb
			name = AL["Mother Smolderweb"],
			npcID = 10596,
			Level = 59,
			SubAreaID = 26686,
			DisplayIDs = { { 9929 } },
			AtlasMapBossID = 13,
			[NORMAL_DIFF] = {
				{ 1, 16715 }, -- Wildheart Boots
				{ 3, 13244 }, -- Gilded Gauntlets
				{ 4, 13213 }, -- Smolderweb's Eye
				{ 5, 13183 }, -- Venomspitter
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 80758 }, -- Carapace of the Spider Queen
			},
		},
		{
			-- LBRSCrystalFang
			name = AL["Crystal Fang"],
			npcID = 10376,
			Level = 60,
			SubAreaID = 26686,
			DisplayIDs = { { 9755 } },
			AtlasMapBossID = 14,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13185 }, -- Sunderseer Mantle
				{ 2, 13184 }, -- Fallbrush Handgrips
				{ 3, 13218 }, -- Fang of the Crystal Spider
			},
		},
		{
			-- LBRSDoomhowl
			name = AL["Urok Doomhowl"],
			npcID = 10584,
			Level = 60,
			DisplayIDs = { { 11583 } },
			AtlasMapBossID = 15,
			[NORMAL_DIFF] = {
				{ 1, 13258 }, -- Slaghide Gauntlets
				{ 2, 22232 }, -- Marksman's Girdle
				{ 3, 13259 }, -- Ribsteel Footguards
				{ 4, 13178 }, -- Rosewine Circle
				{ 16, 18784 }, -- Top Half of Advanced Armorsmithing: Volume III
				{ 18, 13053 }, -- Doombringer
			},
		},
		{
			-- LBRSZigris
			name = AL["Quartermaster Zigris"],
			npcID = 9736,
			Level = 59,
			SubAreaID = 32528,
			DisplayIDs = { { 9738 } },
			AtlasMapBossID = 16,
			[NORMAL_DIFF] = {
				{ 1, 13247 }, -- Quartermaster Zigris' Footlocker
				{ 3, 13253 }, -- Hands of Power
				{ 4, 13252 }, -- Cloudrunner Girdle
				{ 6, 12835 }, -- Plans: Annihilator
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 16683 }, -- Magister's Bindings
				{ 18, 16703 }, -- Dreadmist Bracers
				{ 19, 16696 }, -- Devout Belt
				{ 20, 16713 }, -- Shadowcraft Belt
				{ 21, 16716 }, -- Wildheart Belt
				{ 22, 16673 }, -- Cord of Elements
				{ 23, 16680 }, -- Beaststalker's Belt
				{ 24, 16735 }, -- Bracers of Valor
				{ 25, 80759 }, -- Cloak of the Protector
				{ 26, 70221, 55367 }, -- Plans: Bindings of Luminance
				{ 27, 56101 }, -- Bottom Half of Advanced Goldsmithing I
			},
		},
		{
			-- LBRSHalycon
			name = AL["Halycon"],
			npcID = 10220,
			Level = 59,
			SubAreaID = 26711,
			DisplayIDs = { { 9567 } },
			AtlasMapBossID = 17,
			[NORMAL_DIFF] = {
				{ 1, 13212 }, -- Halycon's Spiked Collar
				{ 2, 22313 }, -- Ironweave Bracers
				{ 3, 13211 }, -- Slashclaw Bracers
				{ 4, 13210 }, -- Pads of the Dread Wolf
			},
		},
		{
			-- LBRSSlavener
			name = AL["Gizrul the Slavener"],
			npcID = 10268,
			Level = 60,
			SubAreaID = 26711,
			DisplayIDs = { { 9564 } },
			AtlasMapBossID = 17,
			[NORMAL_DIFF] = {
				{ 1, 16718 }, -- Wildheart Spaulders
				{ 3, 13208 }, -- Bleak Howler Armguards
				{ 4, 13206 }, -- Wolfshear Leggings
				{ 5, 13205 }, -- Rhombeard Protector
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 83573 }, -- Book of Shred VI
			},
		},
		{
			-- LBRSBashguud
			name = AL["Ghok Bashguud"],
			npcID = 9718,
			Level = 59,
			DisplayIDs = { { 11809 } },
			AtlasMapBossID = 18,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13203 }, -- Armswake Cloak
				{ 2, 13198 }, -- Hurd Smasher
				{ 3, 13204 }, -- Bashguuder
			},
		},
		{
			-- LBRSWyrmthalak
			name = AL["Overlord Wyrmthalak"],
			npcID = 9568,
			Level = 60,
			SubAreaID = 26718,
			DisplayIDs = { { 8711 } },
			AtlasMapBossID = 19,
			[NORMAL_DIFF] = {
				{ 1, 13143 }, -- Mark of the Dragon Lord
				{ 3, 16679 }, -- Beaststalker's Mantle
				{ 5, 13162 }, -- Reiver Claws
				{ 6, 13164 }, -- Heart of the Scale
				{ 7, 22321 }, -- Heart of Wyrmthalak
				{ 8, 13163 }, -- Relentless Scythe
				{ 9, 13148 }, -- Chillpike
				{ 10, 13161 }, -- Trindlehaven Staff
				{ 12, 12337 }, -- Gemstone of Bloodaxe
				{ 16, 12780 }, -- General Drakkisath's Command
				{ 18, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 19, 80760 }, -- Spireblade Band
				{ 20, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 21, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
			},
		},
		{
			-- LBRSTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 14513 }, -- Pattern: Robe of the Archmage
				--{ 2,  14152 }, -- Robe of the Archmage
				{ 3, 16696 }, -- Devout Belt
				{ 4, 16685 }, -- Magister's Belt
				{ 5, 16683 }, -- Magister's Bindings
				{ 6, 16703 }, -- Dreadmist Bracers
				{ 7, 16713 }, -- Shadowcraft Belt
				{ 8, 16716 }, -- Wildheart Belt
				{ 9, 16680 }, -- Beaststalker's Belt
				{ 10, 16673 }, -- Cord of Elements
				{ 11, 16736 }, -- Belt of Valor
				{ 12, 16735 }, -- Bracers of Valor
				{ 16, 15749 }, -- Pattern: Volcanic Breastplate
				{ 17, 15775 }, -- Pattern: Volcanic Shoulders
				{ 18, 13494 }, -- Recipe: Greater Fire Protection Potion
				{ 19, 16250 }, -- Formula: Enchant Weapon - Superior Striking
				{ 20, 16244 }, -- Formula: Enchant Gloves - Greater Strength
				{ 21, 9214 }, -- Grimoire of Inferno
				{ 23, 12219 }, -- Unadorned Seal of Ascension
				{ 24, 12586 }, -- Immature Venom Sac
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 88, 67 }, -- Plans: Dragonscale Belt Buckle
				{ 2, 70129, 55244 }, -- Plans: Gemstone Compendium
			},
		},
		{
			-- LBRSGrayhoof
			name = AL["Mor Grayhoof"].." - "..format(AL["Tier %s Sets"], "0.5"),
			npcID = 16080,
			DisplayIDs = { { 15997 } },
			ExtraList = true,
			ContentPhase = 5,
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 22306 }, -- Ironweave Belt
				{ 2, 22325 }, -- Belt of the Trickster
				{ 3, 22319 }, -- Tome of Divine Right
				{ 4, 22398 }, -- Idol of Rejuvenation
				{ 5, 22322 }, -- The Jaw Breaker
			},
		},
	},
}

data["UpperBlackrockSpire"] = {
	name = AL["Upper Blackrock Spire"],
	MapID = 1583,
	InstanceID = 229,
	SubAreaIDs = {
		26670,
		26668,
		26684,
		26662,
		26642,
		26683,
		15492,
		26666,
		26715,
	},
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "UpperBlackrockSpire",
	AtlasMapFile = { "CL_BlackrockSpireUpper", "CL_BlackrockMountainEnt" },
	AtlasMapFile_AL = { "BlackrockSpireUpper", "BlackrockMountainEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 48, 55, 60 }, { 45, 58, 60 }),
	items = {
		{
			-- UBRSEmberseer
			name = AL["Pyroguard Emberseer"],
			npcID = 9816,
			Level = 60,
			SubAreaID = 26662,
			DisplayIDs = { { 2172 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 16672 }, -- Gauntlets of Elements
				{ 3, 12929 }, -- Emberfury Talisman
				{ 4, 12927 }, -- TruestrikeShoulders
				{ 5, 12905 }, -- Wildfire Cape
				{ 6, 12926 }, -- Flaming Band
				{ 8, 23320 }, -- Tablet of Flame Shock VI
				{ 17, 17322 }, -- Eye of the Emberseer
			},
		},
		{
			-- UBRSSolakar
			name = AL["Solakar Flamewreath"],
			npcID = 10264,
			Level = 60,
			SubAreaID = 26666,
			DisplayIDs = { { 9581 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 16695 }, -- Devout Mantle
				{ 3, 12609 }, -- Polychromatic Visionwrap
				{ 4, 12603 }, -- Nightbrace Tunic
				{ 5, 12589 }, -- Dustfeather Sash
				{ 6, 12606 }, -- Crystallized Girdle
				{ 8, 18657 }, -- Schematic: Hyper-Radiant Flame Reflector
			},
		},
		{
			-- UBRSRunewatcher
			name = AL["Jed Runewatcher"],
			npcID = 10509,
			Level = 59,
			SubAreaID = 26642,
			DisplayIDs = { { 9686 } },
			AtlasMapBossID = 4,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 12604 }, -- Starfire Tiara
				{ 2, 12930 }, -- Briarwood Reed
				{ 3, 12605 }, -- Serpentine Skuller
			},
		},
		{
			-- UBRSAnvilcrack
			name = AL["Goraluk Anvilcrack "],
			npcID = 10899,
			Level = 61,
			SubAreaID = 26642,
			DisplayIDs = { { 10222 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 13502 }, -- Handcrafted Mastersmith Girdle
				{ 2, 13498 }, -- Handcrafted Mastersmith Leggings
				{ 3, 18047 }, -- Flame Walkers
				{ 4, 18048 }, -- Mastersmith's Hammer
				{ 6, 12834 }, -- Plans: Arcanite Champion
				{ 7, 12837 }, -- Plans: Masterwork Stormhammer
				{ 9, 18779 }, -- Bottom Half of Advanced Armorsmithing: Volume I
				{ 16, "INV_Box_01", nil, AL["Unforged Rune Covered Breastplate"], nil },
				{ 17, 12806 }, -- Unforged Rune Covered Breastplate
				{ 18, 12696 }, -- Plans: Demon Forged Breastplate
				{ 20, 12728 }, -- Pattern: Invulnerable Mail
			},
		},
		{
			-- UBRSGyth
			name = AL["Gyth"],
			npcID = 10339,
			Level = 62,
			SubAreaID = 26670,
			DisplayIDs = { { 9806 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 12871 }, -- Chromatic Carapace
				{ 3, 16669 }, -- Pauldrons of Elements
				{ 5, 22225 }, -- Dragonskin Cowl
				{ 6, 12960 }, -- Tribal War Feathers
				{ 7, 12953 }, -- Dragoneye Coif
				{ 8, 12952 }, -- Gyth's Skull
				{ 10, 13522 }, -- Recipe: Flask of Chromatic Resistance
			},
		},
		{
			-- UBRSRend
			name = AL["Warchief Rend Blackhand"],
			npcID = 10429,
			Level = 62,
			SubAreaID = 26670,
			DisplayIDs = { { 9778 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 12590 }, -- Felstriker
				{ 3, 16733 }, -- Spaulders of Valor
				{ 5, 12587 }, -- Eye of Rend
				{ 6, 12588 }, -- Bonespike Shoulder
				{ 7, 12936 }, -- Battleborn Armbraces
				{ 8, 18104 }, -- Feralsurge Girdle
				{ 9, 12935 }, -- Warmaster Legguards
				{ 10, 18102 }, -- Dragonrider Boots
				{ 11, 22247 }, -- Faith Healer's Boots
				{ 12, 18103 }, -- Band of Rumination
				{ 13, 12940 }, -- Dal'Rend's Sacred Charge
				{ 14, 12939 }, -- Dal'Rend's Tribal Guardian
				{ 15, 12583 }, -- Blackhand Doomsaw
				{ 16, 12630 }, -- Head of Rend Blackhand
			},
		},
		{
			-- UBRSBeast
			name = AL["The Beast"],
			npcID = 10430,
			Level = 62,
			SubAreaID = 26684,
			DisplayIDs = { { 10193 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 12731 }, -- Pristine Hide of the Beast
				{ 3, 16729 }, -- Lightforge Spaulders
				{ 5, 12967 }, -- Bloodmoon Cloak
				{ 6, 12968 }, -- Frostweaver Cape
				{ 7, 12966 }, -- Blackmist Armguards
				{ 8, 12965 }, -- Spiritshroud Leggings
				{ 9, 12963 }, -- Blademaster Leggings
				{ 10, 12964 }, -- Tristam Legguards
				{ 11, 22311 }, -- Ironweave Boots
				{ 12, 12709 }, -- Finkle's Skinner
				{ 13, 12969 }, -- Seeping Willow
				{ 15, 24101 }, -- Book of Ferocious Bite V
				{ 16, 19227 }, -- Ace of Beasts
			},
		},
		{
			-- UBRSDrakkisath
			name = AL["General Drakkisath"],
			npcID = 10363,
			Level = 62,
			SubAreaID = 26715,
			DisplayIDs = { { 10115 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 12592 }, -- Blackblade of Shahram
				{ 3, 22267 }, -- Spellweaver's Turban
				{ 4, 13141 }, -- Tooth of Gnarr
				{ 5, 22269 }, -- Shadow Prowler's Cloak
				{ 6, 13142 }, -- Brigam Girdle
				{ 7, 13098 }, -- Painweaver Band
				{ 8, 22268 }, -- Draconic Infused Emblem
				{ 9, 22253 }, -- Tome of the Lost
				{ 10, 12602 }, -- Draconian Deflector
				{ 12, 15730 }, -- Pattern: Red Dragonscale Breastplate
				{ 14, 13519 }, -- Recipe: Flask of the Titans
				{ 16, 16690 }, -- Devout Robe
				{ 17, 16688 }, -- Magister's Robes
				{ 18, 16700 }, -- Dreadmist Robe
				{ 19, 16721 }, -- Shadowcraft Tunic
				{ 20, 16706 }, -- Wildheart Vest
				{ 21, 16674 }, -- Beaststalker's Tunic
				{ 22, 16666 }, -- Vest of Elements
				{ 23, 16726 }, -- Lightforge Breastplate
				{ 24, 16730 }, -- Breastplate of Valor
				{ 26, 16663 }, -- Blood of the Black Dragon Champion
				{ 27, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 28, 13090 }, -- Breastplate of the Chosen
				{ 29, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 30, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
			},
		},
		{
			-- UBRSTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 24102 }, -- Manual of Eviscerate IX
				{ 2, 13260 }, -- Wind Dancer Boots
				{ 4, 16696 }, -- Devout Belt
				{ 5, 16683 }, -- Magister's Bindings
				{ 6, 16703 }, -- Dreadmist Bracers
				{ 7, 16713 }, -- Shadowcraft Belt
				{ 8, 16681 }, -- Beaststalker's Bindings
				{ 9, 16680 }, -- Beaststalker's Belt
				{ 10, 16673 }, -- Cord of Elements
				{ 11, 16735 }, -- Bracers of Valor
				{ 16, 16247 }, -- Formula: Enchant 2H Weapon - Superior Impact
				{ 17, 16685 }, -- Magister's Belt
				{ 18, 16716 }, -- Wildheart Belt
				{ 19, 16717 }, -- Wildheart Gloves
				{ 20, 16736 }, -- Belt of Valor
			},
		},
		{
			name = AL["Darkstone Tablet"],
			ExtraList = true,
			AtlasMapBossID = 3,
			specialType = "quest",
			[NORMAL_DIFF] = {
				{ 1, 12358 }, -- Darkstone Tablet
			},
		},
		{
			-- UBRSValthalak
			name = AL["Lord Valthalak"].." - "..format(AL["Tier %s Sets"], "0.5"),
			npcID = 16042,
			DisplayIDs = { { 14308 } },
			ExtraList = true,
			ContentPhase = 5,
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 22302 }, -- Ironweave Cowl
				{ 2, 22340 }, -- Pendant of Celerity
				{ 3, 22337 }, -- Shroud of Domination
				{ 4, 22343 }, -- Handguards of Savagery
				{ 5, 22342 }, -- Leggings of Torment
				{ 6, 22339 }, -- Rune Band of Wizardry
				{ 7, 22336 }, -- Draconian Aegis of the Legion
				{ 8, 22335 }, -- Lord Valthalak's Staff of Command
			},
		},
	},
}

data["DireMaulEast"] = {
	name = AL["Dire Maul East"],
	MapID = 2557,
	--InstanceID = 429,
	SubAreaIDs = { 34776, 33730 },
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "DireMaul",
	AtlasMapFile = { "DireMaulEast", "DireMaulEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 31, 55, 60 },
	items = {
		{
			-- DMEPusillin
			name = AL["Pusillin"],
			npcID = 14354,
			Level = 57,
			DisplayIDs = { { 7552 } },
			AtlasMapBossID = "1-2",
			[NORMAL_DIFF] = {
				{ 1, 18267 }, -- Recipe: Runn Tum Tuber Surprise
				{ 3, 18249 }, -- Crescent Key
				{ 5, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 6, 18401 }, -- Foror's Compendium of Dragon Slaying
				{ 16, 18316 }, -- Obsidian Bauble
				{ 17, 18320 }, -- Demondash Spaulders
				{ 18, 18261 }, -- Book of Incantations
			},
		},
		{
			-- DMEZevrimThornhoof
			name = AL["Zevrim Thornhoof"],
			npcID = 11490,
			Level = 57,
			DisplayIDs = { { 11335 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 18319 }, -- Fervent Helm
				{ 2, 18313 }, -- Helm of Awareness
				{ 3, 18323 }, -- Satyr's Bow
				{ 5, 18308 }, -- Clever Hat
				{ 6, 18306 }, -- Gloves of Shadowy Mist
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 18401 }, -- Foror's Compendium of Dragon Slaying
			},
		},
		{
			-- DMEHydro
			name = AL["Hydrospawn"],
			npcID = 13280,
			Level = 57,
			DisplayIDs = { { 5489 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 18317 }, -- Tempest Talisman
				{ 2, 18322 }, -- Waterspout Boots
				{ 3, 18324 }, -- Waveslicer
				{ 5, 19268 }, -- Ace of Elementals
				{ 7, 18305 }, -- Breakwater Legguards
				{ 8, 18307 }, -- Riptide Shoes
				{ 10, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 11, 18401 }, -- Foror's Compendium of Dragon Slaying
				{ 16, 18299 }, -- Hydrospawn Essence
			},
		},
		{
			-- DMELethtendris
			name = AL["Lethtendris"],
			npcID = 14327,
			Level = 57,
			DisplayIDs = { { 14378 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 18325 }, -- Felhide Cap
				{ 2, 18311 }, -- Quel'dorai Channeling Rod
				{ 4, 18301 }, -- Lethtendris's Wand
				{ 5, 18302 }, -- Band of Vigor
				{ 16, 18354 }, -- Pimgib's Collar
				{ 17, 18426 }, -- Lethtendris's Web
			},
		},
		{
			-- DMEAlzzin
			name = AL["Alzzin the Wildshaper"],
			npcID = 11492,
			Level = 58,
			DisplayIDs = { { 14416 } },
			AtlasMapBossID = 5,
			SubAreaID = 33730,
			[NORMAL_DIFF] = {
				{ 1, 18328 }, -- Shadewood Cloak
				{ 2, 18312 }, -- Energized Chestplate
				{ 3, 18309 }, -- Gloves of Restoration
				{ 4, 18326 }, -- Razor Gauntlets
				{ 5, 18327 }, -- Whipvine Cord
				{ 6, 18318 }, -- Merciful Greaves
				{ 7, 18321 }, -- Energetic Rod
				{ 8, 18310 }, -- Fiendish Machete
				{ 9, 18314 }, -- Ring of Demonic Guile
				{ 10, 18315 }, -- Ring of Demonic Potency
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 83574 }, -- Book of Wrath IX
				{ 18, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 19, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
				{ 20, 18401 }, -- Foror's Compendium of Dragon Slaying
			},
		},
		{
			-- DMETrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 18289 }, -- Barbed Thorn Necklace
				{ 2, 18296 }, -- Marksman Bands
				{ 3, 18298 }, -- Unbridled Leggings
				{ 4, 18295 }, -- Phasing Boots
				{ 6, 18333 }, -- Libram of Focus
				{ 7, 18334 }, -- Libram of Protection
				{ 8, 18332 }, -- Libram of Rapidity
				{ 10, 18255 }, -- Runn Tum Tuber
				{ 11, 18297 }, -- Thornling Seed
			},
		},
		{
			-- DMEIsalien
			name = AL["Isalien"].." - "..format(AL["Tier %s Sets"], "0.5"),
			npcID = 16097,
			DisplayIDs = { { 16000 } },
			ExtraList = true,
			ContentPhase = 5,
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 22304 }, -- Ironweave Gloves
				{ 2, 22472 }, -- Boots of Ferocity
				{ 3, 22401 }, -- Libram of Hope
				{ 4, 22345 }, -- Totem of Rebirth
				{ 5, 22315 }, -- Hammer of Revitalization
				{ 6, 22314 }, -- Huntsman's Harpoon
			},
		},
		DM_BOOKS,
		KEYS,
	},
}

data["DireMaulWest"] = {
	name = AL["Dire Maul West"],
	MapID = 2557,
	--InstanceID = 429,
	SubAreaIDs = { 33748, 33749, 33750, 33710 },
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "DireMaul",
	AtlasMapFile = { "DireMaulWest", "DireMaulEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 31, 58, 60 },
	items = {
		{
			-- DMWTendrisWarpwood
			name = AL["Tendris Warpwood"],
			npcID = 11489,
			Level = 60,
			DisplayIDs = { { 14383 } },
			AtlasMapBossID = 2,
			SubAreaID = 33748,
			[NORMAL_DIFF] = {
				{ 1, 18393 }, -- Warpwood Binding
				{ 2, 18390 }, -- Tanglemoss Leggings
				{ 4, 18352 }, -- Petrified Bark Shield
				{ 5, 18353 }, -- Stoneflower Staff
			},
		},
		{
			-- DMWIllyannaRavenoak
			name = AL["Illyanna Ravenoak"],
			npcID = 11488,
			Level = 60,
			DisplayIDs = { { 11270 } },
			SubAreaID = 33749,
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 18383 }, -- Force Imbued Gauntlets
				{ 2, 18386 }, -- Padre's Trousers
				{ 4, 18349 }, -- Gauntlets of Accuracy
				{ 5, 18347 }, -- Well Balanced Axe
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 55580 }, -- Codex of Searing Shot V
				{ 18, 42334, 42201 }, -- Outline: Starfeather Arrows
			},
		},
		{
			-- DMWMagisterKalendris
			name = AL["Magister Kalendris"],
			npcID = 11487,
			Level = 60,
			DisplayIDs = { { 14384 } },
			AtlasMapBossID = 4,
			SubAreaID = 33749,
			[NORMAL_DIFF] = {
				{ 1, 18374 }, -- Flamescarred Shoulders
				{ 2, 18397 }, -- Elder Magus Pendant
				{ 3, 18371 }, -- Mindtap Talisman
				{ 5, 18350 }, -- Amplifying Cloak
				{ 6, 18351 }, -- Magically Sealed Bracers
				{ 8, 22309 }, -- Pattern: Big Bag of Enchantment
				--{ 9,  22249 }, -- Big Bag of Enchantment
			},
		},
		{
			-- DMWTsuzee
			name = AL["Tsu'zee"],
			npcID = 11467,
			Level = 60,
			DisplayIDs = { { 11250 } },
			specialType = "rare",
			AtlasMapBossID = 5,
			SubAreaID = 33749,
			[NORMAL_DIFF] = {
				{ 1, 18387 }, -- Brightspark Gloves
				{ 3, 18346 }, -- Threadbare Trousers
				{ 4, 18345 }, -- Murmuring Ring
			},
		},
		{
			-- DMWImmolthar
			name = AL["Immol'thar"],
			npcID = 11496,
			Level = 61,
			DisplayIDs = { { 14173 } },
			AtlasMapBossID = 6,
			SubAreaID = 33750,
			[NORMAL_DIFF] = {
				{ 1, 18381 }, -- Evil Eye Pendant
				{ 2, 18384 }, -- Bile-etched Spaulders
				{ 3, 18389 }, -- Cloak of the Cosmos
				{ 4, 18385 }, -- Robe of Everlasting Night
				{ 5, 18394 }, -- Demon Howl Wristguards
				{ 6, 18377 }, -- Quickdraw Gloves
				{ 7, 18391 }, -- Eyestalk Cord
				{ 8, 18379 }, -- Odious Greaves
				{ 9, 18370 }, -- Vigilance Charm
				{ 10, 18372 }, -- Blade of the New Moon
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 18, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
			},
		},
		{
			-- DMWPrinceTortheldrin
			name = AL["Prince Tortheldrin"],
			npcID = 11486,
			Level = 61,
			DisplayIDs = { { 11256 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 18382 }, -- Fluctuating Cloak
				{ 2, 18373 }, -- Chestplate of Tranquility
				{ 3, 18375 }, -- Bracers of the Eclipse
				{ 4, 18378 }, -- Silvermoon Leggings
				{ 5, 18380 }, -- Eldritch Reinforced Legplates
				{ 6, 18395 }, -- Emerald Flame Ring
				{ 7, 18388 }, -- Stoneshatter
				{ 8, 18396 }, -- Mind Carver
				{ 9, 18376 }, -- Timeworn Mace
				{ 10, 18392 }, -- Distracting Dagger
			},
		},
		{
			-- DMWTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 18340 }, -- Eidolon Talisman
				{ 2, 18344 }, -- Stonebark Gauntlets
				{ 3, 18338 }, -- Wand of Arcane Potency
				{ 5, 18333 }, -- Libram of Focus
				{ 6, 18334 }, -- Libram of Protection
				{ 7, 18332 }, -- Libram of Rapidity
			},
		},
		{
			-- DMWRevanchion
			name = AL["Revanchion"],
			npcID = 14690,
			DisplayIDs = { { 14695 } },
			AtlasMapBossID = 2,
			ContentPhase = 6,
			specialType = "scourgeInvasion",
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 23127 }, -- Cloak of Revanchion
				{ 2, 23129 }, -- Bracers of Mending
				{ 3, 23128 }, -- The Shadow's Grasp
			},
		},
		{
			-- DMWShendralarProvisioner
			name = AL["Shen'dralar Provisioner"],
			npcID = 14371,
			DisplayIDs = { { 14412 } },
			ExtraList = true,
			AtlasMapBossID = "1'",
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 18487, [PRICE_EXTRA_ITTYPE] = "money:40000" }, -- Pattern: Mooncloth Robe
				--{ 2,  18486 }, -- Mooncloth Robe
			},
		},
		{
			-- DMWHelnurath
			name = AL["Lord Hel'nurath"],
			npcID = 14506,
			DisplayIDs = { { 14556 } },
			ExtraList = true,
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 18757 }, -- Diabolic Mantle
				{ 2, 18754 }, -- Fel Hardened Bracers
				{ 3, 18755 }, -- Xorothian Firestick
				{ 4, 18756 }, -- Dreadguard's Protector
			},
		},
		DM_BOOKS,
		KEYS,
	},
}

data["DireMaulNorth"] = {
	name = AL["Dire Maul North"],
	MapID = 2557,
	--InstanceID = 429,
	SubAreaIDs = { 33774, 33775 },
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "DireMaulNorth",
	AtlasMapFile = { "DireMaulNorth", "DireMaulEnt" },
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 31, 58, 60 },
	items = {
		{
			-- DMNGuardMoldar
			name = AL["Guard Mol'dar"],
			npcID = 14326,
			Level = 59,
			DisplayIDs = { { 11561 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 18494 }, -- Denwatcher's Shoulders
				{ 2, 18493 }, -- Bulky Iron Spaulders
				{ 3, 18496 }, -- Heliotrope Cloak
				{ 4, 18497 }, -- Sublime Wristguards
				{ 5, 18498 }, -- Hedgecutter
				{ 7, 18450 }, -- Robe of Combustion
				{ 8, 18458 }, -- Modest Armguards
				{ 9, 18459 }, -- Gallant's Wristguards
				{ 10, 18451 }, -- Hyena Hide Belt
				{ 11, 18462 }, -- Jagged Bone Fist
				{ 12, 18463 }, -- Ogre Pocket Knife
				{ 13, 18464 }, -- Gordok Nose Ring
				{ 14, 18460 }, -- Unsophisticated Hand Cannon
				{ 16, 18250 }, -- Gordok Shackle Key
				{ 17, 18268 }, -- Gordok Inner Door Key
			},
		},
		{
			-- DMNStomperKreeg
			name = AL["Stomper Kreeg"],
			npcID = 14322,
			Level = 59,
			DisplayIDs = { { 11545 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 18425 }, -- Kreeg's Mug
				{ 16, "INV_Box_01", nil, AL["Sells:"], nil },
				{ 17, 18269, [PRICE_EXTRA_ITTYPE] = "money:1500" }, -- Gordok Green Grog
				{ 18, 18284, [PRICE_EXTRA_ITTYPE] = "money:1500" }, -- Kreeg's Stout Beatdown
				{ 19, 18287, [PRICE_EXTRA_ITTYPE] = "money:200" }, -- Evermurky
				{ 20, 18288, [PRICE_EXTRA_ITTYPE] = "money:1500" }, -- Molasses Firewater
				{ 21, 9260, [PRICE_EXTRA_ITTYPE] = "money:1600" }, -- Volatile Rum
			},
		},
		{
			-- DMNGuardFengus
			name = AL["Guard Fengus"],
			npcID = 14321,
			Level = 59,
			DisplayIDs = { { 11561 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 18450 }, -- Robe of Combustion
				{ 2, 18458 }, -- Modest Armguards
				{ 3, 18459 }, -- Gallant's Wristguards
				{ 4, 18451 }, -- Hyena Hide Belt
				{ 5, 18462 }, -- Jagged Bone Fist
				{ 6, 18463 }, -- Ogre Pocket Knife
				{ 7, 18464 }, -- Gordok Nose Ring
				{ 8, 18460 }, -- Unsophisticated Hand Cannon
				{ 10, 18250 }, -- Gordok Shackle Key
				{ 16, "INV_Box_01", nil, AL["Fengus's Chest"], nil },
				{ 17, 18266 }, -- Gordok Courtyard Key
			},
		},
		{
			-- DMNGuardSlipkik
			name = AL["Guard Slip'kik"],
			npcID = 14323,
			Level = 59,
			DisplayIDs = { { 11561 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 18494 }, -- Denwatcher's Shoulders
				{ 2, 18493 }, -- Bulky Iron Spaulders
				{ 3, 18496 }, -- Heliotrope Cloak
				{ 4, 18497 }, -- Sublime Wristguards
				{ 5, 18498 }, -- Hedgecutter
				{ 7, 18450 }, -- Robe of Combustion
				{ 8, 18458 }, -- Modest Armguards
				{ 9, 18459 }, -- Gallant's Wristguards
				{ 10, 18451 }, -- Hyena Hide Belt
				{ 11, 18462 }, -- Jagged Bone Fist
				{ 12, 18463 }, -- Ogre Pocket Knife
				{ 13, 18464 }, -- Gordok Nose Ring
				{ 14, 18460 }, -- Unsophisticated Hand Cannon
				{ 16, 18250 }, -- Gordok Shackle Key
			},
		},
		{
			-- DMNThimblejack
			name = AL["Knot Thimblejack's Cache"],
			AtlasMapBossID = 4,
			npcID = 14338,
			Level = 58,
			DisplayIDs = { { 7125, AL["Knot Thimblejack"] } },
			ObjectID = 179501,
			[NORMAL_DIFF] = {
				{ 1, 18414 }, -- Pattern: Belt of the Archmage
				{ 5, 18415 }, -- Pattern: Felcloth Gloves
				{ 6, 18416 }, -- Pattern: Inferno Gloves
				{ 7, 18417 }, -- Pattern: Mooncloth Gloves
				{ 8, 18418 }, -- Pattern: Cloak of Warding
				{ 10, 18258 }, -- Gordok Ogre Suit
				{ 11, 18240 }, -- Ogre Tannin
				{ 16, 18517 }, -- Pattern: Chromatic Cloak
				{ 17, 18518 }, -- Pattern: Hide of the Wild
				{ 18, 18519 }, -- Pattern: Shifting Cloak
				{ 20, 18514 }, -- Pattern: Girdle of Insight
				{ 21, 18515 }, -- Pattern: Mongoose Boots
				{ 22, 18516 }, -- Pattern: Swift Flight Bracers
			},
		},
		{
			-- DMNCaptainKromcrush
			name = AL["Captain Kromcrush"],
			npcID = 14325,
			Level = 61,
			DisplayIDs = { { 11564 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 18503 }, -- Kromcrush's Chestplate
				{ 2, 18505 }, -- Mugger's Belt
				{ 3, 18507 }, -- Boots of the Full Moon
				{ 4, 18502 }, -- Monstrous Glaive
			},
		},
		{
			-- DMNChoRush
			name = AL["Cho'Rush the Observer"],
			npcID = 14324,
			Level = 60,
			DisplayIDs = { { 11537 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 18490 }, -- Insightful Hood
				{ 2, 18483 }, -- Mana Channeling Wand
				{ 3, 18485 }, -- Observer's Shield
				{ 4, 18484 }, -- Cho'Rush's Blade
			},
		},
		{
			-- DMNKingGordok
			name = AL["King Gordok"],
			npcID = 11501,
			Level = 62,
			DisplayIDs = { { 11583 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 18526 }, -- Crown of the Ogre King
				{ 2, 18525 }, -- Bracers of Prosperity
				{ 3, 18527 }, -- Harmonious Gauntlets
				{ 4, 18524 }, -- Leggings of Destruction
				{ 5, 18521 }, -- Grimy Metal Boots
				{ 6, 18522 }, -- Band of the Ogre King
				{ 7, 18523 }, -- Brightly Glowing Stone
				{ 8, 18520 }, -- Barbarous Blade
				{ 10, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 11, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 12, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
				{ 16, 19258 }, -- Ace of Warlords
				{ 18, 18780 }, -- Top Half of Advanced Armorsmithing: Volume I
			},
		},
		{
			-- DMNTRIBUTERUN
			name = AL["Tribute"],
			ExtraList = true,
			npcID = 14324,
			ObjectID = 179564,
			[NORMAL_DIFF] = {
				{ 1, 18538 }, -- Treant's Bane
				{ 3, 18528 }, -- Cyclone Spaulders
				{ 4, 18495 }, -- Redoubt Cloak
				{ 5, 18532 }, -- Mindsurge Robe
				{ 6, 18530 }, -- Ogre Forged Hauberk
				{ 7, 18533 }, -- Gordok Bracers of Power
				{ 8, 18529 }, -- Elemental Plate Girdle
				{ 9, 18500 }, -- Tarnished Elven Ring
				{ 10, 18537 }, -- Counterattack Lodestone
				{ 11, 18499 }, -- Barrier Shield
				{ 12, 18531 }, -- Unyielding Maul
				{ 13, 18534 }, -- Rod of the Ogre Magi
				{ 16, 18479 }, -- Carrion Scorpid Helm
				{ 17, 18480 }, -- Scarab Plate Helm
				{ 18, 18478 }, -- Hyena Hide Jerkin
				{ 19, 18475 }, -- Oddly Magical Belt
				{ 20, 18477 }, -- Shaggy Leggings
				{ 21, 18476 }, -- Mud Stained Boots
				{ 22, 18482 }, -- Ogre Toothpick Shooter
				{ 23, 18481 }, -- Skullcracking Mace
				{ 25, 18655 }, -- Schematic: Major Recombobulator
				{ 26, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 27, 18490 }, -- Insightful Hood
				{ 28, 18485 }, -- Observer's Shield
				{ 29, 18484 }, -- Cho'Rush's Blade
				{ 30, 18483 }, -- Mana Channeling Wand
			},
		},
		{
			-- DMNTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 18250 }, -- Gordok Shackle Key
				{ 3, 18333 }, -- Libram of Focus
				{ 4, 18334 }, -- Libram of Protection
				{ 5, 18332 }, -- Libram of Rapidity
				{ 7, 18640 }, -- Happy Fun Rock
			},
		},
		DM_BOOKS,
		KEYS,
	},
}

data["Scholomance"] = {
	MapID = 2057,
	InstanceID = 289,
	SubAreaIDs = {
		32549,
		32574,
		32567,
		32577,
		32566,
		32565,
		32581,
		32579,
		32573,
		32568,
		32576,
		32569,
	},
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Scholomance",
	AtlasMapFile = "CL_Scholomance",
	AtlasMapFile_AL = "Scholomance",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 45, 58, 60 },
	items = {
		{
			-- SCHOLOBlood
			name = AL["Blood Steward of Kirtonos"],
			npcID = 14861,
			Level = 61,
			SubAreaID = 32573,
			DisplayIDs = { { 10925 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 13523 }, -- Blood of Innocents
			},
		},
		{
			-- SCHOLOKirtonostheHerald
			name = AL["Kirtonos the Herald"],
			npcID = 10506,
			Level = 60,
			SubAreaID = 32574,
			DisplayIDs = { { 143673 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 16734 }, -- Boots of Valor
				{ 3, 13960 }, -- Heart of the Fiend
				{ 4, 13955 }, -- Stoneform Shoulders
				{ 5, 13969 }, -- Loomguard Armbraces
				{ 6, 13957 }, -- Gargoyle Slashers
				{ 7, 13956 }, -- Clutch of Andros
				{ 8, 13967 }, -- Windreaver Greaves
				{ 9, 14024 }, -- Frightalon
				{ 10, 13983 }, -- Gravestone War Axe
			},
		},
		{
			-- SCHOLOJandiceBarov
			name = AL["Jandice Barov"],
			npcID = 10503,
			Level = 61,
			DisplayIDs = { { 11073 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 16701 }, -- Dreadmist Mantle
				{ 3, 14548 }, -- Royal Cap Spaulders
				{ 4, 18689 }, -- Phantasmal Cloak
				{ 5, 14543 }, -- Darkshade Gloves
				{ 6, 14545 }, -- Ghostloom Leggings
				{ 7, 18690 }, -- Wraithplate Leggings
				{ 8, 14541 }, -- Barovian Family Sword
				{ 9, 22394 }, -- Staff of Metanoia
				{ 12, 13523 }, -- Blood of Innocents
			},
		},
		{
			-- SCHOLORattlegore
			name = AL["Rattlegore"],
			npcID = 11622,
			Level = 61,
			SubAreaID = 32577,
			DisplayIDs = { { 12073 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 16711 }, -- Shadowcraft Boots
				{ 3, 14539 }, -- Bone Ring Helm
				{ 4, 14538 }, -- Deadwalker Mantle
				{ 5, 18686 }, -- Bone Golem Shoulders
				{ 6, 14537 }, -- Corpselight Greaves
				{ 7, 14528 }, -- Rattlecage Buckler
				{ 8, 14531 }, -- Frightskull Shaft
				{ 10, 18782 }, -- Top Half of Advanced Armorsmithing: Volume II
				{ 12, 13873 }, -- Viewing Room Key
			},
		},
		{
			-- SCHOLODeathKnight
			name = AL["Death Knight Darkreaver"],
			npcID = 14516,
			Level = 61,
			SubAreaID = 32577,
			DisplayIDs = { { 14591 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 18760 }, -- Necromantic Band
				{ 2, 18761 }, -- Oblivion's Touch
				{ 3, 18758 }, -- Specter's Blade
				{ 4, 18759 }, -- Malicious Axe
			},
		},
		{
			-- SCHOLOMarduk
			name = AL["Marduk Blackpool"],
			npcID = 10433,
			Level = 58,
			SubAreaID = 32576,
			DisplayIDs = { { 10248 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 18692 }, -- Death Knight Sabatons
				{ 2, 14576 }, -- Ebon Hilt of Marduk
			},
		},
		{
			-- SCHOLOVectus
			name = AL["Vectus"],
			npcID = 10432,
			Level = 60,
			SubAreaID = 32576,
			DisplayIDs = { { 2606 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 18691 }, -- Dark Advisor's Pendant
				{ 2, 14577 }, -- Skullsmoke Pants
			},
		},
		{
			-- SCHOLORasFrostwhisper
			name = AL["Ras Frostwhisper"],
			npcID = 10508,
			Level = 62,
			SubAreaID = 32579,
			DisplayIDs = { { 7919 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 13314 }, -- Alanna's Embrace
				{ 3, 16689 }, -- Magister's Mantle
				{ 5, 14503 }, -- Death's Clutch
				{ 6, 14340 }, -- Freezing Lich Robes
				{ 7, 18693 }, -- Shivery Handwraps
				{ 8, 14525 }, -- Boneclenched Gauntlets
				{ 9, 14502 }, -- Frostbite Girdle
				{ 10, 14522 }, -- Maelstrom Leggings
				{ 11, 18694 }, -- Shadowy Mail Greaves
				{ 12, 18695 }, -- Spellbound Tome
				{ 13, 18696 }, -- Intricately Runed Shield
				{ 14, 13952 }, -- Iceblade Hacker
				{ 15, 14487 }, -- Bonechill Hammer
				{ 16, 13521 }, -- Recipe: Flask of Supreme Power
			},
		},
		{
			-- SCHOLOInstructorMalicia
			name = AL["Instructor Malicia"],
			npcID = 10505,
			Level = 60,
			SubAreaID = 32567,
			DisplayIDs = { { 11069 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 16710 }, -- Shadowcraft Bracers
				{ 4, 18681 }, -- Burial Shawl
				{ 5, 14633 }, -- Necropile Mantle
				{ 6, 14626 }, -- Necropile Robe
				{ 7, 14637 }, -- Cadaverous Armor
				{ 8, 14611 }, -- Bloodmail Hauberk
				{ 9, 14624 }, -- Deathbone Chestplate
				{ 10, 14629 }, -- Necropile Cuffs
				{ 11, 14640 }, -- Cadaverous Gloves
				{ 12, 14615 }, -- Bloodmail Gauntlets
				{ 13, 14622 }, -- Deathbone Gauntlets
				{ 14, 14636 }, -- Cadaverous Belt
				{ 15, 14614 }, -- Bloodmail Belt
				{ 16, 14620 }, -- Deathbone Girdle
				{ 17, 14632 }, -- Necropile Leggings
				{ 18, 14638 }, -- Cadaverous Leggings
				{ 19, 18682 }, -- Ghoul Skin Leggings
				{ 20, 14612 }, -- Bloodmail Legguards
				{ 21, 14623 }, -- Deathbone Legguards
				{ 22, 14631 }, -- Necropile Boots
				{ 23, 14641 }, -- Cadaverous Walkers
				{ 24, 14616 }, -- Bloodmail Boots
				{ 25, 14621 }, -- Deathbone Sabatons
				{ 26, 18684 }, -- Dimly Opalescent Ring
				{ 27, 23201 }, -- Libram of Divinity
				{ 28, 23200 }, -- Totem of Sustaining
				{ 29, 18680 }, -- Ancient Bone Bow
				{ 30, 18683 }, -- Hammer of the Vesper
			},
		},
		{
			-- SCHOLODoctorTheolenKrastinov
			name = AL["Doctor Theolen Krastinov"],
			npcID = 11261,
			Level = 60,
			SubAreaID = 32565,
			DisplayIDs = { { 10901 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 16684 }, -- Magister's Gloves
				{ 2, 14617 }, -- Sawbones Shirt
				{ 4, 18681 }, -- Burial Shawl
				{ 5, 14633 }, -- Necropile Mantle
				{ 6, 14626 }, -- Necropile Robe
				{ 7, 14637 }, -- Cadaverous Armor
				{ 8, 14611 }, -- Bloodmail Hauberk
				{ 9, 14624 }, -- Deathbone Chestplate
				{ 10, 14629 }, -- Necropile Cuffs
				{ 11, 14640 }, -- Cadaverous Gloves
				{ 12, 14615 }, -- Bloodmail Gauntlets
				{ 13, 14622 }, -- Deathbone Gauntlets
				{ 14, 14636 }, -- Cadaverous Belt
				{ 15, 14614 }, -- Bloodmail Belt
				{ 16, 14620 }, -- Deathbone Girdle
				{ 17, 14632 }, -- Necropile Leggings
				{ 18, 14638 }, -- Cadaverous Leggings
				{ 19, 18682 }, -- Ghoul Skin Leggings
				{ 20, 14612 }, -- Bloodmail Legguards
				{ 21, 14623 }, -- Deathbone Legguards
				{ 22, 14631 }, -- Necropile Boots
				{ 23, 14641 }, -- Cadaverous Walkers
				{ 24, 14616 }, -- Bloodmail Boots
				{ 25, 14621 }, -- Deathbone Sabatons
				{ 26, 18684 }, -- Dimly Opalescent Ring
				{ 27, 23201 }, -- Libram of Divinity
				{ 28, 23200 }, -- Totem of Sustaining
				{ 29, 18680 }, -- Ancient Bone Bow
				{ 30, 18683 }, -- Hammer of the Vesper
			},
		},
		{
			-- SCHOLOLorekeeperPolkelt
			name = AL["Lorekeeper Polkelt"],
			npcID = 10901,
			Level = 60,
			SubAreaID = 32566,
			DisplayIDs = { { 11492 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 16705 }, -- Dreadmist Wraps
				{ 4, 18681 }, -- Burial Shawl
				{ 5, 14633 }, -- Necropile Mantle
				{ 6, 14626 }, -- Necropile Robe
				{ 7, 14637 }, -- Cadaverous Armor
				{ 8, 14611 }, -- Bloodmail Hauberk
				{ 9, 14624 }, -- Deathbone Chestplate
				{ 10, 14629 }, -- Necropile Cuffs
				{ 11, 14640 }, -- Cadaverous Gloves
				{ 12, 14615 }, -- Bloodmail Gauntlets
				{ 13, 14622 }, -- Deathbone Gauntlets
				{ 14, 14636 }, -- Cadaverous Belt
				{ 15, 14614 }, -- Bloodmail Belt
				{ 16, 14620 }, -- Deathbone Girdle
				{ 17, 14632 }, -- Necropile Leggings
				{ 18, 14638 }, -- Cadaverous Leggings
				{ 19, 18682 }, -- Ghoul Skin Leggings
				{ 20, 14612 }, -- Bloodmail Legguards
				{ 21, 14623 }, -- Deathbone Legguards
				{ 22, 14631 }, -- Necropile Boots
				{ 23, 14641 }, -- Cadaverous Walkers
				{ 24, 14616 }, -- Bloodmail Boots
				{ 25, 14621 }, -- Deathbone Sabatons
				{ 26, 18684 }, -- Dimly Opalescent Ring
				{ 27, 23201 }, -- Libram of Divinity
				{ 28, 23200 }, -- Totem of Sustaining
				{ 29, 18680 }, -- Ancient Bone Bow
				{ 30, 18683 }, -- Hammer of the Vesper
			},
		},
		{
			-- SCHOLOTheRavenian
			name = AL["The Ravenian"],
			npcID = 10507,
			Level = 60,
			SubAreaID = 32569,
			DisplayIDs = { { 10433 } },
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 16716 }, -- Wildheart Belt
				{ 4, 18681 }, -- Burial Shawl
				{ 5, 14633 }, -- Necropile Mantle
				{ 6, 14626 }, -- Necropile Robe
				{ 7, 14637 }, -- Cadaverous Armor
				{ 8, 14611 }, -- Bloodmail Hauberk
				{ 9, 14624 }, -- Deathbone Chestplate
				{ 10, 14629 }, -- Necropile Cuffs
				{ 11, 14640 }, -- Cadaverous Gloves
				{ 12, 14615 }, -- Bloodmail Gauntlets
				{ 13, 14622 }, -- Deathbone Gauntlets
				{ 14, 14636 }, -- Cadaverous Belt
				{ 15, 14614 }, -- Bloodmail Belt
				{ 16, 14620 }, -- Deathbone Girdle
				{ 17, 14632 }, -- Necropile Leggings
				{ 18, 14638 }, -- Cadaverous Leggings
				{ 19, 18682 }, -- Ghoul Skin Leggings
				{ 20, 14612 }, -- Bloodmail Legguards
				{ 21, 14623 }, -- Deathbone Legguards
				{ 22, 14631 }, -- Necropile Boots
				{ 23, 14641 }, -- Cadaverous Walkers
				{ 24, 14616 }, -- Bloodmail Boots
				{ 25, 14621 }, -- Deathbone Sabatons
				{ 26, 18684 }, -- Dimly Opalescent Ring
				{ 27, 23201 }, -- Libram of Divinity
				{ 28, 23200 }, -- Totem of Sustaining
				{ 29, 18680 }, -- Ancient Bone Bow
				{ 30, 18683 }, -- Hammer of the Vesper
			},
		},
		{
			-- SCHOLOLordAlexeiBarov
			name = AL["Lord Alexei Barov"],
			npcID = 10504,
			Level = 60,
			SubAreaID = 32549,
			DisplayIDs = { { 11072 } },
			AtlasMapBossID = 12,
			[NORMAL_DIFF] = {
				{ 1, 16722 }, -- Lightforge Bracers
				{ 4, 18681 }, -- Burial Shawl
				{ 5, 14633 }, -- Necropile Mantle
				{ 6, 14626 }, -- Necropile Robe
				{ 7, 14637 }, -- Cadaverous Armor
				{ 8, 14611 }, -- Bloodmail Hauberk
				{ 9, 14624 }, -- Deathbone Chestplate
				{ 10, 14629 }, -- Necropile Cuffs
				{ 11, 14640 }, -- Cadaverous Gloves
				{ 12, 14615 }, -- Bloodmail Gauntlets
				{ 13, 14622 }, -- Deathbone Gauntlets
				{ 14, 14636 }, -- Cadaverous Belt
				{ 15, 14614 }, -- Bloodmail Belt
				{ 16, 14620 }, -- Deathbone Girdle
				{ 17, 14632 }, -- Necropile Leggings
				{ 18, 14638 }, -- Cadaverous Leggings
				{ 19, 18682 }, -- Ghoul Skin Leggings
				{ 20, 14612 }, -- Bloodmail Legguards
				{ 21, 14623 }, -- Deathbone Legguards
				{ 22, 14631 }, -- Necropile Boots
				{ 23, 14641 }, -- Cadaverous Walkers
				{ 24, 14616 }, -- Bloodmail Boots
				{ 25, 14621 }, -- Deathbone Sabatons
				{ 26, 18684 }, -- Dimly Opalescent Ring
				{ 27, 23201 }, -- Libram of Divinity
				{ 28, 23200 }, -- Totem of Sustaining
				{ 29, 18680 }, -- Ancient Bone Bow
				{ 30, 18683 }, -- Hammer of the Vesper
			},
		},
		{
			-- SCHOLOLadyIlluciaBarov
			name = AL["Lady Illucia Barov"],
			npcID = 10502,
			Level = 60,
			SubAreaID = 32568,
			DisplayIDs = { { 11835 } },
			AtlasMapBossID = 13,
			[NORMAL_DIFF] = {
				{ 4, 18681 }, -- Burial Shawl
				{ 5, 14633 }, -- Necropile Mantle
				{ 6, 14626 }, -- Necropile Robe
				{ 7, 14637 }, -- Cadaverous Armor
				{ 8, 14611 }, -- Bloodmail Hauberk
				{ 9, 14624 }, -- Deathbone Chestplate
				{ 10, 14629 }, -- Necropile Cuffs
				{ 11, 14640 }, -- Cadaverous Gloves
				{ 12, 14615 }, -- Bloodmail Gauntlets
				{ 13, 14622 }, -- Deathbone Gauntlets
				{ 14, 14636 }, -- Cadaverous Belt
				{ 15, 14614 }, -- Bloodmail Belt
				{ 16, 14620 }, -- Deathbone Girdle
				{ 17, 14632 }, -- Necropile Leggings
				{ 18, 14638 }, -- Cadaverous Leggings
				{ 19, 18682 }, -- Ghoul Skin Leggings
				{ 20, 14612 }, -- Bloodmail Legguards
				{ 21, 14623 }, -- Deathbone Legguards
				{ 22, 14631 }, -- Necropile Boots
				{ 23, 14641 }, -- Cadaverous Walkers
				{ 24, 14616 }, -- Bloodmail Boots
				{ 25, 14621 }, -- Deathbone Sabatons
				{ 26, 18684 }, -- Dimly Opalescent Ring
				{ 27, 23201 }, -- Libram of Divinity
				{ 28, 23200 }, -- Totem of Sustaining
				{ 29, 18680 }, -- Ancient Bone Bow
				{ 30, 18683 }, -- Hammer of the Vesper
			},
		},
		{
			-- SCHOLODarkmasterGandling
			name = AL["Darkmaster Gandling"],
			npcID = 1853,
			Level = 61,
			SubAreaID = 32581,
			DisplayIDs = { { 11070 } },
			AtlasMapBossID = 14,
			[NORMAL_DIFF] = {
				{ 1, 13937 }, -- Headmaster's Charge
				{ 2, 14514 }, -- Pattern: Robe of the Void
				{ 4, 16693 }, -- Devout Crown
				{ 5, 16686 }, -- Magister's Crown
				{ 6, 16698 }, -- Dreadmist Mask
				{ 7, 16707 }, -- Shadowcraft Cap
				{ 8, 16720 }, -- Wildheart Cowl
				{ 9, 16677 }, -- Beaststalker's Cap
				{ 10, 16667 }, -- Coif of Elements
				{ 11, 16727 }, -- Lightforge Helm
				{ 12, 16731 }, -- Helm of Valor
				{ 14, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 15, 56107 }, -- Bottom Half of Advanced Gemology II
				{ 16, 13944 }, -- Tombstone Breastplate
				{ 17, 13951 }, -- Vigorsteel Vambraces
				{ 18, 13950 }, -- Detention Strap
				{ 19, 13398 }, -- Boots of the Shrieker
				{ 20, 22433 }, -- Don Mauricio's Band of Domination
				{ 21, 13938 }, -- Bonecreeper Stylus
				{ 22, 13953 }, -- Silent Fang
				{ 23, 13964 }, -- Witchblade
				{ 25, 19276 }, -- Ace of Portals
				{ 27, 13501 }, -- Recipe: Major Mana Potion
			},
		},
		{
			-- SCHOLOTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 16685 }, -- Magister's Belt
				{ 2, 16702 }, -- Dreadmist Belt
				{ 3, 16710 }, -- Shadowcraft Bracers
				{ 4, 16714 }, -- Wildheart Bracers
				{ 5, 16716 }, -- Wildheart Belt
				{ 6, 16671 }, -- Bindings of Elements
				{ 7, 16722 }, -- Lightforge Bracers
				{ 9, 12843 }, -- Corruptor's Scourgestone
				{ 10, 12841 }, -- Invader's Scourgestone
				{ 11, 12840 }, -- Minion's Scourgestone
				{ 13, 20520 }, -- Dark Rune
				{ 14, 12753 }, -- Skin of Shadow
				{ 16, 18698 }, -- Tattered Leather Hood
				{ 17, 18699 }, -- Icy Tomb Spaulders
				{ 18, 14536 }, -- Bonebrace Hauberk
				{ 19, 18700 }, -- Malefic Bracers
				{ 20, 18702 }, -- Belt of the Ordained
				{ 21, 18697 }, -- Coldstone Slippers
				{ 22, 18701 }, -- Innervating Band
				{ 24, 16254 }, -- Formula: Enchant Weapon - Lifestealing
				{ 25, 16255 }, -- Formula: Enchant 2H Weapon - Major Spirit
				{ 26, 15773 }, -- Pattern: Wicked Leather Armor
				{ 27, 15776 }, -- Pattern: Runic Leather Armor
				{ 29, 13920 }, -- Healthy Dragon Scale
			},
		},
		{
			-- SCHOLOLordB
			name = AL["Lord Blackwood"],
			npcID = 14695,
			DisplayIDs = { { 14699 } },
			AtlasMapBossID = 2,
			ContentPhase = 6,
			specialType = "scourgeInvasion",
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 23132 }, -- Lord Blackwood's Blade
				{ 2, 23156 }, -- Blackwood's Thigh
				{ 3, 23139 }, -- Lord Blackwood's Buckler
			},
		},
		{
			-- SCHOLOKormok
			name = AL["Kormok"].." - "..format(AL["Tier %s Sets"], "0.5"),
			npcID = 16118,
			DisplayIDs = { { 16020 } },
			ExtraList = true,
			ContentPhase = 5,
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 22303 }, -- Ironweave Pants
				{ 2, 22326 }, -- Amalgam's Band
				{ 3, 22331 }, -- Band of the Steadfast Hero
				{ 4, 22332 }, -- Blade of Necromancy
				{ 5, 22333 }, -- Hammer of Divine Might
			},
		},
		KEYS,
	},
}

data["Stratholme"] = {
	MapID = 2017,
	InstanceID = 329,
	SubAreaIDs = {
		-- Living
		32319,
		32320,
		32367,
		32331,
		32357,
		32281,
		32285,
		32277,
		-- Undead
		32342,
		32322,
		32303,
		32301,
		32352,
		-- Ziggurats
		32344,
		32345,
		32349,
	},
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Stratholme",
	AtlasMapFile = "CL_Stratholme",
	AtlasMapFile_AL = "Stratholme",
	ContentType = DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = GetForVersion({ 37, 58, 60 }, { 45, 58, 60 }),
	items = {
		{
			-- STRATSkull
			name = AL["Skul"],
			NameColor = GREEN,
			npcID = 10393,
			Level = 58,
			DisplayIDs = { { 2606 } },
			AtlasMapBossID = 1,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13395 }, -- Skul's Fingerbone Claws
				{ 2, 13394 }, -- Skul's Cold Embrace
				{ 3, 13396 }, -- Skul's Ghastly Touch
			},
		},
		{
			-- STRATStratholmeCourier
			name = AL["Stratholme Courier"],
			NameColor = GREEN,
			npcID = 11082,
			Level = 57,
			DisplayIDs = { { 10547 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 13303 }, -- Crusaders' Square Postbox Key
				{ 2, 13305 }, -- Elders' Square Postbox Key
				{ 3, 13304 }, -- Festival Lane Postbox Key
				{ 4, 13307 }, -- Fras Siabi's Postbox Key
				{ 5, 13306 }, -- King's Square Postbox Key
				{ 6, 13302 }, -- Market Row Postbox Key
			},
		},
		{
			-- STRATHearthsingerForresten
			name = AL["Hearthsinger Forresten"],
			NameColor = GREEN,
			npcID = 10558,
			Level = 57,
			SubAreaID = 32277,
			DisplayIDs = { { 10482 } },
			AtlasMapBossID = 3,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 16682 }, -- Magister's Boots
				{ 3, 13378 }, -- Songbird Blouse
				{ 4, 13384 }, -- Rainbow Girdle
				{ 5, 13383 }, -- Woollies of the Prancing Minstrel
				{ 6, 13379 }, -- Piccolo of the Flaming Fire
			},
		},
		{
			-- STRATTheUnforgiven
			name = AL["The Unforgiven"],
			NameColor = GREEN,
			npcID = 10516,
			Level = 57,
			SubAreaID = 32281,
			DisplayIDs = { { 10771 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 16717 }, -- Wildheart Gloves
				{ 3, 13404 }, -- Mask of the Unforgiven
				{ 4, 13405 }, -- Wailing Nightbane Pauldrons
				{ 5, 13409 }, -- Tearfall Bracers
				{ 6, 13408 }, -- Soul Breaker
			},
		},
		{
			-- STRATPostmaster
			name = AL["Postmaster Malown"],
			NameColor = GREEN,
			npcID = 11143,
			Level = 60,
			DisplayIDs = { { 10669 } },
			AtlasMapBossID = "6'",
			[NORMAL_DIFF] = {
				{ 1, 13390 }, -- The Postmaster's Band
				{ 2, 13388 }, -- The Postmaster's Tunic
				{ 3, 13389 }, -- The Postmaster's Trousers
				{ 4, 13391 }, -- The Postmaster's Treads
				{ 5, 13392 }, -- The Postmaster's Seal
				{ 6, 13393 }, -- Malown's Slam
			},
		},
		{
			-- STRATTimmytheCruel
			name = AL["Timmy the Cruel"],
			NameColor = GREEN,
			npcID = 10808,
			Level = 58,
			SubAreaID = 32319,
			DisplayIDs = { { 571 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 16724 }, -- Lightforge Gauntlets
				{ 3, 13400 }, -- Vambraces of the Sadist
				{ 4, 13403 }, -- Grimgore Noose
				{ 5, 13402 }, -- Timmy's Galoshes
				{ 6, 13401 }, -- The Cruel Hand of Timmy
			},
		},
		{
			-- STRATMalorsStrongbox
			name = AL["Malor the Zealous"],
			NameColor = GREEN,
			npcID = 11032,
			ObjectID = 176112,
			Level = 60,
			SubAreaID = 32319,
			DisplayIDs = { { 10458 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, AL["Malors Strongbox"], nil },
				{ 2, 12845 }, -- Medallion of Faith
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 81017 }, -- Girdle of Fading Hope
				{ 18, 81019 }, -- Gauntlets of Myrmidon
				{ 19, 81124 }, -- Helmet of the Scarlet Avenger
				{ 20, 81131 }, -- Helmet of the Scarlet Avenger
				{ 21, 81123 }, -- Crimson Defender's Leggings
				{ 22, 81122 }, -- Bloodfallen Cloak
				{ 23, 81016 }, -- Bleeding Heart Talisman
				{ 24, 81125 }, -- Inquisitor's Orb
				{ 25, 81018 }, -- Crimson Spellblade
				{ 26, 83575 }, -- Codex of Smite IX
			},
		},
		{
			-- STRATCrimsonHammersmith
			name = AL["Crimson Hammersmith"],
			NameColor = GREEN,
			npcID = 11120,
			Level = 60,
			SubAreaID = 32357,
			DisplayIDs = { { 10637 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 18781 }, -- Bottom Half of Advanced Armorsmithing: Volume II
			},
		},
		{
			-- STRATCannonMasterWilley
			name = AL["Cannon Master Willey"],
			NameColor = GREEN,
			npcID = 10997,
			Level = 60,
			SubAreaID = 32357,
			DisplayIDs = { { 10674 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 16708 }, -- Shadowcraft Spaulders
				{ 3, 22407 }, -- Helm of the New Moon
				{ 4, 22403 }, -- Nacreous Shell Necklace
				{ 5, 22405 }, -- Mantle of the Scarlet Crusade
				{ 6, 18721 }, -- Barrage Girdle
				{ 7, 13381 }, -- Master Cannoneer Boots
				{ 8, 13382 }, -- Cannonball Runner
				{ 9, 13380 }, -- Willey's Portable Howitzer
				{ 10, 13377 }, -- Miniature Cannon Balls
				{ 11, 22404 }, -- Willey's Back Scratcher
				{ 12, 22406 }, -- Redemption
				{ 14, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 15, 53018, 42202 }, -- Schematic: Enchanted Thorium Shells
				{ 16, 12839 }, -- Plans: Heartseeker
			},
		},
		{
			-- STRATArchivistGalford
			name = AL["Archivist Galford"],
			NameColor = GREEN,
			npcID = 10811,
			Level = 60,
			SubAreaID = 32331,
			DisplayIDs = { { 10544 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 16692 }, -- Devout Gloves
				{ 3, 13386 }, -- Archivist Cape
				{ 4, 13387 }, -- Foresight Girdle
				{ 5, 18716 }, -- Ash Covered Boots
				{ 6, 13385 }, -- Tome of Knowledge
				{ 8, 12811 }, -- Righteous Orb
				{ 10, 22897 }, -- Tome of Conjure Food VII
			},
		},
		{
			-- STRATBalnazzar
			name = AL["Balnazzar"],
			NameColor = GREEN,
			npcID = { 10812, 10813 },
			Level = 62,
			SubAreaID = 32367,
			DisplayIDs = { { 10545, AL["Grand Crusader Dathrohan"] }, { 10691, AL["Balnazzar"] } },
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 13353 }, -- Book of the Dead
				{ 2, 14512 }, -- Pattern: Truefaith Vestments
				{ 4, 16725 }, -- Lightforge Boots
				{ 6, 13359 }, -- Crown of Tyranny
				{ 7, 18718 }, -- Grand Crusader's Helm
				{ 8, 12103 }, -- Star of Mystaria
				{ 9, 18720 }, -- Shroud of the Nathrezim
				{ 10, 13358 }, -- Wyrmtongue Shoulders
				{ 11, 13369 }, -- Fire Striders
				{ 12, 13360 }, -- Gift of the Elven Magi
				{ 13, 18717 }, -- Hammer of the Grand Crusader
				{ 14, 22334 }, -- Band of Mending
				{ 15, 13348 }, -- Demonshear
				{ 16, 13520 }, -- Recipe: Flask of Distilled Wisdom
				{ 18, 13250 }, -- Head of Balnazzar
				{ 20, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 21, 83501, 60288 }, -- Plans: Rune-Etched Greaves
				{ 22, 83502, 60289 }, -- Plans: Rune-Etched Legplates
				{ 23, 83503, 60290 }, -- Plans: Rune-Etched Breastplate
				{ 24, 83504, 60291 }, -- Plans: Rune-Etched Crown
				{ 25, 83505, 60292 }, -- Plans: Rune-Etched Mantle
				{ 26, 83506, 60287 }, -- Plans: Rune-Etched Grips
				{ 27, 83500 }, -- Plans: Untempered Runeblade
			},
		},
		{
			-- STRATMagistrateBarthilas
			name = AL["Magistrate Barthilas"],
			NameColor = PURP,
			npcID = 10435,
			Level = 58,
			SubAreaID = 32342,
			DisplayIDs = { { 10433 } },
			AtlasMapBossID = 12,
			[NORMAL_DIFF] = {
				{ 1, 18727 }, -- Crimson Felt Hat
				{ 2, 13376 }, -- Royal Tribunal Cloak
				{ 3, 18726 }, -- Magistrate's Cuffs
				{ 4, 18722 }, -- Death Grips
				{ 5, 23198 }, -- Idol of Brutality
				{ 6, 18725 }, -- Peacemaker
				{ 8, 12382 }, -- Key to the City
			},
		},
		{
			-- STRATStonespine
			name = AL["Stonespine"],
			NameColor = PURP,
			npcID = 10809,
			Level = 60,
			SubAreaID = 32303,
			DisplayIDs = { { 7856 } },
			AtlasMapBossID = 14,
			specialType = "rare",
			[NORMAL_DIFF] = {
				{ 1, 13397 }, -- Stoneskin Gargoyle Cape
				{ 2, 13954 }, -- Verdant Footpads
				{ 3, 13399 }, -- Gargoyle Shredder Talons
			},
		},
		{
			-- STRATBaronessAnastari
			name = AL["Baroness Anastari"],
			NameColor = PURP,
			npcID = 10436,
			Level = 59,
			SubAreaID = 32344,
			DisplayIDs = { { 10698 } },
			AtlasMapBossID = 15,
			[NORMAL_DIFF] = {
				{ 1, 16704 }, -- Dreadmist Sandals
				{ 3, 18728 }, -- Anastari Heirloom
				{ 4, 18730 }, -- Shadowy Laced Handwraps
				{ 5, 18729 }, -- Screeching Bow
				{ 6, 13534 }, -- Banshee Finger
				{ 8, 13538 }, -- Windshrieker Pauldrons
				{ 9, 13535 }, -- Coldtouch Phantom Wraps
				{ 10, 13537 }, -- Chillhide Bracers
				{ 11, 13539 }, -- Banshee's Touch
				{ 12, 13514 }, -- Wail of the Banshee
			},
		},
		{
			-- STRATBlackGuardSwordsmith
			name = AL["Black Guard Swordsmith"],
			NameColor = PURP,
			npcID = 11121,
			Level = { 61, 62 },
			SubAreaID = 32345,
			DisplayIDs = { { 775 } },
			AtlasMapBossID = 15,
			[NORMAL_DIFF] = {
				{ 1, 18783 }, -- Bottom Half of Advanced Armorsmithing: Volume III
			},
		},
		{
			-- STRATNerubenkan
			name = AL["Nerub'enkan"],
			NameColor = PURP,
			npcID = 10437,
			Level = 60,
			SubAreaID = 32345,
			DisplayIDs = { { 9793 } },
			AtlasMapBossID = 16,
			[NORMAL_DIFF] = {
				{ 1, 16675 }, -- Beaststalker's Boots
				{ 3, 18740 }, -- Thuzadin Sash
				{ 4, 18739 }, -- Chitinous Plate Legguards
				{ 5, 18738 }, -- Carapace Spine Crossbow
				{ 6, 13529 }, -- Husk of Nerub'enkan
				{ 8, 13533 }, -- Acid-etched Pauldrons
				{ 9, 13532 }, -- Darkspinner Claws
				{ 10, 13531 }, -- Crypt Stalker Leggings
				{ 11, 13530 }, -- Fangdrip Runners
				{ 12, 13508 }, -- Eye of Arachnida
			},
		},
		{
			-- STRATMalekithePallid
			name = AL["Maleki the Pallid"],
			NameColor = PURP,
			npcID = 10438,
			Level = 61,
			SubAreaID = 32349,
			DisplayIDs = { { 10546 } },
			AtlasMapBossID = 17,
			[NORMAL_DIFF] = {
				{ 1, 16691 }, -- Devout Sandals
				{ 3, 18734 }, -- Pale Moon Cloak
				{ 4, 18735 }, -- Maleki's Footwraps
				{ 5, 13524 }, -- Skull of Burning Shadows
				{ 6, 18737 }, -- Bone Slicing Hatchet
				{ 8, 13528 }, -- Twilight Void Bracers
				{ 9, 13525 }, -- Darkbind Fingers
				{ 10, 13526 }, -- Flamescarred Girdle
				{ 11, 13527 }, -- Lavawalker Greaves
				{ 12, 13509 }, -- Clutch of Foresight
				{ 16, 12833 }, -- Plans: Hammer of the Titans
			},
		},
		{
			-- STRATRamsteintheGorger
			name = AL["Ramstein the Gorger"],
			NameColor = PURP,
			npcID = 10439,
			Level = 61,
			SubAreaID = 32301,
			DisplayIDs = { { 12818 } },
			AtlasMapBossID = 18,
			[NORMAL_DIFF] = {
				{ 1, 16737 }, -- Gauntlets of Valor
				{ 3, 18723 }, -- Animated Chain Necklace
				{ 4, 13374 }, -- Soulstealer Mantle
				{ 5, 13373 }, -- Band of Flesh
				{ 6, 13515 }, -- Ramstein's Lightning Bolts
				{ 7, 13375 }, -- Crest of Retribution
				{ 8, 13372 }, -- Slavedriver's Cane
			},
		},
		{
			-- STRATBaronRivendare
			name = AL["Baron Rivendare"],
			NameColor = PURP,
			npcID = 10440,
			Level = 62,
			SubAreaID = 32352,
			DisplayIDs = { { 10729 } },
			AtlasMapBossID = 19,
			[NORMAL_DIFF] = {
				{ 1, 13335 }, -- Deathcharger's Reins
				{ 2, 13505 }, -- Runeblade of Baron Rivendare
				{ 4, 22411 }, -- Helm of the Executioner
				{ 5, 22412 }, -- Thuzadin Mantle
				{ 6, 13340 }, -- Cape of the Black Baron
				{ 7, 13346 }, -- Robes of the Exalted
				{ 8, 22409 }, -- Tunic of the Crescent Moon
				{ 9, 13344 }, -- Dracorian Gauntlets
				{ 10, 22410 }, -- Gauntlets of Deftness
				{ 11, 13345 }, -- Seal of Rivendare
				{ 12, 22408 }, -- Ritssyn's Wand of Bad Mojo
				{ 13, 13349 }, -- Scepter of the Unholy
				{ 14, 13368 }, -- Bonescraper
				{ 15, 13361 }, -- Skullforge Reaver
				{ 16, 16694 }, -- Devout Skirt
				{ 17, 16687 }, -- Magister's Leggings
				{ 18, 16699 }, -- Dreadmist Leggings
				{ 19, 16709 }, -- Shadowcraft Pants
				{ 20, 16719 }, -- Wildheart Kilt
				{ 21, 16678 }, -- Beaststalker's Pants
				{ 22, 16668 }, -- Kilt of Elements
				{ 23, 16728 }, -- Lightforge Legplates
				{ 24, 16732 }, -- Legplates of Valor
				{ 26, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 27, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 28, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
			},
		},
		{
			-- STRATTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 16697 }, -- Devout Bracers
				{ 2, 16685 }, -- Magister's Belt
				{ 3, 16702 }, -- Dreadmist Belt
				{ 4, 16710 }, -- Shadowcraft Bracers
				{ 5, 16714 }, -- Wildheart Bracers
				{ 6, 16681 }, -- Beaststalker's Bindings
				{ 7, 16671 }, -- Bindings of Elements
				{ 8, 16723 }, -- Lightforge Belt
				{ 9, 16736 }, -- Belt of Valor
				{ 11, 12811 }, -- Righteous Orb
				{ 12, 12735 }, -- Frayed Abomination Stitching
				{ 13, 12843 }, -- Corruptor's Scourgestone
				{ 14, 12841 }, -- Invader's Scourgestone
				{ 15, 12840 }, -- Minion's Scourgestone
				{ 16, 18742 }, -- Stratholme Militia Shoulderguard
				{ 17, 18743 }, -- Gracious Cape
				{ 18, 17061 }, -- Juno's Shadow
				{ 19, 18741 }, -- Morlune's Bracer
				{ 20, 18744 }, -- Plaguebat Fur Gloves
				{ 21, 18745 }, -- Sacred Cloth Leggings
				{ 22, 18736 }, -- Plaguehound Leggings
				{ 24, 16249 }, -- Formula: Enchant 2H Weapon - Major Intellect
				{ 25, 16248 }, -- Formula: Enchant Weapon - Unholy
				{ 26, 14495 }, -- Pattern: Ghostweave Pants
				{ 27, 15777 }, -- Pattern: Runic Leather Shoulders
				{ 28, 15768 }, -- Pattern: Wicked Leather Belt
				{ 29, 18658 }, -- Schematic: Ultra-Flash Shadow Reflector
				{ 30, 16052 }, -- Schematic: Voice Amplification Modulator
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 70220, 55366 }, -- Plans: Spire of Channeled Power
			},
		},
		{
			-- STRATBSPlansSerenity / STRATBSPlansCorruption
			name = AL["Plans"],
			ExtraList = true,
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 12827 }, -- Plans: Serenity
				{ 16, 12830 }, -- Plans: Corruption
			},
		},
		{
			-- STRATAtiesh
			name = AL["Atiesh"],
			NameColor = GREEN,
			ExtraList = true,
			AtlasMapBossID = 2,
			ContentPhase = 6,
			[NORMAL_DIFF] = {
				{ 1, 22736 }, -- Andonisus, Reaper of Souls
			},
		},
		{
			-- STRATBalzaphon
			name = AL["Balzaphon"],
			NameColor = GREEN,
			ExtraList = true,
			specialType = "scourgeInvasion",
			npcID = 14684,
			DisplayIDs = { { 7919 } },
			AtlasMapBossID = 2,
			ContentPhase = 6,
			[NORMAL_DIFF] = {
				{ 1, 23126 }, -- Waistband of Balzaphon
				{ 2, 23125 }, -- Chains of the Lich
				{ 3, 23124 }, -- Staff of Balzaphon
			},
		},
		{
			-- STRATSothosJarien
			name = AL["Sothos and Jarien's Heirlooms"].." - "..format(AL["Tier %s Sets"], "0.5"),
			NameColor = GREEN,
			ExtraList = true,
			ContentPhase = 5,
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 22327 }, -- Amulet of the Redeemed
				{ 2, 22301 }, -- Ironweave Robe
				{ 3, 22328 }, -- Legplates of Vigilance
				{ 4, 22334 }, -- Band of Mending
				{ 5, 22329 }, -- Scepter of Interminable Focus
			},
		},
		KEYS,
	},
}

-- ########################
-- Raids
-- ########################

data["WorldBosses"] = {
	name = AL["World Bosses"],
	AtlasMapFile = "Azuregos",
	ContentType = RAID40_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	ContentPhase = 2,
	items = {
		{
			-- AAzuregos
			name = AL["Azuregos"],
			AtlasMapFile = "Azuregos",
			npcID = 6109,
			Level = 999,
			ContentPhase = 2,
			DisplayIDs = { { 11460 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 19132 }, -- Crystal Adorned Crown
				{ 2, 18208 }, -- Drape of Benediction
				{ 3, 18541 }, -- Puissant Cape
				{ 4, 18547 }, -- Unmelting Ice Girdle
				{ 5, 18545 }, -- Leggings of Arcane Supremacy
				{ 6, 19131 }, -- Snowblind Shoes
				{ 7, 19130 }, -- Cold Snap
				{ 8, 17070 }, -- Fang of the Mystics
				{ 9, 18202 }, -- Eskhandar's Left Claw
				{ 10, 18542 }, -- Typhoon
				{ 16, 18704 }, -- Mature Blue Dragon Sinew
				{ 18, 11938 }, -- Sack of Gems
				{ 19, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 20, 13009 }, -- Cow King's Hide
				{ 21, 2564 }, -- Elven Spirit Claws
				{ 22, 13125 }, -- Elven Chain Boots
				{ 23, 13066 }, -- Wyrmslayer Spaulders
				{ 24, 13085 }, -- Horizon Choker
				{ 25, 7734 }, -- Six Demon Bag
				{ 26, 13030 }, -- Basilisk Bone
				{ 27, 13139 }, -- Guttbuster
				{ 28, 13046 }, -- Blanchard's Stout
				{ 29, 13065 }, -- Wand of Allistarj
				{ 30, 83544, 65006 }, -- Pattern: Stormscale Leggings
			},
		},
		{
			-- KKazzak
			name = AL["Lord Kazzak"],
			AtlasMapFile = "LordKazzak",
			npcID = 12397,
			Level = 999,
			ContentPhase = 2,
			DisplayIDs = { { 12449 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 18546 }, -- Infernal Headcage
				{ 2, 17111 }, -- Blazefury Medallion
				{ 3, 18204 }, -- Eskhandar's Pelt
				{ 4, 19135 }, -- Blacklight Bracer
				{ 5, 18544 }, -- Doomhide Gauntlets
				{ 6, 19134 }, -- Flayed Doomguard Belt
				{ 7, 19133 }, -- Fel Infused Leggings
				{ 8, 18543 }, -- Ring of Entropy
				{ 9, 17112 }, -- Empyrean Demolisher
				{ 10, 17113 }, -- Amberseal Keeper
				{ 12, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 13, 83545, 65003 }, -- Pattern: Robe of Sacrifice
				{ 14, 16045, 15999 }, -- Schematic: Spellpower Goggles Xtreme Plus
				{ 16, 18665 }, -- The Eye of Shadow
				{ 18, 11938 }, -- Sack of Gems
			},
		},
		{
			-- DLethon
			name = AL["Lethon"],
			AtlasMapFile = "FourDragons",
			npcID = 14888,
			Level = 999,
			ContentPhase = 4,
			DisplayIDs = { { 15365 } },
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 20628 }, -- Deviate Growth Cap
				{ 2, 20626 }, -- Black Bark Wristbands
				{ 3, 20630 }, -- Gauntlets of the Shining Light
				{ 4, 20625 }, -- Belt of the Dark Bog
				{ 5, 20627 }, -- Dark Heart Pants
				{ 6, 20629 }, -- Malignant Footguards
				{ 9, 20579 }, -- Green Dragonskin Cloak
				{ 10, 20615 }, -- Dragonspur Wraps
				{ 11, 20616 }, -- Dragonbone Wristguards
				{ 12, 20618 }, -- Gloves of Delusional Power
				{ 13, 20617 }, -- Ancient Corroded Leggings
				{ 14, 20619 }, -- Acid Inscribed Greaves
				{ 15, 20582 }, -- Trance Stone
				{ 16, 20644 }, -- Nightmare Engulfed Object
				{ 17, 20600 }, -- Malfurion's Signet Ring
				{ 24, 20580 }, -- Hammer of Bestial Fury
				{ 25, 20581 }, -- Staff of Rampant Growth
				{ 29, 20381 }, -- Dreamscale
				{ 30, 11938 }, -- Sack of Gems
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 13013 }, -- Elder Wizard's Mantle
				{ 103, 65102 }, -- Hood of Delusional Power
				{ 104, 13144 }, -- Serenity Belt
				{ 105, 13008 }, -- Dalewind Trousers
				{ 106, 13116 }, -- Spaulders of the Unseen
				{ 107, 13009 }, -- Cow King's Hide
				{ 108, 13120 }, -- Deepfury Bracers
				{ 109, 2564 }, -- Elven Spirit Claws
				{ 110, 13118 }, -- Serpentine Sash
				{ 111, 9402 }, -- Earthborn Kilt
				{ 112, 13111 }, -- Sandals of the Insurgent
				{ 113, 13133 }, -- Drakesfire Epaulets
				{ 114, 13135 }, -- Lordly Armguards
				{ 115, 13126 }, -- Battlecaller Gauntlets
				{ 116, 13130 }, -- Windrunner Legguards
				{ 117, 13125 }, -- Elven Chain Boots
				{ 118, 13073 }, -- Mugthol's Helm
				{ 119, 13066 }, -- Wyrmslayer Spaulders
				{ 120, 13067 }, -- Hydralick Armor
				{ 121, 13072 }, -- Stonegrip Gauntlets
				{ 122, 13077 }, -- Girdle of Uther
				{ 123, 13070 }, -- Sapphiron's Scale Boots
				{ 124, 13007 }, -- Mageflame Cloak
				{ 125, 13002 }, -- Lady Alizabeth's Pendant
				{ 126, 13085 }, -- Horizon Choker
				{ 127, 13091 }, -- Medallion of Grand Marshal Morris
				{ 128, 5266 }, -- Eye of Adaegus
				{ 129, 13001 }, -- Maiden's Circle
				{ 130, 13096 }, -- Band of the Hierophant
				{ 201, 7734 }, -- Six Demon Bag
				{ 202, 11302 }, -- Uther's Strength
				{ 203, 1203 }, -- Aegis of Stormwind
				{ 204, 4696 }, -- Lapidis Tankard of Tidesippe
				{ 205, 13030 }, -- Basilisk Bone
				{ 206, 13015 }, -- Serathil
				{ 207, 13003 }, -- Lord Alexander's Battle Axe
				{ 208, 13139 }, -- Guttbuster
				{ 209, 13146 }, -- Shell Launcher Shotgun
				{ 210, 13046 }, -- Blanchard's Stout
				{ 211, 13047 }, -- Twig of the World Tree
				{ 212, 13060 }, -- The Needler
				{ 213, 13036 }, -- Assassination Blade
				{ 214, 13053 }, -- Doombringer
				{ 215, 13040 }, -- Heartseeking Crossbow
				{ 216, 13004 }, -- Torch of Austen
				{ 217, 13065 }, -- Wand of Allistarj
				{ 218, 22388, 22385 }, -- Plans: Titanic Leggings
				{ 219, 22389, 22383 }, -- Plans: Sageblade
				{ 220, 22390, 22384 }, -- Plans: Persuader
				{ 221, 12698, 12625 }, -- Plans: Dawnbringer Shoulders
				{ 222, 1973 }, -- Orb of Deception
			},
		},
		{
			-- DEmeriss
			name = AL["Emeriss"],
			AtlasMapFile = "FourDragons",
			npcID = 14889,
			Level = 999,
			ContentPhase = 4,
			DisplayIDs = { { 15366 } },
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 20623 }, -- Circlet of Restless Dreams
				{ 2, 20622 }, -- Dragonheart Necklace
				{ 3, 20624 }, -- Ring of the Unliving
				{ 4, 20621 }, -- Boots of the Endless Moor
				{ 5, 20599 }, -- Polished Ironwood Crossbow
				{ 9, 20579 }, -- Green Dragonskin Cloak
				{ 10, 20615 }, -- Dragonspur Wraps
				{ 11, 20616 }, -- Dragonbone Wristguards
				{ 12, 20618 }, -- Gloves of Delusional Power
				{ 13, 20617 }, -- Ancient Corroded Leggings
				{ 14, 20619 }, -- Acid Inscribed Greaves
				{ 15, 20582 }, -- Trance Stone
				{ 16, 20644 }, -- Nightmare Engulfed Object
				{ 17, 20600 }, -- Malfurion's Signet Ring
				{ 24, 20580 }, -- Hammer of Bestial Fury
				{ 25, 20581 }, -- Staff of Rampant Growth
				{ 30, 11938 }, -- Sack of Gems
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 13013 }, -- Elder Wizard's Mantle
				{ 103, 13144 }, -- Serenity Belt
				{ 104, 13008 }, -- Dalewind Trousers
				{ 105, 13116 }, -- Spaulders of the Unseen
				{ 106, 13009 }, -- Cow King's Hide
				{ 107, 13120 }, -- Deepfury Bracers
				{ 108, 65100 }, -- Dragonspur Boots
				{ 109, 2564 }, -- Elven Spirit Claws
				{ 110, 13118 }, -- Serpentine Sash
				{ 111, 9402 }, -- Earthborn Kilt
				{ 112, 13111 }, -- Sandals of the Insurgent
				{ 113, 13133 }, -- Drakesfire Epaulets
				{ 114, 13135 }, -- Lordly Armguards
				{ 115, 13126 }, -- Battlecaller Gauntlets
				{ 116, 13130 }, -- Windrunner Legguards
				{ 117, 13125 }, -- Elven Chain Boots
				{ 118, 13073 }, -- Mugthol's Helm
				{ 119, 13066 }, -- Wyrmslayer Spaulders
				{ 120, 13067 }, -- Hydralick Armor
				{ 121, 65101 }, -- Dragonbone Waistguard
				{ 122, 13072 }, -- Stonegrip Gauntlets
				{ 123, 13077 }, -- Girdle of Uther
				{ 124, 13070 }, -- Sapphiron's Scale Boots
				{ 125, 13007 }, -- Mageflame Cloak
				{ 126, 13002 }, -- Lady Alizabeth's Pendant
				{ 127, 13085 }, -- Horizon Choker
				{ 128, 13091 }, -- Medallion of Grand Marshal Morris
				{ 129, 5266 }, -- Eye of Adaegus
				{ 130, 13001 }, -- Maiden's Circle
				{ 201, 13096 }, -- Band of the Hierophant
				{ 202, 7734 }, -- Six Demon Bag
				{ 203, 11302 }, -- Uther's Strength
				{ 204, 1203 }, -- Aegis of Stormwind
				{ 205, 4696 }, -- Lapidis Tankard of Tidesippe
				{ 206, 13030 }, -- Basilisk Bone
				{ 207, 13015 }, -- Serathil
				{ 208, 13003 }, -- Lord Alexander's Battle Axe
				{ 209, 13139 }, -- Guttbuster
				{ 210, 13146 }, -- Shell Launcher Shotgun
				{ 211, 13046 }, -- Blanchard's Stout
				{ 212, 13047 }, -- Twig of the World Tree
				{ 213, 13060 }, -- The Needler
				{ 214, 13036 }, -- Assassination Blade
				{ 215, 13053 }, -- Doombringer
				{ 216, 13040 }, -- Heartseeking Crossbow
				{ 217, 13004 }, -- Torch of Austen
				{ 218, 13065 }, -- Wand of Allistarj
				{ 219, 22388, 22385 }, -- Plans: Titanic Leggings
				{ 220, 22389, 22383 }, -- Plans: Sageblade
				{ 221, 22390, 22384 }, -- Plans: Persuader
				{ 222, 12698, 12625 }, -- Plans: Dawnbringer Shoulders
				{ 223, 1973 }, -- Orb of Deception
			},
		},
		{
			-- DTaerar
			name = AL["Taerar"],
			AtlasMapFile = "FourDragons",
			npcID = 14890,
			Level = 999,
			ContentPhase = 4,
			DisplayIDs = { { 15363 }, { 15367 } },
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 20633 }, -- Unnatural Leather Spaulders
				{ 2, 20631 }, -- Mendicant's Slippers
				{ 3, 20634 }, -- Boots of Fright
				{ 4, 20632 }, -- Mindtear Band
				{ 5, 20577 }, -- Nightmare Blade
				{ 9, 20579 }, -- Green Dragonskin Cloak
				{ 10, 20615 }, -- Dragonspur Wraps
				{ 11, 20616 }, -- Dragonbone Wristguards
				{ 12, 20618 }, -- Gloves of Delusional Power
				{ 13, 20617 }, -- Ancient Corroded Leggings
				{ 14, 20619 }, -- Acid Inscribed Greaves
				{ 15, 20582 }, -- Trance Stone
				{ 16, 20644 }, -- Nightmare Engulfed Object
				{ 17, 20600 }, -- Malfurion's Signet Ring
				{ 24, 20580 }, -- Hammer of Bestial Fury
				{ 25, 20581 }, -- Staff of Rampant Growth
				{ 30, 11938 }, -- Sack of Gems
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 13013 }, -- Elder Wizard's Mantle
				{ 103, 13144 }, -- Serenity Belt
				{ 104, 13008 }, -- Dalewind Trousers
				{ 105, 13116 }, -- Spaulders of the Unseen
				{ 106, 13009 }, -- Cow King's Hide
				{ 107, 13120 }, -- Deepfury Bracers
				{ 108, 2564 }, -- Elven Spirit Claws
				{ 109, 13118 }, -- Serpentine Sash
				{ 110, 9402 }, -- Earthborn Kilt
				{ 111, 13111 }, -- Sandals of the Insurgent
				{ 112, 13133 }, -- Drakesfire Epaulets
				{ 113, 13135 }, -- Lordly Armguards
				{ 114, 13126 }, -- Battlecaller Gauntlets
				{ 115, 13130 }, -- Windrunner Legguards
				{ 116, 13125 }, -- Elven Chain Boots
				{ 117, 13073 }, -- Mugthol's Helm
				{ 118, 13066 }, -- Wyrmslayer Spaulders
				{ 119, 13067 }, -- Hydralick Armor
				{ 120, 13072 }, -- Stonegrip Gauntlets
				{ 121, 13077 }, -- Girdle of Uther
				{ 122, 13070 }, -- Sapphiron's Scale Boots
				{ 123, 13007 }, -- Mageflame Cloak
				{ 124, 13002 }, -- Lady Alizabeth's Pendant
				{ 125, 13085 }, -- Horizon Choker
				{ 126, 13091 }, -- Medallion of Grand Marshal Morris
				{ 127, 5266 }, -- Eye of Adaegus
				{ 128, 13001 }, -- Maiden's Circle
				{ 129, 13096 }, -- Band of the Hierophant
				{ 130, 65105 }, -- Scale of the Wakener
				{ 201, 7734 }, -- Six Demon Bag
				{ 202, 11302 }, -- Uther's Strength
				{ 203, 1203 }, -- Aegis of Stormwind
				{ 204, 4696 }, -- Lapidis Tankard of Tidesippe
				{ 205, 13030 }, -- Basilisk Bone
				{ 206, 13015 }, -- Serathil
				{ 207, 13003 }, -- Lord Alexander's Battle Axe
				{ 208, 13139 }, -- Guttbuster
				{ 209, 13146 }, -- Shell Launcher Shotgun
				{ 210, 13046 }, -- Blanchard's Stout
				{ 211, 13047 }, -- Twig of the World Tree
				{ 212, 13060 }, -- The Needler
				{ 213, 13036 }, -- Assassination Blade
				{ 214, 13053 }, -- Doombringer
				{ 215, 13040 }, -- Heartseeking Crossbow
				{ 216, 13004 }, -- Torch of Austen
				{ 217, 13065 }, -- Wand of Allistarj
				{ 218, 22388, 22385 }, -- Plans: Titanic Leggings
				{ 219, 22389, 22383 }, -- Plans: Sageblade
				{ 220, 22390, 22384 }, -- Plans: Persuader
				{ 221, 12698, 12625 }, -- Plans: Dawnbringer Shoulders
				{ 222, 1973 }, -- Orb of Deception
			},
		},
		{
			-- DYsondre
			name = AL["Ysondre"],
			AtlasMapFile = "FourDragons",
			npcID = 14887,
			Level = 999,
			ContentPhase = 4,
			DisplayIDs = { { 15364 } },
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 20637 }, -- Acid Inscribed Pauldrons
				{ 2, 20635 }, -- Jade Inlaid Vestments
				{ 3, 20638 }, -- Leggings of the Demented Mind
				{ 4, 20639 }, -- Strangely Glyphed Legplates
				{ 5, 20636 }, -- Hibernation Crystal
				{ 6, 20578 }, -- Emerald Dragonfang
				{ 9, 20579 }, -- Green Dragonskin Cloak
				{ 10, 20615 }, -- Dragonspur Wraps
				{ 11, 20616 }, -- Dragonbone Wristguards
				{ 12, 20618 }, -- Gloves of Delusional Power
				{ 13, 20617 }, -- Ancient Corroded Leggings
				{ 14, 20619 }, -- Acid Inscribed Greaves
				{ 15, 20582 }, -- Trance Stone
				{ 16, 20644 }, -- Nightmare Engulfed Object
				{ 17, 20600 }, -- Malfurion's Signet Ring
				{ 24, 20580 }, -- Hammer of Bestial Fury
				{ 25, 20581 }, -- Staff of Rampant Growth
				{ 30, 11938 }, -- Sack of Gems
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 13013 }, -- Elder Wizard's Mantle
				{ 103, 13144 }, -- Serenity Belt
				{ 104, 13008 }, -- Dalewind Trousers
				{ 105, 13116 }, -- Spaulders of the Unseen
				{ 106, 13009 }, -- Cow King's Hide
				{ 107, 13120 }, -- Deepfury Bracers
				{ 108, 2564 }, -- Elven Spirit Claws
				{ 109, 13118 }, -- Serpentine Sash
				{ 110, 9402 }, -- Earthborn Kilt
				{ 111, 13111 }, -- Sandals of the Insurgent
				{ 112, 13133 }, -- Drakesfire Epaulets
				{ 113, 13135 }, -- Lordly Armguards
				{ 114, 65104 }, -- Ancient Corroded Chainmail
				{ 115, 13126 }, -- Battlecaller Gauntlets
				{ 116, 13130 }, -- Windrunner Legguards
				{ 117, 13125 }, -- Elven Chain Boots
				{ 118, 13073 }, -- Mugthol's Helm
				{ 119, 13066 }, -- Wyrmslayer Spaulders
				{ 120, 13067 }, -- Hydralick Armor
				{ 121, 13072 }, -- Stonegrip Gauntlets
				{ 122, 13077 }, -- Girdle of Uther
				{ 123, 13070 }, -- Sapphiron's Scale Boots
				{ 124, 13007 }, -- Mageflame Cloak
				{ 125, 13002 }, -- Lady Alizabeth's Pendant
				{ 126, 13085 }, -- Horizon Choker
				{ 127, 13091 }, -- Medallion of Grand Marshal Morris
				{ 128, 5266 }, -- Eye of Adaegus
				{ 129, 13001 }, -- Maiden's Circle
				{ 130, 13096 }, -- Band of the Hierophant
				{ 201, 7734 }, -- Six Demon Bag
				{ 202, 11302 }, -- Uther's Strength
				{ 203, 65103 }, -- Shell of the Great Sleeper
				{ 204, 1203 }, -- Aegis of Stormwind
				{ 205, 4696 }, -- Lapidis Tankard of Tidesippe
				{ 206, 13030 }, -- Basilisk Bone
				{ 207, 13015 }, -- Serathil
				{ 208, 13003 }, -- Lord Alexander's Battle Axe
				{ 209, 13139 }, -- Guttbuster
				{ 210, 13146 }, -- Shell Launcher Shotgun
				{ 211, 13046 }, -- Blanchard's Stout
				{ 212, 13047 }, -- Twig of the World Tree
				{ 213, 13060 }, -- The Needler
				{ 214, 13036 }, -- Assassination Blade
				{ 215, 13053 }, -- Doombringer
				{ 216, 13040 }, -- Heartseeking Crossbow
				{ 217, 13004 }, -- Torch of Austen
				{ 218, 13065 }, -- Wand of Allistarj
				{ 219, 22388, 22385 }, -- Plans: Titanic Leggings
				{ 220, 22389, 22383 }, -- Plans: Sageblade
				{ 221, 22390, 22384 }, -- Plans: Persuader
				{ 222, 12698, 12625 }, -- Plans: Dawnbringer Shoulders
				{ 223, 1973 }, -- Orb of Deception
			},
		},
		{
			name = AL["Ostarius"],
			npcID = 80935,
			Level = 999,
			DisplayIDs = { { 5988 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83530 }, -- Turban of Veiled Mists
				{ 2, 83531 }, -- Clutch of Mending Winds
				{ 3, 83532 }, -- Bracers of the Crescent Moon
				{ 4, 83488 }, -- Uldum Construct Stompers
				{ 5, 83483 }, -- Crown of Divine Justice
				{ 6, 83485 }, -- Fists of the Makers
				{ 7, 83486 }, -- Sandstalker's Shroud
				{ 8, 83481 }, -- Failsafe Activation Key
				{ 9, 83482 }, -- Distress Signal Pulser
				{ 10, 83484 }, -- Desert Wind Talisman
				{ 11, 83480 }, -- Tome of Infalliable Truth
				{ 12, 83487 }, -- Blade of the Fallen Star
				{ 16, 83235 }, -- Ancient Locking Mechanism
			},
		},
		{
			name = AL["Concavius"],
			npcID = 92213,
			Level = 999,
			DisplayIDs = { { 18697 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83234 }, -- Voidclaw Choker
				{ 2, 83238 }, -- Ring of the Abyss Watcher
				{ 3, 83239 }, -- Signet of the Voidwalker
				{ 4, 83240 }, -- Ring of the Whispering Mist
				{ 5, 83233 }, -- Charm of Dark Domination
				{ 6, 83237 }, -- Band of Ancient Lethality
				{ 8, 83236 }, -- Void-Linked Satchel of Goods
			},
		},
		{
			name = AL["Cla'ckora"],
			npcID = 59963,
			Level = 999,
			DisplayIDs = { { 11371 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55502 }, -- Iceplated Leggings
				{ 2, 55499 }, -- Primal Murloc Scale Belt
				{ 3, 55500 }, -- Barnacle Vambraces
				{ 4, 55496 }, -- Polychromatic Pearl Necklace
				{ 5, 55503 }, -- Loop of Unceasing Frost
				{ 6, 55501 }, -- Sphere of the Endless Gulch
				{ 7, 55498 }, -- Clamshell of the Depths
				{ 8, 55497 }, -- Idol of Ebb and Flow
				{ 9, 55504 }, -- Anchor of the Wavecutter
				{ 10, 55495 }, -- Zandalar Predator's Glaive
				{ 11, 55494 }, -- The Abyssal Pincer
				{ 16, 92020 }, -- Spawn of Cla'ckora
			},
		},
		{
			name = AL["Dark Reaver of Karazhan"],
			npcID = 80936,
			Level = 999,
			DisplayIDs = { { 18227 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 51777 }, -- Necromancer's Visage
				{ 2, 51781 }, -- Necrotic Wake Mantle
				{ 3, 51784 }, -- Belt of Archaic Power
				{ 4, 51789 }, -- Circlet of Forlorn Spirits
				{ 5, 51788 }, -- Visage of the Forgotten
				{ 6, 51787 }, -- Spaulders of Insight
				{ 7, 51783 }, -- Shadowskin Bracers
				{ 8, 51776 }, -- Plagued Mind Leggings
				{ 9, 51786 }, -- Cryptbone Hauberk
				{ 10, 51785 }, -- Stoneslate Belt
				{ 11, 51770 }, -- Shoulderguards of the Dark Reaver
				{ 12, 51769 }, -- Crown of the Dark Reaver
				{ 13, 51771 }, -- Chestplate of the Dark Reaver
				{ 14, 51772 }, -- Grasp of the Dark Reaver
				{ 15, 51773 }, -- Girdle of the Dark Reaver
				{ 16, 51775 }, -- Legguards of the Dark Reaver
				{ 17, 51774 }, -- Sabatons of the Dark Reaver
				{ 18, 51782 }, -- Mindpiercer Band
				{ 19, 51796 }, -- Shield of Consuming Darkness
				{ 20, 51778 }, -- Lost Crusader's Artifact
				{ 21, 51799 }, -- Libram of Veracity
				{ 22, 51798 }, -- Idol of the Wildshifter
				{ 23, 51800 }, -- Totem of Earthstorm
				{ 24, 51779 }, -- Greataxe of the Decrepit Crypt
				{ 25, 51780 }, -- Ghoulslayer Shotgun
				{ 26, 51797 }, -- Claw of the Wildshifter
			},
		},
	},
}

data["MoltenCore"] = {
	MapID = 2717,
	InstanceID = 409,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "MoltenCore",
	AtlasMapFile = "CL_MoltenCore",
	AtlasMapFile_AL = "MoltenCore",
	ContentType = RAID40_CONTENT,
	LoadDifficulty = RAID40_DIFF,
	items = {
		{
			--MCLucifron
			name = AL["Lucifron"],
			npcID = 12118,
			Level = 999,
			DisplayIDs = { { 13031 }, { 12030 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 16800 }, -- Arcanist Boots
				{ 2, 16805 }, -- Felheart Gloves
				{ 3, 16829 }, -- Cenarion Boots
				{ 4, 16837 }, -- Earthfury Boots
				{ 5, 16859 }, -- Lawbringer Boots
				{ 6, 16863 }, -- Gauntlets of Might
				{ 16, 18870 }, -- Helm of the Lifegiver
				{ 17, 17109 }, -- Choker of Enlightenment
				{ 18, 19145 }, -- Robe of Volatile Power
				{ 19, 19146 }, -- Wristguards of Stability
				{ 20, 18872 }, -- Manastorm Leggings
				{ 21, 18875 }, -- Salamander Scale Pants
				{ 22, 18861 }, -- Flamewaker Legplates
				{ 23, 18879 }, -- Heavy Dark Iron Ring
				{ 24, 19147 }, -- Ring of Spell Power
				{ 25, 17077 }, -- Crimson Shocker
				{ 26, 18878 }, -- Sorcerous Dagger
				{ 30, 16665 }, -- Tome of Tranquilizing Shot
			},
		},
		{
			--MCMagmadar
			name = AL["Magmadar"],
			npcID = 11982,
			Level = 999,
			DisplayIDs = { { 10193 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 16814 }, -- Pants of Prophecy
				{ 2, 16796 }, -- Arcanist Leggings
				{ 3, 16810 }, -- Felheart Pants
				{ 4, 16822 }, -- Nightslayer Pants
				{ 5, 16835 }, -- Cenarion Leggings
				{ 6, 16847 }, -- Giantstalker's Leggings
				{ 7, 16843 }, -- Earthfury Legguards
				{ 8, 16855 }, -- Lawbringer Legplates
				{ 9, 16867 }, -- Legplates of Might
				{ 11, 18203 }, -- Eskhandar's Right Claw
				{ 16, 17065 }, -- Medallion of Steadfast Might
				{ 17, 18829 }, -- Deep Earth Spaulders
				{ 18, 18823 }, -- Aged Core Leather Gloves
				{ 19, 19143 }, -- Flameguard Gauntlets
				{ 20, 19136 }, -- Mana Igniting Cord
				{ 21, 18861 }, -- Flamewaker Legplates
				{ 22, 19144 }, -- Sabatons of the Flamewalker
				{ 23, 18824 }, -- Magma Tempered Boots
				{ 24, 18821 }, -- Quick Strike Ring
				{ 25, 18820 }, -- Talisman of Ephemeral Power
				{ 26, 19142 }, -- Fire Runed Grimoire
				{ 27, 17069 }, -- Striker's Mark
				{ 28, 17073 }, -- Earthshaker
				{ 29, 18822 }, -- Obsidian Edged Blade
			},
		},
		{
			--MCGehennas
			name = AL["Gehennas"],
			npcID = 12259,
			Level = 999,
			DisplayIDs = { { 13030 }, { 12002 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 16812 }, -- Gloves of Prophecy
				{ 2, 16826 }, -- Nightslayer Gloves
				{ 3, 16849 }, -- Giantstalker's Boots
				{ 4, 16839 }, -- Earthfury Gauntlets
				{ 5, 16860 }, -- Lawbringer Gauntlets
				{ 6, 16862 }, -- Sabatons of Might
				{ 16, 18870 }, -- Helm of the Lifegiver
				{ 17, 19145 }, -- Robe of Volatile Power
				{ 18, 19146 }, -- Wristguards of Stability
				{ 19, 18872 }, -- Manastorm Leggings
				{ 20, 18875 }, -- Salamander Scale Pants
				{ 21, 18861 }, -- Flamewaker Legplates
				{ 22, 18879 }, -- Heavy Dark Iron Ring
				{ 23, 19147 }, -- Ring of Spell Power
				{ 24, 17077 }, -- Crimson Shocker
				{ 25, 18878 }, -- Sorcerous Dagger
			},
		},
		{
			--MCGarr
			name = AL["Garr"],
			npcID = 12057,
			Level = 999,
			DisplayIDs = { { 12110 }, { 5781 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 18564 }, -- Bindings of the Windseeker
				{ 3, 16813 }, -- Circlet of Prophecy
				{ 4, 16795 }, -- Arcanist Crown
				{ 5, 16808 }, -- Felheart Horns
				{ 6, 16821 }, -- Nightslayer Cover
				{ 7, 16834 }, -- Cenarion Helm
				{ 8, 16846 }, -- Giantstalker's Helmet
				{ 9, 16842 }, -- Earthfury Helmet
				{ 10, 16854 }, -- Lawbringer Helm
				{ 11, 16866 }, -- Helm of Might
				{ 13, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 14, 17782 }, -- Talisman of Binding Shard
				{ 16, 18829 }, -- Deep Earth Spaulders
				{ 17, 18823 }, -- Aged Core Leather Gloves
				{ 18, 19143 }, -- Flameguard Gauntlets
				{ 19, 19136 }, -- Mana Igniting Cord
				{ 20, 18861 }, -- Flamewaker Legplates
				{ 21, 19144 }, -- Sabatons of the Flamewalker
				{ 22, 18824 }, -- Magma Tempered Boots
				{ 23, 18821 }, -- Quick Strike Ring
				{ 24, 18820 }, -- Talisman of Ephemeral Power
				{ 25, 19142 }, -- Fire Runed Grimoire
				{ 26, 17066 }, -- Drillborer Disk
				{ 27, 17071 }, -- Gutgore Ripper
				{ 28, 17105 }, -- Aurastone Hammer
				{ 29, 18832 }, -- Brutality Blade
				{ 30, 18822 }, -- Obsidian Edged Blade
			},
		},
		{
			--MCShazzrah
			name = AL["Shazzrah"],
			npcID = 12264,
			Level = 999,
			DisplayIDs = { { 13032 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 16811 }, -- Boots of Prophecy
				{ 2, 16801 }, -- Arcanist Gloves
				{ 3, 16803 }, -- Felheart Slippers
				{ 4, 16824 }, -- Nightslayer Boots
				{ 5, 16831 }, -- Cenarion Gloves
				{ 6, 16852 }, -- Giantstalker's Gloves
				{ 16, 18870 }, -- Helm of the Lifegiver
				{ 17, 19145 }, -- Robe of Volatile Power
				{ 18, 19146 }, -- Wristguards of Stability
				{ 19, 18872 }, -- Manastorm Leggings
				{ 20, 18875 }, -- Salamander Scale Pants
				{ 21, 18861 }, -- Flamewaker Legplates
				{ 22, 18879 }, -- Heavy Dark Iron Ring
				{ 23, 19147 }, -- Ring of Spell Power
				{ 24, 17077 }, -- Crimson Shocker
				{ 25, 18878 }, -- Sorcerous Dagger
			},
		},
		{
			--MCGeddon
			name = AL["Baron Geddon"],
			npcID = 12056,
			Level = 999,
			DisplayIDs = { { 12129 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 18563 }, -- Bindings of the Windseeker
				{ 3, 16797 }, -- Arcanist Mantle
				{ 4, 16807 }, -- Felheart Shoulder Pads
				{ 5, 16836 }, -- Cenarion Spaulders
				{ 6, 16844 }, -- Earthfury Epaulets
				{ 7, 16856 }, -- Lawbringer Spaulders
				{ 16, 18829 }, -- Deep Earth Spaulders
				{ 17, 18823 }, -- Aged Core Leather Gloves
				{ 18, 19143 }, -- Flameguard Gauntlets
				{ 19, 19136 }, -- Mana Igniting Cord
				{ 20, 18861 }, -- Flamewaker Legplates
				{ 21, 19144 }, -- Sabatons of the Flamewalker
				{ 22, 18824 }, -- Magma Tempered Boots
				{ 23, 18821 }, -- Quick Strike Ring
				{ 24, 17110 }, -- Seal of the Archmagus
				{ 25, 18820 }, -- Talisman of Ephemeral Power
				{ 26, 19142 }, -- Fire Runed Grimoire
				{ 27, 18822 }, -- Obsidian Edged Blade
			},
		},
		{
			--MCGolemagg
			name = AL["Golemagg the Incinerator"],
			npcID = 11988,
			Level = 999,
			DisplayIDs = { { 11986 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 16815 }, -- Robes of Prophecy
				{ 2, 16798 }, -- Arcanist Robes
				{ 3, 16809 }, -- Felheart Robes
				{ 4, 16820 }, -- Nightslayer Chestpiece
				{ 5, 16833 }, -- Cenarion Vestments
				{ 6, 16845 }, -- Giantstalker's Breastplate
				{ 7, 16841 }, -- Earthfury Vestments
				{ 8, 16853 }, -- Lawbringer Chestguard
				{ 9, 16865 }, -- Breastplate of Might
				{ 11, 17203 }, -- Sulfuron Ingot
				{ 16, 18829 }, -- Deep Earth Spaulders
				{ 17, 18823 }, -- Aged Core Leather Gloves
				{ 18, 19143 }, -- Flameguard Gauntlets
				{ 19, 19136 }, -- Mana Igniting Cord
				{ 20, 18861 }, -- Flamewaker Legplates
				{ 21, 19144 }, -- Sabatons of the Flamewalker
				{ 22, 18824 }, -- Magma Tempered Boots
				{ 23, 18821 }, -- Quick Strike Ring
				{ 24, 18820 }, -- Talisman of Ephemeral Power
				{ 25, 19142 }, -- Fire Runed Grimoire
				{ 26, 17072 }, -- Blastershot Launcher
				{ 27, 17103 }, -- Azuresong Mageblade
				{ 28, 18822 }, -- Obsidian Edged Blade
				{ 29, 18842 }, -- Staff of Dominance
			},
		},
		{
			-- MCSulfuron
			name = AL["Sulfuron Harbinger"],
			npcID = 12098,
			Level = 999,
			DisplayIDs = { { 13030 }, { 12030 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 16816 }, -- Mantle of Prophecy
				{ 2, 16823 }, -- Nightslayer Shoulder Pads
				{ 3, 16848 }, -- Giantstalker's Epaulets
				{ 4, 16868 }, -- Pauldrons of Might
				{ 16, 18870 }, -- Helm of the Lifegiver
				{ 17, 19145 }, -- Robe of Volatile Power
				{ 18, 19146 }, -- Wristguards of Stability
				{ 19, 18872 }, -- Manastorm Leggings
				{ 20, 18875 }, -- Salamander Scale Pants
				{ 21, 18861 }, -- Flamewaker Legplates
				{ 22, 18879 }, -- Heavy Dark Iron Ring
				{ 23, 19147 }, -- Ring of Spell Power
				{ 24, 17077 }, -- Crimson Shocker
				{ 25, 18878 }, -- Sorcerous Dagger
				{ 26, 17074 }, -- Shadowstrike
			},
		},
		{
			name = AL["Incindis"],
			npcID = 52145,
			Level = 999,
			DisplayIDs = { { 21229 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 16812 }, -- Gloves of Prophecy
				{ 2, 19145 }, -- Robe of Volatile Power
				{ 3, 18872 }, -- Manastorm Leggings
				{ 4, 19146 }, -- Wristguards of Stability
				{ 5, 16826 }, -- Nightslayer Gloves
				{ 6, 18875 }, -- Salamander Scale Pants
				{ 7, 18870 }, -- Helm of the Lifegiver
				{ 8, 16839 }, -- Earthfury Gloves
				{ 9, 16849 }, -- Giantstalker's Boots
				{ 10, 16860 }, -- Lawbringer Gloves
				{ 11, 18861 }, -- Flamewaker Legplates
				{ 12, 16862 }, -- Sabatons of Might
				{ 13, 58208 }, -- Shroud of Flowing Magma
				{ 16, 18879 }, -- Heavy Dark Iron Ring
				{ 17, 19147 }, -- Ring of Spell Power
				{ 18, 58209 }, -- Sizzling Pyrestone Aureole
				{ 19, 58206 }, -- Idol of the Forgotten Wilds
				{ 20, 58207 }, -- Fist of the Flamewaker
				{ 21, 18878 }, -- Sorcerous Dagger
				{ 22, 17077 }, -- Crimson Shocker
				{ 23, 58205 }, -- Primal Flameslinger
			},
		},
		{
			name = AL["Basalthar"],
			npcID = 65020,
			Level = 999,
			DisplayIDs = { { 8179 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58237 }, -- Emberwoven Binding Garments
				{ 2, 19136 }, -- Mana Igniting Cord
				{ 3, 18823 }, -- Aged Core Leather Gloves
				{ 4, 58212 }, -- Treads of Scalding Rage
				{ 5, 18829 }, -- Deep Earth Spaulders
				{ 6, 19143 }, -- Flameguard Gauntlets
				{ 7, 19144 }, -- Sabatons of the Flamewalker
				{ 8, 58210 }, -- Grasps of Sundering Power
				{ 9, 58215 }, -- Ash-Forged Greaves
				{ 10, 18861 }, -- Flamewaker Legplates
				{ 11, 18824 }, -- Magma Tempered Boots
				{ 16, 18821 }, -- Quick Strike Ring
				{ 17, 18820 }, -- Talisman of Ephemeral Power
				{ 18, 58238 }, -- Runed Wardstone
				{ 19, 58242 }, -- Sulfuron Aegis
				{ 20, 19142 }, -- Fire Runed Grimoire
				{ 21, 18822 }, -- Obsidian Edged Blade
			},
		},
		{
			name = AL["Smoldaris"],
			npcID = 65021,
			Level = 999,
			DisplayIDs = { { 9189 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58211 }, -- Molten Emberstone
				{ 2, 58213 }, -- Smoldaris’ Fractured Eye
				{ 3, 58241 }, -- Totem of Eruption
				{ 4, 58239 }, -- Overheated Skyrazors
				{ 6, 58246 }, -- Tablet of Molten Blast VI
			},
		},
		{
			name = AL["Sorcerer-Thane Thaurissan"],
			npcID = 57642,
			Level = 999,
			DisplayIDs = { { 21228 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58237 }, -- Emberwoven Binding Garments
				{ 2, 19136 }, -- Mana Igniting Cord
				{ 3, 18823 }, -- Aged Core Leather Gloves
				{ 4, 58212 }, -- Treads of Scalding Rage
				{ 5, 18829 }, -- Deep Earth Spaulders
				{ 6, 19143 }, -- Flameguard Gauntlets
				{ 7, 58243 }, -- Leggings of the Deep Delve
				{ 8, 19144 }, -- Sabatons of the Flamewalker
				{ 9, 58210 }, -- Grasps of Sundering Power
				{ 10, 58215 }, -- Ash-Forged Greaves
				{ 11, 18861 }, -- Flamewaker Legplates
				{ 12, 18824 }, -- Magma Tempered Boots
				{ 16, 18821 }, -- Quick Strike Ring
				{ 17, 18820 }, -- Talisman of Ephemeral Power
				{ 18, 58238 }, -- Runed Wardstone
				{ 19, 58244 }, -- Sigil of Ancient Accord
				{ 20, 58242 }, -- Sulfuron Aegis
				{ 21, 19142 }, -- Fire Runed Grimoire
				{ 22, 58240 }, -- Libram of Final Judgement
				{ 23, 58214 }, -- Modrag'zan, Heart of the Mountain
				{ 24, 18822 }, -- Obsidian Edged Blade
			},
		},
		{
			-- MCMajordomo
			name = AL["Majordomo Executus"],
			npcID = 12018,
			Level = 999,
			ObjectID = 179703,
			DisplayIDs = { { 12029 }, { 13029 }, { 12002 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 19139 }, -- Fireguard Shoulders
				{ 2, 18810 }, -- Wild Growth Spaulders
				{ 3, 18811 }, -- Fireproof Cloak
				{ 4, 18808 }, -- Gloves of the Hypnotic Flame
				{ 5, 18809 }, -- Sash of Whispered Secrets
				{ 6, 18812 }, -- Wristguards of True Flight
				{ 7, 18806 }, -- Core Forged Greaves
				{ 8, 19140 }, -- Cauterizing Band
				{ 9, 18805 }, -- Core Hound Tooth
				{ 10, 18803 }, -- Finkle's Lava Dredger
				{ 16, 18703 }, -- Ancient Petrified Leaf
				{ 18, 18646 }, -- The Eye of Divinity
			},
		},
		{
			-- MCRagnaros
			name = AL["Ragnaros"],
			npcID = 11502,
			Level = 999,
			DisplayIDs = { { 11121 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 17204 }, -- Eye of Sulfuras
				{ 2, 19017 }, -- Essence of the Firelord
				{ 4, 16922 }, -- Leggings of Transcendence
				{ 5, 16915 }, -- Netherwind Pants
				{ 6, 16930 }, -- Nemesis Leggings
				{ 7, 16909 }, -- Bloodfang Pants
				{ 8, 16901 }, -- Stormrage Legguards
				{ 9, 16938 }, -- Dragonstalker's Legguards
				{ 10, 16946 }, -- Legplates of Ten Storms
				{ 11, 16954 }, -- Judgement Legplates
				{ 12, 16962 }, -- Legplates of Wrath
				{ 14, 17082 }, -- Shard of the Flame
				{ 16, 18817 }, -- Crown of Destruction
				{ 17, 18814 }, -- Choker of the Fire Lord
				{ 18, 17102 }, -- Cloak of the Shrouded Mists
				{ 19, 17107 }, -- Dragon's Blood Cape
				{ 20, 19137 }, -- Onslaught Girdle
				{ 21, 17063 }, -- Band of Accuria
				{ 22, 19138 }, -- Band of Sulfuras
				{ 23, 18815 }, -- Essence of the Pure Flame
				{ 24, 17106 }, -- Malistar's Defender
				{ 25, 18816 }, -- Perdition's Blade
				{ 26, 17104 }, -- Spinal Reaper
				{ 27, 17076 }, -- Bonereaver's Edge
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 13013 }, -- Elder Wizard's Mantle
				{ 103, 13144 }, -- Serenity Belt
				{ 104, 13008 }, -- Dalewind Trousers
				{ 105, 13116 }, -- Spaulders of the Unseen
				{ 106, 13009 }, -- Cow King's Hide
				{ 107, 13120 }, -- Deepfury Bracers
				{ 108, 2564 }, -- Elven Spirit Claws
				{ 109, 13118 }, -- Serpentine Sash
				{ 110, 9402 }, -- Earthborn Kilt
				{ 111, 13111 }, -- Sandals of the Insurgent
				{ 112, 13133 }, -- Drakesfire Epaulets
				{ 113, 13135 }, -- Lordly Armguards
				{ 114, 13126 }, -- Battlecaller Gauntlets
				{ 115, 13130 }, -- Windrunner Legguards
				{ 116, 13125 }, -- Elven Chain Boots
				{ 117, 13073 }, -- Mugthol's Helm
				{ 118, 13066 }, -- Wyrmslayer Spaulders
				{ 119, 13067 }, -- Hydralick Armor
				{ 120, 13072 }, -- Stonegrip Gauntlets
				{ 121, 13077 }, -- Girdle of Uther
				{ 122, 13070 }, -- Sapphiron's Scale Boots
				{ 123, 13007 }, -- Mageflame Cloak
				{ 124, 13002 }, -- Lady Alizabeth's Pendant
				{ 125, 13085 }, -- Horizon Choker
				{ 126, 13091 }, -- Medallion of Grand Marshal Morris
				{ 127, 5266 }, -- Eye of Adaegus
				{ 128, 13001 }, -- Maiden's Circle
				{ 129, 13096 }, -- Band of the Hierophant
				{ 130, 7734 }, -- Six Demon Bag
				{ 201, 11302 }, -- Uther's Strength
				{ 202, 1203 }, -- Aegis of Stormwind
				{ 203, 4696 }, -- Lapidis Tankard of Tidesippe
				{ 204, 13030 }, -- Basilisk Bone
				{ 205, 13015 }, -- Serathil
				{ 206, 13003 }, -- Lord Alexander's Battle Axe
				{ 207, 13146 }, -- Shell Launcher Shotgun
				{ 208, 13047 }, -- Twig of the World Tree
				{ 209, 13060 }, -- The Needler
				{ 210, 13036 }, -- Assassination Blade
				{ 211, 13053 }, -- Doombringer
				{ 212, 13040 }, -- Heartseeking Crossbow
				{ 213, 13004 }, -- Torch of Austen
				{ 214, 22388, 22385 }, -- Plans: Titanic Leggings
				{ 215, 22389, 22383 }, -- Plans: Sageblade
				{ 216, 22390, 22384 }, -- Plans: Persuader
				{ 217, 12698, 12625 }, -- Plans: Dawnbringer Shoulders
				{ 218, 70171, 56060 }, -- Plans: Crown of Molten Ascension
				{ 219, 1973 }, -- Orb of Deception
				{ 220, 92080 }, -- Molten Corehound
			},
		},
		{
			-- MCRANDOMBOSSDROPS
			name = AL["All bosses"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 18264 }, -- Plans: Elemental Sharpening Stone
				{ 3, 18292 }, -- Schematic: Core Marksman Rifle
				{ 4, 18291 }, -- Schematic: Force Reactive Disk
				{ 5, 18290 }, -- Schematic: Biznicks 247x128 Accurascope
				{ 7, 18259 }, -- Formula: Enchant Weapon - Spell Power
				{ 8, 18260 }, -- Formula: Enchant Weapon - Healing Power
				{ 16, 18252 }, -- Pattern: Core Armor Kit
				{ 18, 18265 }, -- Pattern: Flarecore Wraps
				{ 19, 21371 }, -- Pattern: Core Felcloth Bag
				{ 21, 18257 }, -- Recipe: Major Rejuvenation Potion
			},
		},
		{
			-- MCTrashMobs
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 16817 }, -- Girdle of Prophecy
				{ 2, 16802 }, -- Arcanist Belt
				{ 3, 16806 }, -- Felheart Belt
				{ 4, 16827 }, -- Nightslayer Belt
				{ 5, 16828 }, -- Cenarion Belt
				{ 6, 16851 }, -- Giantstalker's Belt
				{ 7, 16838 }, -- Earthfury Belt
				{ 8, 16858 }, -- Lawbringer Belt
				{ 9, 16864 }, -- Belt of Might
				{ 12, 17011 }, -- Lava Core
				{ 13, 17010 }, -- Fiery Core
				{ 14, 11382 }, -- Blood of the Mountain
				{ 15, 17012 }, -- Core Leather
				{ 16, 16819 }, -- Vambraces of Prophecy
				{ 17, 16799 }, -- Arcanist Bindings
				{ 18, 16804 }, -- Felheart Bracers
				{ 19, 16825 }, -- Nightslayer Bracelets
				{ 20, 16830 }, -- Cenarion Bracers
				{ 21, 16850 }, -- Giantstalker's Bracers
				{ 22, 16840 }, -- Earthfury Bracers
				{ 23, 16857 }, -- Lawbringer Bracers
				{ 24, 16861 }, -- Bracers of Might
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 81261 }, -- Boots of Blistering Flames
				{ 2, 81265 }, -- Ashskin Belt
				{ 3, 81264 }, -- Shoulderpads of True Flight
				{ 4, 81262 }, -- Core Forged Helmet
				{ 5, 81263 }, -- Lost Dark Iron Chain
				{ 6, 81260 }, -- Lavashard Axe
				{ 8, 70101, 56032 }, -- Plans: Ruby Ring of Ruin
				{ 9, 70174, 56063 }, -- Plans: Talisman of Hinderance
			},
		},
		T1_SET,
	},
}

data["Onyxia"] = {
	MapID = 2159,
	InstanceID = 249,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Onyxia",
	AtlasMapFile = "CL_OnyxiasLair",
	AtlasMapFile_AL = "OnyxiasLair",
	ContentType = RAID40_CONTENT,
	LoadDifficulty = RAID40_DIFF,
	items = {
		{
			name = AL["Broodcommander Axelus"],
			npcID = 49018,
			Level = 999,
			DisplayIDs = { { 21489 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33154 }, -- Ring of Burning Talons
				{ 2, 33149 }, -- Battle Standard of the Broodcommander
				{ 3, 33151 }, -- Onyxian Brood Egg
				{ 4, 33153 }, -- Ignited Obsidian Scale
				{ 5, 33155 }, -- Scaleshield of Obsidian Flight
				{ 6, 33087 }, -- Libram of Ardour
				{ 7, 33098 }, -- Idol of Equilibrium
				{ 8, 33089 }, -- Totem of Thundercall
				{ 9, 33150 }, -- Yoxtez, Black Breath of the Dragonflight
				{ 10, 33157 }, -- Broodwarden's Bulwarkblade
				{ 11, 33152 }, -- Prestor's Rod of Command
				{ 12, 33156 }, -- Dragonhunter Javelin
			},
		},
		{
			-- Onyxia
			name = AL["Onyxia"],
			npcID = 10184,
			Level = 999,
			DisplayIDs = { { 8570 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 16921 }, -- Halo of Transcendence
				{ 2, 16914 }, -- Netherwind Crown
				{ 3, 16929 }, -- Nemesis Skullcap
				{ 4, 16908 }, -- Bloodfang Hood
				{ 5, 16900 }, -- Stormrage Cover
				{ 6, 16939 }, -- Dragonstalker's Helm
				{ 7, 16947 }, -- Helmet of Ten Storms
				{ 8, 16955 }, -- Judgement Crown
				{ 9, 16963 }, -- Helm of Wrath
				{ 11, [ATLASLOOTJOURNAL_IT_HORDE] = 18422, [ATLASLOOTJOURNAL_IT_ALLIANCE] = 18423 }, -- Head of Onyxia
				{ 12, 15410 }, -- Scale of Onyxia
				{ 14, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 15, 30017 }, -- Onyxian Drake
				{ 16, 18705 }, -- Mature Black Dragon Sinew
				{ 18, 18205 }, -- Eskhandar's Collar
				{ 19, 17078 }, -- Sapphiron Drape
				{ 20, 18813 }, -- Ring of Binding
				{ 21, 17064 }, -- Shard of the Scale
				{ 22, 17067 }, -- Ancient Cornerstone Grimoire
				{ 23, 17068 }, -- Deathbringer
				{ 24, 17075 }, -- Vis'kag the Bloodletter
				{ 26, 17966 }, -- Onyxia Hide Backpack
				{ 27, 11938 }, -- Sack of Gems
			},
		},
	},
}

data["Zul'Gurub"] = {
	MapID = 1977,
	InstanceID = 309,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Zul'Gurub", -- ??
	AtlasMapFile = "CL_ZulGurub",
	AtlasMapFile_AL = "ZulGurub",
	ContentType = RAID20_CONTENT,
	LoadDifficulty = RAID20_DIFF,
	ContentPhase = 4,
	items = {
		{
			-- ZGJeklik
			name = AL["High Priestess Jeklik"],
			npcID = 14517,
			Level = 999,
			DisplayIDs = { { 15219 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 16, 19918 }, -- Jeklik's Crusher
				{ 18, 19923 }, -- Jeklik's Opaline Talisman
				{ 19, 19928 }, -- Animist's Spaulders
				{ 20, 20262 }, -- Seafury Boots
				{ 21, 20265 }, -- Peacekeeper Boots
				{ 22, 19920 }, -- Primalist's Band
				{ 23, 19915 }, -- Zulian Defender
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 22720 }, -- Zulian Headdress
				{ 103, 22716 }, -- Belt of Untapped Power
				{ 104, 22718 }, -- Blooddrenched Mask
				{ 105, 22715 }, -- Gloves of the Tormented
				{ 106, 22714 }, -- Sacrificial Gauntlets
				{ 107, 22711 }, -- Cloak of the Hakkari Worshipers
				{ 108, 22712 }, -- Might of the Tribe
				{ 109, 22721 }, -- Band of Servitude
				{ 110, 22722 }, -- Seal of the Gurubashi Berserker
				{ 111, 22713 }, -- Zulian Scepter of Rites
			},
		},
		{
			-- ZGVenoxis
			name = AL["High Priest Venoxis"],
			npcID = 14507,
			Level = 999,
			DisplayIDs = { { 15217 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 16, 19904 }, -- Runed Bloodstained Hauberk
				{ 17, 19903 }, -- Fang of Venoxis
				{ 19, 19907 }, -- Zulian Tigerhide Cloak
				{ 20, 19906 }, -- Blooddrenched Footpads
				{ 21, 19905 }, -- Zanzil's Band
				{ 22, 19900 }, -- Zulian Stone Axe
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 22720 }, -- Zulian Headdress
				{ 103, 22716 }, -- Belt of Untapped Power
				{ 104, 22718 }, -- Blooddrenched Mask
				{ 105, 22715 }, -- Gloves of the Tormented
				{ 106, 22714 }, -- Sacrificial Gauntlets
				{ 107, 22711 }, -- Cloak of the Hakkari Worshipers
				{ 108, 22712 }, -- Might of the Tribe
				{ 109, 22721 }, -- Band of Servitude
				{ 110, 22722 }, -- Seal of the Gurubashi Berserker
				{ 111, 22713 }, -- Zulian Scepter of Rites
			},
		},
		{
			-- ZGMarli
			name = AL["High Priestess Mar'li"],
			npcID = 14510,
			Level = 999,
			DisplayIDs = { { 15220 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 16, 20032 }, -- Flowing Ritual Robes
				{ 17, 19927 }, -- Mar'li's Touch
				{ 19, 19871 }, -- Talisman of Protection
				{ 20, 19919 }, -- Bloodstained Greaves
				{ 21, 19925 }, -- Band of Jin
				{ 22, 19930 }, -- Mar'li's Eye
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 22720 }, -- Zulian Headdress
				{ 103, 22716 }, -- Belt of Untapped Power
				{ 104, 22718 }, -- Blooddrenched Mask
				{ 105, 22715 }, -- Gloves of the Tormented
				{ 106, 22714 }, -- Sacrificial Gauntlets
				{ 107, 22711 }, -- Cloak of the Hakkari Worshipers
				{ 108, 22712 }, -- Might of the Tribe
				{ 109, 22721 }, -- Band of Servitude
				{ 110, 22722 }, -- Seal of the Gurubashi Berserker
				{ 111, 22713 }, -- Zulian Scepter of Rites
				{ 112, 81003 }, -- Ancient Hakkari Flayer
			},
		},
		{
			-- ZGMandokir
			name = AL["Bloodlord Mandokir"],
			npcID = 11382,
			Level = 999,
			DisplayIDs = { { 11288 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 11, 22637 }, -- Primal Hakkari Idol
				{ 16, 19872 }, -- Swift Razzashi Raptor
				{ 17, 20038 }, -- Mandokir's Sting
				{ 18, 19867 }, -- Bloodlord's Defender
				{ 19, 19866 }, -- Warblade of the Hakkari
				{ 20, 19874 }, -- Halberd of Smiting
				{ 22, 19878 }, -- Bloodsoaked Pauldrons
				{ 23, 19870 }, -- Hakkari Loa Cloak
				{ 24, 19869 }, -- Blooddrenched Grips
				{ 25, 19895 }, -- Bloodtinged Kilt
				{ 26, 19877 }, -- Animist's Leggings
				{ 27, 19873 }, -- Overlord's Crimson Band
				{ 28, 19863 }, -- Primalist's Seal
				{ 29, 19893 }, -- Zanzil's Seal
			},
		},
		{
			-- ZGGrilek
			name = AL["Gri'lek"],
			npcID = 15082,
			Level = 999,
			DisplayIDs = { { 8390 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 19961 }, -- Gri'lek's Grinder
				{ 2, 19962 }, -- Gri'lek's Carver
				{ 4, 19939 }, -- Gri'lek's Blood
			},
		},
		{
			-- ZGHazzarah
			name = AL["Hazza'rah"],
			npcID = 15083,
			Level = 999,
			DisplayIDs = { { 15267 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 19967 }, -- Thoughtblighter
				{ 2, 19968 }, -- Fiery Retributer
				{ 4, 19942 }, -- Hazza'rah's Dream Thread
			},
		},
		{
			-- ZGRenataki
			name = AL["Renataki"],
			npcID = 15084,
			Level = 999,
			DisplayIDs = { { 15268 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 19964 }, -- Renataki's Soul Conduit
				{ 2, 19963 }, -- Pitchfork of Madness
				{ 4, 19940 }, -- Renataki's Tooth
			},
		},
		{
			-- ZGWushoolay
			name = AL["Wushoolay"],
			npcID = 15085,
			Level = 999,
			DisplayIDs = { { 15269 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 19993 }, -- Hoodoo Hunting Bow
				{ 2, 19965 }, -- Wushoolay's Poker
				{ 4, 19941 }, -- Wushoolay's Mane
			},
		},
		{
			-- ZGGahzranka
			name = AL["Gahz'ranka"],
			npcID = 15114,
			Level = 999,
			DisplayIDs = { { 15288 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 19945 }, -- Foror's Eyepatch
				{ 2, 19944 }, -- Nat Pagle's Fish Terminator
				{ 4, 19947 }, -- Nat Pagle's Broken Reel
				{ 5, 19946 }, -- Tigule's Harpoon
				{ 7, 22739 }, -- Tome of Polymorph: Turtle
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 56084 }, -- Middle Piece of an Ancient Idol
			},
		},
		{
			-- ZGThekal
			name = AL["High Priest Thekal"],
			npcID = 14509,
			Level = 999,
			DisplayIDs = { { 15216 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 16, 19902 }, -- Swift Zulian Tiger
				{ 17, 19897 }, -- Betrayer's Boots
				{ 18, 19896 }, -- Thekal's Grasp
				{ 20, 19899 }, -- Ritualistic Legguards
				{ 21, 20260 }, -- Seafury Leggings
				{ 22, 20266 }, -- Peacekeeper Leggings
				{ 23, 19898 }, -- Seal of Jin
				{ 24, 19901 }, -- Zulian Slicer
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 22720 }, -- Zulian Headdress
				{ 103, 22716 }, -- Belt of Untapped Power
				{ 104, 22718 }, -- Blooddrenched Mask
				{ 105, 22715 }, -- Gloves of the Tormented
				{ 106, 22714 }, -- Sacrificial Gauntlets
				{ 107, 22711 }, -- Cloak of the Hakkari Worshipers
				{ 108, 22712 }, -- Might of the Tribe
				{ 109, 22721 }, -- Band of Servitude
				{ 110, 22722 }, -- Seal of the Gurubashi Berserker
				{ 111, 22713 }, -- Zulian Scepter of Rites
			},
		},
		{
			-- ZGArlokk
			name = AL["High Priestess Arlokk"],
			npcID = 14515,
			Level = 999,
			DisplayIDs = { { 15218 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 16, 19910 }, -- Arlokk's Grasp
				{ 17, 19909 }, -- Will of Arlokk
				{ 19, 19913 }, -- Bloodsoaked Greaves
				{ 20, 19912 }, -- Overlord's Onyx Band
				{ 21, 19922 }, -- Arlokk's Hoodoo Stick
				{ 23, 19914 }, -- Panther Hide Sack
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 22720 }, -- Zulian Headdress
				{ 103, 22716 }, -- Belt of Untapped Power
				{ 104, 22718 }, -- Blooddrenched Mask
				{ 105, 22715 }, -- Gloves of the Tormented
				{ 106, 22714 }, -- Sacrificial Gauntlets
				{ 107, 22711 }, -- Cloak of the Hakkari Worshipers
				{ 108, 22712 }, -- Might of the Tribe
				{ 109, 22721 }, -- Band of Servitude
				{ 110, 22722 }, -- Seal of the Gurubashi Berserker
				{ 111, 22713 }, -- Zulian Scepter of Rites
			},
		},
		{
			-- ZGJindo
			name = AL["Jin'do the Hexxer"],
			npcID = 11380,
			Level = 999,
			DisplayIDs = { { 11311 } },
			AtlasMapBossID = 10,
			[NORMAL_DIFF] = {
				{ 1, 19721 }, -- Primal Hakkari Shawl
				{ 2, 19724 }, -- Primal Hakkari Aegis
				{ 3, 19723 }, -- Primal Hakkari Kossack
				{ 4, 19722 }, -- Primal Hakkari Tabard
				{ 5, 19717 }, -- Primal Hakkari Armsplint
				{ 6, 19716 }, -- Primal Hakkari Bindings
				{ 7, 19718 }, -- Primal Hakkari Stanchion
				{ 8, 19719 }, -- Primal Hakkari Girdle
				{ 9, 19720 }, -- Primal Hakkari Sash
				{ 11, 22637 }, -- Primal Hakkari Idol
				{ 16, 19885 }, -- Jin'do's Evil Eye
				{ 17, 19891 }, -- Jin'do's Bag of Whammies
				{ 18, 19890 }, -- Jin'do's Hexxer
				{ 19, 19884 }, -- Jin'do's Judgement
				{ 21, 19886 }, -- The Hexxer's Cover
				{ 22, 19875 }, -- Bloodstained Coif
				{ 23, 19888 }, -- Overlord's Embrace
				{ 24, 19929 }, -- Bloodtinged Gloves
				{ 25, 19894 }, -- Bloodsoaked Gauntlets
				{ 26, 19889 }, -- Blooddrenched Leggings
				{ 27, 19887 }, -- Bloodstained Legplates
				{ 28, 19892 }, -- Animist's Boots
			},
		},
		{
			-- ZGHakkar
			name = AL["Hakkar"],
			npcID = 14834,
			Level = 999,
			DisplayIDs = { { 15295 } },
			AtlasMapBossID = 11,
			[NORMAL_DIFF] = {
				{ 1, 19857 }, -- Cloak of Consumption
				{ 2, [ATLASLOOTJOURNAL_IT_HORDE] = 20257, [ATLASLOOTJOURNAL_IT_ALLIANCE] = 20264 }, -- Seafury Gauntlets / Peacekeeper Gauntlets
				{ 3, 19855 }, -- Bloodsoaked Legplates
				{ 4, 19876 }, -- Soul Corrupter's Necklace
				{ 5, 19856 }, -- The Eye of Hakkar
				{ 7, 19802 }, -- Heart of Hakkar
				{ 16, 19861 }, -- Touch of Chaos
				{ 17, 19853 }, -- Gurubashi Dwarf Destroyer
				{ 18, 19862 }, -- Aegis of the Blood God
				{ 19, 19864 }, -- Bloodcaller
				{ 20, 19865 }, -- Warblade of the Hakkari
				{ 22, 19852 }, -- Ancient Hakkari Manslayer
				{ 23, 19859 }, -- Fang of the Faceless
				{ 24, 19854 }, -- Zin'rokh, Destroyer of Worlds
			},
		},
		{
			-- ZGShared
			name = AL["High Priest Shared loot"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 22721 }, -- Band of Servitude
				{ 2, 22722 }, -- Seal of the Gurubashi Berserker
				{ 4, 22720 }, -- Zulian Headdress
				{ 5, 22718 }, -- Blooddrenched Mask
				{ 6, 22711 }, -- Cloak of the Hakkari Worshipers
				{ 7, 22712 }, -- Might of the Tribe
				{ 8, 22715 }, -- Gloves of the Tormented
				{ 9, 22714 }, -- Sacrificial Gauntlets
				{ 10, 22716 }, -- Belt of Untapped Power
				{ 11, 22713 }, -- Zulian Scepter of Rites
			},
		},
		{
			-- ZGTrash1
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 20263 }, -- Gurubashi Helm
				{ 2, 20259 }, -- Shadow Panther Hide Gloves
				{ 3, 20261 }, -- Shadow Panther Hide Belt
				{ 4, 19921 }, -- Zulian Hacker
				{ 5, 19908 }, -- Sceptre of Smiting
				{ 7, 19706 }, -- Bloodscalp Coin
				{ 8, 19701 }, -- Gurubashi Coin
				{ 9, 19700 }, -- Hakkari Coin
				{ 10, 19699 }, -- Razzashi Coin
				{ 11, 19704 }, -- Sandfury Coin
				{ 12, 19705 }, -- Skullsplitter Coin
				{ 13, 19702 }, -- Vilebranch Coin
				{ 14, 19703 }, -- Witherbark Coin
				{ 15, 19698 }, -- Zulian Coin
				{ 16, 20258 }, -- Zulian Ceremonial Staff
				{ 17, 19726 }, -- Bloodvine
				{ 18, 19774 }, -- Souldarite
				{ 19, 19767 }, -- Primal Bat Leather
				{ 20, 19768 }, -- Primal Tiger Leather
				{ 22, 19708 }, -- Blue Hakkari Bijou
				{ 23, 19713 }, -- Bronze Hakkari Bijou
				{ 24, 19715 }, -- Gold Hakkari Bijou
				{ 25, 19711 }, -- Green Hakkari Bijou
				{ 26, 19710 }, -- Orange Hakkari Bijou
				{ 27, 19712 }, -- Purple Hakkari Bijou
				{ 28, 19707 }, -- Red Hakkari Bijou
				{ 29, 19714 }, -- Silver Hakkari Bijou
				{ 30, 19709 }, -- Yellow Hakkari Bijou
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 70218, 55364 }, -- Plans: Guardbreaker Charm
				{ 2, 37010 }, -- Razzashi Hatchling
			},
		},
		{
			-- ZGEnchants
			name = AL["Enchants"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 19789 }, -- Prophetic Aura
				{ 2, 19787 }, -- Presence of Sight
				{ 3, 19788 }, -- Hoodoo Hex
				{ 4, 19784 }, -- Death's Embrace
				{ 5, 19790 }, -- Animist's Caress
				{ 6, 19785 }, -- Falcon's Call
				{ 7, 19786 }, -- Vodouisant's Vigilant Embrace
				{ 8, 19783 }, -- Syncretist's Sigil
				{ 9, 19782 }, -- Presence of Might
				{ 16, 20077 }, -- Zandalar Signet of Might
				{ 17, 20076 }, -- Zandalar Signet of Mojo
				{ 18, 20078 }, -- Zandalar Signet of Serenity
				{ 20, 22635 }, -- Savage Guard
			},
		},
		{
			-- ZGMuddyChurningWaters
			name = AL["Muddy Churning Waters"],
			ExtraList = true,
			AtlasMapBossID = "1'",
			[NORMAL_DIFF] = {
				{ 1, 19975 }, -- Zulian Mudskunk
			},
		},
		{
			-- ZGJinxedHoodooPile
			name = AL["Jinxed Hoodoo Pile"],
			ExtraList = true,
			AtlasMapBossID = "2'",
			[NORMAL_DIFF] = {
				{ 1, 19727 }, -- Blood Scythe
				{ 3, 19820 }, -- Punctured Voodoo Doll
				{ 4, 19818 }, -- Punctured Voodoo Doll
				{ 5, 19819 }, -- Punctured Voodoo Doll
				{ 6, 19814 }, -- Punctured Voodoo Doll
				{ 7, 19821 }, -- Punctured Voodoo Doll
				{ 8, 19816 }, -- Punctured Voodoo Doll
				{ 9, 19817 }, -- Punctured Voodoo Doll
				{ 10, 19815 }, -- Punctured Voodoo Doll
				{ 11, 19813 }, -- Punctured Voodoo Doll
			},
		},
	},
}

data["BlackwingLair"] = {
	MapID = 2677,
	InstanceID = 469,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "BlackwingLair",
	AtlasMapFile = "CL_BlackwingLair",
	AtlasMapFile_AL = "BlackwingLair",
	ContentType = RAID40_CONTENT,
	LoadDifficulty = RAID40_DIFF,
	ContentPhase = 3,
	items = {
		{
			-- BWLRazorgore
			name = AL["Razorgore the Untamed"],
			npcID = 12435,
			Level = 999,
			DisplayIDs = { { 10115 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 16926 }, -- Bindings of Transcendence
				{ 2, 16918 }, -- Netherwind Bindings
				{ 3, 16934 }, -- Nemesis Bracers
				{ 4, 16911 }, -- Bloodfang Bracers
				{ 5, 16904 }, -- Stormrage Bracers
				{ 6, 16935 }, -- Dragonstalker's Bracers
				{ 7, 16943 }, -- Bracers of Ten Storms
				{ 8, 16951 }, -- Judgement Bindings
				{ 9, 16959 }, -- Bracelets of Wrath
				{ 16, 19336 }, -- Arcane Infused Gem
				{ 17, 19337 }, -- The Black Book
				{ 19, 19370 }, -- Mantle of the Blackwing Cabal
				{ 20, 19369 }, -- Gloves of Rapid Evolution
				{ 21, 19335 }, -- Spineshatter
				{ 22, 19334 }, -- The Untamed Blade
			},
		},
		{
			-- BWLVaelastrasz
			name = AL["Vaelastrasz the Corrupt"],
			npcID = 13020,
			Level = 999,
			DisplayIDs = { { 13992 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 16925 }, -- Belt of Transcendence
				{ 2, 16818 }, -- Netherwind Belt
				{ 3, 16933 }, -- Nemesis Belt
				{ 4, 16910 }, -- Bloodfang Belt
				{ 5, 16903 }, -- Stormrage Belt
				{ 6, 16936 }, -- Dragonstalker's Belt
				{ 7, 16944 }, -- Belt of Ten Storms
				{ 8, 16952 }, -- Judgement Belt
				{ 9, 16960 }, -- Waistband of Wrath
				{ 16, 19339 }, -- Mind Quickening Gem
				{ 17, 19340 }, -- Rune of Metamorphosis
				{ 19, 19372 }, -- Helm of Endless Rage
				{ 20, 19371 }, -- Pendant of the Fallen Dragon
				{ 21, 19348 }, -- Red Dragonscale Protector
				{ 22, 19346 }, -- Dragonfang Blade
			},
		},
		{
			-- BWLLashlayer
			name = AL["Broodlord Lashlayer"],
			npcID = 12017,
			Level = 999,
			DisplayIDs = { { 14308 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 16919 }, -- Boots of Transcendence
				{ 2, 16912 }, -- Netherwind Boots
				{ 3, 16927 }, -- Nemesis Boots
				{ 4, 16906 }, -- Bloodfang Boots
				{ 5, 16898 }, -- Stormrage Boots
				{ 6, 16941 }, -- Dragonstalker's Greaves
				{ 7, 16949 }, -- Greaves of Ten Storms
				{ 8, 16957 }, -- Judgement Sabatons
				{ 9, 16965 }, -- Sabatons of Wrath
				{ 11, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 12, 33083 }, -- Elementium Sharpening Stone
				{ 16, 19341 }, -- Lifegiving Gem
				{ 17, 19342 }, -- Venomous Totem
				{ 19, 19373 }, -- Black Brood Pauldrons
				{ 20, 19374 }, -- Bracers of Arcane Accuracy
				{ 21, 19350 }, -- Heartstriker
				{ 22, 19351 }, -- Maladath, Runed Blade of the Black Flight
				{ 24, 20383 }, -- Head of the Broodlord Lashlayer
			},
		},
		{
			-- BWLFiremaw
			name = AL["Firemaw"],
			npcID = 11983,
			Level = 999,
			DisplayIDs = { { 6377 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 16920 }, -- Handguards of Transcendence
				{ 2, 16913 }, -- Netherwind Gloves
				{ 3, 16928 }, -- Nemesis Gloves
				{ 4, 16907 }, -- Bloodfang Gloves
				{ 5, 16899 }, -- Stormrage Handguards
				{ 6, 16940 }, -- Dragonstalker's Gauntlets
				{ 7, 16948 }, -- Gauntlets of Ten Storms
				{ 8, 16956 }, -- Judgement Gauntlets
				{ 9, 16964 }, -- Gauntlets of Wrath
				{ 13, 19344 }, -- Natural Alignment Crystal
				{ 14, 19343 }, -- Scrolls of Blinding Light
				{ 16, 19394 }, -- Drake Talon Pauldrons
				{ 17, 19398 }, -- Cloak of Firemaw
				{ 18, 19399 }, -- Black Ash Robe
				{ 19, 19400 }, -- Firemaw's Clutch
				{ 20, 19396 }, -- Taut Dragonhide Belt
				{ 21, 19401 }, -- Primalist's Linked Legguards
				{ 22, 19402 }, -- Legguards of the Fallen Crusader
				{ 24, 19365 }, -- Claw of the Black Drake
				{ 25, 19353 }, -- Drake Talon Cleaver
				{ 26, 19355 }, -- Shadow Wing Focus Staff
				{ 28, 19397 }, -- Ring of Blackrock
				{ 29, 19395 }, -- Rejuvenating Gem
			},
		},
		{
			-- BWLEbonroc
			name = AL["Ebonroc"],
			npcID = 14601,
			Level = 999,
			DisplayIDs = { { 6377 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 16920 }, -- Handguards of Transcendence
				{ 2, 16913 }, -- Netherwind Gloves
				{ 3, 16928 }, -- Nemesis Gloves
				{ 4, 16907 }, -- Bloodfang Gloves
				{ 5, 16899 }, -- Stormrage Handguards
				{ 6, 16940 }, -- Dragonstalker's Gauntlets
				{ 7, 16948 }, -- Gauntlets of Ten Storms
				{ 8, 16956 }, -- Judgement Gauntlets
				{ 9, 16964 }, -- Gauntlets of Wrath
				{ 11, 19345 }, -- Aegis of Preservation
				{ 12, 19406 }, -- Drake Fang Talisman
				{ 13, 19395 }, -- Rejuvenating Gem
				{ 16, 19394 }, -- Drake Talon Pauldrons
				{ 17, 19407 }, -- Ebony Flame Gloves
				{ 18, 19396 }, -- Taut Dragonhide Belt
				{ 19, 19405 }, -- Malfurion's Blessed Bulwark
				{ 21, 19368 }, -- Dragonbreath Hand Cannon
				{ 22, 19353 }, -- Drake Talon Cleaver
				{ 23, 19355 }, -- Shadow Wing Focus Staff
				{ 26, 19403 }, -- Band of Forced Concentration
				{ 27, 19397 }, -- Ring of Blackrock
			},
		},
		{
			-- BWLFlamegor
			name = AL["Flamegor"],
			npcID = 11981,
			Level = 999,
			DisplayIDs = { { 6377 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 16920 }, -- Handguards of Transcendence
				{ 2, 16913 }, -- Netherwind Gloves
				{ 3, 16928 }, -- Nemesis Gloves
				{ 4, 16907 }, -- Bloodfang Gloves
				{ 5, 16899 }, -- Stormrage Handguards
				{ 6, 16940 }, -- Dragonstalker's Gauntlets
				{ 7, 16948 }, -- Gauntlets of Ten Storms
				{ 8, 16956 }, -- Judgement Gauntlets
				{ 9, 16964 }, -- Gauntlets of Wrath
				{ 11, 19395 }, -- Rejuvenating Gem
				{ 12, 19431 }, -- Styleen's Impeding Scarab
				{ 16, 19394 }, -- Drake Talon Pauldrons
				{ 17, 19430 }, -- Shroud of Pure Thought
				{ 18, 19396 }, -- Taut Dragonhide Belt
				{ 19, 19433 }, -- Emberweave Leggings
				{ 21, 19367 }, -- Dragon's Touch
				{ 22, 19353 }, -- Drake Talon Cleaver
				{ 23, 19357 }, -- Herald of Woe
				{ 24, 19355 }, -- Shadow Wing Focus Staff
				{ 26, 19432 }, -- Circle of Applied Force
				{ 27, 19397 }, -- Ring of Blackrock
			},
		},
		{
			-- BWLChromaggus
			name = AL["Chromaggus"],
			npcID = 14020,
			Level = 999,
			DisplayIDs = { { 14367 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, 16924 }, -- Pauldrons of Transcendence
				{ 2, 16917 }, -- Netherwind Mantle
				{ 3, 16932 }, -- Nemesis Spaulders
				{ 4, 16832 }, -- Bloodfang Spaulders
				{ 5, 16902 }, -- Stormrage Pauldrons
				{ 6, 16937 }, -- Dragonstalker's Spaulders
				{ 7, 16945 }, -- Epaulets of Ten Storms
				{ 8, 16953 }, -- Judgement Spaulders
				{ 9, 16961 }, -- Pauldrons of Wrath
				{ 11, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 12, 33084 }, -- Pristine Chromatic Scale
				{ 16, 19389 }, -- Taut Dragonhide Shoulderpads
				{ 17, 19386 }, -- Elementium Threaded Cloak
				{ 18, 19390 }, -- Taut Dragonhide Gloves
				{ 19, 19388 }, -- Angelista's Grasp
				{ 20, 19393 }, -- Primalist's Linked Waistguard
				{ 21, 19392 }, -- Girdle of the Fallen Crusader
				{ 22, 19385 }, -- Empowered Leggings
				{ 23, 19391 }, -- Shimmering Geta
				{ 24, 19387 }, -- Chromatic Boots
				{ 26, 19361 }, -- Ashjre'thul, Crossbow of Smiting
				{ 27, 19349 }, -- Elementium Reinforced Bulwark
				{ 28, 19347 }, -- Claw of Chromaggus
				{ 29, 19352 }, -- Chromatically Tempered Sword
			},
		},
		{
			-- BWLNefarian
			name = AL["Nefarian"],
			npcID = 11583,
			Level = 999,
			DisplayIDs = { { 11380 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				-- Hidden items
				{ 0, 17962 }, -- Blue Sack of Gems
				{ 0, 17963 }, -- Green Sack of Gems
				{ 0, 17964 }, -- Gray Sack of Gems
				{ 0, 17965 }, -- Yellow Sack of Gems
				{ 0, 17969 }, -- Red Sack of Gems
				{ 1, 16923 }, -- Robes of Transcendence
				{ 2, 16916 }, -- Netherwind Robes
				{ 3, 16931 }, -- Nemesis Robes
				{ 4, 16905 }, -- Bloodfang Chestpiece
				{ 5, 16897 }, -- Stormrage Chestguard
				{ 6, 16942 }, -- Dragonstalker's Breastplate
				{ 7, 16950 }, -- Breastplate of Ten Storms
				{ 8, 16958 }, -- Judgement Breastplate
				{ 9, 16966 }, -- Breastplate of Wrath
				{ 11, [ATLASLOOTJOURNAL_IT_HORDE] = 19002, [ATLASLOOTJOURNAL_IT_ALLIANCE] = 19003 }, -- Head of Nefarian
				{ 16, 19360 }, -- Lok'amir il Romathis
				{ 17, 19363 }, -- Crul'shorukh, Edge of Chaos
				{ 18, 19364 }, -- Ashkandi, Greatsword of the Brotherhood
				{ 19, 19356 }, -- Staff of the Shadow Flame
				{ 21, 19375 }, -- Mish'undare, Circlet of the Mind Flayer
				{ 22, 19377 }, -- Prestor's Talisman of Connivery
				{ 23, 19378 }, -- Cloak of the Brood Lord
				{ 24, 19380 }, -- Therazane's Link
				{ 25, 19381 }, -- Boots of the Shadow Flame
				{ 26, 19376 }, -- Archimtiros' Ring of Reckoning
				{ 27, 19382 }, -- Pure Elementium Band
				{ 28, 19379 }, -- Neltharion's Tear
				{ 30, 11938 }, -- Sack of Gems
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 13013 }, -- Elder Wizard's Mantle
				{ 103, 13144 }, -- Serenity Belt
				{ 104, 13008 }, -- Dalewind Trousers
				{ 105, 13116 }, -- Spaulders of the Unseen
				{ 106, 13009 }, -- Cow King's Hide
				{ 107, 13120 }, -- Deepfury Bracers
				{ 108, 2564 }, -- Elven Spirit Claws
				{ 109, 13118 }, -- Serpentine Sash
				{ 110, 9402 }, -- Earthborn Kilt
				{ 111, 13111 }, -- Sandals of the Insurgent
				{ 112, 13133 }, -- Drakesfire Epaulets
				{ 113, 13135 }, -- Lordly Armguards
				{ 114, 13126 }, -- Battlecaller Gauntlets
				{ 115, 13130 }, -- Windrunner Legguards
				{ 116, 13125 }, -- Elven Chain Boots
				{ 117, 13073 }, -- Mugthol's Helm
				{ 118, 13066 }, -- Wyrmslayer Spaulders
				{ 119, 13067 }, -- Hydralick Armor
				{ 120, 13072 }, -- Stonegrip Gauntlets
				{ 121, 13077 }, -- Girdle of Uther
				{ 122, 13070 }, -- Sapphiron's Scale Boots
				{ 123, 13007 }, -- Mageflame Cloak
				{ 124, 13002 }, -- Lady Alizabeth's Pendant
				{ 125, 13085 }, -- Horizon Choker
				{ 126, 13091 }, -- Medallion of Grand Marshal Morris
				{ 127, 5266 }, -- Eye of Adaegus
				{ 128, 13001 }, -- Maiden's Circle
				{ 129, 13096 }, -- Band of the Hierophant
				{ 130, 7734 }, -- Six Demon Bag
				{ 201, 11302 }, -- Uther's Strength
				{ 202, 1203 }, -- Aegis of Stormwind
				{ 203, 4696 }, -- Lapidis Tankard of Tidesippe
				{ 204, 13030 }, -- Basilisk Bone
				{ 205, 13015 }, -- Serathil
				{ 206, 13003 }, -- Lord Alexander's Battle Axe
				{ 207, 13139 }, -- Guttbuster
				{ 208, 13146 }, -- Shell Launcher Shotgun
				{ 209, 13046 }, -- Blanchard's Stout
				{ 210, 13047 }, -- Twig of the World Tree
				{ 211, 13060 }, -- The Needler
				{ 212, 13036 }, -- Assassination Blade
				{ 213, 13053 }, -- Doombringer
				{ 214, 13040 }, -- Heartseeking Crossbow
				{ 215, 13004 }, -- Torch of Austen
				{ 216, 13065 }, -- Wand of Allistarj
				{ 217, 22388, 22385 }, -- Plans: Titanic Leggings
				{ 218, 22389, 22383 }, -- Plans: Sageblade
				{ 219, 22390, 22384 }, -- Plans: Persuader
				{ 220, 12698, 12625 }, -- Plans: Dawnbringer Shoulders
				{ 221, 1973 }, -- Orb of Deception
				{ 222, 36551 }, -- Black Drake
			},
		},
		{
			name = AL["Ezzel Darkbrewer"],
			npcID = 65148,
			Level = 999,
			DisplayIDs = { { 21520 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33077 }, -- Apron of Fuming Protection
				{ 2, 33074 }, -- Taut Dragonhide Boots
				{ 3, 33080 }, -- Wingbone Vambraces
				{ 4, 33081 }, -- Flask of Petrified Gold
				{ 5, 33073 }, -- Philosopher's Barrier
				{ 6, 33086 }, -- Libram of Hallowed Ground
				{ 7, 33097 }, -- Idol of Acidity
				{ 8, 33090 }, -- Totem of Distant Tremors
				{ 9, 33075 }, -- Staff of Cleansing Vapors
				{ 10, 33079 }, -- Philosopher's Stone Replica
				{ 11, 33078 }, -- Vials of Volatile Acid
				{ 12, 33076 }, -- Ichorus
				{ 16, 33085 }, -- Over-Tinkered Lens
			},
		},
		{
			-- BWLTrashMobs
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 19436 }, -- Cloak of Draconic Might
				{ 2, 19439 }, -- Interlaced Shadow Jerkin
				{ 3, 19437 }, -- Boots of Pure Thought
				{ 4, 19438 }, -- Ringo's Blizzard Boots
				{ 5, 19434 }, -- Band of Dark Dominion
				{ 6, 19435 }, -- Essence Gatherer
				{ 7, 19362 }, -- Doom's Edge
				{ 8, 19354 }, -- Draconic Avenger
				{ 9, 19358 }, -- Draconic Maul
				{ 11, 18562 }, -- Elementium Ore
			},
		},
		{
			name = AL["OctoWoW Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 83572 }, -- Grimoire of Demon Gate
				{ 2, 70173, 56062 }, -- Plans: Blackwing Signet of Command
			},
		},
		T2_SET,
	},
}

data["TheRuinsofAhnQiraj"] = {
	-- AQ20
	MapID = 3429,
	InstanceID = 509,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "TheRuinsofAhnQiraj",
	AtlasMapFile = "CL_TheRuinsofAhnQiraj",
	AtlasMapFile_AL = "TheRuinsofAhnQiraj",
	ContentType = RAID20_CONTENT,
	LoadDifficulty = RAID20_DIFF,
	ContentPhase = 5,
	items = {
		{
			-- AQ20Kurinnaxx
			name = AL["Kurinnaxx"],
			npcID = 15348,
			Level = 999,
			DisplayIDs = { { 15742 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 21499 }, -- Vestments of the Shifting Sands
				{ 2, 21498 }, -- Qiraji Sacrificial Dagger
				{ 4, 21502 }, -- Sand Reaver Wristguards
				{ 5, 21501 }, -- Toughened Silithid Hide Gloves
				{ 6, 21500 }, -- Belt of the Inquisition
				{ 7, 21503 }, -- Belt of the Sand Reaver
				{ 19, 20885 }, -- Qiraji Martial Drape
				{ 20, 20889 }, -- Qiraji Regal Drape
				{ 21, 20888 }, -- Qiraji Ceremonial Ring
				{ 22, 20884 }, -- Qiraji Magisterial Ring
			},
		},
		{
			-- AQ20Rajaxx
			name = AL["General Rajaxx"],
			npcID = 15341,
			Level = 999,
			DisplayIDs = { { 15376 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 21493 }, -- Boots of the Vanguard
				{ 2, 21492 }, -- Manslayer of the Qiraji
				{ 4, 21496 }, -- Bracers of Qiraji Command
				{ 5, 21494 }, -- Southwind's Grasp
				{ 6, 21495 }, -- Legplates of the Qiraji Command
				{ 7, 21497 }, -- Boots of the Qiraji General
				{ 9, "INV_Box_01", nil, AL["Trash"] },
				{ 10, 21810 }, -- Treads of the Wandering Nomad
				{ 11, 21809 }, -- Fury of the Forgotten Swarm
				{ 12, 21806 }, -- Gavel of Qiraji Authority
				{ 14, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 15, 81004 }, -- Sandswept Obsidian Dagger
				{ 19, 20885 }, -- Qiraji Martial Drape
				{ 20, 20889 }, -- Qiraji Regal Drape
				{ 21, 20888 }, -- Qiraji Ceremonial Ring
				{ 22, 20884 }, -- Qiraji Magisterial Ring
			},
		},
		{
			-- AQ20Moam
			name = AL["Moam"],
			npcID = 15340,
			Level = 999,
			DisplayIDs = { { 15392 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 21472 }, -- Dustwind Turban
				{ 2, 21467 }, -- Thick Silithid Chestguard
				{ 3, 21479 }, -- Gauntlets of the Immovable
				{ 4, 21471 }, -- Talon of Furious Concentration
				{ 6, 21455 }, -- Southwind Helm
				{ 7, 21468 }, -- Mantle of Maz'Nadir
				{ 8, 21474 }, -- Chitinous Shoulderguards
				{ 9, 21470 }, -- Cloak of the Savior
				{ 10, 21469 }, -- Gauntlets of Southwind
				{ 11, 21476 }, -- Obsidian Scaled Leggings
				{ 12, 21475 }, -- Legplates of the Destroyer
				{ 13, 21477 }, -- Ring of Fury
				{ 14, 21473 }, -- Eye of Moam
				{ 16, 20890 }, -- Qiraji Ornate Hilt
				{ 17, 20886 }, -- Qiraji Spiked Hilt
				{ 21, 20888 }, -- Qiraji Ceremonial Ring
				{ 22, 20884 }, -- Qiraji Magisterial Ring
				{ 24, 22220, 22194 }, -- Plans: Black Grasp of the Destroyer
			},
		},
		{
			-- AQ20Buru
			name = AL["Buru the Gorger"],
			npcID = 15370,
			Level = 999,
			DisplayIDs = { { 15654 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, [ATLASLOOTJOURNAL_IT_HORDE] = 21487, [ATLASLOOTJOURNAL_IT_ALLIANCE] = 21486 }, -- Slimy Scaled Gauntlets / Gloves of the Swarm
				{ 2, 21485 }, -- Buru's Skull Fragment
				{ 5, 21491 }, -- Scaled Bracers of the Gorger
				{ 6, 21489 }, -- Quicksand Waders
				{ 7, 21490 }, -- Slime Kickers
				{ 8, 21488 }, -- Fetish of Chitinous Spikes
				{ 16, 20890 }, -- Qiraji Ornate Hilt
				{ 17, 20886 }, -- Qiraji Spiked Hilt
				{ 20, 20885 }, -- Qiraji Martial Drape
				{ 21, 20889 }, -- Qiraji Regal Drape
				{ 22, 20888 }, -- Qiraji Ceremonial Ring
				{ 23, 20884 }, -- Qiraji Magisterial Ring
			},
		},
		{
			-- AQ20Ayamiss
			name = AL["Ayamiss the Hunter"],
			npcID = 15369,
			Level = 999,
			DisplayIDs = { { 15431 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 21479 }, -- Gauntlets of the Immovable
				{ 2, 21478 }, -- Bow of Taut Sinew
				{ 3, 21466 }, -- Stinger of Ayamiss
				{ 5, 21484 }, -- Helm of Regrowth
				{ 6, 21480 }, -- Scaled Silithid Gauntlets
				{ 7, 21482 }, -- Boots of the Fiery Sands
				{ 8, 21481 }, -- Boots of the Desert Protector
				{ 9, 21483 }, -- Ring of the Desert Winds
				{ 16, 20890 }, -- Qiraji Ornate Hilt
				{ 17, 20886 }, -- Qiraji Spiked Hilt
				{ 20, 20885 }, -- Qiraji Martial Drape
				{ 21, 20889 }, -- Qiraji Regal Drape
				{ 22, 20888 }, -- Qiraji Ceremonial Ring
				{ 23, 20884 }, -- Qiraji Magisterial Ring
			},
		},
		{
			-- AQ20Ossirian
			name = AL["Ossirian the Unscarred"],
			npcID = 15339,
			Level = 999,
			DisplayIDs = { { 15432 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 21460 }, -- Helm of Domination
				{ 2, [ATLASLOOTJOURNAL_IT_HORDE] = 21454, [ATLASLOOTJOURNAL_IT_ALLIANCE] = 21453 }, -- Runic Stone Shoulders / Mantle of the Horusath
				{ 3, 21456 }, -- Sandstorm Cloak
				{ 4, 21464 }, -- Shackles of the Unscarred
				{ 5, 21457 }, -- Bracers of Brutality
				{ 6, 21462 }, -- Gloves of Dark Wisdom
				{ 7, 21458 }, -- Gauntlets of New Life
				{ 8, 21463 }, -- Ossirian's Binding
				{ 9, 21461 }, -- Leggings of the Black Blizzard
				{ 10, 21459 }, -- Crossbow of Imminent Doom
				{ 11, 21715 }, -- Sand Polished Hammer
				{ 12, 21452 }, -- Staff of the Ruins
				{ 16, 20890 }, -- Qiraji Ornate Hilt
				{ 17, 20886 }, -- Qiraji Spiked Hilt
				{ 23, 21220 }, -- Head of Ossirian the Unscarred
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 21214 }, -- Tome of Frostbolt XI
				{ 103, 21279 }, -- Tome of Fireball XII
				{ 104, 21280 }, -- Tome of Arcane Missiles VIII
				{ 105, 21281 }, -- Grimoire of Shadow Bolt X
				{ 106, 21282 }, -- Grimoire of Immolate VIII
				{ 107, 21283 }, -- Grimoire of Corruption VII
				{ 108, 21284 }, -- Codex of Greater Heal V
				{ 109, 21285 }, -- Codex of Renew X
				{ 110, 21287 }, -- Codex of Prayer of Healing V
				{ 111, 21288 }, -- Libram: Blessing of Wisdom VI
				{ 112, 21289 }, -- Libram: Blessing of Might VII
				{ 113, 21290 }, -- Libram: Holy Light IX
				{ 114, 21291 }, -- Tablet of Healing Wave X
				{ 115, 21292 }, -- Tablet of Strength of Earth Totem V
				{ 116, 21293 }, -- Tablet of Grace of Air Totem III
				{ 117, 21294 }, -- Book of Healing Touch XI
				{ 118, 21295 }, -- Book of Starfire VII
				{ 119, 21296 }, -- Book of Rejuvenation XI
				{ 120, 21297 }, -- Manual of Heroic Strike IX
				{ 121, 21298 }, -- Manual of Battle Shout VII
				{ 122, 21299 }, -- Manual of Revenge VI
				{ 123, 21300 }, -- Handbook of Backstab IX
				{ 124, 21302 }, -- Handbook of Lethal Poisons
				{ 125, 21303 }, -- Handbook of Feint V
				{ 126, 21304 }, -- Guide: Multi-Shot V
				{ 127, 21306 }, -- Guide: Serpent Sting IX
				{ 128, 21307 }, -- Guide: Aspect of the Hawk VII
			},
		},
		{
			-- AQ20Trash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, [ATLASLOOTJOURNAL_IT_HORDE] = 21804, [ATLASLOOTJOURNAL_IT_ALLIANCE] = 21803 }, -- Coif of Elemental Fury / Helm of the Holy Avenger
				{ 2, 21805 }, -- Polished Obsidian Pauldrons
				{ 5, 20873 }, -- Alabaster Idol
				{ 6, 20869 }, -- Amber Idol
				{ 7, 20866 }, -- Azure Idol
				{ 8, 20870 }, -- Jasper Idol
				{ 9, 20868 }, -- Lambent Idol
				{ 10, 20871 }, -- Obsidian Idol
				{ 11, 20867 }, -- Onyx Idol
				{ 12, 20872 }, -- Vermillion Idol
				{ 14, 21761 }, -- Scarab Coffer Key
				{ 15, 21156 }, -- Scarab Bag
				{ 16, 21801 }, -- Antenna of Invigoration
				{ 17, 21800 }, -- Silithid Husked Launcher
				{ 18, 21802 }, -- The Lost Kris of Zedd
				{ 20, 20864 }, -- Bone Scarab
				{ 21, 20861 }, -- Bronze Scarab
				{ 22, 20863 }, -- Clay Scarab
				{ 23, 20862 }, -- Crystal Scarab
				{ 24, 20859 }, -- Gold Scarab
				{ 25, 20865 }, -- Ivory Scarab
				{ 26, 20860 }, -- Silver Scarab
				{ 27, 20858 }, -- Stone Scarab
				{ 29, 22203 }, -- Large Obsidian Shard
				{ 30, 22202 }, -- Small Obsidian Shard
			},
		},
		{
			-- AQ20ClassBooks
			name = AL["Class books"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 21284 }, -- Codex of Greater Heal V
				{ 2, 21287 }, -- Codex of Prayer of Healing V
				{ 3, 21285 }, -- Codex of Renew X
				{ 4, 21279 }, -- Tome of Fireball XII
				{ 5, 21214 }, -- Tome of Frostbolt XI
				{ 6, 21280 }, -- Tome of Arcane Missiles VIII
				{ 7, 21281 }, -- Grimoire of Shadow Bolt X
				{ 8, 21283 }, -- Grimoire of Corruption VII
				{ 9, 21282 }, -- Grimoire of Immolate VIII
				{ 10, 21300 }, -- Handbook of Backstab IX
				{ 11, 21303 }, -- Handbook of Feint V
				{ 12, 21302 }, -- Handbook of Deadly Poison V
				{ 13, 21294 }, -- Book of Healing Touch XI
				{ 14, 21296 }, -- Book of Rejuvenation XI
				{ 15, 21295 }, -- Book of Starfire VII
				{ 16, 21306 }, -- Guide: Serpent Sting IX
				{ 17, 21304 }, -- Guide: Multi-Shot V
				{ 18, 21307 }, -- Guide: Aspect of the Hawk VII
				{ 19, 21291 }, -- Tablet of Healing Wave X
				{ 20, 21292 }, -- Tablet of Strength of Earth Totem V
				{ 21, 21293 }, -- Tablet of Grace of Air Totem III
				{ 22, 21288 }, -- Libram: Blessing of Wisdom VI
				{ 23, 21289 }, -- Libram: Blessing of Might VII
				{ 24, 21290 }, -- Libram: Holy Light IX
				{ 25, 21298 }, -- Manual of Battle Shout VII
				{ 26, 21299 }, -- Manual of Revenge VI
				{ 27, 21297 }, -- Manual of Heroic Strike IX
			},
		},
		AQ_SCARABS,
		AQ_ENCHANTS,
		AQ_OPENING,
	},
}

data["TheTempleofAhnQiraj"] = {
	-- AQ40
	MapID = 3428,
	InstanceID = 531,
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "TheTempleofAhnQiraj",
	AtlasMapFile = "CL_TheTempleofAhnQiraj",
	AtlasMapFile_AL = "TheTempleofAhnQiraj",
	ContentType = RAID40_CONTENT,
	LoadDifficulty = RAID40_DIFF,
	ContentPhase = 5,
	items = {
		{
			-- AQ40Skeram
			name = AL["The Prophet Skeram"],
			npcID = 15263,
			Level = 999,
			DisplayIDs = { { 15345 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 21699 }, -- Barrage Shoulders
				{ 2, 21814 }, -- Breastplate of Annihilation
				{ 3, 21708 }, -- Beetle Scaled Wristguards
				{ 4, 21698 }, -- Leggings of Immersion
				{ 5, 21705 }, -- Boots of the Fallen Prophet
				{ 6, 21704 }, -- Boots of the Redeemed Prophecy
				{ 7, 21706 }, -- Boots of the Unwavering Will
				{ 9, 21702 }, -- Amulet of Foul Warding
				{ 10, 21700 }, -- Pendant of the Qiraji Guardian
				{ 11, 21701 }, -- Cloak of Concentrated Hatred
				{ 12, 21707 }, -- Ring of Swarming Thought
				{ 13, 21703 }, -- Hammer of Ji'zhi
				{ 14, 21128 }, -- Staff of the Qiraji Prophets
				{ 16, 21237 }, -- Imperial Qiraji Regalia
				{ 17, 21232 }, -- Imperial Qiraji Armaments
				{ 19, 22222 }, -- Plans: Thick Obsidian Breastplate
				--{ 20, 22196 }, -- Thick Obsidian Breastplate
			},
		},
		{
			-- AQ40Trio
			name = AL["Bug Trio"],
			npcID = { 15543, 15544, 15511 },
			Level = 999,
			DisplayIDs = { { 15657 }, { 15658 }, { 15656 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 21693 }, -- Guise of the Devourer
				{ 2, 21694 }, -- Ternary Mantle
				{ 3, 21697 }, -- Cape of the Trinity
				{ 4, 21696 }, -- Robes of the Triumvirate
				{ 5, 21692 }, -- Triad Girdle
				{ 6, 21695 }, -- Angelista's Touch
				{ 8, 21237 }, -- Imperial Qiraji Regalia
				{ 9, 21232 }, -- Imperial Qiraji Armaments
				{ 11, "INV_BOX_02", nil, format(AL["%s killed last"], AL["Lord Kri"]) },
				{ 12, 21680 }, -- Vest of Swift Execution
				{ 13, 21681 }, -- Ring of the Devoured
				{ 14, 21685 }, -- Petrified Scarab
				{ 15, 21603 }, -- Wand of Qiraji Nobility
				{ 16, "INV_BOX_02", nil, format(AL["%s killed last"], AL["Vem"]) },
				{ 17, 21690 }, -- Angelista's Charm
				{ 18, 21689 }, -- Gloves of Ebru
				{ 19, 21691 }, -- Ooze-ridden Gauntlets
				{ 20, 21688 }, -- Boots of the Fallen Hero
				{ 22, "INV_BOX_02", nil, format(AL["%s killed last"], AL["Princess Yauj"]) },
				{ 23, 21686 }, -- Mantle of Phrenic Power
				{ 24, 21684 }, -- Mantle of the Desert's Fury
				{ 25, 21683 }, -- Mantle of the Desert Crusade
				{ 26, 21682 }, -- Bile-Covered Gauntlets
				{ 27, 21687 }, -- Ukko's Ring of Darkness
			},
		},
		{
			-- AQ40Sartura
			name = AL["Battleguard Sartura"],
			npcID = 15516,
			Level = 999,
			DisplayIDs = { { 15583 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 21669 }, -- Creeping Vine Helm
				{ 2, 21678 }, -- Necklace of Purity
				{ 3, 21671 }, -- Robes of the Battleguard
				{ 4, 21672 }, -- Gloves of Enforcement
				{ 5, 21674 }, -- Gauntlets of Steadfast Determination
				{ 6, 21675 }, -- Thick Qirajihide Belt
				{ 7, 21676 }, -- Leggings of the Festering Swarm
				{ 8, 21668 }, -- Scaled Leggings of Qiraji Fury
				{ 9, 21667 }, -- Legplates of Blazing Light
				{ 10, 21648 }, -- Recomposed Boots
				{ 11, 21670 }, -- Badge of the Swarmguard
				{ 12, 21666 }, -- Sartura's Might
				{ 13, 21673 }, -- Silithid Claw
				{ 16, 21237 }, -- Imperial Qiraji Regalia
				{ 17, 21232 }, -- Imperial Qiraji Armaments
			},
		},
		{
			-- AQ40Fankriss
			name = AL["Fankriss the Unyielding"],
			npcID = 15510,
			Level = 999,
			DisplayIDs = { { 15743 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 21665 }, -- Mantle of Wicked Revenge
				{ 2, 21639 }, -- Pauldrons of the Unrelenting
				{ 3, 21627 }, -- Cloak of Untold Secrets
				{ 4, 21663 }, -- Robes of the Guardian Saint
				{ 5, 21652 }, -- Silithid Carapace Chestguard
				{ 6, 21651 }, -- Scaled Sand Reaver Leggings
				{ 7, 21645 }, -- Hive Tunneler's Boots
				{ 8, 21650 }, -- Ancient Qiraji Ripper
				{ 9, 21635 }, -- Barb of the Sand Reaver
				{ 11, 21664 }, -- Barbed Choker
				{ 12, 21647 }, -- Fetish of the Sand Reaver
				{ 13, 22402 }, -- Libram of Grace
				{ 14, 22396 }, -- Totem of Life
				{ 16, 21237 }, -- Imperial Qiraji Regalia
				{ 17, 21232 }, -- Imperial Qiraji Armaments
			},
		},
		{
			-- AQ40Viscidus
			name = AL["Viscidus"],
			npcID = 15299,
			Level = 999,
			DisplayIDs = { { 15686 } },
			AtlasMapBossID = 5,
			[NORMAL_DIFF] = {
				{ 1, 21624 }, -- Gauntlets of Kalimdor
				{ 2, 21623 }, -- Gauntlets of the Righteous Champion
				{ 3, 21626 }, -- Slime-coated Leggings
				{ 4, 21622 }, -- Sharpened Silithid Femur
				{ 6, 21677 }, -- Ring of the Qiraji Fury
				{ 7, 21625 }, -- Scarab Brooch
				{ 8, 22399 }, -- Idol of Health
				{ 16, 21237 }, -- Imperial Qiraji Regalia
				{ 17, 21232 }, -- Imperial Qiraji Armaments
				{ 19, 20928 }, -- Qiraji Bindings of Command
				{ 20, 20932 }, -- Qiraji Bindings of Dominance
			},
		},
		{
			-- AQ40Huhuran
			name = AL["Princess Huhuran"],
			npcID = 15509,
			Level = 999,
			DisplayIDs = { { 15739 } },
			AtlasMapBossID = 6,
			[NORMAL_DIFF] = {
				{ 1, 21621 }, -- Cloak of the Golden Hive
				{ 2, 21618 }, -- Hive Defiler Wristguards
				{ 3, 21619 }, -- Gloves of the Messiah
				{ 4, 21617 }, -- Wasphide Gauntlets
				{ 5, 21620 }, -- Ring of the Martyr
				{ 6, 21616 }, -- Huhuran's Stinger
				{ 16, 21237 }, -- Imperial Qiraji Regalia
				{ 17, 21232 }, -- Imperial Qiraji Armaments
				{ 19, 20928 }, -- Qiraji Bindings of Command
				{ 20, 20932 }, -- Qiraji Bindings of Dominance
			},
		},
		{
			-- AQ40Emperors
			name = AL["Twin Emperors"],
			npcID = { 15275, 15276 },
			Level = 999,
			DisplayIDs = { { 15761 }, { 15778 } },
			AtlasMapBossID = 7,
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, AL["Emperor Vek'lor"], nil },
				{ 2, 20930 }, -- Vek'lor's Diadem
				{ 3, 21602 }, -- Qiraji Execution Bracers
				{ 4, 21599 }, -- Vek'lor's Gloves of Devastation
				{ 5, 21598 }, -- Royal Qiraji Belt
				{ 6, 21600 }, -- Boots of Epiphany
				{ 7, 21601 }, -- Ring of Emperor Vek'lor
				{ 8, 21597 }, -- Royal Scepter of Vek'lor
				{ 9, 20735 }, -- Formula: Enchant Cloak - Subtlety
				{ 12, 21232 }, -- Imperial Qiraji Armaments
				{ 16, "INV_Box_01", nil, AL["Emperor Vek'nilash"], nil },
				{ 17, 20926 }, -- Vek'nilash's Circlet
				{ 18, 21608 }, -- Amulet of Vek'nilash
				{ 19, 21604 }, -- Bracelets of Royal Redemption
				{ 20, 21605 }, -- Gloves of the Hidden Temple
				{ 21, 21609 }, -- Regenerating Belt of Vek'nilash
				{ 22, 21607 }, -- Grasp of the Fallen Emperor
				{ 23, 21606 }, -- Belt of the Fallen Emperor
				{ 24, 21679 }, -- Kalimdor's Revenge
				{ 25, 20726 }, -- Formula: Enchant Gloves - Threat
				{ 27, 21237 }, -- Imperial Qiraji Regalia
			},
		},
		{
			-- AQ40Ouro
			name = AL["Ouro"],
			npcID = 15517,
			Level = 999,
			DisplayIDs = { { 15509 } },
			AtlasMapBossID = 8,
			[NORMAL_DIFF] = {
				{ 1, 21615 }, -- Don Rigoberto's Lost Hat
				{ 2, 21611 }, -- Burrower Bracers
				{ 3, 23558 }, -- The Burrower's Shell
				{ 4, 23570 }, -- Jom Gabbar
				{ 5, 21610 }, -- Wormscale Blocker
				{ 6, 23557 }, -- Larvae of the Great Worm
				{ 8, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 9, 21614 }, -- Wormhide Protector
				{ 10, 21613 }, -- Wormhide Boots
				{ 11, 21612 }, -- Wormscale Stompers
				{ 16, 21237 }, -- Imperial Qiraji Regalia
				{ 17, 21232 }, -- Imperial Qiraji Armaments
				{ 19, 20927 }, -- Ouro's Intact Hide
				{ 20, 20931 }, -- Skin of the Great Sandworm
			},
		},
		{
			-- AQ40CThun
			name = AL["C'Thun"],
			npcID = 15727,
			Level = 999,
			DisplayIDs = { { 15787 } },
			AtlasMapBossID = 9,
			[NORMAL_DIFF] = {
				{ 1, 22732 }, -- Mark of C'Thun
				{ 2, 21583 }, -- Cloak of Clarity
				{ 3, 22731 }, -- Cloak of the Devoured
				{ 4, 22730 }, -- Eyestalk Waist Cord
				{ 5, 21582 }, -- Grasp of the Old God
				{ 6, 21586 }, -- Belt of Never-ending Agony
				{ 7, 21585 }, -- Dark Storm Gauntlets
				{ 8, 21581 }, -- Gauntlets of Annihilation
				{ 9, 21596 }, -- Ring of the Godslayer
				{ 10, 21579 }, -- Vanquished Tentacle of C'Thun
				{ 11, 21839 }, -- Scepter of the False Prophet
				{ 12, 21126 }, -- Death's Sting
				{ 13, 21134 }, -- Dark Edge of Insanity
				{ 16, 20929 }, -- Carapace of the Old God
				{ 17, 20933 }, -- Husk of the Old God
				{ 19, 21221 }, -- Eye of C'Thun
				{ 21, 22734 }, -- Base of Atiesh
				{ 23, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 24, 41077 }, -- Yshgo'lar, Cowl of Fanatical Devotion
				{ 25, 60003 }, -- Remnants of an Old God
			},
		},
		{
			-- AQ40Trash1
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 21838 }, -- Garb of Royal Ascension
				{ 2, 21888 }, -- Gloves of the Immortal
				{ 3, 21889 }, -- Gloves of the Redeemed Prophecy
				{ 4, 21856 }, -- Neretzek, The Blood Drinker
				{ 5, 21837 }, -- Anubisath Warhammer
				{ 6, 21836 }, -- Ritssyn's Ring of Chaos
				{ 7, 21891 }, -- Shard of the Fallen Star
				{ 16, 21218 }, -- Blue Qiraji Resonating Crystal
				{ 17, 21324 }, -- Yellow Qiraji Resonating Crystal
				{ 18, 21323 }, -- Green Qiraji Resonating Crystal
				{ 19, 21321 }, -- Red Qiraji Resonating Crystal
				{ 20, 21890 }, -- Gloves of the Fallen Prophet
			},
		},
		AQ_SCARABS,
		AQ_ENCHANTS,
		AQ_OPENING,
	},
}

data["Naxxramas"] = {
	MapID = 3456,
	InstanceID = AtlasLoot:GameVersion_LT(AtlasLoot.WRATH_VERSION_NUM, 533, nil),
	AtlasModule = ATLAS_MODULE_NAME,
	AtlasMapID = "Naxxramas",
	AtlasMapFile = "CL_Naxxramas",
	AtlasMapFile_AL = "Naxxramas",
	ContentType = RAID40_CONTENT,
	LoadDifficulty = RAID40_DIFF,
	ContentPhase = 6,
	items = {
		-- The Arachnid Quarter
		{
			-- NAXAnubRekhan
			name = AL["Anub'Rekhan"],
			npcID = 15956,
			Level = 999,
			DisplayIDs = { { 15931 } },
			AtlasMapBossID = "1",
			NameColor = BLUE,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22369 }, -- Desecrated Bindings
				{ 5, 22362 }, -- Desecrated Wristguards
				{ 6, 22355 }, -- Desecrated Bracers
				{ 8, 22935 }, -- Touch of Frost
				{ 9, 22938 }, -- Cryptfiend Silk Cloak
				{ 10, 22936 }, -- Wristguards of Vengeance
				{ 11, 22939 }, -- Band of Unanswered Prayers
				{ 12, 22937 }, -- Gem of Nerubis
			},
		},
		{
			-- NAXGrandWidowFaerlina
			name = AL["Grand Widow Faerlina"],
			npcID = 15953,
			Level = 999,
			DisplayIDs = { { 15940 } },
			AtlasMapBossID = "2",
			NameColor = BLUE,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22369 }, -- Desecrated Bindings
				{ 5, 22362 }, -- Desecrated Wristguards
				{ 6, 22355 }, -- Desecrated Bracers
				{ 8, 22943 }, -- Malice Stone Pendant
				{ 9, 22941 }, -- Polar Shoulder Pads
				{ 10, 22940 }, -- Icebane Pauldrons
				{ 11, 22942 }, -- The Widow's Embrace
				{ 12, 22806 }, -- Widow's Remorse
			},
		},
		{
			-- NAXMaexxna
			name = AL["Maexxna"],
			npcID = 15952,
			Level = 999,
			DisplayIDs = { { 15928 } },
			AtlasMapBossID = "3",
			NameColor = BLUE,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22371 }, -- Desecrated Gloves
				{ 5, 22364 }, -- Desecrated Handguards
				{ 6, 22357 }, -- Desecrated Gauntlets
				{ 8, 22947 }, -- Pendant of Forgotten Names
				{ 9, 23220 }, -- Crystal Webbed Robe
				{ 10, 22954 }, -- Kiss of the Spider
				{ 11, 22807 }, -- Wraith Blade
				{ 12, 22804 }, -- Maexxna's Fang
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 37012 }, -- Maexxna's Hatchling
			},
		},
		-- The Plague Quarter
		{
			-- NAXNoththePlaguebringer
			name = AL["Noth the Plaguebringer"],
			npcID = 15954,
			Level = 999,
			DisplayIDs = { { 16590 } },
			AtlasMapBossID = "1",
			NameColor = PURP,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22370 }, -- Desecrated Belt
				{ 5, 22363 }, -- Desecrated Girdle
				{ 6, 22356 }, -- Desecrated Waistguard
				{ 8, 23030 }, -- Cloak of the Scourge
				{ 9, 23031 }, -- Band of the Inevitable
				{ 10, 23028 }, -- Hailstone Band
				{ 11, 23029 }, -- Noth's Frigid Heart
				{ 12, 23006 }, -- Libram of Light
				{ 13, 23005 }, -- Totem of Flowing Water
				{ 14, 22816 }, -- Hatchet of Sundered Bone
			},
		},
		{
			-- NAXHeigantheUnclean
			name = AL["Heigan the Unclean"],
			npcID = 15936,
			Level = 999,
			DisplayIDs = { { 16309 } },
			AtlasMapBossID = "2",
			NameColor = PURP,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22370 }, -- Desecrated Belt
				{ 5, 22363 }, -- Desecrated Girdle
				{ 6, 22356 }, -- Desecrated Waistguard
				{ 8, 23035 }, -- Preceptor's Hat
				{ 9, 23033 }, -- Icy Scale Coif
				{ 10, 23019 }, -- Icebane Helmet
				{ 11, 23036 }, -- Necklace of Necropsy
				{ 12, 23068 }, -- Legplates of Carnage
			},
		},
		{
			-- NAXLoatheb
			name = AL["Loatheb"],
			npcID = 16011,
			Level = 999,
			DisplayIDs = { { 16110 } },
			AtlasMapBossID = "3",
			NameColor = PURP,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22366 }, -- Desecrated Leggings
				{ 5, 22359 }, -- Desecrated Legguards
				{ 6, 22352 }, -- Desecrated Legplates
				{ 8, 23038 }, -- Band of Unnatural Forces
				{ 9, 23037 }, -- Ring of Spiritual Fervor
				{ 10, 23042 }, -- Loatheb's Reflection
				{ 11, 23039 }, -- The Eye of Nerub
				{ 12, 22800 }, -- Brimstone Staff
			},
		},
		-- The Military Quarter
		{
			-- NAXInstructorRazuvious
			name = AL["Instructor Razuvious"],
			npcID = 16061,
			Level = 999,
			DisplayIDs = { { 16582 } },
			AtlasMapBossID = "1",
			NameColor = _RED,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22372 }, -- Desecrated Sandals
				{ 5, 22365 }, -- Desecrated Boots
				{ 6, 22358 }, -- Desecrated Sabatons
				{ 8, 23017 }, -- Veil of Eclipse
				{ 9, 23219 }, -- Girdle of the Mentor
				{ 10, 23018 }, -- Signet of the Fallen Defender
				{ 11, 23004 }, -- Idol of Longevity
				{ 12, 23009 }, -- Wand of the Whispering Dead
				{ 13, 23014 }, -- Iblis, Blade of the Fallen Seraph
			},
		},
		{
			-- NAXGothiktheHarvester
			name = AL["Gothik the Harvester"],
			npcID = 16060,
			Level = 999,
			DisplayIDs = { { 16279 } },
			AtlasMapBossID = "2",
			NameColor = _RED,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22372 }, -- Desecrated Sandals
				{ 5, 22365 }, -- Desecrated Boots
				{ 6, 22358 }, -- Desecrated Sabatons
				{ 8, 23032 }, -- Glacial Headdress
				{ 9, 23020 }, -- Polar Helmet
				{ 10, 23023 }, -- Sadist's Collar
				{ 11, 23021 }, -- The Soul Harvester's Bindings
				{ 12, 23073 }, -- Boots of Displacement
			},
		},
		{
			-- NAXTheFourHorsemen
			name = AL["The Four Horsemen"],
			npcID = { 16064, 16065, 16062, 16063 },
			Level = 999,
			DisplayIDs = { { 16155 }, { 16153 }, { 16139 }, { 16154 } },
			AtlasMapBossID = "3",
			NameColor = _RED,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22351 }, -- Desecrated Robe
				{ 5, 22350 }, -- Desecrated Tunic
				{ 6, 22349 }, -- Desecrated Breastplate
				{ 8, 23071 }, -- Leggings of Apocalypse
				{ 9, 23025 }, -- Seal of the Damned
				{ 10, 23027 }, -- Warmth of Forgiveness
				{ 11, 22811 }, -- Soulstring
				{ 12, 22809 }, -- Maul of the Redeemed Crusader
				{ 13, 22691 }, -- Corrupted Ashbringer
			},
		},
		-- The Construct Quarter
		{
			-- NAXPatchwerk
			name = AL["Patchwerk"],
			npcID = 16028,
			Level = 999,
			DisplayIDs = { { 16174 } },
			AtlasMapBossID = 1,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22368 }, -- Desecrated Shoulderpads
				{ 5, 22361 }, -- Desecrated Spaulders
				{ 6, 22354 }, -- Desecrated Pauldrons
				{ 8, 22960 }, -- Cloak of Suturing
				{ 9, 22961 }, -- Band of Reanimation
				{ 10, 22820 }, -- Wand of Fates
				{ 11, 22818 }, -- The Plague Bearer
				{ 12, 22815 }, -- Severance
			},
		},
		{
			-- NAXGrobbulus
			name = AL["Grobbulus"],
			npcID = 15931,
			Level = 999,
			DisplayIDs = { { 16035 } },
			AtlasMapBossID = 2,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22368 }, -- Desecrated Shoulderpads
				{ 5, 22361 }, -- Desecrated Spaulders
				{ 6, 22354 }, -- Desecrated Pauldrons
				{ 8, 22968 }, -- Glacial Mantle
				{ 9, 22967 }, -- Icy Scale Spaulders
				{ 10, 22810 }, -- Toxin Injector
				{ 11, 22803 }, -- Midnight Haze
				{ 12, 22988 }, -- The End of Dreams
			},
		},
		{
			-- NAXGluth
			name = AL["Gluth"],
			npcID = 15932,
			Level = 999,
			DisplayIDs = { { 16064 } },
			AtlasMapBossID = 3,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22983 }, -- Rime Covered Mantle
				{ 5, 22981 }, -- Gluth's Missing Collar
				{ 6, 22994 }, -- Digested Hand of Power
				{ 7, 23075 }, -- Death's Bargain
				{ 8, 22813 }, -- Claymore of Unholy Might
				{ 16, 22368 }, -- Desecrated Shoulderpads
				{ 17, 22369 }, -- Desecrated Bindings
				{ 18, 22370 }, -- Desecrated Belt
				{ 19, 22372 }, -- Desecrated Sandals
				{ 20, 22361 }, -- Desecrated Spaulders
				{ 21, 22362 }, -- Desecrated Wristguards
				{ 22, 22363 }, -- Desecrated Girdle
				{ 23, 22365 }, -- Desecrated Boots
				{ 24, 22354 }, -- Desecrated Pauldrons
				{ 25, 22355 }, -- Desecrated Bracers
				{ 26, 22356 }, -- Desecrated Waistguard
				{ 27, 22358 }, -- Desecrated Sabatons
			},
		},
		{
			-- NAXThaddius
			name = AL["Thaddius"],
			npcID = 15928,
			Level = 999,
			DisplayIDs = { { 16137 } },
			AtlasMapBossID = 4,
			[NORMAL_DIFF] = {
				{ 1, 22726 }, -- Splinter of Atiesh
				{ 2, 22727 }, -- Frame of Atiesh
				{ 4, 22367 }, -- Desecrated Circlet
				{ 5, 22360 }, -- Desecrated Headpiece
				{ 6, 22353 }, -- Desecrated Helmet
				{ 8, 23000 }, -- Plated Abomination Ribcage
				{ 9, 23070 }, -- Leggings of Polarity
				{ 10, 23001 }, -- Eye of Diminution
				{ 11, 22808 }, -- The Castigator
				{ 12, 22801 }, -- Spire of Twilight
			},
		},
		-- Frostwyrm Lair
		{
			-- NAXSapphiron
			name = AL["Sapphiron"],
			npcID = 15989,
			Level = 999,
			DisplayIDs = { { 16033 } },
			AtlasMapBossID = "1",
			NameColor = GREEN,
			[NORMAL_DIFF] = {
				{ 1, 23050 }, -- Cloak of the Necropolis
				{ 2, 23045 }, -- Shroud of Dominion
				{ 3, 23040 }, -- Glyph of Deflection
				{ 4, 23047 }, -- Eye of the Dead
				{ 5, 23041 }, -- Slayer's Crest
				{ 6, 23046 }, -- The Restrained Essence of Sapphiron
				{ 7, 23049 }, -- Sapphiron's Left Eye
				{ 8, 23048 }, -- Sapphiron's Right Eye
				{ 9, 23043 }, -- The Face of Death
				{ 10, 23242 }, -- Claw of the Frost Wyrm
				{ 16, 23549 }, -- Fortitude of the Scourge
				{ 17, 23548 }, -- Might of the Scourge
				{ 18, 23545 }, -- Power of the Scourge
				{ 19, 23547 }, -- Resilience of the Scourge
				{ 20, 23072 }, -- Fists of the Unrelenting
			},
		},
		{
			-- NAXKelThuzard
			name = AL["Kel'Thuzad"],
			npcID = 15990,
			Level = 999,
			DisplayIDs = { { 15945 } },
			AtlasMapBossID = "2",
			NameColor = GREEN,
			[NORMAL_DIFF] = {
				{ 1, 23057 }, -- Gem of Trapped Innocents
				{ 2, 23053 }, -- Stormrage's Talisman of Seething
				{ 3, 22812 }, -- Nerubian Slavemaker
				{ 4, 22821 }, -- Doomfinger
				{ 5, 22819 }, -- Shield of Condemnation
				{ 6, 22802 }, -- Kingsfall
				{ 7, 23056 }, -- Hammer of the Twisting Nether
				{ 8, 23054 }, -- Gressil, Dawn of Ruin
				{ 9, 23577 }, -- The Hungering Cold
				{ 10, 22798 }, -- Might of Menethil
				{ 11, 22799 }, -- Soulseeker
				{ 13, 22520 }, -- The Phylactery of Kel'Thuzad
				{ 16, 23061 }, -- Ring of Faith
				{ 17, 23062 }, -- Frostfire Ring
				{ 18, 23063 }, -- Plagueheart Ring
				{ 19, 23060 }, -- Bonescythe Ring
				{ 20, 23064 }, -- Ring of the Dreamwalker
				{ 21, 23067 }, -- Ring of the Cryptstalker
				{ 22, 23065 }, -- Ring of the Earthshatterer
				{ 23, 23066 }, -- Ring of Redemption
				{ 24, 23059 }, -- Ring of the Dreadnaught
				{ 26, 22733 }, -- Staff Head of Atiesh
				{ 28, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 29, 81283 }, -- Mr. Bigglesworth
				{ 30, 36666 }, -- Plagued Riding Spider
			},
		},
		{
			-- NAXTrash
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 23664 }, -- Pauldrons of Elemental Fury
				{ 2, 23667 }, -- Spaulders of the Grand Crusader
				{ 3, 23069 }, -- Necro-Knight's Garb
				{ 4, 23226 }, -- Ghoul Skin Tunic
				{ 5, 23663 }, -- Girdle of Elemental Fury
				{ 6, 23666 }, -- Belt of the Grand Crusader
				{ 7, 23665 }, -- Leggings of Elemental Fury
				{ 8, 23668 }, -- Leggings of the Grand Crusader
				{ 9, 23237 }, -- Ring of the Eternal Flame
				{ 10, 23238 }, -- Stygian Buckler
				{ 11, 23044 }, -- Harbinger of Doom
				{ 12, 23221 }, -- Misplaced Servo Arm
				{ 16, 22376 }, -- Wartorn Cloth Scrap
				{ 17, 22373 }, -- Wartorn Leather Scrap
				{ 18, 22374 }, -- Wartorn Chain Scrap
				{ 19, 22375 }, -- Wartorn Plate Scrap
				{ 21, 23055 }, -- Word of Thawing
				{ 22, 22682 }, -- Frozen Rune
			},
		},
		T3_SET,
	},
}

data["FrostmaneHollow"] = {
	name = AL["Frostmane Hollow"],
	MapID = 5734,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 10, 13, 17 },
	OctoWoW = true,
	items = {
		{
			name = AL["Handler Oboka"],
			npcID = 63132,
			Level = 16,
			DisplayIDs = { { 5625 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33970 }, -- Frostmane's Fury
			},
		},
		{
			name = AL["Tan'sha the Sleek"],
			npcID = 63133,
			Level = 16,
			DisplayIDs = { { 954 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 197 }, -- Vest of the Beastkeeper
				{ 2, 162 }, -- Frigid Cloak
				{ 3, 33970 }, -- Frostmane's Fury
				{ 4, 184 }, -- Oboka's Axe
			},
		},
		{
			name = AL["Kan'za the Seer"],
			npcID = 63129,
			Level = 16,
			DisplayIDs = { { 18795 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 213 }, -- Ice-Stitched Cuffs
				{ 2, 241 }, -- Windcrest Pants
				{ 3, 33972 }, -- Kan'za's Skinner
				{ 4, 205 }, -- Frost Seer Dirk
			},
		},
		{
			name = AL["Battlemaster Ubukaz"],
			npcID = 63131,
			Level = 16,
			DisplayIDs = { { 18796 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 150 }, -- Tribal War Gauntlets
				{ 2, 134 }, -- Frostmane Battle Boots
				{ 3, 157 }, -- Snowchilled Crest
				{ 4, 33971 }, -- Berserker's Tomahawk
			},
		},
		{
			name = AL["Hailar the Frigid"],
			npcID = 63130,
			Level = 16,
			DisplayIDs = { { 18641 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 116 }, -- Belt of Binding
				{ 2, 33973 }, -- Frostbound Breastplate
				{ 3, 126 }, -- Band of Hailar
				{ 4, 33974 }, -- Frost-Tipped Pike
				{ 5, 110 }, -- Rak'uhz the Coldbinder
			},
		},
	},
}

data["WindhornCanyon"] = {
	name = AL["Windhorn Canyon"],
	MapID = 5641,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 20, 24, 30 },
	OctoWoW = true,
	items = {
		{
			name = AL["Ahgk'tos the Pure"],
			npcID = 62778,
			Level = 24,
			DisplayIDs = { { 18386 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33021 }, -- Sacred Windhorn Gloves
				{ 2, 33022 }, -- Windserpent Hauberk
				{ 3, 33023 }, -- Coilscale Ring
				{ 4, 33024 }, -- Tooth of Ahgk'tos
			},
		},
		{
			name = AL["Pathun Duskhide"],
			npcID = 62779,
			Level = 25,
			DisplayIDs = { { 21396 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33026 }, -- Sacred Windhorn Shoulders
				{ 2, 33027 }, -- Huntsman's Halfhorn
				{ 3, 33028 }, -- Hatchet of the Long Hunt
				{ 4, 33025 }, -- Blackwind Striker
				{ 6, 70242, 42205 }, -- Plans: Kodoheart Necklace
			},
		},
		{
			name = AL["Ambassador Vortalus"],
			npcID = 62783,
			Level = 26,
			DisplayIDs = { { 5327 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33029 }, -- Sacred Windhorn Footwraps
				{ 2, 33032 }, -- Galvanized Wrists
				{ 3, 33030 }, -- Knuckles of Vortalus
				{ 4, 33031 }, -- Thunderstrike Pike
			},
		},
		{
			name = AL["Walgan Bloodcaller"],
			npcID = 62784,
			Level = 27,
			DisplayIDs = { { 18938 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33035 }, -- Sacred Windhorn Pants
				{ 2, 42275 }, -- Canyonhide Gloves
				{ 3, 33033 }, -- Footwraps of Perfect Form
				{ 4, 33082 }, -- Bloodcaller's Decapitator
			},
		},
		{
			name = AL["Bonespeaker Narlgom"],
			npcID = 62780,
			Level = 27,
			DisplayIDs = { { 4542 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33037 }, -- Sacred Windhorn Robe
				{ 2, 42276 }, -- Cloudrender Pants
				{ 3, 33040 }, -- Reedwoven Epaulets
				{ 4, 33038 }, -- Bonespeaker Cane
			},
		},
		{
			name = AL["Prophet Stormhoof"],
			npcID = 62781,
			Level = 28,
			DisplayIDs = { { 2082 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 33042 }, -- Sacred Windhorn Headdress
				{ 2, 33043 }, -- Blackwind Facemask
				{ 3, 33044 }, -- Elder Crone's Sigil Ring
				{ 4, 33041 }, -- Deathtotem Relic
				{ 6, 70244, 42203 }, -- Plans: Ceremonial Belt Buckle
			},
		},
		{
			name = AL["Chieftain Shalk Blackwind"],
			npcID = 62782,
			Level = 29,
			DisplayIDs = { { 21389 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 42277 }, -- Hawkfeather Crown
				{ 2, 33048 }, -- Heart of Windhorn
				{ 3, 33046 }, -- Canyon's Barricade
				{ 4, 33047 }, -- Ar'pora, the Chieftain's Judgement
				{ 5, 33045 }, -- The Blackwind Pillar
				{ 7, 70243, 42204 }, -- Pattern: Grimtotem Bracers
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 33179 }, -- Kodo Skull Crown
				{ 2, 33185 }, -- Sash of the Wind Serpents
				{ 3, 33180 }, -- Chains of the Secluded Canyon
				{ 4, 33181 }, -- Ancestral Greaves
				{ 5, 33183 }, -- Horned Trophy Cord
				{ 6, 33182 }, -- Deathtotem’s Mark
				{ 7, 33092 }, -- Totem of the Stonewall
				{ 8, 33039 }, -- Fleshrender
				{ 9, 33184 }, -- Windward Protector
				{ 10, 33034 }, -- Kodospine Crossbow
			},
		},
	},
}

data["DragonmawRetreat"] = {
	name = AL["Dragonmaw Retreat"],
	MapID = 5601,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 20, 26, 33 },
	OctoWoW = true,
	items = {
		{
			name = AL["Gowlfang"],
			npcID = 62057,
			Level = 28,
			DisplayIDs = { { 543 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41575 }, -- Gnoll Hide Cuffs
				{ 2, 41573 }, -- Mosshide Trousers
				{ 3, 41574 }, -- Gnoll Battle Gloves
				{ 4, 41572 }, -- Gowlfang's Collar
				{ 5, 41571 }, -- Snickerclaw
			},
		},
		{
			name = AL["Cavernweb Broodmother"],
			npcID = 62066,
			Level = 27,
			DisplayIDs = { { 959 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58042 }, -- Venomtouched Gloves
				{ 2, 58043 }, -- Cavern Silk Trousers
				{ 3, 58040 }, -- Cavernweb Cuffs
				{ 4, 58041 }, -- Fangmother Essence
				{ 5, 58039 }, -- Fang of the Broodmother
				{ 7, 37009 }, -- Cavernweb Hatchling
			},
		},
		{
			name = AL["Web Master Torkon"],
			npcID = 62067,
			Level = 29,
			DisplayIDs = { { 20743 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41568 }, -- Torkon's Belt
				{ 2, 41567 }, -- Cavernrock Stompers
				{ 3, 41569 }, -- Tattered Orcish Shawl
				{ 4, 41566 }, -- Webmaster's Ring
				{ 5, 41570 }, -- Idol of Nethalakk
				{ 7, 41874 }, -- Fragment of Algoron
			},
		},
		{
			name = AL["Slagfist Destroyer"],
			npcID = 62068,
			Level = 30,
			DisplayIDs = { { 10806 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41719 }, -- Stonelink Leggings
				{ 2, 41560 }, -- Shalestone Amulet
				{ 3, 41559 }, -- Rock Carver
				{ 4, 41558 }, -- The Slagbinder
			},
		},
		{
			name = AL["Halgan Redbrand"],
			npcID = 62069,
			Level = 31,
			DisplayIDs = { { 18949 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58045 }, -- Ancient Legplates
				{ 2, 58046 }, -- Shield of Galoraz
				{ 3, 58044 }, -- Ceremonial Dwarven Staff
				{ 4, 58047 }, -- Grasp of Ancestors
				{ 6, 76, 156 }, -- Plans: Refined Dwarven Necklace
				{ 7, 77, 56112 }, -- Plans: Ancient Dwarven Gemstone
			},
		},
		{
			name = AL["Overlord Blackheart"],
			npcID = 62070,
			Level = 31,
			DisplayIDs = { { 4560 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41724 }, -- Dragonmaw Shoulders
				{ 2, 41727 }, -- Blackheart Armor
				{ 3, 41726 }, -- Slaver's Gauntlets
				{ 4, 41725 }, -- Dragonmaw Battle Bow
				{ 6, 74, 58112 }, -- Pattern: Dragonmaw Gloves
			},
		},
		{
			name = AL["Garlok Flamekeeper"],
			npcID = 62071,
			Level = 31,
			DisplayIDs = { { 20741 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41578 }, -- Flamekeeper's Robe
				{ 2, 41579 }, -- Sash of Flamebinding
				{ 3, 41580 }, -- Udor's Pendant
				{ 4, 41581 }, -- The Bane of Althazz
			},
		},
		{
			name = AL["Elder Hollowblood"],
			npcID = 62038,
			Level = 32,
			DisplayIDs = { { 20666 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41722 }, -- Rockspeaker Bracers
				{ 2, 41720 }, -- Earthweaver Kilt
				{ 3, 41721 }, -- Bulwark of the Old Horde
				{ 4, 41723 }, -- Cudgel of Binding
				{ 6, 31 }, -- Formula: Enchant Boots - Lesser Intellect
			},
		},
		{
			name = AL["Searistrasz"],
			npcID = 62072,
			Level = 32,
			DisplayIDs = { { 6371 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41563 }, -- Flamelash Boots
				{ 2, 41565 }, -- Cloak of Draconic Madness
				{ 3, 41561 }, -- Flame of Eternal Searing
				{ 4, 41562 }, -- Flamescale Pike
				{ 5, 41564 }, -- Emberclaw
			},
		},
		{
			name = AL["Zuluhed the Whacked"],
			npcID = 62037,
			Level = 32,
			DisplayIDs = { { 20665 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58099 }, -- Dragonmaw Helmet
				{ 2, 41846 }, -- Cindermaw Leggings
				{ 3, 41848 }, -- Dragontrance Ring
				{ 4, 41847 }, -- Chieftain's Baton
				{ 5, 41845 }, -- Algo'rath the Unbinder
				{ 16, 69, 65 }, -- Pattern: Dragonmaw Armor Kit
				{ 17, 71, 66 }, -- Plans: Gold Belt Buckle
				{ 18, 41895 }, -- Shard of the Demon Soul
				{ 19, 41711 }, -- Letter from Korlag Doomsong
				{ 20, 41981 }, -- Letter from Korlag Doomsong
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 58107 }, -- Ancestor's Wisdom
				{ 2, 58110 }, -- Lantern-Helm of the Deep
				{ 3, 58111 }, -- Dragonmaw Hauberk
				{ 4, 58105 }, -- Bindings of the Forebearer
				{ 5, 58113 }, -- Dragonmaw Bracers
				{ 6, 58108 }, -- Drakeskin Gloves
				{ 7, 58114 }, -- Dragonmaw Leggings
				{ 8, 58115 }, -- Dragonmaw Greaves
				{ 9, 58103 }, -- Drakeflame Girdle
				{ 10, 58104 }, -- Magmascarred Cloak
				{ 11, 58109 }, -- Kindling Signet
				{ 12, 58102 }, -- Dragonmaw Bulwark
			},
		},
	},
}

data["CrescentGrove"] = {
	name = AL["Crescent Grove"],
	MapID = 5077,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 26, 32, 38 },
	OctoWoW = true,
	items = {
		{
			name = AL["Grovetender Engryss"],
			npcID = 92107,
			Level = 34,
			DisplayIDs = { { 21535 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83222 }, -- Groveweald Elder Cuffs
				{ 2, 83223 }, -- Furbolg Battle Grips
				{ 3, 83220 }, -- Groveweald Tribal Necklace
				{ 4, 83224 }, -- Horn of Engryss
				{ 5, 83221 }, -- Thornroot Maul
			},
		},
		{
			name = AL["Keeper Ranathos"],
			npcID = 92109,
			Level = 35,
			DisplayIDs = { { 12350 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83227 }, -- Glademender's Robes
				{ 2, 83226 }, -- Bands of Ranathos
				{ 3, 83228 }, -- Treads of the Keeper
				{ 4, 83229 }, -- Circlet of Cenarius
				{ 5, 83225 }, -- Bow of the Grove
			},
		},
		{
			name = AL["High Priestess A'lathea"],
			npcID = 92108,
			Level = 36,
			DisplayIDs = { { 15585 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83208 }, -- Circlet of the Crescent Moon
				{ 2, 83211 }, -- Moontouched Shoulders
				{ 3, 83210 }, -- Crescent Sigil
				{ 4, 83209 }, -- Sentinel's Moonslicer
			},
		},
		{
			name = AL["Fenektis the Deceiver"],
			npcID = 92111,
			Level = 37,
			DisplayIDs = { { 2010 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83213 }, -- Trickster's Wraps
				{ 2, 83212 }, -- Felflame Shard
				{ 3, 83214 }, -- Betrayer
				{ 4, 83215 }, -- Blackflame Wand
			},
		},
		{
			name = AL["Master Raxxieth"],
			npcID = 92110,
			Level = 38,
			DisplayIDs = { { 4426 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60258 }, -- Crown of Corruption
				{ 2, 83216 }, -- Blood-Spattered Helm
				{ 3, 83218 }, -- Shadowthread Cloak
				{ 4, 83217 }, -- Ring of Demonic Fury
				{ 5, 83219 }, -- Slayer's Edge
			},
		},
		{
			name = AL["Warden Liferoot & Warden Treeshade"],
			npcID = { 92128, 92129 },
			Level = 35,
			DisplayIDs = { { 4408 }, { 4485 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83230 }, -- Warden's Vest
				{ 2, 83232 }, -- Thornstrand Sash
				{ 3, 83231 }, -- Crescent Grove Staff
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 83207 }, -- Feymist Robe
				{ 2, 61553 }, -- Satyrkin Leggings
				{ 3, 83206 }, -- Living Moss Gauntlets
				{ 4, 83203 }, -- Lifeflow Necklace
				{ 5, 61554 }, -- Crescent Band
				{ 6, 61555 }, -- Ancient Grove Reed
				{ 7, 61552 }, -- Corrupted Sword
				{ 8, 83200 }, -- Verdant Cane
			},
		},
	},
}

data["StormwroughtRuins"] = {
	name = AL["Stormwrought Ruins"],
	MapID = 5628,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 27, 32, 39 },
	OctoWoW = true,
	items = {
		{
			name = AL["Oronok Torn-Heart"],
			npcID = 62548,
			Level = 34,
			DisplayIDs = { { 21072 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58177 }, -- Stormreaver Robe
				{ 2, 58136 }, -- Shadeweave Drape
				{ 3, 58135 }, -- Dagger of Whispered Madness
				{ 4, 58137 }, -- Netherbranch
			},
		},
		{
			name = AL["Dagar the Glutton"],
			npcID = 62547,
			Level = 34,
			DisplayIDs = { { 21067 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58176 }, -- Stormreaver Hood
				{ 2, 58133 }, -- Handmaiden's Bracelet
				{ 3, 58132 }, -- Gluttonous Buckle
				{ 4, 58130 }, -- Maneater Cleaver
			},
		},
		{
			name = AL["Librarian Theodorus"],
			npcID = 62552,
			Level = 35,
			DisplayIDs = { { 5553 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58140 }, -- Broken Goldrimmed Monocle
				{ 2, 58141 }, -- Boots of Silence
				{ 3, 58138 }, -- Librarian's Encyclopedia
				{ 4, 58139 }, -- Libram of Virtue
			},
		},
		{
			name = AL["Duke Balor the IV"],
			npcID = 62549,
			Level = 36,
			DisplayIDs = { { 21032 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58142 }, -- Robes of the Dukedom
				{ 2, 58144 }, -- Vander Legguards
				{ 3, 58143 }, -- Kelpie's Legacy
				{ 4, 58145 }, -- Light's Sermon
			},
		},
		{
			name = AL["Chieftain Stormsong"],
			npcID = 62551,
			Level = 36,
			DisplayIDs = { { 20674 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58147 }, -- Stormreaver Mantle
				{ 2, 58148 }, -- Treads of the Unknown
				{ 3, 58149 }, -- Band of Subservience
				{ 4, 58146 }, -- Totem of Tides
				{ 6, 75, 58134 }, -- Pattern: Stormreaver Gloves
			},
		},
		{
			name = AL["Deathlord Tidebane"],
			npcID = 62550,
			Level = 38,
			DisplayIDs = { { 21151 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58152 }, -- Cloak of Black Fortitude
				{ 2, 58153 }, -- Shattered Soul Ring
				{ 3, 58151 }, -- Salt-encrusted Compass
				{ 4, 58276 }, -- Hull of Forlorn Souls
				{ 5, 58150 }, -- Deathedge Sabre
				{ 7, 70, 131 }, -- Plans: Steel Belt Buckle
				{ 8, 24 }, -- Formula: Enchant Bracer - Agility
				{ 9, 950 }, -- Stormwrought Deathsteed
			},
		},
		{
			name = AL["Subjugator Halthas Shadecrest"],
			npcID = 62652,
			Level = 37,
			DisplayIDs = { { 4413 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58186 }, -- Crown of Oppression
				{ 2, 58184 }, -- Obedient Shackles
				{ 3, 58185 }, -- Leechmist Vine
				{ 4, 58183 }, -- Rod of Subjugation
				{ 6, 83, 56113 }, -- Recipe: Elixir of Rapid Growth
			},
		},
		{
			name = AL["Mycellakos"],
			npcID = 62664,
			Level = 36,
			DisplayIDs = { { 2024 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58181 }, -- Fungal Threads
				{ 2, 58180 }, -- Core of Mycellakos
				{ 3, 58179 }, -- Idol of Propagation
				{ 4, 58182 }, -- Rusted Anchor
			},
		},
		{
			name = AL["Eldermaw the Primordial"],
			npcID = 62661,
			Level = 37,
			DisplayIDs = { { 2996 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58187 }, -- Primordial Pauldrons
				{ 2, 58189 }, -- Pants of Forgotten Ages
				{ 3, 58190 }, -- Razorskin Cape
				{ 4, 58188 }, -- Jaw of the Ancient
			},
		},
		{
			name = AL["Lady Drazare"],
			npcID = 62665,
			Level = 38,
			DisplayIDs = { { 10927 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58192 }, -- Vest of Dark Desires
				{ 2, 58191 }, -- Whip of Shared Secrets
				{ 3, 58194 }, -- Nethershard Sickle
				{ 4, 58193 }, -- Demon Hair Bow
			},
		},
		{
			name = AL["Remains of the Innocent"],
			npcID = 62670,
			Level = 38,
			DisplayIDs = { { 21160 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 58197 }, -- Northwind Guard Breeches
				{ 2, 58195 }, -- Tiny Bracelet
				{ 3, 58196 }, -- Bloodied Almanac
				{ 4, 58198 }, -- Dissolved Hookblade
				{ 6, 41938 }, -- Etched Toy Sword
			},
		},
		{
			name = AL["Ighal'for"],
			npcID = 62671,
			Level = 38,
			DisplayIDs = { { 21152 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 41939 }, -- Broken Bloodstone Pendant
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 58299 }, -- Invoker's Hollow Mantle
				{ 2, 58297 }, -- Mindburrow Girdle
				{ 3, 58131 }, -- Stormreaver Belt
				{ 4, 58178 }, -- Stormreaver Boots
				{ 5, 58288 }, -- Stormshade Spaulders
				{ 6, 58294 }, -- Sporeblight Talons
				{ 7, 58295 }, -- Fel-Touched Crown
				{ 8, 58287 }, -- Bracers of the Binding Rune
				{ 9, 58293 }, -- Wardwalker's Treads
				{ 10, 58296 }, -- Boots of the Slime Path
				{ 16, 58289 }, -- Thunder-Bound Signet
				{ 17, 58290 }, -- Watchtower Signet
				{ 18, 58291 }, -- Orcbone Loop
				{ 19, 58300 }, -- Whispershard Ring
				{ 20, 58298 }, -- Eye of the Forgotten Depths
				{ 21, 58301 }, -- Shadowbind Sigil
				{ 22, 58292 }, -- Stormreaver Warhatchet
			},
		},
	},
}

data["GilneasCity"] = {
	name = AL["Gilneas City"],
	MapID = 5208,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 35, 42, 49 },
	OctoWoW = true,
	items = {
		{
			name = AL["Matthias Holtz"],
			npcID = 61419,
			Level = 44,
			DisplayIDs = { { 20320 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61305 }, -- Darkwatch Pants
				{ 2, 61304 }, -- Gilneas Shackles
				{ 3, 61306 }, -- Worgen Hunter Grips
				{ 4, 61307 }, -- Worgen Hunter Musket
			},
		},
		{
			name = AL["Packmaster Ragetooth"],
			npcID = 61420,
			Level = 44,
			DisplayIDs = { { 736 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61301 }, -- Shaderun Boots
				{ 2, 61300 }, -- Packmaster Gloves
				{ 3, 61302 }, -- Wolfheart Necklace
				{ 4, 61303 }, -- Orb of Aka'thar
			},
		},
		{
			name = AL["Judge Sutherland"],
			npcID = 61421,
			Level = 46,
			DisplayIDs = { { 20334 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61309 }, -- Mantle of Law
				{ 2, 61311 }, -- Sutherland's Cuffs
				{ 3, 61310 }, -- Sash of Conviction
				{ 4, 61312 }, -- The Black Pendant
				{ 5, 61308 }, -- Gavel of Gilnean Justice
			},
		},
		{
			name = AL["Dustivan Blackcowl"],
			npcID = 61422,
			Level = 46,
			DisplayIDs = { { 20309 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61331 }, -- Blackcowl Sash
				{ 2, 61334 }, -- Cloak of the Dark Veil
				{ 3, 61332 }, -- Ring of Electrical Binding
				{ 4, 61333 }, -- Hookblade Cleaver
				{ 5, 61330 }, -- Dagger of Sinister Secrets
			},
		},
		{
			name = AL["Horsemaster Levvin"],
			npcID = 61605,
			Level = 47,
			DisplayIDs = { { 3698 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61734 }, -- Horsemaster Belt
				{ 2, 61736 }, -- Horse Rustler Drape
				{ 3, 61737 }, -- Stablemaster's Nightlight
				{ 4, 61735 }, -- Stablehand Broom
				{ 6, 83157 }, -- Greymane Charger
			},
		},
		{
			name = AL["Marshal Magnus Greystone"],
			npcID = 61423,
			Level = 47,
			DisplayIDs = { { 20319 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61313 }, -- Greymane Helmet
				{ 2, 61316 }, -- Chainlinked Cloak
				{ 3, 61315 }, -- Band of Piercing Shadows
				{ 4, 61317 }, -- Scriptures of Blood
				{ 5, 61314 }, -- Marshal's Blocker
				{ 7, 113, 151 }, -- Plans: Truesilver Belt Buckle
				{ 8, 61368 }, -- Greymane Tabard
			},
		},
		{
			name = AL["Regent-Lady Celia Harlow & Regent-Lord Mortimer Harlow"],
			npcID = { 61263, 61264 },
			Level = 47,
			DisplayIDs = { { 19140 }, { 19160 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61319 }, -- Regal Robes of the Regent
				{ 2, 61321 }, -- Wildfeather Bracers
				{ 3, 61320 }, -- Ashen Leggings
				{ 4, 61322 }, -- Resurging Necklace
				{ 5, 61318 }, -- Fleshslasher
			},
		},
		{
			name = AL["Genn Greymane"],
			npcID = 61418,
			Level = 49,
			DisplayIDs = { { 20311 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61323 }, -- Swiftcaster's Chapeau
				{ 2, 61326 }, -- Robe of Light's Ambassador
				{ 3, 61327 }, -- Boots of Espionage
				{ 4, 61325 }, -- Regal Goldforged Breastplate
				{ 5, 61324 }, -- Greymane Shoulders
				{ 6, 61406 }, -- Mark of the Worgen
				{ 7, 61329 }, -- Sack of Gruesome Eminence
				{ 8, 61328 }, -- Wolfblood
				{ 16, 61738 }, -- Formula: Enchant Bracer - Vampirism
				{ 17, 69000 }, -- Gilnean Raven
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 61598 }, -- Wraps of the Pauper
				{ 2, 61336 }, -- Knife Juggler Gloves
				{ 3, 61597 }, -- Conspirator's Trickpockets
				{ 4, 61335 }, -- Dragonbane Pauldrons
				{ 5, 61339 }, -- Pauldrons of the Justicar
				{ 6, 61337 }, -- Libram of the Justicar
				{ 7, 61596 }, -- Defender's Glaive
				{ 8, 61338 }, -- Staff of Ushered Ruination
			},
		},
	},
}

data["HateforgeQuarry"] = {
	name = AL["Hateforge Quarry"],
	MapID = 5103,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 45, 51, 58 },
	OctoWoW = true,
	items = {
		{
			name = AL["High Foreman Bargul Blackhammer"],
			npcID = 60735,
			Level = 54,
			DisplayIDs = { { 18850 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60568 }, -- Incendosaur Skin Boots
				{ 2, 60566 }, -- Visor of Command
				{ 3, 60567 }, -- Blackhammer Pauldrons
				{ 4, 60569 }, -- Taskmaster's Tag
				{ 5, 60570 }, -- Dark Iron Hooked Net
				{ 6, 60565 }, -- Hateforged Cleaver
			},
		},
		{
			name = AL["Engineer Figgles"],
			npcID = 60736,
			Level = 54,
			DisplayIDs = { { 18832 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60540 }, -- The Creator's Goggles
				{ 2, 60542 }, -- Figgle's Coveralls
				{ 3, 60541 }, -- Electroconductive Mitts
				{ 4, 60539 }, -- Decoy Dragonling Remote
				{ 5, 60545 }, -- Techrifle X-TREME 5200
				{ 6, 60543 }, -- Wrench of Creation
			},
		},
		{
			name = AL["Corrosis"],
			npcID = 60829,
			Level = 52,
			DisplayIDs = { { 5497 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 80672 }, -- Venomsight Mask
				{ 2, 80673 }, -- Murkwater Leggings
				{ 3, 80670 }, -- Sludge-drenched Sabatons
				{ 4, 80674 }, -- Corrosive Core
				{ 5, 80671 }, -- Toxic Ripper
			},
		},
		{
			name = AL["Hatereaver Annihilator"],
			npcID = 60734,
			Level = 55,
			DisplayIDs = { { 8049 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60563 }, -- Blackstone Stompers
				{ 2, 60562 }, -- Ragereaver's Helm
				{ 3, 60564 }, -- Empowered Power Core
				{ 4, 60561 }, -- Flameforged Lugnut
				{ 5, 60559 }, -- Hatereaver Cog
				{ 6, 60560 }, -- Steamrigged Servohammer
			},
		},
		{
			name = AL["Har'gesh Doomcaller"],
			npcID = 60737,
			Level = 57,
			DisplayIDs = { { 18833 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 51047 }, -- Sacrosanct Epaulets
				{ 2, 60548 }, -- Cuffs of Dawnfall
				{ 3, 60550 }, -- Shadowruned Girdle
				{ 4, 51048 }, -- The Veil of Hatred
				{ 5, 60549 }, -- Shawl of End Times
				{ 6, 51045 }, -- Toxic Talisman
				{ 7, 60547 }, -- Band of Calamity
				{ 8, 60551 }, -- Pendant of the Faceless
				{ 9, 51046 }, -- Call of Shadow
				{ 10, 60546 }, -- Doomcaller Staff
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 84012, 60577 }, -- Plans: Hateforge Grips
				{ 2, 84010, 60576 }, -- Plans: Hateforge Belt
				{ 3, 84011, 60578 }, -- Plans: Hateforge Boots
				{ 4, 84013, 60574 }, -- Plans: Hateforge Cuirass
				{ 5, 84014, 60573 }, -- Plans: Hateforge Helmet
				{ 6, 84015, 60575 }, -- Plans: Hateforge Leggings
			},
		},
	},
}

data["KarazhanCrypt"] = {
	name = AL["Karazhan Crypt"],
	MapID = 5086,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 55, 58, 60 },
	OctoWoW = true,
	items = {
		{
			name = AL["Marrowspike"],
			npcID = 91920,
			Level = 999,
			DisplayIDs = { { 12074 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83442 }, -- Miasma Walkers
				{ 2, 83443 }, -- The Crown of Shattering
				{ 3, 83441 }, -- Splintercage Breastplate
				{ 4, 83444 }, -- Bonewall
				{ 5, 83440 }, -- Boneshatter Maul
				{ 6, 83445 }, -- Marrowclaw Knuckles
			},
		},
		{
			name = AL["Hivaxxis"],
			npcID = 91929,
			Level = 999,
			DisplayIDs = { { 18247 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83451 }, -- Cowl of Mivax
				{ 2, 83448 }, -- Amice of the Webweaver
				{ 3, 83447 }, -- Clutch of Hivaxxis
				{ 4, 83449 }, -- Darksoul Band
				{ 5, 83450 }, -- Soul of the Spider
				{ 6, 83446 }, -- Venom's Touch
			},
		},
		{
			name = AL["Corpsemuncher"],
			npcID = 91917,
			Level = 999,
			DisplayIDs = { { 15509 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83463 }, -- Rotworm Grips
				{ 2, 83462 }, -- Cadaverlink Vest
				{ 3, 70057 }, -- Crown of Eternal Sacrifice
				{ 4, 83459 }, -- Consumer Shackles
				{ 5, 83458 }, -- Wormheart
				{ 6, 83460 }, -- Deepearth Signet
				{ 7, 83461 }, -- Cryptkeeper's Pike
			},
		},
		{
			name = AL["Guard Captain Gort"],
			npcID = 92935,
			Level = 62,
			DisplayIDs = { { 18001 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60794 }, -- Battle Bishop's Robe
				{ 2, 60795 }, -- Naturalist Wristbands
				{ 3, 60792 }, -- Pauldrons of Elusiveness
				{ 4, 60791 }, -- Skullcrushing Gauntlets
				{ 5, 60790 }, -- Memento of the Lost
				{ 6, 60793 }, -- Signet of Expertise
			},
		},
		{
			name = AL["Archlich Enkhraz"],
			npcID = 91916,
			Level = 999,
			DisplayIDs = { { 7919 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83454 }, -- Deathrune Leggings
				{ 2, 83455 }, -- Frostchain Greaves
				{ 3, 83456 }, -- Shroud of the Archlich
				{ 4, 83457 }, -- Glacier Pendant
				{ 5, 83453 }, -- Tome of Shivering Secrets
				{ 6, 83452 }, -- Windbreaker
				{ 8, 80010 }, -- Midnight
			},
		},
		{
			name = AL["Commander Andreon"],
			npcID = 91919,
			Level = 61,
			DisplayIDs = { { 17144 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 50190 }, -- Boots of the Holy Mentor
				{ 2, 50193 }, -- Gravewalker Pauldrons
				{ 3, 50191 }, -- Frostchain Gauntlets
				{ 4, 50188 }, -- Deathforge Belt
				{ 5, 50189 }, -- Ring of Authority
				{ 6, 50192 }, -- Band of Arcane Dampening
			},
		},
		{
			name = AL["Alarus"],
			npcID = 91928,
			Level = 999,
			DisplayIDs = { { 18135 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 83469 }, -- Cryptstone Circlet
				{ 2, 83472 }, -- Cover of the Necromancer
				{ 3, 83464 }, -- Mantle of Twisted Damnation
				{ 4, 83470 }, -- Wraithscale Leggings
				{ 5, 83466 }, -- Baneforged Leggings
				{ 6, 83465 }, -- Shroud of Haunted Torment
				{ 7, 83468 }, -- Corpsekeeper's Charge
				{ 8, 83471 }, -- Staff of Alarus
				{ 9, 83467 }, -- Cryptwatcher's Call
				{ 16, 83571 }, -- Codex: Shadow Mend
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 60807 }, -- Grave Robber's Treads
				{ 2, 60804 }, -- Shade of Reminisce
				{ 3, 60809 }, -- Remains of the Lost
				{ 4, 60803 }, -- Claw of Darkness
				{ 5, 60808 }, -- Bone Fracture
				{ 6, 60806 }, -- Coldheart Icicle
				{ 7, 60805 }, -- Clutch of the Damned
			},
		},
	},
}

data["TheBlackMorass"] = {
	name = AL["The Black Morass"],
	MapID = 2366,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 55, 60, 60 },
	OctoWoW = true,
	items = {
		{
			name = AL["Chronar"],
			npcID = 65113,
			Level = 62,
			DisplayIDs = { { 18116 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61048 }, -- Girdle of Distant Stars
				{ 2, 61047 }, -- Monolith Headguard
				{ 3, 61036 }, -- Boots of the Riftwalker
				{ 4, 61018 }, -- Cloak of Elemental Warding
				{ 5, 61016 }, -- Time-Lost Claymore
				{ 6, 61019 }, -- Wand of the Eclipse
			},
		},
		{
			name = AL["Epidamu"],
			npcID = 61575,
			Level = 62,
			DisplayIDs = { { 18043 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 50431 }, -- Extremely Well Crafted Cuffs
				{ 2, 61056 }, -- Arcanoweave Boots
				{ 3, 61045 }, -- Nexus Shoulderpads
				{ 4, 61041 }, -- Imbued Planar Belt
				{ 5, 61032 }, -- Band of Infinite Possibilities
				{ 6, 61700 }, -- Fabric of Time
				{ 7, 61055 }, -- Tome of Riftmancy
				{ 8, 61698 }, -- Totem of the Calming River
			},
		},
		{
			name = AL["Drifting Avatar of Sand"],
			npcID = 61316,
			Level = 62,
			DisplayIDs = { { 5327 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61033 }, -- Nightwind Leggings
				{ 2, 61057 }, -- Arcanic Gloves
				{ 3, 61024 }, -- Greaves of the Elusive
				{ 4, 61038 }, -- Pauldrons of the Timeless
				{ 5, 61015 }, -- Hollowbone Choker
				{ 6, 61044 }, -- Gavel of the Northwind
				{ 7, 61042 }, -- Stormfist
				{ 8, 61020 }, -- Lodestone
			},
		},
		{
			name = AL["Time-Lord Epochronos"],
			npcID = 65116,
			Level = 62,
			DisplayIDs = { { 18044 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61021 }, -- Shadowshifter Armguards
				{ 2, 61017 }, -- Shoulderguards of the Defiler
				{ 3, 61054 }, -- Azurite Legguards
				{ 4, 50428 }, -- Ancient Clutch
				{ 5, 61058 }, -- Leggings of the Nullifier
				{ 6, 50430 }, -- Magic-infused Cloak
				{ 7, 61028 }, -- Bulwark of the Crimson Guard
				{ 8, 61049 }, -- Chronobreaker
				{ 9, 61022 }, -- Dagger of the Currents
			},
		},
		{
			name = AL["Mossheart"],
			npcID = 65124,
			Level = 62,
			DisplayIDs = { { 9012 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61061 }, -- Regenerating Robe
				{ 2, 61060 }, -- Thornweave Mask
				{ 3, 61050 }, -- Gauntlets of the Bogbeast
				{ 4, 61062 }, -- Corroded Plate Belt
				{ 5, 61051 }, -- Blackthorn Band
				{ 6, 61059 }, -- Mossheart's Heart
			},
		},
		{
			name = AL["Rotmaw"],
			npcID = 65122,
			Level = 62,
			DisplayIDs = { { 2996 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61701 }, -- Wraps of the Transmogrified
				{ 2, 61023 }, -- Breastplate of the Wild Hunt
				{ 3, 61029 }, -- Crocolisk Tooth Necklace
				{ 4, 61034 }, -- Band of the Marsh Bog
				{ 5, 61025 }, -- Pyreflame Lantern
				{ 6, 61699 }, -- Idol of Savagery
				{ 7, 61030 }, -- The Murkfisher
				{ 8, 61063 }, -- Rotmaw's Tooth
			},
		},
		{
			name = AL["Antnormi"],
			npcID = 65125,
			Level = 999,
			DisplayIDs = { { 18045 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61027 }, -- Epaulets of the Forgotten Past
				{ 2, 61040 }, -- Gloves of the Unknown
				{ 3, 50427 }, -- Time-blackened Chestpiece
				{ 4, 61053 }, -- Timeloop Headguard
				{ 5, 61037 }, -- Breastplate of the Lost Champion
				{ 6, 61014 }, -- Temporal Anomaly
				{ 7, 61043 }, -- Eye of the Abyss
				{ 8, 61046 }, -- Shadowreaper
				{ 9, 50429 }, -- Spear of the Endless Hunt
				{ 10, 61031 }, -- Riftweaver
				{ 16, 47413, 47412 }, -- Recipe: Concoction of the Arcane Giant
				{ 17, 47415, 47414 }, -- Recipe: Concoction of the Dreamwater
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 61568 }, -- Overcharged Belt
				{ 2, 61565 }, -- Crochide Wrists
				{ 3, 61570 }, -- Old Champion's Helmet
				{ 4, 61564 }, -- Chromie's Broken Pocket Watch
				{ 5, 61569 }, -- Time Frozen Bow
				{ 6, 61567 }, -- Timewarper's Staff
				{ 7, 61566 }, -- Windchanneler
				{ 8, 61571 }, -- Leeching Fang
				{ 16, 50203 }, -- Corrupted Sand
				{ 17, 54003 }, -- Infinite Frog
			},
		},
	},
}

data["StormwindVault"] = {
	name = AL["Stormwind Vault"],
	MapID = 5087,
	ContentType = OCTO_DUNGEON_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 55, 60, 60 },
	OctoWoW = true,
	items = {
		{
			name = AL["Aszosh Grimflame"],
			npcID = 80853,
			Level = 62,
			DisplayIDs = { { 11070 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60419 }, -- Necrolyte's Visage
				{ 2, 60425 }, -- Shadowguard Robe
				{ 3, 60504 }, -- Dreadskin Gloves
				{ 4, 60434 }, -- Greaves of the Elite Guard
				{ 5, 60431 }, -- Almanac of Savagery
				{ 6, 60418 }, -- Sealbreaker Staff
			},
		},
		{
			name = AL["Tham'Grarr"],
			npcID = 80852,
			Level = 62,
			DisplayIDs = { { 18184 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60424 }, -- Grellskin Gloves
				{ 2, 60502 }, -- Unstable Belt
				{ 3, 60435 }, -- Sabatons of the Elite Guard
				{ 4, 60415 }, -- Ring of Twin Regeneration
				{ 5, 60417 }, -- Skull of Tham
				{ 6, 60416 }, -- Skull of Grarr
			},
		},
		{
			name = AL["Black Bride"],
			npcID = 80850,
			Level = 62,
			DisplayIDs = { { 10698 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60408 }, -- Crown of Lost Memories
				{ 2, 60411 }, -- Boots of Crying Rivers
				{ 3, 60436 }, -- Sightless Leather Hood
				{ 4, 60409 }, -- Banshee's Veil
				{ 5, 60410 }, -- Willbreaker
			},
		},
		{
			name = AL["Damian"],
			npcID = 80854,
			Level = 62,
			DisplayIDs = { { 4867 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60421 }, -- Damien's Sorrow
				{ 2, 60423 }, -- Bracers of Lost Souls
				{ 3, 60433 }, -- Pauldrons of the Elite Guard
				{ 4, 60500 }, -- Cloak of Atonement
				{ 5, 60422 }, -- The Ripper
				{ 6, 60427 }, -- Skullrattler
			},
		},
		{
			name = AL["Volkan Cruelblade"],
			npcID = 80851,
			Level = 62,
			DisplayIDs = { { 18470 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60414 }, -- Blademaster's Blindfold
				{ 2, 60503 }, -- Leggings of Alacrity
				{ 3, 60432 }, -- Gauntlets of the Elite Guard
				{ 4, 60412 }, -- Blackteeth Necklace
				{ 5, 60413 }, -- The Cruel Blade
			},
		},
		{
			name = AL["Arc'tiras"],
			npcID = 93107,
			Level = 62,
			DisplayIDs = { { 18504 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 60430 }, -- Runewarder's Boots
				{ 2, 60426 }, -- Guard-Captain's Chestplate
				{ 3, 60429 }, -- Arcanite Shackles
				{ 4, 60420 }, -- Amulet of Warding
				{ 5, 60505 }, -- Ring of the Elder Warden
				{ 6, 60501 }, -- Whip of Encouragement
				{ 7, 40003 }, -- Vault's Defender
				{ 8, 60506 }, -- Vigilance
				{ 16, 83570 }, -- Technique: Die by the Sword
				{ 17, 51217 }, -- Fashion Coin
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 61592 }, -- Arcanic Bracers
				{ 2, 61590 }, -- Helmet of the Elite Guard
				{ 3, 61591 }, -- Leggings of the Elite Guard
				{ 4, 61593 }, -- Shadow Silk Cloak
				{ 5, 61563 }, -- Grimoire of Grells
				{ 6, 61595 }, -- Sharpened Iron Bar
				{ 7, 61594 }, -- Magus Blade
			},
		},
	},
}

data["LowerKarazhanHalls"] = {
	name = AL["Lower Karazhan Halls"],
	MapID = 5723,
	ContentType = OCTO_RAID_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 58, 60, 60 },
	OctoWoW = true,
	items = {
		{
			name = AL["Master Blacksmith Rolfen"],
			npcID = 61319,
			Level = 62,
			DisplayIDs = { { 2048 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61805, 60010 }, -- Plans: Towerforge Demolisher
				{ 2, 61806, 60009 }, -- Plans: Towerforge Pauldrons
				{ 3, 61807, 60008 }, -- Plans: Towerforge Breastplate
				{ 4, 61808, 60007 }, -- Plans: Towerforge Crown
			},
		},
		{
			name = AL["Brood Queen Araxxna"],
			npcID = 61221,
			Level = 999,
			DisplayIDs = { { 15937 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61269 }, -- Clutchweave Robe
				{ 2, 61245 }, -- Bracers of Brambled Vines
				{ 3, 61283 }, -- Darkgrasp Gloves
				{ 4, 61297 }, -- Marshtreader Slippers
				{ 5, 61260 }, -- Flamescorched Hood
				{ 6, 61272 }, -- Deepstone Boots
				{ 7, 61244 }, -- Leggings of Shrouding Winds
				{ 8, 61270 }, -- Pendant of Shadra's Chosen
				{ 9, 61243 }, -- Vial of Potent Venoms
				{ 10, 61816 }, -- Araxxna's Husk
				{ 11, 61268 }, -- Sigil of the Brood
				{ 12, 61278 }, -- Vampiric Kris
				{ 16, 58275 }, -- Handbook of Noxious Assault IV
				{ 17, 61192, 61188 }, -- Pattern: Inscribed Runic Bracers
				{ 18, 61190, 61186 }, -- Pattern: Gloves of Unwinding Mystery
				{ 19, 61191, 61187 }, -- Schematic: Intricate Gyroscope Goggles
				{ 20, 61189, 61185 }, -- Plans: Dawnstone Hammer
				{ 21, 13517, 13503 }, -- Recipe: Alchemist's Stone
				{ 22, 61219 }, -- Formula: Enchant Boots - Superior Stamina
				{ 23, 61739 }, -- Formula: Enchant Boots - Vampirism
				{ 24, 70001 }, -- Formula: Enchant Gloves - Arcane Power
				{ 25, 70102, 56031 }, -- Plans: Encrusted Gemstone Ring
				{ 26, 37011 }, -- Araxxna's Hatchling
			},
		},
		{
			name = AL["Grizikil"],
			npcID = 61224,
			Level = 999,
			DisplayIDs = { { 1015 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61252 }, -- Red Hat of Destruction
				{ 2, 61298 }, -- Overgrown Gloves
				{ 3, 61267 }, -- Sparkgrasp Gloves
				{ 4, 61253 }, -- Aetherforged Gauntlets
				{ 5, 61291 }, -- Darkflame Helm
				{ 6, 61289 }, -- Aurious Boots
				{ 7, 61261 }, -- Battlescarred Cloak
				{ 8, 61251 }, -- Medivh's Foresight
				{ 9, 61450 }, -- The Mind's Key
				{ 10, 61276 }, -- Hyperchromatic Deflector
				{ 11, 61292 }, -- Totem of Crackling Thunder
				{ 16, 61192, 61188 }, -- Pattern: Inscribed Runic Bracers
				{ 17, 61190, 61186 }, -- Pattern: Gloves of Unwinding Mystery
				{ 18, 61191, 61187 }, -- Schematic: Intricate Gyroscope Goggles
				{ 19, 61189, 61185 }, -- Plans: Dawnstone Hammer
				{ 20, 13517, 13503 }, -- Recipe: Alchemist's Stone
				{ 21, 61219 }, -- Formula: Enchant Boots - Superior Stamina
				{ 22, 61739 }, -- Formula: Enchant Boots - Vampirism
				{ 23, 70001 }, -- Formula: Enchant Gloves - Arcane Power
				{ 24, 70102, 56031 }, -- Plans: Encrusted Gemstone Ring
			},
		},
		{
			name = AL["Clawlord Howlfang"],
			npcID = 61223,
			Level = 999,
			DisplayIDs = { { 19125 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61250 }, -- Reedwoven Tunic
				{ 2, 61285 }, -- Duskwrapped Leggings
				{ 3, 61281 }, -- Shadeweave Boots
				{ 4, 61271 }, -- Boots of Blazing Steps
				{ 5, 61273 }, -- Earthbreaker Belt
				{ 6, 61274 }, -- Pulverizer Gauntlets
				{ 7, 61249 }, -- Pelt of the Great Howler
				{ 8, 61263 }, -- Tooth of the Packlord
				{ 9, 61451 }, -- Sliver of Hope
				{ 10, 61293 }, -- Idol of the Moonfang
				{ 11, 61248 }, -- Beasthunter's Blunderbuss
				{ 16, 55552 }, -- Guide: Aspect of the Wolf VII
				{ 17, 61192, 61188 }, -- Pattern: Inscribed Runic Bracers
				{ 18, 61190, 61186 }, -- Pattern: Gloves of Unwinding Mystery
				{ 19, 61191, 61187 }, -- Schematic: Intricate Gyroscope Goggles
				{ 20, 61189, 61185 }, -- Plans: Dawnstone Hammer
				{ 21, 13517, 13503 }, -- Recipe: Alchemist's Stone
				{ 22, 61219 }, -- Formula: Enchant Boots - Superior Stamina
				{ 23, 61739 }, -- Formula: Enchant Boots - Vampirism
				{ 24, 70001 }, -- Formula: Enchant Gloves - Arcane Power
				{ 25, 70102, 56031 }, -- Plans: Encrusted Gemstone Ring
			},
		},
		{
			name = AL["Lord Blackwald II"],
			npcID = 61222,
			Level = 999,
			DisplayIDs = { { 19136 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61282 }, -- Deepshadow Bracers
				{ 2, 61449 }, -- Searhide Bracers
				{ 3, 61266 }, -- Rune Infused Gauntlets
				{ 4, 61279 }, -- Slateplate Leggings
				{ 5, 61287 }, -- Gusthewn Chestplate
				{ 6, 61246 }, -- Sabatons of the Endless March
				{ 7, 61262 }, -- Royal Signet of Blackwald II
				{ 8, 61294 }, -- Dark Rider's Signet
				{ 9, 61443 }, -- Libram of the Faithful
				{ 10, 61247 }, -- Shadowbringer
				{ 11, 61255 }, -- Tuning Fork of Charged Lightning
				{ 12, 61286 }, -- Bloodfang Effigy
				{ 16, 61192, 61188 }, -- Pattern: Inscribed Runic Bracers
				{ 17, 61190, 61186 }, -- Pattern: Gloves of Unwinding Mystery
				{ 18, 61191, 61187 }, -- Schematic: Intricate Gyroscope Goggles
				{ 19, 61189, 61185 }, -- Plans: Dawnstone Hammer
				{ 20, 13517, 13503 }, -- Recipe: Alchemist's Stone
				{ 21, 61219 }, -- Formula: Enchant Boots - Superior Stamina
				{ 22, 61739 }, -- Formula: Enchant Boots - Vampirism
				{ 23, 70001 }, -- Formula: Enchant Gloves - Arcane Power
				{ 24, 70102, 56031 }, -- Plans: Encrusted Gemstone Ring
				{ 25, 61184 }, -- The Scythe of Elune
			},
		},
		{
			name = AL["Moroes"],
			npcID = 61225,
			Level = 999,
			DisplayIDs = { { 19167 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61284 }, -- Vest of Encroaching Darkness
				{ 2, 61256 }, -- Leggings of the Misty Marsh
				{ 3, 61265 }, -- Leggings of the Inferno
				{ 4, 61275 }, -- Breastplate of Earthen Might
				{ 5, 61257 }, -- Cloudplate Wristguards
				{ 6, 61299 }, -- Shawl of the Castellan
				{ 7, 61277 }, -- Fist of the Forgotten Order
				{ 8, 61453 }, -- Anasterian's Legacy
				{ 9, 61264 }, -- Ansirem's Runeweaver
				{ 10, 61454 }, -- Rod of Resuscitation
				{ 16, 61192, 61188 }, -- Pattern: Inscribed Runic Bracers
				{ 17, 61190, 61186 }, -- Pattern: Gloves of Unwinding Mystery
				{ 18, 61191, 61187 }, -- Schematic: Intricate Gyroscope Goggles
				{ 19, 61189, 61185 }, -- Plans: Dawnstone Hammer
				{ 20, 13517, 13503 }, -- Recipe: Alchemist's Stone
				{ 21, 61219 }, -- Formula: Enchant Boots - Superior Stamina
				{ 22, 61739 }, -- Formula: Enchant Boots - Vampirism
				{ 23, 70001 }, -- Formula: Enchant Gloves - Arcane Power
				{ 24, 70102, 56031 }, -- Plans: Encrusted Gemstone Ring
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 61290 }, -- Zephyrian Girdle
				{ 3, 92002 }, -- Tome of Portals: Theramore
				{ 4, 92004 }, -- Tome of Portals: Stonard
				{ 5, 58401, 58305 }, -- Schematic: Giga-Charged Arcane Reflector
				{ 6, 8547, 8546 }, -- Formula: Powerful Smelling Salts
				{ 7, 51326 }, -- Scribbled Cooking Notes
				{ 8, 37006 }, -- Skitterweb Hatchling
			},
		},
	},
}

data["EmeraldSanctum"] = {
	name = AL["Emerald Sanctum"],
	MapID = 5097,
	ContentType = OCTO_RAID_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 58, 60, 60 },
	OctoWoW = true,
	items = {
		{
			name = AL["Erennius"],
			npcID = 60747,
			Level = 999,
			DisplayIDs = { { 9584 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61652 }, -- Claw of Erennius
				{ 2, 61198 }, -- Small Dream Shard
			},
		},
		{
			name = AL["Favor of Erennius"],
			npcID = 60747,
			DisplayIDs = { { 9584 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61524 }, -- Naturecaller's Tunic
				{ 2, 61522 }, -- Choker of the Emerald Lord
				{ 3, 61527 }, -- Breath of Solnius
				{ 4, 61526 }, -- Jadestone Protector
				{ 5, 61525 }, -- Nature's Call
				{ 6, 61523 }, -- Crystal Sword of the Blossom
				{ 8, 61196 }, -- Bag of Vast Consciousness
				{ 9, 61197 }, -- Fading Dream Fragment
			},
		},
		{
			name = AL["Solnius"],
			npcID = 60748,
			Level = 999,
			DisplayIDs = { { 19033 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 61206 }, -- Robe of the Dreamways
				{ 2, 61211 }, -- Sandals of Lucidity
				{ 3, 61214 }, -- Mantle of the Wakener
				{ 4, 61212 }, -- Sanctum Bark Wraps
				{ 5, 61213 }, -- Talonwind Gauntlets
				{ 6, 61239 }, -- Ancient Jade Leggings
				{ 7, 61207 }, -- Jadestone Helmet
				{ 8, 61210 }, -- Veil of Nightmare
				{ 9, 61205 }, -- Ring of Nature's Duality
				{ 10, 61209 }, -- Shard of Nightmare
				{ 11, 61238 }, -- Scaleshield of Emerald Flight
				{ 12, 61203 }, -- Libram of the Dreamguard
				{ 13, 61455 }, -- Idol of the Emerald Rot
				{ 14, 61204 }, -- Totem of the Stonebreaker
				{ 15, 61448 }, -- Axe of Dormant Slumber
				{ 16, 61237 }, -- Mallet of the Awakening
				{ 17, 41076 }, -- Aspect of Seradane
				{ 18, 61208 }, -- Staff of the Dreamer
				{ 20, 61218, 50237 }, -- Recipe: Elixir of Greater Nature Power
				{ 21, 61733, 61732 }, -- Formula: Eternal Dreamstone Shard
				{ 22, 61217 }, -- Formula: Enchant Chest - Mighty Mana
				{ 23, 70000 }, -- Formula: Enchant Gloves - Nature Power
				{ 24, 61215 }, -- Head of Solnius
				{ 25, 30018 }, -- Emerald Drake
				{ 26, 61424 }, -- Plans: Dreamsteel Mantle
				{ 27, 61428 }, -- Pattern: Dreamhide Mantle
				{ 28, 61432 }, -- Pattern: Dreamthread Mantle
				{ 29, 61196 }, -- Bag of Vast Consciousness
				{ 30, 51361 }, -- Glyph of the Dreamkin
				{ 101, 61444 }, -- Smoldering Dream Essence
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 84502 }, -- Verdant Dreamer's Boots
				{ 2, 84505 }, -- Infused Wildthorn Bracers
				{ 3, 84506 }, -- Sleeper's Ring
				{ 4, 84504 }, -- Lasher's Whip
				{ 5, 84501 }, -- Corrupted Reed
				{ 6, 84509 }, -- Emerald Rod
				{ 7, 84503 }, -- Nature's Gift
				{ 8, 84500 }, -- Lucid Nightmare
				{ 16, 20381 }, -- Dreamscale
				{ 17, 54001 }, -- Dream Frog
				{ 18, 61197 }, -- Fading Dream Fragment
				{ 19, 61198 }, -- Small Dream Shard
			},
		},
	},
}

data["TowerOfKarazhan"] = {
	name = AL["Tower of Karazhan"],
	MapID = 3457,
	ContentType = OCTO_RAID_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 60, 60, 60 },
	OctoWoW = true,
	items = {
		{
			name = AL["Keeper Gnarlmoon"],
			npcID = 61939,
			Level = 999,
			DisplayIDs = { { 20652 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55285 }, -- Crite's Holy Hands
				{ 2, 55081 }, -- Manadrenched Feather Slippers
				{ 3, 55079 }, -- Ravenkeeper's Frenzied Embrace
				{ 4, 55083 }, -- Crown of the Wildpack
				{ 5, 55084 }, -- Torn Wings of Midnight
				{ 6, 55078 }, -- Ley-attuned Choker
				{ 7, 55082 }, -- Idol of Laceration
				{ 8, 55080 }, -- Bloodmoon, Sickle of the Murderous Flight
			},
		},
		{
			name = AL["Ley-Watcher Incantagos"],
			npcID = 61946,
			Level = 999,
			DisplayIDs = { { 20806 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55085 }, -- Magispark Leggings
				{ 2, 55089 }, -- Bands of the Surgebreaker
				{ 3, 55086 }, -- Magehunter Belt
				{ 4, 55099 }, -- Leysteel Legplates
				{ 5, 55091 }, -- Loop of Infused Renewal
				{ 6, 55087 }, -- Jewel of Wild Magics
				{ 7, 55507 }, -- Choker of Terminal Arcanum
				{ 8, 55090 }, -- Scaleshield of Azure Flight
				{ 16, 41403 }, -- Enchanted Amethyst
			},
		},
		{
			name = AL["Anomalus"],
			npcID = 61951,
			Level = 999,
			DisplayIDs = { { 20777 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55095 }, -- Cloak of the Bloody Ravager
				{ 2, 55106 }, -- Bindings of Contained Magic
				{ 3, 55098 }, -- Gloves of Nourishment
				{ 4, 55092 }, -- Manahide Slippers
				{ 5, 55093 }, -- Remains of Overwhelming Power
				{ 6, 55097 }, -- Choker of Chromatic Power
				{ 7, 55279 }, -- Branch of Resolute Defense
				{ 8, 55096 }, -- Phase-shifting Crossbow
			},
		},
		{
			name = AL["Echo of Medivh"],
			npcID = 61958,
			Level = 999,
			DisplayIDs = { { 18039 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55107 }, -- Gloves of Leyline Convergence
				{ 2, 55109 }, -- Legwraps of Meticulous Planning
				{ 3, 55108 }, -- Dreadslayer Shoulderblades
				{ 4, 55112 }, -- Pendant of Forgiven Mistakes
				{ 5, 55094 }, -- Medivh's Hindsight
				{ 6, 55111 }, -- Eye of Dormant Corruption
				{ 7, 55110 }, -- Libram of the Eternal Tower
				{ 8, 55276 }, -- Forgotten Raven's Mallet
			},
		},
		{
			name = AL["King"],
			npcID = 59967,
			Level = 999,
			DisplayIDs = { { 21111 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55105 }, -- Bishop's Reverence
				{ 2, 55274 }, -- Chain-Cloak of the Rookguard
				{ 3, 55104 }, -- Pawn's Advance
				{ 4, 55102 }, -- Insomnius' Retribution
				{ 5, 55088 }, -- Dragonclaw Gauntlets
				{ 6, 55103 }, -- Royal Seal of Greymane
				{ 7, 55101 }, -- King's Edict
				{ 8, 55100 }, -- Checkmate
				{ 16, 20739 }, -- Mechanical Horse
				{ 17, 55482 }, -- Ephemeral Pendant
				{ 18, 55483 }, -- Ethereal Boots of Conquest
				{ 19, 55484 }, -- Ethereal Boots of Ascendancy
			},
		},
		{
			name = AL["Sanv Tas'dal"],
			npcID = 59981,
			Level = 999,
			DisplayIDs = { { 20805 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55119 }, -- Forgotten Hide Helm
				{ 2, 55117 }, -- Girdle of the Faded Primals
				{ 3, 55113 }, -- Dreadslayer Horns
				{ 4, 55118 }, -- Kum'isha's Tattered Drape
				{ 5, 55114 }, -- Totem of Broken Earth
				{ 6, 55116 }, -- Raka'shishi, Spear of the Adrift Hunt
				{ 7, 55115 }, -- Riftcarver's Implement
				{ 16, 69001 }, -- Tiny Warp Stalker
				{ 17, 55482 }, -- Ephemeral Pendant
				{ 18, 55485 }, -- Shifting Mantle of Conquest
				{ 19, 55486 }, -- Shifting Mantle of Ascendancy
			},
		},
		{
			name = AL["Rupturan the Broken"],
			npcID = 59961,
			Level = 999,
			DisplayIDs = { { 20779 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55126 }, -- Mantle of the Drifting Stars
				{ 2, 55125 }, -- Handwraps of Dead Winds
				{ 3, 55122 }, -- Earthquake Leggings
				{ 4, 55123 }, -- Loop of Hardened Slate
				{ 5, 55124 }, -- Pure Jewel of Draenor
				{ 6, 55121 }, -- Bulwark of Enduring Earth
				{ 7, 55120 }, -- Al'Kazeth, Claw of Ruptured Elements
				{ 16, 55482 }, -- Ephemeral Pendant
				{ 17, 55487 }, -- Fractured Crown of Conquest
				{ 18, 55488 }, -- Fractured Crown of Ascendancy
			},
		},
		{
			name = AL["Kruul"],
			npcID = 59991,
			Level = 999,
			DisplayIDs = { { 20776 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55130 }, -- Wristwraps of Exiled Radiance
				{ 2, 55506 }, -- Worldbreaker Girdle
				{ 3, 55132 }, -- Pendant of Purified Demon's Blood
				{ 4, 55131 }, -- Shieldrender Talisman
				{ 5, 55127 }, -- Shar'tateth, the Shattered Edge
				{ 6, 55128 }, -- Comet Signaller
				{ 7, 55129 }, -- Desecration
				{ 8, 55510 }, -- Fragments of Aldrach
				{ 9, 55511 }, -- Hellflame
				{ 16, 55482 }, -- Ephemeral Pendant
				{ 17, 55489 }, -- Brutal Leggings of Conquest
				{ 18, 55490 }, -- Brutal Leggings of Ascendancy
			},
		},
		{
			name = AL["Mephistroth"],
			npcID = 93333,
			Level = 999,
			DisplayIDs = { { 20780 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, 55352 }, -- Cloak of Rapid Regeneration
				{ 2, 55354 }, -- Khadgar's Guidance
				{ 3, 55355 }, -- Memory of the Last Guardian
				{ 4, 55513 }, -- Tunic of Demonic Deception
				{ 5, 55512 }, -- Forgotten Hide Pauldrons
				{ 6, 55357 }, -- Sash of the Grand Betrayal
				{ 7, 55356 }, -- Netherwrought Bracers
				{ 8, 55351 }, -- Turalyon's Hope
				{ 9, 55353 }, -- Mephistroth's Cunning
				{ 10, 55350 }, -- Censer of Soulwarding
				{ 11, 55349 }, -- Nethraka, Wing of Oblivion
				{ 12, 55346 }, -- Rain of Spiders
				{ 13, 55347 }, -- Thunderfall, Stormhammer of the Chief Thane
				{ 14, 55348 }, -- Kirel'narak, the Death Sentence
				{ 16, 55482 }, -- Ephemeral Pendant
				{ 17, 55491 }, -- Nathrezim Armor of Treachery
				{ 18, 55492 }, -- Nathrezim Armor of Deceit
				{ 19, 92082 }, -- Felforged Dreadhound
			},
		},
		{
			name = AL["Trash"],
			ExtraList = true,
			[NORMAL_DIFF] = {
				{ 1, 55284 }, -- Dragunovi's Sash of Domination
				{ 2, 55278 }, -- Ques' Gauntlets of Precision
				{ 3, 55280 }, -- Boots of Elemental Fury
				{ 4, 55281 }, -- Gauntlets of Elemental Fury
				{ 5, 55282 }, -- Boots of the Grand Crusader
				{ 6, 55283 }, -- Gauntlets of the Grand Crusader
				{ 7, 55286 }, -- Ring of Holy Light
				{ 8, 55275 }, -- Slivers of Nullification
				{ 9, 55508 }, -- Brand of Karazhan
				{ 10, 55277 }, -- The End of All Ambitions
			},
		},
	},
}

-- ----------------------------------------------------------------------------
-- Monstres rares propres à OctoWoW (ou dont OctoWoW a changé le butin)
-- ----------------------------------------------------------------------------
local function Where(zone, x, y)
	local name = type(zone) == "number" and AtlasLoot.Octo and AtlasLoot.Octo.GetZoneName(zone) or tostring(zone)
	return x and format("%s (%.1f, %.1f)", name, x, y) or name
end
local function Kind(level, rank)
	return format(AL["Level %s"], level).." - "..AL[rank]
end

data["OctoRaresLow"] = {
	name = AL["OctoWoW Rares (levels 10 - 49)"],
	ContentType = OCTO_RARE_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 10, 10, 49 },
	OctoWoW = true,
	items = {
		{
			name = AL["Arcandir"],
			npcID = 61790,
			Level = 10,
			DisplayIDs = { { 18031 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5225), Kind(10, "Rare") },
				{ 3, 41042 }, -- Arcane-infused Branch
				{ 4, 41043 }, -- Bark Buckler
			},
		},
		{
			name = AL["Dysfunctional Shreddertron 1200"],
			npcID = 61793,
			Level = 10,
			DisplayIDs = { { 1269 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5536), Kind(10, "Rare") },
				{ 3, 41048 }, -- Whirring Shredder Saw
				{ 4, 41049 }, -- Cracked Tin Boots
			},
		},
		{
			name = AL["Dark Iron Surveillance Bot"],
			npcID = 62753,
			Level = 11,
			DisplayIDs = { { 15200 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(51, 85.2, 1.6), Kind(11, "Rare") },
				{ 3, 58248 }, -- Sparked Sash
				{ 4, 58249 }, -- Defunct Hole Puncher
			},
		},
		{
			name = AL["Kal'mantir the Mad"],
			npcID = 61791,
			Level = 12,
			DisplayIDs = { { 18194 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(28, 52.8, 2.5), Kind(12, "Rare") },
				{ 3, 41044 }, -- Staff of Withering Power
				{ 4, 41045 }, -- Enchanted Scalemail
				{ 5, 51277 }, -- Pattern: Gloves of Manathirst
				{ 6, 51285 }, -- Pattern: Lynxstep Boots
				{ 7, 51286 }, -- Formula: Enchant 2H Weapon - Minor Intellect
			},
		},
		{
			name = AL["Vanessa Moneybutton"],
			npcID = 61794,
			Level = 12,
			DisplayIDs = { { 11675 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Kalimdor", 67.1, 50.9), Kind(12, "Rare") },
				{ 3, 51265 }, -- Plans: Blast Shield
				{ 4, 41050 }, -- Pouch of Good Fortune
				{ 5, 41051 }, -- Snitch Shank
				{ 6, 51269 }, -- Schematic: Unstable Mining Dynamite
			},
		},
		{
			name = AL["Shade Mage"],
			npcID = 61499,
			Level = 17,
			DisplayIDs = { { 11396 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(85, 15.7, 68.5), Kind(17, "Rare") },
				{ 3, 61500 }, -- Shadestaff
				{ 4, 61501 }, -- Silent Sneakers
			},
		},
		{
			name = AL["Akkrilus"],
			npcID = 3773,
			Level = 26,
			DisplayIDs = { { 1912 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(331, 21.7, 60.3), Kind(26, "Rare") },
				{ 3, 81266 }, -- Demonic Scimitar
				{ 4, 81268 }, -- Orb of the Hellcaller
				{ 5, 81267 }, -- Flameskin Gloves
			},
		},
		{
			name = AL["Nal'taszar"],
			npcID = 4066,
			Level = 30,
			DisplayIDs = { { 8471 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(406, 25.6, 11.5), Kind(30, "Rare elite") },
				{ 3, 80829 }, -- Moonbeam
				{ 4, 80830 }, -- Fey Dreamcatcher
			},
		},
		{
			name = AL["Bruno"],
			npcID = 62190,
			Level = 34,
			DisplayIDs = { { 707 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(1, 9.1, 93.7), Kind(34, "Rare") },
				{ 3, 58002 }, -- Honeypot
				{ 4, 58003 }, -- Big Scary Mittens
			},
		},
		{
			name = AL["Friar Montero"],
			npcID = 62188,
			Level = 35,
			DisplayIDs = { { 5548 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(1, 30.8, 91.3), Kind(35, "Rare elite") },
				{ 3, 58010 }, -- Psalm of Righteous Fire
				{ 4, 58011 }, -- Friar's Signet
			},
		},
		{
			name = AL["Vile Sting"],
			npcID = 5937,
			Level = 35,
			DisplayIDs = { { 10988 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(400, 69.7, 66.8), Kind(35, "Rare elite") },
				{ 3, 80649 }, -- Vile Sting
				{ 4, 80837 }, -- Hardened Scorpid Boots
			},
		},
		{
			name = AL["Emastrasz"],
			npcID = 62641,
			Level = 38,
			DisplayIDs = { { 12821 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Azeroth", 59.9, 56.4), Kind(38, "Rare elite") },
				{ 3, 58159 }, -- Hood of Lifebinding
				{ 4, 58160 }, -- Firebound Skull
			},
		},
		{
			name = AL["Widow of the Woods"],
			npcID = 61553,
			Level = 40,
			DisplayIDs = { { 18498 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5179), Kind(40, "Rare elite") },
				{ 3, 61589 }, -- Widow's Kiss
				{ 4, 61575 }, -- Forgotten Veil
			},
		},
		{
			name = AL["Zebrian the Mad"],
			npcID = 50103,
			Level = 40,
			DisplayIDs = { { 1508 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(17, 48.4, 12.7), Kind(40, "Rare") },
				{ 3, 50426 }, -- Zebra
			},
		},
		{
			name = AL["Gnaws"],
			npcID = 62509,
			Level = 41,
			DisplayIDs = { { 12202 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Azeroth", 36.8, 65.4), Kind(41, "Rare elite") },
				{ 3, 58061 }, -- Sharkskin Sash
				{ 4, 58058 }, -- Harpoon of Ahab
				{ 5, 58059 }, -- Razertooth Fetish
				{ 6, 23100 }, -- Idol of Fluidity
			},
		},
		{
			name = AL["Maltimor's Prototype"],
			npcID = 61551,
			Level = 43,
			DisplayIDs = { { 5299 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5179), Kind(43, "Rare elite") },
				{ 3, 61572 }, -- Gartside Family Wrench
				{ 4, 61573 }, -- Scrapmetal Helm
			},
		},
		{
			name = AL["Duskskitterer"],
			npcID = 61552,
			Level = 44,
			DisplayIDs = { { 18247 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5179), Kind(44, "Rare") },
				{ 3, 61610 }, -- Old Farmer's Pitchfork
				{ 4, 61611 }, -- Emerald Pendant
				{ 5, 61612 }, -- Holy Sword
			},
		},
		{
			name = AL["Narillasanz"],
			npcID = 2447,
			Level = 44,
			DisplayIDs = { { 6371 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(28, 31.8, 89.5), Kind(44, "Rare elite") },
				{ 3, 80824 }, -- Narillasanz's Tooth
				{ 4, 80825 }, -- Flamestring Bow
				{ 5, 80826 }, -- Scale of the Red Drake
			},
		},
		{
			name = AL["Baron Perenolde"],
			npcID = 61550,
			Level = 45,
			DisplayIDs = { { 18001 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5179), Kind(45, "Rare") },
				{ 3, 61577 }, -- Lieutenant's Sword
				{ 4, 61578 }, -- Old Knight's Leggings
				{ 5, 61579 }, -- Old Knight's Sabatons
			},
		},
		{
			name = AL["Kin'Tozo"],
			npcID = 80269,
			Level = 45,
			DisplayIDs = { { 4582 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(33, 26.9, 55.3), Kind(45, "Rare elite") },
				{ 3, 60442 }, -- Hak'thalz of Legacy
				{ 4, 60438 }, -- Vambraces of Kin'Tozo
				{ 5, 60439 }, -- Chieftain's Mantle
				{ 6, 60440 }, -- Bloodscalp Longbow
				{ 7, 60441 }, -- The Mojo Ring
			},
		},
		{
			name = AL["Grug'thok the Seer"],
			npcID = 49005,
			Level = 47,
			DisplayIDs = { { 11556 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(357, 58.5, 71.1), Kind(47, "Rare elite") },
				{ 3, 81384 }, -- Grug'thok's Sash
				{ 4, 81380 }, -- Gordunni War Harness
				{ 5, 81381 }, -- Isildien Ley-Stave
				{ 6, 81382 }, -- Gordunni War Beads
				{ 7, 81383 }, -- The Ogre Truncheon
			},
		},
		{
			name = AL["M-0L1Y"],
			npcID = 61498,
			Level = 47,
			DisplayIDs = { { 6889 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5024), Kind(47, "Rare") },
				{ 3, 41296 }, -- Damp Pauldrons
				{ 4, 41298 }, -- Overloaded Heating Coil
				{ 5, 41295 }, -- Lost Excavation Pickaxe
				{ 6, 41297 }, -- Corrosive Sabatons
			},
		},
		{
			name = AL["Explorer Ashbeard"],
			npcID = 49011,
			Level = 49,
			DisplayIDs = { { 18748 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(51, 71.4, 17.9), Kind(49, "Rare elite") },
				{ 3, 83275 }, -- Ashbeard's Lucky Telescope
				{ 4, 83276 }, -- Lens of the Gorge Explorer
				{ 5, 83277 }, -- Dark Iron Adventurer Shawl
				{ 6, 83278 }, -- Ash Explorer Pauldrons
				{ 7, 83279 }, -- Everflame Torch
			},
		},
	},
}

data["OctoRaresHigh"] = {
	name = AL["OctoWoW Rares (levels 50 - 63)"],
	ContentType = OCTO_RARE_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	LevelRange = { 50, 50, 63 },
	OctoWoW = true,
	items = {
		{
			name = AL["Jal'akar"],
			npcID = 49010,
			Level = 50,
			DisplayIDs = { { 14832 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(47, 53.4, 34.3), Kind(50, "Rare elite") },
				{ 3, 83274 }, -- Charmed Voodoo Collar
				{ 4, 51023 }, -- Vilebranch Grips
				{ 5, 51024 }, -- Cursed Idol
				{ 6, 51025 }, -- Vilebranch Seer's Dress
				{ 7, 83273 }, -- The Dire Clasp
			},
		},
		{
			name = AL["Embereye"],
			npcID = 61516,
			Level = 51,
			DisplayIDs = { { 11713 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(408), Kind(51, "Rare") },
				{ 3, 61538 }, -- Moonsteel Zweihander
				{ 4, 61539 }, -- Scaleshard Shoulders
				{ 5, 61540 }, -- Emberscale Shield
			},
		},
		{
			name = AL["Highlord Mastrogonde"],
			npcID = 8282,
			Level = 51,
			DisplayIDs = { { 7835 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(51, 14.5, 37.2), Kind(51, "Rare elite") },
				{ 3, 51764 }, -- Staff of Spreading Twilight
				{ 4, 51765 }, -- Highlord's Grasp
			},
		},
		{
			name = AL["Ripjaw"],
			npcID = 61515,
			Level = 51,
			DisplayIDs = { { 15234 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(409), Kind(51, "Rare elite") },
				{ 3, 61537 }, -- Ripjaw's Tooth
				{ 4, 61535 }, -- Outlaw's Pirate Hat
				{ 5, 61536 }, -- Mystical Girdle
			},
		},
		{
			name = AL["Ruk'thok the Pyromancer"],
			npcID = 61517,
			Level = 51,
			DisplayIDs = { { 12003 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(409), Kind(51, "Rare") },
				{ 3, 61613 }, -- Burnt Explorer's Tunic
				{ 4, 61614 }, -- Ruk'thok Slippers
				{ 5, 61615 }, -- Burning Torch
			},
		},
		{
			name = AL["Old Whispershell"],
			npcID = 63033,
			Level = 52,
			DisplayIDs = { { 7114 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(618, 84.9, 59.5), Kind(52, "Rare") },
				{ 3, 42015 }, -- Glowing Draenethyst Cluster
				{ 4, 33197 }, -- Cerulean Shell Bulwark
				{ 5, 33198 }, -- Whispershell Tooth
				{ 6, 42001 }, -- Raw Draenethyst Formation
			},
		},
		{
			name = AL["Xalvic Blackclaw"],
			npcID = 49003,
			Level = 53,
			DisplayIDs = { { 11335 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(361, 53.2, 29.0), Kind(53, "Rare elite") },
				{ 3, 81374 }, -- Trickster's Necklace
				{ 4, 81370 }, -- Footpads of the Corruptor
				{ 5, 81371 }, -- Gnarltwist Vest
				{ 6, 81372 }, -- The Black Claw
				{ 7, 81373 }, -- Shawl of the Satyr
			},
		},
		{
			name = AL["Firstborn of Arugal"],
			npcID = 61558,
			Level = 55,
			DisplayIDs = { { 19126 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(5179), Kind(55, "Rare elite") },
				{ 3, 61588 }, -- Arugal Family Sigil
				{ 4, 61586 }, -- Explorer's Shoulders
				{ 5, 61587 }, -- Old Hunter's Boots
			},
		},
		{
			name = AL["Larexxa Foulheart"],
			npcID = 63028,
			Level = 55,
			DisplayIDs = { { 21513 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(618, 75.9, 20.9), Kind(55, "Rare") },
				{ 3, 42015 }, -- Glowing Draenethyst Cluster
				{ 4, 33203 }, -- Spire of Unwoven Mysteries
				{ 5, 33204 }, -- Dreadful Grimoire
				{ 6, 42001 }, -- Raw Draenethyst Formation
			},
		},
		{
			name = AL["Letashaz"],
			npcID = 92163,
			Level = 55,
			DisplayIDs = { { 4872 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(408), Kind(55, "Elite") },
				{ 3, 61541 }, -- Letashaz's Right Claw
				{ 4, 61542 }, -- Dwarven Pickaxe
				{ 5, 61543 }, -- Miner's Vest
				{ 6, 61544 }, -- Shawl of the Magician
			},
		},
		{
			name = AL["Margon the Mighty"],
			npcID = 91839,
			Level = 55,
			DisplayIDs = { { 10039 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(409), Kind(55, "Elite") },
				{ 3, 61533 }, -- Ring of the Forgotten Hero
				{ 4, 61531 }, -- Glowing Black Pearl
				{ 5, 61532 }, -- Grand Slammer
				{ 6, 61534 }, -- Fisher's Harpoon
			},
		},
		{
			name = AL["The Wandering Knight"],
			npcID = 49007,
			Level = 55,
			DisplayIDs = { { 16612 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(28, 64.1, 73.4), Kind(55, "Rare elite") },
				{ 3, 83257 }, -- Caer Darrow Reserve Rifle
				{ 4, 83258 }, -- Coif of the Lost Soul
				{ 5, 83259 }, -- Old Knighthood Blade
				{ 6, 83260 }, -- Footman's Breastplate
			},
		},
		{
			name = AL["Aquitus"],
			npcID = 61518,
			Level = 56,
			DisplayIDs = { { 11172 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(408), Kind(56, "Rare elite") },
				{ 3, 61528 }, -- Aquis' Bindings
				{ 4, 61529 }, -- Pirate's Scimitar
			},
		},
		{
			name = AL["Tarangos"],
			npcID = 49001,
			Level = 56,
			DisplayIDs = { { 9996 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(16, 41.9, 79.9), Kind(56, "Rare elite") },
				{ 3, 81363 }, -- Staff of Azure Domination
				{ 4, 81360 }, -- Claw of Taranassz
				{ 5, 81361 }, -- Dampener's Pauldrons
				{ 6, 81362 }, -- Azure-Scale Sabatons
				{ 7, 81364 }, -- Scale of Malygos
			},
		},
		{
			name = AL["Zareth Terrorblade"],
			npcID = 49009,
			Level = 57,
			DisplayIDs = { { 18648 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(4, 55.1, 59.2), Kind(57, "Rare elite") },
				{ 3, 83269 }, -- Terrorblade Glaive
				{ 4, 83265 }, -- Demon Hunter's Blindfold
				{ 5, 83266 }, -- Sandals of the Demon Stalker
				{ 6, 83267 }, -- Bracers of the Demonic Hunt
				{ 7, 83268 }, -- Demon Watcher's Ring
			},
		},
		{
			name = AL["Highvale Silverback"],
			npcID = 61500,
			Level = 58,
			DisplayIDs = { { 837 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(440, 98.4, 51.4), Kind(58, "Rare") },
				{ 3, 61518 }, -- Apefist Pummelers
				{ 4, 61519 }, -- Tel Co. Chestguard
				{ 5, 61520 }, -- The Golden Banana
			},
		},
		{
			name = AL["Krybee"],
			npcID = 63030,
			Level = 58,
			DisplayIDs = { { 10583 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Kalimdor", 58.7, 15.5), Kind(58, "Rare") },
				{ 3, 33207 }, -- Nail of the Azure Whelpling
				{ 4, 33208 }, -- Memory of Leywinds
				{ 5, 42015 }, -- Glowing Draenethyst Cluster
				{ 6, 42001 }, -- Raw Draenethyst Formation
			},
		},
		{
			name = AL["Mallon The Moontouched"],
			npcID = 49004,
			Level = 58,
			DisplayIDs = { { 12237 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(618, 57.3, 60.9), Kind(58, "Rare elite") },
				{ 3, 81379 }, -- Shard of the Moon
				{ 4, 81375 }, -- Staff of the Lost Druid
				{ 5, 81376 }, -- Moontouched Girdle
				{ 6, 81377 }, -- Enfused Moon Crown
				{ 7, 81378 }, -- Eveningstar Gloves
			},
		},
		{
			name = AL["Thundertusk"],
			npcID = 63031,
			Level = 58,
			DisplayIDs = { { 21442 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(618, 82.2, 6.6), Kind(58, "Rare") },
				{ 3, 42015 }, -- Glowing Draenethyst Cluster
				{ 4, 33201 }, -- Ancient Beast Sash
				{ 5, 42001 }, -- Raw Draenethyst Formation
			},
		},
		{
			name = AL["Warbark"],
			npcID = 63029,
			Level = 58,
			DisplayIDs = { { 14383 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Kalimdor", 63.4, 16.0), Kind(58, "Rare") },
				{ 3, 33209 }, -- Cloak of the Veteran
				{ 4, 33210 }, -- Withered Bark Pauldrons
				{ 5, 42015 }, -- Glowing Draenethyst Cluster
				{ 6, 42001 }, -- Raw Draenethyst Formation
			},
		},
		{
			name = AL["Azurous"],
			npcID = 10202,
			Level = 59,
			DisplayIDs = { { 6373 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(618, 54.8, 45.8), Kind(59, "Rare elite") },
				{ 3, 80841 }, -- Frostbitten Shoulders
				{ 4, 80842 }, -- Scale of the Blue Drake
				{ 5, 62000 }, -- Pattern: Blue Dragonscale Boots
			},
		},
		{
			name = AL["Blademaster Kargron"],
			npcID = 49002,
			Level = 59,
			DisplayIDs = { { 18647 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(46, 45.1, 31.9), Kind(59, "Rare elite") },
				{ 3, 81369 }, -- Blade of the Blademaster
				{ 4, 81365 }, -- Kargron's Leggings
				{ 5, 81366 }, -- Blackrock Clan Mantle
				{ 6, 81367 }, -- Band of the Old Horde
				{ 7, 81368 }, -- Blackshackle Bracers
			},
		},
		{
			name = AL["Professor Lysander"],
			npcID = 61853,
			Level = 59,
			DisplayIDs = { { 16063 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(28, 71.1, 29.9), Kind(59, "Rare elite") },
				{ 3, 41060 }, -- Refined Plague Strain
				{ 4, 41061 }, -- Frozen Rune of Naxxramas
				{ 5, 41062 }, -- Peering Eyeball
			},
		},
		{
			name = AL["Admiral Barean Westwind"],
			npcID = 60525,
			Level = 60,
			DisplayIDs = { { 797 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Azeroth", 62.9, 22.5), Kind(60, "Elite") },
				{ 3, 60389 }, -- The Frigid Star Ring
				{ 4, 60390 }, -- Jacket of the Scarlet Admiral
				{ 5, 60383 }, -- Fleetmaster's Cane
				{ 6, 60384 }, -- Fleet Scimitar
				{ 7, 60385 }, -- Westwind's Bicorne
				{ 8, 60386 }, -- Sash of the Northrend Expedition
				{ 9, 60387 }, -- Sivaxis Tundra Shard
				{ 10, 60388 }, -- Mariner's Cuffs
			},
		},
		{
			name = AL["Azurebeak"],
			npcID = 61488,
			Level = 60,
			DisplayIDs = { { 6298 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(616), Kind(60, "Rare elite") },
				{ 3, 61549 }, -- Swiftfeather Quiver
				{ 4, 61550 }, -- Sanctified Helm
				{ 5, 61551 }, -- Mathrengyl's Lost Staff
			},
		},
		{
			name = AL["Barkskin Fisher"],
			npcID = 61487,
			Level = 60,
			DisplayIDs = { { 21177 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(616), Kind(60, "Rare") },
				{ 3, 84507 }, -- Barkskin Fisher
			},
		},
		{
			name = AL["Larnaea"],
			npcID = 63034,
			Level = 60,
			DisplayIDs = { { 1397 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where("Kalimdor", 57.6, 12.8), Kind(60, "Rare") },
				{ 3, 33205 }, -- Skull of Larnaea
				{ 4, 33206 }, -- Tricolored Scalepants
				{ 5, 42015 }, -- Glowing Draenethyst Cluster
				{ 6, 42001 }, -- Raw Draenethyst Formation
			},
		},
		{
			name = AL["Crusader Larsarius"],
			npcID = 49008,
			Level = 61,
			DisplayIDs = { { 18749 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(139, 47.5, 59.9), Kind(61, "Rare elite") },
				{ 3, 60437 }, -- Righteous Crusader's Helmet
				{ 4, 83261 }, -- Tome of the First Scripture
				{ 5, 83262 }, -- Scarlet Wanderer's Hammer
				{ 6, 83263 }, -- Cuffs of the Justicar
				{ 7, 83264 }, -- Ring of Sacrifice
			},
		},
		{
			name = AL["Shadeflayer Goliath"],
			npcID = 61533,
			Level = 61,
			DisplayIDs = { { 14832 } },
			OctoWoW = true,
			[NORMAL_DIFF] = {
				{ 1, "INV_Misc_Map_01", nil, Where(616), Kind(61, "Rare elite") },
				{ 3, 61545 }, -- Shadeflayer's Sigil
				{ 4, 61547 }, -- Totem of Bad Mojo
				{ 5, 61546 }, -- Leggings of the Fallen Knight
				{ 6, 61548 }, -- Witch Doctor's Mask
			},
		},
	},
}
