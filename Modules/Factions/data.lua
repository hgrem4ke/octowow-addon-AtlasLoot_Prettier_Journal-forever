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
local addonname = "AtlasLootJournal_Factions"
local AtlasLoot = _G.AtlasLootJournal
local data = AtlasLoot.ItemDB:Add(addonname, 1, 1)

local AL = AtlasLoot.Locales
local ALIL = AtlasLoot.IngameLocales

local NORMAL_DIFF = data:AddDifficulty(AL["Normal"], "n", 1, nil, true)
local ALLIANCE_DIFF
local HORDE_DIFF
local LOAD_DIFF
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

local QUEST_EXTRA_ITTYPE = data:AddExtraItemTableType("Quest")
local PRICE_EXTRA_ITTYPE = data:AddExtraItemTableType("Price")
local SET_EXTRA_ITTYPE = data:AddExtraItemTableType("Set")

local FACTIONS_CONTENT = data:AddContentType(AL["Factions"], ATLASLOOTJOURNAL_FACTION_COLOR)
local OCTO_CONTENT = data:AddContentType(AL["OctoWoW factions"], { 0.18, 0.60, 0.58, 1 })
local CITY_CONTENT = data:AddContentType(AL["Capitals"], { 0.20, 0.30, 0.55, 1 })
local FACTIONS2_CONTENT = data:AddContentType(AL["Secondary factions"], { 0.1, 0.3, 0.1, 1 })

--[[
0 - Unknown
1 - Hated
2 - Hostile
3 - Unfriendly
4 - Neutral
5 - Friendly
6 - Honored
7 - Revered
8 - Exalted
]]                                                                                          --

local AD_INSIGNIA_FORMAT_BLUE, AD_INSIGNIA_FORMAT_EPIC = "|cff0070dd%d|r", "|cffa335ee%d|r" -- format(AD_INSIGNIA_FORMAT, 30)
data["ArgentDawn"] = {
	FactionID = 529,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{
			-- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f529rep8" },
				{ 2, 18182 }, -- Chromatic Mantle of the Dawn
				{ 4, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 5, 58231 }, -- Penchant of Humility
				{ 6, 33235 }, -- Libram of the Radiant Dawn
				{ 7, 58233 }, -- Bulwark of Holy Resolve
				{ 8, 58232 }, -- Demonbane
				{ 9, 22692 }, -- Pattern: Polar Tunic
				{ 10, 22696 }, -- Pattern: Icy Scale Breastplate
				{ 11, 22703 }, -- Plans: Icebane Breastplate
				{ 17, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_EPIC, 27), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_EPIC, 27) }, -- Insignia of the Dawn / Crusade
				{ 18, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_BLUE, 6), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_BLUE, 6) }, -- Insignia of the Dawn / Crusade
			},
		},
		{
			-- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f529rep7" },
				{ 2, 13810 }, -- Blessed Sunfruit
				{ 3, 13813 }, -- Blessed Sunfruit Juice
				{ 5, 19217 }, -- Pattern: Argent Shoulders
				{ 6, 19329 }, -- Pattern: Golden Mantle of the Dawn
				{ 7, 19205 }, -- Plans: Gloves of the Dawn
				{ 8, 19447 }, -- Formula: Enchant Bracer - Healing
				{ 10, 18171 }, -- Arcane Mantle of the Dawn
				{ 11, 18169 }, -- Flame Mantle of the Dawn
				{ 12, 18170 }, -- Frost Mantle of the Dawn
				{ 13, 18172 }, -- Nature Mantle of the Dawn
				{ 14, 18173 }, -- Shadow Mantle of the Dawn
				{ 17, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_EPIC, 45), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_EPIC, 45) }, -- Insignia of the Dawn / Crusade
				{ 18, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_BLUE, 7), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_BLUE, 7) }, -- Insignia of the Dawn / Crusade
				{ 101, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 102, 58229 }, -- Hierophant Gloves
				{ 103, 58230 }, -- Plaguewalker Boots
				{ 104, 58228 }, -- Leggings of the Redeemer
				{ 105, 22684 }, -- Pattern: Glacial Gloves
				{ 106, 22685 }, -- Pattern: Glacial Cloak
				{ 107, 22686 }, -- Pattern: Glacial Vest
				{ 108, 22687 }, -- Pattern: Glacial Wrists
				{ 109, 22694 }, -- Pattern: Polar Gloves
				{ 110, 22695 }, -- Pattern: Polar Bracers
				{ 111, 22697 }, -- Pattern: Icy Scale Gauntlets
				{ 112, 22698 }, -- Pattern: Icy Scale Bracers
				{ 113, 22704 }, -- Plans: Icebane Gauntlets
				{ 114, 22705 }, -- Plans: Icebane Bracers
			},
		},
		{
			-- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f529rep6" },
				{ 2, 19216 }, -- Pattern: Argent Boots
				{ 3, 19328 }, -- Pattern: Dawn Treaders
				{ 4, 19203 }, -- Plans: Girdle of the Dawn
				{ 5, 19442 }, -- Formula: Powerful Anti-Venom
				{ 6, 19446 }, -- Formula: Enchant Bracer - Mana Regeneration
				{ 7, 13482 }, -- Recipe: Transmute Air to Fire
				{ 9, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 10, 58226 }, -- Cowl of Resolve
				{ 11, 58227 }, -- Band of Vitality
				{ 12, 58225 }, -- Blade of Purity
				{ 13, 1164 }, -- Sam's Tome
				{ 14, 70216 }, -- Plans: Orb of Clairvoyance
				{ 15, 22014 }, -- Hallowed Brazier
				{ 17, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_EPIC, 75), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_EPIC, 75) }, -- Insignia of the Dawn / Crusade
				{ 18, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_BLUE, 20), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_BLUE, 20) }, -- Insignia of the Dawn / Crusade
			},
		},
		{
			-- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f529rep5" },
				{ 2, 13724 }, -- Enriched Manna Biscuit
				{ 17, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_EPIC, 110), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_EPIC, 110) }, -- Insignia of the Dawn / Crusade
				{ 18, 22523, 22524, [ATLASLOOTJOURNAL_IT_AMOUNT1] = format(AD_INSIGNIA_FORMAT_BLUE, 30), [ATLASLOOTJOURNAL_IT_AMOUNT2] = format(AD_INSIGNIA_FORMAT_BLUE, 30) }, -- Insignia of the Dawn / Crusade
			},
		},
	},
}

