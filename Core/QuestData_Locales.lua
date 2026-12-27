-- Atlasloot Classic Forever Prettier - Compact Quest Localizations (enUS Default + deDE + Live FDJ Integration)
local addonName, Prettier = ...

local ALL_BLIZZARD_LOCALES = { "enUS", "enGB", "deDE", "frFR", "esES", "esMX", "ruRU", "ptBR", "itIT", "koKR", "zhCN", "zhTW" }
local QuestLocales = Prettier.QuestLocales or {}
for _, locCode in ipairs(ALL_BLIZZARD_LOCALES) do
    QuestLocales[locCode] = QuestLocales[locCode] or { quests = {}, places = {} }
end
Prettier.QuestLocales = QuestLocales

;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[-97203] = {
        name = "Der dunkle Kristall",
        note = "Questgeber noch nicht bekannt. Bei einem Hordespieler gesehen; ob die Allianz diese Quest ebenfalls erhält, ist noch nicht bekannt.",
        objective = "Sammelt ein farbloses entleertes Kristallfragment nahe dem achromatischen Kristall auf der Terrasse des Formers."
    }
    Q[-97202] = {
        name = "Essenz der sickernden Schlamme",
        note = "Questgeber noch nicht bekannt. Bei einem Hordespieler gesehen; ob die Allianz diese Quest ebenfalls erhält, ist noch nicht bekannt.",
        objective = "Sammelt 8 Essenzen sickernder Schlamme auf der Terrasse des Formers."
    }
    Q[-97201] = {
        name = "Beutel der Schwarzmaul",
        note = "Bei einem Hordespieler gesehen; ob die Allianz diese Quest ebenfalls erhält, ist noch nicht bekannt. Die genaue Queststufe ist noch unbekannt (es wird der Stufenbereich des Dungeons verwendet).",
        objective = "Betretet die Schwarzmaulfeste und beschafft 5 Beutel der Schwarzmaul für Ekkal in den Ruinen von Eldarath in Azshara."
    }
    Q[96381] = {
        name = "Blut und Wasser",
        objective = "Tötet 15 Soldaten der Strashaz und 8 Zauberinnen der Strashaz im Verlies von Alcaz und bringt den Kopf von Gezeitenherrin Ca'zass zu Sully McCleary.",
        pickup = "Sully McCleary, Friedhof von Theramore, Marschen von Dustwallow (63.4, 42.4)",
        turnin = "Sully McCleary, Friedhof von Theramore, Marschen von Dustwallow (63.4, 42.4)"
    }
    Q[95262] = {
        name = "Das geheime Gefängnis",
        note = "Vorquest 'Unser Mann in Theramore' startet bei Meister Mathias Shaw in der Altstadt von Sturmwind. Führt im Dungeon zu 'Traurige Nachrichten'.",
        objective = "Betretet das Verlies von Alcaz und sucht nach Hinweisen über das Schicksal von König Varian Wrynn.",
        pickup = "Sully McCleary, Friedhof von Theramore, Marschen von Dustwallow (63.4, 42.4)",
        turnin = "Parfümierte Notiz, im Verlies von Alcaz"
    }
    Q[95263] = {
        name = "Traurige Nachrichten",
        note = "Folgequest von 'Das geheime Gefängnis', startet an der Parfümierten Notiz im Verlies von Alcaz.",
        objective = "Bringt die Parfümierte Notiz zu Sully McCleary am Friedhof von Theramore.",
        pickup = "Parfümierte Notiz, im Verlies von Alcaz",
        turnin = "Sully McCleary, Friedhof von Theramore, Marschen von Dustwallow (63.4, 42.4)"
    }
    Q[96377] = {
        name = "Staatsgeheimnisse",
        note = "Folgequest von 'Wertvoller als Gold' (96337).",
        objective = "Überbringt den Dokumentenkasten aus dem Verlies von Alcaz.",
        pickup = "Dokumentenkasten (aus 'Wertvoller als Gold')",
        turnin = "Sturmwind"
    }
    Q[96335] = {
        name = "Der Mann in Eisenketten",
        note = "Wichtig: Den ersten Boss (Der Befrager / The Questioner) erst nach dem Gespräch mit Mason Connery in seiner Zelle töten, damit er den Verzierten Fesselschlüssel droppt! Führt zu 'Wertvoller als Gold'.",
        objective = "Sprecht mit Mason Connery im Verlies von Alcaz und besorgt den Verzierten Fesselschlüssel vom Befrager.",
        pickup = "Mason Connery, im Verlies von Alcaz",
        turnin = "Mason Connery, im Verlies von Alcaz"
    }
    Q[96337] = {
        name = "Wertvoller als Gold",
        note = "Folgequest von 'Der Mann in Eisenketten' (96335). Belohnt den Dokumentenkasten für 'Staatsgeheimnisse'.",
        objective = "Bergt den versteckten Dokumentenkasten im Verlies von Alcaz für Mason Connery.",
        pickup = "Mason Connery, im Verlies von Alcaz",
        turnin = "Mason Connery, im Verlies von Alcaz"
    }
    Q[95309] = {
        name = "Kein Orc bleibt zurück",
        note = "Vorquest 'Die vermissten Kor'kron' startet bei Eitrigg in der Feste Grommash in Orgrimmar (34.4, 38.6).",
        objective = "Findet Kommandant Folkar im Verlies von Alcaz.",
        pickup = "Sergeant Ulka, vor dem Verlies von Alcaz, Marschen von Dustwallow (70.4, 19.0)",
        turnin = "Kommandant Folkar, im Verlies von Alcaz"
    }
    Q[95454] = {
        name = "Die Ehre der Kor'kron",
        note = "Folgequest von 'Kein Orc bleibt zurück' (95309).",
        objective = "Sucht im Verlies von Alcaz nach König Varian Wrynn.",
        pickup = "Kommandant Folkar, im Verlies von Alcaz",
        turnin = "Parfümierte Notiz, nach Blazeroar, im Verlies von Alcaz"
    }
    Q[96369] = {
        name = "Schlechte Nachrichten für Folkar",
        note = "Folgequest von 'Die Ehre der Kor'kron' (95454).",
        objective = "Berichtet Kommandant Folkar im Verlies von Alcaz, was Ihr herausgefunden habt.",
        pickup = "Parfümierte Notiz, nach Blazeroar, im Verlies von Alcaz",
        turnin = "Kommandant Folkar, im Verlies von Alcaz"
    }
    Q[95483] = {
        name = "Das muss Thrall wissen",
        note = "Abschluss der Horde-Questreihe im Verlies von Alcaz (nach 'Schlechte Nachrichten für Folkar').",
        objective = "Überbringt Thrall in Orgrimmar Nachricht über Varian Wrynns Schicksal.",
        pickup = "Kommandant Folkar, im Verlies von Alcaz",
        turnin = "Thrall, Tal der Weisheit, Orgrimmar (32.0, 37.8)"
    }
    Q[96334] = {
        name = "Blutrote Kopftücher",
        objective = "Betretet das Verlies von Alcaz und sammelt 8 blutrote Kopftücher von den menschlichen Wachen dort.",
        pickup = "Sergeant Ulka, vor dem Verlies von Alcaz, Marschen von Dustwallow (70.4, 19.0)",
        turnin = "Eitrigg, Feste Grommash, Orgrimmar (34.4, 38.6)"
    }
    Q[96332] = {
        name = "Ein wenig Vergeltung",
        objective = "Tötet 15 Soldaten der Strashaz und 8 Zauberinnen der Strashaz im Verlies von Alcaz und bringt Ca'zass' Kopf.",
        pickup = "Sergeant Ulka, vor dem Verlies von Alcaz, Marschen von Dustwallow (70.4, 19.0)",
        turnin = "Sergeant Ulka, vor dem Verlies von Alcaz, Marschen von Dustwallow (70.4, 19.0)"
    }
    Q[96376] = {
        name = "Staatsgeheimnisse",
        note = "Folgequest von 'Wertvoller als Gold' (96337).",
        objective = "Überbringt den Dokumentenkasten aus dem Verlies von Alcaz.",
        pickup = "Dokumentenkasten (aus 'Wertvoller als Gold')",
        turnin = "Orgrimmar"
    }
    -- Shaper's Terrace (Die Terrasse des Formers)
    Q[97049] = {
        name = "Essenz sickernder Schleime",
        objective = "Sammelt 8 Essenzen sickernder Schleime auf der Terrasse des Formers."
    }
    Q[95926] = {
        name = "Der dunkle Kristall",
        objective = "Sammelt ein farbloses entleertes Kristallfragment nahe dem achromatischen Kristall auf der Terrasse des Formers."
    }
    Q[95925] = {
        name = "Alles auf eine Karte",
        objective = "Schließt das Expeditionsziel der Allianz auf der Terrasse des Formers ab."
    }
    Q[95790] = {
        name = "Verständliche Forschung",
        objective = "Bergt Forschungsproben von der Terrasse des Formers."
    }
    Q[95924] = {
        name = "Keine Panik auf der... Grabungsstätte",
        objective = "Beseitigt die Gefahren und sammelt Proben auf der Terrasse des Formers."
    }
    -- Blackmaw Hold (Die Schwarzschlundfeste)
    Q[97327] = {
        name = "Schwarzschlundbeutel",
        objective = "Betretet die Schwarzschlundfeste und beschafft 5 Beutel der Schwarzmaul für Ekkal in den Ruinen von Eldarath in Azshara."
    }
    Q[92065] = {
        name = "Die Rückeroberung des Schwarzschlunds",
        objective = "Besiegt die verderbten Anführer in der Schwarzschlundfeste."
    }
    Q[92066] = {
        name = "Die Zwillingsbären",
        objective = "Stellt Euch den Zwillingsbären in der Schwarzschlundfeste."
    }
    Q[92067] = {
        name = "Fütterungszeit!",
        objective = "Schließt die Quest 'Fütterungszeit!' in der Schwarzschlundfeste ab."
    }
    Q[92070] = {
        name = "Ein verlorenes Andenken",
        objective = "Bergt Namas verlorenes Andenken in der Schwarzschlundfeste."
    }
    -- Krol'dok Stronghold (Feste Krol'dok)
    Q[94969] = {
        name = "Nie mehr Krol'dok!",
        objective = "Bezwingt die Anführer in der Feste Krol'dok."
    }
    Q[95056] = {
        name = "Nie mehr Krol'dok!",
        objective = "Bezwingt die Anführer in der Feste Krol'dok."
    }
    -- Classic Dungeons (Warcraft Forever Quests)
    Q[96773] = {
        name = "Das Auge des Kältebringers",
        objective = "Beschafft das Auge des Kältebringers aus den Hügeln von Razorfen."
    }
    Q[93604] = {
        name = "Agamaggans Blut",
        objective = "Bergt Agamaggans Blut in den Hügeln von Razorfen."
    }
    Q[93404] = {
        name = "Fäulnis und Bedauern",
        objective = "Läutert die Verderbnis in Maraudon."
    }
    Q[96776] = {
        name = "An'shes Strahlen",
        objective = "Bergt das strahlende Relikt aus den Tiefen von Maraudon."
    }
    Q[97197] = {
        name = "Fragment der Feuerlande",
        objective = "Bergt ein Fragment der Feuerlande aus den Blackrocktiefen."
    }
    Q[98325] = {
        name = "Blut und Donner",
        objective = "Beweist Eure Stärke in der Blackrockspitze."
    }
    Q[98685] = {
        name = "Buchband der Bindung",
        objective = "Bringt den Buchband der Bindung und die benötigten Reagenzien zu Wissenshüter Lydros im Athenaeum von Düsterbruch."
    }
    Q[98830] = {
        name = "Die zerbrochene Gleve",
        objective = "Bergt die zerbrochene Gleve aus Düsterbruch."
    }
    -- Excavation Site: Wetlands & Dalaran
    Q[95737] = {
        name = "Suche nach Caitlin",
        objective = "Findet Caitlin in der Ausgrabungsstätte: Sumpfland."
    }
    Q[96609] = {
        name = "Ein Geschmack von Heimat",
        objective = "Schließt das Hochelfen-Questziel für Dalaran ab."
    }
    Q[96812] = {
        name = "Dicker als Wasser",
        objective = "Schließt die Nachforschungen für Dalaran ab."
    }
    Q[96603] = {
        name = "Instabile Magie",
        objective = "Stabilisiert die arkanen Anomalien rund um Dalaran."
    }
    Q[-96908] = {
        name = "Schlechte Nachrichten für Folkar",
        objective = "Berichtet Kommandant Folkar, was Ihr herausgefunden habt."
    }
    Q[-96907] = {
        name = "Eine kleine Abrechnung",
        note = "Questgeber noch nicht bekannt. Bei einem Hordespieler gesehen; ob die Allianz diese Quest ebenfalls erhält, ist noch nicht bekannt.",
        objective = "Tötet 15 Soldaten der Strashaz und 8 Zauberinnen der Strashaz im Verlies von Alcaz und bringt Ca'zass' Kopf."
    }
    Q[-96906] = {
        name = "Blutrote Kopftücher",
        objective = "Betretet das Verlies von Alcaz und sammelt 8 blutrote Kopftücher von den menschlichen Wachen dort."
    }
    Q[-96905] = {
        name = "Die Ehre der Kor'kron",
        objective = "Sucht im Verlies von Alcaz nach König Varian Wrynn."
    }
    Q[-96904] = {
        name = "Kein Orc bleibt zurück",
        objective = "Findet Kommandant Folkar im Verlies von Alcaz."
    }
    Q[-96903] = {
        name = "Thrall muss es erfahren",
        objective = "Überbringt Thrall in Orgrimmar Nachricht über Varian Wrynns Schicksal."
    }
    Q[-96901] = {
        name = "Das Auge des Kältebringers",
        objective = "Beschafft das Auge des Kältebringers aus den Hügeln der Klingenhauer."
    }
    Q[17] = {
        name = "Reagenzsuche in Uldaman",
        objective = "Bringt zwölf magenta Funguskappen nach Thelsamar zu Ghak Healtouch."
    }
    Q[65] = {
        name = "Die Bruderschaft der Defias",
        objective = "Sprecht mit Wiley dem Schwarzen in Seenhain."
    }
    Q[132] = {
        name = "Die Bruderschaft der Defias",
        objective = "Bringt Wileys Notiz zu Gryan Starkmantel in Westfall zurück."
    }
    Q[135] = {
        name = "Die Bruderschaft der Defias",
        objective = "Bringt Wileys Notiz zu Meister Mathias Shaw in Sturmwind."
    }
    Q[141] = {
        name = "Die Bruderschaft der Defias",
        objective = "Bringt Shaws Bericht zu Gryan Starkmantel in Westfall."
    }
    Q[142] = {
        name = "Die Bruderschaft der Defias",
        note = "Der Bote der Defias patrouilliert auf den Straßen zwischen Mondbruch, dem Steinbruch an der Goldküste und Jangoschacht.",
        objective = "Spürt den Boten der Defias in Westfall auf und bringt seine Nachricht zu Gryan Starkmantel."
    }
    Q[155] = {
        name = "Die Bruderschaft der Defias",
        objective = "Eskortiert den Verräter der Defias, bis er das Versteck der Defias enthüllt, und kehrt anschließend zu Gryan Starkmantel zurück."
    }
    Q[166] = {
        name = "Die Bruderschaft der Defias",
        note = "Letzter Dungeonschritt der Questreihe „Die Bruderschaft der Defias“; schließt zuerst die vorherigen Schritte ab.",
        objective = "Besiegt Edwin van Cleef und beschafft seinen Kopf."
    }
    Q[167] = {
        name = "Oh Bruder...",
        note = "Der Vorarbeiter befindet sich in den Tunneln vor dem Instanzportal.",
        objective = "Beschafft Distelnessels Abzeichen von Vorarbeiter Distelnessel im untoten Seitentunnel."
    }
    Q[168] = {
        name = "Die Suche nach Andenken",
        note = "Der untote Seitentunnel liegt vor dem Instanzportal.",
        objective = "Sammelt 4 Gewerkschaftsausweise der Minenarbeiter von untoten Minenarbeitern in den Tunneln außerhalb der Instanz."
    }
    Q[203] = {
        name = "Die zweite Rebellion",
        objective = "Tötet 15 Dschungelkämpfer Kurzens."
    }
    Q[204] = {
        name = "Schlechte Medizin",
        objective = "Bringt 7 Dschungelheilmittel und 1 Giftfarnextrakt zu Feldwebel Yohwa."
    }
    Q[205] = {
        name = "Troll-Hexerei",
        objective = "Bringt 4 Fetische der Schädelspalter zu Bruder Nimetz."
    }
    Q[207] = {
        name = "Das Geheimnis um Kurzen",
        objective = "Findet die vier Trolltafeln an der Küste und im Üblen Riff und bringt die erste, zweite, dritte und vierte Trolllegende zurück."
    }
    Q[214] = {
        name = "Rote Seidenkopftücher",
        note = "Benötigt den Eskortschritt der Bruderschaft der Defias.",
        objective = "Sammelt 10 rote Seidenkopftücher von Defias in den Todesminen."
    }
    Q[261] = {
        name = "Auf dem Scharlachroten Pfad",
        objective = "Vernichtet 30 untote Verheerer und kehrt dann zu Bruder Anton auf die Nijelspitze zurück."
    }
    Q[275] = {
        name = "Schwärendes Land",
        objective = "Tötet 12 Sumpfkriecher und kehrt dann zu Rethiel dem Grünen Wächter zurück.",
        pickup = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland",
        turnin = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland"
    }
    Q[276] = {
        name = "Stapfende Pfoten",
        objective = "Tötet 15 Mooshide-Gnolle und 10 Mooshide-Mischlinge und kehrt dann zu Rethiel dem Grünen Wächter zurück.",
        pickup = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland",
        turnin = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland"
    }
    Q[277] = {
        name = "Feuer-Tabu",
        objective = "Bringt Rethiel dem Grünen Wächter 9 grobe Feuersteine.",
        pickup = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland",
        turnin = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland"
    }
    Q[303] = {
        name = "Der Dunkeleisenkrieg",
        objective = "Tötet 10 Dunkeleisenzwerge, 5 Tunnelgräber der Dunkeleisenzwerge, 5 Saboteure der Dunkeleisenzwerge und 5 Sprengmeister der Dunkeleisenzwerge bei Dun Modr."
    }
    Q[356] = {
        name = "Patrouille zur Rückendeckung",
        objective = "Tötet 8 blutende Schrecken und 8 wandernde Geister und meldet Euch dann wieder bei Linnea in ihrem Lager.",
        pickup = "Todeswache Linnea, Lager südöstlich von Brill, Tirisfal",
        turnin = "Todeswache Linnea, Lager südöstlich von Brill, Tirisfal"
    }
    Q[373] = {
        name = "Der nie verschickte Brief",
        note = "Startet eine Folgequestreihe, die mit Bazil Thredd weitergeht.",
        objective = "Bringt den Brief zum Stadtarchitekten in Sturmwind."
    }
    Q[377] = {
        name = "Verbrechen und Strafe",
        objective = "Tötet Dextren Ward im Verlies und bringt seine Hand zu Ratsherr Millstipe."
    }
    Q[378] = {
        name = "Tief empfundener Zorn",
        note = "Erfordert den Abschluss von „Der Krieg gegen die Dunkeleisenzwerge“, bevor diese Quest verfügbar wird.",
        objective = "Tötet Kam Tiefenzorn im Verlies und bringt seinen Kopf zu Motley Garmason."
    }
    Q[386] = {
        name = "Verbrechen lohnt sich nicht",
        objective = "Tötet Targorr den Schrecklichen im Verlies und bringt seinen Kopf zu Wache Berton."
    }
    Q[387] = {
        name = "Niederschlagung des Aufstandes",
        objective = "Tötet 10 Defiasgefangene, 8 Defiassträflinge und 8 Defiasaufständische im Verlies."
    }
    Q[388] = {
        name = "Die Farbe von Blut",
        objective = "Sammelt 10 rote Wollkopftücher von den Defias im Verlies."
    }
    Q[389] = {
        name = "Bazil Thredd",
        objective = "Sprecht mit Aufseher Thelwater vor dem Verlies."
    }
    Q[391] = {
        name = "Aufstand im Verlies",
        note = "Teil der Questreihe, die mit „Der nicht abgeschickte Brief“ von Edwin van Cleef in den Todesminen beginnt.",
        objective = "Tötet Bazil Thredd im Verlies und bringt seinen Kopf zu Warden Thelwater."
    }
    Q[447] = {
        name = "Rezept für den Tod",
        objective = "Sammelt 6 Herzen von ergrauten Bären und 6 Proben Huschendes Blut und bringt diese zu Meisterapotheker Faranell nach Undercity.",
        pickup = "Apotheker Renferrel, Das Grabmal, Silberwald",
        turnin = "Apothekermeister Faranell, Unterstadt"
    }
    Q[450] = {
        name = "Rezept für den Tod",
        objective = "Bergt Apotheker Berards Tagebuch aus Pyrewood und bringt es zu Apotheker Renferrel auf das Grabmal.",
        pickup = "Apothekermeister Faranell, Unterstadt",
        turnin = "Apotheker Renferrel, Das Grabmal, Silberwald"
    }
    Q[451] = {
        name = "Rezept für den Tod",
        objective = "Bringt 6 Proben Seeschleicher-Moos, 6 Proben Seekrabbler-Moos und einen verhärteten Tumor zu Meisterapotheker Faranell nach Undercity.",
        pickup = "Apotheker Renferrel, Das Grabmal, Silberwald",
        turnin = "Apothekermeister Faranell, Unterstadt"
    }
    Q[463] = {
        name = "Der Sumpfhüter",
        objective = "Findet Rethiel den Grünen Wächter im Sumpfland.",
        pickup = "Erster Maat Fitzsimmons, Hafen von Menethil, Sumpfland",
        turnin = "Rethiel der Grüne Wächter, Der Grüne Gürtel, Sumpfland"
    }
    Q[484] = {
        name = "Häute junger Krokilisken",
        objective = "Beschafft 4 Häute junger Krokilisken für James Halloran im Hafen von Menethil."
    }
    Q[544] = {
        name = "Gefängnis-Einbruch",
        note = "Nehmt gleichzeitig 'Schlüssel zur Stadt' bei Magus Wordeen Voidglare an.",
        objective = "Findet die vier abtrünnigen Verlassenen im Internierungslager von Lordamere, holt ihre Blutsteinartefakte zurück und kehrt zu Magus Wordeen Voidglare zurück.",
        pickup = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad",
        turnin = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad"
    }
    Q[545] = {
        name = "Patrouillen von Dalaran",
        objective = "Tötet 6 Beschwörer von Dalaran und 12 Elementarsklaven und kehrt zu Magus Wordeen Voidglare in Tarrens Mühle zurück.",
        pickup = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad",
        turnin = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad"
    }
    Q[629] = {
        name = "Das finstere Riff",
        objective = "Bringt eine Tafelscherbe zu Kin'weelay im Basislager von Grom'gol."
    }
    Q[704] = {
        name = "Agmonds Schicksal",
        note = "Die Urnen befinden sich in der äußeren Höhle von Uldaman vor dem Instanzportal.\n\nOptionale Einführungsquest:",
        objective = "Bringt Ausgrabungsleiter Ironband am Loch Modan 4 verzierte Steinurnen."
    }
    Q[709] = {
        name = "Lösung der Verdammnis",
        objective = "Bringt Theldurin dem Verirrten die Schrifttafel von Ryun'eh."
    }
    Q[720] = {
        name = "Ein Hoffnungsschimmer",
        objective = "Sucht Ausgrabungsleiter Ryedol und teilt ihm mit, dass Hammertoe Grez noch am Leben ist."
    }
    Q[721] = {
        name = "Ein Hoffnungsschimmer",
        objective = "Sucht in Uldaman nach Hammertoe Grez."
    }
    Q[722] = {
        name = "Amulett der Geheimnisse",
        objective = "Sucht Hammertoes Amulett und bringt es ihm nach Uldaman."
    }
    Q[723] = {
        name = "Ein Funken Hoffnung",
        objective = "Bringt Ausgrabungsleiter Ryedol im Ödland Hammertoes Amulett."
    }
    Q[724] = {
        name = "Ein Funken Hoffnung",
        objective = "Bringt Historiker Karnik in Ironforge Hammertoes Amulett."
    }
    Q[725] = {
        name = "Kunde über die Bedrohung breitet sich aus",
        objective = "Sucht Berater Belgrum und gebt ihm die Notiz."
    }
    Q[726] = {
        name = "Kunde über die Bedrohung breitet sich aus",
        objective = "Sprecht mit Historiker Karnik."
    }
    Q[738] = {
        name = "Sucht Agmond",
        objective = "Findet Agmond Eisenband in den Ausgrabungen im Ödland."
    }
    Q[739] = {
        name = "Murdaloc",
        objective = "Tötet Agmonds Mörder Murdaloc. Tötet 12 Knochenknacker der Steingrufttroggs. Erstattet Ausgrabungsleiter Ironband am Loch Modan Bericht."
    }
    Q[762] = {
        name = "Ein Botschafter des Bösen",
        objective = "Tötet den Botschafter Infernus in der Festung Angor und bringt Berater Belgrum in Ironforge einen Beweis seines Tod."
    }
    Q[865] = {
        name = "Raptorhörner",
        objective = "Sammelt 5 intakte Raptorhörner von Sonnenschuppen-Sichelklauen und bringt sie zu Mebok Mizzyrix."
    }
    Q[870] = {
        name = "Die vergessenen Teiche",
        objective = "Erkundet das Wasser der vergessenen Teiche nordwestlich des Wegekreuzes und erstattet anschließend Bericht."
    }
    Q[877] = {
        name = "Die brackige Oase",
        objective = "Bringt die getrockneten Samen zur stagnierenden Oase, testet sie an der Spalte und kehrt danach zu Tonga zurück."
    }
    Q[880] = {
        name = "Veränderte Wesen",
        objective = "Bringt Tonga Runentotem am Wegekreuz 8 veränderte Schnappkieferschildkrötenpanzer."
    }
    Q[914] = {
        name = "Anführer der Giftzähne",
        note = "Benötigt die Oasen-Questreihe im Brachland. Schließt „Die vergessenen Teiche“, „Die stagnierende Oase“ und „Veränderte Wesen“ ab und sprecht danach mit Hamuul Runentotem und Nara Wildmähne, bevor „Anführer des Giftzahns“ verfügbar wird.",
        objective = "Bringt Nara Wildmähne die Edelsteine von Kobrahn, Anacondra, Pythas und Serpentis."
    }
    Q[959] = {
        name = "Ärger auf den Docks",
        objective = "Beschafft den 99 Jahre alten Portwein von Mad Magglish in den Höhlen des Wehklagens."
    }
    Q[962] = {
        name = "Schlangenflaum",
        objective = "Sammelt 10 Schlangenflaum in den Höhlen des Wehklagens."
    }
    Q[971] = {
        name = "Wissen in der Tiefe",
        note = "Das Manuskript von Lorgalis befindet sich in einer beschädigten Eisenkiste unter Wasser im Teich von Ask'ar, in der nördlichen Nische direkt hinter Ghamoo-ras Schildkrötenraum.",
        objective = "Beschafft das Manuskript von Lorgalis aus der Tiefschwarzen Grotte."
    }
    Q[1013] = {
        name = "Das Buch von Ur",
        objective = "Bringt Hüter Bel'dugur das Buch von Ur aus Burg Schattenfang."
    }
    Q[1014] = {
        name = "Arugal muss sterben",
        note = "Die aktuellen Forever-Questdaten führen außerdem „Arkane Intelligenz“ als erlernte Belohnung auf.",
        objective = "Tötet Erzmagier Arugal und bringt seinen Kopf zu Dalar Morgenweber."
    }
    Q[1048] = {
        name = "In das Scharlachrote Kloster",
        note = "Herod befindet sich in der Waffenkammer, Loksey in der Bibliothek, Mograine und Whitemane in der Kathedrale.",
        objective = "Tötet Hochinquisitor Whitemane, den Scharlachroten Kommandant Mograine, Herod, den Scharlachroten Helden sowie den Hundemeister Loksey und meldet Euch dann wieder bei Varimathras in Undercity.",
        pickup = "Varimathras, Unterstadt",
        turnin = "Varimathras, Unterstadt"
    }
    Q[1049] = {
        name = "Kompendium der Gefallenen",
        objective = "Holt das 'Kompendium der Gefallenen' aus dem Kloster in Tirisfal und bringt es zu Sage Truthseeker in Thunder Bluff."
    }
    Q[1050] = {
        name = "Mythologie der Titanen",
        objective = "Holt die 'Mythologie der Titanen' aus dem Kloster und bringt die der Bibliothekarin Mae Paledust in Ironforge."
    }
    Q[1051] = {
        name = "Vorrels Rache",
        objective = "Bringt Vorrel Sengutz' Ehering (von Nancy Vishas) zu Monika Sengutz in Tarrens Mühle."
    }
    Q[1052] = {
        name = "Auf dem Scharlachroten Pfad",
        objective = "Bringt Raleigh dem Andächtigen in Southshore Bruder Antons Empfehlungsschreiben."
    }
    Q[1053] = {
        name = "Im Namen des Lichts",
        note = "Herod befindet sich in der Waffenkammer, Loksey in der Bibliothek, Mograine und Whitemane in der Kathedrale.\n\nOptionale Einführungsquest:",
        objective = "Tötet Hochinquisitor Whitemane, den Scharlachroten Kommandant Mograine, Herod, den Scharlachroten Helden sowie den Hundemeister Loksey und meldet Euch dann wieder bei Raleigh dem Andächtigen in Southshore.",
        pickup = "Raleigh der Andächtige, Süderstade",
        turnin = "Raleigh der Andächtige, Süderstade"
    }
    Q[1098] = {
        name = "Todespirscher in Shadowfang",
        objective = "Findet Todespirscher Adamant und Todespirscher Vincent in Burg Schattenfang."
    }
    Q[1100] = {
        name = "Lonebrows Tagebuch",
        objective = "Lest Henrig Einzelbraues Tagebuch und bringt es zu Falfindel Wegwärter in Thalanaar."
    }
    Q[1101] = {
        name = "Die Greisin des Krals",
        objective = "Bringt Klingenflankes Medaillon zu Falfindel Wegwahrer in Thalanaar."
    }
    Q[1102] = {
        name = "Ein schreckliches Schicksal",
        objective = "Bringt Klingenflankes Herz zu Auld Steinspitz in Donnerfels."
    }
    Q[1109] = {
        name = "Go, Go, Guano!",
        objective = "Bringt 1 Haufen Kralguano von den Fledermäusen des Krals zu Großapotheker Faranell."
    }
    Q[1113] = {
        name = "Herzen des Eifers",
        note = "Klosterweite Sammelquest: Jeder Scharlachrote Humanoide auf dem Weg durch das Kloster kann Herzen des Eifers fallen lassen.",
        objective = "Bringt 20 Herzen des Eifers aus dem Scharlachroten Kloster zu Großapotheker Faranell."
    }
    Q[1139] = {
        name = "Die verlorene Tafel des Willens",
        objective = "Sucht die Tafel des Willens und bringt sie zu Berater Belgrum in Ironforge."
    }
    Q[1142] = {
        name = "Die Sterblichkeit schwindet",
        objective = "Findet Treshalas Anhänger und bringt ihn zu Treshala Fallowbrook in Darnassus."
    }
    Q[1144] = {
        name = "Willix der Importeur",
        objective = "Eskortiert Willix den Importeur aus dem Kral der Klingenhauer."
    }
    Q[1149] = {
        name = "Test des Glaubens",
        objective = "Wenn Ihr festen Glaubens seid, dann springt von den Planken über Tausend Nadeln."
    }
    Q[1150] = {
        name = "Test der Belastbarkeit",
        objective = "Bringt Grenkas Klaue zu Dorn Plainstalker in Tausend Nadeln."
    }
    Q[1151] = {
        name = "Test der Kraft",
        objective = "Bringt Fragmente von Rok'Alim zu Dorn Plainstalker in Tausend Nadeln."
    }
    Q[1152] = {
        name = "Test der Lehre",
        objective = "Sucht Braug Dimspirit in der Nähe des Eingangs zum Steinkrallenpfad im Steinkrallengebirge."
    }
    Q[1154] = {
        name = "Test der Lehre",
        objective = "Sucht das 'Vermächtnis der Aspekte' und bringt es zu Braug Dimspirit in der Nähe des Eingangs zum Steinkrallenpfad im Steinkrallengebirge zurück."
    }
    Q[1159] = {
        name = "Test der Lehre",
        objective = "Sucht Parqual Fintallas in Undercity."
    }
    Q[1160] = {
        name = "Test der Lehre",
        objective = "Sucht Die Anfänge der Bedrohung durch die Untoten und bringt es zu Parqual Fintallas in Undercity."
    }
    Q[1198] = {
        name = "Auf der Suche nach Thaelrid",
        objective = "Findet Argentumwache Thaelrid in der Tiefschwarzen Grotte."
    }
    Q[1199] = {
        name = "Die Twilight fallen",
        objective = "Sammelt 10 Schattenhammeranhänger von Mitgliedern des Schattenhammers in der Tiefschwarzen Grotte."
    }
    Q[1200] = {
        name = "Schurkerei in Blackfathom",
        objective = "Besiegt Schattenlord Kelris und beschafft den Kopf von Kelris."
    }
    Q[1221] = {
        name = "Blaulaubknollen",
        objective = "Ruft mit der Kiste mit Löchern eine Schnüffelnasenratte und lasst sie mit dem Kommandostab 6 Blaublattknollen finden. Bringt sie mit Stab und Kiste zu Mebok Mizzyrix zurück."
    }
    Q[1275] = {
        name = "Erforschung der Verderbnis",
        note = "Folgt auf „Die Verderbnis in der Ferne“.",
        objective = "Sammelt 8 verderbte Hirnstämme von Kreaturen in der Tiefschwarzen Grotte."
    }
    Q[1360] = {
        name = "Wiederbeschaffte Schätze",
        objective = "Holt Krom Stoutarms wertvollen Besitz aus seiner Truhe in der nördlichen Bankenhalle von Uldaman und bringt den Schatz zu ihm nach Ironforge."
    }
    Q[1394] = {
        name = "Letzte Überfahrt",
        objective = "Diese Quest wird im Gebiet AUSSERHALB der Hügel der Klingenhauer abgeschlossen."
    }
    Q[1424] = {
        name = "Tränenteich",
        objective = "Fel'Zerul in Stonard möchte, dass Ihr 10 Artefakte der Atal'ai sammelt."
    }
    Q[1429] = {
        name = "Der Verbannte der Atal'ai",
        objective = "Bringt das Artefaktbündel der Atal'ai zu dem Verbannten der Atal'ai ins Hinterland."
    }
