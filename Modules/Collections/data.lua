-- If we are on a SoD realm, ignore everything in this file
if C_Seasons and C_Seasons.GetActiveSeason and C_Seasons.GetActiveSeason() == 2 then return end

-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
local _G = getfenv(0)
local string = _G.string
local format = string.format

-- WoW
local AREA_KEYS = {
	[1977] = "Zul'Gurub",
	[3428] = "Ahn'Qiraj",
	[2017] = "Stratholme",
	[2057] = "Scholomance",
	[2557] = "Dire Maul",
	[209]  = "Shadowfang Keep",
	[722]  = "Razorfen Downs",
}
local function C_Map_GetAreaInfo(id)
	local al = _G.AtlasLootJournal
	local key = AREA_KEYS[id]
	if key and al and al.Locales then
		local tr = al.Locales[key]
		if tr and tr ~= key then return tr end
	end
	local d = C_Map.GetAreaInfo(id)
	return (d and al and al.TranslateText and al.TranslateText(d)) or d or key or ("GetAreaInfo"..id)
end

local GetFactionInfoByID = GetFactionInfoByID or function(factionID)
	if C_Reputation and C_Reputation.GetFactionDataByID then
		local data = C_Reputation.GetFactionDataByID(factionID)
		if data then
			return data.name, data.description, data.reaction, data.currentReactionThreshold, data.nextReactionThreshold, data.currentStanding
		end
	end
end

-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local addonname, private = "AtlasLootJournal_Collections", _G.AtlasLootJournal.__CollectionsPrivate
local AtlasLoot = _G.AtlasLootJournal
local data = AtlasLoot.ItemDB:Add(addonname, 1, 0)

local AL = AtlasLoot.Locales
local ALIL = AtlasLoot.IngameLocales

local GetForVersion = AtlasLoot.ReturnForGameVersion

local NORMAL_DIFF = data:AddDifficulty("NORMAL", nil, nil, nil, true)
local HEROIC_DIFF = data:AddDifficulty("HEROIC", nil, nil, nil, true)
-- Removed non-classic difficulties:
-- local RAID10_DIFF = data:AddDifficulty("10RAID")
-- local RAID10H_DIFF = data:AddDifficulty("10RAIDH")
-- local RAID25_DIFF = data:AddDifficulty("25RAID")
-- local RAID25H_DIFF = data:AddDifficulty("25RAIDH")

-- local VENDOR_DIFF = data:AddDifficulty(AL["Vendor"], "vendor", 0)
-- local T10_1_DIFF = data:AddDifficulty(AL["10H / 25 / 25H"], "T10_1", 0)
-- local T10_2_DIFF = data:AddDifficulty(AL["25 Raid Heroic"], "T10_2", 0)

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
local SET_EXTRA_ITTYPE = data:AddExtraItemTableType("Set")

local OCTO_CONTENT = data:AddContentType(AL["OctoWoW"], { 0.18, 0.60, 0.58, 1 })
local VENDOR_CONTENT = data:AddContentType(AL["Vendor"], ATLASLOOTJOURNAL_DUNGEON_COLOR)
local SET_CONTENT = data:AddContentType(AL["Sets"], ATLASLOOTJOURNAL_PVP_COLOR)
--local WORLD_BOSS_CONTENT = data:AddContentType(AL["World Bosses"], ATLASLOOTJOURNAL_WORLD_BOSS_COLOR)
local COLLECTIONS_CONTENT = data:AddContentType(AL["Collections"], ATLASLOOTJOURNAL_COLLECTIONS_COLOR)
local WORLD_EVENT_CONTENT = data:AddContentType(AL["World Events"], ATLASLOOTJOURNAL_SEASONALEVENTS_COLOR)

-- colors
local BLUE = "|cff6666ff%s|r"
--local GREY = "|cff999999%s|r"
local GREEN = "|cff66cc33%s|r"
local _RED = "|cffcc6666%s|r"
local PURPLE = "|cff9900ff%s|r"
--local WHIT = "|cffffffff%s|r"

-- OctoWoW : provenance d'un objet en une ligne, et rôle de chaque variante de palier
local Octo = AtlasLoot.Octo
local function S(itemID)
	return Octo and Octo.GetShortSource(itemID) or nil
end
local function Variant(classFile, role)
	local color = RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile] and RAID_CLASS_COLORS[classFile].colorStr
	local className = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[classFile] or classFile
	return format("|c%s%s|r - %s", color or "ffffffff", className, AL[role])
end

data["TierSets"] = {
	name = AL["Tier Sets"],
	ContentType = SET_CONTENT,
	TableType = SET_ITTYPE,
	items = {
		{ -- T1
			name = format(AL["Tier %s Sets"], "1"),
			CoinTexture = "CLASSIC",
			[NORMAL_DIFF] = {
				{ 1,  203 }, -- Warlock
				{ 3,  202 }, -- Priest
				{ 16, 201 }, -- Mage
				{ 5,  204 }, -- Rogue
				{ 20, 205 }, -- Druid
				{ 7,  206 }, -- Hunter
				{ 9,  209 }, -- Warrior
				{ 22, 207 }, -- Shaman
				{ 24, 208 }, -- Paladin
			},
		},
		{ -- Variantes OctoWoW du palier 1
			name = format(AL["Tier %s Sets"], "1").." - "..AL["OctoWoW variants"],
			[NORMAL_DIFF] = {
				{ 1, 677, nil, nil, Variant("WARLOCK", "Affliction") }, -- Felheart Attire
				{ 3, 661, nil, nil, Variant("PRIEST", "Shadow") }, -- Regalia of Prophecy
				{ 4, 703, nil, nil, Variant("PRIEST", "Holy damage") }, -- Attire of Prophecy
				{ 6, 657, nil, nil, Variant("MAGE", "Arcane") }, -- Arcanist's Vestments
				{ 8, 649, nil, nil, Variant("DRUID", "Balance") }, -- Cenarion Regalia
				{ 9, 650, nil, nil, Variant("DRUID", "Feral damage") }, -- Cenarion Harness
				{ 16, 673, nil, nil, Variant("WARRIOR", "Damage") }, -- Armor of Might
				{ 18, 665, nil, nil, Variant("SHAMAN", "Enhancement") }, -- Earthfury Battlegear
				{ 19, 666, nil, nil, Variant("SHAMAN", "Elemental") }, -- Earthfury Garb
				{ 21, 641, nil, nil, Variant("PALADIN", "Tank") }, -- Lawbringer Battleplate
				{ 22, 642, nil, nil, Variant("PALADIN", "Retribution") }, -- Lawbringer Battlegear
			},
		},
		{ -- T2
			name = format(AL["Tier %s Sets"], "2"),
			CoinTexture = "CLASSIC",
			[NORMAL_DIFF] = {
				{ 1,  212 }, -- Warlock
				{ 3,  211 }, -- Priest
				{ 16, 210 }, -- Mage
				{ 5,  213 }, -- Rogue
				{ 20, 214 }, -- Druid
				{ 7,  215 }, -- Hunter
				{ 9,  218 }, -- Warrior
				{ 22, 216 }, -- Shaman
				{ 24, 217 }, -- Paladin
			},
		},
		{ -- Variantes OctoWoW du palier 2
			name = format(AL["Tier %s Sets"], "2").." - "..AL["OctoWoW variants"],
			[NORMAL_DIFF] = {
				{ 1, 678, nil, nil, Variant("WARLOCK", "Affliction") }, -- Nemesis Attire
				{ 3, 662, nil, nil, Variant("PRIEST", "Shadow") }, -- Regalia of Transcendence
				{ 4, 704, nil, nil, Variant("PRIEST", "Holy damage") }, -- Attire of Transcendence
				{ 6, 658, nil, nil, Variant("MAGE", "Arcane") }, -- Netherwind Vestments
				{ 8, 651, nil, nil, Variant("DRUID", "Balance") }, -- Stormrage Regalia
				{ 9, 652, nil, nil, Variant("DRUID", "Feral tank") }, -- Stormrage Harness
				{ 16, 674, nil, nil, Variant("WARRIOR", "Damage") }, -- Armor of Wrath
				{ 18, 667, nil, nil, Variant("SHAMAN", "Enhancement") }, -- Battlegear of the Ten Storms
				{ 19, 668, nil, nil, Variant("SHAMAN", "Elemental") }, -- The Ten Storms
				{ 21, 643, nil, nil, Variant("PALADIN", "Tank") }, -- Judgement Battleplate
				{ 22, 644, nil, nil, Variant("PALADIN", "Retribution") }, -- Judgement Battlegear
			},
		},
		{ -- T2.5
			name = format(AL["Tier %s Sets"], "2.5"),
			CoinTexture = "CLASSIC",
			[NORMAL_DIFF] = {
				{ 1,  499 }, -- Warlock
				{ 3,  507 }, -- Priest
				{ 16, 503 }, -- Mage
				{ 5,  497 }, -- Rogue
				{ 20, 493 }, -- Druid
				{ 7,  509 }, -- Hunter
				{ 9,  496 }, -- Warrior
				{ 22, 501 }, -- Shaman
				{ 24, 505 }, -- Paladin
			},
		},
		{ -- Variantes OctoWoW du palier 2.5
			name = format(AL["Tier %s Sets"], "2.5").." - "..AL["OctoWoW variants"],
			[NORMAL_DIFF] = {
				{ 1, 679, nil, nil, Variant("WARLOCK", "Affliction") }, -- Doomcaller's Attire
				{ 3, 663, nil, nil, Variant("PRIEST", "Healing") }, -- Attire of the Oracle
				{ 4, 707, nil, nil, Variant("PRIEST", "Shadow") }, -- Regalia of the Oracle
				{ 6, 659, nil, nil, Variant("MAGE", "Arcane") }, -- Enigma Vestments
				{ 8, 653, nil, nil, Variant("DRUID", "Healing") }, -- Genesis Raiment
				{ 9, 654, nil, nil, Variant("DRUID", "Feral damage") }, -- Genesis Harness
				{ 18, 669, nil, nil, Variant("SHAMAN", "Tank") }, -- Stormcaller's Battlegear
				{ 19, 670, nil, nil, Variant("SHAMAN", "Healing") }, -- The Stormcaller
				{ 21, 645, nil, nil, Variant("PALADIN", "Retribution") }, -- Avenger's Battleplate
				{ 22, 646, nil, nil, Variant("PALADIN", "Healing") }, -- Avenger's Armor
			},
		},
		{ -- T3
			name = format(AL["Tier %s Sets"], "3"),
			CoinTexture = "CLASSIC",
			[NORMAL_DIFF] = {
				{ 1,  529 }, -- Warlock
				{ 3,  525 }, -- Priest
				{ 16, 526 }, -- Mage
				{ 5,  524 }, -- Rogue
				{ 20, 521 }, -- Druid
				{ 7,  530 }, -- Hunter
				{ 9,  523 }, -- Warrior
				{ 22, 527 }, -- Shaman
				{ 24, 528 }, -- Paladin
			},
		},
		{ -- Variantes OctoWoW du palier 3
			name = format(AL["Tier %s Sets"], "3").." - "..AL["OctoWoW variants"],
			[NORMAL_DIFF] = {
				{ 1, 680, nil, nil, Variant("WARLOCK", "Affliction") }, -- Plagueheart Attire
				{ 3, 664, nil, nil, Variant("PRIEST", "Shadow") }, -- Regalia of Faith
				{ 4, 705, nil, nil, Variant("PRIEST", "Holy damage") }, -- Attire of Faith
				{ 6, 660, nil, nil, Variant("MAGE", "Arcane") }, -- Frostfire Vestments
				{ 8, 655, nil, nil, Variant("DRUID", "Balance") }, -- Dreamwalker Regalia
				{ 9, 656, nil, nil, Variant("DRUID", "Feral tank") }, -- Dreamwalker Harness
				{ 16, 676, nil, nil, Variant("WARRIOR", "Damage") }, -- Armor of the Dreadnought
				{ 18, 671, nil, nil, Variant("SHAMAN", "Enhancement") }, -- Earthshatterer's Battlegear
				{ 19, 672, nil, nil, Variant("SHAMAN", "Elemental") }, -- Earthshatterer's Garb
				{ 21, 647, nil, nil, Variant("PALADIN", "Tank") }, -- Redemption Battleplate
				{ 22, 648, nil, nil, Variant("PALADIN", "Retribution") }, -- Redemption Battlegear
			},
		},
	},
}

data["DungeonSets"] = {
	name = AL["Dungeon Sets"],
	ContentType = SET_CONTENT,
	TableType = SET_ITTYPE,
	items = {
		{ -- T0 / D1
			name = format(AL["Dungeon Set %s"], "1"),
			[NORMAL_DIFF] = {
				{ 1,  183 }, -- Warlock
				{ 3,  182 }, -- Priest
				{ 16, 181 }, -- Mage
				{ 5,  184 }, -- Rogue
				{ 20, 185 }, -- Druid
				{ 7,  186 }, -- Hunter
				{ 9,  189 }, -- Warrior
				{ 22, 187 }, -- Shaman
				{ 24, 188 }, -- Paladin
			},
		},
		{ -- T0.5 / D2
			name = format(AL["Dungeon Set %s"], "2"),
			[NORMAL_DIFF] = {
				{ 1,  518 }, -- Warlock
				{ 3,  514 }, -- Priest
				{ 16, 517 }, -- Mage
				{ 5,  512 }, -- Rogue
				{ 20, 513 }, -- Druid
				{ 7,  515 }, -- Hunter
				{ 9,  511 }, -- Warrior
				{ 22, 519 }, -- Shaman
				{ 24, 516 }, -- Paladin
			},
		},
		{
			name = AL["OctoWoW Dungeons"].." & "..AL["OctoWoW Raids"],
			[NORMAL_DIFF] = {
				{ 1, 702 }, -- Sacred Windhorn Attire
				{ 2, 699 }, -- Dragonmaw Battlegarb
				{ 3, 700 }, -- Stormreaver Attire
				{ 4, 622 }, -- Greymane Armor
				{ 5, 612 }, -- Incendosaur Skin Armor
				{ 6, 638 }, -- Possessions of the Lost
				{ 16, 701 }, -- Arms of Thaurissan
				{ 17, 613 }, -- Redemption of the Prophecy
				{ 18, 614 }, -- Fall of the Prophet
				{ 19, 639 }, -- Medivh's Clarity
				{ 20, 640 }, -- Dreadslayer's Rampage
			},
		},
	}
}