data["Timbermaw"] = {
	FactionID = 576,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{
			-- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f576rep8" },
				{ 2, 21326 }, -- Defender of the Timbermaw
			},
		},
		{
			-- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f576rep7" },
				{ 2, 19218 }, -- Pattern: Mantle of the Timbermaw
				{ 3, 19327 }, -- Pattern: Timbermaw Brawlers
				{ 4, 19204 }, -- Plans: Heavy Timbermaw Boots
				{ 6, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 7, 62002 }, -- Plans: Pauldrons of the Timbermaw
			},
		},
		{
			-- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f576rep6" },
				{ 2, 16768 }, -- Furbolg Medicine Pouch
				{ 3, 16769 }, -- Furbolg Medicine Totem
				{ 4, 19202 }, -- Plans: Heavy Timbermaw Belt
				{ 5, 19326 }, -- Pattern: Might of the Timbermaw
				{ 6, 19215 }, -- Pattern: Wisdom of the Timbermaw
				{ 7, 19445 }, -- Formula: Enchant Weapon - Agility
				{ 9, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 10, 62001 }, -- Plans: Fury of the Timbermaw
			},
		},
		{
			-- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f576rep5" },
				{ 2, 13484 }, -- Recipe: Transmute Earth to Water
				{ 3, 15754 }, -- Pattern: Warbear Woolies
				{ 4, 15742 }, -- Pattern: Warbear Harness
				{ 5, 22392 }, -- Formula: Enchant 2H Weapon - Agility
				{ 7, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 8, 20253 }, -- Pattern: Warbear Harness
				{ 9, 20254 }, -- Pattern: Warbear Woolies
				{ 10, 91796 }, -- Recipe: Transmute Elemental Earth
			},
		},
	},
}

data["ThoriumBrotherhood"] = {
	FactionID = 59,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{
			-- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f59rep8" },
				{ 2, 20040 }, -- Plans: Dark Iron Boots
				{ 3, 19210 }, -- Plans: Ebon Hand
				{ 4, 19211 }, -- Plans: Blackguard
				{ 5, 19212 }, -- Plans: Nightfall
				{ 7, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 8, 58224 }, -- Cloak of Flowing Fire
				{ 9, 58223 }, -- Molten Tempered Gloves
				{ 10, 58222 }, -- Ring of the Brotherhood
				{ 11, 62003 }, -- Pattern: Corehound Gloves
				{ 12, 62006 }, -- Pattern: Chromatic Leggings
				{ 13, 62007 }, -- Pattern: Molten Leggings
				{ 14, 62005 }, -- Pattern: Flarecore Boots
				{ 15, 62004 }, -- Plans: Fiery Chain Breastplate
			},
		},
		{
			-- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f59rep7" },
				{ 2, 19220 }, -- Pattern: Flarecore Leggings
				{ 3, 19333 }, -- Pattern: Molten Belt
				{ 4, 19332 }, -- Pattern: Corehound Belt
				{ 5, 17053 }, -- Plans: Fiery Chain Shoulders
				{ 6, 19331 }, -- Pattern: Chromatic Gauntlets
				{ 7, 19207 }, -- Plans: Dark Iron Gauntlets
				{ 8, 17052 }, -- Plans: Dark Iron Leggings
				{ 9, 19208 }, -- Plans: Black Amnesty
				{ 10, 19209 }, -- Plans: Blackfury
				{ 11, 19449 }, -- Formula: Enchant Weapon - Mighty Intellect
				{ 16, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 17, 58219 }, -- Magmascale Shackles
				{ 18, 58220 }, -- Golem Stompers
				{ 19, 58221 }, -- Flameseeker Necklace
				{ 20, 50750 }, -- Outline: Prospector's Magnifying Lens
				{ 21, 104 }, -- Plans: Dark Iron Belt Buckle
			},
		},
		{
			-- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f59rep6" },
				{ 2, 17017 }, -- Pattern: Flarecore Mantle
				{ 3, 19219 }, -- Pattern: Flarecore Robe
				{ 4, 19330 }, -- Pattern: Lava Belt
				{ 5, 17049 }, -- Plans: Fiery Chain Girdle
				{ 6, 17025 }, -- Pattern: Black Dragonscale Boots
				{ 7, 19206 }, -- Plans: Dark Iron Helm
				{ 8, 17059 }, -- Plans: Dark Iron Reaver
				{ 9, 17060 }, -- Plans: Dark Iron Destroyer
				{ 10, 19448 }, -- Formula: Enchant Weapon - Mighty Spirit
				{ 12, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 13, 58218 }, -- Sootsoaked Sash
				{ 14, 58216 }, -- Hansel's Gavel
				{ 15, 58217 }, -- Lookout's Illuminator
			},
		},
		{
			-- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f59rep5" },
				{ 2, 17018 }, -- Pattern: Flarecore Gloves
				{ 3, 17023 }, -- Pattern: Molten Helm
				{ 4, 17022 }, -- Pattern: Corehound Boots
				{ 5, 17051 }, -- Plans: Dark Iron Bracers
				{ 6, 20761 }, -- Recipe: Transmute Elemental Fire
				{ 7, 19444 }, -- Formula: Enchant Weapon - Strength
			},
		},
	},
}

