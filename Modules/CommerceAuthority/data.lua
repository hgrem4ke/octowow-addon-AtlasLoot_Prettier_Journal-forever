-- ----------------------------------------------------------------------------
-- Guide des consommables et améliorations d'OctoWoW
-- Effets relevés sur https://octowow.st/db/ ; remplace le module « Commerce Authority » de Forever
-- ----------------------------------------------------------------------------
local _G = getfenv(0)

local addonname = "AtlasLootJournal_CommerceAuthority"
local AtlasLoot = _G.AtlasLootJournal
local data = AtlasLoot.ItemDB:Add(addonname, 1, 1)

local AL = AtlasLoot.Locales
local ALIL = AtlasLoot.IngameLocales

local NORMAL_DIFF = data:AddDifficulty(AL["Normal"], "n", 1, nil, true)
local NORMAL_ITTYPE = data:AddItemTableType("Item", "Item")

local QUEST_EXTRA_ITTYPE = data:AddExtraItemTableType("Quest")
local PRICE_EXTRA_ITTYPE = data:AddExtraItemTableType("Price")
local SET_EXTRA_ITTYPE = data:AddExtraItemTableType("Set")

local ELIXIR_CONTENT = data:AddContentType(AL["Flasks, elixirs & potions"], { 0.45, 0.25, 0.65, 1 })
local FOOD_CONTENT = data:AddContentType(ALIL["Cooking"], { 0.65, 0.40, 0.15, 1 })
local ENHANCE_CONTENT = data:AddContentType(AL["Item enhancements"], { 0.18, 0.45, 0.70, 1 })
local SURVIVAL_CONTENT = data:AddContentType(AL["Survival & Gardening"], { 0.25, 0.50, 0.25, 1 })

-- Texte d'effet dans la langue active
local isFrench = ((AtlasLoot.GetActiveLocale and AtlasLoot.GetActiveLocale()) or GetLocale()) == "frFR"
local function E(fr, en)
	return isFrench and fr or en
end

data["Flasks"] = {
	name = AL["Flasks & special brews"],
	ContentType = ELIXIR_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Flasks & special brews"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Flacons (2 h, persistent après la mort)", "Flasks (2 h, persist through death)"), nil },
				{ 2, 13510, nil, nil, E("Points de vie max +1200", "Maximum health +1200") }, -- Flask of the Titans
				{ 3, 13511, nil, nil, E("Mana max +2000", "Maximum mana +2000") }, -- Flask of Distilled Wisdom
				{ 4, 13512, nil, nil, E("Dégâts des sorts +150", "Spell damage +150") }, -- Flask of Supreme Power
				{ 5, 13513, nil, nil, E("Toutes les résistances +25", "All resistances +25") }, -- Flask of Chromatic Resistance
				{ 6, 13506, nil, nil, E("Pétrification : immunité 60 s", "Petrification: immune for 60 s") }, -- Flask of Petrification
				{ 8, "INV_Box_01", nil, E("Concoctions OctoWoW", "OctoWoW concoctions"), nil },
				{ 9, 47410, nil, nil, E("Agilité +25, sorts et soins +15, critique +2 % - 1 h", "Agility +25, spells and healing +15, crit +2% - 1 h") }, -- Concoction of the Emerald Mongoose
				{ 10, 47412, nil, nil, E("Force +25, dégâts des sorts +35 - 1 h", "Strength +25, spell damage +35 - 1 h") }, -- Concoction of the Arcane Giant
				{ 11, 47414, nil, nil, E("Dégâts des sorts +35, puissance d'attaque +35 - 20 min", "Spell damage +35, attack power +35 - 20 min") }, -- Concoction of the Dreamwater
				{ 16, "INV_Box_01", nil, E("Zanza (Zul'Gurub, un seul à la fois)", "Zanza (Zul'Gurub, one at a time)"), nil },
				{ 17, 20079, nil, nil, E("Endurance et Esprit +50 - 2 h", "Stamina and Spirit +50 - 2 h") }, -- Spirit of Zanza
				{ 18, 20081, nil, nil, E("Vitesse de course +20 % - 2 h", "Run speed +20% - 2 h") }, -- Swiftness of Zanza
				{ 19, 20080, nil, nil, E("Renvoi des sorts +3 % - 2 h", "Spell reflection +3% - 2 h") }, -- Sheen of Zanza
				{ 21, "INV_Box_01", nil, E("Terres foudroyées (quêtes)", "Blasted Lands (quests)"), nil },
				{ 22, 8410, nil, nil, E("Force +25 - 1 h", "Strength +25 - 1 h") }, -- R.O.I.D.S.
				{ 23, 8412, nil, nil, E("Agilité +25 - 1 h", "Agility +25 - 1 h") }, -- Ground Scorpok Assay
				{ 24, 8411, nil, nil, E("Endurance +25 - 1 h", "Stamina +25 - 1 h") }, -- Lung Juice Cocktail
				{ 25, 8423, nil, nil, E("Intelligence +25 - 1 h", "Intellect +25 - 1 h") }, -- Cerebral Cortex Compound
				{ 26, 8424, nil, nil, E("Esprit +25 - 1 h", "Spirit +25 - 1 h") }, -- Gizzard Gum
			},
		},
	},
}