end)()
;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[1444] = {
        name = "Rückkehr zu Fel'Zerul",
        objective = "Kehrt zu Fel'Zerul in Stonard zurück."
    }
    Q[1445] = {
        name = "Der Tempel von Atal'Hakkar",
        note = "Sammelt 20 Fetische von Hakkar von den Trollen der Atal'ai; auch die Trolle im äußeren Tempel lassen sie fallen.",
        objective = "Sammelt 20 Fetische von Hakkar und bringt sie zu Fel'Zerul in Stonard."
    }
    Q[1446] = {
        name = "Jammal'an der Prophet",
        note = "Tötet die sechs Trollwächter auf den oberen Balkonen, um Jammal'ans Barriere aufzuheben, und bringt anschließend seinen Kopf zurück.",
        objective = "Der Verbannte der Atal'ai im Hinterland möchte den Kopf von Jammal'an."
    }
    Q[1448] = {
        name = "Auf der Suche nach dem Tempel",
        objective = "Brohann Caskbelly in Stormwind möchte, dass Ihr den Tempel von Atal'Hakkar sucht."
    }
    Q[1449] = {
        name = "Ins Hinterland",
        objective = "Sprecht mit dem obersten Than, Falstad Wildhammer, in Aerie Peak im Hinterland."
    }
    Q[1450] = {
        name = "Greifenmeister Talonaxe",
        objective = "Sprecht mit Greifenmeister Talonaxe im Horst bei Aerie Peak."
    }
    Q[1451] = {
        name = "Rhapsody-Shindigger",
        objective = "Sucht Rhapsody Shindigger im Hinterland."
    }
    Q[1452] = {
        name = "Rhapsodys Kalimdor-Cocktail",
        objective = "Rhapsody Shindigger im Hinterland möchte, dass Ihr ihm 3 Muskelmägen eines Roc, 3 Groddoc-Lebern und 3 Eisenfelllebern bringt."
    }
    Q[1469] = {
        name = "Rhapsodys Geschichte",
        objective = "Bringt das Schrifttafelfragment der Atal'ai zu Brohann Caskbelly in Stormwind."
    }
    Q[1475] = {
        name = "Im Tempel von Atal'Hakkar",
        note = "Sammelt 10 Tafeln der Atal'ai im Tempel; auch die Tafeln im äußeren Tempel zählen.",
        objective = "Sammelt 10 Schrifttafeln der Atal'ai für Brohann Caskbelly in Stormwind."
    }
    Q[1486] = {
        name = "Deviatbälge",
        objective = "Bringt Nalpak 20 Deviatbälge."
    }
    Q[1487] = {
        name = "Ausrottung der Deviat",
        objective = "Tötet 7 Deviatverheerer, 7 Deviatvipern, 7 Deviatschlurfer und 7 Deviatschreckenszähne."
    }
    Q[1489] = {
        name = "Hamuul Runetotem",
        objective = "Sprecht mit Hamuul Runentotem auf der Anhöhe der Ältesten in Donnerfels."
    }
    Q[1490] = {
        name = "Nara Wildmane",
        objective = "Sprecht mit Nara Wildmähne in Donnerfels."
    }
    Q[1491] = {
        name = "Klugheitstränke",
        objective = "Bringt Mebok Mizzyrix 6 Portionen Wehklagende Essenz."
    }
    Q[1651] = {
        name = "Der Foliant der Ehre",
        objective = "Verteidigt Daphne Stilwell vor dem Angriff der Defias. Keiner Eurer Geister darf aus seinen irdischen Fesseln befreit werden, wenn Ihr erfolgreich sein wollt. Sprecht erneut mit Daphne Stilwell, wenn Ihr erfolgreich wart."
    }
    Q[1652] = {
        name = "Der Foliant der Ehre",
        objective = "Sprecht mit Duthorian Rall in Stormwind."
    }
    Q[1653] = {
        name = "Die Prüfung der Rechtschaffenheit",
        objective = "Sprecht mit Jordan Stilwell in Ironforge."
    }
    Q[1654] = {
        name = "Die Prüfung der Rechtschaffenheit",
        objective = "Sucht mit Jordans Waffennotizen etwas Weißsteineichenholz, Bailors aufbereitete Erzlieferung, Jordans Schmiedehammer und einen Kor-Edelstein und bringt alles zusammen zu Jordan Stilwell in Ironforge."
    }
    Q[1740] = {
        name = "Die Kugel von Soran'ruk",
        note = "Hexenmeister-Klassenquest. Die Fragmente stammen aus Burg Schattenfang und der Tiefschwarzen Grotte.",
        objective = "Findet 3 Fragmente von Soran'ruk und 1 großes Fragment von Soran'ruk und bringt sie zu Doan Karhan zurück."
    }
    Q[1806] = {
        name = "Die Prüfung der Rechtschaffenheit",
        objective = "Wartet, bis Jordan Stilwell eine Waffe für Euch geschmiedet hat."
    }
    Q[1954] = {
        name = "Die Höllenkugel",
        objective = "Bringt eine Höllenkugel zu Tabetha in den Marschen von Dustwallow."
    }
    Q[1955] = {
        name = "Die Austreibung",
        objective = "Tötet den Dämon der Kugel und sprecht dann mit Tabetha."
    }
    Q[1956] = {
        name = "Macht in Uldaman",
        note = "Magier-Klassenquest. Der Obsidianschildwache bewacht den Hintereingang von Uldaman. Geht weiter mit „Manawogen“ für die Himmelskugel oder den Himmelsstab.",
        objective = "Beschafft Euch eine Obsidiankraftquelle und bringt sie in die Marschen von Dustwallow zu Tabetha."
    }
    Q[2040] = {
        name = "Unterirdischer Angriff",
        note = "Folgt auf „Sprecht mit Shoni“.",
        objective = "Beschafft das Gnoam-Sprecklesprocket von Sneeds Schredder."
    }
    Q[2198] = {
        name = "Die zerrissene Halskette",
        objective = "Sucht nach dem Erschaffer der zerrissenen Halskette, um etwas über ihren möglichen Wert zu erfahren."
    }
    Q[2199] = {
        name = "Lehren haben ihren Preis",
        objective = "Bringt fünf Silberbarren zu Talvash del Kissel in Ironforge."
    }
    Q[2200] = {
        name = "Rückkehr nach Uldaman",
        objective = "Sucht in Uldaman nach Hinweisen auf den momentanen Zustand von Talvashs Halskette. Der getötete Paladin, den Talvash erwähnte, hatte die Kette zuletzt."
    }
    Q[2201] = {
        name = "Suche nach den Edelsteinen",
        objective = "Findet den Rubin, den Saphir und den Topas, die in ganz Uldaman verstreut sind. Wenn Ihr sie habt, wendet Euch aus der Ferne an Talvash del Kissel, indem Ihr die Wahrsagephiole nutzt, die er Euch zuvor gegeben hat."
    }
    Q[2202] = {
        name = "Reagenzsuche in Uldaman",
        objective = "Bringt 12 magenta Funguskappen nach Kargath zu Jarkal Mossmeld."
    }
    Q[2204] = {
        name = "Restaurierung der Halskette",
        note = "Die Energiequelle wird von Archaedas fallen gelassen. Der Abschluss schaltet „Talvashs verstärkende Halskette“ frei.",
        objective = "Besorgt Euch eine Kraftquelle vom mächtigsten Konstrukt, das Ihr in Uldaman finden könnt, und liefert sie bei Talvash del Kissel in Ironforge ab."
    }
    Q[2240] = {
        name = "Die geheime Kammer",
        note = "Optionale Einführungsquest:",
        objective = "Lest Baelogs Tagebuch, erforscht die geheime Kammer und erstattet dann Ausgrabungsleiter Stormpike Bericht."
    }
    Q[2258] = {
        name = "Reagenzien-Suche im Ödland",
        objective = "Bringt Jarkal Mossmeld in Kargath im Ödland 5 Bussard-Mägen, 10 Klippenkojoten-Fangzähne und 5 Felselementarsplitter."
    }
    Q[2278] = {
        name = "Die Platinscheiben",
        objective = "Sprecht mit dem Steinbehüter und findet heraus, welche uralten Lehren er aufbewahrt. Sobald Ihr alles erfahren habt, was er weiß, aktiviert die Scheiben von Norgannon."
    }
    Q[2279] = {
        name = "Die Platinscheiben",
        note = "Sprecht zuerst mit dem Steinwächter und aktiviert die Scheiben. Gebt danach den Belohnungsgutschein bei Dinita Steinmantel in der Schatzkammer von Eisenschmiede ab und wählt Eure Belohnung.",
        objective = "Bringt die Miniaturausgabe der Scheiben von Norgannon zur Forscherliga nach Ironforge."
    }
    Q[2280] = {
        name = "Die Platinscheiben",
        note = "Sprecht zuerst mit dem Steinwächter und aktiviert die Scheiben. Gebt danach den Belohnungsgutschein bei Bena Winterhuf in Donnerfels ab und wählt Eure Belohnung.",
        objective = "Bringt die Miniaturausgabe der Scheiben von Norgannon zu einem der Weisen von Thunder Bluff."
    }
    Q[2283] = {
        name = "Wiederbeschaffung der Halskette",
        objective = "Sucht in der Grabungsstätte von Uldaman nach einer wertvollen Halskette und bringt sie nach Orgrimmar zu Dran Droffers. Die Halskette ist vielleicht beschädigt."
    }
    Q[2284] = {
        name = "Wiederbeschaffung der Halskette, Teil 2",
        objective = "Sucht in den Tiefen von Uldaman nach einem Hinweis auf den Verbleib der Edelsteine."
    }
    Q[2318] = {
        name = "Übersetzung des Tagebuchs",
        objective = "Sucht jemanden, der das Tagebuch des Paladins übersetzen kann. Der nächstgelegene Ort, wo Ihr so jemanden finden könntet, ist Kargath im Ödland."
    }
    Q[2338] = {
        name = "Übersetzung des Tagebuchs",
        objective = "Leiht Jarkal die Halskette. Im Gegenzug wird er das Tagebuch für Euch übersetzen."
    }
    Q[2339] = {
        name = "Findet die Edelsteine und die Kraftquelle",
        note = "Der Saphir wird von Grimlok und die Energiequelle von Archaedas fallen gelassen.",
        objective = "Beschafft in Uldaman alle drei Edelsteine sowie eine Kraftquelle für die Halskette und bringt sie anschließend zu Jarkal Mossmeld nach Kargath. Jarkal glaubt, dass sich eine Kraftquelle vielleicht im stärksten Konstrukt in Uldaman findet."
    }
    Q[2342] = {
        name = "Wiederbeschaffte Schätze",
        objective = "Holt Patrick Garretts Familienschatz aus der Truhe der Familie in der südlichen Bankenhalle von Uldaman und bringt diesen zu ihm nach Undercity."
    }
    Q[2418] = {
        name = "Kraftsteine",
        note = "Die Kraftsteine werden von Schattenschmiedezwergen in der äußeren Höhle fallen gelassen.",
        objective = "Bringt Rigglefuzz im Ödland 8 Kraftsteine aus Dentrium und 8 Kraftsteine aus An'Alleum."
    }
    Q[2500] = {
        name = "Reagenzien-Suche im Ödland",
        objective = "Beschafft die Reagenzien, die Ghak Healtouch aus dem Ödland braucht, und bringt sie ihm nach Thelsamar."
    }
    Q[2768] = {
        name = "Wünschel-mato-Rute",
        note = "Der Stab wird von Feldwebel Bly nach dem Pyramiden-Event fallen gelassen.",
        objective = "Bringt die Wünschel-mato-Rute nach Gadgetzan zu Chefingenieur Bilgewhizzle."
    }
    Q[2770] = {
        name = "Gahz'rilla",
        note = "Optionale Einführungsquest:",
        objective = "Bringt Wizzle Brassbolts in der schimmernden Ebene Gahz'rillas energiegeladene Schuppe."
    }
    Q[2841] = {
        name = "Maschinenkriege",
        objective = "Beschafft die Bohrturmpläne und Thermapluggs Safekombination und bringt sie zu Nogg in Orgrimmar."
    }
    Q[2842] = {
        name = "Chefingenieur Scooty",
        objective = "Sprecht mit Scooty in Beutebucht."
    }
    Q[2843] = {
        name = "Gnomer-weeeeg!",
        objective = "Wartet, bis Scooty den Goblintransponder kalibriert hat."
    }
    Q[2846] = {
        name = "Tiara der Tiefen",
        note = "Die Tiara wird von Hydromantin Velratha fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt die Tiara der Tiefen zu Tabetha in den Marschen von Dustwallow."
    }
    Q[2865] = {
        name = "Skarabäuspanzerschalen",
        note = "Optionale Einführungsquest:",
        objective = "Bringt Tran’rek in Gadgetzan 5 unbeschädigte Skarabäuspanzerschalen."
    }
    Q[2904] = {
        name = "Eine schöne Bescherung",
        objective = "Eskortiert Kernobee zum Ausgang des Uhrwerkgangs und erstattet dann Scooty in Beutebucht Bericht."
    }
    Q[2922] = {
        name = "Rettet Techbots Hirn!",
        objective = "Bringt Techbots Speicherkern zu Tüftlermeister Funkenschmied in Eisenschmiede."
    }
    Q[2924] = {
        name = "Grundlegende Artifixe",
        objective = "Bringt 12 essenzielle Artefakte zu Klockmort Schraubspanner in Eisenschmiede."
    }
    Q[2926] = {
        name = "Gnogaine",
        objective = "Benutzt die leere bleierne Sammelphiole an verstrahlten Eindringlingen oder Plünderern und bringt die volle Phiole zu Ozzie Togglevolt zurück."
    }
    Q[2928] = {
        name = "Gyrobohrmatische Exkavation",
        objective = "Bringt 24 robomechanische Innereien zu Shoni in Sturmwind."
    }
    Q[2929] = {
        name = "Der große Verrat",
        objective = "Tötet Robogenieur Thermaplugg und kehrt zu Hochtüftler Mekkadrill zurück."
    }
    Q[2930] = {
        name = "Datenrettung",
        objective = "Bringt eine prismatische Lochkarte zu Meistermechaniker Gussrohr in Eisenschmiede."
    }
    Q[2933] = {
        name = "Giftflaschen",
        objective = "Bringt eine Giftflasche zu einem Apotheker nach Tarrens Mühle."
    }
    Q[2934] = {
        name = "Unbeschädigter Giftbeutel",
        objective = "Bringt Apotheker Lydon in Tarrens Mühle einen unbeschädigten Giftbeutel."
    }
    Q[2935] = {
        name = "Konsultiert Meister Gadrin",
        objective = "Sprecht mit Meister Gadrin in Sen'jin."
    }
    Q[2936] = {
        name = "Der Spinnengott",
        note = "Die Tafel von Theka befindet sich im Raum von Theka dem Märtyrer.",
        objective = "Lest von der Schrifttafel des Theka, um den Namen des Spinnengottes der Witherbark zu erfahren, und kehrt dann zu Meister Gadrin zurück."
    }
    Q[2945] = {
        name = "Schmutzverkrusteter Ring",
        objective = "Findet einen Weg, den Schmutz vom schmutzverkrusteten Ring zu entfernen (benutzt den Glitzermatic 5200)."
    }
    Q[2947] = {
        name = "Die Rückkehr des Rings",
        objective = "Bringt den glänzenden Goldring zu Talvash del Kissel in Eisenschmiede.",
        pickup = "Der Glitzermatic 5200, in Gnomeregan",
        turnin = "Talvash del Kissel, Mystikerviertel, Eisenschmiede"
    }
    Q[2948] = {
        name = "Gnomen-Verbesserungen",
        objective = "Bringt Talvash del Kissel in Eisenschmiede den glänzenden Goldring, einen Silberbarren, einen Moosachat und 30 Silbermünzen."
    }
    Q[2949] = {
        name = "Die Rückkehr des Rings",
        objective = "Bringt den glänzenden Goldring zu Nogg in Orgrimmar.",
        pickup = "Der Glitzermatic 5200, in Gnomeregan",
        turnin = "Nogg, Tal der Ehre, Orgrimmar"
    }
    Q[2950] = {
        name = "Noggs Ringerneuerung",
        objective = "Bringt Nogg in Orgrimmar den glänzenden Goldring, einen Silberbarren, einen Moosachat und 30 Silbermünzen."
    }
    Q[2951] = {
        name = "Der Funkelmat 5200!",
        objective = "Legt einen schmutzverkrusteten Gegenstand in den Glitzermatic 5200 und werft drei Silbermünzen ein, um die Maschine zu starten."
    }
    Q[2962] = {
        name = "Das einzige Heilmittel ist mehr grünes Leuchten",
        objective = "Bringt hochwirksamen radioaktiven Fallout und die schwere bleierne Sammelphiole zu Ozzie. Der Fallout zerfällt schnell."
    }
    Q[2988] = {
        name = "Käfige der Witherbark",
        objective = "Durchsucht die Käfige in den beiden Dörfern der Witherbark und kehrt dann zu Greifenmeister Talonaxe zurück."
    }
    Q[2989] = {
        name = "Der Altar von Zul",
        objective = "Überprüft die Oberfläche des Altars von Zul und kehrt dann zu Greifenmeister Talonaxe zurück."
    }
    Q[2990] = {
        name = "Thadius Grimshade",
        objective = "Bringt Scharfschnabels Feder zu Thadius Grimshade in die verwüsteten Lande."
    }
    Q[2991] = {
        name = "Nekrums Medaillon",
        note = "Das Medaillon wird von Nekrum der Ausweider fallen gelassen.",
        objective = "Bringt Thadius Grimshade in den verwüsteten Landen Nekrums Medaillon."
    }
    Q[3042] = {
        name = "Trollaushärter",
        objective = "Bringt 20 Phiolen Trollaushärter zu Trenton Lighthammer in Gadgetzan."
    }
    Q[3341] = {
        name = "Das Ende bringen",
        objective = "Andrew Brownell will, dass Ihr Amnennar den Kältebringer tötet und ihm dessen Schädel bringt.",
        pickup = "Andrew Brownell, Unterstadt",
        turnin = "Andrew Brownell, Unterstadt"
    }
    Q[3373] = {
        name = "Die Essenz des Eranikus",
        objective = "Legt die Essenz von Eranikus in den Essenzborn, der sich in dem Versunkenen Tempel in seinem Unterschlupf befindet."
    }
    Q[3444] = {
        name = "Der runde Stein",
        objective = "Holt den runden Stein aus Marvon Rivetseekers Werkstatt in Ratchet."
    }
    Q[3446] = {
        name = "In die Tiefen",
        note = "Untersucht den Altar von Hakkar im Untergeschoss des Tempels. Beginnt bei Marvon Nietensucher nach „Der Steinkreis“.",
        objective = "Sucht den Altar von Hakkar im Versunkenen Tempel in den Sümpfen des Elends."
    }
    Q[3447] = {
        name = "Das Geheimnis des Kreises",
        note = "Aktiviert die Statuen rund um den Kreis in der richtigen Reihenfolge, um Atal'alarion zu beschwören.",
        objective = "Reist zum Versunkenen Tempel und enthüllt das Geheimnis, das sich in dem Kreis der Statuen verbirgt."
    }
    Q[3520] = {
        name = "Kreischergeister",
        objective = "Fangt die Geister von 3 Kreischern in Feralas ein und kehrt dann zu Yeh'kinya in Steamwheedle zurück."
    }
    Q[3523] = {
        name = "Geißel der Niederungen",
        objective = "Wenn Ihr Belnistrasz helfen wollt, sprecht noch einmal mit ihm und übergebt ihm den Schwurstein, den er Euch gab.",
        pickup = "Belnistrasz, Hügel von Razorfen",
        turnin = "Belnistrasz, Hügel von Razorfen"
    }
    Q[3525] = {
        name = "Ausschalten des Götzen",
        note = "Während des Rituals greifen Wellen von Untoten an. Sprecht danach mit der Kohlenpfanne nahe dem Götzen, um die Quest abzuschließen.",
        objective = "Begleitet Belnistrasz zum Götzen der Stacheleber in den Hügeln von Razorfen. Beschützt Belnistrasz, während er das Ritual durchführt, um den Götzen auszuschalten.",
        pickup = "Belnistrasz, Hügel von Razorfen"
    }
    Q[3527] = {
        name = "Die Prophezeiung von Mosh'aru",
        note = "Die Tafeln werden von Theka dem Märtyrer und Hydromantin Velratha fallen gelassen.",
        objective = "Bringt die erste und die zweite Mosh'aru-Schrifttafel zu Yeh'kinya nach Tanaris."
    }
    Q[3528] = {
        name = "Der Gott Hakkar",
        note = "Füllt das Ei von Hakkar mithilfe der Blutwächter der Hakkari, um den Avatar von Hakkar zu beschwören.",
        objective = "Bringt das gefüllte Ei von Hakkar zu Yeh'kinya nach Tanaris."
    }
    Q[3636] = {
        name = "Das Licht bringen",
        objective = "Erzbischof Benedictus will, dass Ihr Amnennar den Kältebringer in den Hügeln von Razorfen tötet.",
        pickup = "Erzbischof Benedictus, Sturmwind",
        turnin = "Erzbischof Benedictus, Sturmwind"
    }
    Q[3701] = {
        name = "Die glimmenden Ruinen von Thaurissan",
        objective = "Begebt Euch zu den Ruinen von Thaurissan in der brennenden Steppe und sammelt Informationen über die Thaurissan-Relikte. Kehrt zur königlichen Historikerin Archesonus zurück, wenn Ihr die Informationen besorgt habt."
    }
    Q[3702] = {
        name = "Die glimmenden Ruinen von Thaurissan",
        objective = "Hört die Erzählung der königlichen Historikerin Archesonus über die Geschichte von Thaurissan."
    }
    Q[3801] = {
        name = "Dunkeleisenerbe",
        objective = "Sprecht mit Franclorn Forgewright, wenn Ihr daran interessiert seid, einen Schlüssel für die Hauptstadt zu erhalten."
    }
    Q[3802] = {
        name = "Dunkeleisenerbe",
        note = "Sprecht als Geist (tot) mit Franclorns Geist. Tötet Fineous Dunkelvire für Eisenfel und legt ihn auf Franclorns Denkmal beim Ring des Gesetzes. Der Schlüssel zur Schattenschmiede öffnet Abkürzungen in den Schwarzfelstiefen.",
        objective = "Erschlagt Fineous Darkvire und bergt den großen Hammer Ironfel. Bringt Ironfel zum Schrein von Thaurissan und legt ihn auf die Statue von Franclorn Forgewright."
    }
    Q[3906] = {
        name = "Disharmonie der Flamme",
        objective = "Reist zum Steinbruch am Blackrock und tötet Übermeister Pyron. Kehrt zu Thunderheart zurück, sobald Ihr den Auftrag erledigt habt."
    }
    Q[3907] = {
        name = "Disharmonie des Feuers",
        note = "Tötet Lord Incendius am Schwarzen Amboss in den Schwarzfelstiefen und bringt die Tafel von Kurniya zurück.",
        objective = "Betretet die Blackrocktiefen und spürt Lord Incendius auf. Tötet ihn und bringt jegliche Informationsquelle, die Ihr finden könnt, zu Thunderheart."
    }
    Q[3981] = {
        name = "Kommandant Gor'shak",
        objective = "Sucht Kommandant Gor'shak in den Blackrocktiefen. Ihr erinnert Euch, dass auf dem primitiv gezeichneten Bild des Orcs auch Gitter vor dem Gesicht zu sehen waren. Vielleicht solltet Ihr nach einer Art Gefängnis suchen."
    }
    Q[3982] = {
        name = "Was ist los?",
        objective = "Verteidigt Gor'shak."
    }
    Q[4001] = {
        name = "Was ist los?",
        objective = "Sprecht mit Kharan Mighthammer und sammelt Informationen über die Entführung von Prinzessin Moira Bronzebeard. Bringt diese Informationen dann zu Thrall nach Orgrimmar. Ihr erinnert Euch, dass Gor'shak gesagt hat, Kharan werde in einer Zelle in seiner Nähe festgehalten."
    }
    Q[4002] = {
        name = "Das östliche Königreich",
        objective = "Sprecht mit Thrall, wenn Ihr bereit seid, die von ihm geplante Mission zu übernehmen."
    }
    Q[4003] = {
        name = "Die königliche Rettung",
        note = "Haltet Prinzessin Moira am Leben und sprecht mit ihr, nachdem Imperator Thaurissan besiegt wurde. Ihre Folgequest „Ist die Prinzessin gerettet?“ schickt Euch für die Belohnung zurück zu Thrall.",
        objective = "Tötet Imperator Dagran Thaurissan und befreit Prinzessin Moira Bronzebeard von seinem bösen Zauber."
    }
    Q[4024] = {
        name = "Eine Kostprobe der Flamme",
        note = "Zeigt Cyrus zuerst eine Häutung des schwarzen Drachenschwarms („Ein Vorgeschmack auf die Flamme“ oder tötet den Drachen, den er ruft). Tötet dann Bael'Gar und benutzt die veränderte Häutung an seinen Überresten, um die eingeschlossene feurige Essenz zu erhalten.",
        objective = "Begebt Euch in die Blackrocktiefen und tötet Bael'Gar. Ihr wisst lediglich, dass der Riese irgendwo in den Blackrocktiefen haust. Vergesst nicht, die veränderte Haut des schwarzen Drachenschwarms mit Bael'Gars Überresten zu benutzen und damit die feurige Essenz einzufangen. Bringt die eingeschlossene feurige Essenz zu Cyrus Therepentous zurück."
    }
    Q[4061] = {
        name = "Aufstieg der Maschinen",
        objective = "Begebt Euch in die brennende Steppe und beschafft für Theodora Mulvadania 10 gerissene Elementarsplitter. Euch fällt ein, dass Theodora gesagt hat, die Golems und Elementare in der Gegend seien eine gute Quelle für solche Splitter."
    }
    Q[4062] = {
        name = "Aufstieg der Maschinen",
        objective = "Bringt die Elementarsplitterprobe zu Lotwil Veriatus. Ihr erinnert Euch, dass Theodora sagte, Lotwil sei in einem Lager im Osten stationiert."
    }
    Q[4063] = {
        name = "Aufstieg der Maschinen",
        note = "Tötet Golemlord Argelmach für seinen Kopf und sammelt 10 intakte Elementarkerne von den Konstrukten, die ihn bewachen.",
        objective = "Sucht und tötet Golemlord Argelmach. Bringt Lotwil seinen Kopf. Außerdem müsst Ihr 10 intakte Elementarkerne von den Wuthäschergolems und Kriegshetzerkonstrukten, die Argelmach beschützen, beschaffen. Das wisst Ihr, weil Ihr übernatürliche Fähigkeiten habt."
    }
