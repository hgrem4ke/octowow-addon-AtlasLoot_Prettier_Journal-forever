local _G = getfenv(0)

-- lua
local tonumber, type = tonumber, type
local str_match, str_format = string.match, string.format

-- WoW
local UnitSex = UnitSex
local GetFactionInfoByID = GetFactionInfoByID or function(factionID)
	if C_Reputation and C_Reputation.GetFactionDataByID then
		local data = C_Reputation.GetFactionDataByID(factionID)
		if data then
			return data.name, data.description, data.reaction, data.currentReactionThreshold, data.nextReactionThreshold, data.currentStanding
		end
	end
end

local AtlasLoot = _G.AtlasLootJournal
local Faction = AtlasLoot.Button:AddType("Faction", "f")
local AL = AtlasLoot.Locales
local ClickHandler = AtlasLoot.ClickHandler

local RGBToHex = AtlasLoot.RGBToHex

--[[
	-- rep info ("f1435rep3" = Unfriendly rep @ Shado-Pan Assault)
	1. Hated
	2. Hostile
	3. Unfriendly
	4. Neutral
	5. Friendly
	6. Honored
	7. Revered
	8. Exalted
	-- if rep index is in between 11 and 16, means it has friendship reputation
]]

local FactionClickHandler
local PlayerSex

local TT_YES = "|cff00ff00"..YES
local TT_NO = "|cffff0000"..NO
local TT_YES_REV = "|cffff0000"..YES
local TT_NO_REV = "|cff00ff00"..NO

local FACTION_REP_COLORS
local FACTION_IMAGES = {
	[0] = "Interface\\Icons\\Achievement_Reputation_08", -- dummy

	-- AV
	[729] = "Interface\\Icons\\INV_BannerPVP_01", -- Frostwolf Clan
	[730] = "Interface\\Icons\\INV_BannerPVP_02", -- Stormpike Guard
	-- AB
	[510] = "Interface\\Icons\\INV_BannerPVP_01", -- The Defilers
	[509] = "Interface\\Icons\\INV_BannerPVP_02", -- The League of Arathor
	-- WS
	[889] = "Interface\\Icons\\INV_BannerPVP_01", -- Warsong Outriders
	[890] = "Interface\\Icons\\INV_BannerPVP_02", -- Silverwing Sentinels

	-- Classic
	[21] = "Interface\\Icons\\INV_Helmet_66",                     --Booty Bay
	[47] = "Interface\\Icons\\inv_misc_tournaments_symbol_dwarf", --Ironforge
	[59] = "Interface\\Icons\\INV_Ingot_Mithril",                 --Thorium Brotherhood
	[68] = "Interface\\Icons\\inv_misc_tournaments_symbol_scourge", --Undercity
	[69] = "Interface\\Icons\\inv_misc_tournaments_banner_nightelf", --Darnassus
	[70] = "Interface\\Icons\\INV_Misc_Bandana_03",               --Syndicate
	[72] = "Interface\\Icons\\inv_misc_tournaments_symbol_human", --Stormwind
	[76] = "Interface\\Icons\\inv_misc_tournaments_symbol_orc",   --Orgrimmar
	[81] = "Interface\\Icons\\inv_misc_tournaments_symbol_tauren", --Thunder Bluff
	[87] = "Interface\\Icons\\INV_Helmet_66",                     --Bloodsail Buccaneers
	[92] = "Interface\\Icons\\INV_Misc_Foot_Centaur",             --Gelkis Clan Centaur
	[93] = "Interface\\Icons\\INV_Misc_Foot_Centaur",             --Magram Clan Centaur
	[169] = "Interface\\Icons\\INV_Misc_Coin_02",                 --Steamwheedle Cartel
	[270] = "Interface\\Icons\\inv_jewelry_ring_46",              --Zandalar Tribe
	[349] = "Interface\\Icons\\Ability_Rogue_Disguise",           --Ravenholdt
	[369] = "Interface\\Icons\\INV_Misc_Coin_02",                 --Gadgetzan
	[470] = "Interface\\Icons\\INV_Misc_Coin_02",                 --Ratchet
	[471] = "Interface\\Icons\\Ability_Mount_Gryphon_01",         --Wildhammer Clan
	[529] = "Interface\\Icons\\inv_jewelry_talisman_07",          --Argent Dawn
	[530] = "Interface\\Icons\\inv_misc_tournaments_symbol_troll", --Darkspear Trolls
	[576] = "Interface\\Icons\\inv_misc_horn_01",                 --Timbermaw Hold
	[577] = "Interface\\Icons\\INV_Misc_Coin_02",                 --Everlook
	[589] = "Interface\\Icons\\ability_mount_pinktiger",          --Wintersaber Trainers
	[609] = "Interface\\Icons\\ability_racial_ultravision",       --Cenarion Circle
	[749] = "Interface\\Icons\\spell_shadow_demonbreath",         --Hydraxian Waterlords
	[809] = "Interface\\Icons\\INV_Misc_Book_11",                 --Shen'dralar
	[909] = "Interface\\Icons\\INV_Misc_Ticket_Darkmoon_01",      --Darkmoon Faire
	[910] = "Interface\\Icons\\inv_misc_head_dragon_bronze",      --Brood of Nozdormu

	-- BC
	[922] = "Interface\\Icons\\INV_Misc_Bandana_03",           -- Tranquillien
	[932] = "Interface\\Icons\\Spell_Holy_SealOfSalvation",    -- The Aldor
	[933] = "Interface\\Icons\\INV_Weapon_Shortblade_31",      -- TheConsortium
	[934] = "Interface\\Icons\\Spell_Holy_ChampionsBond",      -- The Scryers
	[935] = "Interface\\Icons\\Spell_Nature_LightningOverload", -- The Sha'tar
	[941] = "Interface\\Icons\\INV_Misc_Foot_Centaur",         -- The Mag'har
	[942] = "Interface\\Icons\\INV_Misc_Ammo_Arrow_02",        -- Cenarion Expedition
	[946] = "Interface\\Icons\\INV_BannerPVP_02",              -- Honor Hold
	[947] = "Interface\\Icons\\INV_BannerPVP_01",              -- Thrallmar
	[967] = "Interface\\Icons\\INV_Jewelry_Ring_62",           -- The Violet Eye
	[970] = "Interface\\Icons\\INV_Mushroom_10",               -- Sporeggar
	[978] = "Interface\\Icons\\INV_Misc_Foot_Centaur",         -- Kurenai
	[989] = "Interface\\Icons\\Ability_Warrior_VictoryRush",   -- Keepers of Time
	[990] = "Interface\\Icons\\INV_Misc_MonsterScales_13",     -- The Scale of the Sands
	[1015] = "Interface\\Icons\\Ability_Mount_Netherdrakepurple", -- Netherwing
	[1031] = "Interface\\Icons\\INV_Misc_Ribbon_01",           -- Sha'tari Skyguard
	[1038] = "Interface\\Icons\\INV_DataCrystal01",            -- Ogri'la
	[1077] = "Interface\\Icons\\INV_Misc_Statue_04",           -- Shattered Sun Offensive

	-- Wrath
	[1037] = 134981, -- Alliance Vanguard
	[1106] = 236315, -- Argent Crusade


	-- OctoWoW
	[10] = "Interface\\Icons\\INV_Misc_Gem_Diamond_02", -- Draenei Exiles
	[54] = "Interface\\Icons\\INV_Gizmo_02", -- Gnomeregan Exiles
	[61] = "Interface\\Icons\\Spell_Arcane_PortalDalaran", -- Dalaran
	[108] = "Interface\\Icons\\INV_Shield_05", -- Theramore
	[269] = "Interface\\Icons\\INV_Misc_Gem_Sapphire_02", -- Silvermoon Remnant
	[893] = "Interface\\Icons\\INV_Misc_Head_Troll_01", -- Revantusk Trolls
	[1001] = "Interface\\Icons\\INV_Gizmo_02", -- Durotar Labor Union
	[1007] = "Interface\\Icons\\INV_Misc_PocketWatch_01", -- Wardens of Time
	[1008] = "Interface\\Icons\\INV_Sword_48", -- Steamwheedle Blood Ring
	[1011] = "Interface\\Icons\\INV_Misc_Ribbon_01", -- Kul Tiras
	[1012] = "Interface\\Icons\\INV_Misc_Head_Dragon_Black", -- Stonemaul Tribe
	[1014] = "Interface\\Icons\\Spell_Nature_EarthBindTotem", -- Earthen Ring
}

