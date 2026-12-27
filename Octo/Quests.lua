-- ----------------------------------------------------------------------------
-- Quêtes d'instance propres à OctoWoW (https://octowow.st/db/)
-- ----------------------------------------------------------------------------
local addonName, Prettier = ...
local QuestData = Prettier.QuestData
if not QuestData then return end

local function Add(key, list)
	local t = QuestData.INSTANCE_QUESTS[key]
	if not t then
		t = {}
		QuestData.INSTANCE_QUESTS[key] = t
	end
	for i = 1, #list do t[#t + 1] = list[i] end
end

Add("BlackfathomDeeps", {
		{
			id = 80740, name = "They Took Our Dragon!", faction = "Both", level = 20, requires = 20,
			xp = 2450,
			objective = "Retrive the Dragon Firework from Lorgus Jett in Blackfathom Deeps and return to the Lunar Festival Vendor, in Mooglade.",
			pickup = "Mysterious Red Envelope",
			turnin = "Lunar Festival Vendor, Moonglade (36.6, 58.1)",
			rewardSummary = "",
			note = "Repeatable quest.",
			turninMap = { label = "Lunar Festival Vendor — Moonglade", mapID = 1450, targetName = "Lunar Festival Vendor", x = 0.3655, y = 0.5811 },
			startItem = { 91793, "Mysterious Red Envelope", 1, "" },
			rewardItems = { { 91792, "Tome of Disguise: Tiny Celestial Dragon", 1 } },
		},
		{
			id = 41812, name = "The Moonshrine Ruins", faction = "Both", level = 26, requires = 18,
			xp = 2450,
			objective = "Traverse into the depths of Blackfathom Deeps and recover a 'Seed of Bloom' from within the Moonshrine Ruins. Once acquired, return to Aelennia Starbloom east of The Zoram Strand in Ashenvale.",
			pickup = "Aelennia Starbloom, Ashenvale (17.3, 26.0)",
			turnin = "Aelennia Starbloom, Ashenvale (17.3, 26.0)",
			rewardSummary = "",
			startMap = { label = "Aelennia Starbloom — Ashenvale", mapID = 1440, targetName = "Aelennia Starbloom", x = 0.1727, y = 0.2599 },
			rewardItems = { { 41919, "Starbloom Ring", 2 } },
		},
})

Add("BlackrockDepths", {
		{
			id = 41362, name = "To Cut A Heart", faction = "Both", level = 50, requires = 50,
			xp = 4750,
			objective = "Bring Lokthos Darkbargainer the needed materials. He waits in the Grim Guzzler in the Blackrock Depths. [Heart of Fire (6) ; Enchanted Gemstone Oil ; Dense Gritted Paper (2)]",
			pickup = "Lokhtos Darkbargainer, inside Blackrock Depths",
			turnin = "Lokhtos Darkbargainer, inside Blackrock Depths",
			rewardSummary = "",
			rewardItems = { { 61818, "Gorgeous Mountain Gemstone", 3 }, { 70209, "Plans: Gorgeous Mountain Gemstone", 3 } },
		},
		{
			id = 40467, name = "The Arcane Golem Core", faction = "Both", level = 55, requires = 45,
			xp = 5850,
			objective = "Find, and collect an Arcane Golem Core from Golem Lord Argelmach in Blackrock Depths and return to Radgan Deepblaze at Blackrock Pass in Burning Steppes.",
			pickup = "Radgan Deepblaze, Burning Steppes (76.1, 67.6)",
			turnin = "Radgan Deepblaze, Burning Steppes (76.1, 67.6)",
			rewardSummary = "",
			startMap = { label = "Radgan Deepblaze — Burning Steppes", mapID = 1428, targetName = "Radgan Deepblaze", x = 0.7607, y = 0.6761 },
			rewardItems = { { 60672, "Energized Golem Core", 2 } },
		},
		{
			id = 40748, name = "Winter Veil Brew", faction = "Both", level = 55, requires = 45,
			xp = 5600,
			objective = "Recover the Winter Veil Keg in the caverns of Blackrock Depths for Bomarn Fireaxe at Winter Veil Vale.",
			pickup = "Bomarn Fireaxe, Winter Veil Vale",
			turnin = "Bomarn Fireaxe, Winter Veil Vale",
			rewardSummary = "",
			rewardItems = { { 60983, "Winter Veil Brew", 2 }, { 51255, "Toy Train Set", 2 } },
		},
		{
			id = 40464, name = "Senatorial Revenge", faction = "Both", level = 56, requires = 45,
			xp = 6550,
			objective = "Slay 25 Shadowforge Senators deep within the Blackrock Depths for Orvak Sternrock at the Blackrock Pass in Burning Steppes.",
			pickup = "Orvak Sternrock, Burning Steppes (75.9, 68.2)",
			turnin = "Orvak Sternrock, Burning Steppes (75.9, 68.2)",
			rewardSummary = "",
			startMap = { label = "Orvak Sternrock — Burning Steppes", mapID = 1428, targetName = "Orvak Sternrock", x = 0.7594, y = 0.6817 },
			rewardItems = { { 60668, "Badge of Shadowforge", 2 } },
		},
		{
			id = 40239, name = "The Will of Lorthiras", faction = "Both", level = 58, requires = 55,
			xp = 8250,
			objective = "Gather a Rage Talon Charm from Upper Blackrock Spire, Gordok Beads from Dire Maul, and a Doomforge Rod from Blackrock Depths for Lorthiras in Shadowbreak Ravine.",
			pickup = "Lorthiras, Desolace (80.9, 76.6)",
			turnin = "Lorthiras, Desolace (80.9, 76.6)",
			rewardSummary = "",
			startMap = { label = "Lorthiras — Desolace", mapID = 1443, targetName = "Lorthiras", x = 0.8095, y = 0.7662 },
		},
		{
			id = 40757, name = "Operation Help Jabbey", faction = "Both", level = 58, requires = 50,
			xp = 5300,
			objective = "Venture into Blackrock Depths, and recover the 'Extremely Potent Snuff' from Darneg Darkbeard near the Domicile, for Jabbey at Steamwheedle Port in Tanaris.",
			pickup = "Jabbey, Tanaris (67.0, 22.0)",
			turnin = "Jabbey, Tanaris (67.0, 22.0)",
			rewardSummary = "",
			startMap = { label = "Jabbey — Tanaris", mapID = 1446, targetName = "Jabbey", x = 0.67, y = 0.2198 },
		},
		{
			id = 40920, name = "Beckoned by the Hateful Depths", faction = "Both", level = 60, requires = 55,
			objective = "Acquire a Hammer of Hate, and a Hammer of the Depths and bring them to the Mysterious Mailbox.",
			pickup = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			turnin = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			rewardSummary = "",
			startMap = { label = "Mysterious Mailbox — Deadwind Pass", mapID = 1430, x = 0.5615, y = 0.7982 },
		},
		{
			id = 41126, name = "Favor Amongst the Brotherhood, Dark Iron Bar", faction = "Both", level = 60, requires = 60,
			objective = "Bring a Dark Iron Bar to Lokhtos Darkbargainer in the Grim Guzzler.",
			pickup = "Lokhtos Darkbargainer, inside Blackrock Depths",
			turnin = "Lokhtos Darkbargainer, inside Blackrock Depths",
			rewardSummary = "Thorium Brotherhood +40",
			note = "Repeatable quest.",
		},
		{
			id = 41319, name = "Mastercrafted Diamond Bangles", faction = "Both", level = 60, requires = 50,
			xp = 5750,
			objective = "Fanzy Sparkspring at Steamwheedle Port requires Blood of the Mountain and the Dark Iron Prospecting Lens from Fineous Darkvire for creation. [Blood of the Mountain (3)]",
			pickup = "Fanzy Sparkspring, Tanaris (67.2, 22.5)",
			turnin = "Fanzy Sparkspring, Tanaris (67.2, 22.5)",
			rewardSummary = "",
			startMap = { label = "Fanzy Sparkspring — Tanaris", mapID = 1446, targetName = "Fanzy Sparkspring", x = 0.6715, y = 0.2246 },
			rewardItems = { { 70223, "Plans: Mastercrafted Diamond Bangles", 4 } },
		},
		{
			id = 80401, name = "To Build a Pounder", faction = "Both", level = 60, requires = 30,
			objective = "Acquire Thorium Tuned Servo from the Scarlet Monastery's Armory, obtain the Perfect Golem Core in the Blackrocks Depths from Golem Lord Argelmach, find the Adamantite Rod in Stratholme. Return to Oglethorpe Obnoticus.",
			pickup = "Oglethorpe Obnoticus, Stranglethorn Vale (28.4, 76.3)",
			turnin = "Oglethorpe Obnoticus, Stranglethorn Vale (28.4, 76.3)",
			rewardSummary = "",
			startMap = { label = "Oglethorpe Obnoticus — Stranglethorn Vale", mapID = 1434, targetName = "Oglethorpe Obnoticus", x = 0.2836, y = 0.7635 },
			rewardChoice = true, rewardItems = { { 81253, "Reinforced Red Pounder", 3 }, { 81252, "Reinforced Green Pounder", 3 }, { 81251, "Reinforced Blue Pounder", 3 }, { 81250, "Reinforced Black Pounder", 3 } },
		},
})

Add("BlackwingLair", {
		{
			id = 40828, name = "The Key to Karazhan IX", faction = "Both", level = 60, requires = 58,
			xp = 12150,
			objective = "Find \"Treatise on Magical Locks and Keys\" and bring it back to Vandol. It is rumored to be kept in Blackwing Lair.",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 41067, name = "Scythe of the Goddess", faction = "Both", level = 60, requires = 60,
			xp = 9550,
			objective = "Retrieve a copy of \"Vorgendor: Myths from the Blood Dimension\" from Lord Victor Nefarius. [Burnt Copy of \"Vorgendor\" ; The Scythe of Elune]",
			pickup = "Arch Druid Dreamwind, Hyjal",
			turnin = "Arch Druid Dreamwind, Hyjal",
			rewardSummary = "",
		},
})

Add("CrescentGrove", {
		{
			id = 40089, name = "The Rampant Groveweald", faction = "Both", level = 33, requires = 32,
			xp = 2750,
			objective = "Venture into the Crescent Grove and collect 8 Groveweald Badges from the furbolgs inside for Grol the Exile.",
			pickup = "Grol the Exile, Ashenvale (56.1, 59.2)",
			turnin = "Grol the Exile, Ashenvale (56.1, 59.2)",
			rewardSummary = "",
			startMap = { label = "Grol the Exile — Ashenvale", mapID = 1440, targetName = "Grol the Exile", x = 0.5608, y = 0.5924 },
		},
		{
			id = 40326, name = "Kalanar's Mallet", faction = "Alliance", level = 33, requires = 32,
			xp = 2450,
			objective = "Travel to the Crescent Grove and find the burned down home of Kalanar Brightshine. Then retrieve Kalanar's Mallet and return it to him in Astranaar.",
			pickup = "Kalanar Brightshine, Ashenvale (35.9, 51.6)",
			turnin = "Kalanar Brightshine, Ashenvale (35.9, 51.6)",
			rewardSummary = "Darnassus +150",
			startMap = { label = "Kalanar Brightshine — Ashenvale", mapID = 1440, targetName = "Kalanar Brightshine", x = 0.3591, y = 0.5164 },
		},
		{
			id = 40090, name = "The Unwise Elders", faction = "Both", level = 34, requires = 32,
			xp = 2750,
			objective = "Bring the paws of Elder 'One Eye' and Elder Blackmaw from within the Crescent Grove to Grol the Exile. [Paw of Elder 'One Eye' ; Paw of Elder Blackmaw]",
			pickup = "Grol the Exile, Ashenvale (56.1, 59.2)",
			turnin = "Grol the Exile, Ashenvale (56.1, 59.2)",
			rewardSummary = "",
			startMap = { label = "Grol the Exile — Ashenvale", mapID = 1440, targetName = "Grol the Exile", x = 0.5608, y = 0.5924 },
			rewardItems = { { 60179, "Grol's Band", 3 } },
		},
		{
			id = 41274, name = "Testaments Of True Love", faction = "Both", level = 36, requires = 30,
			xp = 4200,
			objective = "Retrieve mementos of love from all around Azeroth and bring them to Kwee Q. Peddlefeet. [Whitemane's Bracelet of Friendship ; Mordresh's Tempered Groove ; A'lathea's Vow To Elune ; Ladimore's Wedding Ring]",
			pickup = "Kwee Q. Peddlefeet, Silverpine Forest (74.3, 13.2)",
			turnin = "Kwee Q. Peddlefeet, Silverpine Forest (74.3, 13.2)",
			rewardSummary = "",
			startMap = { label = "Kwee Q. Peddlefeet — Silverpine Forest", mapID = 1421, targetName = "Kwee Q. Peddlefeet", x = 0.7426, y = 0.1324 },
			rewardItems = { { 41303, "Lavishly Decorated Container", 1 } },
		},
		{
			id = 40091, name = "The Crescent Grove", faction = "Alliance", level = 37, requires = 32,
			xp = 3450,
			objective = "Destroy the source of corruption inside Crescent Grove and return to Denatharion in Teldrassil. [Master Raxxieth slain]",
			pickup = "Denatharion, Teldrassil (24.4, 48.5)",
			turnin = "Denatharion, Teldrassil (24.4, 48.5)",
			rewardSummary = "",
			startMap = { label = "Denatharion — Teldrassil", mapID = 1438, targetName = "Denatharion", x = 0.2444, y = 0.4848 },
			rewardChoice = true, rewardItems = { { 60180, "Sentinel Chain", 3 }, { 60181, "Groveweave Cloak", 3 }, { 60182, "Epaulets of Forest Wisdom", 3 }, { 60183, "Bushstalker Mask", 3 } },
		},
		{
			id = 40147, name = "Rooting Out Evil", faction = "Horde", level = 37, requires = 26,
			xp = 3650,
			objective = "Venture into the Crescent Grove and root out the evil inside. [Master Raxxieth slain]",
			pickup = "Loruk Foreststrider, Ashenvale (73.3, 59.3)",
			turnin = "Loruk Foreststrider, Ashenvale (73.3, 59.3)",
			rewardSummary = "",
			startMap = { label = "Loruk Foreststrider — Ashenvale", mapID = 1440, targetName = "Loruk Foreststrider", x = 0.7327, y = 0.5931 },
			rewardChoice = true, rewardItems = { { 60213, "Outrider Chain", 3 }, { 60214, "Strongwind Cloak", 3 }, { 60215, "Foreststrider Spaulders", 3 }, { 60216, "Hat of Forest Medicine", 3 } },
		},
})

Add("DireMaulEast", {
		{
			id = 41016, name = "The Wildshaper", faction = "Both", level = 60, requires = 55,
			xp = 7800,
			objective = "Bring the Head of Alzzin the Wildshaper for Arch Druid Dreamwind at Nordanaar in Hyjal.",
			pickup = "Arch Druid Dreamwind, Hyjal",
			turnin = "Arch Druid Dreamwind, Hyjal",
			rewardSummary = "",
			rewardItems = { { 61199, "Bright Dream Shard", 3 }, { 61703, "Talisman of the Dreamshaper", 3 } },
		},
		{
			id = 41376, name = "Wrapping Warpwood", faction = "Both", level = 61, requires = 60, classOnly = "DRUID",
			objective = "Bring 5 Blue Leaves to Lorekeeper Lydros [Blue Leaf (5)]",
			pickup = "Lorekeeper Lydros, inside Dire Maul",
			turnin = "Lorekeeper Lydros, inside Dire Maul",
			rewardSummary = "",
			rewardItems = { { 51070, "Glyph of the Arcane Treant", 1 } },
		},
})

Add("DireMaulNorth", {
		{
			id = 40239, name = "The Will of Lorthiras", faction = "Both", level = 58, requires = 55,
			xp = 8250,
			objective = "Gather a Rage Talon Charm from Upper Blackrock Spire, Gordok Beads from Dire Maul, and a Doomforge Rod from Blackrock Depths for Lorthiras in Shadowbreak Ravine.",
			pickup = "Lorthiras, Desolace (80.9, 76.6)",
			turnin = "Lorthiras, Desolace (80.9, 76.6)",
			rewardSummary = "",
			startMap = { label = "Lorthiras — Desolace", mapID = 1443, targetName = "Lorthiras", x = 0.8095, y = 0.7662 },
		},
		{
			id = 41778, name = "Libram of Voracity", faction = "Both", level = 60, requires = 54,
			objective = "Turn in: Libram of Voracity",
			pickup = "Lorekeeper Kildrath, inside Dire Maul",
			turnin = "Lorekeeper Kildrath, inside Dire Maul",
			rewardSummary = "Shen'dralar +100",
			note = "Repeatable quest.",
		},
		{
			id = 41779, name = "Libram of Constitution", faction = "Both", level = 60, requires = 54,
			objective = "Turn in: Libram of Constitution",
			pickup = "Lorekeeper Kildrath, inside Dire Maul",
			turnin = "Lorekeeper Kildrath, inside Dire Maul",
			rewardSummary = "Shen'dralar +100",
			note = "Repeatable quest.",
		},
		{
			id = 41780, name = "Libram of Resilience", faction = "Both", level = 60, requires = 54,
			objective = "Turn in: Libram of Resilience",
			pickup = "Lorekeeper Kildrath, inside Dire Maul",
			turnin = "Lorekeeper Kildrath, inside Dire Maul",
			rewardSummary = "Shen'dralar +100",
			note = "Repeatable quest.",
		},
		{
			id = 41781, name = "Libram of Rumination", faction = "Both", level = 60, requires = 54,
			objective = "Turn in: Libram of Rumination",
			pickup = "Lorekeeper Kildrath, inside Dire Maul",
			turnin = "Lorekeeper Kildrath, inside Dire Maul",
			rewardSummary = "Shen'dralar +100",
			note = "Repeatable quest.",
		},
		{
			id = 41782, name = "Libram of Tenacity", faction = "Both", level = 60, requires = 54,
			objective = "Turn in: Libram of Tenacity",
			pickup = "Lorekeeper Kildrath, inside Dire Maul",
			turnin = "Lorekeeper Kildrath, inside Dire Maul",
			rewardSummary = "Shen'dralar +100",
			note = "Repeatable quest.",
		},
		{
			id = 41375, name = "A Study of Magical Trees", faction = "Both", level = 61, requires = 60, classOnly = "DRUID",
			objective = "Travel to Dire Maul and seek Lorekeeper Lydros. [of Ancient and Treants]",
			pickup = "of Ancients and Treants, inside Tower of Karazhan",
			turnin = "Lorekeeper Lydros, inside Dire Maul",
			rewardSummary = "",
		},
})

Add("DireMaulWest", {
		{
			id = 40254, name = "Keeping Secrets", faction = "Both", level = 58, requires = 45,
			xp = 7200,
			objective = "Travel to Dire Maul, and slay the great evil being that the Highborne are leeching energy upon, gather from it Pure Ley Essence, and return to Keeper Laena in Azshara.",
			pickup = "Keeper Laena, Azshara (44.1, 45.4)",
			turnin = "Keeper Laena, Azshara (44.1, 45.4)",
			rewardSummary = "",
			startMap = { label = "Keeper Laena — Azshara", mapID = 1447, targetName = "Keeper Laena", x = 0.4405, y = 0.4539 },
			rewardChoice = true, rewardItems = { { 60333, "Azshara Keeper's Staff", 3 }, { 60334, "Ring of Eldara", 3 } },
		},
		{
			id = 40827, name = "The Key to Karazhan VIII", faction = "Both", level = 60, requires = 58,
			xp = 9150,
			objective = "Slay Immol'thar in Dire Maul, retrieve gems from his skin, and return to Vandol. [Arcanized Gems]",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 40919, name = "A Focus of the Ancients", faction = "Both", level = 60, requires = 55,
			objective = "Acquire an Arcane Focus and bring it to the Mysterious Mailbox.",
			pickup = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			turnin = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			rewardSummary = "",
			startMap = { label = "Mysterious Mailbox — Deadwind Pass", mapID = 1430, x = 0.5615, y = 0.7982 },
		},
		{
			id = 40959, name = "Into the Dream III", faction = "Both", level = 60, requires = 58,
			xp = 9500,
			objective = "Gather a Binding Fragment from Cliff Breakers in Azshara, Overloaded Arcane Prism from Arcane Torrents in the Western wing of Dire Maul and a Slumberer's Shard from Weaver in the Sunken Temple. Report to Itharius in the Swamp of Sorrows with the collected items.",
			pickup = "Ralathius, Hyjal",
			turnin = "Itharius, Swamp of Sorrows (13.7, 71.7)",
			rewardSummary = "",
			turninMap = { label = "Itharius — Swamp of Sorrows", mapID = 1435, targetName = "Itharius", x = 0.1365, y = 0.7168 },
		},
		{
			id = 40960, name = "Into the Dream IV", faction = "Both", level = 60, requires = 58,
			xp = 3500,
			objective = "Bring Itharius' Command to Ralathius at Nordanaar in Hyjal. [Slumberer's Shard ; Binding Fragment ; Overloaded Arcane Prism]",
			pickup = "Itharius, Swamp of Sorrows (13.7, 71.7)",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
			startMap = { label = "Itharius — Swamp of Sorrows", mapID = 1435, targetName = "Itharius", x = 0.1365, y = 0.7168 },
		},
		{
			id = 41013, name = "The Upper Binding III", faction = "Both", level = 60, requires = 55,
			xp = 7200,
			objective = "Gather a Supercharged Arcane Resonation from the arcane elementals of Dire Maul for Parnabus in Gilneas.",
			pickup = "Parnabus, Gilneas",
			turnin = "Parnabus, Gilneas",
			rewardSummary = "",
		},
})