data["CenarionCircle"] = {
	FactionID = 609,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{
			-- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f609rep8" },
				{ 2, 20382 }, -- Pattern: Dreamscale Breastplate
				{ 4, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 5, 83080 }, -- Vestments of Druidic Power
				{ 6, 80301 }, -- Cenarion Circle Tabard
				{ 7, 83546 }, -- Pattern: Verdant Dreamer's Breastplate
				{ 8, 22221 }, -- Plans: Obsidian Mail Tunic
				{ 9, 83548 }, -- Plans: Dream's Herald
				{ 17, 21188 }, -- Fist of Cenarius
				{ 18, 21180 }, -- Earthstrike
				{ 19, 21190 }, -- Wrath of Cenarius
			},
		},
		{
			-- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f609rep7" },
				{ 2, 22683 }, -- Pattern: Gaea's Embrace
				{ 3, 22312 }, -- Pattern: Satchel of Cenarius
				{ 4, 22774 }, -- Pattern: Sylvan Vest
				{ 5, 22771 }, -- Pattern: Bramblewood Helm
				{ 6, 20508 }, -- Pattern: Spitfire Breastplate
				{ 7, 20511 }, -- Pattern: Sandstalker Breastplate
				{ 8, 22766 }, -- Plans: Ironvine Breastplate
				{ 9, 22219 }, -- Plans: Jagged Obsidian Shield
				{ 17, 21184 }, -- Deeprock Bracers
				{ 18, 21186 }, -- Rockfury Bracers
				{ 19, 21185 }, -- Earthcalm Orb
				{ 20, 21189 }, -- Might of Cenarius
			},
		},
		{
			-- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f609rep6" },
				{ 2, 22773 }, -- Pattern: Sylvan Crown
				{ 3, 22770 }, -- Pattern: Bramblewood Boots
				{ 4, 20507 }, -- Pattern: Spitfire Gauntlets
				{ 5, 20510 }, -- Pattern: Sandstalker Gauntlets
				{ 6, 22767 }, -- Plans: Ironvine Gloves
				{ 7, 22214 }, -- Plans: Light Obsidian Belt
				{ 8, 20733 }, -- Formula: Enchant Cloak - Greater Nature Resistance
				{ 17, 21181 }, -- Grace of Earth
				{ 18, 21183 }, -- Earthpower Vest
				{ 19, 21182 }, -- Band of Earthen Might
			},
		},
		{
			-- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f609rep5" },
				{ 2, 22772 }, -- Pattern: Sylvan Shoulders
				{ 3, 22310 }, -- Pattern: Cenarion Herb Bag
				{ 4, 22769 }, -- Pattern: Bramblewood Belt
				{ 5, 20506 }, -- Pattern: Spitfire Bracers
				{ 6, 20509 }, -- Pattern: Sandstalker Bracers
				{ 7, 22768 }, -- Plans: Ironvine Belt
				{ 8, 22209 }, -- Plans: Heavy Obsidian Belt
				{ 9, 20732 }, -- Formula: Enchant Cloak - Greater Fire Resistance
				{ 17, 21178 }, -- Gloves of Earthen Power
				{ 18, 21187 }, -- Earthweave Cloak
				{ 19, 21179 }, -- Band of Earthen Wrath
			},
		},
	},
}

data["ZandalarTribe"] = {
	FactionID = 270,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{
			-- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f270rep8" },
				{ 2, 20013 }, -- Recipe: Living Action Potion
				{ 3, 20077 }, -- Zandalar Signet of Might
				{ 4, 20076 }, -- Zandalar Signet of Mojo
				{ 5, 20078 }, -- Zandalar Signet of Serenity
			},
		},
		{
			-- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f270rep7" },
				{ 2, 19764 }, -- Pattern: Bloodvine Vest
				{ 3, 19769 }, -- Pattern: Primal Batskin Jerkin
				{ 4, 19772 }, -- Pattern: Blood Tiger Breastplate
				{ 5, 19776 }, -- Plans: Bloodsoul Breastplate
				{ 6, 19779 }, -- Plans: Darksoul Breastplate
				{ 7, 20011 }, -- Recipe: Mageblood Potion
				{ 9, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 10, 41400 }, -- Ramblings of Ol' Gazeno
				{ 17, 20080 }, -- Sheen of Zanza
				{ 18, 20079 }, -- Spirit of Zanza
				{ 19, 20081 }, -- Swiftness of Zanza
			},
		},
		{
			-- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f270rep6" },
				{ 2, 19765 }, -- Pattern: Bloodvine Leggings
				{ 3, 20000 }, -- Schematic: Bloodvine Goggles
				{ 4, 19770 }, -- Pattern: Primal Batskin Gloves
				{ 5, 19773 }, -- Pattern: Blood Tiger Shoulders
				{ 6, 19777 }, -- Plans: Bloodsoul Shoulders
				{ 7, 19780 }, -- Plans: Darksoul Leggings
				{ 8, 20014 }, -- Recipe: Major Troll's Blood Potion
				{ 9, 20756 }, -- Formula: Brilliant Wizard Oil
				{ 10, 20031 }, -- Essence Mango
				{ 12, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 13, 50749 }, -- Outline: Spirited Precision Sickle
			},
		},
		{
			-- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f270rep5" },
				{ 2, 19766 }, -- Pattern: Bloodvine Boots
				{ 3, 19771 }, -- Pattern: Primal Batskin Bracers
				{ 4, 20001 }, -- Schematic: Bloodvine Lens
				{ 5, 19778 }, -- Plans: Bloodsoul Gauntlets
				{ 6, 19781 }, -- Plans: Darksoul Shoulders
				{ 7, 20012 }, -- Recipe: Greater Dreamless Sleep
				{ 8, 20757 }, -- Formula: Brilliant Mana Oil
			},
		},
	},
}

data["BroodOfNozdormu"] = {
	FactionID = 910,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{
			-- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f910rep8" },
				{ 2, 21210 }, --Signet Ring of the Bronze Dragonflight / 80
				{ 3, 21205 }, --Signet Ring of the Bronze Dragonflight / 80
				{ 4, 21200 }, --Signet Ring of the Bronze Dragonflight / 80
				{ 6, "INV_Box_01", nil, AL["OctoWoW"], nil },
				{ 7, 80311 }, -- Silverhand Tabard
			},
		},
		{
			-- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f910rep7" },
				{ 2, 21209 }, --Signet Ring of the Bronze Dragonflight / 75
				{ 3, 21204 }, --Signet Ring of the Bronze Dragonflight / 75
				{ 4, 21199 }, --Signet Ring of the Bronze Dragonflight / 75
			},
		},
		{
			-- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f910rep6" },
				{ 2, 21208 }, --Signet Ring of the Bronze Dragonflight / 70
				{ 3, 21203 }, --Signet Ring of the Bronze Dragonflight / 70
				{ 4, 21198 }, --Signet Ring of the Bronze Dragonflight / 70
			},
		},
		{
			-- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f910rep5" },
				{ 2, 21207 }, --Signet Ring of the Bronze Dragonflight / 65
				{ 3, 21202 }, --Signet Ring of the Bronze Dragonflight / 65
				{ 4, 21197 }, --Signet Ring of the Bronze Dragonflight / 65
			},
		},
		{
			-- Neutral
			name = ALIL["Neutral"],
			[NORMAL_DIFF] = {
				{ 1, "f910rep4" },
				{ 2, 21206 }, --Signet Ring of the Bronze Dragonflight / 60
				{ 3, 21201 }, --Signet Ring of the Bronze Dragonflight / 60
				{ 4, 21196 }, --Signet Ring of the Bronze Dragonflight / 60
			},
		},
	},
}