-- Name fallbacks
local FACTION_KEY = {
	-- Classic Battlegrounds
	[729] = "Frostwolf Clan",
	[730] = "Stormpike Guard",
	[510] = "The Defilers",
	[509] = "The League of Arathor",
	[889] = "Warsong Outriders",
	[890] = "Silverwing Sentinels",
	-- Classic
	[21] = "Booty Bay",
	[47] = "Ironforge",
	[59] = "Thorium Brotherhood",
	[68] = "Undercity",
	[69] = "Darnassus",
	[70] = "Syndicate",
	[72] = "Stormwind",
	[76] = "Orgrimmar",
	[81] = "Thunder Bluff",
	[87] = "Bloodsail Buccaneers",
	[92] = "Gelkis Clan Centaur",
	[93] = "Magram Clan Centaur",
	[169] = "Steamwheedle Cartel",
	[270] = "Zandalar Tribe",
	[349] = "Ravenholdt",
	[369] = "Gadgetzan",
	[470] = "Ratchet",
	[471] = "Wildhammer Clan",
	[529] = "Argent Dawn",
	[530] = "Darkspear Trolls",
	[576] = "Timbermaw Hold",
	[577] = "Everlook",
	[589] = "Wintersaber Trainers", -- Alli only
	[609] = "Cenarion Circle",
	[749] = "Hydraxian Waterlords",
	[809] = "Shen'dralar",
	[909] = "Darkmoon Faire",
	[910] = "Brood of Nozdormu",
	-- BC
	[922] = "Tranquillien",      -- Horde only
	[941] = "The Mag'har",       -- Horde only
	[946] = "Honor Hold",        -- Alli only
	[947] = "Thrallmar",         -- Horde only
	[978] = "Kurenai",           -- Alli only
	--Wrath
	[1037] = "Alliance Vanguard", -- Alli only
	[1052] = "Horde Expedition", -- Horde only
	[1094] = "The Silver Covenant", -- Alli only
	[1124] = "The Sunreavers",   -- Horde only

	-- OctoWoW
	[10] = "Draenei Exiles",
	[54] = "Gnomeregan Exiles",
	[61] = "Dalaran",
	[108] = "Theramore",
	[269] = "Silvermoon Remnant",
	[893] = "Revantusk Trolls",
	[1001] = "Durotar Labor Union",
	[1007] = "Wardens of Time",
	[1008] = "Steamwheedle Blood Ring",
	[1011] = "Kul Tiras",
	[1012] = "Stonemaul Tribe",
	[1014] = "Earthen Ring",
}