end)()
;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[4081] = {
        name = "SOFORT TÖTEN: Dunkeleisenzwerge",
        objective = "Begebt Euch in die Blackrocktiefen und vernichtet die üblen Aggressoren! Kriegsherr Goretooth möchte, dass Ihr 15 Gardisten der Zorneshämmer, 10 Aufseher der Zorneshämmer und 5 Fußsoldaten der Zorneshämmer tötet. Kehrt zu ihm zurück, sobald Ihr die Aufgabe erfüllt habt."
    }
    Q[4082] = {
        name = "SOFORT TÖTEN: Hochrangige Führungskräfte der Dunkeleisenzwerge",
        objective = "Begebt Euch in die Blackrocktiefen und vernichtet die üblen Aggressoren! Kriegsherr Goretooth möchte, dass Ihr 10 Sanitäter der Zorneshämmer, 10 Soldaten der Zorneshämmer und 10 Offiziere der Zorneshämmer tötet. Kehrt zu ihm zurück, sobald Ihr die Aufgabe erfüllt habt."
    }
    Q[4083] = {
        name = "Der spektrale Kelch",
        note = "Bergbau 230. Sprecht vor dem Kampf gegen die Sieben mit Gloom'rel; gebt dem Spektralkelch 2 Sternrubine, 20 Goldbarren und 10 Echtsilberbarren, um „Dunkeleisen verhütten“ zu erlernen.",
        objective = "Bringt Gloom'rel 2 Sternrubine, 20 Goldbarren und 10 Echtsilberbarren und legt sie in den Spektralkelch im Grabmal der Beschwörer."
    }
    Q[4121] = {
        name = "Gefährliche Zwickmühle",
        objective = "Eskortiert Euren Gefangenen, Grark Lorkrub, durch die brennende Steppe und durch den Blackrock in die sengende Schlucht. Euch fällt ein, dass Lexlort gesagt hat, seine Männer würden auf der anderen Seite warten, um Grark in Gewahrsam zu nehmen. Ihr werdet außerdem Eure Thoriumfesseln an Lexlort übergeben müssen."
    }
    Q[4122] = {
        name = "Grark Lorkrub",
        objective = "Begebt Euch in die brennende Steppe und sucht Grark Lorkrub. Ihr erinnert Euch, dass Lexlort gesagt hat, er sei zuletzt in einer großen Festung der Blackrock gesehen worden. Wenn Ihr Grark Lorkrub gefunden habt, verwendet die Thoriumfesseln, um ihn zu binden, und bringt ihn dann über den Blackrock in die sengende Schlucht zurück. Lexlorts Männer werden auf der anderen Seite warten, um Grark in Gewahrsam zu nehmen."
    }
    Q[4123] = {
        name = "Das Herz des Berges",
        note = "Das Herz des Berges befindet sich im Tresor der Schatzkammer nach den Dunkelwächtern.",
        objective = "Bringt das 'Herz des Berges' zu Maxwort Uberglint in der brennenden Steppe."
    }
    Q[4126] = {
        name = "Hurley Pestatem",
        note = "Zerschlagt die drei Fässer im Lagerraum des Grimmschnauzen-Bierkellers, um Hurley Pestatem und seine Wachen erscheinen zu lassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt Ragnar Donnerbräu in Kharanos das gestohlene Donnerbräurezept."
    }
    Q[4132] = {
        name = "Operation: Tod dem Zornesschmied",
        note = "Setzt beide „SOFORT TÖTEN“-Quests sowie die Eskortquest von Grark Lorkrub voraus.",
        objective = "Begebt Euch zu den Blackrocktiefen und eliminiert General Zornesschmied! Kehrt zum Kriegsherrn Goretooth zurück, sobald Ihr diese Aufgabe erledigt habt."
    }
    Q[4134] = {
        name = "Verlorenes Donnerbräurezept",
        note = "Zerschlagt die drei Fässer im Lagerraum des Grimmschnauzen-Bierkellers, um Hurley Pestatem und seine Wachen erscheinen zu lassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt Vivian Lagrave in Kargath das gestohlene Donnerbräurezept."
    }
    Q[4136] = {
        name = "Ribbly Screwspigot",
        note = "Optionale Einführungsquest:",
        objective = "Bringt Yuka Screwspigot in der brennenden Steppe Ribblys Kopf."
    }
    Q[4141] = {
        name = "Muigin und Larion",
        objective = "Sammelt 15 Blutblüten und kehrt zu Muigin zurück."
    }
    Q[4142] = {
        name = "Ein Besuch bei Gregan",
        objective = "Bringt Gregan Brewspewer in Feralas eine Blutblüte."
    }
    Q[4143] = {
        name = "Der Dunst des Bösen",
        note = "Dunst der Atal'ai wird von den Würmern, Lauerern und Schlammen des Tempels fallen gelassen.",
        objective = "Sammelt 5 Proben Dunst der Atal'ai und bringt sie Muigin im Un'Goro Krater."
    }
    Q[4145] = {
        name = "Larion und Muigin",
        objective = "Jagt 5 Blutblütenpeitscher, 5 Blutblütendrescher, 5 Blutblütenschinder und 5 Blutblütenfallen für Larion in Marshals Zuflucht."
    }
    Q[4146] = {
        name = "Schrumpf-Treibstoff",
        note = "Dunst der Atal'ai wird von den Würmern, Lauerern und Schlammen des Tempels fallen gelassen.",
        objective = "Bringt Larion in Marshals Zuflucht den ungeladenen Schrumpfer und 5 Proben Dunst der Atal'ai."
    }
    Q[4147] = {
        name = "Marvons Werkstatt",
        objective = "Reist zu Marvon Rivetseekers Werkstatt in Ratchet."
    }
    Q[4182] = {
        name = "Drachkin-Bedrohung",
        objective = "Erschlagt 15 schwarze Brutlinge, 10 Exemplare der schwarzen Großdrachenbrut, 4 schwarze Wyrmkin und 1 Schwarzdrachen. Kehrt zu Helendis Riverhorn zurück, sobald die Aufgabe erledigt ist."
    }
    Q[4183] = {
        name = "Die wahren Meister",
        objective = "Reist nach Seenhain und händigt Magistrat Solomon Helendis Riverhorns Brief aus."
    }
    Q[4184] = {
        name = "Die wahren Meister",
        objective = "Reist nach Stormwind und tragt Solomons Hilfegesuch dem Hochlord Bolvar Fordragon vor. Bolvar residiert in der Burg Stormwind."
    }
    Q[4185] = {
        name = "Die wahren Meister",
        objective = "Sprecht zuerst mit Lady Katrana Prestor, dann mit Hochlord Bolvar Fordragon."
    }
    Q[4186] = {
        name = "Die wahren Meister",
        objective = "Händigt Bolvars Erlass an Magistrat Solomon in Seenhain aus."
    }
    Q[4201] = {
        name = "Der Liebestrank",
        note = "Gromsblut, Riesensilberadern (Klippenriesen in Azshara) und die an den heißen Quellen von Golakka in Un'Goro gefüllte Phiole. Öffnet bei späteren Besuchen einen friedlichen Weg durch die Taverne.",
        objective = "Bringt 4 Gromsblut-Kräuter, 10 Riesensilbervenen und Nagmaras gefüllte Phiole zu Herrin Nagmara in den Blackrocktiefen."
    }
    Q[4223] = {
        name = "Die wahren Meister",
        objective = "Sprecht mit Marshal Maxwell in der brennenden Steppe."
    }
    Q[4224] = {
        name = "Die wahren Meister",
        objective = "Sprecht mit dem struppigen John, um etwas über Marshal Windsors Schicksal zu erfahren, und kehrt dann zu Marshal Maxwell zurück, wenn Ihr diese Aufgabe erledigt habt. Ihr erinnert Euch daran, dass Marshal Maxwell Euch geraten hat, ihn in einer Höhle im Norden zu suchen."
    }
    Q[4241] = {
        name = "Marshal Windsor",
        objective = "Reist zum Blackrock im Nordwesten und dann weiter zu den Blackrocktiefen. Findet heraus, was aus Marshal Windsor geworden ist. Ihr erinnert Euch daran, dass der struppige John sagte, man hätte Windsor in ein Gefängnis verschleppt."
    }
    Q[4242] = {
        name = "Verlorene Hoffnung",
        objective = "Überbringt Marshal Maxwell die schlechten Neuigkeiten."
    }
    Q[4262] = {
        name = "Übermeister Pyron",
        objective = "Erschlagt Übermeister Pyron und kehrt dann zu Jalinda Sprig zurück. Ihr erinnert Euch an Jalindas Worte, dass Pyron den Steinbruch bewachen würde. Vielleicht solltet Ihr dort nachsehen?"
    }
    Q[4263] = {
        name = "Incendius!",
        note = "Tötet Lord Incendius am Schwarzen Amboss in den Schwarzfelstiefen.",
        objective = "Sucht Lord Incendius in den Blackrocktiefen und vernichtet ihn!"
    }
    Q[4264] = {
        name = "Eine zusammengeknüllte Notiz",
        objective = "Soeben seid Ihr auf etwas gestoßen, das Marshal Windsor mit Sicherheit sehr interessiert. Vielleicht besteht ja doch noch Hoffnung."
    }
    Q[4282] = {
        name = "Ein Funken Hoffnung",
        objective = "Holt Marshal Windsors verloren gegangene Informationen zurück. Marshal Windsor glaubt, dass sich die Informationen in den Händen des Golemlords Argelmach und des Generals Zornesschmied befinden."
    }
    Q[4286] = {
        name = "Feine Sachen",
        note = "Gürteltaschen der Dunkeleisenzwerge werden von Dunkeleisenzwergen in den Schwarzfelstiefen fallen gelassen.",
        objective = "Reist in die Blackrocktiefen und holt 20 Dunkeleisengürteltaschen. Kehrt zu Oralius zurück, sobald die Aufgabe erledigt ist. Ihr nehmt an, dass die Dunkeleisenzwerge in den Blackrocktiefen diese 'Gürteltaschen'-Dinger tragen."
    }
    Q[4295] = {
        name = "Rocknots Bier",
        note = "Kauft Krüge Dunkeleisenbier bei Plugger Spazzring und gebt sie Rocknot. Das Zechgelage öffnet den Weg durch die Taverne und macht Phalanx feindlich.",
        objective = "Bringt Gefreiter Rocknot zwei Krüge Dunkeleisenbier."
    }
    Q[4322] = {
        name = "Gefängnisausbruch!",
        note = "Eskortiert Marschall Windsor durch das Gefängnis. Räumt zuerst die Patrouillen aus dem Weg und stellt sicher, dass alle bereit sind, bevor Ihr beginnt.",
        objective = "Helft Marshal Windsor, seine Ausrüstung zurückzuholen und seine Freunde zu befreien. Kehrt zu Marshal Windsor zurück, wenn Ihr Erfolg hattet."
    }
    Q[4341] = {
        name = "Kharan Mighthammer",
        objective = "Begebt Euch in die Blackrocktiefen und findet Kharan Mighthammer. Der König erwähnte, dass Kharan dort gefangen sei - vielleicht solltet Ihr nach einem Gefängnis Ausschau halten."
    }
    Q[4342] = {
        name = "Kharans Geschichte",
        objective = "Lasst Kharan Mighthammer seine Geschichte erzählen."
    }
    Q[4361] = {
        name = "Der Überbringer schlechter Botschaften...",
        objective = "Kehrt nach Ironforge zurück und überbringt König Magni Bronzebeard die schlechten Nachrichten."
    }
    Q[4362] = {
        name = "Das Schicksal des Königreichs",
        note = "Haltet Prinzessin Moira am Leben und sprecht mit ihr, nachdem Imperator Thaurissan besiegt wurde. Ihre Folgequest „Überraschung der Prinzessin“ schickt Euch für die Belohnung zurück zu König Magni.",
        objective = "Kehrt in die Blackrocktiefen zurück und rettet Prinzessin Moira Bronzebeard aus den Fängen des bösen Imperators Dagran Thaurissan."
    }
    Q[4701] = {
        name = "Stellt sie ab",
        note = "Tötet Halycon, die Rudelmutter der Worge. Macht Euch bereit für Gizrul den Geifernden, der direkt danach erscheint.",
        objective = "Begebt Euch zur Blackrockspitze und vernichtet die Quelle der Bedrohung durch die Worgs. Als Ihr Helendis verlasst, ruft er Euch noch einen Namen hinterher: Halycon. Darauf beziehen sich die Orcs im Zusammenhang mit den Worgs."
    }
    Q[4724] = {
        name = "Die Herrin der Meute",
        note = "Tötet Halycon, die Rudelmutter der Worge. Macht Euch bereit für Gizrul den Geifernden, der direkt danach erscheint.",
        objective = "Erschlagt Halycon, die Rudelführerin der Worgs der Blutäxte."
    }
    Q[4726] = {
        name = "Brutlingessenz",
        objective = "Bringt 8 Brutlingessenzen sowie den Draco-Incarcinatrix 900 zu Tinkee Steamboil am Flammenkamm in der brennenden Steppe."
    }
    Q[4729] = {
        name = "Kiblers Exotische Tiere",
        note = "Benutzt den mitgelieferten Käfig an einem Worgwelpen der Blutäxte im Worgbereich.",
        objective = "Begebt Euch zur Blackrockspitze und sucht Worgwelpen der Blutäxte. Benutzt den Käfig, um die wilden kleinen Bestien zu transportieren. Bringt einen eingesperrten Worgwelpen zu Kibler."
    }
    Q[4734] = {
        name = "Ei-Frosten",
        objective = "Benutzt den Prototyp des Eiszilloskops an einem Ei im Horst."
    }
    Q[4735] = {
        name = "Eiersammlung",
        note = "Wenn Ihr das Modul an den Eiern in der Brutstätte benutzt, können Welpen schlüpfen.",
        objective = "Bringt 8 eingesammelte Dracheneier sowie das kollektronische Modul zu Tinkee Steamboil am Flammenkamm in der brennenden Steppe."
    }
    Q[4742] = {
        name = "Siegel des Aufstiegs",
        objective = "Sucht die drei Edelsteine der Befehlsgewalt: den Edelstein der Gluthauer, den Edelstein der Felsspitzoger und den Edelstein der Blutäxte. Bringt sie zusammen mit dem unverzierten Siegel des Aufstiegs zu Vaelan zurück. Vaelan nannte Euch auch die Namen der drei Generäle: Kriegsmeister Voone von den Gluthauern, Hochlord Omokk von den Felsspitzogern und Oberanführer Wyrmthalak von den Blutäxten."
    }
    Q[4743] = {
        name = "Siegel des Aufstiegs",
        note = "Bringt das ungeschmiedete Siegel und die Kugel drakonischer Energie zu Aschenschwinge im Wyrmsumpf in den Düstermarschen. Das geschmiedete Siegel öffnet das Tor zur Oberen Schwarzfelsspitze.",
        objective = "Reist zum Drachensumpf in den Marschen von Dustwallow. Sucht den alten Drachen Aschenschwinge auf und bekämpft ihn ohne Gnade, bis sein Wille gebrochen ist. In genau diesem Moment müsst Ihr das ungeschmiedete Siegel des Aufstiegs vor der großen Bestie hinlegen. Dann müsst Ihr schnell die Kugel der drachischen Energie auf seine geschwächte Gestalt anwenden und die Kontrolle über seine geistigen Kräfte übernehmen. Kontrolliert die Bestie und zwingt die Flammen des schwarzen Drachenschwarms auf das ungeschmiedete Siegel des Aufstiegs!"
    }
    Q[4764] = {
        name = "Doomriggers Schnalle",
        note = "Schicksalsrufers Kassette befindet sich in der Brutstätte. Bringt anschließend „Lieferung an Ridgewell“ für die Belohnung zu Graf Remington Ridgewell in Burg Sturmwind.\n\nOptionale Einführungsquest:",
        objective = "Bringt Mayara Brightwing in der brennenden Steppe Doomriggers Schnalle."
    }
    Q[4768] = {
        name = "Die Darkstone-Schrifttafel",
        note = "Die Dunkelsteintafel liegt auf dem Boden in der Brutstätte.\n\nOptionale Einführungsquest:",
        objective = "Bringt der Schattenmagierin Vivian Lagrave in Kargath die Darkstone-Schrifttafel."
    }
    Q[4771] = {
        name = "Dämmerungstrickfalle",
        note = "Benutzt Dämmerungsschachzug im Hörsaal und besiegt Vectus.",
        objective = "Legt die Dämmerungstrickfalle in den Vorführraum von Scholomance. Besiegt Vectus und kehrt dann zu Betina Bigglezink zurück."
    }
    Q[4787] = {
        name = "Das uralte Ei",
        objective = "Bringt das uralte Ei zu Yeh'kinya nach Tanaris."
    }
    Q[4788] = {
        name = "Die letzten Schrifttafeln",
        note = "Die fünfte und sechste Tafel von Mosh'aru befinden sich im Bereich der Glimmerdorn-Trolle. Geht weiter mit „Konfrontiert Yeh'kinya“ und „Die Hand von Rastakhan“.",
        objective = "Bringt Ausgrabungsleiter Ironboot in Tanaris die fünfte und sechste Schrifttafel von Mosh'aru."
    }
    Q[4808] = {
        name = "Felnok Steelspring",
        objective = "Gebt Felnok Steelspring Tinkees Brief."
    }
    Q[4809] = {
        name = "Hörner der Eiswindschimären",
        objective = "Bringt Felnok Steelspring 8 unbeschädigte Hörner einer Eiswindschimäre."
    }
    Q[4810] = {
        name = "Rückkehr zu Tinkee",
        objective = "Bringt Tinkee Steamboil in der brennenden Steppe Felnoks Päckchen."
    }
    Q[4862] = {
        name = "Be-Öh-Es-Eh",
        note = "Spinneneier der Felsspitze befinden sich in den Spinnentunneln.",
        objective = "Reist zur Blackrockspitze und sammelt 15 Spitzenspinnen-Eier für Kibler. Logischerweise müsstet Ihr diese Eier in der Nähe von Spinnen finden."
    }
    Q[4866] = {
        name = "Muttermilch",
        note = "Lasst Euch von Mutter Glimmernetz vergiften und kehrt zu Lumpiger John zurück, solange das Gift noch aktiv ist. Niemand darf das Gift vorher bannen!",
        objective = "Ihr findet Mutter Glimmernetz im Herzen der Blackrockspitze. Kämpft mit ihr und bringt sie dazu, Euch zu vergiften. Es kann gut sein, dass Ihr sie sogar töten müsst. Kehrt zum struppigen John zurück, sobald Ihr vergiftet seid, damit er Euch 'melken' kann."
    }
    Q[4867] = {
        name = "Urok Schreckensbote",
        note = "Bringt Hochlord Omokks Kopf und eine grobe Pike zu Uroks Tributhaufen hinter den Spinnen, um die Gegnerwellen zu starten.",
        objective = "Lest Waroshs Rolle. Bringt Waroshs Mojo zu Warosh."
    }
    Q[4903] = {
        name = "Befehl des Kriegsherrn",
        note = "Sprecht mit Blutrippe, um seinen Befehlsgegenstand zu erhalten, und klickt ihn an, um die Quest zu starten. Die wichtigen Schwarzfelsdokumente erscheinen nahe den drei Generälen.",
        objective = "Tötet Hochlord Omokk, Kriegsmeister Voone und Oberanführer Wyrmthalak. Findet die wichtigen Blackrockdokumente. Kehrt zum Kriegsherrn Goretooth nach Kargath zurück, sobald Ihr diese Mission erledigt habt."
    }
    Q[4907] = {
        name = "Tinkee Steamboil",
        objective = "Sprecht mit Tinkee Steamboil."
    }
    Q[4941] = {
        name = "Eitriggs Weisheit",
        objective = "Sprecht mit Etrigg in Orgrimmar. Wenn Ihr die Angelegenheit mit Etrigg besprochen habt, bittet Thrall um Rat. Ihr erinnert Euch, dass Ihr Etrigg in Thralls Gemächern gesehen habt."
    }
    Q[4974] = {
        name = "Für die Horde!",
        objective = "Begebt Euch zur Blackrockspitze und tötet den Kriegshäuptling Rend Blackhand. Nehmt seinen Kopf und kehrt nach Orgrimmar zurück."
    }
    Q[4981] = {
        name = "Agentin Bijou",
        objective = "Begebt Euch zur Blackrockspitze und findet heraus, was aus Bijou geworden ist."
    }
    Q[4982] = {
        name = "Bijous Habseligkeiten",
        note = "Bringt anschließend Bijous Aufklärungsbericht für die Belohnung zu Lexlort in Kargath.",
        objective = "Sucht Bijous Habseligkeiten und bringt sie ihr. Ihr erinnert Euch daran, dass sie erwähnte, ihre Sachen auf der untersten Ebene der Stadt versteckt zu haben."
    }
    Q[5001] = {
        name = "Bijous Habseligkeiten",
        objective = "Sucht Bijous Habseligkeiten und bringt sie ihr. Viel Glück!"
    }
    Q[5002] = {
        name = "Nachricht an Maxwell",
        objective = "Begebt Euch in die brennende Steppe und leitet Bijous Informationen an Marshal Maxwell weiter."
    }
    Q[5047] = {
        name = "Pip Quickwit, zu Euren Diensten!",
        note = "Er erscheint nach dem Kampf aus dem Kadaver der Bestie. Malyfous bietet anschließend den Eintausch für den makellosen Balg der Bestie an.",
        objective = "Sprecht mit Malyfous Dunkelhammer in der Ewigen Warte."
    }
    Q[5065] = {
        name = "Die verlorenen Schrifttafeln von Mosh'aru",
        objective = "Bringt Ausgrabungsleiter Ironboot in Tanaris die dritte und vierte Schrifttafel von Mosh'aru."
    }
    Q[5081] = {
        name = "Maxwells Mission",
        objective = "Reist zur Blackrockspitze und schaltet Kriegsmeister Voone, Hochlord Omokk und Oberanführer Wyrmthalak aus. Kehrt zu Marshal Maxwell zurück, wenn Eure Aufgabe erledigt ist."
    }
    Q[5089] = {
        name = "General Drakkisaths Befehl",
        note = "Führt weiter zu „General Drakkisaths Niedergang“ in der Oberen Schwarzfelsspitze.",
        objective = "Bringt den Befehl von General Drakkisath zu Marshal Maxwell in der brennenden Steppe."
    }
    Q[5102] = {
        name = "General Drakkisaths Niedergang",
        note = "Tötet General Drakkisath am Ende der Oberen Schwarzfelsspitze.",
        objective = "Begebt Euch zur Blackrockspitze und schaltet General Drakkisath aus. Kehrt zu Marshal Maxwell zurück, wenn Eure Aufgabe erledigt ist."
    }
    Q[5122] = {
        name = "Das Medaillon des Glaubens",
        note = "Malors Geldkassette in der Scharlachroten Bastion enthält das Medaillon. Gebt es Aurius in der Kapelle, bevor Ihr gegen den Baron kämpft.",
        objective = "Holt das Medaillon des Glaubens von Malor dem Eifrigen in der Scharlachroten Bastion und bringt es zurück zu Aurius."
    }
    Q[5125] = {
        name = "Aurius' Abrechnung",
        note = "Gebt Aurius vor dem Kampf gegen den Baron das Medaillon des Glaubens und sprecht nach Baron Rivendares Tod mit ihm.",
        objective = "Gebt Aurius das Medaillon des Glaubens; er schließt sich dem Kampf gegen Baron Rivendare an. Fordert nach dem Kampf seine Belohnung ein."
    }
    Q[5127] = {
        name = "Die Dämonenschmiede",
        note = "Schmiedekunst 270 (Rüstungsschmied). Benutzt die blutbefleckte Pike an Goraluks Leiche und plündert die ungeschmiedete runenverzierte Brustplatte in der Nähe.",
        objective = "Begebt Euch zur Blackrockspitze und sucht Goraluk Hammerbruch. Erschlagt ihn und wendet dann die blutbefleckte Pike auf seine Leiche an. Nachdem seine Seele abgesaugt wurde, wird die Pike seelenbefleckt sein. Ihr müsst außerdem die ungeschmiedete runenbedeckte Brustplatte finden. Bringt die seelenbefleckte Pike und die ungeschmiedete runenbedeckte Brustplate zu Lorax in Winterspring."
    }
    Q[5160] = {
        name = "Die oberste Beschützerin",
        note = "Awbee ist der verwundete blaue Drache nahe dem Arenaweg nach Rend. Benutzt die Rune tief in der Höhle von Mazthoril, um Haleh zu erreichen.",
        objective = "Begebt Euch nach Winterspring und sucht Haleh. Gebt ihr Awbees Schuppe."
    }
    Q[5212] = {
        name = "Das Fleisch lügt nicht",
        note = "Jeder Untote in Stratholme kann verseuchte Fleischproben fallen lassen.",
        objective = "Sammelt 20 verseuchte Fleischproben in Stratholme und bringt sie zu Betina Bigglezink zurück. Ihr vermutet, dass Ihr besagte Fleischproben bei jeder Kreatur in Stratholme finden könnt."
    }
    Q[5213] = {
        name = "Der aktive Wirkstoff",
        objective = "Reist nach Stratholme und durchsucht die Ziggurats. Sucht neue Geißeldaten und bringt sie zu Betina Bigglezink zurück."
    }
    Q[5214] = {
        name = "Der große Ezra Grimm",
        note = "Neuere Classic-Aufzeichnungen nennen ihn Ezra Grimm. Räumt den Tabakladen, berührt die Tabakkiste und tötet den Ladenbesitzer.",
        objective = "Sucht Fras Siabis Raucherladen in Stratholme und bergt einen Kasten von Siabis Tollem Tabak. Kehrt zu Smokey LaRue zurück, wenn Eure Aufgabe erledigt ist."
    }
    Q[5243] = {
        name = "Häuser der Heiligen",
        note = "Sammelt 5 Stratholmer Weihwasser aus den Vorratskisten in den Straßen; einige Kisten lassen Gegner erscheinen.",
        objective = "Begebt Euch nach Stratholme im Norden. Durchsucht die Vorratskisten, die über die Stadt verstreut sind, und holt 5 Einheiten Heiliges Wasser von Stratholme. Kehrt zu Leonid Barthalomew dem Geachteten zurück, wenn Ihr genug der gesegneten Flüssigkeit gesammelt habt."
    }
    Q[5244] = {
        name = "Die Ruinen von Kel'Theril",
        objective = "Sprecht mit Jaron Stoneshaper in Starfall."
    }
    Q[5245] = {
        name = "Die gequälten Seelen von Kel'Theril",
        objective = "Benutzt Jarons Hacke, um die vier Fragmente des Hochgeborenenrelikts zu suchen. Bringt sie zu Aurora Skycaller in den Östlichen Pestländern."
    }
    Q[5246] = {
        name = "Fragmente der Vergangenheit",
        objective = "Sucht die hochheiligen Schriften der Hochgeborenen im Tempel von Zin-Malor in Azshara und bringt sie zu Aurora Skycaller beim Nordpassturm in den östlichen Pestländern."
    }
    Q[5247] = {
        name = "Fragmente der Vergangenheit",
        note = "Füllt ihre Phiole am Düsterbecken entlang der Eldrethgasse in Düsterbruch West; bringt außerdem 1 verzauberten Thoriumbarren und 5 Wiederherstellungskristalle mit.\n\nOptionale Einführungsquest:",
        objective = "Bringt einen verzauberten Thoriumbarren, 5 Kristallflicker und eine Phiole mit Düsterwasser zu Aurora Skycaller beim Nordpassturm in den östlichen Pestländern."
    }
    Q[5251] = {
        name = "Der Archivar",
        objective = "Reist nach Stratholme und sucht Archivar Galford vom Scharlachroten Kreuzzug. Vernichtet ihn und verbrennt das Scharlachrote Archiv."
    }
    Q[5262] = {
        name = "Die Wahrheit zeigt sich mit Macht",
        note = "Gebt zuerst „Der Archivar“ ab, sonst startet Balnazzars Kopf diese Quest nicht.",
        objective = "Bringt den Kopf von Balnazzar zu Fürst Nicholas Zverenhoff in den Östlichen Pestländern."
    }
    Q[5263] = {
        name = "Übertroffen",
        note = "Anschließend gewähren Lord Maxwell Tyrosus und „Die Argentumfeste“ in der Kapelle des Hoffnungsvollen Lichts die Waffen- oder Schildbelohnung.",
        objective = "Zieht nach Stratholme und vernichtet Baron Rivendare. Nehmt seinen Kopf und kehrt zu Fürst Nicholas Zverenhoff zurück."
    }
    Q[5282] = {
        name = "Die ruhelosen Seelen",
        note = "Optionale Einführungsquest:",
        objective = "Wendet Egans Blaster auf die geisterhaften und spektralen Bürger von Stratholme an. Wenn die ruhelosen Geister ihre geisterhaften Hüllen sprengen, wendet den Blaster erneut an - dann sind sie endlich frei! Befreit 15 ruhelose Seelen und kehrt zu Egan zurück."
    }
    Q[5341] = {
        name = "Das Familienvermögen der Barovs",
        note = "Die vier Urkunden: Süderstade in der ersten großen Kammer, Tarrens Mühle vor den Welpen, Brill bei Ras Frostraunen, Darrowehr bei Lord Alexei Barov. Die Folgequest „Der letzte Barov“ schickt Euch los, den rivalisierenden Bruder zu töten.",
        objective = "Begebt Euch zur Scholomance und holt das Familienvermögen der Barovs zurück. Dieses Vermögen besteht aus vier Besitzurkunden: Es sind die Besitzurkunde für Caer Darrow, die Besitzurkunde für Brill, die Besitzurkunde für Tarrens Mühle und die Besitzurkunde für Southshore. Kehrt zu Alexi Barov zurück, sobald die Aufgabe erledigt ist."
    }
    Q[5343] = {
        name = "Das Familienvermögen der Barovs",
        note = "Die vier Urkunden: Süderstade in der ersten großen Kammer, Tarrens Mühle vor den Welpen, Brill bei Ras Frostraunen, Darrowehr bei Lord Alexei Barov. Die Folgequest „Der letzte Barov“ schickt Euch los, den rivalisierenden Bruder zu töten.",
        objective = "Begebt Euch zur Scholomance und holt das Familienvermögen der Barovs zurück. Dieses Vermögen besteht aus vier Besitzurkunden: Es sind die Besitzurkunde für Caer Darrow, die Besitzurkunde für Brill, die Besitzurkunde für Tarrens Mühle und die Besitzurkunde für Southshore. Kehrt zu Weldon Barov zurück, sobald die Aufgabe erledigt ist."
    }
    Q[5382] = {
        name = "Doktor Theolen Krastinov, der Schlächter",
        objective = "Sucht Doktor Theolen Krastinov in der Scholomance. Vernichtet ihn, verbrennt dann die Überreste von Eva Sarkhoff und die Überreste von Lucien Sarkhoff. Kehrt zu Eva Sarkhoff zurück, sobald Ihr die Aufgabe erfüllt habt."
    }
    Q[5384] = {
        name = "Kirtonos der Herold",
        objective = "Kehrt mit dem Blut Unschuldiger zur Scholomance zurück. Sucht die Veranda und legt das Blut der Unschuldigen in die Kohlenpfanne. Kirtonos wird kommen, um sich von Eurer Seele zu nähren. Kämpft tapfer, gebt keinen Fußbreit nach! Vernichtet Kirtonos und kehrt zu Eva Sarkhoff zurück."
    }
    Q[5461] = {
        name = "Der Mensch Ras Frostraunen",
        objective = "Reist in das Arathihochland zu den Ruinen von Stromgarde. Durchsucht Stromgarde nach einem Andenken der Erinnerung. Wenn Ihr einen solchen Gegenstand findet, kehrt mit ihm zu Magistrat Marduke zurück."
    }
    Q[5462] = {
        name = "Der Sterbende Ras Frostraunen",
        objective = "Reist zur Hoffnung des Lichts in den Östlichen Pestländern und sucht Leonid Barthalomew den Geachteten auf. Zeigt ihm das Andenken der Erinnerung und berichtet ihm alles, was Ihr entdeckt habt."
    }
    Q[5463] = {
        name = "Menethils Geschenk",
        note = "Benutzt nach Baron Rivendares Tod die leuchtende Rune auf dem Boden seines Raumes und bringt die Folgequest zurück zu Leonid.",
        objective = "Begebt Euch nach Stratholme und sucht Menethils Geschenk. Platziert das Andenken der Erinnerung auf dem unheiligen Boden."
    }
    Q[5464] = {
        name = "Menethils Geschenk",
        objective = "Bringt das seelengebundene Andenken zu Leonid Barthalomew in den Östlichen Pestländern."
    }
    Q[5465] = {
        name = "Seelengebundenes Andenken",
        objective = "Kehrt zu Magistrat Marduke in Caer Darrow zurück. Zeigt ihm das seelengebundene Andenken."
    }
    Q[5466] = {
        name = "Der Lich Ras Frostraunen",
        note = "Benutzt das seelengebundene Andenken an Ras Frostraunen, um ihn wieder menschlich zu machen, tötet ihn dann und bringt seinen menschlichen Kopf zurück.",
        objective = "Sucht Ras Frostraunen in der Scholomance. Wenn Ihr ihn gefunden habt, wendet das seelengebundene Andenken auf sein untotes Antlitz an. Solltet Ihr ihn erfolgreich in einen Sterblichen zurückverwandeln können, dann schlagt ihn nieder und nehmt den menschlichen Kopf von Ras Frostraunen an Euch. Bringt den Kopf zu Magistrat Marduke."
    }
    Q[5515] = {
        name = "Krastinovs Tasche der Schrecken",
        objective = "Sucht nach Jandice Barov in der Scholomance und vernichtet sie. Entnehmt ihrer Leiche Krastinovs Tasche der Schrecken. Bringt die Tasche zu Eva Sarkhoff."
    }
    Q[5518] = {
        name = "Der Ogeranzug der Gordok",
        note = "Bringt 4 Runenstoffballen, 8 unverwüstliches Leder, 2 Runenfäden und 1 Ogergerbmittel (Korb auf der oberen Ebene hinter Knot). Stellt benötigte Anzüge her und lernt das Muster, bevor Ihr Knot befreit, da er danach verschwindet.",
        objective = "Bringt 4 Runenstoffballen, 8 Stücke unverwüstliches Leder, 2 Runenfaden und etwas Ogergerbemittel zu Knot Thimblejack. Momentan ist er im Gordokflügel von Düsterbruch angekettet."
    }
    Q[5522] = {
        name = "Leonid Barthalomew",
        objective = "Bringt die gefrorenen Eier zu Leonid Barthalomew in den Östlichen Pestländern."
    }
    Q[5525] = {
        name = "Befreit Knot!",
        note = "Holt Euch einen Fesselschlüssel der Gordok von den Ogern im Nordflügel und befreit Knot; sein Versteck enthält Beute.",
        objective = "Findet einen Fesselschlüssel der Gordok bei den Ogern im Gordokflügel und befreit damit Knot Zwingenschraub."
    }
    Q[5526] = {
        name = "Die Splitter der Teufelsranke",
        note = "Tötet Alzzin den Wildformer, hebt einen Teufelsrebensplitter nahe der Ranke auf und versiegelt ihn im Reliquiar der Reinheit.",
        objective = "Sucht die Teufelsranke in Düsterbruch und nehmt einen Teufelsrankensplitter mit Euch. Aller Wahrscheinlichkeit nach, werdet Ihr Alzzin den Wildformer töten müssen, um an die Teufelsranke zu gelangen. Benutzt das Requiliar der Reinheit, um darin den Splitter sicher zu versiegeln und bringt das versiegelte Reliquiar zu Rabine Saturna in Nighthaven, Moonglade."
    }