data["HydraxianWaterlords"] = {
	FactionID = 749,
	ContentType = FACTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f749rep8" },
				{ 2, 81254 }, -- Water Waveling
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f749rep7" },
				{ 2, 22754 }, -- None
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f749rep6" },
				{ 2, 91797 }, -- Recipe: Transmute Elemental Water
				{ 16, 17333 }, -- Aqual Quintessence
			},
		},
	},
}

data["SilvermoonRemnant"] = {
	FactionID = 269,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f269rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80317 }, -- Quel'Thalas Tabard
				{ 3, 80000 }, -- Golden Dragonhawk Hatchling
				{ 4, 80001 }, -- Thalassian Tender
				{ 5, 80003 }, -- Black-Footed Fox
				{ 6, 80007 }, -- Enchanted Broom
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f269rep7", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80512 }, -- Quel'dorei Magister's Robe
				{ 3, 80515 }, -- Quel'dorei Magister's Gloves
				{ 4, 80514 }, -- Quel'dorei Magister's Belt
				{ 5, 80516 }, -- Quel'dorei Magister's Leggings
				{ 6, 80513 }, -- Quel'dorei Magister's Boots
				{ 7, 80517 }, -- Quel'dorei Assassin's Tunic
				{ 8, 80520 }, -- Quel'dorei Assassin's Vices
				{ 9, 80519 }, -- Quel'dorei Assassin's Belt
				{ 10, 80521 }, -- Quel'dorei Assassin's Leggings
				{ 11, 80518 }, -- Quel'dorei Assassin's Boots
				{ 12, 80522 }, -- Quel'dorei Ranger's Hauberk
				{ 13, 80525 }, -- Quel'dorei Ranger's Gauntlets
				{ 14, 80524 }, -- Quel'dorei Ranger's Belt
				{ 15, 80526 }, -- Quel'dorei Ranger's Legguards
				{ 16, 80523 }, -- Quel'dorei Ranger's Boots
				{ 17, 80507 }, -- Quel'dorei Guardian's Chestplate
				{ 18, 80510 }, -- Quel'dorei Guardian's Handguards
				{ 19, 80509 }, -- Quel'dorei Guardian's Girdle
				{ 20, 80511 }, -- Quel'dorei Guardian's Legplates
				{ 21, 80508 }, -- Quel'dorei Guardian's Boots
				{ 22, 80539 }, -- Quel'dorei Magister's Focus
				{ 23, 80540 }, -- Quel'dorei Cleric's Tome
				{ 24, 80543 }, -- Quel'dorei Defender's Bulwark
				{ 25, 80533 }, -- Quel'dorei Guardian's Handaxe
				{ 26, 80547 }, -- Quel'dorei Guardian's Battle Axe
				{ 27, 80546 }, -- Quel'dorei Ranger's Longbow
				{ 28, 80530 }, -- Quel'dorei Guardian's Mace
				{ 29, 80532 }, -- Quel'dorei Cleric's Hammer
				{ 30, 80531 }, -- Quel'dorei Guardian's Warhammer
				{ 101, 80538 }, -- Quel'dorei Ranger's Spear
				{ 102, 80535 }, -- Quel'dorei Defender's Deflector
				{ 103, 80536 }, -- Quel'dorei Assassin's Sword
				{ 104, 80534 }, -- Quel'dorei Guardian's Battle Glaive
				{ 105, 80537 }, -- Quel'dorei Guardian's Twinblade
				{ 106, 80541 }, -- Quel'dorei Magister's Staff
				{ 107, 80542 }, -- Quel'dorei Cleric's Staff
				{ 108, 80528 }, -- Quel'dorei Assassin's Kris
				{ 109, 80529 }, -- Quel'dorei Magister's Channeling Blade
				{ 110, 80544 }, -- Quel'dorei Magister's Spellflinger
				{ 111, 80545 }, -- Quel'dorei Cleric's Wand
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f269rep6", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80505 }, -- Quel'dorei Hero's Cape
				{ 3, 80506 }, -- Quel'dorei Hero's Cloak
				{ 4, 80527 }, -- Quel'dorei Hero's Drape
				{ 5, 50528 }, -- Tempered Defender
				{ 6, 50527 }, -- Medic's Cane
				{ 7, 50531 }, -- Glyphed Baton
				{ 8, 50529 }, -- Rod of Charring
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f269rep5", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80503 }, -- Well-balanced Short Bow
				{ 3, 80500 }, -- Tempered Argus Mace
				{ 4, 80501 }, -- Sturdy Broadsword
				{ 5, 80502 }, -- Curved Ceremonial Staff
				{ 6, 80504 }, -- Hardened Root Staff
			},
		},
	},
}