local FACTION_DESC_EN = {
	[529]  = "An organization focused on protecting Azeroth from the threat of the Scourge. Bastions of the Argent Dawn can be found in the Western and Eastern Plaguelands.",
	[576]  = "As the last uncorrupted furbolg tribe, the Timbermaw Hold furbolgs try to preserve their peaceful ways in their tunnel stronghold between Felwood, Moonglade, and Winterspring.",
	[59]   = "The dwarfs of the Thorium Brotherhood epitomize excellence in craftsmanship and seek to unlock the secrets of Dark Iron and Blackrock Mountain.",
	[609]  = "The druids of Cenarion Circle are guardians of nature and work to heal the lands of Azeroth from the corruption of Silithus and the Emerald Dream.",
	[270]  = "The Zandalar Tribe of trolls seeks to halt the rise of Hakkar the Soulflayer in Zul'Gurub and preserve the history of all troll tribes.",
	[910]  = "The bronze dragonflight descendants of Nozdormu guard the caverns of time and stand watch against the Qiraji threat in Ahn'Qiraj.",
	[749]  = "These elemental water lords of Azshara oppose the fire forces of Ragnaros within the Molten Core.",
	[87]   = "A ruthless pirate fleet sailing the South Seas and terrorizing Booty Bay along the coast of Stranglethorn Vale.",
	[589]  = "Rivern Frostwind and his isolated group of trainers in Winterspring dedicate their lives to raising and training wintersaber mounts.",
	[729]  = "The Frostwolf Clan of Alterac Valley fights to defend their ancestral home in the Alterac Mountains from the Stormpike Expedition.",
	[730]  = "The dwarven Stormpike Guard expedition seeks to prospect for minerals and relics in Alterac Valley.",
	[509]  = "The League of Arathor seeks to reclaim the resource-rich Arathi Basin for the Alliance and the former kingdom of Stromgarde.",
	[510]  = "The Forsaken Defilers fight to seize control of Arathi Basin's resources for the Horde and Undercity.",
	[889]  = "The Warsong Outriders defend the logging camps of Warsong Gulch against the night elves of Ashenvale.",
	[890]  = "The Silverwing Sentinels fight to drive the Warsong orc lumberjacks out of the sacred forests of Ashenvale.",
	[92]   = "These centaur have made their home in the southern region of Desolace. Mortal enemies of the Magram Centaur. Quartermaster Molkar offers Enchanting, Leatherworking, and Tailoring recipes at Honored (15 Carved Centaur Totems).",
	[93]   = "These centaur have made their home in the eastern region of Desolace. Mortal enemies of the Gelkis Centaur. Quartermaster Gorhak offers Alchemy, Blacksmithing, and Engineering recipes at Honored (15 Carved Centaur Totems).",
	[809]  = "A remnant of the once powerful Highborne elves living in Dire Maul, yet still wise and knowledgeable in the arcane arts.",
	[349]  = "This clandestine guild of thieves and assassins in Hillsbrad Foothills welcomes only those of extraordinary prowess into its ranks.",
	[909]  = "A traveling carnival showcasing the weird and extraordinary, alternating monthly between Elwynn Forest and Mulgore.",
	[169]  = "The neutral goblin trade cartel governing Booty Bay, Gadgetzan, Ratchet, and Everlook across Azeroth.",
	[21]   = "This booming coastal city in Stranglethorn Vale is run by Baron Revilgaz of the Blackwater Raiders, mortal enemies of the Bloodsail Buccaneers.",
	[369]  = "Capital of the Steamwheedle Cartel in Tanaris and home to goblinhood's finest engineers, alchemists, and merchants.",
	[470]  = "Part of the Steamwheedle Cartel, this goblin port in The Barrens provides a neutral haven for travelers and seafarers.",
	[577]  = "This trading post in Winterspring is run by the goblins of the Steamwheedle Cartel.",
	[70]   = "A primarily human criminal organization operating out of the Alterac Mountains and Hillsbrad Foothills.",
	[471]  = "The wildhammer dwarves of Aerie Peak in the Hinterlands, renowned gryphon riders and allies of the Alliance.",

	-- OctoWoW
	[10] = "Draenei who live in exile on Azeroth: the Sanv in the Swamp of Sorrows and the Moro'gai on Moonwhisper Coast.",
	[54] = "The gnomes driven out of Gnomeregan, who work on taking their city back from Dun Morogh.",
	[61] = "The mages of the Kirin Tor and their city. Open to the Alliance only on OctoWoW.",
	[108] = "The human harbor city of Dustwallow Marsh.",
	[269] = "The high elves loyal to the Alliance, gathered in the Thalassian Highlands.",
	[893] = "Forest trolls of the Hinterlands who side with the Horde.",
	[1001] = "The goblin workers of the Horde in Durotar, settled in Sparkwater Port.",
	[1007] = "Bronze dragonflight agents who guard the Caverns of Time.",
	[1008] = "The goblins who run the Blood Ring arena in Stranglethorn Vale.",
	[1011] = "The seafaring human kingdom of Kul Tiras.",
	[1012] = "The Stonemaul ogres of Dustwallow Marsh, allies of the Horde.",
	[1014] = "Shamans who listen to the elements. Open to the Horde only on OctoWoW.",
}

