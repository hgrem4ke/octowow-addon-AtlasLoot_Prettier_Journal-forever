-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
local _G = getfenv(0)
local rawget = _G.rawget

-- WoW
local GetSpellInfo = C_Spell.GetSpellName
local GetItemClassInfo, GetItemSubClassInfo = C_Item.GetItemClassInfo, C_Item.GetItemSubClassInfo

-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local addonname = ...
local AtlasLoot = _G.AtlasLootJournal

local _, tmp1
local months = {
	MONTH_JANUARY,
	MONTH_FEBRUARY,
	MONTH_MARCH,
	MONTH_APRIL,
	MONTH_MAY,
	MONTH_JUNE,
	MONTH_JULY,
	MONTH_AUGUST,
	MONTH_SEPTEMBER,
	MONTH_OCTOBER,
	MONTH_NOVEMBER,
	MONTH_DECEMBER,
}

local GLOBAL = setmetatable({}, { __index = function(t, k) return _G[k] or k end })


local function AtlasLootGLOBALetClassName(class)
	if (not LOCALIZED_CLASS_NAMES_MALE[class]) then
		return nil;
	end
	if (UnitSex("player") == "3") then
		return LOCALIZED_CLASS_NAMES_FEMALE[class];
	else
		return LOCALIZED_CLASS_NAMES_MALE[class];
	end
end

local function GetLocRepStanding(id)
	if (id > 10) then
		return FACTION_STANDING_LABEL4_FEMALE
	else
		return UnitSex("player") == 3 and GLOBAL["FACTION_STANDING_LABEL"..(id or 4).."_FEMALE"] or GLOBAL["FACTION_STANDING_LABEL"..(id or 4)]
	end
end

