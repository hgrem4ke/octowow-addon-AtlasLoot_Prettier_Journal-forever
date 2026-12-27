-- If we are on a SoD realm, ignore everything in this file
if C_Seasons and C_Seasons.GetActiveSeason and C_Seasons.GetActiveSeason() == 2 then return end

-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
local _G = getfenv(0)
local string = _G.string
local format = string.format

-- WoW
local RAID_CLASS_COLORS = _G["RAID_CLASS_COLORS"]

-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local addonname, private = "AtlasLootJournal_Crafting", _G.AtlasLootJournal.__CraftingPrivate
local AtlasLoot = _G.AtlasLootJournal
local data = AtlasLoot.ItemDB:Add(addonname, 1, AtlasLoot.CLASSIC_VERSION_NUM)

local GetColorSkill = AtlasLoot.Data.Profession.GetColorSkillRankNoSpell

local AL = AtlasLoot.Locales
local ALIL = AtlasLoot.IngameLocales

local NORMAL_DIFF = data:AddDifficulty(AL["Normal"], "n", 1, nil, true)
local LEATHER_DIFF = data:AddDifficulty(ALIL["Leather"], "leather", 0)
local MAIL_DIFF = data:AddDifficulty(ALIL["Mail"], "mail", 0)
local PLATE_DIFF = data:AddDifficulty(ALIL["Plate"], "plate", 0)

local NORMAL_ITTYPE = data:AddItemTableType("Item", "Item")
local PROF_ITTYPE = data:AddItemTableType("Profession", "Item")

local QUEST_EXTRA_ITTYPE = data:AddExtraItemTableType("Quest")
local PRICE_EXTRA_ITTYPE = data:AddExtraItemTableType("Price")

local PROF_CONTENT = data:AddContentType(ALIL["Professions"], ATLASLOOTJOURNAL_PRIMPROFESSION_COLOR)
local PROF_GATH_CONTENT = data:AddContentType(ALIL["Gathering Professions"], ATLASLOOTJOURNAL_PRIMPROFESSION_COLOR)
local PROF_SEC_CONTENT = data:AddContentType(AL["Secondary Professions"], ATLASLOOTJOURNAL_SECPROFESSION_COLOR)
local PROF_CLASS_CONTENT = data:AddContentType(AL["Class Professions"], ATLASLOOTJOURNAL_CLASSPROFESSION_COLOR)

data["Alchemy"] = {
	name = ALIL["Alchemy"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.ALCHEMY_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 22430 }, -- Refined Scale of Onyxia
				{ 2, 36932 }, -- Concoction of the Arcane Giant
				{ 3, 36935 }, -- Concoction of the Dreamwater
				{ 4, 36929 }, -- Concoction of the Emerald Mongoose
				{ 5, 57111 }, -- Potion of Quickness
				{ 6, 17579 }, -- Greater Holy Protection Potion
				{ 7, 57555 }, -- Transmute: Elemental Earth
				{ 8, 57557 }, -- Transmute: Elemental Water
				{ 9, 57131 }, -- Dreamshard Elixir
				{ 10, 36903 }, -- Elixir of Greater Arcane Power
				{ 11, 36901 }, -- Elixir of Greater Frost Power
				{ 12, 45989 }, -- Elixir of Greater Nature Power
				{ 13, 57129 }, -- Lucidity Potion
				{ 14, 115 }, -- Elixir of Rapid Growth
				{ 15, 45061 }, -- Volatile Concoction
			},
		},
		{
			name = AL["Flasks"],
			[NORMAL_DIFF] = {
				{ 1, 17635 }, -- Flask of the Titans
				{ 2, 17636 }, -- Flask of Distilled Wisdom
				{ 3, 17637 }, -- Flask of Supreme Power
				{ 4, 17638 }, -- Flask of Chromatic Resistance
				{ 16, 17634 }, -- Flask of Petrification
			},
		},
		{
			name = AL["Transmutes"],
			[NORMAL_DIFF] = {
				{ 1, 17560 }, -- Transmute: Fire to Earth
				{ 2, 17565 }, -- Transmute: Life to Earth
				{ 4, 17561 }, -- Transmute: Earth to Water
				{ 5, 17563 }, -- Transmute: Undeath to Water
				{ 7, 17562 }, -- Transmute: Water to Air
				{ 9, 17564 }, -- Transmute: Water to Undeath
				{ 11, 17566 }, -- Transmute: Earth to Life
				{ 13, 17559 }, -- Transmute: Air to Fire
				{ 14, 57555 }, -- Transmute: Elemental Earth
				{ 15, 57557 }, -- Transmute: Elemental Water
				{ 16, 17187 }, -- Transmute: Arcanite
				{ 17, 11479 }, -- Transmute: Iron to Gold
				{ 18, 11480 }, -- Transmute: Mithril to Truesilver
				{ 20, 25146 }, -- Transmute: Elemental Fire
			},
		},
		{
			name = AL["Healing/Mana Potions"],
			[NORMAL_DIFF] = {
				{ 1, 17556 }, -- Major Healing Potion
				{ 2, 11457 }, -- Superior Healing Potion
				{ 3, 7181 }, -- Greater Healing Potion
				{ 4, 3447 }, -- Healing Potion
				{ 5, 2337 }, -- Lesser Healing Potion
				{ 6, 2330 }, -- Minor Healing Potion
				{ 8, 2332 }, -- Minor Rejuvenation Potion
				{ 10, 24366 }, -- Greater Dreamless Sleep Potion
				{ 12, 11458 }, -- Wildvine Potion
				{ 13, 4508 }, -- Discolored Healing Potion
				{ 16, 17580 }, -- Major Mana Potion
				{ 17, 17553 }, -- Superior Mana Potion
				{ 18, 11448 }, -- Greater Mana Potion
				{ 19, 3452 }, -- Mana Potion
				{ 20, 3173 }, -- Lesser Mana Potion
				{ 21, 2331 }, -- Minor Mana Potion
				{ 23, 22732 }, -- Major Rejuvenation Potion
				{ 25, 15833 }, -- Dreamless Sleep Potion
				{ 27, 24365 }, -- Mageblood Potion
			},
		},
		{
			name = AL["Protection Potions"],
			[NORMAL_DIFF] = {
				{ 1, 17574 }, -- Greater Fire Protection Potion
				{ 2, 17576 }, -- Greater Nature Protection Potion
				{ 3, 17575 }, -- Greater Frost Protection Potion
				{ 4, 17578 }, -- Greater Shadow Protection Potion
				{ 5, 17577 }, -- Greater Arcane Protection Potion
				{ 7, 11453 }, -- Magic Resistance Potion
				{ 8, 3174 }, -- Elixir of Poison Resistance
				{ 9, 17579 }, -- Greater Holy Protection Potion
				{ 16, 7257 }, -- Fire Protection Potion
				{ 17, 7259 }, -- Nature Protection Potion
				{ 18, 7258 }, -- Frost Protection Potion
				{ 19, 7256 }, -- Shadow Protection Potion
				{ 20, 7255 }, -- Holy Protection Potion
				{ 22, 3172 }, -- Minor Magic Resistance Potion
			},
		},
		{
			name = AL["Util Potions"],
			[NORMAL_DIFF] = {
				{ 1, 11464 }, -- Invisibility Potion
				{ 2, 2335 }, -- Swiftness Potion
				{ 3, 6624 }, -- Free Action Potion
				{ 4, 3175 }, -- Limited Invulnerability Potion
				{ 5, 24367 }, -- Living Action Potion
				{ 6, 7841 }, -- Swim Speed Potion
				{ 8, 17572 }, -- Purification Potion
				{ 10, 17552 }, -- Mighty Rage Potion
				{ 11, 6618 }, -- Great Rage Potion
				{ 12, 6617 }, -- Rage Potion
				{ 13, 57111 }, -- Potion of Quickness
				{ 14, 57129 }, -- Lucidity Potion
				{ 16, 3448 }, -- Lesser Invisibility Potion
				{ 23, 11452 }, -- Restorative Potion
				{ 25, 17570 }, -- Greater Stoneshield Potion
				{ 26, 4942 }, -- Lesser Stoneshield Potion
			},
		},
		{
			name = AL["Stat Elixirs"],
			[NORMAL_DIFF] = {
				{ 1, 24368 }, -- Major Troll's Blood Potion
				{ 2, 3451 }, -- Mighty Troll's Blood Potion
				{ 3, 3176 }, -- Strong Troll's Blood Potion
				{ 4, 3170 }, -- Weak Troll's Blood Potion
				{ 6, 17554 }, -- Elixir of Superior Defense
				{ 7, 11450 }, -- Elixir of Greater Defense
				{ 8, 3177 }, -- Elixir of Defense
				{ 9, 7183 }, -- Elixir of Minor Defense
				{ 11, 11472 }, -- Elixir of Giants
				{ 12, 3188 }, -- Elixir of Ogre's Strength
				{ 13, 2329 }, -- Elixir of Lion's Strength
				{ 14, 115 }, -- Elixir of Rapid Growth
				{ 16, 11467 }, -- Elixir of Greater Agility
				{ 17, 11449 }, -- Elixir of Agility
				{ 18, 2333 }, -- Elixir of Lesser Agility
				{ 19, 3230 }, -- Elixir of Minor Agility
				{ 21, 11465 }, -- Elixir of Greater Intellect
				{ 22, 3171 }, -- Elixir of Wisdom
				{ 24, 17573 }, -- Greater Arcane Elixir
				{ 25, 11461 }, -- Arcane Elixir
			},
		},
		{
			name = AL["Special Elixirs"],
			[NORMAL_DIFF] = {
				{ 1, 26277 }, -- Elixir of Greater Firepower
				{ 2, 17555 }, -- Elixir of the Sages
				{ 5, 3450 }, -- Elixir of Fortitude
				{ 7, 17557 }, -- Elixir of Brute Force
				{ 8, 17571 }, -- Elixir of the Mongoose
				{ 10, 11477 }, -- Elixir of Demonslaying
				{ 11, 36932 }, -- Concoction of the Arcane Giant
				{ 12, 36935 }, -- Concoction of the Dreamwater
				{ 13, 36929 }, -- Concoction of the Emerald Mongoose
				{ 14, 57131 }, -- Dreamshard Elixir
				{ 15, 36903 }, -- Elixir of Greater Arcane Power
				{ 16, 7845 }, -- Elixir of Firepower
				{ 17, 21923 }, -- Elixir of Frost Power
				{ 18, 11476 }, -- Elixir of Shadow Power
				{ 20, 2334 }, -- Elixir of Minor Fortitude
				{ 22, 8240 }, -- Elixir of Giant Growth
				{ 23, 36901 }, -- Elixir of Greater Frost Power
				{ 24, 45989 }, -- Elixir of Greater Nature Power
			},
		},
		{
			name = AL["Misc Elixirs"],
			[NORMAL_DIFF] = {
				{ 1, 11478 }, -- Elixir of Detect Demon
				{ 2, 12609 }, -- Catseye Elixir
				{ 4, 22808 }, -- Elixir of Greater Water Breathing
				{ 6, 11468 }, -- Elixir of Dream Vision
				{ 16, 11460 }, -- Elixir of Detect Undead
				{ 17, 3453 }, -- Elixir of Detect Lesser Invisibility
				{ 19, 7179 }, -- Elixir of Water Breathing
			},
		},
		{
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1, 17632 }, -- Alchemist's Stone
				{ 3, 11473 }, -- Ghost Dye
				{ 5, 24266 }, -- Gurubashi Mojo Madness
				{ 7, 11466 }, -- Gift of Arthas
				{ 8, 3449 }, -- Shadow Oil
				{ 9, 3454 }, -- Frost Oil
				{ 10, 11451 }, -- Oil of Immolation
				{ 11, 22430 }, -- Refined Scale of Onyxia
				{ 12, 45061 }, -- Volatile Concoction
				{ 16, 11459 }, -- Philosophers' Stone
				{ 18, 11456 }, -- Goblin Rocket Fuel
				{ 23, 7836 }, -- Blackmouth Oil
				{ 24, 7837 }, -- Fire Oil
				{ 25, 17551 }, -- Stonescale Oil
			},
		},
	},
}