data["RevantuskTrolls"] = {
	FactionID = 893,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f893rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81098 }, -- Revantusk Tabard
				{ 3, 80878 }, -- Amani Eagle
				{ 4, 80433 }, -- Black Bear
				{ 5, 80438 }, -- Brown Bear
				{ 6, 81226 }, -- Armored Brown Bear
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f893rep7", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80612 }, -- Revantusk Mystic's Robe
				{ 3, 80615 }, -- Revantusk Mystic's Gloves
				{ 4, 80614 }, -- Revantusk Mystic's Belt
				{ 5, 80616 }, -- Revantusk Mystic's Leggings
				{ 6, 80613 }, -- Revantusk Mystic's Boots
				{ 7, 80617 }, -- Revantusk Stalker's Tunic
				{ 8, 80620 }, -- Revantusk Stalker's Vices
				{ 9, 80619 }, -- Revantusk Stalker's Belt
				{ 10, 80621 }, -- Revantusk Stalker's Leggings
				{ 11, 80618 }, -- Revantusk Stalker's Boots
				{ 12, 80622 }, -- Revantusk Shadow Hunter's Hauberk
				{ 13, 80625 }, -- Revantusk Shadow Hunter's Gauntlets
				{ 14, 80624 }, -- Revantusk Shadow Hunter's Belt
				{ 15, 80626 }, -- Revantusk Shadow Hunter's Legguards
				{ 16, 80623 }, -- Revantusk Shadow Hunter's Boots
				{ 17, 80607 }, -- Revantusk Watcher's Chestplate
				{ 18, 80610 }, -- Revantusk Watcher's Handguards
				{ 19, 80609 }, -- Revantusk Watcher's Girdle
				{ 20, 80611 }, -- Revantusk Watcher's Legplates
				{ 21, 80608 }, -- Revantusk Watcher's Boots
				{ 22, 80639 }, -- Revantusk Mystic's Hex Skull
				{ 23, 80640 }, -- Revantusk Mender's Mojo
				{ 24, 80643 }, -- Revantusk Defender's Bulwark
				{ 25, 80633 }, -- Revantusk Watcher's Slicer
				{ 26, 80635 }, -- Revantusk Defender's Deflector
				{ 27, 80634 }, -- Revantusk Watcher's Carver
				{ 28, 80646 }, -- Revantusk Shadow Hunter's Longbow
				{ 29, 80630 }, -- Revantusk Watcher's Mace
				{ 30, 80632 }, -- Revantusk Mender's Scepter
				{ 101, 80631 }, -- Revantusk Watcher's Maul
				{ 102, 80638 }, -- Revantusk Shadow Hunter's Striker
				{ 103, 80636 }, -- Revantusk Stalker's Blade
				{ 104, 80637 }, -- Revantusk Watcher's Warblade
				{ 105, 80641 }, -- Revantusk Mystic's Staff
				{ 106, 80642 }, -- Revantusk Mender's Cane
				{ 107, 80628 }, -- Revantusk Stalker's Kris
				{ 108, 80629 }, -- Revantusk Mystic's Chanting Blade
				{ 109, 80644 }, -- Revantusk Mystic's Mojobender
				{ 110, 80645 }, -- Revantusk Mender's Wand
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f893rep6", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80605 }, -- Revantusk Hero's Cape
				{ 3, 80606 }, -- Revantusk Hero's Cloak
				{ 4, 80627 }, -- Revantusk Hero's Drape
				{ 5, 50625 }, -- Book of Advanced Mojobending
				{ 6, 50628 }, -- Mojo Deflector
				{ 7, 50621 }, -- Deflecting Broadaxe
				{ 8, 50622 }, -- Jagged Sharp Axe
				{ 9, 50623 }, -- Rockcleaver
				{ 10, 50630 }, -- Drudge Enforcer's Bow
				{ 11, 50616 }, -- Smashing Mallet
				{ 12, 50624 }, -- Feather Garbed Spear
				{ 13, 50619 }, -- Thrashing Cutlass
				{ 14, 50620 }, -- Curved Longsword
				{ 15, 50626 }, -- Staff of Veiled Power
				{ 16, 50627 }, -- Mender's Walking Cane
				{ 17, 50631 }, -- Rune-etched Baton
				{ 18, 50614 }, -- Curved Subtle Needler
				{ 19, 50615 }, -- Knife of Rites
				{ 20, 50618 }, -- Spirit-blessed Dagger
				{ 21, 50629 }, -- Chanting Rod
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f893rep5", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80600 }, -- Rockslicer
				{ 3, 80603 }, -- Sturdy Short Bow
				{ 4, 80601 }, -- Flesh Cutter
				{ 5, 80602 }, -- Crude Channeling Staff
				{ 6, 80604 }, -- Withered Root Staff
			},
		},
	},
}

data["Dalaran"] = {
	FactionID = 61,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f61rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 60724 }, -- Dalarani Conjurer's Hat
				{ 3, 60725 }, -- Ring of Flowing Leylines
				{ 17, 81289 }, -- Dalaran Tabard
				{ 18, 81224 }, -- Dalaran Warhorse
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f61rep7", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 60728 }, -- Boots of the Hermit Magi
				{ 3, 60729 }, -- Skulker's Gloves
				{ 4, 60727 }, -- Pauldrons of Sealed Magics
				{ 5, 60730 }, -- Girdle of the Warden
				{ 6, 60726 }, -- Spellguard's Shield
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f61rep6", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80805 }, -- Prismatic Crystal
			},
		},
	},
}

data["WildhammerClan"] = {
	FactionID = 471,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f471rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 55040 }, -- Skyfall Mantle
				{ 3, 55041 }, -- Wildhammer Stormcaller
				{ 17, 80312 }, -- Wildhammer Tabard
				{ 18, 81243 }, -- Beaky
				{ 19, 81185 }, -- Wildhammer Gryphon
				{ 20, 81186 }, -- Armored Wildhammer Gryphon
				{ 21, 16 }, -- Pattern: Harness of the High Thane
				{ 22, 55042 }, -- Pattern: Harness of the High Thanes
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f471rep7", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 55039 }, -- Sharpshooter's Boots
				{ 3, 55038 }, -- Fallen Heroes' Hymnal
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f471rep6", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 55036 }, -- Lorekeeper Cuffs
				{ 3, 55037 }, -- Gryphon Tamer Longstaff
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f471rep5", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 55033 }, -- Mystic's Feather Headdress
				{ 3, 55034 }, -- Grim Batol Mountaineer Pauldrons
				{ 4, 55035 }, -- Derelict Family Clan Totem
			},
		},
	},
}

data["DurotarLaborUnion"] = {
	FactionID = 1001,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f1001rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81089 }, -- Durotar Labor Union Tabard
				{ 3, 81190 }, -- Red Shredder X-0524A
				{ 4, 81191 }, -- Green Shredder X-0524B
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f1001rep7", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81196 }, -- Schematic: Goblin Radio
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f1001rep5", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 50068 }, -- Green Water Snake
				{ 3, 80460 }, -- Red Rocket Car
				{ 4, 80461 }, -- Green Rocket Car
				{ 5, 80462 }, -- Blue Rocket Car
			},
		},
	},
}

data["EarthenRing"] = {
	FactionID = 1014,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f1014rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 33131 }, -- Ragefury Stompers
				{ 3, 33132 }, -- Totem of Calm Cascades
				{ 4, 33130 }, -- Crackling Earthfury Claw
				{ 17, 33133 }, -- Earthen Ring Tabard
				{ 18, 33134 }, -- Plans: Bulwark of Unshaken Earth
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f1014rep7", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 33127 }, -- Wraps of the Spirit Guide
				{ 3, 33128 }, -- Wolfsong's Cowl
				{ 4, 33126 }, -- Cyclone Hauberk
				{ 5, 33125 }, -- Clasp of Molten Rage
				{ 6, 33129 }, -- Drape of the Far Seer
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f1014rep6", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 33124 }, -- Warden's Bracers
				{ 3, 33123 }, -- Loop of Shattered Earth
			},
		},
	},
}