local IngameLocales = {
	-- ######################################################################
	-- Faction standing
	-- ######################################################################
	["Hated"]                              = GetLocRepStanding(1),
	["Hostile"]                            = GetLocRepStanding(2),
	["Unfriendly"]                         = GetLocRepStanding(3),
	["Neutral"]                            = GetLocRepStanding(4),
	["Friendly"]                           = GetLocRepStanding(5),
	["Honored"]                            = GetLocRepStanding(6),
	["Revered"]                            = GetLocRepStanding(7),
	["Exalted"]                            = GetLocRepStanding(8),

	-- ######################################################################
	-- Professions
	-- ######################################################################
	["Professions"]                        = GLOBAL["TRADE_SKILLS"],
	["Gathering Professions"]              = "Gathering Professions",
	["First Aid"]                          = GetSpellInfo(3273),
	["Blacksmithing"]                      = GetSpellInfo(2018),
	["Leatherworking"]                     = GetSpellInfo(2108),
	["Alchemy"]                            = GetSpellInfo(2259),
	["Herbalism"]                          = GetSpellInfo(2366),
	["Cooking"]                            = GetSpellInfo(2550),
	["Mining"]                             = GetSpellInfo(2575),
	["Tailoring"]                          = GetSpellInfo(3908),
	["Engineering"]                        = GetSpellInfo(4036),
	["Enchanting"]                         = GetSpellInfo(7411),
	["Fishing"]                            = GetSpellInfo(7732),
	["Skinning"]                           = GetSpellInfo(8618),
	["Poisons"]                            = GetSpellInfo(2842),
	["Jewelcrafting"]                      = GetSpellInfo(353970) or UNKNOWN,
	["Inscription"]                        = GetSpellInfo(45357) or UNKNOWN,

	-- sub Professions
	["Armorsmith"]                         = GetSpellInfo(9788),
	["Weaponsmith"]                        = GetSpellInfo(9787),
	["Hammersmith"]                        = GetSpellInfo(17040),
	["Axesmith"]                           = GetSpellInfo(17041),
	["Swordsmith"]                         = GetSpellInfo(17039),
	["Gnomish Engineer"]                   = GetSpellInfo(20220),

	-- glyphs
	["Minor Glyph"]                        = GLOBAL["MINOR_GLYPH"],
	["Minor Glyphs"]                       = GLOBAL["MINOR_GLYPHS"],
	["Major Glyph"]                        = GLOBAL["MAJOR_GLYPH"],
	["Major Glyphs"]                       = GLOBAL["MAJOR_GLYPHS"],

	-- ######################################################################
	-- Months
	-- ######################################################################
	["January"]                            = months[1],
	["February"]                           = months[2],
	["March"]                              = months[3],
	["April"]                              = months[4],
	["May"]                                = months[5],
	["June"]                               = months[6],
	["July"]                               = months[7],
	["August"]                             = months[8],
	["September"]                          = months[9],
	["October"]                            = months[10],
	["November"]                           = months[11],
	["December"]                           = months[12],

	-- ######################################################################
	-- Armor Classes
	-- ######################################################################
	["Cloth"]                              = GetItemSubClassInfo(4, 1),
	["Leather"]                            = GetItemSubClassInfo(4, 2),
	["Mail"]                               = GetItemSubClassInfo(4, 3),
	["Plate"]                              = GetItemSubClassInfo(4, 4),
	["Bucklers"]                           = GetItemSubClassInfo(4, 5),
	["Shields"]                            = GetItemSubClassInfo(4, 6),
	["Librams"]                            = GetItemSubClassInfo(4, 7),
	["Idols"]                              = GetItemSubClassInfo(4, 8),
	["Totems"]                             = GetItemSubClassInfo(4, 9),

	-- ######################################################################
	-- Stats
	-- ######################################################################
	["Mana"]                               = GLOBAL["ITEM_MOD_MANA_SHORT"],
	["Health"]                             = GLOBAL["ITEM_MOD_HEALTH_SHORT"],
	["Agility"]                            = GLOBAL["ITEM_MOD_AGILITY_SHORT"],
	["Strength"]                           = GLOBAL["ITEM_MOD_STRENGTH_SHORT"],
	["Intellect"]                          = GLOBAL["ITEM_MOD_INTELLECT_SHORT"],
	["Spirit"]                             = GLOBAL["ITEM_MOD_SPIRIT_SHORT"],
	["Stamina"]                            = GLOBAL["ITEM_MOD_STAMINA_SHORT"],
	["Happiness Per 5 Sec."]               = GLOBAL["ITEM_MOD_POWER_REGEN4_SHORT"],
	["Hit"]                                = GLOBAL["ITEM_MOD_HIT_RATING_SHORT"],
	["PvP Resilience"]                     = GLOBAL["ITEM_MOD_RESILIENCE_RATING_SHORT"],
	["Bonus Healing"]                      = GLOBAL["ITEM_MOD_SPELL_HEALING_DONE_SHORT"],
	["Critical Strike"]                    = GLOBAL["ITEM_MOD_CRIT_RATING_SHORT"],
	["Armor Penetration"]                  = GLOBAL["ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT"],
	["Critical Strike (Spell)"]            = GLOBAL["ITEM_MOD_CRIT_SPELL_RATING_SHORT"],
	["Critical Strike (Melee)"]            = GLOBAL["ITEM_MOD_CRIT_MELEE_RATING_SHORT"],
	["Runic Power Per 5 Sec."]             = GLOBAL["ITEM_MOD_POWER_REGEN6_SHORT"],
	["Hit Avoidance (Spell)"]              = GLOBAL["ITEM_MOD_HIT_TAKEN_SPELL_RATING_SHORT"],
	["Energy Per 5 Sec."]                  = GLOBAL["ITEM_MOD_POWER_REGEN3_SHORT"],
	["Health Per 5 Sec."]                  = GLOBAL["ITEM_MOD_HEALTH_REGEN_SHORT"],
	["Expertise"]                          = GLOBAL["ITEM_MOD_EXPERTISE_RATING_SHORT"],
	["Parry"]                              = GLOBAL["ITEM_MOD_PARRY_RATING_SHORT"],
	["Critical Strike Avoidance"]          = GLOBAL["ITEM_MOD_CRIT_TAKEN_RATING_SHORT"],
	["Hit (Spell)"]                        = GLOBAL["ITEM_MOD_HIT_SPELL_RATING_SHORT"],
	["Block"]                              = GLOBAL["ITEM_MOD_BLOCK_RATING_SHORT"],
	["Defense"]                            = GLOBAL["ITEM_MOD_DEFENSE_SKILL_RATING_SHORT"],
	["Damage Per Second"]                  = GLOBAL["ITEM_MOD_DAMAGE_PER_SECOND_SHORT"],
	["Hit Avoidance (Melee)"]              = GLOBAL["ITEM_MOD_HIT_TAKEN_MELEE_RATING_SHORT"],
	["Rage Per 5 Sec."]                    = GLOBAL["ITEM_MOD_POWER_REGEN1_SHORT"],
	["Hit (Ranged)"]                       = GLOBAL["ITEM_MOD_HIT_RANGED_RATING_SHORT"],
	["Critical Strike Avoidance (Spell)"]  = GLOBAL["ITEM_MOD_CRIT_TAKEN_SPELL_RATING_SHORT"],
	["Mana Regeneration"]                  = GLOBAL["ITEM_MOD_MANA_REGENERATION_SHORT"],
	["Melee Attack Power"]                 = GLOBAL["ITEM_MOD_MELEE_ATTACK_POWER_SHORT"],
	["Hit Avoidance (Ranged)"]             = GLOBAL["ITEM_MOD_HIT_TAKEN_RANGED_RATING_SHORT"],
	["Focus Per 5 Sec."]                   = GLOBAL["ITEM_MOD_POWER_REGEN2_SHORT"],
	["Mana Per 5 Sec."]                    = GLOBAL["ITEM_MOD_POWER_REGEN0_SHORT"],
	["PvP Power"]                          = GLOBAL["ITEM_MOD_PVP_POWER_SHORT"],
	["Critical Strike Avoidance (Ranged)"] = GLOBAL["ITEM_MOD_CRIT_TAKEN_RANGED_RATING_SHORT"],
	["Block Value"]                        = GLOBAL["ITEM_MOD_BLOCK_VALUE_SHORT"],
	["Haste"]                              = GLOBAL["ITEM_MOD_HASTE_RATING_SHORT"],
	["Critical Strike (Ranged)"]           = GLOBAL["ITEM_MOD_CRIT_RANGED_RATING_SHORT"],
	["Bonus Damage"]                       = GLOBAL["ITEM_MOD_SPELL_DAMAGE_DONE_SHORT"],
	["Ranged Attack Power"]                = GLOBAL["ITEM_MOD_RANGED_ATTACK_POWER_SHORT"],
	["Attack Power In Forms"]              = GLOBAL["ITEM_MOD_FERAL_ATTACK_POWER_SHORT"],
	["Spell Power"]                        = GLOBAL["ITEM_MOD_SPELL_POWER_SHORT"],
	["Hit Avoidance"]                      = GLOBAL["ITEM_MOD_HIT_TAKEN_RATING_SHORT"],
	["Critical Strike Avoidance (Melee)"]  = GLOBAL["ITEM_MOD_CRIT_TAKEN_MELEE_RATING_SHORT"],
	["Runes Per 5 Sec."]                   = GLOBAL["ITEM_MOD_POWER_REGEN5_SHORT"],
	["Hit (Melee)"]                        = GLOBAL["ITEM_MOD_HIT_MELEE_RATING_SHORT"],
	["Dodge"]                              = GLOBAL["ITEM_MOD_DODGE_RATING_SHORT"],
	["Attack Power"]                       = GLOBAL["ITEM_MOD_ATTACK_POWER_SHORT"],
	["Armor Penetration Rating"]           = GLOBAL["ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT"],

	-- ######################################################################
	-- Slots
	-- ######################################################################
	["Weapon"]                             = GLOBAL["ENCHSLOT_WEAPON"],
	["2H Weapon"]                          = GLOBAL["ENCHSLOT_2HWEAPON"],
	["Weapons"]                            = GLOBAL["WEAPONS"],
	["Armor"]                              = GLOBAL["ARMOR"],
	["Shield"]                             = GLOBAL["SHIELDSLOT"],
	["Wrist"]                              = GLOBAL["INVTYPE_WRIST"],
	["Trinket"]                            = GLOBAL["INVTYPE_TRINKET"],
	["Robe"]                               = GLOBAL["INVTYPE_ROBE"],
	["Cloak"]                              = GLOBAL["INVTYPE_CLOAK"],
	["Head"]                               = GLOBAL["INVTYPE_HEAD"],
	["Holdable"]                           = GLOBAL["INVTYPE_HOLDABLE"],
	["Chest"]                              = GLOBAL["INVTYPE_CHEST"],
	["Neck"]                               = GLOBAL["INVTYPE_NECK"],
	["Tabard"]                             = GLOBAL["INVTYPE_TABARD"],
	["Legs"]                               = GLOBAL["INVTYPE_LEGS"],
	["Hand"]                               = GLOBAL["INVTYPE_HAND"],
	["Waist"]                              = GLOBAL["INVTYPE_WAIST"],
	["Feet"]                               = GLOBAL["INVTYPE_FEET"],
	["Shoulder"]                           = GLOBAL["INVTYPE_SHOULDER"],
	["Finger"]                             = GLOBAL["INVTYPE_FINGER"],
	["Bag"]                                = GLOBAL["INVTYPE_BAG"],
	["Ammo"]                               = GLOBAL["INVTYPE_AMMO"],
	["Body"]                               = GLOBAL["INVTYPE_BODY"], -- Shirt
	["Quiver"]                             = GLOBAL["INVTYPE_QUIVER"],
	["Relic"]                              = GLOBAL["INVTYPE_RELIC"],
	["Thrown"]                             = GLOBAL["INVTYPE_THROWN"],
	["Main Hand"]                          = GLOBAL["INVTYPE_WEAPONMAINHAND"],
	["Main Attack"]                        = GLOBAL["INVTYPE_WEAPONMAINHAND_PET"], -- "Main Attack"
	["Off Hand"]                           = GLOBAL["INVTYPE_WEAPONOFFHAND"],
	-- GetItemSubClassInfo(iC,isC)
	["One-Handed Axes"]                    = GetItemSubClassInfo(2, 0),
	["Two-Handed Axes"]                    = GetItemSubClassInfo(2, 1),
	["Bows"]                               = GetItemSubClassInfo(2, 2),
	["Guns"]                               = GetItemSubClassInfo(2, 3),
	["One-Handed Maces"]                   = GetItemSubClassInfo(2, 4),
	["Two-Handed Maces"]                   = GetItemSubClassInfo(2, 5),
	["Polearms"]                           = GetItemSubClassInfo(2, 6),
	["One-Handed Swords"]                  = GetItemSubClassInfo(2, 7),
	["Two-Handed Swords"]                  = GetItemSubClassInfo(2, 8),
	--["Obsolete"] = GetItemSubClassInfo(2,9),
	["Staves"]                             = GetItemSubClassInfo(2, 10),
	["One-Handed Exotics"]                 = GetItemSubClassInfo(2, 11),
	["Two-Handed Exotics"]                 = GetItemSubClassInfo(2, 12),
	["Fist Weapons"]                       = GetItemSubClassInfo(2, 13),
	--["Miscellaneous"] = GetItemSubClassInfo(2,14),
	["Daggers"]                            = GetItemSubClassInfo(2, 15),
	--["Thrown"] = GetItemSubClassInfo(2,16),
	["Spears"]                             = GetItemSubClassInfo(2, 17),
	["Crossbows"]                          = GetItemSubClassInfo(2, 18),
	["Wands"]                              = GetItemSubClassInfo(2, 19),
	["Fishing Pole"]                       = GetItemSubClassInfo(2, 20),
	["Parts"]                              = GetItemSubClassInfo(7, 1),
	["Projectile"]                         = GetItemClassInfo(6),
	["Bullet"]                             = GetItemSubClassInfo(6, 3),
	["Explosives"]                         = GetItemSubClassInfo(7, 2),

	-- ######################################################################
	-- Gems
	-- ######################################################################
	["Gems"]                               = GLOBAL["AUCTION_CATEGORY_GEMS"],
	["Meta"]                               = GLOBAL["META_GEM"],
	["Red"]                                = GLOBAL["RED_GEM"],
	["Yellow"]                             = GLOBAL["YELLOW_GEM"],
	["Blue"]                               = GLOBAL["BLUE_GEM"],
	["Purple"]                             = GetItemSubClassInfo(3, 3),
	["Green"]                              = GetItemSubClassInfo(3, 4),
	["Orange"]                             = GetItemSubClassInfo(3, 5),

	-- ######################################################################
	-- Zones
	-- ######################################################################
	-- Classic

	-- ######################################################################
	-- Class
	-- ######################################################################
	["DRUID"]                              = AtlasLootGLOBALetClassName("DRUID"),
	["HUNTER"]                             = AtlasLootGLOBALetClassName("HUNTER"),
	["MAGE"]                               = AtlasLootGLOBALetClassName("MAGE"),
	["PALADIN"]                            = AtlasLootGLOBALetClassName("PALADIN"),
	["PRIEST"]                             = AtlasLootGLOBALetClassName("PRIEST"),
	["ROGUE"]                              = AtlasLootGLOBALetClassName("ROGUE"),
	["SHAMAN"]                             = AtlasLootGLOBALetClassName("SHAMAN"),
	["WARLOCK"]                            = AtlasLootGLOBALetClassName("WARLOCK"),
	["WARRIOR"]                            = AtlasLootGLOBALetClassName("WARRIOR"),
	["DEATHKNIGHT"]                        = AtlasLootGLOBALetClassName("DEATHKNIGHT"),

	-- ######################################################################
	-- Item Quality
	-- ######################################################################
	["Poor"]                               = GLOBAL["ITEM_QUALITY0_DESC"],
	["Common"]                             = GLOBAL["ITEM_QUALITY1_DESC"],
	["Uncommon"]                           = GLOBAL["ITEM_QUALITY2_DESC"],
	["Rare"]                               = GLOBAL["ITEM_QUALITY3_DESC"],
	["Epic"]                               = GLOBAL["ITEM_QUALITY4_DESC"],
	["Legendary"]                          = GLOBAL["ITEM_QUALITY5_DESC"],
	["Artifact"]                           = GLOBAL["ITEM_QUALITY6_DESC"],
	["Heirloom"]                           = GLOBAL["ITEM_QUALITY7_DESC"],

	-- ######################################################################
	-- Misc
	-- ######################################################################
	["Food"]                               = GLOBAL["POWER_TYPE_FOOD"],
	["Special"]                            = GLOBAL["SPECIAL"],
	["Mounts"]                             = GLOBAL["MOUNTS"],
	["Mount"]                              = GLOBAL["MOUNT"],
	["Pet"]                                = GLOBAL["PET"],
	["Pets"]                               = GLOBAL["PETS"],
	["Default"]                            = GLOBAL["DEFAULT"],
	["Settings"]                           = GLOBAL["SETTINGS"],
	["Dressing Room"]                      = GLOBAL["DRESSUP_FRAME"],
	["Quest Item"]                         = GLOBAL["ITEM_BIND_QUEST"],
	["Collected"]                          = GLOBAL["COLLECTED"],
	["Not Collected"]                      = GLOBAL["NOT_COLLECTED"],
	["Achievements"]                       = GLOBAL["ACHIEVEMENTS"],
	["Companions"]                         = GLOBAL["COMPANIONS"],
	["Currency"]                           = GLOBAL["CURRENCY"],
	["Alliance"]                           = GLOBAL["FACTION_ALLIANCE"],
	["Horde"]                              = GLOBAL["FACTION_HORDE"],
	["Miscellaneous"]                      = GLOBAL["MISCELLANEOUS"],
	["Other"]                              = GetItemSubClassInfo(15, 4) or GLOBAL["OTHER"],
	["Junk"]                               = GetItemSubClassInfo(15, 0),
	["Reagent"]                            = GetItemSubClassInfo(15, 1) or GetItemClassInfo(5),
	["Holiday"]                            = GetItemSubClassInfo(15, 3),
	["Consumable"]                         = GetItemClassInfo(0),
	["Potion"]                             = GetItemSubClassInfo(0, 1),
	["Elixir"]                             = GetItemSubClassInfo(0, 2),
	["Flask"]                              = GetItemSubClassInfo(0, 3),
	["Scroll"]                             = GetItemSubClassInfo(0, 4),
	["Food & Drink"]                       = GetItemSubClassInfo(0, 5),
	["Item Enhancement"]                   = GetItemSubClassInfo(0, 6),
	["Bandage"]                            = GetItemSubClassInfo(0, 7),
	["Container"]                          = GetItemClassInfo(1),
	["Soul Bag"]                           = GetItemSubClassInfo(1, 1),
	["Herb Bag"]                           = GetItemSubClassInfo(1, 2),
	["Enchanting Bag"]                     = GetItemSubClassInfo(1, 3),
	["Engineering Bag"]                    = GetItemSubClassInfo(1, 4),
	["Arrow"]                              = GetItemSubClassInfo(6, 2),
	["Trade Goods"]                        = GetItemClassInfo(7),
	["Devices"]                            = GetItemSubClassInfo(7, 3),
	["Recipe"]                             = GetItemClassInfo(9),
	["Book"]                               = GetItemSubClassInfo(9, 0),
	["Ammo Pouch"]                         = GetItemSubClassInfo(11, 3),
	["Quest"]                              = GetItemClassInfo(12),
	["Key"]                                = GetItemClassInfo(13),
	["Lockpick"]                           = GetItemSubClassInfo(13, 1),
}