data["ElixirsOffence"] = {
	name = AL["Elixirs: offence"],
	ContentType = ELIXIR_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Elixirs: offence"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Mêlée et distance", "Melee and ranged"), nil },
				{ 2, 13452, nil, nil, E("Agilité +25, critique +2 % - 1 h", "Agility +25, crit +2% - 1 h") }, -- Elixir of the Mongoose
				{ 3, 9187, nil, nil, E("Agilité +25 - 1 h", "Agility +25 - 1 h") }, -- Elixir of Greater Agility
				{ 4, 8949, nil, nil, E("Agilité +15 - 1 h", "Agility +15 - 1 h") }, -- Elixir of Agility
				{ 5, 9206, nil, nil, E("Force +25 - 1 h", "Strength +25 - 1 h") }, -- Elixir of Giants
				{ 6, 13453, nil, nil, E("Force et Endurance +18 - 1 h", "Strength and Stamina +18 - 1 h") }, -- Elixir of Brute Force
				{ 7, 9224, nil, nil, E("Puissance d'attaque +265 contre les démons - 5 min", "Attack power +265 vs demons - 5 min") }, -- Elixir of Demonslaying
				{ 8, 56113, nil, nil, E("Force +30 - 2 min, puis -25 Force/Endurance", "Strength +30 - 2 min, then -25 Strength/Stamina") }, -- Elixir of Rapid Growth
				{ 9, 12820, nil, nil, E("Puissance d'attaque +35 - 20 min", "Attack power +35 - 20 min") }, -- Winterfall Firewater
				{ 10, 42014, nil, nil, E("Puissance d'attaque +35 - 20 min", "Attack power +35 - 20 min") }, -- Blackroot Brew
				{ 11, 12451, nil, nil, E("Force +30 - 30 min", "Strength +30 - 30 min") }, -- Juju Power
				{ 12, 12460, nil, nil, E("Puissance d'attaque +40 - 10 min", "Attack power +40 - 10 min") }, -- Juju Might
				{ 13, 12450, nil, nil, E("Vitesse d'attaque +3 % - 20 s", "Attack speed +3% - 20 s") }, -- Juju Flurry
				{ 16, "INV_Box_01", nil, E("Lanceurs de sorts", "Casters"), nil },
				{ 17, 13454, nil, nil, E("Dégâts des sorts +35 - 1 h", "Spell damage +35 - 1 h") }, -- Greater Arcane Elixir
				{ 18, 61423, nil, nil, E("Dégâts des sorts +35 - 20 min", "Spell damage +35 - 20 min") }, -- Dreamtonic
				{ 19, 61224, nil, nil, E("Critique des sorts +2 %, sorts +15 - 1 h", "Spell crit +2%, spell power +15 - 1 h") }, -- Dreamshard Elixir
				{ 20, 9155, nil, nil, E("Dégâts des sorts +20 - 30 min", "Spell damage +20 - 30 min") }, -- Arcane Elixir
				{ 21, 21546, nil, nil, E("Feu +40 - 30 min", "Fire +40 - 30 min") }, -- Elixir of Greater Firepower
				{ 22, 55046, nil, nil, E("Givre +40 - 1 h", "Frost +40 - 1 h") }, -- Elixir of Greater Frost Power
				{ 23, 17708, nil, nil, E("Givre +15 - 30 min", "Frost +15 - 30 min") }, -- Elixir of Frost Power
				{ 24, 55048, nil, nil, E("Arcanes +40 - 1 h", "Arcane +40 - 1 h") }, -- Elixir of Greater Arcane Power
				{ 25, 50237, nil, nil, E("Nature +55 - 1 h", "Nature +55 - 1 h") }, -- Elixir of Greater Nature Power
				{ 26, 9264, nil, nil, E("Ombre +40 - 30 min", "Shadow +40 - 30 min") }, -- Elixir of Shadow Power
				{ 27, 9179, nil, nil, E("Intelligence +25 - 1 h", "Intellect +25 - 1 h") }, -- Elixir of Greater Intellect
				{ 28, 13447, nil, nil, E("Intelligence et Esprit +18 - 1 h", "Intellect and Spirit +18 - 1 h") }, -- Elixir of the Sages
				{ 29, 12458, nil, nil, E("Intelligence +30 - 30 min", "Intellect +30 - 30 min") }, -- Juju Guile
				{ 30, 20007, nil, nil, E("12 mana / 5 s - 1 h", "12 mana / 5 s - 1 h") }, -- Mageblood Potion
			},
		},
	},
}