data["OctoSets"] = {
	name = AL["OctoWoW Sets"],
	ContentType = SET_CONTENT,
	TableType = SET_ITTYPE,
	items = {
		{
			name = AL["Crafting Sets"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, ALIL["Blacksmithing"], nil },
				{ 2, 603 }, -- Steel Plate Armor
				{ 3, 615 }, -- Hateforge Armor
				{ 4, 601 }, -- Rune-Etched Armor
				{ 5, 630 }, -- Towerforge Battlegear
				{ 6, 623 }, -- Dreamsteel Armor
				{ 16, "INV_Box_01", nil, ALIL["Leatherworking"], nil },
				{ 17, 602 }, -- Grifter's Armor
				{ 18, 600 }, -- Primalist's Trappings
				{ 19, 618 }, -- Dragon Mail
				{ 20, 617 }, -- Warbear Armor
				{ 21, 616 }, -- Living Armor
				{ 22, 607 }, -- Red Dragon Mail
				{ 23, 619 }, -- Bronze Dragon Mail
				{ 24, 711 }, -- Coil of the Hydra
				{ 25, 620 }, -- Convergence of the Elements
				{ 26, 626 }, -- Dreamhide Battlegarb
				{ 101, "INV_Box_01", nil, ALIL["Tailoring"], nil },
				{ 102, 605 }, -- Augerer's Attire
				{ 103, 604 }, -- Diviner's Garments
				{ 104, 606 }, -- Pillager's Garb
				{ 105, 628 }, -- Mooncloth Regalia
				{ 106, 621 }, -- Cloudweave Raiment
				{ 107, 629 }, -- Flarecore Regalia
				{ 108, 627 }, -- Dreamthread Regalia
				{ 116, "INV_Box_01", nil, AL["Jewelcrafting"], nil },
				{ 117, 633 }, -- Midnight Regalia
				{ 118, 636 }, -- Aquamarine Jewelry
				{ 119, 635 }, -- Goldmaster's Jewelry
				{ 120, 632 }, -- Ornate Mithril Jewelry
				{ 121, 631 }, -- Spellweaver's Accessories
				{ 122, 634 }, -- Stormcloud Jewelry
				{ 123, 637 }, -- Mastercrafted Diamond Jewelry
			},
		},
		{ -- Arène de l'Anneau de sang (Strangleronce)
			name = AL["Blood Ring Arena"],
			[NORMAL_DIFF] = {
				{ 1, 608 }, -- Bloody Gladiator's Regalia
				{ 2, 793 }, -- Bloody Gladiator's Investiture
				{ 4, 609 }, -- Bloody Gladiator's Vestments
				{ 5, 791 }, -- Bloody Gladiator's Sanctuary
				{ 16, 610 }, -- Bloody Gladiator's Pursuit
				{ 17, 790 }, -- Bloody Gladiator's Hunt
				{ 19, 611 }, -- Bloody Gladiator's Battlegear
				{ 20, 792 }, -- Bloody Gladiator's Aegis
			},
		},
	},
}

data["ZGSets"] = {
	name = format(AL["%s Sets"], C_Map_GetAreaInfo(1977)),
	ContentType = SET_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = SET_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	ContentPhase = 4,
	items = {
		{
			name = format(AL["%s Sets"], C_Map_GetAreaInfo(1977)),
			[ALLIANCE_DIFF] = {
				{ 1,  481 }, -- Warlock
				{ 3,  480 }, -- Priest
				{ 16, 482 }, -- Mage
				{ 5,  478 }, -- Rogue
				{ 20, 479 }, -- Druid
				{ 7,  477 }, -- Hunter
				{ 9,  474 }, -- Warrior
				{ 24, 475 }, -- Paladin
			},
			[HORDE_DIFF] = {
				GetItemsFromDiff = ALLIANCE_DIFF,
				{ 22, 476 }, -- Shaman
				{ 24 }, -- Paladin
			},
		},
		{ -- Misc
			name = format(AL["%s Sets"], AL["Misc"]),
			[NORMAL_DIFF] = {
				-- Swords
				{ 1,  461 }, -- Warblade of the Hakkari
				{ 3,  463 }, -- Primal Blessing
				-- Rings
				{ 16, 466 }, -- Major Mojo Infusion
				{ 17, 462 }, -- Zanzil's Concentration
				{ 18, 465 }, -- Prayer of the Primal
				{ 19, 464 }, -- Overlord's Resolution
			},
		},
	},
}

data["AQSets"] = {
	name = format(AL["%s Sets"], C_Map_GetAreaInfo(3428)),
	ContentType = SET_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = SET_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	ContentPhase = 5,
	items = {
		{ -- AQ20
			name = format(AL["%s Sets"], C_Map_GetAreaInfo(3428).." 20"),
			[ALLIANCE_DIFF] = {
				{ 1,  500 }, -- Warlock
				{ 3,  508 }, -- Priest
				{ 16, 504 }, -- Mage
				{ 5,  498 }, -- Rogue
				{ 20, 494 }, -- Druid
				{ 7,  510 }, -- Hunter
				{ 9,  495 }, -- Warrior
				{ 24, 506 }, -- Paladin
			},
			[HORDE_DIFF] = {
				GetItemsFromDiff = ALLIANCE_DIFF,
				{ 22, 502 }, -- Shaman
				{ 24 }, -- Paladin
			},
		},
		{ -- AQ40
			name = format(AL["%s Sets"], C_Map_GetAreaInfo(3428).." 40"),
			[ALLIANCE_DIFF] = {
				{ 1,  499 }, -- Warlock
				{ 3,  507 }, -- Priest
				{ 16, 503 }, -- Mage
				{ 5,  497 }, -- Rogue
				{ 20, 493 }, -- Druid
				{ 7,  509 }, -- Hunter
				{ 9,  496 }, -- Warrior
				{ 24, 505 }, -- Paladin
			},
			[HORDE_DIFF] = {
				GetItemsFromDiff = ALLIANCE_DIFF,
				{ 22, 501 }, -- Shaman
				{ 24 }, -- Paladin
			},
		},
	},
}

data["MiscSets"] = {
	name = format(AL["%s Sets"], AL["Misc"]),
	ContentType = SET_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = SET_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- Cloth
			name = ALIL["Cloth"],
			[NORMAL_DIFF] = {
				{ 1,  421 }, -- Bloodvine Garb / 65
				{ 2,  520 }, -- Ironweave Battlesuit / 61-63
				{ 3,  122 }, -- Necropile Raiment / 61
				{ 4,  81 }, -- Twilight Trappings / 61
				{ 5,  492 }, -- Twilight Trappings / 60
				{ 16, 536 }, -- Regalia of Undead Cleansing / 63
			},
		},
		{ -- Leather
			name = ALIL["Leather"],
			[NORMAL_DIFF] = {
				{ 1,  442 }, -- Blood Tiger Harness / 65
				{ 2,  441 }, -- Primal Batskin / 65
				{ 3,  121 }, -- Cadaverous Garb / 61
				{ 4,  142 }, -- Stormshroud Armor / 55-62
				{ 5,  141 }, -- Volcanic Armor / 54-61
				{ 6,  143 }, -- Devilsaur Armor / 58-60
				{ 7,  144 }, -- Ironfeather Armor / 54-58
				{ 8,  534 }, -- Undead Slayer's Armor / 63
				{ 9,  161 }, -- Defias Leather / 18-24
				{ 10, 162 }, -- Embrace of the Viper / 19-23
				{ 16, 221 }, -- Garb of Thero-shan / 32-42
			},
		},
		{ -- Mail
			name = ALIL["Mail"],
			[NORMAL_DIFF] = {
				{ 1,  443 }, -- Bloodsoul Embrace / 65
				{ 2,  123 }, -- Bloodmail Regalia / 61
				{ 3,  489 }, -- Black Dragon Mail / 58-62
				{ 4,  491 }, -- Blue Dragon Mail / 57-60
				{ 5,  1 }, -- The Gladiator / 57
				{ 6,  490 }, -- Green Dragon Mail / 52-56
				{ 7,  163 }, -- Chain of the Scarlet Crusade / 35-43
				{ 16, 535 }, -- Garb of the Undead Slayer / 63
			},
		},
		{ -- Plate
			name = ALIL["Plate"],
			[NORMAL_DIFF] = {
				{ 1,  444 }, -- The Darksoul / 65
				{ 2,  124 }, -- Deathbone Guardian / 61
				{ 3,  321 }, -- Imperial Plate / 53-61
				{ 16, 533 }, -- Battlegear of Undead Slaying / 63
			},
		},
		{ -- Misc
			name = format(AL["%s Sets"], AL["Misc"]),
			[NORMAL_DIFF] = {
				-- Fist weapons
				{ 1,  261 }, -- Spirit of Eskhandar
				-- Swords
				{ 3,  41 }, -- Dal'Rend's Arms
				-- Dagger / Mace
				{ 5,  65 }, -- Spider's Kiss
				-- Trinket
				{ 16, 241 }, -- Shard of the Gods / 60
			},
		},
	},
}

