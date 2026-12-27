-- AtlasLoot Prettier Journal - Levelgebiete (Zonen, Dungeons, Schlachtzüge & PvP Guide)
-- Leveling Zones, Dungeons, Raids & Battlegrounds module (OctoWoW)
local addonName, Prettier = ...
if Prettier.LevelZones then return end

local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media.Colors

local LevelZones = {}
Prettier.LevelZones = LevelZones

local locale = GetLocale and GetLocale() or "enUS"

-- =========================================================================
-- 1. Complete Zone, Dungeon, Raid & PvP Database (Classic & OctoWoW ; niveaux des zones du serveur d'après leurs quêtes)
-- =========================================================================
local ZoneData = {
    EasternKingdoms = {
        { name = "Wald von Elwynn", min = 1, max = 10, faction = "Allianz", mapID = 1429 },
        { name = "Thalassian Highlands", min = 1, max = 10, faction = "Allianz", isOcto = true },
        { name = "Dun Morogh", min = 1, max = 12, faction = "Allianz", mapID = 1426 },
        { name = "Tirisfal", min = 1, max = 12, faction = "Horde", mapID = 1420 },
        { name = "Westfall", min = 9, max = 18, faction = "Allianz", mapID = 1436 },
        { name = "Loch Modan", min = 10, max = 18, faction = "Allianz", mapID = 1432 },
        { name = "Silberwald", min = 10, max = 20, faction = "Horde", mapID = 1421 },
        { name = "Rotkammgebirge", min = 15, max = 25, faction = "Umkämpft", mapID = 1433 },
        { name = "Dämmerwald", min = 20, max = 30, faction = "Umkämpft", mapID = 1431 },
        { name = "Sumpfland", min = 20, max = 30, faction = "Umkämpft", mapID = 1437 },
        { name = "Vorgebirge von Hillsbrad", min = 20, max = 31, faction = "Umkämpft", mapID = 1424 },
        { name = "Alteracgebirge", min = 27, max = 39, faction = "Umkämpft", mapID = 1416 },
        { name = "Balor", min = 28, max = 33, faction = "Umkämpft", isOcto = true },
        { name = "Northwind", min = 28, max = 34, faction = "Allianz", isOcto = true },
        { name = "Arathihochland", min = 30, max = 40, faction = "Umkämpft", mapID = 1417 },
        { name = "Schlingendorntal", min = 30, max = 50, faction = "Umkämpft", mapID = 1434 },
        { name = "Grim Reaches", min = 32, max = 40, faction = "Umkämpft", isOcto = true },
        { name = "Sümpfe des Elends", min = 36, max = 43, faction = "Umkämpft", mapID = 1435 },
        { name = "Ödland", min = 36, max = 45, faction = "Umkämpft", mapID = 1418 },
        { name = "Gilneas", min = 40, max = 47, faction = "Umkämpft", isOcto = true },
        { name = "Hinterland", min = 41, max = 49, faction = "Umkämpft", mapID = 1425 },
        { name = "Sengende Schlucht", min = 43, max = 56, faction = "Umkämpft", mapID = 1427 },
        { name = "Westliche Pestländer", min = 46, max = 57, faction = "Umkämpft", mapID = 1422 },
        { name = "Verwüstete Lande", min = 46, max = 60, faction = "Umkämpft", mapID = 1419 },
        { name = "Brennende Steppe", min = 50, max = 59, faction = "Umkämpft", mapID = 1428 },
        { name = "Gebirgspass der Totenwinde", min = 50, max = 60, faction = "Umkämpft", mapID = 1430 },
        { name = "Lapidis Isle", min = 51, max = 55, faction = "Umkämpft", isOcto = true },
        { name = "Gillijim's Isle", min = 52, max = 55, faction = "Umkämpft", isOcto = true },
        { name = "Östliche Pestländer", min = 54, max = 63, faction = "Umkämpft", mapID = 1423 },
    },
    Kalimdor = {
        { name = "Durotar", min = 1, max = 10, faction = "Horde", mapID = 1411 },
        { name = "Mulgore", min = 1, max = 10, faction = "Horde", mapID = 1412 },
        { name = "Blackstone Island", min = 1, max = 10, faction = "Horde", isOcto = true },
        { name = "Teldrassil", min = 1, max = 11, faction = "Allianz", mapID = 1438 },
        { name = "Moonglade", min = 1, max = 60, faction = "Neutral", mapID = 1450 },
        { name = "Brachland", min = 10, max = 33, faction = "Horde", mapID = 1413 },
        { name = "Dunkelküste", min = 11, max = 19, faction = "Allianz", mapID = 1439 },
        { name = "Steinkrallengebirge", min = 15, max = 25, faction = "Umkämpft", mapID = 1442 },
        { name = "Ashenvale", min = 19, max = 30, faction = "Umkämpft", mapID = 1440 },
        { name = "Tausend Nadeln", min = 24, max = 35, faction = "Umkämpft", mapID = 1441 },
        { name = "Desolace", min = 30, max = 39, faction = "Umkämpft", mapID = 1443 },
        { name = "Marschen von Dustwallow", min = 35, max = 45, faction = "Umkämpft", mapID = 1445 },
        { name = "Tanaris", min = 40, max = 50, faction = "Umkämpft", mapID = 1446 },
        { name = "Feralas", min = 41, max = 60, faction = "Umkämpft", mapID = 1444 },
        { name = "Azshara", min = 42, max = 55, faction = "Umkämpft", mapID = 1447 },
        { name = "Icepoint Rock", min = 45, max = 55, faction = "Umkämpft", isOcto = true },
        { name = "Teufelswald", min = 47, max = 54, faction = "Umkämpft", mapID = 1448 },
        { name = "Un'Goro-Krater", min = 48, max = 55, faction = "Umkämpft", mapID = 1449 },
        { name = "Moonwhisper Coast", min = 53, max = 58, faction = "Umkämpft", isOcto = true },
        { name = "Winterspring", min = 53, max = 60, faction = "Umkämpft", mapID = 1452 },
        { name = "Silithus", min = 54, max = 60, faction = "Umkämpft", mapID = 1451 },
        { name = "Tel'Abim", min = 55, max = 60, faction = "Umkämpft", isOcto = true },
        { name = "Hyjal", min = 58, max = 60, faction = "Umkämpft", isOcto = true },
    },
    Dungeons = {
        { name = "Frostmane Hollow", min = 13, max = 17, reqlevel = 10, nplayers = 5, quests = 5, faction = "Allianz", location = "Dun Morogh", mapID = 1426, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "FrostmaneHollow", isOcto = true },
        { name = "Der Flammenschlund", min = 13, max = 18, reqlevel = 8, nplayers = 5, quests = 6, faction = "Horde", location = "Orgrimmar", mapID = 1454, x = 0.528, y = 0.490, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Ragefire" },
        { name = "Die Höhlen des Wehklagens", min = 15, max = 24, reqlevel = 10, nplayers = 5, quests = 12, faction = "Umkämpft", location = "Brachland", mapID = 1413, x = 0.460, y = 0.357, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "WailingCaverns" },
        { name = "Die Todesminen", min = 17, max = 26, reqlevel = 10, nplayers = 5, quests = 11, attunement = "ATTUNE_DEADMINES", faction = "Allianz", location = "Westfall", mapID = 1436, x = 0.426, y = 0.718, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TheDeadmines" },
        { name = "Burg Schattenfang", min = 20, max = 30, reqlevel = 14, nplayers = 5, quests = 11, faction = "Horde", location = "Silberwald", mapID = 1421, x = 0.448, y = 0.678, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "ShadowfangKeep" },
        { name = "Windhorn Canyon", min = 24, max = 30, reqlevel = 20, nplayers = 5, quests = 5, faction = "Umkämpft", location = "Tausend Nadeln", mapID = 1441, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "WindhornCanyon", isOcto = true },
        { name = "Tiefschwarze Grotte", min = 24, max = 32, reqlevel = 15, nplayers = 5, quests = 14, faction = "Umkämpft", location = "Ashenvale", mapID = 1440, x = 0.142, y = 0.141, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "BlackfathomDeeps" },
        { name = "Das Verlies", min = 24, max = 32, reqlevel = 15, nplayers = 5, quests = 7, faction = "Allianz", location = "Sturmwind", mapID = 1453, x = 0.415, y = 0.562, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TheStockade" },
        { name = "Dragonmaw Retreat", min = 26, max = 33, reqlevel = 20, nplayers = 10, quests = 13, attunement = "ATTUNE_DRAGONMAW", faction = "Umkämpft", location = "Sumpfland", mapID = 1437, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "DragonmawRetreat", isOcto = true },
        { name = "Gnomeregan", min = 29, max = 38, reqlevel = 19, nplayers = 5, quests = 16, attunement = "ATTUNE_GNOMEREGAN", faction = "Allianz", location = "Dun Morogh", mapID = 1426, x = 0.240, y = 0.398, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Gnomeregan" },
        { name = "Kral der Klingenhauer", min = 29, max = 38, reqlevel = 19, nplayers = 5, quests = 9, faction = "Umkämpft", location = "Südliches Brachland", mapID = 1413, x = 0.409, y = 0.854, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "RazorfenKraul" },
        { name = "Scharlachrotes Kloster: Friedhof", min = 30, max = 38, reqlevel = 20, nplayers = 5, quests = 3, faction = "Horde", location = "Tirisfal", mapID = 1420, x = 0.852, y = 0.306, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "ScarletMonasteryGraveyard" },
        { name = "Crescent Grove", min = 32, max = 38, reqlevel = 26, nplayers = 5, quests = 6, faction = "Umkämpft", location = "Ashenvale", mapID = 1440, x = 0.515, y = 0.776, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "CrescentGrove", isOcto = true },
        { name = "Stormwrought Ruins", min = 32, max = 39, reqlevel = 27, nplayers = 10, quests = 15, attunement = "ATTUNE_STORMWROUGHT", faction = "Umkämpft", location = "Balor", atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "StormwroughtRuins", isOcto = true },
        { name = "Scharlachrotes Kloster: Bibliothek", min = 33, max = 41, reqlevel = 20, nplayers = 5, quests = 6, faction = "Horde", location = "Tirisfal", mapID = 1420, x = 0.853, y = 0.330, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "ScarletMonasteryLibrary" },
        { name = "Scharlachrotes Kloster: Waffenkammer", min = 35, max = 45, reqlevel = 20, nplayers = 5, quests = 4, attunement = "ATTUNE_SM", faction = "Horde", location = "Tirisfal", mapID = 1420, x = 0.856, y = 0.318, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "ScarletMonasteryArmory" },
        { name = "Die Hügel von Razorfen", min = 37, max = 47, reqlevel = 25, nplayers = 5, quests = 9, faction = "Umkämpft", location = "Südliches Brachland", mapID = 1413, x = 0.490, y = 0.900, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "RazorfenDowns" },
        { name = "Scharlachrotes Kloster: Kathedrale", min = 38, max = 48, reqlevel = 20, nplayers = 5, quests = 7, attunement = "ATTUNE_SM", faction = "Horde", location = "Tirisfal", mapID = 1420, x = 0.855, y = 0.312, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "ScarletMonasteryCathedral" },
        { name = "Uldaman", min = 41, max = 51, reqlevel = 30, nplayers = 5, quests = 15, attunement = "ATTUNE_ULDAMAN", faction = "Umkämpft", location = "Ödland", mapID = 1418, x = 0.425, y = 0.135, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Uldaman" },
        { name = "Gilneas City", min = 42, max = 49, reqlevel = 35, nplayers = 10, quests = 16, faction = "Umkämpft", location = "Gilneas", atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "GilneasCity", isOcto = true },
        { name = "Zul'Farrak", min = 44, max = 54, reqlevel = 35, nplayers = 5, quests = 11, attunement = "ATTUNE_ZF", faction = "Umkämpft", location = "Tanaris", mapID = 1446, x = 0.390, y = 0.200, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Zul'Farrak" },
        { name = "Maraudon", min = 46, max = 55, reqlevel = 35, nplayers = 5, quests = 15, attunement = "ATTUNE_MARAUDON", faction = "Umkämpft", location = "Desolace", mapID = 1443, x = 0.290, y = 0.625, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Maraudon" },
        { name = "Der Tempel von Atal'Hakkar", min = 50, max = 60, reqlevel = 35, nplayers = 5, quests = 22, attunement = "ATTUNE_ST", faction = "Umkämpft", location = "Sümpfe des Elends", mapID = 1435, x = 0.700, y = 0.540, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TheTempleOfAtal'Hakkar" },
        { name = "Hateforge Quarry", min = 51, max = 58, reqlevel = 45, nplayers = 5, quests = 14, faction = "Umkämpft", location = "Brennende Steppe", mapID = 1428, x = 0.972, y = 0.585, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "HateforgeQuarry", isOcto = true },
        { name = "Blackrocktiefen", min = 52, max = 60, reqlevel = 42, nplayers = 5, quests = 30, attunement = "ATTUNE_BRD", faction = "Umkämpft", location = "Sengende Schlucht", mapID = 1427, x = 0.348, y = 0.853, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "BlackrockDepths" },
        { name = "Düsterbruch", min = 55, max = 60, reqlevel = 45, nplayers = 5, quests = 45, attunement = "ATTUNE_DM", faction = "Umkämpft", location = "Feralas", mapID = 1444, x = 0.591, y = 0.442, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "DireMaulEast" },
        { name = "Blackrockspitze", min = 55, max = 60, reqlevel = 48, nplayers = 10, quests = 32, attunement = "ATTUNE_UBRS", faction = "Umkämpft", location = "Brennende Steppe", mapID = 1428, x = 0.294, y = 0.383, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "LowerBlackrockSpire" },
        { name = "Scholomance", min = 58, max = 60, reqlevel = 45, nplayers = 5, quests = 9, attunement = "ATTUNE_SCHOLO", faction = "Umkämpft", location = "Westliche Pestländer", mapID = 1422, x = 0.691, y = 0.729, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Scholomance" },
        { name = "Stratholme", min = 58, max = 60, reqlevel = 45, nplayers = 5, quests = 14, attunement = "ATTUNE_STRAT", faction = "Umkämpft", location = "Östliche Pestländer", mapID = 1423, x = 0.312, y = 0.141, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Stratholme" },
        { name = "Karazhan Crypt", min = 58, max = 60, reqlevel = 55, nplayers = 5, quests = 4, attunement = "ATTUNE_KCRYPT", faction = "Umkämpft", location = "Gebirgspass der Totenwinde", mapID = 1430, x = 0.391, y = 0.721, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "KarazhanCrypt", isOcto = true },
        { name = "The Black Morass", min = 60, max = 60, reqlevel = 55, nplayers = 5, quests = 9, faction = "Umkämpft", location = "Tanaris", mapID = 1446, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TheBlackMorass", isOcto = true },
        { name = "Stormwind Vault", min = 60, max = 60, reqlevel = 55, nplayers = 5, quests = 10, faction = "Umkämpft", location = "Sturmwind", mapID = 1453, x = 0.556, y = 0.441, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "StormwindVault", isOcto = true },
    },
    Raids = {
        { name = "Lower Karazhan Halls", min = 60, max = 60, reqlevel = 58, nplayers = 10, quests = 26, faction = "Umkämpft", location = "Gebirgspass der Totenwinde", mapID = 1430, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "LowerKarazhanHalls", isRaid = true, isOcto = true },
        { name = "Zul'Gurub", min = 60, max = 60, reqlevel = 50, nplayers = 20, quests = 6, faction = "Umkämpft", location = "Schlingendorntal", mapID = 1434, x = 0.539, y = 0.176, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Zul'Gurub" },
        { name = "Ruinen von Ahn'Qiraj", min = 60, max = 60, reqlevel = 50, nplayers = 20, quests = 2, faction = "Umkämpft", location = "Silithus", mapID = 1451, x = 0.292, y = 0.935, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TheRuinsofAhnQiraj" },
        { name = "Geschmolzener Kern", min = 60, max = 60, reqlevel = 50, nplayers = 40, quests = 10, attunement = "ATTUNE_MC", faction = "Umkämpft", location = "Sengende Schlucht", mapID = 1427, x = 0.348, y = 0.853, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "MoltenCore" },
        { name = "Onyxias Hort", min = 60, max = 60, reqlevel = 50, nplayers = 40, quests = 5, attunement = "ATTUNE_ONYXIA", faction = "Umkämpft", location = "Marschen von Dustwallow", mapID = 1445, x = 0.525, y = 0.761, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Onyxia" },
        { name = "Pechschwingenhort", min = 60, max = 60, reqlevel = 50, nplayers = 40, quests = 6, attunement = "ATTUNE_BWL", faction = "Umkämpft", location = "Brennende Steppe", mapID = 1428, x = 0.294, y = 0.383, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "BlackwingLair" },
        { name = "Ahn'Qiraj (Tempel)", min = 60, max = 60, reqlevel = 50, nplayers = 40, quests = 3, faction = "Umkämpft", location = "Silithus", mapID = 1451, x = 0.286, y = 0.924, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TheTempleofAhnQiraj" },
        { name = "Naxxramas", min = 60, max = 60, reqlevel = 55, nplayers = 40, quests = 4, attunement = "ATTUNE_NAXX", faction = "Umkämpft", location = "Östliche Pestländer", mapID = 1423, x = 0.391, y = 0.261, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "Naxxramas" },
        { name = "Emerald Sanctum", min = 60, max = 60, reqlevel = 58, nplayers = 40, quests = 19, faction = "Umkämpft", location = "Hyjal", atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "EmeraldSanctum", isRaid = true, isOcto = true },
        { name = "Tower of Karazhan", min = 60, max = 60, reqlevel = 60, nplayers = 40, quests = 24, attunement = "ATTUNE_KARA", faction = "Umkämpft", location = "Gebirgspass der Totenwinde", mapID = 1430, atlasMod = "AtlasLootJournal_DungeonsAndRaids", atlasKey = "TowerOfKarazhan", isRaid = true, isOcto = true },
    },
    PvP = {
        { name = "Warsongschlucht", min = 10, max = 60, reqlevel = 10, nplayers = "10v10", faction = "Umkämpft", location = "Ashenvale / Brachland", mapID = 1440, x = 0.615, y = 0.838, atlasMod = "AtlasLootJournal_PvP", atlasKey = "WarsongGulch" },
        { name = "Arathibecken", min = 20, max = 60, reqlevel = 20, nplayers = "15v15", faction = "Umkämpft", location = "Arathihochland", mapID = 1417, x = 0.692, y = 0.296, atlasMod = "AtlasLootJournal_PvP", atlasKey = "ArathiBasin" },
        { name = "Alteractal", min = 20, max = 60, reqlevel = 20, nplayers = "40v40", faction = "Umkämpft", location = "Alteracgebirge", mapID = 1416, x = 0.425, y = 0.680, atlasMod = "AtlasLootJournal_PvP", atlasKey = "AlteracValley" },
        { name = "Sunnyglade Valley", min = 51, max = 60, reqlevel = 51, nplayers = "JcJ", faction = "Umkämpft", isOcto = true },
        { name = "Thorn Gorge", min = 60, max = 60, reqlevel = 60, nplayers = "JcJ", faction = "Umkämpft", isOcto = true },
        { name = "Blood Ring", min = 60, max = 60, reqlevel = 60, nplayers = "Arena", faction = "Umkämpft", location = "Schlingendorntal", mapID = 1434, atlasMod = "AtlasLootJournal_PvP", atlasKey = "OctoBloodRing", isOcto = true },
    },
}
LevelZones.ZoneData = ZoneData

-- =========================================================================
-- 2. Localization Dictionary (English Base + German & Multilingual Overrides)
-- =========================================================================
local ZL = {
    HEADER_LEVELZONES_TITLE = "Leveling Zones",
    HEADER_LEVELZONES_SUBTITLE = "Eastern Kingdoms, Kalimdor, Dungeons & PvP",
    TAB_ZONES = "Zones",
    TAB_DUNGEONS = "Instances",
    TAB_PVP = "PvP",
    YOUR_LEVEL = "Your Level: ",
    ONLY_FITTING_ZONES = "Only suitable zones",
    TOOLTIP_FILTER_TITLE = "Only suitable zones",
    TOOLTIP_FILTER_DESC = "Hides zones/instances unsuitable for your level (too high/low) or belonging to the opposing faction.",
    ZONE_SEARCH_PLACEHOLDER = "Search zone or instance...",
    SEARCH_NO_MATCH = "No matches found for this search.",
    EASTERN_KINGDOMS = "Eastern Kingdoms",
    KALIMDOR = "Kalimdor",
    DUNGEONS_TITLE = "5-10 Player Dungeons",
    RAIDS_TITLE = "Raids (Level 60)",
    PVP_TITLE = "Battlegrounds & PvP",
    UNIT_ZONES = "Zones",
    UNIT_DUNGEONS = "Instances",
    UNIT_RAIDS = "Raids",
    UNIT_PVP = "Battlegrounds",
    LOCATION_ENTRANCE = "Location / Entrance:",
    ENTRANCE_COORDS = "Entrance Coordinates:",
    TYPE = "Type:",
    BATTLEGROUND = "Battleground",
    DUNGEON = "Dungeon",
    RAID = "Raid",
    LEVEL_RANGE = "Level Range:",
    MIN_LEVEL_ENTRY = "Minimum Level to Enter:",
    STATUS = "Status:",
    FACTION = "Faction:",
    ALLIANCE = "Alliance",
    HORDE = "Horde",
    CONTESTED = "Contested",
    NEUTRAL = "Neutral",
    CLICK_TO_SELECT = "|cff00ff00Left-Click:|r Select entry & show lore on the right.",
    CLICK_TO_SHOW_MAP = "|cff00ff00Left-Click:|r Select entry & show lore on the right.",
    CLICK_TO_SET_WAYPOINT = "|cff00ff00Left-Click:|r Select entry & show lore on the right.",
    RIGHTCLICK_OPEN_LOOT = "|cffffd100Right-Click:|r Open Bosses, Loot, Map & Quests in AtlasLoot.",
    STATUS_NOT_REACHED = "Not reached yet (from Level %s)",
    STATUS_OPTIMAL = "Optimal leveling range for your level (%s)!",
    STATUS_OVERLEVELED = "Overleveled (+ %s levels)",
    STATUS_HOSTILE_FACTION = "Opposing Faction (%s)",
    EMPTY_ZONES = "No suitable zones for Level %s",
    EMPTY_DUNGEONS = "No suitable dungeons for Level %s",
    EMPTY_RAIDS = "No suitable raids for Level %s",
    EMPTY_PVP = "No suitable battlegrounds for Level %s",
    TOOLTIP_QUEST_COUNT = "Available Quests:",
    TOOLTIP_KEY_ATTUNEMENT = "Key / Attunement:",
    ATTUNE_DEADMINES = "Defias Gunpowder (Backdoor)",
    ATTUNE_GNOMEREGAN = "Workshop Key (Back Entrance)",
    ATTUNE_SM = "The Scarlet Key (Armory & Cathedral)",
    ATTUNE_ULDAMAN = "Staff of Prehistoria (Ironaya)",
    ATTUNE_ZF = "Mallet of Zul'Farrak (Gahz'rilla)",
    ATTUNE_MARAUDON = "Scepter of Celebras (Inner Maraudon)",
    ATTUNE_ST = "Yeh'kinya's Scroll (Avatar of Hakkar)",
    ATTUNE_BRD = "Shadowforge Key",
    ATTUNE_DM = "Crescent Key (West & North)",
    ATTUNE_UBRS = "Seal of Ascension (Upper Spire)",
    ATTUNE_SCHOLO = "Skeleton Key",
    ATTUNE_STRAT = "Key to the City (Service Entrance)",
    ATTUNE_MC = "Attunement to the Core (Lothos Riftwaker)",
    ATTUNE_ONYXIA = "Drakefire Amulet",
    ATTUNE_BWL = "Blackhand's Command (Orb of Command)",
    ATTUNE_NAXX = "Argent Dawn Honored+ (Dread Citadel)",
    ATTUNE_KARA = "Upper Karazhan Tower Key (quest line: The Key to Karazhan)",
    ATTUNE_KCRYPT = "Karazhan Crypt Key",
    ATTUNE_STORMWROUGHT = "Key to Stormwrought Castle (castle gate)",
    ATTUNE_DRAGONMAW = "Lower Reserve Key (quest Pedestal of Unity, inside)",
    DETAIL_HEADER = "Zone & Instance Details",
    DETAIL_LORE_HEADER = "Lore & Background:",
    DETAIL_SHOW_MAP_BTN = "Show on World Map",
    DETAIL_OPEN_LOOT_BTN = "Open Loot & Bosses",
    DETAIL_BOSSES_HEADER = "Bosses in this Instance (%d):",
    DETAIL_WISHLIST_HEADER = "On your Wishlist (%d):",
    DETAIL_ZONE_OVERVIEW = "Zone Overview:",
    DETAIL_ZONE_DESC = "Left-click any entry in the list to view its details and lore.\n\nUse the 'Show on World Map' button below to open the map or set an entrance waypoint.",
    PLAYER_SUFFIX = "-man",
    FROM_LEVEL = "From Level %d",
    DUNGEON_QUESTS_FMT = "%d Dungeon Quests",
    QUESTS_PROGRESS_FMT = "%s (%d/%d completed)",
    QUESTS_IN_LOG_FMT = "%d in Quest Log",
    CLICK_LOCATION_MAP_HINT = "|cff00ff00Left-Click:|r Mark location / entrance on World Map",
    CLICK_QUESTS_TAB_HINT = "|cff00ff00Left-Click:|r Open instance & switch to the 'Quests' tab",

    -- English Translations for Zone & Instance Names
    ["Wald von Elwynn"] = "Elwynn Forest",
    ["Dun Morogh"] = "Dun Morogh",
    ["Tirisfal"] = "Tirisfal Glades",
    ["Die Insel Zephras"] = "Zephras Isle",
    ["Westfall"] = "Westfall",
    ["Loch Modan"] = "Loch Modan",
    ["Silberwald"] = "Silverpine Forest",
    ["Rotkammgebirge"] = "Redridge Mountains",
    ["Dämmerwald"] = "Duskwood",
    ["Sumpfland"] = "Wetlands",
    ["Vorgebirge von Hillsbrad"] = "Hillsbrad Foothills",
    ["Alteracgebirge"] = "Alterac Mountains",
    ["Arathihochland"] = "Arathi Highlands",
    ["Schlingendorntal"] = "Stranglethorn Vale",
    ["Flusslande"] = "Riverglades",
    ["Sümpfe des Elends"] = "Swamp of Sorrows",
    ["Ödland"] = "Badlands",
    ["Hinterland"] = "The Hinterlands",
    ["Sengende Schlucht"] = "Searing Gorge",
    ["Verwüstete Lande"] = "Blasted Lands",
    ["Westliche Pestländer"] = "Western Plaguelands",
    ["Brennende Steppe"] = "Burning Steppes",
    ["Gebirgspass der Totenwinde"] = "Deadwind Pass",
    ["Östliche Pestländer"] = "Eastern Plaguelands",
    ["Durotar"] = "Durotar",
    ["Mulgore"] = "Mulgore",
    ["Teldrassil"] = "Teldrassil",
    ["Dunkelküste"] = "Darkshore",
    ["Brachland"] = "The Barrens",
    ["Südliches Brachland"] = "Southern Barrens",
    ["Moonglade"] = "Moonglade",
    ["Steinkrallengebirge"] = "Stonetalon Mountains",
    ["Ashenvale"] = "Ashenvale",
    ["Tausend Nadeln"] = "Thousand Needles",
    ["Desolace"] = "Desolace",
    ["Marschen von Dustwallow"] = "Dustwallow Marsh",
    ["Shen'dralas"] = "Shen'dralas",
    ["Tanaris"] = "Tanaris",
    ["Feralas"] = "Feralas",
    ["Azshara"] = "Azshara",
    ["Teufelswald"] = "Felwood",
    ["Un'Goro-Krater"] = "Un'Goro Crater",
    ["Silithus"] = "Silithus",
    ["Winterspring"] = "Winterspring",
    ["Hyjal"] = "Mount Hyjal",
    ["Halle der Thane"] = "The Hall of Thanes",
    ["Der Flammenschlund"] = "Ragefire Chasm",
    ["Ruinen von Lordaeron"] = "Ruins of Lordaeron",
    ["Die Höhlen des Wehklagens"] = "Wailing Caverns",
    ["Die Todesminen"] = "The Deadmines",
    ["Burg Schattenfang"] = "Shadowfang Keep",
    ["Tiefschwarze Grotte"] = "Blackfathom Deeps",
    ["Das Verlies"] = "The Stockade",
    ["Ausgrabungsstätte: Sumpfland"] = "Excavation Site: Wetlands",
    ["Stadt Dalaran"] = "City of Dalaran",
    ["Gnomeregan"] = "Gnomeregan",
    ["Kral der Klingenhauer"] = "Razorfen Kraul",
    ["Scharlachrotes Kloster: Friedhof"] = "Scarlet Monastery: Graveyard",
    ["Scharlachrotes Kloster: Bibliothek"] = "Scarlet Monastery: Library",
    ["Die Versunkene Stadt"] = "The Drowned City",
    ["Scharlachrotes Kloster: Waffenkammer"] = "Scarlet Monastery: Armory",
    ["Die Hügel von Razorfen"] = "Razorfen Downs",
    ["Scharlachrotes Kloster: Kathedrale"] = "Scarlet Monastery: Cathedral",
    ["Feste Krol'dok"] = "Krol'dok Stronghold",
    ["Uldaman"] = "Uldaman",
    ["Zul'Farrak"] = "Zul'Farrak",
    ["Maraudon"] = "Maraudon",
    ["Gefängnis von Alcaz"] = "Alcaz Prison",
    ["Der Tempel von Atal'Hakkar"] = "Sunken Temple",
    ["Blackrocktiefen"] = "Blackrock Depths",
    ["Die Schwarzschlundfeste"] = "Blackmaw Hold",
    ["Düsterbruch"] = "Dire Maul",
    ["Blackrockspitze"] = "Blackrock Spire",
    ["Die Terrasse des Formers"] = "Shaper's Terrace",
    ["Scholomance"] = "Scholomance",
    ["Stratholme"] = "Stratholme",
    ["Zul'Gurub"] = "Zul'Gurub",
    ["Ruinen von Ahn'Qiraj"] = "Ruins of Ahn'Qiraj",
    ["Grabhügeltiefen"] = "Barrow Deeps",
    ["Geschmolzener Kern"] = "Molten Core",
    ["Onyxias Hort"] = "Onyxia's Lair",
    ["Pechschwingenhort"] = "Blackwing Lair",
    ["Ahn'Qiraj (Tempel)"] = "Temple of Ahn'Qiraj",
    ["Naxxramas"] = "Naxxramas",
    ["Berg Hyjal"] = "Mount Hyjal",
    ["Warsongschlucht"] = "Warsong Gulch",
    ["Arathibecken"] = "Arathi Basin",
    ["Alteractal"] = "Alterac Valley",
    ["Darkspear-Inseln"] = "Darkspear Islands",
    ["Sturmwind"] = "Stormwind City",
    ["Eisenschmiede"] = "Ironforge",
    ["Darnassus"] = "Darnassus",
    ["Orgrimmar"] = "Orgrimmar",
    ["Unterstadt"] = "Undercity",
    ["Donnerfels"] = "Thunder Bluff",
    ["Mondlichtung"] = "Moonglade",
    ["Shattrath"] = "Shattrath City",
    ["Dalaran"] = "Dalaran",
    ["Höllenfeuerhalbinsel"] = "Hellfire Peninsula",
    ["Boreanische Tundra"] = "Borean Tundra",
    ["Heulender Fjord"] = "Howling Fjord",
    ["Südmeer"] = "South Seas",
    ["Ashenvale / Brachland"] = "Ashenvale / The Barrens",
}

local ZL_BASE_EN = {}
for k, v in pairs(ZL) do
    ZL_BASE_EN[k] = v
end
LevelZones.ZL = ZL

function LevelZones:ApplyLocale(targetLocale)
    local locale = targetLocale or (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    for k in pairs(ZL) do
        ZL[k] = nil
    end
    for k, v in pairs(ZL_BASE_EN) do
        ZL[k] = v
    end

if locale == "deDE" then
    ZL.HEADER_LEVELZONES_TITLE = "Levelgebiete"
    ZL.HEADER_LEVELZONES_SUBTITLE = "Östliche Königreiche, Kalimdor, Dungeons & PvP"
    ZL.TAB_ZONES = "Zonen"
    ZL.TAB_DUNGEONS = "Instanzen"
    ZL.TAB_PVP = "PvP"
    ZL.YOUR_LEVEL = "Dein Level: "
    ZL.ONLY_FITTING_ZONES = "Nur passende Gebiete"
    ZL.TOOLTIP_FILTER_TITLE = "Nur passende Gebiete"
    ZL.TOOLTIP_FILTER_DESC = "Blendet Gebiete/Instanzen aus, die für dein Level ungeeignet sind (zu hoch/niedrig) oder der gegnerischen Fraktion angehören."
    ZL.ZONE_SEARCH_PLACEHOLDER = "Zone oder Instanz suchen..."
    ZL.SEARCH_NO_MATCH = "Keine Treffer für diese Suche."
    ZL.EASTERN_KINGDOMS = "Östliche Königreiche"
    ZL.KALIMDOR = "Kalimdor"
    ZL.DUNGEONS_TITLE = "5-10er Dungeons"
    ZL.RAIDS_TITLE = "Schlachtzüge (Stufe 60)"
    ZL.PVP_TITLE = "Schlachtfelder & PvP"
    ZL.UNIT_ZONES = "Zonen"
    ZL.UNIT_DUNGEONS = "Instanzen"
    ZL.UNIT_RAIDS = "Schlachtzüge"
    ZL.UNIT_PVP = "Schlachtfelder"
    ZL.LOCATION_ENTRANCE = "Standort / Eingang:"
    ZL.ENTRANCE_COORDS = "Eingangs-Koordinaten:"
    ZL.TYPE = "Typ:"
    ZL.BATTLEGROUND = "Schlachtfeld"
    ZL.DUNGEON = "Instanz"
    ZL.RAID = "Schlachtzug"
    ZL.LEVEL_RANGE = "Levelbereich:"
    ZL.MIN_LEVEL_ENTRY = "Mindeststufe zum Betreten:"
    ZL.STATUS = "Status:"
    ZL.FACTION = "Fraktion:"
    ZL.ALLIANCE = "Allianz"
    ZL.HORDE = "Horde"
    ZL.CONTESTED = "Umkämpft"
    ZL.NEUTRAL = "Neutral"
    ZL.CLICK_TO_SELECT = "|cff00ff00Linksklick:|r Eintrag aktivieren & Geschichte rechts anzeigen."
    ZL.CLICK_TO_SHOW_MAP = "|cff00ff00Linksklick:|r Eintrag aktivieren & Geschichte rechts anzeigen."
    ZL.CLICK_TO_SET_WAYPOINT = "|cff00ff00Linksklick:|r Eintrag aktivieren & Geschichte rechts anzeigen."
    ZL.RIGHTCLICK_OPEN_LOOT = "|cffffd100Rechtsklick:|r Bosse, Beute, Karte & Quests in AtlasLoot öffnen."
    ZL.STATUS_NOT_REACHED = "Noch nicht erreicht (ab Level %s)"
    ZL.STATUS_OPTIMAL = "Optimales Levelgebiet für dein Level (%s)!"
    ZL.STATUS_OVERLEVELED = "Überlevelt (+ %s Level)"
    ZL.STATUS_HOSTILE_FACTION = "Gegnerische Fraktion (%s)"
    ZL.EMPTY_ZONES = "Keine passenden Zonen für Level %s"
    ZL.EMPTY_DUNGEONS = "Keine passenden Dungeons für Level %s"
    ZL.EMPTY_RAIDS = "Keine passenden Schlachtzüge für Level %s"
    ZL.EMPTY_PVP = "Keine passenden Schlachtfelder für Level %s"
    ZL.TOOLTIP_QUEST_COUNT = "Verfügbare Quests:"
    ZL.TOOLTIP_KEY_ATTUNEMENT = "Schlüssel / Zugang:"
    ZL.ATTUNE_DEADMINES = "Schießpulver der Defias (Hintereingang)"
    ZL.ATTUNE_GNOMEREGAN = "Werkstattschlüssel (Hintereingang)"
    ZL.ATTUNE_SM = "Der Scharlachrote Schlüssel (Waffenkammer & Kathedrale)"
    ZL.ATTUNE_ULDAMAN = "Stab der Vorgeschichte (Ironaya)"
    ZL.ATTUNE_ZF = "Schlaghammer von Zul'Farrak (Gahz'rilla)"
    ZL.ATTUNE_MARAUDON = "Szepter von Celebras (Inneres Maraudon)"
    ZL.ATTUNE_ST = "Yeh'kinyas Schriftrolle (Avatar von Hakkar)"
    ZL.ATTUNE_BRD = "Schlüssel zur Schattenschmiede"
    ZL.ATTUNE_DM = "Mondsichelschlüssel (West & Nord)"
    ZL.ATTUNE_UBRS = "Siegel des Aufstiegs (Obere Spitze)"
    ZL.ATTUNE_SCHOLO = "Skelettschlüssel"
    ZL.ATTUNE_STRAT = "Schlüssel zur Stadt (Dienstboteneingang)"
    ZL.ATTUNE_MC = "Abstimmung mit dem Kern (Lothos Riftwaker)"
    ZL.ATTUNE_ONYXIA = "Drachenfeueramulett"
    ZL.ATTUNE_BWL = "Schwarzfausts Befehl (Befehlskugel)"
    ZL.ATTUNE_NAXX = "Argentumdämmerung Wohlwollend+ (Zitadelle des Schreckens)"
    ZL.DETAIL_HEADER = "Zonen- & Instanz-Details"
    ZL.DETAIL_LORE_HEADER = "Ortsgeschichte & Hintergrund:"
    ZL.DETAIL_SHOW_MAP_BTN = "Auf Weltkarte zeigen"
    ZL.DETAIL_OPEN_LOOT_BTN = "Beute & Bosse öffnen"
    ZL.DETAIL_BOSSES_HEADER = "Bosse in dieser Instanz (%d):"
    ZL.DETAIL_WISHLIST_HEADER = "Auf deiner Wunschliste (%d):"
    ZL.DETAIL_ZONE_OVERVIEW = "Hinweise & Navigation:"
    ZL.DETAIL_ZONE_DESC = "Klicke mit Links auf einen Eintrag in der Liste, um Details und die Ortsgeschichte anzuzeigen.\n\nÜber den Button 'Auf Weltkarte zeigen' unten öffnest du die Karte bzw. setzt einen Wegpunkt."
    ZL.PLAYER_SUFFIX = "er"
    ZL.FROM_LEVEL = "Ab Level %d"
    ZL.DUNGEON_QUESTS_FMT = "%d Dungeon-Quests"
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d abgeschlossen)"
    ZL.QUESTS_IN_LOG_FMT = "%d im Questlog"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00Linksklick:|r Standort / Eingang auf der Weltkarte markieren"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00Linksklick:|r Instanz öffnen & direkt zum Tab 'Quests' wechseln"

    -- Restore original German zone/instance names
    local deIdentityKeys = {
        "Wald von Elwynn", "Dun Morogh", "Tirisfal", "Die Insel Zephras", "Westfall", "Loch Modan",
        "Silberwald", "Rotkammgebirge", "Dämmerwald", "Sumpfland", "Vorgebirge von Hillsbrad",
        "Alteracgebirge", "Arathihochland", "Schlingendorntal", "Flusslande", "Sümpfe des Elends",
        "Ödland", "Hinterland", "Sengende Schlucht", "Verwüstete Lande", "Westliche Pestländer",
        "Brennende Steppe", "Gebirgspass der Totenwinde", "Östliche Pestländer",
        "Durotar", "Mulgore", "Teldrassil", "Dunkelküste", "Brachland", "Südliches Brachland",
        "Moonglade", "Steinkrallengebirge", "Ashenvale", "Tausend Nadeln", "Desolace",
        "Marschen von Dustwallow", "Shen'dralas", "Tanaris", "Feralas", "Azshara", "Teufelswald",
        "Un'Goro-Krater", "Silithus", "Winterspring", "Hyjal",
        "Halle der Thane", "Der Flammenschlund", "Ruinen von Lordaeron", "Die Höhlen des Wehklagens",
        "Die Todesminen", "Burg Schattenfang", "Tiefschwarze Grotte", "Das Verlies",
        "Ausgrabungsstätte: Sumpfland", "Stadt Dalaran", "Gnomeregan", "Kral der Klingenhauer",
        "Scharlachrotes Kloster: Friedhof", "Scharlachrotes Kloster: Bibliothek", "Die Versunkene Stadt",
        "Scharlachrotes Kloster: Waffenkammer", "Die Hügel von Razorfen", "Scharlachrotes Kloster: Kathedrale",
        "Feste Krol'dok", "Uldaman", "Zul'Farrak", "Maraudon", "Gefängnis von Alcaz",
        "Der Tempel von Atal'Hakkar", "Blackrocktiefen", "Die Schwarzschlundfeste", "Düsterbruch",
        "Blackrockspitze", "Die Terrasse des Formers", "Scholomance", "Stratholme",
        "Zul'Gurub", "Ruinen von Ahn'Qiraj", "Grabhügeltiefen", "Geschmolzener Kern",
        "Onyxias Hort", "Pechschwingenhort", "Ahn'Qiraj (Tempel)", "Naxxramas", "Berg Hyjal",
        "Warsongschlucht", "Arathibecken", "Alteractal", "Darkspear-Inseln",
        "Sturmwind", "Orgrimmar", "Südmeer", "Ashenvale / Brachland",
    }
    for _, k in ipairs(deIdentityKeys) do
        ZL[k] = k
    end
elseif locale == "frFR" then
    ZL.ATTUNE_KARA = "Upper Karazhan Tower Key (suite de quêtes « The Key to Karazhan »)"
    ZL.ATTUNE_STORMWROUGHT = "Key to Stormwrought Castle (porte du château)"
    ZL.ATTUNE_DRAGONMAW = "Lower Reserve Key (quête Pedestal of Unity, sur place)"
    ZL.HEADER_LEVELZONES_TITLE = "Zones de progression"
    ZL.TAB_ZONES = "Zones"
    ZL.TAB_DUNGEONS = "Instances"
    ZL.TAB_PVP = "JcJ"
    ZL.YOUR_LEVEL = "Votre niveau : "
    ZL.ONLY_FITTING_ZONES = "Zones adaptées uniquement"
    ZL.ZONE_SEARCH_PLACEHOLDER = "Rechercher une zone ou instance..."
    ZL.DETAIL_LORE_HEADER = "Histoire et contexte :"
    ZL.DETAIL_SHOW_MAP_BTN = "Voir sur la carte"
    ZL.DETAIL_OPEN_LOOT_BTN = "Butin et boss"
    ZL.DETAIL_BOSSES_HEADER = "Boss de cette instance (%d) :"
    ZL.CLICK_TO_SELECT = "|cff00ff00Clic gauche :|r Sélectionner et afficher l'histoire à droite."
    ZL.RIGHTCLICK_OPEN_LOOT = "|cffffd100Clic droit :|r Ouvrir boss, butin, carte et quêtes dans AtlasLoot."
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d terminées)"
    ZL.QUESTS_IN_LOG_FMT = "%d dans le journal"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00Clic gauche :|r Marquer l'entrée sur la carte du monde"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00Clic gauche :|r Ouvrir l'instance et afficher l'onglet Quêtes"
elseif locale == "esES" or locale == "esMX" then
    ZL.HEADER_LEVELZONES_TITLE = "Zonas de nivel"
    ZL.TAB_ZONES = "Zonas"
    ZL.TAB_DUNGEONS = "Estancias"
    ZL.TAB_PVP = "JcJ"
    ZL.YOUR_LEVEL = "Tu nivel: "
    ZL.ONLY_FITTING_ZONES = "Solo zonas adecuadas"
    ZL.ZONE_SEARCH_PLACEHOLDER = "Buscar zona o estancia..."
    ZL.DETAIL_LORE_HEADER = "Historia y trasfondo:"
    ZL.DETAIL_SHOW_MAP_BTN = "Ver en el mapa"
    ZL.DETAIL_OPEN_LOOT_BTN = "Botín y jefes"
    ZL.DETAIL_BOSSES_HEADER = "Jefes en esta estancia (%d):"
    ZL.CLICK_TO_SELECT = "|cff00ff00Clic izquierdo:|r Seleccionar y ver la historia a la derecha."
    ZL.RIGHTCLICK_OPEN_LOOT = "|cffffd100Clic derecho:|r Abrir jefes, botín, mapa y misiones en AtlasLoot."
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d completadas)"
    ZL.QUESTS_IN_LOG_FMT = "%d en el registro"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00Clic izquierdo:|r Marcar entrada en el mapa del mundo"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00Clic izquierdo:|r Abrir estancia e ir a la pestaña Misiones"
elseif locale == "ptBR" then
    ZL.HEADER_LEVELZONES_TITLE = "Zonas de nível"
    ZL.TAB_ZONES = "Zonas"
    ZL.TAB_DUNGEONS = "Masmorras"
    ZL.TAB_PVP = "JxJ"
    ZL.YOUR_LEVEL = "Seu nível: "
    ZL.ONLY_FITTING_ZONES = "Apenas zonas adequadas"
    ZL.DETAIL_LORE_HEADER = "História e contexto:"
    ZL.DETAIL_SHOW_MAP_BTN = "Mostrar no mapa"
    ZL.DETAIL_OPEN_LOOT_BTN = "Saque e chefes"
    ZL.DETAIL_BOSSES_HEADER = "Chefes nesta instância (%d):"
    ZL.CLICK_TO_SELECT = "|cff00ff00Clique esquerdo:|r Selecionar e mostrar história à direita."
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d concluídas)"
    ZL.QUESTS_IN_LOG_FMT = "%d no registro"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00Clique esquerdo:|r Marcar entrada no mapa-múndi"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00Clique esquerdo:|r Abrir instância e ir para a aba Missões"
elseif locale == "ruRU" then
    ZL.HEADER_LEVELZONES_TITLE = "Зоны прокачки"
    ZL.TAB_ZONES = "Зоны"
    ZL.TAB_DUNGEONS = "Подземелья"
    ZL.TAB_PVP = "PvP"
    ZL.YOUR_LEVEL = "Ваш уровень: "
    ZL.ONLY_FITTING_ZONES = "Только подходящие зоны"
    ZL.DETAIL_LORE_HEADER = "История и описание:"
    ZL.DETAIL_SHOW_MAP_BTN = "Показать на карте"
    ZL.DETAIL_OPEN_LOOT_BTN = "Добыча и боссы"
    ZL.DETAIL_BOSSES_HEADER = "Боссы в подземелье (%d):"
    ZL.CLICK_TO_SELECT = "|cff00ff00ЛКМ:|r Выбрать и показать историю справа."
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d выполнено)"
    ZL.QUESTS_IN_LOG_FMT = "%d в журнале"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00ЛКМ:|r Отметить вход на карте мира"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00ЛКМ:|r Открыть подземелье и перейти во вкладку «Задания»"
elseif locale == "itIT" then
    ZL.HEADER_LEVELZONES_TITLE = "Zone di livello"
    ZL.TAB_ZONES = "Zone"
    ZL.TAB_DUNGEONS = "Spedizioni"
    ZL.TAB_PVP = "PvP"
    ZL.DETAIL_LORE_HEADER = "Storia e contesto:"
    ZL.DETAIL_SHOW_MAP_BTN = "Mostra sulla mappa"
    ZL.DETAIL_OPEN_LOOT_BTN = "Bottino e boss"
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d completate)"
    ZL.QUESTS_IN_LOG_FMT = "%d nel registro"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00Clic sinistro:|r Segna l'ingresso sulla mappa del mondo"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00Clic sinistro:|r Apri spedizione e vai alla scheda Missioni"
elseif locale == "koKR" then
    ZL.HEADER_LEVELZONES_TITLE = "레벨 지역"
    ZL.TAB_ZONES = "지역"
    ZL.TAB_DUNGEONS = "던전"
    ZL.TAB_PVP = "전장"
    ZL.DETAIL_LORE_HEADER = "지역 역사 및 배경:"
    ZL.DETAIL_SHOW_MAP_BTN = "세계 지도에서 보기"
    ZL.DETAIL_OPEN_LOOT_BTN = "전리품 및 우두머리"
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d 완료)"
    ZL.QUESTS_IN_LOG_FMT = "퀘스트 로그 %d개"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00좌클릭:|r 세계 지도에 입구/위치 표시"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00좌클릭:|r 던전 열기 및 '퀘스트' 탭으로 이동"
elseif locale == "zhCN" then
    ZL.HEADER_LEVELZONES_TITLE = "练级区域"
    ZL.TAB_ZONES = "区域"
    ZL.TAB_DUNGEONS = "地下城"
    ZL.TAB_PVP = "战场"
    ZL.DETAIL_LORE_HEADER = "区域历史与背景："
    ZL.DETAIL_SHOW_MAP_BTN = "在世界地图显示"
    ZL.DETAIL_OPEN_LOOT_BTN = "查看掉落与首领"
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d 已完成)"
    ZL.QUESTS_IN_LOG_FMT = "%d 个在任务日志中"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00左键点击:|r 在世界地图上标记入口/位置"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00左键点击:|r 打开副本并切换至“任务”标签页"
elseif locale == "zhTW" then
    ZL.HEADER_LEVELZONES_TITLE = "練級區域"
    ZL.TAB_ZONES = "區域"
    ZL.TAB_DUNGEONS = "地城"
    ZL.TAB_PVP = "戰場"
    ZL.DETAIL_LORE_HEADER = "區域歷史與背景："
    ZL.DETAIL_SHOW_MAP_BTN = "在世界地圖顯示"
    ZL.DETAIL_OPEN_LOOT_BTN = "查看掉落與首領"
    ZL.QUESTS_PROGRESS_FMT = "%s (%d/%d 已完成)"
    ZL.QUESTS_IN_LOG_FMT = "%d 個在任務日誌中"
    ZL.CLICK_LOCATION_MAP_HINT = "|cff00ff00左鍵點擊:|r 在世界地圖上標記入口/位置"
    ZL.CLICK_QUESTS_TAB_HINT = "|cff00ff00左鍵點擊:|r 打開地城並切換至「任務」分頁"
end
end

LevelZones:ApplyLocale()

local function TranslatePlaceFromEnglish(engName, effLoc)
    if not engName or engName == "" then return engName end
    if effLoc == "enUS" or effLoc == "enGB" then return engName end
    local qLoc = Prettier.QuestLocales and Prettier.QuestLocales[effLoc]
    if qLoc and qLoc.places and qLoc.places[engName] then
        return qLoc.places[engName]
    end
    local alAll = _G.AtlasLootJournal and _G.AtlasLootJournal.AllLocales and _G.AtlasLootJournal.AllLocales[effLoc]
    if alAll and alAll[engName] then
        return alAll[engName]
    end
    return nil
end

function LevelZones:GetLocalizedZoneName(zone)
    if not zone then return "" end
    local effLoc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or locale
    local clientLoc = (GetLocale and GetLocale()) or "enUS"
    if clientLoc == "enGB" then clientLoc = "enUS" end

    if type(zone) == "string" then
        if effLoc == "deDE" then
            return zone
        end
        local eng = ZL_BASE_EN[zone] or ZL[zone] or zone
        if effLoc ~= "enUS" then
            local tr = TranslatePlaceFromEnglish(eng, effLoc)
            if tr then return tr end
        end
        return ZL[zone] or zone
    end
    local zName = zone.name or ""
    local isInstanceOrSpecial = zone.nplayers ~= nil
        or zone.isOcto
    if effLoc == clientLoc and not isInstanceOrSpecial and zone.mapID and zone.mapID ~= 1414 and zone.mapID ~= 1415 and C_Map and C_Map.GetMapInfo then
        local info = C_Map.GetMapInfo(zone.mapID)
        if info and info.name and info.name ~= "" then
            return info.name
        end
    end
    if effLoc == "deDE" then
        return zName
    end
    local engName = ZL_BASE_EN[zName] or ZL[zName] or zName
    if effLoc ~= "enUS" then
        local tr = TranslatePlaceFromEnglish(engName, effLoc)
        if tr then return tr end
    end
    return ZL[zName] or zName
end

function LevelZones:GetLocalizedNameByAtlasKey(atlasKey)
    if not atlasKey or atlasKey == "" then return nil end
    if atlasKey == "LowerBlackrockSpire" or atlasKey == "UpperBlackrockSpire"
        or atlasKey == "DireMaulEast" or atlasKey == "DireMaulWest" or atlasKey == "DireMaulNorth" then
        return nil
    end
    local searchKey = atlasKey
    for _, list in ipairs({ self.Dungeons, self.Raids, self.Battlegrounds }) do
        if list then
            for _, entry in ipairs(list) do
                if entry.atlasKey == searchKey then
                    return self:GetLocalizedZoneName(entry)
                end
            end
        end
    end
    return nil
end

function LevelZones:GetLocalizedLocation(locationName)
    if not locationName then return "" end
    local effLoc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or locale
    if effLoc == "deDE" then return locationName end
    local eng = ZL_BASE_EN[locationName] or ZL[locationName] or locationName
    if effLoc ~= "enUS" then
        local tr = TranslatePlaceFromEnglish(eng, effLoc)
        if tr then return tr end
    end
    return ZL[locationName] or locationName
end

function LevelZones:GetLocalizedFaction(faction)
    if not faction then return "", 1.0, 1.0, 1.0, "|cffffffff" end
    if faction == "Allianz" or faction == "Alliance" then
        return ZL.ALLIANCE, 0.25, 0.62, 1.0, "|cff409eff"
    elseif faction == "Horde" then
        return ZL.HORDE, 0.90, 0.22, 0.22, "|cffe63838"
    elseif faction == "Umkämpft" or faction == "Contested" then
        return ZL.CONTESTED, 1.0, 0.82, 0.0, "|cffffd100"
    else
        return ZL.NEUTRAL, 1.0, 1.0, 0.0, "|cffffff00"
    end
end

function LevelZones:GetLevelStatusColor(minLvl, maxLvl, pLvl, isHostileFaction)
    pLvl = pLvl or (UnitLevel and UnitLevel("player")) or 60
    if isHostileFaction or pLvl < minLvl then
        return 1.0, 0.28, 0.28, "|cffff4747" -- Red (too high or hostile)
    elseif pLvl <= maxLvl then
        return 1.0, 0.85, 0.10, "|cffffd91a" -- Yellow (optimal)
    else
        return 0.28, 0.95, 0.28, "|cff47f247" -- Green (overleveled)
    end
end

-- =========================================================================
-- 3. Persistent State & SavedVariables Helpers
-- =========================================================================
LevelZones.selectedCategory = "zones"
LevelZones.onlyFittingZones = false
LevelZones.searchQuery = ""
LevelZones.selectedEntry = nil
LevelZones.accordionState = {
    EasternKingdoms = false,
    Kalimdor = false,
    Dungeons = false,
    Raids = false,
    PvP = false,
}

local function LoadSavedState()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if type(db) == "table" then
        if db.levelZonesCategory then
            LevelZones.selectedCategory = db.levelZonesCategory
        end
        if db.onlyFittingZones ~= nil then
            LevelZones.onlyFittingZones = (db.onlyFittingZones == true or db.onlyFittingZones == 1)
        end
        if type(db.zoneAccordionState) == "table" then
            for k, v in pairs(db.zoneAccordionState) do
                LevelZones.accordionState[k] = (v == true)
            end
        end
    end
end

local function SaveState()
    if type(_G.AtlasLoot_Prettier_StandaloneDB) ~= "table" then
        _G.AtlasLoot_Prettier_StandaloneDB = {}
    end
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    db.levelZonesCategory = LevelZones.selectedCategory
    db.onlyFittingZones = LevelZones.onlyFittingZones
    db.zoneAccordionState = LevelZones.accordionState
end

-- =========================================================================
-- 4. World Map & AtlasLoot Navigation Actions
-- =========================================================================
-- Zones propres au serveur : leur identifiant de carte n'est connu que du client, on le retrouve par le nom
local function ResolveOctoMapID(zone)
    local octo = AtlasLoot and AtlasLoot.Octo
    if zone and not zone.mapID and octo and octo.FindMapID then
        zone.mapID = octo.FindMapID(zone.name) or (zone.location and octo.FindMapID(zone.location)) or nil
    end
end

function LevelZones:ShowZoneOnWorldMap(zone)
    ResolveOctoMapID(zone)
    if not zone or not zone.mapID then return end
    local displayName = self:GetLocalizedZoneName(zone)
    local displayLocation = self:GetLocalizedLocation(zone.location)

    if zone.x and zone.y and Prettier.QuestFrame and Prettier.QuestFrame.ShowLocationOnWorldMap then
        Prettier.QuestFrame:ShowLocationOnWorldMap({
            mapID = zone.mapID,
            x = zone.x,
            y = zone.y,
            label = displayName,
            zone = displayLocation ~= "" and displayLocation or displayName,
            markerType = zone.nplayers and "dungeon" or "quest",
        }, displayName)
        return
    end

    -- Outdoor zone without entrance pin: open World Map directly to zone.mapID
    local mainFrame = _G["AtlasLootJournal_GUI-Frame"]
    if mainFrame and mainFrame.GetFrameStrata and mainFrame:GetFrameStrata() == "DIALOG" then
        mainFrame:SetFrameStrata("MEDIUM")
        if Prettier.SkinMainFrame then
            Prettier:SkinMainFrame()
        end
    end

    if Prettier.WorldMapDungeon and Prettier.WorldMapDungeon.SwitchToWorldMap then
        Prettier.WorldMapDungeon:SwitchToWorldMap()
    end

    if _G.C_Map and _G.C_Map.OpenWorldMap then
        pcall(_G.C_Map.OpenWorldMap, zone.mapID)
    elseif _G.OpenWorldMap then
        pcall(_G.OpenWorldMap, zone.mapID)
    elseif _G.ToggleWorldMap then
        if not (_G.WorldMapFrame and _G.WorldMapFrame:IsShown()) then
            pcall(_G.ToggleWorldMap)
        end
    end

    if _G.WorldMapFrame then
        if not _G.WorldMapFrame:IsShown() and _G.ShowUIPanel then
            pcall(_G.ShowUIPanel, _G.WorldMapFrame)
        end
        if _G.WorldMapFrame.SetMapID then
            pcall(_G.WorldMapFrame.SetMapID, _G.WorldMapFrame, zone.mapID)
        end
        if _G.WorldMapFrame.Raise then
            pcall(_G.WorldMapFrame.Raise, _G.WorldMapFrame)
        end
    end
end

function LevelZones:GetZoneQuestStats(zone)
    if not zone then return 0, 0, 0, nil, false end
    local QuestData = Prettier.QuestData
    if QuestData and zone.atlasKey and QuestData.GetInstanceQuests then
        local allQuests = QuestData:GetInstanceQuests(zone.atlasKey)
        if allQuests and #allQuests > 0 then
            local playerFaction = UnitFactionGroup and UnitFactionGroup("player")
            local facFilter = (playerFaction == "Alliance" and "Alliance") or (playerFaction == "Horde" and "Horde") or "ALL"

            local filtered = {}
            for i = 1, #allQuests do
                local q = allQuests[i]
                if q then
                    local matchesFaction = (facFilter == "ALL")
                        or (q.faction == "Both")
                        or (not q.faction)
                        or (q.faction == facFilter)
                    if matchesFaction then
                        filtered[#filtered + 1] = q
                    end
                end
            end

            local usedFallbackAll = false
            if #filtered == 0 then
                filtered = allQuests
                usedFallbackAll = true
            end

            local totalCount = #filtered
            local doneCount = 0
            local inLogCount = 0
            for i = 1, totalCount do
                local q = filtered[i]
                if q and q.id then
                    if QuestData.IsQuestCompleted and QuestData:IsQuestCompleted(q.id) then
                        doneCount = doneCount + 1
                    elseif QuestData.IsQuestInLog and QuestData:IsQuestInLog(q.id) then
                        inLogCount = inLogCount + 1
                    end
                end
            end
            return totalCount, doneCount, inLogCount, filtered, usedFallbackAll
        end
    end
    if zone.quests and zone.quests > 0 then
        return zone.quests, 0, 0, nil, false
    end
    return 0, 0, 0, nil, false
end

function LevelZones:OpenInAtlasLoot(zone, openQuestsTab)
    if not zone or not zone.atlasMod or not zone.atlasKey then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame

    if self:IsShown() and Prettier.PushNavHistory then
        Prettier:PushNavHistory({
            module = "LevelZones",
            label = ZL.HEADER_LEVELZONES_TITLE or "Levelgebiete",
            subLabel = self:GetLocalizedZoneName(self.selectedEntry or zone),
            category = self.selectedCategory or "dungeons",
            selectedEntry = self.selectedEntry or zone,
            searchText = (self.leftMainPanel and self.leftMainPanel.searchBox and self.leftMainPanel.searchBox:GetText()) or "",
        })
    end

    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    self:Hide()

    if AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected then
        AtlasLoot.db.GUI.selected[1] = zone.atlasMod
        AtlasLoot.db.GUI.selected[2] = zone.atlasKey
        AtlasLoot.db.GUI.selected[3] = 1
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect:SetSelected(zone.atlasMod)
    end
    if mainFrame.subCatSelect then
        mainFrame.subCatSelect:SetSelected(zone.atlasKey)
    end

    if openQuestsTab then
        local _, _, _, _, usedFallbackAll = self:GetZoneQuestStats(zone)
        local function ActivateQuestsView()
            if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
                Prettier.MapFrame:Hide()
            end
            if Prettier.QuestFrame then
                if usedFallbackAll then
                    Prettier.QuestFrame.factionFilter = "ALL"
                end
                Prettier.QuestFrame:Show()
            end
            if Prettier.UpdateViewStepperDisplay then
                Prettier:UpdateViewStepperDisplay()
            end
            if Prettier.UpdateNavBackButton then
                Prettier:UpdateNavBackButton()
            end
        end
        ActivateQuestsView()
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, ActivateQuestsView)
        end
    else
        if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
            Prettier.QuestFrame:Hide()
        end
        if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
            Prettier.MapFrame:Hide()
        end
        if Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end
        if Prettier.UpdateNavBackButton then
            Prettier:UpdateNavBackButton()
        end
    end
end

-- =========================================================================
-- 5. Rich Zone / Instance / PvP Tooltip
-- =========================================================================
local function ShowZoneEntryTooltip(row, zone, secTitle, isHostileFaction)
    if not row or not zone or not GameTooltip then return end
    local pLevel = UnitLevel and UnitLevel("player") or 60
    local displayName = LevelZones:GetLocalizedZoneName(zone)
    local displayLocation = LevelZones:GetLocalizedLocation(zone.location)
    local r, g, b = LevelZones:GetLevelStatusColor(zone.min, zone.max, pLevel, isHostileFaction)

    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:ClearLines()
    GameTooltip:AddLine(displayName, 1.0, 0.82, 0.0)
    GameTooltip:AddLine(secTitle or "", 0.65, 0.65, 0.65)
    GameTooltip:AddLine(" ")

    if zone.location and zone.location ~= "" then
        GameTooltip:AddDoubleLine(ZL.LOCATION_ENTRANCE, displayLocation, 0.8, 0.8, 0.8, 1.0, 1.0, 1.0)
    end

    if zone.x and zone.y then
        local coordStr = string.format("%.1f, %.1f", zone.x * 100, zone.y * 100)
        GameTooltip:AddDoubleLine(ZL.ENTRANCE_COORDS, coordStr, 0.8, 0.8, 0.8, 0.0, 0.80, 1.0)
    end

    if zone.nplayers then
        local typeStr
        if type(zone.nplayers) == "string" then
            typeStr = string.format("%s (%s)", ZL.BATTLEGROUND, zone.nplayers)
        elseif zone.isRaid or zone.nplayers >= 20 then
            typeStr = string.format("%s (%d%s)", ZL.RAID, zone.nplayers, ZL.PLAYER_SUFFIX)
        else
            typeStr = string.format("%s (%d%s)", ZL.DUNGEON, zone.nplayers, ZL.PLAYER_SUFFIX)
        end
        GameTooltip:AddDoubleLine(ZL.TYPE, typeStr, 0.8, 0.8, 0.8, 1.0, 0.82, 0.0)
    end

    local lvlRangeStr = (zone.min == zone.max) and tostring(zone.min) or string.format("%d - %d", zone.min, zone.max)
    GameTooltip:AddDoubleLine(ZL.LEVEL_RANGE, lvlRangeStr, 0.8, 0.8, 0.8, r, g, b)

    if zone.reqlevel then
        local reqR, reqG, reqB = 0.28, 0.95, 0.28
        if pLevel < zone.reqlevel then
            reqR, reqG, reqB = 1.0, 0.28, 0.28
        end
        GameTooltip:AddDoubleLine(ZL.MIN_LEVEL_ENTRY, string.format(ZL.FROM_LEVEL, zone.reqlevel), 0.8, 0.8, 0.8, reqR, reqG, reqB)
    end

    local statusText
    if isHostileFaction then
        local facLabel = LevelZones:GetLocalizedFaction(zone.faction)
        statusText = string.format(ZL.STATUS_HOSTILE_FACTION, facLabel)
    elseif pLevel < zone.min then
        statusText = string.format(ZL.STATUS_NOT_REACHED, tostring(zone.min))
    elseif pLevel <= zone.max then
        statusText = string.format(ZL.STATUS_OPTIMAL, tostring(pLevel))
    else
        statusText = string.format(ZL.STATUS_OVERLEVELED, tostring(pLevel - zone.max))
    end
    GameTooltip:AddDoubleLine(ZL.STATUS, statusText, 0.8, 0.8, 0.8, r, g, b)

    if zone.faction then
        local fName, fR, fG, fB = LevelZones:GetLocalizedFaction(zone.faction)
        GameTooltip:AddDoubleLine(ZL.FACTION, fName, 0.8, 0.8, 0.8, fR, fG, fB)
    end

    local qTotal, qDone = LevelZones:GetZoneQuestStats(zone)
    if qTotal and qTotal > 0 then
        local baseQStr = string.format(ZL.DUNGEON_QUESTS_FMT, qTotal)
        local fullQStr = string.format(ZL.QUESTS_PROGRESS_FMT or "%s (%d/%d completed)", baseQStr, qDone or 0, qTotal)
        GameTooltip:AddDoubleLine(ZL.TOOLTIP_QUEST_COUNT, fullQStr, 0.8, 0.8, 0.8, 0.30, 0.88, 1.0)
    end

    if zone.attunement and ZL[zone.attunement] then
        GameTooltip:AddDoubleLine(ZL.TOOLTIP_KEY_ATTUNEMENT, ZL[zone.attunement], 0.8, 0.8, 0.8, 1.0, 0.65, 0.15)
    end

    if Prettier.GetZoneLore then
        local shortLore = Prettier:GetZoneLore(zone.name)
        if shortLore and shortLore ~= "" then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(shortLore, 0.90, 0.86, 0.76, true)
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(ZL.CLICK_TO_SELECT, 0.75, 0.75, 0.75, true)
    if zone.atlasMod and zone.atlasKey then
        GameTooltip:AddLine(ZL.RIGHTCLICK_OPEN_LOOT, 0.85, 0.85, 0.85, true)
    end

    GameTooltip:Show()
end

-- =========================================================================
-- 6. Right-Side Detail & Quick-Action Panel Renderer
-- =========================================================================

-- Maps Dungeons, Raids, and Battlegrounds to Spoken_Places (mapID, areaKey) candidates
local SpokenSubzoneMap = {
    ["Halle der Thane"] = { { 1455, "hall of thanes" }, { 1426, "gates of ironforge" } },
    ["Der Flammenschlund"] = { { 1454, "ragefire chasm" } },
    ["Ruinen von Lordaeron"] = { { 1420, "ruins of lordaeron" }, { 1458, "ruins of lordaeron" } },
    ["Die Höhlen des Wehklagens"] = { { 1413, "wailing caverns" } },
    ["Die Todesminen"] = { { 1436, "deadmines" }, { 1436, "moonbrook" } },
    ["Burg Schattenfang"] = { { 1421, "shadowfang keep" } },
    ["Tiefschwarze Grotte"] = { { 1440, "blackfathom deeps" } },
    ["Das Verlies"] = { { 1453, nil } },
    ["Ausgrabungsstätte: Sumpfland"] = { { 1437, "excavation site wetlands" }, { 1437, "whelgars excavation site" } },
    ["Stadt Dalaran"] = { { 1416, "dalaran" }, { 1416, "city of dalaran" } },
    ["Gnomeregan"] = { { 1426, "gnomeregan" } },
    ["Kral der Klingenhauer"] = { { 1413, "razorfen kraul" }, { 1413, "agamagor" } },
    ["Scharlachrotes Kloster: Friedhof"] = { { 1420, "scarlet monastery" } },
    ["Scharlachrotes Kloster: Bibliothek"] = { { 1420, "scarlet monastery" } },
    ["Die Versunkene Stadt"] = { { 1434, "vile reef" } },
    ["Scharlachrotes Kloster: Waffenkammer"] = { { 1420, "scarlet monastery" } },
    ["Die Hügel von Razorfen"] = { { 1441, "razorfen downs" } },
    ["Scharlachrotes Kloster: Kathedrale"] = { { 1420, "scarlet monastery" } },
    ["Feste Krol'dok"] = { { 2548, "kroldok stronghold" } },
    ["Uldaman"] = { { 1418, "uldaman" } },
    ["Zul'Farrak"] = { { 1446, "zulfarrak" } },
    ["Maraudon"] = { { 1443, "valley of spears" } },
    ["Gefängnis von Alcaz"] = { { 1445, "alcaz island" } },
    ["Der Tempel von Atal'Hakkar"] = { { 1435, "temple of atalhakkar" } },
    ["Blackrocktiefen"] = { { 1427, "blackrock mountain" }, { 1427, "cauldron" } },
    ["Die Schwarzschlundfeste"] = { { 1447, "blackmaw hold" }, { 1447, "ursolan" } },
    ["Düsterbruch"] = { { 1444, "dire maul" } },
    ["Blackrockspitze"] = { { 1428, "blackrock mountain" }, { 1428, "blackrock stronghold" } },
    ["Die Terrasse des Formers"] = { { 1449, "shapers terrace" } },
    ["Scholomance"] = { { 1422, "scholomance" } },
    ["Stratholme"] = { { 1423, "stratholme" } },
    ["Zul'Gurub"] = { { 1434, "zulgurub" } },
    ["Ruinen von Ahn'Qiraj"] = { { 1451, "scarab wall" }, { 1451, "gates of ahnqiraj" } },
    ["Grabhügeltiefen"] = { { 1450, "stormrage barrow dens" } },
    ["Geschmolzener Kern"] = { { 1427, "blackrock mountain" } },
    ["Onyxias Hort"] = { { 1445, "onyxias lair" } },
    ["Pechschwingenhort"] = { { 1428, "blackrock stronghold" }, { 1428, "blackrock mountain" } },
    ["Ahn'Qiraj (Tempel)"] = { { 1451, "scarab wall" }, { 1451, "gates of ahnqiraj" } },
    ["Naxxramas"] = { { 1423, "plaguewood" }, { 1423, "terrordale" } },
    ["Berg Hyjal"] = { { 2482, "summit of eternity" }, { 2482, nil } },
    ["Warsongschlucht"] = { { 1440, "warsong lumber camp" } },
    ["Arathibecken"] = { { 1417, "stromgarde keep" }, { 1417, "thoradins wall" } },
    ["Alteractal"] = { { 1416, "ruins of alterac" } },
    ["Darkspear-Inseln"] = { { 2524, nil } },
}

function LevelZones:ResolveSpokenAudioTarget(zone)
    local SP = _G.SpokenPlaces
    if not zone or not SP or not SP.HasAudio then return nil, nil end
    if SP.IsPartOn and not SP:IsPartOn() then return nil, nil end
    if SP.IsVoiceEnabled and not SP:IsVoiceEnabled() then return nil, nil end

    -- 1. Check subzone candidates for Dungeons, Raids, and Battlegrounds
    local candidates = SpokenSubzoneMap[zone.name]
    if candidates then
        for i = 1, #candidates do
            local mID, aKey = candidates[i][1], candidates[i][2]
            if mID and SP:HasAudio(mID, aKey) then
                return mID, aKey
            end
        end
    end

    -- 2. Check direct zone mapID (Outdoor Zones or fallback to parent Zone narration)
    if zone.mapID and SP:HasAudio(zone.mapID, nil) then
        return zone.mapID, nil
    end

    return nil, nil
end

function LevelZones:GetSpokenPlayState(audioMapID, audioAreaKey)
    local SP = _G.SpokenPlaces
    local S = _G.Spoken
    if not SP or not audioMapID then return "play", nil end

    local clip = SP.LoreClip and SP:LoreClip(audioMapID, audioAreaKey) or nil
    if _G.SpokenCompendium and _G.SpokenCompendium.PlayState then
        return _G.SpokenCompendium.PlayState(clip), clip
    end
    if clip then
        if S and S.IsPlaying and S:IsPlaying() and S.IsPaused and not S:IsPaused() then
            return "stop", clip
        end
        return "replay", clip
    end
    return "play", nil
end

function LevelZones:EnsureSpokenCallbackRegistered()
    if self.spokenCallbackRegistered then return end
    local SP = _G.SpokenPlaces
    if SP and SP.OnAudioChanged then
        self.spokenCallbackRegistered = true
        SP:OnAudioChanged(function()
            if LevelZones.rightDetailPanel and LevelZones.rightDetailPanel:IsShown() then
                LevelZones:RefreshSpokenPlayButton()
            end
        end)
    elseif _G.Spoken and _G.Spoken.RegisterCallback then
        self.spokenCallbackRegistered = true
        _G.Spoken:RegisterCallback("AUDIO_CHANGED", function()
            if LevelZones.rightDetailPanel and LevelZones.rightDetailPanel:IsShown() then
                LevelZones:RefreshSpokenPlayButton()
            end
        end)
    end
end

function LevelZones:RefreshSpokenPlayButton()
    if not self.rightDetailPanel then return end
    local panel = self.rightDetailPanel
    local headerRow = panel.loreHeaderRow
    if not headerRow then return end

    self:EnsureSpokenCallbackRegistered()

    -- Dynamically upgrade to Spoken's native round button if Spoken loaded after our frame creation
    if not panel.spokenPlayBtn and _G.Spoken and _G.Spoken.CreateRoundButton then
        local roundBtn = _G.Spoken:CreateRoundButton(headerRow, "play")
        roundBtn:SetPoint("RIGHT", headerRow, "RIGHT", -2, 0)
        roundBtn:SetScript("OnClick", function(selfBtn)
            LevelZones:OnSpokenPlayButtonClick(selfBtn)
        end)
        roundBtn:SetScript("OnEnter", function(selfBtn)
            LevelZones:OnSpokenPlayButtonEnter(selfBtn)
        end)
        roundBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        panel.spokenPlayBtn = roundBtn
        if panel.fallbackSpokenBtn then
            panel.fallbackSpokenBtn:Hide()
        end
    end

    local btn = panel.spokenPlayBtn or panel.fallbackSpokenBtn
    if not btn then return end

    local zone = self.selectedEntry or self.selectedZone
    local audioMapID, audioAreaKey = self:ResolveSpokenAudioTarget(zone)
    if not audioMapID then
        btn.audioMapID = nil
        btn.audioAreaKey = nil
        btn:Hide()
        return
    end

    btn.audioMapID = audioMapID
    btn.audioAreaKey = audioAreaKey
    local state = self:GetSpokenPlayState(audioMapID, audioAreaKey)
    btn.spokenState = state

    if btn.SetState then
        btn:SetState(state)
    end
    if btn.SetPlaying then
        btn:SetPlaying(state == "stop")
    end
    if btn.UpdateFallbackVisual then
        btn:UpdateFallbackVisual(state)
    end
    btn:Show()
end

function LevelZones:OnSpokenPlayButtonClick(btn)
    local SP = _G.SpokenPlaces
    local S = _G.Spoken
    if not SP or not btn or not btn.audioMapID then return end

    local mID, aKey = btn.audioMapID, btn.audioAreaKey
    local clip = SP.LoreClip and SP:LoreClip(mID, aKey) or nil

    if _G.SpokenCompendium and _G.SpokenCompendium.PlayClick then
        _G.SpokenCompendium.PlayClick(clip, function()
            SP:PlayLore(mID, aKey)
        end)
    else
        if clip and S and S.TogglePause then
            S:TogglePause()
        else
            SP:PlayLore(mID, aKey)
        end
    end

    self:RefreshSpokenPlayButton()
    if GameTooltip:IsOwned(btn) then
        self:OnSpokenPlayButtonEnter(btn)
    end
end

function LevelZones:OnSpokenPlayButtonEnter(btn)
    if not btn or not btn.audioMapID then return end
    local state = self:GetSpokenPlayState(btn.audioMapID, btn.audioAreaKey)
    if _G.SpokenCompendium and _G.SpokenCompendium.PlayTooltip then
        _G.SpokenCompendium.PlayTooltip(btn, state)
        return
    end
    local L = _G.SpokenLocale or {}
    GameTooltip:SetOwner(btn, "ANCHOR_TOP")
    if state == "stop" then
        GameTooltip:SetText(L.STOP or "Stopp", 1, 0.82, 0)
    elseif state == "replay" then
        GameTooltip:SetText(L.REPLAY or "Erneut abspielen", 1, 0.82, 0)
    else
        GameTooltip:SetText(L.PLAY or "Vorlesen (Spoken)", 1, 0.82, 0)
    end
    GameTooltip:Show()
end

function LevelZones:RenderSelectedZoneDetails(zone, secTitle)
    if not self.rightDetailPanel then return end
    self.selectedZone = zone
    self.selectedSecTitle = secTitle
    local panel = self.rightDetailPanel
    local pLevel = UnitLevel and UnitLevel("player") or 60
    local accentHex = (Prettier.GetAccentHex and Prettier:GetAccentHex()) or "|cffffd100"

    if panel.title then
        panel.title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end
    if panel.icon then
        panel.iconBorder = Utils.ApplyIconBorder(panel.icon, panel.iconBorder, 32)
    end
    if panel.loreDivider then
        panel.loreDivider:SetColorTexture(Colors.BorderLight[1], Colors.BorderLight[2], Colors.BorderLight[3], 0.45)
    end
    if panel.loreHeaderTitle then
        panel.loreHeaderTitle:SetText(accentHex .. ZL.DETAIL_LORE_HEADER .. "|r")
    end
    if panel.lootLbl then
        panel.lootLbl:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    end

    if not zone then
        panel.title:SetText(ZL.HEADER_LEVELZONES_TITLE)
        panel.subTitle:SetText(ZL.HEADER_LEVELZONES_SUBTITLE)
        panel.icon:SetTexture("Interface\\Icons\\INV_Misc_Map02")
        panel.infoText:SetText(accentHex .. ZL.DETAIL_ZONE_OVERVIEW .. "|r\n\n" .. ZL.DETAIL_ZONE_DESC)
        if panel.locationLinkBtn then panel.locationLinkBtn:Hide() end
        if panel.questsLinkBtn then panel.questsLinkBtn:Hide() end
        if panel.attunementText then panel.attunementText:Hide() end
        if panel.loreDivider then panel.loreDivider:Hide() end
        if panel.loreHeaderRow then panel.loreHeaderRow:Hide() end
        if panel.loreScrollFrame then panel.loreScrollFrame:Hide() end
        panel.mapBtn:Hide()
        panel.lootBtn:Hide()
        return
    end

    local displayName = self:GetLocalizedZoneName(zone)
    local displayLocation = self:GetLocalizedLocation(zone.location)
    local fName, fR, fG, fB, fHex = self:GetLocalizedFaction(zone.faction or "Umkämpft")

    local playerFactionEn = UnitFactionGroup and UnitFactionGroup("player")
    local playerFactionDe = (playerFactionEn == "Alliance" and "Allianz") or (playerFactionEn == "Horde" and "Horde") or nil
    local isHostileFaction = false
    if playerFactionDe and zone.faction and (zone.faction == "Allianz" or zone.faction == "Horde") and zone.faction ~= playerFactionDe then
        isHostileFaction = true
    end

    local _, _, _, statusHex = self:GetLevelStatusColor(zone.min, zone.max, pLevel, isHostileFaction)

    panel.title:SetText(displayName)
    panel.subTitle:SetText((secTitle or "") .. "  •  " .. fHex .. fName .. "|r")

    -- Icon selection
    local iconTex = "Interface\\Icons\\INV_Misc_Map02"
    if zone.atlasKey and Prettier.GetDropDownEntryIcon then
        iconTex = Prettier:GetDropDownEntryIcon(zone.atlasKey, zone.isRaid or (zone.nplayers and tonumber(zone.nplayers) and tonumber(zone.nplayers) >= 20))
    elseif zone.nplayers then
        if type(zone.nplayers) == "string" then
            iconTex = "Interface\\Icons\\INV_Sword_39"
        elseif tonumber(zone.nplayers) and tonumber(zone.nplayers) >= 20 then
            iconTex = "Interface\\Icons\\INV_Misc_Head_Dragon_01"
        else
            iconTex = "Interface\\Icons\\INV_Misc_Map_01"
        end
    end
    panel.icon:SetTexture(iconTex)

    -- 1. Top Metadata Lines
    local metaLines = {}
    local lvlRangeStr = (zone.min == zone.max) and tostring(zone.min) or string.format("%d - %d", zone.min, zone.max)
    metaLines[#metaLines + 1] = string.format("%s%s|r  %s%s|r", accentHex, ZL.LEVEL_RANGE, statusHex, lvlRangeStr)

    if zone.reqlevel then
        local reqHex = (pLevel < zone.reqlevel) and "|cffff4747" or "|cff47f247"
        metaLines[#metaLines + 1] = string.format("%s%s|r  %s%s|r", accentHex, ZL.MIN_LEVEL_ENTRY, reqHex, string.format(ZL.FROM_LEVEL, zone.reqlevel))
    end

    local statusText
    if isHostileFaction then
        statusText = string.format(ZL.STATUS_HOSTILE_FACTION, fName)
    elseif pLevel < zone.min then
        statusText = string.format(ZL.STATUS_NOT_REACHED, tostring(zone.min))
    elseif pLevel <= zone.max then
        statusText = string.format(ZL.STATUS_OPTIMAL, tostring(pLevel))
    else
        statusText = string.format(ZL.STATUS_OVERLEVELED, tostring(pLevel - zone.max))
    end
    metaLines[#metaLines + 1] = string.format("%s%s|r  %s%s|r", accentHex, ZL.STATUS, statusHex, statusText)
    panel.infoText:SetText(table.concat(metaLines, "\n"))

    local lastAnchor = panel.infoText

    -- 1b. Clickable Location / Entrance Row -> Opens World Map & sets entrance marker
    if panel.locationLinkBtn then
        local hasLoc = (zone.location and zone.location ~= "") or (zone.x and zone.y)
        if hasLoc then
            panel.locationLinkBtn:ClearAllPoints()
            panel.locationLinkBtn:SetPoint("TOPLEFT", lastAnchor, "BOTTOMLEFT", 0, -3)
            panel.locationLinkBtn:SetPoint("TOPRIGHT", lastAnchor, "BOTTOMRIGHT", 0, -3)

            local mapIcon = "|TInterface\\WorldMap\\UI-World-Icon:11:11:0:0|t"
            local normalText, hoverText, ttTitle
            if zone.location and zone.location ~= "" then
                if zone.x and zone.y then
                    normalText = string.format("%s%s|r  |cffffffff%s|r |cff00ccff(%.1f, %.1f)|r %s", accentHex, ZL.LOCATION_ENTRANCE, displayLocation, zone.x * 100, zone.y * 100, mapIcon)
                    hoverText = string.format("%s%s|r  |cfffff080%s|r |cff66e6ff[%.1f, %.1f]|r %s", accentHex, ZL.LOCATION_ENTRANCE, displayLocation, zone.x * 100, zone.y * 100, mapIcon)
                    ttTitle = string.format("%s (%.1f, %.1f)", displayLocation, zone.x * 100, zone.y * 100)
                else
                    normalText = string.format("%s%s|r  |cffffffff%s|r %s", accentHex, ZL.LOCATION_ENTRANCE, displayLocation, mapIcon)
                    hoverText = string.format("%s%s|r  |cfffff080%s|r %s", accentHex, ZL.LOCATION_ENTRANCE, displayLocation, mapIcon)
                    ttTitle = displayLocation
                end
            else
                normalText = string.format("%s%s|r  |cff00ccff%.1f, %.1f|r %s", accentHex, ZL.ENTRANCE_COORDS, zone.x * 100, zone.y * 100, mapIcon)
                hoverText = string.format("%s%s|r  |cff66e6ff[%.1f, %.1f]|r %s", accentHex, ZL.ENTRANCE_COORDS, zone.x * 100, zone.y * 100, mapIcon)
                ttTitle = string.format("%s (%.1f, %.1f)", displayName, zone.x * 100, zone.y * 100)
            end

            panel.locationLinkBtn.targetZone = zone
            panel.locationLinkBtn.normalText = normalText
            panel.locationLinkBtn.hoverText = hoverText
            panel.locationLinkBtn.ttTitle = ttTitle
            panel.locationLinkBtn.text:SetText(normalText)
            panel.locationLinkBtn:Show()
            lastAnchor = panel.locationLinkBtn
        else
            panel.locationLinkBtn:Hide()
        end
    end

    -- 1c. Clickable Available Quests Row -> Shows total & completed quests + opens Instance Quests tab
    if panel.questsLinkBtn then
        local qTotal, qDone, qInLog, qList = self:GetZoneQuestStats(zone)
        if qTotal and qTotal > 0 then
            panel.questsLinkBtn:ClearAllPoints()
            panel.questsLinkBtn:SetPoint("TOPLEFT", lastAnchor, "BOTTOMLEFT", 0, -3)
            panel.questsLinkBtn:SetPoint("TOPRIGHT", lastAnchor, "BOTTOMRIGHT", 0, -3)

            local baseQ = string.format(ZL.DUNGEON_QUESTS_FMT, qTotal)
            local progHex = (qDone > 0) and "|cff47f247" or "|cffa6b8c7"
            local hoverProgHex = (qDone > 0) and "|cff80ff80" or "|cffd4e6f5"

            local normalProg = string.gsub(
                string.format(ZL.QUESTS_PROGRESS_FMT or "%s (%d/%d completed)", "|cff4ddbff" .. baseQ .. "|r", qDone, qTotal),
                "%((.-)%)",
                progHex .. "(%1)|r"
            )
            local hoverProg = string.gsub(
                string.format(ZL.QUESTS_PROGRESS_FMT or "%s (%d/%d completed)", "|cff8ce6ff[" .. baseQ .. "]|r", qDone, qTotal),
                "%((.-)%)",
                hoverProgHex .. "(%1)|r"
            )

            local qIcon = "|TInterface\\GossipFrame\\AvailableQuestIcon:11:11:0:0|t"
            local normalText = string.format("%s%s|r  %s %s", accentHex, ZL.TOOLTIP_QUEST_COUNT, qIcon, normalProg)
            local hoverText = string.format("%s%s|r  %s %s", accentHex, ZL.TOOLTIP_QUEST_COUNT, qIcon, hoverProg)

            panel.questsLinkBtn.targetZone = zone
            panel.questsLinkBtn.normalText = normalText
            panel.questsLinkBtn.hoverText = hoverText
            panel.questsLinkBtn.qTotal = qTotal
            panel.questsLinkBtn.qDone = qDone
            panel.questsLinkBtn.qInLog = qInLog
            panel.questsLinkBtn.qList = qList
            panel.questsLinkBtn.zoneTitle = displayName
            panel.questsLinkBtn.text:SetText(normalText)
            panel.questsLinkBtn:Show()
            lastAnchor = panel.questsLinkBtn
        else
            panel.questsLinkBtn:Hide()
        end
    end

    -- 1d. Optional Key / Attunement Row
    if panel.attunementText then
        if zone.attunement and ZL[zone.attunement] then
            panel.attunementText:ClearAllPoints()
            panel.attunementText:SetPoint("TOPLEFT", lastAnchor, "BOTTOMLEFT", 0, -3)
            panel.attunementText:SetPoint("TOPRIGHT", lastAnchor, "BOTTOMRIGHT", 0, -3)
            panel.attunementText:SetText(string.format("%s%s|r  |cffffa626%s|r", accentHex, ZL.TOOLTIP_KEY_ATTUNEMENT, ZL[zone.attunement]))
            panel.attunementText:Show()
            lastAnchor = panel.attunementText
        else
            panel.attunementText:Hide()
        end
    end

    if panel.loreDivider then
        panel.loreDivider:ClearAllPoints()
        panel.loreDivider:SetPoint("TOPLEFT", lastAnchor, "BOTTOMLEFT", 0, -8)
        panel.loreDivider:SetPoint("TOPRIGHT", lastAnchor, "BOTTOMRIGHT", 0, -8)
    end

    -- 2. Scrollable Lore & Bosses Body
    local bodyLines = {}
    if Prettier.GetZoneLore then
        local shortLore, fullLore = Prettier:GetZoneLore(zone.name)
        local loreText = (fullLore and fullLore ~= "" and fullLore) or shortLore
        if loreText and loreText ~= "" then
            bodyLines[#bodyLines + 1] = "|cffebe3d2" .. loreText .. "|r"
        end
    end

    -- Bosses preview from AtlasLoot ItemDB if available
    if zone.atlasMod and zone.atlasKey and _G.AtlasLootJournal and _G.AtlasLootJournal.ItemDB then
        local modData = _G.AtlasLootJournal.ItemDB:Get(zone.atlasMod)
        local iniTab = modData and modData[zone.atlasKey]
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
                if #bodyLines > 0 then
                    bodyLines[#bodyLines + 1] = ""
                end
                bodyLines[#bodyLines + 1] = accentHex .. string.format(ZL.DETAIL_BOSSES_HEADER, #bossNames) .. "|r"
                for i = 1, #bossNames do
                    bodyLines[#bodyLines + 1] = "  |cff888888•|r |cffe6e6eb" .. bossNames[i] .. "|r"
                end
            end
        end
    end

    if panel.loreScrollFrame and panel.loreText and panel.loreDivider then
        panel.loreDivider:Show()
        if panel.loreHeaderRow then
            panel.loreHeaderRow:Show()
        end
        self:RefreshSpokenPlayButton()
        panel.loreScrollFrame:Show()
        panel.loreText:SetText(table.concat(bodyLines, "\n"))

        local textH = panel.loreText:GetStringHeight() or 120
        local childH = math.max(80, textH + 14)
        panel.loreScrollChild:SetHeight(childH)
        panel.loreScrollFrame:SetVerticalScroll(0)

        local visibleH = panel.loreScrollFrame:GetHeight()
        if not visibleH or visibleH <= 10 then visibleH = 220 end
        Utils.UpdateScrollBar(panel.loreScrollFrame, childH, visibleH)
    end

    -- Action Buttons at bottom of right panel
    ResolveOctoMapID(zone)
    if zone.mapID then
        panel.mapBtn.targetZone = zone
        panel.mapBtn:Show()
    else
        panel.mapBtn:Hide()
    end

    if zone.atlasMod and zone.atlasKey then
        panel.lootBtn.targetZone = zone
        panel.lootBtn:Show()
        panel.mapBtn:ClearAllPoints()
        panel.mapBtn:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 8, 8)
        panel.mapBtn:SetWidth(148)
        panel.lootBtn:ClearAllPoints()
        panel.lootBtn:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -8, 8)
        panel.lootBtn:SetWidth(148)
    else
        panel.lootBtn:Hide()
        panel.mapBtn:ClearAllPoints()
        panel.mapBtn:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 8, 8)
        panel.mapBtn:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -8, 8)
    end
end

-- =========================================================================
-- 7. Accordion List & Category Tab Renderer (Left Main Panel)
-- =========================================================================
function LevelZones:UpdateCategoryTabButtons()
    if not self.leftMainPanel or not self.leftMainPanel.tabButtons then return end
    local activeCat = self.selectedCategory or "zones"

    for key, btn in pairs(self.leftMainPanel.tabButtons) do
        local isActive = (key == activeCat)
        btn.isActive = isActive
        if isActive then
            Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            btn.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        else
            Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            btn.Text:SetTextColor(0.75, 0.75, 0.78, 1.0)
        end
    end

    -- Also keep top-bar 2nd dropdown (subCatSelect) synchronized if LevelZones is shown
    if self:IsShown() and Prettier.SyncLevelZonesSubDropDown then
        Prettier:SyncLevelZonesSubDropDown(activeCat)
    end
end

function LevelZones:RenderAccordion()
    local panel = self.leftMainPanel
    if not panel or not panel.scrollFrame or not panel.scrollChild then return end

    local pLevel = UnitLevel and UnitLevel("player") or 60
    local accentHex = (Prettier.GetAccentHex and Prettier:GetAccentHex()) or "|cffffd100"
    if panel.levelText then
        panel.levelText:SetText(ZL.YOUR_LEVEL .. accentHex .. pLevel .. "|r")
    end

    if panel.filterCheck then
        panel.filterCheck:SetChecked(self.onlyFittingZones)
        if panel.filterCheck.CustomCheck then
            panel.filterCheck.CustomCheck:SetShown(self.onlyFittingZones)
        end
    end

    self:UpdateCategoryTabButtons()

    local activeCat = self.selectedCategory or "zones"
    local searchQuery = string.lower(self.searchQuery or "")
    local isSearching = (searchQuery ~= "")

    local allSections = {
        { key = "EasternKingdoms", title = ZL.EASTERN_KINGDOMS, unit = ZL.UNIT_ZONES, emptyText = string.format(ZL.EMPTY_ZONES, pLevel), list = ZoneData.EasternKingdoms },
        { key = "Kalimdor",        title = ZL.KALIMDOR,         unit = ZL.UNIT_ZONES, emptyText = string.format(ZL.EMPTY_ZONES, pLevel), list = ZoneData.Kalimdor },
        { key = "Dungeons",        title = ZL.DUNGEONS_TITLE,   unit = ZL.UNIT_DUNGEONS, emptyText = string.format(ZL.EMPTY_DUNGEONS, pLevel), list = ZoneData.Dungeons },
        { key = "Raids",           title = ZL.RAIDS_TITLE,      unit = ZL.UNIT_RAIDS, emptyText = string.format(ZL.EMPTY_RAIDS, pLevel), list = ZoneData.Raids },
        { key = "PvP",             title = ZL.PVP_TITLE,        unit = ZL.UNIT_PVP, emptyText = string.format(ZL.EMPTY_PVP, pLevel), list = ZoneData.PvP },
    }

    local sections = {}
    if isSearching then
        sections = allSections
    elseif activeCat == "dungeons" then
        sections = { allSections[3], allSections[4] }
    elseif activeCat == "pvp" then
        sections = { allSections[5] }
    else
        sections = { allSections[1], allSections[2] }
    end

    local container = panel.accordionContainer
    container.headers = container.headers or {}
    container.rows = container.rows or {}
    for _, h in ipairs(container.headers) do h:Hide() end
    for _, r in ipairs(container.rows) do r:Hide() end

    local sfWidth = 516
    local rawW = panel.scrollFrame:GetWidth()
    if rawW and rawW >= 250 then
        sfWidth = rawW - 8
    end
    panel.scrollChild:SetWidth(sfWidth)
    container:SetWidth(sfWidth)

    local playerFactionEn = UnitFactionGroup and UnitFactionGroup("player")
    local playerFactionDe = (playerFactionEn == "Alliance" and "Allianz") or (playerFactionEn == "Horde" and "Horde") or nil

    local yOffset = 0
    local headerIdx = 0
    local rowIdx = 0
    local firstVisibleEntry = nil
    local firstVisibleSecTitle = nil

    for _, sec in ipairs(sections) do
        local isCollapsed = self.accordionState[sec.key] and not isSearching
        local totalZonesInSec = #(sec.list or {})
        local filteredZones = {}

        for _, z in ipairs(sec.list or {}) do
            local isHostile = false
            if playerFactionDe and z.faction and (z.faction == "Allianz" or z.faction == "Horde") and z.faction ~= playerFactionDe then
                isHostile = true
            end

            local matchesSearch = true
            if isSearching then
                local locName = string.lower(self:GetLocalizedZoneName(z) or "")
                local rawName = string.lower(z.name or "")
                local locEntrance = string.lower(self:GetLocalizedLocation(z.location) or "")
                local rawEntrance = string.lower(z.location or "")
                local lvlRange = string.format("%d-%d", z.min or 0, z.max or 0)
                if not (string.find(locName, searchQuery, 1, true)
                    or string.find(rawName, searchQuery, 1, true)
                    or string.find(locEntrance, searchQuery, 1, true)
                    or string.find(rawEntrance, searchQuery, 1, true)
                    or string.find(lvlRange, searchQuery, 1, true)) then
                    matchesSearch = false
                end
            end

            if matchesSearch then
                if self.onlyFittingZones then
                    if not isHostile and pLevel >= z.min and pLevel <= z.max then
                        filteredZones[#filteredZones + 1] = z
                    end
                else
                    filteredZones[#filteredZones + 1] = z
                end
            end
        end

        if not isSearching or #filteredZones > 0 then
            headerIdx = headerIdx + 1
            local headerBtn = container.headers[headerIdx]
            if not headerBtn then
                headerBtn = CreateFrame("Button", nil, container, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                headerBtn:SetHeight(28)
                Utils.SetBackdrop(headerBtn, Media.Backdrops.Row, Colors.Element, Colors.Border)

                local hTitle = headerBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
                hTitle:SetPoint("LEFT", headerBtn, "LEFT", 10, 0)
                hTitle:SetJustifyH("LEFT")
                hTitle:SetWordWrap(false)
                headerBtn.Title = hTitle

                local hToggle = headerBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
                hToggle:SetPoint("RIGHT", headerBtn, "RIGHT", -10, 0)
                hToggle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
                headerBtn.ToggleIcon = hToggle

                local hCount = headerBtn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
                hCount:SetPoint("RIGHT", hToggle, "LEFT", -8, 0)
                hCount:SetTextColor(0.68, 0.68, 0.68, 1)
                hCount:SetWordWrap(false)
                headerBtn.CountText = hCount

                hTitle:SetPoint("RIGHT", hCount, "LEFT", -6, 0)

                headerBtn:SetScript("OnEnter", function(self)
                    Utils.SetBackgroundColor(self, Colors.ElementHover)
                    Utils.SetBorderColor(self, Colors.BorderLight)
                    self.Title:SetTextColor(1.0, 1.0, 1.0, 1)
                end)
                headerBtn:SetScript("OnLeave", function(self)
                    Utils.SetBackgroundColor(self, Colors.Element)
                    Utils.SetBorderColor(self, Colors.Border)
                    self.Title:SetTextColor(0.94, 0.94, 0.96, 1)
                end)

                container.headers[headerIdx] = headerBtn
            end

            Utils.SetBackdrop(headerBtn, Media.Backdrops.Row, Colors.Element, Colors.Border)
            headerBtn.Title:SetTextColor(0.94, 0.94, 0.96, 1)
            headerBtn.ToggleIcon:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)

            headerBtn:ClearAllPoints()
            headerBtn:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -yOffset)
            headerBtn:SetWidth(sfWidth)
            headerBtn.Title:SetText(sec.title)
            headerBtn.ToggleIcon:SetText(isCollapsed and "+" or "—")

            if self.onlyFittingZones or isSearching then
                headerBtn.CountText:SetText(string.format("%d / %d %s", #filteredZones, totalZonesInSec, sec.unit))
            else
                headerBtn.CountText:SetText(string.format("%d %s", totalZonesInSec, sec.unit))
            end

            headerBtn:SetScript("OnClick", function()
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                self.accordionState[sec.key] = not self.accordionState[sec.key]
                SaveState()
                self:RenderAccordion()
            end)

            headerBtn:Show()
            yOffset = yOffset + 32

            if not isCollapsed then
                if #filteredZones == 0 then
                    rowIdx = rowIdx + 1
                    local emptyRow = container.rows[rowIdx]
                    if not emptyRow then
                        emptyRow = CreateFrame("Button", nil, container)
                        emptyRow:SetHeight(24)
                        emptyRow.NameText = emptyRow:CreateFontString(nil, "OVERLAY", "GameFontDisable")
                        emptyRow.NameText:SetPoint("LEFT", emptyRow, "LEFT", 12, 0)
                        emptyRow.LevelText = emptyRow:CreateFontString(nil, "OVERLAY", "GameFontDisable")
                        emptyRow.LevelText:SetPoint("RIGHT", emptyRow, "RIGHT", -10, 0)
                        container.rows[rowIdx] = emptyRow
                    end
                    emptyRow:ClearAllPoints()
                    emptyRow:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -yOffset)
                    emptyRow:SetWidth(sfWidth)
                    emptyRow.NameText:SetText(sec.emptyText)
                    emptyRow.NameText:SetTextColor(0.55, 0.55, 0.55, 1)
                    emptyRow.LevelText:SetText("")
                    emptyRow:EnableMouse(false)
                    emptyRow:Show()
                    yOffset = yOffset + 26
                else
                    for _, zone in ipairs(filteredZones) do
                        if not firstVisibleEntry then
                            firstVisibleEntry = zone
                            firstVisibleSecTitle = sec.title
                        end
                        rowIdx = rowIdx + 1
                        local row = container.rows[rowIdx]
                        if not row then
                            row = CreateFrame("Button", nil, container)
                            row:SetHeight(24)
                            row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                            local hl = row:CreateTexture(nil, "BACKGROUND")
                            hl:SetAllPoints(row)
                            hl:SetColorTexture(1.0, 0.82, 0.0, 0.12)
                            hl:Hide()
                            row.Highlight = hl

                            local selBg = row:CreateTexture(nil, "BACKGROUND", nil, -1)
                            selBg:SetAllPoints(row)
                            selBg:SetColorTexture(1.0, 0.82, 0.0, 0.14)
                            selBg:Hide()
                            row.SelectedBg = selBg

                            local selBar = row:CreateTexture(nil, "ARTWORK")
                            selBar:SetSize(3, 20)
                            selBar:SetPoint("LEFT", row, "LEFT", 1, 0)
                            selBar:SetColorTexture(1.0, 0.82, 0.0, 0.95)
                            selBar:Hide()
                            row.SelectedBar = selBar

                            local zName = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
                            zName:SetPoint("LEFT", row, "LEFT", 10, 0)
                            zName:SetJustifyH("LEFT")
                            zName:SetWordWrap(false)
                            zName:SetShadowColor(0, 0, 0, 0.90)
                            zName:SetShadowOffset(1, -1)
                            row.NameText = zName

                            local zLvl = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
                            zLvl:SetPoint("RIGHT", row, "RIGHT", -8, 0)
                            zLvl:SetJustifyH("RIGHT")
                            zLvl:SetShadowColor(0, 0, 0, 0.90)
                            zLvl:SetShadowOffset(1, -1)
                            row.LevelText = zLvl

                            zName:SetPoint("RIGHT", zLvl, "LEFT", -8, 0)
                            container.rows[rowIdx] = row
                        end

                        row:EnableMouse(true)
                        row:ClearAllPoints()
                        row:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -yOffset)
                        row:SetWidth(sfWidth)

                        local isHostileFaction = false
                        if playerFactionDe and zone.faction and (zone.faction == "Allianz" or zone.faction == "Horde") and zone.faction ~= playerFactionDe then
                            isHostileFaction = true
                        end

                        local r, g, b = self:GetLevelStatusColor(zone.min, zone.max, pLevel, isHostileFaction)
                        local displayName = self:GetLocalizedZoneName(zone)
                        row.NameText:SetText(displayName)
                        row.NameText:SetTextColor(r, g, b, 1)

                        local lvlRangeStr = (zone.min == zone.max) and tostring(zone.min) or string.format("%d - %d", zone.min, zone.max)
                        if zone.nplayers then
                            if type(zone.nplayers) == "string" then
                                row.LevelText:SetText(string.format("|cffb5b5b5[%s]|r %s", zone.nplayers, lvlRangeStr))
                            else
                                row.LevelText:SetText(string.format("|cffb5b5b5[%d%s]|r %s", zone.nplayers, ZL.PLAYER_SUFFIX, lvlRangeStr))
                            end
                        else
                            row.LevelText:SetText(lvlRangeStr)
                        end
                        row.LevelText:SetTextColor(r, g, b, 1)

                        row.zoneEntry = zone
                        if row.Highlight then
                            row.Highlight:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.12)
                        end
                        if row.SelectedBg then
                            row.SelectedBg:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.14)
                        end
                        if row.SelectedBar then
                            row.SelectedBar:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.95)
                        end
                        local isSelected = (self.selectedEntry == zone)
                        if row.SelectedBg then
                            row.SelectedBg:SetShown(isSelected)
                        end
                        if row.SelectedBar then
                            row.SelectedBar:SetShown(isSelected)
                        end

                        row:SetScript("OnEnter", function(selfBtn)
                            if selfBtn.Highlight then selfBtn.Highlight:Show() end
                            ShowZoneEntryTooltip(selfBtn, zone, sec.title, isHostileFaction)
                        end)
                        row:SetScript("OnLeave", function(selfBtn)
                            if selfBtn.Highlight then selfBtn.Highlight:Hide() end
                            if GameTooltip then GameTooltip:Hide() end
                        end)
                        row:SetScript("OnClick", function(_, button)
                            LevelZones.selectedEntry = zone
                            LevelZones.selectedSecTitle = sec.title
                            for _, rBtn in ipairs(container.rows) do
                                local active = (rBtn:IsShown() and rBtn.zoneEntry == zone)
                                if rBtn.SelectedBg then rBtn.SelectedBg:SetShown(active) end
                                if rBtn.SelectedBar then rBtn.SelectedBar:SetShown(active) end
                            end
                            LevelZones:RenderSelectedZoneDetails(zone, sec.title)
                            if button == "RightButton" and zone.atlasMod and zone.atlasKey then
                                LevelZones:OpenInAtlasLoot(zone)
                            else
                                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                            end
                        end)

                        row:Show()
                        yOffset = yOffset + 24
                    end
                end
                yOffset = yOffset + 8
            end
        end
    end

    if isSearching and headerIdx == 0 then
        rowIdx = rowIdx + 1
        local noMatchRow = container.rows[rowIdx]
        if not noMatchRow then
            noMatchRow = CreateFrame("Button", nil, container)
            noMatchRow:SetHeight(28)
            noMatchRow.NameText = noMatchRow:CreateFontString(nil, "OVERLAY", "GameFontDisable")
            noMatchRow.NameText:SetPoint("LEFT", noMatchRow, "LEFT", 12, 0)
            noMatchRow.LevelText = noMatchRow:CreateFontString(nil, "OVERLAY", "GameFontDisable")
            noMatchRow.LevelText:SetPoint("RIGHT", noMatchRow, "RIGHT", -10, 0)
            container.rows[rowIdx] = noMatchRow
        end
        noMatchRow:ClearAllPoints()
        noMatchRow:SetPoint("TOPLEFT", container, "TOPLEFT", 0, -8)
        noMatchRow:SetWidth(sfWidth)
        noMatchRow.NameText:SetText(ZL.SEARCH_NO_MATCH)
        noMatchRow.NameText:SetTextColor(0.65, 0.60, 0.52, 1)
        noMatchRow.LevelText:SetText("")
        noMatchRow:EnableMouse(false)
        noMatchRow:Show()
        yOffset = 40
    end

    local totalHeight = math.max(100, yOffset + 12)
    container:SetHeight(totalHeight)
    panel.scrollChild:SetHeight(totalHeight)

    -- Update ScrollBar visibility & dynamic row width so scrollbar never overlaps headers
    local visibleH = panel.scrollFrame and panel.scrollFrame:GetHeight()
    if not visibleH or visibleH <= 10 then visibleH = 365 end
    local needsScroll = Utils.UpdateScrollBar(panel.scrollFrame, totalHeight, visibleH)
    local availW = (panel.scrollFrame and panel.scrollFrame:GetWidth()) or 0
    if availW <= 100 then availW = 504 end
    availW = math.floor(availW)
    local finalWidth = needsScroll and (availW - 12) or availW
    container:SetWidth(finalWidth)
    panel.scrollChild:SetWidth(finalWidth)
    for i = 1, headerIdx do
        if container.headers[i] then
            container.headers[i]:SetWidth(finalWidth)
        end
    end
    for i = 1, rowIdx do
        if container.rows[i] then
            container.rows[i]:SetWidth(finalWidth)
        end
    end

    -- Populate right detail panel with current selection or first visible entry
    if not self.selectedEntry and firstVisibleEntry then
        self.selectedEntry = firstVisibleEntry
        self.selectedSecTitle = firstVisibleSecTitle
        for _, rBtn in ipairs(container.rows) do
            local active = (rBtn:IsShown() and rBtn.zoneEntry == firstVisibleEntry)
            if rBtn.SelectedBg then rBtn.SelectedBg:SetShown(active) end
            if rBtn.SelectedBar then rBtn.SelectedBar:SetShown(active) end
        end
    end
    self:RenderSelectedZoneDetails(self.selectedEntry or firstVisibleEntry, self.selectedSecTitle or firstVisibleSecTitle)
end

-- =========================================================================
-- 8. Frame Construction (Left Main Panel + Right Detail Panel)
-- =========================================================================
local function SetUnderlyingRightPanelsHidden(isHidden)
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility(isHidden)
        return
    end
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end

    local widgets = {
        mainFrame.difficulty and mainFrame.difficulty.frame,
        mainFrame.boss and mainFrame.boss.frame,
        mainFrame.extra and mainFrame.extra.frame,
        mainFrame.__rightSearchRow,
        mainFrame.__rightSearchBar,
        mainFrame.__rightMiddleBar,
        mainFrame.__viewTabBar,
        mainFrame.contentFrame and mainFrame.contentFrame.searchBox,
        mainFrame.contentFrame and mainFrame.contentFrame.clasFilterButton,
    }
    for _, w in ipairs(widgets) do
        if w then
            if isHidden then
                w:SetAlpha(0)
            else
                w:SetAlpha(1)
            end
        end
    end
end

function LevelZones:Create()
    if self.leftMainPanel and self.rightDetailPanel then
        return self.leftMainPanel
    end

    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    LoadSavedState()

    -- ---------------------------------------------------------------------
    -- A. Left Main Panel (Inside contentFrame: Zonen / Instanzen / PvP Tabs, Filter, Search & Accordion)
    -- ---------------------------------------------------------------------
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_LevelZonesBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    leftPanel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    leftPanel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    leftPanel:SetFrameLevel(contentFrame:GetFrameLevel() + 22)
    leftPanel:EnableMouse(true)
    leftPanel:Hide()
    Utils.SetBackdrop(leftPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.leftMainPanel = leftPanel

    -- Top Control Box (82px height: Tabs + Dein Level / Checkbox + Search Bar)
    local zoneInfoBox = CreateFrame("Frame", nil, leftPanel)
    zoneInfoBox:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 10, -8)
    zoneInfoBox:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -10, -8)
    zoneInfoBox:SetHeight(82)
    leftPanel.zoneInfoBox = zoneInfoBox

    -- Row 1: Left-Aligned 3 Category Tabs (Zonen | Instanzen | PvP)
    leftPanel.tabButtons = {}
    local tabDefs = {
        { key = "zones",    label = ZL.TAB_ZONES },
        { key = "dungeons", label = ZL.TAB_DUNGEONS },
        { key = "pvp",      label = ZL.TAB_PVP },
    }
    local tabW = 136
    local tabH = 22
    local tabGap = 6

    for i, tab in ipairs(tabDefs) do
        local tBtn = CreateFrame("Button", nil, zoneInfoBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        tBtn:SetSize(tabW, tabH)
        local xOffset = (i - 1) * (tabW + tabGap)
        tBtn:SetPoint("TOPLEFT", zoneInfoBox, "TOPLEFT", xOffset, 0)

        Utils.SetBackdrop(tBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        local tText = tBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        tText:SetPoint("CENTER", tBtn, "CENTER", 0, 0)
        tText:SetWordWrap(false)
        tText:SetText(tab.label)
        tText:SetShadowColor(0, 0, 0, 0.95)
        tText:SetShadowOffset(1, -1)
        tBtn.Text = tText

        tBtn:SetScript("OnEnter", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                selfBtn.Text:SetTextColor(1.0, 1.0, 1.0, 1)
            end
        end)
        tBtn:SetScript("OnLeave", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBackgroundColor(selfBtn, Colors.Element)
                Utils.SetBorderColor(selfBtn, Colors.Border)
                selfBtn.Text:SetTextColor(0.75, 0.75, 0.78, 1)
            end
        end)
        tBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            LevelZones:SelectCategory(tab.key)
        end)

        leftPanel.tabButtons[tab.key] = tBtn
    end

    -- Row 2: Player Level on Left + "Nur passende Gebiete" Checkbox on Right
    local levelText = zoneInfoBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    levelText:SetPoint("TOPLEFT", zoneInfoBox, "TOPLEFT", 2, -34)
    levelText:SetTextColor(0.95, 0.95, 0.95, 1)
    levelText:SetShadowColor(0, 0, 0, 0.95)
    levelText:SetShadowOffset(1, -1)
    leftPanel.levelText = levelText

    local filterCheck = CreateFrame("CheckButton", "AtlasLootJournal_Prettier_ZoneFilterCheck", zoneInfoBox, "UICheckButtonTemplate")
    filterCheck:SetSize(20, 20)

    local checkLabel = _G[filterCheck:GetName() .. "Text"] or filterCheck:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    checkLabel:ClearAllPoints()
    checkLabel:SetPoint("LEFT", filterCheck, "RIGHT", 4, 0)
    checkLabel:SetFontObject("GameFontHighlightSmall")
    checkLabel:SetTextColor(0.90, 0.88, 0.82, 1)
    checkLabel:SetText(ZL.ONLY_FITTING_ZONES)
    checkLabel:SetShadowColor(0, 0, 0, 0.90)
    checkLabel:SetShadowOffset(1, -1)
    filterCheck.Text = checkLabel

    local labelW = checkLabel:GetStringWidth() or 125
    filterCheck:SetPoint("TOPRIGHT", zoneInfoBox, "TOPRIGHT", -(labelW + 8), -31)
    leftPanel.filterCheck = filterCheck

    local function ToggleFittingFilter()
        LevelZones.onlyFittingZones = not LevelZones.onlyFittingZones
        SaveState()
        if LevelZones.onlyFittingZones then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        else
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF or 857)
        end
        LevelZones:RenderAccordion()
    end

    filterCheck:SetScript("OnClick", ToggleFittingFilter)

    local labelBtn = CreateFrame("Button", nil, zoneInfoBox)
    labelBtn:SetPoint("TOPLEFT", checkLabel, "TOPLEFT", -2, 2)
    labelBtn:SetPoint("BOTTOMRIGHT", checkLabel, "BOTTOMRIGHT", 4, -2)
    labelBtn:SetScript("OnClick", ToggleFittingFilter)
    labelBtn:SetScript("OnEnter", function()
        if filterCheck:GetScript("OnEnter") then
            filterCheck:GetScript("OnEnter")(filterCheck)
        end
    end)
    labelBtn:SetScript("OnLeave", function()
        if filterCheck:GetScript("OnLeave") then
            filterCheck:GetScript("OnLeave")(filterCheck)
        end
    end)

    filterCheck:SetScript("OnEnter", function(selfBtn)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_TOPRIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(ZL.TOOLTIP_FILTER_TITLE, 1.0, 0.82, 0.0)
        GameTooltip:AddLine(ZL.TOOLTIP_FILTER_DESC, 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    filterCheck:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    -- Row 3: Quick Search Bar ("Zone oder Instanz suchen...")
    local searchBoxFrame = CreateFrame("Frame", nil, zoneInfoBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchBoxFrame:SetPoint("TOPLEFT", zoneInfoBox, "TOPLEFT", 0, -58)
    searchBoxFrame:SetPoint("TOPRIGHT", zoneInfoBox, "TOPRIGHT", 0, -58)
    searchBoxFrame:SetHeight(22)
    Utils.SetBackdrop(searchBoxFrame, Media.Backdrops.Small, Colors.SurfaceDark, Colors.Border)

    local searchIcon = searchBoxFrame:CreateTexture(nil, "ARTWORK")
    searchIcon:SetSize(13, 13)
    searchIcon:SetPoint("LEFT", searchBoxFrame, "LEFT", 6, 0)
    searchIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    searchIcon:SetVertexColor(0.72, 0.72, 0.75, 0.85)

    local searchEditBox = CreateFrame("EditBox", nil, searchBoxFrame)
    searchEditBox:SetAutoFocus(false)
    searchEditBox:SetFontObject("GameFontHighlightSmall")
    searchEditBox:SetPoint("TOPLEFT", searchBoxFrame, "TOPLEFT", 22, -2)
    searchEditBox:SetPoint("BOTTOMRIGHT", searchBoxFrame, "BOTTOMRIGHT", -22, 2)
    searchEditBox:SetMaxLetters(40)
    searchEditBox:SetTextInsets(2, 2, 0, 0)

    local searchPlaceholder = searchEditBox:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    searchPlaceholder:SetPoint("LEFT", searchEditBox, "LEFT", 2, 0)
    searchPlaceholder:SetText(ZL.ZONE_SEARCH_PLACEHOLDER)
    searchPlaceholder:SetTextColor(0.52, 0.54, 0.56, 0.85)
    leftPanel.searchPlaceholder = searchPlaceholder

    local clearBtn = CreateFrame("Button", nil, searchBoxFrame)
    clearBtn:SetSize(14, 14)
    clearBtn:SetPoint("RIGHT", searchBoxFrame, "RIGHT", -5, 0)
    local clearTex = clearBtn:CreateTexture(nil, "ARTWORK")
    clearTex:SetAllPoints()
    clearTex:SetTexture("Interface\\Common\\UI-Searchbox-Clear")
    clearTex:SetVertexColor(0.7, 0.7, 0.7, 0.8)
    clearBtn:Hide()

    clearBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        searchEditBox:SetText("")
        searchEditBox:ClearFocus()
    end)

    searchEditBox:SetScript("OnEditFocusGained", function()
        Utils.SetBorderColor(searchBoxFrame, Colors.AccentGold)
    end)
    searchEditBox:SetScript("OnEditFocusLost", function()
        Utils.SetBorderColor(searchBoxFrame, Colors.Border)
    end)
    searchEditBox:SetScript("OnEscapePressed", function(selfBox)
        selfBox:ClearFocus()
    end)
    searchEditBox:SetScript("OnEnterPressed", function(selfBox)
        selfBox:ClearFocus()
    end)
    searchEditBox:SetScript("OnTextChanged", function(selfBox)
        local text = selfBox:GetText() or ""
        local trimmed = text:match("^%s*(.-)%s*$") or ""
        LevelZones.searchQuery = trimmed
        if trimmed ~= "" then
            searchPlaceholder:Hide()
            clearBtn:Show()
        else
            searchPlaceholder:Show()
            clearBtn:Hide()
        end
        LevelZones:RenderAccordion()
    end)
    leftPanel.searchEditBox = searchEditBox

    -- ScrollFrame for Accordion
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_LevelZonesScroll", leftPanel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", zoneInfoBox, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -12, 8)
    leftPanel.scrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_LevelZonesScrollScrollBar"]
    if sb then
        scrollFrame.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(7)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(516, 100)
    scrollFrame:SetScrollChild(scrollChild)
    leftPanel.scrollChild = scrollChild

    local accordionContainer = CreateFrame("Frame", nil, scrollChild)
    accordionContainer:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, 0)
    accordionContainer:SetSize(516, 100)
    leftPanel.accordionContainer = accordionContainer

    -- ---------------------------------------------------------------------
    -- B. Right Detail & Quick-Action Panel (Covers Right Sidebar when LevelZones is active)
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_LevelZonesDetailPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPanel:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -22, -82)
    rightPanel:SetPoint("BOTTOM", contentFrame, "BOTTOM", 0, 0)
    rightPanel:SetWidth(320)
    rightPanel:SetFrameLevel(mainFrame:GetFrameLevel() + 25)
    rightPanel:EnableMouse(true)
    rightPanel:Hide()
    Utils.SetBackdrop(rightPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.rightDetailPanel = rightPanel

    -- Top Header Card inside Right Detail Panel
    local headerCard = CreateFrame("Frame", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerCard:SetPoint("TOPLEFT", rightPanel, "TOPLEFT", 8, -8)
    headerCard:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", -8, -8)
    headerCard:SetHeight(48)
    Utils.SetBackdrop(headerCard, Media.Backdrops.Row, Colors.Element, Colors.Border)
    rightPanel.headerCard = headerCard

    local icon = headerCard:CreateTexture(nil, "ARTWORK")
    icon:SetSize(32, 32)
    icon:SetPoint("LEFT", headerCard, "LEFT", 9, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    icon:SetTexture("Interface\\Icons\\INV_Misc_Map02")
    rightPanel.icon = icon
    rightPanel.iconBorder = Utils.ApplyIconBorder(icon, nil, 32)

    local rTitle = headerCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    rTitle:SetPoint("TOPLEFT", icon, "TOPRIGHT", 9, -1)
    rTitle:SetPoint("RIGHT", headerCard, "RIGHT", -8, 0)
    rTitle:SetJustifyH("LEFT")
    rTitle:SetWordWrap(false)
    rTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    rightPanel.title = rTitle

    local rSub = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    rSub:SetPoint("BOTTOMLEFT", icon, "BOTTOMRIGHT", 9, 1)
    rSub:SetPoint("RIGHT", headerCard, "RIGHT", -8, 0)
    rSub:SetJustifyH("LEFT")
    rSub:SetWordWrap(false)
    rSub:SetTextColor(0.75, 0.75, 0.78, 1.0)
    rightPanel.subTitle = rSub

    -- Info Metadata Text (Top of Right Detail Panel)
    local infoText = rightPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    infoText:SetPoint("TOPLEFT", headerCard, "BOTTOMLEFT", 4, -10)
    infoText:SetPoint("TOPRIGHT", headerCard, "BOTTOMRIGHT", -4, -10)
    infoText:SetJustifyH("LEFT")
    infoText:SetJustifyV("TOP")
    if infoText.SetSpacing then infoText:SetSpacing(3) end
    rightPanel.infoText = infoText

    -- Interactive Clickable Location / Entrance Link Row
    local locationLinkBtn = CreateFrame("Button", nil, rightPanel)
    locationLinkBtn:SetHeight(15)
    locationLinkBtn:SetPoint("TOPLEFT", infoText, "BOTTOMLEFT", 0, -3)
    locationLinkBtn:SetPoint("TOPRIGHT", infoText, "BOTTOMRIGHT", 0, -3)
    local locHl = locationLinkBtn:CreateTexture(nil, "BACKGROUND")
    locHl:SetAllPoints()
    locHl:SetColorTexture(0.20, 0.55, 0.85, 0.22)
    locHl:Hide()
    locationLinkBtn.hl = locHl
    local locText = locationLinkBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    locText:SetPoint("LEFT", locationLinkBtn, "LEFT", 0, 0)
    locText:SetPoint("RIGHT", locationLinkBtn, "RIGHT", 0, 0)
    locText:SetJustifyH("LEFT")
    locText:SetWordWrap(false)
    locationLinkBtn.text = locText
    locationLinkBtn:Hide()
    locationLinkBtn:SetScript("OnEnter", function(selfBtn)
        selfBtn.hl:Show()
        if selfBtn.hoverText then
            selfBtn.text:SetText(selfBtn.hoverText)
        end
        if GameTooltip and selfBtn.targetZone then
            GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(selfBtn.ttTitle or ZL.LOCATION_ENTRANCE, 1.0, 0.82, 0.0)
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(ZL.CLICK_LOCATION_MAP_HINT or "|cff00ff00Left-Click:|r Mark location / entrance on World Map", 0.90, 0.90, 0.90, true)
            GameTooltip:Show()
        end
    end)
    locationLinkBtn:SetScript("OnLeave", function(selfBtn)
        selfBtn.hl:Hide()
        if selfBtn.normalText then
            selfBtn.text:SetText(selfBtn.normalText)
        end
        if GameTooltip then GameTooltip:Hide() end
    end)
    locationLinkBtn:SetScript("OnClick", function(selfBtn)
        if selfBtn.targetZone then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            LevelZones:ShowZoneOnWorldMap(selfBtn.targetZone)
        end
    end)
    rightPanel.locationLinkBtn = locationLinkBtn

    -- Interactive Clickable Available Quests Link Row
    local questsLinkBtn = CreateFrame("Button", nil, rightPanel)
    questsLinkBtn:SetHeight(15)
    questsLinkBtn:SetPoint("TOPLEFT", locationLinkBtn, "BOTTOMLEFT", 0, -3)
    questsLinkBtn:SetPoint("TOPRIGHT", locationLinkBtn, "BOTTOMRIGHT", 0, -3)
    local qHl = questsLinkBtn:CreateTexture(nil, "BACKGROUND")
    qHl:SetAllPoints()
    qHl:SetColorTexture(0.25, 0.65, 0.95, 0.22)
    qHl:Hide()
    questsLinkBtn.hl = qHl
    local qText = questsLinkBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    qText:SetPoint("LEFT", questsLinkBtn, "LEFT", 0, 0)
    qText:SetPoint("RIGHT", questsLinkBtn, "RIGHT", 0, 0)
    qText:SetJustifyH("LEFT")
    qText:SetWordWrap(false)
    questsLinkBtn.text = qText
    questsLinkBtn:Hide()
    questsLinkBtn:SetScript("OnEnter", function(selfBtn)
        selfBtn.hl:Show()
        if selfBtn.hoverText then
            selfBtn.text:SetText(selfBtn.hoverText)
        end
        if GameTooltip and selfBtn.targetZone then
            GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
            GameTooltip:ClearLines()
            local qHeader = (selfBtn.zoneTitle or "") .. " — " .. ((Prettier.L and Prettier.L.Quests) or "Quests")
            GameTooltip:AddLine(qHeader, 1.0, 0.82, 0.0)
            local baseQ = string.format(ZL.DUNGEON_QUESTS_FMT, selfBtn.qTotal or 0)
            local progSummary = string.format(ZL.QUESTS_PROGRESS_FMT or "%s (%d/%d completed)", baseQ, selfBtn.qDone or 0, selfBtn.qTotal or 0)
            GameTooltip:AddLine(progSummary, 0.30, 0.88, 1.0)
            if selfBtn.qInLog and selfBtn.qInLog > 0 then
                GameTooltip:AddLine(string.format(ZL.QUESTS_IN_LOG_FMT or "%d in Quest Log", selfBtn.qInLog), 1.0, 0.82, 0.0)
            end
            if selfBtn.qList and #selfBtn.qList > 0 then
                GameTooltip:AddLine(" ")
                local QuestData = Prettier.QuestData
                local maxShow = math.min(#selfBtn.qList, 15)
                for i = 1, maxShow do
                    local q = selfBtn.qList[i]
                    if q then
                        local qName = (QuestData and QuestData.GetQuestField and QuestData:GetQuestField(q.id, "name", q.name)) or q.name or ("Quest #" .. tostring(q.id))
                        local qLvl = q.level and string.format("[%d] ", q.level) or ""
                        local isDone = QuestData and QuestData.IsQuestCompleted and QuestData:IsQuestCompleted(q.id)
                        local isInLog = not isDone and QuestData and QuestData.IsQuestInLog and QuestData:IsQuestInLog(q.id)
                        if isDone then
                            GameTooltip:AddLine("|TInterface\\RAIDFRAME\\ReadyCheck-Ready:12:12:0:0|t |cff47f247" .. qLvl .. qName .. "|r")
                        elseif isInLog then
                            GameTooltip:AddLine("|TInterface\\GossipFrame\\ActiveQuestIcon:12:12:0:0|t |cff00ccff" .. qLvl .. qName .. "|r")
                        else
                            GameTooltip:AddLine("|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t |cffffd100" .. qLvl .. qName .. "|r")
                        end
                    end
                end
            end
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(ZL.CLICK_QUESTS_TAB_HINT or "|cff00ff00Left-Click:|r Open instance & switch to the 'Quests' tab", 0.90, 0.90, 0.90, true)
            GameTooltip:Show()
        end
    end)
    questsLinkBtn:SetScript("OnLeave", function(selfBtn)
        selfBtn.hl:Hide()
        if selfBtn.normalText then
            selfBtn.text:SetText(selfBtn.normalText)
        end
        if GameTooltip then GameTooltip:Hide() end
    end)
    questsLinkBtn:SetScript("OnClick", function(selfBtn)
        if selfBtn.targetZone then
            LevelZones:OpenInAtlasLoot(selfBtn.targetZone, true)
        end
    end)
    rightPanel.questsLinkBtn = questsLinkBtn

    -- Optional Attunement / Key Line below Quests Link
    local attunementText = rightPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    attunementText:SetPoint("TOPLEFT", questsLinkBtn, "BOTTOMLEFT", 0, -3)
    attunementText:SetPoint("TOPRIGHT", questsLinkBtn, "BOTTOMRIGHT", 0, -3)
    attunementText:SetJustifyH("LEFT")
    attunementText:Hide()
    rightPanel.attunementText = attunementText

    -- Subtle Gold Divider between Metadata and Scrollable Lore Area
    local loreDivider = rightPanel:CreateTexture(nil, "ARTWORK")
    loreDivider:SetHeight(1)
    loreDivider:SetPoint("TOPLEFT", infoText, "BOTTOMLEFT", 0, -8)
    loreDivider:SetPoint("TOPRIGHT", infoText, "BOTTOMRIGHT", 0, -8)
    loreDivider:SetColorTexture(0.65, 0.52, 0.22, 0.45)
    rightPanel.loreDivider = loreDivider

    -- Lore Header Row with Title on Left and Spoken Play Button on Right
    local loreHeaderRow = CreateFrame("Frame", nil, rightPanel)
    loreHeaderRow:SetHeight(24)
    loreHeaderRow:SetPoint("TOPLEFT", loreDivider, "BOTTOMLEFT", 0, -4)
    loreHeaderRow:SetPoint("TOPRIGHT", loreDivider, "BOTTOMRIGHT", 0, -4)
    rightPanel.loreHeaderRow = loreHeaderRow

    local loreHeaderTitle = loreHeaderRow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    loreHeaderTitle:SetPoint("LEFT", loreHeaderRow, "LEFT", 0, 0)
    loreHeaderTitle:SetJustifyH("LEFT")
    loreHeaderTitle:SetText("|cffffd100" .. ZL.DETAIL_LORE_HEADER .. "|r")
    rightPanel.loreHeaderTitle = loreHeaderTitle

    if _G.Spoken and _G.Spoken.CreateRoundButton then
        local spokenPlayBtn = _G.Spoken:CreateRoundButton(loreHeaderRow, "play")
        spokenPlayBtn:SetPoint("RIGHT", loreHeaderRow, "RIGHT", -2, 0)
        spokenPlayBtn:Hide()
        spokenPlayBtn:SetScript("OnClick", function(selfBtn)
            LevelZones:OnSpokenPlayButtonClick(selfBtn)
        end)
        spokenPlayBtn:SetScript("OnEnter", function(selfBtn)
            LevelZones:OnSpokenPlayButtonEnter(selfBtn)
        end)
        spokenPlayBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        rightPanel.spokenPlayBtn = spokenPlayBtn
    else
        local fallbackBtn = CreateFrame("Button", nil, loreHeaderRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        fallbackBtn:SetSize(22, 22)
        fallbackBtn:SetPoint("RIGHT", loreHeaderRow, "RIGHT", -2, 0)
        Utils.SetBackdrop(fallbackBtn, Media.Backdrops.Row, { 0.14, 0.11, 0.08, 0.95 }, { 0.72, 0.55, 0.25, 0.90 })
        local fbIcon = fallbackBtn:CreateTexture(nil, "ARTWORK")
        fbIcon:SetSize(12, 12)
        fbIcon:SetPoint("CENTER", 1, 0)
        fbIcon:SetTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
        fallbackBtn.icon = fbIcon
        function fallbackBtn:UpdateFallbackVisual(state)
            if state == "stop" then
                self.icon:SetTexture("Interface\\TimeManager\\PauseButton")
                Utils.SetBorderColor(self, { 0.35, 0.90, 0.45, 1.0 })
            else
                self.icon:SetTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
                Utils.SetBorderColor(self, { 0.72, 0.55, 0.25, 0.90 })
            end
        end
        fallbackBtn:Hide()
        fallbackBtn:SetScript("OnClick", function(selfBtn)
            LevelZones:OnSpokenPlayButtonClick(selfBtn)
        end)
        fallbackBtn:SetScript("OnEnter", function(selfBtn)
            LevelZones:OnSpokenPlayButtonEnter(selfBtn)
        end)
        fallbackBtn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        rightPanel.fallbackSpokenBtn = fallbackBtn
    end

    -- Scrollable Lore & Bosses Container
    local loreScrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_LevelZonesLoreScroll", rightPanel, "UIPanelScrollFrameTemplate")
    loreScrollFrame:SetPoint("TOPLEFT", loreHeaderRow, "BOTTOMLEFT", 0, -4)
    loreScrollFrame:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 40)
    rightPanel.loreScrollFrame = loreScrollFrame

    local loreSb = loreScrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_LevelZonesLoreScrollScrollBar"]
    if loreSb then
        loreScrollFrame.ScrollBar = loreSb
        loreSb.__prettierCustomAnchors = true
        loreSb:ClearAllPoints()
        loreSb:SetPoint("TOPRIGHT", loreScrollFrame, "TOPRIGHT", 0, 0)
        loreSb:SetPoint("BOTTOMRIGHT", loreScrollFrame, "BOTTOMRIGHT", 0, 0)
        loreSb:SetWidth(7)
        Utils.SkinScrollBar(loreSb)
    end

    local loreScrollChild = CreateFrame("Frame", nil, loreScrollFrame)
    loreScrollChild:SetSize(282, 120)
    loreScrollFrame:SetScrollChild(loreScrollChild)
    rightPanel.loreScrollChild = loreScrollChild

    local loreText = loreScrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    loreText:SetPoint("TOPLEFT", loreScrollChild, "TOPLEFT", 0, 0)
    loreText:SetWidth(280)
    loreText:SetJustifyH("LEFT")
    loreText:SetJustifyV("TOP")
    if loreText.SetSpacing then loreText:SetSpacing(3) end
    rightPanel.loreText = loreText

    -- Bottom Action Button 1: Show on World Map
    local mapBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapBtn:SetSize(148, 26)
    mapBtn:SetPoint("BOTTOMLEFT", rightPanel, "BOTTOMLEFT", 8, 8)
    Utils.SetBackdrop(mapBtn, Media.Backdrops.Row, { 0.14, 0.19, 0.14, 0.98 }, { 0.30, 0.65, 0.35, 0.95 })
    local mapLbl = mapBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    mapLbl:SetPoint("CENTER", 0, 0)
    mapLbl:SetText("|TInterface\\WorldMap\\UI-World-Icon:12:12:0:0|t " .. ZL.DETAIL_SHOW_MAP_BTN)
    mapLbl:SetTextColor(0.45, 1.0, 0.55, 1.0)
    rightPanel.mapLbl = mapLbl
    mapBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, { 0.20, 0.30, 0.20, 1.0 })
        Utils.SetBorderColor(selfBtn, { 0.45, 0.90, 0.50, 1.0 })
    end)
    mapBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, { 0.14, 0.19, 0.14, 0.98 })
        Utils.SetBorderColor(selfBtn, { 0.30, 0.65, 0.35, 0.95 })
    end)
    mapBtn:SetScript("OnClick", function(selfBtn)
        if selfBtn.targetZone then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            LevelZones:ShowZoneOnWorldMap(selfBtn.targetZone)
        end
    end)
    rightPanel.mapBtn = mapBtn

    -- Bottom Action Button 2: Open Loot & Bosses in AtlasLoot
    local lootBtn = CreateFrame("Button", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    lootBtn:SetSize(148, 26)
    lootBtn:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 8)
    Utils.SetBackdrop(lootBtn, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
    local lootLbl = lootBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    lootLbl:SetPoint("CENTER", 0, 0)
    lootLbl:SetText("|TInterface\\Icons\\INV_Misc_Head_Dragon_01:12:12:0:0:64:64:5:59:5:59|t " .. ZL.DETAIL_OPEN_LOOT_BTN)
    lootLbl:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    rightPanel.lootLbl = lootLbl
    lootBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        Utils.SetBorderColor(selfBtn, Colors.BorderLight)
    end)
    lootBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementActive)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
    end)
    lootBtn:SetScript("OnClick", function(selfBtn)
        if selfBtn.targetZone then
            LevelZones:OpenInAtlasLoot(selfBtn.targetZone)
        end
    end)
    rightPanel.lootBtn = lootBtn

    -- Auto-refresh on PLAYER_LEVEL_UP and QUEST_LOG_UPDATE
    if not self.eventFrame then
        local ef = CreateFrame("Frame")
        ef:RegisterEvent("PLAYER_LEVEL_UP")
        ef:RegisterEvent("QUEST_LOG_UPDATE")
        ef:SetScript("OnEvent", function(_, event)
            if LevelZones:IsShown() then
                if event == "QUEST_LOG_UPDATE" and LevelZones.selectedZone then
                    LevelZones:RenderSelectedZoneDetails(LevelZones.selectedZone, LevelZones.selectedSecTitle)
                else
                    LevelZones:RenderAccordion()
                end
            end
        end)
        self.eventFrame = ef
    end

    leftPanel.Refresh = function() LevelZones:RenderAccordion() end
    leftPanel.Clear = function() end
    return leftPanel
end

-- =========================================================================
-- 9. Show / Hide / IsShown Public API
-- =========================================================================
function LevelZones:SelectCategory(catKey)
    if catKey ~= "zones" and catKey ~= "dungeons" and catKey ~= "pvp" then return end
    self.selectedCategory = catKey
    self.selectedEntry = nil
    SaveState()
    if self:IsShown() then
        self:RenderAccordion()
    end
    if Prettier.SyncLevelZonesSubDropDown then
        Prettier:SyncLevelZonesSubDropDown(catKey)
    end
end

function LevelZones:Show(optionalCategory)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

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
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:Hide()
    end
    if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
        Prettier.QuestFrame:Hide()
    end

    local leftPanel = self:Create()
    if not leftPanel or not self.rightDetailPanel then return end

    if optionalCategory and (optionalCategory == "zones" or optionalCategory == "dungeons" or optionalCategory == "pvp") then
        self.selectedCategory = optionalCategory
        SaveState()
    end

    if AtlasLoot.GUI.HideContentFrame then
        AtlasLoot.GUI:HideContentFrame()
    end

    leftPanel:Show()
    self.rightDetailPanel:Show()
    contentFrame.shownFrame = leftPanel
    SetUnderlyingRightPanelsHidden(true)

    if contentFrame and contentFrame.title then
        if not self.savedBossTitle then
            self.savedBossTitle = contentFrame.title:GetText()
        end
        contentFrame.title:SetText(self:GetHeaderTitle())
    end

    self:RenderAccordion()
    if Prettier.SyncLevelZonesSubDropDown then
        Prettier:SyncLevelZonesSubDropDown(self.selectedCategory)
    end
end

function LevelZones:Hide()
    if not self:IsShown() then return end
    if self.leftMainPanel then
        self.leftMainPanel:Hide()
    end
    if self.rightDetailPanel then
        self.rightDetailPanel:Hide()
    end
    SetUnderlyingRightPanelsHidden(false)

    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if contentFrame and contentFrame.shownFrame == self.leftMainPanel then
        contentFrame.shownFrame = nil
    end
    if self.savedBossTitle and contentFrame and contentFrame.title then
        contentFrame.title:SetText(self.savedBossTitle)
    end
    self.savedBossTitle = nil

    if AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.ItemFrame then
        AtlasLoot.GUI.ItemFrame:Show(true)
    end
end

function LevelZones:IsShown()
    return self.leftMainPanel and self.leftMainPanel:IsShown() or false
end

function LevelZones:GetHeaderTitle()
    return (ZL.HEADER_LEVELZONES_TITLE or "Leveling Zones") .. "  |cff888888—  " .. (ZL.HEADER_LEVELZONES_SUBTITLE or "") .. "|r"
end

function LevelZones:RefreshLocale()
    self:ApplyLocale()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    local lp = self.leftMainPanel
    if lp.tabButtons then
        if lp.tabButtons.zones and lp.tabButtons.zones.Text then lp.tabButtons.zones.Text:SetText(ZL.TAB_ZONES) end
        if lp.tabButtons.dungeons and lp.tabButtons.dungeons.Text then lp.tabButtons.dungeons.Text:SetText(ZL.TAB_DUNGEONS) end
        if lp.tabButtons.pvp and lp.tabButtons.pvp.Text then lp.tabButtons.pvp.Text:SetText(ZL.TAB_PVP) end
    end
    if lp.filterCheck and lp.filterCheck.Text then
        lp.filterCheck.Text:SetText(ZL.ONLY_FITTING_ZONES)
        local labelW = lp.filterCheck.Text:GetStringWidth() or 125
        lp.filterCheck:ClearAllPoints()
        lp.filterCheck:SetPoint("TOPRIGHT", lp.zoneInfoBox, "TOPRIGHT", -(labelW + 8), -31)
    end
    if lp.searchPlaceholder then
        lp.searchPlaceholder:SetText(ZL.ZONE_SEARCH_PLACEHOLDER)
    end
    local rp = self.rightDetailPanel
    if rp.mapLbl then
        rp.mapLbl:SetText("|TInterface\\WorldMap\\UI-World-Icon:12:12:0:0|t " .. ZL.DETAIL_SHOW_MAP_BTN)
    end
    if rp.lootLbl then
        rp.lootLbl:SetText("|TInterface\\Icons\\INV_Misc_Head_Dragon_01:12:12:0:0:64:64:5:59:5:59|t " .. ZL.DETAIL_OPEN_LOOT_BTN)
    end
    if self:IsShown() then
        local AtlasLoot = _G.AtlasLootJournal
        local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
        if contentFrame and contentFrame.title then
            contentFrame.title:SetText(self:GetHeaderTitle())
        end
        self:RenderAccordion()
    end
end

function LevelZones:RefreshTheme()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    self:UpdateCategoryTabButtons()
    if self.leftMainPanel.scrollFrame and self.leftMainPanel.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.leftMainPanel.scrollFrame.ScrollBar)
    end
    if self.rightDetailPanel.loreScrollFrame and self.rightDetailPanel.loreScrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.rightDetailPanel.loreScrollFrame.ScrollBar)
    end
    if self:IsShown() then
        self:RenderAccordion()
    end
end

function Prettier:SkinLevelZones()
    if Prettier.LevelZones then
        Prettier.LevelZones:Create()
        Prettier.LevelZones:RefreshTheme()
    end
end