data["ElixirsDefence"] = {
	name = AL["Elixirs: defence & scrolls"],
	ContentType = ELIXIR_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Elixirs: defence & scrolls"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Défense et vie", "Defence and health"), nil },
				{ 2, 13445, nil, nil, E("Armure +450 - 1 h", "Armor +450 - 1 h") }, -- Elixir of Superior Defense
				{ 3, 8951, nil, nil, E("Armure +250 - 1 h", "Armor +250 - 1 h") }, -- Elixir of Greater Defense
				{ 4, 3825, nil, nil, E("Points de vie +120 - 1 h", "Health +120 - 1 h") }, -- Elixir of Fortitude
				{ 5, 22192, nil, nil, E("Esquive +3 % - 30 min", "Dodge +3% - 30 min") }, -- Bloodkelp Elixir of Dodging
				{ 6, 22193, nil, nil, E("Résistances +15 - 30 min", "Resistances +15 - 30 min") }, -- Bloodkelp Elixir of Resistance
				{ 7, 12459, nil, nil, E("Esquive +5 % - 10 s", "Dodge +5% - 10 s") }, -- Juju Escape
				{ 8, 9088, nil, nil, E("Résistance Ombre +10, malus aux assaillants - 30 min", "Shadow resistance +10, debuffs attackers - 30 min") }, -- Gift of Arthas
				{ 9, 20004, nil, nil, E("20 vie / 5 s - 1 h", "20 health / 5 s - 1 h") }, -- Major Troll's Blood Potion
				{ 10, 3826, nil, nil, E("12 vie / 5 s - 1 h", "12 health / 5 s - 1 h") }, -- Mighty Troll's Blood Potion
				{ 11, 3386, nil, nil, E("Soigne 4 poisons (niv. 60 max)", "Cures 4 poisons (up to level 60)") }, -- Elixir of Poison Resistance
				{ 16, "INV_Box_01", nil, E("Parchemins IV (30 min)", "Scrolls IV (30 min)"), nil },
				{ 17, 10310, nil, nil, E("Force +17", "Strength +17") }, -- Scroll of Strength IV
				{ 18, 10309, nil, nil, E("Agilité +17", "Agility +17") }, -- Scroll of Agility IV
				{ 19, 10307, nil, nil, E("Endurance +16", "Stamina +16") }, -- Scroll of Stamina IV
				{ 20, 10308, nil, nil, E("Intelligence +16", "Intellect +16") }, -- Scroll of Intellect IV
				{ 21, 10306, nil, nil, E("Esprit +15", "Spirit +15") }, -- Scroll of Spirit IV
				{ 22, 10305, nil, nil, E("Armure +240", "Armor +240") }, -- Scroll of Protection IV
				{ 24, "INV_Box_01", nil, E("Parchemins OctoWoW", "OctoWoW scrolls"), nil },
				{ 25, 65017, nil, nil, E("Absorbe 350 à 650 dégâts physiques - 10 s", "Absorbs 350 to 650 physical damage - 10 s") }, -- Scroll of Empowered Protection
				{ 26, 65018, nil, nil, E("Absorbe 600 dégâts magiques - 2 min", "Absorbs 600 magic damage - 2 min") }, -- Scroll of Magic Warding
			},
		},
	},
}

data["Potions"] = {
	name = ALIL["Potion"],
	ContentType = ELIXIR_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = ALIL["Potion"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Soins et mana", "Healing and mana"), nil },
				{ 2, 13446, nil, nil, E("1050 à 1750 points de vie", "1050 to 1750 health") }, -- Major Healing Potion
				{ 3, 13444, nil, nil, E("1350 à 2250 points de mana", "1350 to 2250 mana") }, -- Major Mana Potion
				{ 4, 18253, nil, nil, E("1440 à 1760 vie et mana", "1440 to 1760 health and mana") }, -- Major Rejuvenation Potion
				{ 5, 3928, nil, nil, E("700 à 900 points de vie", "700 to 900 health") }, -- Superior Healing Potion
				{ 6, 13443, nil, nil, E("900 à 1500 points de mana", "900 to 1500 mana") }, -- Superior Mana Potion
				{ 7, 61675, nil, nil, E("525 à 875 vie et 810 à 1350 mana", "525 to 875 health and 810 to 1350 mana") }, -- Nordanaar Herbal Tea
				{ 8, 12662, nil, nil, E("900 à 1500 mana contre 600 à 1000 vie", "900 to 1500 mana for 600 to 1000 health") }, -- Demonic Rune
				{ 9, 20520, nil, nil, E("900 à 1500 mana contre 600 à 1000 vie", "900 to 1500 mana for 600 to 1000 health") }, -- Dark Rune
				{ 10, 20002, nil, nil, E("Sommeil 12 s : 2100 vie et mana", "12 s sleep: 2100 health and mana") }, -- Greater Dreamless Sleep Potion
				{ 11, "INV_Box_01", nil, E("Attaque", "Offence"), nil },
				{ 12, 61181, nil, nil, E("Hâte +5 % - 30 s", "Haste +5% - 30 s") }, -- Potion of Quickness
				{ 13, 13442, nil, nil, E("Rage +45 à 345, Force +60 - 20 s", "Rage +45 to 345, Strength +60 - 20 s") }, -- Mighty Rage Potion
				{ 14, 7676, nil, nil, E("Énergie +100", "Energy +100") }, -- Thistle Tea
				{ 15, 1322, nil, nil, E("Vitesse d'attaque +10 % - 30 s", "Attack speed +10% - 30 s") }, -- Fishliver Oil
				{ 16, "INV_Box_01", nil, E("Défense et utilitaires", "Defence and utility"), nil },
				{ 17, 13455, nil, nil, E("Armure +2000 - 2 min", "Armor +2000 - 2 min") }, -- Greater Stoneshield Potion
				{ 18, 3387, nil, nil, E("Immunité physique - 6 s", "Physical immunity - 6 s") }, -- Limited Invulnerability Potion
				{ 19, 61225, nil, nil, E("Immunité sommeil, métamorphose, charme - 15 s", "Immune to sleep, polymorph, charm - 15 s") }, -- Lucidity Potion
				{ 20, 5634, nil, nil, E("Immunité étourdissement et ralentissement - 30 s", "Immune to stun and snare - 30 s") }, -- Free Action Potion
				{ 21, 20008, nil, nil, E("Dissipe étourdissement et ralentissement, 5 s", "Removes stun and snare, 5 s") }, -- Living Action Potion
				{ 22, 9030, nil, nil, E("Dissipe 1 effet néfaste toutes les 5 s - 30 s", "Removes 1 harmful effect every 5 s - 30 s") }, -- Restorative Potion
				{ 23, 13462, nil, nil, E("Retire malédiction, maladie et poison", "Removes a curse, disease and poison") }, -- Purification Potion
				{ 24, 2459, nil, nil, E("Vitesse de course +50 % - 15 s", "Run speed +50% - 15 s") }, -- Swiftness Potion
				{ 25, 9172, nil, nil, E("Invisibilité - 18 s", "Invisibility - 18 s") }, -- Invisibility Potion
				{ 26, 51262, nil, nil, E("Souffle de feu - 5 s", "Fire breath - 5 s") }, -- Volatile Concoction
				{ 27, 8956, nil, nil, E("50 dégâts de feu autour de vous toutes les 3 s - 15 s", "50 fire damage around you every 3 s - 15 s") }, -- Oil of Immolation
				{ 28, 41961, nil, nil, E("Vitesse de nage +100 % - 5 min (à Balor)", "Swim speed +100% - 5 min (Balor only)") }, -- Fluidity Potion
				{ 101, "INV_Box_01", nil, E("Protections (absorbent, 1 h max)", "Protections (absorb, up to 1 h)"), nil },
				{ 102, 13457, nil, nil, E("Feu : 1950 à 3250", "Fire: 1950 to 3250") }, -- Greater Fire Protection Potion
				{ 103, 13456, nil, nil, E("Givre : 1950 à 3250", "Frost: 1950 to 3250") }, -- Greater Frost Protection Potion
				{ 104, 13458, nil, nil, E("Nature : 1950 à 3250", "Nature: 1950 to 3250") }, -- Greater Nature Protection Potion
				{ 105, 13459, nil, nil, E("Ombre : 1950 à 3250", "Shadow: 1950 to 3250") }, -- Greater Shadow Protection Potion
				{ 106, 13461, nil, nil, E("Arcanes : 1950 à 3250", "Arcane: 1950 to 3250") }, -- Greater Arcane Protection Potion
				{ 107, 13460, nil, nil, E("Sacré : 1950 à 3250", "Holy: 1950 to 3250") }, -- Greater Holy Protection Potion
				{ 108, 9036, nil, nil, E("Toutes les résistances +50 - 3 min", "All resistances +50 - 3 min") }, -- Magic Resistance Potion
				{ 109, 12455, nil, nil, E("Résistance Feu +15 - 10 min", "Fire resistance +15 - 10 min") }, -- Juju Ember
				{ 110, 12457, nil, nil, E("Résistance Givre +15 - 10 min", "Frost resistance +15 - 10 min") }, -- Juju Chill
			},
		},
	},
}