-- English class display names & overrides for enUS fallback
local EN_INGAME_OVERRIDES = {
	["DRUID"]       = "Druid",
	["HUNTER"]      = "Hunter",
	["MAGE"]        = "Mage",
	["PALADIN"]     = "Paladin",
	["PRIEST"]      = "Priest",
	["ROGUE"]       = "Rogue",
	["SHAMAN"]      = "Shaman",
	["WARLOCK"]     = "Warlock",
	["WARRIOR"]     = "Warrior",
	["DEATHKNIGHT"] = "Death Knight",
}

-- German (deDE) static translations for IngameLocales keys (so switching to deDE on an enUS client also works)
local DE_INGAME_LOCALES = {
	-- Faction standing
	["Hated"]              = "Hasserfüllt",
	["Hostile"]            = "Feindselig",
	["Unfriendly"]         = "Unfreundlich",
	["Neutral"]            = "Neutral",
	["Friendly"]           = "Freundlich",
	["Honored"]            = "Wohlwollend",
	["Revered"]            = "Respektvoll",
	["Exalted"]            = "Ehrfürchtig",
	-- Professions
	["Professions"]        = "Berufe",
	["Gathering Professions"] = "Sammelberufe",
	["First Aid"]          = "Erste Hilfe",
	["Blacksmithing"]      = "Schmiedekunst",
	["Leatherworking"]     = "Lederverarbeitung",
	["Alchemy"]            = "Alchemie",
	["Herbalism"]          = "Kräuterkunde",
	["Cooking"]            = "Kochkunst",
	["Mining"]             = "Bergbau",
	["Tailoring"]          = "Schneiderei",
	["Engineering"]        = "Ingenieurskunst",
	["Enchanting"]         = "Verzauberkunst",
	["Fishing"]            = "Angeln",
	["Skinning"]           = "Kürschnerei",
	["Poisons"]            = "Gifte",
	["Jewelcrafting"]      = "Juwelenschleifen",
	["Inscription"]        = "Inschriftenkunde",
	["Armorsmith"]         = "Rüstungsschmied",
	["Weaponsmith"]        = "Waffenschmied",
	["Hammersmith"]        = "Hammerschmied",
	["Axesmith"]           = "Axtschmied",
	["Swordsmith"]         = "Schwertschmied",
	["Gnomish Engineer"]   = "Gnomen-Ingenieur",
	-- Months
	["January"]            = "Januar",
	["February"]           = "Februar",
	["March"]              = "März",
	["April"]              = "April",
	["May"]                = "Mai",
	["June"]               = "Juni",
	["July"]               = "Juli",
	["August"]             = "August",
	["September"]          = "September",
	["October"]            = "Oktober",
	["November"]           = "November",
	["December"]           = "Dezember",
	-- Armor Classes
	["Cloth"]              = "Stoff",
	["Leather"]            = "Leder",
	["Mail"]               = "Schwere Rüstung",
	["Plate"]              = "Platte",
	["Bucklers"]           = "Schnallen",
	["Shields"]            = "Schilde",
	["Librams"]            = "Buchbände",
	["Idols"]              = "Götzen",
	["Totems"]             = "Totems",
	-- Slots & Weapons
	["Weapon"]             = "Waffe",
	["2H Weapon"]          = "Zweihandwaffe",
	["Weapons"]            = "Waffen",
	["Armor"]              = "Rüstung",
	["Shield"]             = "Schild",
	["Wrist"]              = "Handgelenke",
	["Trinket"]            = "Schmuck",
	["Robe"]               = "Robe",
	["Cloak"]              = "Rücken",
	["Head"]               = "Kopf",
	["Holdable"]           = "In Schildhand geführt",
	["Chest"]              = "Brust",
	["Neck"]               = "Hals",
	["Tabard"]             = "Wappenrock",
	["Legs"]               = "Beine",
	["Hand"]               = "Hände",
	["Waist"]              = "Taille",
	["Feet"]               = "Füße",
	["Shoulder"]           = "Schulter",
	["Finger"]             = "Finger",
	["Bag"]                = "Tasche",
	["Ammo"]               = "Munition",
	["Body"]               = "Hemd",
	["Quiver"]             = "Köcher",
	["Relic"]              = "Relikt",
	["Thrown"]             = "Wurfwaffe",
	["Main Hand"]          = "Waffenhand",
	["Off Hand"]           = "Schildhand",
	["One-Handed Axes"]    = "Einhandäxte",
	["Two-Handed Axes"]    = "Zweihandäxte",
	["Bows"]               = "Bogen",
	["Guns"]               = "Schusswaffen",
	["One-Handed Maces"]   = "Einhandstreitkolben",
	["Two-Handed Maces"]   = "Zweihandstreitkolben",
	["Polearms"]           = "Stangenwaffen",
	["One-Handed Swords"]  = "Einhandschwerter",
	["Two-Handed Swords"]  = "Zweihandschwerter",
	["Staves"]             = "Stäbe",
	["Fist Weapons"]       = "Faustwaffen",
	["Daggers"]            = "Dolche",
	["Spears"]             = "Speere",
	["Crossbows"]          = "Armbrüste",
	["Wands"]              = "Zauberstäbe",
	["Fishing Pole"]       = "Angel",
	["Parts"]              = "Teile",
	["Projectile"]         = "Projektil",
	["Bullet"]             = "Kugel",
	["Explosives"]         = "Sprengstoff",
	-- Classes
	["DRUID"]              = "Druide",
	["HUNTER"]             = "Jäger",
	["MAGE"]               = "Magier",
	["PALADIN"]            = "Paladin",
	["PRIEST"]             = "Priester",
	["ROGUE"]              = "Schurke",
	["SHAMAN"]             = "Schamane",
	["WARLOCK"]            = "Hexenmeister",
	["WARRIOR"]            = "Krieger",
	["DEATHKNIGHT"]        = "Todesritter",
	-- Item Quality
	["Poor"]               = "Schlecht",
	["Common"]             = "Gewöhnlich",
	["Uncommon"]           = "Ungewöhnlich",
	["Rare"]               = "Selten",
	["Epic"]               = "Episch",
	["Legendary"]          = "Legendär",
	["Artifact"]           = "Artefakt",
	["Heirloom"]           = "Erbstück",
	-- Misc
	["Food"]               = "Essen",
	["Special"]            = "Spezial",
	["Mounts"]             = "Reittiere",
	["Mount"]              = "Reittier",
	["Pet"]                = "Haustier",
	["Pets"]               = "Haustiere",
	["Default"]            = "Standard",
	["Settings"]           = "Einstellungen",
	["Dressing Room"]      = "Anprobe",
	["Quest Item"]         = "Questgegenstand",
	["Collected"]          = "Gesammelt",
	["Not Collected"]      = "Nicht gesammelt",
	["Achievements"]       = "Erfolge",
	["Companions"]         = "Haustiere",
	["Currency"]           = "Währung",
	["Alliance"]           = "Allianz",
	["Horde"]              = "Horde",
	["Miscellaneous"]      = "Verschiedenes",
	["Other"]              = "Sonstige",
	["Junk"]               = "Plunder",
	["Reagent"]            = "Reagenz",
	["Holiday"]            = "Feiertag",
	["Consumable"]         = "Verbrauchbar",
	["Potion"]             = "Trank",
	["Elixir"]             = "Elixier",
	["Flask"]              = "Fläschchen",
	["Scroll"]             = "Schriftrolle",
	["Food & Drink"]       = "Essen & Trinken",
	["Item Enhancement"]   = "Gegenstandsverbesserung",
	["Bandage"]            = "Verband",
	["Container"]          = "Behälter",
	["Soul Bag"]           = "Seelentasche",
	["Herb Bag"]           = "Kräutertasche",
	["Enchanting Bag"]     = "Verzauberertasche",
	["Engineering Bag"]    = "Ingenieurstasche",
	["Arrow"]              = "Pfeil",
	["Trade Goods"]        = "Handwerkswaren",
	["Devices"]            = "Geräte",
	["Recipe"]             = "Rezept",
	["Book"]               = "Buch",
	["Ammo Pouch"]         = "Munitionsbeutel",
	["Quest"]              = "Quest",
	["Key"]                = "Schlüssel",
	["Lockpick"]           = "Dietrich",
}