data["WorldEpics"] = {
	name = AL["World Epics"],
	ContentType = COLLECTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.WORLD_EPICS,
	items = {
		{
			name = AL["One-Handed Weapons"],
			[NORMAL_ITTYPE] = {
				-- Mace
				{ 1,  2243 }, -- Hand of Edward the Odd
				{ 2,  810 }, -- Hammer of the Northern Wind
				{ 3,  868 }, -- Ardent Custodian
				-- Axe
				{ 7,  811 }, -- Axe of the Deep Woods
				{ 8,  871 }, -- Flurry Axe
				-- Sword
				{ 16, 1728 }, -- Teebu's Blazing Longsword
				{ 17, 20698 }, -- Elemental Attuned Blade
				{ 18, 2244 }, -- Krol Blade
				{ 19, 809 }, -- Bloodrazor
				{ 20, 869 }, -- Dazzling Longsword
				-- Dagger
				{ 22, 14555 }, -- Alcor's Sunrazor
				{ 23, 2163 }, -- Shadowblade
				{ 24, 2164 }, -- Gut Ripper
			},
		},
		{
			name = AL["Two-Handed Weapons"],
			[NORMAL_ITTYPE] = {
				-- Axe
				{ 1,  2801 }, -- Blade of Hanna
				{ 2,  647 }, -- Destiny
				{ 3,  2291 }, -- Kang the Decapitator
				{ 4,  870 }, -- Fiery War Axe
				-- Mace
				{ 6,  2915 }, -- Taran Icebreaker
				-- Sword
				{ 16, 1263 }, -- Brain Hacker
				{ 17, 1982 }, -- Nightblade
				-- Staff
				{ 21, 944 }, -- Elemental Mage Staff
				{ 22, 812 }, -- Glowing Brightwood Staff
				{ 23, 943 }, -- Warden Staff
				{ 24, 873 }, -- Staff of Jordan
			},
		},
		{
			name = AL["Ranged Weapons"].." & "..ALIL["Shield"],
			[NORMAL_ITTYPE] = {
				-- Bow
				{ 1,  2824 }, -- Hurricane
				{ 2,  2825 }, -- Bow of Searing Arrows
				-- Gun
				{ 4,  2099 }, -- Dwarven Hand Cannon
				{ 5,  2100 }, -- Precisely Calibrated Boomstick
				-- Shield
				{ 16, 1168 }, -- Skullflame Shield
				{ 17, 1979 }, -- Wall of the Dead
				{ 18, 1169 }, -- Blackskull Shield
				{ 19, 1204 }, -- The Green Tower
			},
		},
		{
			name = ALIL["Trinket"].." & "..ALIL["Finger"].." & "..ALIL["Neck"],
			[NORMAL_ITTYPE] = {
				-- Trinket
				{ 1,  14557 }, -- The Lion Horn of Stormwind
				{ 2,  833 }, -- Lifestone
				-- Neck
				{ 6,  14558 }, -- Lady Maye's Pendant
				{ 7,  1443 }, -- Jeweled Amulet of Cainwyn
				{ 8,  1315 }, -- Lei of Lilies
				--Finger
				{ 16, 2246 }, -- Myrmidon's Signet
				{ 17, 942 }, -- Freezing Band
				{ 18, 1447 }, -- Ring of Saviors
				{ 19, 1980 }, -- Underworld Band
			},
		},
		{
			name = AL["Equip"],
			[NORMAL_ITTYPE] = {
				-- Cloth
				{ 1,  3075 }, -- Eye of Flame
				{ 2,  940 }, -- Robes of Insight
				-- Mail
				{ 4,  2245 }, -- Helm of Narv
				{ 5,  17007 }, -- Stonerender Gauntlets
				{ 6,  14551 }, -- Edgemaster's Handguards
				{ 7,  1981 }, -- Icemail Jerkin
				-- Back
				{ 9,  3475 }, -- Cloak of Flames
				-- Leather
				{ 16, 14553 }, -- Sash of Mercy
				{ 17, 867 }, -- Gloves of Holy Might
				-- Plate
				{ 19, 14554 }, -- Cloudkeeper Legplates
				{ 20, 14552 }, -- Stockade Pauldrons
				{ 21, 14549 }, -- Boots of Avoidance
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["World Epics"],
			[NORMAL_ITTYPE] = {
				{ 1, 60782, nil, nil, S(60782) }, -- Shieldbreaker Arbalest
				{ 2, 60783, nil, nil, S(60783) }, -- Orb of Purified Light
				{ 3, 60784, nil, nil, S(60784) }, -- Breastplate of Beast Mastery
				{ 4, 60785, nil, nil, S(60785) }, -- Choker of Cauterization
				{ 5, 60786, nil, nil, S(60786) }, -- The Night Watchman
				{ 6, 60787, nil, nil, S(60787) }, -- Scythe of the Harvest
				{ 7, 60788, nil, nil, S(60788) }, -- Sandals of Inner Peace
				{ 8, 60789, nil, nil, S(60789) }, -- Finkle's Accelerator
				{ 9, 80793, nil, nil, S(80793) }, -- The Wolf Horn of Orgrimmar
				{ 10, 80801, nil, nil, S(80801) }, -- Cowl of Terror
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Quest"],
			[NORMAL_ITTYPE] = {
				{ 1, 60982, nil, nil, S(60982) }, -- Programmer Socks
				{ 2, 83416, nil, nil, S(83416) }, -- Breastplate of the Chromatic Flight
				{ 3, 61758, nil, nil, S(61758) }, -- Cloverlink Belt
				{ 4, 61754, nil, nil, S(61754) }, -- Deepwood Pipe
				{ 5, 61753, nil, nil, S(61753) }, -- Drape of Nordrassil
				{ 6, 61757, nil, nil, S(61757) }, -- Dreambreeze Cowl
				{ 7, 61193, nil, nil, S(61193) }, -- Verdant Eye Necklace
				{ 8, 61194, nil, nil, S(61194) }, -- The Heart of Dreams
				{ 9, 61195, nil, nil, S(61195) }, -- Ring of Nordrassil
				{ 10, 61756, nil, nil, S(61756) }, -- Nordanaar Guardian Spaulders
				{ 11, 83417, nil, nil, S(83417) }, -- Shoulderguards of the Lightbringer
				{ 12, 61755, nil, nil, S(61755) }, -- Stagwood Grasp
				{ 13, 50245, nil, nil, S(50245) }, -- Crystal of Vengeance
				{ 14, 50246, nil, nil, S(50246) }, -- Concentrated Power of Will
				{ 15, 61650, nil, nil, S(61650) }, -- Jadestone Skewer
				{ 16, 61651, nil, nil, S(61651) }, -- Jadestone Mallet
				{ 17, 61740, nil, nil, S(61740) }, -- Claw of Senthos
				{ 18, 61068, nil, nil, S(61068) }, -- Dark Iron Desecrator
				{ 19, 81060, nil, nil, S(81060) }, -- Tempered Runeblade
				{ 20, 55133, nil, nil, S(55133) }, -- Claw of the Mageweaver
				{ 21, 55134, nil, nil, S(55134) }, -- Rod of Permafrost
				{ 22, 55135, nil, nil, S(55135) }, -- Shard of Leyflow
				{ 23, 58234, nil, nil, S(58234) }, -- Pendant of Ember Blood
				{ 24, 58235, nil, nil, S(58235) }, -- Pendant of Ember Blessing
				{ 25, 58236, nil, nil, S(58236) }, -- Pendant of Ember Hatred
			},
		},
	},
}

data["Mounts"] = {
	name = ALIL["Mounts"],
	ContentType = COLLECTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.MOUNTS,
	items = {
		{
			name = AL["Faction Mounts"],
			[ALLIANCE_DIFF] = {
				{ 1,   18785 }, -- Swift White Ram
				{ 2,   18786 }, -- Swift Brown Ram
				{ 3,   18787 }, -- Swift Gray Ram
				{ 16,  5873 }, -- White Ram
				{ 17,  5872 }, -- Brown Ram
				{ 18,  5864 }, -- Gray Ram
				{ 5,   18772 }, -- Swift Green Mechanostrider
				{ 6,   18773 }, -- Swift White Mechanostrider
				{ 7,   18774 }, -- Swift Yellow Mechanostrider
				{ 20,  13321 }, -- Green Mechanostrider
				{ 21,  13322 }, -- Unpainted Mechanostrider
				{ 22,  8563 }, -- Red Mechanostrider
				{ 23,  8595 }, -- Blue Mechanostrider
				{ 10,  18776 }, -- Swift Palomino
				{ 11,  18777 }, -- Swift Brown Steed
				{ 12,  18778 }, -- Swift White Steed
				{ 25,  2414 }, -- Pinto Bridle
				{ 26,  5656 }, -- Brown Horse Bridle
				{ 27,  5655 }, -- Chestnut Mare Bridle
				{ 28,  2411 }, -- Black Stallion Bridle
				{ 101, 18902 }, -- Reins of the Swift Stormsaber
				{ 102, 18767 }, -- Reins of the Swift Mistsaber
				{ 103, 18766 }, -- Reins of the Swift Frostsaber
				{ 116, 8632 }, -- Reins of the Spotted Frostsaber
				{ 117, 8631 }, -- Reins of the Striped Frostsaber
				{ 118, 8629 }, -- Reins of the Striped Nightsaber
			},
			[HORDE_DIFF] = {
				{ 1,  18798 }, -- Horn of the Swift Gray Wolf
				{ 2,  18797 }, -- Horn of the Swift Timber Wolf
				{ 3,  18796 }, -- Horn of the Swift Brown Wolf
				{ 16, 5668 }, -- Horn of the Brown Wolf
				{ 17, 5665 }, -- Horn of the Dire Wolf
				{ 18, 1132 }, -- Horn of the Timber Wolf
				{ 5,  18795 }, -- Great Gray Kodo
				{ 6,  18794 }, -- Great Brown Kodo
				{ 7,  18793 }, -- Great White Kodo
				{ 20, 15290 }, -- Brown Kodo
				{ 21, 15277 }, -- Gray Kodo
				{ 9,  18790 }, -- Swift Orange Raptor
				{ 10, 18789 }, -- Swift Olive Raptor
				{ 11, 18788 }, -- Swift Blue Raptor
				{ 24, 8592 }, -- Whistle of the Violet Raptor
				{ 25, 8591 }, -- Whistle of the Turquoise Raptor
				{ 26, 8588 }, -- Whistle of the Emerald Raptor
				{ 13, 18791 }, -- Purple Skeletal Warhorse
				{ 14, 13334 }, -- Green Skeletal Warhorse
				{ 28, 13333 }, -- Brown Skeletal Horse
				{ 29, 13332 }, -- Blue Skeletal Horse
				{ 30, 13331 }, -- Red Skeletal Horse
			},
		},
		{ -- PvPMountsPvP
			name = AL["PvP"],
			[ALLIANCE_DIFF] = {
				{ 1, 19030 },           -- Stormpike Battle Charger
				{ 3, GetForVersion(18244, 29467) }, -- Black War Ram
				{ 4, GetForVersion(18243, 29465) }, -- Black Battlestrider
				{ 5, GetForVersion(18241, 29468) }, -- Black War Steed Bridle
				{ 6, GetForVersion(18242, 29471) }, -- Reins of the Black War Tiger
			},
			[HORDE_DIFF] = {
				{ 1, 19029 },           -- Horn of the Frostwolf Howler
				{ 3, GetForVersion(18245, 29469) }, -- Horn of the Black War Wolf
				{ 4, GetForVersion(18247, 29466) }, -- Black War Kodo
				{ 5, GetForVersion(18246, 29472) }, -- Whistle of the Black War Raptor
				{ 6, GetForVersion(18248, 29470) }, -- Red Skeletal Warhorse
			},
		},
		{ -- Drops
			name = AL["Drops"],
			[NORMAL_DIFF] = {
				{ 1, 13335 }, -- Deathcharger's Reins
				{ 3, 19872 }, -- Swift Razzashi Raptor
				{ 5, 19902 }, -- Swift Zulian Tiger
			},
		},
		{ -- Reputation
			name = AL["Reputation"],
			[ALLIANCE_DIFF] = {
				{ 1, 13086 }, -- Reins of the Winterspring Frostsaber
			}
		},
		{
			name = ALIL["Special"],
			[NORMAL_DIFF] = {
				{ 1, 21176 }, -- Black Qiraji Resonating Crystal
				{ 3, 23720 }, -- Riding Turtle
			},
		},
		{ -- AQ40
			MapID = 3428,
			[NORMAL_DIFF] = {
				{ 1, 21218 }, -- Blue Qiraji Resonating Crystal
				{ 2, 21323 }, -- Green Qiraji Resonating Crystal
				{ 3, 21321 }, -- Red Qiraji Resonating Crystal
				{ 4, 21324 }, -- Yellow Qiraji Resonating Crystal
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Vendor"],
			[ALLIANCE_DIFF] = {
				{ 1, 81185, nil, nil, S(81185) }, -- Wildhammer Gryphon
				{ 2, 81186, nil, nil, S(81186) }, -- Armored Wildhammer Gryphon
				{ 3, 81192, nil, nil, S(81192) }, -- Black Scrapforged Mechaspider
				{ 4, 81193, nil, nil, S(81193) }, -- Blue Scrapforged Mechaspider
				{ 5, 81194, nil, nil, S(81194) }, -- Green Scrapforged Mechaspider
				{ 6, 81195, nil, nil, S(81195) }, -- Red Scrapforged Mechaspider
				{ 7, 51252, nil, nil, S(51252) }, -- Bronze Drake
				{ 8, 81233, nil, nil, S(81233) }, -- Armored Ironforge Ram
				{ 9, 80446, nil, nil, S(80446) }, -- Armored Nightsaber
				{ 10, 81224, nil, nil, S(81224) }, -- Dalaran Warhorse
				{ 11, 30000, nil, nil, S(30000) }, -- Black Tournament Charger
				{ 12, 81225, nil, nil, S(81225) }, -- Armored Stormwind Warhorse
				{ 13, 80457, nil, nil, S(80457) }, -- Armored Thalassian Unicorn
				{ 14, 80458, nil, nil, S(80458) }, -- Ornate Thalassian Unicorn
				{ 15, 80459, nil, nil, S(80459) }, -- White Thalassian Unicorn
				{ 16, 30005, nil, nil, S(30005) }, -- Swamp Riding Crocolisk
			},
			[HORDE_DIFF] = {
				{ 1, 80460, nil, nil, S(80460) }, -- Red Rocket Car
				{ 2, 80461, nil, nil, S(80461) }, -- Green Rocket Car
				{ 3, 80462, nil, nil, S(80462) }, -- Blue Rocket Car
				{ 4, 51252, nil, nil, S(51252) }, -- Bronze Drake
				{ 5, 81241, nil, nil, S(81241) }, -- Armored Orgrimmar Wolf
				{ 6, 81198, nil, nil, S(81198) }, -- Armored Thunder Bluff Kodo
				{ 7, 81237, nil, nil, S(81237) }, -- Chieftain's Kodo
				{ 8, 81244, nil, nil, S(81244) }, -- Armored Ebon Deathcharger
				{ 9, 81245, nil, nil, S(81245) }, -- Armored Crimson Deathcharger
				{ 10, 81246, nil, nil, S(81246) }, -- Armored Emerald Deathcharger
				{ 11, 81247, nil, nil, S(81247) }, -- Armored Ivory Deathcharger
				{ 12, 81190, nil, nil, S(81190) }, -- Red Shredder X-0524A
				{ 13, 81191, nil, nil, S(81191) }, -- Green Shredder X-0524B
				{ 14, 81182, nil, nil, S(81182) }, -- Armored Darkspear Raptor
				{ 15, 30005, nil, nil, S(30005) }, -- Swamp Riding Crocolisk
				{ 16, 80433, nil, nil, S(80433) }, -- Black Bear
				{ 17, 80438, nil, nil, S(80438) }, -- Brown Bear
				{ 18, 81226, nil, nil, S(81226) }, -- Armored Brown Bear
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Drops"].." & "..AL["Quest"],
			[NORMAL_DIFF] = {
				{ 1, 30017, nil, nil, S(30017) }, -- Onyxian Drake
				{ 2, 30018, nil, nil, S(30018) }, -- Emerald Drake
				{ 3, 36551, nil, nil, S(36551) }, -- Black Drake
				{ 4, 36666, nil, nil, S(36666) }, -- Plagued Riding Spider
				{ 5, 50426, nil, nil, S(50426) }, -- Zebra
				{ 6, 69170, nil, nil, S(69170) }, -- Ivory Boar
				{ 7, 83157, nil, nil, S(83157) }, -- Greymane Charger
				{ 8, 92080, nil, nil, S(92080) }, -- Molten Corehound
				{ 9, 92082, nil, nil, S(92082) }, -- Felforged Dreadhound
				{ 10, 50071, nil, nil, S(50071) }, -- Ivory Tallstrider
				{ 11, 50535, nil, nil, S(50535) }, -- Nordrassil Stag
				{ 12, 81250, nil, nil, S(81250) }, -- Reinforced Black Pounder
				{ 13, 81251, nil, nil, S(81251) }, -- Reinforced Blue Pounder
				{ 14, 81252, nil, nil, S(81252) }, -- Reinforced Green Pounder
				{ 15, 81253, nil, nil, S(81253) }, -- Reinforced Red Pounder
				{ 16, 30022, nil, nil, S(30022) }, -- Dark Iron Scorpid
				{ 17, 30040, nil, nil, S(30040) }, -- Admiral Grumbleshell
				{ 18, 50072, nil, nil, S(50072) }, -- Brown Tallstrider
				{ 19, 50073, nil, nil, S(50073) }, -- Gray Tallstrider
				{ 20, 51249, nil, nil, S(51249) }, -- Snowball
				{ 21, 80692, nil, nil, S(80692) }, -- Immortal Champion's Charger
				{ 22, 81242, nil, nil, S(81242) }, -- Cloudwing Hippogryph
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Shop, events & unlisted"],
			[NORMAL_DIFF] = {
				{ 1, 30003 }, -- Marsh Riding Crocolisk
				{ 2, 30008 }, -- Dark Riding Crab
				{ 3, 30009 }, -- Vermillion Riding Crab
				{ 4, 30010 }, -- Infinite Crustacean
				{ 5, 30011 }, -- Diamond Crustacean
				{ 6, 30012 }, -- Black Thunder Lizard
				{ 7, 30013 }, -- Azure Thunder Lizard
				{ 8, 30014 }, -- Green Thunder Lizard
				{ 9, 30015 }, -- Pale Thunder Lizard
				{ 10, 30016 }, -- Red Thunder Lizard
				{ 11, 30019 }, -- Beige Riding Scorpid
				{ 12, 30020 }, -- Black Riding Scorpid
				{ 13, 30021 }, -- Blue Riding Scorpid
				{ 14, 30024 }, -- Red Riding Scorpid
				{ 15, 30025 }, -- Silver Riding Scorpid
				{ 16, 30026 }, -- Desert Riding Scorpid
				{ 17, 36665 }, -- Winter Veil Hippogryph
				{ 18, 48660 }, -- Spectral Steed
				{ 19, 50066 }, -- Steel Mechanostrider
				{ 20, 50074 }, -- Pink Tallstrider
				{ 21, 50075 }, -- Purple Tallstrider
				{ 22, 50076 }, -- Turquoise Tallstrider
				{ 23, 50399 }, -- White Unicorn
				{ 24, 50400 }, -- Zhevra
				{ 25, 50401 }, -- Armored Ivory Raptor
				{ 26, 50402 }, -- Armored Violet Raptor
				{ 27, 50403 }, -- Armored Red Raptor
				{ 28, 50404 }, -- Armored Obsidian Raptor
				{ 29, 50405 }, -- Spectral Gryphon Essence
				{ 30, 50406 }, -- Shadowhorn Stag
				{ 101, 50407 }, -- Twilight Unicorn
				{ 102, 50536 }, -- Twilight
				{ 103, 65422 }, -- Blood Ring Dragonhawk
				{ 104, 69171 }, -- Plagued Boar
				{ 105, 69172 }, -- Armored Brown Boar
				{ 106, 69173 }, -- Black Boar
				{ 107, 80425 }, -- White Stag
				{ 108, 80430 }, -- Azure Spectral Tiger
				{ 109, 80431 }, -- Magic Rooster
				{ 110, 80432 }, -- Magic Broom
				{ 111, 80443 }, -- Armored Brewfest Ram
				{ 112, 80447 }, -- Horde Worg
				{ 113, 80449 }, -- Armored Black Steed
				{ 114, 80455 }, -- Brewfest Kodo
				{ 115, 81091 }, -- Big Blizzard Bear
				{ 116, 81100 }, -- Raven Lord
				{ 117, 81102 }, -- Darkmoon Dancing Bear
				{ 118, 81120 }, -- Long-Forgotten Hippogryph
				{ 119, 81121 }, -- Cenarion Hippogryph
				{ 120, 81153 }, -- Armored Purple Bear
				{ 121, 81154 }, -- Armored Black Bear
				{ 122, 81155 }, -- Armored Red Bear
				{ 123, 81156 }, -- Blackstone Dragon Guard
				{ 124, 81158 }, -- Armored Frostmane Bear
				{ 125, 81227 }, -- Striped Dawnsaber
				{ 126, 81231 }, -- Tamed Rak'Shiri
				{ 127, 81232 }, -- Azure Frostsaber
				{ 128, 81234 }, -- Brewfest Ram
				{ 129, 81235 }, -- Vermilion Deathcharger
				{ 130, 81236 }, -- Armored Grey Steed
				{ 201, 81238 }, -- Turbo-Charged Flying Machine
				{ 202, 81239 }, -- Happy Dalaran Cloud
				{ 203, 81240 }, -- Dalaran Rain Cloud
				{ 204, 83150 }, -- Big Turtle WoW Bear
				{ 205, 83151 }, -- Black Spectral Tiger
				{ 206, 83152 }, -- Green Spectral Tiger
				{ 207, 83153 }, -- Ice Raptor
				{ 208, 83154 }, -- Armored Ice Raptor
				{ 209, 83155 }, -- Scarlet Charger
				{ 210, 83156 }, -- Kul Tiran Warhorse
				{ 211, 83158 }, -- Brown Zhevra
				{ 212, 83159 }, -- Grim Totem Kodo
				{ 213, 83475 }, -- Lovely Pink Pony
				{ 214, 83476 }, -- Lovely Pink Furline
				{ 215, 83477 }, -- Lovely Pink Talbuk
				{ 216, 83520 }, -- Marshmallow
				{ 217, 92017 }, -- White Riding Talbuk
				{ 218, 92018 }, -- Dark Riding Talbuk
				{ 219, 92050 }, -- Celestial Steed
				{ 220, 92051 }, -- Invincible
				{ 221, 92052 }, -- Crimson Spectral Tiger
			},
		},
	},
}

data["Companions"] = {
	name = ALIL["Companions"],
	ContentType = COLLECTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.COMPANIONS,
	items = {
		{
			name = AL["Crafting"],
			[NORMAL_DIFF] = {
				{ 1, 15996 }, -- Lifelike Mechanical Toad
				{ 2, 11826 }, -- Lil' Smoky
				{ 3, 4401 }, -- Mechanical Squirrel Box
				{ 4, 11825 }, -- Pet Bombling
				{ 5, 21277 }, -- Tranquil Mechanical Yeti
			},
		},
		{
			name = AL["Drops"],
			[NORMAL_DIFF] = {
				{ 1,  8494 }, -- Parrot Cage (Hyacinth Macaw)
				{ 2,  8492 }, -- Parrot Cage (Green Wing Macaw)
				{ 4,  8498 }, -- Tiny Emerald Whelpling
				{ 5,  8499 }, -- Tiny Crimson Whelpling
				{ 6,  10822 }, -- Dark Whelpling
				{ 8,  8490 }, -- Cat Carrier (Siamese)
				{ 9,  8491 }, -- Cat Carrier (Black Tabby)
				{ 16, 20769 }, -- Disgusting Oozeling
				{ 17, 11110 }, -- Chicken Egg
			},
		},
		{
			name = AL["Quest"],
			[NORMAL_DIFF] = {
				{ 1, 12264 }, -- Worg Carrier
				{ 2, 11474 }, -- Sprite Darter Egg
				{ 3, 12529 }, -- Smolderweb Carrier
				{ 4, 10398 }, -- Mechanical Chicken
			},
		},
		{
			name = AL["Vendor"],
			[NORMAL_DIFF] = {
				{ 1,  11023 }, -- Ancona Chicken
				{ 2,  10393 }, -- Cockroach
				{ 3,  10394 }, -- Prairie Dog Whistle
				{ 4,  10392 }, -- Crimson Snake
				{ 5,  8497 }, -- Rabbit Crate (Snowshoe)
				{ 7,  10360 }, -- Black Kingsnake
				{ 8,  10361 }, -- Brown Snake
				{ 10, 8500 }, -- Great Horned Owl
				{ 11, 8501 }, -- Hawk Owl
				{ 16, 8485 }, -- Cat Carrier (Bombay)
				{ 17, 8486 }, -- Cat Carrier (Cornish Rex)
				{ 18, 8487 }, -- Cat Carrier (Orange Tabby)
				{ 19, 8490 }, -- Cat Carrier (Siamese)
				{ 20, 8488 }, -- Cat Carrier (Silver Tabby)
				{ 21, 8489 }, -- Cat Carrier (White Kitten)
				{ 23, 8496 }, -- Parrot Cage (Cockatiel)
				{ 24, 8495 }, -- Parrot Cage (Senegal)
				{ 26, 11026 }, -- Tree Frog Box
				{ 27, 11027 }, -- Wood Frog Box
			},
		},
		{
			name = AL["World Events"],
			[NORMAL_DIFF] = {
				{ 1,  21305 }, -- Red Helper Box
				{ 2,  21301 }, -- Green Helper Box
				{ 3,  21308 }, -- Jingling Bell
				{ 4,  21309 }, -- Snowman Kit
				{ 16, 22235 }, -- Truesilver Shafted Arrow
				{ 18, 23083 }, -- Captured Flame
				{ 20, 23015 }, -- Rat Cage
				{ 21, 22781 }, -- Polar Bear Collar
				{ 22, 23007 }, -- Piglet's Collar
				{ 23, 23002 }, -- Turtle Box
			},
		},
		{ -- Unobtainable
			name = AL["Unobtainable"],
			[NORMAL_DIFF] = {
				{ 1,  13582 }, -- Zergling Leash
				{ 2,  13584 }, -- Diablo Stone
				{ 3,  13583 }, -- Panda Collar
				{ 16, 22780 }, -- White Murloc Egg
				{ 17, 22114 }, -- Pink Murloc Egg
				{ 18, 20651 }, -- Orange Murloc Egg
				{ 19, 20371 }, -- Blue Murloc Egg
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Vendor"],
			[ALLIANCE_DIFF] = {
				{ 1, 81243, nil, nil, S(81243) }, -- Beaky
				{ 2, 50070, nil, nil, S(50070) }, -- Bronze Whelpling
				{ 3, 54002, nil, nil, S(54002) }, -- Bullfrog
				{ 4, 80006, nil, nil, S(80006) }, -- Arcane Elemental
				{ 5, 37024, nil, nil, S(37024) }, -- Baby Moonwhisper Elekk
				{ 6, 37057, nil, nil, S(37057) }, -- Swiftstar
				{ 7, 37058, nil, nil, S(37058) }, -- Grumbles
				{ 8, 37059, nil, nil, S(37059) }, -- Whitebranch
				{ 9, 37060, nil, nil, S(37060) }, -- Rufflebeak
				{ 10, 81254, nil, nil, S(81254) }, -- Water Waveling
				{ 11, 54008, nil, nil, S(54008) }, -- Pond Frog
				{ 12, 37072, nil, nil, S(37072) }, -- Palatinate Pebble
				{ 13, 50078, nil, nil, S(50078) }, -- Dart Frog
				{ 14, 80000, nil, nil, S(80000) }, -- Golden Dragonhawk Hatchling
				{ 15, 80001, nil, nil, S(80001) }, -- Thalassian Tender
				{ 16, 80003, nil, nil, S(80003) }, -- Black-Footed Fox
				{ 17, 80007, nil, nil, S(80007) }, -- Enchanted Broom
				{ 18, 37071, nil, nil, S(37071) }, -- Toothy
			},
			[HORDE_DIFF] = {
				{ 1, 50070, nil, nil, S(50070) }, -- Bronze Whelpling
				{ 2, 54002, nil, nil, S(54002) }, -- Bullfrog
				{ 3, 80006, nil, nil, S(80006) }, -- Arcane Elemental
				{ 4, 37024, nil, nil, S(37024) }, -- Baby Moonwhisper Elekk
				{ 5, 37057, nil, nil, S(37057) }, -- Swiftstar
				{ 6, 37058, nil, nil, S(37058) }, -- Grumbles
				{ 7, 37059, nil, nil, S(37059) }, -- Whitebranch
				{ 8, 37060, nil, nil, S(37060) }, -- Rufflebeak
				{ 9, 80878, nil, nil, S(80878) }, -- Amani Eagle
				{ 10, 81254, nil, nil, S(81254) }, -- Water Waveling
				{ 11, 54008, nil, nil, S(54008) }, -- Pond Frog
				{ 12, 37072, nil, nil, S(37072) }, -- Palatinate Pebble
				{ 13, 50078, nil, nil, S(50078) }, -- Dart Frog
				{ 14, 50068, nil, nil, S(50068) }, -- Green Water Snake
				{ 15, 81183, nil, nil, S(81183) }, -- Sunscale Hatchling
				{ 16, 37071, nil, nil, S(37071) }, -- Toothy
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Drops"].." & "..AL["Quest"],
			[NORMAL_DIFF] = {
				{ 1, 37000, nil, nil, S(37000) }, -- Webwood Hatchling
				{ 2, 37001, nil, nil, S(37001) }, -- Wildthorn Hatchling
				{ 3, 37002, nil, nil, S(37002) }, -- Lava Hatchling
				{ 4, 37003, nil, nil, S(37003) }, -- Tarantula Hatchling
				{ 5, 37004, nil, nil, S(37004) }, -- Timberweb Hatchling
				{ 6, 37005, nil, nil, S(37005) }, -- Mistbark Hatchling
				{ 7, 37006, nil, nil, S(37006) }, -- Skitterweb Hatchling
				{ 8, 37007, nil, nil, S(37007) }, -- Black Widow Hatchling
				{ 9, 37008, nil, nil, S(37008) }, -- Night Web Hatchling
				{ 10, 37009, nil, nil, S(37009) }, -- Cavernweb Hatchling
				{ 11, 37010, nil, nil, S(37010) }, -- Razzashi Hatchling
				{ 12, 37011, nil, nil, S(37011) }, -- Araxxna's Hatchling
				{ 13, 37012, nil, nil, S(37012) }, -- Maexxna's Hatchling
				{ 14, 37013, nil, nil, S(37013) }, -- Darkmist Hatchling
				{ 15, 50069, nil, nil, S(50069) }, -- Scarlet Snake
				{ 16, 50079, nil, nil, S(50079) }, -- Island Frog
				{ 17, 50083, nil, nil, S(50083) }, -- Azure Whelpling
				{ 18, 51739, nil, nil, S(51739) }, -- Little Ball of Spider Web
				{ 19, 51858, nil, nil, S(51858) }, -- Tirisfal Bat
				{ 20, 54000, nil, nil, S(54000) }, -- Azure Frog
				{ 21, 54001, nil, nil, S(54001) }, -- Dream Frog
				{ 22, 54003, nil, nil, S(54003) }, -- Infinite Frog
				{ 23, 54004, nil, nil, S(54004) }, -- Poison Frog
				{ 24, 54005, nil, nil, S(54005) }, -- Snow Frog
				{ 25, 54007, nil, nil, S(54007) }, -- Golden Frog
				{ 26, 69000, nil, nil, S(69000) }, -- Gilnean Raven
				{ 27, 69001, nil, nil, S(69001) }, -- Tiny Warp Stalker
				{ 28, 80010, nil, nil, S(80010) }, -- Midnight
				{ 29, 81283, nil, nil, S(81283) }, -- Mr. Bigglesworth
				{ 30, 92020, nil, nil, S(92020) }, -- Spawn of Cla'ckora
				{ 101, 31829, nil, nil, S(31829) }, -- Billy
				{ 102, 51002, nil, nil, S(51002) }, -- Green Steam Tonk
				{ 103, 51003, nil, nil, S(51003) }, -- Purple Steam Tonk
				{ 104, 51221, nil, nil, S(51221) }, -- Lulu
				{ 105, 51251, nil, nil, S(51251) }, -- Hedwig
				{ 106, 51433, nil, nil, S(51433) }, -- Little Fawn
				{ 107, 81159, nil, nil, S(81159) }, -- Tiny Shore Crab
				{ 108, 84038, nil, nil, S(84038) }, -- Mini Krampus
				{ 109, 98800, nil, nil, S(98800) }, -- Buccaneer Bubbles
				{ 110, 98801, nil, nil, S(98801) }, -- Ozzy
				{ 111, 98923, nil, nil, S(98923) }, -- D'Dossy
				{ 112, 161, nil, nil, S(161) }, -- Angered Crustacean
				{ 113, 37061, nil, nil, S(37061) }, -- Wood Constrictor
				{ 114, 37062, nil, nil, S(37062) }, -- Yellow Wasp
				{ 115, 37063, nil, nil, S(37063) }, -- Dung Beetle
				{ 116, 37064, nil, nil, S(37064) }, -- Reclusive Spider
				{ 117, 37065, nil, nil, S(37065) }, -- Darkfeather Owl
				{ 118, 37066, nil, nil, S(37066) }, -- Shadewing Bat
				{ 119, 37067, nil, nil, S(37067) }, -- Tropical Monkey
				{ 120, 37068, nil, nil, S(37068) }, -- Vibrant Parrot
				{ 121, 37069, nil, nil, S(37069) }, -- Sludge Ooze
				{ 122, 37070, nil, nil, S(37070) }, -- Starsilk Moth
				{ 123, 50014, nil, nil, S(50014) }, -- Blitzen
				{ 124, 50058, nil, nil, S(50058) }, -- Black Piglet
				{ 125, 50067, nil, nil, S(50067) }, -- Albino Snake
				{ 126, 50082, nil, nil, S(50082) }, -- Snowy Owl
				{ 127, 51889, nil, nil, S(51889) }, -- Hyjal Bear Cub
				{ 128, 67000, nil, nil, S(67000) }, -- Lovely Pink Fox
				{ 129, 80004, nil, nil, S(80004) }, -- Cheeky Monkey
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Shop, events & unlisted"],
			[NORMAL_DIFF] = {
				{ 1, 41 }, -- Forest Wisp
				{ 2, 36500 }, -- Sunfire Fox
				{ 3, 36501 }, -- Tangerine Wind Serpent
				{ 4, 36502 }, -- Dark Wind Serpent
				{ 5, 36503 }, -- Emerald Wind Serpent
				{ 6, 36504 }, -- Azure Wind Serpent
				{ 7, 36505 }, -- Crimson Sabercat Cub
				{ 8, 36506 }, -- Alliance Lion Cub
				{ 9, 36507 }, -- Spot
				{ 10, 36508 }, -- Twilight Paws
				{ 11, 36509 }, -- Black Panther Cub
				{ 12, 36510 }, -- Tawny
				{ 13, 36511 }, -- Nightsaber Cub
				{ 14, 36512 }, -- Snow Cub
				{ 15, 36513 }, -- Stangletorn Tiger Cub
				{ 16, 36514 }, -- Frostsaber Cub
				{ 17, 36515 }, -- Cheetah Cub
				{ 18, 36516 }, -- Chestnut
				{ 19, 37050 }, -- Potato Fairy
				{ 20, 37051 }, -- Berry Squirrel
				{ 21, 37052 }, -- Pumpkin Marmot
				{ 22, 37053 }, -- Sand Hare
				{ 23, 37054 }, -- Verdant Melon Muncher
				{ 24, 37055 }, -- Wild Autumn Owl
				{ 25, 37056 }, -- Living Mushroom
				{ 26, 50013 }, -- Bone Golem
				{ 27, 50019 }, -- Moonkin Hatchling
				{ 28, 50077 }, -- Brightwing
				{ 29, 50080 }, -- Eagle Owl
				{ 30, 50081 }, -- Cottontail Rabbit
				{ 101, 50084 }, -- Kirin Tor Familiar
				{ 102, 50085 }, -- Frostwolf Ghostpup
				{ 103, 50200 }, -- Darkmoon Tonk
				{ 104, 50202 }, -- Egg of Turtlhu
				{ 105, 51007 }, -- Teldrassil Sproutling
				{ 106, 51259 }, -- Little Pony
				{ 107, 51260 }, -- Prince Herman II
				{ 108, 51891 }, -- Mysterious Fortune Teller
				{ 109, 51930 }, -- Caretaker Brambleclaw
				{ 110, 51931 }, -- Squire Boltfling
				{ 111, 54006 }, -- Pink Frog
				{ 112, 55027 }, -- Snowpeak Eagle
				{ 113, 55071 }, -- Ravenholdt Raven
				{ 114, 65425 }, -- Blood Ring Scorpion
				{ 115, 69002 }, -- Scotty
				{ 116, 69003 }, -- Flipper
				{ 117, 69004 }, -- Pengu
				{ 118, 69006 }, -- Glitterwing
				{ 119, 70016 }, -- Infinite Whelpling
				{ 120, 80410 }, -- High Elf Orphan Whistle
				{ 121, 81150 }, -- Phoenix Hatchling
				{ 122, 81151 }, -- Spectral Faeling
				{ 123, 81152 }, -- Tiny Pterodactyl
				{ 124, 81207 }, -- Dalaran Cloud Familiar
				{ 125, 81248 }, -- Finn the Shark
				{ 126, 81258 }, -- Spectral Cub
				{ 127, 83300 }, -- Lil' K.T.
				{ 128, 83301 }, -- Core Hound Pup
				{ 129, 83302 }, -- Lil' Ragnaros
				{ 130, 92016 }, -- Spotted Rabbit
				{ 201, 98900 }, -- Onyx Baby Octopus
				{ 202, 98901 }, -- Faceless Baby Octopus
				{ 203, 98902 }, -- Verdant Baby Octopus
				{ 204, 98903 }, -- Crimson Baby Octopus
				{ 205, 98904 }, -- Sandy Baby Octopus
				{ 206, 98905 }, -- Teal Baby Octopus
				{ 207, 98906 }, -- Void Baby Octopus
				{ 208, 98910 }, -- Ghostly Bubbles
				{ 209, 98911 }, -- Captain Ozzy
				{ 210, 98912 }, -- Ghostly Sandy Octopus
				{ 211, 98913 }, -- Crimson Buccaneer Octopus
				{ 212, 98914 }, -- Faceless Buccaneer Octopus
				{ 213, 98915 }, -- Teal Buccaneer Octopus
				{ 214, 98916 }, -- Ghostly Teal Octopus
				{ 215, 98917 }, -- Ghostly Teal Buccaneer Octopus
				{ 216, 98918 }, -- Onyx Buccaneer Octopus
				{ 217, 98919 }, -- Ghostly Onyx Octopus
				{ 218, 98920 }, -- Ghostly Onyx Buccaneer Octopus
				{ 219, 98921 }, -- Verdant Buccaneer Octopus
				{ 220, 98922 }, -- Ghostly Verdant Octopus
				{ 221, 98924 }, -- Void Buccaneer Octopus
				{ 222, 98925 }, -- Ghostly Void Octopus
				{ 223, 98926 }, -- Ghostly Void Buccaneer Octopus
			},
		},
	},
}

data["Tabards"] = {
	name = ALIL["Tabard"],
	ContentType = COLLECTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.TABARDS,
	items = {
		{
			name = ALIL["Tabard"],
			[NORMAL_DIFF] = {
				{ 1, 23192 }, -- Tabard of the Scarlet Crusade
				{ 2, 22999 }, -- Tabard of the Argent Dawn
			},
		},
		{ -- PvP
			name = AL["PvP"],
			[ALLIANCE_DIFF] = {
				{ 1,  15196 }, -- Private's Tabard
				{ 2,  15198 }, -- Knight's Colors
				{ 16, 19506 }, -- Silverwing Battle Tabard
				{ 17, 19032 }, -- Stormpike Battle Tabard
				{ 18, 20132 }, -- Arathor Battle Tabard
			},
			[HORDE_DIFF] = {
				{ 1,  15197 }, -- Scout's Tabard
				{ 2,  15199 }, -- Stone Guard's Herald
				{ 16, 19505 }, -- Warsong Battle Tabard
				{ 17, 19031 }, -- Frostwolf Battle Tabard
				{ 18, 20131 }, -- Battle Tabard of the Defilers
			},
		},
		{ -- Unobtainable Tabards
			name = AL["Unobtainable"],
			[NORMAL_DIFF] = {
				{ 1, 19160 }, -- Contest Winner's Tabard
				{ 3, 23705 }, -- Tabard of Flame
				{ 4, 23709 }, -- Tabard of Frost
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Vendor"],
			[ALLIANCE_DIFF] = {
				{ 1, 80301, nil, nil, S(80301) }, -- Cenarion Circle Tabard
				{ 2, 80312, nil, nil, S(80312) }, -- Wildhammer Tabard
				{ 3, 80305, nil, nil, S(80305) }, -- Darnassus Tabard
				{ 4, 80306, nil, nil, S(80306) }, -- Gnomeregan Tabard
				{ 5, 80303, nil, nil, S(80303) }, -- Ironforge Tabard
				{ 6, 81289, nil, nil, S(81289) }, -- Dalaran Tabard
				{ 7, 81077, nil, nil, S(81077) }, -- Theramore Tabard
				{ 8, 80317, nil, nil, S(80317) }, -- Quel'Thalas Tabard
				{ 9, 80300, nil, nil, S(80300) }, -- Time Warden's Tabard
				{ 10, 80320, nil, nil, S(80320) }, -- Stormwind Tabard
				{ 11, 109, nil, nil, S(109) }, -- Summer Collection of Unseen Fashion: Tabard
			},
			[HORDE_DIFF] = {
				{ 1, 80301, nil, nil, S(80301) }, -- Cenarion Circle Tabard
				{ 2, 33133, nil, nil, S(33133) }, -- Earthen Ring Tabard
				{ 3, 80307, nil, nil, S(80307) }, -- Orgrimmar Tabard
				{ 4, 80308, nil, nil, S(80308) }, -- Thunder Bluff Tabard
				{ 5, 80309, nil, nil, S(80309) }, -- Undercity Tabard
				{ 6, 81098, nil, nil, S(81098) }, -- Revantusk Tabard
				{ 7, 80300, nil, nil, S(80300) }, -- Time Warden's Tabard
				{ 8, 81089, nil, nil, S(81089) }, -- Durotar Labor Union Tabard
				{ 9, 80304, nil, nil, S(80304) }, -- Darkspear Tribe Tabard
				{ 10, 109, nil, nil, S(109) }, -- Summer Collection of Unseen Fashion: Tabard
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Drops"].." & "..AL["Quest"],
			[NORMAL_DIFF] = {
				{ 1, 61368, nil, nil, S(61368) }, -- Greymane Tabard
				{ 2, 82002, nil, nil, S(82002) }, -- Tabard of the Ashbringer
				{ 3, 61369, nil, nil, S(61369) }, -- Ravenshire Tabard
				{ 4, 80187, nil, nil, S(80187) }, -- Tabard of the Immortal Guardian
			},
		},
		{
			name = AL["OctoWoW"].." - "..AL["Shop, events & unlisted"],
			[NORMAL_DIFF] = {
				{ 1, 50038 }, -- Red Mageweave Tabard
				{ 2, 50044 }, -- Gold Mageweave Tabard
				{ 3, 50086 }, -- Stromgarde Tabard
				{ 4, 50087 }, -- Tabard of Kul Tiras
				{ 5, 50088 }, -- Theramore Tabard
				{ 6, 50089 }, -- Pilfered Dalaran Tabard
				{ 7, 50090 }, -- White Tabard of Stormwind
				{ 8, 50091 }, -- Black Mageweave Tabard
				{ 9, 50092 }, -- Tabard of the Crimson Legion
				{ 10, 50093 }, -- Tabard of Hearthglen
				{ 11, 50376 }, -- Hillsbrad Tabard
				{ 12, 80302 }, -- Illidari Tabard
				{ 13, 80310 }, -- Sin'dorei Tabard
				{ 14, 80311 }, -- Silverhand Tabard
				{ 15, 80314 }, -- Tabard of the Scourge
				{ 16, 80316 }, -- Steamwheedle Cartel Tabard
				{ 17, 80318 }, -- Warden Tabard
				{ 18, 81079 }, -- Gilded Scarlet Crusade Tabard
				{ 19, 81081 }, -- Tabard of Fury
				{ 20, 81082 }, -- Tabard of Brilliance
				{ 21, 81083 }, -- Tabard of Void
				{ 22, 81084 }, -- Tabard of Arcane
				{ 23, 81085 }, -- Tabard of Nature
				{ 24, 81086 }, -- Competition Tabard
				{ 25, 81087 }, -- Tabard of Summer Flames
				{ 26, 81088 }, -- Tabard of the Midsummer Solstice
				{ 27, 81201 }, -- Mag'har Tabardd
				{ 28, 81202 }, -- Moro'gai Tabard
				{ 29, 81203 }, -- Violet Eye Tabard
				{ 30, 81204 }, -- Illidari Tabard
				{ 101, 81205 }, -- Tabard of Discovery
			},
		},
	},
}

data["Legendarys"] = {
	name = AL["Legendarys"],
	ContentType = COLLECTIONS_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.LEGENDARYS,
	items = {
		{
			name = AL["Legendarys"],
			[NORMAL_ITTYPE] = {
				{ 1,  19019 }, -- Thunderfury, Blessed Blade of the Windseeker

				{ 3,  22631 }, -- Atiesh, Greatstaff of the Guardian / Priest
				{ 4,  22589 }, -- Atiesh, Greatstaff of the Guardian / Mage
				{ 5,  22630 }, -- Atiesh, Greatstaff of the Guardian / Warlock
				{ 6,  22632 }, -- Atiesh, Greatstaff of the Guardian / Druid

				{ 16, 17182 }, -- Sulfuras, Hand of Ragnaros

				{ 18, 21176 }, -- Black Qiraji Resonating Crystal
			},
		},
		{
			name = ALIL["Quest Item"],
			[NORMAL_ITTYPE] = {
				{ 1,  19018 }, -- Dormant Wind Kissed Blade
				{ 2,  19017 }, -- Essence of the Firelord
				{ 3,  19016 }, -- Vessel of Rebirth
				{ 4,  18564 }, -- Bindings of the Windseeker / Right
				{ 5,  18563 }, -- Bindings of the Windseeker / Left
				{ 7,  17204 }, -- Eye of Sulfuras
				{ 9,  17771 }, -- Elementium Bar
				{ 16, 22736 }, -- Andonisus, Reaper of Souls
				{ 17, 22737 }, -- Atiesh, Greatstaff of the Guardian
				{ 18, 22733 }, -- Staff Head of Atiesh
				{ 19, 22734 }, -- Base of Atiesh
				{ 20, 22727 }, -- Frame of Atiesh
				{ 21, 22726 }, -- Splinter of Atiesh
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_ITTYPE] = {
				{ 1, 61184, nil, nil, S(61184) }, -- The Scythe of Elune
				{ 2, 61732, nil, nil, S(61732) }, -- Eternal Dreamstone Shard
				{ 3, 61733, nil, nil, S(61733) }, -- Formula: Eternal Dreamstone Shard
			},
		},
		{
			name = AL["Unobtainable"],
			[NORMAL_ITTYPE] = {
				{ 1,  17782 }, -- Talisman of Binding Shard
				{ 16, 20221 }, -- Foror's Fabled Steed
			},
		},
	},
}

data["Darkmoon"] = {
	FactionID = 909,
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = LOAD_DIFF,
	ContentPhase = 3,
	items = {
		{ -- Exalted
			name = GetFactionInfoByID(909),
			[NORMAL_DIFF] = {
				{ 1,  19491, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 1200 }, -- Amulet of the Darkmoon
				{ 2,  19426, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 1200 }, -- Orb of the Darkmoon
				{ 4,  19293, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 50 }, -- Last Year's Mutton
				{ 5,  19291, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 50 }, -- Darkmoon Storage Box
				{ 7,  9249,  19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 40 }, -- Schematic: Steam Tonk Controller
				{ 8,  19296, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 40 }, -- Greater Darkmoon Prize
				{ 10, 19297, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 12 }, -- Lesser Darkmoon Prize
				{ 12, 19292, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 10 }, -- Last Month's Mutton
				{ 14, 19298, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 5 }, -- Minor Darkmoon Prize
				{ 15, 19295, 19182, [ATLASLOOTJOURNAL_IT_AMOUNT2] = 5 }, -- Darkmoon Flower
			},
		},
		{
			name = AL["Classic"],
			[NORMAL_DIFF] = {
				{ 1, 19228 }, -- Darkmoon Card: Blue Dragon
				{ 2, 19267 }, -- Darkmoon Card: Maelstrom
				{ 3, 19257 }, -- Darkmoon Card: Heroism
				{ 4, 19277 }, -- Darkmoon Card: Twisting Nether
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 50200, nil, nil, S(50200) }, -- Darkmoon Tonk
				{ 2, 81102, nil, nil, S(81102) }, -- Darkmoon Dancing Bear
			},
		},
	},
}

data["GurubashiArena"] = {
	name = AL["Gurubashi Arena"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- GurubashiArena
			name = AL["Gurubashi Arena"],
			[NORMAL_DIFF] = {
				{ 1,  18709 }, -- Arena Wristguards
				{ 2,  18710 }, -- Arena Bracers
				{ 3,  18711 }, -- Arena Bands
				{ 4,  18712 }, -- Arena Vambraces
				{ 16, 18706 }, -- Arena Master
			},
		},
	},
}

data["FishingExtravaganza"] = {
	name = AL["Stranglethorn Fishing Extravaganza"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{ -- FishingExtravaganza
			name = AL["Stranglethorn Fishing Extravaganza"],
			[NORMAL_DIFF] = {
				{ 1,  "INV_Box_01", nil, AL["First Prize"] },
				{ 2,  19970 }, -- Arcanite Fishing Pole
				{ 3,  19979 }, -- Hook of the Master Angler
				{ 5,  "INV_Box_01", nil, AL["Rare Fish"] },
				{ 6,  19805 }, -- Keefer's Angelfish
				{ 7,  19803 }, -- Brownell's Blue Striped Racer
				{ 8,  19806 }, -- Dezian Queenfish
				{ 9,  19808 }, -- Rockhide Strongfish
				{ 20, "INV_Box_01", nil, AL["Rare Fish Rewards"] },
				{ 21, 19972 }, -- Lucky Fishing Hat
				{ 22, 19969 }, -- Nat Pagle's Extreme Anglin' Boots
				{ 23, 19971 }, -- High Test Eternium Fishing Line
			},
		},
	},
}

data["LunarFestival"] = {
	name = AL["Lunar Festival"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{ -- LunarFestival1
			name = AL["Lunar Festival"],
			[NORMAL_DIFF] = {
				{ 1, 21100 }, -- Coin of Ancestry
				{ 3, 21157 }, -- Festive Green Dress
				{ 4, 21538 }, -- Festive Pink Dress
				{ 5, 21539 }, -- Festive Purple Dress
				{ 6, 21541 }, -- Festive Black Pant Suit
				{ 7, 21544 }, -- Festive Blue Pant Suit
				{ 8, 21543 }, -- Festive Teal Pant Suit
			},
		},
		{
			name = AL["Lunar Festival Fireworks Pack"],
			[NORMAL_DIFF] = {
				{ 1,  21558 }, -- Small Blue Rocket
				{ 2,  21559 }, -- Small Green Rocket
				{ 3,  21557 }, -- Small Red Rocket
				{ 4,  21561 }, -- Small White Rocket
				{ 5,  21562 }, -- Small Yellow Rocket
				{ 7,  21537 }, -- Festival Dumplings
				{ 8,  21713 }, -- Elune's Candle
				{ 16, 21589 }, -- Large Blue Rocket
				{ 17, 21590 }, -- Large Green Rocket
				{ 18, 21592 }, -- Large Red Rocket
				{ 19, 21593 }, -- Large White Rocket
				{ 20, 21595 }, -- Large Yellow Rocket
			}
		},
		{
			name = AL["Lucky Red Envelope"],
			[NORMAL_DIFF] = {
				{ 1,  21540 }, -- Elune's Lantern
				{ 2,  21536 }, -- Elune Stone
				{ 16, 21744 }, -- Lucky Rocket Cluster
				{ 17, 21745 }, -- Elder's Moonstone
			}
		},
		{ -- LunarFestival2
			name = AL["Plans"],
			[NORMAL_DIFF] = {
				{ 1,  21722 }, -- Pattern: Festival Dress
				{ 3,  21738 }, -- Schematic: Firework Launcher
				{ 5,  21724 }, -- Schematic: Small Blue Rocket
				{ 6,  21725 }, -- Schematic: Small Green Rocket
				{ 7,  21726 }, -- Schematic: Small Red Rocket
				{ 9,  21727 }, -- Schematic: Large Blue Rocket
				{ 10, 21728 }, -- Schematic: Large Green Rocket
				{ 11, 21729 }, -- Schematic: Large Red Rocket
				{ 16, 21723 }, -- Pattern: Festive Red Pant Suit
				{ 18, 21737 }, -- Schematic: Cluster Launcher
				{ 20, 21730 }, -- Schematic: Blue Rocket Cluster
				{ 21, 21731 }, -- Schematic: Green Rocket Cluster
				{ 22, 21732 }, -- Schematic: Red Rocket Cluster
				{ 24, 21733 }, -- Schematic: Large Blue Rocket Cluster
				{ 25, 21734 }, -- Schematic: Large Green Rocket Cluster
				{ 26, 21735 }, -- Schematic: Large Red Rocket Cluster
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 41701, nil, nil, S(41701) }, -- Elune's Gift
				{ 2, 41704, nil, nil, S(41704) }, -- Lunar Festival Gift Box
				{ 3, 50067, nil, nil, S(50067) }, -- Albino Snake
				{ 5, 91794, nil, nil, S(91794) }, -- Lunar Festival Lantern
				{ 6, 41700, nil, nil, S(41700) }, -- Lunar Token
				{ 8, 69130, nil, nil, S(69130) }, -- Traditional New Year Robes
				{ 9, 91790, nil, nil, S(91790) }, -- Dragon's Year Gift
				{ 10, 91791, nil, nil, S(91791) }, -- Dragon's Year Shirt
			},
		},
	},
}

data["Valentineday"] = {
	name = AL["Love is in the Air"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- Valentineday
			name = AL["Love is in the Air"],
			[NORMAL_DIFF] = {
				{ 1,  22206 }, -- Bouquet of Red Roses
				{ 3,  "INV_ValentinesBoxOfChocolates02", nil, AL["Gift of Adoration"] },
				{ 4,  22279 }, -- Lovely Black Dress
				{ 5,  22235 }, -- Truesilver Shafted Arrow
				{ 6,  22200 }, -- Silver Shafted Arrow
				{ 7,  22261 }, -- Love Fool
				{ 8,  22218 }, -- Handful of Rose Petals
				{ 9,  21813 }, -- Bag of Candies
				{ 11, "INV_Box_02",                      nil, AL["Box of Chocolates"] },
				{ 12, 22237 }, -- Dark Desire
				{ 13, 22238 }, -- Very Berry Cream
				{ 14, 22236 }, -- Buttermilk Delight
				{ 15, 22239 }, -- Sweet Surprise
				{ 16, 22276 }, -- Lovely Red Dress
				{ 17, 22278 }, -- Lovely Blue Dress
				{ 18, 22280 }, -- Lovely Purple Dress
				{ 19, 22277 }, -- Red Dinner Suit
				{ 20, 22281 }, -- Blue Dinner Suit
				{ 21, 22282 }, -- Purple Dinner Suit
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 67000, nil, nil, S(67000) }, -- Lovely Pink Fox
				{ 2, 83475, nil, nil, S(83475) }, -- Lovely Pink Pony
				{ 3, 83476, nil, nil, S(83476) }, -- Lovely Pink Furline
				{ 4, 83477, nil, nil, S(83477) }, -- Lovely Pink Talbuk
				{ 6, 51420, nil, nil, S(51420) }, -- Lovingly Crafted Chocolate Cake
				{ 7, 51257, nil, nil, S(51257) }, -- Lovely Heart-Shaped Box
				{ 8, 51258, nil, nil, S(51258) }, -- Large Lovely Hand-Made Bag
				{ 10, 80221, nil, nil, S(80221) }, -- Forever-Lovely Rose
				{ 11, 81110, nil, nil, S(81110) }, -- Flourishing Lovely Rose
				{ 12, 80666, nil, nil, S(80666) }, -- Rose Petal Pink
				{ 13, 81551, nil, nil, S(81551) }, -- Rose-Petal Dawn
				{ 14, 91780, nil, nil, S(91780) }, -- Lovely Green Shirt
			},
		},
	},
}
data["Noblegarden"] = {
	name = AL["Noblegarden"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{ -- Noblegarden
			name = AL["Brightly Colored Egg"],
			[NORMAL_DIFF] = {
				{ 1,  19028 }, -- Elegant Dress
				{ 2,  6833 }, -- White Tuxedo Shirt
				{ 3,  6835 }, -- Black Tuxedo Pants
				{ 16, 7807 }, -- Candy Bar
				{ 17, 7808 }, -- Chocolate Square
				{ 18, 7806 }, -- Lollipop
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 92011, nil, nil, S(92011) }, -- Lavender Spring Shirt
				{ 2, 92012, nil, nil, S(92012) }, -- Mint Spring Shirt
				{ 3, 92013, nil, nil, S(92013) }, -- Pink Spring Shirt
				{ 4, 92019, nil, nil, S(92019) }, -- Green Spring Shirt 
				{ 6, 92014, nil, nil, S(92014) }, -- Spring Chemise
				{ 7, 92015, nil, nil, S(92015) }, -- Traditional Spring Fan
				{ 8, 92016, nil, nil, S(92016) }, -- Spotted Rabbit
				{ 9, 50081, nil, nil, S(50081) }, -- Cottontail Rabbit
				{ 16, 196, nil, nil, S(196) }, -- Lemon Spring Shorts
				{ 17, 204, nil, nil, S(204) }, -- Peach Spring Shorts
				{ 18, 55342, nil, nil, S(55342) }, -- Cherry Spring Vest
				{ 19, 55343, nil, nil, S(55343) }, -- Lilac Spring Vest
				{ 20, 55344, nil, nil, S(55344) }, -- Willow Spring Vest
				{ 21, 55345, nil, nil, S(55345) }, -- Sage Spring Vest
				{ 22, 69128, nil, nil, S(69128) }, -- Robes of Spring
				{ 23, 83037, nil, nil, S(83037) }, -- Vibrant Spring Dress
				{ 24, 41254, nil, nil, S(41254) }, -- Formal Spring Green Waistcoat
				{ 25, 41288, nil, nil, S(41288) }, -- Black Tie Spring Green Waistcoat
				{ 26, 41524, nil, nil, S(41524) }, -- Spring Green Silk Skirt
			},
		},
	},
}

data["ChildrensWeek"] = {
	name = AL["Childrens Week"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- ChildrensWeek
			name = AL["Childrens Week"],
			[NORMAL_DIFF] = {
				{ 1, 23007 }, -- Piglet's Collar
				{ 2, 23015 }, -- Rat Cage
				{ 3, 23002 }, -- Turtle Box
				{ 4, 23022 }, -- Curmudgeon's Payoff
			},
		},
	},
}

data["MidsummerFestival"] = {
	name = AL["Midsummer Festival"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- MidsummerFestival
			name = AL["Midsummer Festival"],
			[NORMAL_DIFF] = {
				{ 1,  23379 }, -- Cinder Bracers
				{ 3,  23323 }, -- Crown of the Fire Festival
				{ 4,  23324 }, -- Mantle of the Fire Festival
				{ 6,  23083 }, -- Captured Flame
				{ 7,  23247 }, -- Burning Blossom
				{ 8,  23246 }, -- Fiery Festival Brew
				{ 9,  23435 }, -- Elderberry Pie
				{ 10, 23327 }, -- Fire-toasted Bun
				{ 11, 23326 }, -- Midsummer Sausage
				{ 12, 23211 }, -- Toasted Smorc
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 81087, nil, nil, S(81087) }, -- Tabard of Summer Flames
				{ 2, 81088, nil, nil, S(81088) }, -- Tabard of the Midsummer Solstice
				{ 3, 81111, nil, nil, S(81111) }, -- Pants of the Midsummer Solstice
				{ 4, 81112, nil, nil, S(81112) }, -- Pants of the Fire Festival
				{ 5, 81115, nil, nil, S(81115) }, -- Shoes of the Fire Festival
				{ 6, 50046, nil, nil, S(50046) }, -- Dress of the Fire Festival
				{ 7, 50047, nil, nil, S(50047) }, -- Sandals of Summer
				{ 8, 41642, nil, nil, S(41642) }, -- Solstice Bands
				{ 9, 41662, nil, nil, S(41662) }, -- Solstice Kilt
				{ 11, 51052, nil, nil, S(51052) }, -- Blue Summer Shirt
				{ 12, 81113, nil, nil, S(81113) }, -- Blue Summer Shirt
				{ 13, 81114, nil, nil, S(81114) }, -- Red Summer Shirt
			},
		},
	},
}

data["HarvestFestival"] = {
	name = AL["Harvest Festival"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{ -- HarvestFestival
			name = AL["Harvest Festival"],
			[NORMAL_DIFF] = {
				{ 1,  19697 }, -- Bounty of the Harvest
				{ 2,  20009 }, -- For the Light!
				{ 3,  20010 }, -- The Horde's Hellscream
				{ 16, 19995 }, -- Harvest Boar
				{ 17, 19996 }, -- Harvest Fish
				{ 18, 19994 }, -- Harvest Fruit
				{ 19, 19997 }, -- Harvest Nectar
			},
		},
	},
}

data["Halloween"] = {
	name = AL["Hallow's End"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.HALLOWEEN,
	items = {
		{ -- Halloween1
			name = AL["Hallow's End"].." - "..AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1,  20400 }, -- Pumpkin Bag
				{ 3,  18633 }, -- Styleen's Sour Suckerpop
				{ 4,  18632 }, -- Moonbrook Riot Taffy
				{ 5,  18635 }, -- Bellara's Nutterbar
				{ 6,  20557 }, -- Hallow's End Pumpkin Treat
				{ 8,  20389 }, -- Candy Corn
				{ 9,  20388 }, -- Lollipop
				{ 10, 20390 }, -- Candy Bar
			},
		},
		{ -- Halloween1
			name = AL["Hallow's End"].." - "..AL["Wands"],
			[NORMAL_DIFF] = {
				{ 1, 20410 }, -- Hallowed Wand - Bat
				{ 2, 20409 }, -- Hallowed Wand - Ghost
				{ 3, 20399 }, -- Hallowed Wand - Leper Gnome
				{ 4, 20398 }, -- Hallowed Wand - Ninja
				{ 5, 20397 }, -- Hallowed Wand - Pirate
				{ 6, 20413 }, -- Hallowed Wand - Random
				{ 7, 20411 }, -- Hallowed Wand - Skeleton
				{ 8, 20414 }, -- Hallowed Wand - Wisp
			},
		},
		{ -- Halloween3
			name = AL["Hallow's End"].." - "..AL["Masks"],
			[NORMAL_DIFF] = {
				{ 1,  20561 }, -- Flimsy Male Dwarf Mask
				{ 2,  20391 }, -- Flimsy Male Gnome Mask
				{ 3,  20566 }, -- Flimsy Male Human Mask
				{ 4,  20564 }, -- Flimsy Male Nightelf Mask
				{ 5,  20570 }, -- Flimsy Male Orc Mask
				{ 6,  20572 }, -- Flimsy Male Tauren Mask
				{ 7,  20568 }, -- Flimsy Male Troll Mask
				{ 8,  20573 }, -- Flimsy Male Undead Mask
				{ 16, 20562 }, -- Flimsy Female Dwarf Mask
				{ 17, 20392 }, -- Flimsy Female Gnome Mask
				{ 18, 20565 }, -- Flimsy Female Human Mask
				{ 19, 20563 }, -- Flimsy Female Nightelf Mask
				{ 20, 20569 }, -- Flimsy Female Orc Mask
				{ 21, 20571 }, -- Flimsy Female Tauren Mask
				{ 22, 20567 }, -- Flimsy Female Troll Mask
				{ 23, 20574 }, -- Flimsy Female Undead Mask
			},
		},
		{
			name = AL["Hallow's End"].." - "..AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 37052, nil, nil, S(37052) }, -- Pumpkin Marmot
				{ 2, 51325, nil, nil, S(51325) }, -- Elwynn Pumpkin
				{ 3, 51706, nil, nil, S(51706) }, -- Country Pumpkin Seeds
				{ 4, 51710, nil, nil, S(51710) }, -- Plump Country Pumpkin
			},
		},
	},
}