local FACTION_DESC_DE = {
	[529]  = "Eine Organisation, die Azeroth vor der Geißel beschützt. Stützpunkte der Argentumdämmerung befinden sich in den Westlichen und Östlichen Pestländern.",
	[576]  = "Als letzter unverdorbener Furbolgstamm bewahren die Holzschlundfeste-Furbolgs ihre friedliche Lebensweise in den Tunneln zwischen Teufelswald, Mondlichtung und Winterquell.",
	[59]   = "Die Zwerge der Thoriumbruderschaft stehen für höchste Handwerkskunst und erforschen die Geheimnisse des Dunkeleisens im Schwarzfels.",
	[609]  = "Die Druiden des Zirkels des Cenarius sind Hüter der Natur und bekämpfen die Verderbnis in Silithus und im Smaragdgrünen Traum.",
	[270]  = "Der Stamm der Zandalari versucht, den Aufstieg von Hakkar dem Seelenschinder in Zul'Gurub aufzuhalten.",
	[910]  = "Die bronzenen Drachen von Nozdormus Brut wachen über die Zeit und bekämpfen die Bedrohung der Qiraji in Ahn'Qiraj.",
	[749]  = "Die Wasserelementarlords von Azshara bekämpfen die feurigen Diener von Ragnaros im Geschmolzenen Kern.",
	[87]   = "Eine ruchlose Piratenflotte der Südmeere, die Beutebucht an der Küste des Schlingendorntals unsicher macht.",
	[589]  = "Rivern Frostwind widmet sich in Winterquell der Aufzucht und Ausbildung der seltenen Frostsäbler.",
	[729]  = "Der Frostwolfklan im Alteractal verteidigt seine Heimat in den Alteracbergen gegen die Sturmlanzenexpedition.",
	[730]  = "Die zwergische Sturmlanzengarde sucht im Alteractal nach Rohstoffen und geschichtlichen Relikten.",
	[509]  = "Der Bund von Arathor kämpft darum, das rohstoffreiche Arathibecken für die Allianz zurückzuerobern.",
	[510]  = "Die Entweihten der Verlassenen kämpfen darum, die Rohstoffe des Arathibeckens für die Horde zu sichern.",
	[889]  = "Die Vorhut des Kriegshymnenklans verteidigt die Holzfällerlager der Kriegshymnenschlucht.",
	[890]  = "Die Schildwachen der Silberschwingen kämpfen darum, den Kriegshymnenklan aus den Wäldern des Eschentals zu vertreiben.",
	[92]   = "Diese Zentauren leben im Süden von Desolace und sind Todfeinde des Magramklans. Rüstmeister Molkar bietet ab Wohlwollend Verzauberkunst-, Lederverarbeitungs- und Schneidereirezepte (15 Geschnitzte Zentaurentotems).",
	[93]   = "Diese Zentauren leben im Osten von Desolace und sind Todfeinde des Gelkisklans. Rüstmeister Gorhak bietet ab Wohlwollend Alchemie-, Schmiedekunst- und Ingenieurskunstrezepte (15 Geschnitzte Zentaurentotems).",
	[809]  = "Die Überlebenden der einst mächtigen Hochgeborenen in Düsterbruch, die noch immer über gewaltiges arkanes Wissen verfügen.",
	[349]  = "Diese geheime Gilde von Dieben und Assassinen im Vorgebirge des Hügellands nimmt nur die fähigsten Mitglieder auf.",
	[909]  = "Ein wandernder Jahrmarkt voller Wunder und Kuriositäten, der monatlich zwischen dem Wald von Elwynn und Mulgore wechselt.",
	[169]  = "Das neutrale Goblin-Handelskartell, das Beutebucht, Gadgetzan, Ratschet und Ewige Warte in ganz Azeroth verwaltet.",
	[21]   = "Diese blühende Hafenstadt im Schlingendorntal wird von Baron Revilgaz von den Schwarzmeeräubern geführt, den Todfeinden der Blutsegelbukaniere.",
	[369]  = "Hauptstadt des Dampfdruckkartells in Tanaris und Heimat der besten Goblin-Ingenieure, Alchemisten und Händler.",
	[470]  = "Dieser Goblinhafen des Dampfdruckkartells im Brachland bietet Reisenden und Seefahrern einen neutralen Zufluchtsort.",
	[577]  = "Dieser Handelsposten in Winterquell wird von den Goblins des Dampfdruckkartells betrieben.",
	[70]   = "Eine hauptsächlich menschliche Verbrecherorganisation im Alteracgebirge und im Vorgebirge des Hügellands.",
	[471]  = "Die Wildhammerzwerge vom Nistgipfel im Hinterland, berühmte Greifenreiter und Verbündete der Allianz.",
}