data["Food"] = {
	name = AL["Food & drinks"],
	ContentType = FOOD_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Food & drinks"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Attaque (15 min)", "Offence (15 min)"), nil },
				{ 2, 20452, nil, nil, E("Force +20", "Strength +20") }, -- Smoked Desert Dumplings
				{ 3, 13934, nil, nil, E("Force +20", "Strength +20") }, -- Mightfish Steak
				{ 4, 42163, nil, nil, E("Agilité +20", "Agility +20") }, -- Squid Eel Skewer
				{ 5, 13928, nil, nil, E("Agilité +10 - 10 min", "Agility +10 - 10 min") }, -- Grilled Squid
				{ 6, 60978, nil, nil, E("Hâte +2 %", "Haste +2%") }, -- Danonzo's Tel'Abim Medley
				{ 7, 60976, nil, nil, E("Puissance d'attaque à distance +45", "Ranged attack power +45") }, -- Danonzo's Tel'Abim Surprise
				{ 8, 42161, nil, nil, E("Puissance d'attaque +32 - 10 min", "Attack power +32 - 10 min") }, -- Crunchy Sandwept Carrots
				{ 10, "INV_Box_01", nil, E("Sorts et soins (15 min)", "Spells and healing (15 min)"), nil },
				{ 11, 60977, nil, nil, E("Dégâts des sorts +22", "Spell damage +22") }, -- Danonzo's Tel'Abim Delight
				{ 12, 84041, nil, nil, E("Dégâts des sorts +12", "Spell damage +12") }, -- Gilneas Hot Stew
				{ 13, 83309, nil, nil, E("Soins +24", "Healing +24") }, -- Empowering Herbal Salad
				{ 14, 13927, nil, nil, E("Pénétration des sorts +15", "Spell penetration +15") }, -- Cooked Glossy Mightfish
				{ 16, "INV_Box_01", nil, E("Régénération (15 min)", "Regeneration (15 min)"), nil },
				{ 17, 13931, nil, nil, E("8 mana / 5 s - 10 min", "8 mana / 5 s - 10 min") }, -- Nightfin Soup
				{ 18, 21217, nil, nil, E("6 mana / 5 s", "6 mana / 5 s") }, -- Sagefish Delight
				{ 19, 13929, nil, nil, E("Esprit +30", "Spirit +30") }, -- Hot Smoked Bass
				{ 20, 13932, nil, nil, E("6 vie / 5 s - 10 min", "6 health / 5 s - 10 min") }, -- Poached Sunscale Salmon
				{ 22, "INV_Box_01", nil, E("Endurance et défense (15 min)", "Stamina and defence (15 min)"), nil },
				{ 23, 21023, nil, nil, E("Endurance +30, esquive +2 %", "Stamina +30, dodge +2%") }, -- Dirge's Kickin' Chimaerok Chops
				{ 24, 40001, nil, nil, E("Endurance +25", "Stamina +25") }, -- Delicious Pizza
				{ 25, 84040, nil, nil, E("Esquive +1 %, défense +4", "Dodge +1%, defence +4") }, -- Le Fishe Au Chocolat
				{ 26, 53015, nil, nil, E("Dégâts critiques subis -4 %", "Critical damage taken -4%") }, -- Gurubashi Gumbo
				{ 27, 13933, nil, nil, E("Endurance et Esprit +14", "Stamina and Spirit +14") }, -- Lobster Stew
				{ 28, 68513, nil, nil, E("Endurance et Esprit +14", "Stamina and Spirit +14") }, -- Fried Strider with a Side of Berries
				{ 29, 18045, nil, nil, E("Endurance et Esprit +12", "Stamina and Spirit +12") }, -- Tender Wolf Steak
				{ 101, "INV_Box_01", nil, E("Boissons à effet", "Drinks with an effect"), nil },
				{ 102, 21151, nil, nil, E("Endurance +15 - 15 min", "Stamina +15 - 15 min") }, -- Rumsey Rum Black Label
				{ 103, 18284, nil, nil, E("Esprit +25, Intelligence -5 - 15 min", "Spirit +25, Intellect -5 - 15 min") }, -- Kreeg's Stout Beatdown
				{ 104, 18269, nil, nil, E("Endurance +10 - 15 min", "Stamina +10 - 15 min") }, -- Gordok Green Grog
				{ 105, 60983, nil, nil, E("Esprit +5 - 30 min, rend 2934 mana", "Spirit +5 - 30 min, restores 2934 mana") }, -- Winter Veil Brew
				{ 106, 19318, nil, nil, E("Esprit +10 - 10 min, rend 4410 mana", "Spirit +10 - 10 min, restores 4410 mana") }, -- Bottled Alterac Spring Water
				{ 108, "INV_Box_01", nil, E("Repas sans bonus mais rapides", "Quick meals without a buff"), nil },
				{ 109, 42155, nil, nil, E("3 % de la vie et du mana par seconde - 25 s", "3% of health and mana per second - 25 s") }, -- Nutritious Rations
				{ 110, 83271, nil, nil, E("5 % de la vie et du mana par seconde - 20 s", "5% of health and mana per second - 20 s") }, -- Delicious Birthday Cake
				{ 111, 21537, nil, nil, E("4 % de la vie et du mana par seconde - 25 s", "4% of health and mana per second - 25 s") }, -- Festival Dumplings
				{ 112, 20031, nil, nil, E("2550 vie et 4410 mana - 30 s", "2550 health and 4410 mana - 30 s") }, -- Essence Mango
				{ 113, 60955, nil, nil, E("3180 vie - 30 s", "3180 health - 30 s") }, -- Gargantuan Tel'Abim Banana
				{ 116, "INV_Box_01", nil, E("Autres repas à effet (10 min)", "Other food with an effect (10 min)"), nil },
				{ 117, 18254, nil, nil, E("Intelligence +10 - 10 min", "Intellect +10 - 10 min") }, -- Runn Tum Tuber Surprise
				{ 118, 51714, nil, nil, E("Endurance +10 - 10 min", "Stamina +10 - 10 min") }, -- Sweet Mountain Berry
				{ 119, 51711, nil, nil, E("Agilité +10 - 10 min", "Agility +10 - 10 min") }, -- Sour Mountain Berry
				{ 120, 12217, nil, nil, E("Souffle de feu en mêlée - 10 min", "Melee fire breath - 10 min") }, -- Dragonbreath Chili
				{ 122, "INV_Box_01", nil, E("Repas OctoWoW pour progresser (15 min)", "OctoWoW levelling food (15 min)"), nil },
				{ 123, 51712, nil, nil, E("Endurance et Esprit +12", "Stamina and Spirit +12") }, -- Juicy Watermelon
				{ 124, 41673, nil, nil, E("Endurance et Esprit +8", "Stamina and Spirit +8") }, -- Crawford Apple Tarte
				{ 125, 41674, nil, nil, E("Endurance et Esprit +8", "Stamina and Spirit +8") }, -- Ambersap Glazed Boar Ribs
				{ 126, 51710, nil, nil, E("Endurance et Esprit +6", "Stamina and Spirit +6") }, -- Plump Country Pumpkin
				{ 127, 36668, nil, nil, E("Endurance et Esprit +6", "Stamina and Spirit +6") }, -- Lush Cabbage Head
				{ 128, 30818, nil, nil, E("Endurance et Esprit +2", "Stamina and Spirit +2") }, -- Maritime Gumbo
			},
		},
	},
}