Add("DragonmawRetreat", {
		{
			id = 41752, name = "Cavernweb Extract", faction = "Horde", level = 27, requires = 21,
			xp = 1800,
			objective = "Slay the Cavernweb Broodmother in the Dragonmaw Retreat and deliver her venom sac to Okal in Hammerfall. [Broodmother's Sac]",
			pickup = "Okul, Arathi Highlands (73.9, 34.2)",
			turnin = "Okul, Arathi Highlands (73.9, 34.2)",
			rewardSummary = "",
			startMap = { label = "Okul — Arathi Highlands", mapID = 1417, targetName = "Okul", x = 0.7387, y = 0.3419 },
		},
		{
			id = 41749, name = "Stone Golem Salvage", faction = "Both", level = 28, requires = 22,
			xp = 2400,
			objective = "Acquire the runestone of a Crumbling Stone Golem inside Dragonmaw Retreat and bring it to Kixxle on the mainroad in the Wetlands. [Stone Golem Runestone]",
			pickup = "Kixxle, Wetlands (50.2, 37.7)",
			turnin = "Kixxle, Wetlands (50.2, 37.7)",
			rewardSummary = "",
			startMap = { label = "Kixxle — Wetlands", mapID = 1437, targetName = "Kixxle", x = 0.5019, y = 0.3774 },
			rewardChoice = true, rewardItems = { { 41826, "Mosshide Cinch", 2 }, { 41827, "Fenwater Gloves", 2 }, { 41828, "Mosschain Bracers", 2 } },
		},
		{
			id = 41750, name = "Gowlfang's Defeat", faction = "Both", level = 28, requires = 20,
			xp = 2350,
			objective = "Avenge the Mosshide gnolls by slaying their former leader Gowlfang in Dragonmaw Retreat. Return to Grimbite at their camp in The Green Belt in the Wetlands afterwards. [Head of Gowlfang]",
			pickup = "Grimbite, Wetlands (55.2, 35.2)",
			turnin = "Grimbite, Wetlands (55.2, 35.2)",
			rewardSummary = "",
			startMap = { label = "Grimbite — Wetlands", mapID = 1437, targetName = "Grimbite", x = 0.5524, y = 0.3516 },
			rewardItems = { { 41830, "Mosshide Ring", 2 } },
		},
		{
			id = 41754, name = "The Redbrand Lie", faction = "Alliance", level = 28, requires = 22,
			xp = 1800,
			objective = "Bring the Redbrand Tablet to one of the historians at The Library in Ironforge.",
			pickup = "Redbrand Tablet, inside Dragonmaw Retreat",
			turnin = "Curator Thorius, Ironforge (66.2, 6.6)",
			rewardSummary = "",
			turninMap = { label = "Curator Thorius — Ironforge", mapID = 1455, targetName = "Curator Thorius", x = 0.662, y = 0.0659 },
		},
		{
			id = 41755, name = "The Redbrand Lie", faction = "Alliance", level = 28, requires = 22,
			xp = 480,
			objective = "Bring the Redbrand Tablet to Torwyn Redbrand in the Mystic Ward of Ironforge.",
			pickup = "Curator Thorius, Ironforge (66.2, 6.6)",
			turnin = "Torwyn Redbrand, Ironforge (19.5, 26.3)",
			rewardSummary = "",
			startMap = { label = "Curator Thorius — Ironforge", mapID = 1455, targetName = "Curator Thorius", x = 0.662, y = 0.0659 },
			turninMap = { label = "Torwyn Redbrand — Ironforge", mapID = 1455, targetName = "Torwyn Redbrand", x = 0.1953, y = 0.263 },
			rewardChoice = true, rewardItems = { { 41838, "Gravelweave Pantaloons", 2 }, { 41839, "Defender of Dorgal", 2 }, { 41840, "Gemlaced Sash", 2 } },
		},
		{
			id = 41756, name = "To Crush The Dragonmaw", faction = "Alliance", level = 29, requires = 21,
			xp = 1900,
			objective = "Slay Dragonmaw Veterans in Dragonmaw Retreat and return to Captain Stoutfist in Menethil Harbor. [Dragonmaw Veteran slain (8)]",
			pickup = "Captain Stoutfist, Wetlands (9.9, 57.5)",
			turnin = "Captain Stoutfist, Wetlands (9.9, 57.5)",
			rewardSummary = "",
			startMap = { label = "Captain Stoutfist — Wetlands", mapID = 1437, targetName = "Captain Stoutfist", x = 0.0985, y = 0.5747 },
		},
		{
			id = 41753, name = "A Blaze Unending", faction = "Horde", level = 30, requires = 24,
			xp = 1800,
			objective = "Retrieve the Eternal Flame from within the Dragonmaw Retreat and bring it to Shara Blazen in Tarren Mill.",
			pickup = "Shara Blazen, Alterac Mountains (62.6, 83.1)",
			turnin = "Shara Blazen, Alterac Mountains (62.6, 83.1)",
			rewardSummary = "",
			startMap = { label = "Shara Blazen — Alterac Mountains", mapID = 1416, targetName = "Shara Blazen", x = 0.6262, y = 0.8309 },
			rewardItems = { { 41836, "Ancient Flame Pendant", 3 } },
		},
		{
			id = 41774, name = "Pedestal of Unity", faction = "Both", level = 30, requires = 25,
			objective = "Turn in: Fragment of Algoron, Fragment of Dathronag",
			pickup = "Pedestal of Unity, inside Dragonmaw Retreat",
			turnin = "Pedestal of Unity, inside Dragonmaw Retreat",
			rewardSummary = "",
			rewardItems = { { 41876, "Lower Reserve Key", 2 } },
		},
		{
			id = 41785, name = "Yoke of the Dragon Queen", faction = "Both", level = 30, requires = 24,
			xp = 2400,
			objective = "Search the Wetlands for a red dragon willing to hear you out. [Shard of the Demon Soul]",
			pickup = "Shard of the Demon Soul (dropped by Zuluhed the Whacked)",
			turnin = "Nydiszanz, Wetlands (74.0, 47.6)",
			rewardSummary = "",
			turninMap = { label = "Nydiszanz — Wetlands", mapID = 1437, targetName = "Nydiszanz", x = 0.7405, y = 0.4764 },
			startItem = { 41895, "Shard of the Demon Soul", 4, "Dropped by Zuluhed the Whacked" },
			rewardChoice = true, rewardItems = { { 58234, "Pendant of Ember Blood", 4 }, { 58235, "Pendant of Ember Blessing", 4 }, { 58236, "Pendant of Ember Hatred", 4 } },
		},
		{
			id = 41757, name = "Blackheart's Demise", faction = "Alliance", level = 31, requires = 23,
			xp = 2500,
			objective = "Bring Captain Stoutfist in Menethil Harbor the head of Overlord Blackheart. [Blackheart's Head]",
			pickup = "Captain Stoutfist, Wetlands (9.9, 57.5)",
			turnin = "Captain Stoutfist, Wetlands (9.9, 57.5)",
			rewardSummary = "",
			startMap = { label = "Captain Stoutfist — Wetlands", mapID = 1437, targetName = "Captain Stoutfist", x = 0.0985, y = 0.5747 },
			rewardChoice = true, rewardItems = { { 41842, "Menethil Greaves", 3 }, { 41843, "Stoutheart Shawl", 3 }, { 41844, "Torwyll's Cuffs", 3 } },
		},
		{
			id = 41751, name = "The Dragonmaw Brood", faction = "Both", level = 34, requires = 24,
			xp = 3100,
			objective = "Nydiszanz at the Dragonmaw Gates in the Wetlands wishes to release his brother Searistrasz from his capture by the Dragonmaw orcs in the Dragonmaw Retreat. [Dragonmaw Whelp slain (8)]",
			pickup = "Nydiszanz, Wetlands (74.0, 47.6)",
			turnin = "Nydiszanz, Wetlands (74.0, 47.6)",
			rewardSummary = "",
			startMap = { label = "Nydiszanz — Wetlands", mapID = 1437, targetName = "Nydiszanz", x = 0.7405, y = 0.4764 },
			rewardChoice = true, rewardItems = { { 41831, "Runebound Dagger", 3 }, { 41832, "Flameweave Sash", 3 }, { 41833, "Cuffs of Burning Rage", 3 } },
		},
		{
			id = 41657, name = "Letter from Korlag Doomsong", faction = "Horde", level = 35, requires = 30,
			xp = 500,
			objective = "Bring the letter to someone of high authority in Grim Reaches. [Letter from Korlag Doomsong]",
			pickup = "Letter from Korlag Doomsong (dropped by Zuluhed the Whacked)",
			turnin = "Commander Aggnash",
			rewardSummary = "",
			startItem = { 41711, "Letter from Korlag Doomsong", 1, "Dropped by Zuluhed the Whacked" },
		},
		{
			id = 41883, name = "Letter from Korlag Doomsong", faction = "Alliance", level = 35, requires = 30,
			xp = 500,
			objective = "Bring the letter to someone of high authority in Grim Reaches.",
			pickup = "Letter from Korlag Doomsong (dropped by Zuluhed the Whacked)",
			turnin = "Magistrate Hurdam Toughhand",
			rewardSummary = "",
			startItem = { 41981, "Letter from Korlag Doomsong", 1, "Dropped by Zuluhed the Whacked" },
		},
})

Add("EmeraldSanctum", {
		{
			id = 40813, name = "Shard Harmonization", faction = "Both", level = 60, requires = 55,
			objective = "Turn in: Small Dream Shard (3)",
			pickup = "Lantho Talonmoon, Hyjal",
			turnin = "Lantho Talonmoon, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61199, "Bright Dream Shard", 3 } },
		},
		{
			id = 40885, name = "Dreamtonic", faction = "Both", level = 60, requires = 55,
			xp = 250,
			objective = "Turn in: Small Dream Shard",
			pickup = "Talona Gladeheart, Hyjal",
			turnin = "Talona Gladeheart, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61423, "Dreamtonic", 1 } },
		},
		{
			id = 40905, name = "Smoldering Dream Essence", faction = "Both", level = 60, requires = 55, classOnly = "DRUID",
			xp = 500,
			objective = "Bring the Smoldering Dream Essence to Arch Druid Dreamwind at Nordanaar in Hyjal.",
			pickup = "Smoldering Dream Essence (dropped by Solnius)",
			turnin = "Arch Druid Dreamwind, Hyjal",
			rewardSummary = "",
			startItem = { 61444, "Smoldering Dream Essence", 4, "Dropped by Solnius" },
		},
		{
			id = 40910, name = "The Sigil of Quickness", faction = "Both", level = 60, requires = 55,
			xp = 250,
			objective = "Gather 5 Bright Dream Shards and a Fading Dream Fragment for Vaenar Hollowstar at Nordanaar in Hyjal",
			pickup = "Vaenar Hollowstar, Hyjal",
			turnin = "Vaenar Hollowstar, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61437, "Sigil of Quickness", 3 } },
		},
		{
			id = 40911, name = "The Sigil of Leeching", faction = "Both", level = 60, requires = 55,
			xp = 250,
			objective = "Gather 5 Bright Dream Shards and a Fading Dream Fragment for Vaenar Hollowstar at Nordanaar in Hyjal",
			pickup = "Vaenar Hollowstar, Hyjal",
			turnin = "Vaenar Hollowstar, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61436, "Sigil of Leeching", 3 } },
		},
		{
			id = 40912, name = "The Sigil of Penetration", faction = "Both", level = 60, requires = 55,
			xp = 250,
			objective = "Gather 5 Bright Dream Shards and a Fading Dream Fragment for Vaenar Hollowstar at Nordanaar in Hyjal",
			pickup = "Vaenar Hollowstar, Hyjal",
			turnin = "Vaenar Hollowstar, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61438, "Sigil of Penetration", 3 } },
		},
		{
			id = 40957, name = "Into the Dream I", faction = "Both", level = 60, requires = 58,
			xp = 650,
			objective = "Listen to the story of Ralathius.",
			pickup = "Ralathius, Hyjal",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
		},
		{
			id = 40958, name = "Into the Dream II", faction = "Both", level = 60, requires = 58,
			xp = 6500,
			objective = "Bring three Nightmare Effigies to Ralathius in Nordanaar. [Nightmare Effigy (3)]",
			pickup = "Ralathius, Hyjal",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
		},
		{
			id = 40959, name = "Into the Dream III", faction = "Both", level = 60, requires = 58,
			xp = 9500,
			objective = "Gather a Binding Fragment from Cliff Breakers in Azshara, Overloaded Arcane Prism from Arcane Torrents in the Western wing of Dire Maul and a Slumberer's Shard from Weaver in the Sunken Temple. Report to Itharius in the Swamp of Sorrows with the collected items.",
			pickup = "Ralathius, Hyjal",
			turnin = "Itharius, Swamp of Sorrows (13.7, 71.7)",
			rewardSummary = "",
			turninMap = { label = "Itharius — Swamp of Sorrows", mapID = 1435, targetName = "Itharius", x = 0.1365, y = 0.7168 },
		},
		{
			id = 40960, name = "Into the Dream IV", faction = "Both", level = 60, requires = 58,
			xp = 3500,
			objective = "Bring Itharius' Command to Ralathius at Nordanaar in Hyjal. [Slumberer's Shard ; Binding Fragment ; Overloaded Arcane Prism]",
			pickup = "Itharius, Swamp of Sorrows (13.7, 71.7)",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
			startMap = { label = "Itharius — Swamp of Sorrows", mapID = 1435, targetName = "Itharius", x = 0.1365, y = 0.7168 },
		},
		{
			id = 40961, name = "Into the Dream V", faction = "Both", level = 60, requires = 58,
			xp = 3500,
			objective = "Wait until the ritual is finished.",
			pickup = "Ralathius, Hyjal",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
		},
		{
			id = 40962, name = "Into the Dream VI", faction = "Both", level = 60, requires = 58,
			xp = 6500,
			objective = "Slay Larannikus and retrieve the Charge of Ysera for Ralathius at Nordanaar in Hyjal.",
			pickup = "Ralathius, Hyjal",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
			rewardItems = { { 50545, "Gemstone of Ysera", 3 } },
		},
		{
			id = 40963, name = "Head of Solnius", faction = "Both", level = 60, requires = 58,
			xp = 9500,
			objective = "Bring the Head of Solnius to Ralathius at Nordanaar in Hyjal.",
			pickup = "Head of Solnius (dropped by Solnius)",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
			startItem = { 61215, "Head of Solnius", 4, "Dropped by Solnius" },
			rewardChoice = true, rewardItems = { { 61195, "Ring of Nordrassil", 4 }, { 61194, "The Heart of Dreams", 4 }, { 61193, "Verdant Eye Necklace", 4 } },
		},
		{
			id = 40973, name = "Mass Harmonization", faction = "Both", level = 60, requires = 55,
			objective = "Turn in: Small Dream Shard (15)",
			pickup = "Lantho Talonmoon, Hyjal",
			turnin = "Lantho Talonmoon, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61199, "Bright Dream Shard", 3 } },
		},
		{
			id = 41005, name = "Nordanaar Herbal Tea", faction = "Both", level = 60, requires = 55,
			xp = 250,
			objective = "Turn in: Small Dream Shard",
			pickup = "Talona Gladeheart, Hyjal",
			turnin = "Talona Gladeheart, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61675, "Nordanaar Herbal Tea", 2 } },
		},
		{
			id = 41007, name = "Collecting Fading Dream Fragments", faction = "Both", level = 60, requires = 55,
			xp = 250,
			objective = "Turn in: Fading Dream Fragment",
			pickup = "Ilsa Hollowstar, Hyjal",
			turnin = "Ilsa Hollowstar, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 61198, "Small Dream Shard", 2 } },
		},
		{
			id = 41038, name = "The Claw of Erennius", faction = "Both", level = 60, requires = 55,
			objective = "Bring the Claw of Erennius to one that may find it useful.",
			pickup = "Claw of Erennius (dropped by Erennius)",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
			startItem = { 61652, "Claw of Erennius", 4, "Dropped by Erennius" },
			rewardChoice = true, rewardItems = { { 61650, "Jadestone Skewer", 4 }, { 61651, "Jadestone Mallet", 4 }, { 61740, "Claw of Senthos", 4 } },
		},
		{
			id = 41341, name = "Tethered Memories", faction = "Both", level = 60, requires = 60,
			xp = 8200,
			objective = "Gather the needed relics for Keeper Remulos in Moonglade. [Bough of Cenarius ; Jade Scale of the Dreamer ; Crystalline Ray of Moonlight]",
			pickup = "Keeper Remulos, Moonglade (36.2, 41.8)",
			turnin = "Keeper Remulos, Moonglade (36.2, 41.8)",
			rewardSummary = "",
			startMap = { label = "Keeper Remulos — Moonglade", mapID = 1450, targetName = "Keeper Remulos", x = 0.3616, y = 0.4181 },
		},
		{
			id = 41810, name = "Verdant Rune", faction = "Both", level = 60, requires = 55,
			objective = "Turn in: Small Dream Shard",
			pickup = "Glanthas the Ancient, Hyjal",
			turnin = "Glanthas the Ancient, Hyjal",
			rewardSummary = "",
			note = "Repeatable quest.",
			rewardItems = { { 41915, "Verdant Rune", 1 } },
		},
})

Add("FrostmaneHollow", {
		{
			id = 42040, name = "A Grave Misunderstanding!", faction = "Both", level = 13, requires = 8,
			xp = 910,
			objective = "Recover the Tablet of Kaz'gan for Ranix Crackbolt within Frostmane Hollow.",
			pickup = "Ranix Crackbolt, inside Frostmane Hollow",
			turnin = "Ranix Crackbolt, inside Frostmane Hollow",
			rewardSummary = "",
		},
		{
			id = 42006, name = "Searching for Archaeologist Evenpike", faction = "Alliance", level = 14, requires = 10,
			xp = 1150,
			objective = "Search for Archeologist Evenpike inside Frostmane Hollow in Dun Morogh.",
			pickup = "Brohann Caskbelly, Stormwind City (64.3, 20.5)",
			turnin = "Archaeologist Evenpike, inside Frostmane Hollow",
			rewardSummary = "Ironforge +125",
			startMap = { label = "Brohann Caskbelly — Stormwind City", mapID = 1453, targetName = "Brohann Caskbelly", x = 0.6434, y = 0.2054 },
		},
		{
			id = 42007, name = "The Shattered Disc", faction = "Alliance", level = 14, requires = 10,
			xp = 850,
			objective = "Return to Brohann Caskbelly in the Dwarven District of Stormwind. [Shattered Platinum Disc]",
			pickup = "Archaeologist Evenpike, inside Frostmane Hollow",
			turnin = "Brohann Caskbelly, Stormwind City (64.3, 20.5)",
			rewardSummary = "Ironforge +125",
			turninMap = { label = "Brohann Caskbelly — Stormwind City", mapID = 1453, targetName = "Brohann Caskbelly", x = 0.6434, y = 0.2054 },
			rewardItems = { { 136, "Archaeologist's Lantern", 2 } },
		},
		{
			id = 42008, name = "The Finest Pelt", faction = "Alliance", level = 16, requires = 10,
			xp = 1250,
			objective = "Enter Frostmane Hollow in Dun Morogh and acquire a flawless leopard pelt for Shandlar Thethis in Alah’thalas in the Thalassian Highlands. You can find the entrance to Frostmane Hollow near the Ironforge Airfields.",
			pickup = "Shandlar Thethis, Thalassian Highlands",
			turnin = "Shandlar Thethis, Thalassian Highlands",
			rewardSummary = "Silvermoon Remnant +250",
			rewardItems = { { 158, "Thalassian Silk Cape", 2 } },
		},
		{
			id = 42039, name = "Chieftain Ubukaz", faction = "Alliance", level = 16, requires = 8,
			xp = 1200,
			objective = "Slay Battlemaster Ubukaz deep within Frostmane Hollow for Mountaineer Granitebeard at the Ironforge Airfield in Dun Morogh.",
			pickup = "Mountaineer Granitebeard, Dun Morogh (70.9, 35.5)",
			turnin = "Mountaineer Granitebeard, Dun Morogh (70.9, 35.5)",
			rewardSummary = "Ironforge +300",
			startMap = { label = "Mountaineer Granitebeard — Dun Morogh", mapID = 1426, targetName = "Mountaineer Granitebeard", x = 0.7093, y = 0.3548 },
			rewardChoice = true, rewardItems = { { 42323, "Heavy Chain Bracers", 2 }, { 42324, "Sash of Illumination", 2 }, { 42325, "Deep-Thread Shawl", 2 } },
		},
})