data["Blacksmithing"] = {
	name = ALIL["Blacksmithing"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.BLACKSMITHING_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 46652 }, -- Untempered Runeblade
				{ 2, 36948 }, -- Bulwark of Unshaken Earth
				{ 3, 45471 }, -- Dreamsteel Boots
				{ 4, 45469 }, -- Dreamsteel Bracers
				{ 5, 45467 }, -- Dreamsteel Leggings
				{ 6, 45465 }, -- Dreamsteel Mantle
				{ 7, 36907 }, -- Rune-Inscribed Plate Leggings
				{ 8, 45487 }, -- Dawnstone Hammer
				{ 9, 46661 }, -- Dream's Herald
				{ 10, 54009 }, -- Fiery Chain Breastplate
				{ 11, 46667 }, -- Pauldron of Deflection
				{ 12, 54005 }, -- Pauldrons of the Timbermaw
				{ 13, 54003 }, -- Fury of the Timbermaw
				{ 14, 57113 }, -- Thorium Spurs
				{ 15, 57189 }, -- Towerforge Breastplate
				{ 16, 57187 }, -- Towerforge Crown
				{ 17, 57193 }, -- Towerforge Demolisher
				{ 18, 57191 }, -- Towerforge Pauldrons
				{ 19, 57196 }, -- Bloody Belt Buckle
				{ 20, 57181 }, -- Dreamsteel Belt Buckle
				{ 21, 47032 }, -- Hateforge Belt
				{ 22, 47034 }, -- Hateforge Boots
				{ 23, 47030 }, -- Hateforge Cuirass
				{ 24, 47033 }, -- Hateforge Grips
				{ 25, 47029 }, -- Hateforge Helmet
				{ 26, 47031 }, -- Hateforge Leggings
				{ 27, 57026 }, -- Mantle of Centaur Authority
				{ 28, 46657 }, -- Ornate Bloodstone Dagger
				{ 29, 47023 }, -- Rune-Etched Breastplate
				{ 30, 47024 }, -- Rune-Etched Crown
				{ 101, 47021 }, -- Rune-Etched Greaves
				{ 102, 47026 }, -- Rune-Etched Grips
				{ 103, 47022 }, -- Rune-Etched Legplates
				{ 104, 47025 }, -- Rune-Etched Mantle
				{ 105, 46660 }, -- Imperial Plate Gauntlets
				{ 106, 57178 }, -- Arcanite Belt Buckle
				{ 107, 85 }, -- Dark Iron Belt Buckle
				{ 108, 46658 }, -- Bloodletter Razor
				{ 109, 46651 }, -- Bloodstone Warblade
				{ 110, 46631 }, -- Steel Plate Barbute
				{ 111, 46630 }, -- Steel Plate Pauldrons
				{ 112, 46629 }, -- Steel Plate Armor
				{ 113, 46628 }, -- Steel Plate Legguards
				{ 114, 57175 }, -- Thorium Belt Buckle
				{ 115, 74 }, -- Dragonscale Belt Buckle
				{ 116, 46627 }, -- Steel Plate Gauntlets
				{ 117, 46626 }, -- Steel Plate Boots
				{ 118, 90 }, -- Truesilver Belt Buckle
				{ 119, 57 }, -- Steel Belt Buckle
				{ 120, 46666 }, -- Frostbound Slasher
				{ 121, 57172 }, -- Mithril Belt Buckle
				{ 122, 69 }, -- Gold Belt Buckle
				{ 123, 65210 }, -- Simple Bronze Katana
				{ 124, 34762 }, -- Ceremonial Belt Buckle
				{ 125, 46665 }, -- Bronze Bruiser
				{ 126, 57169 }, -- Iron Belt Buckle
				{ 127, 46600 }, -- Lordaeron Breastplate
				{ 128, 45063 }, -- Blast Shield
				{ 129, 57166 }, -- Bronze Belt Buckle
				{ 130, 46664 }, -- Sharpened Claw
				{ 201, 46663 }, -- Copper Knuckles
				{ 202, 57163 }, -- Copper Belt Buckle
			},
		},
		{
			name = AL["Weapons"].." - "..ALIL["Daggers"],
			[NORMAL_DIFF] = {
				{ 1, 23638 }, -- Black Amnesty
				{ 2, 16995 }, -- Heartseeker
				{ 3, 46657 }, -- Ornate Bloodstone Dagger
				{ 4, 10013 }, -- Ebon Shiv
				{ 5, 46658 }, -- Bloodletter Razor
				{ 6, 15973 }, -- Searing Golden Blade
				{ 7, 15972 }, -- Glinting Steel Dagger
				{ 8, 3295 }, -- Deadly Bronze Poniard
				{ 9, 6517 }, -- Pearl-handled Dagger
				{ 10, 3491 }, -- Big Bronze Knife
				{ 11, 8880 }, -- Copper Dagger
			},
		},
		{
			name = AL["Weapons"].." - "..AL["Axes"],
			[NORMAL_DIFF] = {
				{ 1, 16991 }, -- Annihilator
				{ 2, 16994 }, -- Arcanite Reaper
				{ 3, 20897 }, -- Dark Iron Destroyer
				{ 4, 23653 }, -- Nightfall
				{ 5, 16980 }, -- Rune Edge
				{ 6, 16971 }, -- Huge Thorium Battleaxe
				{ 7, 16970 }, -- Dawn's Edge
				{ 8, 16969 }, -- Ornate Thorium Handaxe
				{ 9, 16965 }, -- Bleakwood Hew
				{ 10, 15294 }, -- Dark Iron Sunderer
				{ 11, 9995 }, -- Blue Glittering Axe
				{ 12, 9993 }, -- Heavy Mithril Axe
				{ 13, 3500 }, -- Shadow Crescent Axe
				{ 14, 21913 }, -- Edge of Winter
				{ 15, 3498 }, -- Massive Iron Axe
				{ 16, 9987 }, -- Bronze Battle Axe
				{ 17, 2741 }, -- Bronze Axe
				{ 18, 3294 }, -- Thick War Axe
				{ 19, 3293 }, -- Copper Battle Axe
				{ 20, 2738 }, -- Copper Axe
			},
		},
		{
			name = AL["Weapons"].." - "..AL["Maces"],
			[NORMAL_DIFF] = {
				{ 1, 21161 }, -- Sulfuron Hammer
				{ 2, 23650 }, -- Ebon Hand
				{ 3, 16988 }, -- Hammer of the Titans
				{ 4, 16993 }, -- Masterwork Stormhammer
				{ 5, 27830 }, -- Persuader
				{ 6, 45487 }, -- Dawnstone Hammer
				{ 7, 16984 }, -- Volcanic Hammer
				{ 8, 16983 }, -- Serenity
				{ 9, 57193 }, -- Towerforge Demolisher
				{ 10, 16973 }, -- Enchanted Battlehammer
				{ 11, 16967 }, -- Inlaid Thorium Hammer
				{ 12, 15292 }, -- Dark Iron Pulverizer
				{ 13, 10009 }, -- Runed Mithril Hammer
				{ 14, 10003 }, -- The Shatterer
				{ 15, 10001 }, -- Big Black Mace
				{ 16, 3495 }, -- Golden Iron Destroyer
				{ 17, 3494 }, -- Solid Iron Maul
				{ 18, 3297 }, -- Mighty Iron Hammer
				{ 19, 6518 }, -- Iridescent Hammer
				{ 20, 3296 }, -- Heavy Bronze Mace
				{ 21, 9985 }, -- Bronze Warhammer
				{ 22, 2740 }, -- Bronze Mace
				{ 23, 7408 }, -- Heavy Copper Maul
				{ 24, 2737 }, -- Copper Mace
			},
		},
		{
			name = AL["Weapons"].." - "..AL["Swords"],
			[NORMAL_DIFF] = {
				{ 1, 46652 }, -- Untempered Runeblade
				{ 2, 16990 }, -- Arcanite Champion
				{ 3, 23652 }, -- Blackguard
				{ 4, 20890 }, -- Dark Iron Reaver
				{ 5, 16992 }, -- Frostguard
				{ 6, 27832 }, -- Sageblade
				{ 7, 16985 }, -- Corruption
				{ 8, 46661 }, -- Dream's Herald
				{ 9, 16978 }, -- Blazing Rapier
				{ 10, 16960 }, -- Thorium Greatsword
				{ 11, 10015 }, -- Truesilver Champion
				{ 12, 10007 }, -- Phantom Blade
				{ 13, 10005 }, -- Dazzling Mithril Rapier
				{ 14, 46651 }, -- Bloodstone Warblade
				{ 15, 9997 }, -- Wicked Mithril Blade
				{ 16, 3497 }, -- Frost Tiger Blade
				{ 17, 3496 }, -- Moonsteel Broadsword
				{ 18, 3493 }, -- Jade Serpentblade
				{ 19, 3492 }, -- Hardened Iron Shortsword
				{ 20, 65210 }, -- Simple Bronze Katana
				{ 21, 9986 }, -- Bronze Greatsword
				{ 22, 2742 }, -- Bronze Shortsword
				{ 23, 3292 }, -- Heavy Copper Broadsword
				{ 24, 9983 }, -- Copper Claymore
				{ 25, 2739 }, -- Copper Shortsword
			},
		},
		{
			name = AL["Weapons"].." - "..ALIL["Polearms"],
			[NORMAL_DIFF] = {
				{ 1, 16987 }, -- Darkspear
				{ 2, 23639 }, -- Blackfury
				{ 3, 10011 }, -- Blight
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Head"],
			[MAIL_DIFF] = {
				{ 1, 16728 }, -- Helm of the Great Chief
				{ 2, 16659 }, -- Radiant Circlet
				{ 3, 57187 }, -- Towerforge Crown
				{ 4, 47029 }, -- Hateforge Helmet
				{ 5, 9961 }, -- Mithril Coif
				{ 6, 3503 }, -- Golden Scale Coif
				{ 7, 9814 }, -- Barbaric Iron Helm
				{ 8, 3502 }, -- Green Iron Helm
			},
			[PLATE_DIFF] = {
				{ 1, 23636 }, -- Dark Iron Helm
				{ 2, 24913 }, -- Darkrune Helm
				{ 3, 16742 }, -- Enchanted Thorium Helm
				{ 4, 16729 }, -- Lionheart Helm
				{ 5, 16726 }, -- Runic Plate Helm
				{ 6, 16724 }, -- Whitesoul Helm
				{ 7, 16658 }, -- Imperial Plate Helm
				{ 8, 47024 }, -- Rune-Etched Crown
				{ 9, 16653 }, -- Thorium Helm
				{ 10, 9980 }, -- Ornate Mithril Helm
				{ 11, 9970 }, -- Heavy Mithril Helm
				{ 12, 46631 }, -- Steel Plate Barbute
				{ 13, 9935 }, -- Steel Plate Helm
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Shoulder"],
			[MAIL_DIFF] = {
				{ 1, 24137 }, -- Bloodsoul Shoulders
				{ 2, 20873 }, -- Fiery Chain Shoulders
				{ 3, 57191 }, -- Towerforge Pauldrons
				{ 4, 9966 }, -- Mithril Scale Shoulders
				{ 5, 3505 }, -- Golden Scale Shoulders
				{ 6, 9811 }, -- Barbaric Iron Shoulders
				{ 7, 3504 }, -- Green Iron Shoulders
				{ 8, 3330 }, -- Silvered Bronze Shoulders
				{ 9, 3328 }, -- Rough Bronze Shoulders
			},
			[PLATE_DIFF] = {
				{ 1, 24141 }, -- Darksoul Shoulders
				{ 2, 45465 }, -- Dreamsteel Mantle
				{ 3, 16664 }, -- Runic Plate Shoulders
				{ 4, 46667 }, -- Pauldron of Deflection
				{ 5, 54005 }, -- Pauldrons of the Timbermaw
				{ 6, 16660 }, -- Dawnbringer Shoulders
				{ 7, 15295 }, -- Dark Iron Shoulders
				{ 8, 57026 }, -- Mantle of Centaur Authority
				{ 9, 47025 }, -- Rune-Etched Mantle
				{ 10, 16646 }, -- Imperial Plate Shoulders
				{ 11, 9952 }, -- Ornate Mithril Shoulders
				{ 12, 46630 }, -- Steel Plate Pauldrons
				{ 13, 9926 }, -- Heavy Mithril Shoulder
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Chest"],
			[MAIL_DIFF] = {
				{ 1, 24136 }, -- Bloodsoul Breastplate
				{ 2, 16746 }, -- Invulnerable Mail
				{ 3, 27590 }, -- Obsidian Mail Tunic
				{ 4, 54009 }, -- Fiery Chain Breastplate
				{ 5, 57189 }, -- Towerforge Breastplate
				{ 6, 47030 }, -- Hateforge Cuirass
				{ 7, 15293 }, -- Dark Iron Mail
				{ 8, 16648 }, -- Radiant Breastplate
				{ 9, 16650 }, -- Wildthorn Mail
				{ 10, 9916 }, -- Steel Breastplate
				{ 11, 3511 }, -- Golden Scale Cuirass
				{ 12, 3508 }, -- Green Iron Hauberk
				{ 13, 9813 }, -- Barbaric Iron Breastplate
				{ 14, 2675 }, -- Shining Silver Breastplate
				{ 15, 2673 }, -- Silvered Bronze Breastplate
				{ 16, 2670 }, -- Rough Bronze Cuirass
				{ 17, 8367 }, -- Ironforge Breastplate
				{ 18, 46600 }, -- Lordaeron Breastplate
				{ 19, 2667 }, -- Runed Copper Breastplate
				{ 20, 8366 }, -- Ironforge Chain
				{ 21, 3321 }, -- Copper Chain Vest
				{ 22, 12260 }, -- Rough Copper Vest
			},
			[PLATE_DIFF] = {
				{ 1, 24914 }, -- Darkrune Breastplate
				{ 2, 24139 }, -- Darksoul Breastplate
				{ 3, 16745 }, -- Enchanted Thorium Breastplate
				{ 4, 28242 }, -- Icebane Breastplate
				{ 5, 16663 }, -- Imperial Plate Chest
				{ 6, 28461 }, -- Ironvine Breastplate
				{ 7, 16731 }, -- Runic Breastplate
				{ 8, 27587 }, -- Thick Obsidian Breastplate
				{ 9, 15296 }, -- Dark Iron Plate
				{ 10, 16667 }, -- Demon Forged Breastplate
				{ 11, 47023 }, -- Rune-Etched Breastplate
				{ 12, 16642 }, -- Thorium Armor
				{ 13, 9974 }, -- Truesilver Breastplate
				{ 14, 9972 }, -- Ornate Mithril Breastplate
				{ 15, 9959 }, -- Heavy Mithril Breastplate
				{ 16, 46629 }, -- Steel Plate Armor
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Feet"],
			[MAIL_DIFF] = {
				{ 1, 23629 }, -- Heavy Timbermaw Boots
				{ 2, 16656 }, -- Radiant Boots
				{ 3, 47034 }, -- Hateforge Boots
				{ 4, 3515 }, -- Golden Scale Boots
				{ 5, 3513 }, -- Polished Steel Boots
				{ 6, 9818 }, -- Barbaric Iron Boots
				{ 7, 3334 }, -- Green Iron Boots
				{ 8, 3331 }, -- Silvered Bronze Boots
				{ 9, 7817 }, -- Rough Bronze Boots
				{ 10, 3319 }, -- Copper Chain Boots
			},
			[PLATE_DIFF] = {
				{ 1, 24399 }, -- Dark Iron Boots
				{ 2, 45471 }, -- Dreamsteel Boots
				{ 3, 16665 }, -- Runic Plate Boots
				{ 4, 16657 }, -- Imperial Plate Boots
				{ 5, 47021 }, -- Rune-Etched Greaves
				{ 6, 16652 }, -- Thorium Boots
				{ 7, 9979 }, -- Ornate Mithril Boots
				{ 8, 9968 }, -- Heavy Mithril Boots
				{ 9, 46626 }, -- Steel Plate Boots
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Hand"],
			[MAIL_DIFF] = {
				{ 1, 27589 }, -- Black Grasp of the Destroyer
				{ 2, 24138 }, -- Bloodsoul Gauntlets
				{ 3, 16661 }, -- Storm Gauntlets
				{ 4, 16654 }, -- Radiant Gloves
				{ 5, 47033 }, -- Hateforge Grips
				{ 6, 9942 }, -- Mithril Scale Gloves
				{ 7, 11643 }, -- Golden Scale Gauntlets
				{ 8, 9820 }, -- Barbaric Iron Gloves
				{ 9, 3336 }, -- Green Iron Gauntlets
				{ 10, 8368 }, -- Ironforge Gauntlets
				{ 11, 3333 }, -- Silvered Bronze Gauntlets
				{ 12, 3325 }, -- Gemmed Copper Gauntlets
				{ 13, 3323 }, -- Runed Copper Gauntlets
			},
			[PLATE_DIFF] = {
				{ 1, 23637 }, -- Dark Iron Gauntlets
				{ 2, 24912 }, -- Darkrune Gauntlets
				{ 3, 23633 }, -- Gloves of the Dawn
				{ 4, 28243 }, -- Icebane Gauntlets
				{ 5, 28462 }, -- Ironvine Gloves
				{ 6, 16741 }, -- Stronghold Gauntlets
				{ 7, 16655 }, -- Fiery Plate Gauntlets
				{ 8, 47026 }, -- Rune-Etched Grips
				{ 9, 46660 }, -- Imperial Plate Gauntlets
				{ 10, 9954 }, -- Truesilver Gauntlets
				{ 11, 9950 }, -- Ornate Mithril Gloves
				{ 12, 46627 }, -- Steel Plate Gauntlets
				{ 13, 9928 }, -- Heavy Mithril Gauntlet
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Legs"],
			[MAIL_DIFF] = {
				{ 1, 16725 }, -- Radiant Leggings
				{ 2, 47031 }, -- Hateforge Leggings
				{ 3, 9957 }, -- Orcish War Leggings
				{ 4, 9931 }, -- Mithril Scale Pants
				{ 5, 3507 }, -- Golden Scale Leggings
				{ 6, 3506 }, -- Green Iron Leggings
				{ 7, 12259 }, -- Silvered Bronze Leggings
				{ 8, 2668 }, -- Rough Bronze Leggings
				{ 9, 3324 }, -- Runed Copper Pants
				{ 10, 2662 }, -- Copper Chain Pants
			},
			[PLATE_DIFF] = {
				{ 1, 20876 }, -- Dark Iron Leggings
				{ 2, 24140 }, -- Darksoul Leggings
				{ 3, 45467 }, -- Dreamsteel Leggings
				{ 4, 16744 }, -- Enchanted Thorium Leggings
				{ 5, 16730 }, -- Imperial Plate Leggings
				{ 6, 36907 }, -- Rune-Inscribed Plate Leggings
				{ 7, 16732 }, -- Runic Plate Leggings
				{ 8, 16662 }, -- Thorium Leggings
				{ 9, 27829 }, -- Titanic Leggings
				{ 10, 47022 }, -- Rune-Etched Legplates
				{ 11, 9945 }, -- Ornate Mithril Pants
				{ 12, 46628 }, -- Steel Plate Legguards
				{ 13, 9933 }, -- Heavy Mithril Pants
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Waist"],
			[MAIL_DIFF] = {
				{ 1, 27588 }, -- Light Obsidian Belt
				{ 2, 20872 }, -- Fiery Chain Girdle
				{ 3, 23628 }, -- Heavy Timbermaw Belt
				{ 4, 47032 }, -- Hateforge Belt
				{ 5, 16645 }, -- Radiant Belt
				{ 6, 2666 }, -- Runed Copper Belt
				{ 7, 2661 }, -- Copper Chain Belt
			},
			[PLATE_DIFF] = {
				{ 1, 27585 }, -- Heavy Obsidian Belt
				{ 2, 28463 }, -- Ironvine Belt
				{ 3, 54003 }, -- Fury of the Timbermaw
				{ 4, 23632 }, -- Girdle of the Dawn
				{ 5, 16647 }, -- Imperial Plate Belt
				{ 6, 16643 }, -- Thorium Belt
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Wrist"],
			[MAIL_DIFF] = {
				{ 1, 9937 }, -- Mithril Scale Bracers
				{ 2, 7223 }, -- Golden Scale Bracers
				{ 3, 3501 }, -- Green Iron Bracers
				{ 4, 2672 }, -- Patterned Bronze Bracers
				{ 5, 2671 }, -- Rough Bronze Bracers
				{ 6, 2664 }, -- Runed Copper Bracers
				{ 7, 2663 }, -- Copper Bracers
			},
			[PLATE_DIFF] = {
				{ 1, 45469 }, -- Dreamsteel Bracers
				{ 2, 28244 }, -- Icebane Bracers
				{ 3, 20874 }, -- Dark Iron Bracers
				{ 4, 16649 }, -- Imperial Plate Bracers
				{ 5, 16644 }, -- Thorium Bracers
			},
		},
		{
			name = ALIL["Shields"],
			[NORMAL_DIFF] = {
				{ 1, 36948 }, -- Bulwark of Unshaken Earth
				{ 2, 27586 }, -- Jagged Obsidian Shield
				{ 3, 45063 }, -- Blast Shield
			},
		},
		{
			name = AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 57113 }, -- Thorium Spurs
				{ 2, 57196 }, -- Bloody Belt Buckle
				{ 3, 57181 }, -- Dreamsteel Belt Buckle
				{ 4, 22757 }, -- Elemental Sharpening Stone
				{ 5, 16651 }, -- Thorium Shield Spike
				{ 6, 57178 }, -- Arcanite Belt Buckle
				{ 7, 85 }, -- Dark Iron Belt Buckle
				{ 8, 16641 }, -- Dense Sharpening Stone
				{ 9, 16640 }, -- Dense Weightstone
				{ 10, 9964 }, -- Mithril Spurs
				{ 11, 57175 }, -- Thorium Belt Buckle
				{ 12, 74 }, -- Dragonscale Belt Buckle
				{ 13, 9939 }, -- Mithril Shield Spike
				{ 14, 90 }, -- Truesilver Belt Buckle
				{ 15, 7224 }, -- Steel Weapon Chain
				{ 16, 9918 }, -- Solid Sharpening Stone
				{ 17, 9921 }, -- Solid Weightstone
				{ 18, 57 }, -- Steel Belt Buckle
				{ 19, 7222 }, -- Iron Counterweight
				{ 20, 57172 }, -- Mithril Belt Buckle
				{ 21, 7221 }, -- Iron Shield Spike
				{ 22, 69 }, -- Gold Belt Buckle
				{ 23, 34762 }, -- Ceremonial Belt Buckle
				{ 24, 57169 }, -- Iron Belt Buckle
				{ 25, 2674 }, -- Heavy Sharpening Stone
				{ 26, 3117 }, -- Heavy Weightstone
				{ 27, 57166 }, -- Bronze Belt Buckle
				{ 28, 2665 }, -- Coarse Sharpening Stone
				{ 29, 3116 }, -- Coarse Weightstone
				{ 30, 57163 }, -- Copper Belt Buckle
				{ 101, 2660 }, -- Rough Sharpening Stone
				{ 102, 3115 }, -- Rough Weightstone
			},
		},
		{
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1, 20201 }, -- Arcanite Rod
				{ 2, 19669 }, -- Arcanite Skeleton Key
				{ 3, 16639 }, -- Dense Grinding Stone
				{ 4, 11454 }, -- Inlaid Mithril Cylinder
				{ 5, 14380 }, -- Truesilver Rod
				{ 6, 9920 }, -- Solid Grinding Stone
				{ 7, 19668 }, -- Truesilver Skeleton Key
				{ 8, 14379 }, -- Golden Rod
				{ 9, 19667 }, -- Golden Skeleton Key
				{ 10, 8768 }, -- Iron Buckle
				{ 11, 3337 }, -- Heavy Grinding Stone
				{ 12, 7818 }, -- Silver Rod
				{ 13, 19666 }, -- Silver Skeleton Key
				{ 14, 3326 }, -- Coarse Grinding Stone
				{ 15, 3320 }, -- Rough Grinding Stone
			},
		},
		{
			name = AL["Weapons"].." - "..ALIL["Fist Weapons"],
			[NORMAL_DIFF] = {
				{ 1, 16986 }, -- Blood Talon
				{ 2, 46666 }, -- Frostbound Slasher
				{ 3, 46665 }, -- Bronze Bruiser
				{ 4, 46664 }, -- Sharpened Claw
				{ 5, 46663 }, -- Copper Knuckles
			},
		},
	},
}

data["Enchanting"] = {
	name = ALIL["Enchanting"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.ENCHANTING_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 46086 }, -- Enchant Gloves - Major Strength
				{ 2, 57518 }, -- Eternal Dreamstone Shard
				{ 3, 56543 }, -- Enchant Boots - Major Intellect
				{ 4, 57142 }, -- Enchant Boots - Greater Spirit
				{ 5, 57148 }, -- Enchant Boots - Vampirism
				{ 6, 57144 }, -- Enchant Bracer - Greater Deflection
				{ 7, 57119 }, -- Enchant Chest - Mighty Mana
				{ 8, 57117 }, -- Enchant Cloak - Greater Arcane Resistance
				{ 9, 46601 }, -- Enchant Gloves - Arcane Power
				{ 10, 46602 }, -- Enchant Gloves - Nature Power
				{ 11, 36942 }, -- Enchant Weapon - Rift Tear
				{ 12, 57127 }, -- Enchant Boots - Superior Stamina
				{ 13, 57030 }, -- Enchant Bracer - Greater Agility
				{ 14, 57028 }, -- Enchant Bracer - Spell Power
				{ 15, 41758 }, -- Enchanted Gemstone Oil
				{ 16, 57146 }, -- Enchant Bracer - Vampirism
				{ 17, 44 }, -- Enchant Bracer - Agility
				{ 18, 48 }, -- Enchant Boots - Lesser Intellect
				{ 19, 45071 }, -- Enchant 2H Weapon - Minor Intellect
			},
		},
		{
			name = AL["Oil"],
			[NORMAL_DIFF] = {
				{ 1, 25130 }, -- Brilliant Mana Oil
				{ 2, 25129 }, -- Brilliant Wizard Oil
				{ 3, 25128 }, -- Wizard Oil
				{ 4, 41758 }, -- Enchanted Gemstone Oil
				{ 5, 25127 }, -- Lesser Mana Oil
				{ 6, 25126 }, -- Lesser Wizard Oil
				{ 7, 25125 }, -- Minor Mana Oil
				{ 8, 25124 }, -- Minor Wizard Oil
			},
		},
		{
			name = ALIL["Wands"],
			[NORMAL_DIFF] = {
				{ 1, 14810 }, -- Greater Mystic Wand
				{ 2, 14809 }, -- Lesser Mystic Wand
				{ 3, 14807 }, -- Greater Magic Wand
				{ 4, 14293 }, -- Lesser Magic Wand
			},
		},
		{
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1, 22434 }, -- Charged Scale of Onyxia
				{ 2, 57518 }, -- Eternal Dreamstone Shard
				{ 3, 20051 }, -- Runed Arcanite Rod
				{ 4, 15596 }, -- Smoking Heart of the Mountain
				{ 5, 17181 }, -- Enchanted Leather
				{ 6, 17180 }, -- Enchanted Thorium
				{ 7, 13702 }, -- Runed Truesilver Rod
				{ 8, 13628 }, -- Runed Golden Rod
				{ 9, 7795 }, -- Runed Silver Rod
				{ 10, 7421 }, -- Runed Copper Rod
			},
		},
		{
			name = ALIL["Weapon"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 22750 }, -- Enchant  Weapon - Healing Power
				{ 2, 22749 }, -- Enchant  Weapon - Spell Power
				{ 3, 20034 }, -- Enchant Weapon - Crusader
				{ 4, 20032 }, -- Enchant Weapon - Lifestealing
				{ 5, 23804 }, -- Enchant Weapon - Mighty Intellect
				{ 6, 23803 }, -- Enchant Weapon - Mighty Spirit
				{ 7, 20031 }, -- Enchant Weapon - Superior Striking
				{ 8, 20033 }, -- Enchant Weapon - Unholy Weapon
				{ 9, 23800 }, -- Enchant Weapon - Agility
				{ 10, 36942 }, -- Enchant Weapon - Rift Tear
				{ 11, 23799 }, -- Enchant Weapon - Strength
				{ 12, 20029 }, -- Enchant Weapon - Icy Chill
				{ 13, 13898 }, -- Enchant Weapon - Fiery Weapon
				{ 14, 13943 }, -- Enchant Weapon - Greater Striking
				{ 15, 13915 }, -- Enchant Weapon - Demonslaying
				{ 16, 13693 }, -- Enchant Weapon - Striking
				{ 17, 21931 }, -- Enchant Weapon - Winter's Might
				{ 18, 13653 }, -- Enchant Weapon - Lesser Beastslayer
				{ 19, 13655 }, -- Enchant Weapon - Lesser Elemental Slayer
				{ 20, 13503 }, -- Enchant Weapon - Lesser Striking
				{ 21, 7786 }, -- Enchant Weapon - Minor Beastslayer
				{ 22, 7788 }, -- Enchant Weapon - Minor Striking
			},
		},
		{
			name = ALIL["2H Weapon"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 20036 }, -- Enchant 2H Weapon - Major Intellect
				{ 2, 20035 }, -- Enchant 2H Weapon - Major Spirit
				{ 3, 20030 }, -- Enchant 2H Weapon - Superior Impact
				{ 4, 27837 }, -- Enchant 2H Weapon - Agility
				{ 5, 13937 }, -- Enchant 2H Weapon - Greater Impact
				{ 6, 13695 }, -- Enchant 2H Weapon - Impact
				{ 7, 13529 }, -- Enchant 2H Weapon - Lesser Impact
				{ 8, 13380 }, -- Enchant 2H Weapon - Lesser Spirit
				{ 9, 7793 }, -- Enchant 2H Weapon - Lesser Intellect
				{ 10, 7745 }, -- Enchant 2H Weapon - Minor Impact
				{ 11, 45071 }, -- Enchant 2H Weapon - Minor Intellect
			},
		},
		{
			name = ALIL["Cloak"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 25086 }, -- Enchant Cloak - Dodge
				{ 2, 25081 }, -- Enchant Cloak - Greater Fire Resistance
				{ 3, 25082 }, -- Enchant Cloak - Greater Nature Resistance
				{ 4, 25083 }, -- Enchant Cloak - Stealth
				{ 5, 25084 }, -- Enchant Cloak - Subtlety
				{ 6, 57117 }, -- Enchant Cloak - Greater Arcane Resistance
				{ 7, 20015 }, -- Enchant Cloak - Superior Defense
				{ 8, 20014 }, -- Enchant Cloak - Greater Resistance
				{ 9, 13882 }, -- Enchant Cloak - Lesser Agility
				{ 10, 13746 }, -- Enchant Cloak - Greater Defense
				{ 11, 13794 }, -- Enchant Cloak - Resistance
				{ 12, 13657 }, -- Enchant Cloak - Fire Resistance
				{ 13, 13635 }, -- Enchant Cloak - Defense
				{ 14, 13522 }, -- Enchant Cloak - Lesser Shadow Resistance
				{ 15, 7861 }, -- Enchant Cloak - Lesser Fire Resistance
				{ 16, 13421 }, -- Enchant Cloak - Lesser Protection
				{ 17, 13419 }, -- Enchant Cloak - Minor Agility
				{ 18, 7771 }, -- Enchant Cloak - Minor Protection
				{ 19, 7454 }, -- Enchant Cloak - Minor Resistance
			},
		},
		{
			name = ALIL["Chest"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 20025 }, -- Enchant Chest - Greater Stats
				{ 2, 20028 }, -- Enchant Chest - Major Mana
				{ 3, 57119 }, -- Enchant Chest - Mighty Mana
				{ 4, 20026 }, -- Enchant Chest - Major Health
				{ 5, 13941 }, -- Enchant Chest - Stats
				{ 6, 13917 }, -- Enchant Chest - Superior Mana
				{ 7, 13858 }, -- Enchant Chest - Superior Health
				{ 8, 13700 }, -- Enchant Chest - Lesser Stats
				{ 9, 13663 }, -- Enchant Chest - Greater Mana
				{ 10, 13640 }, -- Enchant Chest - Greater Health
				{ 11, 13626 }, -- Enchant Chest - Minor Stats
				{ 12, 13607 }, -- Enchant Chest - Mana
				{ 13, 13538 }, -- Enchant Chest - Lesser Absorption
				{ 14, 7857 }, -- Enchant Chest - Health
				{ 15, 7776 }, -- Enchant Chest - Lesser Mana
				{ 16, 7748 }, -- Enchant Chest - Lesser Health
				{ 17, 7426 }, -- Enchant Chest - Minor Absorption
				{ 18, 7443 }, -- Enchant Chest - Minor Mana
				{ 19, 7420 }, -- Enchant Chest - Minor Health
			},
		},
		{
			name = ALIL["Feet"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 20023 }, -- Enchant Boots - Greater Agility
				{ 2, 56543 }, -- Enchant Boots - Major Intellect
				{ 3, 57142 }, -- Enchant Boots - Greater Spirit
				{ 4, 57148 }, -- Enchant Boots - Vampirism
				{ 5, 57127 }, -- Enchant Boots - Superior Stamina
				{ 6, 20024 }, -- Enchant Boots - Spirit
				{ 7, 20020 }, -- Enchant Boots - Greater Stamina
				{ 8, 13935 }, -- Enchant Boots - Agility
				{ 9, 13890 }, -- Enchant Boots - Minor Speed
				{ 10, 13836 }, -- Enchant Boots - Stamina
				{ 11, 13687 }, -- Enchant Boots - Lesser Spirit
				{ 12, 13644 }, -- Enchant Boots - Lesser Stamina
				{ 13, 13637 }, -- Enchant Boots - Lesser Agility
				{ 14, 48 }, -- Enchant Boots - Lesser Intellect
				{ 15, 7867 }, -- Enchant Boots - Minor Agility
				{ 16, 7863 }, -- Enchant Boots - Minor Stamina
			},
		},
		{
			name = ALIL["Hand"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 25078 }, -- Enchant Gloves - Fire Power
				{ 2, 25074 }, -- Enchant Gloves - Frost Power
				{ 3, 25079 }, -- Enchant Gloves - Healing Power
				{ 4, 46086 }, -- Enchant Gloves - Major Strength
				{ 5, 25073 }, -- Enchant Gloves - Shadow Power
				{ 6, 25080 }, -- Enchant Gloves - Superior Agility
				{ 7, 25072 }, -- Enchant Gloves - Threat
				{ 8, 20013 }, -- Enchant Gloves - Greater Strength
				{ 9, 46601 }, -- Enchant Gloves - Arcane Power
				{ 10, 46602 }, -- Enchant Gloves - Nature Power
				{ 11, 20012 }, -- Enchant Gloves - Greater Agility
				{ 12, 13948 }, -- Enchant Gloves - Minor Haste
				{ 13, 13947 }, -- Enchant Gloves - Riding Skill
				{ 14, 13868 }, -- Enchant Gloves - Advanced Herbalism
				{ 15, 13887 }, -- Enchant Gloves - Strength
				{ 16, 13841 }, -- Enchant Gloves - Advanced Mining
				{ 17, 13815 }, -- Enchant Gloves - Agility
				{ 18, 13698 }, -- Enchant Gloves - Skinning
				{ 19, 13620 }, -- Enchant Gloves - Fishing
				{ 20, 13617 }, -- Enchant Gloves - Herbalism
				{ 21, 13612 }, -- Enchant Gloves - Mining
			},
		},
		{
			name = ALIL["Shield"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 20016 }, -- Enchant Shield - Superior Spirit
				{ 2, 20017 }, -- Enchant Shield - Greater Stamina
				{ 3, 13933 }, -- Enchant Shield - Frost Resistance
				{ 4, 13905 }, -- Enchant Shield - Greater Spirit
				{ 5, 13817 }, -- Enchant Shield - Stamina
				{ 6, 13689 }, -- Enchant Shield - Lesser Block
				{ 7, 13659 }, -- Enchant Shield - Spirit
				{ 8, 13631 }, -- Enchant Shield - Lesser Stamina
				{ 9, 13485 }, -- Enchant Shield - Lesser Spirit
				{ 10, 13464 }, -- Enchant Shield - Lesser Protection
				{ 11, 13378 }, -- Enchant Shield - Minor Stamina
			},
		},
		{
			name = ALIL["Wrist"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 23802 }, -- Enchant Bracer - Healing Power
				{ 2, 20011 }, -- Enchant Bracer - Superior Stamina
				{ 3, 20010 }, -- Enchant Bracer - Superior Strength
				{ 4, 57144 }, -- Enchant Bracer - Greater Deflection
				{ 5, 23801 }, -- Enchant Bracer - Mana Regeneration
				{ 6, 57030 }, -- Enchant Bracer - Greater Agility
				{ 7, 57028 }, -- Enchant Bracer - Spell Power
				{ 8, 20009 }, -- Enchant Bracer - Superior Spirit
				{ 9, 20008 }, -- Enchant Bracer - Greater Intellect
				{ 10, 13945 }, -- Enchant Bracer - Greater Stamina
				{ 11, 13939 }, -- Enchant Bracer - Greater Strength
				{ 12, 13931 }, -- Enchant Bracer - Deflection
				{ 13, 13846 }, -- Enchant Bracer - Greater Spirit
				{ 14, 13822 }, -- Enchant Bracer - Intellect
				{ 15, 57146 }, -- Enchant Bracer - Vampirism
				{ 16, 13661 }, -- Enchant Bracer - Strength
				{ 17, 13646 }, -- Enchant Bracer - Lesser Deflection
				{ 18, 13648 }, -- Enchant Bracer - Stamina
				{ 19, 44 }, -- Enchant Bracer - Agility
				{ 20, 13642 }, -- Enchant Bracer - Spirit
				{ 21, 13622 }, -- Enchant Bracer - Lesser Intellect
				{ 22, 13536 }, -- Enchant Bracer - Lesser Strength
				{ 23, 13501 }, -- Enchant Bracer - Lesser Stamina
				{ 24, 7859 }, -- Enchant Bracer - Lesser Spirit
				{ 25, 7779 }, -- Enchant Bracer - Minor Agility
				{ 26, 7782 }, -- Enchant Bracer - Minor Strength
				{ 27, 7766 }, -- Enchant Bracer - Minor Spirit
				{ 28, 7457 }, -- Enchant Bracer - Minor Stamina
				{ 29, 7428 }, -- Enchant Bracer - Minor Deflect
				{ 30, 7418 }, -- Enchant Bracer - Minor Health
			},
		},
	},
}