-- Descriptions françaises des factions propres au serveur (le client ne les traduit pas)
local FACTION_DESC_FR = {
	[10] = "Des draeneï exilés sur Azeroth : les Sanv dans le marais des Chagrins et les Moro'gai sur la côte Moonwhisper.",
	[54] = "Les gnomes chassés de Gnomeregan, qui préparent la reconquête de leur ville depuis Dun Morogh.",
	[61] = "Les mages du Kirin Tor et leur cité. Réservée à l'Alliance sur OctoWoW.",
	[108] = "La cité portuaire humaine du marais d'Âprefange.",
	[269] = "Les hauts-elfes restés fidèles à l'Alliance, réunis dans les Thalassian Highlands.",
	[893] = "Des trolls des forêts des Hinterlands, alliés de la Horde.",
	[1001] = "Les ouvriers gobelins de la Horde à Durotar, installés à Sparkwater Port.",
	[1007] = "Les agents du vol de bronze qui gardent les grottes du Temps.",
	[1008] = "Les gobelins qui tiennent l'arène Blood Ring à Strangleronce.",
	[1011] = "Le royaume humain et marin de Kul Tiras.",
	[1012] = "Les ogres Cognepierre du marais d'Âprefange, alliés de la Horde.",
	[1014] = "Des chamans à l'écoute des éléments. Réservé à la Horde sur OctoWoW.",
}

-- Intendants d'après https://octowow.st/db/ : nom, zone, x, y
local FACTION_QUARTERMASTER = {
	[10] = { { "Zad'ran", 8, 26.8, 32.5 }, { "Mogh'ador", 618, 82.1, 37.0 } }, -- Draenei Exiles
	[47] = { { "Hemming Silverbeard", 1537, 31.9, 62.3 } }, -- Ironforge
	[54] = { { "Axis Spinpistol", 1, 23.6, 29.1 } }, -- Gnomeregan Exiles
	[59] = { { "Lokhtos Darkbargainer", 1584, 16.8, 39.2 } }, -- Thorium Brotherhood
	[61] = { { "Lonum Magicus", 130, 62.5, 64.9 } }, -- Dalaran
	[68] = { { "Loren Goodcorn", 1497, 70.0, 43.7 } }, -- Undercity
	[69] = { { "Anisalah Starcaller", 141, 29.4, 54.7 } }, -- Darnassus
	[70] = { { "Anna Lacroix", 36, 39.2, 15.9 } }, -- Syndicate
	[72] = { { "Valiant", 1519, 74.9, 52.8 } }, -- Stormwind
	[76] = { { "Gorrok", 1637, 41.6, 68.0 } }, -- Orgrimmar
	[81] = { { "Lansa Skyseer", 215, 38.9, 28.6 } }, -- Thunder Bluff
	[87] = { { "Larry Bladeknuckle", 33, 30.6, 90.6 } }, -- Bloodsail Buccaneers
	[92] = { { "Earthcaller Jalyssa", 405, 36.5, 81.2 } }, -- Gelkis Clan Centaur
	[93] = { { "Deathcaller Aisha", 405, 73.9, 73.8 } }, -- Magram Clan Centaur
	[108] = { { "Lorath Silverwing", 15, 66.2, 49.2 } }, -- Theramore
	[269] = { { "Soalara Dawnstar", 5225 } }, -- Silvermoon Remnant
	[270] = { { "Rin'wosho the Trader", 33, 15.1, 16.0 } }, -- Zandalar Tribe
	[349] = { { "John Smith", 36, 86.0, 80.6 } }, -- Ravenholdt
	[471] = { { "Alyssa Stormbolt", 47, 14.2, 44.6 } }, -- Wildhammer Clan
	[509] = { { "Samuel Hawke", 45, 46.0, 45.2 } }, -- The League of Arathor
	[510] = { { "Rutherford Twing", 45, 73.3, 29.7 } }, -- The Defilers
	[529] = { { "Argent Quartermaster Lightspark", 28, 42.8, 83.7 }, { "Quartermaster Miranda Breechlock", 139, 81.6, 60.0 } }, -- Argent Dawn
	[530] = { { "Vuh'sha Torntusk", 14, 56.3, 73.7 } }, -- Darkspear Trolls
	[576] = { { "Meilosh", 361, 65.7, 2.8 } }, -- Timbermaw Hold
	[609] = { { "Aendel Windspear", 1377, 50.7, 33.5 } }, -- Cenarion Circle
	[749] = { { "Hydrolon", 16, 79.1, 73.8 } }, -- Hydraxian Waterlords
	[809] = { { "Elisandra Spellbinder", 2557 } }, -- Shen'dralar
	[893] = { { "Tan'Pogo" } }, -- Revantusk Trolls
	[1001] = { { "Vanessa Clang", 14, 58.6, 26.4 } }, -- Durotar Labor Union
	[1007] = { { "Dronormu", 440, 63.5, 57.6 } }, -- Wardens of Time
	[1008] = { { "Bradley Steel", 33, 31.6, 49.1 } }, -- Steamwheedle Blood Ring
	[1014] = { { "Deechenu", 406, 49.5, 68.8 } }, -- Earthen Ring
}