data["WeaponOils"] = {
	name = AL["Weapon oils & stones"],
	ContentType = ENHANCE_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Weapon oils & stones"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Huiles (30 min)", "Oils (30 min)"), nil },
				{ 2, 20749, nil, nil, E("Dégâts des sorts +36, critique des sorts +1 %", "Spell damage +36, spell crit +1%") }, -- Brilliant Wizard Oil
				{ 3, 20748, nil, nil, E("12 mana / 5 s, soins +25", "12 mana / 5 s, healing +25") }, -- Brilliant Mana Oil
				{ 4, 20750, nil, nil, E("Dégâts des sorts +24", "Spell damage +24") }, -- Wizard Oil
				{ 5, 20747, nil, nil, E("8 mana / 5 s", "8 mana / 5 s") }, -- Lesser Mana Oil
				{ 6, 20746, nil, nil, E("Dégâts des sorts +16", "Spell damage +16") }, -- Lesser Wizard Oil
				{ 7, 23123, nil, nil, E("Dégâts des sorts +60 contre les morts-vivants - 1 h", "Spell damage +60 vs undead - 1 h") }, -- Blessed Wizard Oil
				{ 8, 3824, nil, nil, E("15 % de chances : Trait de l'ombre", "15% chance: Shadow Bolt") }, -- Shadow Oil
				{ 9, 3829, nil, nil, E("10 % de chances : Éclair de givre", "10% chance: Frostbolt") }, -- Frost Oil
				{ 16, "INV_Box_01", nil, E("Pierres et contrepoids (30 min)", "Stones and weights (30 min)"), nil },
				{ 17, 18262, nil, nil, E("Critique en mêlée +2 %", "Melee crit +2%") }, -- Elemental Sharpening Stone
				{ 18, 12404, nil, nil, E("Dégâts d'arme tranchante +8", "Sharp weapon damage +8") }, -- Dense Sharpening Stone
				{ 19, 12643, nil, nil, E("Dégâts d'arme contondante +8", "Blunt weapon damage +8") }, -- Dense Weightstone
				{ 20, 7964, nil, nil, E("Dégâts d'arme tranchante +6", "Sharp weapon damage +6") }, -- Solid Sharpening Stone
				{ 21, 7965, nil, nil, E("Dégâts d'arme contondante +6", "Blunt weapon damage +6") }, -- Solid Weightstone
				{ 22, 23122, nil, nil, E("Puissance d'attaque +100 contre les morts-vivants - 1 h", "Attack power +100 vs undead - 1 h") }, -- Consecrated Sharpening Stone
				{ 24, 60001, nil, nil, E("Retire l'amélioration temporaire de l'arme", "Removes the weapon's temporary enhancement") }, -- Cleaning Cloth
			},
		},
	},
}