data["WinterVeil"] = {
	name = AL["Feast of Winter Veil"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{ -- Winterviel1
			name = AL["Misc"],
			[NORMAL_DIFF] = {
				{ 1,  21525 }, -- Green Winter Hat
				{ 2,  21524 }, -- Red Winter Hat
				{ 16, 17712 }, -- Winter Veil Disguise Kit
				{ 17, 17202 }, -- Snowball
				{ 18, 21212 }, -- Fresh Holly
				{ 19, 21519 }, -- Mistletoe
			},
		},
		{
			name = AL["Gaily Wrapped Present"],
			[NORMAL_DIFF] = {
				{ 1, 21301 }, -- Green Helper Box
				{ 2, 21308 }, -- Jingling Bell
				{ 3, 21305 }, -- Red Helper Box
				{ 4, 21309 }, -- Snowman Kit
			},
		},
		{
			name = AL["Festive Gift"],
			[NORMAL_DIFF] = {
				{ 1, 21328 }, -- Wand of Holiday Cheer
			},
		},
		{
			name = AL["Smokywood Pastures Special Gift"],
			[NORMAL_DIFF] = {
				{ 1,  17706 }, -- Plans: Edge of Winter
				{ 2,  17725 }, -- Formula: Enchant Weapon - Winter's Might
				{ 3,  17720 }, -- Schematic: Snowmaster 9000
				{ 4,  17722 }, -- Pattern: Gloves of the Greatfather
				{ 5,  17709 }, -- Recipe: Elixir of Frost Power
				{ 6,  17724 }, -- Pattern: Green Holiday Shirt
				{ 16, 21325 }, -- Mechanical Greench
				{ 17, 21213 }, -- Preserved Holly
			},
		},
		{
			name = AL["Gently Shaken Gift"],
			[NORMAL_DIFF] = {
				{ 1, 21235 }, -- Winter Veil Roast
				{ 2, 21241 }, -- Winter Veil Eggnog
			},
		},
		{
			name = AL["Smokywood Pastures"],
			[NORMAL_DIFF] = {
				{ 1,  17201 }, -- Recipe: Egg Nog
				{ 2,  17200 }, -- Recipe: Gingerbread Cookie
				{ 3,  17344 }, -- Candy Cane
				{ 4,  17406 }, -- Holiday Cheesewheel
				{ 5,  17407 }, -- Graccu's Homemade Meat Pie
				{ 6,  17408 }, -- Spicy Beefstick
				{ 7,  17404 }, -- Blended Bean Brew
				{ 8,  17405 }, -- Green Garden Tea
				{ 9,  17196 }, -- Holiday Spirits
				{ 10, 17403 }, -- Steamwheedle Fizzy Spirits
				{ 11, 17402 }, -- Greatfather's Winter Ale
				{ 12, 17194 }, -- Holiday Spices
				{ 16, 17303 }, -- Blue Ribboned Wrapping Paper
				{ 17, 17304 }, -- Green Ribboned Wrapping Paper
				{ 18, 17307 }, -- Purple Ribboned Wrapping Paper
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, 93080, nil, nil, S(93080) }, -- Sack of Winter Veil Presents
				{ 2, 51249, nil, nil, S(51249) }, -- Snowball
				{ 3, 50014, nil, nil, S(50014) }, -- Blitzen
				{ 4, 50082, nil, nil, S(50082) }, -- Snowy Owl
				{ 5, 54005, nil, nil, S(54005) }, -- Snow Frog
				{ 7, 92010, nil, nil, S(92010) }, -- Holiday Cache
				{ 8, 92110, nil, nil, S(92110) }, -- Grand Holiday Cache
				{ 10, 84038, nil, nil, S(84038) }, -- Mini Krampus
				{ 11, 36665, nil, nil, S(36665) }, -- Winter Veil Hippogryph
				{ 12, 51250, nil, nil, S(51250) }, -- Miniature Winter Veil Tree
				{ 13, 51255, nil, nil, S(51255) }, -- Toy Train Set
				{ 16, 61089, nil, nil, S(61089) }, -- The Great Sack of Winter Veil
				{ 17, 51254, nil, nil, S(51254) }, -- Empty Festive Bag
				{ 18, 61087, nil, nil, S(61087) }, -- Winter Veil Branch
				{ 19, 61088, nil, nil, S(61088) }, -- Greatfather Winter's Belt
				{ 20, 60983, nil, nil, S(60983) }, -- Winter Veil Brew
				{ 22, 41667, nil, nil, S(41667) }, -- Winter Veil Tree
				{ 23, 41670, nil, nil, S(41670) }, -- Gingerbread Bulwark
				{ 24, 41637, nil, nil, S(41637) }, -- Festive Top Hat
				{ 25, 41643, nil, nil, S(41643) }, -- Festive Frostwolf Bands
				{ 26, 41663, nil, nil, S(41663) }, -- Festive Frostwolf Kilt
				{ 27, 41645, nil, nil, S(41645) }, -- Winter Veil Bands
				{ 28, 41665, nil, nil, S(41665) }, -- Winter Veil Kilt
				{ 29, 41661, nil, nil, S(41661) }, -- Krampus's Little Helper Suit
				{ 101, 41082, nil, nil, S(41082) }, -- Winter Veil Velvet Gown
				{ 102, 41083, nil, nil, S(41083) }, -- Holiday Velvet Gown
				{ 103, 41086, nil, nil, S(41086) }, -- Mistletoe Gown
				{ 104, 41096, nil, nil, S(41096) }, -- Greatfather's Boots
				{ 105, 41204, nil, nil, S(41204) }, -- Greatfather's Garb
				{ 106, 41207, nil, nil, S(41207) }, -- Greatfather's Raiment
				{ 107, 41097, nil, nil, S(41097) }, -- Candy Cane Boots
			},
		},
	},
}