ClickHandler:Add(
	"Faction",
	{
		WoWHeadLink = { "RightButton", "Shift" },
		--ChatLink = { "LeftButton", "Shift" },
		types = {
			--ChatLink = true,
			WoWHeadLink = true,
		},
	},
	{
		--{ "ChatLink", 	AL["Chat Link"], 	AL["Add item into chat"] },
		{ "WoWHeadLink", AL["Show WowHead link"], AL["Shows a copyable link for WoWHead"] },
	}
)

local REP_STANDING_KEYS = {
	[1] = "Hated",
	[2] = "Hostile",
	[3] = "Unfriendly",
	[4] = "Neutral",
	[5] = "Friendly",
	[6] = "Honored",
	[7] = "Revered",
	[8] = "Exalted",
}

local function GetLocRepStanding(id)
	local k = REP_STANDING_KEYS[id or 4]
	if k and AtlasLoot.IngameLocales then
		return AtlasLoot.IngameLocales[k]
	end
	if (id > 10) then
		return FACTION_STANDING_LABEL4_FEMALE
	else
		return PlayerSex == 3 and _G["FACTION_STANDING_LABEL"..(id or 4).."_FEMALE"] or _G["FACTION_STANDING_LABEL"..(id or 4)]
	end
end

-- TODO: Create faction data module?
function AtlasLoot:Faction_GetFactionName(factionID)
	local clientName = GetFactionInfoByID(factionID)
	local engKey = FACTION_KEY[factionID]
	if clientName and engKey and clientName ~= engKey and AtlasLoot.ReverseKeyMap then
		AtlasLoot.ReverseKeyMap[clientName] = engKey
	end
	local activeLoc = (AtlasLoot.GetActiveLocale and AtlasLoot.GetActiveLocale()) or "enUS"
	if activeLoc == "enGB" then activeLoc = "enUS" end
	local clientLoc = (_G.GetLocale and _G.GetLocale()) or "enUS"
	if clientLoc == "enGB" then clientLoc = "enUS" end
	if activeLoc == "enUS" and engKey then
		return engKey
	end
	if engKey then
		local tr = AL[engKey]
		if tr and tr ~= engKey then
			return tr
		end
		if activeLoc ~= clientLoc then
			return engKey
		end
	end
	return (clientName and AtlasLoot.TranslateText and AtlasLoot.TranslateText(clientName)) or clientName or engKey or FACTION.." "..factionID
end

local function GetBaseDescription(factionID, clientDesc)
	local activeLoc = (AtlasLoot.GetActiveLocale and AtlasLoot.GetActiveLocale()) or "enUS"
	if activeLoc == "enGB" then activeLoc = "enUS" end
	local clientLoc = (_G.GetLocale and _G.GetLocale()) or "enUS"
	if clientLoc == "enGB" then clientLoc = "enUS" end

	if activeLoc == "frFR" and FACTION_DESC_FR[factionID] then
		return FACTION_DESC_FR[factionID]
	elseif activeLoc == "enUS" then
		return FACTION_DESC_EN[factionID] or (clientLoc == "enUS" and clientDesc) or clientDesc or ""
	elseif activeLoc == "deDE" then
		if clientLoc == "deDE" and clientDesc and clientDesc ~= "" then
			return clientDesc
		end
		return FACTION_DESC_DE[factionID] or FACTION_DESC_EN[factionID] or clientDesc or ""
	elseif activeLoc == clientLoc then
		return (clientDesc and clientDesc ~= "" and clientDesc) or FACTION_DESC_EN[factionID] or ""
	else
		return FACTION_DESC_EN[factionID] or clientDesc or ""
	end
end

function AtlasLoot:Faction_GetFactionDescription(factionID, clientDesc)
	local text = GetBaseDescription(factionID, clientDesc)
	local list = FACTION_QUARTERMASTER[factionID]
	if not list then return text end
	local names = {}
	for i = 1, #list do
		local npc = list[i]
		local place = npc[2] and AtlasLoot.Octo and AtlasLoot.Octo.GetZoneName(npc[2])
		local entry = place and npc[1]..", "..place or npc[1]
		if npc[3] then entry = str_format("%s (%.1f, %.1f)", entry, npc[3], npc[4]) end
		names[i] = entry
	end
	local line = str_format(AL["Quartermaster: %s"], table.concat(names, " / "))
	return (text and text ~= "") and text.."\n\n"..line or line
end