Add("GilneasCity", {
		{
			id = 40841, name = "Behind The Wall", faction = "Alliance", level = 41, requires = 36,
			xp = 3900,
			objective = "Venture into Gilneas City and recover the Dawnstone Plans for Therum Deepforge in Stormwind.",
			pickup = "Therum Deepforge, Stormwind City (56.9, 16.2)",
			turnin = "Therum Deepforge, Stormwind City (56.9, 16.2)",
			rewardSummary = "",
			startMap = { label = "Therum Deepforge — Stormwind City", mapID = 1453, targetName = "Therum Deepforge", x = 0.5691, y = 0.1619 },
			rewardChoice = true, rewardItems = { { 61348, "Inlaid Plate Boots", 2 }, { 61349, "Dwarven Battle Bludgeon", 2 } },
		},
		{
			id = 41285, name = "Left In Bad Faith", faction = "Both", level = 44, requires = 34,
			xp = 4200,
			objective = "Return with the adventurer's necklace to Talvash del Kissel in Ironforge. [Tarnished Citrine Choker]",
			pickup = "Talvash del Kissel, Ironforge (36.4, 3.6)",
			turnin = "Talvash del Kissel, Ironforge (36.4, 3.6)",
			rewardSummary = "",
			startMap = { label = "Talvash del Kissel — Ironforge", mapID = 1455, targetName = "Talvash del Kissel", x = 0.3635, y = 0.0356 },
			rewardItems = { { 70134, "Plans: Alluring Citrine Choker", 1 } },
		},
		{
			id = 40966, name = "The Deed to Ravenshire", faction = "Alliance", level = 45, requires = 38,
			xp = 5500,
			objective = "Find the Deed to Ravenshire in Gilneas City and bring it back to Caliban Silverlaine.",
			pickup = "Baron Caliban Silverlaine, Gilneas",
			turnin = "Baron Caliban Silverlaine, Gilneas",
			rewardSummary = "",
			rewardChoice = true, rewardItems = { { 61601, "Ebonmere Axe", 2 }, { 61602, "Gilneas Brigade Helmet", 2 }, { 61603, "Robes of Ravenshire", 2 }, { 61604, "Greyshire Pauldrons", 2 } },
		},
		{
			id = 40979, name = "Ebonmere Affairs", faction = "Horde", level = 45, requires = 35,
			xp = 5200,
			objective = "Slay Dustivan Blackcowl and recover the Ebonmere Deed for Joshua Ebonmere at Ebonmere Farm in Gilneas.",
			pickup = "Joshua Ebonmere, Gilneas",
			turnin = "Joshua Ebonmere, Gilneas",
			rewardSummary = "Undercity +350",
			rewardChoice = true, rewardItems = { { 61627, "Ebonmere Reaver", 2 }, { 61628, "Clutch of Joshua", 2 }, { 61629, "Farmer's Musket", 2 }, { 61630, "Ebonmere Vambraces", 2 } },
		},
		{
			id = 41112, name = "Ravencroft's Ambition", faction = "Both", level = 45, requires = 40,
			xp = 4250,
			objective = "Recover the Book of Ur : Volume Two from the library in Gilneas City and return to Ethan Ravencroft.",
			pickup = "Ethan Ravencroft, Gilneas",
			turnin = "Ethan Ravencroft, Gilneas",
			rewardSummary = "",
		},
		{
			id = 41113, name = "A Royal Heist", faction = "Both", level = 45, requires = 40,
			xp = 4250,
			objective = "Steal the painting from the library in Gilneas City and return to Luke Agamand at Blackthorn's Camp in Gilneas. [Portrait of Mia Greymane]",
			pickup = "Luke Agamand, Gilneas",
			turnin = "Luke Agamand, Gilneas",
			rewardSummary = "",
		},
		{
			id = 41114, name = "Manuscript on Hydromancy II", faction = "Alliance", level = 45, requires = 38, classOnly = "MAGE",
			xp = 4650,
			objective = "Recover the Manuscript on Hydromancy II for Magus Hallister at Theramore Isle in Dustwallow Marsh.",
			pickup = "Magus Halister, Dustwallow Marsh (66.0, 49.1)",
			turnin = "Magus Halister, Dustwallow Marsh (66.0, 49.1)",
			rewardSummary = "Theramore +500  •  Kul Tiras +500",
			startMap = { label = "Magus Halister — Dustwallow Marsh", mapID = 1445, targetName = "Magus Halister", x = 0.6596, y = 0.4913 },
			rewardItems = { { 92001, "Tome of Teleportation: Theramore", 2 } },
		},
		{
			id = 40881, name = "The Evil Made Me Do It", faction = "Horde", level = 46, requires = 35,
			xp = 5150,
			objective = "Find 'On the Powers of Blood' in Gilneas City, then return to Orvan Darkeye at the Ruins of Greyshire in Gilneas.",
			pickup = "Orvan Darkeye, Gilneas",
			turnin = "Orvan Darkeye, Gilneas",
			rewardSummary = "Undercity +250",
		},
		{
			id = 40956, name = "The Fall and Rise of Greymane", faction = "Both", level = 46, requires = 35,
			xp = 7400,
			objective = "'Save' Genn, and recover the Greymane Crown for Lord Darius Ravenwood at Ravenshire in Gilneas.",
			pickup = "Lord Darius Ravenwood, Gilneas",
			turnin = "Lord Darius Ravenwood, Gilneas",
			rewardSummary = "",
			rewardChoice = true, rewardItems = { { 61497, "Ravenwood Belt", 3 }, { 61498, "Signet of Gilneas", 3 }, { 61499, "Ravenshire Gloves", 3 } },
			noteRewardItems = { { 61369, "Ravenshire Tabard", 1 } },
		},
		{
			id = 40975, name = "The Judge and the Phantom", faction = "Both", level = 46, requires = 35,
			xp = 4850,
			objective = "Slay Judge Sutherland within Gilneas City for the Angered Phantom at the Glaymore Stead in Gilneas.",
			pickup = "Angered Phantom, Gilneas",
			turnin = "Angered Phantom, Gilneas",
			rewardSummary = "",
			rewardChoice = true, rewardItems = { { 61620, "Glaymore Family Breastplate", 2 }, { 61621, "Ceremonial Gilnean Pike", 2 }, { 61622, "Glaymore Shawl", 2 } },
		},
		{
			id = 40943, name = "Undoing Draconic Presence", faction = "Alliance", level = 47, requires = 35,
			xp = 4700,
			objective = "End the Draconic Influence over Gilneas by slaying Regent-Lady Celia Harlow, and Regent-Lord Mortimer Harlow for Magus Orelius at Ravenshire in Gilneas.",
			pickup = "Magus Orelius, Gilneas",
			turnin = "Magus Orelius, Gilneas",
			rewardSummary = "Dalaran +500",
			rewardChoice = true, rewardItems = { { 61486, "Violet Sash", 3 }, { 61487, "Gauntlets of Insight", 3 } },
		},
		{
			id = 40996, name = "The Greymane Stone", faction = "Horde", level = 47, requires = 38,
			xp = 5100,
			objective = "Recover the Shard of Midnight for Dark Bishop Mordren in Stillward Church.",
			pickup = "Dark Bishop Mordren, Gilneas",
			turnin = "Dark Bishop Mordren, Gilneas",
			rewardSummary = "Undercity +500",
		},
		{
			id = 40849, name = "Genn Greymane Must Die!", faction = "Horde", level = 49, requires = 40,
			xp = 6200,
			objective = "Enter Gilneas City and slay Genn Greymane, then bring his head to Blackthorn at Blackthorn's Camp in Gilneas. [Genn Greymane's Head]",
			pickup = "Blackthorn, Gilneas",
			turnin = "Blackthorn, Gilneas",
			rewardSummary = "Undercity +500",
			rewardChoice = true, rewardItems = { { 61353, "Blackthorn Gauntlets", 3 }, { 61354, "Banshee's Tear", 3 }, { 61355, "Dark Footpad Belt", 3 } },
		},
		{
			id = 41378, name = "Blood of Vorgendor", faction = "Alliance", level = 60, requires = 60,
			xp = 9550,
			objective = "Gather worgen blood for Fandral Staghelm. He requires blood samples from Karazhan, Gilneas City and Shadowfang Keep. [The Scythe of Elune ; Shadowbane Blood ; Shadowfang Blood ; Darkpelt Blood]",
			pickup = "Arch Druid Fandral Staghelm, Teldrassil (24.5, 48.9)",
			turnin = "Arch Druid Fandral Staghelm, Teldrassil (24.5, 48.9)",
			rewardSummary = "",
			startMap = { label = "Arch Druid Fandral Staghelm — Teldrassil", mapID = 1438, targetName = "Arch Druid Fandral Staghelm", x = 0.2446, y = 0.4886 },
		},
		{
			id = 41381, name = "The Wolf, the Crone and the Scythe", faction = "Horde", level = 60, requires = 60,
			xp = 9550,
			objective = "Gather worgen blood for Magatha Grimtotem. She requires blood samples from Karazhan, Gilneas City and Shadowfang Keep. [The Scythe of Elune ; Shadowbane Blood ; Shadowfang Blood ; Darkpelt Blood]",
			pickup = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			turnin = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			rewardSummary = "",
			startMap = { label = "Magatha Grimtotem — Mulgore", mapID = 1412, targetName = "Magatha Grimtotem", x = 0.4399, y = 0.2313 },
		},
		{
			id = 41385, name = "Gilnean Pricolich", faction = "Both", level = 60, requires = 60,
			objective = "Venture to Gilneas City and search for the whereabouts of the second Pricolich. [The Scythe of Elune ; Celia's Journal]",
			pickup = "Arch Druid Dreamwind, Hyjal",
			turnin = "Arch Druid Dreamwind, Hyjal",
			rewardSummary = "",
		},
})

Add("Gnomeregan", {
		{
			id = 80398, name = "A Pounding Brain", faction = "Both", level = 30, requires = 30,
			xp = 1633,
			objective = "Find Someone who can figure out what to do with the Mainframe. [Intact Pounder Mainframe]",
			pickup = "Intact Pounder Mainframe (dropped by Crowd Pummeler 9-60)",
			turnin = "Oglethorpe Obnoticus, Stranglethorn Vale (28.4, 76.3)",
			rewardSummary = "Booty Bay +150",
			turninMap = { label = "Oglethorpe Obnoticus — Stranglethorn Vale", mapID = 1434, targetName = "Oglethorpe Obnoticus", x = 0.2836, y = 0.7635 },
			startItem = { 81275, "Intact Pounder Mainframe", 2, "Dropped by Crowd Pummeler 9-60" },
		},
		{
			id = 40856, name = "Backup System Activation", faction = "Alliance", level = 33, requires = 25,
			xp = 3350,
			objective = "Activate the Alpha Channel Valve and the Reserve Pump Channel Lever deep within Gnomeregan for Master Technician Wirespanner in Dun Morogh. [Activate the Reserve Pump Lever]",
			pickup = "Master Technician Wirespanner, Dun Morogh (26.8, 31.1)",
			turnin = "Master Technician Wirespanner, Dun Morogh (26.8, 31.1)",
			rewardSummary = "Gnomeregan Exiles +350",
			startMap = { label = "Master Technician Wirespanner — Dun Morogh", mapID = 1426, targetName = "Master Technician Wirespanner", x = 0.2676, y = 0.3115 },
			rewardChoice = true, rewardItems = { { 61383, "Intricate Gnomish Blunderbuss", 3 }, { 61384, "Ionized Metal Grips", 3 }, { 61385, "Magnetic Band", 3 } },
		},
		{
			id = 40861, name = "High Energy Regulator", faction = "Alliance", level = 33, requires = 25,
			xp = 3050,
			objective = "Find the Schematic: High Energy Regulator within Gnomeregan and bring it to Weezan Littlegear at the Gnomeregan Reclamation Facility in Dun Morogh.",
			pickup = "Weezan Littlegear, Dun Morogh (25.2, 31.6)",
			turnin = "Weezan Littlegear, Dun Morogh (25.2, 31.6)",
			rewardSummary = "Gnomeregan Exiles +350",
			startMap = { label = "Weezan Littlegear — Dun Morogh", mapID = 1426, targetName = "Weezan Littlegear", x = 0.2518, y = 0.3161 },
			rewardItems = { { 61393, "Low Energy Regulator", 2 } },
		},
		{
			id = 55006, name = "Backup Capacitor", faction = "Horde", level = 34, requires = 29,
			xp = 2700,
			objective = "Bring the Megaflux Capacitor to Technician Grimzlow.",
			pickup = "Technician Grimzlow, Durotar (57.4, 25.7)",
			turnin = "Technician Grimzlow, Durotar (57.4, 25.7)",
			rewardSummary = "Durotar Labor Union +250",
			startMap = { label = "Technician Grimzlow — Durotar", mapID = 1411, targetName = "Technician Grimzlow", x = 0.5743, y = 0.2571 },
			rewardChoice = true, rewardItems = { { 81319, "Razorblade Buckler", 3 }, { 81320, "Crackling Zapper", 3 } },
		},
})