local MULTI_PROF_LOCALES = {
	frFR = { ["Professions"] = "Métiers", ["Gathering Professions"] = "Métiers de récolte", ["ROGUE"] = "Voleur", ["Alchemy"] = "Alchimie", ["Blacksmithing"] = "Forge", ["Cooking"] = "Cuisine", ["Enchanting"] = "Enchantement", ["Engineering"] = "Ingénierie", ["First Aid"] = "Secourisme", ["Jewelcrafting"] = "Joaillerie", ["Leatherworking"] = "Travail du cuir", ["Mining"] = "Minage", ["Herbalism"] = "Herboristerie", ["Skinning"] = "Dépeçage", ["Fishing"] = "Pêche", ["Poisons"] = "Poisons", ["Tailoring"] = "Couture" },
	esES = { ["Professions"] = "Profesiones", ["Gathering Professions"] = "Profesiones de recolección", ["ROGUE"] = "Pícaro", ["Alchemy"] = "Alquimia", ["Blacksmithing"] = "Herrería", ["Cooking"] = "Cocina", ["Enchanting"] = "Encantamiento", ["Engineering"] = "Ingeniería", ["First Aid"] = "Primeros auxilios", ["Jewelcrafting"] = "Joyería", ["Leatherworking"] = "Peletería", ["Mining"] = "Minería", ["Herbalism"] = "Herboristería", ["Skinning"] = "Desuello", ["Fishing"] = "Pesca", ["Poisons"] = "Venenos", ["Tailoring"] = "Sastrería" },
	itIT = { ["Professions"] = "Professioni", ["Gathering Professions"] = "Professioni di raccolta", ["ROGUE"] = "Ladro", ["Alchemy"] = "Alchimia", ["Blacksmithing"] = "Forgiatura", ["Cooking"] = "Cucina", ["Enchanting"] = "Incantamento", ["Engineering"] = "Ingegneria", ["First Aid"] = "Primo Soccorso", ["Jewelcrafting"] = "Oreficeria", ["Leatherworking"] = "Conciatura", ["Mining"] = "Estrazione", ["Herbalism"] = "Erbalismo", ["Skinning"] = "Scuoiatura", ["Fishing"] = "Pesca", ["Poisons"] = "Veleni", ["Tailoring"] = "Sartoria" },
	ptBR = { ["Professions"] = "Profissões", ["Gathering Professions"] = "Profissões de coleta", ["ROGUE"] = "Ladino", ["Alchemy"] = "Alquimia", ["Blacksmithing"] = "Ferraria", ["Cooking"] = "Culinária", ["Enchanting"] = "Encantamento", ["Engineering"] = "Engenharia", ["First Aid"] = "Primeiros Socorros", ["Jewelcrafting"] = "Joalheria", ["Leatherworking"] = "Couraria", ["Mining"] = "Mineração", ["Herbalism"] = "Herborismo", ["Skinning"] = "Esfolamento", ["Fishing"] = "Pesca", ["Poisons"] = "Venenos", ["Tailoring"] = "Alfaiataria" },
	ruRU = { ["Professions"] = "Профессии", ["Gathering Professions"] = "Собирательные профессии", ["ROGUE"] = "Разбойник", ["Alchemy"] = "Алхимия", ["Blacksmithing"] = "Кузнечное дело", ["Cooking"] = "Кулинария", ["Enchanting"] = "Наложение чар", ["Engineering"] = "Инженерное дело", ["First Aid"] = "Первая помощь", ["Jewelcrafting"] = "Ювелирное дело", ["Leatherworking"] = "Кожевничество", ["Mining"] = "Горное дело", ["Herbalism"] = "Травничество", ["Skinning"] = "Снятие шкур", ["Fishing"] = "Рыбная ловля", ["Poisons"] = "Яды", ["Tailoring"] = "Портняжное дело" },
	koKR = { ["Professions"] = "전문 기술", ["Gathering Professions"] = "채집 기술", ["ROGUE"] = "도적", ["Alchemy"] = "연금술", ["Blacksmithing"] = "대장기술", ["Cooking"] = "요리", ["Enchanting"] = "마법부여", ["Engineering"] = "기계공학", ["First Aid"] = "응급치료", ["Jewelcrafting"] = "보석세공", ["Leatherworking"] = "가죽세공", ["Mining"] = "채광", ["Herbalism"] = "약초채집", ["Skinning"] = "무두질", ["Fishing"] = "낚시", ["Poisons"] = "독", ["Tailoring"] = "재봉술" },
	zhCN = { ["Professions"] = "专业", ["Gathering Professions"] = "采集专业", ["ROGUE"] = "潜行者", ["Alchemy"] = "炼金术", ["Blacksmithing"] = "锻造", ["Cooking"] = "烹饪", ["Enchanting"] = "附魔", ["Engineering"] = "工程学", ["First Aid"] = "急救", ["Jewelcrafting"] = "珠宝加工", ["Leatherworking"] = "制皮", ["Mining"] = "采矿", ["Herbalism"] = "草药学", ["Skinning"] = "剥皮", ["Fishing"] = "钓鱼", ["Poisons"] = "毒药", ["Tailoring"] = "裁缝" },
	zhTW = { ["Professions"] = "專業技能", ["Gathering Professions"] = "採集專業", ["ROGUE"] = "盜賊", ["Alchemy"] = "鍊金術", ["Blacksmithing"] = "鍛造", ["Cooking"] = "烹飪", ["Enchanting"] = "附魔", ["Engineering"] = "工程學", ["First Aid"] = "急救", ["Jewelcrafting"] = "珠寶設計", ["Leatherworking"] = "製皮", ["Mining"] = "採礦", ["Herbalism"] = "草藥學", ["Skinning"] = "剝皮", ["Fishing"] = "釣魚", ["Poisons"] = "毒藥", ["Tailoring"] = "裁縫" },
}