end)()
;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[5527] = {
        name = "Ein Reliquiar der Reinheit",
        objective = "Reist nach Silithus und sucht in den Ruinen des Südwindpostens nach einem Reliquiar der Reinheit. Sollte Eure Suche Erfolg haben, kehrt zu Rabine Saturna in Nighthaven, Moonglade zurück."
    }
    Q[5529] = {
        name = "Verseuchte Jungtiere",
        note = "Tötet 20 verseuchte Welpen. Nach Abgabe dieser Quest können Welpen gesunde Drachenschuppen fallen lassen, die eine wiederholbare Abgabequest bei Betina starten.",
        objective = "Tötet 20 verseuchte Jungtiere und kehrt dann zu Betina Bigglezink bei der Kapelle des hoffnungsvollen Lichts zurück."
    }
    Q[5531] = {
        name = "Betina Bigglezink",
        objective = "Bringt die gefrorenen Eier zu Betina Bigglezink."
    }
    Q[5542] = {
        name = "Dämonenhunde",
        objective = "Erschlagt 20 kleine Seuchenhunde, 5 Seuchenhunde und 5 rasende Seuchenhunde. Kehrt zu Tirion Fordring zurück, sobald Ihr die Aufgabe erfüllt habt."
    }
    Q[5543] = {
        name = "Blutgefärbter Himmel",
        objective = "Erschlagt 30 Seuchenfledermäuse und kehrt zu Tirion Fordring zurück."
    }
    Q[5544] = {
        name = "Aassammlung",
        objective = "Sucht nach den Aaslarven und Aasverschlingern dieses Gebiets. Erschlagt sie und sammelt ihr Fleisch. Kehrt zu Tirion Fordring zurück, wenn Ihr 15 Scheiben Aaswurmfleisch gesammelt habt."
    }
    Q[5722] = {
        name = "Die Suche nach dem verloren gegangenen Ranzen",
        objective = "Findet Maur Grimmtotems Leichnam im Flammenschlund und durchsucht ihn nach etwas Interessantem."
    }
    Q[5723] = {
        name = "Die Kraft des Feindes wird auf die Probe gestellt",
        objective = "Tötet 8 Flammenschlundtroggs und 8 Flammenschlundschamanen im Flammenschlund."
    }
    Q[5724] = {
        name = "Wiederbeschaffung des verloren gegangenen Ranzens",
        objective = "Bringt die Grimmtotemtasche zu Rahauro in Donnerfels."
    }
    Q[5725] = {
        name = "Die Macht der Zerstörung...",
        objective = "Sammelt „Zauber des Schattens“ und „Beschwörungen aus dem Nether“ im Flammenschlund."
    }
    Q[5726] = {
        name = "Verborgene Feinde",
        objective = "Bringt Thrall eine Leutnantsinsignie der Brennenden Klinge aus dem Totenkopffelsen."
    }
    Q[5727] = {
        name = "Verborgene Feinde",
        objective = "Sprecht mit Neeru Feuerklinge in der Kluft der Schatten und kehrt danach zu Thrall zurück."
    }
    Q[5728] = {
        name = "Verborgene Feinde",
        note = "Benötigt die früheren Schritte der Questreihe „Verborgene Feinde“ in Orgrimmar. Der nächste Schritt bietet später:",
        objective = "Tötet Bazzalan und Jergosh den Herbeirufer im Flammenschlund."
    }
    Q[5742] = {
        name = "Erlösung",
        objective = "Hört Euch an, was Tirion Fordring zu sagen hat."
    }
    Q[5761] = {
        name = "Vernichtung der Bestie",
        objective = "Tötet Taragaman den Hungerleider und beschafft Taragamans Herz."
    }
    Q[5781] = {
        name = "Von vergessenen Erinnerungen",
        objective = "Begebt Euch zum Tiefgewölbe im südlichsten Abschnitt der Östlichen Pestländer und sucht nach Taelans Hammer. Kehrt zu Tirion Fordring zurück, sobald Ihr Eure Mission abgeschlossen habt."
    }
    Q[5845] = {
        name = "Von verlorener Ehre",
        objective = "Reist nach Northdale im nordöstlichsten Gebiet der Östlichen Pestländer und sucht nach dem Symbol der verlorenen Ehre. Kehrt zu Tirion Fordring zurück, sobald Ihr Eure Mission abgeschlossen habt."
    }
    Q[5846] = {
        name = "Von Liebe und Familie",
        objective = "Begebt Euch zur Insel Caer Darrow im südlich-zentralen Bereich der Pestländer und sucht nach Hinweisen, wo sich das Gemälde befinden könnte."
    }
    Q[5848] = {
        name = "Von Liebe und Familie",
        note = "Nehmt das Gemälde hinter dem Zwillingsmond-Bild in Archivar Galfords Raum an Euch, bevor Ihr die Archive niederbrennt.",
        objective = "Begebt Euch nach Stratholme im nördlichen Teil der Pestländer. In der scharlachroten Bastion findet Ihr das Gemälde 'Von Liebe und Familie', das zwischen anderen Gemälden versteckt ist und auf dem die Zwillingsmonde unserer Welt abgebildet sind. Bringt das Gemälde zu Tirion Fordring."
    }
    Q[6022] = {
        name = "Töten zu einem bestimmten Zweck",
        objective = "Begebt Euch zu Corins Kreuzung im Osten und besiegt die Mitglieder der Geißel, die in der Stadt leben. Sammelt 7 Stücke lebendige Fäulnis in unter 10 Minuten. Zerstoßt die lebendige Fäulnis mit Mörser und Stößel zu geronnener Fäulnis."
    }
    Q[6042] = {
        name = "Die kleinen Ärgernisse des Un-Lebens",
        objective = "Erschlagt 20 giftige Seuchenfledermäuse und 10 monströse Seuchenfledermäuse. Kehrt zu Nathanos Blightcaller zurück, wenn Ihr fertig seid."
    }
    Q[6133] = {
        name = "Das Ersuchen des Waldläuferlords",
        objective = "Begebt Euch zur nördlichsten Grenze der Östlichen Pestländer und bringt die Quel'Thalas-Registratur zurück. Der Gegenstand befindet sich irgendwo in der Quel'Lithien-Lodge. Außerdem müsst Ihr 8 Waldläufer, 8 Pfadschreiter und 8 Waldarbeiter töten."
    }
    Q[6135] = {
        name = "Dämmerschwinge, oh, wie ich Euch hasse...",
        objective = "Sucht Dämmerschwinge und tötet ihn. Nehmt ein Büschel vom Fell Dämmerschwinges und bringt es zu Nathanos Blightcaller. Man sagt, dass Dämmerschwinge nördlich von hier durch das Land streift."
    }
    Q[6136] = {
        name = "Der Korpulente",
        objective = "Sucht in den nördlichen Wüsten der Östlichen Pestländer nach Blutschlinger und vernichtet ihn. Kehrt zu Nathanos Blightcaller zurück, sobald Ihr diese Mission erledigt habt."
    }
    Q[6163] = {
        name = "Ramstein",
        note = "Optionale Einführungsquest:",
        objective = "Reist nach Stratholme und tötet Ramstein den Würger. Bringt seinen Kopf als Souvenir zu Nathanos."
    }
    Q[6402] = {
        name = "Treffen in Stormwind",
        objective = "Reist nach Stormwind und begebt Euch zu den Stadttoren. Sprecht mit Knappe Rowe, damit er Marshal Windsor über Eure Ankunft informiert."
    }
    Q[6403] = {
        name = "Die große Maskerade",
        objective = "Folgt Reginald Windsor durch Stormwind. Schützt ihn vor Gefahren!"
    }
    Q[6501] = {
        name = "Das Großdrachenauge",
        objective = "Ihr müsst die Welt nach jemandem absuchen, der fähig ist, die Macht des Fragments des Großdrachenauges wieder herzustellen. Die einzige Information, die Ihr über ein solches Wesen besitzt ist, dass es existiert."
    }
    Q[6502] = {
        name = "Drachenfeueramulett",
        note = "Letzter Schritt der Allianz-Onyxia-Pre-Quest. Verleiht das Drachenfeueramulett für Onyxias Hort.",
        objective = "Tötet General Drakkisath in der Oberen Schwarzfelsspitze und bringt das Blut des schwarzen Drachenchampions zu Haleh in Winterquell."
    }
    Q[6521] = {
        name = "Eine unheilige Allianz",
        note = "Botschafter Malcin steht in den Zelten des äußeren Dornenlabyrinths vor dem Instanzportal. Beginnt mit der kleinen Schriftrolle, die Charlga Klingenflanke im Kral der Klingenhauer fallen lässt.",
        objective = "Bringt Botschafter Malcins Kopf zu Varimathras in Unterstadt."
    }
    Q[6522] = {
        name = "Eine unheilige Allianz",
        objective = "Bringt die kleine Schriftrolle zu Varimathras in Unterstadt."
    }
    Q[6561] = {
        name = "Blackfathom-Schurkerei",
        objective = "Besiegt Schattenlord Kelris und beschafft den Kopf von Kelris."
    }
    Q[6563] = {
        name = "Die Essenz von Aku'mai",
        note = "Optionale Einführungsquest:",
        objective = "Sammelt 20 Saphire von Aku'mai in der Tiefschwarzen Grotte."
    }
    Q[6564] = {
        name = "Treue zu den Alten Göttern",
        objective = "Bringt die feuchte Notiz zu Je'neu Sancrea im Eschental."
    }
    Q[6565] = {
        name = "Treue zu den Alten Göttern",
        note = "Folgt auf die Version von „Treue zu den Alten Göttern“, die mit der feuchten Notiz beginnt.",
        objective = "Besiegt Lorgus Jett in der Tiefschwarzen Grotte."
    }
    Q[6566] = {
        name = "Was der Wind erzählt",
        objective = "Hört Thrall zu."
    }
    Q[6567] = {
        name = "Der Champion der Horde",
        objective = "Sucht Rexxar auf. Der Kriegshäuptling hat Euch erklärt, wo Ihr ihn finden könnt. Sucht die Wege von Desolace zwischen dem Steinkrallengebirge und Feralas ab."
    }
    Q[6568] = {
        name = "Nachricht von Rexxar",
        objective = "Überbringt Myranda der Vettel in den westlichen Pestländern Rexxars Nachricht."
    }
    Q[6569] = {
        name = "Oculus-Illusionen",
        objective = "Reist zur Blackrockspitze und sammelt 20 schwarze Drachenbrutaugen. Kehrt zu Myranda der Vettel zurück, sobald Ihr die Aufgabe erfüllt habt."
    }
    Q[6570] = {
        name = "Aschenschwinge",
        objective = "Reist zum Drachensumpf in den Marschen von Dustwallow und begebt Euch in Aschenschwinges Bau. Sobald Ihr darin seid, tragt das Amulett der drachischen Subversion und sprecht mit Aschenschwinge."
    }
    Q[6582] = {
        name = "Die Prüfung der Schädel, Scryer",
        objective = "Ihr müsst Scryer, den Champion der blauen Großdrachen, finden und ihn töten. Schlagt seinem Kadaver den Schädel ab und bringt ihn zu Aschenschwinge. Ihr wisst, dass Scryer in Winterspring zu finden ist."
    }
    Q[6583] = {
        name = "Die Prüfung der Schädel, Somnus",
        objective = "Vernichtet den Drachenchampion des grünen Drachenschwarms, Somnus. Nehmt seinen Schädel und bringt ihn zu Aschenschwinge zurück."
    }
    Q[6584] = {
        name = "Die Prüfung der Schädel, Chronalis",
        objective = "Chronalis, ein Kind Nozdormus, bewacht die Höhlen der Zeit in der Tanariswüste. Vernichtet ihn und bringt seinen Schädel zu Aschenschwinge."
    }
    Q[6585] = {
        name = "Die Prüfung der Schädel, Axtroz",
        objective = "Begebt Euch nach Grim Batol und spürt Axtroz auf, den Drachenchampion des Roten Drachenschwarms. Vernichtet ihn und nehmt seinen Schädel. Bringt den Schädel zu Aschenschwinge zurück."
    }
    Q[6601] = {
        name = "Aufstieg...",
        objective = "Mir scheint, als sei die Charade jetzt vorüber. Ihr wisst, dass das Amulett der drachischen Unterwanderung, das Myranda die Vettel für Euch erschuf, auf der Blackrockspitze nicht funktioniert. Vielleicht solltet Ihr Rexxar aufsuchen und ihm Eure Notlage erklären. Zeigt ihm das glanzlose Drachenfeueramulett. Er wird hoffentlich wissen, was als Nächstes zu tun ist."
    }
    Q[6602] = {
        name = "Blut des schwarzen Großdrachen-Helden",
        note = "Letzter Schritt der Horde-Onyxia-Pre-Quest. Verleiht das Drachenfeueramulett für Onyxias Hort.",
        objective = "Tötet General Drakkisath in der Oberen Schwarzfelsspitze und bringt das Blut des schwarzen Drachenchampions zu Rexxar in Desolace."
    }
    Q[6626] = {
        name = "Ein Hort des Bösen",
        note = "Diese Gegner befinden sich außerhalb der Instanz rund um den Eingang.",
        objective = "Tötet 8 Schlachtwachen von Razorfen, 8 Dornenwirker von Razorfen und 8 Kultistinnen der Totenköpfe und kehrt dann zu Myriam Moonsinger nahe dem Eingang zu den Hügeln von Razorfen zurück.",
        pickup = "Myriam Moonsinger, Eingang der Hügel von Razorfen",
        turnin = "Myriam Moonsinger, Eingang der Hügel von Razorfen"
    }
    Q[6627] = {
        name = "Test der Lehre",
        objective = "Beantwortet Braug Dimspirits Frage richtig und sprecht dann erneut mit ihm. Er wird immer noch im Steinkrallengebirge sein, wenn Ihr bereit seid."
    }
    Q[6628] = {
        name = "Test der Lehre",
        objective = "Beantwortet Parqual Fintallas' Frage richtig und sprecht anschließend erneut mit ihm."
    }
    Q[6804] = {
        name = "Vergiftetes Wasser"
    }
    Q[6805] = {
        name = "Stürmer und Rumpler"
    }
    Q[6821] = {
        name = "Auge des Glutsehers"
    }
    Q[6822] = {
        name = "Der geschmolzene Kern"
    }
    Q[6823] = {
        name = "Agent von Hydraxis"
    }
    Q[6824] = {
        name = "Hände des Feindes",
        note = "Teil der Hydraxianer-Questreihe, die die Wässrige Quintessenz (zum Löschen der Runen im Geschmolzenen Kern) freischaltet.",
        objective = "Bringt die Hände von Lucifron, Sulfuron, Gehennas und Shazzrah zu Fürst Hydraxis in Azshara."
    }
    Q[6921] = {
        name = "Inmitten der Ruinen",
        note = "Der Tiefenstein ist auch mit der optionalen Begegnung Baron Aquanis verbunden.",
        objective = "Beschafft den Tiefenkern vom Tiefenstein in der Tiefschwarzen Grotte."
    }
    Q[6922] = {
        name = "Baron Aquanis",
        objective = "Bringt die seltsame Wasserkugel zu Je'neu Sancrea im Zoram'gar-Außenposten im Eschental.",
        pickup = "Seltsame Wasserkugel, Beute von Baron Aquanis in der Tiefschwarzen Grotte",
        turnin = "Je'neu Sancrea, Zoram'gar-Außenposten, Eschental"
    }
    Q[6981] = {
        name = "Der leuchtende Splitter",
        note = "Die direkte Quest hat keine Gegenstandsbelohnung. Die Folgequest „In Alpträumen“ bietet später:",
        objective = "Reist nach Ratschet, findet jemanden, der den leuchtenden Splitter identifizieren kann, und bringt ihn anschließend wie angewiesen weiter."
    }
    Q[7028] = {
        name = "Dunkles Böses",
        note = "Jede Kreatur in Maraudon kann die theradrischen Kristallschnitzereien fallen lassen.",
        objective = "Sammelt 25 theradrische Kristallschnitzereien für Willow in Desolace."
    }
    Q[7029] = {
        name = "Schlangenzunges Verderbnis",
        note = "Füllt die beschichtete himmelblaue Phiole am orangen Kristallbecken in den äußeren Höhlen, benutzt sie dann an Schandstammranken im Inneren (orange Seite) und tötet die giftigen Sprösslinge, um 8 Pflanzen zu heilen.",
        objective = "Füllt die beschichtete himmelblaue Phiole am orangefarbenen Kristallteich in Maraudon. Benutzt die gefüllte himmelblaue Phiole mit den Schlangenstrunkranken, damit der verderbte Noxxious-Spross herausgezwungen wird. Heilt 8 Pflanzen, indem Ihr diesen Noxxious-Spross tötet und kehrt dann zu Vark Battlescar in Shadowprey zurück."
    }
    Q[7041] = {
        name = "Schlangenzunges Verderbnis",
        note = "Füllt die beschichtete himmelblaue Phiole am orangen Kristallbecken in den äußeren Höhlen, benutzt sie dann an Schandstammranken im Inneren (orange Seite) und tötet die giftigen Sprösslinge, um 8 Pflanzen zu heilen.",
        objective = "Füllt die beschichtete himmelblaue Phiole am orangefarbenen Kristallteich in Maraudon. Benutzt die gefüllte himmelblaue Phiole mit den Schlangenstrunkranken, damit der verderbte Noxxious-Spross herausgezwungen wird. Heilt 8 Pflanzen, indem Ihr diesen Noxxious-Spross tötet und kehrt dann zu Talendria an der Nijelspitze zurück."
    }
    Q[7044] = {
        name = "Legenden von Maraudon",
        note = "Der Celebrianstab wird von Noxxion und der Celebriandiamant von Lord Schlangenzunge fallen gelassen.",
        objective = "Beschafft die beiden Teile des Szepters von Celebras: den Celebriangriff und den Celebriandiamanten. Findet einen Weg, um mit Celebras zu sprechen."
    }
    Q[7046] = {
        name = "Das Szepter von Celebras",
        note = "Besiegt Celebras den Verfluchten dort, wo die Wege zusammentreffen, gebt „Legenden von Maraudon“ bei Celebras dem Erlösten ab, helft ihm bei seinem Ritual und sprecht erneut mit ihm, um das Szepter zu erhalten.",
        objective = "Helft Celebras dem Erlösten, während er das Szepter von Celebras herstellt. Sprecht mit ihm, nachdem das Ritual vollendet ist."
    }
    Q[7064] = {
        name = "Verderbnis von Erde und Samenkorn",
        note = "Tötet Prinzessin Theradras in der inneren Höhle.",
        objective = "Tötet Prinzessin Theradras und kehrt zu Selendra in der Nähe von Shadowprey in Desolace zurück."
    }
    Q[7065] = {
        name = "Verderbnis von Erde und Samenkorn",
        note = "Tötet Prinzessin Theradras in der inneren Höhle.",
        objective = "Erschlagt Prinzessin Theradras und kehrt zum Bewahrer Marandis an der Nijelspitze in Desolace zurück."
    }
    Q[7066] = {
        name = "Samenkorn des Lebens",
        note = "Zaetars Geist erscheint nach dem Tod von Prinzessin Theradras.",
        objective = "Sucht Remulos in Moonglade auf und gebt ihm das Samenkorn des Lebens."
    }
    Q[7067] = {
        name = "Die Anweisungen des Pariahs",
        note = "Plündert das Amulett der Geister vom Namenlosen Propheten in den äußeren Höhlen und nutzt es, um die fünf Khane zu bekämpfen: drei in den äußeren Höhlen, einen auf der violetten Route und einen auf der orangen Route. Verbindet ihre Edelsteine mit dem Amulett.",
        objective = "Lest die Anweisungen des Pariahs. Beschafft Euch danach das Amulett der Vereinigung von Maraudon und bringt es dem Zentaurenpariah im südlichen Desolace."
    }
    Q[7068] = {
        name = "Schattensplitter",
        note = "Schattensplitter-Elementare in den äußeren violetten Kristallhöhlen. Kann erledigt werden, ohne die Instanz zu betreten.",
        objective = "Sammelt 10 Schattensplitter aus Maraudon und bringt sie zu Uthel'nay nach Orgrimmar."
    }
    Q[7070] = {
        name = "Schattensplitter",
        note = "Schattensplitter-Elementare in den äußeren violetten Kristallhöhlen. Kann erledigt werden, ohne die Instanz zu betreten.",
        objective = "Sammelt 10 Schattensplitter in Maraudon und bringt sie zu Erzmagier Tervosh in den Marschen von Dustwallow."
    }
    Q[7201] = {
        name = "Das letzte Element",
        note = "Essenz der Elemente wird von Elementaren und Golems in den Schwarzfelstiefen fallen gelassen.",
        objective = "Begebt Euch in die Blackrocktiefen und beschafft 10 Essenzen der Elemente. Euer erster Gedanke ist, die Golems und die Schöpfer der Golems zu suchen. Doch Ihr erinnert Euch, dass Vivian Lagrave auch etwas von Elementaren vor sich hingemurmelt hat."
    }
    Q[7441] = {
        name = "Pusillin und der Älteste Azj'Tordin",
        note = "Verfolgt Pusillin durch den Flügel und sprecht ihn immer wieder an, bis er kämpft, und tötet ihn für das Buch. Er lässt außerdem den Mondsichelschlüssel fallen.",
        objective = "Reist nach Düsterbruch und macht den Dämonen Pusillin ausfindig. Überzeugt ihn mit allen Mitteln davon, Euch Azj'Tordin's Buch der Zauberformeln zu geben. Kehrt mit dem Buch zu Az'Tordin, an Lariss' Pavillon in Feralas, zurück."
    }
    Q[7461] = {
        name = "Der innere Wahnsinn",
        note = "Tötet die Wächter aller fünf Pylonen, dann Immol'thar und schließlich Prinz Tortheldrin. Kehrt zum Urahnen zurück, nehmt „Der Schatz der Shen'dralar“ an und öffnet für die Belohnung die Truhe unter der Bibliothekstreppe.",
        objective = "Zerstört alle Wächter, die um die 5 Pylonen herumstehen, welche Immol'thars Gefängnis mit Energie versorgen. Sobald die Pylone deaktiviert wurden, wird sich das Kraftfeld, das Immol'thar umgibt, auflösen. Betretet Immol'thars Gefängnis und vernichtet den verdorbenen Dämonen. Anschließend müsst Ihr Prinz Tortheldrin im Athenaeum entgegentreten. Kehrt nach Abschluss der Aufgabe zur uralten Shen'dralar im Hof zurück."
    }
    Q[7463] = {
        name = "Arcane Erfrischung",
        note = "Magier-Klassenquest. Lydros steht im Athenaeum (Nord/West); Hydrobrut-Essenz wird von Hydrobrut im Ostflügel fallen gelassen. Belohnt mit „Wasser herbeizaubern (Rang 7)“.",
        objective = "Reist nach Düsterbruch in das Wucherborkenviertel und besiegt den Wasserelementar Hydrobrut. Kehrt anschließend mit der Hydrobrutessenz, zum Hüter des Wissens Lydros im Athenaeum zurück."
    }
    Q[7481] = {
        name = "Elfische Legenden",
        note = "Interagiert mit den Skelettüberresten von Telmius Traumsucher neben Hüter des Wissens Lydros im Athenaeum. Schaltet Lydros' Buchband-Eintausch frei.",
        objective = "Sucht in Düsterbruch nach Kariel Winthalus. Meldet Euch anschließend bei Sage Korolusk in Camp Mojache."
    }
    Q[7482] = {
        name = "Elfische Legenden",
        note = "Interagiert mit den Skelettüberresten von Telmius Traumsucher neben Hüter des Wissens Lydros im Athenaeum. Schaltet Lydros' Buchband-Eintausch frei.",
        objective = "Sucht in Düsterbruch nach Kariel Winthalus. Meldet Euch anschließend bei der Gelehrten Runethorn in Feathermoon."
    }
    Q[7483] = {
        name = "Buchband der Schnelligkeit",
        note = "Wiederholbar. Setzt voraus, dass zuerst „Elfenlegenden“ Eurer Fraktion abgegeben wurde.",
        objective = "Bringt ein Buchband der Schnelligkeit, 1 makellosen schwarzen Diamanten, 2 große glänzende Splitter und 2 mal das Blut von Helden, zum Hüter des Wissens Lydros in Düsterbruch, um ein Arkanum der Schnelligkeit zu erhalten."
    }
    Q[7484] = {
        name = "Buchband des Fokus",
        note = "Wiederholbar. Setzt voraus, dass zuerst „Elfenlegenden“ Eurer Fraktion abgegeben wurde.",
        objective = "Bringt ein Buchband des Fokus, 1 makellosen schwarzen Diamanten, 4 große glänzende Splitter und 2 mal Schattenhaut, zum Hüter des Wissens Lydros in Düsterbruch, um ein Arkanum des Fokus zu erhalten."
    }
    Q[7485] = {
        name = "Buchband des Schutzes",
        note = "Wiederholbar. Setzt voraus, dass zuerst „Elfenlegenden“ Eurer Fraktion abgegeben wurde.",
        objective = "Bringt ein Buchband des Schutzes, 1 makellosen schwarzen Diamanten, 2 große glänzende Splitter und 1 ausgefranste Monstrositätenstickerei zum Hüter des Wissens Lydros in Düsterbruch, um ein Arkanum des Schutzes zu erhalten."
    }
    Q[7486] = {
        name = "Die Belohnung eines Helden",
        objective = "Fordert Eure Belohnung aus Hydraxis' Kasten in Azshara ein, nachdem Majordomus Executus besiegt wurde."
    }
    Q[7488] = {
        name = "Lethtendris' Netz",
        note = "Das Netz wird von Lethtendris fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt Lethtendris' Netz zu Latronicus Moonspear in der Festung Feathermoon, in Feralas."
    }
    Q[7489] = {
        name = "Lethtendris' Netz",
        note = "Das Netz wird von Lethtendris fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt Lethtendris' Netz zu Talo Thornhoof im Camp Mojache in Feralas."
    }
    Q[7490] = {
        name = "Sieg für die Horde",
        note = "Löst den Weltbuff 'Schlachtruf der Drachentöter' in Orgrimmar aus!",
        objective = "Präsentiert Onyxias Kopf Thrall im Tal der Weisheit in Orgrimmar."
    }
    Q[7495] = {
        name = "Sieg für die Allianz",
        note = "Löst den Weltbuff 'Schlachtruf der Drachentöter' in Sturmwind aus!",
        objective = "Präsentiert Onyxias Kopf Hochlord Bolvar Fordragon in der Burg Sturmwind."
    }
    Q[7498] = {
        name = "Garona: Eine Studie über Heimlichkeit und Verrat",
        note = "Schurken-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7499] = {
        name = "Kodex der Verteidigung",
        note = "Krieger-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7500] = {
        name = "Das Arkanistenkochbuch",
        note = "Magier-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7501] = {
        name = "Vom Licht und wie man es schwingt",
        note = "Paladin-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7502] = {
        name = "Schatten einspannen",
        note = "Hexenmeister-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7503] = {
        name = "Das größte Volk von Jägern",
        note = "Jäger-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7504] = {
        name = "Heiliger Fleischklops: Was das Licht Dir nicht erzählt",
        note = "Priester-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7505] = {
        name = "Frostschock und Du",
        note = "Schamanen-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7506] = {
        name = "Der Smaragdgrüne Traum",
        note = "Druiden-Klassenbuch. Klickt das Buch an, um die Quest zu starten.",
        objective = "Bringt das Buch seinen rechtmäßigen Besitzern zurück."
    }
    Q[7507] = {
        name = "Nostros Kompendium",
        note = "Für Krieger und Paladine. Lydros vergibt anschließend „Das Schmieden von Quel'Serrar“, das in Onyxias Hort abgeschlossen wird.",
        objective = "Bringt Nostros Kompendium des Drachentötens zurück in das Athenaeum."
    }
    Q[7509] = {
        name = "Das Schmieden von Quel'Serrar",
        note = "Schwertquest für Krieger und Paladine.",
        objective = "Legt die ungeschmiedete runenverzierte Klinge vor Onyxia ab, damit ihr Feueratem sie erhitzt, und stoßt sie anschließend in ihren Leichnam."
    }
    Q[7563] = {
        name = "Kochendes Blut",
        objective = "Mor'zul Bloodbringer in der brennenden Steppe möchte, dass Ihr ihm 30 Flaschen mit dem Blut der tobenden Bestien bringt."
    }
    Q[7564] = {
        name = "Garzeeki Wildeyes",
        objective = "Bringt den Behälter mit Blut zu Gorzeeki Wildeyes in der brennenden Steppe."
    }
    Q[7604] = {
        name = "Ein verbindlicher Vertrag",
        note = "Schmiedekunst. Bringt einen Sulfuronblock (Golemagg, Geschmolzener Kern) zu Lokhtos im Grimmschnauzen-Bierkeller, um den Vertrag zu erhalten, und gebt ihn für die Pläne des Sulfuronhammers wieder ab.",
        objective = "Bringt einen Sulfuronblock (von Golemagg der Verbrenner im Geschmolzenen Kern) zu Lokhtos Düsterfeilsch in den Schwarzfelstiefen."
    }
    Q[7622] = {
        name = "Die Waage von Licht und Schatten",
        objective = "Rettet 50 Bauern vor dem Angriff der Geißel in den Östlichen Pestländern, bevor 15 Bauern sterben, und vereint das Auge der Göttlichkeit mit dem Auge des Schattens."
    }
    Q[7623] = {
        name = "Lord Banehollow",
        objective = "Erwerbt schattenhaftige Tränke von Gorzeeki in der brennenden Steppe. Benutzt die Tränke um durch Jaedenar zu reisen und sprecht mit Lord Banehollow."
    }
    Q[7624] = {
        name = "Ulathek der Verräter",
        objective = "Stellt Euch Ulathek und bringt das Herz des Verräters zu Lord Banehollow in Jaedenar."
    }