function Faction.OnSet(button, second)
	if not FactionClickHandler then
		FactionClickHandler = ClickHandler:GetHandler("Faction")

		PlayerSex = UnitSex("player")

		FACTION_REP_COLORS = {}
		for i = 1, #FACTION_BAR_COLORS do
			FACTION_REP_COLORS[i] = RGBToHex(FACTION_BAR_COLORS[i])
		end
		RGBToHex = nil
	end
	if not button then return end

	if second and button.__atlaslootinfo.secType then
		if type(button.__atlaslootinfo.secType[2]) == "table" then
			button.secButton.FactionID = button.__atlaslootinfo.secType[2][1]
			button.secButton.RepID = button.__atlaslootinfo.secType[2][2]
		else
			button.secButton.FactionID = button.__atlaslootinfo.secType[2]
		end
		Faction.Refresh(button.secButton)
	else
		if type(button.__atlaslootinfo.type[2]) == "table" then
			button.FactionID = button.__atlaslootinfo.type[2][1]
			button.RepID = button.__atlaslootinfo.type[2][2]
		else
			button.FactionID = button.__atlaslootinfo.type[2]
		end
		Faction.Refresh(button)
	end
end

function Faction.OnMouseAction(button, mouseButton)
	if not mouseButton then return end
	mouseButton = FactionClickHandler:Get(mouseButton)
	if mouseButton == "WoWHeadLink" then
		AtlasLoot.Button:OpenWoWHeadLink(button, "faction", button.FactionID)
	end
end

function Faction.OnEnter(button, owner)
	if not button.FactionID then return end
	--[[
	local tooltip = AtlasLoot.Tooltip:GetTooltip()
	tooltip:ClearLines()
	if owner and type(owner) == "table" then
		tooltip:SetOwner(unpack(owner))
	else
		tooltip:SetOwner(button, "ANCHOR_RIGHT", -(button:GetWidth() * 0.5), 24)
	end
	local name, description, standingID, barMin, barMax, barValue, atWarWith, canToggleAtWar = GetFactionInfoByID(button.FactionID)
	tooltip:AddLine(name)
	tooltip:AddLine(description, 1, 1, 1, 1)
	tooltip:AddLine(" ")
	tooltip:AddLine(UnitName("player")..":")
	tooltip:AddDoubleLine(COMBAT_FACTION_CHANGE, string.format("|cFF%s%s ( %d / %d )", FACTION_REP_COLORS[standingID], GetLocRepStanding(standingID), barValue-barMin, barMax-barMin) )
	if canToggleAtWar then
		tooltip:AddDoubleLine(AT_WAR, atWarWith and TT_YES_REV or TT_NO_REV)
	end
	tooltip:Show()
	]] --
	Faction.ShowToolTipFrame(button)
end

function Faction.OnLeave(button)
	if Faction.tooltipFrame then
		Faction.tooltipFrame:Hide()
	end
end

function Faction.OnClear(button)
	button.FactionID = nil
	button.secButton.FactionID = nil
	button.RepID = nil
	button.secButton.RepID = nil

	if button.icon then
		button.icon:SetDesaturated(false)
	end
	button.secButton.icon:SetDesaturated(false)
end

function Faction.GetStringContent(str)
	if tonumber(str) then
		return tonumber(str)
	else
		return {
			tonumber(str_match(str, "(%d+)")),
			tonumber(str_match(str, "rep(%d+)")), -- required rep (1-8)
		}
	end
end

function Faction.Refresh(button)
	if not button.FactionID then return end
	-- name, description, standingID, barMin, barMax, barValue, atWarWith, canToggleAtWar, isHeader, isCollapsed, hasRep, isWatched, isChild = GetFactionInfoByID(factionID)
	local name, _, standingID = GetFactionInfoByID(button.FactionID)

	local color = "|cFF"..FACTION_REP_COLORS[button.RepID or standingID]

	if button.type == "secButton" then
		button:SetNormalTexture(FACTION_IMAGES[button.FactionID] or FACTION_IMAGES[0])
	else
		-- ##################
		-- name
		-- ##################
		name = AtlasLoot:Faction_GetFactionName(button.FactionID)
		button.name:SetText(color..name)

		--button.extra:SetText("|cFF"..FACTION_REP_COLORS[button.RepID or standingID]..GetLocRepStanding(button.RepID or standingID))

		-- ##################
		-- icon
		-- ##################
		button.icon:SetTexture(FACTION_IMAGES[button.FactionID] or FACTION_IMAGES[0])

		local reqRepText = GetLocRepStanding(button.RepID or standingID) or ""

		if button.RepID and standingID and button.RepID > standingID then
			button.icon:SetDesaturated(true)
			button.extra:SetText("|cffff0000"..reqRepText)
		elseif not standingID then
			button.extra:SetText("|cffff0000"..reqRepText)
		else
			button.extra:SetText(color..reqRepText)
		end
	end

	return true
end