data["ElementalInvasions"] = {
	name = AL["Elemental Invasions"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	ContentPhase = 2.5,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- ElementalInvasion
			name = AL["Elemental Invasions"],
			[NORMAL_DIFF] = {
				{ 1,  "INV_Box_01", nil, AL["Baron Charr"] },
				{ 2,  18671 }, -- Baron Charr's Sceptre
				{ 3,  19268 }, -- Ace of Elementals
				{ 4,  18672 }, -- Elemental Ember
				{ 6,  "INV_Box_01", nil, AL["Princess Tempestria"] },
				{ 7,  18678 }, -- Tempestria's Frozen Necklace
				{ 8,  19268 }, -- Ace of Elementals
				{ 9,  21548 }, -- Pattern: Stormshroud Gloves
				{ 10, 18679 }, -- Frigid Ring
				{ 16, "INV_Box_01", nil, AL["Avalanchion"] },
				{ 17, 18673 }, -- Avalanchion's Stony Hide
				{ 18, 19268 }, -- Ace of Elementals
				{ 19, 18674 }, -- Hardened Stone Band
				{ 21, "INV_Box_01", nil, AL["The Windreaver"] },
				{ 22, 18676 }, -- Sash of the Windreaver
				{ 23, 19268 }, -- Ace of Elementals
				{ 24, 21548 }, -- Pattern: Stormshroud Gloves
				{ 25, 18677 }, -- Zephyr Cloak
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, AL["Baron Charr"], nil },
				{ 2, 83550, nil, nil, S(83550) }, -- Primordial Flame
				{ 3, 80849, nil, nil, S(80849) }, -- Living Ember Pendant
				{ 4, 80850, nil, nil, S(80850) }, -- Circlet of the Living Volcano
				{ 6, "INV_Box_01", nil, AL["Princess Tempestria"], nil },
				{ 7, 83552, nil, nil, S(83552) }, -- Unmelting Ice
				{ 8, 80843, nil, nil, S(80843) }, -- Tideturner Boots
				{ 9, 80844, nil, nil, S(80844) }, -- Tempestria's Frozen Heart
				{ 11, "INV_Box_01", nil, AL["Avalanchion"], nil },
				{ 12, 83551, nil, nil, S(83551) }, -- Evershifting Stone
				{ 13, 80851, nil, nil, S(80851) }, -- Earthclad Bracers
				{ 14, 80852, nil, nil, S(80852) }, -- Earthshard Necklace
				{ 16, "INV_Box_01", nil, AL["The Windreaver"], nil },
				{ 17, 83553, nil, nil, S(83553) }, -- Unyielding Gust
				{ 18, 80853, nil, nil, S(80853) }, -- Thunderstruck Talisman
				{ 19, 80854, nil, nil, S(80854) }, -- Wind Kissed Crystal
			},
		},
	},
}