end)()
;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[7625] = {
        name = "Xorothianischer Sternenstaub",
        objective = "Erwerbt xorothianischen Sternenstaub von Ur'dan. Bringt es anschließend Gorzeeki in der brennenden Steppe."
    }
    Q[7626] = {
        name = "Die Glocke von Dethmoora",
        objective = "Bringt 10 Elixiere der Schattenmacht zu Gorzeeki Wildeyes in die brennende Steppe."
    }
    Q[7627] = {
        name = "Das Rad des Schwarzen Marsches",
        objective = "Bringt 6 große glänzende Splitter und 25 Stücke Dunkeleisenerz zu Gorzeeki Wildeyes in die brennende Steppe."
    }
    Q[7628] = {
        name = "Die Altarkerze des Jüngsten Gerichts",
        objective = "Bringt 35 Schuppen eines schwarzen Drachen zu Gorzeeki Wildeyes in der brennenden Steppe."
    }
    Q[7629] = {
        name = "Wichtellieferung",
        note = "Hexenmeister-Schreckensrossquest. Lasst den Wichtel im Glas am Alchemielabor in Ras Frostraunens Raum frei und wartet auf das Pergament.",
        objective = "Bringt den Wichtel im Gefäß in das Alchimielabor in der Scholomance. Bringt nach der Herstellung des Pergaments, dass Gefäß zurück zu Gorzeeki Wildeyes."
    }
    Q[7630] = {
        name = "Arkanit",
        objective = "Bringt 3 Arkanitbarren zu Gorzeeki in der brennenden Steppe."
    }
    Q[7631] = {
        name = "Schreckensross von Xoroth",
        note = "Hexenmeister-Schreckensrossquest. Führt nach Immol'thars Tod das Ritual in seinem Gefängnis mit J'eevees Glas, dem schwarzen Leitstein und den xorothianischen Glyphen durch. Bringt Seelensplitter mit.",
        objective = "Lest Morzuls Anweisungen. Beschwört ein xorothianisches Schreckensross, besiegt es und bindet seinen Geist an Euch."
    }
    Q[7632] = {
        name = "Das uralte Blatt & Reife blaue Drachensehne",
        objective = "Erbeutet die Reife blaue Drachensehne von Azuregos in Azshara für den epischen Jägerköcher sowie das Auge des Schattens von Lord Kazzak."
    }
    Q[7636] = {
        name = "Holzstab der Uralten",
        objective = "Besiegt die vier Dämonen Simone, Klinfran, Solenor und Artorius im Einzelkampf und bringt ihre Köpfe zu Vartrus dem Uralten im Teufelswald."
    }
    Q[7637] = {
        name = "Ein Opfer darbieten",
        objective = "Reist nach Ironforge und besorgt Euch Hohepriester Rohans Weihrauchschwenker. Eine Spende von 150 Gold wird erforderlich sein, um es zu bekommen."
    }
    Q[7639] = {
        name = "Lass Gerechtigkeit walten",
        objective = "Bringt den Weihrauchschwenker zu Lord Grayson Shadowbreaker in Stormwind zurück."
    }
    Q[7640] = {
        name = "Der Exorzismus des Schreckenstals",
        objective = "Vertreibt mit Hilfe des Weihrauchschwenkers die Geister im Schreckenstal. Vernichtet 25 Schreckenstalgeister und kehrt anschließend zu Lord Grayson Shadowbreaker im Kathedralenviertel von Stormwind zurück."
    }
    Q[7641] = {
        name = "Grimand Elmores Werk",
        objective = "Sprecht mit Grimand Elmore im Zwergendistrikt von Stormwind."
    }
    Q[7642] = {
        name = "Fünf Dinge",
        objective = "Bringt 40 Lagen Runenstoff, 6 Arkanitbarren, 10 Artha's Tränen, 5 Phiolen heiliges Wasser aus Stratholme und 150 Gold zu Grimand Elmore im Zwergendistrikt von Stormwind."
    }
    Q[7643] = {
        name = "Der uralte Pferdegeist",
        note = "Paladin-Streitrossquest. Tötet Tendris Wucherborke, füttert dann den uralten Pferdegeist und übergebt ihm den Arkanitharnisch. Bringt das mannaangereicherte Pferdefutter von Merideth Carlson aus Süderstade mit.",
        objective = "Beschafft spezielles Pferdefutter mit dem man ein Geisterpferd füttern kann. Meredith Carlson in Southshore scheint dafür eine recht gute Quelle zu sein. Reist anschließend nach Düsterbruch in Feralas und tötet Tendris Wucherborke. Dies wird den uralten Pferdegeist befreien. Füttert den Geist zur Beruhigung mit dem speziellen Pferdefutter. Gebt dem Pferdegeist das Arkanitpferdegeschirr, um es segnen zu lassen."
    }
    Q[7644] = {
        name = "Gesegnetes Arkanitpferdegeschirr",
        objective = "Kehrt mit dem gesegneten Arkanitpferdegeschirr zu Lord Grayson Shadowbreaker in das Kathedralenviertel von Stormwind zurück."
    }
    Q[7645] = {
        name = "Mit Mana angereichertes Pferdefutter",
        objective = "Treibt 20 angereicherte Manakekse - die ausschlaggebende Zutat für die Herstellung von mit Mana angereichertem Pferdefutter - für Merideth Carlson aus Southshore in dem Vorgebirge von Hillsbrad auf. Die Argentumdämmerung ist als alleiniger Händler dieser Kekse bekannt. Zusätzlich müsst Ihr ihre Gefühle noch mit 50 Goldstücken besänftigen."
    }
    Q[7646] = {
        name = "Das Orakel der Anrufung",
        objective = "Bringt Lord Grayson Shadowbreaker im Kathedralenviertel von Stormwind einen Azerothianischen Diamanten und einen makellosen schwarzen Diamanten."
    }
    Q[7647] = {
        name = "Gerechtigkeit und Erlösung",
        note = "Paladin-Streitrossquest. Säubert Blutrippes Keller im Großen Beinhaus, benutzt die Weissagungskugel und besiegt die Geister sowie Todesritter Dunkelreißer.",
        objective = "Benutzt das Orakel der Anrufung im Herzen des Kellergewölbes des großen Ossuariums, in Scholomance. Damit ruft Ihr die verfluchten Geister, über deren Schicksal Ihr richten müsst. Durch das besiegen der Geister wird der Todesritter Schattensichel beschworen. Besiegt ihn und holt Euch die verlorene Seele des gefallenen Streitrosses. Gebt die Seele des gefallenen Streitrosses und das gesegnete und verzauberte Pferdegeschirr Schattensichels gefallenem Streitross zurück."
    }
    Q[7648] = {
        name = "Grimands feinste Arbeit",
        objective = "Bringt das Arkanitpferdegeschirr zur Begutachtung zu Lord Grayson Shadowbreaker im Kathedralenviertel von Stormwind."
    }
    Q[7667] = {
        name = "Materielle Unterstützung",
        objective = "Wenn Ihr Sagorne Crestrider im Tal der Weisheit von Orgrimmar helfen wollt, so bringt ihm einen azerothianischen und einen makellosen schwarzen Diamanten."
    }
    Q[7668] = {
        name = "Die Bedrohung durch Schattensichel",
        note = "Schamanenquest. Säubert Blutrippes Keller, benutzt die Weissagungskugel, besiegt Todesritter Dunkelreißer und bringt seinen Kopf zurück.",
        objective = "Wendet das Orakel der Anrufung inmitten des Kellergewölbes des großen Ossuariums in Scholomance an. Ihr werdet damit Geister herbeirufen, die es zu bekämpfen gilt. Nach Vernichtung dieser Geister wird der Todesritter Schattensichel auftauchen; besiegt ihn. Bringt Schattensichels Kopf zu Sagorne Creststrider im Tal der Weisheit in Orgrimmar."
    }
    Q[7703] = {
        name = "Die offene Rechnung der Gordok",
        objective = "Findet die Stulpen der Gordokmacht und bringt sie zu Captain Kromcrush in Düsterbruch. Kromcrush zufolge sagen die \"Alte Zeit Geschichten\", dass Tortheldrin - ein \"gruseliger\" Elf, der sich selbst als Prinz bezeichnet- sie einem der Gordokkönige gestohlen hat."
    }
    Q[7761] = {
        name = "Blackhands Befehl",
        note = "Schaltet die Befehlskugel außerhalb von UBRS als direkten Zugang zum Pechschwingenhort frei.",
        objective = "Berührt Drakkisaths Brandmal hinter General Drakkisath in der Oberen Schwarzfelsspitze."
    }
    Q[7781] = {
        name = "Der Herrscher von Blackrock",
        note = "Löst den Weltbuff 'Schlachtruf der Drachentöter' in Sturmwind aus!",
        objective = "Bringt Nefarians Kopf zu Hochlord Bolvar Fordragon in der Burg Sturmwind."
    }
    Q[7783] = {
        name = "Der Herrscher von Blackrock",
        note = "Löst den Weltbuff 'Schlachtruf der Drachentöter' in Orgrimmar aus!",
        objective = "Bringt Nefarians Kopf zu Thrall in Orgrimmar."
    }
    Q[7848] = {
        name = "Abstimmung mit dem Kern",
        note = "Schaltet Lothos Felsspalters direkten Teleport in den Geschmolzenen Kern frei.",
        objective = "Dringt zum Eingangsportal des Geschmolzenen Kerns in den Schwarzfelstiefen vor, birgt ein Kernfragment und bringt es zu Lothos Felsspalter im Schwarzfels."
    }
    Q[8153] = {
        name = "Gehörnte Renner",
        objective = "Bringt ein perfektes Rennergeweih zu Ogtinc nach Azshara. Er befindet sich auf den Klippen nordöstlich der Ruinen von Eldarath."
    }
    Q[8181] = {
        name = "Konfrontiert Yeh'kinya",
        note = "Fortsetzung der Questreihe um die Tafeln von Mosh'aru aus dem Versunkenen Tempel und der Unteren Schwarzfelsspitze.",
        objective = "Reist zur Insel Yojamba im Schlingendorntal und stellt Yeh'kinya gemeinsam mit Molthor zur Rede."
    }
    Q[8183] = {
        name = "Das Herz von Hakkar",
        note = "Löst den Weltbuff 'Geist von Zandalar' auf der Insel Yojamba und in Beutebucht aus!",
        objective = "Bringt das Herz von Hakkar zu Molthor auf der Insel Yojamba im Schlingendorntal."
    }
    Q[8192] = {
        name = "Vorbilder der Macht & Zandalar-Verzauberungen",
        objective = "Tauscht Urzeitliche Hakkari-Rüstungsteile, Münzen und Götzen bei den Zandalari auf der Insel Yojamba und bei Zanza dem Ruhelosen in Zul'Gurub gegen Klassensets und Kopf-/Bein-Verzauberungen ein."
    }
    Q[8227] = {
        name = "Nats Maßband",
        note = "Schaltet den Kauf von Matschstinkerködern bei Nat Pagle frei, um den geheimen Boss Gahz'ranka in Zul'Gurub zu beschwören!",
        objective = "Bringt Nats Maßband aus Zul'Gurub zu Nat Pagle in den Düstermarschen."
    }
    Q[8231] = {
        name = "Wellenjagd",
        objective = "Bringt 6 Wellenhauerschuppen zu Ogtinc in Azshara. Ogtinc wohnt oberhalb des Kliffs, nordöstlich der Ruinen von Eldarath."
    }
    Q[8232] = {
        name = "Der grüne Drache",
        note = "Jäger-Klassenquest. Der Zahn von Morphaz wird von Morphaz fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt Morphaz' Zahn zu Ogtinc in Azshara. Ogtinc wohnt oberhalb des Kliffs, nordöstlich der Ruinen von Eldarath."
    }
    Q[8234] = {
        name = "Die versiegelte azurblaue Tasche",
        objective = "Erlangt die versiegelte azurblaue Tasche von dem Schamanen der Holzschlundfeste in Azshara zurück. Bringt sie anschließend zum Erzmagier Xylem, der ebenfalls in Azshara zu finden ist."
    }
    Q[8235] = {
        name = "Verschlüsselte Fragmente",
        objective = "Bringt Erzmagier Xylem in Azshara 10 verschlüsselte Fragmente."
    }
    Q[8236] = {
        name = "Der azurblaue Schlüssel",
        note = "Schurken-Klassenquest. Der Azurschlüssel wird von Morphaz fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Bringt den azurblauen Schlüssel zu Lord Jorach Ravenholdt."
    }
    Q[8251] = {
        name = "Magischer Staub",
        objective = "Bringt Erzmagier Xylem in Azshara 10 glitzernde Staubproben."
    }
    Q[8252] = {
        name = "Die Koralle der Sirenen",
        objective = "Sammelt 6 verzauberte Korallen und bringt sie zum Erzmagier Xylem."
    }
    Q[8253] = {
        name = "Vernichtet Morphaz",
        note = "Magier-Klassenquest. Der Arkansplitter wird von Morphaz fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Beschafft den arkanen Splitter von Morphaz' Leichnam und kehrt mit ihm zu Erzmagier Xylem zurück."
    }
    Q[8255] = {
        name = "Renner für einen höheren Zweck",
        objective = "Beschafft 4 gesunde Rennerdrüsen und bringt sie zu Ogtinc in Azshara. Ihr findet ihn auf den Klippen, nordöstlich der Ruinen von Eldarath."
    }
    Q[8256] = {
        name = "Sekret des Untodes",
        objective = "Beschafft ein Sekret des Untodes für Ogtinc in Azshara. Ihr findet ihn auf den Klippen, nordöstlich der Ruinen von Eldarath."
    }
    Q[8257] = {
        name = "Morphaz' Blut",
        note = "Priester-Klassenquest. Morphaz' Blut wird bei Greta Mooshuf abgegeben, nicht bei Ogtinc.\n\nOptionale Einführungsquest:",
        objective = "Tötet Morphaz im versunkenen Tempel von Atal'Hakkar und bringt Greta Mosshoof im Teufelswald sein Blut. Der Eingang zum versunkenen Tempel liegt in den Sümpfen des Elends."
    }
    Q[8410] = {
        name = "Elementarbeherrschung",
        objective = "Bath'rah der Windbehüter möchte, dass Ihr jeweils eine Probe Luft, Feuer, Erde und Wasser für ihn sammelt."
    }
    Q[8412] = {
        name = "Geistertotem",
        objective = "Bringt Bath'rah dem Windbehüter die Komponenten für das Geistertotem."
    }
    Q[8413] = {
        name = "Die Macht des Voodoos",
        note = "Schamanen-Klassenquest. Benötigt je 2 bernsteinfarbene, blaue und grüne Voodoofedern von den sechs Trollwächtern: Gasher, Mijan, Zolo, Hukku, Zul'Lor und Loro.",
        objective = "Bringt Bath'rah dem Windbehüter die Voodoofedern."
    }
    Q[8414] = {
        name = "Austreibung des Bösen",
        objective = "Sammelt 20 Geißelsteine des Dieners und bringt sie zu Hohepriester Thel'danis in den westlichen Pestländern."
    }
    Q[8416] = {
        name = "Gereinigte Geißelsteine",
        objective = "Bringt den gereinigten Geißelstein zu Kommandant Ashlan Valorfist an der Chillwindspitze."
    }
    Q[8418] = {
        name = "Erschaffung des Steins der Macht",
        note = "Paladin-Klassenquest. Benötigt je 2 bernsteinfarbene, blaue und grüne Voodoofedern von den sechs Trollwächtern: Gasher, Mijan, Zolo, Hukku, Zul'Lor und Loro.\n\nOptionale Einführungsquest:",
        objective = "Bringt die Voodoofedern zu Ashlam Valorfist."
    }
    Q[8419] = {
        name = "Die Bitte eines Wichtels",
        objective = "Bringt ein Stück Teufelsstoff zu Impsy im Teufelswald."
    }
    Q[8420] = {
        name = "Heiß und brennend",
        objective = "Bringt ein Stück Teufelsstoff zu Impsy im Teufelswald."
    }
    Q[8421] = {
        name = "Das richtige Zeug",
        objective = "Bringt 10 Stück faules Holz und 4 Blutgiftessenzen zu Impsy im Teufelswald."
    }
    Q[8422] = {
        name = "Federn von Trollen",
        note = "Hexenmeister-Klassenquest. Benötigt je 2 bernsteinfarbene, blaue und grüne Voodoofedern von den sechs Trollwächtern: Gasher, Mijan, Zolo, Hukku, Zul'Lor und Loro.",
        objective = "Bringt 6 Voodoofedern von den Trollen aus dem versunkenen Tempel."
    }
    Q[8423] = {
        name = "Kriegerverwandtschaft",
        objective = "Tötet 7 Hölleneber in den verwüsteten Landen und kehrt zu dem gefallenen Helden der Horde zurück."
    }
    Q[8424] = {
        name = "Krieg den Schattenanbetern",
        objective = "Merzt die Schattenanbeter in den verwüsteten Landen aus und kehrt zum gefallenen Helden der Horde zurück."
    }
    Q[8425] = {
        name = "Voodoofedern",
        note = "Krieger-Klassenquest für beide Fraktionen. Benötigt je 2 bernsteinfarbene, blaue und grüne Voodoofedern von den sechs Trollwächtern: Gasher, Mijan, Zolo, Hukku, Zul'Lor und Loro.\n\nOptionale Einführungsquest:",
        objective = "Bringt die Voodoofedern der Trolle im versunkenen Tempel zu dem gefallenen Helden der Horde."
    }
    Q[8446] = {
        name = "Eingehüllt in Alpträume",
        objective = "Bringt das vom Alptraum umhüllte Objekt (von Emeriss, Lethon, Taerar oder Ysondre) zu Bewahrer Remulos auf der Mondlichtung."
    }
    Q[8697] = {
        name = "Rüstzeug des Zirkels des Cenarius (AQ20 Sets)",
        objective = "Tauscht Qiraji-Griffe, Tücher und Ringe zusammen mit Skarabäen und Götzen in der Burg Cenarius gegen eure Klassenwaffe, euren Umhang und euren Ring ein."
    }
    Q[8730] = {
        name = "Nefarius' Verderbnis",
        note = "Teil der Questreihe um das Szepter der Sandstürme. Ein rechtzeitiger Abschluss gewährt außerdem „Vom Schreibtisch von Lord Victor Nefarius“.",
        objective = "Besiegt Nefarian innerhalb von 5 Stunden nach dem Gespräch mit Vaelastrasz und erbeutet den Roten Szeptersplitter."
    }
    Q[8789] = {
        name = "Imperiale Qirajiwaffen",
        objective = "Bringt 1 Imperiale Qirajiwaffen und 3 Elementiumerz zu Arygos im Tempel von Ahn'Qiraj."
    }
    Q[8790] = {
        name = "Imperiale Qirajiinsignien",
        objective = "Bringt 1 Imperiale Qirajipracht und 3 Elementiumerz zu Merithra des Traums im Tempel von Ahn'Qiraj."
    }
    Q[8791] = {
        name = "Der Untergang von Ossirian",
        objective = "Bringt den Kopf von Ossirian dem Narbenlosen zu Kommandant Mar'alith in der Burg Cenarius in Silithus."
    }
    Q[8801] = {
        name = "C'Thuns Vermächtnis / Der Retter von Kalimdor",
        objective = "Präsentiert das Auge von C'Thun Caelestrasz im Tempel von Ahn'Qiraj."
    }
    Q[8945] = {
        name = "Die letzte Bitte eines toten Mannes",
        note = "Zeitlimit: Rettet Ysida Harmon, indem Ihr Baron Rivendare innerhalb von 45 Minuten besiegt. Benutzt den extradimensionalen Geisterentdecker, um Anthion zu sehen.",
        objective = "Geht nach Stratholme und befreit Ysida Harmon aus den Fängen von Baron Rivendare."
    }
    Q[9051] = {
        name = "Giftexperiment",
        objective = "Stecht einen Teufelssaurier mit dem Teufelssaurierhaken."
    }
    Q[9052] = {
        name = "Blutblütengift",
        objective = "Sammelt Blutkappenpilze und Gorishistachel und kehrt zu Torwa Pathfinder im Un'Goro Krater zurück."
    }
    Q[9053] = {
        name = "Eine bessere Zutat",
        note = "Druiden-Klassenquest. Die faulige Ranke wird von Atal'alarion im Untergeschoss des Tempels fallen gelassen.\n\nOptionale Einführungsquest:",
        objective = "Beschafft Euch eine Fäulnisranke von dem Wächter auf dem Grund des versunkenen Tempels und kehrt zu Torwa Pathfinder zurück."
    }
    Q[9120] = {
        name = "Der Niedergang Kel'Thuzads",
        objective = "Bringt Kel'Thuzads Phylakterium zu Vater Inigo Montoy bei der Kapelle des Hoffnungsvollen Lichts in den Östlichen Pestländern."
    }
    Q[9121] = {
        name = "Die Zitadelle des Schreckens - Naxxramas",
        note = "Wohlwollend: 5 Arkankristalle, 2 Nexuskristalle, 1 Rechtschaffene Kugel, 60g. Respektvoll: 2 Arkankristalle, 1 Nexuskristall, 30g. Ehrfürchtig: Kostenlos!",
        objective = "Bringt die benötigten Materialien zu Erzmagierin Angela Dosantos bei der Kapelle des Hoffnungsvollen Lichts, um den Zugang zu Naxxramas freizuschalten."
    }
    Q[9230] = {
        name = "Ramaladnis eisiger Griff",
        objective = "Bergt das Schicksal von Ramaladni in Naxxramas und bringt es zur Kapelle des Hoffnungsvollen Lichts."
    }
    Q[9256] = {
        name = "Atiesh, Hohestab des Wächters",
        objective = "Vereint 40 Splitter von Atiesh mit dem Stabkopf (Kel'Thuzad) und dem Stabfuß (C'Thun) und reinigt den Stab anschließend in Stratholme."
    }
    Q[78261] = {
        name = "Das Horn von Xelthos",
        objective = "Findet das Horn von Xelthos in Burg Schattenfang. Bringt es anschließend zu Cs totem Briefkasten bei Lohenscheit. Ihr müsst den Auftrag allein erledigen."
    }
    Q[78307] = {
        name = "Das Horn von Xelthos",
        note = "Schurken-Klassenquest. Cs Brief kommt mit Stufe 20 in einer Hauptstadt an; nehmt den Auftrag am Toten Briefkasten bei Lohenscheit an. Haltet einen Taschenplatz frei.",
        objective = "Holt Eure Bezahlung von C am Toten Briefkasten bei Lohenscheit ab."
    }
    Q[78676] = {
        name = "Das Auge von Bhossca",
        objective = "Findet das Auge von Bhossca im Scharlachroten Kloster. Bringt es anschließend zu Cs totem Briefkasten bei Lohenscheit. Ihr müsst den Auftrag allein erledigen."
    }
    Q[78699] = {
        name = "Das Auge von Bhossca",
        note = "Schurken-Klassenquest nach „Das Horn von Xelthos“; Cs nächster Brief (etwa mit Stufe 30) schickt Euch wieder zum Toten Briefkasten. Tragt in jedem Flügel die Uniform eines scharlachroten Initianden: Verstohlenheit oder ein Angriff entfernt sie.",
        objective = "Holt Eure Bezahlung von C am Toten Briefkasten bei Lohenscheit ab."
    }
    Q[92069] = {
        name = "Reißende Klauen, durchbohrende Hauer",
        note = "Welkmaul und Knochenschnauze befinden sich auf unterschiedlichen Wegen: Nehmt beide.",
        objective = "Bringt die Klauen des Großen Bären und die Hauer des Ungebrochenen zu Ogtinc in Azshara."
    }
    Q[92343] = {
        name = "Die Wurzel des Problems",
        objective = "Sammelt 10 Wurzelkappen von Nordrassil in der Schwarzmaulfeste."
    }
    Q[92344] = {
        name = "Die Wurzel des Problems",
        objective = "Sammelt 10 Wurzelkappen von Nordrassil in der Schwarzmaulfeste."
    }
    Q[92345] = {
        name = "Unter Nordrassil",
        objective = "Sprecht mit Mathrengyl Bärenfährte in der Enklave des Cenarius in Darnassus."
    }
    Q[92346] = {
        name = "Unter Nordrassil",
        objective = "Sprecht mit Nara Wildmähne auf der Anhöhe der Ältesten in Donnerfels."
    }
    Q[92401] = {
        name = "Eine verängstigte Bitte",
        objective = "Untersucht das Verschwinden von Edward Heartweaver in den Ruinen von Lordaeron."
    }
    Q[92415] = {
        name = "Denk daran, ich liebe dich",
        note = "Diese Quest startet durch den Gegenstand „Blutbefleckter Brief“.",
        objective = "Bringt den blutbefleckten Brief zu Waisenmatrone Nachtigall."
    }
    Q[92421] = {
        name = "Die Gerechtigkeit des Lichts",
        objective = "Sammelt 25 intakte Gliedmaßen in den Ruinen von Lordaeron."
    }
    Q[92422] = {
        name = "Der Zorn von Rath'mael",
        objective = "Tötet Rath'mael in den Ruinen von Lordaeron."
    }
    Q[92432] = {
        name = "Eine alarmierende Bitte",
        objective = "Meldet Euch beim Abbild von Erzmagierin Modera in der Nähe von Dalaran.",
        turnin = "Abbild von Erzmagierin Modera, Lordameresee nahe Dalaran"
    }
    Q[92434] = {
        name = "Blut in den Straßen",
        note = "Benötigt die Dalaran-Quests von Magus Wordeen Voidglare. 'Steinmarken' und 'Armschienen der Bindung' von Keeper Bel'varil sind optional und für die Einstimmung nicht erforderlich.",
        objective = "Findet am Lordameresee einen Weg nach Dalaran hinein.",
        pickup = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad",
        turnin = "Abbild von Erzmagierin Modera, Lordameresee nahe Dalaran"
    }
    Q[92457] = {
        name = "Verhungernder Arkaner",
        note = "Möglicherweise befinden sich im Inneren nicht genug dieser Gegner, um die Quest in einem einzigen Durchgang abzuschließen.",
        objective = "Besiegt 8 suchende Fragmente, 8 gesättigte Fragmente und 8 Manaechos in Dalaran für Erzmagierin Modera vor Dalaran.",
        pickup = "Erzmagierin Modera, vor Dalaran am Lordameresee",
        turnin = "Erzmagierin Modera, vor Dalaran am Lordameresee"
    }
    Q[92458] = {
        name = "Das Herz der Störung",
        objective = "Holt den Arkanpartikel für das Abbild von Erzmagierin Modera in der Nähe von Dalaran.",
        pickup = "Abbild von Erzmagierin Modera, Lordameresee nahe Dalaran",
        turnin = "Abbild von Erzmagierin Modera, Lordameresee nahe Dalaran"
    }
    Q[92742] = {
        name = "Test der Brunnen",
        objective = "Benutzt das Brunnenwasser-Probeset an den Brunnen des Jansen-Hofs und der Molsen-Farm."
    }
    Q[92744] = {
        name = "Murlochkiemen",
        objective = "Sammelt 7 Kiemen von Küstenmurlocs entlang der Küste von Westfall."
    }
    Q[92745] = {
        name = "Der Status der Minen",
        objective = "Tötet 4 Koboldgräber in Jangoschacht und 6 Flusspfotenminenarbeiter im Steinbruch an der Goldküste."
    }
    Q[92747] = {
        name = "Moonbrookspionage",
        objective = "Sammelt 8 verdächtige Industrievorräte in Mondbruch."
    }
    Q[92748] = {
        name = "Explosive Beratung",
        objective = "Reist in den Zwergendistrikt von Sturmwind und findet einen Ingenieur, der mit Sprengstoff helfen kann."
    }
    Q[92749] = {
        name = "Ein explosiver Plan",
        note = "Raues Dynamit kann hergestellt, gehandelt oder im Auktionshaus gekauft werden.",
        objective = "Beschafft 10 raues Dynamit und kehrt anschließend zu Sprite Jumpsprocket in Sturmwind zurück."
    }
    Q[92750] = {
        name = "Detonation aus der Ferne",
        objective = "Sprecht mit dem Sturmwinder Geheimdienst über einen Fernzünder."
    }
    Q[92751] = {
        name = "Detonation aus der Ferne",
        objective = "Bringt das Fernzünder-Set zurück zu Sprite Jumpsprocket im Zwergendistrikt."
    }
    Q[92752] = {
        name = "Explosive Beratung",
        objective = "Kehrt mit dem fertigen Sprengstoff zu Alba Fairmoon im Gasthaus der Späherkuppe in Westfall zurück."
    }
    Q[92753] = {
        name = "Zerstörung in den Todesminen",
        objective = "Platziert den Sprengstoff neben der Schmiede in den Todesminen."
    }
    Q[92819] = {
        name = "Zerstörung in den Todesminen",
        note = "Der Teil in den Todesminen ist Schritt 10 der Reihe: Platziert den extrem zerstörerischen Sprengstoff neben der Schmiede in den Todesminen und trefft anschließend Alba Schönmond am Ausgang der Todesminen.",
        objective = "Benutzt den Zünder."
    }
    Q[93680] = {
        name = "Schlüssel zur Stadt",
        note = "Diese Quest kann gleichzeitig mit 'Einbruch ins Gefängnis' angenommen werden.",
        objective = "Beschafft den schmutzigen Schlüssel für Magus Wordeen Voidglare in Tarrens Mühle.",
        pickup = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad",
        turnin = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad"
    }
