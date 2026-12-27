-- AtlasLoot Prettier Journal (OctoWoW) - Compact Pre-Compiled Dungeon & Raid Quest Database
local addonName, Prettier = ...
local AtlasLoot = _G.AtlasLootJournal

local QuestData = Prettier.QuestData or {}
Prettier.QuestData = QuestData

QuestData.INSTANCE_QUESTS = QuestData.INSTANCE_QUESTS or {}
QuestData.QUEST_CHAINS = QuestData.QUEST_CHAINS or {}
QuestData.PREREQ_DETAILS = QuestData.PREREQ_DETAILS or {}

;(function()
    QuestData.INSTANCE_QUESTS["BlackfathomDeeps"] = {
        {
            faction = "Alliance",
            id = 971,
            level = 23,
            name = "Knowledge in the Deeps",
            note = "The Lorgalis Manuscript is inside a Pitted Iron Chest underwater in the Pool of Ask'ar, in the northern alcove just past Ghamoo-ra's turtle room.",
            objective = "Recover the Lorgalis Manuscript from Blackfathom Deeps.",
            pickup = "Gerrig Bonegrip, Forlorn Cavern, Ironforge (50.8, 5.6)",
            requires = 10,
            rewardItems = {
                { 6743, "Sustaining Ring", 2 }
            },
            rewardSummary = "Ironforge +50",
            startItem = { 5359, "Lorgalis Manuscript", 1, "Found in a Pitted Iron Chest underwater in the Pool of Ask'ar, in the northern alcove just past Ghamoo-ra's turtle room." },
            startMap = {
                label = "Gerrig Bonegrip",
                mapID = 1455,
                x = 0.5083,
                y = 0.0561
            },
            turnin = "Gerrig Bonegrip, Forlorn Cavern, Ironforge",
            xp = 2750
        },
        {
            faction = "Alliance",
            id = 1275,
            level = 24,
            name = "Researching the Corruption",
            note = "Optional introductory quest:",
            objective = "Collect 8 Corrupted Brain Stems from creatures in Blackfathom Deeps.",
            pickup = "Gershala Nightwhisper, Auberdine, Darkshore (38.3, 43.1)",
            requires = 18,
            rewardChoice = true,
            rewardItems = {
                { 7003, "Beetle Clasps", 2 },
                { 7004, "Prelacy Cape", 2 }
            },
            rewardSummary = "35s  •  Darnassus +150",
            startMap = {
                label = "Gershala Nightwhisper",
                mapID = 1439,
                x = 0.383,
                y = 0.431
            },
            turnin = "Gershala Nightwhisper, Auberdine, Darkshore",
            xp = 2400
        },
        {
            faction = "Alliance",
            id = 1198,
            level = 24,
            name = "In Search of Thaelrid",
            objective = "Find Argent Guard Thaelrid inside Blackfathom Deeps.",
            pickup = "Dawnwatcher Shaedlass, Craftsmen's Terrace, Darnassus",
            requires = 18,
            rewardSummary = "Argent Dawn +150  •  Darnassus +150",
            startMap = {
                label = "Dawnwatcher Shaedlass",
                mapID = 1457,
                x = 0.55,
                y = 0.24
            },
            turnin = "Argent Guard Thaelrid, inside Blackfathom Deeps",
            xp = 2400
        },
        {
            faction = "Alliance",
            id = 1199,
            level = 25,
            name = "Twilight Falls",
            objective = "Collect 10 Twilight Pendants from Twilight's Hammer members in Blackfathom Deeps.",
            pickup = "Argent Guard Manados, Craftsmen's Terrace, Darnassus (55, 24)",
            requires = 20,
            rewardItems = {
                { 6998, "Nimbus Boots", 2 },
                { 7000, "Heartwood Girdle", 2 }
            },
            rewardSummary = "Argent Dawn +150  •  Darnassus +150",
            startMap = {
                label = "Argent Guard Manados",
                mapID = 1457,
                x = 0.55,
                y = 0.24
            },
            turnin = "Argent Guard Manados, Craftsmen's Terrace, Darnassus",
            xp = 2550
        },
        {
            faction = "Alliance",
            id = 1200,
            level = 27,
            name = "Blackfathom Villainy",
            objective = "Defeat Twilight Lord Kelris and recover the Head of Kelris.",
            pickup = "Argent Guard Thaelrid, inside Blackfathom Deeps",
            requires = 18,
            rewardChoice = true,
            rewardItems = {
                { 7001, "Gravestone Scepter", 3 },
                { 7002, "Arctic Buckler", 3 }
            },
            rewardSummary = "65s  •  Argent Dawn +200  •  Darnassus +200",
            turnin = "Dawnwatcher Selgorm, Darnassus",
            xp = 3300
        },
        {
            faction = "Horde",
            id = 6563,
            level = 22,
            name = "The Essence of Aku'Mai",
            note = "Optional introductory quest:",
            objective = "Collect 20 Sapphires of Aku'Mai in Blackfathom Deeps.",
            pickup = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale (12, 34)",
            requires = 17,
            rewardSummary = "14s  •  Darkspear Trolls +100  •  Earthen Ring +150",
            startMap = {
                label = "Je'neu Sancrea",
                mapID = 1440,
                x = 0.12,
                y = 0.34
            },
            turnin = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale",
            xp = 1750
        },
        {
            faction = "Horde",
            id = 6565,
            level = 26,
            name = "Allegiance to the Old Gods",
            note = "Follows the Damp Note version of Allegiance to the Old Gods.",
            objective = "Defeat Lorgus Jett in Blackfathom Deeps.",
            pickup = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale (12, 34)",
            requires = 17,
            rewardChoice = true,
            rewardItems = {
                { 17694, "Band of the Fist", 3 },
                { 17695, "Chestnut Mantle", 3 }
            },
            rewardSummary = "40s  •  Darkspear Trolls +150  •  Earthen Ring +150",
            startMap = {
                label = "Je'neu Sancrea",
                mapID = 1440,
                x = 0.12,
                y = 0.34
            },
            turnin = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale",
            xp = 2650
        },
        {
            faction = "Horde",
            id = 6561,
            level = 27,
            name = "Blackfathom Villainy",
            objective = "Defeat Twilight Lord Kelris and recover the Head of Kelris.",
            pickup = "Argent Guard Thaelrid, inside Blackfathom Deeps",
            requires = 18,
            rewardChoice = true,
            rewardItems = {
                { 7001, "Gravestone Scepter", 3 },
                { 7002, "Arctic Buckler", 3 }
            },
            rewardSummary = "65s  •  Argent Dawn +200  •  Thunder Bluff +200",
            turnin = "Bashana Runetotem, Elder Rise, Thunder Bluff",
            xp = 3300
        },
        {
            faction = "Horde",
            id = 6921,
            level = 27,
            name = "Amongst the Ruins",
            note = "The Fathom Stone is also associated with the optional Baron Aquanis encounter.",
            objective = "Recover the Fathom Core from the Fathom Stone in Blackfathom Deeps.",
            pickup = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale (12, 34)",
            requires = 21,
            rewardSummary = "45s  •  Darkspear Trolls +150  •  Earthen Ring +150",
            startMap = {
                label = "Je'neu Sancrea",
                mapID = 1440,
                x = 0.12,
                y = 0.34
            },
            turnin = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale",
            xp = 2750
        },
        {
            faction = "Horde",
            id = 6922,
            level = 30,
            name = "Baron Aquanis",
            objective = "Bring the Strange Water Globe to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.",
            pickup = "Strange Water Globe, dropped by Baron Aquanis inside Blackfathom Deeps",
            requires = 21,
            rewardChoice = true,
            rewardItems = {
                { 16886, "Outlaw Sabre", 3 },
                { 16887, "Witch's Finger", 3 }
            },
            rewardSummary = "Darkspear Trolls +150",
            startItem = { 16782, "Strange Water Globe", 1, "Drops from Baron Aquanis inside Blackfathom Deeps." },
            turnin = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale",
            xp = 3050
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 1806,
            level = 22,
            name = "The Test of Righteousness",
            note = "Paladin class quest for humans and dwarves. In this dungeon: the Corrupted Kor Gem drops from Blackfathom Sea Witches inside, and from Blackfathom Tide Priestesses and Oracles at the entrance in Ashenvale. Thundris Windweaver in Auberdine purifies it. The other parts are Whitestone Oak Lumber (The Deadmines), Jordan's Smithing Hammer (Shadowfang Keep) and Jordan's ore shipment (Loch Modan).",
            objective = "Wait for Jordan Stilwell to finish forging a weapon for you.",
            pickup = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
            requires = 20,
            rewardItems = {
                { 6953, "Verigan's Fist", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Jordan Stilwell — Gates of Ironforge",
                mapID = 1426,
                targetName = "Jordan Stilwell",
                x = 0.526,
                y = 0.368
            },
            turnin = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
            xp = 2200
        },
        {
            classOnly = "WARLOCK",
            faction = "Both",
            id = 1740,
            level = 25,
            name = "The Orb of Soran'ruk",
            note = "Warlock class quest. The fragments come from Shadowfang Keep and Blackfathom Deeps.",
            objective = "Find 3 Soran'ruk Fragments and 1 Large Soran'ruk Fragment and return them to Doan Karhan.",
            pickup = "Doan Karhan, The Barrens",
            requires = 20,
            rewardChoice = true,
            rewardItems = {
                { 6898, "Orb of Soran'ruk", 3 },
                { 15109, "Staff of Soran'ruk", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Doan Karhan",
                mapID = 1413,
                x = 0.493,
                y = 0.572
            },
            turnin = "Doan Karhan, The Barrens",
            xp = 2550
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["BlackrockDepths"] = {
        {
            faction = "Both",
            id = 3802,
            level = 52,
            name = "Dark Iron Legacy",
            note = "Speak to Franclorn's ghost while dead. Kill Fineous Darkvire for Ironfel and place it on Franclorn's monument by the Ring of Law. The Shadowforge Key opens shortcuts inside BRD.",
            objective = "Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright.",
            pickup = "Franclorn Forgewright, Blackrock Mountain",
            requires = 48,
            rewardItems = {
                { 11000, "Shadowforge Key", 1 }
            },
            rewardSummary = "",
            turnin = "Franclorn Forgewright, Blackrock Mountain",
            xp = 5100
        },
        {
            faction = "Both",
            id = 4123,
            level = 55,
            name = "The Heart of the Mountain",
            note = "The Heart of the Mountain is in the vault safe after the Dark Keepers.",
            objective = "Bring the Heart of the Mountain to Maxwort Uberglint in the Burning Steppes.",
            pickup = "Maxwort Uberglint, Burning Steppes",
            requires = 50,
            rewardSummary = "",
            startMap = {
                label = "Maxwort Uberglint — Burning Steppes",
                mapID = 1428,
                targetName = "Maxwort Uberglint",
                x = 0.652,
                y = 0.238
            },
            turnin = "Maxwort Uberglint, Burning Steppes",
            xp = 5650
        },
        {
            faction = "Both",
            id = 4083,
            level = 55,
            name = "The Spectral Chalice",
            note = "Mining 230. Talk to Gloom'rel before the Seven fight; give the Spectral Chalice 2 Star Rubies, 20 Gold Bars and 10 Truesilver Bars to learn Smelt Dark Iron.",
            objective = "Bring Gloom'rel 2 Star Rubies, 20 Gold Bars and 10 Truesilver Bars, then place them in the Spectral Chalice in the Summoners' Tomb.",
            pickup = "Gloom'rel, Blackrock Depths",
            profession = "MINING",
            requires = 40,
            rewardSummary = "",
            turnin = "Gloom'rel, Blackrock Depths",
            xp = 5650
        },
        {
            faction = "Both",
            id = 4136,
            level = 53,
            name = "Ribbly Screwspigot",
            note = "Optional introductory quest:",
            objective = "Bring Ribbly's Head to Yuka Screwspigot in the Burning Steppes.",
            pickup = "Yuka Screwspigot, Flame Crest, Burning Steppes",
            requires = 48,
            rewardChoice = true,
            rewardItems = {
                { 11865, "Rancor Boots", 2 },
                { 11963, "Penance Spaulders", 2 },
                { 12049, "Splintsteel Armor", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Yuka Screwspigot — Burning Steppes",
                mapID = 1428,
                targetName = "Yuka Screwspigot",
                x = 0.66,
                y = 0.22
            },
            turnin = "Yuka Screwspigot, Flame Crest, Burning Steppes",
            xp = 2650
        },
        {
            faction = "Both",
            id = 4201,
            level = 54,
            name = "The Love Potion",
            note = "Gromsblood, Giant Silver Veins (Azshara cliff giants) and the vial filled at Golakka Hot Springs in Un'Goro. Opens a peaceful way through the bar on later visits.",
            objective = "Bring 4 Gromsblood, 10 Giant Silver Veins and Nagmara's Filled Vial to Mistress Nagmara in Blackrock Depths.",
            pickup = "Mistress Nagmara, Blackrock Depths",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 11866, "Nagmara's Whipping Belt", 3 },
                { 11962, "Manacle Cuffs", 3 }
            },
            rewardSummary = "",
            turnin = "Mistress Nagmara, Blackrock Depths",
            xp = 5450
        },
        {
            faction = "Alliance",
            id = 4126,
            level = 55,
            name = "Hurley Blackbreath",
            note = "Break the three kegs in the Grim Guzzler storeroom to spawn Hurley Blackbreath and his guards.\n\nOptional introductory quest:",
            objective = "Bring the Lost Thunderbrew Recipe to Ragnar Thunderbrew in Kharanos.",
            pickup = "Ragnar Thunderbrew, Kharanos, Dun Morogh",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 11964, "#11964", 2 },
                { 12000, "#12000", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Ragnar Thunderbrew — Dun Morogh",
                mapID = 1426,
                targetName = "Ragnar Thunderbrew",
                x = 0.468,
                y = 0.524
            },
            turnin = "Ragnar Thunderbrew, Kharanos, Dun Morogh",
            xp = 7050
        },
        {
            faction = "Horde",
            id = 4134,
            level = 55,
            name = "Lost Thunderbrew Recipe",
            note = "Break the three kegs in the Grim Guzzler storeroom to spawn Hurley Blackbreath and his guards.\n\nOptional introductory quest:",
            objective = "Bring the Lost Thunderbrew Recipe to Vivian Lagrave in Kargath.",
            pickup = "Shadowmage Vivian Lagrave, Kargath, Badlands",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 11964, "#11964", 2 },
                { 12000, "#12000", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Shadowmage Vivian Lagrave — Badlands",
                mapID = 1418,
                targetName = "Shadowmage Vivian Lagrave",
                x = 0.03,
                y = 0.476
            },
            turnin = "Shadowmage Vivian Lagrave, Kargath, Badlands",
            xp = 5650
        },
        {
            faction = "Alliance",
            id = 4263,
            level = 56,
            name = "Incendius!",
            note = "Kill Lord Incendius at the Black Anvil inside BRD.",
            objective = "Find Lord Incendius in Blackrock Depths and destroy him!",
            pickup = "Jalinda Sprig, Morgan's Vigil, Burning Steppes",
            requires = 48,
            rewardChoice = true,
            rewardItems = {
                { 12113, "Sunborne Cape", 2 },
                { 12114, "Nightfall Gloves", 2 },
                { 12112, "Crypt Demon Bracers", 2 },
                { 12115, "Stalwart Clutch", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Jalinda Sprig — Burning Steppes",
                mapID = 1428,
                targetName = "Jalinda Sprig",
                x = 0.854,
                y = 0.7
            },
            turnin = "Jalinda Sprig, Morgan's Vigil, Burning Steppes",
            xp = 5800
        },
        {
            faction = "Horde",
            id = 3907,
            level = 56,
            name = "Disharmony of Fire",
            note = "Kill Lord Incendius at the Black Anvil inside BRD and bring back the Tablet of Kurniya.",
            objective = "Enter Blackrock Depths and track down Lord Incendius. Slay him and return any source of information you may find to Thunderheart.",
            pickup = "Thunderheart, Kargath, Badlands",
            requires = 48,
            rewardChoice = true,
            rewardItems = {
                { 12113, "#12113", 2 },
                { 12114, "#12114", 2 },
                { 12112, "#12112", 2 },
                { 12115, "#12115", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Thunderheart — Badlands",
                mapID = 1418,
                targetName = "Thunderheart",
                x = 0.034,
                y = 0.482
            },
            turnin = "Thunderheart, Kargath, Badlands",
            xp = 7300
        },
        {
            faction = "Horde",
            id = 7201,
            level = 54,
            name = "The Last Element",
            note = "Essence of the Elements drops from BRD elementals and golems.",
            objective = "Travel to Blackrock Depths and recover 10 Essence of the Elements. Your first inclination is to search the golems and golem makers. You remember Vivian Lagrave also muttering something about elementals.",
            pickup = "Shadowmage Vivian Lagrave, Kargath, Badlands",
            requires = 48,
            rewardItems = {
                { 12038, "Lagrave's Seal", 2 }
            },
            rewardSummary = "2g 45s",
            startMap = {
                label = "Shadowmage Vivian Lagrave — Badlands",
                mapID = 1418,
                targetName = "Shadowmage Vivian Lagrave",
                x = 0.03,
                y = 0.476
            },
            turnin = "Shadowmage Vivian Lagrave, Kargath, Badlands",
            xp = 5450
        },
        {
            faction = "Alliance",
            id = 4322,
            level = 58,
            name = "Jail Break!",
            note = "Escort Marshal Windsor through the prison. Clear the patrols first and have everyone ready before you start.",
            objective = "Help Marshal Windsor get his gear back and free his friends. Return to Marshal Maxwell if you succeed.",
            pickup = "Marshal Windsor, Blackrock Depths",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 12061, "#12061", 2 },
                { 12062, "#12062", 2 }
            },
            rewardSummary = "",
            turnin = "Marshal Maxwell, Morgan's Vigil, Burning Steppes",
            xp = 7750
        },
        {
            faction = "Horde",
            id = 4063,
            level = 58,
            name = "The Rise of the Machines",
            note = "Kill Golem Lord Argelmach for his head and collect 10 Intact Elemental Cores from the constructs guarding him.",
            objective = "Find and slay Golem Lord Argelmach. Return his head to Lotwil. You will also need to collect 10 Intact Elemental Cores from the Ragereaver Golems and Warbringer Constructs protecting Argelmach.",
            pickup = "Lotwil Veriatus, Badlands",
            requires = 52,
            rewardChoice = true,
            rewardItems = {
                { 12109, "Azure Moon Amice", 2 },
                { 12110, "Raincaster Drape", 2 },
                { 12108, "Basaltscale Armor", 2 },
                { 12111, "Lavaplate Gauntlets", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Lotwil Veriatus — Badlands",
                mapID = 1418,
                targetName = "Lotwil Veriatus",
                x = 0.258,
                y = 0.45
            },
            turnin = "Lotwil Veriatus, Badlands",
            xp = 6200
        },
        {
            faction = "Horde",
            id = 4132,
            level = 58,
            name = "Operation: Death to Angerforge",
            note = "Needs both KILL ON SIGHT quests and the Grark Lorkrub escort first.",
            objective = "Travel to Blackrock Depths and slay General Angerforge! Return to Warlord Goretooth when the task is complete.",
            pickup = "Warlord Goretooth, Kargath, Badlands",
            requires = 52,
            rewardItems = {
                { 12059, "#12059", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Warlord Goretooth — Badlands",
                mapID = 1418,
                targetName = "Warlord Goretooth",
                x = 0.03,
                y = 0.476
            },
            turnin = "Warlord Goretooth, Kargath, Badlands",
            xp = 7750
        },
        {
            faction = "Both",
            id = 4024,
            level = 58,
            name = "A Taste of Flame",
            note = "Show Cyrus a Black Dragonflight Molt first (A Taste of Flame, or kill the drake he summons). Then kill Bael'Gar and use the Altered Black Dragonflight Molt on his remains to collect the Encased Fiery Essence.",
            objective = "Travel to Blackrock Depths and slay Bael'Gar. Use the Altered Black Dragonflight Molt on Bael'Gar's remains to capture the Fiery Essence. Return the Encased Fiery Essence to Cyrus Therepentous.",
            pickup = "Cyrus Therepentous, Burning Steppes",
            requires = 52,
            rewardChoice = true,
            rewardItems = {
                { 12066, "#12066", 2 },
                { 12082, "#12082", 2 },
                { 12083, "#12083", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Cyrus Therepentous — Burning Steppes",
                mapID = 1428,
                targetName = "Cyrus Therepentous",
                x = 0.948,
                y = 0.316
            },
            turnin = "Cyrus Therepentous, Burning Steppes",
            xp = 6200
        },
        {
            faction = "Alliance",
            id = 4362,
            level = 59,
            name = "The Fate of the Kingdom",
            note = "Keep Princess Moira alive and speak to her after Emperor Thaurissan dies. Her The Princess's Surprise sends you back to Magni for the reward.",
            objective = "Return to Blackrock Depths and rescue Princess Moira Bronzebeard from the evil clutches of Emperor Dagran Thaurissan.",
            pickup = "King Magni Bronzebeard, Ironforge",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 12548, "Magni's Will", 3 },
                { 12543, "Songstone of Ironforge", 3 }
            },
            rewardSummary = "2g 65s",
            startMap = {
                label = "King Magni Bronzebeard — Ironforge",
                mapID = 1455,
                targetName = "King Magni Bronzebeard",
                x = 0.394,
                y = 0.558
            },
            turnin = "Princess Moira Bronzebeard, Blackrock Depths",
            xp = 8050
        },
        {
            faction = "Horde",
            id = 4003,
            level = 59,
            name = "The Royal Rescue",
            note = "Keep Princess Moira alive and speak to her after Emperor Thaurissan dies. Her The Princess Saved? sends you back to Thrall for the reward.",
            objective = "Slay Emperor Dagran Thaurissan and free Princess Moira Bronzebeard from his evil spell.",
            pickup = "Thrall, Grommash Hold, Orgrimmar",
            requires = 48,
            rewardChoice = true,
            rewardItems = {
                { 12544, "Thrall's Resolve", 3 },
                { 12545, "Eye of Orgrimmar", 3 }
            },
            rewardSummary = "2g 70s",
            startMap = {
                label = "Thrall — Orgrimmar",
                mapID = 1454,
                targetName = "Thrall",
                x = 0.32,
                y = 0.378
            },
            turnin = "Princess Moira Bronzebeard, Blackrock Depths",
            xp = 8050
        },
        {
            faction = "Alliance",
            id = 4286,
            level = 56,
            name = "The Good Stuff",
            note = "Dark Iron Fanny Packs drop from Dark Iron dwarves in BRD.",
            objective = "Travel to Blackrock Depths and recover 20 Dark Iron Fanny Packs. Return to Oralius when you have completed this task. You assume that the Dark Iron dwarves inside Blackrock Depths carry these 'fanny pack' contraptions.",
            pickup = "Oralius, Morgan's Vigil, Burning Steppes",
            requires = 50,
            rewardItems = {
                { 11883, "A Dingy Fanny Pack", 1 }
            },
            rewardSummary = "85s",
            startMap = {
                label = "Oralius — Burning Steppes",
                mapID = 1428,
                targetName = "Oralius",
                x = 0.844,
                y = 0.684
            },
            turnin = "Oralius, Morgan's Vigil, Burning Steppes",
            xp = 5800
        },
        {
            faction = "Both",
            id = 7848,
            level = 60,
            name = "Attunement to the Core",
            note = "The Core Fragment is on the rock beside the Molten Core portal deep inside BRD. Unlocks Lothos's teleport to Molten Core.",
            objective = "Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackrock Mountain when you have recovered the Core Fragment.",
            pickup = "Lothos Riftwaker, Blackrock Mountain",
            requires = 55,
            rewardSummary = "",
            startMap = {
                label = "Lothos Riftwaker — Blackrock Mountain",
                mapID = 1428,
                targetName = "Lothos Riftwaker",
                x = 0.264,
                y = 0.246
            },
            turnin = "Lothos Riftwaker, Blackrock Mountain",
            xp = 6600
        },
        {
            faction = "Both",
            id = 7604,
            level = 60,
            name = "A Binding Contract",
            note = "Blacksmithing. Bring a Sulfuron Ingot (Golemagg, Molten Core) to Lokhtos in the Grim Guzzler to get the contract, then hand it back for the Sulfuron Hammer plans.",
            objective = "Turn the Thorium Brotherhood Contract in to Lokhtos Darkbargainer if you would like to receive the plans for Sulfuron.",
            pickup = "Thorium Brotherhood Contract (from Lokhtos Darkbargainer with a Sulfuron Ingot)",
            profession = "BLACKSMITHING",
            requires = 60,
            rewardItems = {
                { 18592, "Plans: Sulfuron Hammer", 4 }
            },
            rewardSummary = "",
            turnin = "Lokhtos Darkbargainer, Grim Guzzler, Blackrock Depths",
            xp = 6600
        },
        {
            faction = "Both",
            id = 4295,
            level = 55,
            name = "Rocknot's Ale",
            note = "Buy Dark Iron Ale Mugs from Plugger Spazzring and keep handing them to Rocknot. The drunken event opens the bar route and can turn Phalanx hostile.",
            objective = "Bring Private Rocknot two Dark Iron Ale Mugs.",
            pickup = "Private Rocknot, Grim Guzzler, Blackrock Depths",
            requires = 50,
            rewardSummary = "",
            turnin = "Private Rocknot, Grim Guzzler, Blackrock Depths",
            xp = 0
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["BlackwingLair"] = {
        {
            faction = "Both",
            id = 7761,
            level = 60,
            name = "Blackhand's Command",
            note = "Unlocks the Orb of Command shortcut outside UBRS to enter Blackwing Lair directly.",
            objective = "Touch Drakkisath's Brand behind General Drakkisath in Upper Blackrock Spire to gain the Mark of Drakkisath.",
            pickup = "Blackhand's Command (dropped by Scarshield Quartermaster outside UBRS)",
            requires = 55,
            rewardSummary = "9,550 XP  •  Blackwing Lair Attunement",
            startItem = { 18987, "Blackhand's Command", 2, "Dropped by Scarshield Quartermaster in Blackrock Mountain" },
            startMap = {
                label = "Scarshield Quartermaster — Blackrock Spire Balcony",
                mapID = 1428,
                targetName = "Scarshield Quartermaster",
                x = 0.3,
                y = 0.34
            },
            turnin = "Drakkisath's Brand (behind General Drakkisath in Upper Blackrock Spire)"
        },
        {
            faction = "Alliance",
            id = 7781,
            level = 60,
            name = "The Lord of Blackrock",
            note = "Triggers the Rallying Cry of the Dragonslayer world buff across Stormwind!",
            objective = "Bring the Head of Nefarian to Highlord Bolvar Fordragon in Stormwind Keep.",
            pickup = "Head of Nefarian (dropped by Nefarian)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 19366, "Master Dragonslayer's Orb", 4 },
                { 19383, "Master Dragonslayer's Medallion", 4 },
                { 19384, "Master Dragonslayer's Ring", 4 }
            },
            rewardSummary = "14,300 XP  •  Stormwind +500",
            startItem = { 19003, "Head of Nefarian", 4, "Dropped by Nefarian" },
            startMap = {
                label = "Highlord Bolvar Fordragon — Stormwind Keep",
                mapID = 1453,
                targetName = "Highlord Bolvar Fordragon",
                x = 0.782,
                y = 0.18
            },
            turnin = "Highlord Bolvar Fordragon, Stormwind Keep"
        },
        {
            faction = "Horde",
            id = 7783,
            level = 60,
            name = "The Lord of Blackrock",
            note = "Triggers the Rallying Cry of the Dragonslayer world buff across Orgrimmar!",
            objective = "Bring the Head of Nefarian to Thrall in Orgrimmar.",
            pickup = "Head of Nefarian (dropped by Nefarian)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 19366, "Master Dragonslayer's Orb", 4 },
                { 19383, "Master Dragonslayer's Medallion", 4 },
                { 19384, "Master Dragonslayer's Ring", 4 }
            },
            rewardSummary = "14,300 XP  •  Orgrimmar +500",
            startItem = { 19002, "Head of Nefarian", 4, "Dropped by Nefarian" },
            startMap = {
                label = "Thrall — Valley of Wisdom, Orgrimmar",
                mapID = 1454,
                targetName = "Thrall",
                x = 0.32,
                y = 0.378
            },
            turnin = "Thrall / High Overlord Saurfang, Orgrimmar"
        },
        {
            faction = "Both",
            id = 8730,
            level = 60,
            name = "Nefarius's Corruption",
            note = "Part of the Scepter of the Shifting Sands questline. Completing it in time also awards From the Desk of Lord Victor Nefarius.",
            objective = "Slay Nefarian within 5 hours of speaking to Vaelastrasz and recover the Red Scepter Shard.",
            pickup = "Vaelastrasz the Corrupt, Blackwing Lair",
            requires = 60,
            rewardItems = {
                { 21138, "Red Scepter Shard", 4 },
                { 21528, "Colossal Bag of Loot", 4 }
            },
            rewardSummary = "9,950 XP  •  Brood of Nozdormu +500",
            startMap = {
                label = "Anachronos — Caverns of Time, Tanaris",
                mapID = 1446,
                targetName = "Anachronos",
                x = 0.65,
                y = 0.5
            },
            turnin = "Anachronos, Caverns of Time, Tanaris"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["DireMaulEast"] = {
        {
            faction = "Both",
            id = 7441,
            level = 58,
            name = "Pusillin and the Elder Azj'Tordin",
            note = "Chase and talk to Pusillin through the wing until he fights, then kill him for the book. He also drops the Crescent Key.",
            objective = "Travel to Dire Maul and locate the Imp, Pusillin. Convince Pusillin to give you Azj'Tordin's Book of Incantations through any means necessary. Return to Azj'Tordin at the Lariss Pavilion in Feralas should you recover the Book of Incantations.",
            pickup = "Azj'Tordin, Lariss Pavilion, Feralas",
            requires = 54,
            rewardChoice = true,
            rewardItems = {
                { 18411, "Spry Boots", 2 },
                { 18410, "Sprinter's Sword", 2 }
            },
            rewardSummary = "1g 75s",
            startMap = {
                label = "Azj'Tordin — Feralas",
                mapID = 1444,
                targetName = "Azj'Tordin",
                x = 0.768,
                y = 0.374
            },
            turnin = "Azj'Tordin, Lariss Pavilion, Feralas",
            xp = 7750
        },
        {
            faction = "Alliance",
            id = 7488,
            level = 57,
            name = "Lethtendris's Web",
            note = "The web drops from Lethtendris.\n\nOptional introductory quest:",
            objective = "Bring Lethtendris' Web to Latronicus Moonspear at the Feathermoon Stronghold in Feralas.",
            pickup = "Latronicus Moonspear, Feathermoon Stronghold, Feralas",
            requires = 54,
            rewardItems = {
                { 18491, "Lorespinner", 3 }
            },
            rewardSummary = "1g 70s",
            startMap = {
                label = "Latronicus Moonspear — Feralas",
                mapID = 1444,
                targetName = "Latronicus Moonspear",
                x = 0.304,
                y = 0.46
            },
            turnin = "Latronicus Moonspear, Feathermoon Stronghold, Feralas",
            xp = 7550
        },
        {
            faction = "Horde",
            id = 7489,
            level = 57,
            name = "Lethtendris's Web",
            note = "The web drops from Lethtendris.\n\nOptional introductory quest:",
            objective = "Bring Lethtendris's Web to Talo Thornhoof at Camp Mojache in Feralas.",
            pickup = "Talo Thornhoof, Camp Mojache, Feralas",
            requires = 54,
            rewardItems = {
                { 18491, "Lorespinner", 3 }
            },
            rewardSummary = "1g 70s",
            startMap = {
                label = "Talo Thornhoof — Feralas",
                mapID = 1444,
                targetName = "Talo Thornhoof",
                x = 0.76,
                y = 0.438
            },
            turnin = "Talo Thornhoof, Camp Mojache, Feralas",
            xp = 7550
        },
        {
            faction = "Both",
            id = 5526,
            level = 60,
            name = "Shards of the Felvine",
            note = "Kill Alzzin the Wildshaper, pick up a Felvine Shard near the vine and seal it in the Reliquary of Purity.",
            objective = "Find the Felvine in Dire Maul and acquire a shard from it. Chances are you'll only be able to procure one with the demise of Alzzin the Wildshaper. Use the Reliquary of Purity to securely seal the shard inside, and return it to Rabine Saturna in Nighthaven, Moonglade.",
            pickup = "Rabine Saturna, Nighthaven, Moonglade",
            requires = 56,
            rewardChoice = true,
            rewardItems = {
                { 18535, "Milli's Shield", 3 },
                { 18536, "Milli's Lexicon", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Rabine Saturna — Moonglade",
                mapID = 1450,
                targetName = "Rabine Saturna",
                x = 0.516,
                y = 0.444
            },
            turnin = "Rabine Saturna, Nighthaven, Moonglade",
            xp = 8300
        },
        {
            classOnly = "MAGE",
            faction = "Both",
            id = 7463,
            level = 60,
            name = "Arcane Refreshment",
            note = "Mage class quest. Lydros is in the Athenaeum (North/West); Hydrospawn Essence drops from Hydrospawn in East. Rewards Conjure Water (Rank 7).",
            objective = "Travel to the Warpwood Quarter of Dire Maul and slay the water elemental, Hydrospawn. Return to Lorekeeper Lydros in the Athenaeum with the Hydrospawn Essence.",
            pickup = "Lorekeeper Lydros, Dire Maul",
            requires = 60,
            rewardSummary = "",
            turnin = "Lorekeeper Lydros, Dire Maul",
            xp = 6600
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["DireMaulNorth"] = {
        {
            faction = "Both",
            id = 7703,
            level = 60,
            name = "Unfinished Gordok Business",
            note = "Talk to a friendly Captain Kromcrush after you become the Gordok king. The Gauntlet of Gordok Might is in a chest near Prince Tortheldrin in Dire Maul West.",
            objective = "Find the Gauntlet of Gordok Might and return it to Captain Kromcrush in Dire Maul. According to Kromcrush, the \"old timey story\" says that Tortheldrin - a \"creepy\" elf who called himself a prince - stole it from one of the Gordok kings.",
            pickup = "Captain Kromcrush, Dire Maul",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 18366, "Gordok's Handguards", 3 },
                { 18367, "Gordok's Gauntlets", 3 },
                { 18368, "Gordok's Gloves", 3 },
                { 18369, "Gordok's Handwraps", 3 }
            },
            rewardSummary = "",
            turnin = "Captain Kromcrush, Dire Maul",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5525,
            level = 60,
            name = "Free Knot!",
            note = "Get a Gordok Shackle Key from the North ogres and free Knot; his cache has loot.",
            objective = "Find a Gordok Shackle Key on the ogres of the Gordok wing and use it to free Knot Thimblejack.",
            pickup = "Knot Thimblejack, Dire Maul",
            requires = 56,
            rewardSummary = "",
            turnin = "Knot Thimblejack, Dire Maul",
            xp = 6600
        },
        {
            faction = "Both",
            id = 5518,
            level = 60,
            name = "The Gordok Ogre Suit",
            note = "Bring 4 Bolts of Runecloth, 8 Rugged Leather, 2 Rune Threads and 1 Ogre Tannin (basket on the upper level beyond Knot). Make any suits and learn the pattern before freeing Knot, because he leaves.",
            objective = "Bring 4 Bolts of Runecloth, 8 Rugged Leather, 2 Rune Threads, and Ogre Tannin to Knot Thimblejack. He is currently chained inside the Gordok wing of Dire Maul.",
            pickup = "Knot Thimblejack, Dire Maul",
            requires = 56,
            rewardItems = {
                { 18258, "Gordok Ogre Suit", 2 }
            },
            rewardSummary = "",
            turnin = "Knot Thimblejack, Dire Maul",
            xp = 6600
        },
        {
            faction = "Alliance",
            id = 7482,
            level = 60,
            name = "Elven Legends",
            note = "Interact with the Skeletal Remains of Telmius Dreamseeker beside Lorekeeper Lydros in the Athenaeum. Unlocks Lydros's libram exchanges.",
            objective = "Search Dire Maul for Kariel Winthalus. Report back to Scholar Runethorn at Feathermoon with whatever information that you may find.",
            pickup = "Scholar Runethorn, Feathermoon Stronghold, Feralas",
            requires = 54,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Scholar Runethorn — Feralas",
                mapID = 1444,
                targetName = "Scholar Runethorn",
                x = 0.31,
                y = 0.442
            },
            turnin = "Scholar Runethorn, Feathermoon Stronghold, Feralas",
            xp = 8300
        },
        {
            faction = "Horde",
            id = 7481,
            level = 60,
            name = "Elven Legends",
            note = "Interact with the Skeletal Remains of Telmius Dreamseeker beside Lorekeeper Lydros in the Athenaeum. Unlocks Lydros's libram exchanges.",
            objective = "Search Dire Maul for Kariel Winthalus. Report back to Sage Korolusk at Camp Mojache with whatever information that you may find.",
            pickup = "Sage Korolusk, Camp Mojache, Feralas",
            requires = 54,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Sage Korolusk — Feralas",
                mapID = 1444,
                targetName = "Sage Korolusk",
                x = 0.744,
                y = 0.44
            },
            turnin = "Sage Korolusk, Camp Mojache, Feralas",
            xp = 8300
        },
        {
            classOnly = "DRUID",
            faction = "Both",
            id = 7506,
            level = 60,
            name = "The Emerald Dream...",
            note = "Druid class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "The Emerald Dream (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18470, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18364, "The Emerald Dream", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Javon, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "HUNTER",
            faction = "Both",
            id = 7503,
            level = 60,
            name = "The Greatest Race of Hunters",
            note = "Hunter class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "The Greatest Race of Hunters (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18473, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18361, "The Greatest Race of Hunters", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Mykos, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "MAGE",
            faction = "Both",
            id = 7500,
            level = 60,
            name = "The Arcanist's Cookbook",
            note = "Mage class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "The Arcanist's Cookbook (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18468, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18358, "The Arcanist's Cookbook", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Kildrath, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 7501,
            level = 60,
            name = "The Light and How To Swing It",
            note = "Paladin class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "The Light and How To Swing It (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18472, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18359, "The Light and How to Swing It", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Mykos, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "PRIEST",
            faction = "Both",
            id = 7504,
            level = 60,
            name = "Holy Bologna: What the Light Won't Tell You",
            note = "Priest class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "Holy Bologna: What the Light Won't Tell You (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18469, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18362, "Holy Bologna: What the Light Won't Tell You", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Javon, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "ROGUE",
            faction = "Both",
            id = 7498,
            level = 60,
            name = "Garona: A Study on Stealth and Treachery",
            note = "Rogue class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "Garona: A Study on Stealth and Treachery (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18465, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18356, "Garona: A Study on Stealth and Treachery", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Kildrath, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "SHAMAN",
            faction = "Horde",
            id = 7505,
            level = 60,
            name = "Frost Shock and You",
            note = "Shaman class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "Frost Shock and You (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18471, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18363, "Frost Shock and You", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Javon, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "WARLOCK",
            faction = "Both",
            id = 7502,
            level = 60,
            name = "Harnessing Shadows",
            note = "Warlock class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "Harnessing Shadows (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18467, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18360, "Harnessing Shadows", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Mykos, Dire Maul",
            xp = 7050
        },
        {
            classOnly = "WARRIOR",
            faction = "Both",
            id = 7499,
            level = 60,
            name = "Codex of Defense",
            note = "Warrior class book. Click the book to start the quest.",
            objective = "Return the book to its rightful owners.",
            pickup = "Codex of Defense (book, Dire Maul drop)",
            requires = 54,
            rewardItems = {
                { 18466, "Royal Seal of Eldre'Thalas", 3 }
            },
            rewardSummary = "",
            startItem = { 18357, "Codex of Defense", 3, "Drops in Dire Maul; also tradeable" },
            turnin = "Lorekeeper Kildrath, Dire Maul",
            xp = 7050
        },
        {
            faction = "Both",
            id = 7507,
            level = 60,
            name = "Nostro's Compendium",
            note = "Warriors and Paladins. Lydros then gives The Forging of Quel'Serrar, which is finished in Onyxia's Lair.",
            objective = "Return Nostro's Compendium of Dragon Slaying to the Athenaeum.",
            pickup = "Nostro's Compendium of Dragon Slaying (rare Dire Maul drop)",
            requires = 60,
            rewardSummary = "",
            turnin = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            xp = 9950
        },
        {
            faction = "Both",
            id = 7483,
            level = 60,
            name = "Libram of Rapidity",
            note = "Repeatable. Needs your faction's Elven Legends turned in first.",
            objective = "Bring a Libram of Rapidity, 1 Pristine Black Diamond, 2 Large Brilliant Shards, and 2 Blood of Heroes to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Rapidity.",
            pickup = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            requires = 57,
            rewardItems = {
                { 18329, "Arcanum of Rapidity", 2 }
            },
            rewardSummary = "",
            turnin = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            xp = 1650
        },
        {
            faction = "Both",
            id = 7484,
            level = 60,
            name = "Libram of Focus",
            note = "Repeatable. Needs your faction's Elven Legends turned in first.",
            objective = "Bring a Libram of Focus, 1 Pristine Black Diamond, 4 Large Brilliant Shards, and 2 Skin of Shadow to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Focus.",
            pickup = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            requires = 57,
            rewardItems = {
                { 18330, "Arcanum of Focus", 2 }
            },
            rewardSummary = "",
            turnin = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            xp = 1650
        },
        {
            faction = "Both",
            id = 7485,
            level = 60,
            name = "Libram of Protection",
            note = "Repeatable. Needs your faction's Elven Legends turned in first.",
            objective = "Bring a Libram of Protection, 1 Pristine Black Diamond, 2 Large Brilliant Shards, and 1 Frayed Abomination Stitching to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Protection.",
            pickup = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            requires = 57,
            rewardItems = {
                { 18331, "Arcanum of Protection", 2 }
            },
            rewardSummary = "",
            turnin = "Lorekeeper Lydros, Athenaeum, Dire Maul",
            xp = 1650
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["DireMaulWest"] = {
        {
            faction = "Both",
            id = 7461,
            level = 60,
            name = "The Madness Within",
            note = "Kill the guardians of all five pylons, then Immol'thar, then Prince Tortheldrin. Return to the Ancient, take The Treasure of the Shen'dralar and open the chest under the library stairs for the reward.",
            objective = "You must destroy the guardians surrounding the 5 Pylons that power the Prison of Immol'thar. Once the Pylons have powered down, the force field surrounding Immol'thar will have dissipated. Enter the Prison of Immol'thar and eradicate the foul demon that stands at its heart. Finally, confront Prince Tortheldrin in Athenaeum. Return to the Shen'dralar Ancient in the courtyard should you complete this quest.",
            pickup = "Shen'dralar Ancient, Dire Maul",
            requires = 56,
            rewardChoice = true,
            rewardItems = {
                { 18420, "Bonecrusher", 3 },
                { 18421, "Backwood Helm", 3 },
                { 18424, "Sedge Boots", 3 }
            },
            rewardSummary = "2g 70s",
            turnin = "Shen'dralar Ancient, Dire Maul",
            xp = 10250
        },
        {
            faction = "Horde",
            id = 7481,
            level = 60,
            name = "Elven Legends",
            note = "Interact with the Skeletal Remains of Telmius Dreamseeker beside Lorekeeper Lydros in the Athenaeum. Unlocks Lydros's libram exchanges.",
            objective = "Search Dire Maul for Kariel Winthalus. Report back to Sage Korolusk at Camp Mojache with whatever information that you may find.",
            pickup = "Sage Korolusk, Camp Mojache, Feralas",
            requires = 54,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Sage Korolusk — Feralas",
                mapID = 1444,
                targetName = "Sage Korolusk",
                x = 0.744,
                y = 0.44
            },
            turnin = "Sage Korolusk, Camp Mojache, Feralas",
            xp = 8300
        },
        {
            faction = "Alliance",
            id = 7482,
            level = 60,
            name = "Elven Legends",
            note = "Interact with the Skeletal Remains of Telmius Dreamseeker beside Lorekeeper Lydros in the Athenaeum. Unlocks Lydros's libram exchanges.",
            objective = "Search Dire Maul for Kariel Winthalus. Report back to Scholar Runethorn at Feathermoon with whatever information that you may find.",
            pickup = "Scholar Runethorn, Feathermoon Stronghold, Feralas",
            requires = 54,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Scholar Runethorn — Feralas",
                mapID = 1444,
                targetName = "Scholar Runethorn",
                x = 0.31,
                y = 0.442
            },
            turnin = "Scholar Runethorn, Feathermoon Stronghold, Feralas",
            xp = 8300
        },
        {
            faction = "Alliance",
            id = 5247,
            level = 57,
            name = "Fragments of the Past",
            note = "Fill her vial at the dire pool along Eldreth Row in Dire Maul West; also bring 1 Enchanted Thorium Bar and 5 Crystal Restore.\n\nOptional introductory quest:",
            objective = "Bring an Enchanted Thorium Bar, 5 Crystal Restore, and a Vial of Dire Water to Aurora Skycaller near the Northpass Tower in Eastern Plaguelands.",
            pickup = "Aurora Skycaller, Northpass Tower, Eastern Plaguelands",
            requires = 53,
            rewardSummary = "",
            startMap = {
                label = "Aurora Skycaller — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Aurora Skycaller",
                x = 0.475,
                y = 0.168
            },
            turnin = "Aurora Skycaller, Northpass Tower, Eastern Plaguelands",
            xp = 6000
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 7643,
            level = 60,
            name = "Ancient Equine Spirit",
            note = "Paladin charger quest. Kill Tendris Warpwood, then feed the Ancient Equine Spirit and give it the Arcanite Barding. Bring the Manna-Enriched Horse Feed from Merideth Carlson in Southshore.",
            objective = "Acquire special horse feed used for feeding a spirit horse. Merideth Carlson in Southshore apparently is the source for such food. Travel to the Dire Maul dungeon in Feralas and slay Tendris Warpwood. Doing so will free the Ancient Equine Spirit. Feed it the special horse feed, thereby soothing the spirit. Finally, give it the Arcanite Barding so it may bless it.",
            pickup = "Lord Grayson Shadowbreaker, Cathedral of Light, Stormwind",
            requires = 60,
            rewardSummary = "",
            startMap = {
                label = "Lord Grayson Shadowbreaker — Stormwind",
                mapID = 1453,
                targetName = "Lord Grayson Shadowbreaker",
                x = 0.494,
                y = 0.476
            },
            turnin = "Ancient Equine Spirit, Dire Maul",
            xp = 4950
        },
        {
            faction = "Both",
            id = 7703,
            level = 60,
            name = "Unfinished Gordok Business",
            note = "West objective: the Gauntlet of Gordok Might is in a chest near Prince Tortheldrin. The quest itself comes from a friendly Captain Kromcrush in Dire Maul North after you become the Gordok king.",
            objective = "Find the Gauntlet of Gordok Might and return it to Captain Kromcrush in Dire Maul. According to Kromcrush, the \"old timey story\" says that Tortheldrin - a \"creepy\" elf who called himself a prince - stole it from one of the Gordok kings.",
            pickup = "Captain Kromcrush, Dire Maul",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 18366, "Gordok's Handguards", 3 },
                { 18367, "Gordok's Gauntlets", 3 },
                { 18368, "Gordok's Gloves", 3 },
                { 18369, "Gordok's Handwraps", 3 }
            },
            rewardSummary = "",
            turnin = "Captain Kromcrush, Dire Maul",
            xp = 8300
        },
        {
            classOnly = "WARLOCK",
            faction = "Both",
            id = 7631,
            level = 60,
            name = "Dreadsteed of Xoroth",
            note = "Warlock dreadsteed quest. After Immol'thar dies, run the ritual in his prison with J'eevee's Jar, the Black Lodestone and the Xorothian Glyphs. Bring Soul Shards.",
            objective = "Read Mor'zul's Instructions. Summon a Xorothian Dreadsteed, defeat it, then bind its spirit to you.",
            pickup = "Mor'zul Bloodbringer, Altar of Storms, Burning Steppes",
            requires = 60,
            rewardSummary = "",
            startMap = {
                label = "Mor'zul Bloodbringer — Burning Steppes",
                mapID = 1428,
                targetName = "Mor'zul Bloodbringer",
                x = 0.126,
                y = 0.314
            },
            turnin = "Dreadsteed Spirit, Dire Maul",
            xp = 7050
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Gnomeregan"] = {
        {
            faction = "Alliance",
            id = 2922,
            level = 26,
            name = "Save Techbot's Brain!",
            objective = "Bring Techbot's Memory Core to Tinkmaster Overspark in Ironforge.",
            pickup = "Tinkmaster Overspark, Ironforge",
            requires = 20,
            rewardSummary = "20s",
            startMap = {
                label = "Tinkmaster Overspark — Tinker Town, Ironforge",
                mapID = 1455,
                targetName = "Tinkmaster Overspark",
                x = 0.69,
                y = 0.5
            },
            turnin = "Tinkmaster Overspark, Ironforge",
            xp = 2650
        },
        {
            faction = "Alliance",
            id = 2962,
            level = 30,
            name = "The Only Cure is More Green Glow",
            objective = "Bring High Potency Radioactive Fallout and the Heavy Leaden Collection Phial back to Ozzie. The fallout collapses quickly.",
            pickup = "Ozzie Togglevolt, Kharanos, Dun Morogh",
            requires = 20,
            rewardSummary = "25s",
            startMap = {
                label = "Ozzie Togglevolt — Kharanos",
                mapID = 1426,
                targetName = "Ozzie Togglevolt",
                x = 0.45,
                y = 0.49
            },
            turnin = "Ozzie Togglevolt, Kharanos, Dun Morogh",
            xp = 2450
        },
        {
            faction = "Alliance",
            id = 2928,
            level = 30,
            name = "Gyrodrillmatic Excavationators",
            objective = "Bring twenty-four Robo-mechanical Guts to Shoni in Stormwind.",
            pickup = "Shoni the Shilent, Stormwind City",
            requires = 20,
            rewardChoice = true,
            rewardItems = {
                { 9608, "Shoni's Disarming Tool", 2 },
                { 9609, "Shilly Mitts", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Shoni the Shilent — Dwarven District, Stormwind",
                mapID = 1453,
                targetName = "Shoni the Shilent",
                x = 0.63,
                y = 0.34
            },
            turnin = "Shoni the Shilent, Stormwind City",
            xp = 2450
        },
        {
            faction = "Alliance",
            id = 2924,
            level = 30,
            name = "Essential Artificials",
            objective = "Bring 12 Essential Artificials to Klockmort Spannerspan in Ironforge.",
            pickup = "Klockmort Spannerspan, Ironforge",
            requires = 24,
            rewardSummary = "55s",
            startMap = {
                label = "Klockmort Spannerspan — Tinker Town, Ironforge",
                mapID = 1455,
                targetName = "Klockmort Spannerspan",
                x = 0.67,
                y = 0.46
            },
            turnin = "Klockmort Spannerspan, Ironforge",
            xp = 3050
        },
        {
            faction = "Alliance",
            id = 2930,
            level = 30,
            name = "Data Rescue",
            objective = "Bring a Prismatic Punch Card to Master Mechanic Castpipe in Ironforge.",
            pickup = "Master Mechanic Castpipe, Ironforge",
            requires = 25,
            rewardChoice = true,
            rewardItems = {
                { 9605, "Repairman's Cape", 2 },
                { 9604, "Mechanic's Pipehammer", 2 }
            },
            rewardSummary = "25s",
            startMap = {
                label = "Master Mechanic Castpipe — Tinker Town, Ironforge",
                mapID = 1455,
                targetName = "Master Mechanic Castpipe",
                x = 0.69,
                y = 0.48
            },
            turnin = "Master Mechanic Castpipe, Ironforge",
            xp = 3650
        },
        {
            faction = "Alliance",
            id = 2929,
            level = 35,
            name = "The Grand Betrayal",
            objective = "Kill Mekgineer Thermaplugg and return to High Tinker Mekkatorque.",
            pickup = "High Tinker Mekkatorque, Ironforge",
            requires = 25,
            rewardChoice = true,
            rewardItems = {
                { 9623, "Civinad Robes", 2 },
                { 9624, "Triprunner Dungarees", 2 },
                { 9625, "Dual Reinforced Leggings", 2 }
            },
            rewardSummary = "35s",
            startMap = {
                label = "High Tinker Mekkatorque — Tinker Town, Ironforge",
                mapID = 1455,
                targetName = "High Tinker Mekkatorque",
                x = 0.68,
                y = 0.49
            },
            turnin = "High Tinker Mekkatorque, Ironforge",
            xp = 2750
        },
        {
            faction = "Horde",
            id = 2843,
            level = 35,
            name = "Gnomer-gooooone!",
            objective = "Wait for Scooty to calibrate the Goblin Transponder.",
            pickup = "Scooty, Booty Bay, Stranglethorn Vale",
            requires = 20,
            rewardItems = {
                { 9173, "Goblin Transponder", 1 }
            },
            rewardSummary = "",
            startMap = {
                label = "Scooty — Booty Bay",
                mapID = 1434,
                targetName = "Scooty",
                x = 0.28,
                y = 0.77
            },
            turnin = "Scooty, Booty Bay, Stranglethorn Vale"
        },
        {
            faction = "Horde",
            id = 2841,
            level = 35,
            name = "Rig Wars",
            objective = "Retrieve the Rig Blueprints and Thermaplugg's Safe Combination and bring them to Nogg in Orgrimmar.",
            pickup = "Nogg, Orgrimmar",
            requires = 25,
            rewardChoice = true,
            rewardItems = {
                { 9623, "Civinad Robes", 2 },
                { 9624, "Triprunner Dungarees", 2 },
                { 9625, "Dual Reinforced Leggings", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Nogg — Valley of Honor, Orgrimmar",
                mapID = 1454,
                targetName = "Nogg",
                x = 0.76,
                y = 0.25
            },
            turnin = "Nogg, Orgrimmar",
            xp = 2750
        },
        {
            faction = "Both",
            id = 2904,
            level = 30,
            name = "A Fine Mess",
            objective = "Escort Kernobee to the Clockwerk Run exit, then report to Scooty in Booty Bay.",
            pickup = "Kernobee, inside Gnomeregan",
            requires = 20,
            rewardChoice = true,
            rewardItems = {
                { 9535, "Fire-welded Bracers", 2 },
                { 9536, "Fairywing Mantle", 2 }
            },
            rewardSummary = "",
            turnin = "Scooty, Booty Bay, Stranglethorn Vale",
            xp = 2450
        },
        {
            faction = "Both",
            id = 2951,
            level = 30,
            name = "The Sparklematic 5200!",
            objective = "Insert a Grime-Encrusted Object into the Sparklematic 5200, with three silver coins to start the machine.",
            pickup = "The Sparklematic 5200, inside Gnomeregan",
            requires = 25,
            rewardItems = {
                { 9363, "Sparklematic-Wrapped Box", 1 }
            },
            rewardSummary = "Sparklematic-Wrapped Box",
            turnin = "The Sparklematic 5200, inside Gnomeregan"
        },
        {
            faction = "Alliance",
            id = 2948,
            level = 35,
            name = "Gnome Improvement",
            objective = "Bring the Brilliant Gold Ring, a Silver Bar, a Moss Agate, and 30 silver coins to Talvash del Kissel in Ironforge.",
            pickup = "Talvash del Kissel, Mystic Ward, Ironforge",
            requires = 28,
            rewardItems = {
                { 9538, "Talvash's Gold Ring", 3 }
            },
            rewardSummary = "Talvash's Gold Ring",
            startMap = {
                label = "Talvash del Kissel — Mystic Ward, Ironforge",
                mapID = 1455,
                targetName = "Talvash del Kissel",
                x = 0.357,
                y = 0.04
            },
            turnin = "Talvash del Kissel, Mystic Ward, Ironforge",
            xp = 2750
        },
        {
            faction = "Horde",
            id = 2950,
            level = 35,
            name = "Nogg's Ring Redo",
            objective = "Bring the Brilliant Gold Ring, a Silver Bar, a Moss Agate, and 30 silver coins to Nogg in Orgrimmar.",
            pickup = "Nogg, Valley of Honor, Orgrimmar",
            requires = 28,
            rewardItems = {
                { 9588, "Nogg's Gold Ring", 3 }
            },
            rewardSummary = "Nogg's Gold Ring",
            startMap = {
                label = "Nogg — Valley of Honor, Orgrimmar",
                mapID = 1454,
                targetName = "Nogg",
                x = 0.76,
                y = 0.25
            },
            turnin = "Nogg, Valley of Honor, Orgrimmar",
            xp = 2750
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["LowerBlackrockSpire"] = {
        {
            faction = "Both",
            id = 4742,
            level = 60,
            name = "Seal of Ascension",
            objective = "Find the three gemstones of command: the Gemstone of Smolderthorn, Gemstone of Spirestone and Gemstone of Bloodaxe. Return them, along with the Unadorned Seal of Ascension, to Vaelan. The generals are War Master Voone of the Smolderthorn, Highlord Omokk of the Spirestone and Overlord Wyrmthalak of the Bloodaxe.",
            pickup = "Vaelan (Scarshield Infiltrator), Lower Blackrock Spire",
            requires = 57,
            rewardSummary = "",
            turnin = "Vaelan (Scarshield Infiltrator), Lower Blackrock Spire",
            xp = 8300
        },
        {
            faction = "Horde",
            id = 4981,
            level = 59,
            name = "Operative Bijou",
            objective = "Travel to Blackrock Spire and find out what happened to Bijou.",
            pickup = "Lexlort, Kargath, Badlands",
            requires = 55,
            rewardSummary = "",
            startMap = {
                label = "Lexlort — Badlands",
                mapID = 1418,
                targetName = "Lexlort",
                x = 0.058,
                y = 0.474
            },
            turnin = "Bijou, inside Lower Blackrock Spire"
        },
        {
            faction = "Horde",
            id = 4982,
            level = 59,
            name = "Bijou's Belongings",
            note = "Then take Bijou's Reconnaissance Report to Lexlort in Kargath for the reward.",
            objective = "Find Bijou's Belongings and return them to her. You recall her mentioning that she stashed them on the bottom floor of the city.",
            pickup = "Bijou, Lower Blackrock Spire",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 15858, "Freewind Gloves", 2 },
                { 15859, "Seapost Girdle", 2 }
            },
            rewardSummary = "1g 80s",
            turnin = "Bijou, Lower Blackrock Spire",
            xp = 6400
        },
        {
            faction = "Alliance",
            id = 5081,
            level = 60,
            name = "Maxwell's Mission",
            objective = "Travel to Blackrock Spire and destroy War Master Voone, Highlord Omokk, and Overlord Wyrmthalak. Return to Marshal Maxwell when the job is done.",
            pickup = "Marshal Maxwell, Morgan's Vigil, Burning Steppes",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 13958, "Wyrmthalak's Shackles", 3 },
                { 13959, "Omokk's Girth Restrainer", 3 },
                { 13961, "Halycon's Muzzle", 3 },
                { 13962, "Vosh'gajin's Strand", 3 },
                { 13963, "Voone's Vice Grips", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Marshal Maxwell — Burning Steppes",
                mapID = 1428,
                targetName = "Marshal Maxwell",
                x = 0.846,
                y = 0.688
            },
            turnin = "Marshal Maxwell, Morgan's Vigil, Burning Steppes",
            xp = 8300
        },
        {
            faction = "Horde",
            id = 4903,
            level = 60,
            name = "Warlord's Command",
            note = "Talk to Goretooth to receive his Command item and click it to start the quest. The Important Blackrock Documents spawn near the three generals.",
            objective = "Slay Highlord Omokk, War Master Voone, and Overlord Wyrmthalak. Recover Important Blackrock Documents. Return to Warlord Goretooth in Kargath when the mission has been accomplished.",
            pickup = "Warlord Goretooth, Kargath, Badlands",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 13958, "Wyrmthalak's Shackles", 3 },
                { 13959, "Omokk's Girth Restrainer", 3 },
                { 13961, "Halycon's Muzzle", 3 },
                { 13962, "Vosh'gajin's Strand", 3 },
                { 13963, "Voone's Vice Grips", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Warlord Goretooth — Badlands",
                mapID = 1418,
                targetName = "Warlord Goretooth",
                x = 0.03,
                y = 0.476
            },
            turnin = "Warlord Goretooth, Kargath, Badlands",
            xp = 8300
        },
        {
            faction = "Alliance",
            id = 4701,
            level = 59,
            name = "Put Her Down",
            note = "Kill Halycon, the worg den mother. Be ready for Gizrul the Slavener, who comes for you right after.",
            objective = "Travel to Blackrock Spire and destroy the source of the worg menace. As you left Helendis, he shouted a name: Halycon. It is what the orcs refer to in regards to the worg.",
            pickup = "Helendis Riverhorn, Morgan's Vigil, Burning Steppes",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 15824, "Astoria Robes", 2 },
                { 15825, "Traphook Jerkin", 2 },
                { 15827, "Jadescale Breastplate", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Helendis Riverhorn — Burning Steppes",
                mapID = 1428,
                targetName = "Helendis Riverhorn",
                x = 0.854,
                y = 0.688
            },
            turnin = "Helendis Riverhorn, Morgan's Vigil, Burning Steppes",
            xp = 6400
        },
        {
            faction = "Horde",
            id = 4724,
            level = 59,
            name = "The Pack Mistress",
            note = "Kill Halycon, the worg den mother. Be ready for Gizrul the Slavener, who comes for you right after.",
            objective = "Slay Halycon, pack mistress of the Bloodaxe worg.",
            pickup = "Galamav the Marksman, Kargath, Badlands",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 15824, "Astoria Robes", 2 },
                { 15825, "Traphook Jerkin", 2 },
                { 15827, "Jadescale Breastplate", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Galamav the Marksman — Badlands",
                mapID = 1418,
                targetName = "Galamav the Marksman",
                x = 0.058,
                y = 0.474
            },
            turnin = "Galamav the Marksman, Kargath, Badlands",
            xp = 6400
        },
        {
            faction = "Both",
            id = 4729,
            level = 59,
            name = "Kibler's Exotic Pets",
            note = "Use the supplied cage on a Bloodaxe Worg Pup in the worg area.",
            objective = "Travel to Blackrock Spire and find Bloodaxe Worg Pups. Use the cage to carry the ferocious little beasts. Bring back a Caged Worg Pup to Kibler.",
            pickup = "Kibler, Flame Crest, Burning Steppes",
            requires = 55,
            rewardItems = {
                { 12264, "Worg Carrier", 1 }
            },
            rewardSummary = "",
            startMap = {
                label = "Kibler — Burning Steppes",
                mapID = 1428,
                targetName = "Kibler",
                x = 0.658,
                y = 0.22
            },
            turnin = "Kibler, Flame Crest, Burning Steppes",
            xp = 6400
        },
        {
            faction = "Both",
            id = 4862,
            level = 59,
            name = "En-Ay-Es-Tee-Why",
            note = "Spire Spider Eggs are in the spider tunnels.",
            objective = "Travel to Blackrock Spire and collect 15 Spire Spider Eggs for Kibler. By the sound of it, these eggs could be found near spiders.",
            pickup = "Kibler, Flame Crest, Burning Steppes",
            requires = 55,
            rewardItems = {
                { 12529, "Smolderweb Carrier", 1 }
            },
            rewardSummary = "",
            startMap = {
                label = "Kibler — Burning Steppes",
                mapID = 1428,
                targetName = "Kibler",
                x = 0.658,
                y = 0.22
            },
            turnin = "Kibler, Flame Crest, Burning Steppes",
            xp = 6400
        },
        {
            faction = "Both",
            id = 4866,
            level = 60,
            name = "Mother's Milk",
            note = "Get poisoned by Mother Smolderweb and reach Ragged John while still poisoned. Don't let anyone cleanse it.",
            objective = "In the heart of Blackrock Spire you will find Mother Smolderweb. Engage her and get her to poison you. Return to Ragged John while poisoned so that he can 'milk' you.",
            pickup = "Ragged John, Flame Crest, Burning Steppes",
            requires = 55,
            rewardItems = {
                { 15873, "Ragged John's Neverending Cup", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Ragged John — Burning Steppes",
                mapID = 1428,
                targetName = "Ragged John",
                x = 0.65,
                y = 0.236
            },
            turnin = "Ragged John, Flame Crest, Burning Steppes",
            xp = 9950
        },
        {
            faction = "Both",
            id = 4867,
            level = 60,
            name = "Urok Doomhowl",
            note = "Bring Highlord Omokk's Head and a Roughshod Pike to Urok's Tribute Pile beyond the spiders to start the waves.",
            objective = "Read Warosh's Scroll. Bring Warosh's Mojo to Warosh.",
            pickup = "Warosh, Lower Blackrock Spire",
            requires = 55,
            rewardItems = {
                { 15867, "Prismcharm", 2 }
            },
            rewardSummary = "",
            turnin = "Warosh, Lower Blackrock Spire",
            xp = 9950
        },
        {
            faction = "Alliance",
            id = 5089,
            level = 60,
            name = "General Drakkisath's Command",
            note = "Leads to General Drakkisath's Demise in Upper Blackrock Spire.",
            objective = "Take General Drakkisath's Command to Marshal Maxwell in Burning Steppes.",
            pickup = "General Drakkisath's Command (drops from Overlord Wyrmthalak)",
            requires = 55,
            rewardSummary = "",
            startItem = { 12780, "General Drakkisath's Command", 1, "Dropped by Overlord Wyrmthalak in Lower Blackrock Spire" },
            turnin = "Marshal Maxwell, Morgan's Vigil, Burning Steppes",
            xp = 6600
        },
        {
            faction = "Both",
            id = 4788,
            level = 58,
            name = "The Final Tablets",
            note = "The fifth and sixth Mosh'aru tablets are in the Smolderthorn troll area. Continues with Confront Yeh'kinya and The Hand of Rastakhan.",
            objective = "Bring the Fifth and Sixth Mosh'aru Tablets to Prospector Ironboot in Tanaris.",
            pickup = "Prospector Ironboot, Steamwheedle Port, Tanaris",
            requires = 40,
            rewardSummary = "",
            startMap = {
                label = "Prospector Ironboot — Tanaris",
                mapID = 1446,
                targetName = "Prospector Ironboot",
                x = 0.668,
                y = 0.24
            },
            turnin = "Prospector Ironboot, Steamwheedle Port, Tanaris",
            xp = 7750
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Maraudon"] = {
        {
            faction = "Both",
            id = 7067,
            level = 48,
            name = "The Pariah's Instructions",
            note = "Loot the Amulet of Spirits from the Nameless Prophet in the outer caves, then use it to fight the five Khans: three in the outer caves, one on the purple route and one on the orange route. Combine their gems with the amulet.",
            objective = "Read the Pariah's Instructions. Afterwards, obtain the Amulet of Union from Maraudon and return it to the Centaur Pariah in southern Desolace.",
            pickup = "Centaur Pariah, southern Desolace",
            requires = 39,
            rewardItems = {
                { 17774, "Mark of the Chosen", 2 }
            },
            rewardSummary = "1g 40s",
            startMap = {
                label = "Centaur Pariah — Desolace",
                mapID = 1443,
                targetName = "Centaur Pariah",
                x = 0.434,
                y = 0.848
            },
            turnin = "Centaur Pariah, southern Desolace",
            xp = 5450
        },
        {
            faction = "Horde",
            id = 7068,
            level = 42,
            name = "Shadowshard Fragments",
            note = "Shadowshard elementals in the outer purple-crystal caves. It can be done without entering the instance.",
            objective = "Collect 10 Shadowshard Fragments from Maraudon and return them to Uthel'nay in Orgrimmar.",
            pickup = "Uthel'nay, Orgrimmar",
            requires = 39,
            rewardChoice = true,
            rewardItems = {
                { 17772, "Zealous Shadowshard Pendant", 2 },
                { 17773, "Prodigious Shadowshard Pendant", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Uthel'nay — Orgrimmar",
                mapID = 1454,
                targetName = "Uthel'nay",
                x = 0.388,
                y = 0.854
            },
            turnin = "Uthel'nay, Orgrimmar",
            xp = 3450
        },
        {
            faction = "Alliance",
            id = 7070,
            level = 42,
            name = "Shadowshard Fragments",
            note = "Shadowshard elementals in the outer purple-crystal caves. It can be done without entering the instance.",
            objective = "Collect 10 Shadowshard Fragments from Maraudon and return them to Archmage Tervosh in Theramore on the coast of Dustwallow Marsh.",
            pickup = "Archmage Tervosh, Theramore, Dustwallow Marsh",
            requires = 39,
            rewardChoice = true,
            rewardItems = {
                { 17772, "Zealous Shadowshard Pendant", 2 },
                { 17773, "Prodigious Shadowshard Pendant", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Archmage Tervosh — Dustwallow Marsh",
                mapID = 1445,
                targetName = "Archmage Tervosh",
                x = 0.452,
                y = 0.244
            },
            turnin = "Archmage Tervosh, Theramore, Dustwallow Marsh",
            xp = 3450
        },
        {
            faction = "Horde",
            id = 7029,
            level = 47,
            name = "Vyletongue Corruption",
            note = "Fill the Coated Cerulean Vial at the orange crystal pool in the outer caves, then use it on Vylestem Vines inside (orange side) and kill the Noxxious Scions to heal 8 plants.",
            objective = "Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon. Use the Filled Cerulean Vial on the Vylestem Vines to force the corrupted Noxxious Scion to emerge. Heal 8 plants by killing these Noxxious Scion, then return to Vark Battlescar in Shadowprey Village.",
            pickup = "Vark Battlescar, Shadowprey Village, Desolace",
            requires = 41,
            rewardChoice = true,
            rewardItems = {
                { 17768, "Woodseed Hoop", 2 },
                { 17778, "Sagebrush Girdle", 3 },
                { 17770, "Branchclaw Gauntlets", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Vark Battlescar — Desolace",
                mapID = 1443,
                targetName = "Vark Battlescar",
                x = 0.232,
                y = 0.702
            },
            turnin = "Vark Battlescar, Shadowprey Village, Desolace",
            xp = 5250
        },
        {
            faction = "Alliance",
            id = 7041,
            level = 47,
            name = "Vyletongue Corruption",
            note = "Fill the Coated Cerulean Vial at the orange crystal pool in the outer caves, then use it on Vylestem Vines inside (orange side) and kill the Noxxious Scions to heal 8 plants.",
            objective = "Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon. Use the Filled Cerulean Vial on the Vylestem Vines to force the corrupted Noxxious Scion to emerge. Heal 8 plants by killing these Noxxious Scion, then return to Talendria in Nijel's Point.",
            pickup = "Talendria, Nijel's Point, Desolace",
            requires = 41,
            rewardChoice = true,
            rewardItems = {
                { 17768, "Woodseed Hoop", 2 },
                { 17778, "Sagebrush Girdle", 3 },
                { 17770, "Branchclaw Gauntlets", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Talendria — Desolace",
                mapID = 1443,
                targetName = "Talendria",
                x = 0.684,
                y = 0.088
            },
            turnin = "Talendria, Nijel's Point, Desolace",
            xp = 5250
        },
        {
            faction = "Both",
            id = 7028,
            level = 47,
            name = "Twisted Evils",
            note = "Any Maraudon creature can drop the Theradric Crystal Carvings.",
            objective = "Collect 25 Theradric Crystal Carvings for Willow in Desolace.",
            pickup = "Willow, Desolace",
            requires = 41,
            rewardChoice = true,
            rewardItems = {
                { 17775, "Acumen Robes", 3 },
                { 17776, "Sprightring Helm", 3 },
                { 17777, "Relentless Chain", 3 },
                { 17779, "Hulkstone Pauldrons", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Willow — Desolace",
                mapID = 1443,
                targetName = "Willow",
                x = 0.62,
                y = 0.394
            },
            turnin = "Willow, Desolace",
            xp = 5250
        },
        {
            faction = "Both",
            id = 7044,
            level = 49,
            name = "Legends of Maraudon",
            note = "The Celebrian Rod drops from Noxxion and the Celebrian Diamond from Lord Vyletongue.",
            objective = "Recover the two parts of the Scepter of Celebras: the Celebrian Rod and the Celebrian Diamond. Find a way to speak with Celebras.",
            pickup = "Cavindra, Maraudon Orange Entrance, Desolace",
            requires = 41,
            rewardSummary = "",
            startMap = {
                detail = "Cavindra: Maraudon orange-side caverns, Desolace",
                label = "Cavindra — Desolace",
                mapID = 1443,
                targetName = "Cavindra",
                x = 0.321,
                y = 0.64
            },
            turnin = "Celebras the Redeemed, Maraudon",
            xp = 3400
        },
        {
            faction = "Both",
            id = 7046,
            level = 49,
            name = "The Scepter of Celebras",
            note = "Defeat Celebras the Cursed where the paths meet and turn in Legends of Maraudon to Celebras the Redeemed, then help with his ritual and speak to him again for the scepter.",
            objective = "Assist Celebras the Redeemed while he creates the Scepter of Celebras. Speak with him when the ritual is complete.",
            pickup = "Celebras the Redeemed, Maraudon",
            requires = 41,
            rewardItems = {
                { 17191, "Scepter of Celebras", 3 }
            },
            rewardSummary = "",
            turnin = "Celebras the Redeemed, Maraudon",
            xp = 5700
        },
        {
            faction = "Horde",
            id = 7064,
            level = 51,
            name = "Corruption of Earth and Seed",
            note = "Kill Princess Theradras in the inner cavern.",
            objective = "Slay Princess Theradras and return to Selendra near Shadowprey Village in Desolace.",
            pickup = "Selendra, Shadowprey Village, Desolace",
            requires = 45,
            rewardChoice = true,
            rewardItems = {
                { 17705, "Thrash Blade", 3 },
                { 17743, "Resurgence Rod", 3 },
                { 17753, "Verdant Keeper's Aim", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Selendra — Desolace",
                mapID = 1443,
                targetName = "Selendra",
                x = 0.268,
                y = 0.776
            },
            turnin = "Selendra, Shadowprey Village, Desolace",
            xp = 6100
        },
        {
            faction = "Alliance",
            id = 7065,
            level = 51,
            name = "Corruption of Earth and Seed",
            note = "Kill Princess Theradras in the inner cavern.",
            objective = "Slay Princess Theradras and return to Keeper Marandis at Nijel's Point in Desolace.",
            pickup = "Keeper Marandis, Nijel's Point, Desolace",
            requires = 45,
            rewardChoice = true,
            rewardItems = {
                { 17705, "Thrash Blade", 3 },
                { 17743, "Resurgence Rod", 3 },
                { 17753, "Verdant Keeper's Aim", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Keeper Marandis — Desolace",
                mapID = 1443,
                targetName = "Keeper Marandis",
                x = 0.638,
                y = 0.106
            },
            turnin = "Keeper Marandis, Nijel's Point, Desolace",
            xp = 6100
        },
        {
            faction = "Both",
            id = 7066,
            level = 51,
            name = "Seed of Life",
            note = "Zaetar's Spirit appears after Princess Theradras dies.",
            objective = "Seek out Remulos in Moonglade and give him the Seed of Life.",
            pickup = "Zaetar's Spirit, Maraudon",
            requires = 39,
            rewardSummary = "1g 50s",
            turnin = "Keeper Remulos, Moonglade",
            xp = 6100
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["MoltenCore"] = {
        {
            faction = "Both",
            id = 7848,
            level = 60,
            name = "Attunement to the Core",
            note = "Unlocks Lothos Riftwaker's direct teleport into Molten Core.",
            objective = "Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackrock Mountain.",
            pickup = "Lothos Riftwaker, Blackrock Mountain",
            requires = 55,
            rewardSummary = "7,500 XP  •  Molten Core Attunement",
            startMap = {
                label = "Lothos Riftwaker — Blackrock Mountain",
                mapID = 1428,
                targetName = "Lothos Riftwaker",
                x = 0.264,
                y = 0.246
            },
            turnin = "Lothos Riftwaker, Blackrock Mountain"
        },
        {
            faction = "Both",
            id = 6824,
            level = 60,
            name = "Hands of the Enemy",
            note = "Part of the Hydraxian Waterlords chain that unlocks Aqual Quintessence (used to douse the runes in Molten Core and summon Majordomo Executus).",
            objective = "Bring the Hands of Lucifron, Sulfuron, Gehennas, and Shazzrah to Duke Hydraxis in Azshara.",
            pickup = "Duke Hydraxis, Azshara (79.2, 73.6)",
            requires = 55,
            rewardItems = {
                { 17333, "Aqual Quintessence", 2 },
                { 22754, "Eternal Quintessence", 4 }
            },
            rewardSummary = "6,600 XP  •  Hydraxian Waterlords +500",
            startMap = {
                label = "Duke Hydraxis — Azshara",
                mapID = 1447,
                targetName = "Duke Hydraxis",
                x = 0.792,
                y = 0.736
            },
            turnin = "Duke Hydraxis, Azshara (79.2, 73.6)"
        },
        {
            faction = "Both",
            id = 7486,
            level = 60,
            name = "A Hero's Reward",
            objective = "Claim your reward from Hydraxis' Coffer after defeating Majordomo Executus.",
            pickup = "Hydraxis' Coffer, Azshara (79.3, 73.7)",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 18399, "Ocean's Breeze", 4 },
                { 18398, "Tidal Loop", 4 }
            },
            rewardSummary = "9,950 XP  •  Hydraxian Waterlords +500",
            startMap = {
                label = "Hydraxis' Coffer — Azshara",
                mapID = 1447,
                targetName = "Hydraxis' Coffer",
                x = 0.793,
                y = 0.737
            },
            turnin = "Hydraxis' Coffer, Azshara"
        },
        {
            faction = "Both",
            id = 7604,
            level = 60,
            name = "A Binding Contract",
            objective = "Bring a Sulfuron Ingot (dropped by Golemagg the Incinerator in Molten Core) to Lokhtos Darkbargainer.",
            pickup = "Lokhtos Darkbargainer, The Grim Guzzler, Blackrock Depths",
            profession = "BLACKSMITHING",
            requires = 60,
            rewardItems = {
                { 18592, "Plans: Sulfuron Hammer", 4 },
                { 17204, "Eye of Sulfuras", 5 },
                { 17182, "Sulfuras, Hand of Ragnaros", 5 }
            },
            rewardSummary = "Thorium Brotherhood +500",
            turnin = "Lokhtos Darkbargainer, The Grim Guzzler, Blackrock Depths"
        },
        {
            classOnly = "HUNTER",
            faction = "Both",
            id = 7636,
            level = 60,
            name = "Stave of the Ancients",
            objective = "Defeat the four disguises of the demons Simone, Klinfran, Solenor, and Artorius, and bring their heads to Vartrus the Ancient.",
            pickup = "Vartrus the Ancient, Felwood (requires Ancient Petrified Leaf from Majordomo's Cache)",
            requires = 60,
            rewardItems = {
                { 18713, "Rhok'delar, Longbow of the Ancient Keepers", 4 },
                { 18715, "Lok'delar, Stave of the Ancient Keepers", 4 }
            },
            rewardSummary = "9,950 XP",
            startItem = { 18703, "Ancient Petrified Leaf", 4, "Drops from Cache of the Firelord (Majordomo Executus)" },
            startMap = {
                label = "Vartrus the Ancient — Felwood",
                mapID = 1448,
                targetName = "Vartrus the Ancient",
                x = 0.48,
                y = 0.25
            },
            turnin = "Vartrus the Ancient, Irontree Woods, Felwood"
        },
        {
            classOnly = "PRIEST",
            faction = "Both",
            id = 7622,
            level = 60,
            name = "The Balance of Light and Shadow",
            objective = "Save 50 peasants from the Scourge attack before 15 peasants are slain, then combine The Eye of Divinity with The Eye of Shadow.",
            pickup = "Eris Havenfire, Eastern Plaguelands (requires The Eye of Divinity from Majordomo's Cache)",
            requires = 60,
            rewardItems = {
                { 18608, "Benediction", 4 },
                { 18609, "Anathema", 4 }
            },
            rewardSummary = "9,950 XP",
            startItem = { 18646, "The Eye of Divinity", 4, "Drops from Cache of the Firelord (Majordomo Executus)" },
            startMap = {
                label = "Eris Havenfire — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Eris Havenfire",
                x = 0.212,
                y = 0.186
            },
            turnin = "Eris Havenfire, Eastern Plaguelands"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Naxxramas"] = {
        {
            faction = "Both",
            id = 9121,
            level = 60,
            name = "The Dread Citadel - Naxxramas",
            note = "Honored: 5 Arcane Crystals, 2 Nexus Crystals, 1 Righteous Orb, 60g. Revered: 2 Arcane Crystals, 1 Nexus Crystal, 30g. Exalted: Free!",
            objective = "Bring the required materials (or be Exalted with the Argent Dawn) to Archmage Angela Dosantos to attune to Naxxramas.",
            pickup = "Archmage Angela Dosantos, Light's Hope Chapel, Eastern Plaguelands",
            requires = 60,
            rewardSummary = "Naxxramas Attunement  •  Argent Dawn +200",
            startMap = {
                label = "Archmage Angela Dosantos — Light's Hope Chapel",
                mapID = 1423,
                targetName = "Archmage Angela Dosantos",
                x = 0.816,
                y = 0.582
            },
            turnin = "Archmage Angela Dosantos, Light's Hope Chapel, Eastern Plaguelands"
        },
        {
            faction = "Both",
            id = 9120,
            level = 60,
            name = "The Fall of Kel'Thuzad",
            objective = "Bring The Phylactery of Kel'Thuzad to Father Inigo Montoy at Light's Hope Chapel in the Eastern Plaguelands.",
            pickup = "The Phylactery of Kel'Thuzad (dropped by Kel'Thuzad)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 23206, "Mark of the Champion", 4 },
                { 23207, "Mark of the Champion", 4 }
            },
            rewardSummary = "9,950 XP  •  Argent Dawn +500",
            startItem = { 22520, "The Phylactery of Kel'Thuzad", 4, "Dropped by Kel'Thuzad" },
            startMap = {
                label = "Father Inigo Montoy — Light's Hope Chapel",
                mapID = 1423,
                targetName = "Father Inigo Montoy",
                x = 0.816,
                y = 0.582
            },
            turnin = "Father Inigo Montoy, Light's Hope Chapel, Eastern Plaguelands"
        },
        {
            faction = "Both",
            id = 9230,
            level = 60,
            name = "Ramaladni's Icy Grasp",
            objective = "Recover the Fate of Ramaladni inside Naxxramas and return it to Light's Hope Chapel to receive Ramaladni's Icy Grasp.",
            pickup = "Commander Eligor Dawnbringer, Light's Hope Chapel, Eastern Plaguelands",
            requires = 60,
            rewardItems = {
                { 22699, "Icebane Gauntlets", 4 },
                { 22700, "Glacial Leggings", 4 },
                { 22701, "Polar Gloves", 4 },
                { 22691, "Corrupted Ashbringer", 4 }
            },
            rewardSummary = "9,950 XP  •  Argent Dawn +500",
            startMap = {
                label = "Commander Eligor Dawnbringer — Light's Hope Chapel",
                mapID = 1423,
                targetName = "Commander Eligor Dawnbringer",
                x = 0.814,
                y = 0.586
            },
            turnin = "Korfax, Champion of the Light, Light's Hope Chapel, Eastern Plaguelands"
        },
        {
            faction = "Both",
            id = 9256,
            level = 60,
            name = "Atiesh, Greatstaff of the Guardian",
            objective = "Combine 40 Splinters of Atiesh with the Staff Head of Atiesh (Kel'Thuzad) and Base of Atiesh (C'Thun), then cleanse the staff in Stratholme.",
            pickup = "Frame of Atiesh (created from 40 Splinters of Atiesh in Naxxramas)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 22589, "Atiesh, Greatstaff of the Guardian", 5 },
                { 22630, "Atiesh, Greatstaff of the Guardian", 5 },
                { 22631, "Atiesh, Greatstaff of the Guardian", 5 },
                { 22632, "Atiesh, Greatstaff of the Guardian", 5 }
            },
            rewardSummary = "Legendary Caster Staff",
            startItem = { 22726, "Splinter of Atiesh", 5, "Drops from bosses in Naxxramas" },
            startMap = {
                label = "Anachronos — Caverns of Time, Tanaris",
                mapID = 1446,
                targetName = "Anachronos",
                x = 0.65,
                y = 0.5
            },
            turnin = "Anachronos, Tanaris / Atiesh in Stratholme"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Onyxia"] = {
        {
            attunement = "ONYXIA",
            faction = "Alliance",
            id = 6502,
            level = 60,
            name = "Drakefire Amulet",
            note = "Final step of the Alliance Onyxia Attunement chain. Awards the Drakefire Amulet required to enter Onyxia's Lair.",
            objective = "Slay General Drakkisath in Upper Blackrock Spire and bring the Blood of the Black Dragon Champion to Haleh in Winterspring.",
            pickup = "Haleh, Mazthoril, Winterspring",
            requires = 50,
            rewardItems = {
                { 16309, "Drakefire Amulet", 3 }
            },
            rewardSummary = "9,550 XP",
            startMap = {
                label = "Haleh — Mazthoril, Winterspring",
                mapID = 1452,
                targetName = "Haleh",
                x = 0.544,
                y = 0.512
            },
            turnin = "Haleh, Mazthoril, Winterspring"
        },
        {
            attunement = "ONYXIA",
            faction = "Horde",
            id = 6602,
            level = 60,
            name = "Blood of the Black Dragon Champion",
            note = "Final step of the Horde Onyxia Attunement chain. Awards the Drakefire Amulet required to enter Onyxia's Lair.",
            objective = "Slay General Drakkisath in Upper Blackrock Spire and bring the Blood of the Black Dragon Champion to Rexxar.",
            pickup = "Rexxar, Desolace (patrols between Stonetalon and Feralas)",
            requires = 55,
            rewardItems = {
                { 16309, "Drakefire Amulet", 3 }
            },
            rewardSummary = "9,550 XP",
            startMap = {
                label = "Rexxar — Desolace",
                mapID = 1443,
                targetName = "Rexxar",
                x = 0.52,
                y = 0.5
            },
            turnin = "Rexxar, Desolace"
        },
        {
            faction = "Alliance",
            id = 7495,
            level = 60,
            name = "Victory for the Alliance",
            note = "Triggers the Rallying Cry of the Dragonslayer world buff across Stormwind!",
            objective = "Present the Head of Onyxia to Highlord Bolvar Fordragon in Stormwind Keep and Major Mattingly at the Stormwind gates.",
            pickup = "Head of Onyxia (dropped by Onyxia)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 18404, "Onyxia Tooth Pendant", 4 },
                { 18403, "Sapphiron Drape", 4 },
                { 18406, "Dragonslayer's Signet", 4 }
            },
            rewardSummary = "14,300 XP  •  Stormwind +500",
            startItem = { 18423, "Head of Onyxia", 4, "Dropped by Onyxia" },
            startMap = {
                label = "Highlord Bolvar Fordragon — Stormwind Keep",
                mapID = 1453,
                targetName = "Highlord Bolvar Fordragon",
                x = 0.782,
                y = 0.18
            },
            turnin = "Highlord Bolvar Fordragon, Stormwind Keep"
        },
        {
            faction = "Horde",
            id = 7490,
            level = 60,
            name = "Victory for the Horde",
            note = "Triggers the Rallying Cry of the Dragonslayer world buff across Orgrimmar!",
            objective = "Present the Head of Onyxia to Thrall in Orgrimmar and Overlord Runthak in the Drag.",
            pickup = "Head of Onyxia (dropped by Onyxia)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 18404, "Onyxia Tooth Pendant", 4 },
                { 18403, "Sapphiron Drape", 4 },
                { 18406, "Dragonslayer's Signet", 4 }
            },
            rewardSummary = "14,300 XP  •  Orgrimmar +500",
            startItem = { 18422, "Head of Onyxia", 4, "Dropped by Onyxia" },
            startMap = {
                label = "Thrall — Valley of Wisdom, Orgrimmar",
                mapID = 1454,
                targetName = "Thrall",
                x = 0.32,
                y = 0.378
            },
            turnin = "Thrall, Valley of Wisdom, Orgrimmar"
        },
        {
            faction = "Both",
            id = 7509,
            level = 60,
            name = "The Forging of Quel'Serrar",
            note = "Warrior & Paladin class blade quest.",
            objective = "Place the Unforged Rune Covered Blade before Onyxia so her Fire Breath heats it, then plunge it into her corpse after she falls.",
            pickup = "Lorekeeper Lydros, Dire Maul Athenaeum (starts from Foror's Compendium of Dragon Slaying)",
            requires = 60,
            rewardItems = {
                { 18348, "Quel'Serrar", 4 }
            },
            rewardSummary = "9,950 XP  •  Shen'dralar +500",
            startItem = { 18401, "Foror's Compendium of Dragon Slaying", 4, "Drops inside Dire Maul" },
            turnin = "Lorekeeper Lydros, Dire Maul Athenaeum"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Ragefire"] = {
        {
            faction = "Horde",
            id = 5723,
            level = 15,
            name = "Testing an Enemy's Strength",
            objective = "Kill 8 Ragefire Troggs and 8 Ragefire Shamans inside Ragefire Chasm.",
            pickup = "Rahauro, Elder Rise, Thunder Bluff",
            requires = 9,
            rewardSummary = "7s  •  Thunder Bluff +100",
            startMap = {
                label = "Rahauro",
                mapID = 1456,
                x = 0.704,
                y = 0.322
            },
            turnin = "Rahauro, Elder Rise, Thunder Bluff",
            xp = 1050
        },
        {
            faction = "Horde",
            id = 5722,
            level = 16,
            name = "Searching for the Lost Satchel",
            note = "From the first major three-way junction, take the right-hand tunnel, follow it uphill toward the dead end, then enter the small side room on the left. Interact with Maur's corpse there.",
            objective = "Find Maur Grimtotem's corpse inside Ragefire Chasm and search it for anything of interest.",
            pickup = "Rahauro, Elder Rise, Thunder Bluff",
            requires = 9,
            rewardSummary = "",
            startMap = {
                label = "Rahauro",
                mapID = 1456,
                x = 0.704,
                y = 0.322
            },
            turnin = "Maur Grimtotem's corpse, inside Ragefire Chasm",
            xp = 880
        },
        {
            faction = "Horde",
            id = 5724,
            level = 16,
            name = "Returning the Lost Satchel",
            objective = "Take the Grimtotem Satchel to Rahauro in Thunder Bluff.",
            pickup = "Grimtotem Satchel, taken from Maur Grimtotem's corpse inside Ragefire Chasm",
            requires = 9,
            rewardChoice = true,
            rewardItems = {
                { 15452, "Featherbead Bracers", 3 },
                { 15453, "Savannah Bracers", 3 }
            },
            rewardSummary = "Thunder Bluff +150",
            turnin = "Rahauro, Elder Rise, Thunder Bluff",
            xp = 1450
        },
        {
            faction = "Horde",
            id = 5728,
            level = 16,
            name = "Hidden Enemies",
            note = "Requires the earlier Hidden Enemies chain steps in Orgrimmar. The next Hidden Enemies step later offers:",
            noteRewardItems = {
                { 15443, "Kris of Orgrimmar", 3 },
                { 15445, "Hammer of Orgrimmar", 3 },
                { 15424, "Axe of Orgrimmar", 3 },
                { 15444, "Staff of Orgrimmar", 3 }
            },
            objective = "Kill Bazzalan and Jergosh the Invoker inside Ragefire Chasm.",
            pickup = "Thrall, Valley of Wisdom, Orgrimmar",
            requires = 9,
            rewardSummary = "8s  •  Orgrimmar +100",
            startMap = {
                label = "Thrall",
                mapID = 1454,
                x = 0.32,
                y = 0.378
            },
            turnin = "Thrall, Valley of Wisdom, Orgrimmar",
            xp = 1150
        },
        {
            faction = "Horde",
            id = 5761,
            level = 16,
            name = "Slaying the Beast",
            objective = "Slay Taragaman the Hungerer and recover Taragaman the Hungerer's Heart.",
            pickup = "Neeru Fireblade, Cleft of Shadow, Orgrimmar",
            requires = 9,
            rewardSummary = "8s",
            startMap = {
                label = "Neeru Fireblade",
                mapID = 1454,
                x = 0.496,
                y = 0.506
            },
            turnin = "Neeru Fireblade, Cleft of Shadow, Orgrimmar",
            xp = 1150
        },
        {
            faction = "Horde",
            id = 5725,
            level = 16,
            name = "The Power to Destroy...",
            objective = "Collect Spells of Shadow and Incantations from the Nether inside Ragefire Chasm.",
            pickup = "Varimathras, Royal Quarter, Undercity",
            requires = 9,
            rewardChoice = true,
            rewardItems = {
                { 15449, "Ghastly Trousers", 3 },
                { 15450, "Dredgemire Leggings", 3 },
                { 15451, "Gargoyle Leggings", 3 }
            },
            rewardSummary = "Undercity +150",
            startMap = {
                label = "Varimathras",
                mapID = 1458,
                x = 0.562,
                y = 0.926
            },
            turnin = "Varimathras, Royal Quarter, Undercity",
            xp = 1450
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["RazorfenDowns"] = {
        {
            faction = "Both",
            id = 3525,
            level = 37,
            name = "Extinguishing the Idol",
            note = "Waves of undead attack during the ritual. Talk to the brazier near the idol afterwards to finish.",
            objective = "Escort Belnistrasz to the Quilboar's idol in Razorfen Downs. Protect Belnistrasz while he performs the ritual to shut down the idol.",
            pickup = "Belnistrasz, Razorfen Downs",
            requires = 32,
            rewardItems = {
                { 10710, "Dragonclaw Ring", 3 }
            },
            rewardSummary = "",
            turnin = "Belnistrasz's Brazier, Razorfen Downs",
            xp = 4250
        },
        {
            faction = "Both",
            id = 6626,
            level = 35,
            name = "A Host of Evil",
            note = "These mobs are outside the instance, around the entrance.",
            objective = "Kill 8 Razorfen Battleguard, 8 Razorfen Thornweavers, and 8 Death's Head Cultists and return to Myriam Moonsinger near the entrance to Razorfen Downs.",
            pickup = "Myriam Moonsinger, Razorfen Downs thorn maze, The Barrens",
            requires = 28,
            rewardSummary = "75s",
            startMap = {
                label = "Myriam Moonsinger — The Barrens",
                mapID = 1413,
                targetName = "Myriam Moonsinger",
                x = 0.49,
                y = 0.948
            },
            turnin = "Myriam Moonsinger, Razorfen Downs thorn maze, The Barrens",
            xp = 3450
        },
        {
            faction = "Horde",
            id = 3341,
            level = 42,
            name = "Bring the End",
            objective = "Andrew Brownell wants you to kill Amnennar the Coldbringer and return his skull.",
            pickup = "Andrew Brownell, Undercity",
            requires = 37,
            rewardItems = {
                { 10823, "Vanquisher's Sword", 3 },
                { 10824, "Amberglow Talisman", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Andrew Brownell — Undercity",
                mapID = 1458,
                targetName = "Andrew Brownell",
                x = 0.74,
                y = 0.324
            },
            turnin = "Andrew Brownell, Undercity",
            xp = 4300
        },
        {
            faction = "Alliance",
            id = 3636,
            level = 42,
            name = "Bring the Light",
            objective = "Archbishop Benedictus wants you to slay Amnennar the Coldbringer in Razorfen Downs.",
            pickup = "Archbishop Benedictus, Stormwind",
            requires = 39,
            rewardItems = {
                { 10823, "Vanquisher's Sword", 3 },
                { 10824, "Amberglow Talisman", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Archbishop Benedictus — Stormwind",
                mapID = 1453,
                targetName = "Archbishop Benedictus",
                x = 0.496,
                y = 0.448
            },
            turnin = "Archbishop Benedictus, Stormwind",
            xp = 4300
        },
        {
            faction = "Horde",
            id = 6521,
            level = 36,
            money = 2000,
            name = "An Unholy Alliance",
            note = "Ambassador Malcin is in the tents of the outdoor thorn maze, before the instance portal. Starts from the Small Scroll dropped by Charlga Razorflank in Razorfen Kraul.",
            objective = "Bring Ambassador Malcin's Head to Varimathras in the Undercity.",
            pickup = "Varimathras, Royal Quarter, Undercity",
            requires = 28,
            rewardChoice = true,
            rewardItems = {
                { 17039, "Skullbreaker", 2 },
                { 17042, "Nail Spitter", 2 },
                { 17043, "Zealot's Robe", 2 }
            },
            rewardSummary = "20s",
            startMap = {
                label = "Varimathras — Royal Quarter, Undercity",
                mapID = 1458,
                x = 0.562,
                y = 0.926
            },
            turnin = "Varimathras, Royal Quarter, Undercity",
            xp = 3500
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["RazorfenKraul"] = {
        {
            faction = "Both",
            id = 1221,
            level = 26,
            name = "Blueleaf Tubers",
            objective = "Use the Crate with Holes to summon a Snufflenose Gopher and the Command Stick to make it find 6 Blueleaf Tubers. Bring them, the Command Stick and the Crate back to Mebok Mizzyrix.",
            pickup = "Mebok Mizzyrix, Ratchet, The Barrens",
            requires = 20,
            rewardItems = {
                { 6755, "#6755", 1 }
            },
            rewardSummary = "A Small Container of Gems",
            startMap = {
                label = "Mebok Mizzyrix — Ratchet",
                mapID = 1413,
                targetName = "Mebok Mizzyrix",
                x = 0.62,
                y = 0.37
            },
            turnin = "Mebok Mizzyrix, Ratchet, The Barrens",
            xp = 2100
        },
        {
            faction = "Both",
            id = 1144,
            level = 30,
            name = "Willix the Importer",
            objective = "Escort Willix the Importer out of Razorfen Kraul.",
            pickup = "Willix the Importer, inside Razorfen Kraul",
            requires = 22,
            rewardChoice = true,
            rewardItems = {
                { 6748, "Monkey Ring", 2 },
                { 6750, "Snake Hoop", 2 },
                { 6749, "Tiger Band", 2 }
            },
            rewardSummary = "",
            turnin = "Willix the Importer, inside Razorfen Kraul",
            xp = 3050
        },
        {
            faction = "Alliance",
            id = 1142,
            level = 30,
            name = "Mortality Wanes",
            objective = "Find Treshala's Pendant and return it to Treshala Fallowbrook in Darnassus.",
            pickup = "Heralath Fallowbrook, inside Razorfen Kraul",
            requires = 25,
            rewardChoice = true,
            rewardItems = {
                { 6751, "Mourning Shawl", 2 },
                { 6752, "Lancer Boots", 2 }
            },
            rewardSummary = "",
            turnin = "Treshala Fallowbrook, Darnassus",
            xp = 3050
        },
        {
            faction = "Alliance",
            id = 1101,
            level = 34,
            name = "The Crone of the Kraul",
            objective = "Bring Razorflank's Medallion to Falfindel Waywarder in Thalanaar.",
            pickup = "Falfindel Waywarder, Thalanaar, Feralas",
            requires = 29,
            rewardChoice = true,
            rewardItems = {
                { 4197, "Berylline Pads", 2 },
                { 6742, "Stonefist Girdle", 2 },
                { 6725, "Marbled Buckler", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Falfindel Waywarder — Thalanaar",
                mapID = 1444,
                targetName = "Falfindel Waywarder",
                x = 0.89,
                y = 0.46
            },
            turnin = "Falfindel Waywarder, Thalanaar, Feralas",
            xp = 3350
        },
        {
            faction = "Horde",
            id = 1102,
            level = 34,
            name = "A Vengeful Fate",
            objective = "Bring Razorflank's Heart to Auld Stonespire in Thunder Bluff.",
            pickup = "Auld Stonespire, Thunder Bluff",
            requires = 29,
            rewardChoice = true,
            rewardItems = {
                { 4197, "Berylline Pads", 2 },
                { 6742, "Stonefist Girdle", 2 },
                { 6725, "Marbled Buckler", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Auld Stonespire — Thunder Bluff",
                mapID = 1456,
                targetName = "Auld Stonespire",
                x = 0.36,
                y = 0.59
            },
            turnin = "Auld Stonespire, Thunder Bluff",
            xp = 4050
        },
        {
            faction = "Horde",
            id = 1109,
            level = 33,
            name = "Going, Going, Guano!",
            objective = "Bring 1 pile of Kraul Guano from the Kraul bats to Master Apothecary Faranell.",
            pickup = "Master Apothecary Faranell, Undercity",
            requires = 30,
            rewardSummary = "",
            startMap = {
                label = "Master Apothecary Faranell — Apothecarium",
                mapID = 1458,
                targetName = "Master Apothecary Faranell",
                x = 0.48,
                y = 0.69
            },
            turnin = "Master Apothecary Faranell, Undercity",
            xp = 3300
        },
        {
            faction = "Horde",
            id = 6521,
            level = 36,
            money = 2000,
            name = "An Unholy Alliance",
            objective = "Bring Ambassador Malcin's Head to Varimathras in the Undercity.",
            pickup = "Varimathras, Royal Quarter, Undercity",
            requires = 28,
            rewardChoice = true,
            rewardItems = {
                { 17039, "Skullbreaker", 2 },
                { 17042, "Nail Spitter", 2 },
                { 17043, "Zealot's Robe", 2 }
            },
            rewardSummary = "20s",
            startMap = {
                label = "Varimathras — Royal Quarter, Undercity",
                mapID = 1458,
                x = 0.562,
                y = 0.926
            },
            turnin = "Varimathras, Royal Quarter, Undercity",
            xp = 3500
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["ScarletMonasteryArmory"] = {
        {
            faction = "Horde",
            id = 1048,
            level = 42,
            name = "Into The Scarlet Monastery",
            note = "Herod is in the Armory; Loksey in the Library; Mograine and Whitemane in the Cathedral.",
            objective = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Varimathras in the Undercity.",
            pickup = "Varimathras, Undercity",
            requires = 33,
            rewardChoice = true,
            rewardItems = {
                { 6802, "Sword of Omen", 3 },
                { 6803, "Prophetic Cane", 3 },
                { 10711, "Dragon's Blood Necklace", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Varimathras — Royal Quarter, Undercity",
                mapID = 1458,
                targetName = "Varimathras",
                x = 0.562,
                y = 0.926
            },
            turnin = "Varimathras, Undercity",
            xp = 5150
        },
        {
            faction = "Alliance",
            id = 1053,
            level = 40,
            name = "In the Name of the Light",
            note = "Herod is in the Armory; Loksey in the Library; Mograine and Whitemane in the Cathedral.\n\nOptional introductory quest:",
            objective = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Raleigh the Devout in Southshore.",
            pickup = "Raleigh the Devout, Southshore",
            requires = 34,
            rewardChoice = true,
            rewardItems = {
                { 6829, "Sword of Serenity", 3 },
                { 6830, "Bonebiter", 3 },
                { 6831, "Black Menace", 3 },
                { 11262, "Orb of Lorica", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Raleigh the Devout — Hillsbrad Foothills",
                mapID = 1424,
                targetName = "Raleigh the Devout",
                x = 0.514,
                y = 0.584
            },
            turnin = "Raleigh the Devout, Southshore",
            xp = 4700
        },
        {
            faction = "Horde",
            id = 1113,
            level = 33,
            name = "Hearts of Zeal",
            note = "Monastery-wide collection: any Scarlet humanoid on the way to the Armory can drop Hearts of Zeal.",
            objective = "Master Apothecary Faranell in the Undercity wants 20 Hearts of Zeal.",
            pickup = "Master Apothecary Faranell, Undercity",
            requires = 30,
            rewardSummary = "",
            startMap = {
                label = "Master Apothecary Faranell — Apothecarium",
                mapID = 1458,
                targetName = "Master Apothecary Faranell",
                x = 0.48,
                y = 0.69
            },
            turnin = "Master Apothecary Faranell, Undercity",
            xp = 3300
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["ScarletMonasteryCathedral"] = {
        {
            faction = "Horde",
            id = 1048,
            level = 42,
            name = "Into The Scarlet Monastery",
            note = "Herod is in the Armory; Loksey in the Library; Mograine and Whitemane in the Cathedral.",
            objective = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Varimathras in the Undercity.",
            pickup = "Varimathras, Undercity",
            requires = 33,
            rewardChoice = true,
            rewardItems = {
                { 6802, "Sword of Omen", 3 },
                { 6803, "Prophetic Cane", 3 },
                { 10711, "Dragon's Blood Necklace", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Varimathras — Royal Quarter, Undercity",
                mapID = 1458,
                targetName = "Varimathras",
                x = 0.562,
                y = 0.926
            },
            turnin = "Varimathras, Undercity",
            xp = 5150
        },
        {
            faction = "Alliance",
            id = 1053,
            level = 40,
            name = "In the Name of the Light",
            note = "Herod is in the Armory; Loksey in the Library; Mograine and Whitemane in the Cathedral.\n\nOptional introductory quest:",
            objective = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Raleigh the Devout in Southshore.",
            pickup = "Raleigh the Devout, Southshore",
            requires = 34,
            rewardChoice = true,
            rewardItems = {
                { 6829, "Sword of Serenity", 3 },
                { 6830, "Bonebiter", 3 },
                { 6831, "Black Menace", 3 },
                { 11262, "Orb of Lorica", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Raleigh the Devout — Hillsbrad Foothills",
                mapID = 1424,
                targetName = "Raleigh the Devout",
                x = 0.514,
                y = 0.584
            },
            turnin = "Raleigh the Devout, Southshore",
            xp = 4700
        },
        {
            faction = "Horde",
            id = 1113,
            level = 33,
            name = "Hearts of Zeal",
            note = "Monastery-wide collection: any Scarlet humanoid on the way to the Cathedral can drop Hearts of Zeal.",
            objective = "Master Apothecary Faranell in the Undercity wants 20 Hearts of Zeal.",
            pickup = "Master Apothecary Faranell, Undercity",
            requires = 30,
            rewardSummary = "",
            startMap = {
                label = "Master Apothecary Faranell — Apothecarium",
                mapID = 1458,
                targetName = "Master Apothecary Faranell",
                x = 0.48,
                y = 0.69
            },
            turnin = "Master Apothecary Faranell, Undercity",
            xp = 3300
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["ScarletMonasteryGraveyard"] = {
        {
            faction = "Horde",
            id = 1051,
            level = 33,
            name = "Vorrel's Revenge",
            objective = "Return Vorrel Sengutz's wedding ring (from Nancy Vishas) to Monika Sengutz in Tarren Mill.",
            pickup = "Vorrel Sengutz, inside the Graveyard",
            requires = 25,
            rewardChoice = true,
            rewardItems = {
                { 7750, "Mantle of Woe", 2 },
                { 4643, "Grimsteel Cape", 2 }
            },
            rewardSummary = "Vorrel's Boots",
            turnin = "Monika Sengutz, Tarren Mill, Hillsbrad Foothills",
            xp = 3300
        },
        {
            faction = "Horde",
            id = 1113,
            level = 33,
            name = "Hearts of Zeal",
            objective = "Bring 20 Hearts of Zeal from the Scarlet Monastery to Master Apothecary Faranell.",
            pickup = "Master Apothecary Faranell, Undercity",
            requires = 30,
            rewardSummary = "",
            startMap = {
                label = "Master Apothecary Faranell — Apothecarium",
                mapID = 1458,
                targetName = "Master Apothecary Faranell",
                x = 0.48,
                y = 0.69
            },
            turnin = "Master Apothecary Faranell, Undercity",
            xp = 3300
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["ScarletMonasteryLibrary"] = {
        {
            faction = "Alliance",
            id = 1050,
            level = 38,
            name = "Mythology of the Titans",
            objective = "Retrieve Mythology of the Titans from the Monastery and bring it to Librarian Mae Paledust in Ironforge.",
            pickup = "Librarian Mae Paledust, Ironforge",
            requires = 28,
            rewardItems = {
                { 7746, "Explorers' League Commendation", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Librarian Mae Paledust — Hall of Explorers",
                mapID = 1455,
                targetName = "Librarian Mae Paledust",
                x = 0.744,
                y = 0.128
            },
            turnin = "Librarian Mae Paledust, Ironforge",
            xp = 3550
        },
        {
            faction = "Horde",
            id = 1049,
            level = 38,
            name = "Compendium of the Fallen",
            objective = "Retrieve the Compendium of the Fallen from the Monastery and return to Sage Truthseeker in Thunder Bluff.",
            pickup = "Sage Truthseeker, Thunder Bluff",
            requires = 28,
            rewardChoice = true,
            rewardItems = {
                { 7747, "Vile Protector", 3 },
                { 17508, "Forcestone Buckler", 3 },
                { 7749, "Omega Orb", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Sage Truthseeker — Thunder Bluff",
                mapID = 1456,
                targetName = "Sage Truthseeker",
                x = 0.346,
                y = 0.476
            },
            turnin = "Sage Truthseeker, Thunder Bluff",
            xp = 3550
        },
        {
            faction = "Horde",
            id = 1394,
            level = 36,
            name = "Final Passage",
            objective = "Speak to Dorn Plainstalker in Thousand Needles.",
            pickup = "Parqual Fintallas, Undercity",
            requires = 25,
            rewardChoice = true,
            rewardItems = {
                { 6804, "Windstorm Hammer", 3 },
                { 6806, "Dancing Flame", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Parqual Fintallas — Undercity",
                mapID = 1458,
                targetName = "Parqual Fintallas",
                x = 0.574,
                y = 0.654
            },
            turnin = "Dorn Plainstalker, Thousand Needles",
            xp = 4200
        },
        {
            faction = "Horde",
            id = 1048,
            level = 42,
            name = "Into The Scarlet Monastery",
            note = "Herod is in the Armory; Loksey in the Library; Mograine and Whitemane in the Cathedral.",
            objective = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Varimathras in the Undercity.",
            pickup = "Varimathras, Undercity",
            requires = 33,
            rewardChoice = true,
            rewardItems = {
                { 6802, "Sword of Omen", 3 },
                { 6803, "Prophetic Cane", 3 },
                { 10711, "Dragon's Blood Necklace", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Varimathras — Royal Quarter, Undercity",
                mapID = 1458,
                targetName = "Varimathras",
                x = 0.562,
                y = 0.926
            },
            turnin = "Varimathras, Undercity",
            xp = 5150
        },
        {
            faction = "Alliance",
            id = 1053,
            level = 40,
            name = "In the Name of the Light",
            note = "Herod is in the Armory; Loksey in the Library; Mograine and Whitemane in the Cathedral.\n\nOptional introductory quest:",
            objective = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Raleigh the Devout in Southshore.",
            pickup = "Raleigh the Devout, Southshore",
            requires = 34,
            rewardChoice = true,
            rewardItems = {
                { 6829, "Sword of Serenity", 3 },
                { 6830, "Bonebiter", 3 },
                { 6831, "Black Menace", 3 },
                { 11262, "Orb of Lorica", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Raleigh the Devout — Hillsbrad Foothills",
                mapID = 1424,
                targetName = "Raleigh the Devout",
                x = 0.514,
                y = 0.584
            },
            turnin = "Raleigh the Devout, Southshore",
            xp = 4700
        },
        {
            faction = "Horde",
            id = 1113,
            level = 33,
            name = "Hearts of Zeal",
            objective = "Bring 20 Hearts of Zeal from the Scarlet Monastery to Master Apothecary Faranell.",
            pickup = "Master Apothecary Faranell, Undercity",
            requires = 30,
            rewardSummary = "",
            startMap = {
                label = "Master Apothecary Faranell — Apothecarium",
                mapID = 1458,
                targetName = "Master Apothecary Faranell",
                x = 0.48,
                y = 0.69
            },
            turnin = "Master Apothecary Faranell, Undercity",
            xp = 3300
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Scholomance"] = {
        {
            faction = "Both",
            id = 5466,
            level = 60,
            name = "The Lich, Ras Frostwhisper",
            note = "Use the Soulbound Keepsake on Ras Frostwhisper to make him human, then kill him and bring back his human head.",
            objective = "Find Ras Frostwhisper in the Scholomance. When you have found him, use the Soulbound Keepsake on his undead visage. Should you succeed in reverting him to a mortal, strike him down and recover the Human Head of Ras Frostwhisper. Take the head back to Magistrate Marduke.",
            pickup = "Magistrate Marduke, Caer Darrow, Western Plaguelands",
            requires = 57,
            rewardChoice = true,
            rewardItems = {
                { 13982, "Warblade of Caer Darrow", 3 },
                { 13986, "Crown of Caer Darrow", 3 },
                { 13984, "Darrowspike", 3 },
                { 14002, "Darrowshire Strongguard", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Magistrate Marduke — Western Plaguelands",
                mapID = 1422,
                targetName = "Magistrate Marduke",
                x = 0.704,
                y = 0.74
            },
            turnin = "Magistrate Marduke, Caer Darrow, Western Plaguelands",
            xp = 9950
        },
        {
            faction = "Alliance",
            id = 5343,
            level = 60,
            name = "Barov Family Fortune",
            note = "The four deeds: Southshore in the first large chamber, Tarren Mill before the hatchlings, Brill by Ras Frostwhisper, Caer Darrow by Lord Alexei Barov. The follow-up The Last Barov sends you to kill the rival brother.",
            objective = "Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The Deed to Brill; The Deed to Tarren Mill; and The Deed to Southshore. Return to Weldon Barov when you have completed this task.",
            pickup = "Weldon Barov, Chillwind Camp, Western Plaguelands",
            requires = 52,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Weldon Barov — Western Plaguelands",
                mapID = 1422,
                targetName = "Weldon Barov",
                x = 0.434,
                y = 0.834
            },
            turnin = "Weldon Barov, Chillwind Camp, Western Plaguelands",
            xp = 6600
        },
        {
            faction = "Horde",
            id = 5341,
            level = 60,
            name = "Barov Family Fortune",
            note = "The four deeds: Southshore in the first large chamber, Tarren Mill before the hatchlings, Brill by Ras Frostwhisper, Caer Darrow by Lord Alexei Barov. The follow-up The Last Barov sends you to kill the rival brother.",
            objective = "Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The Deed to Brill; The Deed to Tarren Mill; and The Deed to Southshore. Return to Alexi Barov when you have completed this task.",
            pickup = "Alexi Barov, The Bulwark, Tirisfal Glades",
            requires = 52,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Alexi Barov — Tirisfal Glades",
                mapID = 1420,
                targetName = "Alexi Barov",
                x = 0.83,
                y = 0.714
            },
            turnin = "Alexi Barov, The Bulwark, Tirisfal Glades",
            xp = 6600
        },
        {
            faction = "Both",
            id = 4771,
            level = 60,
            name = "Dawn's Gambit",
            note = "Use Dawn's Gambit in the Viewing Room and defeat Vectus.",
            objective = "Place Dawn's Gambit in the Viewing Room of the Scholomance. Defeat Vectus, then return to Betina Bigglezink.",
            pickup = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            requires = 57,
            rewardChoice = true,
            rewardItems = {
                { 15853, "Windreaper", 3 },
                { 15854, "Dancing Sliver", 3 }
            },
            rewardSummary = "2g 70s",
            startMap = {
                label = "Betina Bigglezink — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Betina Bigglezink",
                x = 0.737,
                y = 0.505
            },
            turnin = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            xp = 9950
        },
        {
            faction = "Both",
            id = 5529,
            level = 58,
            name = "Plagued Hatchlings",
            note = "Kill 20 Plagued Hatchlings. After turning this in, hatchlings can drop Healthy Dragon Scales, which start a repeatable turn-in to Betina.",
            objective = "Kill 20 Plagued Hatchlings, then return to Betina Bigglezink at the Light's Hope Chapel.",
            pickup = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            requires = 55,
            rewardSummary = "90s",
            startMap = {
                label = "Betina Bigglezink — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Betina Bigglezink",
                x = 0.737,
                y = 0.505
            },
            turnin = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            xp = 6200
        },
        {
            classOnly = "WARLOCK",
            faction = "Both",
            id = 7629,
            level = 60,
            name = "Imp Delivery",
            note = "Warlock dreadsteed quest. Release the Imp in a Jar at the alchemy lab in Ras Frostwhisper's room and wait for the parchment.",
            objective = "Bring the Imp in a Jar to the alchemy lab in the Scholomance. After the parchment is created, return the jar to Gorzeeki Wildeyes.",
            pickup = "Gorzeeki Wildeyes, Altar of Storms, Burning Steppes",
            requires = 60,
            rewardSummary = "",
            startMap = {
                label = "Gorzeeki Wildeyes — Burning Steppes",
                mapID = 1428,
                targetName = "Gorzeeki Wildeyes",
                x = 0.124,
                y = 0.314
            },
            turnin = "Gorzeeki Wildeyes, Altar of Storms, Burning Steppes",
            xp = 6600
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 7647,
            level = 60,
            name = "Judgment and Redemption",
            note = "Paladin charger quest. Clear Rattlegore's basement in the Great Ossuary, use the Divination Scryer and defeat the spirits and Death Knight Darkreaver.",
            objective = "Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth the spirits you must judge. Defeating these spirits will summon forth Death Knight Darkreaver. Defeat him and reclaim the lost soul of the fallen charger. Give the Charger's Redeemed Soul and the Blessed Enchanted Barding to Darkreaver's Fallen Charger.",
            pickup = "Lord Grayson Shadowbreaker, Cathedral of Light, Stormwind",
            requires = 60,
            rewardSummary = "",
            startMap = {
                label = "Lord Grayson Shadowbreaker — Stormwind",
                mapID = 1453,
                targetName = "Lord Grayson Shadowbreaker",
                x = 0.494,
                y = 0.476
            },
            turnin = "Darkreaver's Fallen Charger, Scholomance",
            xp = 9950
        },
        {
            classOnly = "SHAMAN",
            faction = "Horde",
            id = 7668,
            level = 60,
            name = "The Darkreaver Menace",
            note = "Shaman quest. Clear Rattlegore's basement, use the scryer and defeat Death Knight Darkreaver; return his head.",
            objective = "Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth spirits you must fight. Defeating these spirits will summon forth Death Knight Darkreaver; defeat him. Bring Darkreaver's Head to Sagorne Creststrider in the Valley of Wisdom, Orgrimmar.",
            pickup = "Sagorne Creststrider, Valley of Wisdom, Orgrimmar",
            requires = 58,
            rewardItems = {
                { 18807, "Helm of Latent Power", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Sagorne Creststrider — Orgrimmar",
                mapID = 1454,
                targetName = "Sagorne Creststrider",
                x = 0.384,
                y = 0.36
            },
            turnin = "Sagorne Creststrider, Valley of Wisdom, Orgrimmar",
            xp = 9950
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["ShadowfangKeep"] = {
        {
            faction = "Horde",
            id = 1098,
            level = 25,
            name = "Deathstalkers in Shadowfang",
            objective = "Find Deathstalker Adamant and Deathstalker Vincent inside Shadowfang Keep.",
            pickup = "High Executor Hadrec, The Sepulcher, Silverpine Forest",
            requires = 18,
            rewardItems = {
                { 3324, "Ghostly Mantle", 3 }
            },
            rewardSummary = "18s  •  Undercity +100",
            startMap = {
                label = "High Executor Hadrec",
                mapID = 1421,
                x = 0.434,
                y = 0.409
            },
            turnin = "Deathstalker Vincent, inside Shadowfang Keep",
            xp = 2000
        },
        {
            classOnly = "WARLOCK",
            faction = "Both",
            id = 1740,
            level = 25,
            name = "The Orb of Soran'ruk",
            note = "Warlock class quest. The fragments come from Shadowfang Keep and Blackfathom Deeps.",
            objective = "Find 3 Soran'ruk Fragments and 1 Large Soran'ruk Fragment and return them to Doan Karhan.",
            pickup = "Doan Karhan, The Barrens",
            requires = 20,
            rewardChoice = true,
            rewardItems = {
                { 6898, "Orb of Soran'ruk", 3 },
                { 15109, "Staff of Soran'ruk", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Doan Karhan",
                mapID = 1413,
                x = 0.493,
                y = 0.572
            },
            turnin = "Doan Karhan, The Barrens",
            xp = 2550
        },
        {
            faction = "Horde",
            id = 1013,
            level = 26,
            name = "The Book of Ur",
            objective = "Bring the Book of Ur from Shadowfang Keep to Keeper Bel'dugur.",
            pickup = "Keeper Bel'dugur, Apothecarium, Undercity",
            requires = 16,
            rewardChoice = true,
            rewardItems = {
                { 6335, "Grizzled Boots", 3 },
                { 4534, "Steel-clasped Bracers", 3 }
            },
            rewardSummary = "Undercity +100",
            startMap = {
                label = "Keeper Bel'dugur",
                mapID = 1458,
                x = 0.537,
                y = 0.545
            },
            turnin = "Keeper Bel'dugur, Apothecarium, Undercity",
            xp = 2100
        },
        {
            faction = "Horde",
            id = 1014,
            level = 27,
            name = "Arugal Must Die",
            note = "The current Forever quest data also lists Arcane Intellect as a learned reward.",
            objective = "Kill Archmage Arugal and bring his head to Dalar Dawnweaver.",
            pickup = "Dalar Dawnweaver, The Sepulcher, Silverpine Forest",
            requires = 18,
            rewardItems = {
                { 6414, "Seal of Sylvanas", 3 }
            },
            rewardSummary = "Undercity +200",
            startMap = {
                label = "Dalar Dawnweaver",
                mapID = 1421,
                x = 0.442,
                y = 0.398
            },
            turnin = "Dalar Dawnweaver, The Sepulcher, Silverpine Forest",
            xp = 3300
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 1806,
            level = 22,
            name = "The Test of Righteousness",
            note = "Paladin class quest for humans and dwarves. In this dungeon: Jordan's Smithing Hammer is picked up from the object Jordan's Hammer in the courtyard. The other parts are Whitestone Oak Lumber (The Deadmines), the Kor Gem (Blackfathom Deeps) and Jordan's ore shipment (Loch Modan).",
            objective = "Wait for Jordan Stilwell to finish forging a weapon for you.",
            pickup = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
            requires = 20,
            rewardItems = {
                { 6953, "Verigan's Fist", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Jordan Stilwell — Gates of Ironforge",
                mapID = 1426,
                targetName = "Jordan Stilwell",
                x = 0.526,
                y = 0.368
            },
            turnin = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
            xp = 2200
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Stratholme"] = {
        {
            faction = "Both",
            id = 5262,
            level = 60,
            name = "The Truth Comes Crashing Down",
            note = "Hand in The Archivist first, or Balnazzar's head will not start this quest.",
            objective = "Take the Head of Balnazzar to Duke Nicholas Zverenhoff in the Eastern Plaguelands.",
            pickup = "Head of Balnazzar (drops from Balnazzar)",
            requires = 55,
            rewardSummary = "",
            startItem = { 13250, "Head of Balnazzar", 1, "Dropped by Balnazzar (hand in The Archivist first)" },
            turnin = "Duke Nicholas Zverenhoff, Light's Hope Chapel, Eastern Plaguelands",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5212,
            level = 60,
            name = "The Flesh Does Not Lie",
            note = "Any undead in Stratholme can drop Plagued Flesh Samples.",
            objective = "Recover 20 Plagued Flesh Samples from Stratholme and return them to Betina Bigglezink. You suspect that any creature in Stratholme would have said flesh sample.",
            pickup = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            requires = 55,
            rewardSummary = "1g 80s",
            startMap = {
                label = "Betina Bigglezink — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Betina Bigglezink",
                x = 0.737,
                y = 0.505
            },
            turnin = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            xp = 6600
        },
        {
            faction = "Both",
            id = 5243,
            level = 60,
            name = "Houses of the Holy",
            note = "Collect 5 Stratholme Holy Water from the supply crates in the streets; some crates spawn enemies.",
            objective = "Travel to Stratholme, in the north. Search the supply crates that litter the city and recover 5 Stratholme Holy Water. Return to Leonid Barthalomew the Revered when you have collected enough of the blessed fluid.",
            pickup = "Leonid Barthalomew the Revered, Light's Hope Chapel, Eastern Plaguelands",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 13216, "Crown of the Penitent", 3 },
                { 13217, "Band of the Penitent", 3 }
            },
            rewardSummary = "1g 80s",
            startMap = {
                label = "Leonid Barthalomew the Revered — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Leonid Barthalomew the Revered",
                x = 0.739,
                y = 0.49
            },
            turnin = "Leonid Barthalomew the Revered, Light's Hope Chapel, Eastern Plaguelands",
            xp = 6600
        },
        {
            faction = "Both",
            id = 5214,
            level = 60,
            name = "The Great Ezra Grimm",
            note = "Newer Classic records call him Ezra Grimm. Clear the smoke shop, touch the tobacco box and kill the shopkeeper.",
            objective = "Find Fras Siabi's smoke shop in Stratholme and recover a box of Siabi's Premium Tobacco. Return to Smokey LaRue when the job is done.",
            pickup = "Smokey LaRue, Light's Hope Chapel, Eastern Plaguelands",
            requires = 55,
            rewardItems = {
                { 13171, "Smokey's Lighter", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Smokey LaRue — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Smokey LaRue",
                x = 0.728,
                y = 0.492
            },
            turnin = "Smokey LaRue, Light's Hope Chapel, Eastern Plaguelands",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5848,
            level = 60,
            name = "Of Love and Family",
            note = "Take the painting hidden behind the twin-moons picture in Archivist Galford's room before you burn the archives.",
            objective = "Travel to Stratholme, in the northern part of the Plaguelands. It is in the Scarlet Bastion that you will find the painting 'Of Love and Family,' hidden behind another painting depicting the twin moons of our world. Return the painting to Tirion Fordring.",
            pickup = "Artist Renfray, Caer Darrow, Western Plaguelands",
            requires = 52,
            rewardSummary = "",
            startMap = {
                label = "Artist Renfray — Western Plaguelands",
                mapID = 1422,
                targetName = "Artist Renfray",
                x = 0.656,
                y = 0.754
            },
            turnin = "Tirion Fordring, Eastern Plaguelands",
            xp = 6600
        },
        {
            faction = "Both",
            id = 5122,
            level = 60,
            name = "The Medallion of Faith",
            note = "Malor's Strongbox in the Scarlet Bastion holds the medallion. Give it to Aurius in the chapel before fighting the Baron.",
            objective = "Retrieve the Medallion of Faith from Malor the Zealous in the Scarlet Bastion and bring it back to Aurius.",
            pickup = "Aurius, Stratholme",
            requires = 55,
            rewardSummary = "",
            turnin = "Aurius, Stratholme"
        },
        {
            faction = "Both",
            id = 5282,
            level = 60,
            name = "The Restless Souls",
            note = "Optional introductory quest:",
            objective = "Use Egan's Blaster on the ghostly and spectral citizens of Stratholme. When the restless souls break free from their ghostly shells, use the blaster again - freedom will be theirs! Free 15 Restless Souls and return to Egan.",
            pickup = "Egan, Terrordale, Eastern Plaguelands",
            requires = 55,
            rewardItems = {
                { 13315, "Testament of Hope", 2 }
            },
            rewardSummary = "1g 80s",
            startMap = {
                label = "Egan — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Egan",
                x = 0.109,
                y = 0.272
            },
            turnin = "Egan, Terrordale, Eastern Plaguelands",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5263,
            level = 60,
            name = "Above and Beyond",
            note = "Then Lord Maxwell Tyrosus and The Argent Hold, in Light's Hope Chapel, give the weapon or shield reward.",
            objective = "Venture to Stratholme and destroy Baron Rivendare. Take his head and return to Duke Nicholas Zverenhoff.",
            pickup = "Duke Nicholas Zverenhoff, Light's Hope Chapel, Eastern Plaguelands",
            requires = 55,
            rewardSummary = "",
            startMap = {
                label = "Duke Nicholas Zverenhoff — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Duke Nicholas Zverenhoff",
                x = 0.737,
                y = 0.508
            },
            turnin = "Duke Nicholas Zverenhoff, Light's Hope Chapel, Eastern Plaguelands",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5213,
            level = 60,
            name = "The Active Agent",
            objective = "Travel to Stratholme and search the ziggurats. Find and return new Scourge Data to Betina Bigglezink.",
            pickup = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 13209, "Seal of the Dawn", 3 },
                { 19812, "Rune of the Dawn", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Betina Bigglezink — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Betina Bigglezink",
                x = 0.737,
                y = 0.505
            },
            turnin = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
            xp = 6600
        },
        {
            faction = "Horde",
            id = 6163,
            level = 60,
            name = "Ramstein",
            note = "Optional introductory quest:",
            objective = "Travel to Stratholme and slay Ramstein the Gorger. Take his head as a souvenir for Nathanos.",
            pickup = "Nathanos Blightcaller, Marris Stead, Eastern Plaguelands",
            requires = 56,
            rewardChoice = true,
            rewardItems = {
                { 18022, "Royal Seal of Alexis", 3 },
                { 17001, "Elemental Circle", 2 }
            },
            rewardSummary = "1g 80s",
            startMap = {
                label = "Nathanos Blightcaller — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Nathanos Blightcaller",
                x = 0.222,
                y = 0.643
            },
            turnin = "Nathanos Blightcaller, Marris Stead, Eastern Plaguelands",
            xp = 6600
        },
        {
            faction = "Both",
            id = 5125,
            level = 60,
            name = "Aurius' Reckoning",
            note = "Give Aurius the Medallion of Faith before the Baron fight; speak to him after Baron Rivendare dies.",
            objective = "Give Aurius the Medallion of Faith; he joins the fight against Baron Rivendare. Claim his reward after the battle.",
            pickup = "Aurius, Stratholme",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 17044, "Will of the Martyr", 3 },
                { 17045, "Blood of the Martyr", 3 }
            },
            rewardSummary = "",
            turnin = "Aurius, Stratholme",
            xp = 9950
        },
        {
            faction = "Both",
            id = 8945,
            level = 60,
            name = "Dead Man's Plea",
            note = "Timed: rescue Ysida Harmon by killing Baron Rivendare within 45 minutes. Use the Extra-Dimensional Ghost Revealer to see Anthion.",
            objective = "Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.",
            pickup = "Anthion Harmon, Eastern Plaguelands",
            requires = 58,
            rewardItems = {
                { 22137, "Ysida's Satchel", 1 }
            },
            rewardSummary = "",
            startMap = {
                detail = "Anthion Harmon: outside the Stratholme main gate (needs the Ghost Revealer)",
                label = "Anthion Harmon — outside the Stratholme main gate (needs the Ghost Revealer)",
                mapID = 1423,
                targetName = "Anthion Harmon",
                x = 0.261,
                y = 0.113
            },
            turnin = "Anthion Harmon, Eastern Plaguelands",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5463,
            level = 60,
            name = "Menethil's Gift",
            note = "After Baron Rivendare dies, use the glowing rune on the floor of his room, then take the follow-up back to Leonid.",
            objective = "Travel to Stratholme and find Menethil's Gift. Place the Keepsake of Remembrance upon the unholy ground.",
            pickup = "Leonid Barthalomew the Revered, Light's Hope Chapel, Eastern Plaguelands",
            requires = 57,
            rewardSummary = "",
            startMap = {
                label = "Leonid Barthalomew the Revered — Eastern Plaguelands",
                mapID = 1423,
                targetName = "Leonid Barthalomew the Revered",
                x = 0.739,
                y = 0.49
            },
            turnin = "Menethil's Gift, Stratholme",
            xp = 6600
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["TheDeadmines"] = {
        {
            faction = "Alliance",
            id = 214,
            level = 17,
            name = "Red Silk Bandanas",
            note = "Requires the Defias Brotherhood escort step.",
            objective = "Collect 10 Red Silk Bandanas from Defias inside the Deadmines.",
            pickup = "Scout Riell, Sentinel Hill tower, Westfall",
            requires = 14,
            rewardChoice = true,
            rewardItems = {
                { 2074, "Solid Shortblade", 2 },
                { 2089, "Scrimshaw Dagger", 2 },
                { 6094, "Piercing Axe", 2 }
            },
            rewardSummary = "Stormwind +100",
            startMap = {
                label = "Scout Riell",
                mapID = 1436,
                x = 0.5667,
                y = 0.4735
            },
            turnin = "Scout Riell, Sentinel Hill tower, Westfall",
            xp = 1250
        },
        {
            faction = "Alliance",
            id = 168,
            level = 18,
            name = "Collecting Memories",
            note = "The undead side tunnel is before the instance portal.",
            objective = "Collect 4 Miners' Union Cards from undead miners in the tunnels outside the instance.",
            pickup = "Wilder Thistlenettle, the Dwarven District, Stormwind",
            requires = 14,
            rewardChoice = true,
            rewardItems = {
                { 2037, "Tunneler's Boots", 2 },
                { 2036, "Dusty Mining Gloves", 2 }
            },
            rewardSummary = "Ironforge +100",
            startMap = {
                label = "Wilder Thistlenettle",
                mapID = 1453,
                x = 0.668,
                y = 0.438
            },
            turnin = "Wilder Thistlenettle, Stormwind",
            xp = 1350
        },
        {
            faction = "Alliance",
            id = 167,
            level = 20,
            name = "Oh Brother. . .",
            note = "The foreman is in the tunnels before the instance portal.",
            objective = "Recover Thistlenettle's Badge from Foreman Thistlenettle in the undead side tunnel.",
            pickup = "Wilder Thistlenettle, the Dwarven District, Stormwind",
            requires = 15,
            rewardItems = {
                { 1893, "Miner's Revenge", 2 }
            },
            rewardSummary = "Ironforge +100",
            startMap = {
                label = "Wilder Thistlenettle",
                mapID = 1453,
                x = 0.668,
                y = 0.438
            },
            turnin = "Wilder Thistlenettle, Stormwind",
            xp = 1550
        },
        {
            faction = "Alliance",
            id = 2040,
            level = 20,
            name = "Underground Assault",
            note = "Follows Speak with Shoni.",
            objective = "Recover the Gnoam Sprecklesprocket from Sneed's Shredder.",
            pickup = "Shoni the Shilent, the Dwarven District, Stormwind",
            requires = 15,
            rewardChoice = true,
            rewardItems = {
                { 7606, "Polar Gauntlets", 2 },
                { 7607, "Sable Wand", 2 }
            },
            rewardSummary = "Stormwind +100  •  Gnomeregan Exiles +100",
            startMap = {
                label = "Shoni the Shilent — Dwarven District, Stormwind",
                mapID = 1453,
                targetName = "Shoni the Shilent",
                x = 0.63,
                y = 0.34
            },
            turnin = "Shoni the Shilent, Stormwind",
            xp = 1550
        },
        {
            faction = "Alliance",
            id = 166,
            level = 22,
            name = "The Defias Brotherhood",
            note = "Final dungeon step of the Defias Brotherhood chain; complete the earlier steps first.",
            objective = "Defeat Edwin VanCleef and collect his head.",
            pickup = "Gryan Stoutmantle, Sentinel Hill tower, Westfall (56.4, 47.5)",
            requires = 14,
            rewardChoice = true,
            rewardItems = {
                { 6087, "Chausses of Westfall", 3 },
                { 2041, "Tunic of Westfall", 3 },
                { 2042, "Staff of Westfall", 3 }
            },
            rewardSummary = "Stormwind +200",
            startMap = {
                label = "Gryan Stoutmantle",
                mapID = 1436,
                x = 0.564,
                y = 0.475
            },
            turnin = "Gryan Stoutmantle, Sentinel Hill, Westfall",
            xp = 2600
        },
        {
            faction = "Alliance",
            id = 373,
            level = 22,
            name = "The Unsent Letter",
            note = "Starts a follow-up chain that continues with Bazil Thredd.",
            objective = "Take the letter to the city architect in Stormwind.",
            pickup = "Use An Unsent Letter, looted from Edwin VanCleef.",
            requires = 16,
            rewardSummary = "7s  •  Stormwind +50",
            startItem = { 2874, "An Unsent Letter", 1, "Looted from Edwin VanCleef" },
            turnin = "Baros Alexston, City Hall, Cathedral Square, Stormwind",
            xp = 870
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 1806,
            level = 22,
            name = "The Test of Righteousness",
            note = "Paladin class quest for humans and dwarves. In this dungeon: Whitestone Oak Lumber drops from Goblin Woodcarvers. The other parts are Jordan's Smithing Hammer (Shadowfang Keep), the Kor Gem (Blackfathom Deeps) and Jordan's ore shipment (Loch Modan).",
            objective = "Wait for Jordan Stilwell to finish forging a weapon for you.",
            pickup = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
            requires = 20,
            rewardItems = {
                { 6953, "Verigan's Fist", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Jordan Stilwell — Gates of Ironforge",
                mapID = 1426,
                targetName = "Jordan Stilwell",
                x = 0.526,
                y = 0.368
            },
            turnin = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
            xp = 2200
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["TheRuinsofAhnQiraj"] = {
        {
            faction = "Both",
            id = 8791,
            level = 60,
            name = "The Fall of Ossirian",
            objective = "Bring the Head of Ossirian the Unscarred to Commander Mar'alith at Cenarion Hold in Silithus.",
            pickup = "Head of Ossirian the Unscarred (dropped by Ossirian the Unscarred)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 21504, "Charm of the Shifting Sands", 4 },
                { 21505, "Choker of the Shifting Sands", 4 },
                { 21506, "Pendant of the Shifting Sands", 4 },
                { 21507, "Amulet of the Shifting Sands", 4 }
            },
            rewardSummary = "9,950 XP  •  Cenarion Circle +500  •  Brood of Nozdormu +100",
            startItem = { 21220, "Head of Ossirian the Unscarred", 4, "Dropped by Ossirian the Unscarred" },
            startMap = {
                label = "Commander Mar'alith — Cenarion Hold, Silithus",
                mapID = 1451,
                targetName = "Commander Mar'alith",
                x = 0.492,
                y = 0.342
            },
            turnin = "Commander Mar'alith, Cenarion Hold, Silithus"
        },
        {
            faction = "Both",
            id = 8697,
            level = 60,
            name = "Cenarion Circle Armaments (Ruins of Ahn'Qiraj Sets)",
            objective = "Exchange Qiraji Ornate Hilt / Martial Drape / Magisterial Ring / Ceremonial Ring along with Scarabs, Idols, and Cenarion Circle reputation for your Class Weapon, Cloak, and Ring.",
            pickup = "Windcaller Yessendra / Warden Haro / Keyl Swiftclaw, Cenarion Hold, Silithus",
            requires = 60,
            rewardItems = {
                { 21406, "Mace of Unending Life", 4 },
                { 21410, "Gavel of Infinite Wisdom", 4 },
                { 21413, "Blade of Vaulted Secrets", 4 },
                { 21416, "Kris of Unspoken Names", 4 }
            },
            rewardSummary = "Cenarion Circle +250",
            startMap = {
                label = "Cenarion Hold — Silithus",
                mapID = 1451,
                targetName = "Windcaller Yessendra",
                x = 0.52,
                y = 0.382
            },
            turnin = "Cenarion Hold, Silithus"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["TheStockade"] = {
        {
            faction = "Alliance",
            id = 386,
            level = 25,
            name = "What Comes Around...",
            objective = "Kill Targorr the Dread in The Stockade and bring his head to Guard Berton.",
            pickup = "Guard Berton, Lakeshire, Redridge Mountains",
            requires = 22,
            rewardChoice = true,
            rewardItems = {
                { 3400, "Lucine Longsword", 3 },
                { 1317, "Hardened Root Staff", 3 }
            },
            rewardSummary = "Stormwind +100",
            startMap = {
                label = "Guard Berton — Lakeshire",
                mapID = 1433,
                x = 0.212,
                y = 0.466
            },
            turnin = "Guard Berton, Lakeshire, Redridge Mountains",
            xp = 2000
        },
        {
            faction = "Alliance",
            id = 377,
            level = 26,
            name = "Crime and Punishment",
            objective = "Kill Dextren Ward in The Stockade and bring his hand to Councilman Millstipe.",
            pickup = "Councilman Millstipe, Darkshire, Duskwood",
            requires = 22,
            rewardChoice = true,
            rewardItems = {
                { 2033, "Ambassador's Boots", 3 },
                { 2906, "Darkshire Mail Leggings", 3 }
            },
            rewardSummary = "Stormwind +100",
            startMap = {
                label = "Councilman Millstipe — Darkshire",
                mapID = 1431,
                x = 0.72,
                y = 0.478
            },
            turnin = "Councilman Millstipe, Darkshire, Duskwood",
            xp = 2100
        },
        {
            faction = "Alliance",
            id = 387,
            level = 26,
            name = "Quell The Uprising",
            objective = "Kill 10 Defias Prisoners, 8 Defias Convicts, and 8 Defias Insurgents inside The Stockade.",
            pickup = "Warden Thelwater, outside The Stockade, Stormwind",
            requires = 22,
            rewardSummary = "40s  •  Stormwind +150",
            startMap = {
                label = "Warden Thelwater — The Stockade",
                mapID = 1453,
                targetName = "Warden Thelwater",
                x = 0.518,
                y = 0.693
            },
            turnin = "Warden Thelwater, outside The Stockade, Stormwind",
            xp = 2650
        },
        {
            faction = "Alliance",
            id = 388,
            level = 26,
            name = "The Color of Blood",
            objective = "Collect 10 Red Wool Bandanas from Defias prisoners in The Stockade.",
            pickup = "Nikova Raskol, Old Town, Stormwind",
            requires = 22,
            rewardSummary = "40s  •  Stormwind +150",
            startMap = {
                label = "Nikova Raskol — Old Town",
                mapID = 1453,
                targetName = "Nikova Raskol",
                x = 0.744,
                y = 0.6
            },
            turnin = "Nikova Raskol, Old Town, Stormwind",
            xp = 2650
        },
        {
            faction = "Alliance",
            id = 378,
            level = 27,
            name = "The Fury Runs Deep",
            note = "Requires The Dark Iron War before this quest becomes available.",
            objective = "Kill Kam Deepfury in The Stockade and bring his head to Motley Garmason.",
            pickup = "Motley Garmason, Dun Modr, Wetlands",
            requires = 22,
            rewardChoice = true,
            rewardItems = {
                { 3562, "Belt of Vindication", 3 },
                { 1264, "Headbasher", 3 }
            },
            rewardSummary = "Ironforge +150",
            startMap = {
                label = "Motley Garmason — Dun Modr",
                mapID = 1437,
                x = 0.496,
                y = 0.182
            },
            turnin = "Motley Garmason, Dun Modr, Wetlands",
            xp = 2750
        },
        {
            faction = "Alliance",
            id = 391,
            level = 29,
            name = "The Stockade Riots",
            note = "Part of the chain that begins with The Unsent Letter from Edwin VanCleef in The Deadmines.",
            objective = "Kill Bazil Thredd in The Stockade and bring his head back to Warden Thelwater.",
            pickup = "Warden Thelwater, outside The Stockade, Stormwind",
            requires = 16,
            rewardSummary = "25s  •  Stormwind +100",
            startMap = {
                label = "Warden Thelwater — The Stockade",
                mapID = 1453,
                targetName = "Warden Thelwater",
                x = 0.518,
                y = 0.693
            },
            turnin = "Warden Thelwater, outside The Stockade, Stormwind",
            xp = 2350
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["TheTempleOfAtal'Hakkar"] = {
        {
            faction = "Alliance",
            id = 1475,
            level = 50,
            name = "Into The Temple of Atal'Hakkar",
            note = "Collect 10 Atal'ai Tablets around the temple; tablets in the outer temple also count.",
            objective = "Gather 10 Atal'ai Tablets for Brohann Caskbelly in Stormwind.",
            pickup = "Brohann Caskbelly, Stormwind",
            requires = 38,
            rewardItems = {
                { 1490, "Guardian Talisman", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Brohann Caskbelly — Stormwind",
                mapID = 1453,
                targetName = "Brohann Caskbelly",
                x = 0.668,
                y = 0.434
            },
            turnin = "Brohann Caskbelly, Stormwind",
            xp = 7100
        },
        {
            faction = "Horde",
            id = 1445,
            level = 50,
            name = "The Temple of Atal'Hakkar",
            note = "Collect 20 Fetishes of Hakkar from Atal'ai trolls; outer-temple trolls also drop them.",
            objective = "Collect 20 Fetishes of Hakkar and bring them to Fel'Zerul in Stonard.",
            pickup = "Fel'Zerul, Stonard, Swamp of Sorrows",
            requires = 38,
            rewardItems = {
                { 1490, "Guardian Talisman", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Fel'zerul — Swamp of Sorrows",
                mapID = 1435,
                targetName = "Fel'zerul",
                x = 0.48,
                y = 0.55
            },
            turnin = "Fel'Zerul, Stonard, Swamp of Sorrows",
            xp = 5900
        },
        {
            faction = "Both",
            id = 3446,
            level = 51,
            name = "Into the Depths",
            note = "Examine the Altar of Hakkar in the temple basement. Started from Marvon Rivetseeker after The Stone Circle.",
            objective = "Find the Altar of Hakkar in the Sunken Temple in Swamp of Sorrows.",
            pickup = "Marvon Rivetseeker, Tanaris",
            requires = 46,
            rewardSummary = "",
            startMap = {
                label = "Marvon Rivetseeker — Tanaris",
                mapID = 1446,
                targetName = "Marvon Rivetseeker",
                x = 0.526,
                y = 0.458
            },
            turnin = "Altar of Hakkar, Sunken Temple",
            xp = 4900
        },
        {
            faction = "Both",
            id = 3447,
            level = 51,
            name = "Secret of the Circle",
            note = "Light the statues around the circle in the right order to summon Atal'alarion.",
            objective = "Travel into the Sunken Temple and discover the secret hidden in the circle of statues.",
            pickup = "Marvon Rivetseeker, Tanaris",
            requires = 46,
            rewardItems = {
                { 10773, "Hakkari Urn", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Marvon Rivetseeker — Tanaris",
                mapID = 1446,
                targetName = "Marvon Rivetseeker",
                x = 0.526,
                y = 0.458
            },
            turnin = "Altar of Hakkar, Sunken Temple",
            xp = 6100
        },
        {
            faction = "Both",
            id = 1446,
            level = 53,
            name = "Jammal'an the Prophet",
            note = "Kill the six troll guardians on the balconies to drop Jammal'an's barrier, then bring back his head.",
            objective = "The Atal'ai Exile in The Hinterlands wants the Head of Jammal'an.",
            pickup = "Atal'ai Exile, The Hinterlands",
            requires = 38,
            rewardChoice = true,
            rewardItems = {
                { 11123, "Rainstrider Leggings", 3 },
                { 11124, "Helm of Exile", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Atal'ai Exile — The Hinterlands",
                mapID = 1425,
                targetName = "Atal'ai Exile",
                x = 0.336,
                y = 0.752
            },
            turnin = "Atal'ai Exile, The Hinterlands",
            xp = 6550
        },
        {
            faction = "Both",
            id = 3528,
            level = 53,
            name = "The God Hakkar",
            note = "Fill the Egg of Hakkar from the Hakkari Bloodkeepers to summon the Avatar of Hakkar.",
            objective = "Bring the Filled Egg of Hakkar to Yeh'kinya in Tanaris.",
            pickup = "Yeh'kinya, Steamwheedle Port, Tanaris",
            requires = 40,
            rewardChoice = true,
            rewardItems = {
                { 10749, "Avenguard Helm", 3 },
                { 10750, "Lifeforce Dirk", 3 },
                { 10751, "Gemburst Circlet", 3 }
            },
            rewardSummary = "2g 40s",
            startMap = {
                label = "Yeh'kinya — Tanaris",
                mapID = 1446,
                targetName = "Yeh'kinya",
                x = 0.67,
                y = 0.224
            },
            turnin = "Yeh'kinya, Steamwheedle Port, Tanaris",
            xp = 7900
        },
        {
            faction = "Both",
            id = 3373,
            level = 55,
            name = "The Essence of Eranikus",
            objective = "Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.",
            pickup = "Essence of Eranikus (drops from the Shade of Eranikus)",
            requires = 48,
            rewardItems = {
                { 10455, "Chained Essence of Eranikus", 2 }
            },
            rewardSummary = "",
            startItem = { 10454, "Essence of Eranikus", 2, "Dropped by the Shade of Eranikus" },
            turnin = "Essence Font, Sunken Temple",
            xp = 2800
        },
        {
            faction = "Alliance",
            id = 4143,
            level = 52,
            name = "Haze of Evil",
            note = "Atal'ai Haze drops from the temple's worms, lurkers and oozes.",
            objective = "Collect 5 samples of Atal'ai Haze, then return to Muigin in Un'Goro Crater.",
            pickup = "Gregan Brewspewer, Twin Colossals, Feralas",
            requires = 47,
            rewardSummary = "75s",
            startMap = {
                label = "Gregan Brewspewer — Feralas",
                mapID = 1444,
                targetName = "Gregan Brewspewer",
                x = 0.45,
                y = 0.254
            },
            turnin = "Muigin, Marshal's Refuge, Un'Goro Crater",
            xp = 5100
        },
        {
            faction = "Horde",
            id = 4146,
            level = 52,
            name = "Zapper Fuel",
            note = "Atal'ai Haze drops from the temple's worms, lurkers and oozes.",
            objective = "Deliver the Unloaded Zapper and 5 samples of Atal'ai Haze to Larion in Marshal's Refuge.",
            pickup = "Liv Rizzlefix, Ratchet, The Barrens",
            requires = 47,
            rewardSummary = "",
            startMap = {
                label = "Liv Rizzlefix — The Barrens",
                mapID = 1413,
                targetName = "Liv Rizzlefix",
                x = 0.624,
                y = 0.386
            },
            turnin = "Larion, Marshal's Refuge, Un'Goro Crater",
            xp = 5100
        },
        {
            classOnly = "DRUID",
            faction = "Both",
            id = 9053,
            level = 52,
            name = "A Better Ingredient",
            note = "Druid class quest. The Putrid Vine drops from Atal'alarion in the temple basement.\n\nOptional introductory quest:",
            objective = "Retrieve a Putrid Vine from the guardian at the bottom of the Sunken Temple and return to Torwa Pathfinder.",
            pickup = "Torwa Pathfinder, Un'Goro Crater",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 22274, "Grizzled Pelt", 3 },
                { 22272, "Forest's Embrace", 3 },
                { 22458, "Moonshadow Stave", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Torwa Pathfinder — Un'Goro Crater",
                mapID = 1449,
                targetName = "Torwa Pathfinder",
                x = 0.716,
                y = 0.76
            },
            turnin = "Torwa Pathfinder, Un'Goro Crater",
            xp = 6350
        },
        {
            classOnly = "HUNTER",
            faction = "Both",
            id = 8232,
            level = 52,
            name = "The Green Drake",
            note = "Hunter class quest. The Tooth of Morphaz drops from Morphaz.\n\nOptional introductory quest:",
            objective = "Bring the Tooth of Morphaz to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.",
            pickup = "Ogtinc, Azshara",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 20083, "Hunting Spear", 3 },
                { 19991, "Devilsaur Eye", 3 },
                { 19992, "Devilsaur Tooth", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Ogtinc — Azshara",
                mapID = 1447,
                targetName = "Ogtinc",
                x = 0.424,
                y = 0.426
            },
            turnin = "Ogtinc, Azshara",
            xp = 6350
        },
        {
            classOnly = "MAGE",
            faction = "Both",
            id = 8253,
            level = 52,
            name = "Destroy Morphaz",
            note = "Mage class quest. The Arcane Shard drops from Morphaz.\n\nOptional introductory quest:",
            objective = "Retrieve the Arcane Shard from Morphaz and return to Archmage Xylem.",
            pickup = "Archmage Xylem, Azshara",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 20035, "Glacial Spike", 3 },
                { 20037, "Arcane Crystal Pendant", 3 },
                { 20036, "Fire Ruby", 3 }
            },
            rewardSummary = "1g 55s",
            startMap = {
                label = "Archmage Xylem — Azshara",
                mapID = 1447,
                targetName = "Archmage Xylem",
                x = 0.292,
                y = 0.402
            },
            turnin = "Archmage Xylem, Azshara",
            xp = 6350
        },
        {
            classOnly = "PALADIN",
            faction = "Alliance",
            id = 8418,
            level = 52,
            name = "Forging the Mightstone",
            note = "Paladin class quest. Needs 2 amber, 2 blue and 2 green Voodoo Feathers from the six troll guardians: Gasher, Mijan, Zolo, Hukku, Zul'Lor and Loro.\n\nOptional introductory quest:",
            objective = "Bring the voodoo feathers to Ashlam Valorfist.",
            pickup = "Commander Ashlam Valorfist, Chillwind Camp, Western Plaguelands",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 20504, "Lightforged Blade", 3 },
                { 20512, "Sanctified Orb", 3 },
                { 20505, "Chivalrous Signet", 3 },
                { 20620, "Holy Mightstone", 1 }
            },
            rewardSummary = "1g 55s",
            startMap = {
                label = "Commander Ashlam Valorfist — Western Plaguelands",
                mapID = 1422,
                targetName = "Commander Ashlam Valorfist",
                x = 0.428,
                y = 0.84
            },
            turnin = "Commander Ashlam Valorfist, Chillwind Camp, Western Plaguelands",
            xp = 6350
        },
        {
            classOnly = "PRIEST",
            faction = "Both",
            id = 8257,
            level = 52,
            name = "Blood of Morphaz",
            note = "Priest class quest. Morphaz's blood is turned in to Greta Mosshoof, not Ogtinc.\n\nOptional introductory quest:",
            objective = "Kill Morphaz in the sunken temple of Atal'Hakkar, and return his blood to Greta Mosshoof in Felwood. The entrance to the sunken temple can be found in the Swamp of Sorrows.",
            pickup = "Ogtinc, Azshara",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 19990, "Blessed Prayer Beads", 3 },
                { 20082, "Woestave", 3 },
                { 20006, "Circle of Hope", 3 }
            },
            rewardSummary = "1g 55s",
            startMap = {
                label = "Ogtinc — Azshara",
                mapID = 1447,
                targetName = "Ogtinc",
                x = 0.424,
                y = 0.426
            },
            turnin = "Greta Mosshoof, Emerald Sanctuary, Felwood",
            xp = 6350
        },
        {
            classOnly = "ROGUE",
            faction = "Both",
            id = 8236,
            level = 52,
            name = "The Azure Key",
            note = "Rogue class quest. The Azure Key drops from Morphaz.\n\nOptional introductory quest:",
            objective = "Return the Azure Key to Lord Jorach Ravenholdt.",
            pickup = "Archmage Xylem, Azshara",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 19984, "Ebon Mask", 3 },
                { 20255, "Whisperwalk Boots", 3 },
                { 19982, "Duskbat Drape", 3 }
            },
            rewardSummary = "75s",
            startMap = {
                label = "Archmage Xylem — Azshara",
                mapID = 1447,
                targetName = "Archmage Xylem",
                x = 0.292,
                y = 0.402
            },
            turnin = "Lord Jorach Ravenholdt, Ravenholdt Manor, Alterac Mountains",
            xp = 6350
        },
        {
            classOnly = "SHAMAN",
            faction = "Horde",
            id = 8413,
            level = 52,
            name = "Da Voodoo",
            note = "Shaman class quest. Needs 2 amber, 2 blue and 2 green Voodoo Feathers from the six troll guardians: Gasher, Mijan, Zolo, Hukku, Zul'Lor and Loro.",
            objective = "Bring the voodoo feathers to Bath'rah the Windwatcher.",
            pickup = "Bath'rah the Windwatcher, Alterac Mountains",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 20369, "Azurite Fists", 3 },
                { 20503, "Enamored Water Spirit", 3 },
                { 20556, "Wildstaff", 3 }
            },
            rewardSummary = "1g 55s",
            startMap = {
                label = "Bath'rah the Windwatcher — Alterac Mountains",
                mapID = 1416,
                targetName = "Bath'rah the Windwatcher",
                x = 0.804,
                y = 0.668
            },
            turnin = "Bath'rah the Windwatcher, Alterac Mountains",
            xp = 6350
        },
        {
            classOnly = "WARLOCK",
            faction = "Both",
            id = 8422,
            level = 52,
            name = "Trolls of a Feather",
            note = "Warlock class quest. Needs 2 amber, 2 blue and 2 green Voodoo Feathers from the six troll guardians: Gasher, Mijan, Zolo, Hukku, Zul'Lor and Loro.",
            objective = "Bring a total of 6 Voodoo Feathers from the trolls in sunken temple.",
            pickup = "Impsy, Bloodvenom Falls, Felwood",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 20536, "Soul Harvester", 3 },
                { 20534, "Abyss Shard", 3 },
                { 20530, "Robes of Servitude", 3 }
            },
            rewardSummary = "1g 55s",
            startMap = {
                label = "Impsy — Felwood",
                mapID = 1448,
                targetName = "Impsy",
                x = 0.414,
                y = 0.448
            },
            turnin = "Impsy, Bloodvenom Falls, Felwood",
            xp = 6350
        },
        {
            classOnly = "WARRIOR",
            faction = "Both",
            id = 8425,
            level = 52,
            name = "Voodoo Feathers",
            note = "Warrior class quest for both factions. Needs 2 amber, 2 blue and 2 green Voodoo Feathers from the six troll guardians: Gasher, Mijan, Zolo, Hukku, Zul'Lor and Loro.\n\nOptional introductory quest:",
            objective = "Bring the Voodoo Feathers from the trolls in the Sunken Temple to the Fallen Hero of the Horde.",
            pickup = "Fallen Hero of the Horde, Swamp of Sorrows",
            requires = 50,
            rewardChoice = true,
            rewardItems = {
                { 20521, "Fury Visor", 3 },
                { 20130, "Diamond Flask", 3 },
                { 20517, "Razorsteel Shoulders", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Fallen Hero of the Horde — Swamp of Sorrows",
                mapID = 1435,
                targetName = "Fallen Hero of the Horde",
                x = 0.342,
                y = 0.66
            },
            turnin = "Fallen Hero of the Horde, Swamp of Sorrows",
            xp = 6350
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["TheTempleofAhnQiraj"] = {
        {
            faction = "Both",
            id = 8801,
            level = 60,
            name = "C'Thun's Legacy / The Savior of Kalimdor",
            objective = "Present the Eye of C'Thun to Caelestrasz inside the Temple of Ahn'Qiraj.",
            pickup = "Eye of C'Thun (dropped by C'Thun)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 21710, "Cloak of the Fallen God", 4 },
                { 21712, "Amulet of the Fallen God", 4 },
                { 21709, "Ring of the Fallen God", 4 }
            },
            rewardSummary = "9,950 XP  •  Brood of Nozdormu +500  •  Cenarion Circle +500",
            startItem = { 21221, "Eye of C'Thun", 4, "Dropped by C'Thun" },
            startMap = {
                label = "Temple of Ahn'Qiraj — Silithus",
                mapID = 1451,
                targetName = "Caelestrasz",
                x = 0.292,
                y = 0.924
            },
            turnin = "Caelestrasz, inside Temple of Ahn'Qiraj (after Twin Emperors)"
        },
        {
            faction = "Both",
            id = 8789,
            level = 60,
            name = "Imperial Qiraji Armaments",
            objective = "Bring 1 Imperial Qiraji Armaments and 3 Elementium Ore to Arygos in the Temple of Ahn'Qiraj.",
            pickup = "Arygos, inside Temple of Ahn'Qiraj (after Twin Emperors)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 21242, "Blessed Qiraji War Axe", 4 },
                { 21272, "Blessed Qiraji Musket", 4 },
                { 21244, "Blessed Qiraji Pugio", 4 },
                { 21269, "Blessed Qiraji Bulwark", 4 }
            },
            rewardSummary = "9,950 XP  •  Brood of Nozdormu +500",
            turnin = "Arygos, inside Temple of Ahn'Qiraj"
        },
        {
            faction = "Both",
            id = 8790,
            level = 60,
            name = "Imperial Qiraji Regalia",
            objective = "Bring 1 Imperial Qiraji Regalia and 3 Elementium Ore to Merithra of the Dream in the Temple of Ahn'Qiraj.",
            pickup = "Merithra of the Dream, inside Temple of Ahn'Qiraj (after Twin Emperors)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 21273, "Blessed Qiraji Acolyte Staff", 4 },
                { 21275, "Blessed Qiraji Augur Staff", 4 },
                { 21268, "Blessed Qiraji War Hammer", 4 }
            },
            rewardSummary = "9,950 XP  •  Brood of Nozdormu +500",
            turnin = "Merithra of the Dream, inside Temple of Ahn'Qiraj"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Uldaman"] = {
        {
            faction = "Alliance",
            id = 2240,
            level = 40,
            name = "The Hidden Chamber",
            note = "Optional introductory quest:",
            objective = "Read Baelog's Journal, explore the hidden chamber, then report to Prospector Stormpike.",
            pickup = "Baelog, Uldaman",
            requires = 35,
            rewardChoice = true,
            rewardItems = {
                { 9626, "Dwarven Charge", 2 },
                { 9627, "Explorer's League Lodestar", 2 }
            },
            rewardSummary = "",
            turnin = "Prospector Stormpike, Ironforge",
            xp = 3900
        },
        {
            faction = "Alliance",
            id = 704,
            level = 38,
            name = "Agmond's Fate",
            note = "The urns are in the outer Uldaman cave, before the instance portal.\n\nOptional introductory quest:",
            objective = "Bring 4 Carved Stone Urns to Prospector Ironband in Loch Modan.",
            pickup = "Prospector Ironband, Loch Modan",
            requires = 30,
            rewardItems = {
                { 4980, "Prospector Gloves", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Prospector Ironband — Loch Modan",
                mapID = 1432,
                targetName = "Prospector Ironband",
                x = 0.658,
                y = 0.654
            },
            turnin = "Prospector Ironband, Loch Modan",
            xp = 2850
        },
        {
            faction = "Alliance",
            id = 17,
            level = 42,
            name = "Uldaman Reagent Run",
            objective = "Bring 12 Magenta Fungus Caps to Ghak Healtouch in Thelsamar.",
            pickup = "Ghak Healtouch, Thelsamar, Loch Modan",
            requires = 38,
            rewardItems = {
                { 9030, "Restorative Potion", 1, 5 }
            },
            rewardSummary = "55s",
            startMap = {
                label = "Ghak Healtouch — Loch Modan",
                mapID = 1432,
                targetName = "Ghak Healtouch",
                x = 0.37,
                y = 0.492
            },
            turnin = "Ghak Healtouch, Thelsamar, Loch Modan",
            xp = 3450
        },
        {
            faction = "Horde",
            id = 2202,
            level = 42,
            name = "Uldaman Reagent Run",
            objective = "Bring 12 Magenta Fungus Caps to Jarkal Mossmeld in Kargath.",
            pickup = "Jarkal Mossmeld, Kargath, Badlands",
            requires = 36,
            rewardItems = {
                { 9030, "Restorative Potion", 1, 5 }
            },
            rewardSummary = "55s",
            startMap = {
                label = "Jarkal Mossmeld — Badlands",
                mapID = 1418,
                targetName = "Jarkal Mossmeld",
                x = 0.024,
                y = 0.46
            },
            turnin = "Jarkal Mossmeld, Kargath, Badlands",
            xp = 3450
        },
        {
            faction = "Both",
            id = 709,
            level = 40,
            name = "Solution to Doom",
            objective = "Bring the Tablet of Ryun'eh to Theldurin the Lost.",
            pickup = "Theldurin the Lost, Badlands",
            requires = 30,
            rewardItems = {
                { 4746, "Doomsayer's Robe", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Theldurin the Lost — Badlands",
                mapID = 1418,
                targetName = "Theldurin the Lost",
                x = 0.514,
                y = 0.764
            },
            turnin = "Theldurin the Lost, Badlands",
            xp = 3150
        },
        {
            faction = "Both",
            id = 2418,
            level = 36,
            name = "Power Stones",
            note = "The power stones drop from Shadowforge dwarves in the outer cave.",
            objective = "Bring 8 Dentrium Power Stones and 8 An'Alleum Power Stones to Rigglefuzz in the Badlands.",
            pickup = "Rigglefuzz, Badlands",
            requires = 30,
            rewardChoice = true,
            rewardItems = {
                { 9522, "Energized Stone Circle", 2 },
                { 10358, "Duracin Bracers", 2 },
                { 10359, "Everlast Boots", 2 }
            },
            rewardSummary = "",
            startMap = {
                label = "Rigglefuzz — Badlands",
                mapID = 1418,
                targetName = "Rigglefuzz",
                x = 0.424,
                y = 0.524
            },
            turnin = "Rigglefuzz, Badlands",
            xp = 3500
        },
        {
            faction = "Alliance",
            id = 1360,
            level = 43,
            name = "Reclaimed Treasures",
            objective = "Get Krom Stoutarm's treasured possession from his chest in the North Common Hall of Uldaman, and bring it to him in Ironforge.",
            pickup = "Krom Stoutarm, Ironforge",
            requires = 33,
            rewardSummary = "60s",
            startMap = {
                label = "Krom Stoutarm — Ironforge",
                mapID = 1455,
                targetName = "Krom Stoutarm",
                x = 0.742,
                y = 0.098
            },
            turnin = "Krom Stoutarm, Ironforge",
            xp = 3600
        },
        {
            faction = "Horde",
            id = 2342,
            level = 43,
            name = "Reclaimed Treasures",
            objective = "Get Patrick Garrett's family treasure from their family chest in the South Common Hall of Uldaman, and bring it to him in the Undercity.",
            pickup = "Patrick Garrett, Undercity",
            requires = 33,
            rewardSummary = "60s",
            startMap = {
                label = "Patrick Garrett — Undercity",
                mapID = 1458,
                targetName = "Patrick Garrett",
                x = 0.624,
                y = 0.484
            },
            turnin = "Patrick Garrett, Undercity",
            xp = 3600
        },
        {
            faction = "Alliance",
            id = 1139,
            level = 45,
            name = "The Lost Tablets of Will",
            objective = "Find the Tablet of Will, and return them to Advisor Belgrum in Ironforge.",
            pickup = "Advisor Belgrum, Ironforge",
            requires = 35,
            rewardItems = {
                { 6723, "Medal of Courage", 2 }
            },
            rewardSummary = "1g 30s",
            startMap = {
                label = "Advisor Belgrum — Ironforge",
                mapID = 1455,
                targetName = "Advisor Belgrum",
                x = 0.764,
                y = 0.108
            },
            turnin = "Advisor Belgrum, Ironforge",
            xp = 5850
        },
        {
            faction = "Alliance",
            id = 2204,
            level = 44,
            name = "Restoring the Necklace",
            note = "The power source drops from Archaedas. Finishing it unlocks Talvash's Enhancing Necklace.",
            objective = "Obtain a power source from the most powerful construct you can find in Uldaman, and deliver it to Talvash del Kissel in Ironforge.",
            pickup = "Talvash's Scrying Bowl, Uldaman",
            requires = 37,
            rewardSummary = "",
            turnin = "Talvash del Kissel, Ironforge",
            xp = 930
        },
        {
            faction = "Horde",
            id = 2339,
            level = 44,
            name = "Find the Gems and Power Source",
            note = "The sapphire drops from Grimlok and the power source from Archaedas.",
            objective = "Recover all three gems and a power source for the necklace from Uldaman, and then bring them to Jarkal Mossmeld in Kargath. Jarkal believes a power source might be found on the strongest construct present in Uldaman.",
            pickup = "Jarkal Mossmeld, Kargath, Badlands",
            requires = 37,
            rewardSummary = "",
            startMap = {
                label = "Jarkal Mossmeld — Badlands",
                mapID = 1418,
                targetName = "Jarkal Mossmeld",
                x = 0.024,
                y = 0.46
            },
            turnin = "Jarkal Mossmeld, Kargath, Badlands",
            xp = 3750
        },
        {
            faction = "Alliance",
            id = 2279,
            level = 47,
            name = "The Platinum Discs",
            note = "Speak with the Stone Watcher and activate the discs first. Then hand the reward voucher to Dinita Stonemantle in the Ironforge vault and choose your reward.",
            objective = "Take the miniature version of the Discs of Norgannon to the Explorers' League in Ironforge.",
            pickup = "The Discs of Norgannon, Uldaman",
            requires = 40,
            rewardChoice = true,
            rewardItems = {
                { 3928, "Superior Healing Potion", 1 },
                { 6149, "Greater Mana Potion", 1 },
                { 9587, "Thawpelt Sack", 1 }
            },
            rewardSummary = "",
            turnin = "High Explorer Magellas, Ironforge",
            xp = 5250
        },
        {
            faction = "Horde",
            id = 2280,
            level = 47,
            name = "The Platinum Discs",
            note = "Speak with the Stone Watcher and activate the discs first. Then hand the reward voucher to Bena Winterhoof in Thunder Bluff and choose your reward.",
            objective = "Take the miniature version of the Discs of Norgannon to the one of the sages in Thunder Bluff.",
            pickup = "The Discs of Norgannon, Uldaman",
            requires = 40,
            rewardChoice = true,
            rewardItems = {
                { 3928, "Superior Healing Potion", 1 },
                { 6149, "Greater Mana Potion", 1 },
                { 9587, "Thawpelt Sack", 1 }
            },
            rewardSummary = "",
            turnin = "Sage Truthseeker, Thunder Bluff",
            xp = 5250
        },
        {
            classOnly = "MAGE",
            faction = "Both",
            id = 1956,
            level = 40,
            name = "Power in Uldaman",
            note = "Mage class quest. The Obsidian Sentinel guards the back entrance of Uldaman. Continues with Mana Surges for the Celestial Orb or Celestial Stave.",
            objective = "Retrieve an Obsidian Power Source and bring it to Tabetha in Dustwallow Marsh.",
            pickup = "Tabetha, Dustwallow Marsh",
            requires = 35,
            rewardSummary = "",
            startMap = {
                label = "Tabetha — Dustwallow Marsh",
                mapID = 1445,
                targetName = "Tabetha",
                x = 0.46,
                y = 0.57
            },
            turnin = "Tabetha, Dustwallow Marsh",
            xp = 3900
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["UpperBlackrockSpire"] = {
        {
            faction = "Both",
            id = 4743,
            level = 60,
            name = "Seal of Ascension",
            note = "Take the Unforged Seal and the Orb of Draconic Energy to Emberstrife in the Wyrmbog, Dustwallow Marsh. The forged seal opens the UBRS door.",
            objective = "Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake Emberstrife and beat him until his will is broken, place the Unforged Seal of Ascension before him, then use the Orb of Draconic Energy on him and force the Flames of the Black Dragonflight upon the Unforged Seal of Ascension.",
            pickup = "Vaelan, Lower Blackrock Spire",
            requires = 57,
            rewardItems = {
                { 12344, "Seal of Ascension", 3 }
            },
            rewardSummary = "",
            turnin = "Vaelan, Lower Blackrock Spire",
            xp = 9950
        },
        {
            faction = "Both",
            id = 7761,
            level = 60,
            name = "Blackhand's Command",
            note = "The Scarshield Quartermaster is in the hallway outside the Spire portal. Touch Drakkisath's Brand behind General Drakkisath; this unlocks the Orb of Command shortcut to Blackwing Lair.",
            objective = "Find the brand that General Drakkisath guards and gain the Mark of Drakkisath, so you can use the Orb of Command.",
            pickup = "Blackhand's Command (letter from the Scarshield Quartermaster, Blackrock Mountain)",
            requires = 55,
            rewardSummary = "",
            startItem = { 18987, "Blackhand's Command", 1, "Dropped by the Scarshield Quartermaster in the hallway outside the Spire portal" },
            startMap = {
                label = "Scarshield Quartermaster — Blackrock Spire Balcony",
                mapID = 1428,
                targetName = "Scarshield Quartermaster",
                x = 0.3,
                y = 0.34
            },
            turnin = "Drakkisath's Brand, Upper Blackrock Spire",
            xp = 6600
        },
        {
            faction = "Both",
            id = 4735,
            level = 60,
            name = "Egg Collection",
            note = "Using the module on the eggs in the Rookery can hatch whelps.",
            objective = "Bring 8 Collected Dragon Eggs and the Collectronic Module to Tinkee Steamboil at Flame Crest in the Burning Steppes.",
            pickup = "Tinkee Steamboil, Flame Crest, Burning Steppes",
            requires = 57,
            rewardSummary = "",
            startMap = {
                label = "Tinkee Steamboil — Burning Steppes",
                mapID = 1428,
                targetName = "Tinkee Steamboil",
                x = 0.652,
                y = 0.238
            },
            turnin = "Tinkee Steamboil, Flame Crest, Burning Steppes",
            xp = 9950
        },
        {
            faction = "Alliance",
            id = 5102,
            level = 60,
            name = "General Drakkisath's Demise",
            note = "Kill General Drakkisath at the end of UBRS.",
            objective = "Travel to Blackrock Spire and destroy General Drakkisath. Return to Marshal Maxwell when the job is done.",
            pickup = "Marshal Maxwell, Morgan's Vigil, Burning Steppes",
            requires = 55,
            rewardChoice = true,
            rewardItems = {
                { 13966, "Mark of Tyranny", 3 },
                { 13968, "Eye of the Beast", 3 },
                { 13965, "Blackhand's Breadth", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Marshal Maxwell — Burning Steppes",
                mapID = 1428,
                targetName = "Marshal Maxwell",
                x = 0.846,
                y = 0.688
            },
            turnin = "Marshal Maxwell, Morgan's Vigil, Burning Steppes",
            xp = 9950
        },
        {
            attunement = "ONYXIA",
            faction = "Alliance",
            id = 6502,
            level = 60,
            name = "Drakefire Amulet",
            note = "Part of the Onyxia attunement.",
            objective = "You must retrieve the Blood of the Black Dragon Champion from General Drakkisath. Drakkisath can be found in his throne room behind the Halls of Ascension in Blackrock Spire.",
            pickup = "Haleh, Mazthoril, Winterspring",
            requires = 50,
            rewardItems = {
                { 16309, "Drakefire Amulet", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Haleh — Mazthoril, Winterspring",
                mapID = 1452,
                targetName = "Haleh",
                x = 0.544,
                y = 0.512
            },
            turnin = "Haleh, Mazthoril, Winterspring",
            xp = 8300
        },
        {
            attunement = "ONYXIA",
            faction = "Horde",
            id = 6602,
            level = 60,
            name = "Blood of the Black Dragon Champion",
            note = "Part of the Onyxia attunement.",
            objective = "Travel to Blackrock Spire and slay General Drakkisath. Gather his blood and return it to Rexxar.",
            pickup = "Rexxar, Desolace",
            requires = 55,
            rewardItems = {
                { 16309, "Drakefire Amulet", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Rexxar — Desolace",
                mapID = 1443,
                targetName = "Rexxar",
                x = 0.52,
                y = 0.5
            },
            turnin = "Rexxar, Desolace",
            xp = 9950
        },
        {
            faction = "Both",
            id = 5127,
            level = 60,
            name = "The Demon Forge",
            note = "Blacksmithing 270 (Armorsmith). Use the Blood Stained Pike on Goraluk's corpse and loot the Unforged Rune Covered Breastplate nearby.",
            objective = "Travel to Blackrock Spire, slay Goraluk Anvilcrack and use the Blood Stained Pike on his corpse. Also find the Unforged Rune Covered Breastplate. Return the Soul Stained Pike and the breastplate to Lorax in Winterspring.",
            pickup = "Lorax, Winterspring",
            profession = "BLACKSMITHING",
            requires = 55,
            rewardItems = {
                { 12696, "Plans: Demon Forged Breastplate", 3 },
                { 12849, "Demon Kissed Sack", 2 },
                { 9224, "Elixir of Demonslaying", 1 }
            },
            rewardSummary = "",
            startMap = {
                label = "Lorax — Winterspring",
                mapID = 1452,
                targetName = "Lorax",
                x = 0.638,
                y = 0.738
            },
            turnin = "Lorax, Winterspring",
            xp = 8300
        },
        {
            faction = "Alliance",
            id = 4764,
            level = 60,
            name = "Doomrigger's Clasp",
            note = "Doomrigger's Coffer is in the Rookery. Then take Delivery to Ridgewell to Count Remington Ridgewell in Stormwind Keep for the reward.\n\nOptional introductory quest:",
            objective = "Bring Doomrigger's Clasp to Mayara Brightwing in the Burning Steppes.",
            pickup = "Mayara Brightwing, Morgan's Vigil, Burning Steppes",
            requires = 57,
            rewardChoice = true,
            rewardItems = {
                { 15861, "Swiftfoot Treads", 2 },
                { 15860, "Blinkstrike Armguards", 2 }
            },
            rewardSummary = "2g 70s",
            startMap = {
                label = "Mayara Brightwing — Burning Steppes",
                mapID = 1428,
                targetName = "Mayara Brightwing",
                x = 0.848,
                y = 0.69
            },
            turnin = "Mayara Brightwing, Morgan's Vigil, Burning Steppes",
            xp = 1650
        },
        {
            faction = "Horde",
            id = 4768,
            level = 60,
            name = "The Darkstone Tablet",
            note = "The Darkstone Tablet lies on the ground in the Rookery.\n\nOptional introductory quest:",
            objective = "Bring the Darkstone Tablet to Shadow Mage Vivian Lagrave in Kargath.",
            pickup = "Shadowmage Vivian Lagrave, Kargath, Badlands",
            requires = 57,
            rewardChoice = true,
            rewardItems = {
                { 15861, "Swiftfoot Treads", 2 },
                { 15860, "Blinkstrike Armguards", 2 }
            },
            rewardSummary = "2g 70s",
            startMap = {
                label = "Shadowmage Vivian Lagrave — Badlands",
                mapID = 1418,
                targetName = "Shadowmage Vivian Lagrave",
                x = 0.03,
                y = 0.476
            },
            turnin = "Shadowmage Vivian Lagrave, Kargath, Badlands",
            xp = 8300
        },
        {
            faction = "Both",
            id = 5047,
            level = 60,
            name = "Pip Quickwit, At Your Service!",
            note = "He appears from The Beast's corpse after the fight. Malyfous then offers the Pristine Hide of the Beast exchanges.",
            objective = "Talk to Malyfous Darkhammer in Everlook.",
            pickup = "From The Beast's corpse, Upper Blackrock Spire",
            requires = 57,
            rewardSummary = "",
            turnin = "Malyfous Darkhammer, Everlook, Winterspring",
            xp = 6600
        },
        {
            faction = "Both",
            id = 5160,
            level = 60,
            name = "The Matron Protectorate",
            note = "Awbee is the wounded blue dragon near the arena route after Rend. Use the rune deep in the Mazthoril cave to reach Haleh.",
            objective = "Travel to Winterspring and find Haleh. Give her Awbee's scale.",
            pickup = "Awbee, Upper Blackrock Spire",
            requires = 57,
            rewardSummary = "",
            turnin = "Haleh, Mazthoril, Winterspring",
            xp = 6600
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["WailingCaverns"] = {
        {
            faction = "Both",
            id = 1486,
            level = 17,
            name = "Deviate Hides",
            objective = "Bring 20 Deviate Hides to Nalpak.",
            pickup = "Nalpak, above the entrance to Wailing Caverns, The Barrens",
            requires = 13,
            rewardChoice = true,
            rewardItems = {
                { 6480, "Slick Deviate Leggings", 2 },
                { 918, "Deviate Hide Pack", 1 }
            },
            rewardSummary = "18s",
            startMap = {
                label = "Nalpak",
                mapID = 1413,
                x = 0.466,
                y = 0.363
            },
            turnin = "Nalpak, above the entrance to Wailing Caverns, The Barrens",
            xp = 1600
        },
        {
            faction = "Both",
            id = 1491,
            level = 18,
            name = "Smart Drinks",
            objective = "Bring 6 Wailing Essence to Mebok Mizzyrix.",
            pickup = "Mebok Mizzyrix, Ratchet, The Barrens",
            requires = 13,
            rewardSummary = "10s",
            startMap = {
                label = "Mebok Mizzyrix",
                mapID = 1413,
                x = 0.628,
                y = 0.367
            },
            turnin = "Mebok Mizzyrix, Ratchet, The Barrens",
            xp = 1350
        },
        {
            faction = "Both",
            id = 959,
            level = 18,
            name = "Trouble at the Docks",
            objective = "Retrieve the 99-Year-Old Port from Mad Magglish in Wailing Caverns.",
            pickup = "Crane Operator Bigglefuzz, Ratchet, The Barrens",
            requires = 14,
            rewardSummary = "10s",
            startMap = {
                label = "Crane Operator Bigglefuzz",
                mapID = 1413,
                x = 0.639,
                y = 0.383
            },
            turnin = "Crane Operator Bigglefuzz, Ratchet, The Barrens",
            xp = 1350
        },
        {
            faction = "Both",
            id = 1487,
            level = 21,
            name = "Deviate Eradication",
            objective = "Kill 7 Deviate Ravagers, 7 Deviate Vipers, 7 Deviate Shamblers and 7 Deviate Dreadfangs.",
            pickup = "Ebru, above the entrance to Wailing Caverns, The Barrens",
            requires = 15,
            rewardChoice = true,
            rewardItems = {
                { 6476, "Pattern: Deviate Scale Belt", 2 },
                { 8071, "Sizzle Stick", 2 },
                { 6481, "Dagmire Gauntlets", 2 }
            },
            rewardSummary = "25s",
            startMap = {
                label = "Ebru",
                mapID = 1413,
                x = 0.466,
                y = 0.357
            },
            turnin = "Ebru, above the entrance to Wailing Caverns, The Barrens",
            xp = 2050
        },
        {
            faction = "Both",
            id = 6981,
            level = 26,
            name = "The Glowing Shard",
            note = "The direct quest has no item reward. Its follow-up, In Nightmares, later offers:",
            noteRewardItems = {
                { 10657, "Talbar Mantle", 3 },
                { 10658, "Quagmire Galoshes", 3 }
            },
            objective = "Speak with Sputtervalve in Ratchet about the Glowing Shard, then deliver it to Falla Sagewind on top of the mountain above Wailing Caverns.",
            pickup = "Item start: Glowing Shard, dropped by Mutanus the Devourer",
            requires = 15,
            rewardSummary = "",
            startItem = { 10441, "Glowing Shard", 1, "Dropped by: Mutanus the Devourer" },
            startMap = {
                detail = "In a tent on top of the mountain above Wailing Caverns",
                label = "Falla Sagewind — above Wailing Caverns",
                mapID = 1413,
                targetName = "Falla Sagewind",
                x = 0.482,
                y = 0.328
            },
            turnin = "Falla Sagewind, on top of the mountain above Wailing Caverns, The Barrens (48.2, 32.8)",
            turninMap = {
                detail = "In a tent on top of the mountain above Wailing Caverns",
                label = "Falla Sagewind — above Wailing Caverns",
                mapID = 1413,
                targetName = "Falla Sagewind",
                x = 0.482,
                y = 0.328
            },
            xp = 2650
        },
        {
            faction = "Horde",
            id = 914,
            level = 22,
            name = "Leaders of the Fang",
            note = "Requires the Barrens oasis quest chain. Complete The Barrens Oases, The Forgotten Pools, The Stagnant Oasis and Altered Beings, then Hamuul Runetotem and Nara Wildmane before Leaders of the Fang becomes available.",
            objective = "Bring the Gems of Cobrahn, Anacondra, Pythas and Serpentis to Nara Wildmane.",
            pickup = "Nara Wildmane, Thunder Bluff",
            requires = 10,
            rewardChoice = true,
            rewardItems = {
                { 6505, "Crescent Staff", 3 },
                { 6504, "Wingblade", 3 }
            },
            rewardSummary = "Thunder Bluff +150",
            startMap = {
                label = "Nara Wildmane",
                mapID = 1456,
                x = 0.753,
                y = 0.313
            },
            turnin = "Nara Wildmane, Thunder Bluff",
            xp = 2200
        },
        {
            faction = "Horde",
            id = 962,
            level = 18,
            name = "Serpentbloom",
            objective = "Collect 10 Serpentbloom from Wailing Caverns.",
            pickup = "Apothecary Zamah, Thunder Bluff",
            requires = 14,
            rewardItems = {
                { 10919, "Apothecary Gloves", 2 }
            },
            rewardSummary = "10s",
            startMap = {
                detail = "Serpentbloom starts from Apothecary Zamah in the Pools of Vision beneath Spirit Rise",
                label = "Apothecary Zamah — Pools of Vision, Thunder Bluff",
                mapID = 1456,
                x = 0.23,
                y = 0.21
            },
            turnin = "Apothecary Zamah, Thunder Bluff",
            xp = 1700
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["WorldBosses"] = {
        {
            faction = "Both",
            id = 8446,
            level = 60,
            name = "Shrouded in Nightmare",
            objective = "Bring the Nightmare Engulfed Object to Keeper Remulos in Moonglade, then travel to Malfurion Stormrage in the Sunken Temple.",
            pickup = "Nightmare Engulfed Object (dropped by Emeriss, Lethon, Taerar, or Ysondre)",
            requires = 60,
            rewardChoice = true,
            rewardItems = {
                { 20619, "Acid Inscribed Greaves", 4 },
                { 20645, "Nature's Whisper", 4 },
                { 20618, "Gloves of Delusional Power", 4 }
            },
            rewardSummary = "9,950 XP  •  Cenarion Circle +500",
            startItem = { 20644, "Nightmare Engulfed Object", 4, "Dropped by the Dragons of Nightmare" },
            startMap = {
                label = "Keeper Remulos — Moonglade",
                mapID = 1450,
                targetName = "Keeper Remulos",
                x = 0.362,
                y = 0.416
            },
            turnin = "Keeper Remulos, Shrine of Remulos, Moonglade"
        },
        {
            classOnly = "HUNTER",
            faction = "Both",
            id = 7632,
            level = 60,
            name = "The Ancient Leaf & Mature Blue Dragon Sinew",
            objective = "Defeat Azuregos in Azshara (or Blue Dragonkin) for the Mature Blue Dragon Sinew and Lord Kazzak in Blasted Lands for the Black Dragonscale.",
            pickup = "Vartrus the Ancient, Felwood / Azuregos, Azshara",
            requires = 60,
            rewardItems = {
                { 18714, "Ancient Sinew Wrapped Lamina", 4 },
                { 18704, "Mature Blue Dragon Sinew", 4 },
                { 18665, "The Eye of Shadow", 4 }
            },
            rewardSummary = "9,950 XP",
            startMap = {
                label = "Vartrus the Ancient — Felwood",
                mapID = 1448,
                targetName = "Vartrus the Ancient",
                x = 0.48,
                y = 0.25
            },
            turnin = "Vartrus the Ancient, Irontree Woods, Felwood"
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Zul'Farrak"] = {
        {
            faction = "Both",
            id = 2770,
            level = 50,
            name = "Gahz'rilla",
            note = "Optional introductory quest:",
            objective = "Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats.",
            pickup = "Wizzle Brassbolts, Shimmering Flats, Thousand Needles",
            requires = 40,
            rewardItems = {
                { 11122, "Carrot on a Stick", 2 }
            },
            rewardSummary = "75s",
            startMap = {
                label = "Wizzle Brassbolts — Thousand Needles",
                mapID = 1441,
                targetName = "Wizzle Brassbolts",
                x = 0.78,
                y = 0.77
            },
            turnin = "Wizzle Brassbolts, Shimmering Flats, Thousand Needles",
            xp = 7100
        },
        {
            faction = "Both",
            id = 2846,
            level = 46,
            name = "Tiara of the Deep",
            note = "The Tiara drops from Hydromancer Velratha.\n\nOptional introductory quest:",
            objective = "Bring the Tiara of the Deep to Tabetha in Dustwallow Marsh.",
            pickup = "Tabetha, Dustwallow Marsh",
            requires = 40,
            rewardChoice = true,
            rewardItems = {
                { 9527, "Spellshifter Rod", 3 },
                { 9531, "Gemshale Pauldrons", 3 }
            },
            rewardSummary = "65s",
            startMap = {
                label = "Tabetha — Dustwallow Marsh",
                mapID = 1445,
                targetName = "Tabetha",
                x = 0.46,
                y = 0.57
            },
            turnin = "Tabetha, Dustwallow Marsh",
            xp = 6050
        },
        {
            faction = "Both",
            id = 2768,
            level = 47,
            name = "Divino-matic Rod",
            note = "The rod drops from Sergeant Bly after the pyramid event.",
            objective = "Bring the Divino-matic Rod to Chief Engineer Bilgewhizzle in Gadgetzan.",
            pickup = "Chief Engineer Bilgewhizzle, Gadgetzan, Tanaris",
            requires = 40,
            rewardChoice = true,
            rewardItems = {
                { 9533, "Masons Fraternity Ring", 3 },
                { 9534, "Engineer's Guild Headpiece", 3 }
            },
            rewardSummary = "",
            startMap = {
                label = "Chief Engineer Bilgewhizzle — Tanaris",
                mapID = 1446,
                targetName = "Chief Engineer Bilgewhizzle",
                x = 0.524,
                y = 0.284
            },
            turnin = "Chief Engineer Bilgewhizzle, Gadgetzan, Tanaris",
            xp = 6300
        },
        {
            faction = "Both",
            id = 2865,
            level = 45,
            name = "Scarab Shells",
            note = "Optional introductory quest:",
            objective = "Bring 5 Uncracked Scarab Shells to Tran'rek in Gadgetzan.",
            pickup = "Tran'rek, Gadgetzan, Tanaris",
            requires = 40,
            rewardSummary = "65s",
            startMap = {
                label = "Tran'rek — Tanaris",
                mapID = 1446,
                targetName = "Tran'rek",
                x = 0.514,
                y = 0.268
            },
            turnin = "Tran'rek, Gadgetzan, Tanaris",
            xp = 3900
        },
        {
            faction = "Both",
            id = 3042,
            level = 45,
            name = "Troll Temper",
            objective = "Bring 20 Vials of Troll Temper to Trenton Lighthammer in Gadgetzan.",
            pickup = "Trenton Lighthammer, Gadgetzan, Tanaris",
            requires = 40,
            rewardSummary = "1g 95s",
            startMap = {
                label = "Trenton Lighthammer — Tanaris",
                mapID = 1446,
                targetName = "Trenton Lighthammer",
                x = 0.514,
                y = 0.286
            },
            turnin = "Trenton Lighthammer, Gadgetzan, Tanaris",
            xp = 3900
        },
        {
            faction = "Both",
            id = 3527,
            level = 47,
            name = "The Prophecy of Mosh'aru",
            note = "The tablets drop from Theka the Martyr and Hydromancer Velratha.",
            objective = "Bring the First and Second Mosh'aru Tablets to Yeh'kinya in Tanaris.",
            pickup = "Yeh'kinya, Steamwheedle Port, Tanaris",
            requires = 40,
            rewardSummary = "",
            startMap = {
                label = "Yeh'kinya — Tanaris",
                mapID = 1446,
                targetName = "Yeh'kinya",
                x = 0.67,
                y = 0.224
            },
            turnin = "Yeh'kinya, Steamwheedle Port, Tanaris",
            xp = 5250
        },
        {
            faction = "Alliance",
            id = 2991,
            level = 47,
            name = "Nekrum's Medallion",
            note = "The medallion drops from Nekrum Gutchewer.",
            objective = "Bring Nekrum's Medallion to Thadius Grimshade in the Blasted Lands.",
            pickup = "Thadius Grimshade, Blasted Lands",
            requires = 40,
            rewardSummary = "70s",
            startMap = {
                label = "Thadius Grimshade — Blasted Lands",
                mapID = 1419,
                targetName = "Thadius Grimshade",
                x = 0.67,
                y = 0.194
            },
            turnin = "Thadius Grimshade, Blasted Lands",
            xp = 5250
        },
        {
            faction = "Horde",
            id = 2936,
            level = 45,
            name = "The Spider God",
            note = "The Tablet of Theka is in Theka the Martyr's room.",
            objective = "Read from the Tablet of Theka to learn the name of the Witherbark spider god, then return to Master Gadrin.",
            pickup = "Master Gadrin, Sen'jin Village, Durotar",
            requires = 40,
            rewardSummary = "",
            startMap = {
                label = "Master Gadrin — Durotar",
                mapID = 1411,
                targetName = "Master Gadrin",
                x = 0.558,
                y = 0.744
            },
            turnin = "Master Gadrin, Sen'jin Village, Durotar",
            xp = 4850
        }
    }
end)()
;(function()
    QuestData.INSTANCE_QUESTS["Zul'Gurub"] = {
        {
            faction = "Both",
            id = 8183,
            level = 60,
            name = "The Heart of Hakkar",
            note = "Triggers the Spirit of Zandalar world buff on Yojamba Isle and Booty Bay!",
            objective = "Bring the Heart of Hakkar to Molthor on Yojamba Isle in Stranglethorn Vale.",
            pickup = "Heart of Hakkar (dropped by Hakkar the Soulflayer)",
            requires = 58,
            rewardChoice = true,
            rewardItems = {
                { 19950, "Zandalarian Hero Charm", 4 },
                { 19949, "Zandalarian Hero Medallion", 4 },
                { 19948, "Zandalarian Hero Badge", 4 }
            },
            rewardSummary = "9,950 XP  •  Zandalar Tribe +250",
            startItem = { 19802, "Heart of Hakkar", 4, "Dropped by Hakkar in Zul'Gurub" },
            startMap = {
                label = "Molthor — Yojamba Isle, Stranglethorn Vale",
                mapID = 1434,
                targetName = "Molthor",
                x = 0.152,
                y = 0.156
            },
            turnin = "Molthor, Yojamba Isle, Stranglethorn Vale"
        },
        {
            faction = "Both",
            id = 8181,
            level = 60,
            name = "Confront Yeh'kinya",
            note = "Continuation of the Sunken Temple / LBRS Mosh'aru Tablets chain.",
            objective = "Travel to Yojamba Isle in Stranglethorn Vale and confront Yeh'kinya with Molthor.",
            pickup = "Prospector Ironboot, Tanaris",
            requires = 40,
            rewardChoice = true,
            rewardItems = {
                { 20218, "#20218", 3 },
                { 20219, "#20219", 3 }
            },
            rewardSummary = "6,600 XP  •  Zandalar Tribe +350",
            startMap = {
                label = "Molthor — Yojamba Isle, Stranglethorn Vale",
                mapID = 1434,
                targetName = "Molthor",
                x = 0.152,
                y = 0.156
            },
            turnin = "Molthor, Yojamba Isle, Stranglethorn Vale"
        },
        {
            faction = "Both",
            id = 8227,
            level = 60,
            name = "Nat's Measuring Tape",
            note = "Unlocks buying Mudskunk Lures from Nat Pagle to summon the secret boss Gahz'ranka in Zul'Gurub!",
            objective = "Return Nat's Measuring Tape to Nat Pagle in Dustwallow Marsh.",
            pickup = "Nat's Measuring Tape (found at Pagle's Pointe inside Zul'Gurub)",
            requires = 58,
            rewardItems = {
                { 19974, "Mudskunk Lure", 2 }
            },
            rewardSummary = "6,600 XP  •  Unlocks Mudskunk Lure (Gahz'ranka)",
            startItem = { 19972, "Nat's Measuring Tape", 1, "Found inside Zul'Gurub at Pagle's Pointe" },
            startMap = {
                label = "Nat Pagle — Dustwallow Marsh",
                mapID = 1445,
                targetName = "Nat Pagle",
                x = 0.586,
                y = 0.6
            },
            turnin = "Nat Pagle, Dustwallow Marsh (58.6, 60.0)"
        },
        {
            faction = "Both",
            id = 8192,
            level = 60,
            name = "Paragons of Power & Zandalar Enchants",
            objective = "Exchange Primal Hakkari tokens, Zulian Coins, and Primal Hakkari Idols with the Zandalar Tribe for Class Armor and Head/Leg Enchants.",
            pickup = "Zandalar Tribe NPCs on Yojamba Isle & Zanza the Restless inside Zul'Gurub",
            requires = 58,
            rewardItems = {
                { 19782, "Presence of Might", 4 },
                { 19784, "Death's Embrace", 4 },
                { 19787, "Presence of Sight", 4 },
                { 19789, "Prophetic Aura", 4 }
            },
            rewardSummary = "Zandalar Tribe Class Sets & Enchants",
            startMap = {
                label = "Yojamba Isle — Stranglethorn Vale",
                mapID = 1434,
                targetName = "Rin'wosho the Trader",
                x = 0.152,
                y = 0.156
            },
            turnin = "Yojamba Isle, Stranglethorn Vale / Zanza the Restless, Zul'Gurub"
        }
    }
end)()
;(function()
    local C = QuestData.QUEST_CHAINS
    -- Alcaz Prison chains (Alliance, Both, Horde)
    C[17] = {
        {
            id = 2500,
            name = "Badlands Reagent Run"
        }
    }
    C[166] = {
        {
            id = 65,
            name = "The Defias Brotherhood"
        },
        {
            id = 132,
            name = "The Defias Brotherhood"
        },
        {
            id = 135,
            name = "The Defias Brotherhood"
        },
        {
            id = 141,
            name = "The Defias Brotherhood"
        },
        {
            id = 142,
            name = "The Defias Brotherhood"
        },
        {
            id = 155,
            name = "The Defias Brotherhood"
        }
    }
    C[214] = {
        {
            id = 65,
            name = "The Defias Brotherhood"
        },
        {
            id = 132,
            name = "The Defias Brotherhood"
        },
        {
            id = 135,
            name = "The Defias Brotherhood"
        },
        {
            id = 141,
            name = "The Defias Brotherhood"
        },
        {
            id = 142,
            name = "The Defias Brotherhood"
        },
        {
            id = 155,
            name = "The Defias Brotherhood"
        }
    }
    C[378] = {
        {
            id = 303,
            name = "The Dark Iron War"
        }
    }
    C[391] = {
        {
            id = 373,
            name = "The Unsent Letter"
        },
        {
            id = 389,
            name = "Bazil Thredd"
        }
    }
    C[704] = {
        {
            id = 738,
            name = "Find Agmond"
        },
        {
            id = 739,
            name = "Murdaloc"
        }
    }
    C[914] = {
        {
            id = 870,
            name = "The Forgotten Pools"
        },
        {
            id = 877,
            name = "The Stagnant Oasis"
        },
        {
            id = 880,
            name = "Altered Beings"
        },
        {
            id = 1489,
            name = "Hamuul Runetotem"
        },
        {
            id = 1490,
            name = "Nara Wildmane"
        }
    }
    C[1053] = {
        {
            id = 261,
            name = "Down the Scarlet Path"
        },
        {
            id = 1052,
            name = "Down the Scarlet Path"
        }
    }
    C[1101] = {
        {
            id = 1100,
            name = "Lonebrow's Journal"
        }
    }
    C[1113] = {
        {
            id = 1109,
            name = "Going, Going, Guano!"
        }
    }
    C[1139] = {
        {
            id = 720,
            name = "A Sign of Hope"
        },
        {
            id = 721,
            name = "A Sign of Hope"
        },
        {
            id = 722,
            name = "Amulet of Secrets"
        },
        {
            id = 723,
            name = "Prospect of Faith"
        },
        {
            id = 724,
            name = "Prospect of Faith"
        },
        {
            id = 725,
            name = "Passing Word of a Threat"
        },
        {
            id = 726,
            name = "Passing Word of a Threat"
        },
        {
            id = 762,
            name = "An Ambassador of Evil"
        }
    }
    C[1394] = {
        {
            id = 1149,
            name = "Test of Faith"
        },
        {
            id = 1150,
            name = "Test of Endurance"
        },
        {
            id = 1151,
            name = "Test of Strength"
        },
        {
            id = 1152,
            name = "Test of Lore"
        },
        {
            id = 1154,
            name = "Test of Lore"
        },
        {
            id = 6627,
            name = "Test of Lore"
        },
        {
            id = 1159,
            name = "Test of Lore"
        },
        {
            id = 1160,
            name = "Test of Lore"
        },
        {
            id = 6628,
            name = "Test of Lore"
        }
    }
    C[1445] = {
        {
            id = 1424,
            name = "Pool of Tears"
        },
        {
            id = 1429,
            name = "The Atal'ai Exile"
        },
        {
            id = 1444,
            name = "Return to Fel'Zerul"
        }
    }
    C[1475] = {
        {
            id = 1448,
            name = "In Search of The Temple"
        },
        {
            id = 1449,
            name = "To The Hinterlands"
        },
        {
            id = 1450,
            name = "Gryphon Master Talonaxe"
        },
        {
            id = 1451,
            name = "Rhapsody Shindigger"
        },
        {
            id = 1452,
            name = "Rhapsody's Kalimdor Kocktail"
        },
        {
            id = 1469,
            name = "Rhapsody's Tale"
        }
    }
    C[1491] = {
        {
            id = 865,
            name = "Raptor Horns"
        }
    }
    C[1806] = {
        {
            id = 1651,
            name = "The Tome of Valor"
        },
        {
            id = 1652,
            name = "The Tome of Valor"
        },
        {
            id = 1653,
            name = "The Test of Righteousness"
        },
        {
            id = 1654,
            name = "The Test of Righteousness"
        }
    }
    C[1956] = {
        {
            id = 1954,
            name = "The Infernal Orb"
        },
        {
            id = 1955,
            name = "The Exorcism"
        }
    }
    C[2202] = {
        {
            id = 2258,
            name = "Badlands Reagent Run"
        }
    }
    C[2204] = {
        {
            id = 2198,
            name = "The Shattered Necklace"
        },
        {
            id = 2199,
            name = "Lore for a Price"
        },
        {
            id = 2200,
            name = "Back to Uldaman"
        },
        {
            id = 2201,
            name = "Find the Gems"
        }
    }
    C[2279] = {
        {
            id = 2278,
            name = "The Platinum Discs"
        }
    }
    C[2280] = {
        {
            id = 2278,
            name = "The Platinum Discs"
        }
    }
    C[2339] = {
        {
            id = 2283,
            name = "Necklace Recovery"
        },
        {
            id = 2284,
            name = "Necklace Recovery, Take 2"
        },
        {
            id = 2318,
            name = "Translating the Journal"
        },
        {
            id = 2338,
            name = "Translating the Journal"
        }
    }
    C[2843] = {
        {
            acceptOnly = true,
            id = 2841,
            name = "Rig Wars"
        },
        {
            id = 2842,
            name = "Chief Engineer Scooty"
        }
    }
    C[2930] = {
        {
            id = 2930001,
            name = "White Punch Card"
        },
        {
            id = 2930002,
            name = "Yellow Punch Card (Punchograph 3005-A)"
        },
        {
            id = 2930003,
            name = "Blue Punch Card (Punchograph 3005-B)"
        },
        {
            id = 2930004,
            name = "Red Punch Card (Punchograph 3005-C)"
        },
        {
            id = 2930005,
            name = "Prismatic Punch Card (Punchograph 3005-D)"
        }
    }
    C[2936] = {
        {
            id = 2933,
            name = "Venom Bottles"
        },
        {
            id = 2934,
            name = "Undamaged Venom Sac"
        },
        {
            id = 2935,
            name = "Consult Master Gadrin"
        }
    }
    C[2948] = {
        {
            id = 2945,
            name = "Grime-Encrusted Ring"
        },
        {
            id = 2947,
            name = "Return of the Ring"
        }
    }
    C[2950] = {
        {
            id = 2945,
            name = "Grime-Encrusted Ring"
        },
        {
            id = 2949,
            name = "Return of the Ring"
        }
    }
    C[2962] = {
        {
            id = 2926,
            name = "Gnogaine"
        }
    }
    C[2991] = {
        {
            id = 2988,
            name = "Witherbark Cages"
        },
        {
            id = 2989,
            name = "The Altar of Zul"
        },
        {
            id = 2990,
            name = "Thadius Grimshade"
        }
    }
end)()
;(function()
    local C = QuestData.QUEST_CHAINS
    C[3446] = {
        {
            id = 3444,
            name = "The Stone Circle"
        }
    }
    C[3447] = {
        {
            id = 3444,
            name = "The Stone Circle"
        }
    }
    C[3525] = {
        {
            id = 3523,
            name = "Scourge of the Downs"
        }
    }
    C[3527] = {
        {
            id = 3520,
            name = "Screecher Spirits"
        }
    }
    C[3528] = {
        {
            id = 3520,
            name = "Screecher Spirits"
        },
        {
            id = 3527,
            name = "The Prophecy of Mosh'aru"
        },
        {
            id = 4787,
            name = "The Ancient Egg"
        }
    }
    C[3802] = {
        {
            id = 3801,
            name = "Dark Iron Legacy"
        }
    }
    C[3907] = {
        {
            id = 3906,
            name = "Disharmony of Flame"
        }
    }
    C[4003] = {
        {
            id = 3906,
            name = "Disharmony of Flame"
        },
        {
            id = 3981,
            name = "Commander Gor'shak"
        },
        {
            id = 3982,
            name = "What Is Going On?"
        },
        {
            id = 4001,
            name = "What Is Going On?"
        },
        {
            id = 4002,
            name = "The Eastern Kingdom"
        }
    }
    C[4063] = {
        {
            id = 4061,
            name = "The Rise of the Machines"
        },
        {
            id = 4062,
            name = "The Rise of the Machines"
        }
    }
    C[4132] = {
        {
            id = 4081,
            name = "KILL ON SIGHT: Dark Iron Dwarves"
        },
        {
            id = 4082,
            name = "KILL ON SIGHT: High Ranking Dark Iron Officials"
        },
        {
            id = 4122,
            name = "Grark Lorkrub"
        },
        {
            id = 4121,
            name = "Precarious Predicament"
        }
    }
    C[4143] = {
        {
            id = 4141,
            name = "Muigin and Larion"
        },
        {
            id = 4142,
            name = "A Visit to Gregan"
        }
    }
    C[4146] = {
        {
            id = 4145,
            name = "Larion and Muigin"
        },
        {
            id = 4147,
            name = "Marvon's Workshop"
        }
    }
    C[4263] = {
        {
            id = 4262,
            name = "Overmaster Pyron"
        }
    }
    C[4322] = {
        {
            id = 4182,
            name = "Dragonkin Menace"
        },
        {
            id = 4183,
            name = "The True Masters"
        },
        {
            id = 4184,
            name = "The True Masters"
        },
        {
            id = 4185,
            name = "The True Masters"
        },
        {
            id = 4186,
            name = "The True Masters"
        },
        {
            id = 4223,
            name = "The True Masters"
        },
        {
            id = 4224,
            name = "The True Masters"
        },
        {
            id = 4241,
            name = "Marshal Windsor"
        },
        {
            id = 4242,
            name = "Abandoned Hope"
        },
        {
            id = 4264,
            name = "A Crumpled Up Note"
        },
        {
            id = 4282,
            name = "A Shred of Hope"
        }
    }
    C[4362] = {
        {
            id = 3702,
            name = "The Smoldering Ruins of Thaurissan"
        },
        {
            id = 3701,
            name = "The Smoldering Ruins of Thaurissan"
        },
        {
            id = 4341,
            name = "Kharan Mighthammer"
        },
        {
            id = 4342,
            name = "Kharan's Tale"
        },
        {
            id = 4361,
            name = "The Bearer of Bad News"
        }
    }
    C[4735] = {
        {
            id = 4726,
            name = "Broodling Essence"
        },
        {
            id = 4808,
            name = "Felnok Steelspring"
        },
        {
            id = 4809,
            name = "Chillwind Horns"
        },
        {
            id = 4810,
            name = "Return to Tinkee"
        },
        {
            id = 4907,
            name = "Tinkee Steamboil"
        },
        {
            id = 4734,
            name = "Egg Freezing"
        }
    }
    C[4743] = {
        {
            id = 4742,
            name = "Seal of Ascension"
        }
    }
    C[4771] = {
        {
            id = 4726,
            name = "Broodling Essence"
        },
        {
            id = 4808,
            name = "Felnok Steelspring"
        },
        {
            id = 4809,
            name = "Chillwind Horns"
        },
        {
            id = 4810,
            name = "Return to Tinkee"
        },
        {
            id = 4907,
            name = "Tinkee Steamboil"
        },
        {
            id = 4734,
            name = "Egg Freezing"
        },
        {
            id = 4735,
            name = "Egg Collection"
        },
        {
            id = 5522,
            name = "Leonid Barthalomew"
        },
        {
            id = 5531,
            name = "Betina Bigglezink"
        }
    }
    C[4788] = {
        {
            id = 3520,
            name = "Screecher Spirits"
        },
        {
            id = 3527,
            name = "The Prophecy of Mosh'aru"
        },
        {
            id = 4787,
            name = "The Ancient Egg"
        },
        {
            id = 3528,
            name = "The God Hakkar"
        },
        {
            id = 5065,
            name = "The Lost Tablets of Mosh'aru"
        }
    }
    C[5081] = {
        {
            id = 5001,
            name = "Bijou's Belongings"
        },
        {
            id = 5002,
            name = "Message to Maxwell"
        }
    }
    C[5102] = {
        {
            id = 5089,
            name = "General Drakkisath's Command"
        }
    }
    C[5125] = {
        {
            id = 5122,
            name = "The Medallion of Faith"
        }
    }
    C[5213] = {
        {
            id = 5212,
            name = "The Flesh Does Not Lie"
        }
    }
    C[5247] = {
        {
            id = 5244,
            name = "The Ruins of Kel'Theril"
        },
        {
            id = 5245,
            name = "Troubled Spirits of Kel'Theril"
        },
        {
            id = 5246,
            name = "Fragments of the Past"
        }
    }
    C[5262] = {
        {
            id = 5251,
            name = "The Archivist"
        }
    }
    C[5263] = {
        {
            id = 5251,
            name = "The Archivist"
        },
        {
            id = 5262,
            name = "The Truth Comes Crashing Down"
        }
    }
    C[5463] = {
        {
            id = 5382,
            name = "Doctor Theolen Krastinov, the Butcher"
        },
        {
            id = 5515,
            name = "Krastinov's Bag of Horrors"
        },
        {
            id = 5384,
            name = "Kirtonos the Herald"
        },
        {
            id = 5461,
            name = "The Human, Ras Frostwhisper"
        },
        {
            id = 5462,
            name = "The Dying, Ras Frostwhisper"
        }
    }
    C[5466] = {
        {
            id = 5382,
            name = "Doctor Theolen Krastinov, the Butcher"
        },
        {
            id = 5515,
            name = "Krastinov's Bag of Horrors"
        },
        {
            id = 5384,
            name = "Kirtonos the Herald"
        },
        {
            id = 5461,
            name = "The Human, Ras Frostwhisper"
        },
        {
            id = 5462,
            name = "The Dying, Ras Frostwhisper"
        },
        {
            id = 5463,
            name = "Menethil's Gift"
        },
        {
            id = 5464,
            name = "Menethil's Gift"
        },
        {
            id = 5465,
            name = "Soulbound Keepsake"
        }
    }
    C[5526] = {
        {
            id = 5527,
            name = "A Reliquary of Purity"
        }
    }
    C[5728] = {
        {
            id = 5726,
            name = "Hidden Enemies"
        },
        {
            id = 5727,
            name = "Hidden Enemies"
        }
    }
end)()
;(function()
    local C = QuestData.QUEST_CHAINS
    C[5848] = {
        {
            id = 5542,
            name = "Demon Dogs"
        },
        {
            id = 5543,
            name = "Blood Tinged Skies"
        },
        {
            id = 5544,
            name = "Carrion Grubbage"
        },
        {
            id = 5742,
            name = "Redemption"
        },
        {
            id = 5781,
            name = "Of Forgotten Memories"
        },
        {
            id = 5845,
            name = "Of Lost Honor"
        },
        {
            id = 5846,
            name = "Of Love and Family"
        }
    }
    C[6163] = {
        {
            id = 6133,
            name = "The Ranger Lord's Behest"
        },
        {
            id = 6042,
            name = "Un-Life's Little Annoyances"
        },
        {
            id = 6022,
            name = "To Kill With Purpose"
        },
        {
            id = 6135,
            name = "Duskwing, Oh How I Hate Thee..."
        },
        {
            id = 6136,
            name = "The Corpulent One"
        }
    }
    C[6502] = {
        {
            id = 4182,
            name = "Dragonkin Menace"
        },
        {
            id = 4183,
            name = "The True Masters"
        },
        {
            id = 4184,
            name = "The True Masters"
        },
        {
            id = 4185,
            name = "The True Masters"
        },
        {
            id = 4186,
            name = "The True Masters"
        },
        {
            id = 4223,
            name = "The True Masters"
        },
        {
            id = 4224,
            name = "The True Masters"
        },
        {
            id = 4241,
            name = "Marshal Windsor"
        },
        {
            id = 4242,
            name = "Abandoned Hope"
        },
        {
            id = 4264,
            name = "A Crumpled Up Note"
        },
        {
            id = 4282,
            name = "A Shred of Hope"
        },
        {
            id = 4322,
            name = "Jail Break!"
        },
        {
            id = 6402,
            name = "Stormwind Rendezvous"
        },
        {
            id = 6403,
            name = "The Great Masquerade"
        },
        {
            id = 6501,
            name = "The Dragon's Eye"
        }
    }
    C[6521] = {
        {
            id = 6522,
            name = "An Unholy Alliance"
        }
    }
    C[6565] = {
        {
            id = 6564,
            name = "Allegiance to the Old Gods"
        }
    }
    C[6602] = {
        {
            id = 4903,
            name = "Warlord's Command"
        },
        {
            id = 4941,
            name = "Eitrigg's Wisdom"
        },
        {
            id = 4974,
            name = "For The Horde!"
        },
        {
            id = 6566,
            name = "What the Wind Carries"
        },
        {
            id = 6567,
            name = "The Champion of the Horde"
        },
        {
            id = 6568,
            name = "The Testament of Rexxar"
        },
        {
            id = 6569,
            name = "Oculus Illusions"
        },
        {
            id = 6570,
            name = "Emberstrife"
        },
        {
            id = 6582,
            name = "The Test of Skulls, Scryer"
        },
        {
            id = 6583,
            name = "The Test of Skulls, Somnus"
        },
        {
            id = 6584,
            name = "The Test of Skulls, Chronalis"
        },
        {
            id = 6585,
            name = "The Test of Skulls, Axtroz"
        },
        {
            id = 6601,
            name = "Ascension..."
        }
    }
    C[6824] = {
        {
            id = 6804,
            name = "Poisoned Water"
        },
        {
            id = 6805,
            name = "Stormers and Rumblers"
        },
        {
            id = 6821,
            name = "Eye of the Emberseer"
        },
        {
            id = 6822,
            name = "The Molten Core"
        },
        {
            id = 6823,
            name = "Agent of Hydraxis"
        }
    }
    C[7201] = {
        {
            id = 3906,
            name = "Disharmony of Flame"
        }
    }
    C[7629] = {
        {
            id = 7563,
            name = "Rage of Blood"
        },
        {
            id = 7564,
            name = "Wildeyes"
        },
        {
            id = 7623,
            name = "Lord Banehollow"
        },
        {
            id = 7624,
            name = "Ulathek the Traitor"
        },
        {
            id = 7625,
            name = "Xorothian Stardust"
        }
    }
    C[7631] = {
        {
            id = 7563,
            name = "Rage of Blood"
        },
        {
            id = 7564,
            name = "Wildeyes"
        },
        {
            id = 7623,
            name = "Lord Banehollow"
        },
        {
            id = 7624,
            name = "Ulathek the Traitor"
        },
        {
            id = 7625,
            name = "Xorothian Stardust"
        },
        {
            id = 7626,
            name = "Bell of Dethmoora"
        },
        {
            id = 7627,
            name = "Wheel of the Black March"
        },
        {
            id = 7628,
            name = "Doomsday Candle"
        },
        {
            id = 7629,
            name = "Imp Delivery"
        },
        {
            id = 7630,
            name = "Arcanite"
        }
    }
    C[7643] = {
        {
            id = 7637,
            name = "Emphasis on Sacrifice"
        },
        {
            id = 7639,
            name = "To Show Due Judgment"
        },
        {
            id = 7640,
            name = "Exorcising Terrordale"
        },
        {
            id = 7641,
            name = "The Work of Grimand Elmore"
        },
        {
            id = 7642,
            name = "Collection of Goods"
        },
        {
            id = 7648,
            name = "Grimand's Finest Work"
        },
        {
            id = 7645,
            name = "Manna-Enriched Horse Feed"
        }
    }
    C[7647] = {
        {
            id = 7637,
            name = "Emphasis on Sacrifice"
        },
        {
            id = 7639,
            name = "To Show Due Judgment"
        },
        {
            id = 7640,
            name = "Exorcising Terrordale"
        },
        {
            id = 7641,
            name = "The Work of Grimand Elmore"
        },
        {
            id = 7642,
            name = "Collection of Goods"
        },
        {
            id = 7648,
            name = "Grimand's Finest Work"
        },
        {
            id = 7645,
            name = "Manna-Enriched Horse Feed"
        },
        {
            id = 7643,
            name = "Ancient Equine Spirit"
        },
        {
            id = 7644,
            name = "Blessed Arcanite Barding"
        },
        {
            id = 7646,
            name = "The Divination Scryer"
        }
    }
    C[7668] = {
        {
            id = 7667,
            name = "Material Assistance"
        }
    }
    C[8232] = {
        {
            id = 8153,
            name = "Courser Antlers"
        },
        {
            id = 8231,
            name = "Wavethrashing"
        }
    }
    C[8236] = {
        {
            id = 8234,
            name = "Sealed Azure Bag"
        },
        {
            id = 8235,
            name = "Encoded Fragments"
        }
    }
    C[8253] = {
        {
            id = 8251,
            name = "Magic Dust"
        },
        {
            id = 8252,
            name = "The Siren's Coral"
        }
    }
    C[8257] = {
        {
            id = 8255,
            name = "Of Coursers We Know"
        },
        {
            id = 8256,
            name = "The Ichor of Undeath"
        }
    }
    C[8413] = {
        {
            id = 8410,
            name = "Elemental Mastery"
        },
        {
            id = 8412,
            name = "Spirit Totem"
        }
    }
    C[8418] = {
        {
            id = 8414,
            name = "Dispelling Evil"
        },
        {
            id = 8416,
            name = "Inert Scourgestones"
        }
    }
    C[8422] = {
        {
            id = 8419,
            name = "An Imp's Request"
        },
        {
            id = 8420,
            name = "Hot and Itchy"
        },
        {
            id = 8421,
            name = "The Wrong Stuff"
        }
    }
    C[8425] = {
        {
            id = 8423,
            name = "Warrior Kinship"
        },
        {
            id = 8424,
            name = "War on the Shadowsworn"
        }
    }
    C[9053] = {
        {
            id = 9052,
            name = "Bloodpetal Poison"
        },
        {
            id = 9051,
            name = "Toxic Test"
        }
    }
end)()
;(function()
    local C = QuestData.QUEST_CHAINS
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
    D[65] = {
        level = 18,
        map = {
            detail = "Start The Defias Brotherhood here",
            label = "Gryan Stoutmantle — Sentinel Hill",
            mapID = 1436,
            x = 0.562,
            y = 0.476
        },
        objective = "Talk to Wiley the Black in Lakeshire.",
        pickup = "Gryan Stoutmantle, Sentinel Hill, Westfall",
        requires = 14,
        turnin = "Wiley the Black, Lakeshire, Redridge Mountains"
    }
    D[132] = {
        level = 18,
        map = {
            detail = "Wiley the Black: Lakeshire inn, Redridge Mountains",
            label = "Wiley the Black — Redridge Mountains",
            mapID = 1433,
            targetName = "Wiley the Black",
            x = 0.214,
            y = 0.454
        },
        objective = "Take Wiley's Note back to Gryan Stoutmantle in Westfall.",
        pickup = "Wiley the Black, Lakeshire, Redridge Mountains",
        requires = 14,
        turnin = "Gryan Stoutmantle, Sentinel Hill, Westfall"
    }
    D[135] = {
        level = 18,
        map = {
            detail = "Gryan Stoutmantle: Sentinel Hill, Westfall",
            label = "Gryan Stoutmantle — Westfall",
            mapID = 1436,
            targetName = "Gryan Stoutmantle",
            x = 0.563,
            y = 0.475
        },
        objective = "Take Wiley's Note to Master Mathias Shaw in Stormwind.",
        pickup = "Gryan Stoutmantle, Sentinel Hill, Westfall",
        requires = 14,
        turnin = "Master Mathias Shaw, Old Town, Stormwind"
    }
    D[141] = {
        level = 18,
        map = {
            detail = "Master Mathias Shaw: SI:7, Old Town, Stormwind",
            label = "Master Mathias Shaw — Stormwind",
            mapID = 1453,
            targetName = "Master Mathias Shaw",
            x = 0.783,
            y = 0.707
        },
        objective = "Take Shaw's Report to Gryan Stoutmantle in Westfall.",
        pickup = "Master Mathias Shaw, Old Town, Stormwind",
        requires = 14,
        turnin = "Gryan Stoutmantle, Sentinel Hill, Westfall"
    }
    D[142] = {
        level = 18,
        map = {
            detail = "Gryan Stoutmantle: Sentinel Hill, Westfall",
            label = "Gryan Stoutmantle — Westfall",
            mapID = 1436,
            targetName = "Gryan Stoutmantle",
            x = 0.563,
            y = 0.475
        },
        objective = "Track down the Defias Messenger in Westfall and bring his message to Gryan Stoutmantle.",
        pickup = "Gryan Stoutmantle, Sentinel Hill, Westfall",
        requires = 14,
        turnin = "Gryan Stoutmantle, Sentinel Hill, Westfall"
    }
    D[155] = {
        level = 18,
        map = {
            detail = "Defias Traitor: Sentinel Hill, Westfall",
            label = "Defias Traitor — Westfall",
            mapID = 1436,
            targetName = "Defias Traitor",
            x = 0.557,
            y = 0.475
        },
        objective = "Escort the Defias Traitor until he reveals the Defias hideout, then return to Gryan Stoutmantle.",
        pickup = "Defias Traitor, Sentinel Hill, Westfall",
        requires = 14,
        turnin = "Gryan Stoutmantle, Sentinel Hill, Westfall"
    }
    D[203] = {
        level = 33,
        map = {
            detail = "Sergeant Yohwa at the Rebel Camp, northern Stranglethorn Vale",
            label = "Sergeant Yohwa — Rebel Camp",
            mapID = 1434,
            targetName = "Sergeant Yohwa",
            x = 0.38,
            y = 0.034
        },
        objective = "Kill 15 Kurzen Jungle Fighters.",
        pickup = "Sergeant Yohwa, Rebel Camp, Stranglethorn Vale",
        requires = 30,
        turnin = "Sergeant Yohwa, Rebel Camp, Stranglethorn Vale"
    }
    D[204] = {
        level = 34,
        map = {
            detail = "Sergeant Yohwa at the Rebel Camp, northern Stranglethorn Vale",
            label = "Sergeant Yohwa — Rebel Camp",
            mapID = 1434,
            targetName = "Sergeant Yohwa",
            x = 0.38,
            y = 0.034
        },
        objective = "Bring 7 Jungle Remedies and 1 Venom Fern Extract to Sergeant Yohwa.",
        pickup = "Sergeant Yohwa, Rebel Camp, Stranglethorn Vale",
        requires = 30,
        turnin = "Sergeant Yohwa, Rebel Camp, Stranglethorn Vale"
    }
    D[205] = {
        level = 40,
        map = {
            detail = "Brother Nimetz at the Rebel Camp, northern Stranglethorn Vale",
            label = "Brother Nimetz — Rebel Camp",
            mapID = 1434,
            targetName = "Brother Nimetz",
            x = 0.378,
            y = 0.036
        },
        objective = "Bring 4 Skullsplitter Fetishes to Brother Nimetz.",
        pickup = "Brother Nimetz, Rebel Camp, Stranglethorn Vale",
        requires = 30,
        turnin = "Brother Nimetz, Rebel Camp, Stranglethorn Vale"
    }
    D[207] = {
        level = 38,
        map = {
            detail = "Brother Nimetz at the Rebel Camp, northern Stranglethorn Vale",
            label = "Brother Nimetz — Rebel Camp",
            mapID = 1434,
            targetName = "Brother Nimetz",
            x = 0.378,
            y = 0.036
        },
        objective = "Find the four troll tablets on the coast and in the Vile Reef, and bring back the First, Second, Third and Fourth Troll Legends.",
        pickup = "Brother Nimetz, Rebel Camp, Stranglethorn Vale",
        requires = 30,
        turnin = "Brother Nimetz, Rebel Camp, Stranglethorn Vale"
    }
    D[261] = {
        level = 39,
        map = {
            label = "Brother Anton — Desolace",
            mapID = 1443,
            targetName = "Brother Anton",
            x = 0.664,
            y = 0.078
        },
        objective = "Destroy 30 Undead Ravagers, then return to Brother Anton at Nijel's Point.",
        pickup = "Brother Anton, Desolace",
        requires = 34,
        turnin = "Brother Anton, Desolace"
    }
    D[275] = {
        level = 26,
        map = {
            detail = "Continue with Blisters on The Land here",
            label = "Rethiel the Greenwarden — Wetlands",
            mapID = 1437,
            x = 0.562,
            y = 0.406
        },
        objective = "Kill 12 Fen Creepers, then return to Rethiel the Greenwarden.",
        pickup = "Rethiel the Greenwarden, The Green Belt, Wetlands",
        requires = 20,
        turnin = "Rethiel the Greenwarden, The Green Belt, Wetlands"
    }
    D[276] = {
        level = 21,
        map = {
            detail = "Continue with Tramping Paws here",
            label = "Rethiel the Greenwarden — Wetlands",
            mapID = 1437,
            x = 0.562,
            y = 0.406
        },
        objective = "Kill 15 Mosshide Gnolls and 10 Mosshide Mongrels, then return to Rethiel the Greenwarden.",
        pickup = "Rethiel the Greenwarden, The Green Belt, Wetlands",
        requires = 20,
        turnin = "Rethiel the Greenwarden, The Green Belt, Wetlands"
    }
    D[277] = {
        level = 23,
        map = {
            detail = "Continue with Fire Taboo here",
            label = "Rethiel the Greenwarden — Wetlands",
            mapID = 1437,
            x = 0.562,
            y = 0.406
        },
        objective = "Bring Rethiel the Greenwarden 9 Crude Flints.",
        pickup = "Rethiel the Greenwarden, The Green Belt, Wetlands",
        requires = 20,
        turnin = "Rethiel the Greenwarden, The Green Belt, Wetlands"
    }
    D[303] = {
        level = 30,
        map = {
            detail = "Start The Dark Iron War here",
            label = "Motley Garmason — Dun Modr",
            mapID = 1437,
            x = 0.496,
            y = 0.182
        },
        objective = "Kill 10 Dark Iron Dwarves, 5 Dark Iron Tunnelers, 5 Dark Iron Saboteurs and 5 Dark Iron Demolitionists at Dun Modr.",
        pickup = "Motley Garmason, Dun Modr, Wetlands",
        requires = 25,
        turnin = "Motley Garmason, Dun Modr, Wetlands"
    }
    D[356] = {
        level = 11,
        map = {
            label = "Deathguard Linnea — Tirisfal Glades",
            mapID = 1420,
            targetName = "Deathguard Linnea",
            x = 0.655,
            y = 0.603
        },
        objective = "Kill 8 Bleeding Horrors and 8 Wandering Spirits, then report back to Linnea at her camp.",
        pickup = "Deathguard Linnea, camp south-east of Brill, Tirisfal Glades",
        requires = 6,
        turnin = "Deathguard Linnea, camp south-east of Brill, Tirisfal Glades"
    }
    D[373] = {
        level = 22,
        objective = "Take An Unsent Letter from Edwin VanCleef to Baros Alexston in Stormwind.",
        pickup = "Use An Unsent Letter, looted from Edwin VanCleef in The Deadmines",
        requires = 16,
        turnin = "Baros Alexston, City Hall, Cathedral Square, Stormwind"
    }
    D[389] = {
        level = 22,
        map = {
            detail = "Continue the chain with Bazil Thredd here",
            label = "Baros Alexston — Stormwind",
            mapID = 1453,
            x = 0.577,
            y = 0.479
        },
        objective = "Speak with Warden Thelwater outside The Stockade.",
        pickup = "Baros Alexston, City Hall, Cathedral Square, Stormwind",
        requires = 16,
        turnin = "Warden Thelwater, outside The Stockade, Stormwind"
    }
    D[447] = {
        level = 12,
        map = {
            label = "Apothecary Renferrel — The Sepulcher",
            mapID = 1421,
            targetName = "Apothecary Renferrel",
            x = 0.428,
            y = 0.409
        },
        objective = "Collect 6 Grizzled Bear Hearts and 6 samples of Skittering Blood and deliver them to Master Apothecary Faranell in the Undercity.",
        pickup = "Apothecary Renferrel, The Sepulcher, Silverpine Forest",
        requires = 9,
        turnin = "Master Apothecary Faranell, Undercity"
    }
    D[450] = {
        level = 15,
        map = {
            label = "Master Apothecary Faranell — Undercity",
            mapID = 1458,
            targetName = "Master Apothecary Faranell",
            x = 0.488,
            y = 0.693
        },
        objective = "Retrieve Apothecary Berard's journal from Pyrewood Village and take it to Apothecary Renferrel at the Sepulcher.",
        pickup = "Master Apothecary Faranell, Undercity",
        requires = 9,
        turnin = "Apothecary Renferrel, The Sepulcher, Silverpine Forest"
    }
    D[451] = {
        level = 18,
        map = {
            label = "Apothecary Renferrel — The Sepulcher",
            mapID = 1421,
            targetName = "Apothecary Renferrel",
            x = 0.428,
            y = 0.409
        },
        objective = "Bring 6 samples of Lake Creeper Moss, 6 samples of Lake Skulker Moss and a Hardened Tumor to Master Apothecary Faranell in the Undercity.",
        pickup = "Apothecary Renferrel, The Sepulcher, Silverpine Forest",
        requires = 9,
        turnin = "Master Apothecary Faranell, Undercity"
    }
    D[463] = {
        level = 21,
        map = {
            detail = "Start The Greenwarden here",
            label = "First Mate Fitzsimmons — Menethil Harbor",
            mapID = 1437,
            x = 0.108,
            y = 0.596
        },
        objective = "Find Rethiel the Greenwarden in the Wetlands.",
        pickup = "First Mate Fitzsimmons, Menethil Harbor, Wetlands",
        requires = 20,
        turnin = "Rethiel the Greenwarden, The Green Belt, Wetlands"
    }
    D[484] = {
        level = 22,
        map = {
            detail = "Start Young Crocolisk Skins here",
            label = "James Halloran — Menethil Harbor",
            mapID = 1437,
            x = 0.08,
            y = 0.55
        },
        objective = "Obtain 4 Young Crocolisk Skins for James Halloran in Menethil Harbor.",
        pickup = "James Halloran, Menethil Harbor, Wetlands",
        requires = 18,
        turnin = "James Halloran, Menethil Harbor, Wetlands"
    }
    D[544] = {
        level = 34,
        map = {
            detail = "Inside the building in Tarren Mill",
            label = "Magus Wordeen Voidglare — Tarren Mill",
            mapID = 1424,
            x = 0.615,
            y = 0.207
        },
        objective = "Find the four Forsaken traitors at the Lordamere Internment Camp, recover their Bloodstone artifacts, and return to Magus Wordeen Voidglare.",
        pickup = "Magus Wordeen Voidglare, Tarren Mill, Hillsbrad Foothills",
        requires = 30,
        turnin = "Magus Wordeen Voidglare, Tarren Mill, Hillsbrad Foothills"
    }
    D[545] = {
        level = 35,
        map = {
            detail = "Inside the building in Tarren Mill",
            label = "Magus Wordeen Voidglare — Tarren Mill",
            mapID = 1424,
            x = 0.615,
            y = 0.207
        },
        objective = "Kill 6 Dalaran Summoners and 12 Elemental Slaves, then return to Magus Wordeen Voidglare in Tarren Mill.",
        pickup = "Magus Wordeen Voidglare, Tarren Mill, Hillsbrad Foothills",
        requires = 30,
        turnin = "Magus Wordeen Voidglare, Tarren Mill, Hillsbrad Foothills"
    }
    D[629] = {
        level = 37,
        map = {
            detail = "Kin'weelay at Grom'gol Base Camp, Stranglethorn Vale",
            label = "Kin'weelay — Grom'gol Base Camp",
            mapID = 1434,
            targetName = "Kin'weelay",
            x = 0.323,
            y = 0.277
        },
        objective = "Bring a Tablet Shard to Kin'weelay at Grom'gol Base Camp.",
        pickup = "Kin'weelay, Grom'gol Base Camp, Stranglethorn Vale",
        requires = 30,
        turnin = "Kin'weelay, Grom'gol Base Camp, Stranglethorn Vale"
    }
    D[720] = {
        level = 35,
        map = {
            label = "Crumpled Map — Badlands",
            mapID = 1418,
            targetName = "Crumpled Map",
            x = 0.53,
            y = 0.341
        },
        objective = "Find Prospector Ryedol and let him know Hammertoe Grez is alive.",
        pickup = "Crumpled Map",
        requires = 35,
        turnin = "Prospector Ryedol, Badlands"
    }
    D[721] = {
        level = 35,
        map = {
            label = "Prospector Ryedol — Badlands",
            mapID = 1418,
            targetName = "Prospector Ryedol",
            x = 0.534,
            y = 0.432
        },
        objective = "Find Hammertoe Grez in Uldaman.",
        pickup = "Prospector Ryedol, Badlands",
        requires = 35,
        turnin = "Hammertoe Grez, Uldaman excavation (outside the instance)"
    }
    D[722] = {
        level = 40,
        map = {
            detail = "Hammertoe is in the outer excavation caves, before the instance portal",
            label = "Hammertoe Grez — Uldaman excavation (outside the instance)",
            mapID = 1418,
            x = 0.443,
            y = 0.12
        },
        objective = "Find Hammertoe's Amulet and return it to him in Uldaman.",
        pickup = "Hammertoe Grez, Uldaman excavation (outside the instance)",
        requires = 35,
        turnin = "Hammertoe Grez, Uldaman excavation (outside the instance)"
    }
    D[723] = {
        level = 40,
        objective = "Take Hammertoe's Amulet to Prospector Ryedol in the Badlands.",
        pickup = "Hammertoe Grez",
        requires = 35,
        turnin = "Prospector Ryedol, Badlands"
    }
    D[724] = {
        level = 40,
        map = {
            label = "Prospector Ryedol — Badlands",
            mapID = 1418,
            targetName = "Prospector Ryedol",
            x = 0.534,
            y = 0.432
        },
        objective = "Take Hammertoe's Amulet to Historian Karnik in Ironforge.",
        pickup = "Prospector Ryedol, Badlands",
        requires = 35,
        turnin = "Historian Karnik, Ironforge"
    }
    D[725] = {
        level = 40,
        map = {
            label = "Historian Karnik — Ironforge",
            mapID = 1455,
            targetName = "Historian Karnik",
            x = 0.764,
            y = 0.122
        },
        objective = "Find Advisor Belgrum and give him his note.",
        pickup = "Historian Karnik, Ironforge",
        requires = 35,
        turnin = "Advisor Belgrum, Ironforge"
    }
    D[726] = {
        level = 40,
        map = {
            label = "Advisor Belgrum — Ironforge",
            mapID = 1455,
            targetName = "Advisor Belgrum",
            x = 0.764,
            y = 0.108
        },
        objective = "Speak to Historian Karnik.",
        pickup = "Advisor Belgrum, Ironforge",
        requires = 35,
        turnin = "Historian Karnik, Ironforge"
    }
    D[738] = {
        level = 38,
        map = {
            label = "Prospector Ironband — Loch Modan",
            mapID = 1432,
            targetName = "Prospector Ironband",
            x = 0.658,
            y = 0.654
        },
        objective = "Find Agmond.",
        pickup = "Prospector Ironband, Loch Modan",
        requires = 30,
        turnin = "Battered Dwarven Skeleton"
    }
    D[739] = {
        level = 42,
        map = {
            detail = "Battered Dwarven Skeleton: Agmond's End, Badlands",
            label = "Battered Dwarven Skeleton — Badlands",
            mapID = 1418,
            targetName = "Battered Dwarven Skeleton",
            x = 0.509,
            y = 0.624
        },
        objective = "Slay Agmond's killer, Murdaloc. Slay 12 Stonevault Bonesnappers. Report to Prospector Ironband in Loch Modan.",
        pickup = "Battered Dwarven Skeleton",
        requires = 30,
        turnin = "Prospector Ironband, Loch Modan"
    }
    D[762] = {
        level = 44,
        map = {
            label = "Historian Karnik — Ironforge",
            mapID = 1455,
            targetName = "Historian Karnik",
            x = 0.764,
            y = 0.122
        },
        objective = "Kill Ambassador Infernus in Angor Fortress and bring proof of his death to Advisor Belgrum in Ironforge.",
        pickup = "Historian Karnik, Ironforge",
        requires = 35,
        turnin = "Advisor Belgrum, Ironforge"
    }
    D[865] = {
        level = 18,
        map = {
            detail = "Start Raptor Horns here",
            label = "Mebok Mizzyrix — Ratchet",
            mapID = 1413,
            x = 0.628,
            y = 0.367
        },
        objective = "Gather 5 Intact Raptor Horns from Sunscale Scytheclaws and bring them to Mebok Mizzyrix.",
        pickup = "Mebok Mizzyrix, Ratchet, The Barrens",
        requires = 13,
        turnin = "Mebok Mizzyrix, Ratchet, The Barrens"
    }
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
    D[870] = {
        level = 13,
        map = {
            detail = "Start The Forgotten Pools here",
            label = "Tonga Runetotem — The Crossroads",
            mapID = 1413,
            x = 0.52,
            y = 0.32
        },
        objective = "Explore the waters of the Forgotten Pools northwest of the Crossroads, then report back.",
        pickup = "Tonga Runetotem, The Crossroads",
        requires = 10,
        turnin = "Tonga Runetotem, The Crossroads"
    }
    D[877] = {
        level = 16,
        map = {
            detail = "Tonga Runetotem: The Crossroads, The Barrens",
            label = "Tonga Runetotem — The Barrens",
            mapID = 1413,
            targetName = "Tonga Runetotem",
            x = 0.523,
            y = 0.319
        },
        objective = "Take the Dried Seeds to the Stagnant Oasis and test them at the fissure, then return to Tonga.",
        pickup = "Tonga Runetotem, The Crossroads",
        requires = 10,
        turnin = "Tonga Runetotem, The Crossroads"
    }
    D[880] = {
        level = 16,
        map = {
            detail = "Tonga Runetotem: The Crossroads, The Barrens",
            label = "Tonga Runetotem — The Barrens",
            mapID = 1413,
            targetName = "Tonga Runetotem",
            x = 0.523,
            y = 0.319
        },
        objective = "Bring 8 Altered Snapjaw Shells to Tonga Runetotem at the Crossroads.",
        pickup = "Tonga Runetotem, The Crossroads",
        requires = 10,
        turnin = "Tonga Runetotem, The Crossroads"
    }
    D[1052] = {
        level = 40,
        map = {
            label = "Brother Anton — Desolace",
            mapID = 1443,
            targetName = "Brother Anton",
            x = 0.664,
            y = 0.078
        },
        objective = "Take Brother Anton's Letter of Commendation to Raleigh the Devout in Southshore.",
        pickup = "Brother Anton, Desolace",
        requires = 34,
        turnin = "Raleigh the Devout"
    }
    D[1100] = {
        level = 27,
        map = {
            detail = "Loot Lonebrow's Journal here",
            label = "Henrig Lonebrow — bottom of the Great Lift",
            mapID = 1441,
            x = 0.3,
            y = 0.24
        },
        objective = "Read Henrig Lonebrow's Journal and take it to Falfindel Waywarder in Thalanaar.",
        pickup = "Henrig Lonebrow's Journal beside his corpse at the bottom of the Great Lift",
        requires = 23,
        turnin = "Falfindel Waywarder, Thalanaar, Feralas"
    }
    D[1109] = {
        level = 33,
        map = {
            detail = "Start Going, Going, Guano! here",
            label = "Master Apothecary Faranell — Apothecarium",
            mapID = 1458,
            x = 0.48,
            y = 0.69
        },
        objective = "Bring 1 pile of Kraul Guano to Master Apothecary Faranell in the Undercity.",
        pickup = "Master Apothecary Faranell, Apothecarium, Undercity",
        requires = 30,
        turnin = "Master Apothecary Faranell, Apothecarium, Undercity"
    }
    D[1149] = {
        level = 26,
        map = {
            detail = "Dorn Plainstalker in Thousand Needles",
            label = "Dorn Plainstalker — Thousand Needles",
            mapID = 1441,
            x = 0.538,
            y = 0.414
        },
        objective = "If you have faith, leap from the planks overlooking Thousand Needles.",
        pickup = "Dorn Plainstalker, Thousand Needles",
        requires = 25,
        turnin = "Dorn Plainstalker, Thousand Needles"
    }
    D[1150] = {
        level = 30,
        map = {
            detail = "Dorn Plainstalker in Thousand Needles",
            label = "Dorn Plainstalker — Thousand Needles",
            mapID = 1441,
            x = 0.538,
            y = 0.414
        },
        objective = "Bring Grenka's Claw to Dorn Plainstalker in Thousand Needles.",
        pickup = "Dorn Plainstalker, Thousand Needles",
        requires = 25,
        turnin = "Dorn Plainstalker, Thousand Needles"
    }
    D[1151] = {
        level = 30,
        map = {
            detail = "Dorn Plainstalker in Thousand Needles",
            label = "Dorn Plainstalker — Thousand Needles",
            mapID = 1441,
            x = 0.538,
            y = 0.414
        },
        objective = "Bring Fragments of Rok'Alim to Dorn Plainstalker in Thousand Needles.",
        pickup = "Dorn Plainstalker, Thousand Needles",
        requires = 25,
        turnin = "Dorn Plainstalker, Thousand Needles"
    }
    D[1152] = {
        level = 30,
        map = {
            detail = "Dorn Plainstalker in Thousand Needles",
            label = "Dorn Plainstalker — Thousand Needles",
            mapID = 1441,
            x = 0.538,
            y = 0.414
        },
        objective = "Find Braug Dimspirit near the entrance to Talondeep Path in Stonetalon Mountains.",
        pickup = "Dorn Plainstalker, Thousand Needles",
        requires = 25,
        turnin = "Braug Dimspirit, Talondeep Path, Stonetalon Mountains"
    }
    D[1154] = {
        level = 30,
        map = {
            detail = "Near the entrance to Talondeep Path",
            label = "Braug Dimspirit — Stonetalon Mountains",
            mapID = 1442,
            x = 0.786,
            y = 0.454
        },
        objective = "Find the Legacy of the Aspects and return it to Braug Dimspirit near the entrance to Talondeep Path in Stonetalon Mountains.",
        pickup = "Braug Dimspirit, Talondeep Path, Stonetalon Mountains",
        requires = 25,
        turnin = "Braug Dimspirit, Talondeep Path, Stonetalon Mountains"
    }
    D[1159] = {
        level = 30,
        map = {
            detail = "Near the entrance to Talondeep Path",
            label = "Braug Dimspirit — Stonetalon Mountains",
            mapID = 1442,
            x = 0.786,
            y = 0.454
        },
        objective = "Find Parqual Fintallas in Undercity.",
        pickup = "Braug Dimspirit, Talondeep Path, Stonetalon Mountains",
        requires = 25,
        turnin = "Parqual Fintallas, Undercity"
    }
    D[1160] = {
        level = 36,
        map = {
            detail = "Parqual Fintallas in Undercity",
            label = "Parqual Fintallas — Undercity",
            mapID = 1458,
            x = 0.576,
            y = 0.652
        },
        objective = "Find The Beginnings of the Undead Threat and return it to Parqual Fintallas in Undercity.",
        pickup = "Parqual Fintallas, Undercity",
        requires = 25,
        turnin = "Parqual Fintallas, Undercity"
    }
    D[1424] = {
        level = 43,
        map = {
            label = "Fel'zerul — Swamp of Sorrows",
            mapID = 1435,
            targetName = "Fel'zerul",
            x = 0.48,
            y = 0.55
        },
        objective = "Fel'zerul in Stonard wants you to gather 10 Atal'ai Artifacts.",
        pickup = "Fel'zerul, Swamp of Sorrows",
        requires = 38,
        turnin = "Fel'zerul, Swamp of Sorrows"
    }
    D[1429] = {
        level = 44,
        map = {
            label = "Fel'zerul — Swamp of Sorrows",
            mapID = 1435,
            targetName = "Fel'zerul",
            x = 0.48,
            y = 0.55
        },
        objective = "Bring the Bundle of Atal'ai Artifacts to the Atal'ai Exile in the Hinterlands.",
        pickup = "Fel'zerul, Swamp of Sorrows",
        requires = 38,
        turnin = "Atal'ai Exile, The Hinterlands"
    }
    D[1444] = {
        level = 44,
        map = {
            label = "Atal'ai Exile — The Hinterlands",
            mapID = 1425,
            targetName = "Atal'ai Exile",
            x = 0.336,
            y = 0.752
        },
        objective = "Return to Fel'Zerul in Stonard.",
        pickup = "Atal'ai Exile, The Hinterlands",
        requires = 38,
        turnin = "Fel'zerul, Swamp of Sorrows"
    }
    D[1448] = {
        level = 43,
        map = {
            label = "Brohann Caskbelly — Stormwind",
            mapID = 1453,
            targetName = "Brohann Caskbelly",
            x = 0.668,
            y = 0.434
        },
        objective = "Brohann Caskbelly in Stormwind wants you to search for the Temple of Atal'Hakkar.",
        pickup = "Brohann Caskbelly, Stormwind",
        requires = 38,
        turnin = "Brohann Caskbelly, Stormwind"
    }
    D[1449] = {
        level = 43,
        map = {
            label = "Brohann Caskbelly — Stormwind",
            mapID = 1453,
            targetName = "Brohann Caskbelly",
            x = 0.668,
            y = 0.434
        },
        objective = "Speak with High Thane Falstad Wildhammer at Aerie Peak in the Hinterlands.",
        pickup = "Brohann Caskbelly, Stormwind",
        requires = 38,
        turnin = "Falstad Wildhammer, The Hinterlands"
    }
    D[1450] = {
        level = 43,
        map = {
            label = "Falstad Wildhammer — The Hinterlands",
            mapID = 1425,
            targetName = "Falstad Wildhammer",
            x = 0.118,
            y = 0.468
        },
        objective = "Speak with Gryphon Master Talonaxe inside the Aerie Peak Aviary.",
        pickup = "Falstad Wildhammer, The Hinterlands",
        requires = 38,
        turnin = "Gryphon Master Talonaxe, The Hinterlands"
    }
    D[1451] = {
        level = 43,
        map = {
            label = "Gryphon Master Talonaxe — The Hinterlands",
            mapID = 1425,
            targetName = "Gryphon Master Talonaxe",
            x = 0.098,
            y = 0.444
        },
        objective = "Seek out Rhapsody Shindigger in The Hinterlands.",
        pickup = "Gryphon Master Talonaxe, The Hinterlands",
        requires = 38,
        turnin = "Rhapsody Shindigger, The Hinterlands"
    }
    D[1452] = {
        level = 43,
        map = {
            label = "Rhapsody Shindigger — The Hinterlands",
            mapID = 1425,
            targetName = "Rhapsody Shindigger",
            x = 0.268,
            y = 0.484
        },
        objective = "Rhapsody Shindigger in The Hinterlands wants you to bring him 3 Roc Gizzards, 3 Groddoc Livers and 3 Ironfur Livers.",
        pickup = "Rhapsody Shindigger, The Hinterlands",
        requires = 38,
        turnin = "Rhapsody Shindigger, The Hinterlands"
    }
    D[1469] = {
        level = 43,
        map = {
            label = "Rhapsody Shindigger — The Hinterlands",
            mapID = 1425,
            targetName = "Rhapsody Shindigger",
            x = 0.268,
            y = 0.484
        },
        objective = "Bring the Atal'ai Tablet Fragment to Brohann Caskbelly in Stormwind.",
        pickup = "Rhapsody Shindigger, The Hinterlands",
        requires = 38,
        turnin = "Brohann Caskbelly, Stormwind"
    }
    D[1489] = {
        level = 16,
        map = {
            detail = "Tonga Runetotem: The Crossroads, The Barrens",
            label = "Tonga Runetotem — The Barrens",
            mapID = 1413,
            targetName = "Tonga Runetotem",
            x = 0.523,
            y = 0.319
        },
        objective = "Speak with Hamuul Runetotem on Elder Rise in Thunder Bluff.",
        pickup = "Tonga Runetotem, The Crossroads",
        requires = 10,
        turnin = "Hamuul Runetotem, Elder Rise, Thunder Bluff"
    }
    D[1490] = {
        level = 16,
        map = {
            detail = "Arch Druid Hamuul Runetotem: Elder Rise, Thunder Bluff",
            label = "Arch Druid Hamuul Runetotem — Thunder Bluff",
            mapID = 1456,
            targetName = "Arch Druid Hamuul Runetotem",
            x = 0.786,
            y = 0.286
        },
        objective = "Speak with Nara Wildmane in Thunder Bluff.",
        pickup = "Hamuul Runetotem, Elder Rise, Thunder Bluff",
        requires = 10,
        turnin = "Nara Wildmane, Thunder Bluff"
    }
    D[1651] = {
        level = 25,
        map = {
            detail = "Daphne Stilwell is in the far south of Westfall",
            label = "Daphne Stilwell — Westfall",
            mapID = 1436,
            x = 0.422,
            y = 0.886
        },
        objective = "Defend Daphne Stilwell from the Defias attack.",
        pickup = "Daphne Stilwell, Westfall",
        requires = 20,
        turnin = "Daphne Stilwell, Westfall"
    }
    D[1652] = {
        level = 25,
        map = {
            detail = "Daphne Stilwell: Stilwell farm, southern Westfall",
            label = "Daphne Stilwell — southern Westfall",
            mapID = 1436,
            targetName = "Daphne Stilwell",
            x = 0.417,
            y = 0.892
        },
        objective = "Speak to Duthorian Rall in Stormwind.",
        pickup = "Daphne Stilwell, Westfall",
        requires = 20,
        turnin = "Duthorian Rall, Cathedral Square, Stormwind"
    }
    D[1653] = {
        level = 21,
        map = {
            detail = "Duthorian Rall: Cathedral of Light, Stormwind",
            label = "Duthorian Rall — Stormwind",
            mapID = 1453,
            targetName = "Duthorian Rall",
            x = 0.505,
            y = 0.475
        },
        objective = "Speak to Jordan Stilwell in Ironforge.",
        pickup = "Duthorian Rall, Cathedral Square, Stormwind",
        requires = 20,
        turnin = "Jordan Stilwell, Gates of Ironforge, Dun Morogh"
    }
    D[1654] = {
        level = 22,
        map = {
            detail = "Jordan Stilwell stands outside the gates of Ironforge",
            label = "Jordan Stilwell — Gates of Ironforge",
            mapID = 1426,
            x = 0.526,
            y = 0.368
        },
        objective = "Using Jordan's Weapon Notes, find some Whitestone Oak Lumber, Bailor's Refined Ore Shipment, Jordan's Smithing Hammer, and a Kor Gem, and return them to Jordan Stilwell in Ironforge.",
        pickup = "Jordan Stilwell, Gates of Ironforge, Dun Morogh",
        requires = 20,
        turnin = "Jordan Stilwell, Gates of Ironforge, Dun Morogh"
    }
    D[1954] = {
        level = 40,
        map = {
            label = "Tabetha — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Tabetha",
            x = 0.46,
            y = 0.57
        },
        objective = "Bring an Infernal Orb to Tabetha in Dustwallow Marsh.",
        pickup = "Tabetha, Dustwallow Marsh",
        requires = 35,
        turnin = "Tabetha, Dustwallow Marsh"
    }
    D[1955] = {
        level = 40,
        map = {
            label = "Tabetha — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Tabetha",
            x = 0.46,
            y = 0.57
        },
        objective = "Kill the Demon of the Orb, then speak with Tabetha.",
        pickup = "Tabetha, Dustwallow Marsh",
        requires = 35,
        turnin = "Tabetha, Dustwallow Marsh"
    }
    D[2198] = {
        level = 41,
        objective = "Search for the original creator of the shattered necklace to learn of its potential value.",
        pickup = "Shattered Necklace (drops in Uldaman)",
        requires = 37,
        turnin = "Talvash del Kissel, Ironforge"
    }
    D[2199] = {
        level = 41,
        map = {
            label = "Talvash del Kissel — Ironforge",
            mapID = 1455,
            targetName = "Talvash del Kissel",
            x = 0.36,
            y = 0.04
        },
        objective = "Bring five silver bars to Talvash del Kissel in Ironforge.",
        pickup = "Talvash del Kissel, Ironforge",
        requires = 37,
        turnin = "Talvash del Kissel, Ironforge"
    }
    D[2200] = {
        level = 42,
        map = {
            label = "Talvash del Kissel — Ironforge",
            mapID = 1455,
            targetName = "Talvash del Kissel",
            x = 0.36,
            y = 0.04
        },
        objective = "Search for clues as to the current disposition of Talvash's necklace within Uldaman. The slain paladin he mentioned was the person who has it last.",
        pickup = "Talvash del Kissel, Ironforge",
        requires = 37,
        turnin = "Remains of a Paladin, Uldaman"
    }
    D[2201] = {
        level = 43,
        objective = "Find the ruby, sapphire, and topaz that are scattered throughout Uldaman. Once acquired, contact Talvash del Kissel remotely by using the Phial of Scrying he previously gave you.",
        pickup = "Remains of a Paladin, Uldaman",
        requires = 37,
        turnin = "Talvash del Kissel (Phial of Scrying)"
    }
    D[2258] = {
        level = 39,
        map = {
            label = "Jarkal Mossmeld — Badlands",
            mapID = 1418,
            targetName = "Jarkal Mossmeld",
            x = 0.024,
            y = 0.46
        },
        objective = "Bring 5 Buzzard Gizzards, 10 Crag Coyote Fangs, and 5 Rock Elemental Shards to Jarkal Mossmeld in Kargath, Badlands.",
        pickup = "Jarkal Mossmeld, Badlands",
        requires = 36,
        turnin = "Jarkal Mossmeld, Badlands"
    }
    D[2278] = {
        level = 47,
        objective = "Speak with stone watcher and learn what ancient lore it keeps. Once you have learned what lore it has to offer, activate the Discs of Norgannon.",
        pickup = "The Discs of Norgannon, Uldaman",
        requires = 40,
        turnin = "The Discs of Norgannon, Uldaman"
    }
    D[2283] = {
        level = 41,
        map = {
            label = "Dran Droffers — Orgrimmar",
            mapID = 1454,
            targetName = "Dran Droffers",
            x = 0.594,
            y = 0.368
        },
        objective = "Look for a valuable necklace within the Uldaman dig site and bring it back to Dran Droffers in Orgrimmar. The necklace may be damaged.",
        pickup = "Dran Droffers, Orgrimmar",
        requires = 37,
        turnin = "Dran Droffers, Orgrimmar"
    }
    D[2284] = {
        level = 41,
        map = {
            label = "Dran Droffers — Orgrimmar",
            mapID = 1454,
            targetName = "Dran Droffers",
            x = 0.594,
            y = 0.368
        },
        objective = "Find a clue as to the gems' whereabouts in the depths of Uldaman.",
        pickup = "Dran Droffers, Orgrimmar",
        requires = 37,
        turnin = "Remains of a Paladin, Uldaman"
    }
    D[2318] = {
        level = 42,
        objective = "Find someone who can translate the paladin's journal. The closest location that might have someone is Kargath, in the Badlands.",
        pickup = "Remains of a Paladin",
        requires = 37,
        turnin = "Jarkal Mossmeld, Badlands"
    }
    D[2338] = {
        level = 42,
        map = {
            label = "Jarkal Mossmeld — Badlands",
            mapID = 1418,
            targetName = "Jarkal Mossmeld",
            x = 0.024,
            y = 0.46
        },
        objective = "Let Jarkal borrow the necklace. In exchange, he will translate the journal for you.",
        pickup = "Jarkal Mossmeld, Badlands",
        requires = 37,
        turnin = "Jarkal Mossmeld, Badlands"
    }
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
    D[2500] = {
        level = 39,
        map = {
            label = "Ghak Healtouch — Loch Modan",
            mapID = 1432,
            targetName = "Ghak Healtouch",
            x = 0.37,
            y = 0.492
        },
        objective = "Acquire the reagents Ghak Healtouch needs from the Badlands, then return to him in Thelsamar.",
        pickup = "Ghak Healtouch, Loch Modan",
        requires = 36,
        turnin = "Ghak Healtouch, Loch Modan"
    }
    D[2841] = {
        level = 35,
        map = {
            detail = "Accept Rig Wars here",
            label = "Nogg — Valley of Honor, Orgrimmar",
            mapID = 1454,
            x = 0.76,
            y = 0.25
        },
        objective = "Accept Rig Wars from Nogg. You do not need to complete it before continuing to Chief Engineer Scooty.",
        pickup = "Nogg, Valley of Honor, Orgrimmar",
        requires = 25,
        turnin = "Nogg, Orgrimmar"
    }
    D[2842] = {
        level = 35,
        map = {
            detail = "Start Chief Engineer Scooty here",
            label = "Sovik — Valley of Honor, Orgrimmar",
            mapID = 1454,
            x = 0.756,
            y = 0.252
        },
        objective = "Speak with Scooty in Booty Bay.",
        pickup = "Sovik, Valley of Honor, Orgrimmar",
        requires = 20,
        turnin = "Scooty, Booty Bay, Stranglethorn Vale"
    }
    D[2926] = {
        level = 27,
        map = {
            detail = "Start Gnogaine here",
            label = "Ozzie Togglevolt — Kharanos",
            mapID = 1426,
            x = 0.45,
            y = 0.49
        },
        objective = "Use the Empty Leaden Collection Phial on a living Irradiated Invader or Irradiated Pillager, then return the full phial to Ozzie Togglevolt.",
        pickup = "Ozzie Togglevolt, Kharanos, Dun Morogh",
        requires = 20,
        turnin = "Ozzie Togglevolt, Kharanos, Dun Morogh"
    }
    D[2933] = {
        level = 43,
        map = {
            label = "Venom Bottles — The Hinterlands",
            mapID = 1425,
            targetName = "Venom Bottle",
            x = 0.23,
            y = 0.578
        },
        objective = "Bring a Venom Bottle to an apothecary in Tarren Mill.",
        pickup = "Venom Bottle",
        requires = 40,
        turnin = "Apothecary Lydon, Hillsbrad Foothills"
    }
    D[2934] = {
        level = 45,
        map = {
            label = "Apothecary Lydon — Hillsbrad Foothills",
            mapID = 1424,
            targetName = "Apothecary Lydon",
            x = 0.614,
            y = 0.192
        },
        objective = "Bring an Undamaged Venom Sac to Apothecary Lydon in Tarren Mill.",
        pickup = "Apothecary Lydon, Hillsbrad Foothills",
        requires = 40,
        turnin = "Apothecary Lydon, Hillsbrad Foothills"
    }
    D[2935] = {
        level = 45,
        map = {
            label = "Apothecary Lydon — Hillsbrad Foothills",
            mapID = 1424,
            targetName = "Apothecary Lydon",
            x = 0.614,
            y = 0.192
        },
        objective = "Speak with Master Gadrin in Sen'jin Village.",
        pickup = "Apothecary Lydon, Hillsbrad Foothills",
        requires = 40,
        turnin = "Master Gadrin"
    }
    D[2945] = {
        level = 34,
        objective = "Find a way to remove the grime from the Grime-Encrusted Ring by using the Sparklematic 5200.",
        pickup = "Grime-Encrusted Ring, dropped by Dark Iron dwarves in Gnomeregan",
        requires = 28,
        turnin = "The Sparklematic 5200, inside Gnomeregan"
    }
    D[2947] = {
        level = 34,
        objective = "Take the Brilliant Gold Ring to Talvash del Kissel in Ironforge.",
        pickup = "The Sparklematic 5200, inside Gnomeregan",
        requires = 28,
        turnin = "Talvash del Kissel, Mystic Ward, Ironforge"
    }
    D[2949] = {
        level = 34,
        objective = "Take the Brilliant Gold Ring to Nogg in Orgrimmar.",
        pickup = "The Sparklematic 5200, inside Gnomeregan",
        requires = 28,
        turnin = "Nogg, Valley of Honor, Orgrimmar"
    }
    D[2988] = {
        level = 45,
        map = {
            label = "Gryphon Master Talonaxe — The Hinterlands",
            mapID = 1425,
            targetName = "Gryphon Master Talonaxe",
            x = 0.098,
            y = 0.444
        },
        objective = "Check the cages at the two Witherbark villages, then return to Gryphon Master Talonaxe.",
        pickup = "Gryphon Master Talonaxe, The Hinterlands",
        requires = 40,
        turnin = "Gryphon Master Talonaxe, The Hinterlands"
    }
    D[2989] = {
        level = 48,
        map = {
            label = "Gryphon Master Talonaxe — The Hinterlands",
            mapID = 1425,
            targetName = "Gryphon Master Talonaxe",
            x = 0.098,
            y = 0.444
        },
        objective = "Check the top of the Altar of Zul, then return to Gryphon Master Talonaxe.",
        pickup = "Gryphon Master Talonaxe, The Hinterlands",
        requires = 40,
        turnin = "Gryphon Master Talonaxe, The Hinterlands"
    }
    D[2990] = {
        level = 47,
        map = {
            label = "Gryphon Master Talonaxe — The Hinterlands",
            mapID = 1425,
            targetName = "Gryphon Master Talonaxe",
            x = 0.098,
            y = 0.444
        },
        objective = "Bring Sharpbeak's Feather to Thadius Grimshade in the Blasted Lands.",
        pickup = "Gryphon Master Talonaxe, The Hinterlands",
        requires = 40,
        turnin = "Thadius Grimshade"
    }
    D[3444] = {
        level = 51,
        map = {
            label = "Marvon Rivetseeker — Tanaris",
            mapID = 1446,
            targetName = "Marvon Rivetseeker",
            x = 0.526,
            y = 0.458
        },
        objective = "Retrieve the Stone Circle from Marvon Rivetseeker's workshop in Ratchet.",
        pickup = "Marvon Rivetseeker, Tanaris",
        requires = 46,
        turnin = "Marvon Rivetseeker, Tanaris"
    }
    D[3520] = {
        level = 44,
        map = {
            label = "Yeh'kinya — Tanaris",
            mapID = 1446,
            targetName = "Yeh'kinya",
            x = 0.67,
            y = 0.224
        },
        objective = "Capture the spirits of 3 screechers in Feralas, then return to Yeh'kinya in Steamwheedle Port.",
        pickup = "Yeh'kinya, Tanaris",
        requires = 40,
        turnin = "Yeh'kinya, Tanaris"
    }
    D[3523] = {
        level = 37,
        objective = "If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him.",
        pickup = "Belnistrasz, Razorfen Downs",
        requires = 32,
        turnin = "Belnistrasz, Razorfen Downs"
    }
    D[3527] = {
        level = 47,
        map = {
            label = "Yeh'kinya — Tanaris",
            mapID = 1446,
            targetName = "Yeh'kinya",
            x = 0.67,
            y = 0.224
        },
        objective = "Bring the First and Second Mosh'aru Tablets to Yeh'kinya in Tanaris.",
        pickup = "Yeh'kinya, Steamwheedle Port, Tanaris",
        requires = 40,
        turnin = "Yeh'kinya, Steamwheedle Port, Tanaris"
    }
    D[3528] = {
        level = 53,
        map = {
            label = "Yeh'kinya — Tanaris",
            mapID = 1446,
            targetName = "Yeh'kinya",
            x = 0.67,
            y = 0.224
        },
        objective = "Bring the Filled Egg of Hakkar to Yeh'kinya in Tanaris.",
        pickup = "Yeh'kinya, Steamwheedle Port, Tanaris",
        requires = 40,
        turnin = "Yeh'kinya, Steamwheedle Port, Tanaris"
    }
    D[3701] = {
        level = 54,
        map = {
            label = "Royal Historian Archesonus — Ironforge",
            mapID = 1455,
            targetName = "Royal Historian Archesonus",
            x = 0.384,
            y = 0.554
        },
        objective = "Venture to the Ruins of Thaurissan in the Burning Steppes and recover information from the Thaurissan Relics. Return to Royal Historian Archesonus when you have recovered the information.",
        pickup = "Royal Historian Archesonus, Ironforge",
        requires = 50,
        turnin = "Royal Historian Archesonus, Ironforge"
    }
    D[3702] = {
        level = 54,
        map = {
            label = "Royal Historian Archesonus — Ironforge",
            mapID = 1455,
            targetName = "Royal Historian Archesonus",
            x = 0.384,
            y = 0.554
        },
        objective = "Listen to Royal Historian Archesonus recant the history of Thaurissan.",
        pickup = "Royal Historian Archesonus, Ironforge",
        requires = 50,
        turnin = "Royal Historian Archesonus, Ironforge"
    }
    D[3801] = {
        level = 52,
        objective = "Speak with Franclorn Forgewright if you are interested in obtaining a key to the city major.",
        pickup = "Franclorn Forgewright, Blackrock Mountain",
        requires = 48,
        turnin = "Franclorn Forgewright, Blackrock Mountain"
    }
    D[3906] = {
        level = 52,
        map = {
            label = "Thunderheart — Badlands",
            mapID = 1418,
            targetName = "Thunderheart",
            x = 0.034,
            y = 0.482
        },
        objective = "Travel to the quarry in Blackrock Mountain and slay Overmaster Pyron. Return to Thunderheart when you have completed this assignment.",
        pickup = "Thunderheart, Badlands",
        requires = 48,
        turnin = "Thunderheart, Badlands"
    }
    D[3981] = {
        level = 52,
        map = {
            label = "Galamav the Marksman — Badlands",
            mapID = 1418,
            targetName = "Galamav the Marksman",
            x = 0.058,
            y = 0.474
        },
        objective = "Find Commander Gor'shak in Blackrock Depths. You recall that the crudely drawn picture of the orc included bars drawn over the portrait. Perhaps you should search for a prison of some sort.",
        pickup = "Galamav the Marksman, Badlands",
        requires = 48,
        turnin = "Commander Gor'shak"
    }
    D[3982] = {
        level = 54,
        objective = "Defend Gor'shak.",
        pickup = "Commander Gor'shak, Blackrock Depths",
        requires = 48,
        turnin = "Commander Gor'shak, Blackrock Depths"
    }
    D[4001] = {
        level = 54,
        objective = "Speak with Kharan Mighthammer and gather information about Princess Moira Bronzebeard's kidnapping. Take that information to Thrall in Orgrimmar. You recall Gor'shak mentioning that Kharan is being held in a cell nearby.",
        pickup = "Commander Gor'shak",
        requires = 48,
        turnin = "Thrall, Orgrimmar"
    }
    D[4002] = {
        level = 54,
        map = {
            label = "Thrall — Orgrimmar",
            mapID = 1454,
            targetName = "Thrall",
            x = 0.32,
            y = 0.378
        },
        objective = "Speak with Thrall if you are prepared to take on the mission he has planned.",
        pickup = "Thrall, Orgrimmar",
        requires = 48,
        turnin = "Thrall, Orgrimmar"
    }
    D[4061] = {
        level = 54,
        map = {
            label = "Hierophant Theodora Mulvadania — Badlands",
            mapID = 1418,
            targetName = "Hierophant Theodora Mulvadania",
            x = 0.03,
            y = 0.478
        },
        objective = "Venture to the Burning Steppes and recover 10 Fractured Elemental Shards for Hierophant Theodora Mulvadania. You recall Theodora mentioning the golems and elementals of that region as being a source for these shards.",
        pickup = "Hierophant Theodora Mulvadania, Badlands",
        requires = 52,
        turnin = "Hierophant Theodora Mulvadania, Badlands"
    }
    D[4062] = {
        level = 54,
        map = {
            label = "Hierophant Theodora Mulvadania — Badlands",
            mapID = 1418,
            targetName = "Hierophant Theodora Mulvadania",
            x = 0.03,
            y = 0.478
        },
        objective = "Take the Elemental Shard Sample to Lotwil Veriatus. You recall Theodora saying that Lotwil was stationed in a camp to the east.",
        pickup = "Hierophant Theodora Mulvadania, Badlands",
        requires = 52,
        turnin = "Lotwil Veriatus"
    }
    D[4081] = {
        level = 52,
        map = {
            label = "WANTED poster — Kargath, Badlands",
            mapID = 1418,
            targetName = "WANTED",
            x = 0.038,
            y = 0.475
        },
        objective = "Venture to Blackrock Depths and destroy the vile aggressors! Warlord Goretooth wants you to kill 15 Anvilrage Guardsmen, 10 Anvilrage Wardens and 5 Anvilrage Footmen. Return to him once your task is complete.",
        pickup = "Wanted poster, Kargath, Badlands",
        requires = 48,
        turnin = "Warlord Goretooth, Kargath, Badlands"
    }
    D[4082] = {
        level = 54,
        map = {
            label = "KILL ON SIGHT poster — Kargath, Badlands",
            mapID = 1418,
            targetName = "KILL ON SIGHT",
            x = 0.04,
            y = 0.468
        },
        objective = "Venture to Blackrock Depths and destroy the vile aggressors! Warlord Goretooth wants you to kill 10 Anvilrage Medics, 10 Anvilrage Soldiers and 10 Anvilrage Officers. Return to him once your task is complete.",
        pickup = "Wanted poster, Kargath, Badlands",
        requires = 50,
        turnin = "Warlord Goretooth, Kargath, Badlands"
    }
    D[4121] = {
        level = 58,
        map = {
            label = "Grark Lorkrub — Burning Steppes",
            mapID = 1428,
            targetName = "Grark Lorkrub",
            x = 0.4,
            y = 0.346
        },
        objective = "Escort your prisoner, Grark Lorkrub, through Burning Steppes and through Blackrock Mountain to the Searing Gorge. You recall Lexlort mentioning that he would have his men waiting on the other side to take Grark into custody. You will also be required to hand over your Thorium Shackles to Lexlort.",
        pickup = "Grark Lorkrub, Burning Steppes",
        requires = 52,
        turnin = "Lexlort, Badlands"
    }
    D[4122] = {
        level = 58,
        map = {
            label = "Lexlort — Badlands",
            mapID = 1418,
            targetName = "Lexlort",
            x = 0.058,
            y = 0.474
        },
        objective = "Travel to the Burning Steppes and find Grark Lorkrub. You recall Lexlort mentioning that he was last seen in a massive Blackrock fortress. When you find Grark Lorkrub, use the Thorium Shackles to bind him and then lead him back through Blackrock Mountain to the Searing Gorge. Lexlort will have his men waiting on the other side to take Grark into custody.",
        pickup = "Lexlort, Badlands",
        requires = 52,
        turnin = "Grark Lorkrub, Burning Steppes"
    }
    D[4141] = {
        level = 52,
        map = {
            label = "Muigin — Un'Goro Crater",
            mapID = 1449,
            targetName = "Muigin",
            x = 0.43,
            y = 0.094
        },
        objective = "Collect 15 Bloodpetals and return to Muigin.",
        pickup = "Muigin, Un'Goro Crater",
        requires = 47,
        turnin = "Muigin, Un'Goro Crater"
    }
    D[4142] = {
        level = 52,
        map = {
            label = "Muigin — Un'Goro Crater",
            mapID = 1449,
            targetName = "Muigin",
            x = 0.43,
            y = 0.094
        },
        objective = "Take a Bloodpetal to Gregan Brewspewer in Feralas.",
        pickup = "Muigin, Un'Goro Crater",
        requires = 47,
        turnin = "Gregan Brewspewer, Feralas"
    }
    D[4145] = {
        level = 52,
        map = {
            label = "Larion — Un'Goro Crater",
            mapID = 1449,
            targetName = "Larion",
            x = 0.454,
            y = 0.086
        },
        objective = "Hunt 5 Bloodpetal Lashers, 5 Bloodpetal Threshers, 5 Bloodpetal Flayers and 5 Bloodpetal Trappers for Larion at Marshal's Refuge.",
        pickup = "Larion, Un'Goro Crater",
        requires = 47,
        turnin = "Larion, Un'Goro Crater"
    }
    D[4147] = {
        level = 52,
        map = {
            label = "Larion — Un'Goro Crater",
            mapID = 1449,
            targetName = "Larion",
            x = 0.454,
            y = 0.086
        },
        objective = "Travel to Marvon Rivetseeker's workshop in Ratchet.",
        pickup = "Larion, Un'Goro Crater",
        requires = 47,
        turnin = "Liv Rizzlefix, The Barrens"
    }
    D[4182] = {
        level = 54,
        map = {
            label = "Helendis Riverhorn — Burning Steppes",
            mapID = 1428,
            targetName = "Helendis Riverhorn",
            x = 0.854,
            y = 0.688
        },
        objective = "Slay 15 Black Broodlings, 10 Black Dragonspawn, 4 Black Wyrmkin and 1 Black Drake. Return to Helendis Riverhorn when the task is complete.",
        pickup = "Helendis Riverhorn, Burning Steppes",
        requires = 48,
        turnin = "Helendis Riverhorn, Burning Steppes"
    }
    D[4183] = {
        level = 54,
        map = {
            label = "Helendis Riverhorn — Burning Steppes",
            mapID = 1428,
            targetName = "Helendis Riverhorn",
            x = 0.854,
            y = 0.688
        },
        objective = "Travel to Lakeshire and deliver Helendis Riverhorn's Letter to Magistrate Solomon.",
        pickup = "Helendis Riverhorn, Burning Steppes",
        requires = 48,
        turnin = "Magistrate Solomon, Redridge Mountains"
    }
    D[4184] = {
        level = 54,
        map = {
            label = "Magistrate Solomon — Redridge Mountains",
            mapID = 1433,
            targetName = "Magistrate Solomon",
            x = 0.298,
            y = 0.446
        },
        objective = "Travel to Stormwind and deliver Solomon's Plea to Highlord Bolvar Fordragon. Bolvar resides in Stormwind Keep.",
        pickup = "Magistrate Solomon, Redridge Mountains",
        requires = 48,
        turnin = "Highlord Bolvar Fordragon, Stormwind"
    }
    D[4185] = {
        level = 54,
        map = {
            label = "Highlord Bolvar Fordragon — Stormwind",
            mapID = 1453,
            targetName = "Highlord Bolvar Fordragon",
            x = 0.774,
            y = 0.188
        },
        objective = "Speak with Highlord Bolvar Fordragon after speaking with Lady Katrana Prestor.",
        pickup = "Highlord Bolvar Fordragon, Stormwind",
        requires = 48,
        turnin = "Highlord Bolvar Fordragon, Stormwind"
    }
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
    D[4186] = {
        level = 54,
        map = {
            label = "Highlord Bolvar Fordragon — Stormwind",
            mapID = 1453,
            targetName = "Highlord Bolvar Fordragon",
            x = 0.774,
            y = 0.188
        },
        objective = "Take Bolvar's Decree to Magistrate Solomon in Lakeshire.",
        pickup = "Highlord Bolvar Fordragon, Stormwind",
        requires = 48,
        turnin = "Magistrate Solomon, Redridge Mountains"
    }
    D[4223] = {
        level = 54,
        map = {
            label = "Magistrate Solomon — Redridge Mountains",
            mapID = 1433,
            targetName = "Magistrate Solomon",
            x = 0.298,
            y = 0.446
        },
        objective = "Speak with Marshal Maxwell in the Burning Steppes.",
        pickup = "Magistrate Solomon, Redridge Mountains",
        requires = 48,
        turnin = "Marshal Maxwell, Burning Steppes"
    }
    D[4224] = {
        level = 54,
        map = {
            label = "Marshal Maxwell — Burning Steppes",
            mapID = 1428,
            targetName = "Marshal Maxwell",
            x = 0.846,
            y = 0.688
        },
        objective = "Speak with Ragged John to learn of Marshal Windsor's fate and return to Marshal Maxwell when you have completed this task. You recall Marshal Maxwell telling you to search for him in a cave to the north.",
        pickup = "Marshal Maxwell, Burning Steppes",
        requires = 48,
        turnin = "Marshal Maxwell, Burning Steppes"
    }
    D[4241] = {
        level = 54,
        map = {
            label = "Marshal Maxwell — Burning Steppes",
            mapID = 1428,
            targetName = "Marshal Maxwell",
            x = 0.846,
            y = 0.688
        },
        objective = "Travel to Blackrock Mountain in the northwest and enter Blackrock Depths. Find out what became of Marshal Windsor. You recall Ragged John talking about Windsor being dragged off to a prison.",
        pickup = "Marshal Maxwell, Burning Steppes",
        requires = 48,
        turnin = "Marshal Windsor"
    }
    D[4242] = {
        level = 54,
        objective = "Give Marshal Maxwell the bad news.",
        pickup = "Marshal Windsor",
        requires = 48,
        turnin = "Marshal Maxwell, Burning Steppes"
    }
    D[4262] = {
        level = 52,
        map = {
            label = "Jalinda Sprig — Burning Steppes",
            mapID = 1428,
            targetName = "Jalinda Sprig",
            x = 0.854,
            y = 0.7
        },
        objective = "Slay Overmaster Pyron and return to Jalinda Sprig. You recall Jalinda talking about Pyron guarding the quarry. Perhaps you should search there?",
        pickup = "Jalinda Sprig, Burning Steppes",
        requires = 48,
        turnin = "Jalinda Sprig, Burning Steppes"
    }
    D[4264] = {
        level = 58,
        objective = "You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all.",
        pickup = "A Crumpled Up Note (drops from Dark Iron dwarves)",
        requires = 50,
        turnin = "Marshal Windsor"
    }
    D[4282] = {
        level = 58,
        objective = "Return Marshal Windsor's Lost Information. Marshal Windsor believes that the information is being held by Golem Lord Argelmach and General Angerforge.",
        pickup = "Marshal Windsor",
        requires = 50,
        turnin = "Marshal Windsor"
    }
    D[4322] = {
        level = 58,
        objective = "Help Marshal Windsor get his gear back and free his friends. Return to Marshal Maxwell if you succeed.",
        pickup = "Marshal Windsor, Blackrock Depths",
        requires = 50,
        turnin = "Marshal Maxwell, Morgan's Vigil, Burning Steppes"
    }
    D[4341] = {
        level = 59,
        map = {
            label = "King Magni Bronzebeard — Ironforge",
            mapID = 1455,
            targetName = "King Magni Bronzebeard",
            x = 0.394,
            y = 0.558
        },
        objective = "Travel to Blackrock Depths and find Kharan Mighthammer. The King mentioned that Kharan was being held prisoner there - perhaps you should try looking for a prison.",
        pickup = "King Magni Bronzebeard, Ironforge",
        requires = 50,
        turnin = "Kharan Mighthammer"
    }
    D[4342] = {
        level = 59,
        objective = "Listen as Kharan Mighthammer tells his story.",
        pickup = "Kharan Mighthammer",
        requires = 50,
        turnin = "Kharan Mighthammer"
    }
    D[4361] = {
        level = 59,
        objective = "Return to Ironforge and deliver the bad news to King Magni Bronzebeard.",
        pickup = "Kharan Mighthammer",
        requires = 50,
        turnin = "King Magni Bronzebeard, Ironforge"
    }
    D[4726] = {
        level = 52,
        map = {
            label = "Tinkee Steamboil — Burning Steppes",
            mapID = 1428,
            targetName = "Tinkee Steamboil",
            x = 0.652,
            y = 0.238
        },
        objective = "Bring 8 Broodling Essence and the Draco-Incarcinatrix 900 to Tinkee Steamboil at the Flame Crest in the Burning Steppes.",
        pickup = "Tinkee Steamboil, Burning Steppes",
        requires = 50,
        turnin = "Tinkee Steamboil, Burning Steppes"
    }
    D[4734] = {
        level = 60,
        map = {
            label = "Tinkee Steamboil — Burning Steppes",
            mapID = 1428,
            targetName = "Tinkee Steamboil",
            x = 0.652,
            y = 0.238
        },
        objective = "Use the Eggscilloscope Prototype on an egg in the Rookery.",
        pickup = "Tinkee Steamboil, Burning Steppes",
        requires = 57,
        turnin = "Tinkee Steamboil, Burning Steppes"
    }
    D[4735] = {
        level = 60,
        map = {
            label = "Tinkee Steamboil — Burning Steppes",
            mapID = 1428,
            targetName = "Tinkee Steamboil",
            x = 0.652,
            y = 0.238
        },
        objective = "Bring 8 Collected Dragon Eggs and the Collectronic Module to Tinkee Steamboil at Flame Crest in the Burning Steppes.",
        pickup = "Tinkee Steamboil, Flame Crest, Burning Steppes",
        requires = 57,
        turnin = "Tinkee Steamboil, Flame Crest, Burning Steppes"
    }
    D[4742] = {
        level = 60,
        objective = "Find the three gemstones of command: the Gemstone of Smolderthorn, Gemstone of Spirestone and Gemstone of Bloodaxe. Return them, along with the Unadorned Seal of Ascension, to Vaelan. The generals are War Master Voone of the Smolderthorn, Highlord Omokk of the Spirestone and Overlord Wyrmthalak of the Bloodaxe.",
        pickup = "Vaelan (Scarshield Infiltrator), Lower Blackrock Spire",
        requires = 57,
        turnin = "Vaelan (Scarshield Infiltrator), Lower Blackrock Spire"
    }
    D[4787] = {
        level = 50,
        map = {
            label = "Yeh'kinya — Tanaris",
            mapID = 1446,
            targetName = "Yeh'kinya",
            x = 0.67,
            y = 0.224
        },
        objective = "Bring the Ancient Egg to Yeh'kinya in Tanaris.",
        pickup = "Yeh'kinya, Tanaris",
        requires = 40,
        turnin = "Yeh'kinya, Tanaris"
    }
    D[4808] = {
        level = 54,
        map = {
            label = "Tinkee Steamboil — Burning Steppes",
            mapID = 1428,
            targetName = "Tinkee Steamboil",
            x = 0.652,
            y = 0.238
        },
        objective = "Give Tinkee's Letter to Felnok Steelspring.",
        pickup = "Tinkee Steamboil, Burning Steppes",
        requires = 50,
        turnin = "Felnok Steelspring, Winterspring"
    }
    D[4809] = {
        level = 54,
        map = {
            label = "Felnok Steelspring — Winterspring",
            mapID = 1452,
            targetName = "Felnok Steelspring",
            x = 0.614,
            y = 0.384
        },
        objective = "Bring 8 Uncracked Chillwind Horns to Felnok Steelspring.",
        pickup = "Felnok Steelspring, Winterspring",
        requires = 50,
        turnin = "Felnok Steelspring, Winterspring"
    }
    D[4810] = {
        level = 54,
        map = {
            label = "Felnok Steelspring — Winterspring",
            mapID = 1452,
            targetName = "Felnok Steelspring",
            x = 0.614,
            y = 0.384
        },
        objective = "Bring Felnok's Package to Tinkee Steamboil in the Burning Steppes.",
        pickup = "Felnok Steelspring, Winterspring",
        requires = 50,
        turnin = "Tinkee Steamboil, Burning Steppes"
    }
    D[4903] = {
        level = 60,
        map = {
            label = "Warlord Goretooth — Badlands",
            mapID = 1418,
            targetName = "Warlord Goretooth",
            x = 0.03,
            y = 0.476
        },
        objective = "Slay Highlord Omokk, War Master Voone, and Overlord Wyrmthalak. Recover Important Blackrock Documents. Return to Warlord Goretooth in Kargath when the mission has been accomplished.",
        pickup = "Warlord Goretooth, Kargath, Badlands",
        requires = 55,
        turnin = "Warlord Goretooth, Kargath, Badlands"
    }
    D[4907] = {
        level = 60,
        map = {
            label = "Felnok Steelspring — Winterspring",
            mapID = 1452,
            targetName = "Felnok Steelspring",
            x = 0.614,
            y = 0.384
        },
        objective = "Speak with Tinkee Steamboil.",
        pickup = "Felnok Steelspring, Winterspring",
        requires = 57,
        turnin = "Tinkee Steamboil, Burning Steppes"
    }
    D[4941] = {
        level = 60,
        map = {
            label = "Warlord Goretooth — Badlands",
            mapID = 1418,
            targetName = "Warlord Goretooth",
            x = 0.03,
            y = 0.476
        },
        objective = "Speak with Eitrigg in Orgrimmar. When you have discussed matters with Eitrigg, seek council from Thrall. You recall having seen Eitrigg in Thrall's chamber.",
        pickup = "Warlord Goretooth, Badlands",
        requires = 55,
        turnin = "Thrall, Orgrimmar"
    }
    D[4974] = {
        level = 60,
        map = {
            label = "Thrall — Orgrimmar",
            mapID = 1454,
            targetName = "Thrall",
            x = 0.32,
            y = 0.378
        },
        objective = "Travel to Blackrock Spire and slay Warchief Rend Blackhand. Take his head and return to Orgrimmar.",
        pickup = "Thrall, Orgrimmar",
        requires = 55,
        turnin = "Thrall, Orgrimmar"
    }
    D[5001] = {
        level = 59,
        objective = "Find Bijou's Belongings and return them to her. Good luck!",
        pickup = "Bijou, Lower Blackrock Spire",
        requires = 55,
        turnin = "Bijou, Lower Blackrock Spire"
    }
    D[5002] = {
        level = 59,
        objective = "Travel to the Burning Steppes and give Bijou's Information to Marshal Maxwell.",
        pickup = "Bijou",
        requires = 55,
        turnin = "Marshal Maxwell, Burning Steppes"
    }
    D[5065] = {
        level = 58,
        map = {
            label = "Prospector Ironboot — Tanaris",
            mapID = 1446,
            targetName = "Prospector Ironboot",
            x = 0.668,
            y = 0.24
        },
        objective = "Bring the Third and Fourth Mosh'aru Tablets to Prospector Ironboot in Tanaris.",
        pickup = "Prospector Ironboot, Tanaris",
        requires = 40,
        turnin = "Prospector Ironboot, Tanaris"
    }
    D[5089] = {
        level = 60,
        objective = "Take General Drakkisath's Command to Marshal Maxwell in Burning Steppes.",
        pickup = "General Drakkisath's Command (drops from Overlord Wyrmthalak)",
        requires = 55,
        turnin = "Marshal Maxwell, Burning Steppes"
    }
    D[5122] = {
        level = 60,
        objective = "Retrieve the Medallion of Faith from Malor the Zealous in the Scarlet Bastion and bring it back to Aurius.",
        pickup = "Aurius, Stratholme",
        requires = 55,
        turnin = "Aurius, Stratholme"
    }
    D[5212] = {
        level = 60,
        map = {
            label = "Betina Bigglezink — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Betina Bigglezink",
            x = 0.737,
            y = 0.505
        },
        objective = "Recover 20 Plagued Flesh Samples from Stratholme and return them to Betina Bigglezink. You suspect that any creature in Stratholme would have said flesh sample.",
        pickup = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands",
        requires = 55,
        turnin = "Betina Bigglezink, Light's Hope Chapel, Eastern Plaguelands"
    }
    D[5244] = {
        level = 56,
        map = {
            label = "Wynd Nightchaser — Winterspring",
            mapID = 1452,
            targetName = "Wynd Nightchaser",
            x = 0.52,
            y = 0.302
        },
        objective = "Speak with Jaron Stoneshaper in Starfall Village.",
        pickup = "Wynd Nightchaser, Winterspring",
        requires = 53,
        turnin = "Jaron Stoneshaper, Winterspring"
    }
    D[5245] = {
        level = 56,
        map = {
            label = "Jaron Stoneshaper — Winterspring",
            mapID = 1452,
            targetName = "Jaron Stoneshaper",
            x = 0.52,
            y = 0.304
        },
        objective = "Use Jaron's Pick to find the four Highborne Relic Fragments. Bring them to Aurora Skycaller in Eastern Plaguelands.",
        pickup = "Jaron Stoneshaper, Winterspring",
        requires = 53,
        turnin = "Aurora Skycaller, Eastern Plaguelands"
    }
    D[5246] = {
        level = 56,
        map = {
            label = "Aurora Skycaller — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Aurora Skycaller",
            x = 0.475,
            y = 0.168
        },
        objective = "Find the Sacred Highborne Writings in the Temple of Zin-Malor in Azshara, and bring them to Aurora Skycaller near the Northpass Tower in Eastern Plaguelands.",
        pickup = "Aurora Skycaller, Eastern Plaguelands",
        requires = 53,
        turnin = "Aurora Skycaller, Eastern Plaguelands"
    }
    D[5251] = {
        level = 60,
        map = {
            label = "Duke Nicholas Zverenhoff — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Duke Nicholas Zverenhoff",
            x = 0.737,
            y = 0.508
        },
        objective = "Travel to Stratholme and find Archivist Galford of the Scarlet Crusade. Destroy him and burn down the Scarlet Archive.",
        pickup = "Duke Nicholas Zverenhoff, Light's Hope Chapel, Eastern Plaguelands",
        requires = 55,
        turnin = "Duke Nicholas Zverenhoff, Light's Hope Chapel, Eastern Plaguelands"
    }
    D[5262] = {
        level = 60,
        objective = "Take the Head of Balnazzar to Duke Nicholas Zverenhoff in the Eastern Plaguelands.",
        pickup = "Head of Balnazzar (drops from Balnazzar)",
        requires = 55,
        turnin = "Duke Nicholas Zverenhoff, Light's Hope Chapel, Eastern Plaguelands"
    }
    D[5382] = {
        level = 60,
        map = {
            label = "Eva Sarkhoff — Western Plaguelands",
            mapID = 1422,
            targetName = "Eva Sarkhoff",
            x = 0.702,
            y = 0.738
        },
        objective = "Find Doctor Theolen Krastinov inside the Scholomance. Destroy him, then burn the Remains of Eva Sarkhoff and the Remains of Lucien Sarkhoff. Return to Eva Sarkhoff when the task is complete.",
        pickup = "Eva Sarkhoff, Caer Darrow, Western Plaguelands",
        requires = 55,
        turnin = "Eva Sarkhoff, Caer Darrow, Western Plaguelands"
    }
    D[5384] = {
        level = 60,
        map = {
            label = "Eva Sarkhoff — Western Plaguelands",
            mapID = 1422,
            targetName = "Eva Sarkhoff",
            x = 0.702,
            y = 0.738
        },
        objective = "Return to the Scholomance with the Blood of Innocents. Find the porch and place the Blood of Innocents in the brazier. Kirtonos will come to feast upon your soul. Fight valiantly, do not give an inch! Destroy Kirtonos and return to Eva Sarkhoff.",
        pickup = "Eva Sarkhoff, Caer Darrow, Western Plaguelands",
        requires = 55,
        turnin = "Eva Sarkhoff, Caer Darrow, Western Plaguelands"
    }
    D[5461] = {
        level = 60,
        map = {
            label = "Magistrate Marduke — Western Plaguelands",
            mapID = 1422,
            targetName = "Magistrate Marduke",
            x = 0.704,
            y = 0.74
        },
        objective = "Travel to the Arathi Highlands, to the ruins of Stromgarde. Search Stromgarde for a Keepsake of Remembrance. If you find such an item, return with it to Magistrate Marduke.",
        pickup = "Magistrate Marduke, Western Plaguelands",
        requires = 57,
        turnin = "Magistrate Marduke, Western Plaguelands"
    }
    D[5462] = {
        level = 60,
        map = {
            label = "Magistrate Marduke — Western Plaguelands",
            mapID = 1422,
            targetName = "Magistrate Marduke",
            x = 0.704,
            y = 0.74
        },
        objective = "Travel to Light's Hope in Eastern Plaguelands and seek out Leonid Barthalomew the Revered. Show him the Keepsake of Remembrance and tell him all that you have discovered.",
        pickup = "Magistrate Marduke, Western Plaguelands",
        requires = 57,
        turnin = "Leonid Barthalomew the Revered, Eastern Plaguelands"
    }
    D[5463] = {
        level = 60,
        map = {
            label = "Leonid Barthalomew the Revered — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Leonid Barthalomew the Revered",
            x = 0.739,
            y = 0.49
        },
        objective = "Travel to Stratholme and find Menethil's Gift. Place the Keepsake of Remembrance upon the unholy ground.",
        pickup = "Leonid Barthalomew the Revered, Light's Hope Chapel, Eastern Plaguelands",
        requires = 57,
        turnin = "Menethil's Gift, Stratholme"
    }
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
    D[5464] = {
        level = 60,
        objective = "Take the Soulbound Keepsake to Leonid Barthalomew in Eastern Plaguelands.",
        pickup = "Menethil's Gift",
        requires = 57,
        turnin = "Leonid Barthalomew the Revered, Eastern Plaguelands"
    }
    D[5465] = {
        level = 60,
        map = {
            label = "Leonid Barthalomew the Revered — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Leonid Barthalomew the Revered",
            x = 0.739,
            y = 0.49
        },
        objective = "Return to Magistrate Marduke in Caer Darrow. Show him the Soulbound Keepsake.",
        pickup = "Leonid Barthalomew the Revered, Eastern Plaguelands",
        requires = 57,
        turnin = "Magistrate Marduke, Western Plaguelands"
    }
    D[5515] = {
        level = 60,
        map = {
            label = "Eva Sarkhoff — Western Plaguelands",
            mapID = 1422,
            targetName = "Eva Sarkhoff",
            x = 0.702,
            y = 0.738
        },
        objective = "Locate Jandice Barov in the Scholomance and destroy her. From her corpse recover Krastinov's Bag of Horrors. Return the bag to Eva Sarkhoff.",
        pickup = "Eva Sarkhoff, Caer Darrow, Western Plaguelands",
        requires = 55,
        turnin = "Eva Sarkhoff, Caer Darrow, Western Plaguelands"
    }
    D[5522] = {
        level = 60,
        map = {
            label = "Tinkee Steamboil — Burning Steppes",
            mapID = 1428,
            targetName = "Tinkee Steamboil",
            x = 0.652,
            y = 0.238
        },
        objective = "Bring the Frozen Eggs to Leonid Barthalomew in the Eastern Plaguelands.",
        pickup = "Tinkee Steamboil, Burning Steppes",
        requires = 57,
        turnin = "Leonid Barthalomew the Revered, Eastern Plaguelands"
    }
    D[5527] = {
        level = 60,
        map = {
            label = "Rabine Saturna — Moonglade",
            mapID = 1450,
            targetName = "Rabine Saturna",
            x = 0.516,
            y = 0.444
        },
        objective = "Travel to Silithus and search for a Reliquary of Purity within the ruins of Southwind Village. If you are able to find it, return with it to Rabine Saturna in Nighthaven, Moonglade.",
        pickup = "Rabine Saturna, Moonglade",
        requires = 56,
        turnin = "Rabine Saturna, Moonglade"
    }
    D[5531] = {
        level = 60,
        map = {
            label = "Leonid Barthalomew the Revered — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Leonid Barthalomew the Revered",
            x = 0.739,
            y = 0.49
        },
        objective = "Bring the Frozen Eggs to Betina Bigglezink.",
        pickup = "Leonid Barthalomew the Revered, Eastern Plaguelands",
        requires = 57,
        turnin = "Betina Bigglezink"
    }
    D[5542] = {
        level = 56,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Slay 20 Plaguehound Runts, 5 Plaguehounds and 5 Frenzied Plaguehounds. Return to Tirion Fordring when the task is complete.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Tirion Fordring, Eastern Plaguelands"
    }
    D[5543] = {
        level = 56,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Slay 30 Plaguebats and return to Tirion Fordring.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Tirion Fordring, Eastern Plaguelands"
    }
    D[5544] = {
        level = 56,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Seek out the Carrion Grubs and Devourers of the region. Slay them and harvest their meat. Return to Tirion Fordring when you have gathered 15 Slabs of Carrion Worm Meat.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Tirion Fordring, Eastern Plaguelands"
    }
    D[5726] = {
        level = 12,
        map = {
            detail = "Start Hidden Enemies here",
            label = "Thrall — Orgrimmar",
            mapID = 1454,
            x = 0.32,
            y = 0.378
        },
        objective = "Bring a Lieutenant's Insignia from the Burning Blade in Skull Rock to Thrall.",
        pickup = "Thrall, Valley of Wisdom, Orgrimmar",
        requires = 9,
        turnin = "Thrall, Valley of Wisdom, Orgrimmar"
    }
    D[5727] = {
        level = 12,
        map = {
            detail = "Thrall: Grommash Hold, Orgrimmar",
            label = "Thrall — Orgrimmar",
            mapID = 1454,
            targetName = "Thrall",
            x = 0.317,
            y = 0.378
        },
        objective = "Speak with Neeru Fireblade in the Cleft of Shadow, then return to Thrall.",
        pickup = "Thrall, Valley of Wisdom, Orgrimmar",
        requires = 9,
        turnin = "Thrall, Valley of Wisdom, Orgrimmar"
    }
    D[5742] = {
        level = 56,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Listen to what Tirion Fordring has to say.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Tirion Fordring, Eastern Plaguelands"
    }
    D[5781] = {
        level = 57,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Travel to the Undercroft - at the southernmost section of the Eastern Plaguelands - and recover Taelan's Hammer. Return to Tirion Fordring upon completion of your objective.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Tirion Fordring, Eastern Plaguelands"
    }
    D[5845] = {
        level = 58,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Travel to Northdale, in the northeastern region of the Eastern Plaguelands, and recover the Symbol of Lost Honor. Return to Tirion Fordring upon completion of your objective.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Tirion Fordring, Eastern Plaguelands"
    }
    D[5846] = {
        level = 58,
        map = {
            label = "Tirion Fordring — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Tirion Fordring",
            x = 0.043,
            y = 0.361
        },
        objective = "Travel to island of Caer Darrow, in the south-central region of the Plaguelands, and look for any clues as to the whereabouts of the painting.",
        pickup = "Tirion Fordring, Eastern Plaguelands",
        requires = 52,
        turnin = "Artist Renfray"
    }
    D[6022] = {
        level = 58,
        map = {
            label = "Nathanos Blightcaller — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Nathanos Blightcaller",
            x = 0.222,
            y = 0.643
        },
        objective = "Travel to Corin's Crossing to the east and slaughter the Scourge that inhabit the town. Collect 7 pieces of Living Rot in under 10 minutes. Use the Mortar and Pestle to grind the Living Rot into Coagulated Rot.",
        pickup = "Nathanos Blightcaller, Eastern Plaguelands",
        requires = 54,
        turnin = "Nathanos Blightcaller, Eastern Plaguelands"
    }
    D[6042] = {
        level = 58,
        map = {
            label = "Nathanos Blightcaller — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Nathanos Blightcaller",
            x = 0.222,
            y = 0.643
        },
        objective = "Slay 20 Noxious Plaguebats and 10 Monstrous Plaguebats. Return to Nathanos Blightcaller when you are finished.",
        pickup = "Nathanos Blightcaller, Eastern Plaguelands",
        requires = 54,
        turnin = "Nathanos Blightcaller, Eastern Plaguelands"
    }
    D[6133] = {
        level = 60,
        map = {
            label = "Nathanos Blightcaller — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Nathanos Blightcaller",
            x = 0.222,
            y = 0.643
        },
        objective = "Travel to the northern borders of the Eastern Plaguelands and recover the Quel'Thalas Registry. The item is somewhere in the Quel'Lithien lodge. You must also slay 8 Rangers, 8 Pathstriders, and 8 Woodsmen.",
        pickup = "Nathanos Blightcaller, Eastern Plaguelands",
        requires = 54,
        turnin = "Nathanos Blightcaller, Eastern Plaguelands"
    }
    D[6135] = {
        level = 60,
        map = {
            label = "Nathanos Blightcaller — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Nathanos Blightcaller",
            x = 0.222,
            y = 0.643
        },
        objective = "Find Duskwing and slay him. From the corpse, recover a Patch of Duskwing's Fur and return it to Nathanos Blightcaller. It is said that Duskwing roams the countryside to the north of Marris Stead.",
        pickup = "Nathanos Blightcaller, Eastern Plaguelands",
        requires = 56,
        turnin = "Nathanos Blightcaller, Eastern Plaguelands"
    }
    D[6136] = {
        level = 60,
        map = {
            label = "Nathanos Blightcaller — Eastern Plaguelands",
            mapID = 1423,
            targetName = "Nathanos Blightcaller",
            x = 0.222,
            y = 0.643
        },
        objective = "Find Borelgore in the northern wastes of Eastern Plaguelands and destroy him. Return to Nathanos Blightcaller when the mission is complete.",
        pickup = "Nathanos Blightcaller, Eastern Plaguelands",
        requires = 56,
        turnin = "Nathanos Blightcaller, Eastern Plaguelands"
    }
    D[6402] = {
        level = 60,
        map = {
            label = "Marshal Maxwell — Burning Steppes",
            mapID = 1428,
            targetName = "Marshal Maxwell",
            x = 0.846,
            y = 0.688
        },
        objective = "Travel to Stormwind City and venture to the city gates. Speak with Squire Rowe so that he may let Marshal Windsor know that you have arrived.",
        pickup = "Marshal Maxwell, Burning Steppes",
        requires = 50,
        turnin = "Reginald Windsor, Elwynn Forest"
    }
    D[6403] = {
        level = 60,
        map = {
            label = "Reginald Windsor — Elwynn Forest",
            mapID = 1429,
            targetName = "Reginald Windsor",
            x = 0.32,
            y = 0.492
        },
        objective = "Follow Reginald Windsor through Stormwind. Protect him from harm!",
        pickup = "Reginald Windsor, Elwynn Forest",
        requires = 50,
        turnin = "Highlord Bolvar Fordragon, Stormwind"
    }
    D[6501] = {
        level = 60,
        map = {
            label = "Highlord Bolvar Fordragon — Stormwind",
            mapID = 1453,
            targetName = "Highlord Bolvar Fordragon",
            x = 0.774,
            y = 0.188
        },
        objective = "You must search the world for a being capable of restoring the power to the Fragment of the Dragon's Eye. The only information you possess about such a being is that they exist.",
        pickup = "Highlord Bolvar Fordragon, Stormwind",
        requires = 50,
        turnin = "Haleh, Winterspring"
    }
    D[6522] = {
        level = 36,
        objective = "Take the Small Scroll to Varimathras in the Undercity.",
        pickup = "Small Scroll, dropped by Charlga Razorflank",
        requires = 28,
        turnin = "Varimathras, Royal Quarter, Undercity"
    }
    D[6564] = {
        level = 22,
        objective = "Bring the Damp Note to Je'neu Sancrea in Ashenvale.",
        pickup = "Damp Note",
        requires = 17,
        turnin = "Je'neu Sancrea, Zoram'gar Outpost, Ashenvale"
    }
    D[6566] = {
        level = 60,
        map = {
            label = "Thrall — Orgrimmar",
            mapID = 1454,
            targetName = "Thrall",
            x = 0.32,
            y = 0.378
        },
        objective = "Listen to Thrall.",
        pickup = "Thrall, Orgrimmar",
        requires = 55,
        turnin = "Thrall, Orgrimmar"
    }
    D[6567] = {
        level = 60,
        map = {
            label = "Thrall — Orgrimmar",
            mapID = 1454,
            targetName = "Thrall",
            x = 0.32,
            y = 0.378
        },
        objective = "Seek out Rexxar. The Warchief has instructed you as to his whereabouts. Search the paths of Desolace, between the Stonetalon Mountains and Feralas.",
        pickup = "Thrall, Orgrimmar",
        requires = 55,
        turnin = "Rexxar, Feralas"
    }
    D[6568] = {
        level = 60,
        map = {
            label = "Rexxar — Feralas",
            mapID = 1444,
            targetName = "Rexxar",
            x = 0.448,
            y = 0.074
        },
        objective = "Deliver Rexxar's Testament to Myranda the Hag in the Western Plaguelands.",
        pickup = "Rexxar, Feralas",
        requires = 55,
        turnin = "Myranda the Hag, Western Plaguelands"
    }
    D[6569] = {
        level = 60,
        map = {
            label = "Myranda the Hag — Western Plaguelands",
            mapID = 1422,
            targetName = "Myranda the Hag",
            x = 0.508,
            y = 0.778
        },
        objective = "Travel to Blackrock Spire and collect 20 Black Dragonspawn Eyes. Return to Myranda the Hag when the task is complete.",
        pickup = "Myranda the Hag, Sorrow Hill, Western Plaguelands",
        requires = 55,
        turnin = "Myranda the Hag, Sorrow Hill, Western Plaguelands"
    }
    D[6570] = {
        level = 60,
        map = {
            label = "Myranda the Hag — Western Plaguelands",
            mapID = 1422,
            targetName = "Myranda the Hag",
            x = 0.508,
            y = 0.778
        },
        objective = "Travel to the Wyrmbog in Dustwallow Marsh and seek out Emberstrife's Den. Once inside, wear the Amulet of Draconic Subversion and speak with Emberstrife.",
        pickup = "Myranda the Hag, Western Plaguelands",
        requires = 55,
        turnin = "Emberstrife, Dustwallow Marsh"
    }
    D[6582] = {
        level = 60,
        map = {
            label = "Emberstrife — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Emberstrife",
            x = 0.562,
            y = 0.88
        },
        objective = "You must find the blue dragonflight drake champion, Scryer, and slay him. Pry his skull from his corpse and return it to Emberstrife. You know that Scryer can be found in Winterspring.",
        pickup = "Emberstrife, Dustwallow Marsh",
        requires = 55,
        turnin = "Emberstrife, Dustwallow Marsh"
    }
    D[6583] = {
        level = 60,
        map = {
            label = "Emberstrife — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Emberstrife",
            x = 0.562,
            y = 0.88
        },
        objective = "Destroy the drake champion of the Green Flight, Somnus. Take his skull and return it to Emberstrife.",
        pickup = "Emberstrife, Dustwallow Marsh",
        requires = 55,
        turnin = "Emberstrife, Dustwallow Marsh"
    }
    D[6584] = {
        level = 60,
        map = {
            label = "Emberstrife — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Emberstrife",
            x = 0.562,
            y = 0.88
        },
        objective = "Guarding the Caverns of Time in the Tanaris Desert is Chronalis, child of Nozdormu. Destroy him and return his skull to Emberstrife.",
        pickup = "Emberstrife, Dustwallow Marsh",
        requires = 55,
        turnin = "Emberstrife, Dustwallow Marsh"
    }
    D[6585] = {
        level = 60,
        map = {
            label = "Emberstrife — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Emberstrife",
            x = 0.562,
            y = 0.88
        },
        objective = "Travel to Grim Batol and track down Axtroz, drake champion of the Red Flight. Destroy him and take his skull. Return the skull to Emberstrife.",
        pickup = "Emberstrife, Dustwallow Marsh",
        requires = 55,
        turnin = "Emberstrife, Dustwallow Marsh"
    }
    D[6601] = {
        level = 60,
        map = {
            label = "Emberstrife — Dustwallow Marsh",
            mapID = 1445,
            targetName = "Emberstrife",
            x = 0.562,
            y = 0.88
        },
        objective = "It would appear as if the charade is over. You know that the Amulet of Draconic Subversion that Myranda the Hag created for you will not function inside Blackrock Spire. Perhaps you should find Rexxar and explain your predicament. Show him the Dull Drakefire Amulet. Hopefully he will know what to do next.",
        pickup = "Emberstrife, Dustwallow Marsh",
        requires = 55,
        turnin = "Rexxar, Feralas"
    }
    D[6627] = {
        level = 30,
        map = {
            detail = "Near the entrance to Talondeep Path",
            label = "Braug Dimspirit — Stonetalon Mountains",
            mapID = 1442,
            x = 0.786,
            y = 0.454
        },
        objective = "Answer Braug Dimspirit's question successfully and then speak to him again.",
        pickup = "Braug Dimspirit, Talondeep Path, Stonetalon Mountains",
        requires = 25,
        turnin = "Braug Dimspirit, Talondeep Path, Stonetalon Mountains"
    }
    D[6628] = {
        level = 30,
        map = {
            detail = "Parqual Fintallas in Undercity",
            label = "Parqual Fintallas — Undercity",
            mapID = 1458,
            x = 0.576,
            y = 0.652
        },
        objective = "Answer Parqual Fintallas' question successfully and then speak to him again.",
        pickup = "Parqual Fintallas, Undercity",
        requires = 25,
        turnin = "Parqual Fintallas, Undercity"
    }
    D[7563] = {
        level = 58,
        map = {
            label = "Mor'zul Bloodbringer — Burning Steppes",
            mapID = 1428,
            targetName = "Mor'zul Bloodbringer",
            x = 0.126,
            y = 0.314
        },
        objective = "Bring 30 bottles of Raging Beast's Blood to Mor'zul Bloodbringer in the Burning Steppes.",
        pickup = "Mor'zul Bloodbringer, Burning Steppes",
        requires = 60,
        turnin = "Mor'zul Bloodbringer, Burning Steppes"
    }
    D[7564] = {
        level = 58,
        map = {
            label = "Mor'zul Bloodbringer — Burning Steppes",
            mapID = 1428,
            targetName = "Mor'zul Bloodbringer",
            x = 0.126,
            y = 0.314
        },
        objective = "Bring the Case of Blood to Gorzeeki Wildeyes in the Burning Steppes.",
        pickup = "Mor'zul Bloodbringer, Burning Steppes",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Burning Steppes"
    }
    D[7623] = {
        level = 58,
        map = {
            label = "Gorzeeki Wildeyes — Burning Steppes",
            mapID = 1428,
            targetName = "Gorzeeki Wildeyes",
            x = 0.124,
            y = 0.314
        },
        objective = "Purchase Shadowy Potions from Gorzeeki in the Burning Steppes. Use the potions to travel through Jaedenar, and speak with Lord Banehollow.",
        pickup = "Gorzeeki Wildeyes, Burning Steppes",
        requires = 60,
        turnin = "Lord Banehollow, Felwood"
    }
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
    D[7624] = {
        level = 58,
        map = {
            label = "Lord Banehollow — Felwood",
            mapID = 1448,
            targetName = "Lord Banehollow",
            x = 0.36,
            y = 0.444
        },
        objective = "Confront Ulathek, then bring The Traitor's Heart to Lord Banehollow in Jaedenar.",
        pickup = "Lord Banehollow, Felwood",
        requires = 60,
        turnin = "Lord Banehollow, Felwood"
    }
    D[7625] = {
        level = 60,
        map = {
            label = "Lord Banehollow — Felwood",
            mapID = 1448,
            targetName = "Lord Banehollow",
            x = 0.36,
            y = 0.444
        },
        objective = "Purchase Xorothian Stardust from Ur'dan. Bring it to Gorzeeki Wildeyes in the Burning Steppes.",
        pickup = "Lord Banehollow, Felwood",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Burning Steppes"
    }
    D[7626] = {
        level = 60,
        map = {
            label = "Mor'zul Bloodbringer — Burning Steppes",
            mapID = 1428,
            targetName = "Mor'zul Bloodbringer",
            x = 0.126,
            y = 0.314
        },
        objective = "Bring 10 Elixirs of Shadow Power to Gorzeeki Wildeyes in the Burning Steppes.",
        pickup = "Mor'zul Bloodbringer, Burning Steppes",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Burning Steppes"
    }
    D[7627] = {
        level = 60,
        map = {
            label = "Mor'zul Bloodbringer — Burning Steppes",
            mapID = 1428,
            targetName = "Mor'zul Bloodbringer",
            x = 0.126,
            y = 0.314
        },
        objective = "Bring 6 Large Brilliant Shards and 25 Dark Iron Ore to Gorzeeki in the Burning Steppes.",
        pickup = "Mor'zul Bloodbringer, Burning Steppes",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Burning Steppes"
    }
    D[7628] = {
        level = 60,
        map = {
            label = "Mor'zul Bloodbringer — Burning Steppes",
            mapID = 1428,
            targetName = "Mor'zul Bloodbringer",
            x = 0.126,
            y = 0.314
        },
        objective = "Bring 35 Black Dragonscales to Gorzeeki Wildeyes in the Burning Steppes.",
        pickup = "Mor'zul Bloodbringer, Burning Steppes",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Burning Steppes"
    }
    D[7629] = {
        level = 60,
        map = {
            label = "Gorzeeki Wildeyes — Burning Steppes",
            mapID = 1428,
            targetName = "Gorzeeki Wildeyes",
            x = 0.124,
            y = 0.314
        },
        objective = "Bring the Imp in a Jar to the alchemy lab in the Scholomance. After the parchment is created, return the jar to Gorzeeki Wildeyes.",
        pickup = "Gorzeeki Wildeyes, Altar of Storms, Burning Steppes",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Altar of Storms, Burning Steppes"
    }
    D[7630] = {
        level = 60,
        map = {
            label = "Gorzeeki Wildeyes — Burning Steppes",
            mapID = 1428,
            targetName = "Gorzeeki Wildeyes",
            x = 0.124,
            y = 0.314
        },
        objective = "Bring 3 Arcanite Bars to Gorzeeki in the Burning Steppes.",
        pickup = "Gorzeeki Wildeyes, Burning Steppes",
        requires = 60,
        turnin = "Gorzeeki Wildeyes, Burning Steppes"
    }
    D[7637] = {
        level = 60,
        map = {
            label = "Lord Grayson Shadowbreaker — Stormwind",
            mapID = 1453,
            targetName = "Lord Grayson Shadowbreaker",
            x = 0.494,
            y = 0.476
        },
        objective = "Travel to Ironforge and get High Priest Rohan's Exorcism Censer. You will need to make a donation of 150 gold in order to secure it.",
        pickup = "Lord Grayson Shadowbreaker, Stormwind",
        requires = 60,
        turnin = "High Priest Rohan, Ironforge"
    }
    D[7639] = {
        level = 60,
        map = {
            label = "High Priest Rohan — Ironforge",
            mapID = 1455,
            targetName = "High Priest Rohan",
            x = 0.234,
            y = 0.064
        },
        objective = "Return the Exorcism Censer to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.",
        pickup = "High Priest Rohan, Ironforge",
        requires = 60,
        turnin = "Lord Grayson Shadowbreaker, Stormwind"
    }
    D[7640] = {
        level = 60,
        map = {
            label = "Lord Grayson Shadowbreaker — Stormwind",
            mapID = 1453,
            targetName = "Lord Grayson Shadowbreaker",
            x = 0.494,
            y = 0.476
        },
        objective = "Use the Exorcism Censer to drive out the spirits that torment Terrordale. When you have slain 25 Terrordale Spirits, return to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.",
        pickup = "Lord Grayson Shadowbreaker, Stormwind",
        requires = 60,
        turnin = "Lord Grayson Shadowbreaker, Stormwind"
    }
    D[7641] = {
        level = 60,
        map = {
            label = "Lord Grayson Shadowbreaker — Stormwind",
            mapID = 1453,
            targetName = "Lord Grayson Shadowbreaker",
            x = 0.494,
            y = 0.476
        },
        objective = "Speak with Grimand Elmore in Stormwind's Dwarven District.",
        pickup = "Lord Grayson Shadowbreaker, Stormwind",
        requires = 60,
        turnin = "Grimand Elmore, Stormwind"
    }
    D[7642] = {
        level = 60,
        map = {
            label = "Grimand Elmore — Stormwind",
            mapID = 1453,
            targetName = "Grimand Elmore",
            x = 0.516,
            y = 0.122
        },
        objective = "Bring 40 Runecloth, 6 Arcanite Bars, 10 Arthas' Tears, 5 Stratholme Holy Water vials, and 150 gold to Grimand Elmore in the Dwarven District of Stormwind.",
        pickup = "Grimand Elmore, Stormwind",
        requires = 60,
        turnin = "Grimand Elmore, Stormwind"
    }
    D[7643] = {
        level = 60,
        map = {
            label = "Lord Grayson Shadowbreaker — Stormwind",
            mapID = 1453,
            targetName = "Lord Grayson Shadowbreaker",
            x = 0.494,
            y = 0.476
        },
        objective = "Acquire special horse feed used for feeding a spirit horse. Merideth Carlson in Southshore apparently is the source for such food. Travel to the Dire Maul dungeon in Feralas and slay Tendris Warpwood. Doing so will free the Ancient Equine Spirit. Feed it the special horse feed, thereby soothing the spirit. Finally, give it the Arcanite Barding so it may bless it.",
        pickup = "Lord Grayson Shadowbreaker, Cathedral of Light, Stormwind",
        requires = 60,
        turnin = "Ancient Equine Spirit, Dire Maul"
    }
    D[7644] = {
        level = 60,
        objective = "Return with the Blessed Arcanite Barding to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.",
        pickup = "Ancient Equine Spirit",
        requires = 60,
        turnin = "Lord Grayson Shadowbreaker, Stormwind"
    }
    D[7645] = {
        level = 60,
        map = {
            label = "Merideth Carlson — Hillsbrad Foothills",
            mapID = 1424,
            targetName = "Merideth Carlson",
            x = 0.52,
            y = 0.556
        },
        objective = "Retrieve 20 Enriched Manna Biscuits - the key ingredient in making Manna-Enriched Horse Feed - for Merideth Carlson at Southshore in the Hillsbrad Foothills. The Argent Dawn is known as the sole purveyor of the biscuits. You also need to give her 50 gold to soothe her ruffled sensibilities.",
        pickup = "Merideth Carlson, Hillsbrad Foothills",
        requires = 60,
        turnin = "Merideth Carlson, Hillsbrad Foothills"
    }
    D[7646] = {
        level = 60,
        map = {
            label = "Lord Grayson Shadowbreaker — Stormwind",
            mapID = 1453,
            targetName = "Lord Grayson Shadowbreaker",
            x = 0.494,
            y = 0.476
        },
        objective = "Bring an Azerothian Diamond and a Pristine Black Diamond to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.",
        pickup = "Lord Grayson Shadowbreaker, Stormwind",
        requires = 60,
        turnin = "Lord Grayson Shadowbreaker, Stormwind"
    }
    D[7648] = {
        level = 60,
        map = {
            label = "Grimand Elmore — Stormwind",
            mapID = 1453,
            targetName = "Grimand Elmore",
            x = 0.516,
            y = 0.122
        },
        objective = "Take the Arcanite Barding to Lord Grayson Shadowbreaker in Stormwind's Cathedral District for his inspection.",
        pickup = "Grimand Elmore, Stormwind",
        requires = 60,
        turnin = "Lord Grayson Shadowbreaker, Stormwind"
    }
    D[7667] = {
        level = 60,
        map = {
            label = "Sagorne Creststrider — Orgrimmar",
            mapID = 1454,
            targetName = "Sagorne Creststrider",
            x = 0.384,
            y = 0.36
        },
        objective = "If you are interested in helping Sagorne Crestrider in Orgrimmar's Valley of Wisdom, bring him an Azerothian Diamond and a Pristine Black Diamond.",
        pickup = "Sagorne Creststrider, Orgrimmar",
        requires = 58,
        turnin = "Sagorne Creststrider, Orgrimmar"
    }
    D[8153] = {
        level = 52,
        map = {
            label = "Ogtinc — Azshara",
            mapID = 1447,
            targetName = "Ogtinc",
            x = 0.424,
            y = 0.426
        },
        objective = "Bring a pair of Perfect Courser Antlers to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast of the Ruins of Eldarath.",
        pickup = "Ogtinc, Azshara",
        requires = 50,
        turnin = "Ogtinc, Azshara"
    }
    D[8231] = {
        level = 52,
        map = {
            label = "Ogtinc — Azshara",
            mapID = 1447,
            targetName = "Ogtinc",
            x = 0.424,
            y = 0.426
        },
        objective = "Bring 6 Wavethrasher Scales to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.",
        pickup = "Ogtinc, Azshara",
        requires = 50,
        turnin = "Ogtinc, Azshara"
    }
    D[8234] = {
        level = 52,
        map = {
            label = "Lord Jorach Ravenholdt — Alterac Mountains",
            mapID = 1416,
            targetName = "Lord Jorach Ravenholdt",
            x = 0.86,
            y = 0.79
        },
        objective = "Retrieve the Sealed Azure Bag from the Timbermaw Shaman in Azshara. Then take the bag to Archmage Xylem, also found in Azshara.",
        pickup = "Lord Jorach Ravenholdt, Alterac Mountains",
        requires = 50,
        turnin = "Archmage Xylem, Azshara"
    }
    D[8235] = {
        level = 52,
        map = {
            label = "Archmage Xylem — Azshara",
            mapID = 1447,
            targetName = "Archmage Xylem",
            x = 0.292,
            y = 0.402
        },
        objective = "Bring 10 Encoded Fragments to Archmage Xylem in Azshara.",
        pickup = "Archmage Xylem, Azshara",
        requires = 50,
        turnin = "Archmage Xylem, Azshara"
    }
    D[8251] = {
        level = 52,
        map = {
            label = "Archmage Xylem — Azshara",
            mapID = 1447,
            targetName = "Archmage Xylem",
            x = 0.292,
            y = 0.402
        },
        objective = "Bring 10 Glittering Dust to Archmage Xylem.",
        pickup = "Archmage Xylem, Azshara",
        requires = 50,
        turnin = "Archmage Xylem, Azshara"
    }
    D[8252] = {
        level = 52,
        map = {
            label = "Archmage Xylem — Azshara",
            mapID = 1447,
            targetName = "Archmage Xylem",
            x = 0.292,
            y = 0.402
        },
        objective = "Collect 6 Enchanted Coral and return them to Archmage Xylem.",
        pickup = "Archmage Xylem, Azshara",
        requires = 50,
        turnin = "Archmage Xylem, Azshara"
    }
    D[8255] = {
        level = 52,
        map = {
            label = "Ogtinc — Azshara",
            mapID = 1447,
            targetName = "Ogtinc",
            x = 0.424,
            y = 0.426
        },
        objective = "Acquire 4 Healthy Courser Glands and bring them to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.",
        pickup = "Ogtinc, Azshara",
        requires = 50,
        turnin = "Ogtinc, Azshara"
    }
    D[8256] = {
        level = 52,
        map = {
            label = "Ogtinc — Azshara",
            mapID = 1447,
            targetName = "Ogtinc",
            x = 0.424,
            y = 0.426
        },
        objective = "Acquire an Ichor of Undeath for Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.",
        pickup = "Ogtinc, Azshara",
        requires = 50,
        turnin = "Ogtinc, Azshara"
    }
    D[8410] = {
        level = 52,
        map = {
            label = "Beram Skychaser — Thunder Bluff",
            mapID = 1456,
            targetName = "Beram Skychaser",
            x = 0.222,
            y = 0.19
        },
        objective = "Collect a sample of air, fire, earth and water for Bath'rah the Windwatcher.",
        pickup = "Beram Skychaser, Thunder Bluff",
        requires = 50,
        turnin = "Bath'rah the Windwatcher, Alterac Mountains"
    }
    D[8412] = {
        level = 52,
        map = {
            label = "Bath'rah the Windwatcher — Alterac Mountains",
            mapID = 1416,
            targetName = "Bath'rah the Windwatcher",
            x = 0.804,
            y = 0.668
        },
        objective = "Bring the pieces for the spirit totem to Bath'rah the Windwatcher.",
        pickup = "Bath'rah the Windwatcher, Alterac Mountains",
        requires = 50,
        turnin = "Bath'rah the Windwatcher, Alterac Mountains"
    }
    D[8414] = {
        level = 52,
        map = {
            label = "Commander Ashlam Valorfist — Western Plaguelands",
            mapID = 1422,
            targetName = "Commander Ashlam Valorfist",
            x = 0.428,
            y = 0.84
        },
        objective = "Collect 20 Minion's Scourgestones and bring them to High Priest Thel'danis in the Western Plaguelands.",
        pickup = "Commander Ashlam Valorfist, Western Plaguelands",
        requires = 50,
        turnin = "High Priest Thel'danis, Western Plaguelands"
    }
    D[8416] = {
        level = 52,
        map = {
            label = "High Priest Thel'danis — Western Plaguelands",
            mapID = 1422,
            targetName = "High Priest Thel'danis",
            x = 0.518,
            y = 0.824
        },
        objective = "Bring the Inert Scourgestone to Commander Ashlan Valorfist in Chillwind Point.",
        pickup = "High Priest Thel'danis, Western Plaguelands",
        requires = 50,
        turnin = "Commander Ashlam Valorfist, Western Plaguelands"
    }
    D[8419] = {
        level = 52,
        objective = "Bring a piece of felcloth to Impsy in Felwood.",
        pickup = "Your class trainer",
        requires = 50,
        turnin = "Impsy, Felwood"
    }
    D[8420] = {
        level = 52,
        map = {
            label = "Impsy — Felwood",
            mapID = 1448,
            targetName = "Impsy",
            x = 0.414,
            y = 0.448
        },
        objective = "Bring a piece of felcloth to Impsy in Felwood.",
        pickup = "Impsy, Felwood",
        requires = 50,
        turnin = "Impsy, Felwood"
    }
    D[8421] = {
        level = 52,
        map = {
            label = "Impsy — Felwood",
            mapID = 1448,
            targetName = "Impsy",
            x = 0.414,
            y = 0.448
        },
        objective = "Bring 10 Rotting Wood and 4 Bloodvenom Essence to Impsy in Felwood.",
        pickup = "Impsy, Felwood",
        requires = 50,
        turnin = "Impsy, Felwood"
    }
    D[8423] = {
        level = 52,
        map = {
            label = "Fallen Hero of the Horde — Swamp of Sorrows",
            mapID = 1435,
            targetName = "Fallen Hero of the Horde",
            x = 0.342,
            y = 0.66
        },
        objective = "Kill 7 Helboar in the Blasted Lands and return to the Fallen Hero of the Horde.",
        pickup = "Fallen Hero of the Horde, Swamp of Sorrows",
        requires = 50,
        turnin = "Fallen Hero of the Horde, Swamp of Sorrows"
    }
    D[8424] = {
        level = 52,
        map = {
            label = "Fallen Hero of the Horde — Swamp of Sorrows",
            mapID = 1435,
            targetName = "Fallen Hero of the Horde",
            x = 0.342,
            y = 0.66
        },
        objective = "Slaughter the Shadowsworn in the Blasted Lands and return to the Fallen Hero of the Horde.",
        pickup = "Fallen Hero of the Horde, Swamp of Sorrows",
        requires = 50,
        turnin = "Fallen Hero of the Horde, Swamp of Sorrows"
    }
    D[9051] = {
        level = 52,
        map = {
            label = "Torwa Pathfinder — Un'Goro Crater",
            mapID = 1449,
            targetName = "Torwa Pathfinder",
            x = 0.716,
            y = 0.76
        },
        objective = "Stab a Devilsaur with the Devilsaur Barb. Return to Torwa Pathfinder in Un'Goro Crater when you have completed this task.",
        pickup = "Torwa Pathfinder, Un'Goro Crater",
        requires = 50,
        turnin = "Torwa Pathfinder, Un'Goro Crater"
    }
    D[9052] = {
        level = 52,
        map = {
            label = "Torwa Pathfinder — Un'Goro Crater",
            mapID = 1449,
            targetName = "Torwa Pathfinder",
            x = 0.716,
            y = 0.76
        },
        objective = "Collect 8 Bloodcap and 8 Gorishi Stings, and return to Torwa Pathfinder in Un'Goro Crater.",
        pickup = "Torwa Pathfinder, Un'Goro Crater",
        requires = 50,
        turnin = "Torwa Pathfinder, Un'Goro Crater"
    }
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
end)()
;(function()
    local D = QuestData.PREREQ_DETAILS
end)()

-- =========================================================================
-- QuestData Engine API
-- =========================================================================
local function GetActiveLocaleCode()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    if loc == "esMX" then return "esES" end
    if loc == "enGB" then return "enUS" end
    return loc
end

local function IsUsingClientLocale()
    return true
end

function QuestData:LocalizeFreeText(value)
    if type(value) ~= "string" or value == "" then return value end
    if IsUsingClientLocale() then
        local liveFDJ = _G.ForeverDungeonJournal_NS
        if liveFDJ and type(liveFDJ.LocalizeFreeText) == "function" then
            local ok, res = pcall(liveFDJ.LocalizeFreeText, value)
            if ok and type(res) == "string" and res ~= "" and res ~= value then
                return res
            end
        end
    end

    local lang = GetActiveLocaleCode()
    if lang == "enUS" then return value end
    local locTbl = Prettier.QuestLocales and Prettier.QuestLocales[lang]
    local map = locTbl and locTbl.places
    if not map then return value end
    if map[value] then return map[value] end

    local function TranslateSingleToken(token)
        local clean = token:gsub("^%s+", ""):gsub("%s+$", "")
        if clean == "" then return clean, false end
        if map[clean] then return map[clean], true end

        -- Handle "Faction Name +150" reputation tokens
        local facBase, repAmount = clean:match("^(.+)%s+(%+%d+)$")
        if facBase and repAmount and map[facBase] then
            return map[facBase] .. " " .. repAmount, true
        end

        -- Handle trailing parentheses e.g. "Ironforge (50.8, 5.6)" or "Alterac Mountains (giver not known yet)"
        local basePart, parenInner = clean:match("^(.-)%s*%(([^%(%)]+)%)$")
        if basePart and parenInner then
            local tBase = map[basePart] or basePart
            local tInner = map[parenInner] or parenInner
            if tBase ~= basePart or tInner ~= parenInner then
                return tBase .. " (" .. tInner .. ")", true
            end
        end

        return clean, false
    end

    local function TranslateCommaList(text)
        if map[text] then return map[text], true end
        local single, singleChanged = TranslateSingleToken(text)
        if singleChanged then return single, true end
        if not text:find(",", 1, true) then return text, false end

        -- Temporarily mask commas inside parentheses e.g. "(50.8, 5.6)" so coordinates stay intact
        local masked = text:gsub("%b()", function(parenBlock)
            return parenBlock:gsub(",", "\1")
        end)

        local parts, changed = {}, false
        for part in masked:gmatch("([^,]+)") do
            local restored = part:gsub("\1", ",")
            local translated, tChanged = TranslateSingleToken(restored)
            if tChanged then changed = true end
            parts[#parts + 1] = translated
        end
        return table.concat(parts, ", "), changed
    end

    -- Handle bullet-separated reward summaries e.g. "80s  •  Kirin Tor +300  •  Stormwind +150"
    local bullet = "  \226\128\162  "
    if value:find(bullet, 1, true) then
        local out, changed, rest = {}, false, value
        while true do
            local i = rest:find(bullet, 1, true)
            local piece = i and rest:sub(1, i - 1) or rest
            local t, c = TranslateCommaList(piece)
            out[#out + 1] = t
            changed = changed or c
            if not i then break end
            rest = rest:sub(i + #bullet)
        end
        if changed then return table.concat(out, bullet) end
        return value
    end

    local dash = " \226\128\148 "
    if value:find(dash, 1, true) then
        local out, changed, rest = {}, false, value
        while true do
            local i = rest:find(dash, 1, true)
            local piece = i and rest:sub(1, i - 1) or rest
            local t, c = TranslateCommaList(piece)
            out[#out + 1] = t
            changed = changed or c
            if not i then break end
            rest = rest:sub(i + #dash)
        end
        if changed then return table.concat(out, dash) end
        return value
    end

    local t, changed = TranslateCommaList(value)
    if changed then return t end
    return value
end

-- Multi-quest summary entries that intentionally group several quests under one representative ID
local GROUPED_SUMMARY_QUEST_IDS = {
    [7632] = true, -- The Ancient Leaf & Mature Blue Dragon Sinew
    [8192] = true, -- Paragons of Power & Zandalar Enchants
    [8697] = true, -- Cenarion Circle Armaments (Ruins of Ahn'Qiraj Sets)
    [8801] = true, -- C'Thun's Legacy / The Savior of Kalimdor
}

function QuestData:GetQuestField(questID, field, fallback)
    if field == "title" then field = "name" end
    questID = tonumber(questID)
    if not questID then return self:LocalizeFreeText(fallback) end

    -- Prefer live WoW client/server quest title when using the client's own locale
    -- so displayed quest names always match the in-game QuestLog verbatim.
    if field == "name" and questID > 0 and not GROUPED_SUMMARY_QUEST_IDS[questID] and IsUsingClientLocale() then
        if C_QuestLog and C_QuestLog.GetTitleForQuestID then
            local ok, liveTitle = pcall(C_QuestLog.GetTitleForQuestID, questID)
            if ok and type(liveTitle) == "string" and liveTitle ~= "" then
                return liveTitle
            end
        end
    end

    local lang = GetActiveLocaleCode()
    local locTbl = Prettier.QuestLocales and Prettier.QuestLocales[lang]

    -- For dungeon-specific notes, check exact fallback string in places table first so multi-dungeon quests show their dungeon-specific note
    if field == "note" and type(fallback) == "string" and fallback ~= "" and locTbl and locTbl.places and locTbl.places[fallback] then
        return locTbl.places[fallback]
    end

    if locTbl and locTbl.quests and locTbl.quests[questID] then
        local val = locTbl.quests[questID][field]
        if type(val) == "string" and val ~= "" then
            return val
        end
    end

    if IsUsingClientLocale() then
        local liveFDJ = _G.ForeverDungeonJournal_NS
        if liveFDJ and type(liveFDJ.LocalizeQuestField) == "function" then
            local ok, res = pcall(liveFDJ.LocalizeQuestField, questID, field, fallback)
            if ok and type(res) == "string" and res ~= "" and res ~= fallback then
                return res
            end
        end
    end

    return self:LocalizeFreeText(fallback)
end

function QuestData:IsQuestCompleted(questID)
    questID = tonumber(questID)
    if not questID then return false end
    local liveFDJ = _G.ForeverDungeonJournal_NS
    if liveFDJ and liveFDJ.PSEUDO_QUEST_DONE and type(liveFDJ.PSEUDO_QUEST_DONE[questID]) == "function" then
        local ok, done = pcall(liveFDJ.PSEUDO_QUEST_DONE[questID])
        if ok and done then return true end
    end
    if questID <= 0 then return false end
    if C_QuestLog and type(C_QuestLog.IsQuestFlaggedCompleted) == "function" then
        local ok, val = pcall(C_QuestLog.IsQuestFlaggedCompleted, questID)
        if ok and val then return true end
    end
    if type(_G.IsQuestFlaggedCompleted) == "function" then
        local ok, val = pcall(_G.IsQuestFlaggedCompleted, questID)
        if ok and val then return true end
    end
    if type(_G.GetQuestsCompleted) == "function" then
        local ok, tbl = pcall(_G.GetQuestsCompleted)
        if ok and type(tbl) == "table" and tbl[questID] then return true end
    end
    return false
end

function QuestData:IsQuestInLog(questID)
    questID = tonumber(questID)
    if not questID or questID <= 0 then return false, nil end
    if C_QuestLog and type(C_QuestLog.GetLogIndexForQuestID) == "function" then
        local ok, idx = pcall(C_QuestLog.GetLogIndexForQuestID, questID)
        if ok and type(idx) == "number" and idx > 0 then
            return true, idx
        end
    end
    if type(_G.GetQuestLogIndexByID) == "function" then
        local ok, idx = pcall(_G.GetQuestLogIndexByID, questID)
        if ok and type(idx) == "number" and idx > 0 then
            return true, idx
        end
    end
    return false, nil
end

function QuestData:GetQuestObjectivesProgress(questID)
    local inLog, logIdx = self:IsQuestInLog(questID)
    if not inLog then return nil, false, nil, nil end

    local lines = {}
    local allFinished = true
    local hasObjectives = false

    if C_QuestLog and type(C_QuestLog.GetQuestObjectives) == "function" then
        local ok, objectives = pcall(C_QuestLog.GetQuestObjectives, questID)
        if ok and type(objectives) == "table" and #objectives > 0 then
            for _, o in ipairs(objectives) do
                if type(o) == "table" and type(o.text) == "string" and o.text ~= "" then
                    hasObjectives = true
                    local done = o.finished and true or false
                    if not done then allFinished = false end
                    lines[#lines + 1] = {
                        text = o.text,
                        finished = done,
                    }
                end
            end
        end
    end

    if not hasObjectives and C_QuestLog and type(C_QuestLog.IsComplete) == "function" then
        local ok, isComp = pcall(C_QuestLog.IsComplete, questID)
        allFinished = (ok and isComp) and true or false
    elseif not hasObjectives then
        allFinished = false
    end

    local liveDesc, liveObj
    if logIdx and type(_G.GetQuestLogQuestText) == "function" then
        local ok, d, o = pcall(_G.GetQuestLogQuestText, logIdx)
        if ok then
            liveDesc, liveObj = d, o
        end
    end

    return lines, allFinished, liveObj, liveDesc
end

function QuestData:GetLearnedQuestText(questID)
    questID = tonumber(questID)
    if not questID or questID <= 0 then return nil end

    local _, _, liveObj, liveDesc = self:GetQuestObjectivesProgress(questID)
    if (type(liveObj) == "string" and liveObj ~= "") or (type(liveDesc) == "string" and liveDesc ~= "") then
        return { objective = liveObj, description = liveDesc }
    end

    local liveFDJ = _G.ForeverDungeonJournal_NS
    if liveFDJ and type(liveFDJ.LearnedQuestText) == "function" then
        local ok, o, d = pcall(liveFDJ.LearnedQuestText, questID)
        if ok and (o or d) then return { objective = o, description = d } end
    end

    local db = _G.AtlasLoot_Prettier_StandaloneDB
    local loc = GetActiveLocaleCode()
    local store = db and db.questText and db.questText[loc]
    local entry = store and store[questID]
    if entry then
        return { objective = entry.o, description = entry.d }
    end
    return nil
end

function QuestData:EnsureChainIndexes()
    if self._chainIndexesBuilt then return end
    self._chainIndexesBuilt = true

    local questByID = {}
    local questInstanceByID = {}
    if self.INSTANCE_QUESTS then
        for instKey, qList in pairs(self.INSTANCE_QUESTS) do
            if type(qList) == "table" then
                for i = 1, #qList do
                    local q = qList[i]
                    if q and q.id then
                        questByID[q.id] = q
                        questInstanceByID[q.id] = instKey
                    end
                end
            end
        end
    end
    self._questByID = questByID
    self._questInstanceByID = questInstanceByID

    -- Reverse index: prereqQuestID -> list of follow-up questIDs that have prereqQuestID in their QUEST_CHAINS
    local followupsByID = {}
    if self.QUEST_CHAINS then
        for targetID, steps in pairs(self.QUEST_CHAINS) do
            if type(steps) == "table" and #steps > 0 then
                for i = 1, #steps do
                    local stepID = steps[i] and steps[i].id
                    if stepID and stepID ~= targetID then
                        local list = followupsByID[stepID]
                        if not list then
                            list = {}
                            followupsByID[stepID] = list
                        end
                        list[#list + 1] = {
                            id = targetID,
                            depth = #steps,
                            stepPos = i,
                        }
                    end
                end
            end
        end
    end
    for _, list in pairs(followupsByID) do
        table.sort(list, function(a, b)
            if a.depth ~= b.depth then return a.depth < b.depth end
            return a.id < b.id
        end)
    end
    self._followupsByID = followupsByID
end

function QuestData:GetQuestByID(questID)
    self:EnsureChainIndexes()
    return self._questByID and self._questByID[questID] or nil, self._questInstanceByID and self._questInstanceByID[questID] or nil
end

function QuestData:_BuildChainStep(stepID, fallbackName, index, role, currentInstKey)
    self:EnsureChainIndexes()
    local detailsTbl = self.PREREQ_DETAILS or {}
    local det = stepID and detailsTbl[stepID]
    local fullQ = stepID and self._questByID and self._questByID[stepID]
    local stepInst = stepID and self._questInstanceByID and self._questInstanceByID[stepID]

    local done = self:IsQuestCompleted(stepID)
    local inLog = self:IsQuestInLog(stepID)
    local rawName = fallbackName or (fullQ and fullQ.name) or (det and det.name) or ("Quest #" .. tostring(stepID))
    local localizedName = self:GetQuestField(stepID, "name", rawName)

    local rawPickup = (fullQ and fullQ.pickup) or (det and det.pickup)
    local rawTurnin = (fullQ and fullQ.turnin) or (det and det.turnin)
    local rawObj = (fullQ and fullQ.objective) or (det and det.objective)
    local rawLvl = (fullQ and fullQ.level) or (det and det.level)
    local rawMinLvl = (fullQ and (fullQ.requires or fullQ.minLevel or fullQ.level)) or (det and (det.requires or det.level)) or rawLvl
    local stepMap = (fullQ and fullQ.startMap) or (det and det.map)

    local formattedMap = nil
    if stepMap and stepMap.mapID then
        formattedMap = {
            mapID = stepMap.mapID,
            x = stepMap.x,
            y = stepMap.y,
            label = self:LocalizeFreeText(stepMap.label or rawPickup or localizedName),
            targetName = stepMap.targetName,
            detail = self:LocalizeFreeText(stepMap.detail),
            questID = stepID,
            questTitle = localizedName,
        }
    end

    return {
        index = index,
        id = stepID,
        name = localizedName,
        rawName = rawName,
        level = rawLvl,
        minLevel = rawMinLvl,
        faction = (fullQ and fullQ.faction) or (det and det.faction),
        pickup = rawPickup and self:GetQuestField(stepID, "pickup", rawPickup) or nil,
        turnin = rawTurnin and self:GetQuestField(stepID, "turnin", rawTurnin) or nil,
        objective = rawObj and self:GetQuestField(stepID, "objective", rawObj) or nil,
        completed = done,
        inLog = inLog,
        details = det,
        fullQuest = fullQ,
        instanceKey = stepInst,
        inCurrentInstance = (currentInstKey ~= nil and stepInst == currentInstKey),
        role = role,
        map = formattedMap,
        startMap = formattedMap,
    }
end

function QuestData:GetPrereqChain(questID)
    questID = tonumber(questID)
    if not questID then return nil end

    local rawChain = self.QUEST_CHAINS and self.QUEST_CHAINS[questID]
    if not rawChain or #rawChain == 0 then return nil end

    self:EnsureChainIndexes()
    local curInst = self._questInstanceByID and self._questInstanceByID[questID]
    local result = {}
    local firstIncompleteIndex = nil
    for i, step in ipairs(rawChain) do
        local built = self:_BuildChainStep(step.id, step.name, i, "PREREQ", curInst)
        built.acceptOnly = step.acceptOnly
        if not built.completed and not firstIncompleteIndex then
            firstIncompleteIndex = i
        end
        result[#result + 1] = built
    end

    return result, firstIncompleteIndex
end

function QuestData:GetFullChain(questID, factionFilter, currentInstKey)
    questID = tonumber(questID)
    if not questID then return nil end

    self:EnsureChainIndexes()
    local baseQ = self._questByID and self._questByID[questID]
    local instKey = currentInstKey or (self._questInstanceByID and self._questInstanceByID[questID])
    local baseFaction = baseQ and baseQ.faction

    local prereqs = self:GetPrereqChain(questID) or {}
    local rawFollowups = self._followupsByID and self._followupsByID[questID] or nil

    -- Filter follow-ups for faction compatibility and deduplicate
    local followups = {}
    if rawFollowups and #rawFollowups > 0 then
        local seen = { [questID] = true }
        for i = 1, #prereqs do
            if prereqs[i] and prereqs[i].id then
                seen[prereqs[i].id] = true
            end
        end
        for i = 1, #rawFollowups do
            local fID = rawFollowups[i].id
            if fID and not seen[fID] then
                local fQ = self._questByID and self._questByID[fID]
                local fFaction = fQ and fQ.faction
                local factionOK = true
                if baseFaction and baseFaction ~= "Both" and fFaction and fFaction ~= "Both" and fFaction ~= baseFaction then
                    factionOK = false
                elseif factionFilter and factionFilter ~= "ALL" and fFaction and fFaction ~= "Both" and fFaction ~= factionFilter then
                    factionOK = false
                end
                if factionOK then
                    seen[fID] = true
                    followups[#followups + 1] = fID
                end
            end
        end
    end

    if #prereqs == 0 and #followups == 0 then
        return nil
    end

    local steps = {}
    local completedCount = 0
    local firstIncompleteIndex = nil

    for i = 1, #prereqs do
        local s = prereqs[i]
        s.index = #steps + 1
        s.role = "PREREQ"
        s.inCurrentInstance = (instKey ~= nil and s.instanceKey == instKey)
        if s.completed then
            completedCount = completedCount + 1
        elseif not firstIncompleteIndex then
            firstIncompleteIndex = s.index
        end
        steps[#steps + 1] = s
    end

    local currentIndex = #steps + 1
    local curStep = self:_BuildChainStep(questID, baseQ and baseQ.name, currentIndex, "CURRENT", instKey)
    if curStep.completed then
        completedCount = completedCount + 1
    elseif not firstIncompleteIndex then
        firstIncompleteIndex = currentIndex
    end
    steps[#steps + 1] = curStep

    for i = 1, #followups do
        local fStep = self:_BuildChainStep(followups[i], nil, #steps + 1, "FOLLOWUP", instKey)
        if fStep.completed then
            completedCount = completedCount + 1
        elseif not firstIncompleteIndex then
            firstIncompleteIndex = fStep.index
        end
        steps[#steps + 1] = fStep
    end

    return {
        steps = steps,
        currentIndex = currentIndex,
        totalSteps = #steps,
        prereqCount = #prereqs,
        followupCount = #followups,
        completedCount = completedCount,
        firstIncompleteIndex = firstIncompleteIndex,
        isChainStart = (#prereqs == 0 and #followups > 0),
        isChainEnd = (#prereqs > 0 and #followups == 0),
        isChainMiddle = (#prereqs > 0 and #followups > 0),
        rootID = steps[1] and steps[1].id or questID,
    }
end

function QuestData:GetQuestStatus(quest)
    if not quest then return { state = "AVAILABLE" } end
    local questID = quest.id
    if self:IsQuestCompleted(questID) then
        return { state = "COMPLETED" }
    end
    local inLog = self:IsQuestInLog(questID)
    if inLog then
        local lines, allDone = self:GetQuestObjectivesProgress(questID)
        return {
            state = allDone and "READY" or "IN_LOG",
            progress = lines,
        }
    end
    local chain, firstOpenIdx = self:GetPrereqChain(questID)
    if chain and firstOpenIdx then
        local openStep = chain[firstOpenIdx]
        if openStep and openStep.id ~= questID and not (openStep.acceptOnly and openStep.inLog) then
            return {
                state = "CHAIN_LOCKED",
                chainDone = math.max(0, firstOpenIdx - 1),
                chainTotal = #chain,
                openStep = openStep,
            }
        end
    end
    return { state = "AVAILABLE" }
end

function QuestData:GetStaticRewardSummary(quest)
    if type(quest) ~= "table" then return nil end
    local xp = quest.xp
    local money = quest.money
    local summary = quest.rewardSummary and self:LocalizeFreeText(quest.rewardSummary) or nil
    if summary == "" then summary = nil end
    if not xp and not money and not summary then return nil end
    return {
        xp = xp,
        money = money,
        summaryText = summary,
    }
end

function QuestData:GetQuestStartMap(quest)
    if not quest then return nil end
    local loc = quest.startMap
    if loc and loc.mapID then
        return {
            mapID = loc.mapID,
            x = loc.x,
            y = loc.y,
            label = self:LocalizeFreeText(loc.label or quest.pickup or quest.name),
            targetName = loc.targetName,
            detail = self:LocalizeFreeText(loc.detail),
            questID = quest.id,
            questTitle = self:GetQuestField(quest.id, "name", quest.name),
        }
    end

    local chain, firstOpenIdx = self:GetPrereqChain(quest.id)
    if chain and firstOpenIdx and chain[firstOpenIdx] and chain[firstOpenIdx].startMap then
        local step = chain[firstOpenIdx]
        local sm = step.startMap
        return {
            mapID = sm.mapID,
            x = sm.x,
            y = sm.y,
            label = sm.label or self:LocalizeFreeText(step.name),
            targetName = sm.targetName,
            detail = sm.detail,
            questID = step.id,
            questTitle = step.name,
            isPrereqStep = true,
            stepIndex = firstOpenIdx,
            totalSteps = #chain,
        }
    end

    return nil
end

function QuestData:GetQuestTurninMap(quest)
    if not quest then return nil end
    if quest.turninMap and quest.turninMap.mapID then
        local tm = quest.turninMap
        return {
            mapID = tm.mapID,
            x = tm.x,
            y = tm.y,
            label = self:LocalizeFreeText(tm.label or quest.turnin or quest.name),
            targetName = tm.targetName,
            detail = self:LocalizeFreeText(tm.detail),
            questID = quest.id,
            questTitle = self:GetQuestField(quest.id, "name", quest.name),
            turnIn = true,
        }
    end
    return nil
end

function QuestData:GetInstanceQuests(alInstanceKey)
    if not alInstanceKey then return nil end
    local list = self.INSTANCE_QUESTS and self.INSTANCE_QUESTS[alInstanceKey]
    if list and #list > 0 then
        return list
    end
    return nil
end

function QuestData:GetCurrentInstanceQuests()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.db or not AtlasLoot.db.GUI or not AtlasLoot.db.GUI.selected then
        return nil, nil
    end
    local sel = AtlasLoot.db.GUI.selected
    if sel[1] ~= "AtlasLootJournal_DungeonsAndRaids" or not sel[2] then
        return nil, nil
    end
    return self:GetInstanceQuests(sel[2]), sel[2]
end

function QuestData:HasQuestsForCurrentInstance()
    local quests = self:GetCurrentInstanceQuests()
    return quests ~= nil and #quests > 0
end

local textLearner = CreateFrame("Frame")
textLearner:RegisterEvent("QUEST_DETAIL")
textLearner:SetScript("OnEvent", function()
    pcall(function()
        local id = GetQuestID and GetQuestID()
        if not id or id <= 0 then return end
        local obj = GetObjectiveText and GetObjectiveText()
        local desc = GetQuestText and GetQuestText()
        if (type(obj) == "string" and obj ~= "") or (type(desc) == "string" and desc ~= "") then
            _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
            local db = _G.AtlasLoot_Prettier_StandaloneDB
            db.questText = db.questText or {}
            local loc = GetActiveLocaleCode()
            db.questText[loc] = db.questText[loc] or {}
            db.questText[loc][id] = {
                o = obj,
                d = desc,
            }
        end
    end)
end)