data["SilithusAbyssal"] = {
	name = AL["Silithus Abyssal"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	ContentPhase = 4,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{ -- AbyssalDukes
			name = AL["Abyssal Dukes"],
			[NORMAL_DIFF] = {
				{ 1,  "INV_Box_01", nil, AL["The Duke of Cynders"] },
				{ 2,  20665 }, -- Abyssal Leather Leggings
				{ 3,  20666 }, -- Hardened Steel Warhammer
				{ 4,  20514 }, -- Abyssal Signet
				{ 5,  20664 }, -- Abyssal Cloth Sash
				{ 8,  "INV_Box_01", nil, AL["The Duke of Fathoms"] },
				{ 9,  20668 }, -- Abyssal Mail Legguards
				{ 10, 20669 }, -- Darkstone Claymore
				{ 11, 20514 }, -- Abyssal Signet
				{ 12, 20667 }, -- Abyssal Leather Belt
				{ 16, "INV_Box_01", nil, AL["The Duke of Zephyrs"] },
				{ 17, 20674 }, -- Abyssal Cloth Pants
				{ 18, 20675 }, -- Soulrender
				{ 19, 20514 }, -- Abyssal Signet
				{ 20, 20673 }, -- Abyssal Plate Girdle
				{ 23, "INV_Box_01", nil, AL["The Duke of Shards"] },
				{ 24, 20671 }, -- Abyssal Plate Legplates
				{ 25, 20672 }, -- Sparkling Crystal Wand
				{ 26, 20514 }, -- Abyssal Signet
				{ 27, 20670 }, -- Abyssal Mail Clutch
			},
		},
		{ -- AbyssalLords
			name = AL["Abyssal Lords"],
			[NORMAL_DIFF] = {
				{ 1,  "INV_Box_01", nil, AL["Prince Skaldrenox"] },
				{ 2,  20682 }, -- Elemental Focus Band
				{ 3,  20515 }, -- Abyssal Scepter
				{ 4,  20681 }, -- Abyssal Leather Bracers
				{ 5,  20680 }, -- Abyssal Mail Pauldrons
				{ 7,  "INV_Box_01", nil, AL["Lord Skwol"] },
				{ 8,  20685 }, -- Wavefront Necklace
				{ 9,  20515 }, -- Abyssal Scepter
				{ 10, 20684 }, -- Abyssal Mail Armguards
				{ 11, 20683 }, -- Abyssal Plate Epaulets
				{ 16, "INV_Box_01", nil, AL["High Marshal Whirlaxis"] },
				{ 17, 20691 }, -- Windshear Cape
				{ 18, 20515 }, -- Abyssal Scepter
				{ 19, 20690 }, -- Abyssal Cloth Wristbands
				{ 20, 20689 }, -- Abyssal Leather Shoulders
				{ 22, "INV_Box_01", nil, AL["Baron Kazum"] },
				{ 23, 20688 }, -- Earthen Guard
				{ 24, 20515 }, -- Abyssal Scepter
				{ 25, 20686 }, -- Abyssal Cloth Amice
				{ 26, 20687 }, -- Abyssal Plate Vambraces
			},
		},
		{ -- AbyssalTemplars
			name = AL["Abyssal Templars"],
			[NORMAL_DIFF] = {
				{ 1,  "INV_Box_01", nil, AL["Crimson Templar"] },
				{ 2,  20657 }, -- Crystal Tipped Stiletto
				{ 3,  20655 }, -- Abyssal Cloth Handwraps
				{ 4,  20656 }, -- Abyssal Mail Sabatons
				{ 5,  20513 }, -- Abyssal Crest
				{ 7,  "INV_Box_01", nil, AL["Azure Templar"] },
				{ 8,  20654 }, -- Amethyst War Staff
				{ 9,  20653 }, -- Abyssal Plate Gauntlets
				{ 10, 20652 }, -- Abyssal Cloth Slippers
				{ 11, 20513 }, -- Abyssal Crest
				{ 16, "INV_Box_01", nil, AL["Hoary Templar"] },
				{ 17, 20660 }, -- Stonecutting Glaive
				{ 18, 20659 }, -- Abyssal Mail Handguards
				{ 19, 20658 }, -- Abyssal Leather Boots
				{ 20, 20513 }, -- Abyssal Crest
				{ 22, "INV_Box_01", nil, AL["Earthen Templar"] },
				{ 23, 20663 }, -- Deep Strike Bow
				{ 24, 20661 }, -- Abyssal Leather Gloves
				{ 25, 20662 }, -- Abyssal Plate Greaves
				{ 26, 20513 }, -- Abyssal Crest
			},
		},
		{
			name = AL["OctoWoW"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, AL["Prince Skaldrenox"], nil },
				{ 2, 83554, nil, nil, S(83554) }, -- Abyssal Flame
				{ 3, 83562, nil, nil, S(83562) }, -- Skaldrenox's Rage
				{ 5, "INV_Box_01", nil, AL["High Marshal Whirlaxis"], nil },
				{ 6, 83556, nil, nil, S(83556) }, -- Abyssal Wind
				{ 7, 83564, nil, nil, S(83564) }, -- Tempest's Rage
				{ 9, "INV_Box_01", nil, AL["Baron Kazum"], nil },
				{ 10, 83555, nil, nil, S(83555) }, -- Abyssal Slate
				{ 11, 83565, nil, nil, S(83565) }, -- Blackstone Crown
				{ 13, "INV_Box_01", nil, AL["Lord Skwol"], nil },
				{ 14, 83557, nil, nil, S(83557) }, -- Abyssal Wave
				{ 15, 83563, nil, nil, S(83563) }, -- Pearl of the Tides
			},
		},
	},
}