Add("HateforgeQuarry", {
		{
			id = 40468, name = "Miners Union Mutiny II", faction = "Both", level = 50, requires = 45,
			xp = 6350,
			objective = "Slay 20 Hateforge Miners at the Hateforge Quarry and return to Morgrim Firepike at Blackrock Pass in Burning Steppes.",
			pickup = "Morgrim Firepike, Burning Steppes (75.6, 68.3)",
			turnin = "Morgrim Firepike, Burning Steppes (75.6, 68.3)",
			rewardSummary = "",
			startMap = { label = "Morgrim Firepike — Burning Steppes", mapID = 1428, targetName = "Morgrim Firepike", x = 0.7556, y = 0.6832 },
			rewardItems = { { 60673, "Cuffs of Justice", 2 } },
		},
		{
			id = 41142, name = "Why Not Both?", faction = "Alliance", level = 50, requires = 40,
			xp = 6800,
			objective = "Obtain the Heart of Landslide from the depths of Maraudon, and the Essence of Corrosis from Hateforge Quarry for Frig Thunderforge at Aerie Peak",
			pickup = "Frig Thunderforge, The Hinterlands (10.0, 49.3)",
			turnin = "Frig Thunderforge, The Hinterlands (10.0, 49.3)",
			rewardSummary = "",
			startMap = { label = "Frig Thunderforge — The Hinterlands", mapID = 1425, targetName = "Frig Thunderforge", x = 0.0997, y = 0.4931 },
		},
		{
			id = 41361, name = "Gleaming Blood", faction = "Both", level = 50, requires = 50,
			xp = 3750,
			objective = "Find someone to teach you about the scalding gemstone. [Glimmering Shard]",
			pickup = "Glimmering Shard, inside Hateforge Quarry",
			turnin = "Lokhtos Darkbargainer, inside Blackrock Depths",
			rewardSummary = "",
		},
		{
			id = 40463, name = "The True High Foreman", faction = "Both", level = 51, requires = 45,
			xp = 6150,
			objective = "Slay Bargul Blackhammer, and recover the Senate's Orders for Orvak Sternrock at the Blackrock Pass in Burning Steppes. [High Foreman Bargul Blackhammer slain]",
			pickup = "Orvak Sternrock, Burning Steppes (75.9, 68.2)",
			turnin = "Orvak Sternrock, Burning Steppes (75.9, 68.2)",
			rewardSummary = "",
			startMap = { label = "Orvak Sternrock — Burning Steppes", mapID = 1428, targetName = "Orvak Sternrock", x = 0.7594, y = 0.6817 },
			rewardChoice = true, rewardItems = { { 60665, "Deepblaze Signet", 3 }, { 60666, "Sternrock Trudgers", 3 }, { 60667, "Firepike's Lucky Trousers", 3 } },
		},
		{
			id = 40458, name = "Rival Presence", faction = "Both", level = 54, requires = 47,
			xp = 5600,
			objective = "Find out what's being dug up in the Hateforge Quarry. [Hateforge Brew Filled Flask]",
			pickup = "Overseer Oilfist, Searing Gorge (38.1, 27.0)",
			turnin = "Overseer Oilfist, Searing Gorge (38.1, 27.0)",
			rewardSummary = "Thorium Brotherhood +200",
			startMap = { label = "Overseer Oilfist — Searing Gorge", mapID = 1427, targetName = "Overseer Oilfist", x = 0.381, y = 0.2696 },
		},
		{
			id = 40490, name = "Rumors of Hateforge Brew", faction = "Alliance", level = 54, requires = 45,
			xp = 6450,
			objective = "Delve into the Hateforge Quarry and recover a Dark Iron Vial, and the Hateforge Chemistry Documents, then return to Varlag Duskbeard at Morgan's Vigil in Burning Steppes.",
			pickup = "Varlag Duskbeard, Burning Steppes (85.1, 67.6)",
			turnin = "Varlag Duskbeard, Burning Steppes (85.1, 67.6)",
			rewardSummary = "",
			startMap = { label = "Varlag Duskbeard — Burning Steppes", mapID = 1428, targetName = "Varlag Duskbeard", x = 0.8512, y = 0.6761 },
			rewardItems = { { 2686, "Thunder Ale", 1 }, { 60699, "Varlag's Clutches", 2 } },
		},
		{
			id = 40539, name = "Hunting Engineer Figgles", faction = "Horde", level = 55, requires = 48,
			xp = 5900,
			objective = "Kill Engineer Figgles in Hateforge Quarry for Worg Mistress Katalla.",
			pickup = "Mistress Katalla, Burning Steppes (89.4, 24.5)",
			turnin = "Mistress Katalla, Burning Steppes (89.4, 24.5)",
			rewardSummary = "Orgrimmar +300",
			startMap = { label = "Mistress Katalla — Burning Steppes", mapID = 1428, targetName = "Mistress Katalla", x = 0.8942, y = 0.2447 },
			rewardChoice = true, rewardItems = { { 60771, "Pyrehand Gloves", 2 }, { 60772, "Fur of Navakesh", 2 }, { 60773, "Blackrock Authority", 2 }, { 60774, "Girdle of Galron", 2 } },
		},
		{
			id = 40489, name = "Assaulting Hateforge", faction = "Alliance", level = 57, requires = 45,
			xp = 8850,
			objective = "Venture into The Hateforge Quarry and remove the presence of the Twilight Hammer from deep within, when completed, return to King Magni Bronzebeard in Ironforge. [Har'gesh Doomcaller slain]",
			pickup = "Senator Granitebelt, Burning Steppes (85.2, 67.9)",
			turnin = "King Magni Bronzebeard, Ironforge (39.0, 56.1)",
			rewardSummary = "",
			startMap = { label = "Senator Granitebelt — Burning Steppes", mapID = 1428, targetName = "Senator Granitebelt", x = 0.8519, y = 0.6786 },
			turninMap = { label = "King Magni Bronzebeard — Ironforge", mapID = 1455, targetName = "King Magni Bronzebeard", x = 0.3901, y = 0.5606 },
			rewardChoice = true, rewardItems = { { 60694, "Crown of Grobi", 3 }, { 60695, "Sigil of Heritage", 3 }, { 60696, "Rubyheart Mallet", 3 } },
		},
		{
			id = 40504, name = "Of New and Old IV", faction = "Horde", level = 57, requires = 45,
			xp = 4650,
			objective = "Venture into the Hateforge Quarry, and remove the Twilight Hammer presence within for Karfang in Karfang Hold. [Har'gesh Doomcaller slain]",
			pickup = "Karfang, Burning Steppes (90.1, 22.5)",
			turnin = "Karfang, Burning Steppes (90.1, 22.5)",
			rewardSummary = "Orgrimmar +300",
			startMap = { label = "Karfang — Burning Steppes", mapID = 1428, targetName = "Karfang", x = 0.9011, y = 0.2253 },
			rewardChoice = true, rewardItems = { { 60734, "Blade of the Warleader", 3 }, { 60735, "Obsidian Gem Choker", 3 }, { 60736, "Battlemaster Helm", 3 } },
		},
		{
			id = 41518, name = "Mastery of Staves", faction = "Both", level = 58, requires = 55,
			xp = 2200,
			objective = "Present Sakgoth with an Ancient Warfare Text and 250 Gold to gain access to knowledge of the martial arts. He awaits on Fray Island in the Barrens.",
			pickup = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			turnin = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			rewardSummary = "",
			note = "Eleven weapon masteries are taught on Fray Island in the Barrens (staves, thrown weapons, guns, crossbows, bows, polearms, swords, hammers, axes, fist weapons, daggers). Each one costs an Ancient Warfare Text.",
			startMap = { label = "Sakgoth Ironjaw — The Barrens", mapID = 1413, targetName = "Sakgoth Ironjaw", x = 0.6874, y = 0.4814 },
			rewardItems = { { 70232, "Mastery of Staves", 3 } },
		},
		{
			id = 41541, name = "Fingerbreaker", faction = "Both", level = 58, requires = 55,
			xp = 4200,
			objective = "Return Fingerbreaker to Mathias Brighthear, on Fray Island.",
			pickup = "Nora Steamsight, The Barrens (68.7, 49.2)",
			turnin = "Mathias Brightheart, The Barrens (69.0, 48.2)",
			rewardSummary = "",
			startMap = { label = "Nora Steamsight — The Barrens", mapID = 1413, targetName = "Nora Steamsight", x = 0.6866, y = 0.4916 },
			turninMap = { label = "Mathias Brightheart — The Barrens", mapID = 1413, targetName = "Mathias Brightheart", x = 0.6902, y = 0.4817 },
		},
		{
			id = 40920, name = "Beckoned by the Hateful Depths", faction = "Both", level = 60, requires = 55,
			objective = "Acquire a Hammer of Hate, and a Hammer of the Depths and bring them to the Mysterious Mailbox.",
			pickup = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			turnin = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			rewardSummary = "",
			startMap = { label = "Mysterious Mailbox — Deadwind Pass", mapID = 1430, x = 0.5615, y = 0.7982 },
		},
		{
			id = 41890, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Overlord Runthak, Durotar (46.2, 6.8)",
			turnin = "Overlord Runthak, Durotar (46.2, 6.8)",
			rewardSummary = "",
			startMap = { label = "Overlord Runthak — Durotar", mapID = 1411, targetName = "Overlord Runthak", x = 0.4619, y = 0.0682 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 41897, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Justine Demalier, Stormwind City (55.9, 60.9)",
			turnin = "Justine Demalier, Stormwind City (55.9, 60.9)",
			rewardSummary = "",
			startMap = { label = "Justine Demalier — Stormwind City", mapID = 1453, targetName = "Justine Demalier", x = 0.5586, y = 0.6093 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
})

Add("KarazhanCrypt", {
		{
			id = 41518, name = "Mastery of Staves", faction = "Both", level = 58, requires = 55,
			xp = 2200,
			objective = "Present Sakgoth with an Ancient Warfare Text and 250 Gold to gain access to knowledge of the martial arts. He awaits on Fray Island in the Barrens.",
			pickup = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			turnin = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			rewardSummary = "",
			note = "Eleven weapon masteries are taught on Fray Island in the Barrens (staves, thrown weapons, guns, crossbows, bows, polearms, swords, hammers, axes, fist weapons, daggers). Each one costs an Ancient Warfare Text.",
			startMap = { label = "Sakgoth Ironjaw — The Barrens", mapID = 1413, targetName = "Sakgoth Ironjaw", x = 0.6874, y = 0.4814 },
			rewardItems = { { 70232, "Mastery of Staves", 3 } },
		},
		{
			id = 41890, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Overlord Runthak, Durotar (46.2, 6.8)",
			turnin = "Overlord Runthak, Durotar (46.2, 6.8)",
			rewardSummary = "",
			startMap = { label = "Overlord Runthak — Durotar", mapID = 1411, targetName = "Overlord Runthak", x = 0.4619, y = 0.0682 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 41897, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Justine Demalier, Stormwind City (55.9, 60.9)",
			turnin = "Justine Demalier, Stormwind City (55.9, 60.9)",
			rewardSummary = "",
			startMap = { label = "Justine Demalier — Stormwind City", mapID = 1453, targetName = "Justine Demalier", x = 0.5586, y = 0.6093 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 41374, name = "No Honor Among Chefs", faction = "Both", level = 61, requires = 60,
			objective = "Slay the Ravenous Strigoi in Karazhan Crypts and return to The Cook in Lower Karazhan Halls. [Crumpled Paper]",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
			rewardItems = { { 92045, "Recipe: Empowering Herbal Salad", 3 } },
		},
})

Add("LowerBlackrockSpire", {
		{
			id = 41567, name = "Our Dark Iron Rivals", faction = "Alliance", level = 52, requires = 1,
			xp = 2200,
			objective = "Retrieve the Thunderbrew Golden Lager Plans for Thandol Thunderbrew in Ratchet. [Upper Half of the Thunderbrew Golden Lager Plans ; Lower Half of the Thunderbrew Golden Lager Plans]",
			pickup = "Thaldon Thunderbrew, The Barrens (62.6, 38.2)",
			turnin = "Thaldon Thunderbrew, The Barrens (62.6, 38.2)",
			rewardSummary = "",
			startMap = { label = "Thaldon Thunderbrew — The Barrens", mapID = 1413, targetName = "Thaldon Thunderbrew", x = 0.6264, y = 0.3819 },
		},
		{
			id = 40239, name = "The Will of Lorthiras", faction = "Both", level = 58, requires = 55,
			xp = 8250,
			objective = "Gather a Rage Talon Charm from Upper Blackrock Spire, Gordok Beads from Dire Maul, and a Doomforge Rod from Blackrock Depths for Lorthiras in Shadowbreak Ravine.",
			pickup = "Lorthiras, Desolace (80.9, 76.6)",
			turnin = "Lorthiras, Desolace (80.9, 76.6)",
			rewardSummary = "",
			startMap = { label = "Lorthiras — Desolace", mapID = 1443, targetName = "Lorthiras", x = 0.8095, y = 0.7662 },
		},
		{
			id = 40498, name = "Raider's Raid", faction = "Horde", level = 58, requires = 50,
			xp = 6600,
			objective = "Slay Gizrul the Slavener in Blackrock Spire, then report to Raider Fargosh in Karfang Hold.",
			pickup = "Raider Fargosh, Burning Steppes (93.7, 23.1)",
			turnin = "Raider Fargosh, Burning Steppes (93.7, 23.1)",
			rewardSummary = "",
			startMap = { label = "Raider Fargosh — Burning Steppes", mapID = 1428, targetName = "Raider Fargosh", x = 0.9366, y = 0.2309 },
			rewardChoice = true, rewardItems = { { 60717, "Worg Rider Sash", 2 }, { 60718, "Sootwalker Sandals", 2 }, { 60719, "Axe of Fargosh", 2 } },
		},
		{
			id = 40509, name = "The Final Crack", faction = "Horde", level = 59, requires = 50,
			xp = 6500,
			objective = "Slay Quartermaster Zigris deep in the Blackrock Spire for Karfang at Karfang Hold in Burning Steppes.",
			pickup = "Karfang, Burning Steppes (90.1, 22.5)",
			turnin = "Karfang, Burning Steppes (90.1, 22.5)",
			rewardSummary = "Orgrimmar +200",
			startMap = { label = "Karfang — Burning Steppes", mapID = 1428, targetName = "Karfang", x = 0.9011, y = 0.2253 },
			rewardItems = { { 60739, "Tarnished Lancelot Ring", 3 } },
		},
		{
			id = 40495, name = "Forest Troll Scum", faction = "Horde", level = 60, requires = 48,
			xp = 6400,
			objective = "Kill War Master Voone in Lower Blackrock Spire and bring his tusks back to Taskmaster Ok'gog at Karfang Hold in Burning Steppes. [War Master Voone's Tusks]",
			pickup = "Taskmaster Ok'gog, Burning Steppes (95.1, 22.8)",
			turnin = "Taskmaster Ok'gog, Burning Steppes (95.1, 22.8)",
			rewardSummary = "Orgrimmar +250",
			startMap = { label = "Taskmaster Ok'gog — Burning Steppes", mapID = 1428, targetName = "Taskmaster Ok'gog", x = 0.9509, y = 0.2278 },
			rewardItems = { { 60715, "Taskmaster Whip", 2 } },
		},
		{
			id = 40917, name = "Eye for an Eye", faction = "Both", level = 60, requires = 55,
			objective = "Acquire the Eye of Wyrmthalak and bring it to the Mysterious Mailbox.",
			pickup = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			turnin = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			rewardSummary = "",
			startMap = { label = "Mysterious Mailbox — Deadwind Pass", mapID = 1430, x = 0.5615, y = 0.7982 },
		},
})

Add("LowerKarazhanHalls", {
		{
			id = 40817, name = "The Key to Karazhan I", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Listen to the story of Lord Ebonlocke.",
			pickup = "Lord Ebonlocke, inside Lower Karazhan Halls",
			turnin = "Lord Ebonlocke, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 40818, name = "The Key to Karazhan II", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Kill Moroes and retrieve the Key to the Upper Chambers. Moroes resides in Lower Karazhan Halls. Bring back the key to Lord Ebonlocke.",
			pickup = "Lord Ebonlocke, inside Lower Karazhan Halls",
			turnin = "Lord Ebonlocke, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 40998, name = "Scribbled Cooking Notes", faction = "Both", level = 60, requires = 55,
			xp = 1550,
			objective = "Find someone that may be know something about the Scribbled Cooking Notes.",
			pickup = "Scribbled Cooking Notes (dropped by Phantom Cook)",
			turnin = "Duke Rothlen, inside Lower Karazhan Halls",
			rewardSummary = "",
			startItem = { 51326, "Scribbled Cooking Notes", 4, "Dropped by Phantom Cook" },
		},
		{
			id = 40999, name = "Lost and Found", faction = "Both", level = 60, requires = 55,
			xp = 5150,
			objective = "Recover the Engraved Golden Bracelet for Duke Rothlen in Karazhan.",
			pickup = "Duke Rothlen, inside Lower Karazhan Halls",
			turnin = "Duke Rothlen, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41000, name = "Rothlen Family Brooch", faction = "Both", level = 60, requires = 55,
			xp = 5320,
			objective = "Recover the Rothlen Family Brooch from Stratholme for Duke Rothlen in Karazhan.",
			pickup = "Duke Rothlen, inside Lower Karazhan Halls",
			turnin = "Duke Rothlen, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41001, name = "The Secret Recipe", faction = "Both", level = 60, requires = 55,
			xp = 1550,
			objective = "Speak with 'The Cook' in Karazhan.",
			pickup = "Duke Rothlen, inside Lower Karazhan Halls",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41002, name = "The Doorman of Karazhan", faction = "Both", level = 60, requires = 55,
			xp = 1550,
			objective = "Speak with Doorman Montigue in Karazhan.",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "Doorman Montigue, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41003, name = "Charge of Karazhan", faction = "Both", level = 60, requires = 55,
			xp = 2680,
			objective = "Bring 10 Essence of Undeath, 10 Living Essence, and 25 Gold to Doorman Montique in Karazhan.",
			pickup = "Doorman Montigue, inside Lower Karazhan Halls",
			turnin = "Doorman Montigue, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41004, name = "Le Fishe Au Chocolat", faction = "Both", level = 60, requires = 55,
			xp = 3150,
			objective = "Bring the Charge of Karazhan to The Cook in Karazhan.",
			pickup = "Doorman Montigue, inside Lower Karazhan Halls",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
			rewardItems = { { 61666, "Recipe: Le Fishe Au Chocolat", 4 } },
		},
		{
			id = 41062, name = "Scythe of the Goddess", faction = "Both", level = 60, requires = 60,
			xp = 6550,
			objective = "Slay Clawlord Howlfang and report to Lord Ebonlocke. [The Scythe of Elune]",
			pickup = "The Scythe of Elune (dropped by Lord Blackwald II)",
			turnin = "Lord Ebonlocke, inside Lower Karazhan Halls",
			rewardSummary = "",
			startItem = { 61184, "The Scythe of Elune", 5, "Dropped by Lord Blackwald II" },
		},
		{
			id = 41063, name = "Scythe of the Goddess", faction = "Both", level = 60, requires = 60,
			xp = 3550,
			objective = "Find someone in Duskwood who might know more about the Scythe of Elune.",
			pickup = "Lord Ebonlocke, inside Lower Karazhan Halls",
			turnin = "Jitters, Duskwood (18.4, 56.4)",
			rewardSummary = "",
			turninMap = { label = "Jitters — Duskwood", mapID = 1431, targetName = "Jitters", x = 0.1838, y = 0.5635 },
		},
		{
			id = 41083, name = "Suitable Accomodations", faction = "Both", level = 60, requires = 55,
			objective = "Find a Comfortable Pillow for Councilman Kyleson in Karazhan.",
			pickup = "Councilman Kyleson, inside Lower Karazhan Halls",
			turnin = "Councilman Kyleson, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41084, name = "A Drink to Sleep", faction = "Both", level = 60, requires = 55,
			objective = "Speak with someone who may know how to acquire wine for Councilman Kyleson.",
			pickup = "Councilman Kyleson, inside Lower Karazhan Halls",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41085, name = "Spectral Wine", faction = "Both", level = 60, requires = 55,
			objective = "Gather 3 Essence of Death, 5 Flask of Port, and a Ghost Mushroom for The Cook in Karazhan. [Essence of Undeath (3)]",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41086, name = "Wine for Kyleson", faction = "Both", level = 60, requires = 55,
			objective = "Deliver the Spectral Wine to Councilman Kyleson in Karazhan.",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "Councilman Kyleson, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41347, name = "Lost In Time", faction = "Both", level = 60, requires = 60,
			xp = 3200,
			objective = "Countess Tillia Earlwake seeks her stolen necklace. The last time she saw it was in her estate in Stormwind City.",
			pickup = "Countess Tillia Earlwake, inside Lower Karazhan Halls",
			turnin = "Archibald Earlwake, Stormwind City (19.8, 1.7)",
			rewardSummary = "",
			turninMap = { label = "Archibald Earlwake — Stormwind City", mapID = 1453, targetName = "Archibald Earlwake", x = 0.1979, y = 0.0169 },
		},
		{
			id = 41348, name = "Earlwake No More", faction = "Both", level = 60, requires = 60,
			xp = 3200,
			objective = "The lead runs dry, Archibald is of no help. But perhaps the description of the orc he provided can aid in the search for Tillia's necklace.",
			pickup = "Archibald Earlwake, Stormwind City (19.8, 1.7)",
			turnin = "Tattered Journal, Hillsbrad Foothills (76.8, 41.9)",
			rewardSummary = "",
			startMap = { label = "Archibald Earlwake — Stormwind City", mapID = 1453, targetName = "Archibald Earlwake", x = 0.1979, y = 0.0169 },
			turninMap = { label = "Tattered Journal — Hillsbrad Foothills", mapID = 1424, x = 0.7683, y = 0.4186 },
		},
		{
			id = 41349, name = "The Loss At Lordaeron", faction = "Both", level = 60, requires = 60,
			xp = 3200,
			objective = "Analyze the journal and continue your search. [Tattered Journal]",
			pickup = "Tattered Journal, Hillsbrad Foothills (76.8, 41.9)",
			turnin = "Overgrown Mound, Tirisfal Glades (63.0, 63.0)",
			rewardSummary = "",
			startMap = { label = "Tattered Journal — Hillsbrad Foothills", mapID = 1424, x = 0.7683, y = 0.4186 },
			turninMap = { label = "Overgrown Mound — Tirisfal Glades", mapID = 1420, x = 0.6301, y = 0.6302 },
		},
		{
			id = 41350, name = "The Sword Master", faction = "Both", level = 60, requires = 60,
			xp = 3200,
			objective = "Seek H.C. somewhere in Lordaeron. [Broken Lordaeroni Sword]",
			pickup = "Overgrown Mound, Tirisfal Glades (63.0, 63.0)",
			turnin = "Harold Coldsworth, Silverpine Forest (67.2, 24.0)",
			rewardSummary = "",
			startMap = { label = "Overgrown Mound — Tirisfal Glades", mapID = 1420, x = 0.6301, y = 0.6302 },
			turninMap = { label = "Harold Coldsworth — Silverpine Forest", mapID = 1421, targetName = "Harold Coldsworth", x = 0.6717, y = 0.2399 },
		},
		{
			id = 41351, name = "Death In One Strike", faction = "Both", level = 60, requires = 60,
			xp = 8200,
			objective = "Find Razuv Ivaldi and take Tillia's necklace from him. Return it to her in the opera of the Lower Karazhan Halls. [Immaculate Diamond Necklace]",
			pickup = "Harold Coldsworth, Silverpine Forest (67.2, 24.0)",
			turnin = "Countess Tillia Earlwake, inside Lower Karazhan Halls",
			rewardSummary = "",
			startMap = { label = "Harold Coldsworth — Silverpine Forest", mapID = 1421, targetName = "Harold Coldsworth", x = 0.6717, y = 0.2399 },
			rewardItems = { { 41396, "Jeweled Ruby Ring", 1 } },
		},
		{
			id = 41352, name = "Auntie Tillia", faction = "Both", level = 60, requires = 60,
			xp = 3200,
			objective = "Bring the golden ring to Archibald Earlwake in Stormwind Harbor. [Expensive Gold Ring]",
			pickup = "Expensive Gold Ring",
			turnin = "Archibald Earlwake, Stormwind City (19.8, 1.7)",
			rewardSummary = "",
			turninMap = { label = "Archibald Earlwake — Stormwind City", mapID = 1453, targetName = "Archibald Earlwake", x = 0.1979, y = 0.0169 },
			startItem = { 41398, "Expensive Gold Ring", 1, "" },
			rewardItems = { { 41399, "Expensive Gold Ring", 0 } },
		},
		{
			id = 41373, name = "A Chef's Majesty", faction = "Both", level = 60, requires = 60,
			objective = "Find The Cook in Lower Karazhan Halls.",
			pickup = "Recipes of Kezan, inside Tower of Karazhan",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41378, name = "Blood of Vorgendor", faction = "Alliance", level = 60, requires = 60,
			xp = 9550,
			objective = "Gather worgen blood for Fandral Staghelm. He requires blood samples from Karazhan, Gilneas City and Shadowfang Keep. [The Scythe of Elune ; Shadowbane Blood ; Shadowfang Blood ; Darkpelt Blood]",
			pickup = "Arch Druid Fandral Staghelm, Teldrassil (24.5, 48.9)",
			turnin = "Arch Druid Fandral Staghelm, Teldrassil (24.5, 48.9)",
			rewardSummary = "",
			startMap = { label = "Arch Druid Fandral Staghelm — Teldrassil", mapID = 1438, targetName = "Arch Druid Fandral Staghelm", x = 0.2446, y = 0.4886 },
		},
		{
			id = 41381, name = "The Wolf, the Crone and the Scythe", faction = "Horde", level = 60, requires = 60,
			xp = 9550,
			objective = "Gather worgen blood for Magatha Grimtotem. She requires blood samples from Karazhan, Gilneas City and Shadowfang Keep. [The Scythe of Elune ; Shadowbane Blood ; Shadowfang Blood ; Darkpelt Blood]",
			pickup = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			turnin = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			rewardSummary = "",
			startMap = { label = "Magatha Grimtotem — Mulgore", mapID = 1412, targetName = "Magatha Grimtotem", x = 0.4399, y = 0.2313 },
		},
		{
			id = 41344, name = "Comically Large Candle", faction = "Both", level = 61, requires = 60,
			xp = 4800,
			objective = "Recover the Comically Large Candle from Grizikil and return to Big Whiskers in Upper Karazhan.",
			pickup = "Doorman Montigue, inside Lower Karazhan Halls",
			turnin = "Big Whiskers, inside Tower of Karazhan",
			rewardSummary = "",
			rewardItems = { { 92025, "Tome of Polymorph: Rodent", 4 } },
		},
		{
			id = 41374, name = "No Honor Among Chefs", faction = "Both", level = 61, requires = 60,
			objective = "Slay the Ravenous Strigoi in Karazhan Crypts and return to The Cook in Lower Karazhan Halls. [Crumpled Paper]",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "The Cook, inside Lower Karazhan Halls",
			rewardSummary = "",
			rewardItems = { { 92045, "Recipe: Empowering Herbal Salad", 3 } },
		},
})

Add("Maraudon", {
		{
			id = 41943, name = "Foul Waters", faction = "Horde", level = 47, requires = 41,
			xp = 5100,
			objective = "Cleanse the corruptive waters and its source inside of Maraudon and return to Ohona Riverbend at the Earthen Ring in the Stonetalon Mountains. [Noxxion slain ; Lord Vyletongue slain]",
			pickup = "Ohona Riverbend, Stonetalon Mountains (49.3, 69.8)",
			turnin = "Ohona Riverbend, Stonetalon Mountains (49.3, 69.8)",
			rewardSummary = "Earthen Ring +400",
			startMap = { label = "Ohona Riverbend — Stonetalon Mountains", mapID = 1442, targetName = "Ohona Riverbend", x = 0.4927, y = 0.6979 },
			rewardChoice = true, rewardItems = { { 33863, "Spiritwater Orb", 2 }, { 33864, "Drape of Elusiveness", 2 }, { 33865, "Tempestria's Crown", 2 } },
		},
		{
			id = 41052, name = "Harness of Chimaeran", faction = "Alliance", level = 48, requires = 38,
			xp = 5120,
			objective = "Retrieve the Harness of Chimaeran from Maraudon and bring it back to Velos Sharpstrike at Chimaera Roost Vale in Feralas.",
			pickup = "Velos Sharpstrike, Feralas (82.0, 62.4)",
			turnin = "Velos Sharpstrike, Feralas (82.0, 62.4)",
			rewardSummary = "Darnassus +300",
			startMap = { label = "Velos Sharpstrike — Feralas", mapID = 1444, targetName = "Velos Sharpstrike", x = 0.8197, y = 0.6236 },
			rewardItems = { { 61517, "Chimaera's Eye", 3 } },
		},
		{
			id = 41281, name = "Preparation", faction = "Both", level = 48, requires = 34,
			xp = 4700,
			objective = "Recover a slab of Landslide's body from Maraudon and bring it to Thegren near the Ruins of Corthan in the Badlands. [Marbled Stone Slab]",
			pickup = "Thegren, Loch Modan (28.3, 97.8)",
			turnin = "Thegren, Loch Modan (28.3, 97.8)",
			rewardSummary = "",
			startMap = { label = "Thegren — Loch Modan", mapID = 1432, targetName = "Thegren", x = 0.2832, y = 0.9777 },
		},
		{
			id = 41142, name = "Why Not Both?", faction = "Alliance", level = 50, requires = 40,
			xp = 6800,
			objective = "Obtain the Heart of Landslide from the depths of Maraudon, and the Essence of Corrosis from Hateforge Quarry for Frig Thunderforge at Aerie Peak",
			pickup = "Frig Thunderforge, The Hinterlands (10.0, 49.3)",
			turnin = "Frig Thunderforge, The Hinterlands (10.0, 49.3)",
			rewardSummary = "",
			startMap = { label = "Frig Thunderforge — The Hinterlands", mapID = 1425, targetName = "Frig Thunderforge", x = 0.0997, y = 0.4931 },
		},
})

Add("MoltenCore", {
		{
			id = 40762, name = "The Dark Iron Desecrator", faction = "Both", level = 60, requires = 55,
			xp = 500,
			objective = "Collect a Dark Iron Rifle, a Magma Condensor, a Intricate Arcanite Barrel and a Molten Fragment for Bixxle Screwfuse at Bixxle's Storehouse in Tel'Abim.",
			pickup = "Bixxle Screwfuse, Tanaris (95.9, 44.9)",
			turnin = "Bixxle Screwfuse, Tanaris (95.9, 44.9)",
			rewardSummary = "",
			startMap = { label = "Bixxle Screwfuse — Tanaris", mapID = 1446, targetName = "Bixxle Screwfuse", x = 0.9586, y = 0.4487 },
			rewardItems = { { 61068, "Dark Iron Desecrator", 4 } },
		},
		{
			id = 41317, name = "The Rune of Blaz", faction = "Both", level = 60, requires = 50,
			xp = 7750,
			objective = "Obtain a fragment on an elemental attuned to the Rune of Blaz from the Molten Core for Fanzy Sparkspring in Steamwheedle Port. [Glimmering Shard]",
			pickup = "Fanzy Sparkspring, Tanaris (67.2, 22.5)",
			turnin = "Fanzy Sparkspring, Tanaris (67.2, 22.5)",
			rewardSummary = "",
			startMap = { label = "Fanzy Sparkspring — Tanaris", mapID = 1446, targetName = "Fanzy Sparkspring", x = 0.6715, y = 0.2246 },
		},
		{
			id = 41889, name = "Call to Arms: Molten Assault", faction = "Both", level = 60, requires = 60,
			objective = "Collect Molten Scale from Incindis and Signet of Thaurissan from Sorcerer-Thane Thaurissan in the Molten Core.",
			pickup = "Justine Demalier, Stormwind City (55.9, 60.9)",
			turnin = "Justine Demalier, Stormwind City (55.9, 60.9)",
			rewardSummary = "",
			startMap = { label = "Justine Demalier — Stormwind City", mapID = 1453, targetName = "Justine Demalier", x = 0.5586, y = 0.6093 },
			rewardItems = { { 41990, "Molten Supplies Cache", 1 } },
		},
		{
			id = 41892, name = "Call to Arms: Molten Assault", faction = "Both", level = 60, requires = 60,
			objective = "Collect Molten Scale from Incindis and Signet of Thaurissan from Sorcerer-Thane Thaurissan in the Molten Core.",
			pickup = "Overlord Runthak, Durotar (46.2, 6.8)",
			turnin = "Overlord Runthak, Durotar (46.2, 6.8)",
			rewardSummary = "",
			startMap = { label = "Overlord Runthak — Durotar", mapID = 1411, targetName = "Overlord Runthak", x = 0.4619, y = 0.0682 },
			rewardItems = { { 41990, "Molten Supplies Cache", 1 } },
		},
})

Add("RazorfenDowns", {
		{
			id = 41274, name = "Testaments Of True Love", faction = "Both", level = 36, requires = 30,
			xp = 4200,
			objective = "Retrieve mementos of love from all around Azeroth and bring them to Kwee Q. Peddlefeet. [Whitemane's Bracelet of Friendship ; Mordresh's Tempered Groove ; A'lathea's Vow To Elune ; Ladimore's Wedding Ring]",
			pickup = "Kwee Q. Peddlefeet, Silverpine Forest (74.3, 13.2)",
			turnin = "Kwee Q. Peddlefeet, Silverpine Forest (74.3, 13.2)",
			rewardSummary = "",
			startMap = { label = "Kwee Q. Peddlefeet — Silverpine Forest", mapID = 1421, targetName = "Kwee Q. Peddlefeet", x = 0.7426, y = 0.1324 },
			rewardItems = { { 41303, "Lavishly Decorated Container", 1 } },
		},
		{
			id = 41306, name = "It's All Ogre Now", faction = "Both", level = 40, requires = 36,
			xp = 3300,
			objective = "Search for Traxis' lost bodyguard in the Razorfen Downs.",
			pickup = "Traxis, The Barrens (61.8, 38.4)",
			turnin = "Sah'rhee, inside Razorfen Downs",
			rewardSummary = "",
			startMap = { label = "Traxis — The Barrens", mapID = 1413, targetName = "Traxis", x = 0.6176, y = 0.3837 },
		},
		{
			id = 41307, name = "They're Eating It!", faction = "Both", level = 40, requires = 36,
			xp = 4300,
			objective = "Collect the missing cargo of Traxis and deliver it to his contractor in Steamwheedle Port in Tanaris. [Etched Gemstone (8)]",
			pickup = "Sah'rhee, inside Razorfen Downs",
			turnin = "Fanzy Sparkspring, Tanaris (67.2, 22.5)",
			rewardSummary = "",
			turninMap = { label = "Fanzy Sparkspring — Tanaris", mapID = 1446, targetName = "Fanzy Sparkspring", x = 0.6715, y = 0.2246 },
		},
		{
			id = 40995, name = "The Powers Beyond", faction = "Horde", level = 44, requires = 38,
			xp = 4700,
			objective = "Venture into Razorfen Downs, slay Amnennar the Coldbringer and retrieve his phylactery for Dark Bishop Mordren at Stillward Church in Gilneas. [Obsidian Phylactery]",
			pickup = "Dark Bishop Mordren, Gilneas",
			turnin = "Dark Bishop Mordren, Gilneas",
			rewardSummary = "Undercity +300",
		},
})

Add("RazorfenKraul", {
		{
			id = 41759, name = "The Gnarled Bramblehide", faction = "Alliance", level = 31, requires = 25,
			xp = 3300,
			objective = "Gather 3 Gnarled Brambleroots from the Bramblehide elementals within Razorfen Kraul for Calaran Windseeker at Thalanaar in Feralas.",
			pickup = "Calaran Windseeker, Feralas (88.7, 44.9)",
			turnin = "Calaran Windseeker, Feralas (88.7, 44.9)",
			rewardSummary = "",
			startMap = { label = "Calaran Windseeker — Feralas", mapID = 1444, targetName = "Calaran Windseeker", x = 0.8867, y = 0.4494 },
			rewardChoice = true, rewardItems = { { 41854, "Wildbranch Leggings", 2 }, { 41855, "Fenweave Gloves", 2 } },
		},
		{
			id = 41758, name = "Tainted Brambleheart", faction = "Horde", level = 32, requires = 25,
			xp = 3300,
			objective = "Destroy the living embodiment of natural corruption within the depths of Razorfen Kraul, and bring the Tainted Brambleheart to Kym Wildmane in Thunderbluff.",
			pickup = "Kym Wildmane, Mulgore (45.5, 22.9)",
			turnin = "Kym Wildmane, Mulgore (45.5, 22.9)",
			rewardSummary = "",
			startMap = { label = "Kym Wildmane — Mulgore", mapID = 1412, targetName = "Kym Wildmane", x = 0.4547, y = 0.2289 },
			rewardChoice = true, rewardItems = { { 41854, "Wildbranch Leggings", 2 }, { 41855, "Fenweave Gloves", 2 } },
		},
})

Add("ScarletMonasteryArmory", {
		{
			id = 41368, name = "Reminiscent of Steel", faction = "Horde", level = 39, requires = 33,
			xp = 1400,
			objective = "Slay Armory Quartermaster Daghelm and return Basil's journal to him in Undercity. [Journal of Basil Frye]",
			pickup = "Basil Frye, Undercity (60.3, 29.2)",
			turnin = "Basil Frye, Undercity (60.3, 29.2)",
			rewardSummary = "Undercity +150",
			startMap = { label = "Basil Frye — Undercity", mapID = 1458, targetName = "Basil Frye", x = 0.6027, y = 0.2921 },
			rewardChoice = true, rewardItems = { { 7964, "Solid Sharpening Stone", 1 }, { 7965, "Solid Weightstone", 1 } },
		},
})

Add("ScarletMonasteryCathedral", {
		{
			id = 41274, name = "Testaments Of True Love", faction = "Both", level = 36, requires = 30,
			xp = 4200,
			objective = "Retrieve mementos of love from all around Azeroth and bring them to Kwee Q. Peddlefeet. [Whitemane's Bracelet of Friendship ; Mordresh's Tempered Groove ; A'lathea's Vow To Elune ; Ladimore's Wedding Ring]",
			pickup = "Kwee Q. Peddlefeet, Silverpine Forest (74.3, 13.2)",
			turnin = "Kwee Q. Peddlefeet, Silverpine Forest (74.3, 13.2)",
			rewardSummary = "",
			startMap = { label = "Kwee Q. Peddlefeet — Silverpine Forest", mapID = 1421, targetName = "Kwee Q. Peddlefeet", x = 0.7426, y = 0.1324 },
			rewardItems = { { 41303, "Lavishly Decorated Container", 1 } },
		},
		{
			id = 40233, name = "The Orb of Kaladus", faction = "Alliance", level = 38, requires = 30,
			xp = 3550,
			objective = "Venture within the Scarlet Monastery and find the Orb of Kaladus, retrieve it, and return to Watch Paladin Janathos at Sorrowguard Keep.",
			pickup = "Watch Paladin Janathos, Deadwind Pass (57.8, 31.6)",
			turnin = "Watch Paladin Janathos, Deadwind Pass (57.8, 31.6)",
			rewardSummary = "Stormwind +250",
			startMap = { label = "Watch Paladin Janathos — Deadwind Pass", mapID = 1430, targetName = "Watch Paladin Janathos", x = 0.5779, y = 0.3164 },
			rewardChoice = true, rewardItems = { { 60316, "Truthkeeper Mantle", 3 }, { 60317, "Lightgraced Mallet", 3 }, { 60318, "Sorrowguard Clutch", 3 } },
		},
		{
			id = 41305, name = "Gold Is The Goblin's Heart", faction = "Both", level = 40, requires = 32,
			xp = 3700,
			objective = "Tacknazz needs a golden necklace and a giant ruby from the Scarlet Monastery. [Giant Scarlet Ruby ; Shimmering Gold Necklace]",
			pickup = "Tacknazz Copperfire, Durotar (57.3, 26.5)",
			turnin = "Tacknazz Copperfire, Durotar (57.3, 26.5)",
			rewardSummary = "",
			startMap = { label = "Tacknazz Copperfire — Durotar", mapID = 1411, targetName = "Tacknazz Copperfire", x = 0.5733, y = 0.2651 },
			rewardItems = { { 70139, "Plans: Delicate Mithril Amulet", 1 } },
		},
		{
			id = 40935, name = "Scarlet Corruption", faction = "Alliance", level = 44, requires = 35,
			xp = 3800,
			objective = "Discover the truth about the fate of High Inquisitor Fairbanks for Brother Elias at Shademore Tavern in Gilneas.",
			pickup = "Brother Elias, Gilneas",
			turnin = "Brother Elias, Gilneas",
			rewardSummary = "",
			rewardItems = { { 61478, "Ring of Holy Sacrament", 2 } },
		},
})

Add("ScarletMonasteryGraveyard", {
		{
			id = 60116, name = "Paint the Roses Red", faction = "Horde", level = 29, requires = 27,
			xp = 2950,
			objective = "Eliminate the Scarlet forces outside the Scarlet Monastery, then return to Deathguard Burgess in Brill. [Scarlet Scout slain (5) ; Scarlet Preserver slain (5) ; Scarlet Sentry slain (10)]",
			pickup = "Deathguard Burgess, Tirisfal Glades (61.0, 52.0)",
			turnin = "Deathguard Burgess, Tirisfal Glades (61.0, 52.0)",
			rewardSummary = "",
			startMap = { label = "Deathguard Burgess — Tirisfal Glades", mapID = 1420, targetName = "Deathguard Burgess", x = 0.6095, y = 0.5203 },
			rewardChoice = true, rewardItems = { { 51832, "Nathrezim Wedge", 3 }, { 51833, "Femur Staff", 3 }, { 51834, "Scarlet Pillar", 3 } },
		},
})

Add("Scholomance", {
		{
			id = 41336, name = "An Unseen Obstacle", faction = "Both", level = 58, requires = 50,
			xp = 5400,
			objective = "Collect a substitute rune from the Scholomance for The Artificer in Desolace. [Rune of Ferh]",
			pickup = "The Artificer, Desolace (38.1, 30.0)",
			turnin = "The Artificer, Desolace (38.1, 30.0)",
			rewardSummary = "",
			startMap = { label = "The Artificer — Desolace", mapID = 1443, targetName = "The Artificer", x = 0.3806, y = 0.2999 },
			rewardItems = { { 70211, "Plans: Golden Runed Ring", 4 } },
		},
})

Add("ShadowfangKeep", {
		{
			id = 41366, name = "Too Late to Prelate", faction = "Horde", level = 22, requires = 16,
			xp = 2000,
			objective = "Slay Prelate Ironmane and return to Father Brightcopf in Glenshire.",
			pickup = "Father Brightcopf, Tirisfal Glades (20.9, 68.7)",
			turnin = "Father Brightcopf, Tirisfal Glades (20.9, 68.7)",
			rewardSummary = "Undercity +150",
			startMap = { label = "Father Brightcopf — Tirisfal Glades", mapID = 1420, targetName = "Father Brightcopf", x = 0.2085, y = 0.6866 },
			rewardItems = { { 70225, "Necklace of Redemption", 2 } },
		},
		{
			id = 60109, name = "The Missing Sorcerer", faction = "Alliance", level = 24, requires = 22,
			xp = 2000,
			objective = "High Sorcerer Andromath wants you to travel to Shadowfang Keep in Silverpine Forest and find out what happened to Sorcerer Ashcrombe.",
			pickup = "High Sorcerer Andromath, Stormwind City (37.6, 81.6)",
			turnin = "Sorcerer Ashcrombe, inside Shadowfang Keep",
			rewardSummary = "Stormwind +250",
			startMap = { label = "High Sorcerer Andromath — Stormwind City", mapID = 1453, targetName = "High Sorcerer Andromath", x = 0.3756, y = 0.8157 },
		},
		{
			id = 40281, name = "Into The Jaws", faction = "Horde", level = 25, requires = 15,
			xp = 970,
			objective = "Find Melenas' Belongings in the Shadowfang Keep Library and return them to Pierce Shackleton in the Undercity.",
			pickup = "Pierce Shackleton, Tirisfal Glades (66.0, 67.9)",
			turnin = "Pierce Shackleton, Tirisfal Glades (66.0, 67.9)",
			rewardSummary = "Undercity +100",
			startMap = { label = "Pierce Shackleton — Tirisfal Glades", mapID = 1420, targetName = "Pierce Shackleton", x = 0.6595, y = 0.6793 },
		},
		{
			id = 60108, name = "Arugal's Folly", faction = "Alliance", level = 27, requires = 22,
			xp = 3300,
			objective = "High Sorcerer Andromath has tasked you with the death of Archmage Arugal. Return to him when you're done.",
			pickup = "High Sorcerer Andromath, Stormwind City (37.6, 81.6)",
			turnin = "High Sorcerer Andromath, Stormwind City (37.6, 81.6)",
			rewardSummary = "Stormwind +200",
			startMap = { label = "High Sorcerer Andromath — Stormwind City", mapID = 1453, targetName = "High Sorcerer Andromath", x = 0.3756, y = 0.8157 },
			rewardItems = { { 51805, "Signet of Arugal", 3 } },
		},
		{
			id = 41378, name = "Blood of Vorgendor", faction = "Alliance", level = 60, requires = 60,
			xp = 9550,
			objective = "Gather worgen blood for Fandral Staghelm. He requires blood samples from Karazhan, Gilneas City and Shadowfang Keep. [The Scythe of Elune ; Shadowbane Blood ; Shadowfang Blood ; Darkpelt Blood]",
			pickup = "Arch Druid Fandral Staghelm, Teldrassil (24.5, 48.9)",
			turnin = "Arch Druid Fandral Staghelm, Teldrassil (24.5, 48.9)",
			rewardSummary = "",
			startMap = { label = "Arch Druid Fandral Staghelm — Teldrassil", mapID = 1438, targetName = "Arch Druid Fandral Staghelm", x = 0.2446, y = 0.4886 },
		},
		{
			id = 41381, name = "The Wolf, the Crone and the Scythe", faction = "Horde", level = 60, requires = 60,
			xp = 9550,
			objective = "Gather worgen blood for Magatha Grimtotem. She requires blood samples from Karazhan, Gilneas City and Shadowfang Keep. [The Scythe of Elune ; Shadowbane Blood ; Shadowfang Blood ; Darkpelt Blood]",
			pickup = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			turnin = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			rewardSummary = "",
			startMap = { label = "Magatha Grimtotem — Mulgore", mapID = 1412, targetName = "Magatha Grimtotem", x = 0.4399, y = 0.2313 },
		},
})

Add("StormwindVault", {
		{
			id = 41518, name = "Mastery of Staves", faction = "Both", level = 58, requires = 55,
			xp = 2200,
			objective = "Present Sakgoth with an Ancient Warfare Text and 250 Gold to gain access to knowledge of the martial arts. He awaits on Fray Island in the Barrens.",
			pickup = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			turnin = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			rewardSummary = "",
			note = "Eleven weapon masteries are taught on Fray Island in the Barrens (staves, thrown weapons, guns, crossbows, bows, polearms, swords, hammers, axes, fist weapons, daggers). Each one costs an Ancient Warfare Text.",
			startMap = { label = "Sakgoth Ironjaw — The Barrens", mapID = 1413, targetName = "Sakgoth Ironjaw", x = 0.6874, y = 0.4814 },
			rewardItems = { { 70232, "Mastery of Staves", 3 } },
		},
		{
			id = 41550, name = "The Ripper", faction = "Both", level = 58, requires = 55,
			xp = 4200,
			objective = "Deliver the Pouch of Surgical Daggers to Mathias Brightheart on Fray Island in the Barrens.",
			pickup = "Nora Steamsight, The Barrens (68.7, 49.2)",
			turnin = "Mathias Brightheart, The Barrens (69.0, 48.2)",
			rewardSummary = "",
			startMap = { label = "Nora Steamsight — The Barrens", mapID = 1413, targetName = "Nora Steamsight", x = 0.6866, y = 0.4916 },
			turninMap = { label = "Mathias Brightheart — The Barrens", mapID = 1413, targetName = "Mathias Brightheart", x = 0.6902, y = 0.4817 },
		},
		{
			id = 41890, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Overlord Runthak, Durotar (46.2, 6.8)",
			turnin = "Overlord Runthak, Durotar (46.2, 6.8)",
			rewardSummary = "",
			startMap = { label = "Overlord Runthak — Durotar", mapID = 1411, targetName = "Overlord Runthak", x = 0.4619, y = 0.0682 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 41897, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Justine Demalier, Stormwind City (55.9, 60.9)",
			turnin = "Justine Demalier, Stormwind City (55.9, 60.9)",
			rewardSummary = "",
			startMap = { label = "Justine Demalier — Stormwind City", mapID = 1453, targetName = "Justine Demalier", x = 0.5586, y = 0.6093 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 41357, name = "The Enemy Lays", faction = "Both", level = 62, requires = 60,
			xp = 5600,
			objective = "Bring the Core of Arc'Tiras back to Al'Dorel",
			pickup = "Al'Dorel, Winterspring (56.2, 44.6)",
			turnin = "Al'Dorel, Winterspring (56.2, 44.6)",
			rewardSummary = "",
			startMap = { label = "Al'Dorel — Winterspring", mapID = 1452, targetName = "Al'Dorel", x = 0.5619, y = 0.4461 },
		},
		{
			id = 40425, name = "The Tome of Arcane Intricacies and Magical Phenomenon IX", faction = "Alliance", level = 63, requires = 58,
			xp = 6500,
			objective = "Recover the Tome of Arcane Intricacies and Magical Phenomenon IX for Mazen Mac'Nadir in Stormwind.",
			pickup = "Mazen Mac'Nadir, Stormwind City (41.6, 64.3)",
			turnin = "Mazen Mac'Nadir, Stormwind City (41.6, 64.3)",
			rewardSummary = "Stormwind +200",
			startMap = { label = "Mazen Mac'Nadir — Stormwind City", mapID = 1453, targetName = "Mazen Mac'Nadir", x = 0.4158, y = 0.6428 },
			rewardItems = { { 60622, "Ring of the Academy", 3 } },
		},
		{
			id = 40426, name = "Recovering Vault Shackles", faction = "Alliance", level = 63, requires = 58,
			xp = 6500,
			objective = "Within the Stormwind Vault, slay Runic Constructs for 2 Runic Shackles, return them to Koli Steamheart.",
			pickup = "Koli Steamheart, Stormwind City (54.5, 47.1)",
			turnin = "Koli Steamheart, Stormwind City (54.5, 47.1)",
			rewardSummary = "Stormwind +350",
			startMap = { label = "Koli Steamheart — Stormwind City", mapID = 1453, targetName = "Koli Steamheart", x = 0.5453, y = 0.471 },
		},
		{
			id = 40427, name = "Ending Arc'Tiras", faction = "Alliance", level = 63, requires = 58,
			xp = 6500,
			objective = "Venture deep within The Stormwind Vault, find Arc'tiras, and slay him for the good of Stormwind. When done, return to Pepin Ainsworth.",
			pickup = "Pepin Ainsworth, Stormwind City (54.5, 47.2)",
			turnin = "Pepin Ainsworth, Stormwind City (54.5, 47.2)",
			rewardSummary = "Stormwind +500",
			startMap = { label = "Pepin Ainsworth — Stormwind City", mapID = 1453, targetName = "Pepin Ainsworth", x = 0.5445, y = 0.4721 },
			rewardChoice = true, rewardItems = { { 60624, "Goldplated Royal Crossbow", 3 }, { 60625, "Golden Gauntlets of Stormwind", 3 }, { 60626, "Regal Goldthreaded Sash", 3 } },
		},
		{
			id = 41138, name = "Recovering Vault Shackles", faction = "Horde", level = 63, requires = 58,
			xp = 6500,
			objective = "Within the Stormwind Vault, slay Runic Constructs for 2 Runic Shackles, return them to Koli Steamheart.",
			pickup = "Pepin Ainsworth, Stormwind City (54.5, 47.2)",
			turnin = "Pepin Ainsworth, Stormwind City (54.5, 47.2)",
			rewardSummary = "",
			startMap = { label = "Pepin Ainsworth — Stormwind City", mapID = 1453, targetName = "Pepin Ainsworth", x = 0.5445, y = 0.4721 },
		},
		{
			id = 41139, name = "Ending Arc'Tiras", faction = "Horde", level = 63, requires = 58,
			xp = 6500,
			objective = "Venture deep within The Stormwind Vault, find Arc'tiras, and slay him. When done, return to Pepin Ainsworth.",
			pickup = "Koli Steamheart, Stormwind City (54.5, 47.1)",
			turnin = "Koli Steamheart, Stormwind City (54.5, 47.1)",
			rewardSummary = "",
			startMap = { label = "Koli Steamheart — Stormwind City", mapID = 1453, targetName = "Koli Steamheart", x = 0.5453, y = 0.471 },
			rewardChoice = true, rewardItems = { { 60624, "Goldplated Royal Crossbow", 3 }, { 60625, "Golden Gauntlets of Stormwind", 3 }, { 60626, "Regal Goldthreaded Sash", 3 } },
		},
})

Add("StormwroughtRuins", {
		{
			id = 41824, name = "Mycellakos", faction = "Horde", level = 33, requires = 27,
			xp = 3600,
			objective = "Slay Mycellakos and bring back Core of Mycellakos back to Uda'pe Sungrass in Stormbreaker Point. [Heart of Mycellakos]",
			pickup = "Uda'pe Sungrass",
			turnin = "Uda'pe Sungrass",
			rewardSummary = "Thunder Bluff +100",
		},
		{
			id = 41760, name = "Skull And Bones", faction = "Both", level = 34, requires = 28,
			xp = 3600,
			objective = "Enter Stormwrought Castle and retrieve the Balor Sigil Ring for Lord Olivert Grahan in his estate on western Balor.",
			pickup = "Lord Olivert Grahan",
			turnin = "Lord Olivert Grahan",
			rewardSummary = "",
			rewardItems = { { 58073, "Grahan Family Seal", 2 } },
		},
		{
			id = 41814, name = "The Late Duke Balor", faction = "Both", level = 34, requires = 28,
			xp = 3500,
			objective = "Return the Crown of Balor to Olmir Halfhorn.",
			pickup = "Olmir Halfhorn",
			turnin = "Olmir Halfhorn",
			rewardSummary = "",
			rewardChoice = true, rewardItems = { { 58261, "Drinking Halfhorn", 3 }, { 58262, "Enchanted Glass Kopis", 3 } },
		},
		{
			id = 41821, name = "Innocence Lost", faction = "Horde", level = 34, requires = 28,
			xp = 3600,
			objective = "Slay Remains of the Innocent and return to O'jin in Stormbreaker Point.",
			pickup = "O'jin",
			turnin = "O'jin",
			rewardSummary = "Darkspear Trolls +100",
		},
		{
			id = 41844, name = "The Dead Can’t Complain", faction = "Both", level = 34, requires = 28,
			xp = 2800,
			objective = "Rikki Fizmask wants you to pillage the Stormwrought Ruins on Balor and return to her at the Gullwing Wreckage. [Balorian Treasure (10)]",
			pickup = "Rikki Fizmask",
			turnin = "Rikki Fizmask",
			rewardSummary = "Steamwheedle Cartel +100",
			rewardItems = { { 58281, "Trusty Goblin Shiv", 2 } },
		},
		{
			id = 41825, name = "The Matron Will Know", faction = "Horde", level = 35, requires = 29,
			xp = 2000,
			objective = "Bring the Core of Mycellakos to Magatha Grimtotem in The Elder Rise, Thunder Bluff. [Heart of Mycellakos]",
			pickup = "Uda'pe Sungrass",
			turnin = "Magatha Grimtotem, Mulgore (44.0, 23.1)",
			rewardSummary = "",
			turninMap = { label = "Magatha Grimtotem — Mulgore", mapID = 1412, targetName = "Magatha Grimtotem", x = 0.4399, y = 0.2313 },
			rewardChoice = true, rewardItems = { { 58268, "Left", 3 }, { 58269, "Right", 3 }, { 58270, "Totem of An'she", 3 } },
		},
		{
			id = 41842, name = "Antiquities", faction = "Alliance", level = 35, requires = 29,
			xp = 3200,
			objective = "Recover ‘Compendium of Successful Trade’ within Stormwrought Castle for Noppsy Spickerspan at the SI:7 Outpost on Balor.",
			pickup = "Noppsy Spickerspan",
			turnin = "Noppsy Spickerspan",
			rewardSummary = "Stormwind +100",
			rewardChoice = true, rewardItems = { { 58279, "Antiquated Slasher", 2 }, { 58280, "Chainmail of Many Pockets", 2 } },
		},
		{
			id = 41843, name = "Assassin In Training", faction = "Alliance", level = 35, requires = 29,
			xp = 3100,
			objective = "Thin out the chain of command within Stormwrought Ruins and return to Nippsy Spickerspan in the SI:7 Outpost on Balor. [Oronok Torn-Heart slain ; Chieftain Stormsong slain ; Stormreaver Battlemaster slain (12)]",
			pickup = "Nippsy Spickerspan",
			turnin = "Nippsy Spickerspan",
			rewardSummary = "Stormwind +100",
		},
		{
			id = 41730, name = "The Power of Uth'okk", faction = "Horde", level = 38, requires = 30,
			xp = 3450,
			objective = "Slay Oronok Torn-Heart and recover the Pendant of Uth'okk from Stormwrought Ruins for Far Seer Mothang at Shatterblade Post in Grim Reaches.",
			pickup = "Far Seer Mothang",
			turnin = "Far Seer Mothang",
			rewardSummary = "",
		},
		{
			id = 41787, name = "Heart of Darkness", faction = "Both", level = 38, requires = 32,
			xp = 3600,
			objective = "Stop the Shadow Council in the Stormwrought Ruins. [Ighal'for slain ; Mergothid slain]",
			pickup = "Verona Gillian",
			turnin = "Verona Gillian",
			rewardSummary = "",
			rewardChoice = true, rewardItems = { { 58080, "Rufus' Trusty Tankard", 3 }, { 58081, "Kinrial's Scalpel", 3 }, { 58082, "Noppsy's Compendium", 3 }, { 58083, "Nippsy's Precision Rifle", 3 } },
		},
		{
			id = 41833, name = "It Can't Rain All the Time", faction = "Horde", level = 38, requires = 32,
			xp = 4200,
			objective = "Slay Dagar the Glutton, Oronok Torn-Heart, Ighal'for and return to Kilrogg Deadeye in Stormbreaker Point.",
			pickup = "Kilrogg Deadeye",
			turnin = "Kilrogg Deadeye",
			rewardSummary = "Orgrimmar +200",
		},
		{
			id = 41840, name = "All That Is Left", faction = "Alliance", level = 38, requires = 32,
			xp = 1200,
			objective = "Bring the wooden toy sword to someone that knew its owner. You may have luck in Northwind, where all of this started. [Etched Toy Sword]",
			pickup = "Etched Toy Sword (dropped by Remains of the Innocent)",
			turnin = "Judith Flenning",
			rewardSummary = "Stormwind +100",
			startItem = { 41938, "Etched Toy Sword", 1, "Dropped by Remains of the Innocent" },
		},
		{
			id = 41841, name = "Artifact of the Dark Lady", faction = "Horde", level = 38, requires = 32,
			xp = 1200,
			objective = "Deliver the Bloodstone Pendant to Lady Sylvanas Windrunner in Undercity. [Broken Bloodstone Pendant]",
			pickup = "Broken Bloodstone Pendant (dropped by Ighal'for)",
			turnin = "Lady Sylvanas Windrunner, Silverpine Forest (74.6, 13.4)",
			rewardSummary = "Undercity +100",
			turninMap = { label = "Lady Sylvanas Windrunner — Silverpine Forest", mapID = 1421, targetName = "Lady Sylvanas Windrunner", x = 0.7462, y = 0.1345 },
			startItem = { 41939, "Broken Bloodstone Pendant", 1, "Dropped by Ighal'for" },
			rewardChoice = true, rewardItems = { { 58277, "Lady Winter's Touch", 2 }, { 58278, "Ring of Judgement", 2 } },
		},
		{
			id = 41845, name = "The Will of Balor", faction = "Both", level = 38, requires = 32,
			xp = 3100,
			objective = "Slay the succubus keeping hold over Arthur’s soul and return it to him in the throne room of Stormwrough Castle. [Arthur's Soul Fragment]",
			pickup = "Arthur Vandris, inside Stormwrought Ruins",
			turnin = "Arthur Vandris, inside Stormwrought Ruins",
			rewardSummary = "",
		},
		{
			id = 41879, name = "Crystal Clear Impression", faction = "Both", level = 38, requires = 34,
			xp = 3500,
			objective = "Find a Stormwrought Crystal for Grukson Slatebeard at Slatebeard's Forge.",
			pickup = "Grukson Slatebeard",
			turnin = "Grukson Slatebeard",
			rewardSummary = "Ironforge +300  •  Wildhammer Clan +300",
			rewardItems = { { 41980, "Slatebeard Amulet", 2 } },
		},
})

Add("Stratholme", {
		{
			id = 41000, name = "Rothlen Family Brooch", faction = "Both", level = 60, requires = 55,
			xp = 5320,
			objective = "Recover the Rothlen Family Brooch from Stratholme for Duke Rothlen in Karazhan.",
			pickup = "Duke Rothlen, inside Lower Karazhan Halls",
			turnin = "Duke Rothlen, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
})

Add("TheBlackMorass", {
		{
			id = 41518, name = "Mastery of Staves", faction = "Both", level = 58, requires = 55,
			xp = 2200,
			objective = "Present Sakgoth with an Ancient Warfare Text and 250 Gold to gain access to knowledge of the martial arts. He awaits on Fray Island in the Barrens.",
			pickup = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			turnin = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)",
			rewardSummary = "",
			note = "Eleven weapon masteries are taught on Fray Island in the Barrens (staves, thrown weapons, guns, crossbows, bows, polearms, swords, hammers, axes, fist weapons, daggers). Each one costs an Ancient Warfare Text.",
			startMap = { label = "Sakgoth Ironjaw — The Barrens", mapID = 1413, targetName = "Sakgoth Ironjaw", x = 0.6874, y = 0.4814 },
			rewardItems = { { 70232, "Mastery of Staves", 3 } },
		},
		{
			id = 41535, name = "Appreciated in Time", faction = "Both", level = 58, requires = 55,
			xp = 4200,
			objective = "Return the Time-Worn Spear to Mathias Brightheart, on Fray Island.",
			pickup = "Nora Steamsight, The Barrens (68.7, 49.2)",
			turnin = "Mathias Brightheart, The Barrens (69.0, 48.2)",
			rewardSummary = "",
			startMap = { label = "Nora Steamsight — The Barrens", mapID = 1413, targetName = "Nora Steamsight", x = 0.6866, y = 0.4916 },
			turninMap = { label = "Mathias Brightheart — The Barrens", mapID = 1413, targetName = "Mathias Brightheart", x = 0.6902, y = 0.4817 },
		},
		{
			id = 40340, name = "Corrupted Sand", faction = "Both", level = 60, requires = 58,
			objective = "Collect a Corrupted Sand for Dronormu in the Caverns of Time.",
			pickup = "Dronormu, Tanaris (63.5, 57.6)",
			turnin = "Dronormu, Tanaris (63.5, 57.6)",
			rewardSummary = "Wardens of Time +15",
			note = "Repeatable quest.",
			startMap = { label = "Dronormu — Tanaris", mapID = 1446, targetName = "Dronormu", x = 0.6351, y = 0.5765 },
		},
		{
			id = 40341, name = "Sand in Bulk", faction = "Both", level = 60, requires = 58,
			objective = "Collect 10 Corrupted Sand for Dronormu in the Caverns of Time.",
			pickup = "Dronormu, Tanaris (63.5, 57.6)",
			turnin = "Dronormu, Tanaris (63.5, 57.6)",
			rewardSummary = "Wardens of Time +175",
			note = "Repeatable quest.",
			startMap = { label = "Dronormu — Tanaris", mapID = 1446, targetName = "Dronormu", x = 0.6351, y = 0.5765 },
		},
		{
			id = 40342, name = "The Bronze Betrayal", faction = "Both", level = 60, requires = 58,
			objective = "Slay Chronar, and bring his head to Tyvadrius in the Caverns of Time. [Head of Chronar]",
			pickup = "Tyvadrius, Tanaris (59.2, 60.1)",
			turnin = "Tyvadrius, Tanaris (59.2, 60.1)",
			rewardSummary = "Wardens of Time +250",
			startMap = { label = "Tyvadrius — Tanaris", mapID = 1446, targetName = "Tyvadrius", x = 0.5916, y = 0.6015 },
			rewardChoice = true, rewardItems = { { 60497, "Pendant of Tyvadrius", 3 }, { 60498, "Halberd of the Bronze Defender", 3 }, { 60499, "Ring of Tyvadrius", 3 } },
		},
		{
			id = 41890, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Overlord Runthak, Durotar (46.2, 6.8)",
			turnin = "Overlord Runthak, Durotar (46.2, 6.8)",
			rewardSummary = "",
			startMap = { label = "Overlord Runthak — Durotar", mapID = 1411, targetName = "Overlord Runthak", x = 0.4619, y = 0.0682 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 41897, name = "Call to Arms: Dungeon Delving", faction = "Both", level = 60, requires = 60,
			objective = "Collect 25 Crests of Valor from dungeon bosses. [Crest of Valor (25)]",
			pickup = "Justine Demalier, Stormwind City (55.9, 60.9)",
			turnin = "Justine Demalier, Stormwind City (55.9, 60.9)",
			rewardSummary = "",
			startMap = { label = "Justine Demalier — Stormwind City", mapID = 1453, targetName = "Justine Demalier", x = 0.5586, y = 0.6093 },
			rewardItems = { { 41986, "War Supplies Cache", 1 } },
		},
		{
			id = 80604, name = "A Journey Into The Caverns", faction = "Both", level = 60, requires = 60,
			objective = "Travel to the Caverns of Time and speak to Chromie.",
			pickup = "Chromie, Western Plaguelands (39.4, 66.8)",
			turnin = "Chromie, Tanaris (57.5, 59.1)",
			rewardSummary = "Brood of Nozdormu +25",
			startMap = { label = "Chromie — Western Plaguelands", mapID = 1422, targetName = "Chromie", x = 0.3943, y = 0.6679 },
			turninMap = { label = "Chromie — Tanaris", mapID = 1446, targetName = "Chromie", x = 0.5753, y = 0.5909 },
		},
		{
			id = 80605, name = "The First Opening of The Dark Portal", faction = "Both", level = 60, requires = 60,
			objective = "Enter the Timeways into Black Morass's past and slay Antnormi. Bring her head to Kheyna. [Antnormi's Head]",
			pickup = "Chromie, Tanaris (57.5, 59.1)",
			turnin = "Kheyna Spinpistol, Tanaris (57.5, 59.2)",
			rewardSummary = "Brood of Nozdormu +500",
			startMap = { label = "Chromie — Tanaris", mapID = 1446, targetName = "Chromie", x = 0.5753, y = 0.5909 },
			turninMap = { label = "Kheyna Spinpistol — Tanaris", mapID = 1446, targetName = "Kheyna Spinpistol", x = 0.5753, y = 0.5917 },
			rewardChoice = true, rewardItems = { { 82950, "X-51 Arcane Ocular Implants", 3 }, { 82951, "X-52 Stealth Ocular Implants", 3 }, { 82952, "X-53 Ranger Ocular Implants", 3 }, { 82953, "X-54 Guardian Ocular Implants", 3 } },
		},
})

Add("TheDeadmines", {
		{
			id = 55005, name = "Prototype Thievery", faction = "Horde", level = 18, requires = 16,
			xp = 1350,
			objective = "Bring the Prototype Shredder X0-1 Schematic to Wrix Ozzlenut.",
			pickup = "Wrix Ozzlenut, Durotar (58.3, 25.7)",
			turnin = "Wrix Ozzlenut, Durotar (58.3, 25.7)",
			rewardSummary = "Durotar Labor Union +250",
			startMap = { label = "Wrix Ozzlenut — Durotar", mapID = 1411, targetName = "Wrix Ozzlenut", x = 0.5828, y = 0.2571 },
			rewardChoice = true, rewardItems = { { 81316, "Foe Chopper", 2 }, { 81317, "Shining Electro-lantern", 2 } },
		},
		{
			id = 40478, name = "The Harvest Golem Mystery", faction = "Alliance", level = 19, requires = 15,
			xp = 1550,
			objective = "Venture into the Deadmines and slay the Masterpiece Harvester. Once done, return to Maltimor Gartside at the Gartside Plot in Westfall.",
			pickup = "Maltimor Gartside, Westfall (31.3, 37.6)",
			turnin = "Maltimor Gartside, Westfall (31.3, 37.6)",
			rewardSummary = "Stormwind +150",
			startMap = { label = "Maltimor Gartside — Westfall", mapID = 1436, targetName = "Maltimor Gartside", x = 0.3128, y = 0.3759 },
			rewardChoice = true, rewardItems = { { 60684, "Tinkering Belt", 2 }, { 60685, "Safety Wraps", 2 }, { 60686, "Harvest Golem Arm", 2 } },
		},
		{
			id = 41392, name = "Turning Off The Tap", faction = "Alliance", level = 20, requires = 14,
			xp = 1550,
			objective = "Infiltrate the Deadmines in Westfall and acquire Voss' Sizzling Brew.",
			pickup = "Renzik \"The Shiv\", Stormwind City (75.8, 60.3)",
			turnin = "Renzik \"The Shiv\", Stormwind City (75.8, 60.3)",
			rewardSummary = "Stormwind +100",
			startMap = { label = "Renzik \"The Shiv\" — Stormwind City", mapID = 1453, targetName = "Renzik \"The Shiv\"", x = 0.758, y = 0.6026 },
			rewardChoice = true, rewardItems = { { 70239, "Operative Cloak", 2 }, { 70240, "Cuffs of Integrity", 2 } },
		},
		{
			id = 40396, name = "Captain Grayson's Revenge", faction = "Both", level = 22, requires = 15,
			xp = 1950,
			objective = "End Cookie. [Grayson's Pendant]",
			pickup = "Captain Grayson, Westfall (30.0, 86.0)",
			turnin = "Captain Grayson, Westfall (30.0, 86.0)",
			rewardSummary = "",
			startMap = { label = "Captain Grayson — Westfall", mapID = 1436, targetName = "Captain Grayson", x = 0.3002, y = 0.8602 },
			rewardItems = { { 70070, "Grayson's Hat", 2 } },
		},
})

Add("TheStockade", {
		{
			id = 55221, name = "The Stockade Search", faction = "Alliance", level = 24, requires = 18,
			xp = 2075,
			objective = "Delve into the Stockades and find information on Martin Corinth. Report your findings to Mathias Shaw. [Martin Corinth's Information]",
			pickup = "Master Mathias Shaw, Stormwind City (75.8, 59.8)",
			turnin = "Master Mathias Shaw, Stormwind City (75.8, 59.8)",
			rewardSummary = "Stormwind +150",
			startMap = { label = "Master Mathias Shaw — Stormwind City", mapID = 1453, targetName = "Master Mathias Shaw", x = 0.758, y = 0.5981 },
		},
})

Add("TheTempleOfAtal'Hakkar", {
		{
			id = 40400, name = "By Any Means Necessary IV", faction = "Both", level = 53, requires = 47,
			xp = 6350,
			objective = "Travel to the Sunken Temple, and find the Dragonkin Hazzas, slay him, and return the Heart of Hazzas to Niremius Darkwind.",
			pickup = "Niremius Darkwind, Felwood (39.8, 29.6)",
			turnin = "Niremius Darkwind, Felwood (39.8, 29.6)",
			rewardSummary = "",
			startMap = { label = "Niremius Darkwind — Felwood", mapID = 1448, targetName = "Niremius Darkwind", x = 0.398, y = 0.2959 },
		},
		{
			id = 41323, name = "The Riftwalker's Cane", faction = "Both", level = 54, requires = 30,
			xp = 6300,
			objective = "Return with Akh Z'ador's Riftwalker Cane and the Mojo of Jammal'an to Akh Z'ador in Azshara.",
			pickup = "Akh Z'ador, Azshara (51.5, 37.5)",
			turnin = "Akh Z'ador, Azshara (51.5, 37.5)",
			rewardSummary = "Draenei Exiles +450",
			startMap = { label = "Akh Z'ador — Azshara", mapID = 1447, targetName = "Akh Z'ador", x = 0.5147, y = 0.3752 },
		},
		{
			id = 40959, name = "Into the Dream III", faction = "Both", level = 60, requires = 58,
			xp = 9500,
			objective = "Gather a Binding Fragment from Cliff Breakers in Azshara, Overloaded Arcane Prism from Arcane Torrents in the Western wing of Dire Maul and a Slumberer's Shard from Weaver in the Sunken Temple. Report to Itharius in the Swamp of Sorrows with the collected items.",
			pickup = "Ralathius, Hyjal",
			turnin = "Itharius, Swamp of Sorrows (13.7, 71.7)",
			rewardSummary = "",
			turninMap = { label = "Itharius — Swamp of Sorrows", mapID = 1435, targetName = "Itharius", x = 0.1365, y = 0.7168 },
		},
		{
			id = 40960, name = "Into the Dream IV", faction = "Both", level = 60, requires = 58,
			xp = 3500,
			objective = "Bring Itharius' Command to Ralathius at Nordanaar in Hyjal. [Slumberer's Shard ; Binding Fragment ; Overloaded Arcane Prism]",
			pickup = "Itharius, Swamp of Sorrows (13.7, 71.7)",
			turnin = "Ralathius, Hyjal",
			rewardSummary = "",
			startMap = { label = "Itharius — Swamp of Sorrows", mapID = 1435, targetName = "Itharius", x = 0.1365, y = 0.7168 },
		},
})

Add("TowerOfKarazhan", {
		{
			id = 40817, name = "The Key to Karazhan I", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Listen to the story of Lord Ebonlocke.",
			pickup = "Lord Ebonlocke, inside Lower Karazhan Halls",
			turnin = "Lord Ebonlocke, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 40818, name = "The Key to Karazhan II", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Kill Moroes and retrieve the Key to the Upper Chambers. Moroes resides in Lower Karazhan Halls. Bring back the key to Lord Ebonlocke.",
			pickup = "Lord Ebonlocke, inside Lower Karazhan Halls",
			turnin = "Lord Ebonlocke, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 40819, name = "The Key to Karazhan III", faction = "Alliance", level = 60, requires = 58,
			xp = 3150,
			objective = "Find someone from the Kirin Tor who might know something about Vandol. Dalaran could be a good place to start your search.",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "Archmage Ansirem Runeweaver, Alterac Mountains (18.9, 78.5)",
			rewardSummary = "",
			turninMap = { label = "Archmage Ansirem Runeweaver — Alterac Mountains", mapID = 1416, targetName = "Archmage Ansirem Runeweaver", x = 0.1887, y = 0.7854 },
		},
		{
			id = 40822, name = "The Key to Karazhan III", faction = "Horde", level = 60, requires = 58,
			xp = 3150,
			objective = "Find someone from Kirin Tor who might know something about Vandol. Undercity could be a good place to start your search.",
			pickup = "The Cook, inside Lower Karazhan Halls",
			turnin = "Bethor Iceshard, Undercity (84.1, 17.5)",
			rewardSummary = "",
			turninMap = { label = "Bethor Iceshard — Undercity", mapID = 1458, targetName = "Bethor Iceshard", x = 0.8414, y = 0.1749 },
		},
		{
			id = 40823, name = "The Key to Karazhan IV", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Ask someone in Brackenwall Village about the whereabouts of Vandol.",
			pickup = "Bethor Iceshard, Undercity (84.1, 17.5)",
			turnin = "Krog, Dustwallow Marsh (36.4, 31.9)",
			rewardSummary = "",
			startMap = { label = "Bethor Iceshard — Undercity", mapID = 1458, targetName = "Bethor Iceshard", x = 0.8414, y = 0.1749 },
			turninMap = { label = "Krog — Dustwallow Marsh", mapID = 1445, targetName = "Krog", x = 0.3642, y = 0.3188 },
		},
		{
			id = 40824, name = "The Key to Karazhan V", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Find Vandol. He is living somewhere on the eastern coast of Kalimdor, south of Theramore.",
			pickup = "Krog, Dustwallow Marsh (36.4, 31.9)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Krog — Dustwallow Marsh", mapID = 1445, targetName = "Krog", x = 0.3642, y = 0.3188 },
			turninMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 40825, name = "The Key to Karazhan VI", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Listen to Vandol's story.",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 40826, name = "The Key to Karazhan VII", faction = "Both", level = 60, requires = 58,
			xp = 9150,
			objective = "Find four Echoes of Medivh. They might be found in places of great significance for the mage. Then return to Dolvan with the key. [Find the first feather ; Find the second feather ; Find the third feather ; Find the fourth feather]",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 40827, name = "The Key to Karazhan VIII", faction = "Both", level = 60, requires = 58,
			xp = 9150,
			objective = "Slay Immol'thar in Dire Maul, retrieve gems from his skin, and return to Vandol. [Arcanized Gems]",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 40828, name = "The Key to Karazhan IX", faction = "Both", level = 60, requires = 58,
			xp = 12150,
			objective = "Find \"Treatise on Magical Locks and Keys\" and bring it back to Vandol. It is rumored to be kept in Blackwing Lair.",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 40829, name = "The Key to Karazhan X", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Witness the reforging of the Key to the Upper Chambers. [Upper Karazhan Tower Key Reforged]",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
			rewardItems = { { 61234, "Upper Karazhan Tower Key", 3 } },
		},
		{
			id = 41136, name = "The Key to Karazhan IV", faction = "Alliance", level = 60, requires = 58,
			xp = 3150,
			objective = "Ask Magus Hallister in Theramore for the whereabouts of Vandol.",
			pickup = "Archmage Ansirem Runeweaver, Alterac Mountains (18.9, 78.5)",
			turnin = "Magus Halister, Dustwallow Marsh (66.0, 49.1)",
			rewardSummary = "",
			startMap = { label = "Archmage Ansirem Runeweaver — Alterac Mountains", mapID = 1416, targetName = "Archmage Ansirem Runeweaver", x = 0.1887, y = 0.7854 },
			turninMap = { label = "Magus Halister — Dustwallow Marsh", mapID = 1445, targetName = "Magus Halister", x = 0.6596, y = 0.4913 },
		},
		{
			id = 41137, name = "The Key to Karazhan V", faction = "Both", level = 60, requires = 58,
			xp = 3150,
			objective = "Find Vandol. He is living somewhere on the eastern coast of Kalimdor, south of Theramore.",
			pickup = "Magus Halister, Dustwallow Marsh (66.0, 49.1)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Magus Halister — Dustwallow Marsh", mapID = 1445, targetName = "Magus Halister", x = 0.6596, y = 0.4913 },
			turninMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 41310, name = "Clutch of Thanlar", faction = "Both", level = 60, requires = 60,
			xp = 2200,
			objective = "Read Khadgar's Journal and uncover the enigma behind it.",
			pickup = "Khadgar's Journal, inside Tower of Karazhan",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			turninMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 41311, name = "Bovar'kez", faction = "Both", level = 60, requires = 60,
			xp = 6200,
			objective = "Slay the doomguard Dolvan was informing you about and return with the Clutch of Thanlar. He awaits you at his home south of Theramore.",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
		},
		{
			id = 41312, name = "Restoration", faction = "Both", level = 60, requires = 60,
			xp = 6200,
			objective = "If you wish to repair the relic, bring Dolvan the necessary parts and an arcane focus from a high-ranking blue dragon. The mage can be found along the shoreline south of Theramore. [Clutch of Thanlar ; Draconic Focus ; Gemstone of Kara ; Gemstone of Zhan]",
			pickup = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			turnin = "Dolvan Bracewind, Dustwallow Marsh (71.1, 73.2)",
			rewardSummary = "",
			startMap = { label = "Dolvan Bracewind — Dustwallow Marsh", mapID = 1445, targetName = "Dolvan Bracewind", x = 0.711, y = 0.7322 },
			rewardItems = { { 41372, "Sceptre Head of Medivh", 1 } },
		},
		{
			id = 41369, name = "The Scepter Rod of Medivh", faction = "Both", level = 60, requires = 60,
			xp = 6500,
			objective = "To restore the Scepter Rod of Medivh, Anelace the Clairvoyant at Morgan's Plot in Deadwind Pass needs a high amount of arcane energy. [The Binding of Xanthar ; Obsidian Rod ; Cosmic Residue]",
			pickup = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			turnin = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			rewardSummary = "",
			startMap = { label = "Anelace the Clairvoyant — Deadwind Pass", mapID = 1430, targetName = "Anelace the Clairvoyant", x = 0.4119, y = 0.7916 },
			rewardItems = { { 41413, "Scepter Rod of Medivh", 1 } },
		},
		{
			id = 41370, name = "Tirisfal's Vestige", faction = "Both", level = 60, requires = 60,
			xp = 6500,
			objective = "A figment of Medivh is necessary to imbue the Scepter of Medivh with. Bring it to Anelace the Clairvoyant at Morgan's Plot outside Karazhan. [Scepter Rod of Medivh ; Sceptre Head of Medivh ; Anima of the Guardian]",
			pickup = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			turnin = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			rewardSummary = "",
			startMap = { label = "Anelace the Clairvoyant — Deadwind Pass", mapID = 1430, targetName = "Anelace the Clairvoyant", x = 0.4119, y = 0.7916 },
		},
		{
			id = 41371, name = "The Otherwordly Scepter of Medivh", faction = "Both", level = 60, requires = 60,
			xp = 6500,
			objective = "Attune the raging, alien magics within the Scepter of Medivh by bringing a source of similar magic to Anelace the Clairvoyant at Morgan's Plot outside Karazhan. [Pure Draenethyst Gemstone]",
			pickup = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			turnin = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			rewardSummary = "",
			startMap = { label = "Anelace the Clairvoyant — Deadwind Pass", mapID = 1430, targetName = "Anelace the Clairvoyant", x = 0.4119, y = 0.7916 },
		},
		{
			id = 41372, name = "A Pathway Opened", faction = "Both", level = 60, requires = 60,
			xp = 3500,
			objective = "Bear witness to the creation of the Scepter of Medivh. [Wait for the end of the ritual]",
			pickup = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			turnin = "Anelace the Clairvoyant, Deadwind Pass (41.2, 79.2)",
			rewardSummary = "",
			startMap = { label = "Anelace the Clairvoyant — Deadwind Pass", mapID = 1430, targetName = "Anelace the Clairvoyant", x = 0.4119, y = 0.7916 },
			rewardItems = { { 41415, "The Scepter of Medivh", 4 } },
		},
		{
			id = 41384, name = "Pricolich Gnarlmoon", faction = "Both", level = 60, requires = 60,
			xp = 9550,
			objective = "Slay Keeper Gnarlmoon. He can be found in the Upper Chambers of Karazhan. [The Scythe of Elune]",
			pickup = "Arch Druid Dreamwind, Hyjal",
			turnin = "Arch Druid Dreamwind, Hyjal",
			rewardSummary = "",
		},
		{
			id = 41343, name = "I Am No Rat", faction = "Both", level = 61, requires = 60, classOnly = "MAGE",
			xp = 550,
			objective = "Speak to Doorman Montigue in Lower Karazhan Halls.",
			pickup = "Big Whiskers, inside Tower of Karazhan",
			turnin = "Doorman Montigue, inside Lower Karazhan Halls",
			rewardSummary = "",
		},
		{
			id = 41344, name = "Comically Large Candle", faction = "Both", level = 61, requires = 60,
			xp = 4800,
			objective = "Recover the Comically Large Candle from Grizikil and return to Big Whiskers in Upper Karazhan.",
			pickup = "Doorman Montigue, inside Lower Karazhan Halls",
			turnin = "Big Whiskers, inside Tower of Karazhan",
			rewardSummary = "",
			rewardItems = { { 92025, "Tome of Polymorph: Rodent", 4 } },
		},
		{
			id = 41353, name = "Cold is the Night", faction = "Both", level = 62, requires = 60,
			xp = 1200,
			objective = "Investigate the mysteries of the Enchanted Amethyst.",
			pickup = "Enchanted Amethyst (dropped by Ley-Watcher Incantagos)",
			turnin = "Al'Dorel, Winterspring (56.2, 44.6)",
			rewardSummary = "",
			turninMap = { label = "Al'Dorel — Winterspring", mapID = 1452, targetName = "Al'Dorel", x = 0.5619, y = 0.4461 },
			startItem = { 41403, "Enchanted Amethyst", 4, "Dropped by Ley-Watcher Incantagos" },
		},
})

Add("Uldaman", {
		{
			id = 41733, name = "Rebuilding the Relic", faction = "Alliance", level = 44, requires = 30,
			xp = 3450,
			objective = "Gather a Gold Power Core, and an Ancient Power Module for Tarwegg Dustshoulder in Ironforge.",
			pickup = "Tarwegg Dustbrow, Ironforge (72.4, 17.4)",
			turnin = "Tarwegg Dustbrow, Ironforge (72.4, 17.4)",
			rewardSummary = "",
			startMap = { label = "Tarwegg Dustbrow — Ironforge", mapID = 1455, targetName = "Tarwegg Dustbrow", x = 0.724, y = 0.1739 },
			rewardItems = { { 41801, "Energized Relic Mechanism", 2 } },
		},
})

Add("UpperBlackrockSpire", {
		{
			id = 40921, name = "Drenched in Draconic Blood", faction = "Both", level = 60, requires = 55,
			objective = "Acquire a Dragonblood Heart and bring it to the Mysterious Mailbox.",
			pickup = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			turnin = "Mysterious Mailbox, Deadwind Pass (56.1, 79.8)",
			rewardSummary = "",
			startMap = { label = "Mysterious Mailbox — Deadwind Pass", mapID = 1430, x = 0.5615, y = 0.7982 },
		},
		{
			id = 41011, name = "The Upper Binding I", faction = "Both", level = 60, requires = 55,
			xp = 6800,
			objective = "Gather a Dragonkin Charge from the Black Dragonkin within Blackrock Spire for Parnabus in Gilneas.",
			pickup = "Parnabus, Gilneas",
			turnin = "Parnabus, Gilneas",
			rewardSummary = "",
		},
})

Add("WailingCaverns", {
		{
			id = 60125, name = "Serpentbloom", faction = "Alliance", level = 18, requires = 16,
			xp = 1700,
			objective = "Alanndarian Nightsong in Auberdine has tasked you with the collection on 10 Serpentblooms.",
			pickup = "Alanndarian Nightsong, Darkshore (37.7, 40.7)",
			turnin = "Alanndarian Nightsong, Darkshore (37.7, 40.7)",
			rewardSummary = "Darnassus +150",
			startMap = { label = "Alanndarian Nightsong — Darkshore", mapID = 1439, targetName = "Alanndarian Nightsong", x = 0.377, y = 0.4068 },
			rewardChoice = true, rewardItems = { { 51850, "Greenweave Sash", 2 }, { 51851, "Verdant Boots", 2 } },
		},
		{
			id = 80312, name = "Arcane Arms", faction = "Horde", level = 18, requires = 14, classOnly = "MAGE",
			xp = 3367,
			objective = "Bring Chok'Garok 5 pieces of Moontouched Wood, a Crystal of the Serpent, and an Everchanging Essence from Wailing Caverns.",
			pickup = "Chok'Garok, The Barrens (62.4, 10.8)",
			turnin = "Chok'Garok, The Barrens (62.4, 10.8)",
			rewardSummary = "",
			startMap = { label = "Chok'Garok — The Barrens", mapID = 1413, targetName = "Chok'Garok", x = 0.6242, y = 0.1084 },
			rewardChoice = true, rewardItems = { { 80860, "Staff of the Arcane Path", 3 }, { 80861, "Spellweaving Dagger", 3 } },
		},
		{
			id = 60124, name = "Trapped in the Nightmare", faction = "Alliance", level = 19, requires = 16,
			xp = 2200,
			objective = "Alanndarian Nightsong wants you to venture into the Wailing Caverns in the Northern Barrens and free Naralex from the Nightmare. Find his Disciple in the caverns to learn how. Return to her when you free Naralex. [Mutanus the Devourer slain]",
			pickup = "Alanndarian Nightsong, Darkshore (37.7, 40.7)",
			turnin = "Alanndarian Nightsong, Darkshore (37.7, 40.7)",
			rewardSummary = "Darnassus +150",
			startMap = { label = "Alanndarian Nightsong — Darkshore", mapID = 1439, targetName = "Alanndarian Nightsong", x = 0.377, y = 0.4068 },
			rewardChoice = true, rewardItems = { { 51848, "Ancient Elven Robes", 3 }, { 51849, "Thunderhorn", 3 } },
		},
		{
			id = 41363, name = "Rampant Weeds", faction = "Alliance", level = 20, requires = 16,
			xp = 2000,
			objective = "Thundris Windweaver in Auberdine needs samples of the Unnatural Overgrowths in the Wailing Caverns. [Overgrowth Sample (8)]",
			pickup = "Thundris Windweaver, Darkshore (37.4, 40.1)",
			turnin = "Thundris Windweaver, Darkshore (37.4, 40.1)",
			rewardSummary = "Darnassus +100",
			startMap = { label = "Thundris Windweaver — Darkshore", mapID = 1439, targetName = "Thundris Windweaver", x = 0.374, y = 0.4015 },
			rewardChoice = true, rewardItems = { { 3827, "Mana Potion", 1 }, { 1710, "Greater Healing Potion", 1 } },
		},
		{
			id = 41367, name = "Against the Kolkar Dream", faction = "Horde", level = 23, requires = 17,
			xp = 1800,
			objective = "Slay Zandara Windhoof within Wailing Caverns, and bring her head back to Nalpak in the Barrens. [Zandara's Head]",
			pickup = "Nalpak, The Barrens (46.0, 35.6)",
			turnin = "Nalpak, The Barrens (46.0, 35.6)",
			rewardSummary = "Thunder Bluff +100",
			startMap = { label = "Nalpak — The Barrens", mapID = 1413, targetName = "Nalpak", x = 0.4599, y = 0.3565 },
			rewardItems = { { 70224, "Kolkar Drape", 3 } },
		},
})

Add("WindhornCanyon", {
		{
			id = 41939, name = "Vortalus’ Edict", faction = "Horde", level = 26, requires = 20, classOnly = "SHAMAN",
			xp = 2150,
			objective = "Banish the elemental figurehead inside Windhorn Canyon and report back to Shovu at the Earthen Ring in the Stonetalon Mountains. [Ambassador Vortalus slain]",
			pickup = "Shovu, Stonetalon Mountains (43.5, 72.5)",
			turnin = "Shovu, Stonetalon Mountains (43.5, 72.5)",
			rewardSummary = "Earthen Ring +250",
			startMap = { label = "Shovu — Stonetalon Mountains", mapID = 1442, targetName = "Shovu", x = 0.4345, y = 0.7247 },
			rewardChoice = true, rewardItems = { { 58127, "Hammer of Earthfury", 2 }, { 58128, "Axe of Raging Winds", 2 }, { 58129, "Claw of Tempered Fire", 2 } },
		},
		{
			id = 41976, name = "In Search of Tauren Relics", faction = "Alliance", level = 27, requires = 20,
			xp = 2350,
			objective = "Gather 8 Windhorn Relics for Tarwegg Dustbrow within Windhorn Canyon and return to him in Ironforge.",
			pickup = "Tarwegg Dustbrow, Ironforge (72.4, 17.4)",
			turnin = "Tarwegg Dustbrow, Ironforge (72.4, 17.4)",
			rewardSummary = "Ironforge +350",
			startMap = { label = "Tarwegg Dustbrow — Ironforge", mapID = 1455, targetName = "Tarwegg Dustbrow", x = 0.724, y = 0.1739 },
		},
		{
			id = 41977, name = "Relics of the Windhorn Tribe", faction = "Horde", level = 27, requires = 20,
			xp = 2350,
			objective = "Travel into the Windhorn Canyon and recover 8 Windhorn Relics for Sagh at Sagh's Refuge in Thousand Needles.",
			pickup = "Sagh, Thousand Needles (30.7, 44.9)",
			turnin = "Sagh, Thousand Needles (30.7, 44.9)",
			rewardSummary = "Thunder Bluff +350",
			startMap = { label = "Sagh — Thousand Needles", mapID = 1441, targetName = "Sagh", x = 0.3067, y = 0.4494 },
			rewardItems = { { 42263, "Sagh's Pendant", 2 } },
		},
		{
			id = 41978, name = "The Wrath of Malgan", faction = "Horde", level = 27, requires = 20,
			xp = 2200,
			objective = "Slay 20 Blackwind Villagers on behalf of Malgan Windhorn at Sagh's Refuge in Thousand Needles.",
			pickup = "Malgan Windhorn, Thousand Needles (31.5, 45.4)",
			turnin = "Malgan Windhorn, Thousand Needles (31.5, 45.4)",
			rewardSummary = "Thunder Bluff +400",
			startMap = { label = "Malgan Windhorn — Thousand Needles", mapID = 1441, targetName = "Malgan Windhorn", x = 0.3147, y = 0.4542 },
			rewardChoice = true, rewardItems = { { 42264, "Hauberk of Bloodshed", 2 }, { 42265, "Cloudtotem Cloak", 2 } },
		},
		{
			id = 41982, name = "Destroy the Deathtotem", faction = "Horde", level = 28, requires = 24,
			xp = 3400,
			objective = "Slay Prophet Stormhoof, the leader of the Deathtotem within Windhorn Canyon, and return to Cairne Bloodhoof in Thunderbluff.",
			pickup = "Cairne Bloodhoof, Mulgore (42.0, 27.3)",
			turnin = "Cairne Bloodhoof, Mulgore (42.0, 27.3)",
			rewardSummary = "Thunder Bluff +500",
			startMap = { label = "Cairne Bloodhoof — Mulgore", mapID = 1412, targetName = "Cairne Bloodhoof", x = 0.4204, y = 0.2733 },
			rewardChoice = true, rewardItems = { { 42268, "Bloodhoof Sash", 3 }, { 42269, "Stormhoof Shackles", 3 }, { 42270, "Stonemane Boots", 3 } },
		},
})

Add("Zul'Farrak", {
		{
			id = 40519, name = "Drifting Across the Sand", faction = "Both", level = 46, requires = 40,
			xp = 3850,
			objective = "Venture into Zul'Farrak and find the Ancient Troll Remains, then return them to Hansu Go'sha at the Southmoon Ruins in Tanaris.",
			pickup = "Hansu Go'sha, Tanaris (40.5, 73.8)",
			turnin = "Hansu Go'sha, Tanaris (40.5, 73.8)",
			rewardSummary = "",
			startMap = { label = "Hansu Go'sha — Tanaris", mapID = 1446, targetName = "Hansu Go'sha", x = 0.4048, y = 0.7376 },
			rewardItems = { { 60759, "Southmoon Pendant", 2 } },
		},
		{
			id = 41811, name = "The Farraki Ancient", faction = "Both", level = 46, requires = 40,
			xp = 4150,
			objective = "Venture in Zul'Farrak, and slay Zel'jeb the Ancient, then return to Zalsu the Wanderer, who can be found south of Zul'Farrak.",
			pickup = "Zalsu the Wanderer, Tanaris (36.7, 35.6)",
			turnin = "Zalsu the Wanderer, Tanaris (36.7, 35.6)",
			rewardSummary = "",
			startMap = { label = "Zalsu the Wanderer — Tanaris", mapID = 1446, targetName = "Zalsu the Wanderer", x = 0.3666, y = 0.3563 },
			rewardChoice = true, rewardItems = { { 41916, "Dune Wanderer's Hauberk", 2 }, { 41917, "Desert Seeker's Pants", 2 } },
		},
		{
			id = 40527, name = "End Ukorz Sandscalp", faction = "Horde", level = 48, requires = 40,
			xp = 6250,
			objective = "Slay Ukorz Sandscalp and Ruuzlu within Zul'Farrak for Champion Taza'go at Sandmoon Village in Tanaris. [Chief Ukorz Sandscalp slain]",
			pickup = "Champion Taza'go, Thousand Needles (85.7, 91.0)",
			turnin = "Champion Taza'go, Thousand Needles (85.7, 91.0)",
			rewardSummary = "",
			startMap = { label = "Champion Taza'go — Thousand Needles", mapID = 1441, targetName = "Champion Taza'go", x = 0.857, y = 0.91 },
			rewardChoice = true, rewardItems = { { 60764, "The Dune Blade", 2 }, { 60765, "Sandmoon Greaves", 2 } },
		},
})

Add("Zul'Gurub", {
		{
			id = 70001, name = "The Hexxer's Ward", faction = "Both", level = 60, requires = 60, classOnly = "MAGE",
			objective = "Bring a Hexxer's Ward to Archmage Xylem.",
			pickup = "Archmage Xylem, Winterspring (62.9, 96.4)",
			turnin = "Archmage Xylem, Winterspring (62.9, 96.4)",
			rewardSummary = "",
			startMap = { label = "Archmage Xylem — Winterspring", mapID = 1452, targetName = "Archmage Xylem", x = 0.6291, y = 0.9639 },
			rewardItems = { { 83002, "Tome of Refreshment Ritual", 1 } },
		},
		{
			id = 70003, name = "Draining the Soulflayer", faction = "Both", level = 60, requires = 60, classOnly = "WARLOCK",
			objective = "Slay Hakkar the Soulflayer and bring the Well Essence back to Daio the Decrepit.",
			pickup = "Daio the Decrepit, Blasted Lands (34.1, 50.1)",
			turnin = "Daio the Decrepit, Blasted Lands (34.1, 50.1)",
			rewardSummary = "",
			startMap = { label = "Daio the Decrepit — Blasted Lands", mapID = 1419, targetName = "Daio the Decrepit", x = 0.341, y = 0.5012 },
			rewardItems = { { 83003, "Grimoire of Ritual of Souls", 2 } },
		},
})

-- Quêtes préalables : [quête] = étapes à terminer avant
local C = QuestData.QUEST_CHAINS
C[40147] = { { id = 40146, name = "Feran's Report" } }
C[40233] = { { id = 40232, name = "Returning to Janathos" } }
C[40239] = { { id = 40234, name = "A New Rune-Frontier" }, { id = 40235, name = "The Secrets of Darkforging" }, { id = 40236, name = "The Secrets of Darkforging" }, { id = 40237, name = "A Favor for Farsan" }, { id = 40238, name = "A Meeting With The Dreadlord" } }
C[40254] = { { id = 40253, name = "Restoring the Ley Lines" } }
C[40281] = { { id = 40280, name = "Ways of Magic" } }
C[40396] = { { id = 40395, name = "Food for Sailing Thoughts?" } }
C[40400] = { { id = 40399, name = "By Any Means Necessary III" } }
C[40463] = { { id = 40461, name = "The Sternrock Stash" } }
C[40464] = { { id = 40461, name = "The Sternrock Stash" } }
C[40467] = { { id = 40466, name = "To Purchase Secret Information" } }
C[40468] = { { id = 40462, name = "Miners Union Mutiny" } }
C[40478] = { { id = 40477, name = "The Harvest Golem Mystery" } }
C[40489] = { { id = 40488, name = "The King's Response" } }
C[40495] = { { id = 40494, name = "The Firegut Task" } }
C[40498] = { { id = 40497, name = "Raider's New Mount" } }
C[40504] = { { id = 40503, name = "Of New and Old III" } }
C[40509] = { { id = 40508, name = "Take No Chances" } }
C[40527] = { { id = 40526, name = "Plight of the Sandfury" } }
C[40539] = { { id = 40538, name = "Peculiar Won't Even Cut It" } }
C[40757] = { { id = 40755, name = "Operation Screwfuse 1000" }, { id = 40756, name = "Operation FIX Screwfuse 1000" } }
C[40762] = { { id = 40755, name = "Operation Screwfuse 1000" }, { id = 40756, name = "Operation FIX Screwfuse 1000" }, { id = 40757, name = "Operation Help Jabbey" }, { id = 40758, name = "Operation Help Jabbey 2" }, { id = 40759, name = "Operation Return to Screwfuse" }, { id = 40760, name = "Operation Final Repairs" }, { id = 40761, name = "Secrets of the Dark Iron Desecrator" } }
C[40818] = { { id = 40817, name = "The Key to Karazhan I" } }
C[40819] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" } }
C[40822] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" } }
C[40823] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40822, name = "The Key to Karazhan III" } }
C[40824] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40822, name = "The Key to Karazhan III" }, { id = 40823, name = "The Key to Karazhan IV" } }
C[40825] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" } }
C[40826] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40825, name = "The Key to Karazhan VI" } }
C[40827] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40825, name = "The Key to Karazhan VI" }, { id = 40826, name = "The Key to Karazhan VII" } }
C[40828] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40825, name = "The Key to Karazhan VI" }, { id = 40826, name = "The Key to Karazhan VII" }, { id = 40827, name = "The Key to Karazhan VIII" } }
C[40829] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40825, name = "The Key to Karazhan VI" }, { id = 40826, name = "The Key to Karazhan VII" }, { id = 40827, name = "The Key to Karazhan VIII" }, { id = 40828, name = "The Key to Karazhan IX" } }
C[40849] = { { id = 40848, name = "Quality Time with Blackthorn" } }
C[40881] = { { id = 40877, name = "Dead Until Dark" }, { id = 40878, name = "All We Need is Blood" }, { id = 40879, name = "Last of the Living Dead" }, { id = 40880, name = "We Take It From The Living" } }
C[40917] = { { id = 40922, name = "Eternal Mortality" } }
C[40919] = { { id = 40918, name = "The Stranger and the Potion" } }
C[40920] = { { id = 40919, name = "A Focus of the Ancients" } }
C[40921] = { { id = 40920, name = "Beckoned by the Hateful Depths" } }
C[40935] = { { id = 40934, name = "Allies Against Undeath" } }
C[40943] = { { id = 40940, name = "Font of Arcana" }, { id = 40941, name = "Magical Presence" }, { id = 40942, name = "Draconic Presence?" } }
C[40956] = { { id = 40948, name = "Wolf Amongst Sheep" }, { id = 40949, name = "One Chain at a Time" }, { id = 40950, name = "On Legend's Trail" }, { id = 40951, name = "Back to Ravenshire" }, { id = 40952, name = "Dim Light in the Darkness" }, { id = 40953, name = "Vilest of Men" }, { id = 40954, name = "A Crossroads Deal" }, { id = 40955, name = "Assaulting Freyshear Keep" } }
C[40958] = { { id = 40957, name = "Into the Dream I" } }
C[40959] = { { id = 40957, name = "Into the Dream I" }, { id = 40958, name = "Into the Dream II" } }
C[40960] = { { id = 40957, name = "Into the Dream I" }, { id = 40958, name = "Into the Dream II" }, { id = 40959, name = "Into the Dream III" } }
C[40961] = { { id = 40957, name = "Into the Dream I" }, { id = 40958, name = "Into the Dream II" }, { id = 40959, name = "Into the Dream III" }, { id = 40960, name = "Into the Dream IV" } }
C[40962] = { { id = 40957, name = "Into the Dream I" }, { id = 40958, name = "Into the Dream II" }, { id = 40959, name = "Into the Dream III" }, { id = 40960, name = "Into the Dream IV" }, { id = 40961, name = "Into the Dream V" } }
C[40979] = { { id = 40977, name = "Ebonmere Bat Infestation" } }
C[40995] = { { id = 40993, name = "Through Greater Magic" }, { id = 40994, name = "The Ravenwood Scepter" } }
C[40996] = { { id = 40993, name = "Through Greater Magic" }, { id = 40994, name = "The Ravenwood Scepter" }, { id = 40995, name = "The Powers Beyond" } }
C[40999] = { { id = 40998, name = "Scribbled Cooking Notes" } }
C[41000] = { { id = 40998, name = "Scribbled Cooking Notes" }, { id = 40999, name = "Lost and Found" } }
C[41001] = { { id = 40998, name = "Scribbled Cooking Notes" }, { id = 40999, name = "Lost and Found" }, { id = 41000, name = "Rothlen Family Brooch" } }
C[41002] = { { id = 40998, name = "Scribbled Cooking Notes" }, { id = 40999, name = "Lost and Found" }, { id = 41000, name = "Rothlen Family Brooch" }, { id = 41001, name = "The Secret Recipe" } }
C[41003] = { { id = 40998, name = "Scribbled Cooking Notes" }, { id = 40999, name = "Lost and Found" }, { id = 41000, name = "Rothlen Family Brooch" }, { id = 41001, name = "The Secret Recipe" }, { id = 41002, name = "The Doorman of Karazhan" } }
C[41004] = { { id = 40998, name = "Scribbled Cooking Notes" }, { id = 40999, name = "Lost and Found" }, { id = 41000, name = "Rothlen Family Brooch" }, { id = 41001, name = "The Secret Recipe" }, { id = 41002, name = "The Doorman of Karazhan" }, { id = 41003, name = "Charge of Karazhan" } }
C[41013] = { { id = 41012, name = "The Upper Binding II" } }
C[41052] = { { id = 41050, name = "Cleansing the Roost" }, { id = 41051, name = "Feeding the Younglings" } }
C[41063] = { { id = 41062, name = "Scythe of the Goddess" }, { id = 41064, name = "Scythe of the Goddess" } }
C[41067] = { { id = 41066, name = "Scythe of the Goddess" }, { id = 41087, name = "Scythe of the Goddess" } }
C[41084] = { { id = 41083, name = "Suitable Accomodations" } }
C[41085] = { { id = 41083, name = "Suitable Accomodations" }, { id = 41084, name = "A Drink to Sleep" } }
C[41086] = { { id = 41083, name = "Suitable Accomodations" }, { id = 41084, name = "A Drink to Sleep" }, { id = 41085, name = "Spectral Wine" } }
C[41114] = { { id = 40407, name = "Mannoroc Demonic Sigil" } }
C[41136] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40819, name = "The Key to Karazhan III" } }
C[41137] = { { id = 40817, name = "The Key to Karazhan I" }, { id = 40818, name = "The Key to Karazhan II" }, { id = 40819, name = "The Key to Karazhan III" }, { id = 41136, name = "The Key to Karazhan IV" } }
C[41142] = { { id = 41141, name = "I've Read It In A Book Once" } }
C[41281] = { { id = 41280, name = "Demonstration" } }
C[41285] = { { id = 41275, name = "Mastering Goldsmithing" } }
C[41305] = { { id = 41303, name = "Lost In Ratchet" }, { id = 41304, name = "A Friend Of A Friend?" } }
C[41307] = { { id = 41306, name = "It's All Ogre Now" } }
C[41311] = { { id = 41310, name = "Clutch of Thanlar" } }
C[41312] = { { id = 41310, name = "Clutch of Thanlar" }, { id = 41311, name = "Bovar'kez" } }
C[41317] = { { id = 41316, name = "Advanced Jewelcrafting XI: Hard as Diamonds" } }
C[41319] = { { id = 41317, name = "The Rune of Blaz" } }
C[41323] = { { id = 41322, name = "Rift Fatigue: Body" }, { id = 41321, name = "Rift Fatigue: Mind" } }
C[41336] = { { id = 41335, name = "Advanced Goldsmithing I" } }
C[41341] = { { id = 41338, name = "Mount Hyjal In Turmoil" }, { id = 41339, name = "Shadowed Spectre" }, { id = 41340, name = "The Son Of Cenarius" } }
C[41344] = { { id = 41343, name = "I Am No Rat" } }
C[41348] = { { id = 41347, name = "Lost In Time" } }
C[41349] = { { id = 41347, name = "Lost In Time" }, { id = 41348, name = "Earlwake No More" } }
C[41350] = { { id = 41347, name = "Lost In Time" }, { id = 41348, name = "Earlwake No More" }, { id = 41349, name = "The Loss At Lordaeron" } }
C[41351] = { { id = 41347, name = "Lost In Time" }, { id = 41348, name = "Earlwake No More" }, { id = 41349, name = "The Loss At Lordaeron" }, { id = 41350, name = "The Sword Master" } }
C[41357] = { { id = 41353, name = "Cold is the Night" }, { id = 41354, name = "Embraced by the Moon" }, { id = 41355, name = "And Lost to the Stars" }, { id = 41356, name = "Asleep Under Snow" } }
C[41362] = { { id = 41361, name = "Gleaming Blood" } }
C[41366] = { { id = 41364, name = "To Guard the Undead" }, { id = 41365, name = "To Aid Brightcopf" } }
C[41369] = { { id = 41086, name = "Wine for Kyleson" }, { id = 41015, name = "The Binding of Xanthar" } }
C[41370] = { { id = 41369, name = "The Scepter Rod of Medivh" }, { id = 41310, name = "Clutch of Thanlar" }, { id = 41311, name = "Bovar'kez" }, { id = 41312, name = "Restoration" } }
C[41371] = { { id = 41310, name = "Clutch of Thanlar" }, { id = 41311, name = "Bovar'kez" }, { id = 41312, name = "Restoration" }, { id = 41370, name = "Tirisfal's Vestige" } }
C[41372] = { { id = 41310, name = "Clutch of Thanlar" }, { id = 41311, name = "Bovar'kez" }, { id = 41312, name = "Restoration" }, { id = 41370, name = "Tirisfal's Vestige" }, { id = 41371, name = "The Otherwordly Scepter of Medivh" } }
C[41374] = { { id = 41373, name = "A Chef's Majesty" } }
C[41376] = { { id = 41375, name = "A Study of Magical Trees" } }
C[41378] = { { id = 41377, name = "Scythe of the Goddess" } }
C[41381] = { { id = 41380, name = "Scythe of the Goddess" } }
C[41384] = { { id = 41383, name = "Wisdom of Ur" } }
C[41385] = { { id = 41383, name = "Wisdom of Ur" }, { id = 41384, name = "Pricolich Gnarlmoon" } }
C[41392] = { { id = 41390, name = "Drones In Westfall" }, { id = 41391, name = "Venture Delivery" } }
C[41518] = { { id = 41389, name = "Proof" } }
C[41535] = { { id = 41534, name = "Polearm, Polearm..." } }
C[41541] = { { id = 41540, name = "Hammer, Fall!" } }
C[41550] = { { id = 41549, name = "Vital Anatomy" } }
C[41567] = { { id = 41565, name = "With A Twist Of Magic!" }, { id = 41566, name = "Goldthorn Grog" } }
C[41730] = { { id = 41729, name = "Dark Essence" } }
C[41733] = { { id = 41732, name = "Damaged Relic Mechanism" } }
C[41755] = { { id = 41754, name = "The Redbrand Lie" } }
C[41757] = { { id = 474, name = "Defeat Nek'rosh" } }
C[41810] = { { id = 40990, name = "The Runestone Scepter" } }
C[41824] = { { id = 41823, name = "Living Fungus" } }
C[41825] = { { id = 41824, name = "Mycellakos" } }
C[41833] = { { id = 41832, name = "Colony of Ants" } }
C[41841] = { { id = 544, name = "Prison Break In" } }
C[41843] = { { id = 41761, name = "Into The Hornet's Nest" } }
C[41939] = { { id = 41938, name = "Windtorn Crest Stone" } }
C[41982] = { { id = 41981, name = "Information for Cairne" } }
C[42007] = { { id = 42006, name = "Searching for Archaeologist Evenpike" } }
C[42039] = { { id = 42038, name = "The Frostmane War" } }
C[55006] = { { id = 55003, name = "A New Power Source" } }
C[55221] = { { id = 55215, name = "Uncovering Mystery" }, { id = 55216, name = "The Mystery Continues" }, { id = 55217, name = "Zabini's Information" }, { id = 55218, name = "A Potential Clue" }, { id = 55219, name = "Overlapping Investigations" }, { id = 55220, name = "Robb's Report" } }
C[60116] = { { id = 60117, name = "Scarlet with Rage" } }
C[70001] = { { id = 70000, name = "A Special Kind of Summons" } }
C[70003] = { { id = 70002, name = "The Guidance of a Mad Man" } }
C[80312] = { { id = 80311, name = "Mastering the Arcane" } }
C[80401] = { { id = 80398, name = "A Pounding Brain" } }
C[80604] = { { id = 80410, name = "A Timely Situation" }, { id = 80411, name = "An Infinite Hunt" } }
C[80605] = { { id = 80604, name = "A Journey Into The Caverns" } }