data["Engineering"] = {
	name = ALIL["Engineering"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.ENGINEERING_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 32310 }, -- Enchanted Thorium Shells
				{ 2, 36946 }, -- Facetted Crystal Scope
				{ 3, 45481 }, -- Intricate Gyroscope Goggles
				{ 4, 52749 }, -- Giga-Charged Arcane Reflector
				{ 5, 46610 }, -- Battery-Powered Crowd Pummeler
				{ 6, 46608 }, -- Hypertech Battery Pack
				{ 7, 41077 }, -- Precision Jewelry Kit
				{ 8, 41073 }, -- Jewelry Lens
				{ 9, 41075 }, -- Jewelry Scope
				{ 10, 47028 }, -- Portable Wormhole Generator - Orgrimmar
				{ 11, 47027 }, -- Portable Wormhole Generator - Stormwind
				{ 12, 45057 }, -- Unstable Mining Dynamite
			},
		},
		{
			name = AL["Armor"],
			[NORMAL_DIFF] = {
				{ 1, 22797 }, -- Force Reactive Disk
				{ 2, 19819 }, -- Voice Amplification Modulator
				{ 3, 12905 }, -- Gnomish Rocket Boots
				{ 4, 8895 }, -- Goblin Rocket Boots
				{ 5, 12616 }, -- Parachute Cloak
				{ 6, 12903 }, -- Gnomish Harm Prevention Belt
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Head"],
			[NORMAL_DIFF] = {
				{ 1, 24356 }, -- Bloodvine Goggles
				{ 2, 24357 }, -- Bloodvine Lens
				{ 3, 45481 }, -- Intricate Gyroscope Goggles
				{ 4, 19825 }, -- Master Engineer's Goggles
				{ 5, 19794 }, -- Spellpower Goggles Xtreme Plus
				{ 6, 12758 }, -- Goblin Rocket Helmet
				{ 7, 12622 }, -- Green Lens
				{ 8, 12907 }, -- Gnomish Mind Control Cap
				{ 9, 12617 }, -- Deepdive Helmet
				{ 10, 12618 }, -- Rose Colored Goggles
				{ 11, 12615 }, -- Spellpower Goggles Xtreme
				{ 12, 12607 }, -- Catseye Ultra Goggles
				{ 13, 12897 }, -- Gnomish Goggles
				{ 14, 12594 }, -- Fire Goggles
				{ 15, 12718 }, -- Goblin Construction Helmet
				{ 16, 12717 }, -- Goblin Mining Helmet
				{ 17, 3966 }, -- Craftsman's Monocle
				{ 18, 12587 }, -- Bright-Eye Goggles
				{ 19, 3956 }, -- Green Tinted Goggles
				{ 20, 3940 }, -- Shadow Goggles
				{ 21, 3934 }, -- Flying Tiger Goggles
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Trinket"],
			[NORMAL_DIFF] = {
				{ 1, 19830 }, -- Arcanite Dragonling
				{ 2, 23082 }, -- Ultra-Flash Shadow Reflector
				{ 3, 52749 }, -- Giga-Charged Arcane Reflector
				{ 4, 23081 }, -- Hyper-Radiant Flame Reflector
				{ 5, 23486 }, -- Dimensional Ripper - Everlook
				{ 6, 23078 }, -- Goblin Jumper Cables XL
				{ 7, 23079 }, -- Major Recombobulator
				{ 8, 23489 }, -- Ultrasafe Transporter - Gadgetzan
				{ 9, 23077 }, -- Gyrofreeze Ice Reflector
				{ 10, 12624 }, -- Mithril Mechanical Dragonling
				{ 11, 12759 }, -- Gnomish Death Ray
				{ 12, 12908 }, -- Goblin Dragon Gun
				{ 13, 12906 }, -- Gnomish Battle Chicken
				{ 14, 12902 }, -- Gnomish Net-o-Matic Projector
				{ 15, 12755 }, -- Goblin Bomb Dispenser
				{ 16, 12899 }, -- Gnomish Shrink Ray
				{ 17, 3971 }, -- Gnomish Cloaking Device
				{ 18, 3969 }, -- Mechanical Dragonling
				{ 19, 3952 }, -- Minor Recombobulator
				{ 20, 9273 }, -- Goblin Jumper Cables
				{ 21, 9269 }, -- Gnomish Universal Remote
			},
		},
		{
			name = ALIL["Weapon"].." - "..AL["Enhancements"],
			[NORMAL_DIFF] = {
				{ 1, 22793 }, -- Biznicks 247x128 Accurascope
				{ 2, 36946 }, -- Facetted Crystal Scope
				{ 3, 12620 }, -- Sniper Scope
				{ 4, 12597 }, -- Deadly Scope
				{ 5, 3979 }, -- Accurate Scope
				{ 6, 3978 }, -- Standard Scope
				{ 7, 3977 }, -- Crude Scope
			},
		},
		{
			name = AL["Weapons"].." - "..ALIL["Guns"],
			[NORMAL_DIFF] = {
				{ 1, 22795 }, -- Core Marksman Rifle
				{ 2, 19833 }, -- Flawless Arcanite Rifle
				{ 3, 19796 }, -- Dark Iron Rifle
				{ 4, 19792 }, -- Thorium Rifle
				{ 5, 12614 }, -- Mithril Heavy-bore Rifle
				{ 6, 12595 }, -- Mithril Blunderbuss
				{ 7, 3954 }, -- Moonsight Rifle
				{ 8, 3949 }, -- Silver-plated Shotgun
				{ 9, 3939 }, -- Lovingly Crafted Boomstick
				{ 10, 3936 }, -- Deadly Blunderbuss
				{ 11, 3925 }, -- Rough Boomstick
			},
		},
		{
			name = ALIL["Projectile"].." - "..ALIL["Bullet"],
			[NORMAL_DIFF] = {
				{ 1, 32310 }, -- Enchanted Thorium Shells
				{ 2, 19800 }, -- Thorium Shells
				{ 3, 12621 }, -- Mithril Gyro-Shot
				{ 4, 12596 }, -- Hi-Impact Mithril Slugs
				{ 5, 3947 }, -- Crafted Solid Shot
				{ 6, 3930 }, -- Crafted Heavy Shot
				{ 7, 3920 }, -- Crafted Light Shot
			},
		},
		{
			name = ALIL["Parts"],
			[NORMAL_DIFF] = {
				{ 1, 19815 }, -- Delicate Arcanite Converter
				{ 2, 19795 }, -- Thorium Tube
				{ 3, 19791 }, -- Thorium Widget
				{ 4, 23071 }, -- Truesilver Transformer
				{ 5, 19788 }, -- Dense Blasting Powder
				{ 6, 12599 }, -- Mithril Casing
				{ 7, 12591 }, -- Unstable Trigger
				{ 8, 12589 }, -- Mithril Tube
				{ 9, 41077 }, -- Precision Jewelry Kit
				{ 10, 12585 }, -- Solid Blasting Powder
				{ 11, 3961 }, -- Gyrochronatom
				{ 12, 3958 }, -- Iron Strut
				{ 13, 12584 }, -- Gold Power Core
				{ 14, 3953 }, -- Bronze Framework
				{ 15, 41073 }, -- Jewelry Lens
				{ 16, 41075 }, -- Jewelry Scope
				{ 17, 3945 }, -- Heavy Blasting Powder
				{ 18, 3942 }, -- Whirring Bronze Gizmo
				{ 19, 3973 }, -- Silver Contact
				{ 20, 3938 }, -- Bronze Tube
				{ 21, 3926 }, -- Copper Modulator
				{ 22, 3929 }, -- Coarse Blasting Powder
				{ 23, 3924 }, -- Copper Tube
				{ 24, 3922 }, -- Handful of Copper Bolts
				{ 25, 3918 }, -- Rough Blasting Powder
			},
		},
		{
			name = AL["Fireworks"],
			[NORMAL_DIFF] = {
				{ 1, 26443 }, -- Firework Cluster Launcher
				{ 2, 26426 }, -- Large Blue Rocket Cluster
				{ 3, 26427 }, -- Large Green Rocket Cluster
				{ 4, 26428 }, -- Large Red Rocket Cluster
				{ 5, 23507 }, -- Snake Burst Firework
				{ 6, 26442 }, -- Firework Launcher
				{ 7, 26423 }, -- Blue Rocket Cluster
				{ 8, 26424 }, -- Green Rocket Cluster
				{ 9, 26425 }, -- Red Rocket Cluster
				{ 10, 26420 }, -- Large Blue Rocket
				{ 11, 26421 }, -- Large Green Rocket
				{ 12, 26422 }, -- Large Red Rocket
				{ 13, 23067 }, -- Blue Firework
				{ 14, 23068 }, -- Green Firework
				{ 15, 23066 }, -- Red Firework
				{ 16, 26416 }, -- Small Blue Rocket
				{ 17, 26417 }, -- Small Green Rocket
				{ 18, 26418 }, -- Small Red Rocket
			},
		},
		{
			name = ALIL["Explosives"],
			[NORMAL_DIFF] = {
				{ 1, 19831 }, -- Arcane Bomb
				{ 2, 19799 }, -- Dark Iron Bomb
				{ 3, 19790 }, -- Thorium Grenade
				{ 4, 23070 }, -- Dense Dynamite
				{ 5, 12619 }, -- Hi-Explosive Bomb
				{ 6, 12754 }, -- The Big One
				{ 7, 12716 }, -- Goblin Mortar
				{ 8, 3968 }, -- Goblin Land Mine
				{ 9, 12603 }, -- Mithril Frag Bomb
				{ 10, 12760 }, -- Goblin Sapper Charge
				{ 11, 23069 }, -- EZ-Thro Dynamite II
				{ 12, 3967 }, -- Big Iron Bomb
				{ 13, 8243 }, -- Flash Bomb
				{ 14, 3955 }, -- Explosive Sheep
				{ 15, 3962 }, -- Iron Grenade
				{ 16, 12586 }, -- Solid Dynamite
				{ 17, 3950 }, -- Big Bronze Bomb
				{ 18, 3946 }, -- Heavy Dynamite
				{ 19, 3941 }, -- Small Bronze Bomb
				{ 20, 8339 }, -- EZ-Thro Dynamite
				{ 21, 3937 }, -- Large Copper Bomb
				{ 22, 3931 }, -- Coarse Dynamite
				{ 23, 45057 }, -- Unstable Mining Dynamite
				{ 24, 3923 }, -- Rough Copper Bomb
				{ 25, 3919 }, -- Rough Dynamite
			},
		},
		{
			name = AL["Pets"],
			[NORMAL_DIFF] = {
				{ 1, 19793 }, -- Lifelike Mechanical Toad
				{ 2, 15633 }, -- Lil' Smoky
				{ 3, 15628 }, -- Pet Bombling
				{ 4, 3928 }, -- Mechanical Squirrel
			},
		},
		{
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1, 22704 }, -- Field Repair Bot 74A
				{ 2, 26011 }, -- Tranquil Mechanical Yeti
				{ 3, 19814 }, -- Masterwork Target Dummy
				{ 4, 28327 }, -- Steam Tonk Controller
				{ 5, 23096 }, -- Alarm-O-Bot
				{ 6, 23080 }, -- Powerful Seaforium Charge
				{ 7, 19567 }, -- Salt Shaker
				{ 8, 23129 }, -- World Enlarger
				{ 9, 46608 }, -- Hypertech Battery Pack
				{ 10, 12722 }, -- Goblin Radio
				{ 11, 12715 }, -- Goblin Rocket Fuel Recipe
				{ 12, 12895 }, -- Inlaid Mithril Cylinder Plans
				{ 13, 3972 }, -- Large Seaforium Charge
				{ 14, 15255 }, -- Mechanical Repair Kit
				{ 15, 21940 }, -- SnowMaster 9000
				{ 16, 3965 }, -- Advanced Target Dummy
				{ 17, 3960 }, -- Portable Bronze Mortar
				{ 18, 3959 }, -- Discombobulator Ray
				{ 19, 3963 }, -- Compact Harvest Reaper Kit
				{ 20, 12590 }, -- Gyromatic Micro-Adjustor
				{ 21, 3957 }, -- Ice Deflector
				{ 22, 6458 }, -- Ornate Spyglass
				{ 23, 9271 }, -- Aquadynamic Fish Attractor
				{ 24, 3933 }, -- Small Seaforium Charge
				{ 25, 3944 }, -- Flame Deflector
				{ 26, 47028 }, -- Portable Wormhole Generator - Orgrimmar
				{ 27, 47027 }, -- Portable Wormhole Generator - Stormwind
				{ 28, 8334 }, -- Practice Lock
				{ 29, 3932 }, -- Target Dummy
				{ 30, 7430 }, -- Arclight Spanner
			},
		},
		{
			name = AL["Weapons"].." - "..AL["Maces"],
			[NORMAL_DIFF] = {
				{ 1, 46610 }, -- Battery-Powered Crowd Pummeler
			},
		},
	},
}