end)()
;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[94879] = {
        name = "Verstreutes Wissen",
        objective = "Sammelt 5 Seiten des Schattenhammers in Sonnenlichtung für Ashe Bernhalle in der Festung Fernwacht."
    }
    Q[94881] = {
        name = "Seltsame Schmuckstücke",
        objective = "Beschafft 25 Talismane des Schattenhammers von Schattenmagiern und Neophyten des Schattenhammers in Sonnenlichtung für Ashe Bernhalle in der Festung Fernwacht."
    }
    Q[94890] = {
        name = "Bringt mir seinen Kopf",
        objective = "Besiegt Oberanführer Kilgar im Schleier des Schattenhammers und bringt seinen Kopf zu Feldwebel Riftan."
    }
    Q[94907] = {
        name = "Ein kleiner Gefallen",
        objective = "Beschwört einen Diener des Schattenhammers an einem Fokus im Schleier des Schattenhammers und fangt ihn mit Bernhalles Seelenstein ein."
    }
    Q[94968] = {
        name = "Auge von Mugg",
        objective = "Infiltriert die Festung Krol'dok und kehrt mit dem Beweis für den Tod ihres Anführers zu Krom'rosh zurück."
    }
    Q[94972] = {
        name = "Twilightfoliant",
        objective = "Beschafft den Folianten des Schattenhammers aus der Festung Krol'dok."
    }
    Q[94973] = {
        name = "Abguss von Krol'Dok",
        objective = "Findet jemanden in Rog'mar, der etwas über die Gussform wissen könnte."
    }
    Q[94974] = {
        name = "Schlüsselzutaten",
        note = "Behaltet jede Gussform aus Krol'dok, die Ihr erbeutet: Sie startet die Vorquest zu dieser Aufgabe.",
        objective = "Bringt 4 dickes Leder und 12 Eisenbarren zu Kreza Dunkeldorn."
    }
    Q[94975] = {
        name = "Ein Symbol der Rache",
        objective = "Sammelt 15 Kultistenohren vom Schattenhammerklan in der Festung Krol'dok."
    }
    Q[94980] = {
        name = "Abguss von Krol'Dok",
        objective = "Findet jemanden in der Festung Fernwacht, der etwas über die Gussform wissen könnte."
    }
    Q[94981] = {
        name = "Schlüsselzutaten",
        note = "Behaltet jede Gussform aus Krol'dok, die Ihr erbeutet: Sie startet die Vorquest zu dieser Aufgabe.",
        objective = "Bringt 4 dickes Leder und 12 Eisenbarren zu Alphonse Dumas."
    }
    Q[94982] = {
        name = "Auge von Mugg",
        objective = "Infiltriert die Festung Krol'dok und kehrt mit dem Beweis für den Tod ihres Anführers zu Kommandant Brant zurück."
    }
    Q[94983] = {
        name = "Twilight-Andenken",
        objective = "Sammelt 8 Armreifen des Schattenhammers vom Schattenhammerklan in der Festung Krol'dok."
    }
    Q[94984] = {
        name = "Twilightfoliant",
        objective = "Tötet Nar'gurk in der Festung Krol'dok und stellt alle wertvollen Informationen sicher."
    }
    Q[94997] = {
        name = "Verweilende Essenz",
        objective = "Bringt den Beutel voller verfluchter Andenken zu Ashe Bernhalle in der Festung Fernwacht."
    }
    Q[94998] = {
        name = "Kuriose Kuriosität",
        note = "Folgt vermutlich auf „Verweilende Essenz“ (noch nicht endgültig bestätigt).",
        objective = "Bringt den Beutel voller Andenken zu Melanie Zobel."
    }
    Q[95034] = {
        name = "Die Schuld",
        objective = "Sprecht mit Lumina Windsänger im Grabmal."
    }
    Q[95036] = {
        name = "Eine mondgeküsste Klinge",
        objective = "Sprecht mit Trevan Rol im Grabmal und bringt ihm die Materialien, die er benötigt."
    }
    Q[95111] = {
        name = "Ein unterschätztes Talent",
        objective = "Sprecht mit Ott und bittet ihn, Eure Klinge zu schmieden."
    }
    Q[95125] = {
        name = "Otts Meisterwerk",
        objective = "Seht zu, während Ott Eure Klinge schmiedet."
    }
    Q[95126] = {
        name = "Die Mondsilberklinge",
        objective = "Bringt Otts Meisterwerk zu Trevan Rol im Silberwald."
    }
    Q[95140] = {
        name = "Feuerauge der Alte",
        objective = "Benutzt die Mondsilberklinge, um Feuerauge den Alten im Silberwald zu vernichten."
    }
    Q[95189] = {
        name = "Wappen von Lordaeron",
        note = "Berichten aus der Community zufolge kann das Wappen an mehreren Stellen im Dungeon erscheinen, darunter obere Turmetagen, Seiten- oder Gruftkammern beim Baron sowie der Bereich um Bjork.",
        objective = "Bringt das Wappen von Lordaeron nach Sturmwind."
    }
    Q[95195] = {
        name = "Blutverschmiertes Insigne",
        objective = "Sammelt 10 blutbefleckte Insignien."
    }
    Q[95204] = {
        name = "Wappen von Lordaeron",
        note = "Berichten aus der Community zufolge kann das Wappen an mehreren Stellen im Dungeon erscheinen, darunter obere Turmetagen, Seiten- oder Gruftkammern beim Baron sowie der Bereich um Bjork.",
        objective = "Bringt das Wappen von Lordaeron nach Unterstadt."
    }
    Q[95216] = {
        name = "Die neue Seuche",
        objective = "Beschafft den hochgiftigen Erreger von Welkzahn."
    }
    Q[95250] = {
        name = "Scheußliche Kreaturen",
        objective = "Beschafft den Kopf des Barons in den Ruinen von Lordaeron."
    }
    Q[95663] = {
        name = "Gerüchte von den Dragonmaw",
        objective = "Reist ins Sumpfland und trefft den Todespirscher-Agenten in den Hügeln oberhalb des Drachenmal-Lagers.",
        pickup = "Zaruk, Hammerfall, Arathihochland",
        turnin = "Todespirscher-Agent, Hügel oberhalb des Drachenmal-Lagers, Sumpfland"
    }
    Q[95748] = {
        name = "Die alten Legenden der Gurubashi",
        objective = "Benutzt den Balg und die Holzkohle, um eine Abreibung der dritten Tafel der Trolllegende anzufertigen."
    }
    Q[95770] = {
        name = "Die Suche nach der verlorenen Stadt",
        objective = "Erkundet das Gebiet westlich des Üblen Riffs, findet den Höhleneingang und erstattet anschließend Kin'weelay Bericht."
    }
    Q[95773] = {
        name = "Feinde im Wasser",
        objective = "Sammelt 10 Dreizacke der Salzschuppen von Plänklern der Salzschuppen."
    }
    Q[95775] = {
        name = "Die Versunkene Stadt",
        objective = "Benutzt den Balg und die Holzkohle, um Abreibungen der vier Tafeln von I'lalai in der Versunkenen Stadt anzufertigen."
    }
    Q[95776] = {
        name = "...ist eine gute Laugenschuppe",
        note = "Kommandant Aggro'gosh bietet diese Quest an, sobald „Feinde im Wasser“ und „Die Suche nach der versunkenen Stadt“ (Kin'weelay) abgegeben wurden.",
        objective = "Tötet Var'Taka in der Versunkenen Stadt."
    }
    Q[95786] = {
        name = "Eine Bekanntschaft in Southshore",
        objective = "Bringt das Berichtsbündel der ungezähmten Küste (die Fetische, die Trolllegenden und den Spähbericht) zu Wissenshüter Dibbs in Süderstade."
    }
    Q[95787] = {
        name = "Zwei mit Wasser einnehmen",
        objective = "Fertigt Abreibungen der vier Tafeln von I'lalai in der Versunkenen Stadt an."
    }
    Q[95788] = {
        name = "Die Magie der Versunkenen Stadt",
        objective = "Sammelt 5 Fetische von I'lalai von den Trollen in der Versunkenen Stadt."
    }
    Q[95789] = {
        name = "Zwielichtige Salzseher",
        objective = "Sammelt 10 voodoodurchdrungene Artefakte von den Piraten der Salzseher in der Versunkenen Stadt."
    }
    Q[95791] = {
        name = "Der Kapitän der Salzseher",
        objective = "Tötet Kapitän Schreckensflut und 3 Leichenbeschauer der Salzseher in der Versunkenen Stadt."
    }
    Q[95798] = {
        name = "Das Netz der Magie",
        note = "Die Kirin Tor gewähren nur namhaften Besuchern Einlass nach Dalaran.",
        objective = "Bringt den Fetisch von I'lalai zu Abra Cadabra in Dalaran."
    }
    Q[95799] = {
        name = "Bericht für die Forscherliga",
        objective = "Bringt Dibbs' Übersetzungen von I'lalai zu Historiker Karnik in Eisenschmiede."
    }
    Q[95928] = {
        name = "Kristalline Elemente",
        objective = "Bringt Mayena Erdsucher einen feuchten Kristall, einen geladenen Kristall, einen giftigen Kristall und einen feurigen Kristall von der Terrasse des Formers."
    }
    Q[96078] = {
        name = "Eine Geschichte am Feuer",
        objective = "Bringt die Tafelabreibungen zu Meister Gadrin in Sen'jin in Durotar."
    }
    Q[96391] = {
        name = "Karte des Untergrunds",
        objective = "Bringt die Dunkeleisenkarte zu Erdseher Farsen in Dun Morogh."
    }
    Q[96393] = {
        name = "Eindringlinge in der Altstadt von Ironforge",
        note = "Die Questreihe beginnt mit der Dunkeleisenkarte, die von Dunkeleisenspionen in Dun Morogh fallen gelassen wird.",
        objective = "Betretet die Halle der Thanen und beschafft Durgen Dirgehammers Kopf."
    }
    Q[96394] = {
        name = "Die rastlosen Toten",
        objective = "Tötet 15 wütende Erscheinungen und 10 gequälte Seelen und bringt anschließend Anvilmars Geist zur Ruhe.",
        pickup = "Afadra Dunwall, oben in Alt-Eisenschmiede, außerhalb des Dungeons"
    }
    Q[96395] = {
        name = "Ein uralter Groll",
        objective = "Bringt den Geist von Faldrim Anvilmar zur Ruhe."
    }
    Q[96403] = {
        name = "Wichtige Erbstücke",
        objective = "Sammelt 8 zwergische Erbstücke in der Halle der Thanen."
    }
    Q[96770] = {
        name = "Der Kopf des Hexendoktors",
        objective = "Tötet Hexendoktor Zum'rah und bringt Zum'rahs Kopf zu Erzmagier Lan'dalock in Dalaran."
    }
    Q[96771] = {
        name = "Rache der Hochgeborenen",
        note = "Zalfan Mondschatten ist ein Hochgeborener unter den Anhängern des Schattenhammers im Inneren der Festung; sein genauer Standort ist noch nicht bekannt.",
        objective = "Reist zur Festung Krol'dok und tötet Zalfan Mondschatten."
    }
    Q[96772] = {
        name = "Das Tagebuch des Drachen",
        objective = "Bergt Zarlas Tagebuch aus den Tiefen des Verlieses von Alcaz.",
        pickup = "Erzmagier Lan'dalock, Dalaran, Alteracgebirge (15.6, 73.6)",
        turnin = "Erzmagier Lan'dalock, Dalaran, Alteracgebirge (15.6, 73.6)"
    }
    Q[96774] = {
        name = "Uralter Götze der Gurubashi",
        objective = "Bergt einen uralten Götzen der Gurubashi aus der Versunkenen Stadt."
    }
    Q[96775] = {
        name = "Zum'rahs Kopf",
        objective = "Tötet Hexendoktor Zum'rah und bringt Zum'rahs Kopf zu Mazu'kon in Mulgore."
    }
    Q[96800] = {
        name = "Überfällig",
        objective = "Holt das Buch 'Die verlorene Magie der Runenmeister' aus dem Scharlachroten Kloster."
    }
    Q[96984] = {
        name = "Das Herz der Störung",
        note = "Horde-Einstimmung für Dalaran. 'Steinmarken' und 'Armschienen der Bindung' können nebenbei erledigt werden, sind aber nicht erforderlich.",
        objective = "Sammelt den Arkanpartikel in Dalaran für Magus Wordeen Voidglare in Tarrens Mühle.",
        pickup = "Abbild von Erzmagierin Modera, Lordameresee nahe Dalaran",
        turnin = "Magus Wordeen Voidglare, Tarrens Mühle, Vorgebirge von Hillsbrad"
    }
    Q[97130] = {
        name = "Uralte Geheimnisse der Gurubashi",
        objective = "Bergt einen uralten Götzen der Gurubashi aus der Versunkenen Stadt."
    }
    Q[97173] = {
        name = "Magie des Schwarzschlunds",
        note = "Questgeber noch nicht bekannt.",
        objective = "Beschafft ein Ritualtotem der Schwarzmaul von Ältestenschamane Blutmähne in der Schwarzmaulfeste."
    }
    Q[97196] = {
        name = "Das Auge des Kältebringers",
        note = "Questgeber noch nicht bekannt. Amnennar der Kältebringer, der letzte Boss, trägt die Kugel bei sich.",
        objective = "Beschafft das Auge des Kältebringers aus den Hügeln der Klingenhauer."
    }
    Q[97198] = {
        name = "Magie des Schwarzschlunds",
        note = "Questgeber noch nicht bekannt.",
        objective = "Beschafft ein Ritualtotem der Schwarzmaul von Ältestenschamane Blutmähne in der Schwarzmaulfeste."
    }
    Q[97288] = {
        name = "Endlose Qual",
        note = "Die Gegenstandsauswahl wird bei der Folgequest „Endlose Qual“ in Unterstadt vergeben.",
        objective = "Bringt den abscheulichen Kopf nach Unterstadt."
    }
    Q[98423] = {
        name = "Das Abkommen des Einvernehmens",
        note = "Die Steintafel befindet sich in einem der Gewölbe im Reliquiar der Könige, in Durgen Dirgehammers letztem Bossraum. Öffnet die Gewölbe und interagiert mit der Tafel, bevor ihr den Dungeon verlasst.",
        objective = "Bringt den Vertrag der Verständigung zu Magni Bronzebart in Eisenschmiede."
    }
    Q[99156] = {
        name = "Patrouille zur Rückendeckung",
        objective = "Tötet Reißer im Nordosten von Tirisfal und bringt Reißers Herz zu Todeswache Linnea.",
        pickup = "Todeswache Linnea, Lager südöstlich von Brill, Tirisfal",
        turnin = "Todeswache Linnea, Lager südöstlich von Brill, Tirisfal"
    }
    Q[2930001] = {
        name = "Weiße Lochkarte",
        objective = "Tötet Gegner im äußeren Bereich von Gnomeregan, bis eine weiße Lochkarte erbeutet wird.",
        pickup = "Höhlentiefplünderer, Höhlentiefeindringlinge, verstrahlte Eindringlinge und verwirrte Aussätzige außerhalb der Instanz",
        turnin = "Behaltet die Karte für Matrixlochkartograph 3005-A"
    }
    Q[2930002] = {
        name = "Gelbe Lochkarte (Lochkartograph 3005-A)",
        objective = "Benutzt Matrixlochkartograph 3005-A mit der weißen Lochkarte, um eine gelbe Lochkarte zu erhalten.",
        pickup = "Matrixlochkartograph 3005-A, Werkstattbereich des Zugdepots, außerhalb der Instanz",
        turnin = "Ihr erhaltet eine gelbe Lochkarte"
    }
    Q[2930003] = {
        name = "Blaue Lochkarte (Lochkartograph 3005-B)",
        objective = "Benutzt Matrixlochkartograph 3005-B mit der gelben Lochkarte, um eine blaue Lochkarte zu erhalten.",
        pickup = "Matrixlochkartograph 3005-B, Schlafsaal (direkt hinter der Reinen Zone), in der Instanz",
        turnin = "Ihr erhaltet eine blaue Lochkarte"
    }
    Q[2930004] = {
        name = "Rote Lochkarte (Lochkartograph 3005-C)",
        objective = "Benutzt Matrixlochkartograph 3005-C mit der blauen Lochkarte, um eine rote Lochkarte zu erhalten.",
        pickup = "Matrixlochkartograph 3005-C, obere Plattform der Startrampe bei Elektrokutor 6000",
        turnin = "Ihr erhaltet eine rote Lochkarte"
    }
    Q[2930005] = {
        name = "Prismatische Lochkarte (Lochkartograph 3005-D)",
        objective = "Benutzt Matrixlochkartograph 3005-D mit der roten Lochkarte, um die prismatische Lochkarte zu erhalten, und bringt sie zu Meistermechaniker Gussrohr in Eisenschmiede.",
        pickup = "Matrixlochkartograph 3005-D, Westseite der unteren Ebene der Ingenieurslabore",
        turnin = "Meistermechaniker Gussrohr, Tüftlerstadt, Eisenschmiede"
    }