data["WardensOfTime"] = {
	FactionID = 1007,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f1007rep8" },
				{ 2, 61007 }, -- Temporal Bronze Boots
				{ 3, 61012 }, -- Shard of Eternity
				{ 4, 61010 }, -- Wing of the Time-Lord
				{ 5, 61009 }, -- Time-Shifting Wheel
				{ 6, 61011 }, -- Flintlocke's Hand Cannon
				{ 7, 84600 }, -- Blackthorn's Blackjack
				{ 8, 61006 }, -- Blade of Infinite Mysteries
				{ 17, 80300 }, -- Time Warden's Tabard
				{ 18, 51252 }, -- Bronze Drake
				{ 19, 51043 }, -- Void-Linked Satchel
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f1007rep7" },
				{ 2, 84601 }, -- Grass of Eternity
				{ 3, 61002 }, -- Robe of the Custodian
				{ 4, 61013 }, -- Gauntlets of Temporal Guidance
				{ 5, 84603 }, -- Rod of the Churning Hourglass
				{ 6, 61001 }, -- Claw of the Infinite
				{ 7, 84602 }, -- Consecrated Caduceus
				{ 17, 50070 }, -- Bronze Whelpling
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f1007rep6" },
				{ 2, 61005 }, -- Boots of Flowing Sands
				{ 3, 84604 }, -- Aurastone Bracers
				{ 4, 61003 }, -- Timeskipper's Helm of Alacrity
				{ 5, 61004 }, -- Sandswept Ring of Arcanum
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f1007rep5" },
				{ 2, 61000 }, -- Time-Worn Rune
			},
		},
	},
}

data["DraeneiExiles"] = {
	FactionID = 10,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f10rep8" },
				{ 2, 33147 }, -- Mar'kali, the Midnight Star
				{ 3, 33148 }, -- Alar'tar, Born from Hope
				{ 17, 30005 }, -- Swamp Riding Crocolisk
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f10rep7" },
				{ 2, 37071 }, -- Toothy
				{ 3, 37072 }, -- Palatinate Pebble
				{ 4, 33145 }, -- Schematic: Facetted Crystal Scope
				{ 5, 33144 }, -- Formula: Rift Tear
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f10rep6" },
				{ 2, 33143 }, -- Draenethyst Necklace
				{ 3, 33142 }, -- Draenethyst Scepter
				{ 4, 33141 }, -- Draenethyst Longbow
				{ 5, 33140 }, -- Draenethyst Juggernaut
				{ 6, 33139 }, -- Draenethyst Blade
				{ 7, 33138 }, -- Draenethyst Kris
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f10rep5" },
				{ 2, 33136 }, -- Wraps of the Rift Traveler
				{ 3, 33137 }, -- Narak'la Padded Breastplate
				{ 4, 33178 }, -- Crystalwoven Drape
				{ 5, 33177 }, -- Draenic Ritual Drums
			},
		},
	},
}

data["BloodRing"] = {
	FactionID = 1008,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f1008rep8" },
				{ 2, 60004 }, -- Loop of Triage
				{ 3, 60005 }, -- Signet of the Battlecaster
				{ 4, 60006 }, -- Ring of Blood
				{ 17, 65422 }, -- Blood Ring Dragonhawk
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f1008rep7" },
				{ 2, 65425 }, -- Blood Ring Scorpion
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f1008rep5" },
				{ 2, 60366 }, -- Gore Ring of the Gladiator
				{ 3, 60367 }, -- Auspicious Ring of the Seer
				{ 4, 60368 }, -- Loop of Field Medicine
			},
		},
	},
}

data["SanvTribe"] = {
	name = AL["Sanv Tribe"],
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Zad'ran (Swamp of Sorrows)
			name = "Zad'ran",
			[NORMAL_DIFF] = {
				{ 1, 33143 }, -- Draenethyst Necklace
				{ 2, 33178 }, -- Crystalwoven Drape
				{ 3, 33177 }, -- Draenic Ritual Drums
				{ 4, 33142 }, -- Draenethyst Scepter
				{ 5, 33141 }, -- Draenethyst Longbow
				{ 6, 33148 }, -- Alar'tar, Born from Hope
				{ 7, 37071 }, -- Toothy
				{ 8, 30005 }, -- Swamp Riding Crocolisk
				{ 9, 33144 }, -- Formula: Rift Tear
			},
		},
	},
}

data["MorogaiTribe"] = {
	name = AL["Moro'gai Tribe"],
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Mogh'ador (Winterspring)
			name = "Mogh'ador",
			[NORMAL_DIFF] = {
				{ 1, 33136 }, -- Wraps of the Rift Traveler
				{ 2, 33137 }, -- Narak'la Padded Breastplate
				{ 3, 33147 }, -- Mar'kali, the Midnight Star
				{ 4, 33140 }, -- Draenethyst Juggernaut
				{ 5, 33139 }, -- Draenethyst Blade
				{ 6, 33138 }, -- Draenethyst Kris
				{ 7, 37072 }, -- Palatinate Pebble
				{ 8, 33145 }, -- Schematic: Facetted Crystal Scope
			},
		},
	},
}

data["Shendralar"] = {
	FactionID = 809,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f809rep8" },
				{ 2, 58259 }, -- Advisor's Trousers of the Eldreth
				{ 3, 58258 }, -- Royal Guard Chain Cloak
				{ 4, 58257 }, -- Noble's Letter Opener
				{ 17, 80006 }, -- Arcane Elemental
				{ 18, 55055 }, -- Pattern: Spellwoven Nobility Drape
				{ 19, 55057 }, -- Plans: Rune-Inscribed Plate Leggings
				{ 20, 55059 }, -- Plans: Grandstaff of the Shen'dralar Elder
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f809rep7" },
				{ 2, 58255 }, -- Crystal Pauldrons
				{ 3, 58256 }, -- Band of Eldretharr
				{ 4, 58254 }, -- Miniature Astrolabium
				{ 17, 55053 }, -- Pattern: Prismatic Scale Barbute
				{ 18, 55051 }, -- Pattern: Astronomer Raiments
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f809rep6" },
				{ 2, 58251 }, -- Wristbands of Excellency
				{ 3, 58252 }, -- Coalescing Sabatons
				{ 4, 58253 }, -- Lector's Baton
				{ 17, 55047 }, -- Recipe: Elixir of Greater Arcane Power
				{ 18, 55049 }, -- Pattern: Essence Infused Leather Gloves
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f809rep5" },
				{ 2, 55045 }, -- Recipe: Elixir of Greater Frost Power
				{ 3, 55044 }, -- Formula: Enchant Boots - Major Intellect
			},
		},
		{ -- Neutral
			name = ALIL["Neutral"],
			[NORMAL_DIFF] = {
				{ 1, "f809rep4" },
				{ 16, 18332 }, -- Libram of Rapidity
				{ 17, 18333 }, -- Libram of Focus
				{ 18, 18334 }, -- Libram of Protection
				{ 2, 18329 }, -- Arcanum of Rapidity
				{ 3, 18330 }, -- Arcanum of Focus
				{ 4, 18331 }, -- Arcanum of Protection
			},
		},
	},
}