function Faction.ShowToolTipFrame(button)
	if not GetFactionInfoByID(button.FactionID) and not FACTION_KEY[button.FactionID] then return end
	if not Faction.tooltipFrame then
		local WIDTH = 200
		local name = "AtlasLootJournal-FactionToolTip"
		local frame = CreateFrame("Frame", name, nil, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
		frame:SetClampedToScreen(true)
		frame:SetWidth(WIDTH)
		frame:SetBackdrop({
			bgFile = "Interface/Tooltips/UI-Tooltip-Background",
			edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
			tile = true,
			tileSize = 16,
			edgeSize = 16,
			insets = { left = 4, right = 4, top = 4, bottom = 4 }
		})
		frame:SetBackdropColor(0, 0, 0, 1)

		frame.icon = frame:CreateTexture(name.."-icon", "ARTWORK")
		frame.icon:SetPoint("TOPLEFT", frame, "TOPLEFT", 5, -5)
		frame.icon:SetHeight(15)
		frame.icon:SetWidth(15)
		frame.icon:SetTexture(FACTION_IMAGES[0])

		frame.name = frame:CreateFontString(name.."-name", "ARTWORK", "GameFontNormal")
		frame.name:SetPoint("TOPLEFT", frame.icon, "TOPRIGHT", 3, 0)
		frame.name:SetPoint("RIGHT", frame, -3, 0)
		frame.name:SetNonSpaceWrap(false)
		frame.name:SetJustifyH("LEFT")
		frame.name:SetWidth(WIDTH - 25)
		frame.name:SetHeight(15)
		--frame.name:SetTextColor(1, 1, 1, 1)

		frame.standing = CreateFrame("FRAME", name.."-standing", frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
		frame.standing:SetWidth(WIDTH - 10)
		frame.standing:SetHeight(20)
		frame.standing:SetPoint("TOPLEFT", frame.icon, "BOTTOMLEFT", 0, -1)
		frame.standing:SetBackdrop({
			bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
			edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
			tile = true,
			tileSize = 16,
			edgeSize = 12,
			insets = { left = 3, right = 3, top = 3, bottom = 3 }
		})
		frame:SetBackdropColor(0, 0, 0, 1)

		frame.standing.bar = CreateFrame("StatusBar", name.."-standingBar", frame.standing)
		frame.standing.bar:SetStatusBarTexture("Interface\\TARGETINGFRAME\\UI-StatusBar")
		frame.standing.bar:SetPoint("TOPLEFT", 3, -3)
		frame.standing.bar:SetPoint("BOTTOMRIGHT", -4, 3)
		frame.standing.bar:GetStatusBarTexture():SetHorizTile(false)
		frame.standing.bar:GetStatusBarTexture():SetVertTile(false)

		frame.standing.text = frame.standing.bar:CreateFontString(name.."-standingText", "ARTWORK", "GameFontNormalSmall")
		frame.standing.text:SetPoint("TOPLEFT", 3, -3)
		frame.standing.text:SetPoint("BOTTOMRIGHT", -4, 3)
		frame.standing.text:SetJustifyH("CENTER")
		frame.standing.text:SetJustifyV("MIDDLE")
		frame.standing.text:SetTextColor(1, 1, 1, 1)

		frame.desc = frame:CreateFontString(name.."-desc", "ARTWORK", "GameFontNormalSmall")
		frame.desc:SetPoint("TOPLEFT", frame.standing, "BOTTOMLEFT", 0, -1)
		frame.desc:SetJustifyH("LEFT")
		frame.desc:SetJustifyV("TOP")
		frame.desc:SetWidth(WIDTH - 10)
		frame.desc:SetTextColor(1, 1, 1, 1)

		Faction.tooltipFrame = frame
	end
	local frame = Faction.tooltipFrame
	local _, rawDesc, standingID, barMin, barMax, barValue = GetFactionInfoByID(button.FactionID)
	standingID = standingID or button.RepID or 4
	local colorIndex = standingID
	local factionStandingtext
	barMin, barMax, barValue = barMin or 0, barMax or 1, barValue or 0
	factionStandingtext = GetLocRepStanding(standingID)
	local name = AtlasLoot:Faction_GetFactionName(button.FactionID) or ("Faction "..button.FactionID)
	local description = AtlasLoot:Faction_GetFactionDescription(button.FactionID, rawDesc)
	if button.RepID and name then
		name = str_format("%s (%s)", name, GetLocRepStanding(button.RepID))
	end

	frame:ClearAllPoints()
	frame:SetParent(button:GetParent():GetParent())
	frame:SetFrameStrata("TOOLTIP")
	frame:SetPoint("BOTTOMLEFT", button, "TOPLEFT", (button:GetWidth() * 0.5), 5)

	frame.icon:SetTexture(FACTION_IMAGES[button.FactionID] or FACTION_IMAGES[0])
	frame.name:SetText(name)
	frame.desc:SetText(description)

	frame.standing.bar:SetMinMaxValues(barMin, barMax)
	frame.standing.bar:SetValue(barValue)
	local color = FACTION_BAR_COLORS[colorIndex]
	frame.standing.bar:SetStatusBarColor(color.r, color.g, color.b)
	frame.standing.text:SetText(str_format("%s ( %d / %d )", factionStandingtext, barValue - barMin, barMax - barMin))

	local newWidth = 30 + frame.name:GetUnboundedStringWidth()
	frame:SetWidth(newWidth > 200 and newWidth or 200)
	frame:SetHeight(20 + 21 + frame.desc:GetHeight() + 5)
	frame:Show()
end