data["Tailoring"] = {
	name = ALIL["Tailoring"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.TAILORING_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 36913 }, -- Astronomer Raiments 	
				{ 2, 45461 }, -- Dreamthread Bracers
				{ 3, 45463 }, -- Dreamthread Gloves
				{ 4, 45459 }, -- Dreamthread Kilt
				{ 5, 45457 }, -- Dreamthread Mantle
				{ 6, 54011 }, -- Flarecore Boots
				{ 7, 45485 }, -- Gloves of Unwinding Mystery
				{ 8, 36915 }, -- Spellwoven Nobility Drape
				{ 9, 45453 }, -- Dreamthread
				{ 10, 57020 }, -- Dustguider Sash
				{ 11, 46656 }, -- Robe of Sacrifice
				{ 12, 57024 }, -- Windbinder Gloves
				{ 13, 46647 }, -- Pillager's Robe
				{ 14, 46645 }, -- Pillager's Hood
				{ 15, 46650 }, -- Pillager's Pantaloons
				{ 16, 46646 }, -- Pillager's Amice
				{ 17, 46648 }, -- Pillager's Grips
				{ 18, 46649 }, -- Pillager's Shoes
				{ 19, 46634 }, -- Diviner's Robes
				{ 20, 46635 }, -- Diviner's Cowl
				{ 21, 46633 }, -- Diviner's Pantaloons
				{ 22, 46638 }, -- Diviner's Epaulets
				{ 23, 46640 }, -- Augerer's Robe
				{ 24, 46636 }, -- Diviner's Boots
				{ 25, 46637 }, -- Diviner's Mitts
				{ 26, 46639 }, -- Augerer's Hat
				{ 27, 46642 }, -- Augerer's Mantle
				{ 28, 46641 }, -- Augerer's Trousers
				{ 29, 46643 }, -- Augerer's Gloves
				{ 30, 46644 }, -- Augerer's Boots
				{ 101, 83 }, -- Stormreaver Gloves
				{ 102, 45066 }, -- Gloves of Manathirst
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Cloak"],
			[NORMAL_DIFF] = {
				{ 1, 22870 }, -- Cloak of Warding
				{ 2, 28210 }, -- Gaea's Embrace
				{ 3, 28208 }, -- Glacial Cloak
				{ 4, 36915 }, -- Spellwoven Nobility Drape
				{ 5, 18420 }, -- Brightcloth Cloak
				{ 6, 18418 }, -- Cindercloth Cloak
				{ 7, 18422 }, -- Cloak of Fire
				{ 8, 18409 }, -- Runecloth Cloak
				{ 9, 3862 }, -- Icy Cloak
				{ 10, 3861 }, -- Long Silken Cloak
				{ 11, 8789 }, -- Crimson Silk Cloak
				{ 12, 8786 }, -- Azure Silk Cloak
				{ 13, 3844 }, -- Heavy Woolen Cloak
				{ 14, 6521 }, -- Pearl-clasped Cloak
				{ 15, 2402 }, -- Woolen Cape
				{ 16, 2397 }, -- Reinforced Linen Cape
				{ 17, 2387 }, -- Linen Cloak
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Head"],
			[NORMAL_DIFF] = {
				{ 1, 18452 }, -- Mooncloth Circlet
				{ 2, 28481 }, -- Sylvan Crown
				{ 3, 18450 }, -- Wizardweave Turban
				{ 4, 18444 }, -- Runecloth Headband
				{ 5, 18442 }, -- Felcloth Hood
				{ 6, 46645 }, -- Pillager's Hood
				{ 7, 12092 }, -- Dreamweave Circlet
				{ 8, 12086 }, -- Shadoweave Mask
				{ 9, 12081 }, -- Admiral's Hat
				{ 10, 12084 }, -- Red Mageweave Headband
				{ 11, 12083 }, -- Stormcloth Headband
				{ 12, 12072 }, -- Black Mageweave Headband
				{ 13, 46635 }, -- Diviner's Cowl
				{ 14, 46639 }, -- Augerer's Hat
				{ 15, 12059 }, -- White Bandit Mask
				{ 16, 3858 }, -- Shadow Hood
				{ 17, 3857 }, -- Enchanter's Cowl
				{ 18, 8762 }, -- Silk Headband
				{ 19, 8760 }, -- Azure Silk Hood
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Shoulder"],
			[NORMAL_DIFF] = {
				{ 1, 23665 }, -- Argent Shoulders
				{ 2, 45457 }, -- Dreamthread Mantle
				{ 3, 18453 }, -- Felcloth Shoulders
				{ 4, 20848 }, -- Flarecore Mantle
				{ 5, 23663 }, -- Mantle of the Timbermaw
				{ 6, 18448 }, -- Mooncloth Shoulders
				{ 7, 18449 }, -- Runecloth Shoulders
				{ 8, 28482 }, -- Sylvan Shoulders
				{ 9, 46646 }, -- Pillager's Amice
				{ 10, 12087 }, -- Stormcloth Shoulders
				{ 11, 12078 }, -- Red Mageweave Shoulders
				{ 12, 12076 }, -- Shadoweave Shoulders
				{ 13, 12074 }, -- Black Mageweave Shoulders
				{ 14, 46638 }, -- Diviner's Epaulets
				{ 15, 46642 }, -- Augerer's Mantle
				{ 16, 8795 }, -- Azure Shoulders
				{ 17, 8793 }, -- Crimson Silk Shoulders
				{ 18, 8774 }, -- Green Silken Shoulders
				{ 19, 3849 }, -- Reinforced Woolen Shoulders
				{ 20, 3848 }, -- Double-stitched Woolen Shoulders
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Chest"],
			[NORMAL_DIFF] = {
				{ 1, 36913 }, -- Astronomer Raiments 	
				{ 2, 24091 }, -- Bloodvine Vest
				{ 3, 18451 }, -- Felcloth Robe
				{ 4, 23666 }, -- Flarecore Robe
				{ 5, 28207 }, -- Glacial Vest
				{ 6, 22902 }, -- Mooncloth Robe
				{ 7, 18447 }, -- Mooncloth Vest
				{ 8, 18457 }, -- Robe of the Archmage
				{ 9, 18458 }, -- Robe of the Void
				{ 10, 28480 }, -- Sylvan Vest
				{ 11, 18456 }, -- Truefaith Vestments
				{ 12, 18446 }, -- Wizardweave Robe
				{ 13, 46656 }, -- Robe of Sacrifice
				{ 14, 18436 }, -- Robe of Winter Night
				{ 15, 18416 }, -- Ghostweave Vest
				{ 16, 46647 }, -- Pillager's Robe
				{ 17, 18414 }, -- Brightcloth Robe
				{ 18, 18408 }, -- Cindercloth Vest
				{ 19, 18406 }, -- Runecloth Robe
				{ 20, 18407 }, -- Runecloth Tunic
				{ 21, 18404 }, -- Frostweave Robe
				{ 22, 18403 }, -- Frostweave Tunic
				{ 23, 26403 }, -- Festive Red Dress
				{ 24, 26407 }, -- Festive Red Pant Suit
				{ 25, 12093 }, -- Tuxedo Jacket
				{ 26, 12091 }, -- White Wedding Dress
				{ 27, 46634 }, -- Diviner's Robes
				{ 28, 12069 }, -- Cindercloth Robe
				{ 29, 12070 }, -- Dreamweave Vest
				{ 30, 12077 }, -- Simple Black Dress
				{ 101, 12068 }, -- Stormcloth Vest
				{ 102, 46640 }, -- Augerer's Robe
				{ 103, 12056 }, -- Red Mageweave Vest
				{ 104, 12055 }, -- Shadoweave Robe
				{ 105, 12050 }, -- Black Mageweave Robe
				{ 106, 12048 }, -- Black Mageweave Vest
				{ 107, 8802 }, -- Crimson Silk Robe
				{ 108, 8770 }, -- Robe of Power
				{ 109, 8791 }, -- Crimson Silk Vest
				{ 110, 8764 }, -- Earthen Vest
				{ 111, 8784 }, -- Green Silk Armor
				{ 112, 3859 }, -- Azure Silk Vest
				{ 113, 6692 }, -- Robes of Arcana
				{ 114, 6690 }, -- Lesser Wizard's Robe
				{ 115, 7643 }, -- Greater Adept's Robe
				{ 116, 8467 }, -- White Woolen Dress
				{ 117, 2403 }, -- Gray Woolen Robe
				{ 118, 7639 }, -- Blue Overalls
				{ 119, 7636 }, -- Green Woolen Robe
				{ 120, 2399 }, -- Green Woolen Vest
				{ 121, 2395 }, -- Barbaric Linen Vest
				{ 122, 7633 }, -- Blue Linen Robe
				{ 123, 7630 }, -- Blue Linen Vest
				{ 124, 7629 }, -- Red Linen Vest
				{ 125, 2389 }, -- Red Linen Robe
				{ 126, 8465 }, -- Simple Dress
				{ 127, 7623 }, -- Brown Linen Robe
				{ 128, 7624 }, -- White Linen Robe
				{ 129, 2385 }, -- Brown Linen Vest
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Feet"],
			[NORMAL_DIFF] = {
				{ 1, 24093 }, -- Bloodvine Boots
				{ 2, 54011 }, -- Flarecore Boots
				{ 3, 24903 }, -- Runed Stygian Boots
				{ 4, 23664 }, -- Argent Boots
				{ 5, 18437 }, -- Felcloth Boots
				{ 6, 19435 }, -- Mooncloth Boots
				{ 7, 18423 }, -- Runecloth Boots
				{ 8, 46649 }, -- Pillager's Shoes
				{ 9, 12090 }, -- Stormcloth Boots
				{ 10, 12088 }, -- Cindercloth Boots
				{ 11, 12082 }, -- Shadoweave Boots
				{ 12, 12073 }, -- Black Mageweave Boots
				{ 13, 46636 }, -- Diviner's Boots
				{ 14, 46644 }, -- Augerer's Boots
				{ 15, 3860 }, -- Boots of the Enchanter
				{ 16, 8778 }, -- Boots of Darkness
				{ 17, 3856 }, -- Spider Silk Slippers
				{ 18, 3855 }, -- Spidersilk Boots
				{ 19, 3847 }, -- Red Woolen Boots
				{ 20, 2401 }, -- Woolen Boots
				{ 21, 3845 }, -- Soft-soled Linen Boots
				{ 22, 2386 }, -- Linen Boots
				{ 23, 12045 }, -- Simple Linen Boots
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Hand"],
			[NORMAL_DIFF] = {
				{ 1, 45463 }, -- Dreamthread Gloves
				{ 2, 22867 }, -- Felcloth Gloves
				{ 3, 20849 }, -- Flarecore Gloves
				{ 4, 28205 }, -- Glacial Gloves
				{ 5, 18454 }, -- Gloves of Spell Mastery
				{ 6, 45485 }, -- Gloves of Unwinding Mystery
				{ 7, 22868 }, -- Inferno Gloves
				{ 8, 22869 }, -- Mooncloth Gloves
				{ 9, 57024 }, -- Windbinder Gloves
				{ 10, 18417 }, -- Runecloth Gloves
				{ 11, 18415 }, -- Brightcloth Gloves
				{ 12, 18412 }, -- Cindercloth Gloves
				{ 13, 18413 }, -- Ghostweave Gloves
				{ 14, 18411 }, -- Frostweave Gloves
				{ 15, 46648 }, -- Pillager's Grips
				{ 16, 12067 }, -- Dreamweave Gloves
				{ 17, 12066 }, -- Red Mageweave Gloves
				{ 18, 12071 }, -- Shadoweave Gloves
				{ 19, 46637 }, -- Diviner's Mitts
				{ 20, 12063 }, -- Stormcloth Gloves
				{ 21, 12053 }, -- Black Mageweave Gloves
				{ 22, 46643 }, -- Augerer's Gloves
				{ 23, 8804 }, -- Crimson Silk Gloves
				{ 24, 83 }, -- Stormreaver Gloves
				{ 25, 8782 }, -- Truefaith Gloves
				{ 26, 3854 }, -- Azure Silk Gloves
				{ 27, 8780 }, -- Hands of Darkness
				{ 28, 45066 }, -- Gloves of Manathirst
				{ 29, 3852 }, -- Gloves of Meditation
				{ 30, 3868 }, -- Phoenix Gloves
				{ 101, 3843 }, -- Heavy Woolen Gloves
				{ 102, 3840 }, -- Heavy Linen Gloves
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Legs"],
			[NORMAL_DIFF] = {
				{ 1, 24092 }, -- Bloodvine Leggings
				{ 2, 45459 }, -- Dreamthread Kilt
				{ 3, 23667 }, -- Flarecore Leggings
				{ 4, 24901 }, -- Runed Stygian Leggings
				{ 5, 18439 }, -- Brightcloth Pants
				{ 6, 18441 }, -- Ghostweave Pants
				{ 7, 18440 }, -- Mooncloth Leggings
				{ 8, 18438 }, -- Runecloth Pants
				{ 9, 18434 }, -- Cindercloth Pants
				{ 10, 18424 }, -- Frostweave Pants
				{ 11, 18419 }, -- Felcloth Pants
				{ 12, 18421 }, -- Wizardweave Leggings
				{ 13, 46650 }, -- Pillager's Pantaloons
				{ 14, 12089 }, -- Tuxedo Pants
				{ 15, 46633 }, -- Diviner's Pantaloons
				{ 16, 12062 }, -- Stormcloth Pants
				{ 17, 46641 }, -- Augerer's Trousers
				{ 18, 12060 }, -- Red Mageweave Pants
				{ 19, 12052 }, -- Shadoweave Pants
				{ 20, 12049 }, -- Black Mageweave Leggings
				{ 21, 8799 }, -- Crimson Silk Pantaloons
				{ 22, 8758 }, -- Azure Silk Pants
				{ 23, 3851 }, -- Phoenix Pants
				{ 24, 12047 }, -- Colorful Kilt
				{ 25, 3850 }, -- Heavy Woolen Pants
				{ 26, 12046 }, -- Simple Kilt
				{ 27, 3842 }, -- Handstitched Linen Britches
				{ 28, 3914 }, -- Brown Linen Pants
				{ 29, 12044 }, -- Simple Linen Pants
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Body"],
			[NORMAL_DIFF] = {
				{ 1, 12085 }, -- Tuxedo Shirt
				{ 2, 12080 }, -- Pink Mageweave Shirt
				{ 3, 12075 }, -- Lavender Mageweave Shirt
				{ 4, 12064 }, -- Orange Martial Shirt
				{ 5, 12061 }, -- Orange Mageweave Shirt
				{ 6, 3873 }, -- Black Swashbuckler's Shirt
				{ 7, 21945 }, -- Green Holiday Shirt
				{ 8, 3872 }, -- Rich Purple Silk Shirt
				{ 9, 8489 }, -- Red Swashbuckler's Shirt
				{ 10, 3871 }, -- Formal White Shirt
				{ 11, 8483 }, -- White Swashbuckler's Shirt
				{ 12, 3870 }, -- Dark Silk Shirt
				{ 13, 3869 }, -- Bright Yellow Shirt
				{ 14, 7892 }, -- Stylish Blue Shirt
				{ 15, 7893 }, -- Stylish Green Shirt
				{ 16, 3866 }, -- Stylish Red Shirt
				{ 17, 2406 }, -- Gray Woolen Shirt
				{ 18, 2396 }, -- Green Linen Shirt
				{ 19, 2394 }, -- Blue Linen Shirt
				{ 20, 2392 }, -- Red Linen Shirt
				{ 21, 3915 }, -- Brown Linen Shirt
				{ 22, 2393 }, -- White Linen Shirt
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Waist"],
			[NORMAL_DIFF] = {
				{ 1, 22866 }, -- Belt of the Archmage
				{ 2, 24902 }, -- Runed Stygian Belt
				{ 3, 23662 }, -- Wisdom of the Timbermaw
				{ 4, 57020 }, -- Dustguider Sash
				{ 5, 18410 }, -- Ghostweave Belt
				{ 6, 18402 }, -- Runecloth Belt
				{ 7, 3864 }, -- Star Belt
				{ 8, 8797 }, -- Earthen Silk Belt
				{ 9, 3863 }, -- Spider Belt
				{ 10, 8766 }, -- Azure Silk Belt
				{ 11, 8772 }, -- Crimson Silk Belt
				{ 12, 8776 }, -- Linen Belt
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Wrist"],
			[NORMAL_DIFF] = {
				{ 1, 22759 }, -- Flarecore Wraps
				{ 2, 45461 }, -- Dreamthread Bracers
				{ 3, 28209 }, -- Glacial Wrists
				{ 4, 3841 }, -- Green Linen Bracers
			},
		},
		{
			name = ALIL["Bag"],
			[NORMAL_DIFF] = {
				{ 1, 27660 }, -- Big Bag of Enchantment
				{ 2, 18455 }, -- Bottomless Bag
				{ 3, 26087 }, -- Core Felcloth Bag
				{ 4, 18445 }, -- Mooncloth Bag
				{ 5, 27725 }, -- Satchel of Cenarius
				{ 6, 26086 }, -- Felcloth Bag
				{ 7, 27724 }, -- Cenarion Herb Bag
				{ 8, 27659 }, -- Enchanted Runecloth Bag
				{ 9, 18405 }, -- Runecloth Bag
				{ 10, 26085 }, -- Soul Pouch
				{ 11, 12079 }, -- Red Mageweave Bag
				{ 12, 27658 }, -- Enchanted Mageweave Pouch
				{ 13, 12065 }, -- Mageweave Bag
				{ 14, 6695 }, -- Black Silk Pack
				{ 15, 6693 }, -- Green Silk Pack
				{ 16, 3813 }, -- Small Silk Pack
				{ 17, 6688 }, -- Red Woolen Bag
				{ 18, 3758 }, -- Green Woolen Bag
				{ 19, 3757 }, -- Woolen Bag
				{ 20, 6686 }, -- Red Linen Bag
				{ 21, 3755 }, -- Linen Bag
			},
		},
		{
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1, 45453 }, -- Dreamthread
				{ 2, 18560 }, -- Mooncloth
				{ 3, 18401 }, -- Bolt of Runecloth
				{ 4, 3865 }, -- Bolt of Mageweave
				{ 5, 3839 }, -- Bolt of Silk Cloth
				{ 6, 2964 }, -- Bolt of Woolen Cloth
				{ 7, 2963 }, -- Bolt of Linen Cloth
			},
		},
	},
}

data["Leatherworking"] = {
	name = ALIL["Leatherworking"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.LEATHERWORKING_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 57010 }, -- Boots of the Wind
				{ 2, 57008 }, -- Breastplate of the Earth
				{ 3, 57016 }, -- Depthstalker Helmet
				{ 4, 45479 }, -- Dreamhide Belt
				{ 5, 45475 }, -- Dreamhide Bracers
				{ 6, 45477 }, -- Dreamhide Leggings
				{ 7, 45473 }, -- Dreamhide Mantle
				{ 8, 57012 }, -- Earthguard Tunic
				{ 9, 57115 }, -- Enchanted Armor Kit
				{ 10, 57014 }, -- Flamewrath Leggings
				{ 11, 37 }, -- Harness of the High Thane
				{ 12, 45483 }, -- Inscribed Runic Bracers
				{ 13, 57018 }, -- Windwalker Boots
				{ 14, 54013 }, -- Chromatic Leggings
				{ 15, 54007 }, -- Corehound Gloves
				{ 16, 54015 }, -- Molten Leggings
				{ 17, 46653 }, -- Red Dragonscale Leggings
				{ 18, 46654 }, -- Red Dragonscale Shoulders
				{ 19, 46659 }, -- Stormscale Leggings
				{ 20, 54001 }, -- Blue Dragonscale Boots
				{ 21, 45455 }, -- Dreamhide
				{ 22, 57022 }, -- Centaur Battle Harness
				{ 23, 36909 }, -- Essence Infused Leather Gloves
				{ 24, 36753 }, -- Hydracoil Trousers
				{ 25, 36911 }, -- Prismatic Scale Barbute
				{ 26, 46655 }, -- Red Dragonscale Boots
				{ 27, 47035 }, -- Verdant Dreamer's Breastplate
				{ 28, 36757 }, -- Hydracoil Spaulders
				{ 29, 47020 }, -- Primalist's Boots
				{ 30, 47017 }, -- Primalist's Headdress
				{ 101, 47018 }, -- Primalist's Pants
				{ 102, 36755 }, -- Hydracoil Gauntlets
				{ 103, 47015 }, -- Primalist's Gloves
				{ 104, 47016 }, -- Primalist's Shoulders
				{ 105, 47019 }, -- Primalist's Vest
				{ 106, 46695 }, -- Dragonscale Leggings
				{ 107, 46624 }, -- Grifter's Tunic
				{ 108, 46625 }, -- Grifter's Cover
				{ 109, 46623 }, -- Grifter's Leggings
				{ 110, 46662 }, -- Shadowskin Boots
				{ 111, 46622 }, -- Grifter's Belt
				{ 112, 46620 }, -- Grifter's Boots
				{ 113, 46621 }, -- Grifter's Gauntlets
				{ 114, 55 }, -- Dragonmaw Armor Kit
				{ 115, 70 }, -- Dragonmaw Gloves
				{ 116, 34760 }, -- Grimtotem Bracers
				{ 117, 45069 }, -- Lynxstep Boots
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Cloak"],
			[NORMAL_DIFF] = {
				{ 1, 22926 }, -- Chromatic Cloak
				{ 2, 22927 }, -- Hide of the Wild
				{ 3, 19093 }, -- Onyxia Scale Cloak
				{ 4, 22928 }, -- Shifting Cloak
				{ 5, 10574 }, -- Wild Leather Cloak
				{ 6, 10562 }, -- Big Voodoo Cloak
				{ 7, 10550 }, -- Nightscape Cloak
				{ 8, 7153 }, -- Guardian Cloak
				{ 9, 9198 }, -- Frost Leather Cloak
				{ 10, 3760 }, -- Hillman's Cloak
				{ 11, 2168 }, -- Dark Leather Cloak
				{ 12, 9070 }, -- Black Whelp Cloak
				{ 13, 7953 }, -- Deviate Scale Cloak
				{ 14, 2159 }, -- Fine Leather Cloak
				{ 15, 2162 }, -- Embossed Leather Cloak
				{ 16, 9058 }, -- Handstitched Leather Cloak
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Chest"],
			[LEATHER_DIFF] = {
				{ 1, 24124 }, -- Blood Tiger Breastplate
				{ 2, 57008 }, -- Breastplate of the Earth
				{ 3, 57012 }, -- Earthguard Tunic
				{ 4, 19104 }, -- Frostsaber Tunic
				{ 5, 37 }, -- Harness of the High Thane
				{ 6, 19095 }, -- Living Breastplate
				{ 7, 28219 }, -- Polar Tunic
				{ 8, 24121 }, -- Primal Batskin Jerkin
				{ 9, 19102 }, -- Runic Leather Armor
				{ 10, 19098 }, -- Wicked Leather Armor
				{ 11, 19081 }, -- Chimeric Vest
				{ 12, 19086 }, -- Ironfeather Breastplate
				{ 13, 19079 }, -- Stormshroud Armor
				{ 14, 19076 }, -- Volcanic Breastplate
				{ 15, 57022 }, -- Centaur Battle Harness
				{ 16, 47035 }, -- Verdant Dreamer's Breastplate
				{ 17, 19068 }, -- Warbear Harness
				{ 18, 47019 }, -- Primalist's Vest
				{ 19, 10647 }, -- Feathered Breastplate
				{ 20, 10544 }, -- Wild Leather Vest
				{ 21, 10520 }, -- Big Voodoo Robe
				{ 22, 46624 }, -- Grifter's Tunic
				{ 23, 10499 }, -- Nightscape Tunic
				{ 24, 6661 }, -- Barbaric Harness
				{ 25, 9196 }, -- Dusky Leather Armor
				{ 26, 9197 }, -- Green Whelp Armor
				{ 27, 3773 }, -- Guardian Armor
				{ 28, 6704 }, -- Thick Murloc Armor
				{ 29, 4096 }, -- Raptor Hide Harness
				{ 30, 3772 }, -- Green Leather Armor
				{ 101, 2166 }, -- Toughened Leather Armor
				{ 102, 24940 }, -- Black Whelp Tunic
				{ 103, 2169 }, -- Dark Leather Tunic
				{ 104, 3762 }, -- Hillman's Leather Vest
				{ 105, 6703 }, -- Murloc Scale Breastplate
				{ 106, 3761 }, -- Fine Leather Tunic
				{ 107, 8322 }, -- Moonglow Vest
				{ 108, 2163 }, -- White Leather Jerkin
				{ 109, 2160 }, -- Embossed Leather Vest
				{ 110, 7126 }, -- Handstitched Leather Vest
			},
			[MAIL_DIFF] = {
				{ 1, 24703 }, -- Dreamscale Breastplate
				{ 2, 28222 }, -- Icy Scale Breastplate
				{ 3, 19054 }, -- Red Dragonscale Breastplate
				{ 4, 24851 }, -- Sandstalker Breastplate
				{ 5, 24848 }, -- Spitfire Breastplate
				{ 6, 19085 }, -- Black Dragonscale Breastplate
				{ 7, 19077 }, -- Blue Dragonscale Breastplate
				{ 8, 19051 }, -- Heavy Scorpid Vest
				{ 9, 19050 }, -- Green Dragonscale Breastplate
				{ 10, 10650 }, -- Dragonscale Breastplate
				{ 11, 10525 }, -- Tough Scorpid Breastplate
				{ 12, 10511 }, -- Turtle Scale Breastplate
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Feet"],
			[LEATHER_DIFF] = {
				{ 1, 57010 }, -- Boots of the Wind
				{ 2, 28473 }, -- Bramblewood Boots
				{ 3, 22922 }, -- Mongoose Boots
				{ 4, 57018 }, -- Windwalker Boots
				{ 5, 20853 }, -- Corehound Boots
				{ 6, 23705 }, -- Dawn Treaders
				{ 7, 19063 }, -- Chimeric Boots
				{ 8, 19066 }, -- Frostsaber Boots
				{ 9, 47020 }, -- Primalist's Boots
				{ 10, 10566 }, -- Wild Leather Boots
				{ 11, 10558 }, -- Nightscape Boots
				{ 12, 46662 }, -- Shadowskin Boots
				{ 13, 9207 }, -- Dusky Boots
				{ 14, 9208 }, -- Swift Boots
				{ 15, 46620 }, -- Grifter's Boots
				{ 16, 2167 }, -- Dark Leather Boots
				{ 17, 2158 }, -- Fine Leather Boots
				{ 18, 45069 }, -- Lynxstep Boots
				{ 19, 2161 }, -- Embossed Leather Boots
				{ 20, 2149 }, -- Handstitched Leather Boots
			},
			[MAIL_DIFF] = {
				{ 1, 20855 }, -- Black Dragonscale Boots
				{ 2, 54001 }, -- Blue Dragonscale Boots
				{ 3, 46655 }, -- Red Dragonscale Boots
				{ 4, 10554 }, -- Tough Scorpid Boots
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Hand"],
			[LEATHER_DIFF] = {
				{ 1, 28220 }, -- Polar Gloves
				{ 2, 24122 }, -- Primal Batskin Gloves
				{ 3, 26279 }, -- Stormshroud Gloves
				{ 4, 23704 }, -- Timbermaw Brawlers
				{ 5, 54007 }, -- Corehound Gloves
				{ 6, 19087 }, -- Frostsaber Gloves
				{ 7, 19084 }, -- Devilsaur Gauntlets
				{ 8, 36909 }, -- Essence Infused Leather Gloves
				{ 9, 19055 }, -- Runic Leather Gauntlets
				{ 10, 19053 }, -- Chimeric Gloves
				{ 11, 36755 }, -- Hydracoil Gauntlets
				{ 12, 47015 }, -- Primalist's Gloves
				{ 13, 19049 }, -- Wicked Leather Gauntlets
				{ 14, 10630 }, -- Gauntlets of the Sea
				{ 15, 46621 }, -- Grifter's Gauntlets
				{ 16, 21943 }, -- Gloves of the Greatfather
				{ 17, 7156 }, -- Guardian Gloves
				{ 18, 22711 }, -- Shadowskin Gloves
				{ 19, 3771 }, -- Barbaric Gloves
				{ 20, 70 }, -- Dragonmaw Gloves
				{ 21, 9149 }, -- Heavy Earthen Gloves
				{ 22, 3764 }, -- Hillman's Leather Gloves
				{ 23, 9148 }, -- Pilferer's Gloves
				{ 24, 9146 }, -- Herbalist's Gloves
				{ 25, 3770 }, -- Toughened Leather Gloves
				{ 26, 3765 }, -- Dark Leather Gloves
				{ 27, 9145 }, -- Fletcher's Gloves
				{ 28, 9074 }, -- Nimble Leather Gloves
				{ 29, 9072 }, -- Red Whelp Gloves
				{ 30, 7954 }, -- Deviate Scale Gloves
				{ 101, 2164 }, -- Fine Leather Gloves
				{ 102, 3756 }, -- Embossed Leather Gloves
			},
			[MAIL_DIFF] = {
				{ 1, 23708 }, -- Chromatic Gauntlets
				{ 2, 28223 }, -- Icy Scale Gauntlets
				{ 3, 24850 }, -- Sandstalker Gauntlets
				{ 4, 24847 }, -- Spitfire Gauntlets
				{ 5, 24655 }, -- Green Dragonscale Gauntlets
				{ 6, 19064 }, -- Heavy Scorpid Gauntlets
				{ 7, 10619 }, -- Dragonscale Gauntlets
				{ 8, 10542 }, -- Tough Scorpid Gloves
				{ 9, 10509 }, -- Turtle Scale Gloves
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Head"],
			[LEATHER_DIFF] = {
				{ 1, 28472 }, -- Bramblewood Helm
				{ 2, 57016 }, -- Depthstalker Helmet
				{ 3, 20854 }, -- Molten Helm
				{ 4, 19082 }, -- Runic Leather Headband
				{ 5, 19071 }, -- Wicked Leather Headband
				{ 6, 47017 }, -- Primalist's Headdress
				{ 7, 10632 }, -- Helm of Fire
				{ 8, 10546 }, -- Wild Leather Helmet
				{ 9, 10621 }, -- Wolfshead Helm
				{ 10, 10531 }, -- Big Voodoo Mask
				{ 11, 46625 }, -- Grifter's Cover
				{ 12, 10507 }, -- Nightscape Headband
				{ 13, 10490 }, -- Comfortable Leather Hat
			},
			[MAIL_DIFF] = {
				{ 1, 19088 }, -- Heavy Scorpid Helm
				{ 2, 36911 }, -- Prismatic Scale Barbute
				{ 3, 10570 }, -- Tough Scorpid Helm
				{ 4, 10552 }, -- Turtle Scale Helm
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Legs"],
			[LEATHER_DIFF] = {
				{ 1, 19097 }, -- Devilsaur Leggings
				{ 2, 45477 }, -- Dreamhide Leggings
				{ 3, 57014 }, -- Flamewrath Leggings
				{ 4, 19091 }, -- Runic Leather Pants
				{ 5, 54015 }, -- Molten Leggings
				{ 6, 19083 }, -- Wicked Leather Pants
				{ 7, 19074 }, -- Frostsaber Leggings
				{ 8, 19078 }, -- Living Leggings
				{ 9, 19080 }, -- Warbear Woolies
				{ 10, 19073 }, -- Chimeric Leggings
				{ 11, 36753 }, -- Hydracoil Trousers
				{ 12, 19067 }, -- Stormshroud Pants
				{ 13, 47018 }, -- Primalist's Pants
				{ 14, 19059 }, -- Volcanic Leggings
				{ 15, 10572 }, -- Wild Leather Leggings
				{ 16, 10560 }, -- Big Voodoo Pants
				{ 17, 10548 }, -- Nightscape Pants
				{ 18, 46623 }, -- Grifter's Leggings
				{ 19, 7149 }, -- Barbaric Leggings
				{ 20, 9195 }, -- Dusky Leather Leggings
				{ 21, 7147 }, -- Guardian Pants
				{ 22, 7135 }, -- Dark Leather Pants
				{ 23, 7133 }, -- Fine Leather Pants
				{ 24, 9068 }, -- Light Leather Pants
				{ 25, 3759 }, -- Embossed Leather Pants
				{ 26, 9064 }, -- Rugged Leather Pants
				{ 27, 2153 }, -- Handstitched Leather Pants
			},
			[MAIL_DIFF] = {
				{ 1, 19107 }, -- Black Dragonscale Leggings
				{ 2, 24654 }, -- Blue Dragonscale Leggings
				{ 3, 54013 }, -- Chromatic Leggings
				{ 4, 46653 }, -- Red Dragonscale Leggings
				{ 5, 46659 }, -- Stormscale Leggings
				{ 6, 19075 }, -- Heavy Scorpid Leggings
				{ 7, 19060 }, -- Green Dragonscale Leggings
				{ 8, 10568 }, -- Tough Scorpid Leggings
				{ 9, 10556 }, -- Turtle Scale Leggings
				{ 10, 46695 }, -- Dragonscale Leggings
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Shoulder"],
			[LEATHER_DIFF] = {
				{ 1, 24125 }, -- Blood Tiger Shoulders
				{ 2, 45473 }, -- Dreamhide Mantle
				{ 3, 23706 }, -- Golden Mantle of the Dawn
				{ 4, 19103 }, -- Runic Leather Shoulders
				{ 5, 19101 }, -- Volcanic Shoulders
				{ 6, 19090 }, -- Stormshroud Shoulders
				{ 7, 36757 }, -- Hydracoil Spaulders
				{ 8, 19062 }, -- Ironfeather Shoulders
				{ 9, 19061 }, -- Living Shoulders
				{ 10, 47016 }, -- Primalist's Shoulders
				{ 11, 10529 }, -- Wild Leather Shoulders
				{ 12, 10516 }, -- Nightscape Shoulders
				{ 13, 7151 }, -- Barbaric Shoulders
				{ 14, 3769 }, -- Dark Leather Shoulders
				{ 15, 9147 }, -- Earthen Leather Shoulders
				{ 16, 3768 }, -- Hillman's Shoulders
			},
			[MAIL_DIFF] = {
				{ 1, 19094 }, -- Black Dragonscale Shoulders
				{ 2, 19100 }, -- Heavy Scorpid Shoulders
				{ 3, 19089 }, -- Blue Dragonscale Shoulders
				{ 4, 46654 }, -- Red Dragonscale Shoulders
				{ 5, 10564 }, -- Tough Scorpid Shoulders
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Waist"],
			[LEATHER_DIFF] = {
				{ 1, 28474 }, -- Bramblewood Belt
				{ 2, 23709 }, -- Corehound Belt
				{ 3, 45479 }, -- Dreamhide Belt
				{ 4, 22921 }, -- Girdle of Insight
				{ 5, 23707 }, -- Lava Belt
				{ 6, 23710 }, -- Molten Belt
				{ 7, 19092 }, -- Wicked Leather Belt
				{ 8, 23703 }, -- Might of the Timbermaw
				{ 9, 19072 }, -- Runic Leather Belt
				{ 10, 3779 }, -- Barbaric Belt
				{ 11, 9206 }, -- Dusky Belt
				{ 12, 46622 }, -- Grifter's Belt
				{ 13, 3778 }, -- Gem-studded Leather Belt
				{ 14, 3775 }, -- Guardian Belt
				{ 15, 4097 }, -- Raptor Hide Belt
				{ 16, 3774 }, -- Green Leather Belt
				{ 17, 3766 }, -- Dark Leather Belt
				{ 18, 3767 }, -- Hillman's Belt
				{ 19, 7955 }, -- Deviate Scale Belt
				{ 20, 6702 }, -- Murloc Scale Belt
				{ 21, 3763 }, -- Fine Leather Belt
				{ 22, 3753 }, -- Handstitched Leather Belt
			},
			[MAIL_DIFF] = {
				{ 1, 19070 }, -- Heavy Scorpid Belt
			},
		},
		{
			name = AL["Armor"].." - "..ALIL["Wrist"],
			[LEATHER_DIFF] = {
				{ 1, 45475 }, -- Dreamhide Bracers
				{ 2, 45483 }, -- Inscribed Runic Bracers
				{ 3, 28221 }, -- Polar Bracers
				{ 4, 24123 }, -- Primal Batskin Bracers
				{ 5, 19065 }, -- Runic Leather Bracers
				{ 6, 19052 }, -- Wicked Leather Bracers
				{ 7, 3777 }, -- Guardian Leather Bracers
				{ 8, 9202 }, -- Green Whelp Bracers
				{ 9, 6705 }, -- Murloc Scale Bracers
				{ 10, 9201 }, -- Dusky Bracers
				{ 11, 3776 }, -- Green Leather Bracers
				{ 12, 23399 }, -- Barbaric Bracers
				{ 13, 34760 }, -- Grimtotem Bracers
				{ 14, 9065 }, -- Light Leather Bracers
				{ 15, 9059 }, -- Handstitched Leather Bracers
			},
			[MAIL_DIFF] = {
				{ 1, 28224 }, -- Icy Scale Bracers
				{ 2, 24849 }, -- Sandstalker Bracers
				{ 3, 24846 }, -- Spitfire Bracers
				{ 4, 22923 }, -- Swift Flight Bracers
				{ 5, 19048 }, -- Heavy Scorpid Bracers
				{ 6, 10533 }, -- Tough Scorpid Bracers
				{ 7, 10518 }, -- Turtle Scale Bracers
			},
		},
		{
			name = ALIL["Bag"],
			[NORMAL_DIFF] = {
				{ 1, 14930 }, -- Quickdraw Quiver
				{ 2, 14932 }, -- Thick Leather Ammo Pouch
				{ 3, 9194 }, -- Heavy Leather Ammo Pouch
				{ 4, 9193 }, -- Heavy Quiver
				{ 5, 5244 }, -- Kodo Hide Bag
				{ 6, 9060 }, -- Light Leather Quiver
				{ 7, 9062 }, -- Small Leather Ammo Pouch
			},
		},
		{
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1, 22727 }, -- Core Armor Kit
				{ 2, 57115 }, -- Enchanted Armor Kit
				{ 3, 45455 }, -- Dreamhide
				{ 4, 19047 }, -- Cured Rugged Hide
				{ 5, 19058 }, -- Rugged Armor Kit
				{ 6, 22331 }, -- Rugged Leather
				{ 7, 10487 }, -- Thick Armor Kit
				{ 8, 10482 }, -- Cured Thick Hide
				{ 9, 20650 }, -- Thick Leather
				{ 10, 55 }, -- Dragonmaw Armor Kit
				{ 11, 3780 }, -- Heavy Armor Kit
				{ 12, 3818 }, -- Cured Heavy Hide
				{ 13, 20649 }, -- Heavy Leather
				{ 14, 23190 }, -- Heavy Leather Ball
				{ 15, 3817 }, -- Cured Medium Hide
				{ 16, 2165 }, -- Medium Armor Kit
				{ 17, 20648 }, -- Medium Leather
				{ 18, 3816 }, -- Cured Light Hide
				{ 19, 2152 }, -- Light Armor Kit
				{ 20, 2881 }, -- Light Leather
				{ 21, 19566 }, -- 
			},
		},
	},
}

data["Jewelcrafting"] = {
	name = ALIL["Jewelcrafting"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	items = {
		{
			name = ALIL["Gems"],
			[NORMAL_DIFF] = {
				{ 1, 41821 }, -- Gorgeous Mountain Gemstone
				{ 2, 36591 }, -- Crystalized Topaz
				{ 3, 41768 }, -- Resilient Arcane Gemstone
				{ 4, 41764 }, -- Resurged Topaz Gemstone
				{ 5, 41619 }, -- Stunning Imperial Gemstone
				{ 6, 41615 }, -- Arcane Emerald Gemstone
				{ 7, 41613 }, -- Flawless Black Gemstone
				{ 8, 41643 }, -- Glittering Sapphire Gemstone
				{ 9, 41609 }, -- Azerothian Ruby Gemstone
				{ 10, 41617 }, -- Tempered Azerothian Gemstone
				{ 11, 41625 }, -- Beautiful Diamond Gemstone
				{ 12, 41641 }, -- Unstable Arcane Gemstone
				{ 13, 41762 }, -- Dreary Opal Gemstone
				{ 14, 41611 }, -- Gloomy Diamond Gemstone
				{ 15, 41621 }, -- Enchanted Emerald Gemstone
				{ 16, 41637 }, -- Elegant Emerald Gemstone
				{ 17, 41639 }, -- Shining Sapphire Gemstone
				{ 18, 41635 }, -- Brilliant Opal Gemstone
				{ 19, 41633 }, -- Burning Star Gemstone
				{ 20, 41605 }, -- Glowing Ruby Gemstone
				{ 21, 41631 }, -- Illuminated Gemstone
				{ 22, 41603 }, -- Radiant Ember Gemstone
				{ 23, 41601 }, -- Sharpened Citrine Gemstone
				{ 24, 104 }, -- Ancient Dwarven Gemstone
				{ 25, 41629 }, -- Gleaming Jade Gemstone
				{ 26, 41623 }, -- Pure Shining Moonstone
				{ 27, 41627 }, -- Pristine Crystal Gemstone
				{ 28, 41607 }, -- Shimmering Aqua Gemstone
				{ 29, 41760 }, -- Graceful Agate Gemstone
			},
		},
		{
			name = ALIL["Finger"],
			[NORMAL_DIFF] = {
				{ 1, 41269 }, -- Encrusted Gemstone Ring
				{ 2, 41267 }, -- Ruby Ring of Ruin
				{ 3, 41702 }, -- Blackwing Signet of Command
				{ 4, 41788 }, -- Blazefury Circlet
				{ 5, 41712 }, -- Dark Iron Signet Ring
				{ 6, 41710 }, -- Deep Sapphire Circlet
				{ 7, 41253 }, -- Emerald Monarch's Glow
				{ 8, 41708 }, -- Opalstone Circle
				{ 9, 41790 }, -- Ring of Unleashed Potential
				{ 10, 41255 }, -- Sapphire Luminescence
				{ 11, 41696 }, -- Shimmering Diamond Band
				{ 12, 41317 }, -- Twilight Opal Cascade
				{ 13, 41303 }, -- Massive Jewel Circlet
				{ 14, 41782 }, -- Golden Runed Ring
				{ 15, 41780 }, -- Stormcloud Signet
				{ 16, 41309 }, -- Stellar Ruby Ring
				{ 17, 41350 }, -- Cinderfall Band
				{ 18, 41354 }, -- Skyfire Jewel
				{ 19, 41093 }, -- Radiant Thorium Twilight
				{ 20, 41251 }, -- Blue Starfire
				{ 21, 41784 }, -- Mana Binding Signet
				{ 22, 41265 }, -- Starry Thorium Band
				{ 23, 41085 }, -- Emberstone Studded Ring
				{ 24, 41245 }, -- Runed Truesilver Ring
				{ 25, 41554 }, -- Golden Jade Ring
				{ 26, 41239 }, -- Greater Binding Signet
				{ 27, 41541 }, -- Dazzling Aquamarine Loop
				{ 28, 41579 }, -- Marine's Demise
				{ 29, 41225 }, -- Ironbloom Ring
				{ 30, 41221 }, -- Ironsun Citrine Ring
				{ 101, 41574 }, -- Ogre Bone Band
				{ 102, 41591 }, -- Specter's Shade Ring
				{ 103, 41211 }, -- Jade Harmony Circlet
				{ 104, 41263 }, -- Ocean's Gaze
				{ 105, 41329 }, -- Ring of The Turtle
				{ 106, 41572 }, -- Centaur Hoof Circlet
				{ 107, 41207 }, -- Quartz Halo
				{ 108, 41570 }, -- Harpy Talon Ring
				{ 109, 41071 }, -- Ring of Purified Silver
				{ 110, 41568 }, -- Dazzling Moonstone Band
				{ 111, 41061 }, -- Binding Signet
				{ 112, 41776 }, -- Ring of Midnight
				{ 113, 41051 }, -- Shadowgem Band
				{ 114, 41047 }, -- Earthrock Loop
				{ 115, 41566 }, -- Ocean's Wrath
				{ 116, 41564 }, -- Shadowfall Jewel
				{ 117, 41041 }, -- Shimmering Bronze Ring
				{ 118, 41562 }, -- The King's Conviction
				{ 119, 41560 }, -- Ebon Ring
				{ 120, 41027 }, -- Topaz Studded Ring
				{ 121, 41247 }, -- Small Pearl Ring
				{ 122, 41025 }, -- Softglow Ring
				{ 123, 41019 }, -- Amber Ring
				{ 124, 41021 }, -- Azure Ring
				{ 125, 41013 }, -- Lesser Fortification Ring
				{ 126, 41231 }, -- Minor Trollblood Ring
				{ 127, 41015 }, -- Tigercrest Ring
				{ 128, 41577 }, -- Malachite Ring
				{ 129, 41007 }, -- Inlaid Copper Ring
				{ 130, 41005 }, -- Sturdy Copper Ring
				{ 201, 41003 }, -- Malachite Ring
				{ 202, 30221 }, -- Mood Ring
				{ 203, 41001 }, -- Bright Copper Ring
				{ 204, 41249 }, -- Bulky Copper Ring
			},
		},
		{
			name = ALIL["Neck"],
			[NORMAL_DIFF] = {
				{ 1, 41704 }, -- Talisman of Hinderance
				{ 2, 41105 }, -- Pendant of Arcane Radiance
				{ 3, 41722 }, -- Pendant of Instability
				{ 4, 41279 }, -- Voidheart Charm
				{ 5, 41315 }, -- Moonlit Charm
				{ 6, 41774 }, -- Spellweaver Pendant
				{ 7, 41089 }, -- Mithril Blackstone Necklace
				{ 8, 41273 }, -- Prism Amulet
				{ 9, 41281 }, -- Runebound Amulet
				{ 10, 41546 }, -- Alluring Citrine Choker
				{ 11, 41277 }, -- Starforge Amulet
				{ 12, 41235 }, -- Aquamarine Pendant
				{ 13, 41223 }, -- Shimmering Gold Necklace
				{ 14, 41556 }, -- Delicate Mithril Amulet
				{ 15, 41217 }, -- Powerful Citrine Pendant
				{ 16, 93 }, -- Refined Dwarven Necklace
				{ 17, 41331 }, -- Gem Encrusted Choker
				{ 18, 41333 }, -- Goldcrest Amulet
				{ 19, 41283 }, -- Astral Amulet
				{ 20, 41275 }, -- Gemmed Citrine Pendant
				{ 21, 41327 }, -- Gleaming Silver Necklace
				{ 22, 34758 }, -- Kodoheart Necklace
				{ 23, 41055 }, -- Pendant of Midnight
				{ 24, 41325 }, -- Medallion of Flame
				{ 25, 41323 }, -- Talisman of Stone
				{ 26, 41035 }, -- Amberstone Pendant
				{ 27, 41037 }, -- Deepmist Choker
				{ 28, 41321 }, -- Gleaming Chain
				{ 29, 41033 }, -- Lavish Gemmed Necklace
				{ 30, 41023 }, -- Bright Copper Necklace
			},
		},
		{
			name = ALIL["Trinket"],
			[NORMAL_DIFF] = {
				{ 1, 41796 }, -- Grail of Forgotten Memories
				{ 2, 41798 }, -- Guardbreaker Charm
				{ 3, 41287 }, -- Stormcloud Sigil
				{ 4, 41099 }, -- Quicksilver Whirl
				{ 5, 41724 }, -- Ornament of Restraint
				{ 6, 41243 }, -- Emberstone Idol
				{ 7, 41754 }, -- Smoldering Brooch
				{ 8, 41756 }, -- Vitriol Brooch
				{ 9, 41589 }, -- Crystal Earring
				{ 10, 41750 }, -- Facetted Moonstone Brooch
				{ 11, 41285 }, -- Shimmering Moonstone Tablet
				{ 12, 41215 }, -- The Golden Goblet
				{ 13, 41752 }, -- Obsidian Brooch
				{ 14, 41341 }, -- Eternal Jade Crown
				{ 15, 41748 }, -- Totem of Self Preservation
				{ 16, 41069 }, -- Silver Medallion
				{ 17, 41746 }, -- Shadowforged Eye
			},
		},
		{
			name = ALIL["Head"],
			[NORMAL_DIFF] = {
				{ 1, 41698 }, -- Crown of Molten Ascension
				{ 2, 41806 }, -- Crown of the Illustrious Queen
				{ 3, 41706 }, -- Mastercrafted Diamond Crown
				{ 4, 41103 }, -- Ethereal Frostspark Crown
				{ 5, 41716 }, -- Crown of Elegance
				{ 6, 41261 }, -- Sunburst Tiara
				{ 7, 41786 }, -- Ornate Mithril Crown
				{ 8, 41744 }, -- Bloodfire Circlet
				{ 9, 41213 }, -- Goldenshade Quartz Crown
				{ 10, 41742 }, -- Venomspire Diadem
				{ 11, 41339 }, -- Circlet of Dampening
				{ 12, 41057 }, -- Agatestone Crown
				{ 13, 41740 }, -- Mistwood Tiara
			},
		},
		{
			name = ALIL["Wrist"],
			[NORMAL_DIFF] = {
				{ 1, 41808 }, -- Mastercrafted Diamond Bangles
				{ 2, 41804 }, -- Bindings of Luminance
				{ 3, 41700 }, -- Embergem Cuffs
				{ 4, 41778 }, -- Stormcloud Shackles
				{ 5, 41101 }, -- Crystalweft Bracers
				{ 6, 41714 }, -- Opal Guided Bangles
				{ 7, 41348 }, -- Crystalfire Armlets
				{ 8, 41311 }, -- Stellar Gemguards
				{ 9, 41718 }, -- Ornate Mithril Bracelets
				{ 10, 41548 }, -- Elaborate Golden Bracelets
				{ 11, 41730 }, -- Monastery Emberbrace
				{ 12, 41728 }, -- Blackrock Ironclamps
				{ 13, 41587 }, -- Gloomweed Bindings
				{ 14, 41205 }, -- Goldfire Crystal Bracelet
				{ 15, 41063 }, -- Enchanted Bracelets
				{ 16, 41337 }, -- Dawnbright Cuffs
				{ 17, 41726 }, -- Hydrathorn Bracers
				{ 18, 41049 }, -- Bronze Cuffed Bangles
				{ 19, 41335 }, -- Shining Copper Cuffs
				{ 20, 41011 }, -- Encrusted Copper Bangle
				{ 21, 29732 }, -- Copper Bangle
			},
		},
		{
			name = ALIL["Holdable"],
			[NORMAL_DIFF] = {
				{ 1, 41792 }, -- Empowered Domination Rod
				{ 2, 41794 }, -- Orb of Clairvoyance
				{ 3, 41095 }, -- Glyph Codex
				{ 4, 41356 }, -- Gemstone Compendium
				{ 5, 41305 }, -- Golden Scepter of Authority
				{ 6, 41307 }, -- Gemkeeper's Folio
				{ 7, 41558 }, -- Draenethyst Baton
				{ 8, 41550 }, -- Heart of the Sea
				{ 9, 41227 }, -- Ornate Mithril Scepter
				{ 10, 41738 }, -- Marine Root
				{ 11, 41736 }, -- Netherbane Rod
				{ 12, 41734 }, -- Fangclaw Relic
				{ 13, 41053 }, -- Bronze Scepter
				{ 14, 41043 }, -- Amber Orb
				{ 15, 41732 }, -- Shadowmoon Orb
			},
		},
		{
			name = ALIL["Staves"],
			[NORMAL_DIFF] = {
				{ 1, 36905 }, -- Grandstaff of the Shen'dralar Elder
				{ 2, 41800 }, -- Rudeus' Focusing Cane
				{ 3, 41802 }, -- Spire of Channeled Power
				{ 4, 41259 }, -- Arcanum Baton
				{ 5, 41313 }, -- Garnet Guardian Staff
				{ 6, 41097 }, -- Spellweaver Rod
				{ 7, 41720 }, -- Regal Twilight Staff
				{ 8, 41352 }, -- Opaline Illuminator
				{ 9, 41241 }, -- Royal Gemstone Staff
				{ 10, 41552 }, -- Staff of Gallitrea
				{ 11, 41585 }, -- Sphinx's Wisdom Staff
				{ 12, 41209 }, -- Staff of Blossomed Jade
				{ 13, 41583 }, -- Farraki Ceremony Totem
				{ 14, 41059 }, -- Moonlight Staff
				{ 15, 41045 }, -- Encrusted Bronze Staff
				{ 16, 41581 }, -- Serpent's Coil Staff
				{ 17, 41017 }, -- Small Pearlstone Staff
				{ 18, 41009 }, -- Copper Staff
			},
		},
		{
			name = AL["Materials"],
			[NORMAL_DIFF] = {
				{ 1, 41271 }, -- Pure Gold Ring
				{ 2, 41091 }, -- Dense Gritted Paper
				{ 3, 41087 }, -- Rough Thorium Ring
				{ 4, 41770 }, -- Dense Gemstone Cluster
				{ 5, 41233 }, -- Rough Truesilver Ring
				{ 6, 41237 }, -- Solid Gemstone Cluster
				{ 7, 41229 }, -- Solid Gritted Paper
				{ 8, 41219 }, -- Rough Mithril Ring
				{ 9, 41083 }, -- Rough Gold Ring
				{ 10, 41081 }, -- Rough Iron Ring
				{ 11, 41203 }, -- Heavy Gemstone Cluster
				{ 12, 41201 }, -- Heavy Gritted Paper
				{ 13, 41065 }, -- Coarse Gemstone Cluster
				{ 14, 41067 }, -- Rough Silver Ring
				{ 15, 41039 }, -- Rough Bronze Ring
				{ 16, 41029 }, -- Coarse Gritted Paper
				{ 17, 41031 }, -- Rough Gemstone Cluster
				{ 18, 29730 }, -- Rough Copper Ring
				{ 19, 29728 }, -- Rough Gritted Paper
			},
		},
	},
}

data["Cooldowns"] = {
	name = AL["Cooldowns & Transmutes"],
	ContentType = PROF_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	items = {
		{
			name = AL["Transmutes"],
			[NORMAL_DIFF] = {
				{ 1, 17187 }, -- Transmute: Arcanite (48h CD)
				{ 3, 11479 }, -- Transmute: Iron to Gold (24h CD)
				{ 4, 11480 }, -- Transmute: Mithril to Truesilver (48h CD)
				{ 6, 17559 }, -- Transmute: Air to Fire (24h CD)
				{ 7, 17560 }, -- Transmute: Fire to Earth (24h CD)
				{ 8, 17561 }, -- Transmute: Earth to Water (24h CD)
				{ 9, 17562 }, -- Transmute: Water to Air (24h CD)
				{ 10, 17563 }, -- Transmute: Undeath to Water (24h CD)
				{ 11, 17564 }, -- Transmute: Water to Undeath (24h CD)
				{ 12, 17565 }, -- Transmute: Life to Earth (24h CD)
				{ 13, 17566 }, -- Transmute: Earth to Life (24h CD)
				{ 16, 25146 }, -- Transmute: Elemental Fire (10m CD)
				{ 17, 57555 }, -- Transmute: Elemental Earth (10m CD, OctoWoW)
				{ 18, 57557 }, -- Transmute: Elemental Water (10m CD, OctoWoW)
				{ 20, 11459 }, -- Philosophers' Stone (Tool)
				{ 21, 17632 }, -- Alchemist's Stone (Tool)
			},
		},
		{
			name = AL["Cooldowns & Tools"],
			[NORMAL_DIFF] = {
				{ 1, 19566 }, -- Refined Deeprock Salt (Salt Shaker, 3d CD)
				{ 2, 19047 }, -- Cured Rugged Hide (uses Refined Deeprock Salt)
				{ 3, 19567 }, -- Salt Shaker (Engineering tool for Leatherworking)
				{ 5, 18560 }, -- Mooncloth (Tailoring, 4d CD at Moonwell)
				{ 7, 21940 }, -- SnowMaster 9000 (Engineering, 24h CD)
				{ 16, 57518 }, -- Eternal Dreamstone Shard (Enchanting, 3d CD, OctoWoW)
				{ 17, 22430 }, -- Refined Scale of Onyxia (Alchemy, 2h CD)
				{ 18, 46072 }, -- Traveler's Tent (Survival, 2h CD, OctoWoW)
				{ 19, 46073 }, -- Fishing Boat (Survival, 1h CD, OctoWoW)
			},
		},
	},
}

data["Mining"] = {
	name = ALIL["Mining"],
	ContentType = PROF_GATH_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.MINING_LINK,
	items = {
		{
			name = AL["Smelting"],
			[NORMAL_DIFF] = {
				{ 1, 45451 }, -- Smelt Dreamsteel
				{ 2, 22967 }, -- Smelt Elementium
				{ 3, 16153 }, -- Smelt Thorium
				{ 4, 14891 }, -- Smelt Dark Iron
				{ 5, 10098 }, -- Smelt Truesilver
				{ 6, 10097 }, -- Smelt Mithril
				{ 7, 3308 }, -- Smelt Gold
				{ 8, 3569 }, -- Smelt Steel
				{ 9, 3307 }, -- Smelt Iron
				{ 10, 2658 }, -- Smelt Silver
				{ 11, 2659 }, -- Smelt Bronze
				{ 12, 3304 }, -- Smelt Tin
				{ 13, 2657 }, -- Smelt Copper
			},
		},
	},
}

data["Herbalism"] = {
	name = ALIL["Herbalism"],
	ContentType = PROF_GATH_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	CorrespondingFields = private.HERBALISM_LINK,
	items = {
		{
			name = AL["Artisan"],
			[NORMAL_DIFF] = {
				{ 1, 13467 }, -- Icecap
				{ 2, 13466 }, -- Plaguebloom
				{ 3, 13465 }, -- Mountain Silversage
				{ 4, 13463 }, -- Dreamfoil
				{ 5, 13464 }, -- Golden Sansam
				{ 6, 8846 }, -- Gromsblood
				{ 7, 8845 }, -- Ghost Mushroom
				{ 8, 8839 }, -- Blindweed
				{ 9, 8838 }, -- Sungrass
				{ 16, 13468 }, -- Black Lotus
				{ 18, 19727 }, -- Blood Scythe
				{ 19, 19726 }, -- Bloodvine
			},
		},
		{
			name = AL["Expert"],
			[NORMAL_DIFF] = {
				{ 1, 8836 }, -- Arthas' Tears
				{ 2, 8831, 8153 }, -- Purple Lotus (Wildvine)
				{ 3, 4625 }, -- Firebloom
				{ 4, 3819 }, -- Wintersbite
				{ 5, 3358 }, -- Khadgar's Whisker
				{ 6, 3821 }, -- Goldthorn
				{ 7, 3818 }, -- Fadeleaf
			},
		},
		{
			name = AL["Journeyman"],
			[NORMAL_DIFF] = {
				{ 1, 3357 }, -- Liferoot
				{ 2, 3356 }, -- Kingsblood
				{ 3, 3369 }, -- Grave Moss
				{ 4, 3355 }, -- Wild Steelbloom
				{ 5, 2453 }, -- Bruiseweed
				{ 6, 3820 }, -- Stranglekelp
			},
		},
		{
			name = AL["Apprentice"],
			[NORMAL_DIFF] = {
				{ 1, 2450, 2452 }, -- Briarthorn (Swiftthistle)
				{ 2, 785, 2452 }, -- Mageroyal (Swiftthistle)
				{ 3, 2449 }, -- Earthroot
				{ 4, 765 }, -- Silverleaf
				{ 5, 2447 }, -- Peacebloom
			},
		},
	},
}

data["Cooking"] = {
	name = ALIL["Cooking"],
	ContentType = PROF_SEC_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.COOKING_LINK,
	items = {
		{
			name = AL["OctoWoW Recipes"],
			IgnoreAsSource = true,
			[NORMAL_DIFF] = {
				{ 1, 49551 }, -- Empowering Herbal Salad
				{ 2, 46085 }, -- Gurubashi Gumbo
				{ 3, 45006 }, -- Delicious Pizza
				{ 4, 32313 }, -- Squid Eel Skewer
				{ 5, 57049 }, -- Danonzo's Tel'Abim Delight
				{ 6, 57051 }, -- Danonzo's Tel'Abim Medley
				{ 7, 57047 }, -- Danonzo's Tel'Abim Surprise
				{ 8, 45625 }, -- Le Fishe Au Chocolat
				{ 9, 1207 }, -- Fried Strider with a Side of Berries
				{ 10, 45627 }, -- Gilneas Hot Stew
				{ 11, 58044 }, -- Ambersap Glazed Boar Ribs
				{ 12, 58046 }, -- Crawford Apple Tarte
				{ 13, 45054 }, -- Maritime Gumbo
			},
		},
		{
			name = ALIL["Stamina"],
			[NORMAL_DIFF] = {
				{ 1, 25659 }, -- Dirge's Kickin' Chimaerok Chops
				{ 2, 45006 }, -- Delicious Pizza
				{ 3, 18246 }, -- Mightfish Steak
				{ 4, 18239 }, -- Cooked Glossy Mightfish
			},
		},
		{
			name = ALIL["Intellect"],
			[NORMAL_DIFF] = {
				{ 1, 22761 }, -- Runn Tum Tuber Surprise
			},
		},
		{
			name = ALIL["Agility"],
			[NORMAL_DIFF] = {
				{ 1, 32313 }, -- Squid Eel Skewer
				{ 2, 18240 }, -- Grilled Squid
			},
		},
		{
			name = ALIL["Strength"],
			[NORMAL_DIFF] = {
				{ 1, 24801 }, -- Smoked Desert Dumplings
			},
		},
		{
			name = ALIL["Spirit"],
			[NORMAL_DIFF] = {
				{ 1, 18242 }, -- Hot Smoked Bass
			},
		},
		{
			name = ALIL["Spell Power"],
			[NORMAL_DIFF] = {
				{ 1, 57049 }, -- Danonzo's Tel'Abim Delight
				{ 2, 45627 }, -- Gilneas Hot Stew
			},
		},
		{
			name = ALIL["Bonus Healing"],
			[NORMAL_DIFF] = {
				{ 1, 49551 }, -- Empowering Herbal Salad
			},
		},
		{
			name = ALIL["Haste"],
			[NORMAL_DIFF] = {
				{ 1, 57051 }, -- Danonzo's Tel'Abim Medley
			},
		},
		{
			name = ALIL["Ranged Attack Power"],
			[NORMAL_DIFF] = {
				{ 1, 57047 }, -- Danonzo's Tel'Abim Surprise
			},
		},
		{
			name = ALIL["Defense"],
			[NORMAL_DIFF] = {
				{ 1, 46085 }, -- Gurubashi Gumbo
				{ 2, 45625 }, -- Le Fishe Au Chocolat
			},
		},
		{
			name = ALIL["Stamina"].." + "..ALIL["Spirit"],
			[NORMAL_DIFF] = {
				{ 1, 1207 }, -- Fried Strider with a Side of Berries
				{ 2, 15933 }, -- Monster Omelet
				{ 3, 15915 }, -- Spiced Chili Crab
				{ 4, 22480 }, -- Tender Wolf Steak
				{ 5, 15910 }, -- Heavy Kodo Stew
				{ 6, 21175 }, -- Spider Sausage
				{ 7, 58044 }, -- Ambersap Glazed Boar Ribs
				{ 8, 4094 }, -- Barbecued Buzzard Wing
				{ 9, 15863 }, -- Carrion Surprise
				{ 10, 58046 }, -- Crawford Apple Tarte
				{ 11, 7213 }, -- Giant Clam Scorcho
				{ 12, 15856 }, -- Hot Wolf Ribs
				{ 13, 15861 }, -- Jungle Stew
				{ 14, 15865 }, -- Mystery Stew
				{ 15, 15855 }, -- Roast Raptor
				{ 16, 3400 }, -- Soothing Turtle Bisque
				{ 17, 3399 }, -- Tasty Lion Steak
				{ 18, 3398 }, -- Hot Lion Chops
				{ 19, 3376 }, -- Curiously Tasty Omelet
				{ 20, 6500 }, -- Goblin Deviled Clams
				{ 21, 15853 }, -- Lean Wolf Steak
				{ 22, 3373 }, -- Crocolisk Gumbo
				{ 23, 24418 }, -- Heavy Crocolisk Stew
				{ 24, 3397 }, -- Big Bear Steak
				{ 25, 3377 }, -- Gooey Spider Cake
				{ 26, 6419 }, -- Lean Venison
				{ 27, 6418 }, -- Crispy Lizard Tail
				{ 28, 2549 }, -- Seasoned Wolf Kabob
				{ 29, 2547 }, -- Redridge Goulash
				{ 30, 3372 }, -- Murloc Fin Soup
				{ 101, 3370 }, -- Crocolisk Steak
				{ 102, 2546 }, -- Dry Pork Ribs
				{ 103, 2544 }, -- Crab Cake
				{ 104, 3371 }, -- Blood Sausage
				{ 105, 6499 }, -- Boiled Clams
				{ 106, 2541 }, -- Coyote Steak
				{ 107, 6415 }, -- Fillet of Frenzy
				{ 108, 2542 }, -- Goretusk Liver Pie
				{ 109, 6416 }, -- Strider Stew
				{ 110, 21144 }, -- Egg Nog
				{ 111, 45054 }, -- Maritime Gumbo
				{ 112, 6414 }, -- Roasted Kodo Meat
				{ 113, 2795 }, -- Beer Basted Boar Ribs
				{ 114, 6412 }, -- Kaldorei Spider Kabob
				{ 115, 2539 }, -- Spiced Wolf Meat
				{ 116, 15935 }, -- Crispy Bat Wing
				{ 117, 21143 }, -- Gingerbread Cookie
				{ 118, 8604 }, -- Herb Baked Egg
			},
		},
		{
			name = ALIL["Mana Per 5 Sec."],
			[NORMAL_DIFF] = {
				{ 1, 18243 }, -- Nightfin Soup
				{ 2, 25954 }, -- Sagefish Delight
				{ 3, 25704 }, -- Smoked Sagefish
			},
		},
		{
			name = ALIL["Health Per 5 Sec."],
			[NORMAL_DIFF] = {
				{ 1, 18244 }, -- Poached Sunscale Salmon
			},
		},
		{
			name = ALIL["Food"],
			[NORMAL_DIFF] = {
				{ 1, 18247 }, -- Baked Salmon
				{ 2, 18245 }, -- Lobster Stew
				{ 3, 18241 }, -- Filet of Redgill
				{ 4, 18238 }, -- Spotted Yellowtail
				{ 5, 20626 }, -- Undermine Clam Chowder
				{ 6, 20916 }, -- Mithril Headed Trout
				{ 7, 7828 }, -- Rockscale Cod
				{ 8, 7755 }, -- Bristle Whisker Catfish
				{ 9, 6501 }, -- Clam Chowder
				{ 10, 6417 }, -- Dig Rat Stew
				{ 11, 2548 }, -- Succulent Pork Ribs
				{ 12, 2545 }, -- Cooked Crab Claw
				{ 13, 2543 }, -- Westfall Stew
				{ 14, 7754 }, -- Loch Frenzy Delight
				{ 15, 7753 }, -- Longjaw Mud Snapper
				{ 16, 7827 }, -- Rainbow Fin Albacore
				{ 17, 8607 }, -- Smoked Bear Meat
				{ 18, 6413 }, -- Scorpid Surprise
				{ 19, 7751 }, -- Brilliant Smallfish
				{ 20, 2538 }, -- Charred Wolf Meat
				{ 21, 2540 }, -- Roasted Boar Meat
				{ 22, 7752 }, -- Slitherskin Mackerel
			},
		},
		{
			name = AL["Special"],
			[NORMAL_DIFF] = {
				{ 1, 15906 }, -- Dragonbreath Chili
				{ 2, 13028 }, -- Goldthorn Tea
				{ 3, 8238 }, -- Savory Deviate Delight
				{ 4, 9513 }, -- Thistle Tea
			},
		},
	},
}

data["FirstAid"] = {
	name = ALIL["First Aid"],
	ContentType = PROF_SEC_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.FIRSTAID_LINK,
	items = {
		{
			name = ALIL["First Aid"],
			[NORMAL_DIFF] = {
				{ 1, 23787 }, -- Powerful Anti-Venom
				{ 2, 18630 }, -- Heavy Runecloth Bandage
				{ 3, 10844 }, -- Powerful Smelling Salts
				{ 4, 18629 }, -- Runecloth Bandage
				{ 5, 10841 }, -- Heavy Mageweave Bandage
				{ 6, 10840 }, -- Mageweave Bandage
				{ 7, 7929 }, -- Heavy Silk Bandage
				{ 8, 7928 }, -- Silk Bandage
				{ 9, 7935 }, -- Strong Anti-Venom
				{ 10, 3278 }, -- Heavy Wool Bandage
				{ 11, 7934 }, -- Anti-Venom
				{ 12, 3277 }, -- Wool Bandage
				{ 13, 3276 }, -- Heavy Linen Bandage
				{ 14, 3275 }, -- Linen Bandage
			},
		},
	},
}

data["Fishing"] = {
	name = ALIL["Fishing"],
	ContentType = PROF_SEC_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	CorrespondingFields = private.FISHING_LINK,
	items = {
		{
			name = ALIL["Fishing"],
			[NORMAL_DIFF] = {
				{ 1, 6533 }, --  Aquadynamic Fish Attractor
				{ 2, 6532 }, --  Bright Baubles
				{ 3, 7307 }, --  Flesh Eating Worm
				{ 4, 6811 }, --  Aquadynamic Fish Lens
				{ 5, 6530 }, --  Nightcrawlers
				{ 16, 19971 }, -- High Test Eternium Fishing Line
				{ 29, 16082 }, -- Artisan Fishing - The Way of the Lure
				{ 30, 16083 }, -- Expert Fishing - The Bass and You
				{ 17, 133 }, -- Savory Fishing Lure
				{ 18, 145 }, -- Premium Fishing Lure
				{ 19, 114 }, -- Simple Fishing Lure
				{ 20, 125 }, -- Spicy Fishing Lure
				{ 21, 42329 }, -- Blackmouth Fishing Trap
				{ 22, 42330 }, -- Firefin Fishing Trap
				{ 23, 42331 }, -- Stonescale Fishing Trap
			},
		},
		{
			name = ALIL["Fishing Pole"],
			[NORMAL_DIFF] = {
				{ 1, 19970 }, -- Arcanite Fishing Pole
				{ 2, 19022 }, -- Nat Pagle's Extreme Angler FC-5000
				{ 3, 6367 }, -- Big Iron Fishing Pole
				{ 4, 6366 }, -- Darkwood Fishing Pole
				{ 5, 6365 }, -- Strong Fishing Pole
				{ 6, 12225 }, -- Blump Family Fishing Pole
				{ 7, 6256 }, -- Fishing Pole
				{ 16, 42123 }, -- Mastercraft Fishing Rod
				{ 17, 42110 }, -- Reinforced Fishing Rod
				{ 18, 42105 }, -- Reliable Fishing Rod
				{ 19, 42096 }, -- Crude Fishing Rod
				{ 20, 7010 }, -- Driftwood Fishing Pole
				{ 21, 84507 }, -- Barkskin Fisher
				{ 22, 910010 }, -- Smite's Mighty Fishing Pole
			},
		},
		{
			name = AL["Fishes"],
			[NORMAL_DIFF] = {
				{ 1, 13888 }, -- Darkclaw Lobster
				{ 2, 13890 }, -- Plated Armorfish
				{ 3, 13889 }, -- Raw Whitescale Salmon
				{ 4, 13754 }, -- Raw Glossy Mightfish
				{ 5, 13759 }, -- Raw Nightfin Snapper
				{ 6, 13758 }, -- Raw Redgill
				{ 7, 4603 }, -- Raw Spotted Yellowtail
				{ 8, 13756 }, -- Raw Summer Bass
				{ 9, 13760 }, -- Raw Sunscale Salmon
				{ 10, 7974 }, -- Zesty Clam Meat
				{ 11, 21153 }, -- Raw Greater Sagefish
				{ 12, 8365 }, -- Raw Mithril Head Trout
				{ 13, 6362 }, -- Raw Rockscale Cod
				{ 14, 6308 }, -- Raw Bristle Whisker Catfish
				{ 15, 21071 }, -- Raw Sagefish
				{ 16, 6317 }, -- Raw Loch Frenzy
				{ 17, 6289 }, -- Raw Longjaw Mud Snapper
				{ 18, 6361 }, -- Raw Rainbow Fin Albacore
				{ 19, 6291 }, -- Raw Brilliant Smallfish
				{ 20, 6303 }, -- Raw Slitherskin Mackerel
			},
		},
	},
}

data["Survival"] = {
	name = AL["Survival & Gardening"],
	ContentType = PROF_SEC_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	items = {
		{
			name = AL["Remedies & Rations"],
			[NORMAL_DIFF] = {
				{ 1, 30063 }, -- Major Healing Salve
				{ 2, 36808 }, -- Stabilizing Healing Salve
				{ 3, 36805 }, -- Aromatic Berries
				{ 4, 36804 }, -- Spiced Berries 
				{ 5, 36795 }, -- Nutritious Rations
				{ 6, 30027 }, -- Superior Healing Salve
				{ 7, 36747 }, -- Jungle Remedy
				{ 8, 36860 }, -- Potent Healing Salve
				{ 9, 36844 }, -- Healing Salve
				{ 10, 47105 }, -- Liferoot Healing Brew
				{ 11, 36774 }, -- Weak Healing Salve
			},
		},
		{
			name = AL["Camp & Gardening"],
			[NORMAL_DIFF] = {
				{ 1, 46073 }, -- Fishing Boat
				{ 2, 46074 }, -- Simple Wooden Planter
				{ 3, 46072 }, -- Traveler's Tent
			},
		},
		{
			name = AL["Fishing Gear"],
			[NORMAL_DIFF] = {
				{ 1, 30045 }, -- Mastercraft Fishing Rod
				{ 2, 30086 }, -- Stonescale Fishing Trap
				{ 3, 36809 }, -- Premium Fishing Lure
				{ 4, 30029 }, -- Savory Fishing Lure
				{ 5, 30084 }, -- Firefin Fishing Trap
				{ 6, 30010 }, -- Reinforced Fishing Rod
				{ 7, 36861 }, -- Spicy Fishing Lure
				{ 8, 36854 }, -- Reliable Fishing Rod
				{ 9, 30071 }, -- Blackmouth Fishing Trap
				{ 10, 36843 }, -- Simple Fishing Lure
				{ 11, 36787 }, -- Crude Fishing Rod
				{ 12, 47103 }, -- Driftwood Fishing Pole
			},
		},
		{
			name = AL["Traps & Utilities"],
			[NORMAL_DIFF] = {
				{ 1, 36807 }, -- Emergency Parachute
				{ 2, 36806 }, -- Advanced Camouflage
				{ 3, 46068 }, -- Cleaning Cloth
				{ 4, 30078 }, -- Snap Trap
				{ 5, 30004 }, -- Slowing Bolas
				{ 6, 36855 }, -- Throwable Net
				{ 7, 36771 }, -- Simple Slingshot
			},
		},
		{
			name = AL["Tools & Lanterns"],
			[NORMAL_DIFF] = {
				{ 1, 36751 }, -- Prospector’s Magnifying Lens
				{ 2, 36749 }, -- Spirited Precision Sickle
				{ 3, 30069 }, -- Oil-Powered Cooker
				{ 4, 46077 }, -- Repaired Electro-Lantern
				{ 5, 30017 }, -- Sharpened Herb Sickle
				{ 6, 46075 }, -- Iron Lantern
				{ 7, 36857 }, -- Treasure Compass
				{ 8, 36770 }, -- Copper Lantern
				{ 9, 46064 }, -- Dim Torch
			},
		},
		{
			name = AL["Weapons"],
			[NORMAL_DIFF] = {
				{ 1, 30039 }, -- Razor-sharp Skinning Knife
				{ 2, 30037 }, -- Thorium Spear
				{ 3, 30033 }, -- Heavy Duty Machete
				{ 4, 30035 }, -- Thorium Edged Machete
				{ 5, 36803 }, -- Warped Recurve Bow
				{ 6, 36798 }, -- Hiking Staff
				{ 7, 36799 }, -- Tree Hatchet
				{ 8, 36797 }, -- Vine Cutter
				{ 9, 30024 }, -- Sleek Pinewood Bow
				{ 10, 30006 }, -- Edged Machete
				{ 11, 30008 }, -- Iron Spear
				{ 12, 36853 }, -- Sturdy Blade
				{ 13, 36851 }, -- Sturdy Cane
				{ 14, 36852 }, -- Sturdy Knife
				{ 15, 36847 }, -- Gardening Pitchfork
				{ 16, 36842 }, -- Oakwood Bow
				{ 17, 36789 }, -- Gardening Broom
				{ 18, 36788 }, -- Hunting Spear
				{ 19, 36785 }, -- Makeshift Knife
				{ 20, 47101 }, -- Survivalist's Skinning Knife
				{ 21, 36768 }, -- Crude Hatchet
				{ 22, 36769 }, -- Crude Hunting Bow
				{ 23, 36767 }, -- Crude Machete
				{ 24, 36766 }, -- Crude Walking Stick
			},
		},
		{
			name = ALIL["Arrow"],
			[NORMAL_DIFF] = {
				{ 1, 30067 }, -- Starfeather Arrows
				{ 2, 30031 }, -- Smooth Ironfeather Arrows
				{ 3, 36796 }, -- Shade Wood Arrows
				{ 4, 36858 }, -- Bright Wood Arrows
			},
		},
		{
			name = AL["Armor"],
			[NORMAL_DIFF] = {
				{ 1, 36801 }, -- Sunshade Hat
				{ 2, 30022 }, -- Lined Wintercloak
				{ 3, 30013 }, -- Water Trudgers
				{ 4, 36856 }, -- Hat of the Junior Chef
				{ 5, 36848 }, -- Murloc Scale Coat
				{ 6, 46066 }, -- Murloc's Flippers
				{ 7, 36786 }, -- Gardening Gloves
			},
		},
		{
			name = ALIL["Bag"],
			[NORMAL_DIFF] = {
				{ 1, 30057 }, -- Cooling Rations Bag
				{ 2, 30065 }, -- Fisherman's Backpack
				{ 3, 30052 }, -- Herbalist’s Knapsack
				{ 4, 30054 }, -- Skinner’s Carryall
				{ 5, 30050 }, -- Miner’s Rucksack
				{ 6, 36802 }, -- Thick Rations Bag
				{ 7, 36859 }, -- Studded Rations Bag
				{ 8, 30073 }, -- Rugged Mining Sack
				{ 9, 36846 }, -- Skinner’s Pack
				{ 10, 36845 }, -- Fishing Bag
				{ 11, 36773 }, -- Makeshift Rations Bag
				{ 12, 36772 }, -- Simple Herbalist’s Backpack
			},
		},
		{
			name = AL["Materials"],
			[NORMAL_DIFF] = {
				{ 1, 30042 }, -- Bundle of Star Wood Sticks
				{ 2, 36800 }, -- Bundle of Tropical Sticks
				{ 3, 30015 }, -- Bundle of Shade Wood Sticks
				{ 4, 36849 }, -- Bundle of Bright Wood Sticks
				{ 5, 36850 }, -- Sturdy Net
				{ 6, 36765 }, -- Bundle of Simple Sticks
			},
		},
	},
}

data["RoguePoisons"] = {
	name = format("|c%s%s|r", RAID_CLASS_COLORS["ROGUE"].colorStr, ALIL["ROGUE"]),
	ContentType = PROF_CLASS_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = PROF_ITTYPE,
	CorrespondingFields = private.ROGUE_POISONS_LINK,
	items = {
		{
			name = ALIL["Poisons"],
			[NORMAL_DIFF] = {
				{ 1, 11343 }, -- Instant Poison VI
				{ 2, 11342 }, -- Instant Poison V
				{ 3, 11341 }, -- Instant Poison IV
				{ 4, 8691 }, -- Instant Poison III
				{ 5, 8687 }, -- Instant Poison II
				{ 6, 8681 }, -- Instant Poison
				{ 8, 13230 }, -- Wound Poison IV
				{ 9, 13229 }, -- Wound Poison III
				{ 10, 13228 }, -- Wound Poison II
				{ 11, 13220 }, -- Wound Poison
				{ 13, 3421 }, -- Crippling Poison II
				{ 14, 3420 }, -- Crippling Poison
				{ 16, 25347 }, -- Deadly Poison V
				{ 17, 11358 }, -- Deadly Poison IV
				{ 18, 11357 }, -- Deadly Poison III
				{ 19, 2837 }, -- Deadly Poison II
				{ 20, 2835 }, -- Deadly Poison
				{ 22, 11400 }, -- Mind-numbing Poison III
				{ 23, 8694 }, -- Mind-numbing Poison II
				{ 24, 5763 }, -- Mind-numbing Poison
				{ 26, 6510 }, -- Blinding Powder
			},
		},
		{
			name = AL["OctoWoW Poisons"],
			[NORMAL_DIFF] = {
				{ 1, 52576 }, -- Corrosive Poison II
				{ 2, 51924 }, -- Corrosive Poison
				{ 4, 45882 }, -- Dissolvent Poison II
				{ 5, 45878 }, -- Dissolvent Poison
				{ 7, 45611 }, -- Agitating Poison
			},
		},
	},
}