data["Ravenholdt"] = {
	FactionID = 349,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f349rep8" },
				{ 2, 55073 }, -- Myrokos' Philosophical Dissertation
				{ 3, 55072 }, -- Fahrad's Silent Nails
				{ 17, 55071 }, -- Ravenholdt Raven
				{ 18, 55074 }, -- Plans: The Frigid Whisper
				{ 19, 55076 }, -- Design: Carnelia's Sunset
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f349rep7" },
				{ 2, 55066 }, -- Master Kang's Inner Focus
				{ 3, 55067 }, -- Simone's Dainty Boquet of Begonias
				{ 4, 55068 }, -- Zan's Leperification Blaster
				{ 17, 55069 }, -- Pattern: Mantle of Falling Knives
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f349rep6" },
				{ 2, 55065 }, -- Smudge's Necklace of Good Fortune
				{ 3, 4116 }, -- Olmann Sewar
				{ 4, 55064 }, -- Ol' Biggin's Substitute Broom
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f349rep5" },
				{ 2, 55061 }, -- Shadowed Mask
				{ 3, 55062 }, -- Ravenholdt Guard Belt
				{ 4, 55063 }, -- Floral Loop
				{ 5, 20086 }, -- Dusksteel Throwing Knife
			},
		},
		{ -- Neutral
			name = ALIL["Neutral"],
			[NORMAL_DIFF] = {
				{ 1, "f349rep4" },
				{ 2, 16885 }, -- Heavy Junkbox
				{ 3, 17124 }, -- None
			},
		},
	},
}

data["Syndicate"] = {
	FactionID = 70,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f70rep8" },
				{ 2, 55029 }, -- Valea's Alacrity
				{ 3, 55030 }, -- Aliden's Prejudice
				{ 4, 55028 }, -- Kavdan's Patient Watch
				{ 17, 55031 }, -- Pattern: Royal Robes of the Alteraci Princess
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f70rep7" },
				{ 2, 55024 }, -- Arnella's Silken Trousers
				{ 3, 55025 }, -- Trand's Lightweight Shoulder Pads
				{ 4, 55023 }, -- Hath's Stalwart Defense
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f70rep6" },
				{ 2, 55022 }, -- Bishop Miranda's Rosary
				{ 3, 55021 }, -- Alvelo's Reinforced Bludgeon
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f70rep5" },
				{ 2, 81080 }, -- Syndicate Mask
				{ 3, 55018 }, -- Yellowed Mask
				{ 4, 55019 }, -- Enforcer Guard Belt
				{ 5, 55020 }, -- Faithful Loop
			},
		},
	},
}

data["GelkisClanCentaur"] = {
	FactionID = 92,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f92rep8" },
				{ 2, 60905 }, -- Batu'kar of the Second Khan
				{ 17, 60964 }, -- Plans: Mantle of Centaur Authority
				{ 18, 60965 }, -- Pattern: Windbinder Gloves
				{ 19, 60966 }, -- Formula: Enchant Bracer - Spell Power
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f92rep7" },
				{ 2, 60904 }, -- Maraudine Oath Pauldrons
				{ 3, 60903 }, -- Ceremonial Centaur Ring
				{ 4, 60902 }, -- Gelkis Earthbinder
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f92rep6" },
				{ 2, 60899 }, -- Grips of the Unified Storm
				{ 3, 60900 }, -- Warleader Sash
				{ 4, 60901 }, -- Centaur Skullcap
			},
		},
	},
}

data["MagramClanCentaur"] = {
	FactionID = 93,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f93rep8" },
				{ 2, 60885 }, -- Dar'kar of the Third Khan
				{ 17, 60967 }, -- Pattern: Dustguider Sash
				{ 18, 60968 }, -- Pattern: Centaur Battle Harness
				{ 19, 60969 }, -- Formula: Enchant Bracer - Greater Agility
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f93rep7" },
				{ 2, 60883 }, -- Gauntlets of the Khan
				{ 3, 60882 }, -- Magram Windstriker
				{ 4, 60884 }, -- Ceremonial Magram Dagger
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f93rep6" },
				{ 2, 60881 }, -- Windwatcher Sash
				{ 3, 60879 }, -- Centaur Stompers
				{ 4, 60880 }, -- Packrunner Harness
			},
		},
	},
}

data["BloodsailBuccaneers"] = {
	FactionID = 87,
	ContentType = OCTO_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f87rep8" },
				{ 2, 83490 }, -- Pillager Captain's Hat
				{ 3, 83491 }, -- Swashbuckler Captain's Hat
				{ 4, 83492 }, -- Raider Captain's Hat
				{ 5, 83493 }, -- Enforcer Captain's Hat
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f87rep7" },
				{ 2, 83495 }, -- Rogue Magus' Boots
				{ 3, 83494 }, -- Captain's Overcoat
				{ 4, 83496 }, -- Enforcer's Blackjack
			},
		},
		{ -- Friendly
			name = ALIL["Friendly"],
			[NORMAL_DIFF] = {
				{ 1, "f87rep5" },
				{ 2, 12185 }, -- Bloodsail Admiral's Hat
				{ 3, 22742 }, -- Bloodsail Shirt
				{ 4, 22743 }, -- Bloodsail Sash
				{ 5, 22745 }, -- Bloodsail Pants
			},
		},
	},
}