-- Détail des étapes qui ne se font pas dans une instance
local D = QuestData.PREREQ_DETAILS
D[474] = { faction = "Alliance", level = 32, requires = 23 }
D[544] = { faction = "Horde", level = 34, requires = 30 }
D[40146] = { faction = "Horde", level = 37, requires = 26 }
D[40232] = { faction = "Alliance", level = 38, requires = 30 }
D[40234] = { faction = "Both", level = 58, requires = 55 }
D[40235] = { faction = "Both", level = 58, requires = 55 }
D[40236] = { faction = "Both", level = 58, requires = 55 }
D[40237] = { faction = "Both", level = 58, requires = 55 }
D[40238] = { faction = "Both", level = 58, requires = 55 }
D[40253] = { faction = "Both", level = 55, requires = 45 }
D[40280] = { faction = "Horde", level = 19, requires = 15 }
D[40395] = { faction = "Both", level = 20, requires = 15 }
D[40399] = { faction = "Both", level = 53, requires = 47 }
D[40407] = { faction = "Alliance", level = 39, requires = 32 }
D[40461] = { faction = "Both", level = 54, requires = 45 }
D[40462] = { faction = "Both", level = 50, requires = 45 }
D[40466] = { faction = "Both", level = 55, requires = 45 }
D[40477] = { faction = "Alliance", level = 17, requires = 15 }
D[40488] = { faction = "Alliance", level = 52, requires = 45 }
D[40494] = { faction = "Horde", level = 53, requires = 45 }
D[40497] = { faction = "Horde", level = 56, requires = 47 }
D[40503] = { faction = "Horde", level = 52, requires = 45 }
D[40508] = { faction = "Horde", level = 57, requires = 50 }
D[40526] = { faction = "Horde", level = 48, requires = 40 }
D[40538] = { faction = "Horde", level = 52, requires = 47 }
D[40755] = { faction = "Both", level = 58, requires = 50 }
D[40756] = { faction = "Both", level = 58, requires = 50 }
D[40758] = { faction = "Both", level = 58, requires = 50 }
D[40759] = { faction = "Both", level = 58, requires = 50 }
D[40760] = { faction = "Both", level = 58, requires = 50 }
D[40761] = { faction = "Both", level = 60, requires = 55 }
D[40848] = { faction = "Horde", level = 46, requires = 40 }
D[40877] = { faction = "Horde", level = 42, requires = 35 }
D[40878] = { faction = "Horde", level = 42, requires = 35 }
D[40879] = { faction = "Horde", level = 42, requires = 35 }
D[40880] = { faction = "Horde", level = 43, requires = 35 }
D[40918] = { faction = "Both", level = 60, requires = 55 }
D[40922] = { faction = "Both", level = 60, requires = 55 }
D[40934] = { faction = "Alliance", level = 44, requires = 35 }
D[40940] = { faction = "Alliance", level = 40, requires = 35 }
D[40941] = { faction = "Alliance", level = 40, requires = 35 }
D[40942] = { faction = "Alliance", level = 43, requires = 35 }
D[40948] = { faction = "Both", level = 42, requires = 35 }
D[40949] = { faction = "Both", level = 42, requires = 35 }
D[40950] = { faction = "Both", level = 42, requires = 35 }
D[40951] = { faction = "Both", level = 42, requires = 35 }
D[40952] = { faction = "Both", level = 42, requires = 35 }
D[40953] = { faction = "Both", level = 42, requires = 35 }
D[40954] = { faction = "Both", level = 42, requires = 35 }
D[40955] = { faction = "Both", level = 42, requires = 35 }
D[40977] = { faction = "Horde", level = 40, requires = 35 }
D[40990] = { faction = "Both", level = 60, requires = 55 }
D[40993] = { faction = "Horde", level = 42, requires = 38 }
D[40994] = { faction = "Horde", level = 46, requires = 38 }
D[41012] = { faction = "Both", level = 60, requires = 55 }
D[41015] = { faction = "Both", level = 60, requires = 55 }
D[41050] = { faction = "Alliance", level = 44, requires = 38 }
D[41051] = { faction = "Alliance", level = 44, requires = 38 }
D[41064] = { faction = "Both", level = 60, requires = 60 }
D[41066] = { faction = "Both", level = 60, requires = 60 }
D[41087] = { faction = "Both", level = 60, requires = 60 }
D[41141] = { faction = "Alliance", level = 49, requires = 40 }
D[41275] = { faction = "Both", level = 40, requires = 34, objective = "Speak with Talvash del Kissel in the Mystic Ward of Ironforge.", pickup = "Mayva Togview, Ironforge (58.9, 25.5)", turnin = "Talvash del Kissel, Ironforge (36.4, 3.6)", map = { label = "Mayva Togview — Ironforge", mapID = 1455, targetName = "Mayva Togview", x = 0.5887, y = 0.2554 }, }
D[41280] = { faction = "Both", level = 42, requires = 34 }
D[41303] = { faction = "Both", level = 38, requires = 32 }
D[41304] = { faction = "Both", level = 38, requires = 32 }
D[41316] = { faction = "Both", level = 50, requires = 50, objective = "Bring the book to someone proficient in jewelcrafting. [Advanced Jewelcrafting XI: Hard as Diamonds]", pickup = "Advanced Jewelcrafting XI: Hard as Diamonds", turnin = "Fanzy Sparkspring, Tanaris (67.2, 22.5)", }
D[41321] = { faction = "Both", level = 52, requires = 30 }
D[41322] = { faction = "Both", level = 52, requires = 30 }
D[41335] = { faction = "Both", level = 50, requires = 50, objective = "Bring the book about gemology to an ancient master of that specialization. [Advanced Goldsmithing I]", pickup = "Advanced Goldsmithing I", turnin = "The Artificer, Desolace (38.1, 30.0)", }
D[41338] = { faction = "Both", level = 60, requires = 60 }
D[41339] = { faction = "Both", level = 60, requires = 60 }
D[41340] = { faction = "Both", level = 60, requires = 60 }
D[41354] = { faction = "Both", level = 62, requires = 60 }
D[41355] = { faction = "Both", level = 62, requires = 60 }
D[41356] = { faction = "Both", level = 62, requires = 60 }
D[41364] = { faction = "Horde", level = 19, requires = 13 }
D[41365] = { faction = "Horde", level = 20, requires = 14 }
D[41377] = { faction = "Alliance", level = 60, requires = 60 }
D[41380] = { faction = "Horde", level = 60, requires = 60 }
D[41383] = { faction = "Both", level = 60, requires = 60 }
D[41389] = { faction = "Both", level = 58, requires = 55, objective = "Hand the Glass Marble to Sakgoth in the next room.", pickup = "Mathias Brightheart, The Barrens (69.0, 48.2)", turnin = "Sakgoth Ironjaw, The Barrens (68.7, 48.1)", map = { label = "Mathias Brightheart — The Barrens", mapID = 1413, targetName = "Mathias Brightheart", x = 0.6902, y = 0.4817 }, }
D[41390] = { faction = "Alliance", level = 20, requires = 14 }
D[41391] = { faction = "Alliance", level = 20, requires = 14 }
D[41534] = { faction = "Both", level = 58, requires = 55 }
D[41540] = { faction = "Both", level = 58, requires = 55 }
D[41549] = { faction = "Both", level = 58, requires = 55 }
D[41565] = { faction = "Alliance", level = 36, requires = 1, objective = "Return with six Elemental Water to Thaldon Thunderbrew in Ratchet. [Elemental Water (6)]", pickup = "Thaldon Thunderbrew, The Barrens (62.6, 38.2)", turnin = "Thaldon Thunderbrew, The Barrens (62.6, 38.2)", map = { label = "Thaldon Thunderbrew — The Barrens", mapID = 1413, targetName = "Thaldon Thunderbrew", x = 0.6264, y = 0.3819 }, }
D[41566] = { faction = "Alliance", level = 36, requires = 1 }
D[41729] = { faction = "Horde", level = 38, requires = 30 }
D[41732] = { faction = "Alliance", level = 35, requires = 30 }
D[41761] = { faction = "Alliance", level = 33, requires = 21 }
D[41823] = { faction = "Horde", level = 33, requires = 27 }
D[41832] = { faction = "Horde", level = 35, requires = 29 }
D[41938] = { faction = "Horde", level = 26, requires = 20 }
D[41981] = { faction = "Horde", level = 28, requires = 24 }
D[42038] = { faction = "Alliance", level = 13, requires = 8 }
D[55003] = { faction = "Horde", level = 10, requires = 7 }
D[55215] = { faction = "Alliance", level = 24, requires = 18 }
D[55216] = { faction = "Alliance", level = 24, requires = 18 }
D[55217] = { faction = "Alliance", level = 24, requires = 18 }
D[55218] = { faction = "Alliance", level = 24, requires = 18 }
D[55219] = { faction = "Alliance", level = 24, requires = 18 }
D[55220] = { faction = "Alliance", level = 24, requires = 18 }
D[60117] = { faction = "Horde", level = 29, requires = 27 }
D[70000] = { faction = "Both", level = 60, requires = 60 }
D[70002] = { faction = "Both", level = 0, requires = 60 }
D[80311] = { faction = "Horde", level = 16, requires = 14 }
D[80410] = { faction = "Both", level = 60, requires = 60 }
D[80411] = { faction = "Both", level = 60, requires = 60 }

-- Notes en français
local fr = Prettier.QuestLocales and Prettier.QuestLocales.frFR
if fr then
	fr.places["Repeatable quest."] = "Quête répétable."
	fr.places["Eleven weapon masteries are taught on Fray Island in the Barrens (staves, thrown weapons, guns, crossbows, bows, polearms, swords, hammers, axes, fist weapons, daggers). Each one costs an Ancient Warfare Text."] = "Onze maîtrises d'armes s'apprennent sur l'île de la Dispute, dans les Tarides (bâtons, armes de jet, fusils, arbalètes, arcs, armes d'hast, épées, masses, haches, armes de pugilat, dagues). Chacune demande un Ancient Warfare Text."
end