end)()
;(function()
    local Q = Prettier.QuestLocales.deDE.quests
    Q[92456] = {
        name = "Eine grüne Probe"
    }
    Q[92489] = {
        name = "Überwältigende Macht"
    }
    Q[95646] = {
        name = "Schrecken im Hochland"
    }
    Q[95647] = {
        name = "Im Dickicht verloren"
    }
    Q[95664] = {
        name = "Wissen der Ältesten"
    }
    Q[95682] = {
        name = "Her damit"
    }
    Q[95697] = {
        name = "Geschmackswandel"
    }
    Q[95772] = {
        name = "Suche nach Songblade"
    }
    Q[95795] = {
        name = "Gefallen im Moor"
    }
    Q[95809] = {
        name = "Herzverwoben"
    }
    Q[95810] = {
        name = "Reliktbeförderung"
    }
    Q[96986] = {
        name = "Der Grabritter"
    }
    Q[96987] = {
        name = "Opportunistische Bildung"
    }
    Q[96988] = {
        name = "Quelle der Macht"
    }
    Q[98815] = {
        name = "Hochlandbälge"
    }
    Q[98823] = {
        name = "Irdenes Echo"
    }
    Q[98824] = {
        name = "Prähistorisches Prisma"
    }
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["(%s*after Underground Map%s*)"] = "(nach „Unterirdische Karte“)"
    P["A Green Sample"] = "Eine grüne Probe"
    P["A Small Container of Gems"] = "Ein kleiner Edelsteinbehälter"
    P["A chest in a hut beside Pyrewood Village"] = "Eine Truhe in einer Hütte neben Lohenscheit"
    P["A chest in a hut beside Pyrewood Village, Silverpine Forest"] = "Eine Truhe in einer Hütte neben Lohenscheit, Silberwald"
    P["Accept %s before %s. If %s disappears, abandon %s and it will reappear."] = "Nimm %s vor %s an. Falls %s verschwindet, brich %s ab; dann erscheint die Quest wieder."
    P["Accept Rig Wars before Chief Engineer Scooty. If Rig Wars disappears, abandon Chief Engineer Scooty and it will reappear."] = "Nimm Rig Wars vor Chief Engineer Scooty an. Falls Rig Wars verschwindet, brich Chief Engineer Scooty ab; dann erscheint Rig Wars wieder."
    P["After Elder Knowledge"] = "Nach Uraltes Wissen"
    P["Alba Fairmoon is inside the Sentinel Hill inn"] = "Alba Fairmoon befindet sich in der Taverne am Späherkuppe"
    P["Alliance"] = "Allianz"
    P["Alterac Mountains"] = "Alteracgebirge"
    P["Alzzin the Wildshaper"] = "Alzzin der Wildformer"
    P["Ambassador Flamelash"] = "Botschafter Flammenschlag"
    P["Amnennar the Coldbringer"] = "Amnennar der Kältebringer"
    P["Ancient Stone Keeper"] = "Uralter Steinbewahrer"
    P["Andrew Brownell"] = "Andrew Brownell"
    P["Antu'sul"] = "Antu'sul"
    P["Anub'shiah"] = "Anub'shiah"
    P["Apothecarium"] = "Apothekarium"
    P["Apothecary Renferrel — The Sepulcher"] = "Apotheker Renferrel — Das Grabmal"
    P["Apothecary Zamah"] = "Apothekerin Zamah"
    P["Arathi Highlands"] = "Arathihochland"
    P["Arcanist Doan"] = "Arkanist Doan"
    P["Archaedas"] = "Archaedas"
    P["Archbishop Benedictus"] = "Erzbischof Benedictus"
    P["Archivist Galford"] = "Archivar Galford"
    P["Argent Dawn"] = "Argentumdämmerung"
    P["Argent Guard Manados"] = "Argentumwache Manados"
    P["Argent Guard Thaelrid"] = "Argentumwache Thaelrid"
    P["Argos Nightwhisper is in The Park, beside the moonwell area."] = "Argos Nachtflüsterer befindet sich im Park neben dem Mondbrunnen."
    P["Ashenvale"] = "Eschental"
    P["Atal'alarion"] = "Atal'alarion"
    P["Avatar of Hakkar"] = "Avatar von Hakkar"
    P["Azshara"] = "Azshara"
    P["Badlands"] = "Ödland"
    P["Bael'Gar"] = "Bael'Gar"
    P["Balnazzar"] = "Balnazzar"
    P["Bannok Grimaxe"] = "Bannok Grimmaxt"
    P["Baron Rivendare"] = "Baron Rivendare"
    P["Baroness Anastari"] = "Baroness Anastari"
    P["Belnistrasz"] = "Belnistrasz"
    P["Berard's Bookshelf — Pyrewood Village"] = "Berards Bücherregal — Lohenscheit"
    P["Blackfathom Deeps"] = "Tiefschwarze Grotte"
    P["Blackfathom Tide Priestesses"] = "Gezeitenpriesterinnen der Tiefschwarzen Grotte"
    P["Blackrock Depths"] = "Schwarzfelstiefen"
    P["Blackrock Mountain"] = "Der Schwarzfels"
    P["Blackrock Spire Balcony"] = "Balkon der Schwarzfelsspitze"
    P["Blackwing Lair Attunement"] = "Zugangsquest für den Pechschwingenhort"
    P["Booty Bay"] = "Beutebucht"
    P["Both"] = "Beide"
    P["Braug Dimspirit"] = "Braug Dimspirit"
    P["Bring the Dragonmaw Dispatch to the Deathstalker Agent just outside Excavation Site: Wetlands."] = "Bringt die Dragonmaw Dispatch zum Deathstalker Agent direkt vor der Ausgrabungsstätte: Sumpfland."
    P["Brood of Nozdormu"] = "Brut Nozdormus"
    P["Brotherhood of the Horse"] = "Bruderschaft des Pferdes"
    P["Burning Steppes"] = "Brennende Steppe"
    P["Camp Mojache"] = "Camp Mojache"
    P["Cannon Master Willey"] = "Kanonenmeister Willey"
    P["Captain Kromcrush"] = "Captain Kromcrush"
    P["Cathedral Square"] = "Kathedralenplatz"
    P["Cathedral of Light"] = "Kathedrale des Lichts"
    P["Caverns of Time"] = "Höhlen der Zeit"
    P["Celebras the Cursed"] = "Celebras der Verfluchte"
    P["Cenarion Circle"] = "Zirkel des Cenarius"
    P["Cenarion Hold"] = "Burg Cenarius"
    P["Changing Tastes"] = "Geschmackswandel"
    P["Chief Ukorz Sandscalp"] = "Häuptling Ukorz Sandscalp"
    P["Chillwind Camp"] = "Zugwindlager"
    P["Cho'Rush the Observer"] = "Cho'Rush der Beobachter"
    P["City Hall"] = "Rathaus"
    P["Cleft of Shadow"] = "Kluft der Schatten"
    P["Collect 4 Thicket Raptor Hides and take them to James Halloran in Menethil Harbor."] = "Sammelt 4 Thicket Raptor Hides und bringt sie zu James Halloran in Menethil."
    P["Collect 6 Cracked Sentry Cores from the constructs in Dalaran."] = "Sammelt 6 Cracked Sentry Cores von den Konstrukten in Dalaran."
    P["Combine the Sister's Half-Key and the Brother's Half-Key, picked from the sister (dining hall) and the brother (upstairs) in Shadowfang Keep. Combining them breaks stealth"] = "Fügt den Schwesters Halbschlüssel und den Bruders Halbschlüssel zusammen, die Ihr in Burg Schattenfang der Schwester (Speisesaal) und dem Bruder (Obergeschoss) stehlt. Das Zusammenfügen beendet die Verstohlenheit"
    P["Complete Daily Delivery first."] = "Schließt zuerst Daily Delivery ab."
    P["Continue the chain with Bazil Thredd here"] = "Hier die Questreihe bei Bazil Thredd fortsetzen"
    P["Continue with Blisters on The Land here"] = "Hier mit Blasen im Land fortfahren"
    P["Continue with Fire Taboo here"] = "Hier mit Feuertabu fortfahren"
    P["Continue with Tramping Paws here"] = "Hier mit Stampfende Pfoten fortfahren"
    P["Continues with Earthen Echo, which sends you to Muln Earthfury in northwest Mulgore."] = "Führt weiter zu Irdenes Echo, das euch zu Muln Earthfury im Nordwesten von Mulgore schickt."
    P["Craftsmen's Terrace"] = "Terrasse der Handwerker"
    P["Crane Operator Bigglefuzz"] = "Kranführer Moppelfuzz"
    P["Crystal Fang"] = "Kristallfangzahn"
    P["Dalaran"] = "Dalaran"
    P["Dalaran sewer entrance"] = "Kanalisationseingang von Dalaran"
    P["Dark Iron Map drops from Dark Iron Spies around Ironband's Compound"] = "Die Dunkeleisenkarte wird von Dunkeleisenspionen rund um Eisenbands Lager fallen gelassen"
    P["Dark Iron Spies"] = "Dunkeleisenspione"
    P["Darkmaster Gandling"] = "Dunkelmeister Gandling"
    P["Darkshore"] = "Dunkelküste"
    P["Darkspear Trolls"] = "Dunkelspeertrolle"
    P["Darnassus"] = "Darnassus"
    P["Dawnwatcher Selgorm"] = "Dämmerungswächter Selgorm"
    P["Dawnwatcher Shaedlass"] = "Dämmerungswächter Shaedlass"
    P["Dead Drop"] = "Toter Briefkasten"
    P["Deadmines"] = "Todesminen"
    P["Deathguard Kristof"] = "Todeswache Kristof"
    P["Deathguard Linnea — Tirisfal Glades"] = "Todeswache Linnea — Tirisfal"
    P["Defeat 2 Dragonmaw Saboteurs and 4 Dragonmaw Warders, recover the Dragonmaw Dispatch, and report to the Deathstalker Agent outside the dungeon."] = "Besiegt 2 Dragonmaw Saboteurs und 4 Dragonmaw Warders, beschafft die Dragonmaw Dispatch und meldet euch beim Deathstalker Agent außerhalb des Dungeons."
    P["Defeat Atrexis the Grave Knight in the Dalaran Underbelly."] = "Besiegt Atrexis der Grabritter in der Schattenseite von Dalaran."
    P["Deliver the Titan Relic to High Explorer Magellas in the Hall of Explorers."] = "Bringt das Titan Relic zu High Explorer Magellas in der Halle der Forscher."
    P["Deliver the Titan Relic to Muln Earthfury on Skywatcher Plateau in northwest Mulgore."] = "Bringt das Titan Relic zu Muln Earthfury auf dem Skywatcher Plateau im Nordwesten von Mulgore."
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["Deliver the Titan Relic to Prospector Whelgar at the Wetlands excavation site."] = "Bringt das Titan Relic zu Prospector Whelgar an der Ausgrabungsstätte im Sumpfland."
    P["Desolace"] = "Desolace"
    P["Dire Maul"] = "Düsterbruch"
    P["Dire Maul East"] = "Düsterbruch Ost"
    P["Dire Maul North"] = "Düsterbruch Nord"
    P["Dire Maul West"] = "Düsterbruch West"
    P["Doctor Theolen Krastinov"] = "Doktor Theolen Krastinov"
    P["Dorn Plainstalker"] = "Dorn Plainstalker"
    P["Dorn Plainstalker in Thousand Needles"] = "Dorn Plainstalker in Tausend Nadeln"
    P["Dreamscythe"] = "Traumsense"
    P["Dropped by Balnazzar (hand in The Archivist first)"] = "Beute von Balnazzar (gebt zuerst „Der Archivar“ ab)"
    P["Dropped by C'Thun"] = "Beute von C'Thun"
    P["Dropped by Ferocious Grizzled Bears and Giant Grizzled Bears all over Silverpine Forest"] = "Beute von Wilden ergrauten Bären und Ergrauten Riesenbären im ganzen Silberwald"
    P["Dropped by Hakkar in Zul'Gurub"] = "Beute von Hakkar in Zul'Gurub"
    P["Dropped by Kel'Thuzad"] = "Beute von Kel'Thuzad"
    P["Dropped by Lake Creepers and Elder Lake Creepers on the Dawning Isles in Lordamere Lake (around 77, 25)"] = "Beute von Seekrabblern und Alten Seekrabblern auf den Inseln im Lordamere-See (um 77, 25)"
    P["Dropped by Lake Skulkers and Elder Lake Skulkers on the Dawning Isles in Lordamere Lake (around 72, 35)"] = "Beute von Seeschleichern und Alten Seeschleichern auf den Inseln im Lordamere-See (um 72, 35)"
    P["Dropped by Moss Stalkers and Mist Creepers in the Skittering Dark, north-west of the Sepulcher (around 35, 12)"] = "Beute von Moospirschern und Nebelkrabblern nordwestlich des Grabmals (um 35, 12)"
    P["Dropped by Nefarian"] = "Beute von Nefarian"
    P["Dropped by Onyxia"] = "Beute von Onyxia"
    P["Dropped by Ossirian the Unscarred"] = "Beute von Ossirian dem Narbenlosen"
    P["Dropped by Overlord Wyrmthalak in Lower Blackrock Spire"] = "Beute von Oberanführer Wyrmthalak in der Unteren Schwarzfelsspitze"
    P["Dropped by Riptear (level 13 elite) in Venomweb Vale, north-east Tirisfal Glades (around 84, 44)"] = "Beute von Reißer (Elite, Stufe 13) im Nordosten von Tirisfal (um 84, 44)"
    P["Dropped by Scarshield Quartermaster in Blackrock Mountain"] = "Beute vom Rüstmeister der Schmetterschilde im Schwarzfels"
    P["Dropped by the Dragons of Nightmare"] = "Beute von den Alptraumdrachen"
    P["Dropped by the Scarshield Quartermaster in the hallway outside the Spire portal"] = "Beute vom Rüstmeister der Schmetterschilde im Gang vor dem Spitzenportal"
    P["Dropped by the Shade of Eranikus"] = "Beute von Eranikus' Schemen"
    P["Dropped by:"] = "Fällt bei:"
    P["Dropped by: Dark Iron Agents"] = "Fallen gelassen von: Dark Iron Agents"
    P["Dropped by: Dark Iron Spies in Dun Morogh"] = "Fallen gelassen von: Dark Iron Spies in Dun Morogh"
    P["Dropped by: Goblin Woodcarver, The Deadmines"] = "Fallen gelassen von: Goblin Woodcarver, Die Todesminen"
    P["Dropped by: Mutanus the Devourer"] = "Fallen gelassen von: Mutanus der Verschlinger"
    P["Dropped by: Relic Guardian"] = "Fallen gelassen von: Reliktwächter"
    P["Dropped by: The Baron"] = "Fallen gelassen von: Der Baron"
    P["Dropped by: undead enemies inside Ruins of Lordaeron"] = "Fallen gelassen von: Untoten in den Ruinen von Lordaeron"
    P["Drops from Baron Aquanis inside Blackfathom Deeps."] = "Beute von Baron Aquanis in der Tiefschwarzen Grotte."
    P["Drops from Blackfathom Tide Priestess in the entrance tunnels leading to Blackfathom Deeps."] = "Wird von Blackfathom Tide Priestess in den Eingangstunneln zu den Tiefschwarzen Grotten fallen gelassen."
    P["Drops from Cache of the Firelord (Majordomo Executus)"] = "Aus der Truhe des Feuerlords (Majordomus Executus)"
    P["Drops from Charlga Razorflank in Razorfen Kraul"] = "Wird von Charlga Klingenflanke im Kral der Klingenhauer fallen gelassen"
    P["Drops from bosses in Naxxramas"] = "Beute von Bossen in Naxxramas"
    P["Drops in Dire Maul; also tradeable"] = "Drop in Düsterbruch; auch handelbar"
    P["Drops inside Dire Maul"] = "Drop in Düsterbruch"
    P["Druid"] = "Druide"
    P["Dun Morogh"] = "Dun Morogh"
    P["Durgen Dirgehammer's room"] = "Durgen Dirgehammers Raum"
    P["Durotar"] = "Durotar"
    P["Dustwallow Marsh"] = "Düstermarschen"
    P["Dustwraith"] = "Karaburan"
    P["Dwarven District"] = "Zwergendistrikt"
    P["Earthen Echo"] = "Irdenes Echo"
    P["Earthen Ring"] = "Irdener Ring"
    P["Earthseer Farsen"] = "Erdenseher Farsen"
    P["Eastern Plaguelands"] = "Östliche Pestländer"
    P["Elder Knowledge"] = "Uraltes Wissen"
    P["Elder Rise"] = "Ältestenhöhe"
    P["Elwynn Forest"] = "Wald von Elwynn"
    P["Emperor Dagran Thaurissan"] = "Imperator Dagran Thaurissan"
    P["Enter the Excavation Sites in the Wetlands and bring back 4 Thicket Raptor Meat."] = "Betretet die Ausgrabungsstätten im Sumpfland und bringt 4 Thicket Raptor Meat zurück."
    P["Everlook"] = "Ewige Warte"
    P["Eviscerator"] = "Ausweider"
    P["Extra-Destructive Explosives quest-start item"] = "Queststartgegenstand Extra-Destructive Explosives"
    P["Fallen in the Fen"] = "Gefallen im Moor"
    P["Farholde Keep"] = "Festung Fernwacht"
    P["Farm Dark Iron Spies here for the Dark Iron Map"] = "Farmt hier Dunkeleisenspione für die Dunkeleisenkarte"
    P["Farm Dunkeleisenspione here for the Dark Iron Map"] = "Hier Dunkeleisenspione für die Dunkeleisenkarte besiegen"
    P["Feathermoon Stronghold"] = "Mondfederfeste"
    P["Felwood"] = "Teufelswald"
    P["Feralas"] = "Feralas"
    P["Final boss, in Honor's Tomb."] = "Endboss, in der Gruft der Ehre."
    P["Final boss, in the Athenaeum. Doan's Strongbox behind him holds The Scarlet Key."] = "Endboss, im Athenaeum. Doans Geldkassette hinter ihm enthält den Scharlachroten Schlüssel."
    P["Final step of the Alliance Onyxia Attunement chain. Awards the Drakefire Amulet required to enter Onyxia's Lair."] = "Letzter Schritt der Onyxia-Zugangsquestreihe der Allianz. Gewährt das Drachenfeueramulett, das zum Betreten von Onyxias Hort benötigt wird."
    P["Final step of the Horde Onyxia Attunement chain. Awards the Drakefire Amulet required to enter Onyxia's Lair."] = "Letzter Schritt der Onyxia-Zugangsquestreihe der Horde. Gewährt das Drachenfeueramulett, das zum Betreten von Onyxias Hort benötigt wird."
    P["Find Ardin Grassman in the Excavation Sites. Learn what happened to Ardin Grassman."] = "Findet Ardin Grassman in den Ausgrabungsstätten. Erfahrt, was mit Ardin Grassman geschehen ist."
    P["Find Daewyn inside the dungeon. Fallen in the Fen sends you back to Dorin Songblade in Lakeshire."] = "Findet Daewyn im Dungeon. Gefallen im Moor schickt euch zurück zu Dorin Songblade in Seenhain."
    P["Fineous Darkvire"] = "Fineous Dunkelader"
    P["Follow the quest directions beginning in"] = "Folgt den Questanweisungen, beginnend in"
    P["Follow-up of Lost in the Thicket Things."] = "Folgequest von Verloren im Dickicht."
    P["Forlorn Cavern"] = "Verlassene Höhle"
    P["Found in a Pitted Iron Chest underwater in the Pool of Ask'ar, in the northern alcove just past Ghamoo-ra's turtle room."] = "In einer Pitted Iron Chest unter Wasser im Teich von Ask'ar, in der nördlichen Nische direkt hinter Ghamoo-ras Schildkrötenraum."
    P["Found in the graveyard inside Ruins of Lordaeron"] = "Auf dem Friedhof in den Ruinen von Lordaeron zu finden"
    P["Found in: Jordan's Hammer, Shadowfang Keep courtyard"] = "Zu finden in: Jordan's Hammer, Hof von Burg Schattenfang"
    P["Found in: a locked chest in the courtyard stables of Shadowfang Keep. Open it with the Twin Key"] = "Fundort: eine verschlossene Truhe in den Ställen im Innenhof von Burg Schattenfang. Öffnet sie mit dem Zwillingsschlüssel"
    P["Found in: the Padlocked Reliquary in the first small room on the left of the Scarlet Monastery Library. Open it with the Reliquary Key"] = "Fundort: das verschlossene Reliquiar im ersten kleinen Raum links in der Bibliothek des Scharlachroten Klosters. Öffnet es mit dem Reliquiarschlüssel"
    P["Found in: the Personal Letterbox in Arcanist Doan's room, Scarlet Monastery Library. Open it with the Scryer's Key"] = "Fundort: der persönliche Briefkasten im Raum von Arkanist Doan, Bibliothek des Scharlachroten Klosters. Öffnet ihn mit dem Seherschlüssel"
    P["Found in: the Stone Coffer in the mausoleum on the north side of the Scarlet Monastery Graveyard. It opens after you sit on both benches between the two statues"] = "Fundort: der Steinkasten im Mausoleum auf der Nordseite des Friedhofs im Scharlachroten Kloster. Er lässt sich öffnen, nachdem Ihr Euch auf beide Bänke zwischen den zwei Statuen gesetzt habt"
    P["Found in: the Supply Locker in the stables behind the Scarlet Monastery. Wear it to pass the Scarlet Crusade"] = "Fundort: der Vorratsspind in den Ställen hinter dem Scharlachroten Kloster. Tragt sie, um am Scharlachroten Kreuzzug vorbeizukommen"
    P["Found inside Zul'Gurub at Pagle's Pointe"] = "Fundort: Pagles Spitze in Zul'Gurub"
    P["Found on Berard's Bookshelf in the Pyrewood Village inn (Silverpine Forest 43, 73)"] = "Liegt in Berards Bücherregal im Gasthaus von Lohenscheit (Silberwald 43, 73)"
    P["From Matrix Punchograph 3005-A"] = "Aus Matrixlochkartograph 3005-A"
    P["From Matrix Punchograph 3005-B"] = "Aus Matrixlochkartograph 3005-B"
    P["From Matrix Punchograph 3005-C"] = "Aus Matrixlochkartograph 3005-C"
    P["From Matrix Punchograph 3005-D"] = "Aus Matrixlochkartograph 3005-D"
    P["From Veenix, Stonetalon Mountains, for a Venture Co. Work Order. Blows open the courtyard gate of Shadowfang Keep"] = "Von Veenix im Steinkrallengebirge für einen Arbeitsauftrag der Venture Co. Sprengt das Tor zum Innenhof von Burg Schattenfang auf"
    P["From the first major three-way junction, take the right-hand tunnel, follow it uphill toward the dead end, then enter the small side room on the left. Interact with Maur's corpse there."] = "Nehmt an der ersten großen Dreiwegekreuzung den rechten Tunnel, folgt ihm bergauf bis zur Sackgasse und betretet dann den kleinen Seitenraum links. Interagiert dort mit Maur Grimmtotems Leiche."
    P["Gadgetzan"] = "Gadgetzan"
    P["Gahz'rilla"] = "Gahz'rilla"
    P["Galgann Firehammer"] = "Galgann Feuerhammer"
    P["Gates of Ironforge"] = "Tore von Eisenschmiede"
    P["General Angerforge"] = "General Zornesschmied"
    P["General Drakkisath"] = "General Drakkisath"
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["General Marcus Jonathan"] = "General Marcus Jonathan"
    P["Ghok Bashguud"] = "Ghok Haudrauf"
    P["Ghostly Attendant"] = "Geisterhafter Diener"
    P["Given by Jordan Stilwell when you accept the quest"] = "Wird von Jordan Stilwell bei Annahme der Quest übergeben"
    P["Gizrul the Slavener"] = "Gizrul der Geifernde"
    P["Glutton"] = "Nimmersatt"
    P["Gnomeregan"] = "Gnomeregan"
    P["Gnomeregan Exiles"] = "Gnomeregangnome"
    P["Gol'Bolar Quarry"] = "Steinbruch von Gol'Bolar"
    P["Gold Coast Quarry"] = "Steinbruch an der Goldküste"
    P["Golem Lord Argelmach"] = "Golemlord Argelmach"
    P["Goraluk Anvilcrack"] = "Goraluk Hammerbruch"
    P["Gorosh the Dervish"] = "Gorosh der Derwisch"
    P["Grimlok"] = "Grimlok"
    P["Grizzle"] = "Grizzle"
    P["Grom'gol Base Camp"] = "Basislager von Grom'gol"
    P["Grommash Hold"] = "Feste Grommash"
    P["Guard Fengus"] = "Wache Fengus"
    P["Guard Mol'dar"] = "Wache Mol'dar"
    P["Guard Slip'kik"] = "Wache Slip'kik"
    P["Gyth"] = "Gyth"
    P["Hall of Explorers"] = "Halle der Forscher"
    P["Hall of Thanes"] = "Halle der Thanen"
    P["Halycon"] = "Halycon"
    P["Hammerfall"] = "Hammerfall"
    P["Hazzas"] = "Hazzas"
    P["Hearthsinger Forresten"] = "Herdsinger Forresten"
    P["Heartwoven"] = "Herzgeflecht"
    P["Hedrum the Creeper"] = "Hedrum der Krabbler"
    P["Henrig Lonebrow's Journal beside his corpse at the bottom of the Great Lift"] = "Henrig Einzelbraues Tagebuch neben seiner Leiche am Fuß des Großen Aufzugs"
    P["Herod"] = "Herod"
    P["High Executor Hadrec"] = "Hochexekutor Hadrec"
    P["High Inquisitor Fairbanks"] = "Hochinquisitor Schönufer"
    P["High Inquisitor Whitemane"] = "Hochinquisitorin Weißsträhne"
    P["High Interrogator Gerstahn"] = "Verhörmeisterin Gerstahn"
    P["Highland Hides"] = "Hochlandhäute"
    P["Highlord Omokk"] = "Hochlord Omokk"
    P["Hillsbrad Foothills"] = "Vorgebirge des Hügellands"
    P["Horde"] = "Horde"
    P["Horrors in the Highland"] = "Schrecken im Hochland"
    P["Houndmaster Grebmar"] = "Hundemeister Grebmar"
    P["Houndmaster Loksey"] = "Hundemeister Loksey"
    P["Hunter"] = "Jäger"
    P["Hurley Blackbreath"] = "Hurley Pestatem"
    P["Hydraxian Waterlords"] = "Hydraxianer"
    P["Hydrospawn"] = "Hydrobrut"
    P["Illyanna Ravenoak"] = "Illyanna Rabeneiche"
    P["Immol'thar"] = "Immol'thar"
    P["In a tent on top of the mountain above Wailing Caverns"] = "In einem Zelt auf dem Berggipfel oberhalb der Höhlen des Wehklagens"
    P["In the Chamber of Atonement. Drops Vorrel's Wedding Ring for Vorrel's Revenge."] = "In der Kammer der Buße. Lässt Vorrels Ehering für Vorrels Rache fallen."
    P["In the Huntsman's Cloister."] = "Im Kreuzgang des Jägers."
    P["Inside the building in Tarren Mill"] = "Im Gebäude in Tarrens Mühle"
    P["Instructor Malicia"] = "Instrukteurin Malicia"
    P["Ironaya"] = "Ironaya"
    P["Ironband's Compound"] = "Eisenbands Lager"
    P["Ironforge"] = "Eisenschmiede"
    P["Irontree Woods"] = "Eisenwald"
    P["Item start:"] = "Queststart-Gegenstand:"
    P["Jammal'an the Prophet"] = "Jammal'an der Prophet"
    P["Jandice Barov"] = "Jandice Barov"
    P["Jangolode Mine"] = "Jangoschacht"
    P["Jed Runewatcher"] = "Jed Runenblick"
    P["Kargath"] = "Kargath"
    P["Keeper Bel'dugur"] = "Bewahrer Bel'dugur"
    P["Kharanos"] = "Kharanos"
    P["Kill a Highland Horror within Excavation Sites and bring its root core to Rethiel the Greenwarden in the Wetlands."] = "Tötet einen Hochlandschrecken in den Ausgrabungsstätten und bringt seinen Wurzelkern zu Rethiel der Grüne Wächter im Sumpfland."
    P["King Gordok"] = "König Gordok"
    P["King Magni Bronzebeard"] = "König Magni Bronzebart"
    P["Kirin Tor"] = "Kirin Tor"
    P["Kirtonos the Herald"] = "Kirtonos der Herold"
    P["Krol'dok Stronghold"] = "Feste Krol'dok"
    P["Lady Illucia Barov"] = "Lady Illucia Barov"
    P["Lake Creepers — Lordamere Lake"] = "Seekrabbler — Lordamere-See"
    P["Lake Skulkers — Lordamere Lake"] = "Seeschleicher — Lordamere-See"
    P["Lakeshire"] = "Seenhain"
    P["Landslide"] = "Erdrutsch"
    P["Legendary Caster Staff"] = "Legendärer Zauberstab"
    P["Lethtendris"] = "Lethtendris"
    P["Librarian Mae Paledust"] = "Bibliothekarin Mae Paledust"
    P["Light's Hope Chapel"] = "Kapelle des Hoffnungsvollen Lichts"
    P["Loch Modan"] = "Loch Modan"
    P["Look for Dorin Songblade's brother, Daewyn, in Whelgar's Excavation Site."] = "Sucht Dorin Songblades Bruder Daewyn in Whelgars Ausgrabungsstätte."
    P["Loot Lonebrow's Journal here"] = "Hier Einzelbraues Tagebuch plündern"
    P["Looted from"] = "Erbeutet von"
    P["Looted from Edwin VanCleef"] = "Erbeutet von Edwin van Cleef"
    P["Lord Alexei Barov"] = "Lord Alexei Barov"
    P["Lord Hel'nurath"] = "Lord Hel'nurath"
    P["Lord Incendius"] = "Lord Incendius"
    P["Lord Roccor"] = "Lord Roccor"
    P["Lord Valthalak"] = "Lord Valthalak"
    P["Lord Vyletongue"] = "Lord Schlangenzunge"
    P["Lordamere Lake"] = "Lordamere-See"
    P["Lorekeeper Polkelt"] = "Hüter des Wissens Polkelt"
    P["Lost Relic Carry"] = "Verlorener Relikttransport"
    P["Lost in the Thicket Things"] = "Verloren im Dickicht"
    P["Lower Blackrock Spire"] = "Untere Schwarzfelsspitze"
    P["Mage"] = "Magier"
    P["Magic Quarter"] = "Magieviertel"
    P["Magister Kalendris"] = "Magister Kalendris"
    P["Magistrate Barthilas"] = "Magistrat Barthilas"
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["Magmus"] = "Magmus"
    P["Maleki the Pallid"] = "Maleki der Leichenblasse"
    P["Maraudon"] = "Maraudon"
    P["Marduk Blackpool"] = "Marduk Schwarzborn"
    P["Marshal's Refuge"] = "Marschalls Zuflucht"
    P["Master Apothecary Faranell"] = "Apothekermeister Faranell"
    P["Master Apothecary Faranell — Undercity"] = "Apothekermeister Faranell — Unterstadt"
    P["Maur Grimtotem's corpse"] = "Maur Grimmtotems Leiche"
    P["Menethil Harbor"] = "Menethil"
    P["Meshlok the Harvester"] = "Meshlok der Ernter"
    P["Molten Core Attunement"] = "Zugangsquest für den Geschmolzenen Kern"
    P["Monastery-wide collection: any Scarlet humanoid on the way to the Armory can drop Hearts of Zeal."] = "Klosterweite Sammelquest: Jeder Scharlachrote Humanoide auf dem Weg zur Waffenkammer kann Herzen des Eifers fallen lassen."
    P["Monastery-wide collection: any Scarlet humanoid on the way to the Cathedral can drop Hearts of Zeal."] = "Klosterweite Sammelquest: Jeder Scharlachrote Humanoide auf dem Weg zur Kathedrale kann Herzen des Eifers fallen lassen."
    P["Monika Sengutz"] = "Monika Sengutz"
    P["Moonbrook"] = "Mondbruch"
    P["Moonglade"] = "Mondlichtung"
    P["Mordresh Fire Eye"] = "Mordresh Feuerauge"
    P["Morgan's Vigil"] = "Morgans Wacht"
    P["Morphaz"] = "Morphaz"
    P["Moss Stalkers and Mist Creepers"] = "Moospirscher und Nebelkrabbler"
    P["Mother Smolderweb"] = "Mutter Glimmernetz"
    P["Mulgore"] = "Mulgore"
    P["Myriam Moonsinger"] = "Myriam Moonsinger"
    P["Naxxramas Attunement"] = "Zugangsquest für Naxxramas"
    P["Near the entrance to Talondeep Path"] = "Nahe dem Eingang zum Steinkrallenpfad"
    P["Nerub'enkan"] = "Nerub'enkan"
    P["New in Forever. The book is held by Arcanist Doan."] = "Neu in Forever. Das Buch befindet sich bei Arkanist Doan."
    P["Nijel's Point"] = "Die Nijelspitze"
    P["Nogg's Gold Ring"] = "Noggs Goldring"
    P["Northern Barrens"] = "Nördliches Brachland"
    P["Northpass Tower"] = "Nordpassturm"
    P["Not confirmed yet"] = "Noch nicht bestätigt"
    P["Not known yet"] = "Noch nicht bekannt"
    P["Noxxion"] = "Noxxion"
    P["Objective not confirmed yet."] = "Ziel noch nicht bestätigt."
    P["Ogom the Wretched"] = "Ogom der Elende"
    P["Ok'thor the Breaker"] = "Ok'thor der Zerstörer"
    P["Old Town"] = "Altstadt"
    P["Open the Maw"] = "Das Maul öffnen"
    P["Opportunistic Education"] = "Berechnende Bildung"
    P["Optional introductory quest:"] = "Optionale Einführungsquest:"
    P["Orc, Tauren and Troll only; Undead cannot take this quest."] = "Nur Orcs, Tauren und Trolle; Untote können diese Quest nicht annehmen."
    P["Orgrimmar"] = "Orgrimmar"
    P["Orphan Matron Nightingale"] = "Waisenmatrone Nachtigall"
    P["Overlord Wyrmthalak"] = "Oberanführer Wyrmthalak"
    P["Paladin"] = "Paladin"
    P["Paladin class quest for humans and dwarves. In this dungeon: Jordan's Smithing Hammer is picked up from the object Jordan's Hammer in the courtyard. The other parts are Whitestone Oak Lumber (The Deadmines), the Kor Gem (Blackfathom Deeps) and Jordan's ore shipment (Loch Modan)."] = "Paladin-Klassenquest für Menschen und Zwerge. In diesem Dungeon: Jordans Schmiedehammer wird beim Objekt „Jordans Hammer“ im Innenhof aufgehoben. Die übrigen Teile sind Weißsteineichenholz (Die Todesminen), der Kor-Edelstein (Tiefschwarze Grotte) und Jordans Erzlieferung (Loch Modan)."
    P["Paladin class quest for humans and dwarves. In this dungeon: Whitestone Oak Lumber drops from Goblin Woodcarvers. The other parts are Jordan's Smithing Hammer (Shadowfang Keep), the Kor Gem (Blackfathom Deeps) and Jordan's ore shipment (Loch Modan)."] = "Paladin-Klassenquest für Menschen und Zwerge. In diesem Dungeon: Weißsteineichenholz wird von Goblin-Holzschnitzern fallen gelassen. Die übrigen Teile sind Jordans Schmiedehammer (Burg Schattenfang), der Kor-Edelstein (Tiefschwarze Grotte) und Jordans Erzlieferung (Loch Modan)."
    P["Paladin class quest for humans and dwarves. In this dungeon: the Corrupted Kor Gem drops from Blackfathom Sea Witches inside, and from Blackfathom Tide Priestesses and Oracles at the entrance in Ashenvale. Thundris Windweaver in Auberdine purifies it. The other parts are Whitestone Oak Lumber (The Deadmines), Jordan's Smithing Hammer (Shadowfang Keep) and Jordan's ore shipment (Loch Modan)."] = "Paladin-Klassenquest für Menschen und Zwerge. In diesem Dungeon: Der verderbte Kor-Edelstein wird von Meereshexen der Tiefschwarzen Grotte im Inneren sowie von Gezeitenpriesterinnen und Orakeln am Eingang im Eschental fallen gelassen. Thundris Windweber in Auberdine reinigt ihn. Die übrigen Teile sind Weißsteineichenholz (Die Todesminen), Jordans Schmiedehammer (Burg Schattenfang) und Jordans Erzlieferung (Loch Modan)."
    P["Paladin class quest for undead and tauren. In this dungeon: Whitestone Oak Lumber drops from Goblin Woodcarvers. The other parts are the Enchanted Silver Ingot (Shadowfang Keep) and the Purified Kor Gem (Blackfathom Deeps)."] = "Paladin-Klassenquest für Untote und Tauren. In diesem Dungeon: Weißsteineichenholz wird von Goblin-Holzschnitzern fallen gelassen. Die übrigen Teile sind der verzauberte Silberbarren (Burg Schattenfang) und der gereinigte Kor-Edelstein (Tiefschwarze Grotte)."
    P["Paladin class quest for undead and tauren. In this dungeon: the Corrupted Kor Gem drops from Blackfathom Sea Witches inside, and from Blackfathom Tide Priestesses and Oracles at the entrance in Ashenvale, once you have Seeking the Kor Gem from Ulric Frostveil at Zoram'gar Outpost. He purifies it. The other parts are Whitestone Oak Lumber (The Deadmines) and the Enchanted Silver Ingot (Shadowfang Keep)."] = "Paladin-Klassenquest für Untote und Tauren. In diesem Dungeon: Der verderbte Kor-Edelstein wird von Meereshexen der Tiefschwarzen Grotte im Inneren sowie von Gezeitenpriesterinnen und Orakeln am Eingang im Eschental fallen gelassen, sobald Ihr „Die Suche nach dem Kor-Edelstein“ von Ulric Frostschleier im Außenposten von Zoram'gar angenommen habt. Er reinigt ihn. Die übrigen Teile sind Weißsteineichenholz (Die Todesminen) und der verzauberte Silberbarren (Burg Schattenfang)."
    P["Paladin class quest for undead and tauren. In this dungeon: the Enchanted Silver Ingot lies on a table in Archmage Arugal's room, after you kill him. The other parts are Whitestone Oak Lumber (The Deadmines) and the Purified Kor Gem (Blackfathom Deeps)."] = "Paladin-Klassenquest für Untote und Tauren. In diesem Dungeon: Der verzauberte Silberbarren liegt nach Erzmagier Arugals Tod auf einem Tisch in seinem Raum. Die übrigen Teile sind Weißsteineichenholz (Die Todesminen) und der gereinigte Kor-Edelstein (Tiefschwarze Grotte)."
    P["Panzor the Invincible"] = "Panzor der Unbesiegbare"
    P["Parqual Fintallas"] = "Parqual Fintallas"
    P["Part of the Onyxia attunement."] = "Teil der Onyxia-Zugangsquestreihe."
    P["Phalanx"] = "Phalanx"
    P["Pick pocket a Scarlet Scryer in the first big room of the Scarlet Monastery Graveyard"] = "Bestehlt einen Scharlachroten Wahrsager im ersten großen Raum des Friedhofs im Scharlachroten Kloster"
    P["Plaguemaw the Rotting"] = "Seuchenschlund der Faulende"
    P["Plugger Spazzring"] = "Stöpsel Zapfring"
    P["Pools of Vision"] = "Teiche der Visionen"
    P["Postmaster Malown"] = "Postmeister Malown"
    P["Power Overwhelming"] = "Überwältigende Macht"
    P["Prehistoric Prism"] = "Urzeitliches Prisma"
    P["Priest"] = "Priester"
    P["Prince Tortheldrin"] = "Prinz Tortheldrin"
    P["Princess Moira Bronzebeard"] = "Prinzessin Moira Bronzebart"
    P["Princess Theradras"] = "Prinzessin Theradras"
    P["Pyrewood Village"] = "Lohenscheit"
    P["Pyroguard Emberseer"] = "Feuerwache Glutseher"
    P["Pyromancer Loregrain"] = "Pyromant Weiskorn"
    P["Quartermaster Zigris"] = "Rüstmeister Zigris"
    P["Quest Item"] = "Questgegenstand"
    P["Quest data is recorded in the beta; dungeon access may be unavailable."] = "Die Questdaten sind in der Beta aufgezeichnet; der Zugang zum Dungeon ist möglicherweise nicht verfügbar."
    P["Ragefire Chasm"] = "Flammenschlund"
    P["Ragglesnout"] = "Struppmähne"
    P["Raleigh the Devout"] = "Raleigh der Andächtige"
    P["Ramstein the Gorger"] = "Ramstein der Verschlinger"
    P["Random drop from mobs outside the Gnomeregan instance"] = "Zufälliger Drop von Gegnern außerhalb der Instanz Gnomeregan"
    P["Rare drop from Vile Fin murlocs around Lordamere Lake; the higher-level ones on the Dawning Isles and on the south-west shore behind Ambermill are the best bet"] = "Seltene Beute der Murlocs der Finsterflossen am Lordamere-See; am ehesten von den höherstufigen auf den Inseln und am Südwestufer des Sees"
    P["Rare spawn."] = "Seltener Gegner."
    P["Ras Frostwhisper"] = "Ras Frostraunen"
    P["Ratchet"] = "Ratschet"
    P["Rattlegore"] = "Blutrippe"
    P["Ravenholdt Manor"] = "Rabenhalt-Anwesen"
    P["Razorfen Downs"] = "Hügel von Razorfen"
    P["Razorlash"] = "Schlingwurzler"
    P["Rebel Camp"] = "Rebellenlager"
    P["Recover The Founding of Dalaran and deliver it to Rexxie Copperclutch."] = "Beschafft The Founding of Dalaran und liefert es bei Rexxie Copperclutch ab."
    P["Redridge Mountains"] = "Rotkammgebirge"
    P["Related lead-in: Dragonmaw Rumors. The Dragonmaw Dispatch is recovered from the Dragonmaw forces inside the dungeon."] = "Vorquest: Dragonmaw Rumors. Die Dragonmaw Dispatch erbeutet ihr von den Dragonmaw-Truppen im Dungeon."
    P["Report Daewyn's fate to Dorin Songblade in Lakeshire."] = "Meldet Daewyns Schicksal Dorin Songblade in Seenhain."
    P["Reported random spawn inside Ruins of Lordaeron; check towers, side rooms and the Bjork area"] = "Gemeldeter zufälliger Fundort in den Ruinen von Lordaeron; Türme, Nebenräume und den Bereich von Bjork prüfen"
    P["Required before Hearts of Zeal."] = "Voraussetzung für Herzen des Eifers."
    P["Required before Heartwoven."] = "Voraussetzung für Herzgeflecht."
    P["Retrieve a Fel Infused Blossom from Dalaran's central garden."] = "Besorgt eine Fel Infused Blossom aus dem zentralen Garten von Dalaran."
    P["Return to Caitlin Grassman in Menethil Harbor."] = "Kehrt zu Caitlin Grassman in Menethil zurück."
    P["Revelosh"] = "Revelosh"
    P["Reward from the quest Bailor's Ore Shipment: Bailor Stonehand, Thelsamar, Loch Modan"] = "Belohnung der Quest Bailor's Ore Shipment: Bailor Stonehand, Thelsamar, Loch Modan"
    P["Reward from the quest Seeking the Kor Gem: Thundris Windweaver, Auberdine, Darkshore. The Corrupted Kor Gem he asks for drops from Blackfathom Tide Priestesses and Oracles at the Blackfathom Deeps entrance and from Blackfathom Sea Witches inside."] = "Belohnung der Quest Seeking the Kor Gem: Thundris Windweaver, Auberdine, Dunkelküste. Den verlangten Corrupted Kor Gem lassen Blackfathom Tide Priestesses und Oracles am Eingang der Tiefschwarzen Grotten sowie Blackfathom Sea Witches im Inneren fallen."
    P["Ribbly Screwspigot"] = "Ribbly Schraubstutz"
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["Riptear — Venomweb Vale"] = "Reißer — Nordosten von Tirisfal"
    P["Riverglades"] = "Flussauen"
    P["Rog'mar"] = "Rog'mar"
    P["Rogue"] = "Schurke"
    P["Rotgrip"] = "Faulschnapper"
    P["Royal Quarter"] = "Königsviertel"
    P["Ruins of Eldarath"] = "Ruinen von Eldarath"
    P["Ruins of Lordaeron"] = "Ruinen von Lordaeron"
    P["Rut'theran Village"] = "Rut'theran"
    P["Ruuzlu"] = "Ruuzlu"
    P["Sage Truthseeker"] = "Sage Truthseeker"
    P["Sandarr Dunereaver"] = "Sandarr der Wüstenräuber"
    P["Scarlet Commander Mograine"] = "Scharlachroter Kommandant Mograine"
    P["Scarlet Monastery trash (Chain of the Scarlet Crusade)"] = "Trash im Scharlachroten Kloster (Set des Scharlachroten Kreuzzugs)"
    P["Scarlet Monastery trash (very rare)"] = "Trash im Scharlachroten Kloster (sehr selten)"
    P["Scholomance"] = "Scholomance"
    P["Sen'jin Village"] = "Dorf der Sen'jin"
    P["Sentinel Hill"] = "Späherkuppe"
    P["Sentinel Hill inn"] = "Gasthaus an der Späherkuppe"
    P["Sentinel Hill tower"] = "Turm an der Späherkuppe"
    P["Serpentbloom starts from Apothecary Zamah in the Pools of Vision beneath Spirit Rise"] = "Schlangenflaum beginnt bei Apothekerin Zamah in den Teichen der Visionen unter der Anhöhe der Geister"
    P["Shade of Eranikus"] = "Eranikus' Schemen"
    P["Shadow Hunter Vosh'gajin"] = "Schattenjägerin Vosh'gajin"
    P["Shadowfang Keep"] = "Burg Schattenfang"
    P["Shadowprey Village"] = "Schattenflucht"
    P["Shadowpriest Sezz'ziz"] = "Schattenpriester Sezz'ziz"
    P["Shaman"] = "Schamane"
    P["Shaper's Terrace"] = "Terrasse der Former"
    P["Shen'dralar"] = "Shen'dralar"
    P["Shimmering Flats"] = "Schimmernde Ebene"
    P["Shrine of Remulos"] = "Schrein von Remulos"
    P["Silithus"] = "Silithus"
    P["Silverpine Forest"] = "Silberwald"
    P["Skul"] = "Skul"
    P["Skull Rock"] = "Totenkopffelsen"
    P["Slay Arcanic Enigma, the Mana Elemental in the City of Dalaran, and return to High Sorcerer Andromath in Stormwind City."] = "Tötet Arkanes Rätsel, das Manaelementar in der Stadt Dalaran, und kehrt zu Hochzauberer Andromath in Sturmwind zurück."
    P["Solakar Flamewreath"] = "Solakar Feuerkrone"
    P["Someone on the Elder Rise, Thunder Bluff"] = "Jemand auf der Ältestenhöhe, Donnerfels"
    P["Songblade Search"] = "Songblades Suche"
    P["Source of Power"] = "Quelle der Macht"
    P["Southshore"] = "Süderstade"
    P["Sparklematic-Wrapped Box"] = "Funkelmatisch verpackte Kiste"
    P["Spirestone Butcher"] = "Metzger der Felsspitzoger"
    P["Start Dragonmaw Rumors here"] = "Dragonmaw Rumors hier beginnen"
    P["Start Going, Going, Guano! here"] = "Starte Guano, guano! hier"
    P["Start Hidden Enemies here"] = "Hier beginnt „Verborgene Feinde“"
    P["Start In Search of Thaelrid here"] = "Hier beginnt „Auf der Suche nach Thaelrid“"
    P["Start Lost in the Thicket Things here"] = "Hier beginnt Verloren im Dickicht"
    P["Start Raptor Horns here"] = "Hier beginnt „Raptorhörner“"
    P["Start Red Leather Bandanas here"] = "Hier beginnt „Rote Lederkopftücher“"
    P["Start Speak with Shoni here"] = "Hier beginnt „Sprecht mit Shoni“"
    P["Start Testing the Wells here"] = "Hier beginnt „Die Brunnen testen“"
    P["Start The Defias Brotherhood here"] = "Hier beginnt „Die Bruderschaft der Defias“"
    P["Start The Forgotten Pools here"] = "Hier beginnt „Die vergessenen Teiche“"
    P["Start The Greenwarden here"] = "Hier beginnt Der grüne Wächter"
    P["Steamwheedle Port"] = "Dampfdruckpier"
    P["Stomper Kreeg"] = "Stampfer Kreeg"
    P["Stonard"] = "Steinard"
    P["Stone tablet inside a vault in the Reliquary of Kings"] = "Steintafel in einem Gewölbe im Reliquiar der Könige"
    P["Stonespine"] = "Steinbuckel"
    P["Stonetalon Mountains"] = "Steinkrallengebirge"
    P["Stormwind"] = "Sturmwind"
    P["Stormwind City"] = "Sturmwind"
    P["Stormwind Keep"] = "Burg Sturmwind"
    P["Stranglethorn Vale"] = "Schlingendorntal"
    P["Sun Rock Retreat"] = "Sonnenfels"
    P["Sunken Temple"] = "Versunkener Tempel"
    P["Sunnyglade"] = "Sonnenlichtung"
    P["Swamp of Sorrows"] = "Sümpfe des Elends"
    P["Take the Reed-woven Heart back to Caitlin Grassman in Menethil Harbor."] = "Bringt das Reed-woven Heart zu Caitlin Grassman in Menethil zurück."
    P["Take the Titan Relic to the Elder Rise in Thunder Bluff and look for someone who can tell you more about it."] = "Bringt das Titan Relic zur Ältestenhöhe in Donnerfels und sucht jemanden, der euch mehr darüber erzählen kann."
    P["Talk to a friendly Captain Kromcrush after you become the Gordok king. The Gauntlet of Gordok Might is in a chest near Prince Tortheldrin in Dire Maul West."] = "Sprecht mit dem freundlich gesinnten Hauptmann Kromcrush, nachdem Ihr König der Gordok geworden seid. Der Stulpen der Gordokmacht befindet sich in einer Truhe nahe Prinz Tortheldrin in Düsterbruch West."
    P["Talondeep Path"] = "Steinkrallenpfad"
    P["Talvash's Gold Ring"] = "Talvashs Goldring"
    P["Tanaris"] = "Tanaris"
    P["Tarren Mill"] = "Tarrens Mühle"
    P["Temple of Ahn'Qiraj"] = "Tempel von Ahn'Qiraj"
    P["Tendris Warpwood"] = "Tendris Wucherborke"
    P["Thalanaar"] = "Thalanaar"
    P["The Barrens"] = "Brachland"
    P["The Beast"] = "Die Bestie"
    P["The Core Fragment is on the rock beside the Molten Core portal deep inside BRD. Unlocks Lothos's teleport to Molten Core."] = "Das Kernfragment befindet sich am Felsen neben dem Portal zum Geschmolzenen Kern tief in den Schwarzfelstiefen. Schaltet Lothos' Teleport in den Geschmolzenen Kern frei."
    P["The Crossroads"] = "Das Wegekreuz"
    P["The Deadmines"] = "Die Todesminen"
    P["The Deathstalker Agent waits at the new dig camp right outside the portal. He takes the Dragonmaw Dispatch off your hands; where the Dispatch drops has not been confirmed yet."] = "Der Deathstalker Agent wartet im neuen Grabungslager direkt vor dem Portal. Er nimmt euch die Dragonmaw Dispatch ab; wo sie zu finden ist, wurde noch nicht bestätigt."
    P["The Drowned City"] = "Die Versunkene Stadt"
    P["The Grave Knight"] = "Der Grabritter"
    P["The Lost Dwarves"] = "Die verschollenen Zwerge"
    P["The Park"] = "Der Park"
    P["The Ravenian"] = "Der Ravenier"
    P["The Scarshield Quartermaster is in the hallway outside the Spire portal. Touch Drakkisath's Brand behind General Drakkisath; this unlocks the Orb of Command shortcut to Blackwing Lair."] = "Der Rüstmeister der Schmetterschilde steht im Gang außerhalb des Spitzenportals. Berührt Drakkisaths Brandmal hinter General Drakkisath, um die Befehlskugel als Abkürzung zum Pechschwingenhort freizuschalten."
    P["The Sepulcher"] = "Das Grabmal"
    P["The Seven"] = "Die Sieben"
    P["The Stockade"] = "Das Verlies"
    P["The Unforgiven"] = "Der Unverziehene"
    P["Thelsamar"] = "Thelsamar"
    P["Thicket Raptor Meat comes from the Thicket raptors (Thicket Lurker, Thicket Hunter, Thicket Matriarch) in Stalker's Thicket, the area of Shadetooth."] = "Dickichtraptorenfleisch stammt von den Dickichtraptoren (Dickichtlauerer, Dickichtjäger, Dickichtmatriarchin) im Pirscherdickicht, dem Gebiet von Schemenzahn."
    P["This is a chain quest with a step in Blackfathom Deeps"] = "Dies ist eine Questreihe mit einem Schritt in der Tiefschwarzen Grotte"
    P["This is a chain quest with a step in Shadowfang Keep"] = "Dies ist eine Questreihe mit einem Schritt in Burg Schattenfang"
    P["This is a chain quest with a step in The Deadmines"] = "Dies ist eine Questreihe mit einem Schritt in den Todesminen"
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["This quest is completed in the area OUTSIDE Razorfen Downs."] = "Diese Quest wird im Gebiet AUSSERHALB der Hügel der Klingenhauer abgeschlossen."
    P["Thorium Brotherhood"] = "Thoriumbruderschaft"
    P["Thousand Needles"] = "Tausend Nadeln"
    P["Thunder Bluff"] = "Donnerfels"
    P["Timbermaw Hold"] = "Holzschlundfeste"
    P["Timmy the Cruel"] = "Timmy der Grausame"
    P["Tinker Town"] = "Tüftlerstadt"
    P["Tinkerer Gizlock"] = "Tüftler Gizlock"
    P["Tirisfal Glades"] = "Tirisfal"
    P["Titan Relic (dropped by Relic Guardian)"] = "Relikt der Titanen (gedroppt von Reliktwächter)"
    P["Trade District"] = "Handelsdistrikt"
    P["Trash Drops"] = "Trashbeute"
    P["Tsu'zee"] = "Tsu'zee"
    P["Tuten'kash"] = "Tuten'kash"
    P["Uldaman"] = "Uldaman"
    P["Un'Goro Crater"] = "Krater von Un'Goro"
    P["Undead cannot take this quest"] = "Untote können diese Quest nicht annehmen"
    P["Undercity"] = "Unterstadt"
    P["Unlocks Lothos Riftwaker's direct teleport into Molten Core."] = "Schaltet Lothos Felsriß' direkten Teleport in den Geschmolzenen Kern frei."
    P["Unlocks Mudskunk Lure (Gahz'ranka)"] = "Schaltet Schlammstinkerköder (Gahz'ranka) frei"
    P["Unlocks the Orb of Command shortcut outside UBRS to enter Blackwing Lair directly."] = "Schaltet die Befehlskugel außerhalb der Oberen Schwarzfelsspitze für den direkten Zugang zum Pechschwingenhort frei."
    P["Upper Blackrock Spire"] = "Obere Schwarzfelsspitze"
    P["Urok Doomhowl"] = "Urok Schreckensbote"
    P["Use "] = "Benutzt "
    P["Use An Unsent Letter, looted from Edwin VanCleef."] = "Benutzt An Unsent Letter, erbeutet von Edwin VanCleef."
    P["Use the Damp Note dropped by Blackfathom Tide Priestesses"] = "Benutzt die Damp Note, die von Blackfathom Tide Priestesses fallen gelassen wird"
    P["Use the Extra-Destructive Explosives quest-start item."] = "Benutzt den Queststartgegenstand Extra-Destructive Explosives."
    P["Valley of Heroes"] = "Tal der Helden"
    P["Valley of Honor"] = "Tal der Ehre"
    P["Valley of Spirits"] = "Tal der Geister"
    P["Valley of Strength"] = "Tal der Stärke"
    P["Valley of Trials"] = "Tal der Prüfungen"
    P["Valley of Wisdom"] = "Tal der Weisheit"
    P["Varimathras"] = "Varimathras"
    P["Vectus"] = "Vectus"
    P["Veenix — Stonetalon Mountains"] = "Veenix — Steinkrallengebirge"
    P["Vile Fin murlocs — Lordamere Lake"] = "Murlocs der Finsterflossen — Lordamere-See"
    P["Vorrel Sengutz"] = "Vorrel Sengutz"
    P["Vorrel's Boots"] = "Vorrels Stiefel"
    P["Wailing Caverns"] = "Höhlen des Wehklagens"
    P["War Master Voone"] = "Kriegsmeister Voone"
    P["Warchief Rend Blackhand"] = "Kriegshäuptling Rend Schwarzfaust"
    P["Warder Stilgiss"] = "Wärter Stilgiss"
    P["Warlock"] = "Hexenmeister"
    P["Warning: Accept after completing %s, or you will lose that quest."] = "Achtung: Erst annehmen, nachdem %s abgeschlossen ist, sonst verlierst du diese Quest."
    P["Warning: if not completed before accepting %s, this quest becomes unavailable."] = "Achtung: Wird diese Quest nicht vor der Annahme von %s abgeschlossen, ist sie danach nicht mehr verfügbar."
    P["Warrior"] = "Krieger"
    P["Weaver"] = "Wirker"
    P["West objective: the Gauntlet of Gordok Might is in a chest near Prince Tortheldrin. The quest itself comes from a friendly Captain Kromcrush in Dire Maul North after you become the Gordok king."] = "Ziel im Westflügel: Der Stulpen der Gordokmacht liegt in einer Truhe nahe Prinz Tortheldrin. Die Quest selbst erhaltet Ihr vom freundlich gesinnten Hauptmann Kromcrush in Düsterbruch Nord, nachdem Ihr König der Gordok geworden seid."
    P["Western Plaguelands"] = "Westliche Pestländer"
    P["Westfall"] = "Westfall"
    P["Wetlands"] = "Sumpfland"
    P["Whelgar's Excavation Site"] = "Whelgars Ausgrabungsstätte"
    P["White Punch Cards drop from the mobs here"] = "Weiße Lochkarten werden von den Gegnern hier fallen gelassen"
    P["Winterspring"] = "Winterquell"
    P["Witch Doctor Zum'rah"] = "Hexendoktor Zum'rah"
    P["Yojamba Isle"] = "Insel Yojamba"
    P["Zandalar Tribe"] = "Stamm der Zandalari"
    P["Zandalar Tribe Class Sets & Enchants"] = "Klassensets & Verzauberungen des Stamms der Zandalari"
    P["Zerillis"] = "Zerillis"
    P["Zevrim Thornhoof"] = "Zevrim Dornhuf"
    P["Zoram Strand"] = "Zoramstrand"
    P["Zoram'gar Outpost"] = "Außenposten von Zoram'gar"
    P["Zul'Farrak"] = "Zul'Farrak"
    P["Zul'Gurub"] = "Zul'Gurub"
    P["above Wailing Caverns"] = "oberhalb der Höhlen des Wehklagens"
    P["above the entrance to"] = "oberhalb des Eingangs zu"
    P["above the entrance to Wailing Caverns"] = "oberhalb des Eingangs zu den Höhlen des Wehklagens"
    P["after the first room"] = "nach dem ersten Raum"
    P["at Ironband's Compound"] = "bei Eisenbands Lager"
    P["before the instance portal"] = "vor dem Instanzportal"
    P["beneath Spirit Rise"] = "unter der Geisterhöhe"
    P["beside the moonwell area"] = "neben dem Mondbrunnen"
    P["by the bridge / vault entrance in"] = "an der Brücke / am Eingang zum Gewölbe in"
    P["camp south-east of Brill"] = "Lager südöstlich von Brill"
    P["dropped by"] = "fallen gelassen von"
    P["dropped by Dark Iron Spies"] = "von Dunkeleisenspionen fallen gelassen"
    P["exact spot not known yet"] = "genauer Ort noch nicht bekannt"
    P["giver not known yet"] = "Questgeber noch nicht bekannt"
    P["graveyard inside Ruins of Lordaeron"] = "Friedhof in den Ruinen von Lordaeron"
    P["hills above the Dragonmaw camp"] = "Hügel oberhalb des Drachenmal-Lagers"
    P["in the hills behind Moonbrook (at the Deadmines exit)"] = "in den Hügeln hinter Mondbruch (am Ausgang der Todesminen)"
    P["in the inn in Dalaran"] = "im Gasthaus in Dalaran"
    P["inside Alcaz Prison"] = "im Verlies von Alcaz"
    P["inside Blackfathom Deeps"] = "in der Tiefschwarzen Grotte"
    P["inside Blackrock Depths"] = "in den Schwarzfelstiefen"
    P["inside Dire Maul"] = "in Düsterbruch"
    P["inside Dire Maul East"] = "in Düsterbruch Ost"
    P["inside Dire Maul North"] = "in Düsterbruch Nord"
    P["inside Dire Maul West"] = "in Düsterbruch West"
    P["inside Excavation Site: Wetlands"] = "in der Ausgrabungsstätte: Sumpfland"
    P["inside Gnomeregan"] = "in Gnomeregan"
    P["inside Hall of Thanes"] = "in der Halle der Thane"
    P["inside Lower Blackrock Spire"] = "in der Unteren Schwarzfelsspitze"
    P["inside Ragefire Chasm"] = "im Flammenschlund"
    P["inside Razorfen Kraul"] = "im Kral der Klingenhauer"
    P["inside Ruins of Lordaeron"] = "in den Ruinen von Lordaeron"
    P["inside Scholomance"] = "in Scholomance"
    P["inside Shadowfang Keep"] = "in Burg Schattenfang"
    P["inside Stratholme"] = "in Stratholme"
end)()
;(function()
    local P = Prettier.QuestLocales.deDE.places
    P["inside Temple of Ahn'Qiraj"] = "im Tempel von Ahn'Qiraj"
    P["inside Temple of Ahn'Qiraj (after Twin Emperors)"] = "im Tempel von Ahn'Qiraj (nach den Zwillingsimperatoren)"
    P["inside Upper Blackrock Spire"] = "in der Oberen Schwarzfelsspitze"
    P["inside the Deadmines"] = "in den Todesminen"
    P["inside the Graveyard"] = "auf dem Friedhof"
    P["inside the dungeon"] = "im Dungeon"
    P["inside the instance"] = "in der Instanz"
    P["is inside the Sentinel Hill inn"] = "befindet sich im Gasthaus an der Späherkuppe"
    P["just inside Ruins of Lordaeron"] = "direkt in den Ruinen von Lordaeron"
    P["just outside Excavation Site: Wetlands"] = "direkt vor der Ausgrabungsstätte: Sumpfland"
    P["left of the entrance"] = "links vom Eingang"
    P["looted from Edwin VanCleef in The Deadmines"] = "erbeutet von Edwin van Cleef in den Todesminen"
    P["looted in Krol'dok Stronghold"] = "erbeutet in der Festung Krol'dok"
    P["near the Dalaran sewer entrance"] = "nahe dem Kanalisationseingang von Dalaran"
    P["near the dungeon entrance"] = "nahe dem Dungeoneingang"
    P["near the sewer entrance"] = "nahe dem Kanalisationseingang"
    P["not known yet"] = "noch nicht bekannt"
    P["on top of the mountain above Wailing Caverns"] = "auf dem Berggipfel oberhalb der Höhlen des Wehklagens"
    P["outside Alcaz Prison"] = "vor dem Verlies von Alcaz"
    P["outside Alcaz Prison on Alcaz Island"] = "vor dem Verlies von Alcaz auf der Insel Alcaz"
    P["outside Excavation Site: Wetlands"] = "vor der Ausgrabungsstätte: Sumpfland"
    P["outside The Stockade"] = "vor dem Verlies"
    P["outside the dungeon"] = "außerhalb des Dungeons"
    P["outside the instance"] = "außerhalb der Instanz"
    P["outside where the Violet Hold stood"] = "vor dem ehemaligen Standort der Violetten Festung"
    P["outside where the Violet Hold stood in Dalaran"] = "vor dem ehemaligen Standort der Violetten Festung in Dalaran"
    P["probably"] = "vermutlich"
    P["southeast of Brill"] = "südöstlich von Brill"
    P["taken from"] = "genommen von"
    P["the Dwarven District"] = "Zwergendistrikt"
    P["the dungeon entrance"] = "dem Dungeoneingang"
    P["where she stands is not known yet"] = "genauer Standort noch nicht bekannt"
    P["who gives it is not known yet"] = "Questgeber noch nicht bekannt"
end)()