data["Gems"] = {
	name = AL["Gems for rings & amulets"],
	ContentType = ENHANCE_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Gems for rings & amulets"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Gemmes pour bague ou amulette (niv. d'objet 25+)", "Gems for a ring or amulet (item level 25+)"), nil },
				{ 2, 56014, nil, nil, E("Toutes les caractéristiques +3", "All stats +3") }, -- Stunning Imperial Gemstone
				{ 3, 56015, nil, nil, E("Force +6", "Strength +6") }, -- Azerothian Ruby Gemstone
				{ 4, 56056, nil, nil, E("Force +5", "Strength +5") }, -- Burning Star Gemstone
				{ 5, 56008, nil, nil, E("Agilité +6", "Agility +6") }, -- Brilliant Opal Gemstone
				{ 6, 56002, nil, nil, E("Agilité +4", "Agility +4") }, -- Sharpened Citrine Gemstone
				{ 7, 56017, nil, nil, E("Endurance +6", "Stamina +6") }, -- Tempered Azerothian Gemstone
				{ 8, 56000, nil, nil, E("Endurance +3", "Stamina +3") }, -- Pristine Crystal Gemstone
				{ 9, 56007, nil, nil, E("Intelligence +6", "Intellect +6") }, -- Shining Sapphire Gemstone
				{ 10, 56003, nil, nil, E("Intelligence +4", "Intellect +4") }, -- Shimmering Aqua Gemstone
				{ 11, 56005, nil, nil, E("Esprit +4", "Spirit +4") }, -- Illuminated Gemstone
				{ 12, 56077, nil, nil, E("2 mana / 5 s", "2 mana / 5 s") }, -- Resurged Topaz Gemstone
				{ 13, 56006, nil, nil, E("Vampirisme +1 %", "Vampirism +1%") }, -- Glowing Ruby Gemstone
				{ 14, 61818, nil, nil, E("Blocage +1 %", "Block +1%") }, -- Gorgeous Mountain Gemstone
				{ 15, 56076, nil, nil, E("Armure +40", "Armor +40") }, -- Resilient Arcane Gemstone
				{ 16, 56010, nil, nil, E("Soins +12", "Healing +12") }, -- Beautiful Diamond Gemstone
				{ 17, 56001, nil, nil, E("Soins +7", "Healing +7") }, -- Gleaming Jade Gemstone
				{ 18, 56016, nil, nil, E("Dégâts des sorts +5", "Spell damage +5") }, -- Arcane Emerald Gemstone
				{ 19, 56112, nil, nil, E("Puissance des sorts +3", "Spell power +3") }, -- Ancient Dwarven Gemstone
				{ 20, 42191, nil, nil, E("Dégâts des Arcanes +9", "Arcane damage +9") }, -- Crystalized Topaz Gemstone
				{ 21, 56058, nil, nil, E("Dégâts des Arcanes +6", "Arcane damage +6") }, -- Pure Shining Moonstone
				{ 22, 56004, nil, nil, E("Dégâts de Feu +6", "Fire damage +6") }, -- Radiant Ember Gemstone
				{ 23, 56057, nil, nil, E("Dégâts de Givre +9", "Frost damage +9") }, -- Glittering Sapphire Gemstone
				{ 24, 56018, nil, nil, E("Dégâts de Nature +9", "Nature damage +9") }, -- Enchanted Emerald Gemstone
				{ 25, 56074, nil, nil, E("Pénétration des sorts +6", "Spell penetration +6") }, -- Graceful Agate Gemstone
				{ 26, 56013, nil, nil, E("Toutes les résistances +3", "All resistances +3") }, -- Flawless Black Gemstone
				{ 27, 56011, nil, nil, E("Résistance Arcanes +8", "Arcane resistance +8") }, -- Unstable Arcane Gemstone
				{ 28, 56012, nil, nil, E("Résistance Feu +8", "Fire resistance +8") }, -- Gloomy Diamond Gemstone
				{ 29, 56009, nil, nil, E("Résistance Nature +8", "Nature resistance +8") }, -- Elegant Emerald Gemstone
				{ 30, 56075, nil, nil, E("Résistance Ombre +8", "Shadow resistance +8") }, -- Dreary Opal Gemstone
			},
		},
	},
}