local clientLoc = (_G.GetLocale and _G.GetLocale()) or "enUS"
if clientLoc == "enGB" then clientLoc = "enUS" end
if clientLoc == "esMX" then clientLoc = "esES" end

-- Register German IngameLocales into AllLocales["deDE"] and ReverseKeyMap
if AtlasLoot.GetLocales then
	local deProxy = AtlasLoot.GetLocales("deDE")
	for engKey, deVal in pairs(DE_INGAME_LOCALES) do
		if not AtlasLoot.AllLocales["deDE"] or not AtlasLoot.AllLocales["deDE"][engKey] then
			deProxy[engKey] = deVal
		elseif AtlasLoot.ReverseKeyMap then
			AtlasLoot.ReverseKeyMap[deVal] = engKey
		end
	end
	if AtlasLoot.ReverseKeyMap then
		AtlasLoot.ReverseKeyMap["Begleiter"] = "Pet"
		AtlasLoot.ReverseKeyMap["Sonstiges"] = "Other"
	end
	for locCode, profMap in pairs(MULTI_PROF_LOCALES) do
		local locProxy = AtlasLoot.GetLocales(locCode)
		for engKey, locVal in pairs(profMap) do
			if not AtlasLoot.AllLocales[locCode] or not AtlasLoot.AllLocales[locCode][engKey] then
				locProxy[engKey] = locVal
			end
		end
	end
	if clientLoc ~= "enUS" then
		local clientProxy = AtlasLoot.GetLocales(clientLoc)
		for engKey, clientVal in pairs(IngameLocales) do
			if type(clientVal) == "string" and clientVal ~= "" and clientVal ~= engKey then
				if not AtlasLoot.AllLocales[clientLoc] or not AtlasLoot.AllLocales[clientLoc][engKey] then
					clientProxy[engKey] = clientVal
				elseif AtlasLoot.ReverseKeyMap then
					AtlasLoot.ReverseKeyMap[clientVal] = engKey
				end
			end
		end
	end
end

-- Dynamic proxy for AtlasLoot.IngameLocales (ALIL) so runtime language switches & enUS fallback always work
local IngameLocalesProxy = setmetatable({}, {
	__index = function(_, key)
		local activeLoc = (AtlasLoot.GetActiveLocale and AtlasLoot.GetActiveLocale()) or clientLoc
		if activeLoc == "enGB" then activeLoc = "enUS" end
		if activeLoc == "esMX" then activeLoc = "esES" end

		if activeLoc == "enUS" then
			return EN_INGAME_OVERRIDES[key] or key
		end
		local allLocs = AtlasLoot.AllLocales
		if allLocs and allLocs[activeLoc] and allLocs[activeLoc][key] then
			return allLocs[activeLoc][key]
		end
		if activeLoc == clientLoc then
			return rawget(IngameLocales, key) or EN_INGAME_OVERRIDES[key] or key
		end
		-- Standard fallback language is English (enUS)
		return EN_INGAME_OVERRIDES[key] or key
	end,
})
AtlasLoot.IngameLocales = IngameLocalesProxy