data["Stormwind"] = {
	FactionID = 72,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f72rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80320 }, -- Stormwind Tabard
				{ 3, 81225 }, -- Armored Stormwind Warhorse
			},
		},
	},
}

data["Ironforge"] = {
	FactionID = 47,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f47rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80303 }, -- Ironforge Tabard
				{ 3, 81233 }, -- Armored Ironforge Ram
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f47rep6", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 81212 }, -- Tunic of Anvilmar
				{ 3, 81215 }, -- Armguards of Anvilmar
				{ 4, 81214 }, -- Girdle of Anvilmar
				{ 5, 81213 }, -- Pants of Anvilmar
				{ 6, 81211 }, -- Boots of Anvilmar
			},
		},
	},
}

data["Darnassus"] = {
	FactionID = 69,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f69rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80305 }, -- Darnassus Tabard
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f69rep7", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 60752 }, -- Sentinel's Glaive
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f69rep6", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 83081 }, -- Vestments of Natural Prowess
				{ 3, 60748 }, -- Sentinel's Crown
				{ 4, 60751 }, -- Sentinel's Pauldrons
				{ 5, 60746 }, -- Sentinel's Breastplate
				{ 6, 60750 }, -- Sentinel's Gauntlets
				{ 7, 60749 }, -- Sentinel's Leggings
				{ 8, 60747 }, -- Sentinel's Boots
			},
		},
	},
}

data["Gnomeregan"] = {
	FactionID = 54,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f54rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 80306 }, -- Gnomeregan Tabard
				{ 3, 81192 }, -- Black Scrapforged Mechaspider
				{ 4, 81193 }, -- Blue Scrapforged Mechaspider
				{ 5, 81194 }, -- Green Scrapforged Mechaspider
				{ 6, 81195 }, -- Red Scrapforged Mechaspider
			},
		},
	},
}

data["Theramore"] = {
	FactionID = 108,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f108rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 81077 }, -- Theramore Tabard
			},
		},
	},
}

data["Orgrimmar"] = {
	FactionID = 76,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f76rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80307 }, -- Orgrimmar Tabard
				{ 3, 81241 }, -- Armored Orgrimmar Wolf
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f76rep6", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81216 }, -- Fur-Lined Orcish Helm
				{ 3, 81217 }, -- Protective Orcish Helm
			},
		},
	},
}

data["Undercity"] = {
	FactionID = 68,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f68rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80309 }, -- Undercity Tabard
				{ 3, 81244 }, -- Armored Ebon Deathcharger
				{ 4, 81245 }, -- Armored Crimson Deathcharger
				{ 5, 81246 }, -- Armored Emerald Deathcharger
				{ 6, 81247 }, -- Armored Ivory Deathcharger
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f68rep7", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81271 }, -- Acolyte's Visage
				{ 3, 81272 }, -- Dreadguard's Shawl
			},
		},
	},
}

data["ThunderBluff"] = {
	FactionID = 81,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f81rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81223 }, -- Chieftain's Ceremonial Headdress
				{ 3, 81167 }, -- Chieftain's Ceremonial Mantle
				{ 17, 80308 }, -- Thunder Bluff Tabard
				{ 18, 81198 }, -- Armored Thunder Bluff Kodo
				{ 19, 81237 }, -- Chieftain's Kodo
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f81rep7", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 81218 }, -- Chieftain's Ceremonial Harness
				{ 3, 81222 }, -- Chieftain's Ceremonial Handwraps
				{ 4, 81221 }, -- Chieftain's Ceremonial Belt
				{ 5, 81220 }, -- Chieftain's Ceremonial Legwraps
				{ 6, 81219 }, -- Chieftain's Ceremonial Anklewraps
			},
		},
	},
}

data["DarkspearTrolls"] = {
	FactionID = 530,
	ContentType = CITY_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f530rep8", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80304 }, -- Darkspear Tribe Tabard
				{ 3, 81183 }, -- Sunscale Hatchling
				{ 4, 81182 }, -- Armored Darkspear Raptor
			},
		},
		{ -- Revered
			name = ALIL["Revered"],
			[NORMAL_DIFF] = {
				{ 1, "f530rep7", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 80797 }, -- Pendant of Troll Regeneration
				{ 3, 80806 }, -- Healing Ward
				{ 4, 80785 }, -- Bottle of Good Mojo
			},
		},
		{ -- Honored
			name = ALIL["Honored"],
			[NORMAL_DIFF] = {
				{ 1, "f530rep6", [ATLASLOOTJOURNAL_IT_HORDE] = true },
				{ 2, 83064 }, -- Hexed Voodoo Pads
			},
		},
	},
}

data["WintersaberTrainers"] = {
	FactionID = 589,
	ContentType = FACTIONS2_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[ALLIANCE_DIFF] = {
				{ 1, "f589rep8", [ATLASLOOTJOURNAL_IT_ALLIANCE] = true },
				{ 2, 13086,      [ATLASLOOTJOURNAL_IT_ALLIANCE] = true }, -- Reins of the Winterspring Frostsaber
			},
		},
	},
}

data["DarkmoonFaire"] = {
	FactionID = 909,
	ContentType = FACTIONS2_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Darkmoon Cards & Rewards
			name = ALIL["Neutral"],
			[NORMAL_DIFF] = {
				{ 1,  "f909rep4" },
				{ 2,  19287 }, -- Darkmoon Card: Heroism
				{ 3,  19288 }, -- Darkmoon Card: Blue Dragon
				{ 4,  19289 }, -- Darkmoon Card: Maelstrom
				{ 5,  19290 }, -- Darkmoon Card: Twisting Nether
				{ 17, 19491 }, -- Amulet of the Darkmoon
				{ 18, 19426 }, -- Orb of the Darkmoon
				{ 19, 19291 }, -- Darkmoon Storage Box
			},
		},
	},
}

data["SteamwheedleCartel"] = {
	FactionID = 169,
	ContentType = FACTIONS2_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	items = {
		{ -- Exalted
			name = ALIL["Exalted"],
			[NORMAL_DIFF] = {
				{ 1, "f169rep8" },
				{ 2, 80316 }, -- Steamwheedle Cartel Tabard
				{ 16, "f21rep8" }, -- Booty Bay
				{ 17, "f369rep8" }, -- Gadgetzan
				{ 18, "f470rep8" }, -- Ratchet
				{ 19, "f577rep8" }, -- Everlook
			},
		},
	},
}