data["Buckles"] = {
	name = AL["Buckles, kits & scopes"],
	ContentType = ENHANCE_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Buckles, kits & scopes"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Boucles de ceinture (Forge)", "Belt buckles (Blacksmithing)"), nil },
				{ 2, 61784, nil, nil, E("Défense +5", "Defence +5") }, -- Arcanite Belt Buckle
				{ 3, 61785, nil, nil, E("Intelligence +10", "Intellect +10") }, -- Dreamsteel Belt Buckle
				{ 4, 61782, nil, nil, E("Agilité +6", "Agility +6") }, -- Mithril Belt Buckle
				{ 5, 61781, nil, nil, E("Pénétration d'armure +25", "Armor penetration +25") }, -- Iron Belt Buckle
				{ 6, 66, nil, nil, E("Puissance d'attaque à distance +14", "Ranged attack power +14") }, -- Gold Belt Buckle
				{ 7, 67, nil, nil, E("Dégâts de Feu +9", "Fire damage +9") }, -- Dragonscale Belt Buckle
				{ 8, 151, nil, nil, E("Soins +8", "Healing +8") }, -- Truesilver Belt Buckle
				{ 9, 82, nil, nil, E("Résistance Feu +10", "Fire resistance +10") }, -- Dark Iron Belt Buckle
				{ 10, 61783, nil, nil, E("Toutes les résistances +4", "All resistances +4") }, -- Thorium Belt Buckle
				{ 11, 131, nil, nil, E("Valeur de blocage +10", "Block value +10") }, -- Steel Belt Buckle
				{ 12, 61810, nil, nil, E("Dégâts critiques et périodiques subis -3 %", "Critical and periodic damage taken -3%") }, -- Bloody Belt Buckle
				{ 13, 42203, nil, nil, E("Intelligence +4", "Intellect +4") }, -- Ceremonial Belt Buckle
				{ 14, 61780, nil, nil, E("Endurance +2", "Stamina +2") }, -- Bronze Belt Buckle
				{ 15, 61779, nil, nil, E("Endurance +1", "Stamina +1") }, -- Copper Belt Buckle
				{ 16, "INV_Box_01", nil, E("Renforts d'armure", "Armor kits"), nil },
				{ 17, 61183, nil, nil, E("Sorts et soins +9 (niv. d'objet 60+)", "Spells and healing +9 (item level 60+)") }, -- Enchanted Armor Kit
				{ 18, 65, nil, nil, E("Puissance des sorts +5", "Spell power +5") }, -- Dragonmaw Armor Kit
				{ 19, 18251, nil, nil, E("Défense +3", "Defence +3") }, -- Core Armor Kit
				{ 20, 15564, nil, nil, E("Armure +40", "Armor +40") }, -- Rugged Armor Kit
				{ 21, 8173, nil, nil, E("Armure +32", "Armor +32") }, -- Thick Armor Kit
				{ 23, "INV_Box_01", nil, E("Armes, boucliers et bottes", "Weapons, shields and boots"), nil },
				{ 24, 18283, nil, nil, E("Lunette : toucher à distance +3 %", "Scope: ranged hit +3%") }, -- Biznicks 247x128 Accurascope
				{ 25, 10548, nil, nil, E("Lunette : dégâts +7", "Scope: damage +7") }, -- Sniper Scope
				{ 26, 12645, nil, nil, E("Pointe de bouclier en thorium", "Thorium shield spike") }, -- Thorium Shield Spike
				{ 27, 6043, nil, nil, E("Arme à deux mains 3 % plus rapide", "Two-handed weapon 3% faster") }, -- Iron Counterweight
				{ 28, 6041, nil, nil, E("Empêche le désarmement", "Prevents disarm") }, -- Steel Weapon Chain
				{ 29, 61182, nil, nil, E("Éperons : vitesse de monture", "Spurs: mount speed") }, -- Thorium Spurs
				{ 30, 7969, nil, nil, E("Éperons : vitesse de monture", "Spurs: mount speed") }, -- Mithril Spurs
			},
		},
	},
}