data["AQOpening"] = {
	name = AL["AQ opening"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	ContentPhase = 5,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	items = {
		{
			name = AL["AQ opening"],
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
		},
	},
}

data["ScourgeInvasion"] = {
	name = AL["Scourge Invasion"],
	ContentType = WORLD_EVENT_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	ContentPhase = 6,
	gameVersion = AtlasLoot.CLASSIC_VERSION_NUM,
	CorrespondingFields = private.SCOURGE_INVASION,
	items = {
		{ -- ScourgeInvasionEvent1
			name = AL["Scourge Invasion"],
			[NORMAL_DIFF] = {
				{ 1,  23123 }, -- Blessed Wizard Oil
				{ 2,  23122 }, -- Consecrated Sharpening Stone
				{ 3,  22999 }, -- Tabard of the Argent Dawn
				{ 4,  22484 }, -- Necrotic Rune
				{ 7,  23085 }, -- Robe of Undead Cleansing
				{ 8,  23091 }, -- Bracers of Undead Cleansing
				{ 9,  23084 }, -- Gloves of Undead Cleansing
				{ 12, 23089 }, -- Tunic of Undead Slaying
				{ 13, 23093 }, -- Wristwraps of Undead Slaying
				{ 14, 23081 }, -- Handwraps of Undead Slaying
				{ 16, 23194 }, -- Lesser Mark of the Dawn
				{ 17, 23195 }, -- Mark of the Dawn
				{ 18, 23196 }, -- Greater Mark of the Dawn
				{ 22, 23088 }, -- Chestguard of Undead Slaying
				{ 23, 23092 }, -- Wristguards of Undead Slaying
				{ 24, 23082 }, -- Handguards of Undead Slaying
				{ 27, 23087 }, -- Breastplate of Undead Slaying
				{ 28, 23090 }, -- Bracers of Undead Slaying
				{ 29, 23078 }, -- Gauntlets of Undead Slaying
			},
		},
		{
			name = C_Map_GetAreaInfo(2017).." - "..AL["Balzaphon"],
			[NORMAL_DIFF] = {
				{ 1, 23126 }, -- Waistband of Balzaphon
				{ 2, 23125 }, -- Chains of the Lich
				{ 3, 23124 }, -- Staff of Balzaphon
			}
		},
		{
			name = C_Map_GetAreaInfo(2057).." - "..AL["Lord Blackwood"],
			[NORMAL_DIFF] = {
				{ 1, 23132 }, -- Lord Blackwood's Blade
				{ 2, 23156 }, -- Blackwood's Thigh
				{ 3, 23139 }, -- Lord Blackwood's Buckler
			}
		},
		{
			name = C_Map_GetAreaInfo(2557).." - "..AL["Revanchion"],
			[NORMAL_DIFF] = {
				{ 1, 23127 }, -- Cloak of Revanchion
				{ 2, 23129 }, -- Bracers of Mending
				{ 3, 23128 }, -- The Shadow's Grasp
			}
		},
		{
			name = AL["Scarlet Monastery - Graveyard"].." - "..AL["Scorn"],
			[NORMAL_DIFF] = {
				{ 1, 23169 }, -- Scorn's Icy Choker
				{ 2, 23170 }, -- The Frozen Clutch
				{ 3, 23168 }, -- Scorn's Focal Dagger
			}
		},
		{
			name = C_Map_GetAreaInfo(209).." - "..AL["Sever"],
			[NORMAL_DIFF] = {
				{ 1, 23173 }, -- Abomination Skin Leggings
				{ 2, 23171 }, -- The Axe of Severing
			}
		},
		{
			name = C_Map_GetAreaInfo(722).." - "..AL["Lady Falther'ess"],
			[NORMAL_DIFF] = {
				{ 1, 23178 }, -- Mantle of Lady Falther'ess
				{ 2, 23177 }, -- Lady Falther'ess' Finger
			}
		},
	},
}

-------------------------------------------------
-- Objets d'agrément propres à OctoWoW
-------------------------------------------------
data["OctoToys"] = {
	name = AL["Toys & Services"],
	ContentType = OCTO_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Toys & Services"],
			[NORMAL_DIFF] = {
				{ 1, 51715 }, -- Goblin Brainwashing Device
				{ 2, 50005 }, -- Field Repair Bot 75B
				{ 3, 50009 }, -- Mechanical Auctioneer
				{ 4, 50007 }, -- Forworn Mule
				{ 5, 51421 }, -- Caravan Kodo
				{ 6, 50600 }, -- Summon: Barber
				{ 7, 50601 }, -- Summon: Surgeon
				{ 8, 50602 }, -- Summon: Auctioneer
				{ 10, 50522 }, -- Goblin Race Car Manual
				{ 11, 50523 }, -- Gnome Race Car Manual
				{ 12, 50202 }, -- Egg of Turtlhu
				{ 13, 51021 }, -- Speedy's Jukebox
				{ 14, 51255 }, -- Toy Train Set
				{ 15, 51250 }, -- Miniature Winter Veil Tree
				{ 17, 51247 }, -- Chromie's Eighth Spare Pocketwatch
				{ 18, 51245 }, -- Torta's Voodoo Doll
				{ 19, 51637 }, -- Inflatable Thunderfury, Blessed Blade of the Windseeker
				{ 20, 81116 }, -- Picnic Basket
				{ 21, 83272 }, -- Mr. Tails
				{ 22, 51840 }, -- Inflatable Woman
				{ 23, 98731 }, -- Gladiator's Tunic
			},
		},
		{
			name = AL["Music boxes"],
			[NORMAL_DIFF] = {
				{ 1, 70043 }, -- Music: Winds of Kamio
				{ 2, 70080 }, -- Music: Emerald Dream
				{ 3, 70081 }, -- Music: Bells of the Dawn
				{ 4, 70082 }, -- Music: Hourglass of Eternity
				{ 5, 70083 }, -- Music: Hyjal Summit
				{ 6, 70084 }, -- Music: Jaguero Isle
				{ 7, 70085 }, -- Music: Stratholme's Best Days
				{ 8, 70086 }, -- Music: Titanic Mystery
				{ 9, 70087 }, -- Music: Aerie Peak
				{ 10, 70088 }, -- Music: Hateforge Quarry Interior
				{ 11, 70090 }, -- Music: Bastion
				{ 12, 70091 }, -- Music: Hateforge Quarry Exterior
				{ 13, 70092 }, -- Music: Stormwind Vault
				{ 14, 70094 }, -- Music: Dun Argath
				{ 15, 70095 }, -- Music: Snowing in the Vale
			},
		},
		{
			name = AL["Supply caches"],
			[NORMAL_DIFF] = {
				{ 1, 41986 }, -- War Supplies Cache
				{ 2, 41990 }, -- Molten Supplies Cache
				{ 3, 58312 }, -- Champion's War Cache
				{ 4, 83236 }, -- Void-Linked Satchel of Goods
				{ 6, 50050 }, -- Speedy's Starter Pack
				{ 7, 50051 }, -- Speedy's Momentum Bundle
				{ 8, 50052 }, -- Speedy's Steady Supply
				{ 9, 50053 }, -- Speedy's Endurance Crate
				{ 10, 50054 }, -- Speedy's Patience Package
				{ 11, 50055 }, -- Speedy's Victory Chest
				{ 13, 80189 }, -- Lockbox of the Immortal Soul
				{ 14, 51893 }, -- Open House 2021 Gift Box
				{ 15, 67001 }, -- Anniversary Gift (4 years online)
				{ 16, 67005 }, -- Anniversary Gift (5 years online)
				{ 17, 83270 }, -- Anniversary Gift (3 years online)
			},
		},
	},
}