data["Survival"] = {
	name = AL["Survival, fishing & bandages"],
	ContentType = SURVIVAL_CONTENT,
	LoadDifficulty = NORMAL_DIFF,
	TableType = NORMAL_ITTYPE,
	items = {
		{
			name = AL["Survival, fishing & bandages"],
			[NORMAL_DIFF] = {
				{ 1, "INV_Box_01", nil, E("Baumes (Survie, 12 s)", "Salves (Survival, 12 s)"), nil },
				{ 2, 42129, nil, nil, E("Rend 600 points de vie", "Restores 600 health") }, -- Major Healing Salve
				{ 3, 42128, nil, nil, E("Rend 486 points de vie", "Restores 486 health") }, -- Stabilizing Healing Salve
				{ 4, 42127, nil, nil, E("Rend 312 points de vie", "Restores 312 health") }, -- Superior Healing Salve
				{ 5, 42126, nil, nil, E("Rend 192 points de vie", "Restores 192 health") }, -- Potent Healing Salve
				{ 6, 42125, nil, nil, E("Rend 144 points de vie", "Restores 144 health") }, -- Healing Salve
				{ 7, 42233, nil, nil, E("Rend 96 points de vie", "Restores 96 health") }, -- Weak Healing Salve
				{ 8, 2633, nil, nil, E("Soigne maladies et poisons", "Cures diseases and poisons") }, -- Jungle Remedy
				{ 10, "INV_Box_01", nil, E("Voyage", "Travel"), nil },
				{ 11, 42130, nil, nil, E("Vitesse de course +60 % - 6 s", "Run speed +60% - 6 s") }, -- Spiced Berries
				{ 12, 42131, nil, nil, E("Vitesse de monture +5 % - 15 min", "Mount speed +5% - 15 min") }, -- Aromatic Berries
				{ 13, 42156, nil, nil, E("Ralentit la chute - 10 s", "Slows your fall - 10 s") }, -- Emergency Parachute
				{ 14, 42230, nil, nil, E("Camouflage - 60 s", "Camouflage - 60 s") }, -- Advanced Camouflage
				{ 16, "INV_Box_01", nil, E("Pièges et projectiles", "Traps and throwables"), nil },
				{ 17, 42328, nil, nil, E("Piège : dégâts et immobilisation", "Trap: damage and root") }, -- Snap Trap
				{ 18, 42132, nil, nil, E("Immobilise 2 s", "Roots for 2 s") }, -- Throwable Net
				{ 19, 106, nil, nil, E("Ralentit de 60 % - 2 s", "Slows by 60% - 2 s") }, -- Slowing Bolas
				{ 21, "INV_Box_01", nil, E("Pêche", "Fishing"), nil },
				{ 22, 145, nil, nil, E("Pêche +125 - 5 min", "Fishing +125 - 5 min") }, -- Premium Fishing Lure
				{ 23, 133, nil, nil, E("Pêche +100 - 5 min", "Fishing +100 - 5 min") }, -- Savory Fishing Lure
				{ 24, 125, nil, nil, E("Pêche +75 - 10 min", "Fishing +75 - 10 min") }, -- Spicy Fishing Lure
				{ 25, 114, nil, nil, E("Pêche +50 - 10 min", "Fishing +50 - 10 min") }, -- Simple Fishing Lure
				{ 26, 42331, nil, nil, E("Attire les anguilles pierre-écaille", "Lures Stonescale Eels") }, -- Stonescale Fishing Trap
				{ 27, 42330, nil, nil, E("Attire les aileron-de-feu", "Lures Firefin Snappers") }, -- Firefin Fishing Trap
				{ 28, 42329, nil, nil, E("Attire les bouches-noires huileuses", "Lures Oily Blackmouths") }, -- Blackmouth Fishing Trap
				{ 101, "INV_Box_01", nil, E("Bandages (Secourisme)", "Bandages (First Aid)"), nil },
				{ 102, 14530, nil, nil, E("2000 points de vie - 8 s", "2000 health - 8 s") }, -- Heavy Runecloth Bandage
				{ 103, 14529, nil, nil, E("1360 points de vie - 8 s", "1360 health - 8 s") }, -- Runecloth Bandage
				{ 104, 8545, nil, nil, E("1104 points de vie - 8 s", "1104 health - 8 s") }, -- Heavy Mageweave Bandage
				{ 105, 8544, nil, nil, E("800 points de vie - 8 s", "800 health - 8 s") }, -- Mageweave Bandage
				{ 107, 8546, nil, nil, E("Ranime un mort à 15 % (hors combat)", "Revives a dead player at 15% (out of combat)") }, -- Powerful Smelling Salts
				{ 116, "INV_Box_01", nil, E("Divers OctoWoW", "OctoWoW utility"), nil },
				{ 117, 83000, nil, nil, E("Met en pause les améliorations mondiales", "Pauses your world buffs") }, -- Chronoboon Displacer
				{ 118, 51312, nil, nil, E("Portail vers Hurlevent", "Wormhole to Stormwind") }, -- Portable Wormhole Generator: Stormwind
				{ 119, 51313, nil, nil, E("Portail vers Orgrimmar", "Wormhole to Orgrimmar") }, -- Portable Wormhole Generator: Orgrimmar
			},
		},
	},
}
