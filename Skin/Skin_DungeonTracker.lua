-- AtlasLoot Prettier Journal - Live Dungeon Run Tracker HUD
-- Automatically opens on Dungeon/Raid entry. Tracks Run Time (with Reset), Boss Face Portraits
-- (Defeated vs. Remaining), Raw Gold looted, XP gained, Kills/Deaths, and a scrollable Looted Items list.

local addonName, Prettier = ...
if not Prettier.EnableDungeonTracker or Prettier.DungeonTracker then return end

local AtlasLoot = _G.AtlasLootJournal
local Utils = Prettier.Utils
local Media = Prettier.Media
local Colors = Media and Media.Colors

local DungeonTracker = {
    isMinimized = false,
    lootQualityFilter = 0, -- 0 = All items (incl. gray), 1 = White+ (Common+)
    questFilterMode = 0,   -- 0 = All quests (incl. completed), 1 = Open / Active only
    goldBalanceMode = 0,   -- 0 = Start Gold + Total Profit, 1 = Before Gold -> After Gold
    bossButtons = {},
    wingButtons = {},
    questRows = {},
    lootRows = {},
    statsSortKey = "date", -- "date", "dungeon", "duration", "bosses", "gold", "items"
    statsSortAsc = false,
    statsSearchText = "",
    statsSelectedRunID = nil,
    statsLootFilter = 0, -- 0 = All items, 1 = White+
    statsRunRows = {},
    statsGroupHeaders = {},
    statsGroupByDungeon = true,
    statsCollapsedGroups = {},
    statsDetailBossButtons = {},
    statsDetailLootRows = {},
    statsSortButtons = {},
}
Prettier.DungeonTracker = DungeonTracker

local function EnsureThemeRefs()
    Utils = Prettier.Utils
    Media = Prettier.Media
    Colors = Media and Media.Colors
    return Utils and Media and Colors
end

local function GetTrackerLocaleCode()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or "enUS"
    if loc == "enGB" then loc = "enUS" end
    if loc == "esMX" then loc = "esES" end
    return loc
end

local function IsGermanLocale()
    return GetTrackerLocaleCode() == "deDE"
end

local TRACKER_LOCALES = {
    ["enUS"] = {
        WindowTitle        = "Dungeon Tracker",
        PreviewBadge       = " (Preview)",
        TimerRunning       = "Time",
        TimerReady         = "Ready",
        TimerPaused        = "Paused",
        TimerCompleted     = "Completed!",
        BtnReset           = "Reset",
        ResetTooltipTitle  = "Reset Dungeon Run",
        ResetTooltipSub    = "Resets timer, defeated bosses, raw gold, XP, and looted items for this run back to 0.",
        TimerTooltipTitle  = "Dungeon Timer",
        TimerTooltipSub    = "|cffffd100Left-Click:|r Pause / resume timer\n|cffffd100Right-Click:|r Reset run",
        BossesHeader       = "Bosses: |cff40ff40%d|r / |cffffd100%d|r defeated  |cff9a9a9a(%d left)|r",
        BossStatusDone     = "|cff40ff40Defeated|r",
        BossStatusLeft     = "|cffffd100Remaining|r",
        BossRareTag        = "Rare Elite",
        LevelLabel         = "Level",
        BossClickHint      = "|cffffd100Left-Click:|r Open boss loot in Journal\n|cffffd100Right-Click:|r Toggle defeated / remaining",
        BossLootHeader     = "Possible Loot (%d)",
        BossLootEmpty      = "No loot data available.",
        StatRawGold        = "Raw Gold",
        StatXP             = "Experience",
        StatLootValue      = "Loot Value (Vendor)",
        StatKillsDeaths    = "Kills / Deaths",
        StatLootShort      = "Loot",
        StatKillsShort     = "Kills",
        StatDeathsShort    = "Deaths",
        PerHourSuffix      = "/hr",
        MaxLevelText       = "Level %d (Max)",
        LootHeader         = "Looted Items (%d)",
        LootToggleTip      = "|cffffd100Click:|r Expand / collapse looted items list",
        FilterAll          = "All",
        FilterWhitePlus    = "White+",
        FilterGreenPlus    = "White+",
        EmptyLoot          = "No items looted in this run yet.",
        LootRowHint        = "|cffffd100Shift-Click:|r Link item in chat",
        MinimizeTooltip    = "Minimize / maximize tracker",
        CloseTooltip       = "Hide tracker (reopens on next dungeon entry or via the Tracker button in the Journal)",
        ScaleTooltipTitle  = "Scale Tracker Window",
        ScaleTooltipCur    = "Current scale: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Drag / Mousewheel:|r Resize (60% – 160%)\n|cffffd100Right-Click:|r Reset to 100%",
        ToolbarBtnLabel    = "Tracker",
        ToolbarBtnTooltip  = "Opens or closes the Live Dungeon Tracker window (Timer, Boss Portraits, Raw Gold, XP & Loot List).",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Dungeon Tracker has been reset.",
        StatsWindowTitle   = "Dungeon Statistics & Run History",
        StatsBtnLabel      = "Statistics",
        StatsBtnTooltip    = "Open Dungeon Statistics & Run History (where & when you ran dungeons, loot obtained, sorting & deleting)",
        MapBtnTooltipTitle = "Open Dungeon Map",
        MapBtnTooltipSub   = "Opens the interactive map for this dungeon directly in the Journal.",
        SwitchInstTitle    = "Switch Displayed Instance",
        SwitchInstSub      = "|cffffd100Click:|r Browse bosses, loot & quests of another dungeon\n|cffffd100Drag:|r Move tracker window",
        ReturnInstTitle    = "Return to Current Instance",
        ReturnInstSub      = "Jump back to the instance you are currently inside: |cff6ef0c0%s|r",
        InstPickerSearch   = "Filter dungeon or raid...",
        StatsSumRuns       = "Runs: |cffffffff%d|r  •  |cff40ff40%d completed|r",
        StatsSumTimeBoss   = "Time: |cffffffff%s|r  •  Bosses: |cff40ff40%d|r",
        StatsSumGoldLoot   = "Raw: %s  •  Loot: %s",
        StatsSumXPKills    = "XP: |cffb480ff+%s|r  •  Kills: |cffffffff%d|r / |cffff6060%d|r",
        StatsSearchHint    = "Search dungeon or looted item...",
        StatsSortLabel     = "Sort:",
        StatsSortDate      = "When",
        StatsSortDungeon   = "Where",
        StatsSortDuration  = "Duration",
        StatsSortBosses    = "Bosses",
        StatsSortGold      = "Gold",
        StatsSortItems     = "Loot",
        StatsClearAll      = "Clear All",
        StatsClearConfirm  = "Sure? (Click)",
        StatsClearTooltip  = "Deletes all saved dungeon runs from the statistics history.",
        StatsGroupToggleOn = "Grouped",
        StatsGroupToggleOff= "List",
        StatsGroupToggleTip= "Toggle between runs grouped by dungeon and a flat chronological list.",
        StatsExpandAllTip  = "Expand all dungeon groups",
        StatsCollapseAllTip= "Collapse all dungeon groups",
        StatsDeleteRunTip  = "Delete this dungeon run from statistics",
        StatsDeleteRunBtn  = "Delete Run",
        StatsLiveBadge     = "|cff40ff40[LIVE]|r ",
        StatsDoneBadge     = " |TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t",
        StatsNoRuns        = "No dungeon runs recorded yet.\nRuns are recorded automatically as soon as you enter a dungeon.",
        StatsSelectRun     = "Select a dungeon run on the left to inspect its bosses and looted items.",
        StatsWhenLabel     = "When:",
        StatsDurationLabel = "Duration:",
        StatsItemsCount    = "%d Items",
        StatsBossClickHint = "|cffffd100Left-Click:|r Open boss loot in Journal",
        QuestSectionTitle  = "Quests",
        QuestHeaderNone    = "Quests (0)",
        QuestHeaderSummary = "Quests: %s",
        QuestSumInLog      = "|cff55ccff%d Log|r",
        QuestSumReady      = "|cff40ff40%d Ready!|r",
        QuestSumOpen       = "|cffffd100%d Open|r",
        QuestSumDone       = "|cff40ff40%d|r |TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t",
        QuestFilterAll     = "All",
        QuestFilterActive  = "Open",
        QuestToggleTip     = "|cffffd100Click:|r Expand / collapse dungeon quests",
        QuestFilterTip     = "|cffffd100Click:|r Toggle between all quests and open/active quests only",
        QuestBadgeDone     = "|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t |cff55cc66Done|r",
        QuestBadgeReady    = "|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t |cff40ff40Ready!|r",
        QuestBadgeInLog    = "|cff55ccffIn Log|r",
        QuestBadgeNotInLog = "|cffffd100Not in Log|r",
        QuestBadgePrereq   = "|cffff9933Prereq %d/%d|r",
        QuestStatusDoneTip = "Already completed (turned in)",
        QuestStatusReadyTip= "In Quest Log — Ready to turn in!",
        QuestStatusLogTip  = "Currently in your Quest Log",
        QuestStatusOpenTip = "Not in Quest Log (Available to pick up)",
        QuestStatusPreTip  = "Not in Quest Log — Prerequisite step %d/%d required",
        QuestNextPrereq    = "Next step:",
        QuestStartsAt      = "Starts at:",
        QuestTurnInAt      = "Turn in:",
        QuestObjectiveHdr  = "Objective:",
        QuestEmptyFiltered = "All quests for this dungeon are already completed!",
        QuestRowClickHint  = "|cffffd100Left-Click:|r Open quest in Journal\n|cffffd100Shift-Click:|r Link quest in chat\n|cffffd100Right-Click:|r Share quest / Show on Map",
        GoldStartShort     = "Start",
        GoldTotalShort     = "Total",
        GoldBeforeShort    = "Before",
        GoldAfterShort     = "After",
        GoldBalanceTitle   = "Gold Balance & Run Profit",
        GoldTipStart       = "Gold before entry (Start):",
        GoldTipCurrent     = "Current Gold (Wallet):",
        GoldTipRaw         = "+ Raw Gold looted:",
        GoldTipVendor      = "+ Loot Value (Vendor):",
        GoldTipTotalProfit = "= Total Run Profit:",
        GoldTipProjected   = "= Balance incl. Loot:",
        GoldTipClickHint   = "|cffffd100Click:|r Toggle between Start / Total Profit and Before / After view",
        MinimapTipTitle    = "Dungeon & Farm Tracker",
        MinimapTipSub      = "|cffffd100Left-Click:|r Toggle Tracker\n|cffffd100Right-Click:|r Open Statistics & History\n|cffffd100Drag:|r Move Minimap Button",
        FarmBtnStart       = "+ Farm",
        FarmBtnSave        = "Save",
        FarmBtnStartTip    = "|cffffd100Click:|r Start a new Open-World Farm Session (tracks Timer, Gold, Loot, XP & Kills outside instances)",
        FarmBtnSaveTip     = "|cffffd100Click:|r Name & save current Farm Session to Statistics (or start a new one)",
        FarmBadge          = " |cff40ff90[FARM]|r",
        FarmGroupTitle     = "Farm Sessions",
        FarmDlgStartTitle  = "Start New Farm Session",
        FarmDlgSaveTitle   = "Save Farm Session",
        FarmDlgNameLabel   = "Session Name:",
        FarmDlgDateLabel   = "Date:",
        CtrlMenuBtn        = "Menu",
        CtrlPlayTitle      = "Start / Resume",
        CtrlPlaySub        = "Start or resume timer & live tracking.",
        CtrlPauseTitle     = "Pause",
        CtrlPauseSub       = "Pause timer & tracking without resetting.",
        CtrlStopTitle      = "Stop & Save",
        CtrlStopSub        = "End current session & save to Statistics.",
        CtrlNewFarmTitle   = "New Farm Session",
        CtrlNewFarmSub     = "Create an Open-World session with name & date.",
        CtrlResetTitle     = "Reset (Paused)",
        CtrlResetSub       = "Reset values to 0 (stays paused until Start).",
        CtrlStatsTitle     = "Statistics & History",
        CtrlStatsSub       = "Open saved dungeons & farm sessions.",
        CtrlMenuTip        = "Open session controls (Start, Pause, Stop, Farm, Reset).",
        FarmDlgBtnStart    = "Start",
        FarmDlgBtnSaveStop = "Save & Stop",
        FarmDlgBtnSaveNew  = "Save & New",
        FarmDlgBtnCancel   = "Cancel",
        FarmSavedChatMsg   = "|cff00ccff[AtlasLoot Prettier]|r Farm Session '|cffffd100%s|r' saved to Statistics.",
    },
    ["deDE"] = {
        WindowTitle        = "Dungeon-Tracker",
        PreviewBadge       = " (Vorschau)",
        TimerRunning       = "Laufzeit",
        TimerReady         = "Bereit",
        TimerPaused        = "Pausiert",
        TimerCompleted     = "Abgeschlossen!",
        BtnReset           = "Reset",
        ResetTooltipTitle  = "Dungeon-Run zurücksetzen",
        ResetTooltipSub    = "Setzt Zeit, besiegte Bosse, Rohgold, Erfahrung und die Beuteliste für diesen Run auf 0 zurück.",
        TimerTooltipTitle  = "Dungeon-Laufzeit",
        TimerTooltipSub    = "|cffffd100Linksklick:|r Timer pausieren / fortsetzen\n|cffffd100Rechtsklick:|r Run zurücksetzen",
        BossesHeader       = "Bosse: |cff40ff40%d|r / |cffffd100%d|r erledigt  |cff9a9a9a(%d übrig)|r",
        BossStatusDone     = "|cff40ff40Erledigt|r",
        BossStatusLeft     = "|cffffd100Noch übrig|r",
        BossRareTag        = "Rar-Elite",
        LevelLabel         = "Stufe",
        BossClickHint      = "|cffffd100Linksklick:|r Beute im Journal öffnen\n|cffffd100Rechtsklick:|r Als erledigt / offen markieren",
        BossLootHeader     = "Mögliche Beute (%d)",
        BossLootEmpty      = "Keine Beutedaten verfügbar.",
        StatRawGold        = "Rohgold",
        StatXP             = "Erfahrung",
        StatLootValue      = "Beutewert (Händler)",
        StatKillsDeaths    = "Kills / Tode",
        StatLootShort      = "Beute",
        StatKillsShort     = "Kills",
        StatDeathsShort    = "Tode",
        PerHourSuffix      = "/Std.",
        MaxLevelText       = "Stufe %d (Max)",
        LootHeader         = "Gelootete Gegenstände (%d)",
        LootToggleTip      = "|cffffd100Klick:|r Beuteliste auf- / zuklappen",
        FilterAll          = "Alle",
        FilterWhitePlus    = "Weiß+",
        FilterGreenPlus    = "Weiß+",
        EmptyLoot          = "Noch keine Gegenstände in diesem Run gelootet.",
        LootRowHint        = "|cffffd100Shift-Klick:|r In den Chat posten",
        MinimizeTooltip    = "Tracker minimieren / maximieren",
        CloseTooltip       = "Tracker ausblenden (öffnet sich beim nächsten Dungeon-Eintritt oder über den Tracker-Button oben rechts im Journal)",
        ScaleTooltipTitle  = "Tracker-Größe skalieren",
        ScaleTooltipCur    = "Aktuelle Skalierung: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Ziehen / Mausrad:|r Größe ändern (60% – 160%)\n|cffffd100Rechtsklick:|r Auf 100% zurücksetzen",
        ToolbarBtnLabel    = "Tracker",
        ToolbarBtnTooltip  = "Öffnet oder schließt das Live Dungeon-Tracker Fenster (Zeit, Boss-Porträts, Rohgold, XP & Beuteliste).",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Dungeon-Tracker wurde zurückgesetzt.",
        StatsWindowTitle   = "Dungeon-Statistik & Run-Historie",
        StatsBtnLabel      = "Statistik",
        StatsBtnTooltip    = "Dungeon-Statistik & Historie öffnen (Wo & wann wir waren, was es gab, Sortieren & Löschen)",
        MapBtnTooltipTitle = "Dungeon-Karte öffnen",
        MapBtnTooltipSub   = "Öffnet die interaktive Karte dieses Dungeons direkt im Journal.",
        SwitchInstTitle    = "Angezeigte Instanz wechseln",
        SwitchInstSub      = "|cffffd100Klick:|r Bosse, Beute & Quests einer anderen Instanz anzeigen\n|cffffd100Ziehen:|r Tracker-Fenster verschieben",
        ReturnInstTitle    = "Zurück zur aktuellen Instanz",
        ReturnInstSub      = "Springt zurück zur Instanz, in der du dich gerade befindest: |cff6ef0c0%s|r",
        InstPickerSearch   = "Dungeon oder Raid suchen...",
        StatsSumRuns       = "Runs: |cffffffff%d|r  •  |cff40ff40%d abgeschlossen|r",
        StatsSumTimeBoss   = "Zeit: |cffffffff%s|r  •  Bosse: |cff40ff40%d|r",
        StatsSumGoldLoot   = "Rohgold: %s  •  Beute: %s",
        StatsSumXPKills    = "XP: |cffb480ff+%s|r  •  Kills: |cffffffff%d|r / |cffff6060%d|r",
        StatsSearchHint    = "Dungeon oder Gegenstand suchen...",
        StatsSortLabel     = "Sortieren:",
        StatsSortDate      = "Wann",
        StatsSortDungeon   = "Wo",
        StatsSortDuration  = "Dauer",
        StatsSortBosses    = "Bosse",
        StatsSortGold      = "Gold",
        StatsSortItems     = "Beute",
        StatsClearAll      = "Alle löschen",
        StatsClearConfirm  = "Sicher? (Klick)",
        StatsClearTooltip  = "Löscht alle gespeicherten Dungeon-Runs aus der Statistik-Historie.",
        StatsGroupToggleOn = "Gruppiert",
        StatsGroupToggleOff= "Liste",
        StatsGroupToggleTip= "Wechselt zwischen nach Dungeon gruppierter Ansicht und einer flachen Liste.",
        StatsExpandAllTip  = "Alle Dungeon-Gruppen ausklappen",
        StatsCollapseAllTip= "Alle Dungeon-Gruppen einklappen",
        StatsDeleteRunTip  = "Diesen Dungeon-Run aus der Statistik löschen",
        StatsDeleteRunBtn  = "Run löschen",
        StatsLiveBadge     = "|cff40ff40[AKTIV]|r ",
        StatsDoneBadge     = " |TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t",
        StatsNoRuns        = "Noch keine Dungeon-Runs in der Statistik erfasst.\nSobald du einen Dungeon betrittst, wird der Run hier automatisch gelistet.",
        StatsSelectRun     = "Wähle links einen Dungeon-Run aus, um Bosse und gelootete Gegenstände anzuzeigen.",
        StatsWhenLabel     = "Wann:",
        StatsDurationLabel = "Dauer:",
        StatsItemsCount    = "%d Gegenstände",
        StatsBossClickHint = "|cffffd100Linksklick:|r Beute im Journal öffnen",
        QuestSectionTitle  = "Quests",
        QuestHeaderNone    = "Quests (0)",
        QuestHeaderSummary = "Quests: %s",
        QuestSumInLog      = "|cff55ccff%d Log|r",
        QuestSumReady      = "|cff40ff40%d Abgabe!|r",
        QuestSumOpen       = "|cffffd100%d Offen|r",
        QuestSumDone       = "|cff40ff40%d|r |TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t",
        QuestFilterAll     = "Alle",
        QuestFilterActive  = "Offen",
        QuestToggleTip     = "|cffffd100Klick:|r Dungeon-Quests auf- / zuklappen",
        QuestFilterTip     = "|cffffd100Klick:|r Zwischen allen Quests und nur offenen/aktiven Quests wechseln",
        QuestBadgeDone     = "|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t |cff55cc66Erledigt|r",
        QuestBadgeReady    = "|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t |cff40ff40Abgabe!|r",
        QuestBadgeInLog    = "|cff55ccffIm Log|r",
        QuestBadgeNotInLog = "|cffffd100Nicht im Log|r",
        QuestBadgePrereq   = "|cffff9933Vorquest %d/%d|r",
        QuestStatusDoneTip = "Bereits abgeschlossen (abgegeben)",
        QuestStatusReadyTip= "Im Questlog — Bereit zur Abgabe!",
        QuestStatusLogTip  = "Aktuell im Questlog (Aktiv)",
        QuestStatusOpenTip = "Nicht im Questlog (Verfügbar / Offen)",
        QuestStatusPreTip  = "Nicht im Questlog — Vorquest %d/%d erforderlich",
        QuestNextPrereq    = "Nächste Vorquest:",
        QuestStartsAt      = "Startet bei:",
        QuestTurnInAt      = "Abgabe bei:",
        QuestObjectiveHdr  = "Ziel:",
        QuestEmptyFiltered = "Alle Quests für diesen Dungeon sind bereits abgeschlossen!",
        QuestRowClickHint  = "|cffffd100Linksklick:|r Quest im Journal öffnen\n|cffffd100Shift-Klick:|r Quest im Chat verlinken\n|cffffd100Rechtsklick:|r Quest teilen / Auf Karte zeigen",
        GoldStartShort     = "Start",
        GoldTotalShort     = "Gesamt",
        GoldBeforeShort    = "Vorher",
        GoldAfterShort     = "Nachher",
        GoldBalanceTitle   = "Gold-Bilanz & Gesamtertrag",
        GoldTipStart       = "Gold vor Eintritt (Start):",
        GoldTipCurrent     = "Aktuelles Gold (Tasche):",
        GoldTipRaw         = "+ Geplündertes Rohgold:",
        GoldTipVendor      = "+ Beutewert (Händler):",
        GoldTipTotalProfit = "= Gesamtertrag (Run):",
        GoldTipProjected   = "= Endstand (inkl. Beute):",
        GoldTipClickHint   = "|cffffd100Klick:|r Zwischen Start / Gesamtertrag und Vorher / Nachher wechseln",
        MinimapTipTitle    = "Dungeon- & Farm-Tracker",
        MinimapTipSub      = "|cffffd100Linksklick:|r Tracker öffnen / schließen\n|cffffd100Rechtsklick:|r Statistik & Historie öffnen\n|cffffd100Ziehen:|r Minimap-Button verschieben",
        FarmBtnStart       = "+ Farm",
        FarmBtnSave        = "Speichern",
        FarmBtnStartTip    = "|cffffd100Klick:|r Neue Open-World Farm-Session starten (trackt Zeit, Gold, Beute, XP & Kills außerhalb von Instanzen)",
        FarmBtnSaveTip     = "|cffffd100Klick:|r Laufende Farm-Session benennen & in der Statistik speichern (oder neu starten)",
        FarmBadge          = " |cff40ff90[FARM]|r",
        FarmGroupTitle     = "Farm-Sessions",
        FarmDlgStartTitle  = "Neue Farm-Session starten",
        FarmDlgSaveTitle   = "Farm-Session speichern",
        FarmDlgNameLabel   = "Name der Session:",
        FarmDlgDateLabel   = "Datum:",
        FarmDlgBtnStart    = "Starten",
        FarmDlgBtnSaveStop = "Speichern & Stop",
        FarmDlgBtnSaveNew  = "Speichern & Neu",
        FarmDlgBtnCancel   = "Abbrechen",
        CtrlMenuBtn        = "Menü",
        CtrlPlayTitle      = "Starten / Fortsetzen",
        CtrlPlaySub        = "Timer & Aufzeichnung starten oder fortsetzen.",
        CtrlPauseTitle     = "Pausieren",
        CtrlPauseSub       = "Timer & Tracking anhalten ohne zu löschen.",
        CtrlStopTitle      = "Stoppen & Speichern",
        CtrlStopSub        = "Aktuelle Session beenden & in Statistik sichern.",
        CtrlNewFarmTitle   = "Neue Farm-Session",
        CtrlNewFarmSub     = "Open-World Session mit Namen & Datum anlegen.",
        CtrlResetTitle     = "Zurücksetzen (Reset)",
        CtrlResetSub       = "Werte auf 0 setzen (bleibt pausiert bis Start).",
        CtrlStatsTitle     = "Statistik & Historie",
        CtrlStatsSub       = "Alle gespeicherten Dungeons & Farm-Sessions.",
        CtrlMenuTip        = "Steuerung & Optionen (Start, Pause, Stop, Farm, Reset).",
        FarmSavedChatMsg   = "|cff00ccff[AtlasLoot Prettier]|r Farm-Session '|cffffd100%s|r' in der Statistik gespeichert.",
    },
    ["frFR"] = {
        WindowTitle        = "Suivi de donjon",
        PreviewBadge       = " (Aperçu)",
        TimerRunning       = "Temps",
        TimerPaused        = "En pause",
        TimerCompleted     = "Terminé !",
        BtnReset           = "Reset",
        ResetTooltipTitle  = "Réinitialiser le donjon",
        ResetTooltipSub    = "Remet à zéro le chronomètre, les boss vaincus, l'or brut, l'XP et la liste du butin pour ce donjon.",
        TimerTooltipTitle  = "Chronomètre du donjon",
        TimerTooltipSub    = "|cffffd100Clic gauche :|r Mettre en pause / reprendre\n|cffffd100Clic droit :|r Réinitialiser",
        BossesHeader       = "Boss : |cff40ff40%d|r / |cffffd100%d|r vaincus  |cff9a9a9a(%d restants)|r",
        BossStatusDone     = "|cff40ff40Vaincu|r",
        BossStatusLeft     = "|cffffd100Restant|r",
        BossRareTag        = "Élite rare",
        LevelLabel         = "Niveau",
        BossClickHint      = "|cffffd100Clic gauche :|r Ouvrir le butin dans le Journal\n|cffffd100Clic droit :|r Basculer vaincu / restant",
        StatRawGold        = "Or brut",
        StatXP             = "Expérience",
        StatLootValue      = "Valeur du butin (Marchand)",
        StatKillsDeaths    = "Victimes / Morts",
        StatLootShort      = "Butin",
        StatKillsShort     = "Tués",
        StatDeathsShort    = "Morts",
        PerHourSuffix      = "/h",
        MaxLevelText       = "Niveau %d (Max)",
        LootHeader         = "Objets ramassés (%d)",
        FilterAll          = "Tous",
        FilterWhitePlus    = "Blanc+",
        FilterGreenPlus    = "Blanc+",
        EmptyLoot          = "Aucun objet ramassé lors de ce donjon.",
        LootRowHint        = "|cffffd100Maj-Clic :|r Créer un lien dans le chat",
        MinimizeTooltip    = "Réduire / agrandir le suivi",
        CloseTooltip       = "Masquer le suivi (s'ouvre au prochain donjon ou via le bouton Suivi dans le Journal)",
        ScaleTooltipTitle  = "Échelle de la fenêtre",
        ScaleTooltipCur    = "Échelle actuelle : |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Glisser / Molette :|r Redimensionner (60% – 160%)\n|cffffd100Clic droit :|r Réinitialiser à 100%",
        ToolbarBtnLabel    = "Suivi",
        ToolbarBtnTooltip  = "Ouvre ou ferme la fenêtre de suivi de donjon en direct.",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Le suivi de donjon a été réinitialisé.",
    },
    ["esES"] = {
        WindowTitle        = "Rastreador de mazmorra",
        PreviewBadge       = " (Vista previa)",
        TimerRunning       = "Tiempo",
        TimerPaused        = "Pausado",
        TimerCompleted     = "¡Completado!",
        BtnReset           = "Reset",
        ResetTooltipTitle  = "Reiniciar recorrido",
        ResetTooltipSub    = "Reinicia a 0 el tiempo, jefes derrotados, oro bruto, experiencia y botín de esta mazmorra.",
        TimerTooltipTitle  = "Temporizador de mazmorra",
        TimerTooltipSub    = "|cffffd100Clic izq.:|r Pausar / reanudar\n|cffffd100Clic der.:|r Reiniciar recorrido",
        BossesHeader       = "Jefes: |cff40ff40%d|r / |cffffd100%d|r derrotados  |cff9a9a9a(%d restantes)|r",
        BossStatusDone     = "|cff40ff40Derrotado|r",
        BossStatusLeft     = "|cffffd100Pendiente|r",
        BossRareTag        = "Élite raro",
        LevelLabel         = "Nivel",
        BossClickHint      = "|cffffd100Clic izq.:|r Abrir botín en el diario\n|cffffd100Clic der.:|r Alternar derrotado / pendiente",
        StatRawGold        = "Oro bruto",
        StatXP             = "Experiencia",
        StatLootValue      = "Valor del botín (Vendedor)",
        StatKillsDeaths    = "Bajas / Muertes",
        StatLootShort      = "Botín",
        StatKillsShort     = "Bajas",
        StatDeathsShort    = "Muertes",
        PerHourSuffix      = "/h",
        MaxLevelText       = "Nivel %d (Máx)",
        LootHeader         = "Objetos despojados (%d)",
        FilterAll          = "Todos",
        FilterWhitePlus    = "Blanco+",
        FilterGreenPlus    = "Blanco+",
        EmptyLoot          = "Aún no se han despojado objetos en este recorrido.",
        LootRowHint        = "|cffffd100Mayús-Clic:|r Enlazar en el chat",
        MinimizeTooltip    = "Minimizar / maximizar rastreador",
        CloseTooltip       = "Ocultar rastreador (se abre al entrar en mazmorra o con el botón Tracker en el diario)",
        ScaleTooltipTitle  = "Escalar ventana del rastreador",
        ScaleTooltipCur    = "Escala actual: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Arrastrar / Rueda:|r Cambiar tamaño (60% – 160%)\n|cffffd100Clic der.:|r Restablecer al 100%",
        ToolbarBtnLabel    = "Tracker",
        ToolbarBtnTooltip  = "Abre o cierra la ventana del rastreador de mazmorra en vivo.",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Rastreador de mazmorra reiniciado.",
    },
    ["itIT"] = {
        WindowTitle        = "Tracker Spedizione",
        PreviewBadge       = " (Anteprima)",
        TimerRunning       = "Tempo",
        TimerPaused        = "In pausa",
        TimerCompleted     = "Completata!",
        BtnReset           = "Reset",
        ResetTooltipTitle  = "Reimposta spedizione",
        ResetTooltipSub    = "Azzera il timer, i boss sconfitti, l'oro grezzo, i PE e il bottino per questa spedizione.",
        TimerTooltipTitle  = "Timer Spedizione",
        TimerTooltipSub    = "|cffffd100Clic sinistro:|r Pausa / riprendi\n|cffffd100Clic destro:|r Reimposta",
        BossesHeader       = "Boss: |cff40ff40%d|r / |cffffd100%d|r sconfitti  |cff9a9a9a(%d rimasti)|r",
        BossStatusDone     = "|cff40ff40Sconfitto|r",
        BossStatusLeft     = "|cffffd100Rimasto|r",
        BossRareTag        = "Élite Raro",
        LevelLabel         = "Livello",
        BossClickHint      = "|cffffd100Clic sinistro:|r Apri bottino nel diario\n|cffffd100Clic destro:|r Segna sconfitto / rimasto",
        StatRawGold        = "Oro grezzo",
        StatXP             = "Esperienza",
        StatLootValue      = "Valore bottino (Mercante)",
        StatKillsDeaths    = "Uccisioni / Morti",
        StatLootShort      = "Bottino",
        StatKillsShort     = "Uccisi",
        StatDeathsShort    = "Morti",
        PerHourSuffix      = "/ora",
        MaxLevelText       = "Livello %d (Max)",
        LootHeader         = "Oggetti depredati (%d)",
        FilterAll          = "Tutti",
        FilterWhitePlus    = "Bianco+",
        FilterGreenPlus    = "Bianco+",
        EmptyLoot          = "Nessun oggetto depredato in questa spedizione.",
        LootRowHint        = "|cffffd100Maiusc-Clic:|r Collega in chat",
        MinimizeTooltip    = "Riduci / ingrandisci tracker",
        CloseTooltip       = "Nascondi tracker (si riapre alla prossima spedizione o tramite il pulsante Tracker)",
        ScaleTooltipTitle  = "Scala finestra Tracker",
        ScaleTooltipCur    = "Scala attuale: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Trascina / Rotella:|r Ridimensiona (60% – 160%)\n|cffffd100Clic destro:|r Reimposta al 100%",
        ToolbarBtnLabel    = "Tracker",
        ToolbarBtnTooltip  = "Apre o chiude la finestra del tracker di spedizione in tempo reale.",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Tracker di spedizione reimpostato.",
    },
    ["ptBR"] = {
        WindowTitle        = "Rastreador de Masmorra",
        PreviewBadge       = " (Prévia)",
        TimerRunning       = "Tempo",
        TimerPaused        = "Pausado",
        TimerCompleted     = "Concluída!",
        BtnReset           = "Reset",
        ResetTooltipTitle  = "Reiniciar Masmorra",
        ResetTooltipSub    = "Zera o tempo, chefes derrotados, ouro bruto, XP e itens saqueados nesta masmorra.",
        TimerTooltipTitle  = "Cronômetro da Masmorra",
        TimerTooltipSub    = "|cffffd100Clique Esq.:|r Pausar / retomar\n|cffffd100Clique Dir.:|r Reiniciar",
        BossesHeader       = "Chefes: |cff40ff40%d|r / |cffffd100%d|r derrotados  |cff9a9a9a(%d restantes)|r",
        BossStatusDone     = "|cff40ff40Derrotado|r",
        BossStatusLeft     = "|cffffd100Restante|r",
        BossRareTag        = "Elite Raro",
        LevelLabel         = "Nível",
        BossClickHint      = "|cffffd100Clique Esq.:|r Abrir saque no diário\n|cffffd100Clique Dir.:|r Alternar derrotado / restante",
        StatRawGold        = "Ouro Bruto",
        StatXP             = "Experiência",
        StatLootValue      = "Valor do Saque (Comerciante)",
        StatKillsDeaths    = "Abates / Mortes",
        StatLootShort      = "Saque",
        StatKillsShort     = "Abates",
        StatDeathsShort    = "Mortes",
        PerHourSuffix      = "/h",
        MaxLevelText       = "Nível %d (Máx)",
        LootHeader         = "Itens Saqueados (%d)",
        FilterAll          = "Todos",
        FilterWhitePlus    = "Blanco+",
        FilterGreenPlus    = "Blanco+",
        EmptyLoot          = "Nenhum item saqueado nesta masmorra ainda.",
        LootRowHint        = "|cffffd100Shift-Clique:|r Enviar link no chat",
        MinimizeTooltip    = "Minimizar / maximizar rastreador",
        CloseTooltip       = "Ocultar rastreador (reabre na próxima masmorra ou pelo botão Tracker)",
        ScaleTooltipTitle  = "Redimensionar Rastreador",
        ScaleTooltipCur    = "Escala atual: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Arrastar / Roda:|r Redimensionar (60% – 160%)\n|cffffd100Clique Dir.:|r Redefinir para 100%",
        ToolbarBtnLabel    = "Tracker",
        ToolbarBtnTooltip  = "Abre ou fecha a janela do rastreador de masmorra ao vivo.",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Rastreador de masmorra reiniciado.",
    },
    ["ruRU"] = {
        WindowTitle        = "Трекер подземелья",
        PreviewBadge       = " (Обзор)",
        TimerRunning       = "Время",
        TimerPaused        = "Пауза",
        TimerCompleted     = "Завершено!",
        BtnReset           = "Сброс",
        ResetTooltipTitle  = "Сбросить забег",
        ResetTooltipSub    = "Сбрасывает таймер, убитых боссов, золото, опыт и список добычи для этого забега на 0.",
        TimerTooltipTitle  = "Таймер подземелья",
        TimerTooltipSub    = "|cffffd100ЛКМ:|r Пауза / продолжить\n|cffffd100ПКМ:|r Сбросить забег",
        BossesHeader       = "Боссы: |cff40ff40%d|r / |cffffd100%d|r убито  |cff9a9a9a(осталось %d)|r",
        BossStatusDone     = "|cff40ff40Побежден|r",
        BossStatusLeft     = "|cffffd100Остался|r",
        BossRareTag        = "Редкий элитный",
        LevelLabel         = "Уровень",
        BossClickHint      = "|cffffd100ЛКМ:|r Открыть добычу в журнале\n|cffffd100ПКМ:|r Отметить убитым / живым",
        StatRawGold        = "Золото",
        StatXP             = "Опыт",
        StatLootValue      = "Цена добычи (Торговец)",
        StatKillsDeaths    = "Убийства / Смерти",
        StatLootShort      = "Добыча",
        StatKillsShort     = "Убито",
        StatDeathsShort    = "Смерти",
        PerHourSuffix      = "/ч",
        MaxLevelText       = "Уровень %d (Макс)",
        LootHeader         = "Полученные предметы (%d)",
        FilterAll          = "Все",
        FilterWhitePlus    = "Бел.+",
        FilterGreenPlus    = "Бел.+",
        EmptyLoot          = "В этом забеге еще не получено предметов.",
        LootRowHint        = "|cffffd100Shift-Клик:|r Ссылка в чат",
        MinimizeTooltip    = "Свернуть / развернуть трекер",
        CloseTooltip       = "Скрыть трекер (откроется при входе в подземелье или по кнопке Трекер в журнале)",
        ScaleTooltipTitle  = "Масштаб окна трекера",
        ScaleTooltipCur    = "Текущий масштаб: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100Тянуть / Колесо:|r Изменить размер (60% – 160%)\n|cffffd100ПКМ:|r Сбросить на 100%",
        ToolbarBtnLabel    = "Трекер",
        ToolbarBtnTooltip  = "Открывает или закрывает окно живого трекера подземелья.",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r Трекер подземелья сброшен.",
    },
    ["koKR"] = {
        WindowTitle        = "던전 트래커",
        PreviewBadge       = " (미리보기)",
        TimerRunning       = "진행 시간",
        TimerPaused        = "일시정지",
        TimerCompleted     = "완료!",
        BtnReset           = "초기화",
        ResetTooltipTitle  = "던전 기록 초기화",
        ResetTooltipSub    = "이번 던전의 시간, 처치한 우두머리, 획득 골드, 경험치 및 전리품 목록을 0으로 초기화합니다.",
        TimerTooltipTitle  = "던전 타이머",
        TimerTooltipSub    = "|cffffd100좌클릭:|r 타이머 일시정지 / 재개\n|cffffd100우클릭:|r 기록 초기화",
        BossesHeader       = "우두머리: |cff40ff40%d|r / |cffffd100%d|r 처치  |cff9a9a9a(%d 남음)|r",
        BossStatusDone     = "|cff40ff40처치 완료|r",
        BossStatusLeft     = "|cffffd100남음|r",
        BossRareTag        = "희귀 정예",
        LevelLabel         = "레벨",
        BossClickHint      = "|cffffd100좌클릭:|r 도감에서 전리품 열기\n|cffffd100우클릭:|r 처치 상태 전환",
        StatRawGold        = "획득 골드",
        StatXP             = "경험치",
        StatLootValue      = "전리품 가치 (상점가)",
        StatKillsDeaths    = "처치 / 사망",
        StatLootShort      = "전리품",
        StatKillsShort     = "처치",
        StatDeathsShort    = "사망",
        PerHourSuffix      = "/시간",
        MaxLevelText       = "레벨 %d (최대)",
        LootHeader         = "획득한 아이템 (%d)",
        FilterAll          = "전체",
        FilterWhitePlus    = "일반+",
        FilterGreenPlus    = "일반+",
        EmptyLoot          = "이번 던전에서 아직 획득한 아이템이 없습니다.",
        LootRowHint        = "|cffffd100Shift-클릭:|r 채팅창에 링크",
        MinimizeTooltip    = "트래커 최소화 / 최대화",
        CloseTooltip       = "트래커 닫기 (다음 던전 입장 시 또는 도감 상단 트래커 버튼으로 열기)",
        ScaleTooltipTitle  = "트래커 창 크기 조절",
        ScaleTooltipCur    = "현재 크기: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100드래그 / 마우스휠:|r 크기 변경 (60% – 160%)\n|cffffd100우클릭:|r 100%로 초기화",
        ToolbarBtnLabel    = "트래커",
        ToolbarBtnTooltip  = "실시간 던전 트래커 창을 열거나 닫습니다.",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r 던전 트래커가 초기화되었습니다.",
    },
    ["zhCN"] = {
        WindowTitle        = "地下城追踪器",
        PreviewBadge       = " (预览)",
        TimerRunning       = "用时",
        TimerPaused        = "已暂停",
        TimerCompleted     = "已完成！",
        BtnReset           = "重置",
        ResetTooltipTitle  = "重置地下城记录",
        ResetTooltipSub    = "将本次地下城的计时器、已击败首领、金币、经验值和拾取列表重置为 0。",
        TimerTooltipTitle  = "地下城计时器",
        TimerTooltipSub    = "|cffffd100左键:|r 暂停 / 继续计时\n|cffffd100右键:|r 重置记录",
        BossesHeader       = "首领: |cff40ff40%d|r / |cffffd100%d|r 已击败  |cff9a9a9a(剩余 %d)|r",
        BossStatusDone     = "|cff40ff40已击败|r",
        BossStatusLeft     = "|cffffd100未击败|r",
        BossRareTag        = "稀有精英",
        LevelLabel         = "等级",
        BossClickHint      = "|cffffd100左键:|r 在手册中查看首领掉落\n|cffffd100右键:|r 切换已击败 / 未击败",
        StatRawGold        = "拾取金币",
        StatXP             = "获得经验",
        StatLootValue      = "战利品价值 (商人)",
        StatKillsDeaths    = "击杀 / 死亡",
        StatLootShort      = "战利品",
        StatKillsShort     = "击杀",
        StatDeathsShort    = "死亡",
        PerHourSuffix      = "/小时",
        MaxLevelText       = "等级 %d (满级)",
        LootHeader         = "已拾取物品 (%d)",
        FilterAll          = "全部",
        FilterWhitePlus    = "普通+",
        FilterGreenPlus    = "普通+",
        EmptyLoot          = "本次地下城尚未拾取任何物品。",
        LootRowHint        = "|cffffd100Shift-左键:|r 发送链接到聊天框",
        MinimizeTooltip    = "最小化 / 展开追踪器",
        CloseTooltip       = "隐藏追踪器（下次进入副本或点击手册右上角追踪器按钮时重新打开）",
        ScaleTooltipTitle  = "缩放追踪器窗口",
        ScaleTooltipCur    = "当前缩放: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100拖拽 / 滚轮:|r 调整大小 (60% – 160%)\n|cffffd100右键:|r 重置为 100%",
        ToolbarBtnLabel    = "追踪器",
        ToolbarBtnTooltip  = "打开或关闭实时地下城追踪器窗口。",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r 地下城追踪器已重置。",
    },
    ["zhTW"] = {
        WindowTitle        = "地城追蹤器",
        PreviewBadge       = " (預覽)",
        TimerRunning       = "用時",
        TimerPaused        = "已暫停",
        TimerCompleted     = "已完成！",
        BtnReset           = "重置",
        ResetTooltipTitle  = "重置地城紀錄",
        ResetTooltipSub    = "將本次地城的計時器、已擊敗首領、金幣、經驗值和拾取清單重置為 0。",
        TimerTooltipTitle  = "地城計時器",
        TimerTooltipSub    = "|cffffd100左鍵:|r 暫停 / 繼續計時\n|cffffd100右鍵:|r 重置紀錄",
        BossesHeader       = "首領: |cff40ff40%d|r / |cffffd100%d|r 已擊敗  |cff9a9a9a(剩餘 %d)|r",
        BossStatusDone     = "|cff40ff40已擊敗|r",
        BossStatusLeft     = "|cffffd100未擊敗|r",
        BossRareTag        = "稀有精英",
        LevelLabel         = "等級",
        BossClickHint      = "|cffffd100左鍵:|r 在手冊中查看首領掉落\n|cffffd100右鍵:|r 切換已擊敗 / 未擊敗",
        StatRawGold        = "拾取金幣",
        StatXP             = "獲得經驗",
        StatLootValue      = "戰利品價值 (商人)",
        StatKillsDeaths    = "擊殺 / 死亡",
        StatLootShort      = "戰利品",
        StatKillsShort     = "擊殺",
        StatDeathsShort    = "死亡",
        PerHourSuffix      = "/小時",
        MaxLevelText       = "等級 %d (滿級)",
        LootHeader         = "已拾取物品 (%d)",
        FilterAll          = "全部",
        FilterWhitePlus    = "普通+",
        FilterGreenPlus    = "普通+",
        EmptyLoot          = "本次地城尚未拾取任何物品。",
        LootRowHint        = "|cffffd100Shift-左鍵:|r 發送連結到聊天框",
        MinimizeTooltip    = "最小化 / 展開追蹤器",
        CloseTooltip       = "隱藏追蹤器（下次進入副本或點擊手冊右上角追蹤器按鈕時重新開啟）",
        ScaleTooltipTitle  = "縮放追蹤器視窗",
        ScaleTooltipCur    = "目前縮放: |cffffffff%d%%|r",
        ScaleTooltipSub    = "|cffffd100拖曳 / 滾輪:|r 調整大小 (60% – 160%)\n|cffffd100右鍵:|r 重置為 100%",
        ToolbarBtnLabel    = "追蹤器",
        ToolbarBtnTooltip  = "開啟或關閉即時地城追蹤器視窗。",
        ResetChatMsg       = "|cff00ccff[AtlasLoot Prettier]|r 地城追蹤器已重置。",
    },
}

for locKey, tbl in pairs(TRACKER_LOCALES) do
    if locKey ~= "enUS" then
        setmetatable(tbl, { __index = TRACKER_LOCALES["enUS"] })
    end
end

local function GetL()
    local loc = GetTrackerLocaleCode()
    return TRACKER_LOCALES[loc] or TRACKER_LOCALES["enUS"]
end

-- =========================================================================
-- 1. Instance Map IDs, Multi-Wing Definitions & Encounter IDs
-- =========================================================================
local INSTANCE_MAP_TO_KEY = {
    -- Classic Dungeons
    [389]  = "Ragefire",
    [43]   = "WailingCaverns",
    [36]   = "TheDeadmines",
    [33]   = "ShadowfangKeep",
    [48]   = "BlackfathomDeeps",
    [34]   = "TheStockade",
    [90]   = "Gnomeregan",
    [47]   = "RazorfenKraul",
    [129]  = "RazorfenDowns",
    [70]   = "Uldaman",
    [209]  = "Zul'Farrak",
    [349]  = "Maraudon",
    [109]  = "TheTempleOfAtal'Hakkar",
    [230]  = "BlackrockDepths",
    [289]  = "Scholomance",
    [329]  = "Stratholme",
    -- Classic Raids
    [409]  = "MoltenCore",
    [249]  = "Onyxia",
    [309]  = "Zul'Gurub",
    [469]  = "BlackwingLair",
    [509]  = "TheRuinsofAhnQiraj",
    [531]  = "TheTempleofAhnQiraj",
    [533]  = "Naxxramas",
}

-- Language-independent alias patterns (normalized: lowercase, no spaces/punctuation)
-- for OctoWoW custom dungeons/raids whose instanceMapID may not be hardcoded yet or
-- whose server/client zone names differ between locales (les noms propres au serveur restent en anglais).
local INSTANCE_NAME_ALIASES = {
    { key = "KarazhanCrypt",         patterns = { "karazhancrypt" } },
    { key = "LowerKarazhanHalls",    patterns = { "lowerkarazhan" } },
    { key = "TowerOfKarazhan",       patterns = { "upperkarazhan", "towerofkarazhan", "karazhan" } },
    { key = "FrostmaneHollow",       patterns = { "frostmanehollow" } },
    { key = "WindhornCanyon",        patterns = { "windhorncanyon", "windhorn" } },
    { key = "DragonmawRetreat",      patterns = { "dragonmawretreat" } },
    { key = "CrescentGrove",         patterns = { "crescentgrove" } },
    { key = "StormwroughtRuins",     patterns = { "stormwrought" } },
    { key = "GilneasCity",           patterns = { "gilneascity", "gilneas" } },
    { key = "HateforgeQuarry",       patterns = { "hateforge" } },
    { key = "TheBlackMorass",        patterns = { "blackmorass" } },
    { key = "StormwindVault",        patterns = { "stormwindvault" } },
    { key = "EmeraldSanctum",        patterns = { "emeraldsanctum" } },
}

local MULTI_WING_GROUPS = {
    [189] = {
        defaultKey = "ScarletMonasteryGraveyard",
        wings = {
            { key = "ScarletMonasteryGraveyard", shortDE = "FH",   shortEN = "GY" },
            { key = "ScarletMonasteryLibrary",   shortDE = "Bib",  shortEN = "Lib" },
            { key = "ScarletMonasteryArmory",    shortDE = "WK",   shortEN = "Arm" },
            { key = "ScarletMonasteryCathedral", shortDE = "Kath", shortEN = "Cath" },
        },
    },
    [429] = {
        defaultKey = "DireMaulEast",
        wings = {
            { key = "DireMaulEast",  shortDE = "Ost",  shortEN = "East" },
            { key = "DireMaulWest",  shortDE = "West", shortEN = "West" },
            { key = "DireMaulNorth", shortDE = "Nord", shortEN = "North" },
        },
    },
    [229] = {
        defaultKey = "LowerBlackrockSpire",
        wings = {
            { key = "LowerBlackrockSpire", shortDE = "LBRS", shortEN = "LBRS" },
            { key = "UpperBlackrockSpire", shortDE = "UBRS", shortEN = "UBRS" },
        },
    },
}

-- Trash NPC IDs that uniquely identify a wing inside multi-wing instances (189, 429, 229)
local WING_SIGNATURE_NPCS = {
    -- Scarlet Monastery: Graveyard
    [4283] = "ScarletMonasteryGraveyard", [4293] = "ScarletMonasteryGraveyard", [4306] = "ScarletMonasteryGraveyard",
    [4308] = "ScarletMonasteryGraveyard", [6426] = "ScarletMonasteryGraveyard", [6427] = "ScarletMonasteryGraveyard",
    -- Scarlet Monastery: Library
    [4287] = "ScarletMonasteryLibrary",   [4288] = "ScarletMonasteryLibrary",   [4291] = "ScarletMonasteryLibrary",
    [4296] = "ScarletMonasteryLibrary",   [4304] = "ScarletMonasteryLibrary",
    -- Scarlet Monastery: Armory
    [4286] = "ScarletMonasteryArmory",    [4289] = "ScarletMonasteryArmory",    [4290] = "ScarletMonasteryArmory",
    [4292] = "ScarletMonasteryArmory",    [4297] = "ScarletMonasteryArmory",
    -- Scarlet Monastery: Cathedral
    [4294] = "ScarletMonasteryCathedral", [4300] = "ScarletMonasteryCathedral", [4301] = "ScarletMonasteryCathedral",
    [4302] = "ScarletMonasteryCathedral", [4303] = "ScarletMonasteryCathedral",
    -- Dire Maul: East
    [13022] = "DireMaulEast", [13276] = "DireMaulEast", [11461] = "DireMaulEast", [11462] = "DireMaulEast",
    [11464] = "DireMaulEast", [11465] = "DireMaulEast", [11451] = "DireMaulEast", [11452] = "DireMaulEast",
    -- Dire Maul: West
    [11458] = "DireMaulWest", [11459] = "DireMaulWest", [11469] = "DireMaulWest", [11470] = "DireMaulWest",
    [11480] = "DireMaulWest", [11483] = "DireMaulWest", [11484] = "DireMaulWest",
    -- Dire Maul: North
    [11441] = "DireMaulNorth", [11444] = "DireMaulNorth", [11445] = "DireMaulNorth", [11448] = "DireMaulNorth",
    [11450] = "DireMaulNorth", [13036] = "DireMaulNorth",
    -- LBRS / UBRS
    [9197] = "LowerBlackrockSpire", [9198] = "LowerBlackrockSpire", [9199] = "LowerBlackrockSpire",
    [9239] = "LowerBlackrockSpire", [9240] = "LowerBlackrockSpire", [9259] = "LowerBlackrockSpire",
    [9096] = "UpperBlackrockSpire", [9818] = "UpperBlackrockSpire", [9819] = "UpperBlackrockSpire",
}

-- Direct EncounterID -> { dataID, englishBossName } mapping for language-independent ENCOUNTER_END detection
local ENCOUNTER_ID_MAP = {
    -- Blackfathom Deeps
    [219]  = { "BlackfathomDeeps", "Ghamoo-ra" },       [2761] = { "BlackfathomDeeps", "Ghamoo-ra" },       [2916] = { "BlackfathomDeeps", "Ghamoo-ra" },
    [220]  = { "BlackfathomDeeps", "Lady Sarevess" },   [2762] = { "BlackfathomDeeps", "Lady Sarevess" },   [2915] = { "BlackfathomDeeps", "Lady Sarevess" },
    [221]  = { "BlackfathomDeeps", "Gelihast" },        [2763] = { "BlackfathomDeeps", "Gelihast" },        [2914] = { "BlackfathomDeeps", "Gelihast" },
    [222]  = { "BlackfathomDeeps", "Lorgus Jett" },
    [224]  = { "BlackfathomDeeps", "Old Serra'kis" },   [2765] = { "BlackfathomDeeps", "Old Serra'kis" },   [2912] = { "BlackfathomDeeps", "Old Serra'kis" },
    [225]  = { "BlackfathomDeeps", "Twilight Lord Kelris" }, [2766] = { "BlackfathomDeeps", "Twilight Lord Kelris" }, [2911] = { "BlackfathomDeeps", "Twilight Lord Kelris" },
    [226]  = { "BlackfathomDeeps", "Aku'mai" },         [2767] = { "BlackfathomDeeps", "Aku'mai" },         [2910] = { "BlackfathomDeeps", "Aku'mai" },
    -- Blackrock Depths
    [227]  = { "BlackrockDepths", "High Interrogator Gerstahn" },
    [228]  = { "BlackrockDepths", "Lord Roccor" },
    [229]  = { "BlackrockDepths", "Houndmaster Grebmar" },
    [231]  = { "BlackrockDepths", "Pyromancer Loregrain" },
    [232]  = { "BlackrockDepths", "Lord Incendius" },
    [233]  = { "BlackrockDepths", "Warder Stilgiss" },
    [234]  = { "BlackrockDepths", "Fineous Darkvire" },
    [235]  = { "BlackrockDepths", "Bael'Gar" },
    [236]  = { "BlackrockDepths", "General Angerforge" },
    [237]  = { "BlackrockDepths", "Golem Lord Argelmach" },
    [238]  = { "BlackrockDepths", "Hurley Blackbreath" },
    [239]  = { "BlackrockDepths", "Phalanx" },
    [240]  = { "BlackrockDepths", "Ribbly Screwspigot" },
    [241]  = { "BlackrockDepths", "Plugger Spazzring" },
    [242]  = { "BlackrockDepths", "Ambassador Flamelash" },
    [243]  = { "BlackrockDepths", "The Seven" },
    [244]  = { "BlackrockDepths", "Magmus" },
    [245]  = { "BlackrockDepths", "Emperor Dagran Thaurissan" },
    -- Dire Maul
    [343]  = { "DireMaulEast",  "Zevrim Thornhoof" },
    [344]  = { "DireMaulEast",  "Hydrospawn" },
    [345]  = { "DireMaulEast",  "Lethtendris" },
    [346]  = { "DireMaulEast",  "Alzzin the Wildshaper" },
    [347]  = { "DireMaulWest",  "Illyanna Ravenoak" },
    [348]  = { "DireMaulWest",  "Magister Kalendris" },
    [349]  = { "DireMaulWest",  "Immol'thar" },
    [350]  = { "DireMaulWest",  "Tendris Warpwood" },
    [361]  = { "DireMaulWest",  "Prince Tortheldrin" },
    [362]  = { "DireMaulNorth", "Guard Mol'dar" },
    [363]  = { "DireMaulNorth", "Stomper Kreeg" },
    [364]  = { "DireMaulNorth", "Guard Fengus" },
    [365]  = { "DireMaulNorth", "Guard Slip'kik" },
    [366]  = { "DireMaulNorth", "Captain Kromcrush" },
    [367]  = { "DireMaulNorth", "Cho'Rush the Observer" },
    [368]  = { "DireMaulNorth", "King Gordok" },
    -- Gnomeregan
    [378]  = { "Gnomeregan", "Viscous Fallout" },
    [379]  = { "Gnomeregan", "Grubbis" },
    [380]  = { "Gnomeregan", "Electrocutioner 6000" },
    [381]  = { "Gnomeregan", "Crowd Pummeler 9-60" },
    [382]  = { "Gnomeregan", "Mekgineer Thermaplugg" },
    -- LBRS / UBRS
    [267]  = { "LowerBlackrockSpire", "Highlord Omokk" },
    [268]  = { "LowerBlackrockSpire", "Shadow Hunter Vosh'gajin" },
    [269]  = { "LowerBlackrockSpire", "War Master Voone" },
    [270]  = { "LowerBlackrockSpire", "Mother Smolderweb" },
    [271]  = { "LowerBlackrockSpire", "Urok Doomhowl" },
    [272]  = { "LowerBlackrockSpire", "Quartermaster Zigris" },
    [273]  = { "LowerBlackrockSpire", "Gizrul the Slavener" },
    [274]  = { "LowerBlackrockSpire", "Halycon" },
    [275]  = { "LowerBlackrockSpire", "Overlord Wyrmthalak" },
    [276]  = { "UpperBlackrockSpire", "Pyroguard Emberseer" }, [3062] = { "UpperBlackrockSpire", "Pyroguard Emberseer" },
    [277]  = { "UpperBlackrockSpire", "Solakar Flamewreath" },
    [278]  = { "UpperBlackrockSpire", "Warchief Rend Blackhand" }, [3063] = { "UpperBlackrockSpire", "Warchief Rend Blackhand" },
    [279]  = { "UpperBlackrockSpire", "The Beast" },           [3068] = { "UpperBlackrockSpire", "The Beast" },
    [280]  = { "UpperBlackrockSpire", "General Drakkisath" },  [3069] = { "UpperBlackrockSpire", "General Drakkisath" },
    [3070] = { "UpperBlackrockSpire", "Lord Valthalak" },
    -- Maraudon
    [422]  = { "Maraudon", "Noxxion" },
    [423]  = { "Maraudon", "Razorlash" },
    [424]  = { "Maraudon", "Lord Vyletongue" },
    [425]  = { "Maraudon", "Celebras the Cursed" },
    [426]  = { "Maraudon", "Landslide" },
    [427]  = { "Maraudon", "Tinkerer Gizlock" },
    [428]  = { "Maraudon", "Rotgrip" },
    [429]  = { "Maraudon", "Princess Theradras" },
    -- Ragefire
    [430]  = { "Ragefire", "Oggleflint" },             [2732] = { "Ragefire", "Oggleflint" },
    [431]  = { "Ragefire", "Taragaman the Hungerer" }, [2733] = { "Ragefire", "Taragaman the Hungerer" },
    [432]  = { "Ragefire", "Jergosh the Invoker" },    [2734] = { "Ragefire", "Jergosh the Invoker" },
    [433]  = { "Ragefire", "Bazzalan" },               [2735] = { "Ragefire", "Bazzalan" },
    -- Razorfen Downs
    [434]  = { "RazorfenDowns", "Tuten'kash" },              [2780] = { "RazorfenDowns", "Tuten'kash" },
    [435]  = { "RazorfenDowns", "Mordresh Fire Eye" },       [2782] = { "RazorfenDowns", "Mordresh Fire Eye" },
    [436]  = { "RazorfenDowns", "Glutton" },                 [2784] = { "RazorfenDowns", "Glutton" },
    [437]  = { "RazorfenDowns", "Amnennar the Coldbringer" },[2785] = { "RazorfenDowns", "Amnennar the Coldbringer" },
    [2781] = { "RazorfenDowns", "Plaguemaw the Rotting" },
    [2783] = { "RazorfenDowns", "Ragglesnout" },
    -- Razorfen Kraul
    [2773] = { "RazorfenKraul", "Roogug" },
    [439]  = { "RazorfenKraul", "Aggem Thorncurse" },        [2774] = { "RazorfenKraul", "Aggem Thorncurse" },
    [440]  = { "RazorfenKraul", "Death Speaker Jargba" },    [2775] = { "RazorfenKraul", "Death Speaker Jargba" },
    [441]  = { "RazorfenKraul", "Overlord Ramtusk" },        [2776] = { "RazorfenKraul", "Overlord Ramtusk" },
    [883]  = { "RazorfenKraul", "Agathelos the Raging" },    [2777] = { "RazorfenKraul", "Agathelos the Raging" },
    [443]  = { "RazorfenKraul", "Charlga Razorflank" },      [2778] = { "RazorfenKraul", "Charlga Razorflank" },
    -- Scarlet Monastery
    [444]  = { "ScarletMonasteryGraveyard", "Interrogator Vishas" },
    [445]  = { "ScarletMonasteryGraveyard", "Bloodmage Thalnos" },
    [446]  = { "ScarletMonasteryLibrary",   "Houndmaster Loksey" },
    [447]  = { "ScarletMonasteryLibrary",   "Arcanist Doan" },
    [448]  = { "ScarletMonasteryArmory",    "Herod" },
    [449]  = { "ScarletMonasteryCathedral", "High Inquisitor Fairbanks" },
    [450]  = { "ScarletMonasteryCathedral", "High Inquisitor Whitemane" },
    -- Shadowfang Keep
    [464]  = { "ShadowfangKeep", "Rethilgore" },            [2748] = { "ShadowfangKeep", "Rethilgore" },
    [465]  = { "ShadowfangKeep", "Razorclaw the Butcher" }, [2749] = { "ShadowfangKeep", "Razorclaw the Butcher" },
    [466]  = { "ShadowfangKeep", "Baron Silverlaine" },     [2750] = { "ShadowfangKeep", "Baron Silverlaine" },
    [467]  = { "ShadowfangKeep", "Commander Springvale" },  [2751] = { "ShadowfangKeep", "Commander Springvale" },
    [468]  = { "ShadowfangKeep", "Odo the Blindwatcher" },  [2752] = { "ShadowfangKeep", "Odo the Blindwatcher" },
    [469]  = { "ShadowfangKeep", "Fenrus the Devourer" },   [2753] = { "ShadowfangKeep", "Fenrus the Devourer" },
    [470]  = { "ShadowfangKeep", "Wolf Master Nandos" },    [2754] = { "ShadowfangKeep", "Wolf Master Nandos" },
    [471]  = { "ShadowfangKeep", "Archmage Arugal" },       [2755] = { "ShadowfangKeep", "Archmage Arugal" },
    -- Stratholme
    [472]  = { "Stratholme", "The Unforgiven" },
    [473]  = { "Stratholme", "Hearthsinger Forresten" },
    [474]  = { "Stratholme", "Timmy the Cruel" },
    [475]  = { "Stratholme", "Cannon Master Willey" },
    [476]  = { "Stratholme", "Malor the Zealous" },
    [477]  = { "Stratholme", "Archivist Galford" },
    [478]  = { "Stratholme", "Balnazzar" },
    [2798] = { "Stratholme", "Postmaster Malown" },
    [479]  = { "Stratholme", "Baroness Anastari" },
    [480]  = { "Stratholme", "Nerub'enkan" },
    [481]  = { "Stratholme", "Maleki the Pallid" },
    [482]  = { "Stratholme", "Magistrate Barthilas" },
    [483]  = { "Stratholme", "Ramstein the Gorger" },
    [484]  = { "Stratholme", "Baron Rivendare" },
    -- Sunken Temple
    [486]  = { "TheTempleOfAtal'Hakkar", "Dreamscythe" },
    [487]  = { "TheTempleOfAtal'Hakkar", "Weaver" },
    [488]  = { "TheTempleOfAtal'Hakkar", "Jammal'an the Prophet" },
    [490]  = { "TheTempleOfAtal'Hakkar", "Morphaz" },
    [491]  = { "TheTempleOfAtal'Hakkar", "Hazzas" },
    [492]  = { "TheTempleOfAtal'Hakkar", "Avatar of Hakkar" },
    [493]  = { "TheTempleOfAtal'Hakkar", "Shade of Eranikus" },
    -- The Deadmines
    [161]  = { "TheDeadmines", "Rhahk'Zor" },        [2741] = { "TheDeadmines", "Rhahk'Zor" },
    [162]  = { "TheDeadmines", "Sneed" },            [2742] = { "TheDeadmines", "Sneed" },
    [163]  = { "TheDeadmines", "Gilnid" },           [2743] = { "TheDeadmines", "Gilnid" },
    [164]  = { "TheDeadmines", "Mr. Smite" },        [2745] = { "TheDeadmines", "Mr. Smite" },
    [165]  = { "TheDeadmines", "Cookie" },           [2746] = { "TheDeadmines", "Cookie" },
    [166]  = { "TheDeadmines", "Captain Greenskin" },[2744] = { "TheDeadmines", "Captain Greenskin" },
    [167]  = { "TheDeadmines", "Edwin VanCleef" },   [2747] = { "TheDeadmines", "Edwin VanCleef" },
    -- The Stockade
    [2756] = { "TheStockade", "Targorr the Dread" },
    [2757] = { "TheStockade", "Kam Deepfury" },
    [2758] = { "TheStockade", "Hamhock" },
    [2759] = { "TheStockade", "Dextren Ward" },
    [2760] = { "TheStockade", "Bazil Thredd" },
    -- Uldaman
    [547]  = { "Uldaman", "Revelosh" },
    [548]  = { "Uldaman", "The Lost Dwarves" },
    [549]  = { "Uldaman", "Ironaya" },
    [551]  = { "Uldaman", "Ancient Stone Keeper" },
    [552]  = { "Uldaman", "Galgann Firehammer" },
    [553]  = { "Uldaman", "Grimlok" },
    [554]  = { "Uldaman", "Archaedas" },
    -- Wailing Caverns
    [585]  = { "WailingCaverns", "Lady Anacondra" },
    [586]  = { "WailingCaverns", "Lord Cobrahn" },
    [587]  = { "WailingCaverns", "Kresh" },
    [588]  = { "WailingCaverns", "Lord Pythas" },
    [589]  = { "WailingCaverns", "Skum" },
    [590]  = { "WailingCaverns", "Lord Serpentis" },
    [591]  = { "WailingCaverns", "Verdan the Everliving" },
    [592]  = { "WailingCaverns", "Mutanus the Devourer" },
    -- Zul'Farrak
    [593]  = { "Zul'Farrak", "Hydromancer Velratha" },
    [594]  = { "Zul'Farrak", "Gahz'rilla" },
    [595]  = { "Zul'Farrak", "Antu'sul" },
    [596]  = { "Zul'Farrak", "Theka the Martyr" },
    [597]  = { "Zul'Farrak", "Witch Doctor Zum'rah" },
    [598]  = { "Zul'Farrak", "Nekrum Gutchewer" },
    [599]  = { "Zul'Farrak", "Shadowpriest Sezz'ziz" },
    [600]  = { "Zul'Farrak", "Chief Ukorz Sandscalp" },
}

local QUALITY_HEX = {
    [0] = "ff9d9d9d",
    [1] = "ffffffff",
    [2] = "ff1eff00",
    [3] = "ff0070dd",
    [4] = "ffa335ee",
    [5] = "ffff8000",
}

local function PlainValue(v)
    if v == nil then return nil end
    if type(_G.issecretvalue) == "function" then
        local okS, isSec = pcall(_G.issecretvalue, v)
        if okS and isSec then return nil end
    end
    local okEq = pcall(function() return v == v end)
    if not okEq then return nil end
    return v
end

local function SafeGetItemInfo(item)
    item = PlainValue(item)
    if not item then return nil end
    local fn = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
    if type(fn) == "function" then
        local ok, a, b, c, d, e, f, g, h, i, j, k = pcall(fn, item)
        if ok then
            return a, b, c, d, e, f, g, h, i, j, k
        end
    end
    return nil
end

local function AnchorTooltipOutsideFrame(ownerRow, containerFrame, preferredSide)
    local target = containerFrame or ownerRow
    local tScale = (target and target.GetEffectiveScale and target:GetEffectiveScale()) or 1
    local uScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1
    local screenW = (GetScreenWidth and GetScreenWidth() or 1280) * uScale
    local leftPx = ((target and target.GetLeft and target:GetLeft()) or 0) * tScale
    local rightPx = ((target and target.GetRight and target:GetRight()) or 0) * tScale
    local spaceLeft = leftPx
    local spaceRight = screenW - rightPx

    local openRight
    if preferredSide == "RIGHT" and spaceRight >= 240 then
        openRight = true
    elseif preferredSide == "LEFT" and spaceLeft >= 240 then
        openRight = false
    else
        openRight = (spaceRight >= spaceLeft)
    end

    GameTooltip:SetOwner(ownerRow, "ANCHOR_NONE")
    GameTooltip:ClearAllPoints()
    if openRight then
        GameTooltip:SetPoint("TOPLEFT", target, "TOPRIGHT", 6, 0)
    else
        GameTooltip:SetPoint("TOPRIGHT", target, "TOPLEFT", -6, 0)
    end
end

local function SortLootEntries(list)
    if type(list) ~= "table" or #list <= 1 then return end
    for _, entry in ipairs(list) do
        if entry and entry.id then
            local liveName, liveLink, liveQual, _, _, _, _, _, _, liveTex, livePrice = SafeGetItemInfo(entry.id)
            if liveName then entry.name = liveName end
            if liveLink then entry.link = liveLink end
            if liveQual ~= nil then entry.quality = liveQual end
            if liveTex then entry.icon = liveTex end
            if livePrice and livePrice > 0 then entry.unitPrice = livePrice end
        end
    end
    table.sort(list, function(a, b)
        local valA = (tonumber(a.unitPrice) or 0) * (tonumber(a.count) or 1)
        local valB = (tonumber(b.unitPrice) or 0) * (tonumber(b.count) or 1)
        if valA ~= valB then
            return valA > valB
        end
        local qualA = (a.quality ~= nil) and tonumber(a.quality) or 1
        local qualB = (b.quality ~= nil) and tonumber(b.quality) or 1
        if qualA ~= qualB then
            return qualA > qualB
        end
        local nameA = tostring(a.name or ""):lower()
        local nameB = tostring(b.name or ""):lower()
        if nameA ~= nameB then
            return nameA < nameB
        end
        return (tonumber(a.id) or 0) < (tonumber(b.id) or 0)
    end)
end

local function NormalizeName(s)
    s = PlainValue(s)
    if type(s) ~= "string" or s == "" then return "" end
    local w = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "")
    w = w:lower():gsub("[%s%p]+", "")
    return w
end

local function FormatDuration(seconds)
    seconds = math.max(0, math.floor(tonumber(seconds) or 0))
    local hrs = math.floor(seconds / 3600)
    local mins = math.floor((seconds % 3600) / 60)
    local secs = seconds % 60
    if hrs > 0 then
        return string.format("%d:%02d:%02d", hrs, mins, secs)
    end
    return string.format("%02d:%02d", mins, secs)
end

local function FormatMoneyCompact(copper)
    copper = math.floor(tonumber(copper) or 0)
    if copper <= 0 then
        return "|cffffffff0|r|TInterface\\MoneyFrame\\UI-CopperIcon:11:11:1:0|t"
    end
    local g = math.floor(copper / 10000)
    local sv = math.floor((copper % 10000) / 100)
    local c = copper % 100
    local parts = {}
    if g > 0 then
        parts[#parts + 1] = string.format("|cffffd700%d|r|TInterface\\MoneyFrame\\UI-GoldIcon:11:11:1:0|t", g)
    end
    if sv > 0 or g > 0 then
        parts[#parts + 1] = string.format("|cffdcdce6%d|r|TInterface\\MoneyFrame\\UI-SilverIcon:11:11:1:0|t", sv)
    end
    parts[#parts + 1] = string.format("|cffeda55f%d|r|TInterface\\MoneyFrame\\UI-CopperIcon:11:11:1:0|t", c)
    return table.concat(parts, " ")
end

local function FormatNumberThousands(n)
    n = math.floor(tonumber(n) or 0)
    local s = tostring(n)
    local sep = IsGermanLocale() and "." or ","
    while true do
        local k
        s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1" .. sep .. "%2")
        if k == 0 then break end
    end
    return s
end

local function FormatTimestamp(ts)
    ts = tonumber(ts)
    if not ts or ts <= 0 then return "—" end
    if date then
        local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
        local fmt
        if loc == "deDE" or loc == "ruRU" then
            fmt = "%d.%m.%Y %H:%M"
        elseif loc == "frFR" or loc == "esES" or loc == "esMX" or loc == "itIT" or loc == "ptBR" or loc == "enGB" then
            fmt = "%d/%m/%Y %H:%M"
        elseif loc == "enUS" then
            fmt = "%m/%d/%Y %I:%M %p"
        else
            fmt = "%Y-%m-%d %H:%M"
        end
        local ok, s = pcall(date, fmt, ts)
        if ok and type(s) == "string" and s ~= "" then
            return s
        end
    end
    return tostring(ts)
end

local function CopySimpleTable(tbl)
    if type(tbl) ~= "table" then return {} end
    local out = {}
    for k, v in pairs(tbl) do
        if type(v) == "table" then
            local sub = {}
            for sk, sv in pairs(v) do sub[sk] = sv end
            out[k] = sub
        else
            out[k] = v
        end
    end
    return out
end

-- =========================================================================
-- 2. Database & Run State Management
-- =========================================================================
local function EnsureDB()
    _G.AtlasLoot_Prettier_StandaloneDB = _G.AtlasLoot_Prettier_StandaloneDB or {}
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    db.dungeonTrackerPos = db.dungeonTrackerPos or { point = "TOPLEFT", relPoint = "TOPLEFT", x = 22, y = -165 }
    if type(db.dungeonTrackerScale) ~= "number" or db.dungeonTrackerScale < 0.60 or db.dungeonTrackerScale > 1.60 then
        db.dungeonTrackerScale = 1.0
    end
    if db.autoOpenDungeonTracker == nil then
        db.autoOpenDungeonTracker = true
    end
    if type(db.dungeonRunHistory) ~= "table" then
        db.dungeonRunHistory = {}
    end
    db.dungeonStatsPos = db.dungeonStatsPos or { point = "CENTER", relPoint = "CENTER", x = 0, y = 0 }
    if type(db.dungeonStatsScale) ~= "number" or db.dungeonStatsScale < 0.60 or db.dungeonStatsScale > 1.60 then
        db.dungeonStatsScale = 1.0
    end
    if type(db.learnedInstanceMapIDs) ~= "table" then
        db.learnedInstanceMapIDs = {}
    end
    return db
end

local runSeqCounter = 0
local function GenerateRunID(now, dataID)
    runSeqCounter = runSeqCounter + 1
    local rnd = math.random and math.random(100, 999) or runSeqCounter
    return string.format("%d_%d_%s", tonumber(now) or 0, rnd, tostring(dataID or "Run"))
end

local function CreateFreshRun(dataID, instMapID, isPreview)
    local now = (GetServerTime and GetServerTime()) or time()
    local curMoney = (GetMoney and tonumber(PlainValue(GetMoney()))) or 0
    return {
        id           = GenerateRunID(now, dataID),
        dataID       = dataID,
        instMapID    = instMapID,
        isPreview    = isPreview and true or false,
        startedAt    = now,
        lastActiveAt = now,
        elapsed      = 0,
        isPaused     = false,
        completed    = false,
        startMoney   = curMoney,
        rawGold      = 0,
        xpGained     = 0,
        kills        = 0,
        deaths       = 0,
        bagRecoveredV4 = true,
        bossKills    = {}, -- ["dataID:bossIndex"] = elapsedSecondsWhenKilled
        lootedItems  = {}, -- array of { id, link, name, icon, quality, count, unitPrice, time }
    }
end

function DungeonTracker:HasRunActivity(run)
    if not run then return false end
    if (run.rawGold or 0) > 0 or (run.xpGained or 0) > 0 or (run.kills or 0) > 0 or (run.deaths or 0) > 0 then
        return true
    end
    if run.lootedItems and #run.lootedItems > 0 then
        return true
    end
    if run.bossKills and next(run.bossKills) ~= nil then
        return true
    end
    return false
end

function DungeonTracker:SyncActiveRunToHistory(forceInclude)
    local db = EnsureDB()
    local run = db.activeDungeonRun
    if not run or not run.dataID then return end
    if run.suppressedInHistory and not forceInclude then return end

    if not run.id then
        run.id = GenerateRunID(run.startedAt or ((GetServerTime and GetServerTime()) or time()), run.dataID)
    end

    local isIn = self:ResolveCurrentInstance()
    local shouldRecord = forceInclude or isIn or (not run.isPreview) or self:HasRunActivity(run)
    if not shouldRecord then return end

    local hist = db.dungeonRunHistory
    local targetEntry = nil
    for _, entry in ipairs(hist) do
        if entry.id == run.id then
            targetEntry = entry
            break
        end
    end

    if not targetEntry then
        targetEntry = { id = run.id }
        table.insert(hist, 1, targetEntry)
        -- Cap history at 200 runs
        while #hist > 200 do
            table.remove(hist)
        end
    end

    if run.startMoney == nil then
        local curM = (GetMoney and tonumber(PlainValue(GetMoney()))) or 0
        run.startMoney = math.max(0, curM - (run.rawGold or 0))
    end

    targetEntry.dataID        = run.dataID
    targetEntry.instMapID     = run.instMapID
    targetEntry.isFarmSession = run.isFarmSession and true or nil
    targetEntry.sessionName   = run.sessionName
    targetEntry.startedAt     = run.startedAt or ((GetServerTime and GetServerTime()) or time())
    targetEntry.lastActiveAt = run.lastActiveAt or targetEntry.startedAt
    targetEntry.elapsed      = math.floor(run.elapsed or 0)
    targetEntry.completed    = run.completed and true or false
    targetEntry.startMoney   = run.startMoney or 0
    targetEntry.rawGold      = run.rawGold or 0
    targetEntry.xpGained     = run.xpGained or 0
    targetEntry.kills        = run.kills or 0
    targetEntry.deaths       = run.deaths or 0
    targetEntry.bossKills    = CopySimpleTable(run.bossKills)
    targetEntry.lootedItems  = CopySimpleTable(run.lootedItems)

    if self.statsFrame and self.statsFrame:IsShown() and self.RefreshStatsUI then
        self:RefreshStatsUI()
    end
end

function DungeonTracker:DeleteHistoryRun(runID)
    if not runID then return end
    local db = EnsureDB()
    local hist = db.dungeonRunHistory or {}
    for i = #hist, 1, -1 do
        if hist[i].id == runID then
            table.remove(hist, i)
        end
    end
    if db.activeDungeonRun and db.activeDungeonRun.id == runID then
        db.activeDungeonRun.suppressedInHistory = true
    end
    if self.statsSelectedRunID == runID then
        self.statsSelectedRunID = hist[1] and hist[1].id or nil
    end
    if self.statsFrame and self.statsFrame:IsShown() and self.RefreshStatsUI then
        self:RefreshStatsUI()
    end
end

function DungeonTracker:ClearAllHistoryRuns()
    local db = EnsureDB()
    db.dungeonRunHistory = {}
    if db.activeDungeonRun then
        db.activeDungeonRun.suppressedInHistory = true
    end
    self.statsSelectedRunID = nil
    if self.statsFrame and self.statsFrame:IsShown() and self.RefreshStatsUI then
        self:RefreshStatsUI()
    end
end

function DungeonTracker:GetActiveRun()
    local db = EnsureDB()
    return db.activeDungeonRun
end

function DungeonTracker:CanTrackLiveStats()
    local run = self:GetActiveRun()
    if run and run.isFarmSession and not run.completed then
        if run.isPaused then return false, nil end
        return true, run, "__FARM_SESSION__", nil
    end
    local isIn, dataID, instMapID = self:ResolveCurrentInstance()
    if not isIn or not dataID then return false, nil end
    if not run or run.isPreview or run.isPaused then return false, nil end
    if not (self.frame and self.frame:IsShown()) and EnsureDB().autoOpenDungeonTracker ~= true then
        return false, nil
    end
    return true, run, dataID, instMapID
end

function DungeonTracker:GetDisplayedDataID()
    local run = self:GetActiveRun()
    local activeID = run and run.dataID
    if self.viewOverrideDataID and self.viewOverrideDataID ~= activeID then
        return self.viewOverrideDataID, true
    end
    return activeID, false
end

function DungeonTracker:EnsureDungeonsModuleLoaded()
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.ItemDB then return nil end
    local modName = "AtlasLootJournal_DungeonsAndRaids"
    local modData = AtlasLoot.ItemDB:Get(modName)
    if not modData and AtlasLoot.Loader and AtlasLoot.Loader.LoadModule then
        AtlasLoot.Loader:LoadModule(modName, function()
            if DungeonTracker.InitOrRecoverBagState then
                DungeonTracker:InitOrRecoverBagState()
            end
            if DungeonTracker.frame and DungeonTracker.frame:IsShown() then
                DungeonTracker:RefreshUI()
            end
        end, true)
        modData = AtlasLoot.ItemDB:Get(modName)
    end
    return modData
end

function DungeonTracker:GetInstanceTitleAndBosses(dataID)
    if not dataID then return "Dungeon", {} end
    if dataID == "__FARM_SESSION__" then
        return (GetL().FarmGroupTitle or "Farm Sessions"), {}
    end
    local modData = self:EnsureDungeonsModuleLoaded()
    local iniTab = modData and modData[dataID]
    if not iniTab then
        return tostring(dataID), {}
    end

    local rawTitle = (iniTab.GetName and iniTab:GetName()) or iniTab.name or tostring(dataID)
    if _G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText then
        rawTitle = _G.AtlasLootJournal.TranslateText(rawTitle) or rawTitle
    end
    rawTitle = tostring(rawTitle):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("%s*%b()%s*$", "")

    local bosses = {}
    local items = iniTab.items or {}
    for bIdx, bTab in ipairs(items) do
        if type(bTab) == "table" and not bTab.ExtraList and (bTab.name or bTab.englishName) then
            local bName = (iniTab.GetNameForItemTable and iniTab:GetNameForItemTable(bIdx, true)) or bTab.name or bTab.englishName or ("Boss " .. bIdx)
            if _G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText then
                bName = _G.AtlasLootJournal.TranslateText(bName) or bName
            end
            bName = tostring(bName):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")

            local displayID = bTab.DisplayIDs and bTab.DisplayIDs[1] and bTab.DisplayIDs[1][1]
            local customIcon = nil
            if dataID == "TheRuinsOfLordaeron" and bTab.englishName == "Lordaeron Captain" then
                customIcon = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\LordaeronCaptainPortrait"
            elseif dataID == "TheHallOfThanes" and bTab.englishName == "Magmatus" then
                customIcon = "Interface\\Icons\\Spell_Fire_Elemental_Totem"
            end

            local npcList = {}
            if type(bTab.npcID) == "number" then
                npcList[1] = bTab.npcID
            elseif type(bTab.npcID) == "table" then
                for _, id in ipairs(bTab.npcID) do
                    if type(id) == "number" then npcList[#npcList + 1] = id end
                end
            end

            bosses[#bosses + 1] = {
                bossIndex   = bIdx,
                name        = bName,
                englishName = bTab.englishName or bTab.name,
                npcIDs      = npcList,
                displayID   = displayID,
                customIcon  = customIcon,
                level       = bTab.Level,
                isRare      = (bTab.specialType == "rare"),
                rawTab      = bTab,
            }
        end
    end

    return rawTitle, bosses
end

local function StripLeadingArticle(norm)
    if type(norm) ~= "string" or #norm <= 6 then return norm end
    local stripped = norm:gsub("^the", "", 1):gsub("^die", "", 1):gsub("^der", "", 1):gsub("^das", "", 1)
    if #stripped >= 4 then
        return stripped
    end
    return norm
end

local function NameMatchesCandidate(normA, normB)
    if not normA or normA == "" or not normB or normB == "" then return false end
    if normA == normB then return true end
    local a = StripLeadingArticle(normA)
    local b = StripLeadingArticle(normB)
    if a == b then return true end
    if #a >= 4 and #b >= 4 then
        if a:find(b, 1, true) or b:find(a, 1, true) then
            return true
        end
    end
    return false
end

local function CollectInstanceNameCandidates(instName)
    local candidates = {}
    local seen = {}
    local function addRaw(raw)
        raw = PlainValue(raw)
        if type(raw) ~= "string" or raw == "" then return end
        local norm = NormalizeName(raw)
        if norm ~= "" and not seen[norm] then
            seen[norm] = true
            candidates[#candidates + 1] = norm
        end
    end

    addRaw(instName)
    if GetRealZoneText then addRaw(GetRealZoneText()) end
    if GetZoneText then addRaw(GetZoneText()) end
    if C_Map and C_Map.GetBestMapForUnit and C_Map.GetMapInfo then
        local okMap, uiMapID = pcall(C_Map.GetBestMapForUnit, "player")
        if okMap and uiMapID then
            local okInfo, mapInfo = pcall(C_Map.GetMapInfo, uiMapID)
            if okInfo and type(mapInfo) == "table" and mapInfo.name then
                addRaw(mapInfo.name)
            end
        end
    end

    return candidates
end

local function LearnInstanceMapID(instMapID, dataID)
    if not instMapID or instMapID <= 0 or not dataID or dataID == "" then return end
    if MULTI_WING_GROUPS[instMapID] or INSTANCE_MAP_TO_KEY[instMapID] then return end
    local db = EnsureDB()
    db.learnedInstanceMapIDs[instMapID] = dataID
end

function DungeonTracker:ResolveCurrentInstance()
    if not IsInInstance then return false, nil, nil end
    local ok, inInstance, instanceType = pcall(IsInInstance)
    if not ok or not PlainValue(inInstance) then return false, nil, nil end
    if instanceType ~= "party" and instanceType ~= "raid" then
        return false, nil, nil
    end

    local instName, _, _, _, _, _, _, instMapID = GetInstanceInfo()
    instMapID = tonumber(PlainValue(instMapID))
    instName = PlainValue(instName)

    -- 1. Multi-wing classic instances (SM, DM, BRS)
    if instMapID and MULTI_WING_GROUPS[instMapID] then
        local activeRun = self:GetActiveRun()
        if activeRun and activeRun.instMapID == instMapID and activeRun.dataID then
            return true, activeRun.dataID, instMapID
        end
        return true, MULTI_WING_GROUPS[instMapID].defaultKey, instMapID
    end

    -- 2. Hardcoded Instance Map ID lookup
    if instMapID and INSTANCE_MAP_TO_KEY[instMapID] then
        return true, INSTANCE_MAP_TO_KEY[instMapID], instMapID
    end

    local modData = self:EnsureDungeonsModuleLoaded()

    -- 3. Previously learned Instance Map ID (from SavedVariables cache)
    if instMapID and instMapID > 0 then
        local db = EnsureDB()
        local learnedKey = db.learnedInstanceMapIDs and db.learnedInstanceMapIDs[instMapID]
        if learnedKey and (not modData or modData[learnedKey]) then
            return true, learnedKey, instMapID
        end
    end

    -- 4. Exact InstanceID match in DungeonsAndRaids data (works even if instName is empty)
    if modData and instMapID then
        for key, iniTab in pairs(modData) do
            if type(iniTab) == "table" and iniTab.InstanceID and iniTab.InstanceID == instMapID then
                LearnInstanceMapID(instMapID, key)
                return true, key, instMapID
            end
        end
    end

    -- 5. Multi-source name & language-independent alias matching
    local candidates = CollectInstanceNameCandidates(instName)
    if #candidates > 0 then
        -- 5a. Curated OctoWoW instance aliases (independent of locale & module load state)
        for _, alias in ipairs(INSTANCE_NAME_ALIASES) do
            if not (alias.excludeMapID and instMapID == alias.excludeMapID) then
                for _, cand in ipairs(candidates) do
                    for _, pat in ipairs(alias.patterns) do
                        if cand:find(pat, 1, true) then
                            LearnInstanceMapID(instMapID, alias.key)
                            return true, alias.key, instMapID
                        end
                    end
                end
            end
        end

        -- 5b. Match against DungeonsAndRaids module entries (localized name, translated name, and English key)
        if modData then
            for key, iniTab in pairs(modData) do
                if type(iniTab) == "table" and key ~= "WorldBosses" and type(iniTab.items) == "table" then
                    local rawIni = (iniTab.GetName and iniTab:GetName(true)) or iniTab.name or ""
                    local normIni = NormalizeName(rawIni)
                    local normTrans = ""
                    if _G.AtlasLootJournal and _G.AtlasLootJournal.TranslateText and rawIni ~= "" then
                        normTrans = NormalizeName(_G.AtlasLootJournal.TranslateText(rawIni))
                    end
                    local normKey = NormalizeName(key)

                    for _, cand in ipairs(candidates) do
                        if NameMatchesCandidate(cand, normIni)
                            or NameMatchesCandidate(cand, normTrans)
                            or NameMatchesCandidate(cand, normKey) then
                            LearnInstanceMapID(instMapID, key)
                            return true, key, instMapID
                        end
                    end
                end
            end
        end
    end

    -- 6. Safe fallback: never mislabel an unknown instance as "TheDeadmines"
    local rz = GetRealZoneText and PlainValue(GetRealZoneText())
    local fallbackName = (type(instName) == "string" and instName ~= "" and instName)
        or (type(rz) == "string" and rz ~= "" and rz)
        or ("Instance " .. tostring(instMapID or "?"))
    return true, fallbackName, instMapID
end

function DungeonTracker:ResetCurrentRun(silent)
    local db = EnsureDB()
    local isIn, liveDataID, liveMapID = self:ResolveCurrentInstance()
    local curRun = db.activeDungeonRun
    if curRun and self:HasRunActivity(curRun) then
        self:SyncActiveRunToHistory()
    end

    if curRun and curRun.isFarmSession and not isIn then
        local freshFarm = CreateFreshRun("__FARM_SESSION__", nil, false)
        freshFarm.isFarmSession = true
        freshFarm.sessionName = curRun.sessionName
        freshFarm.bagRecoveredV4 = true
        freshFarm.isPaused = true
        db.activeDungeonRun = freshFarm
        self.openLootSlots = {}
        self.recentLootSlotAdditions = {}
        self.countedDeadGuids = {}
        if self.ScanInventoryState then
            local counts = self:ScanInventoryState()
            self.bagCountsSnapshot = counts
        end
        self.lastRunTickTime = GetTime and GetTime() or 0
        self:RefreshUI()
        return
    end

    local targetDataID = (isIn and liveDataID) or (curRun and curRun.dataID) or "TheDeadmines"
    local targetMapID = (isIn and liveMapID) or (curRun and curRun.instMapID) or nil

    db.activeDungeonRun = CreateFreshRun(targetDataID, targetMapID, not isIn)
    db.activeDungeonRun.bagRecoveredV4 = true
    db.activeDungeonRun.isPaused = true
    self.openLootSlots = {}
    self.recentLootSlotAdditions = {}
    if self.ScanInventoryState then
        local counts = self:ScanInventoryState()
        self.bagCountsSnapshot = counts
    end
    self.lastRunTickTime = GetTime and GetTime() or 0
    self:RefreshUI()
    self:NotifyMapsOfBossKillChange()
end

function DungeonTracker:ClearGnomereganDemoData()
    local db = EnsureDB()
    local isIn, liveDataID, liveMapID = self:ResolveCurrentInstance()

    if self.preDemoRun and not self.preDemoRun.isDemo then
        db.activeDungeonRun = self.preDemoRun
        self.preDemoRun = nil
    elseif isIn and liveDataID then
        db.activeDungeonRun = CreateFreshRun(liveDataID, liveMapID, false)
    else
        local sel = _G.AtlasLootJournal and _G.AtlasLootJournal.db and _G.AtlasLootJournal.db.GUI and _G.AtlasLootJournal.db.GUI.selected
        local previewID = (sel and sel[1] == "AtlasLootJournal_DungeonsAndRaids" and sel[2]) or "TheDeadmines"
        db.activeDungeonRun = CreateFreshRun(previewID, nil, true)
    end

    self.viewOverrideDataID = nil
    self.lastRunTickTime = GetTime and GetTime() or 0
    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF or 857)
    local isDE = IsGermanLocale()
    if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
        DEFAULT_CHAT_FRAME:AddMessage(
            isDE
                and "|cff00ccff[AtlasLoot Prettier]|r Demo-Daten wurden gelöscht."
                or "|cff00ccff[AtlasLoot Prettier]|r Demo data cleared."
        )
    end
    self:RefreshUI()
end

function DungeonTracker:LoadGnomereganDemoData()
    local db = EnsureDB()
    if db.activeDungeonRun and db.activeDungeonRun.isDemo then
        self:ClearGnomereganDemoData()
        return
    end
    self.preDemoRun = db.activeDungeonRun
    self:EnsureDungeonsModuleLoaded()

    local dataID = "Gnomeregan"
    local instMapID = 90
    local demoRun = CreateFreshRun(dataID, instMapID, true)
    demoRun.isDemo = true
    demoRun.isPaused = true
    demoRun.suppressedInHistory = true
    demoRun.bagRecoveredV4 = true

    local elapsed = math.random(780, 2340) -- 13m - 39m
    demoRun.elapsed = elapsed
    demoRun.rawGold = math.random(12500, 89500) -- 1g 25s - 8g 95s
    demoRun.xpGained = math.random(6800, 24500)
    demoRun.kills = math.random(48, 135)
    demoRun.deaths = math.random(0, 2)
    if (demoRun.startMoney or 0) <= 0 then
        demoRun.startMoney = math.random(150000, 950000)
    end

    -- Defeat a random number of Gnomeregan bosses
    local _, bosses = self:GetInstanceTitleAndBosses(dataID)
    local totalBosses = #bosses
    local defeatedBosses = {}
    if totalBosses > 0 then
        local minKills = math.min(3, totalBosses)
        local maxKills = (totalBosses >= 4) and (totalBosses - 1) or totalBosses
        local killTarget = math.random(minKills, maxKills)

        local indices = {}
        for i = 1, totalBosses do indices[i] = i end
        for i = totalBosses, 2, -1 do
            local j = math.random(1, i)
            indices[i], indices[j] = indices[j], indices[i]
        end

        local chosen = {}
        for i = 1, killTarget do
            chosen[#chosen + 1] = indices[i]
        end
        table.sort(chosen)

        for k, idx in ipairs(chosen) do
            local b = bosses[idx]
            if b and b.bossIndex then
                local killTime = math.max(60, math.floor(elapsed * (k / (killTarget + 1)) + math.random(-35, 35)))
                if killTime > elapsed then killTime = elapsed end
                self:SetBossKillTime(demoRun, dataID, b.bossIndex, killTime)
                defeatedBosses[#defeatedBosses + 1] = b
            end
        end
    end

    -- Collect real Gnomeregan boss loot candidates
    local gearPool = {}
    local seenGear = {}
    local function AddGearCandidates(list)
        for _, b in ipairs(list) do
            local bItems = self:GetBossLootItems(dataID, b)
            for _, it in ipairs(bItems or {}) do
                if it.id and it.id > 0 and not seenGear[it.id] then
                    seenGear[it.id] = true
                    gearPool[#gearPool + 1] = {
                        id = it.id,
                        quality = it.quality or 3,
                        unitPrice = (it.unitPrice and it.unitPrice > 0) and it.unitPrice or math.random(2800, 9500),
                        maxStack = 1,
                    }
                end
            end
        end
    end
    AddGearCandidates(defeatedBosses)
    if #gearPool < 5 then
        AddGearCandidates(bosses)
    end
    if #gearPool == 0 then
        gearPool = {
            { id = 9449, quality = 3, unitPrice = 9842, maxStack = 1 }, -- Manual Crowd Pummeler
            { id = 9446, quality = 3, unitPrice = 8415, maxStack = 1 }, -- Electrocutioner Leg
            { id = 9452, quality = 3, unitPrice = 9120, maxStack = 1 }, -- Hydrocane
            { id = 9454, quality = 3, unitPrice = 5430, maxStack = 1 }, -- Acidic Walkers
            { id = 9461, quality = 3, unitPrice = 4280, maxStack = 1 }, -- Charged Gear
            { id = 9453, quality = 3, unitPrice = 7950, maxStack = 1 }, -- Toxic Revenger
            { id = 9450, quality = 3, unitPrice = 4910, maxStack = 1 }, -- Gnomebot Operating Boots
            { id = 9445, quality = 2, unitPrice = 2860, maxStack = 1 }, -- Grubbis Paws
            { id = 9492, quality = 3, unitPrice = 6740, maxStack = 1 }, -- Electromagnetic Gigaflux Reactivator
            { id = 9508, quality = 3, unitPrice = 5120, maxStack = 1 }, -- Mechbuilder's Overalls
            { id = 9491, quality = 3, unitPrice = 4350, maxStack = 1 }, -- Hotshot Pilot's Gloves
        }
    end

    local miscPool = {
        { id = 4306, quality = 1, unitPrice = 150, maxStack = 9 },  -- Silk Cloth
        { id = 2592, quality = 1, unitPrice = 33,  maxStack = 12 }, -- Wool Cloth
        { id = 7191, quality = 1, unitPrice = 250, maxStack = 3 },  -- Fused Wiring
        { id = 1710, quality = 1, unitPrice = 125, maxStack = 4 },  -- Greater Healing Potion
        { id = 9308, quality = 1, unitPrice = 100, maxStack = 3 },  -- Grime-Encrusted Object
        { id = 4389, quality = 1, unitPrice = 180, maxStack = 4 },  -- Gyrochronatom
    }

    local function ShuffleList(tbl)
        for i = #tbl, 2, -1 do
            local j = math.random(1, i)
            tbl[i], tbl[j] = tbl[j], tbl[i]
        end
    end
    ShuffleList(gearPool)
    ShuffleList(miscPool)

    local selectedRaw = {}
    local gearCount = math.min(#gearPool, math.random(3, 5))
    for i = 1, gearCount do
        selectedRaw[#selectedRaw + 1] = gearPool[i]
    end
    local miscCount = math.min(#miscPool, math.random(3, 5))
    for i = 1, miscCount do
        selectedRaw[#selectedRaw + 1] = miscPool[i]
    end

    local hasUncached = false
    for _, spec in ipairs(selectedRaw) do
        local itemID = spec.id
        local iName, iLink, iQuality, _, _, _, _, _, _, iTexture, iSellPrice = SafeGetItemInfo(itemID)
        if not iName and C_Item and C_Item.GetItemNameByID then
            local okN, nVal = pcall(C_Item.GetItemNameByID, itemID)
            if okN and type(PlainValue(nVal)) == "string" and PlainValue(nVal) ~= "" then
                iName = PlainValue(nVal)
            end
        end
        if iQuality == nil and C_Item and C_Item.GetItemQualityByID then
            local okQ, qVal = pcall(C_Item.GetItemQualityByID, itemID)
            if okQ and type(PlainValue(qVal)) == "number" then
                iQuality = PlainValue(qVal)
            end
        end
        if not iTexture and C_Item and C_Item.GetItemInfoInstant then
            local okI, _, _, _, _, instTex = pcall(C_Item.GetItemInfoInstant, itemID)
            if okI and instTex then iTexture = instTex end
        end
        if not iTexture and C_Item and C_Item.GetItemIconByID then
            local okIc, icTex = pcall(C_Item.GetItemIconByID, itemID)
            if okIc and icTex then iTexture = icTex end
        end
        if not iName and C_Item and C_Item.RequestLoadItemDataByID then
            hasUncached = true
            pcall(C_Item.RequestLoadItemDataByID, itemID)
        end

        local qty = (spec.maxStack and spec.maxStack > 1) and math.random(1, spec.maxStack) or 1
        local sellPrice = (tonumber(iSellPrice) and tonumber(iSellPrice) > 0) and tonumber(iSellPrice) or (spec.unitPrice or 0)

        demoRun.lootedItems[#demoRun.lootedItems + 1] = {
            id        = itemID,
            link      = iLink or ("item:" .. tostring(itemID)),
            name      = iName or ("Item #" .. tostring(itemID)),
            icon      = iTexture or "Interface\\Icons\\INV_Misc_QuestionMark",
            quality   = (iQuality ~= nil) and iQuality or (spec.quality or 1),
            count     = qty,
            unitPrice = sellPrice,
            time      = math.random(30, elapsed),
        }
    end

    -- Mark ~3 Gnomeregan quests as completed (plus optional 1 ready & 1 in log) for Demo display
    demoRun.demoQuestStates = {}
    local QD = Prettier.QuestData
    local rawDemoQuests = (QD and QD:GetInstanceQuests(dataID)) or {}
    local playerFaction = UnitFactionGroup and PlainValue(UnitFactionGroup("player")) or nil
    local playerClass = nil
    if UnitClass then
        local okC, _, cls = pcall(UnitClass, "player")
        if okC then playerClass = PlainValue(cls) end
    end
    local eligibleQuestIDs = {}
    for _, q in ipairs(rawDemoQuests) do
        if type(q) == "table" and q.id then
            local matchesFaction = (not playerFaction)
                or (not q.faction)
                or (q.faction == "Both")
                or (q.faction == playerFaction)
            local matchesClass = (not q.classOnly)
                or (not playerClass)
                or (q.classOnly == playerClass)
            if matchesFaction and matchesClass then
                eligibleQuestIDs[#eligibleQuestIDs + 1] = q.id
            end
        end
    end
    ShuffleList(eligibleQuestIDs)
    local doneTarget = math.min(3, #eligibleQuestIDs)
    for i = 1, doneTarget do
        demoRun.demoQuestStates[eligibleQuestIDs[i]] = "COMPLETED"
    end
    if eligibleQuestIDs[doneTarget + 1] then
        demoRun.demoQuestStates[eligibleQuestIDs[doneTarget + 1]] = "READY"
    end
    if eligibleQuestIDs[doneTarget + 2] then
        demoRun.demoQuestStates[eligibleQuestIDs[doneTarget + 2]] = "IN_LOG"
    end

    db.activeDungeonRun = demoRun
    self.viewOverrideDataID = nil
    self.isMinimized = false
    db.dungeonTrackerMinimized = false
    db.dungeonTrackerQuestsExpanded = true
    db.dungeonTrackerLootExpanded = true
    self.lastRunTickTime = GetTime and GetTime() or 0

    PlaySound(SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE or 878)
    local isDE = IsGermanLocale()
    if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
        DEFAULT_CHAT_FRAME:AddMessage(
            isDE
                and "|cff00ccff[AtlasLoot Prettier]|r Demo-Daten für |cffffd100Gnomeregan|r wurden geladen."
                or "|cff00ccff[AtlasLoot Prettier]|r Loaded demo data for |cffffd100Gnomeregan|r."
        )
    end

    self:RefreshUI()

    if hasUncached and C_Timer and C_Timer.After then
        local function RefreshUncachedDemoItems()
            local cur = self:GetActiveRun()
            if not cur or cur.id ~= demoRun.id then return end
            for _, entry in ipairs(cur.lootedItems or {}) do
                local n, l, q, _, _, _, _, _, _, tex, sp = SafeGetItemInfo(entry.id)
                if n then entry.name = n end
                if l then entry.link = l end
                if q ~= nil then entry.quality = q end
                if tex then entry.icon = tex end
                if sp and sp > 0 then entry.unitPrice = sp end
            end
            if self.frame and self.frame:IsShown() then
                self:RefreshUI()
            end
        end
        C_Timer.After(0.5, RefreshUncachedDemoItems)
        C_Timer.After(1.3, RefreshUncachedDemoItems)
    end
end

function DungeonTracker:TogglePlayPause()
    local db = EnsureDB()
    local run = self:GetActiveRun()
    if self:CanTrackLiveStats() and run then
        -- Currently running -> Pause
        run.isPaused = true
        self:SyncActiveRunToHistory()
        self:RefreshUI()
        return
    end

    -- Currently paused or idle -> Start / Resume
    if run and run.isFarmSession and not run.completed then
        run.isPaused = false
        if self.ScanInventoryState then
            self.bagCountsSnapshot = self:ScanInventoryState()
        end
        self.lastRunTickTime = GetTime and GetTime() or 0
        self:RefreshUI()
        return
    end

    local isIn, liveDataID, liveMapID = self:ResolveCurrentInstance()
    if isIn and liveDataID then
        if not run or run.isPreview or run.completed or run.isFarmSession then
            if run and self:HasRunActivity(run) then
                self:SyncActiveRunToHistory(true)
            end
            db.activeDungeonRun = CreateFreshRun(liveDataID, liveMapID, false)
            db.activeDungeonRun.bagRecoveredV4 = true
            self.viewOverrideDataID = nil
        else
            run.isPaused = false
        end
        if self.ScanInventoryState then
            self.bagCountsSnapshot = self:ScanInventoryState()
        end
        self.lastRunTickTime = GetTime and GetTime() or 0
        self:SyncActiveRunToHistory()
        self:RefreshUI()
        return
    end

    -- Outside an instance with no active Farm Session -> open New Farm Session dialog
    self:ShowFarmSessionDialog("start")
end

function DungeonTracker:StopCurrentSession()
    local run = self:GetActiveRun()
    if not run then return end
    if run.isFarmSession and not run.completed then
        self:ShowFarmSessionDialog("save")
        return
    end
    if not run.isPreview and not run.completed then
        run.isPaused = true
        run.completed = true
        run.suppressedInHistory = nil
        self:SyncActiveRunToHistory(true)
        self:RefreshUI()
    end
end

function DungeonTracker:HideActionFlyout()
    if self.actionFlyout and self.actionFlyout:IsShown() then
        self.actionFlyout:Hide()
    end
end

function DungeonTracker:EnsureActionFlyout()
    if self.actionFlyout then return self.actionFlyout end
    if not EnsureThemeRefs() then return nil end

    local fly = CreateFrame("Frame", "AtlasLootJournal_Prettier_TrackerActionFlyout", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    fly:SetSize(256, 206)
    fly:SetFrameStrata("FULLSCREEN_DIALOG")
    fly:SetFrameLevel(215)
    fly:SetClampedToScreen(true)
    fly:EnableMouse(true)
    Utils.SetBackdrop(fly, Media.Backdrops.Popup, Colors.Background, Colors.AccentGold)
    fly:Hide()

    fly.rows = {}
    for i = 1, 5 do
        local row = CreateFrame("Button", nil, fly, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(36)
        row:SetPoint("TOPLEFT", fly, "TOPLEFT", 6, -6 - (i - 1) * 39)
        row:SetPoint("TOPRIGHT", fly, "TOPRIGHT", -6, -6 - (i - 1) * 39)
        Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

        local ic = row:CreateTexture(nil, "ARTWORK")
        ic:SetSize(16, 16)
        ic:SetPoint("LEFT", row, "LEFT", 8, 0)
        row.Icon = ic

        local title = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        title:SetPoint("TOPLEFT", ic, "TOPRIGHT", 8, 4)
        title:SetPoint("RIGHT", row, "RIGHT", -8, 0)
        title:SetJustifyH("LEFT")
        title:SetWordWrap(false)
        row.Title = title

        local sub = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
        sub:SetPoint("RIGHT", row, "RIGHT", -8, 0)
        sub:SetJustifyH("LEFT")
        sub:SetWordWrap(false)
        row.Sub = sub

        row:SetScript("OnEnter", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
        end)
        row:SetScript("OnLeave", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
        end)

        fly.rows[i] = row
    end

    self.actionFlyout = fly
    return fly
end

function DungeonTracker:ToggleActionFlyout()
    local fly = self:EnsureActionFlyout()
    if not fly or not self.frame or not self.frame.TimerBar then return end
    if fly:IsShown() then
        fly:Hide()
        return
    end

    self:HideInstancePicker()
    self:HideBossLootPopup(true)

    local L = GetL()
    local isRunning = self:CanTrackLiveStats()
    local defs = {
        {
            icon  = isRunning and "Interface\\TimeManager\\PauseButton" or "Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up",
            tc    = isRunning and { 0.15, 0.85, 0.15, 0.85 } or { 0.20, 0.82, 0.20, 0.82 },
            color = isRunning and { 1.0, 0.72, 0.18 } or { 0.43, 0.94, 0.75 },
            title = isRunning and (L.CtrlPauseTitle or "Pause") or (L.CtrlPlayTitle or "Start / Resume"),
            sub   = isRunning and (L.CtrlPauseSub or "Pause timer & tracking.") or (L.CtrlPlaySub or "Start or resume tracking."),
            fn    = function() DungeonTracker:TogglePlayPause() end,
        },
        {
            icon  = "Interface\\Buttons\\UI-StopButton",
            tc    = { 0.12, 0.88, 0.12, 0.88 },
            color = { 1.0, 0.48, 0.48 },
            title = L.CtrlStopTitle or "Stop & Save",
            sub   = L.CtrlStopSub or "End session & save to Statistics.",
            fn    = function() DungeonTracker:StopCurrentSession() end,
        },
        {
            icon  = "Interface\\Icons\\INV_Misc_Bag_10",
            tc    = { 0.08, 0.92, 0.08, 0.92 },
            color = { 0.43, 0.94, 0.75 },
            title = L.CtrlNewFarmTitle or "New Farm Session",
            sub   = L.CtrlNewFarmSub or "Create Open-World session with name & date.",
            fn    = function() DungeonTracker:ShowFarmSessionDialog("start") end,
        },
        {
            icon  = "Interface\\Buttons\\UI-RotationLeft-Button-Up",
            tc    = { 0.18, 0.82, 0.18, 0.82 },
            color = { 1.0, 0.82, 0.0 },
            title = L.CtrlResetTitle or "Reset (Paused)",
            sub   = L.CtrlResetSub or "Reset values to 0 (stays paused).",
            fn    = function() DungeonTracker:ResetCurrentRun(false) end,
        },
        {
            icon  = "Interface\\Icons\\INV_Misc_Book_09",
            tc    = { 0.08, 0.92, 0.08, 0.92 },
            color = { 0.85, 0.85, 0.95 },
            title = L.CtrlStatsTitle or "Statistics & History",
            sub   = L.CtrlStatsSub or "Open saved dungeons & farm sessions.",
            fn    = function() DungeonTracker:ToggleStats() end,
        },
    }

    for i, def in ipairs(defs) do
        local row = fly.rows[i]
        row.Icon:SetTexture(def.icon)
        row.Icon:SetTexCoord(def.tc[1], def.tc[2], def.tc[3], def.tc[4])
        row.Icon:SetVertexColor(1, 1, 1, 1)
        row.Title:SetText(def.title)
        row.Title:SetTextColor(def.color[1], def.color[2], def.color[3], 1)
        row.Sub:SetText(def.sub)
        row:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            fly:Hide()
            def.fn()
        end)
    end

    fly:SetScale(self.frame:GetScale() or 1.0)
    fly:ClearAllPoints()
    fly:SetPoint("TOPRIGHT", self.frame.TimerBar, "BOTTOMRIGHT", 0, -3)
    fly:Show()
end

function DungeonTracker:StartFarmSession(sessionName)
    local db = EnsureDB()
    local L = GetL()
    local curRun = db.activeDungeonRun
    if curRun and self:HasRunActivity(curRun) then
        self:SyncActiveRunToHistory(true)
    end

    local trimmed = (type(sessionName) == "string") and sessionName:gsub("^%s+", ""):gsub("%s+$", "") or ""
    if trimmed == "" then
        local zone = (GetRealZoneText and PlainValue(GetRealZoneText())) or (GetZoneText and PlainValue(GetZoneText())) or ""
        trimmed = (zone ~= "" and zone) or (L.FarmGroupTitle or "Farm Session")
    end

    local fresh = CreateFreshRun("__FARM_SESSION__", nil, false)
    fresh.isFarmSession = true
    fresh.sessionName = trimmed
    fresh.bagRecoveredV4 = true
    db.activeDungeonRun = fresh
    self.viewOverrideDataID = nil

    self.openLootSlots = {}
    self.recentLootSlotAdditions = {}
    if self.ScanInventoryState then
        local counts = self:ScanInventoryState()
        self.bagCountsSnapshot = counts
    end

    self:SyncActiveRunToHistory(true)
    self.lastRunTickTime = GetTime and GetTime() or 0

    local f = self:CreateFrame()
    if f then
        self.isMinimized = false
        db.dungeonTrackerMinimized = false
        db.dungeonTrackerOpen = true
        f:Show()
    end
    self:RefreshUI()
end

function DungeonTracker:SaveAndStopFarmSession(sessionName, startNewAfter)
    local db = EnsureDB()
    local L = GetL()
    local run = db.activeDungeonRun
    if run and run.isFarmSession then
        local trimmed = (type(sessionName) == "string") and sessionName:gsub("^%s+", ""):gsub("%s+$", "") or ""
        if trimmed ~= "" then
            run.sessionName = trimmed
        end
        run.completed = true
        run.suppressedInHistory = nil
        self:SyncActiveRunToHistory(true)
    end

    if startNewAfter then
        self:ShowFarmSessionDialog("start")
    else
        self:RefreshUI()
    end
end

function DungeonTracker:EnsureFarmSessionDialog()
    if self.farmDialog then return self.farmDialog end
    if not EnsureThemeRefs() then return nil end

    local dlg = CreateFrame("Frame", "AtlasLootJournal_Prettier_FarmSessionDialog", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    dlg:SetSize(336, 158)
    dlg:SetPoint("CENTER", UIParent, "CENTER", 0, 60)
    dlg:SetFrameStrata("FULLSCREEN_DIALOG")
    dlg:SetFrameLevel(220)
    dlg:SetClampedToScreen(true)
    dlg:SetMovable(true)
    dlg:EnableMouse(true)
    dlg:RegisterForDrag("LeftButton")
    dlg:SetScript("OnDragStart", function(selfDlg) selfDlg:StartMoving() end)
    dlg:SetScript("OnDragStop", function(selfDlg) selfDlg:StopMovingOrSizing() end)
    Utils.SetBackdrop(dlg, Media.Backdrops.Popup, Colors.Background, Colors.AccentGold)
    dlg:Hide()

    local title = dlg:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", dlg, "TOPLEFT", 14, -12)
    title:SetPoint("TOPRIGHT", dlg, "TOPRIGHT", -32, -12)
    title:SetJustifyH("LEFT")
    title:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    dlg.Title = title

    local closeBtn = CreateFrame("Button", nil, dlg, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(18, 18)
    closeBtn:SetPoint("TOPRIGHT", dlg, "TOPRIGHT", -10, -10)
    Utils.SetBackdrop(closeBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local closeTxt = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    closeTxt:SetPoint("CENTER", 0, 0)
    closeTxt:SetText("|cffff6060×|r")
    closeBtn:SetScript("OnClick", function() dlg:Hide() end)

    local dateLabel = dlg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    dateLabel:SetPoint("TOPLEFT", dlg, "TOPLEFT", 14, -36)
    dateLabel:SetPoint("TOPRIGHT", dlg, "TOPRIGHT", -14, -36)
    dateLabel:SetJustifyH("LEFT")
    dlg.DateLabel = dateLabel

    local nameLabel = dlg:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    nameLabel:SetPoint("TOPLEFT", dlg, "TOPLEFT", 14, -56)
    nameLabel:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    dlg.NameLabel = nameLabel

    local editBox = CreateFrame("EditBox", nil, dlg, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    editBox:SetPoint("TOPLEFT", nameLabel, "BOTTOMLEFT", 0, -5)
    editBox:SetPoint("TOPRIGHT", dlg, "TOPRIGHT", -14, -72)
    editBox:SetHeight(24)
    editBox:SetAutoFocus(false)
    editBox:SetMaxLetters(60)
    editBox:SetFontObject("GameFontHighlight")
    editBox:SetTextInsets(8, 8, 0, 0)
    Utils.SetBackdrop(editBox, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
    dlg.EditBox = editBox

    local function MakeDlgBtn(w, bgColor, borderColor, textColor)
        local b = CreateFrame("Button", nil, dlg, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        b:SetSize(w, 24)
        Utils.SetBackdrop(b, Media.Backdrops.Small, bgColor, borderColor)
        local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        t:SetPoint("CENTER", 0, 0)
        t:SetTextColor(textColor[1], textColor[2], textColor[3], 1)
        b.Text = t
        b:SetScript("OnEnter", function(selfBtn)
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        end)
        b:SetScript("OnLeave", function(selfBtn)
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, bgColor, borderColor)
        end)
        return b
    end

    local primaryBtn = MakeDlgBtn(122, { 0.08, 0.22, 0.17, 0.96 }, { 0.24, 0.72, 0.54, 0.95 }, { 0.43, 0.94, 0.75 })
    local secondaryBtn = MakeDlgBtn(116, Colors.Element, Colors.AccentGold, Colors.AccentGold)
    local cancelBtn = MakeDlgBtn(76, Colors.Element, Colors.Border, { 0.85, 0.85, 0.88 })

    dlg.PrimaryBtn = primaryBtn
    dlg.SecondaryBtn = secondaryBtn
    dlg.CancelBtn = cancelBtn

    cancelBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_CLOSE or 851)
        dlg:Hide()
    end)

    editBox:SetScript("OnEscapePressed", function()
        editBox:ClearFocus()
        dlg:Hide()
    end)
    editBox:SetScript("OnEnterPressed", function()
        if primaryBtn:IsShown() then
            primaryBtn:Click()
        end
    end)

    self.farmDialog = dlg
    return dlg
end

function DungeonTracker:ShowFarmSessionDialog(mode)
    local dlg = self:EnsureFarmSessionDialog()
    if not dlg then return end

    local L = GetL()
    local now = (GetServerTime and GetServerTime()) or time()
    local run = self:GetActiveRun()
    local isSave = (mode == "save" and run and run.isFarmSession)

    dlg.NameLabel:SetText(L.FarmDlgNameLabel or "Session Name:")
    dlg.CancelBtn.Text:SetText(L.FarmDlgBtnCancel or "Cancel")

    if isSave then
        dlg.Title:SetText(L.FarmDlgSaveTitle or "Save Farm Session")
        dlg.DateLabel:SetText(string.format("|cff9a9a9a%s|r  |cffffffff%s|r   |cff9a9a9a•|r   |cffffffff%s|r",
            L.FarmDlgDateLabel or "Date:",
            FormatTimestamp(run.startedAt or now),
            FormatDuration(run.elapsed or 0)))
        dlg.EditBox:SetText(run.sessionName or L.FarmGroupTitle or "Farm Session")

        dlg.PrimaryBtn:SetWidth(116)
        dlg.PrimaryBtn.Text:SetText(L.FarmDlgBtnSaveStop or "Save & Stop")
        dlg.PrimaryBtn:ClearAllPoints()
        dlg.PrimaryBtn:SetPoint("BOTTOMLEFT", dlg, "BOTTOMLEFT", 14, 14)
        dlg.PrimaryBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local nameVal = dlg.EditBox:GetText()
            dlg:Hide()
            DungeonTracker:SaveAndStopFarmSession(nameVal, false)
        end)

        dlg.SecondaryBtn:SetWidth(112)
        dlg.SecondaryBtn.Text:SetText(L.FarmDlgBtnSaveNew or "Save & New")
        dlg.SecondaryBtn:ClearAllPoints()
        dlg.SecondaryBtn:SetPoint("LEFT", dlg.PrimaryBtn, "RIGHT", 6, 0)
        dlg.SecondaryBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local nameVal = dlg.EditBox:GetText()
            dlg:Hide()
            DungeonTracker:SaveAndStopFarmSession(nameVal, true)
        end)
        dlg.SecondaryBtn:Show()

        dlg.CancelBtn:SetWidth(68)
        dlg.CancelBtn:ClearAllPoints()
        dlg.CancelBtn:SetPoint("BOTTOMRIGHT", dlg, "BOTTOMRIGHT", -14, 14)
    else
        dlg.Title:SetText(L.FarmDlgStartTitle or "Start New Farm Session")
        dlg.DateLabel:SetText(string.format("|cff9a9a9a%s|r  |cffffffff%s|r",
            L.FarmDlgDateLabel or "Date:",
            FormatTimestamp(now)))
        local zone = (GetRealZoneText and PlainValue(GetRealZoneText())) or (GetZoneText and PlainValue(GetZoneText())) or ""
        local defaultName = (zone ~= "" and zone) or (L.FarmGroupTitle or "Farm Session")
        dlg.EditBox:SetText(defaultName)

        dlg.SecondaryBtn:Hide()
        dlg.PrimaryBtn:SetWidth(148)
        dlg.PrimaryBtn.Text:SetText(L.FarmDlgBtnStart or "Start Session")
        dlg.PrimaryBtn:ClearAllPoints()
        dlg.PrimaryBtn:SetPoint("BOTTOMLEFT", dlg, "BOTTOMLEFT", 14, 14)
        dlg.PrimaryBtn:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local nameVal = dlg.EditBox:GetText()
            dlg:Hide()
            DungeonTracker:StartFarmSession(nameVal)
        end)

        dlg.CancelBtn:SetWidth(90)
        dlg.CancelBtn:ClearAllPoints()
        dlg.CancelBtn:SetPoint("BOTTOMRIGHT", dlg, "BOTTOMRIGHT", -14, 14)
    end

    dlg:Show()
    dlg.EditBox:SetFocus()
    dlg.EditBox:HighlightText()
end

function DungeonTracker:SetMinimapButtonShown(shown)
    local db = EnsureDB()
    db.trackerMinimap = db.trackerMinimap or { hide = false, minimapPos = 195 }
    db.trackerMinimap.hide = not (shown and true or false)
    local LibStub = _G.LibStub
    local LDBIcon = LibStub and LibStub("LibDBIcon-1.0", true)
    if LDBIcon then
        if not LDBIcon:IsRegistered("AtlasLootPrettierTracker") then
            self:InitMinimapButton()
        end
        if shown then
            LDBIcon:Show("AtlasLootPrettierTracker")
        else
            LDBIcon:Hide("AtlasLootPrettierTracker")
        end
    end
end

function DungeonTracker:InitMinimapButton()
    if self.__minimapInitialized then return end
    local LibStub = _G.LibStub
    if not LibStub then return end
    local LDB = LibStub:GetLibrary("LibDataBroker-1.1", true)
    local LDBIcon = LibStub:GetLibrary("LibDBIcon-1.0", true)
    if not LDB or not LDBIcon then return end

    self.__minimapInitialized = true
    local db = EnsureDB()
    db.trackerMinimap = db.trackerMinimap or { hide = false, minimapPos = 195 }

    local LDB_NAME = "AtlasLootPrettierTracker"
    local dataObj = LDB:GetDataObjectByName(LDB_NAME) or LDB:NewDataObject(LDB_NAME, {
        type = "launcher",
        text = "AtlasLoot Prettier Journal – Tracker",
        icon = "Interface\\Icons\\INV_Misc_PocketWatch_01",
        OnTooltipShow = function(tooltip)
            local L = GetL()
            tooltip:AddLine("|cffffd100AtlasLoot|r |cff00ccffPrettier Journal|r")
            tooltip:AddLine(L.MinimapTipTitle or "Dungeon & Farm Tracker", 0.43, 0.94, 0.75)
            tooltip:AddLine(" ")
            tooltip:AddLine(L.MinimapTipSub or "|cffffd100Left-Click:|r Toggle Tracker\n|cffffd100Right-Click:|r Open Statistics & History", 0.9, 0.9, 0.9, true)
        end,
        OnClick = function(_, button)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            if button == "RightButton" then
                DungeonTracker:ToggleStats()
            else
                DungeonTracker:Toggle()
            end
        end,
    })

    if not LDBIcon:IsRegistered(LDB_NAME) then
        LDBIcon:Register(LDB_NAME, dataObj, db.trackerMinimap)
    end
    if db.trackerMinimap.hide then
        LDBIcon:Hide(LDB_NAME)
    else
        LDBIcon:Show(LDB_NAME)
    end
end

local function MakeBossKillKey(dataID, bossIndex)
    if not dataID or not bossIndex then return nil end
    return tostring(dataID) .. ":" .. tostring(bossIndex)
end

function DungeonTracker:MigrateLegacyMultiWingBossKills(run)
    if not run or not run.bossKills or not run.instMapID then return end
    local group = MULTI_WING_GROUPS[run.instMapID]
    if not group then return end

    local numericKeys = nil
    for k in pairs(run.bossKills) do
        if type(k) == "number" then
            numericKeys = numericKeys or {}
            numericKeys[#numericKeys + 1] = k
        end
    end
    if not numericKeys then return end
    if not self:EnsureDungeonsModuleLoaded() then return end

    local candidates = {}
    if run.dataID then candidates[#candidates + 1] = run.dataID end
    if group.defaultKey and group.defaultKey ~= run.dataID then
        candidates[#candidates + 1] = group.defaultKey
    end
    for _, w in ipairs(group.wings) do
        if w.key ~= run.dataID and w.key ~= group.defaultKey then
            candidates[#candidates + 1] = w.key
        end
    end

    local chosenWing = nil
    for _, wingKey in ipairs(candidates) do
        local _, bosses = self:GetInstanceTitleAndBosses(wingKey)
        local validIndices = {}
        for _, b in ipairs(bosses) do
            validIndices[b.bossIndex] = true
        end
        local allFit = true
        for _, k in ipairs(numericKeys) do
            if not validIndices[k] then
                allFit = false
                break
            end
        end
        if allFit then
            chosenWing = wingKey
            break
        end
    end
    chosenWing = chosenWing or run.dataID or group.defaultKey

    for _, k in ipairs(numericKeys) do
        local val = run.bossKills[k]
        run.bossKills[k] = nil
        local scopedKey = MakeBossKillKey(chosenWing, k)
        if scopedKey and run.bossKills[scopedKey] == nil then
            run.bossKills[scopedKey] = val
        end
    end
end

function DungeonTracker:GetBossKillTime(run, dataID, bossIndex)
    if not run or not run.bossKills or not bossIndex then return nil end
    local targetID = dataID or run.dataID
    if run.instMapID and MULTI_WING_GROUPS[run.instMapID] then
        self:MigrateLegacyMultiWingBossKills(run)
    end
    local scopedKey = MakeBossKillKey(targetID, bossIndex)
    if scopedKey and run.bossKills[scopedKey] ~= nil then
        return run.bossKills[scopedKey]
    end
    if not (run.instMapID and MULTI_WING_GROUPS[run.instMapID]) then
        if run.bossKills[bossIndex] ~= nil and (not targetID or targetID == run.dataID) then
            return run.bossKills[bossIndex]
        end
    end
    return nil
end

function DungeonTracker:SetBossKillTime(run, dataID, bossIndex, elapsed)
    if not run or not bossIndex then return end
    local targetID = dataID or run.dataID
    local scopedKey = MakeBossKillKey(targetID, bossIndex)
    if not scopedKey then return end
    run.bossKills = run.bossKills or {}
    if run.instMapID and MULTI_WING_GROUPS[run.instMapID] then
        self:MigrateLegacyMultiWingBossKills(run)
    elseif run.bossKills[bossIndex] ~= nil then
        run.bossKills[bossIndex] = nil
    end
    run.bossKills[scopedKey] = elapsed
end

function DungeonTracker:CheckCompletionState(run)
    if not run or not run.dataID then return end
    local _, bosses = self:GetInstanceTitleAndBosses(run.dataID)
    if #bosses == 0 then return end
    local requiredCount = 0
    local killedRequired = 0
    for _, b in ipairs(bosses) do
        if not b.isRare then
            requiredCount = requiredCount + 1
            if self:GetBossKillTime(run, run.dataID, b.bossIndex) then
                killedRequired = killedRequired + 1
            end
        end
    end
    if requiredCount > 0 and killedRequired >= requiredCount then
        run.completed = true
    else
        run.completed = false
    end
end

function DungeonTracker:IsBossKilledInActiveRun(dataID, bossIndex)
    if not dataID or not bossIndex then return false end
    local run = self:GetActiveRun()
    if not run or not run.bossKills or run.isFarmSession then return false end
    if run.dataID ~= dataID then
        local isSameGroup = false
        if run.instMapID and MULTI_WING_GROUPS[run.instMapID] then
            for _, w in ipairs(MULTI_WING_GROUPS[run.instMapID].wings) do
                if w.key == dataID then
                    isSameGroup = true
                    break
                end
            end
        end
        if not isSameGroup then return false end
    end
    return self:GetBossKillTime(run, dataID, bossIndex) ~= nil
end

function DungeonTracker:NotifyMapsOfBossKillChange()
    local wmd = Prettier.WorldMapDungeon
    if wmd and wmd.mainView and wmd.mainView:IsShown() then
        if wmd.RenderMap then pcall(wmd.RenderMap, wmd, wmd.currentFloor, true) end
        if wmd.RefreshSidePanel then pcall(wmd.RefreshSidePanel, wmd) end
    end
    local mf = Prettier.MapFrame
    if mf and mf.frame and mf.frame:IsShown() and mf.RenderMap then
        pcall(mf.RenderMap, mf, mf.currentFloor, true)
    end
end

function DungeonTracker:MarkBossKilled(dataID, bossIndex)
    local run = self:GetActiveRun()
    if not run then return false end
    if dataID and run.dataID ~= dataID then
        -- If inside a multi-wing instance and a boss from another wing of the same instance died, switch wing automatically
        if run.instMapID and MULTI_WING_GROUPS[run.instMapID] then
            for _, w in ipairs(MULTI_WING_GROUPS[run.instMapID].wings) do
                if w.key == dataID then
                    run.dataID = dataID
                    break
                end
            end
        end
        if run.dataID ~= dataID then return false end
    end
    local targetDataID = dataID or run.dataID
    if self:GetBossKillTime(run, targetDataID, bossIndex) then return false end

    self:SetBossKillTime(run, targetDataID, bossIndex, math.max(1, math.floor(run.elapsed or 0)))
    run.suppressedInHistory = nil
    if Prettier.GetBossKillKey then
        local bKey = Prettier:GetBossKillKey(run.dataID, bossIndex)
        if bKey then
            if Prettier.RecordBossKillOnce then
                Prettier:RecordBossKillOnce(bKey)
            else
                local db2 = EnsureDB()
                db2.bossKills = db2.bossKills or {}
                db2.bossKills[bKey] = (db2.bossKills[bKey] or 0) + 1
                if Prettier.ApplyBossSearchBadges then
                    pcall(Prettier.ApplyBossSearchBadges, Prettier)
                end
            end
        end
    end
    self:CheckCompletionState(run)
    self:SyncActiveRunToHistory(true)
    self:RefreshUI()
    self:NotifyMapsOfBossKillChange()
    return true
end

function DungeonTracker:RecordBossKillByNpcOrName(npcID, mobName, encounterID)
    local canTrack, run = self:CanTrackLiveStats()
    if not canTrack or not run or not run.dataID then return end

    -- 1. Check direct EncounterID mapping first (works across all client languages)
    if encounterID and ENCOUNTER_ID_MAP[encounterID] then
        local mappedDataID, mappedEngName = ENCOUNTER_ID_MAP[encounterID][1], ENCOUNTER_ID_MAP[encounterID][2]
        if run.instMapID and MULTI_WING_GROUPS[run.instMapID] and run.dataID ~= mappedDataID then
            run.dataID = mappedDataID
        end
        if run.dataID == mappedDataID then
            local _, bosses = self:GetInstanceTitleAndBosses(run.dataID)
            local normTarget = NormalizeName(mappedEngName)
            for _, b in ipairs(bosses) do
                if NormalizeName(b.englishName) == normTarget or NormalizeName(b.name) == normTarget then
                    self:MarkBossKilled(run.dataID, b.bossIndex)
                    return
                end
            end
        end
    end

    -- 2. Check multi-wing trash/boss NPC signature to auto-switch wing if needed
    if npcID and WING_SIGNATURE_NPCS[npcID] and run.instMapID and MULTI_WING_GROUPS[run.instMapID] then
        local wingKey = WING_SIGNATURE_NPCS[npcID]
        if run.dataID ~= wingKey then
            run.dataID = wingKey
            self:CheckCompletionState(run)
            self:RefreshUI()
        end
    end

    -- 3. Check bosses of current dungeon (and sibling wings if in a multi-wing instance)
    local candidateDataIDs = { run.dataID }
    if run.instMapID and MULTI_WING_GROUPS[run.instMapID] then
        for _, w in ipairs(MULTI_WING_GROUPS[run.instMapID].wings) do
            if w.key ~= run.dataID then
                candidateDataIDs[#candidateDataIDs + 1] = w.key
            end
        end
    end

    local normMobName = mobName and NormalizeName(mobName) or nil
    for _, dID in ipairs(candidateDataIDs) do
        local _, bosses = self:GetInstanceTitleAndBosses(dID)
        for _, b in ipairs(bosses) do
            if npcID then
                for _, id in ipairs(b.npcIDs) do
                    if id == npcID then
                        self:MarkBossKilled(dID, b.bossIndex)
                        return
                    end
                end
            end
            if normMobName and normMobName ~= "" then
                if NormalizeName(b.name) == normMobName or NormalizeName(b.englishName) == normMobName then
                    self:MarkBossKilled(dID, b.bossIndex)
                    return
                end
            end
        end
    end

    -- 4. If the active run is using an unrecognized fallback name, try identifying the dungeon from the boss npcID
    if npcID then
        local modData = self:EnsureDungeonsModuleLoaded()
        if modData and not modData[run.dataID] then
            for key, iniTab in pairs(modData) do
                if type(iniTab) == "table" and key ~= "WorldBosses" and type(iniTab.items) == "table" then
                    local _, bosses = self:GetInstanceTitleAndBosses(key)
                    for _, b in ipairs(bosses) do
                        for _, id in ipairs(b.npcIDs) do
                            if id == npcID then
                                run.dataID = key
                                LearnInstanceMapID(run.instMapID, key)
                                self:MarkBossKilled(key, b.bossIndex)
                                return
                            end
                        end
                    end
                end
            end
        end
    end
end

-- Automatically detects if a looted/rolled item uniquely belongs to a boss in the active dungeon
function DungeonTracker:CheckBossKillByLootItem(itemID)
    itemID = tonumber(itemID)
    if not itemID or itemID <= 0 then return end
    local canTrack, run = self:CanTrackLiveStats()
    if not canTrack or not run or not run.dataID then return end

    local _, bosses = self:GetInstanceTitleAndBosses(run.dataID)
    local ownerBossIndex = nil
    for _, b in ipairs(bosses) do
        local bTab = b.rawTab
        if type(bTab) == "table" then
            for k, v in pairs(bTab) do
                if type(k) == "number" and type(v) == "table" then
                    for _, entry in ipairs(v) do
                        if type(entry) == "table" and entry[2] == itemID then
                            if ownerBossIndex == nil then
                                ownerBossIndex = b.bossIndex
                            elseif ownerBossIndex ~= b.bossIndex then
                                return -- Shared drop across multiple bosses, not unique proof
                            end
                        end
                    end
                end
            end
        end
    end
    if ownerBossIndex then
        self:MarkBossKilled(run.dataID, ownerBossIndex)
    end
end

function DungeonTracker:IsItemInDungeonLoot(dataID, itemID)
    itemID = tonumber(itemID)
    if not dataID or not itemID or itemID <= 0 then return false end
    local modData = self:EnsureDungeonsModuleLoaded()
    local iniTab = modData and modData[dataID]
    if not iniTab or type(iniTab.items) ~= "table" then return false end
    for _, bTab in ipairs(iniTab.items) do
        if type(bTab) == "table" then
            for k, v in pairs(bTab) do
                if type(k) == "number" and type(v) == "table" then
                    for _, entry in ipairs(v) do
                        if type(entry) == "table" and entry[2] == itemID then
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end

function DungeonTracker:AddLootedItem(itemLink, quantity, explicitItemID)
    local canTrack, run = self:CanTrackLiveStats()
    if not canTrack or not run then return end

    itemLink = PlainValue(itemLink)
    local itemID = tonumber(PlainValue(explicitItemID))
    if not itemID and type(itemLink) == "string" then
        itemID = tonumber(itemLink:match("item:(%d+)"))
    end
    if not itemID or itemID <= 0 then return end
    quantity = math.max(1, tonumber(PlainValue(quantity)) or 1)

    self:CheckBossKillByLootItem(itemID)

    run.lootedItems = run.lootedItems or {}

    local iName, iLink, iQuality, _, _, _, _, _, _, iTexture, iSellPrice = SafeGetItemInfo(itemLink or itemID)
    if not iName and itemID then
        iName, iLink, iQuality, _, _, _, _, _, _, iTexture, iSellPrice = SafeGetItemInfo(itemID)
    end
    if not iName and C_Item and C_Item.GetItemNameByID then
        local okN, nVal = pcall(C_Item.GetItemNameByID, itemID)
        if okN and type(PlainValue(nVal)) == "string" and PlainValue(nVal) ~= "" then
            iName = PlainValue(nVal)
        end
    end
    if iQuality == nil and C_Item and C_Item.GetItemQualityByID then
        local okQ, qVal = pcall(C_Item.GetItemQualityByID, itemID)
        if okQ and type(PlainValue(qVal)) == "number" then
            iQuality = PlainValue(qVal)
        end
    end
    if not iTexture and C_Item and C_Item.GetItemInfoInstant then
        local okI, _, _, _, _, instTex = pcall(C_Item.GetItemInfoInstant, itemID)
        if okI and instTex then iTexture = instTex end
    end
    if not iTexture and C_Item and C_Item.GetItemIconByID then
        local okIc, icTex = pcall(C_Item.GetItemIconByID, itemID)
        if okIc and icTex then iTexture = icTex end
    end
    if not iName and C_Item and C_Item.RequestLoadItemDataByID then
        pcall(C_Item.RequestLoadItemDataByID, itemID)
        if C_Timer and C_Timer.After then
            C_Timer.After(0.4, function()
                if DungeonTracker.frame and DungeonTracker.frame:IsShown() then
                    DungeonTracker:RefreshUI()
                end
                if DungeonTracker.statsFrame and DungeonTracker.statsFrame:IsShown() then
                    DungeonTracker:RefreshStatsUI()
                end
            end)
        end
    end
    iName = iName or (type(itemLink) == "string" and itemLink:match("%[(.-)%]")) or ("Item #" .. tostring(itemID))
    iLink = iLink or (type(itemLink) == "string" and itemLink) or ("item:" .. tostring(itemID))
    iQuality = tonumber(iQuality) or 1
    iSellPrice = tonumber(iSellPrice) or 0

    -- Stack with existing entry if already looted in this run, and move to top
    for idx, entry in ipairs(run.lootedItems) do
        if entry.id == itemID then
            entry.count = (entry.count or 1) + quantity
            entry.name = iName or entry.name
            entry.link = iLink or entry.link
            entry.icon = iTexture or entry.icon
            entry.quality = iQuality or entry.quality
            if iSellPrice > 0 then entry.unitPrice = iSellPrice end
            entry.time = math.floor(run.elapsed or 0)
            if idx > 1 then
                table.remove(run.lootedItems, idx)
                table.insert(run.lootedItems, 1, entry)
            end
            run.suppressedInHistory = nil
            self:SyncActiveRunToHistory(true)
            self:RefreshUI()
            return
        end
    end

    table.insert(run.lootedItems, 1, {
        id        = itemID,
        link      = iLink,
        name      = iName,
        icon      = iTexture or "Interface\\Icons\\INV_Misc_QuestionMark",
        quality   = iQuality,
        count     = quantity,
        unitPrice = iSellPrice,
        time      = math.floor(run.elapsed or 0),
    })
    run.suppressedInHistory = nil
    self:SyncActiveRunToHistory(true)
    self:RefreshUI()
end

-- Scans player bags (0..NUM_BAG_SLOTS) and equipped slots (0..19) so equipping/unequipping gear never triggers a false diff
function DungeonTracker:ScanInventoryState()
    local counts = {}
    local links = {}
    local bagDetails = {}

    local maxBag = tonumber(_G.NUM_BAG_SLOTS) or 4
    for bag = 0, maxBag do
        local numSlots = 0
        if C_Container and C_Container.GetContainerNumSlots then
            local ok, n = pcall(C_Container.GetContainerNumSlots, bag)
            if ok and type(PlainValue(n)) == "number" then numSlots = PlainValue(n) end
        elseif _G.GetContainerNumSlots then
            local ok, n = pcall(_G.GetContainerNumSlots, bag)
            if ok and type(PlainValue(n)) == "number" then numSlots = PlainValue(n) end
        end

        for slot = 1, numSlots do
            local itemID, itemLink, stackCount, quality, isBound
            if C_Container and C_Container.GetContainerItemInfo then
                local ok, info = pcall(C_Container.GetContainerItemInfo, bag, slot)
                if ok and type(info) == "table" then
                    itemID = tonumber(PlainValue(info.itemID))
                    itemLink = PlainValue(info.hyperlink)
                    if not itemID and type(itemLink) == "string" then
                        itemID = tonumber(itemLink:match("item:(%d+)"))
                    end
                    stackCount = tonumber(PlainValue(info.stackCount)) or 1
                    quality = tonumber(PlainValue(info.quality))
                    isBound = PlainValue(info.isBound)
                end
                if not itemID and C_Container.GetContainerItemID then
                    local okId, cid = pcall(C_Container.GetContainerItemID, bag, slot)
                    if okId then itemID = tonumber(PlainValue(cid)) end
                end
            elseif _G.GetContainerItemInfo then
                local ok, _, cnt, _, qual, _, _, lnk, _, _, id, bound = pcall(_G.GetContainerItemInfo, bag, slot)
                if ok and id then
                    itemID = tonumber(PlainValue(id))
                    itemLink = PlainValue(lnk)
                    stackCount = tonumber(PlainValue(cnt)) or 1
                    quality = tonumber(PlainValue(qual))
                    isBound = PlainValue(bound)
                end
            end

            if itemID and itemID > 0 then
                counts[itemID] = (counts[itemID] or 0) + stackCount
                if itemLink and not links[itemID] then
                    links[itemID] = itemLink
                end
                local isNewSlot = false
                if C_NewItems and C_NewItems.IsNewItem then
                    local okN, nRes = pcall(C_NewItems.IsNewItem, bag, slot)
                    if okN and PlainValue(nRes) == true then
                        isNewSlot = true
                    end
                end
                local isEquip = false
                if C_Item and C_Item.GetItemInfoInstant then
                    local _, _, _, _, _, classID = C_Item.GetItemInfoInstant(itemID)
                    if classID == 2 or classID == 4 then isEquip = true end
                end
                local curDet = bagDetails[itemID]
                if not curDet then
                    bagDetails[itemID] = {
                        id      = itemID,
                        link    = itemLink,
                        count   = stackCount,
                        quality = quality or 1,
                        isBound = isBound and true or false,
                        isNew   = isNewSlot,
                        isEquip = isEquip,
                    }
                else
                    curDet.count = curDet.count + stackCount
                    if isNewSlot then curDet.isNew = true end
                    if not isBound then curDet.isBound = false end
                end
            end
        end
    end

    if type(GetInventoryItemID) == "function" then
        for invSlot = 0, 19 do
            local okI, eqID = pcall(GetInventoryItemID, "player", invSlot)
            eqID = okI and tonumber(PlainValue(eqID)) or nil
            if eqID and eqID > 0 then
                counts[eqID] = (counts[eqID] or 0) + 1
                local eqLink = nil
                if type(GetInventoryItemLink) == "function" then
                    local okL, lnk = pcall(GetInventoryItemLink, "player", invSlot)
                    eqLink = okL and PlainValue(lnk) or nil
                    if eqLink and not links[eqID] then links[eqID] = eqLink end
                end
                if not bagDetails[eqID] then
                    bagDetails[eqID] = {
                        id         = eqID,
                        link       = eqLink or links[eqID],
                        count      = 1,
                        quality    = 3,
                        isBound    = true,
                        isNew      = false,
                        isEquip    = true,
                        isEquipped = true,
                    }
                end
            end
        end
    end

    return counts, links, bagDetails
end

function DungeonTracker:RecordLootFromSlotCleared(itemID, itemLink, qty)
    if not self:CanTrackLiveStats() then return end
    itemID = tonumber(PlainValue(itemID))
    if not itemID or itemID <= 0 then return end
    qty = math.max(1, tonumber(PlainValue(qty)) or 1)
    self.recentLootSlotAdditions = self.recentLootSlotAdditions or {}
    local now = GetTime and GetTime() or 0
    local prev = self.recentLootSlotAdditions[itemID]
    if prev and (now - prev.time) < 3.0 then
        prev.qty = prev.qty + qty
        prev.time = now
    else
        self.recentLootSlotAdditions[itemID] = { qty = qty, time = now }
    end
    self:AddLootedItem(itemLink or ("item:" .. tostring(itemID)), qty, itemID)
end

local function IsNonLootUIOpen()
    return (MerchantFrame and MerchantFrame:IsShown())
        or (BankFrame and BankFrame:IsShown())
        or (MailFrame and MailFrame:IsShown())
        or (AuctionHouseFrame and AuctionHouseFrame:IsShown())
        or (AuctionFrame and AuctionFrame:IsShown())
        or (TradeFrame and TradeFrame:IsShown())
end

function DungeonTracker:InitOrRecoverBagState()
    local counts, links, bagDetails = self:ScanInventoryState()
    if not self.bagCountsSnapshot then
        self.bagCountsSnapshot = counts
    end

    -- One-time recovery if player is inside a dungeon and items were already looted before /reload
    local isIn = self:ResolveCurrentInstance()
    local run = self:GetActiveRun()
    if isIn and run and not run.isPreview and not run.bagRecoveredV4 and #(run.lootedItems or {}) == 0 then
        local modData = self:EnsureDungeonsModuleLoaded()
        if not modData or not modData[run.dataID] then
            -- Module is still loading; callback will re-run InitOrRecoverBagState once loaded
            return
        end
        run.bagRecoveredV4 = true
        local recovered = {}
        for itemID, det in pairs(bagDetails) do
            if not det.isEquipped then
                local inDungeonTable = self:IsItemInDungeonLoot(run.dataID, itemID)
                local isNewItem = (det.isNew == true)
                local isUnboundGear = (not det.isBound) and det.isEquip and (det.quality or 0) >= 2
                if inDungeonTable or isNewItem or isUnboundGear then
                    recovered[#recovered + 1] = det
                end
            end
        end
        for _, det in ipairs(recovered) do
            self:AddLootedItem(det.link or links[det.id] or ("item:" .. tostring(det.id)), det.count or 1, det.id)
        end
    end
end

function DungeonTracker:ProcessBagSnapshotDiff()
    local counts, links = self:ScanInventoryState()
    if not self.bagCountsSnapshot then
        self.bagCountsSnapshot = counts
        return
    end

    -- Ignore bag additions while buying from a vendor or interacting with bank/mail/auction/trade
    if IsNonLootUIOpen() then
        self.bagCountsSnapshot = counts
        return
    end

    local now = GetTime and GetTime() or 0
    local recentSlot = self.recentLootSlotAdditions

    if self:CanTrackLiveStats() then
        for itemID, newCount in pairs(counts) do
            local oldCount = self.bagCountsSnapshot[itemID] or 0
            if newCount > oldCount then
                local gained = newCount - oldCount
                -- Dedup if LOOT_SLOT_CLEARED already added this exact item within the last 3 seconds
                if recentSlot and recentSlot[itemID] then
                    if (now - recentSlot[itemID].time) < 3.0 and recentSlot[itemID].qty > 0 then
                        local consume = math.min(gained, recentSlot[itemID].qty)
                        gained = gained - consume
                        recentSlot[itemID].qty = recentSlot[itemID].qty - consume
                    else
                        recentSlot[itemID] = nil
                    end
                end
                if gained > 0 then
                    self:AddLootedItem(links[itemID] or ("item:" .. tostring(itemID)), gained, itemID)
                end
            end
        end
    end

    self.bagCountsSnapshot = counts
end

-- =========================================================================
-- 3. UI Creation & Layout (Prettier Dark-Gold / Tavern Style)
-- =========================================================================
function DungeonTracker:CreateFrame()
    if self.frame then return self.frame end
    if not EnsureThemeRefs() then return nil end

    local L = GetL()
    local db = EnsureDB()

    local frame = CreateFrame("Frame", "AtlasLootJournal_Prettier_DungeonTracker", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    frame:SetSize(316, 396)
    frame:SetFrameStrata("MEDIUM")
    frame:SetFrameLevel(35)
    frame:SetClampedToScreen(true)
    frame:SetClampRectInsets(0, 0, 22, 0)
    frame:SetMovable(true)
    frame:EnableMouse(true)

    Utils.SetBackdrop(frame, Media.Backdrops.Row, { 0.05, 0.05, 0.06, 0.95 }, Colors.AccentGold)
    frame:Hide()
    self.frame = frame

    -- Top Brand Tab ("AtlasLoot Prettier Journal") docked above the tracker frame
    local brandTab = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    brandTab:SetFrameLevel(math.max(1, frame:GetFrameLevel() - 2))
    brandTab:SetPoint("BOTTOM", frame, "TOP", 0, -2)
    Utils.SetBackdrop(brandTab, Media.Backdrops.Row, { 0.05, 0.05, 0.06, 0.96 }, Colors.AccentGold)

    local brandPill = CreateFrame("Frame", nil, brandTab, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    brandPill:SetFrameLevel(brandTab:GetFrameLevel() + 1)
    brandPill:SetPoint("TOPLEFT", brandTab, "TOPLEFT", 3, -3)
    brandPill:SetPoint("BOTTOMRIGHT", brandTab, "BOTTOMRIGHT", -3, 3)
    Utils.SetBackdrop(brandPill, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local brandText = brandPill:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    local brandFontPath, _, brandFontFlags = brandText:GetFont()
    if brandFontPath then
        brandText:SetFont(brandFontPath, 10, brandFontFlags)
    end
    local tg = Colors.TextGold or { 1.0, 0.82, 0.0, 1.0 }
    brandText:SetTextColor(tg[1] or 1.0, tg[2] or 0.82, tg[3] or 0.0, tg[4] or 1.0)
    brandText:SetPoint("CENTER", brandPill, "CENTER", 0, 0)
    brandText:SetText("AtlasLoot Prettier Journal")

    local brandTextW = math.ceil(brandText:GetStringWidth() or 136)
    brandTab:SetSize(brandTextW + 24, 23)
    brandTab.Pill = brandPill
    brandTab.Text = brandText
    frame.BrandTab = brandTab

    local function SaveTrackerPosition()
        local db2 = EnsureDB()
        local curScale = frame:GetScale() or 1.0
        db2.dungeonTrackerScale = curScale
        if frame:GetLeft() and frame:GetTop() then
            local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
            local effScale = frame:GetEffectiveScale() or (curScale * uipScale)
            local screenLeft = frame:GetLeft() * effScale
            local screenTop = frame:GetTop() * effScale
            local anchorX = (screenLeft / uipScale) / curScale
            local anchorY = (screenTop / uipScale) / curScale
            frame:ClearAllPoints()
            frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)
            db2.dungeonTrackerPos = {
                point      = "TOPLEFT",
                relPoint   = "BOTTOMLEFT",
                x          = anchorX,
                y          = anchorY,
                screenLeft = screenLeft,
                screenTop  = screenTop,
            }
        else
            local point, _, relPoint, x, y = frame:GetPoint(1)
            if point then
                db2.dungeonTrackerPos = { point = point, relPoint = relPoint or point, x = x or 22, y = y or -165 }
            end
        end
    end
    self.SaveTrackerPosition = SaveTrackerPosition

    local function RestoreTrackerPositionAndScale()
        local db2 = EnsureDB()
        local savedScale = tonumber(db2.dungeonTrackerScale) or 1.0
        savedScale = math.max(0.60, math.min(1.60, savedScale))
        frame:SetScale(savedScale)

        local pos2 = db2.dungeonTrackerPos or { point = "TOPLEFT", relPoint = "TOPLEFT", x = 22, y = -165 }
        frame:ClearAllPoints()
        if pos2.screenLeft and pos2.screenTop then
            local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
            local anchorX = (pos2.screenLeft / uipScale) / savedScale
            local anchorY = (pos2.screenTop / uipScale) / savedScale
            frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)
        else
            frame:SetPoint(pos2.point or "TOPLEFT", UIParent, pos2.relPoint or "TOPLEFT", pos2.x or 22, pos2.y or -165)
        end
        if frame.HeaderBar and frame.HeaderBar.ScaleBtn and frame.HeaderBar.ScaleBtn.Text then
            frame.HeaderBar.ScaleBtn.Text:SetText(string.format("|cffffd100%d%%|r", math.floor(savedScale * 100 + 0.5)))
        end
    end
    self.RestoreTrackerPositionAndScale = RestoreTrackerPositionAndScale

    RestoreTrackerPositionAndScale()

    local function ApplyTrackerScale(desiredScale, refScreenLeft, refScreenTop)
        local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
        local newScale = math.max(0.60, math.min(1.60, tonumber(desiredScale) or 1.0))
        newScale = math.floor(newScale * 100 + 0.5) / 100

        local effScaleNow = frame:GetEffectiveScale() or (newScale * uipScale)
        local curLeft = refScreenLeft or ((frame:GetLeft() or 22) * effScaleNow)
        local curTop = refScreenTop or ((frame:GetTop() or 800) * effScaleNow)

        frame:SetScale(newScale)
        local anchorX = (curLeft / uipScale) / newScale
        local anchorY = (curTop / uipScale) / newScale
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)

        local db2 = EnsureDB()
        db2.dungeonTrackerScale = newScale
        db2.dungeonTrackerPos = {
            point      = "TOPLEFT",
            relPoint   = "BOTTOMLEFT",
            x          = anchorX,
            y          = anchorY,
            screenLeft = curLeft,
            screenTop  = curTop,
        }
        if frame.HeaderBar and frame.HeaderBar.ScaleBtn and frame.HeaderBar.ScaleBtn.Text then
            frame.HeaderBar.ScaleBtn.Text:SetText(string.format("|cffffd100%d%%|r", math.floor(newScale * 100 + 0.5)))
        end
        return newScale
    end
    self.ApplyTrackerScale = ApplyTrackerScale

    -- ---------------------------------------------------------------------
    -- A. Top Header Bar (Dungeon Icon + Title + Minimize & Close Buttons)
    -- ---------------------------------------------------------------------
    local headerBar = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 4, -4)
    headerBar:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
    headerBar:SetHeight(26)
    Utils.SetBackdrop(headerBar, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
    headerBar:EnableMouse(true)
    frame.HeaderBar = headerBar

    local headerIcon = headerBar:CreateTexture(nil, "ARTWORK")
    headerIcon:SetSize(16, 16)
    headerIcon:SetPoint("LEFT", headerBar, "LEFT", 7, 0)
    headerIcon:SetTexture("Interface\\Icons\\INV_Misc_Head_Dragon_01")
    headerIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    headerBar.Icon = headerIcon
    headerBar.IconBorder = Utils.ApplyIconBorder(headerIcon, nil, 16)

    local closeBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(18, 18)
    closeBtn:SetPoint("RIGHT", headerBar, "RIGHT", -4, 0)
    Utils.SetBackdrop(closeBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local closeTxt = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    closeTxt:SetPoint("CENTER", 0, 0)
    closeTxt:SetText("|cffff6060×|r")
    closeBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.CloseTooltip, 1, 0.82, 0, 1, true)
        GameTooltip:Show()
    end)
    closeBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    closeBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_CLOSE or 851)
        EnsureDB().dungeonTrackerOpen = false
        frame:Hide()
    end)
    headerBar.CloseBtn = closeBtn

    local minBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    minBtn:SetSize(18, 18)
    minBtn:SetPoint("RIGHT", closeBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(minBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local minTxt = minBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    minTxt:SetPoint("CENTER", 0, 0)
    minTxt:SetText("|cffffd100—|r")
    minBtn.Text = minTxt
    minBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.MinimizeTooltip, 1, 0.82, 0, 1, true)
        GameTooltip:Show()
    end)
    minBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    minBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.isMinimized = not DungeonTracker.isMinimized
        EnsureDB().dungeonTrackerMinimized = DungeonTracker.isMinimized
        DungeonTracker:RefreshUI()
    end)
    headerBar.MinBtn = minBtn

    local function ShowScaleTooltip(owner)
        local L2 = GetL()
        local pct = math.floor((frame:GetScale() or 1.0) * 100 + 0.5)
        GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(L2.ScaleTooltipTitle, 1, 0.82, 0)
        GameTooltip:AddLine(string.format(L2.ScaleTooltipCur, pct), 0.9, 0.9, 0.9)
        GameTooltip:AddLine(L2.ScaleTooltipSub, 0.75, 0.75, 0.78, true)
        GameTooltip:Show()
    end

    -- Quick Statistics & Run History Button in Tracker Header Bar
    local statsBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    statsBtn:SetSize(20, 18)
    statsBtn:SetPoint("RIGHT", minBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(statsBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local statsIc = statsBtn:CreateTexture(nil, "ARTWORK")
    statsIc:SetSize(12, 12)
    statsIc:SetPoint("CENTER", 0, 0)
    statsIc:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    statsIc:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    statsBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.StatsWindowTitle, 1, 0.82, 0)
        GameTooltip:AddLine(L2.StatsBtnTooltip, 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    statsBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    statsBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker:ToggleStats()
    end)
    headerBar.StatsBtn = statsBtn

    -- Quick Dungeon Map Button in Tracker Header Bar (left of Statistics button)
    local mapBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    mapBtn:SetSize(20, 18)
    mapBtn:SetPoint("RIGHT", statsBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(mapBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local mapIc = mapBtn:CreateTexture(nil, "ARTWORK")
    mapIc:SetSize(12, 12)
    mapIc:SetPoint("CENTER", 0, 0)
    mapIc:SetTexture("Interface\\Icons\\INV_Misc_Map02")
    mapIc:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    mapBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.MapBtnTooltipTitle or "Open Dungeon Map", 1, 0.82, 0)
        GameTooltip:AddLine(L2.MapBtnTooltipSub or "Opens the interactive map for this dungeon directly in the Journal.", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    mapBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    mapBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        local dispID = DungeonTracker:GetDisplayedDataID()
        local isIn, curDataID = DungeonTracker:ResolveCurrentInstance()
        local targetDataID = dispID or (isIn and curDataID)
        if targetDataID then
            DungeonTracker:OpenDungeonMapInJournal(targetDataID)
        end
    end)
    headerBar.MapBtn = mapBtn

    -- Quick Open-World Farm Session Button in Tracker Header Bar (left of Map button)
    local farmBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    farmBtn:SetSize(20, 18)
    farmBtn:SetPoint("RIGHT", mapBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(farmBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.16, 0.94 }, { 0.24, 0.72, 0.50, 0.90 })
    local farmIc = farmBtn:CreateTexture(nil, "ARTWORK")
    farmIc:SetSize(12, 12)
    farmIc:SetPoint("CENTER", 0, 0)
    farmIc:SetTexture("Interface\\Icons\\INV_Misc_Bag_10")
    farmIc:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    farmBtn.Icon = farmIc
    farmBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        local run = DungeonTracker:GetActiveRun()
        local isFarmActive = (run and run.isFarmSession and not run.completed) and true or false
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.12, 0.34, 0.24, 1 }, { 0.42, 0.94, 0.70, 1 })
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        if isFarmActive then
            GameTooltip:SetText(L2.FarmDlgSaveTitle or "Save Farm Session", 0.43, 0.94, 0.75)
            GameTooltip:AddLine(L2.FarmBtnSaveTip or "Click to name & save current Farm Session to Statistics.", 0.9, 0.9, 0.9, true)
        else
            GameTooltip:SetText(L2.FarmDlgStartTitle or "Start New Farm Session", 0.43, 0.94, 0.75)
            GameTooltip:AddLine(L2.FarmBtnStartTip or "Start a new Open-World Farm Session (tracks Timer, Gold, Loot, XP & Kills outside instances).", 0.9, 0.9, 0.9, true)
        end
        GameTooltip:Show()
    end)
    farmBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        local run = DungeonTracker:GetActiveRun()
        local isFarmActive = (run and run.isFarmSession and not run.completed) and true or false
        if isFarmActive then
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.10, 0.30, 0.21, 0.98 }, { 0.38, 0.92, 0.66, 1 })
        else
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.16, 0.94 }, { 0.24, 0.72, 0.50, 0.90 })
        end
    end)
    farmBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        local run = DungeonTracker:GetActiveRun()
        if run and run.isFarmSession and not run.completed then
            DungeonTracker:ShowFarmSessionDialog("save")
        else
            DungeonTracker:ShowFarmSessionDialog("start")
        end
    end)
    headerBar.FarmBtn = farmBtn

    -- Dedicated Drag Handle Button (ONLY way to move the tracker window, right next to the dropdown)
    local dragBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    dragBtn:SetSize(18, 18)
    dragBtn:SetPoint("RIGHT", farmBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(dragBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local dragIc = dragBtn:CreateTexture(nil, "ARTWORK")
    dragIc:SetSize(12, 12)
    dragIc:SetPoint("CENTER", 0, 0)
    dragIc:SetTexture("Interface\\Cursor\\UI-Cursor-Move")
    dragBtn.Icon = dragIc
    dragBtn:SetScript("OnEnter", function(selfBtn)
        local isDE = IsGermanLocale()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(isDE and "Fenster verschieben" or "Move Window", 1, 0.82, 0)
        GameTooltip:AddLine(isDE and "Gedrückt halten & ziehen, um den Tracker zu verschieben." or "Hold & drag to move the tracker window.", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    dragBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    local demoClickCount = 0
    local demoLastClickTime = 0
    local dragDownX, dragDownY = nil, nil
    dragBtn:SetScript("OnMouseDown", function(_, mouseBtn)
        if mouseBtn == "LeftButton" then
            if GetCursorPosition then
                dragDownX, dragDownY = GetCursorPosition()
            else
                dragDownX, dragDownY = nil, nil
            end
            frame:StartMoving()
        end
    end)
    dragBtn:SetScript("OnMouseUp", function(_, mouseBtn)
        if mouseBtn == "LeftButton" then
            frame:StopMovingOrSizing()
            SaveTrackerPosition()

            local moved = false
            if dragDownX and dragDownY and GetCursorPosition then
                local upX, upY = GetCursorPosition()
                if math.abs(upX - dragDownX) > 6 or math.abs(upY - dragDownY) > 6 then
                    moved = true
                end
            end
            dragDownX, dragDownY = nil, nil

            if moved then
                demoClickCount = 0
                demoLastClickTime = 0
            else
                local now = GetTime and GetTime() or 0
                if demoLastClickTime > 0 and (now - demoLastClickTime) <= 0.75 then
                    demoClickCount = demoClickCount + 1
                else
                    demoClickCount = 1
                end
                demoLastClickTime = now

                if demoClickCount >= 10 then
                    demoClickCount = 0
                    demoLastClickTime = 0
                    DungeonTracker:LoadGnomereganDemoData()
                end
            end
        end
    end)
    headerBar.DragBtn = dragBtn

    -- Return to Current Instance Button (only visible when inside an instance and browsing another one)
    local returnBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    returnBtn:SetSize(20, 18)
    returnBtn:SetPoint("RIGHT", dragBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(returnBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.17, 0.96 }, { 0.24, 0.72, 0.54, 0.95 })
    local retIc = returnBtn:CreateTexture(nil, "ARTWORK")
    retIc:SetSize(12, 12)
    retIc:SetPoint("CENTER", 0, 0)
    retIc:SetTexture("Interface\\Buttons\\UI-RefreshButton")
    retIc:SetVertexColor(0.43, 0.94, 0.75, 1)
    returnBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.12, 0.32, 0.25, 1 }, { 0.42, 0.92, 0.72, 1 })
        local _, curDataID = DungeonTracker:ResolveCurrentInstance()
        local curTitle = curDataID and select(1, DungeonTracker:GetInstanceTitleAndBosses(curDataID)) or ""
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.ReturnInstTitle or "Return to Current Instance", 0.43, 0.94, 0.75)
        GameTooltip:AddLine(string.format(L2.ReturnInstSub or "Jump back to: %s", curTitle), 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    returnBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.17, 0.96 }, { 0.24, 0.72, 0.54, 0.95 })
    end)
    returnBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.viewOverrideDataID = nil
        DungeonTracker:HideInstancePicker()
        DungeonTracker:RefreshUI()
    end)
    returnBtn:Hide()
    headerBar.ReturnBtn = returnBtn

    -- Clickable Instance Selector Title Button (Styled Dropdown Box)
    local titleBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    titleBtn:SetPoint("LEFT", headerIcon, "RIGHT", 5, 0)
    titleBtn:SetPoint("RIGHT", dragBtn, "LEFT", -3, 0)
    titleBtn:SetHeight(18)
    Utils.SetBackdrop(titleBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local titleArrow = titleBtn:CreateTexture(nil, "OVERLAY")
    titleArrow:SetSize(13, 13)
    titleArrow:SetPoint("RIGHT", titleBtn, "RIGHT", -3, 0)
    titleArrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
    titleArrow:SetVertexColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.9)
    titleBtn.Arrow = titleArrow

    local headerTitle = titleBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    headerTitle:SetPoint("LEFT", titleBtn, "LEFT", 6, 0)
    headerTitle:SetPoint("RIGHT", titleArrow, "LEFT", -3, 0)
    headerTitle:SetJustifyH("LEFT")
    headerTitle:SetWordWrap(false)
    headerTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    headerBar.Title = headerTitle
    headerBar.TitleBtn = titleBtn

    titleBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.SwitchInstTitle or "Switch Displayed Instance", 1, 0.82, 0)
        GameTooltip:AddLine(L2.SwitchInstSub or "Click to browse another dungeon or raid.", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    titleBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    titleBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker:ToggleInstancePicker()
    end)

    -- ---------------------------------------------------------------------
    -- B. Timer & Reset Bar (Always visible even when minimized)
    -- ---------------------------------------------------------------------
    local timerBar = CreateFrame("Frame", nil, frame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    timerBar:SetPoint("TOPLEFT", headerBar, "BOTTOMLEFT", 0, -3)
    timerBar:SetPoint("TOPRIGHT", headerBar, "BOTTOMRIGHT", 0, -3)
    timerBar:SetHeight(26)
    Utils.SetBackdrop(timerBar, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
    frame.TimerBar = timerBar

    -- 3 compact, text-only transport buttons right next to the timer: [ Starten/Weiter/Pause ] [ Stoppen ] [ Reset ]
    local function CreateTimerCtrlBtn(width, textColor)
        local btn = CreateFrame("Button", nil, timerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(width, 20)
        Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        local txt = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        txt:SetPoint("CENTER", btn, "CENTER", 0, 0)
        txt:SetJustifyH("CENTER")
        txt:SetWordWrap(false)
        txt:SetTextColor(textColor[1], textColor[2], textColor[3], 1)
        btn.Text = txt
        return btn
    end

    local resetBtn = CreateTimerCtrlBtn(44, Colors.AccentGold)
    resetBtn:SetPoint("RIGHT", timerBar, "RIGHT", -3, 0)
    resetBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.CtrlResetTitle or "Reset (Paused)", 1, 0.82, 0)
        GameTooltip:AddLine(L2.CtrlResetSub or "Reset values to 0 (stays paused until Start).", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    resetBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    resetBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker:ResetCurrentRun(false)
    end)
    timerBar.ResetBtn = resetBtn

    local stopBtn = CreateTimerCtrlBtn(54, { 1.0, 0.55, 0.55 })
    stopBtn:SetPoint("RIGHT", resetBtn, "LEFT", -3, 0)
    stopBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.28, 0.10, 0.10, 1 }, { 0.92, 0.38, 0.38, 1 })
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.CtrlStopTitle or "Stop & Save", 1.0, 0.48, 0.48)
        GameTooltip:AddLine(L2.CtrlStopSub or "End current session & save to Statistics.", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    stopBtn:SetScript("OnLeave", function()
        GameTooltip:Hide()
        DungeonTracker:RefreshTimerDisplay()
    end)
    stopBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker:StopCurrentSession()
    end)
    timerBar.StopBtn = stopBtn

    local playBtn = CreateTimerCtrlBtn(52, { 0.43, 0.94, 0.75 })
    playBtn:SetPoint("RIGHT", stopBtn, "LEFT", -3, 0)
    playBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        local isRunning = DungeonTracker:CanTrackLiveStats()
        if isRunning then
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.30, 0.22, 0.06, 1 }, { 1.0, 0.78, 0.22, 1 })
        else
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.12, 0.32, 0.25, 1 }, { 0.42, 0.92, 0.72, 1 })
        end
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        if isRunning then
            GameTooltip:SetText(L2.CtrlPauseTitle or "Pause", 1.0, 0.75, 0.20)
            GameTooltip:AddLine(L2.CtrlPauseSub or "Pause timer & tracking without resetting.", 0.9, 0.9, 0.9, true)
        else
            GameTooltip:SetText(L2.CtrlPlayTitle or "Start / Resume", 0.43, 0.94, 0.75)
            GameTooltip:AddLine(L2.CtrlPlaySub or "Start or resume timer & live tracking.", 0.9, 0.9, 0.9, true)
        end
        GameTooltip:Show()
    end)
    playBtn:SetScript("OnLeave", function()
        GameTooltip:Hide()
        DungeonTracker:RefreshTimerDisplay()
    end)
    playBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker:TogglePlayPause()
    end)
    timerBar.PlayBtn = playBtn

    local timerHitBtn = CreateFrame("Button", nil, timerBar)
    timerHitBtn:SetPoint("TOPLEFT", timerBar, "TOPLEFT", 6, 0)
    timerHitBtn:SetPoint("BOTTOMLEFT", timerBar, "BOTTOMLEFT", 6, 0)
    timerHitBtn:SetPoint("RIGHT", playBtn, "LEFT", -4, 0)
    timerHitBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    local clockIcon = timerHitBtn:CreateTexture(nil, "ARTWORK")
    clockIcon:SetSize(14, 14)
    clockIcon:SetPoint("LEFT", timerHitBtn, "LEFT", 2, 0)
    clockIcon:SetTexture("Interface\\Icons\\INV_Misc_PocketWatch_01")
    clockIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local timerText = timerHitBtn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    timerText:SetPoint("LEFT", clockIcon, "RIGHT", 5, 0)
    timerText:SetJustifyH("LEFT")
    timerBar.TimerText = timerText

    local timerStatusText = timerHitBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    timerStatusText:SetPoint("LEFT", timerText, "RIGHT", 5, 0)
    timerStatusText:SetPoint("RIGHT", timerHitBtn, "RIGHT", -2, 0)
    timerStatusText:SetJustifyH("LEFT")
    timerStatusText:SetWordWrap(false)
    timerBar.StatusText = timerStatusText

    timerHitBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.TimerTooltipTitle, 1, 0.82, 0)
        GameTooltip:AddLine(L2.TimerTooltipSub, 0.85, 0.85, 0.85, true)
        GameTooltip:Show()
    end)
    timerHitBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    timerHitBtn:SetScript("OnClick", function(_, mouseBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if mouseBtn == "RightButton" then
            DungeonTracker:ResetCurrentRun(false)
        else
            DungeonTracker:TogglePlayPause()
        end
    end)

    -- ---------------------------------------------------------------------
    -- C. Body Container (Hidden when minimized)
    -- ---------------------------------------------------------------------
    local body = CreateFrame("Frame", nil, frame)
    body:SetPoint("TOPLEFT", timerBar, "BOTTOMLEFT", 0, -4)
    body:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -4, 4)
    frame.Body = body

    -- Optional Wing Switcher Bar (only shown inside Scarlet Monastery, Dire Maul, Blackrock Spire)
    local wingBar = CreateFrame("Frame", nil, body)
    wingBar:SetPoint("TOPLEFT", body, "TOPLEFT", 0, 0)
    wingBar:SetPoint("TOPRIGHT", body, "TOPRIGHT", 0, 0)
    wingBar:SetHeight(20)
    wingBar:Hide()
    body.WingBar = wingBar

    -- C1. Boss Portraits Section
    local bossBox = CreateFrame("Frame", nil, body, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    bossBox:SetPoint("TOPLEFT", body, "TOPLEFT", 0, 0)
    bossBox:SetPoint("TOPRIGHT", body, "TOPRIGHT", 0, 0)
    bossBox:SetHeight(72)
    Utils.SetBackdrop(bossBox, Media.Backdrops.Row, Colors.Element, Colors.Border)
    body.BossBox = bossBox

    local bossHeader = bossBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    bossHeader:SetPoint("TOPLEFT", bossBox, "TOPLEFT", 8, -6)
    bossHeader:SetPoint("TOPRIGHT", bossBox, "TOPRIGHT", -8, -6)
    bossHeader:SetJustifyH("LEFT")
    bossBox.HeaderText = bossHeader

    local bossGrid = CreateFrame("Frame", nil, bossBox)
    bossGrid:SetPoint("TOPLEFT", bossBox, "TOPLEFT", 8, -24)
    bossGrid:SetPoint("TOPRIGHT", bossBox, "TOPRIGHT", -8, -24)
    bossGrid:SetHeight(42)
    bossBox.Grid = bossGrid

    -- C2. Stats Grid (Rohgold, Erfahrung, Beutewert, Kills/Tode + Start-Gold & Gesamt-Bilanz)
    local statsBox = CreateFrame("Frame", nil, body)
    statsBox:SetPoint("TOPLEFT", bossBox, "BOTTOMLEFT", 0, -4)
    statsBox:SetPoint("TOPRIGHT", bossBox, "BOTTOMRIGHT", 0, -4)
    statsBox:SetHeight(78)
    body.StatsBox = statsBox

    local function ShowGoldBreakdownTooltip(owner, targetRun, isLiveRun)
        local r = targetRun or DungeonTracker:GetActiveRun()
        if not r then return end
        local L2 = GetL()
        local rawG = r.rawGold or 0
        local lootVal = DungeonTracker:GetRunTotalLootValue(r)
        local totalProfit = rawG + lootVal
        local curWallet = (GetMoney and tonumber(PlainValue(GetMoney()))) or 0
        local startM = r.startMoney
        if startM == nil then
            startM = isLiveRun and math.max(0, curWallet - rawG) or 0
        end
        local projectedEnd = startM + totalProfit

        GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(L2.GoldBalanceTitle, 1, 0.82, 0)
        GameTooltip:AddDoubleLine(L2.GoldTipStart, FormatMoneyCompact(startM), 0.85, 0.85, 0.88, 1, 1, 1)
        if isLiveRun then
            GameTooltip:AddDoubleLine(L2.GoldTipCurrent, FormatMoneyCompact(curWallet), 0.85, 0.85, 0.88, 1, 1, 1)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine(L2.GoldTipRaw, "+" .. FormatMoneyCompact(rawG), 0.75, 0.95, 0.75, 1, 1, 1)
        GameTooltip:AddDoubleLine(L2.GoldTipVendor, "+" .. FormatMoneyCompact(lootVal), 0.75, 0.95, 0.75, 1, 1, 1)
        GameTooltip:AddDoubleLine(L2.GoldTipTotalProfit, "|cff40ff40+|r" .. FormatMoneyCompact(totalProfit), 1, 0.82, 0, 1, 1, 1)
        GameTooltip:AddDoubleLine(L2.GoldTipProjected, FormatMoneyCompact(projectedEnd), 0.55, 0.90, 1.0, 1, 1, 1)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L2.GoldTipClickHint, 0.72, 0.78, 0.88, true)
        GameTooltip:Show()
    end
    self.ShowGoldBreakdownTooltip = ShowGoldBreakdownTooltip

    local function ToggleGoldBalanceMode()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.goldBalanceMode = (DungeonTracker.goldBalanceMode == 0) and 1 or 0
        DungeonTracker:RefreshUI()
        if DungeonTracker.statsFrame and DungeonTracker.statsFrame:IsShown() then
            DungeonTracker:RefreshStatsUI()
        end
    end

    local function CreateStatCard(parent, iconPath, col, row)
        local card = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        card:SetSize(152, 24)
        card:SetPoint("TOPLEFT", parent, "TOPLEFT", col * 156, -row * 26)
        Utils.SetBackdrop(card, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        card:EnableMouse(true)

        local ic = card:CreateTexture(nil, "ARTWORK")
        ic:SetSize(14, 14)
        ic:SetPoint("LEFT", card, "LEFT", 6, 0)
        ic:SetTexture(iconPath)
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        card.Icon = ic

        local lbl = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lbl:SetPoint("LEFT", ic, "RIGHT", 5, 0)
        lbl:SetPoint("RIGHT", card, "RIGHT", -5, 0)
        lbl:SetJustifyH("LEFT")
        lbl:SetWordWrap(false)
        card.Text = lbl

        return card
    end

    statsBox.GoldCard  = CreateStatCard(statsBox, "Interface\\Icons\\INV_Misc_Coin_01", 0, 0)
    statsBox.XPCard    = CreateStatCard(statsBox, "Interface\\Icons\\Spell_Holy_EmpowerChampion", 1, 0)
    statsBox.ValueCard = CreateStatCard(statsBox, "Interface\\Icons\\INV_Misc_Bag_10_Blue", 0, 1)
    statsBox.KillsCard = CreateStatCard(statsBox, "Interface\\Icons\\Ability_DualWield", 1, 1)

    -- Full-width 3rd row: Start Gold (before dungeon) & Total Run Profit (Raw Gold + Vendor Loot)
    local balanceCard = CreateFrame("Button", nil, statsBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    balanceCard:SetSize(308, 24)
    balanceCard:SetPoint("TOPLEFT", statsBox, "TOPLEFT", 0, -52)
    balanceCard:SetPoint("TOPRIGHT", statsBox, "TOPRIGHT", 0, -52)
    Utils.SetBackdrop(balanceCard, Media.Backdrops.Inset, Colors.Element, Colors.Border)
    balanceCard:EnableMouse(true)
    local balIc = balanceCard:CreateTexture(nil, "ARTWORK")
    balIc:SetSize(14, 14)
    balIc:SetPoint("LEFT", balanceCard, "LEFT", 6, 0)
    balIc:SetTexture("Interface\\Icons\\INV_Misc_Coin_02")
    balIc:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    balanceCard.Icon = balIc
    local balTxt = balanceCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    balTxt:SetPoint("LEFT", balIc, "RIGHT", 5, 0)
    balTxt:SetPoint("RIGHT", balanceCard, "RIGHT", -6, 0)
    balTxt:SetJustifyH("LEFT")
    balTxt:SetWordWrap(false)
    balanceCard.Text = balTxt
    statsBox.BalanceCard = balanceCard

    for _, gCard in ipairs({ statsBox.GoldCard, statsBox.ValueCard, statsBox.BalanceCard }) do
        gCard:SetScript("OnEnter", function(selfCard)
            Utils.SetBackdrop(selfCard, Media.Backdrops.Inset, Colors.ElementHover, Colors.AccentGold)
            ShowGoldBreakdownTooltip(selfCard, DungeonTracker:GetActiveRun(), true)
        end)
        gCard:SetScript("OnLeave", function(selfCard)
            GameTooltip:Hide()
            Utils.SetBackdrop(selfCard, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        end)
        gCard:SetScript("OnClick", function(selfCard)
            ToggleGoldBalanceMode()
            if GameTooltip:IsOwned(selfCard) then
                ShowGoldBreakdownTooltip(selfCard, DungeonTracker:GetActiveRun(), true)
            end
        end)
    end

    -- C2b. Dungeon Quests Section (Collapsible: 24px compact header when collapsed; grows 1..5 rows when expanded, then scrolls)
    local questBox = CreateFrame("Frame", nil, body, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    questBox:SetPoint("TOPLEFT", statsBox, "BOTTOMLEFT", 0, -4)
    questBox:SetPoint("TOPRIGHT", statsBox, "BOTTOMRIGHT", 0, -4)
    questBox:SetHeight(24)
    Utils.SetBackdrop(questBox, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    body.QuestBox = questBox

    local qToggleBtn = CreateFrame("Button", nil, questBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    qToggleBtn:SetSize(20, 16)
    qToggleBtn:SetPoint("TOPRIGHT", questBox, "TOPRIGHT", -6, -4)
    Utils.SetBackdrop(qToggleBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local qToggleTxt = qToggleBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    qToggleTxt:SetPoint("CENTER", 0, 0)
    qToggleTxt:SetText("|cffffd100+|r")
    qToggleBtn.Text = qToggleTxt
    local function ToggleQuestsExpanded()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        local db2 = EnsureDB()
        db2.dungeonTrackerQuestsExpanded = not db2.dungeonTrackerQuestsExpanded
        DungeonTracker:RefreshQuestList()
    end
    qToggleBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.QuestSectionTitle, 1, 0.82, 0)
        GameTooltip:AddLine(L2.QuestToggleTip, 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    qToggleBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    qToggleBtn:SetScript("OnClick", ToggleQuestsExpanded)
    questBox.ToggleBtn = qToggleBtn

    local qFilterBtn = CreateFrame("Button", nil, questBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    qFilterBtn:SetSize(46, 16)
    qFilterBtn:SetPoint("RIGHT", qToggleBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(qFilterBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local qFilterTxt = qFilterBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    qFilterTxt:SetPoint("CENTER", 0, 0)
    qFilterBtn.Text = qFilterTxt
    qFilterBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.QuestSectionTitle, 1, 0.82, 0)
        GameTooltip:AddLine(L2.QuestFilterTip, 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    qFilterBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    qFilterBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.questFilterMode = (DungeonTracker.questFilterMode == 0) and 1 or 0
        local db2 = EnsureDB()
        if not db2.dungeonTrackerQuestsExpanded then
            db2.dungeonTrackerQuestsExpanded = true
        end
        DungeonTracker:RefreshQuestList()
    end)
    questBox.FilterBtn = qFilterBtn

    local qHeaderHitBtn = CreateFrame("Button", nil, questBox)
    qHeaderHitBtn:SetPoint("TOPLEFT", questBox, "TOPLEFT", 6, -2)
    qHeaderHitBtn:SetPoint("BOTTOMRIGHT", qFilterBtn, "BOTTOMLEFT", -4, -2)
    qHeaderHitBtn:SetHeight(20)
    qHeaderHitBtn:SetScript("OnClick", ToggleQuestsExpanded)
    qHeaderHitBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.QuestSectionTitle, 1, 0.82, 0)
        GameTooltip:AddLine(L2.QuestToggleTip, 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    qHeaderHitBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    questBox.HeaderHitBtn = qHeaderHitBtn

    local qHeaderIcon = qHeaderHitBtn:CreateTexture(nil, "ARTWORK")
    qHeaderIcon:SetSize(12, 12)
    qHeaderIcon:SetPoint("LEFT", qHeaderHitBtn, "LEFT", 2, 0)
    qHeaderIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
    questBox.HeaderIcon = qHeaderIcon

    local qHeaderTxt = qHeaderHitBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    qHeaderTxt:SetPoint("LEFT", qHeaderIcon, "RIGHT", 4, 0)
    qHeaderTxt:SetPoint("RIGHT", qHeaderHitBtn, "RIGHT", -2, 0)
    qHeaderTxt:SetJustifyH("LEFT")
    qHeaderTxt:SetWordWrap(false)
    qHeaderTxt:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    questBox.HeaderText = qHeaderTxt

    local questScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_DungeonTrackerQuestScroll", questBox, "UIPanelScrollFrameTemplate")
    questScroll:SetPoint("TOPLEFT", questBox, "TOPLEFT", 4, -23)
    questScroll:SetPoint("BOTTOMRIGHT", questBox, "BOTTOMRIGHT", -4, 4)
    questScroll:Hide()
    questBox.ScrollFrame = questScroll

    local questSb = questScroll.ScrollBar or _G["AtlasLootJournal_Prettier_DungeonTrackerQuestScrollScrollBar"]
    if questSb then
        questScroll.ScrollBar = questSb
        questSb.__prettierCustomAnchors = true
        questSb:ClearAllPoints()
        questSb:SetPoint("TOPRIGHT", questScroll, "TOPRIGHT", 0, 0)
        questSb:SetPoint("BOTTOMRIGHT", questScroll, "BOTTOMRIGHT", 0, 0)
        questSb:SetWidth(6)
        Utils.SkinScrollBar(questSb)
    end

    local questChild = CreateFrame("Frame", nil, questScroll)
    questChild:SetSize(296, 100)
    questScroll:SetScrollChild(questChild)
    questBox.ScrollChild = questChild

    local emptyQuestTxt = questScroll:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    emptyQuestTxt:SetPoint("CENTER", questScroll, "CENTER", 0, 0)
    emptyQuestTxt:SetWidth(260)
    emptyQuestTxt:SetJustifyH("CENTER")
    emptyQuestTxt:Hide()
    questBox.EmptyText = emptyQuestTxt

    -- C3. Looted Items List Section (Collapsible: 24px compact header by default; grows 1..5 rows when expanded, then scrolls)
    local lootBox = CreateFrame("Frame", nil, body, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    lootBox:SetPoint("TOPLEFT", questBox, "BOTTOMLEFT", 0, -4)
    lootBox:SetPoint("TOPRIGHT", questBox, "BOTTOMRIGHT", 0, -4)
    lootBox:SetHeight(24)
    Utils.SetBackdrop(lootBox, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    body.LootBox = lootBox

    local lToggleBtn = CreateFrame("Button", nil, lootBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    lToggleBtn:SetSize(20, 16)
    lToggleBtn:SetPoint("TOPRIGHT", lootBox, "TOPRIGHT", -6, -4)
    Utils.SetBackdrop(lToggleBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local lToggleTxt = lToggleBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    lToggleTxt:SetPoint("CENTER", 0, 0)
    lToggleTxt:SetText("|cffffd100+|r")
    lToggleBtn.Text = lToggleTxt
    local function ToggleLootExpanded()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        local db2 = EnsureDB()
        db2.dungeonTrackerLootExpanded = not db2.dungeonTrackerLootExpanded
        DungeonTracker:RefreshLootList()
    end
    lToggleBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.StatLootShort or "Loot", 1, 0.82, 0)
        GameTooltip:AddLine(L2.LootToggleTip or "|cffffd100Click:|r Expand / collapse looted items list", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    lToggleBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    lToggleBtn:SetScript("OnClick", ToggleLootExpanded)
    lootBox.ToggleBtn = lToggleBtn

    local filterBtn = CreateFrame("Button", nil, lootBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    filterBtn:SetSize(46, 16)
    filterBtn:SetPoint("RIGHT", lToggleBtn, "LEFT", -3, 0)
    Utils.SetBackdrop(filterBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local filterTxt = filterBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    filterTxt:SetPoint("CENTER", 0, 0)
    filterBtn.Text = filterTxt
    filterBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.lootQualityFilter = (DungeonTracker.lootQualityFilter == 0) and 1 or 0
        local db2 = EnsureDB()
        if not db2.dungeonTrackerLootExpanded then
            db2.dungeonTrackerLootExpanded = true
        end
        DungeonTracker:RefreshLootList()
    end)
    lootBox.FilterBtn = filterBtn

    local lHeaderHitBtn = CreateFrame("Button", nil, lootBox)
    lHeaderHitBtn:SetPoint("TOPLEFT", lootBox, "TOPLEFT", 6, -2)
    lHeaderHitBtn:SetPoint("BOTTOMRIGHT", filterBtn, "BOTTOMLEFT", -4, -2)
    lHeaderHitBtn:SetHeight(20)
    lHeaderHitBtn:SetScript("OnClick", ToggleLootExpanded)
    lHeaderHitBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.StatLootShort or "Loot", 1, 0.82, 0)
        GameTooltip:AddLine(L2.LootToggleTip or "|cffffd100Click:|r Expand / collapse looted items list", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    lHeaderHitBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    lootBox.HeaderHitBtn = lHeaderHitBtn

    local lootHeader = lHeaderHitBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    lootHeader:SetPoint("LEFT", lHeaderHitBtn, "LEFT", 2, 0)
    lootHeader:SetPoint("RIGHT", lHeaderHitBtn, "RIGHT", -2, 0)
    lootHeader:SetJustifyH("LEFT")
    lootHeader:SetWordWrap(false)
    lootHeader:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    lootBox.HeaderText = lootHeader

    local lootScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_DungeonTrackerLootScroll", lootBox, "UIPanelScrollFrameTemplate")
    lootScroll:SetPoint("TOPLEFT", lootBox, "TOPLEFT", 4, -23)
    lootScroll:SetPoint("BOTTOMRIGHT", lootBox, "BOTTOMRIGHT", -4, 4)
    lootScroll:Hide()
    lootBox.ScrollFrame = lootScroll

    local lootSb = lootScroll.ScrollBar or _G["AtlasLootJournal_Prettier_DungeonTrackerLootScrollScrollBar"]
    if lootSb then
        lootScroll.ScrollBar = lootSb
        lootSb.__prettierCustomAnchors = true
        lootSb:ClearAllPoints()
        lootSb:SetPoint("TOPRIGHT", lootScroll, "TOPRIGHT", 0, 0)
        lootSb:SetPoint("BOTTOMRIGHT", lootScroll, "BOTTOMRIGHT", 0, 0)
        lootSb:SetWidth(6)
        Utils.SkinScrollBar(lootSb)
    end

    local lootChild = CreateFrame("Frame", nil, lootScroll)
    lootChild:SetSize(296, 100)
    lootScroll:SetScrollChild(lootChild)
    lootBox.ScrollChild = lootChild

    local emptyLootTxt = lootScroll:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    emptyLootTxt:SetPoint("CENTER", lootScroll, "CENTER", 0, 0)
    emptyLootTxt:SetWidth(260)
    emptyLootTxt:SetJustifyH("CENTER")
    lootBox.EmptyText = emptyLootTxt

    -- Bottom-Right Scale Grip (Drag = Live Scale 60%-160%, MouseWheel = ±5%, Right-Click = Reset 100%)
    local scaleGrip = CreateFrame("Button", "AtlasLootJournal_Prettier_DungeonTrackerScaleGrip", frame)
    scaleGrip:SetSize(16, 16)
    scaleGrip:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
    scaleGrip:SetFrameLevel(frame:GetFrameLevel() + 30)
    scaleGrip:EnableMouse(true)
    scaleGrip:EnableMouseWheel(true)
    scaleGrip:RegisterForClicks("LeftButtonDown", "LeftButtonUp", "RightButtonUp")

    local gripTex = scaleGrip:CreateTexture(nil, "OVERLAY")
    gripTex:SetSize(14, 14)
    gripTex:SetPoint("BOTTOMRIGHT", scaleGrip, "BOTTOMRIGHT", 0, 0)
    gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    scaleGrip.Tex = gripTex

    scaleGrip:SetScript("OnEnter", function(selfGrip)
        gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
        ShowScaleTooltip(selfGrip)
    end)
    scaleGrip:SetScript("OnLeave", function(selfGrip)
        if not selfGrip.isScaling then
            gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
        end
        GameTooltip:Hide()
    end)
    scaleGrip:SetScript("OnMouseWheel", function(selfGrip, delta)
        local cur = frame:GetScale() or 1.0
        local step = (delta and delta > 0) and 0.05 or -0.05
        ApplyTrackerScale(cur + step)
        if GameTooltip:IsOwned(selfGrip) then ShowScaleTooltip(selfGrip) end
    end)
    scaleGrip:SetScript("OnMouseDown", function(selfGrip, button)
        if button == "LeftButton" then
            selfGrip.isScaling = true
            gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")

            local startScale = frame:GetScale() or 1.0
            local startCursorX, startCursorY = GetCursorPosition()
            local effScale = frame:GetEffectiveScale() or 1.0
            local initScreenLeft = (frame:GetLeft() or 22) * effScale
            local initScreenTop = (frame:GetTop() or 800) * effScale
            local baseW = frame:GetWidth() or 316
            local baseH = frame:GetHeight() or 396

            selfGrip:SetScript("OnUpdate", function()
                if not selfGrip.isScaling then return end
                local curX, curY = GetCursorPosition()
                local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
                local dScaleX = (curX - startCursorX) / (baseW * uipScale)
                local dScaleY = (startCursorY - curY) / (baseH * uipScale)
                local desiredScale = startScale + (dScaleX + dScaleY) * 0.5
                ApplyTrackerScale(desiredScale, initScreenLeft, initScreenTop)
                if GameTooltip:IsOwned(selfGrip) then ShowScaleTooltip(selfGrip) end
            end)
        elseif button == "RightButton" then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF or 857)
            ApplyTrackerScale(1.0)
            if GameTooltip:IsOwned(selfGrip) then ShowScaleTooltip(selfGrip) end
        end
    end)
    scaleGrip:SetScript("OnMouseUp", function(selfGrip)
        if selfGrip.isScaling then
            selfGrip.isScaling = false
            selfGrip:SetScript("OnUpdate", nil)
            gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
            SaveTrackerPosition()
        end
    end)
    frame.ScaleGrip = scaleGrip

    -- Live 0.25s OnUpdate Ticker for the Dungeon Timer
    local accum = 0
    frame:SetScript("OnUpdate", function(_, elapsed)
        accum = accum + (elapsed or 0)
        if accum < 0.25 then return end
        accum = 0
        DungeonTracker:TickTimer()
    end)

    frame:HookScript("OnHide", function()
        local run = DungeonTracker:GetActiveRun()
        if run and not run.isPreview and not run.completed and not run.isPaused then
            run.isPaused = true
            DungeonTracker:SyncActiveRunToHistory()
        end
        DungeonTracker:HideBossLootPopup(true)
        DungeonTracker:HideInstancePicker()
        DungeonTracker:HideActionFlyout()
    end)

    return frame
end

function DungeonTracker:TickTimer()
    local now = GetTime and GetTime() or 0
    local dt = self.lastRunTickTime and (now - self.lastRunTickTime) or 0
    self.lastRunTickTime = now
    if dt <= 0 or dt > 5 then dt = 0.25 end

    local run = self:GetActiveRun()
    if not run then return end

    local canTrack, liveRun = self:CanTrackLiveStats()
    if canTrack and liveRun and not liveRun.isPaused and not liveRun.completed then
        liveRun.elapsed = (liveRun.elapsed or 0) + dt
        liveRun.lastActiveAt = (GetServerTime and GetServerTime()) or time()
        self.historySyncAccum = (self.historySyncAccum or 0) + dt
        if self.historySyncAccum >= 3.0 then
            self.historySyncAccum = 0
            self:SyncActiveRunToHistory()
        end
    end

    if self.frame and self.frame:IsShown() then
        self:RefreshTimerDisplay()
    end
end

function DungeonTracker:RefreshTimerDisplay()
    if not self.frame or not self.frame.TimerBar then return end
    local L = GetL()
    local isDE = IsGermanLocale()
    local run = self:GetActiveRun()
    local elapsed = run and run.elapsed or 0
    local canTrack = self:CanTrackLiveStats()
    local tb = self.frame.TimerBar
    tb.TimerText:SetText("|cffffffff" .. FormatDuration(elapsed) .. "|r")

    if tb.PlayBtn then
        if canTrack then
            Utils.SetBackdrop(tb.PlayBtn, Media.Backdrops.Small, { 0.22, 0.16, 0.05, 0.96 }, { 0.85, 0.62, 0.16, 0.95 })
            tb.PlayBtn.Text:SetText("Pause")
            tb.PlayBtn.Text:SetTextColor(1.0, 0.78, 0.22, 1)
        else
            local isResume = run and run.isPaused and not run.isPreview and not run.completed and elapsed > 0
            Utils.SetBackdrop(tb.PlayBtn, Media.Backdrops.Small, { 0.06, 0.18, 0.13, 0.96 }, { 0.24, 0.72, 0.54, 0.95 })
            if isResume then
                tb.PlayBtn.Text:SetText(isDE and "Weiter" or "Resume")
            else
                tb.PlayBtn.Text:SetText(isDE and "Starten" or "Start")
            end
            tb.PlayBtn.Text:SetTextColor(0.43, 0.94, 0.75, 1)
        end
    end

    if tb.StopBtn then
        local canStop = run and not run.isPreview and not run.completed
        Utils.SetBackdrop(tb.StopBtn, Media.Backdrops.Small, { 0.18, 0.07, 0.07, 0.96 }, { 0.58, 0.24, 0.24, 0.95 })
        tb.StopBtn.Text:SetText(isDE and "Stoppen" or "Stop")
        tb.StopBtn:SetAlpha(canStop and 1.0 or 0.45)
    end

    if tb.ResetBtn then
        tb.ResetBtn.Text:SetText(L.BtnReset or "Reset")
    end

    if run and run.completed then
        tb.StatusText:SetText("|cff40ff40• " .. L.TimerCompleted .. "|r")
    elseif run and run.isPaused then
        tb.StatusText:SetText("|cffffaa00• " .. L.TimerPaused .. "|r")
    elseif canTrack then
        tb.StatusText:SetText("|cff40ff40• " .. L.TimerRunning .. "|r")
    else
        tb.StatusText:SetText("|cff888888• " .. (L.TimerReady or "Ready") .. "|r")
    end
end

function DungeonTracker:HideInstancePicker()
    if self.instancePickerFrame and self.instancePickerFrame:IsShown() then
        self.instancePickerFrame:Hide()
    end
end

function DungeonTracker:EnsureInstancePicker()
    if self.instancePickerFrame then return self.instancePickerFrame end
    if not EnsureThemeRefs() then return nil end

    local picker = CreateFrame("Frame", "AtlasLootJournal_Prettier_TrackerInstancePicker", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    picker:SetSize(308, 286)
    picker:SetFrameStrata("FULLSCREEN_DIALOG")
    picker:SetFrameLevel(210)
    picker:SetClampedToScreen(true)
    picker:EnableMouse(true)
    Utils.SetBackdrop(picker, Media.Backdrops.Popup, Colors.Background, Colors.AccentGold)
    picker:Hide()

    local searchBox = CreateFrame("EditBox", nil, picker, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchBox:SetPoint("TOPLEFT", picker, "TOPLEFT", 8, -8)
    searchBox:SetPoint("TOPRIGHT", picker, "TOPRIGHT", -8, -8)
    searchBox:SetHeight(22)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject("GameFontHighlightSmall")
    searchBox:SetTextInsets(8, 22, 0, 0)
    Utils.SetBackdrop(searchBox, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)

    local ph = searchBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    ph:SetPoint("LEFT", searchBox, "LEFT", 8, 0)
    ph:SetJustifyH("LEFT")
    searchBox.Placeholder = ph

    searchBox:SetScript("OnTextChanged", function(eb)
        local txt = eb:GetText() or ""
        ph:SetShown(txt == "")
        DungeonTracker.instancePickerFilter = txt:lower()
        DungeonTracker:RefreshInstancePicker()
    end)
    searchBox:SetScript("OnEscapePressed", function(eb)
        eb:ClearFocus()
        DungeonTracker:HideInstancePicker()
    end)
    searchBox:SetScript("OnEnterPressed", function(eb)
        eb:ClearFocus()
    end)
    picker.SearchBox = searchBox

    -- Dedicated "+ New Farm Session" Action Button at the top of the Instance Picker
    local pickerFarmBtn = CreateFrame("Button", nil, picker, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    pickerFarmBtn:SetPoint("TOPLEFT", searchBox, "BOTTOMLEFT", 0, -5)
    pickerFarmBtn:SetPoint("TOPRIGHT", searchBox, "BOTTOMRIGHT", 0, -5)
    pickerFarmBtn:SetHeight(24)
    Utils.SetBackdrop(pickerFarmBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.16, 0.96 }, { 0.28, 0.78, 0.54, 0.92 })

    local pfIcon = pickerFarmBtn:CreateTexture(nil, "ARTWORK")
    pfIcon:SetSize(15, 15)
    pfIcon:SetPoint("LEFT", pickerFarmBtn, "LEFT", 6, 0)
    pfIcon:SetTexture("Interface\\Icons\\INV_Misc_Bag_10")
    pfIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local pfText = pickerFarmBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    pfText:SetPoint("LEFT", pfIcon, "RIGHT", 6, 0)
    pfText:SetPoint("RIGHT", pickerFarmBtn, "RIGHT", -6, 0)
    pfText:SetJustifyH("LEFT")
    pfText:SetTextColor(0.43, 0.96, 0.72, 1)
    pickerFarmBtn.Text = pfText
    picker.FarmBtn = pickerFarmBtn

    pickerFarmBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.12, 0.34, 0.24, 1 }, { 0.45, 0.96, 0.72, 1 })
    end)
    pickerFarmBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.16, 0.96 }, { 0.28, 0.78, 0.54, 0.92 })
    end)
    pickerFarmBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker:HideInstancePicker()
        DungeonTracker:ShowFarmSessionDialog("start")
    end)

    local scroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_TrackerInstPickerScroll", picker, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", pickerFarmBtn, "BOTTOMLEFT", 0, -5)
    scroll:SetPoint("BOTTOMRIGHT", picker, "BOTTOMRIGHT", -8, 8)
    picker.ScrollFrame = scroll

    local sb = scroll.ScrollBar or _G["AtlasLootJournal_Prettier_TrackerInstPickerScrollScrollBar"]
    if sb then
        scroll.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(6)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scroll)
    scrollChild:SetSize(284, 200)
    scroll:SetScrollChild(scrollChild)
    picker.ScrollChild = scrollChild

    self.instancePickerFrame = picker
    self.instancePickerRows = self.instancePickerRows or {}
    return picker
end

function DungeonTracker:RefreshInstancePicker()
    local picker = self:EnsureInstancePicker()
    if not picker then return end

    local L = GetL()
    picker.SearchBox.Placeholder:SetText(L.InstPickerSearch or "Filter dungeon or raid...")
    if picker.FarmBtn and picker.FarmBtn.Text then
        picker.FarmBtn.Text:SetText("+ " .. (L.FarmDlgStartTitle or "Start New Farm Session"))
    end

    local modData = self:EnsureDungeonsModuleLoaded()
    local entries = {}
    local filter = (self.instancePickerFilter or ""):gsub("^%s+", ""):gsub("%s+$", ""):lower()

    if type(modData) == "table" then
        for key, iniTab in pairs(modData) do
            if type(key) == "string" and type(iniTab) == "table" and type(iniTab.items) == "table" and #iniTab.items > 0 and not iniTab.ExtraList then
                local title = select(1, self:GetInstanceTitleAndBosses(key))
                if title and title ~= "" then
                    if filter == "" or title:lower():find(filter, 1, true) or key:lower():find(filter, 1, true) then
                        local minLvl, maxLvl = 999, 999
                        if type(iniTab.LevelRange) == "table" then
                            minLvl = tonumber(iniTab.LevelRange[1]) or 999
                            maxLvl = tonumber(iniTab.LevelRange[3] or iniTab.LevelRange[2] or iniTab.LevelRange[1]) or minLvl
                        end
                        local lvlStr = ""
                        if minLvl < 999 then
                            lvlStr = (maxLvl > minLvl) and (tostring(minLvl) .. "-" .. tostring(maxLvl)) or tostring(minLvl)
                        end
                        entries[#entries + 1] = {
                            key    = key,
                            title  = title,
                            minLvl = minLvl,
                            lvlStr = lvlStr,
                        }
                    end
                end
            end
        end
    end

    table.sort(entries, function(a, b)
        if a.minLvl ~= b.minLvl then return a.minLvl < b.minLvl end
        return a.title:lower() < b.title:lower()
    end)

    local dispID = self:GetDisplayedDataID()
    local isIn, liveDataID = self:ResolveCurrentInstance()

    for _, r in ipairs(self.instancePickerRows) do r:Hide() end

    local rowH = 22
    local visH = 242
    local totalH = math.max(rowH, #entries * rowH + 2)
    local needsScroll = Utils.UpdateScrollBar(picker.ScrollFrame, totalH, visH)
    local availW = 292
    local rowW = needsScroll and (availW - 10) or availW
    picker.ScrollChild:SetWidth(rowW)
    picker.ScrollChild:SetHeight(totalH)

    for i, ent in ipairs(entries) do
        local row = self.instancePickerRows[i]
        if not row then
            row = CreateFrame("Button", nil, picker.ScrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
            row:SetHeight(21)

            local lvlTxt = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
            lvlTxt:SetPoint("RIGHT", row, "RIGHT", -6, 0)
            lvlTxt:SetJustifyH("RIGHT")
            lvlTxt:SetWordWrap(false)
            row.LvlText = lvlTxt

            local nameTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            nameTxt:SetPoint("LEFT", row, "LEFT", 6, 0)
            nameTxt:SetPoint("RIGHT", lvlTxt, "LEFT", -6, 0)
            nameTxt:SetJustifyH("LEFT")
            nameTxt:SetWordWrap(false)
            row.NameText = nameTxt

            row:SetScript("OnEnter", function(selfRow)
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            end)
            row:SetScript("OnLeave", function(selfRow)
                if selfRow.isSelected then
                    Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
                else
                    Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
                end
            end)
            row:SetScript("OnClick", function(selfRow)
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                local targetKey = selfRow.dataKey
                if not targetKey then return end
                local run = DungeonTracker:GetActiveRun()
                if run and run.dataID == targetKey then
                    DungeonTracker.viewOverrideDataID = nil
                else
                    DungeonTracker.viewOverrideDataID = targetKey
                end
                DungeonTracker:HideInstancePicker()
                DungeonTracker:RefreshUI()
            end)
            self.instancePickerRows[i] = row
        end

        row.dataKey = ent.key
        row.isSelected = (ent.key == dispID)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", picker.ScrollChild, "TOPLEFT", 0, -(i - 1) * rowH)
        row:SetWidth(rowW)

        local isLiveHere = (isIn and liveDataID == ent.key)
        local livePrefix = isLiveHere and "|TInterface\\COMMON\\Indicator-Green:10:10:0:0|t " or ""
        if row.isSelected then
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
            row.NameText:SetText(livePrefix .. "|cffffd100" .. ent.title .. "|r")
        else
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)
            row.NameText:SetText(livePrefix .. (isLiveHere and ("|cff6ef0c0" .. ent.title .. "|r") or ent.title))
        end
        row.LvlText:SetText(ent.lvlStr)
        row:Show()
    end
end

function DungeonTracker:ToggleInstancePicker()
    local picker = self:EnsureInstancePicker()
    if not picker or not self.frame or not self.frame.HeaderBar then return end
    if picker:IsShown() then
        picker:Hide()
        return
    end

    self:HideBossLootPopup(true)
    picker:SetScale(self.frame:GetScale() or 1.0)
    picker.SearchBox:SetText("")
    self.instancePickerFilter = ""
    self:RefreshInstancePicker()
    picker:ClearAllPoints()
    picker:SetPoint("TOPLEFT", self.frame.HeaderBar, "BOTTOMLEFT", 0, -3)
    picker:Show()
end

function DungeonTracker:OpenDungeonMapInJournal(dataID)
    if not dataID then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    if not AtlasLoot.GUI.frame and AtlasLoot.GUI.Create then
        AtlasLoot.GUI:Create()
    end
    local frame = AtlasLoot.GUI.frame
    if not frame then return end

    if Prettier.HideCustomModules then
        Prettier:HideCustomModules()
    end

    local targetMod = "AtlasLootJournal_DungeonsAndRaids"
    local dbSel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected

    if not frame:IsShown() then
        Prettier.__suppressHomePageOnNextShow = true
        frame:Show()
    end
    if Prettier.HomePage and Prettier.HomePage:IsShown() then
        Prettier.HomePage:Hide()
    end

    local function ApplyMapSelection()
        if dbSel then
            dbSel[1] = targetMod
            dbSel[2] = dataID
        end
        if frame.subCatSelect then
            local curSub = frame.subCatSelect.selectedId
            if curSub ~= dataID or (dbSel and dbSel[2] ~= dataID) then
                frame.subCatSelect:SetSelected(dataID)
            end
        end

        if Prettier.MapFrame and Prettier.MapFrame.Show then
            Prettier.MapFrame:Show()
            if Prettier.MapFrame.Refresh then
                Prettier.MapFrame:Refresh(true)
            end
        end

        if Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end
        if Prettier.ApplyBossSearchBadges then
            Prettier:ApplyBossSearchBadges()
        end
        if frame.Raise then
            frame:Raise()
        end
    end

    local curMod = (dbSel and dbSel[1]) or (frame.moduleSelect and frame.moduleSelect.selectedId)
    if curMod ~= targetMod then
        if dbSel then
            dbSel[1] = targetMod
            dbSel[2] = dataID
        end
        if frame.moduleSelect then
            frame.moduleSelect:SetSelected(targetMod)
        end
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, ApplyMapSelection)
        else
            ApplyMapSelection()
        end
    else
        ApplyMapSelection()
    end
end

function DungeonTracker:OpenBossInJournal(dataID, bossIndex)
    if not dataID or not bossIndex then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    if not AtlasLoot.GUI.frame and AtlasLoot.GUI.Create then
        AtlasLoot.GUI:Create()
    end
    local frame = AtlasLoot.GUI.frame
    if not frame then return end

    if Prettier.HideCustomModules then
        Prettier:HideCustomModules()
    end

    local targetMod = "AtlasLootJournal_DungeonsAndRaids"
    local dbSel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected

    -- Show main window first so FrameOnShow's autoSelect runs BEFORE we set the requested boss
    if not frame:IsShown() then
        Prettier.__suppressHomePageOnNextShow = true
        frame:Show()
    end
    if Prettier.HomePage and Prettier.HomePage:IsShown() then
        Prettier.HomePage:Hide()
    end

    local function ApplyBossSelection()
        if dbSel then
            dbSel[1] = targetMod
            dbSel[2] = dataID
        end
        if frame.subCatSelect then
            local curSub = frame.subCatSelect.selectedId
            if curSub ~= dataID or (dbSel and dbSel[2] ~= dataID) then
                frame.subCatSelect:SetSelected(dataID)
            end
        end
        if frame.boss then
            frame.boss:SetSelected(bossIndex)
        elseif dbSel then
            dbSel[3] = bossIndex
        end

        local cf = frame.contentFrame
        if Prettier.MapFrame and Prettier.MapFrame:IsShown() and Prettier.MapFrame.Refresh then
            Prettier.MapFrame:Refresh()
        elseif Prettier.QuestFrame and Prettier.QuestFrame:IsShown() and Prettier.QuestFrame.Refresh then
            Prettier.QuestFrame:Refresh()
        elseif cf and cf.shownFrame == (AtlasLoot.GUI.ModelFrame and AtlasLoot.GUI.ModelFrame.frame) then
            if AtlasLoot.GUI.ModelFrame and AtlasLoot.GUI.ModelFrame.Refresh then
                AtlasLoot.GUI.ModelFrame:Refresh()
            end
        else
            if cf and cf.itemsButton and cf.itemsButton:GetScript("OnClick") then
                cf.itemsButton:GetScript("OnClick")(cf.itemsButton)
            elseif AtlasLoot.GUI.ItemFrame and AtlasLoot.GUI.ItemFrame.Refresh then
                AtlasLoot.GUI.ItemFrame:Refresh(true)
            end
        end

        if Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end
        if Prettier.ApplyBossSearchBadges then
            Prettier:ApplyBossSearchBadges()
        end
        if frame.Raise then
            frame:Raise()
        end
    end

    if dbSel and dbSel[1] ~= targetMod then
        dbSel[1] = targetMod
        dbSel[2] = dataID
        if frame.moduleSelect then
            frame.moduleSelect:SetSelected(targetMod)
        end
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, ApplyBossSelection)
        else
            ApplyBossSelection()
        end
    else
        ApplyBossSelection()
    end
end

function DungeonTracker:GetBossLootItems(dataID, bossData)
    local result = {}
    if not dataID or not bossData then return result, false end

    local modData = self:EnsureDungeonsModuleLoaded()
    local iniTab = modData and modData[dataID]
    local rawEntries = nil

    local AtlasLoot = _G.AtlasLootJournal
    if AtlasLoot and AtlasLoot.ItemDB and AtlasLoot.ItemDB.GetItemTable and bossData.bossIndex then
        local loadDiff = (iniTab and iniTab.LoadDifficulty) or 1
        local ok, tbl = pcall(AtlasLoot.ItemDB.GetItemTable, AtlasLoot.ItemDB, "AtlasLootJournal_DungeonsAndRaids", dataID, bossData.bossIndex, loadDiff)
        if ok and type(tbl) == "table" then
            rawEntries = tbl
        end
    end

    local seen = {}
    local hasUncached = false

    local function CollectFromList(list)
        if type(list) ~= "table" then return end
        for _, entry in ipairs(list) do
            if type(entry) == "table" and type(entry[2]) == "number" and entry[2] > 0 then
                local itemID = entry[2]
                if not seen[itemID] then
                    seen[itemID] = true
                    local iName, iLink, iQuality, _, _, _, _, _, _, iTex, iPrice = SafeGetItemInfo(itemID)
                    if not iName and C_Item and C_Item.GetItemNameByID then
                        local okN, nVal = pcall(C_Item.GetItemNameByID, itemID)
                        if okN and type(PlainValue(nVal)) == "string" and PlainValue(nVal) ~= "" then
                            iName = PlainValue(nVal)
                        end
                    end
                    if iQuality == nil and C_Item and C_Item.GetItemQualityByID then
                        local okQ, qVal = pcall(C_Item.GetItemQualityByID, itemID)
                        if okQ and type(PlainValue(qVal)) == "number" then
                            iQuality = PlainValue(qVal)
                        end
                    end
                    if not iTex and C_Item and C_Item.GetItemInfoInstant then
                        local okI, _, _, _, _, instTex = pcall(C_Item.GetItemInfoInstant, itemID)
                        if okI and instTex then iTex = instTex end
                    end
                    if not iTex and C_Item and C_Item.GetItemIconByID then
                        local okIc, icTex = pcall(C_Item.GetItemIconByID, itemID)
                        if okIc and icTex then iTex = icTex end
                    end
                    if not iName or iQuality == nil then
                        hasUncached = true
                        if C_Item and C_Item.RequestLoadItemDataByID then
                            pcall(C_Item.RequestLoadItemDataByID, itemID)
                        end
                    end

                    local dropRate = nil
                    if AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Droprate and AtlasLoot.Data.Droprate.GetData and type(bossData.npcIDs) == "table" then
                        for _, npcID in ipairs(bossData.npcIDs) do
                            local dr = AtlasLoot.Data.Droprate:GetData(npcID, itemID)
                            if dr then
                                dropRate = dr
                                break
                            end
                        end
                    end

                    result[#result + 1] = {
                        id        = itemID,
                        name      = iName or ("Item #" .. tostring(itemID)),
                        link      = iLink or ("item:" .. tostring(itemID)),
                        quality   = (iQuality ~= nil) and iQuality or 1,
                        icon      = iTex or "Interface\\Icons\\INV_Misc_QuestionMark",
                        unitPrice = tonumber(iPrice) or 0,
                        count     = 1,
                        dropRate  = dropRate,
                    }
                end
            end
        end
    end

    if rawEntries then
        CollectFromList(rawEntries)
    elseif type(bossData.rawTab) == "table" then
        for k, v in pairs(bossData.rawTab) do
            if type(k) == "number" and type(v) == "table" then
                CollectFromList(v)
            end
        end
    end

    SortLootEntries(result)
    return result, hasUncached
end

function DungeonTracker:EnsureBossLootPopup()
    if self.bossLootPopup then return self.bossLootPopup end
    if not EnsureThemeRefs() then return nil end

    local popup = CreateFrame("Frame", "AtlasLootJournal_Prettier_BossLootPopup", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    popup:SetSize(306, 160)
    popup:SetFrameStrata("FULLSCREEN_DIALOG")
    popup:SetFrameLevel(200)
    popup:SetClampedToScreen(true)
    popup:EnableMouse(true)
    Utils.SetBackdrop(popup, Media.Backdrops.Popup, Colors.Background, Colors.AccentGold)
    popup:Hide()

    local title = popup:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", popup, "TOPLEFT", 10, -8)
    title:SetPoint("TOPRIGHT", popup, "TOPRIGHT", -10, -8)
    title:SetJustifyH("LEFT")
    title:SetWordWrap(false)
    title:SetTextColor(1, 0.82, 0, 1)
    popup.Title = title

    local subTitle = popup:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subTitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
    subTitle:SetPoint("TOPRIGHT", title, "BOTTOMRIGHT", 0, -2)
    subTitle:SetJustifyH("LEFT")
    subTitle:SetWordWrap(false)
    popup.SubTitle = subTitle

    local topDiv = popup:CreateTexture(nil, "ARTWORK")
    topDiv:SetHeight(1)
    topDiv:SetPoint("TOPLEFT", popup, "TOPLEFT", 8, -38)
    topDiv:SetPoint("TOPRIGHT", popup, "TOPRIGHT", -8, -38)
    topDiv:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.85)
    popup.TopDivider = topDiv

    local lootHdr = popup:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    lootHdr:SetPoint("TOPLEFT", popup, "TOPLEFT", 10, -44)
    lootHdr:SetPoint("TOPRIGHT", popup, "TOPRIGHT", -10, -44)
    lootHdr:SetJustifyH("LEFT")
    lootHdr:SetWordWrap(false)
    lootHdr:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    popup.LootHeader = lootHdr

    local scroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_BossLootPopupScroll", popup, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", popup, "TOPLEFT", 8, -60)
    scroll:SetPoint("TOPRIGHT", popup, "TOPRIGHT", -8, -60)
    scroll:SetHeight(100)
    popup.ScrollFrame = scroll

    local sb = scroll.ScrollBar or _G["AtlasLootJournal_Prettier_BossLootPopupScrollScrollBar"]
    if sb then
        scroll.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(6)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scroll)
    scrollChild:SetSize(286, 100)
    scroll:SetScrollChild(scrollChild)
    popup.ScrollChild = scrollChild

    local emptyTxt = scroll:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    emptyTxt:SetPoint("CENTER", scroll, "CENTER", 0, 0)
    emptyTxt:SetWidth(260)
    emptyTxt:SetJustifyH("CENTER")
    emptyTxt:Hide()
    popup.EmptyText = emptyTxt

    local botDiv = popup:CreateTexture(nil, "ARTWORK")
    botDiv:SetHeight(1)
    botDiv:SetPoint("BOTTOMLEFT", popup, "BOTTOMLEFT", 8, 34)
    botDiv:SetPoint("BOTTOMRIGHT", popup, "BOTTOMRIGHT", -8, 34)
    botDiv:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.85)
    popup.BottomDivider = botDiv

    local hintTxt = popup:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hintTxt:SetPoint("BOTTOMLEFT", popup, "BOTTOMLEFT", 10, 8)
    hintTxt:SetPoint("BOTTOMRIGHT", popup, "BOTTOMRIGHT", -10, 8)
    hintTxt:SetJustifyH("LEFT")
    hintTxt:SetTextColor(0.75, 0.75, 0.78, 1)
    popup.HintText = hintTxt

    popup:SetScript("OnEnter", function(selfPop)
        selfPop.leaveTimer = 0
        DungeonTracker.pendingBossHoverToken = (DungeonTracker.pendingBossHoverToken or 0) + 1
    end)

    popup:SetScript("OnUpdate", function(selfPop, elapsed)
        local owner = selfPop.ownerBtn
        local overOwner = owner and owner:IsVisible() and owner:IsMouseOver(4, -4, -4, 4)
        local overPop = selfPop:IsMouseOver(4, -4, -4, 4)
        local overTip = GameTooltip and GameTooltip:IsShown() and GameTooltip:IsMouseOver()
        if overOwner or overPop or overTip then
            selfPop.leaveTimer = 0
        else
            selfPop.leaveTimer = (selfPop.leaveTimer or 0) + (elapsed or 0)
            if selfPop.leaveTimer >= 0.15 then
                DungeonTracker:HideBossLootPopup(true)
            end
        end
    end)

    self.bossLootPopup = popup
    self.bossLootPopupRows = self.bossLootPopupRows or {}
    return popup
end

function DungeonTracker:AcquireBossLootPopupRow(index)
    local popup = self:EnsureBossLootPopup()
    if not popup then return nil end
    self.bossLootPopupRows = self.bossLootPopupRows or {}
    local row = self.bossLootPopupRows[index]
    if not row then
        row = CreateFrame("Button", nil, popup.ScrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(22)
        Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetSize(16, 16)
        icon:SetPoint("LEFT", row, "LEFT", 4, 0)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        row.Icon = icon
        row.IconBorder = Utils.ApplyIconBorder(icon, nil, 16)

        local metaTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        metaTxt:SetPoint("RIGHT", row, "RIGHT", -5, 0)
        metaTxt:SetJustifyH("RIGHT")
        metaTxt:SetWordWrap(false)
        row.MetaText = metaTxt

        local nameTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("LEFT", icon, "RIGHT", 6, 0)
        nameTxt:SetPoint("RIGHT", metaTxt, "LEFT", -6, 0)
        nameTxt:SetJustifyH("LEFT")
        nameTxt:SetWordWrap(false)
        row.NameText = nameTxt

        row:SetScript("OnEnter", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            if DungeonTracker.bossLootPopup then
                DungeonTracker.bossLootPopup.leaveTimer = 0
            end
            DungeonTracker.pendingBossHoverToken = (DungeonTracker.pendingBossHoverToken or 0) + 1
            local entry = selfRow.lootEntry
            if not entry then return end
            AnchorTooltipOutsideFrame(selfRow, DungeonTracker.bossLootPopup, DungeonTracker.bossLootPopup and DungeonTracker.bossLootPopup.openSide)
            if entry.link then
                GameTooltip:SetHyperlink(entry.link)
            elseif entry.id and GameTooltip.SetItemByID then
                GameTooltip:SetItemByID(entry.id)
            end
            GameTooltip:Show()
        end)

        row:SetScript("OnLeave", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
            if GameTooltip and GameTooltip:IsOwned(selfRow) then
                GameTooltip:Hide()
            end
        end)

        row:SetScript("OnClick", function(selfRow)
            local entry = selfRow.lootEntry
            if not entry then return end
            local link = entry.link or (entry.id and ("item:" .. tostring(entry.id)))
            if not link then return end
            if IsShiftKeyDown() then
                local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
                if editBox and editBox:IsShown() then
                    editBox:Insert(link)
                elseif ChatEdit_InsertLink then
                    ChatEdit_InsertLink(link)
                end
            elseif IsControlKeyDown() and DressUpItemLink then
                DressUpItemLink(link)
            end
        end)

        self.bossLootPopupRows[index] = row
    end
    return row
end

function DungeonTracker:HideBossLootPopup(immediate)
    local popup = self.bossLootPopup
    if not popup then return end
    if immediate then
        if self.bossLootPopupRows and GameTooltip then
            for _, r in ipairs(self.bossLootPopupRows) do
                if GameTooltip:IsOwned(r) then
                    GameTooltip:Hide()
                    break
                end
            end
        end
        popup.ownerBtn = nil
        popup.bossData = nil
        popup.runData = nil
        popup.leaveTimer = 0
        popup:Hide()
    else
        popup.leaveTimer = 0
    end
end

function DungeonTracker:ShowBossLootPopup(ownerBtn, bossData, runData, isStatsView, retryCount)
    if not ownerBtn or not bossData or not runData then return end
    local popup = self:EnsureBossLootPopup()
    if not popup then return end

    local isRetry = (retryCount and retryCount > 0)
    local prevScroll = (isRetry and popup.ScrollFrame and popup.ScrollFrame:GetVerticalScroll()) or 0

    if not isRetry and GameTooltip and GameTooltip:IsShown() then
        GameTooltip:Hide()
    end

    local L = GetL()
    popup.ownerBtn = ownerBtn
    popup.bossData = bossData
    popup.runData = runData
    popup.isStatsView = isStatsView
    popup.leaveTimer = 0

    -- Match owner window scale smoothly
    local ownerScale = 1.0
    if ownerBtn.GetEffectiveScale and UIParent and UIParent.GetEffectiveScale then
        local uipScale = UIParent:GetEffectiveScale() or 1.0
        if uipScale > 0 then
            ownerScale = (ownerBtn:GetEffectiveScale() or uipScale) / uipScale
        end
    end
    ownerScale = math.max(0.75, math.min(1.25, ownerScale))
    popup:SetScale(ownerScale)

    -- Header: Boss name + level/rank + killed status
    popup.Title:SetText(bossData.name or "Boss")
    local subParts = {}
    if bossData.level then
        local lvlStr = type(bossData.level) == "table" and (tostring(bossData.level[1]) .. "-" .. tostring(bossData.level[2] or bossData.level[1])) or (bossData.level == 999 and "??" or tostring(bossData.level))
        local rankStr = bossData.isRare and L.BossRareTag or (_G.ELITE or "Elite")
        subParts[#subParts + 1] = string.format("|cffccccd8%s %s (%s)|r", L.LevelLabel or "Level", lvlStr, rankStr)
    end
    local killedAt = self:GetBossKillTime(runData, runData.dataID, bossData.bossIndex)
    if killedAt then
        subParts[#subParts + 1] = L.BossStatusDone .. " |cff9a9a9a(" .. FormatDuration(killedAt) .. ")|r"
    else
        subParts[#subParts + 1] = L.BossStatusLeft
    end
    popup.SubTitle:SetText(table.concat(subParts, "  •  "))

    -- Boss possible loot (sorted by Value desc, then Rarity desc)
    local items, hasUncached = self:GetBossLootItems(runData.dataID, bossData)
    popup.LootHeader:SetText(string.format(L.BossLootHeader or "Possible Loot (%d)", #items))

    if self.bossLootPopupRows then
        for _, r in ipairs(self.bossLootPopupRows) do r:Hide() end
    end

    local rowH = 23
    local maxVisRows = 10
    local scrollH
    if #items == 0 then
        scrollH = 26
        popup.ScrollFrame:SetHeight(scrollH)
        popup.EmptyText:SetText(L.BossLootEmpty or "No loot data available.")
        popup.EmptyText:Show()
        popup.ScrollChild:SetHeight(24)
        Utils.UpdateScrollBar(popup.ScrollFrame, 24, scrollH)
    else
        popup.EmptyText:Hide()
        local visRows = math.min(maxVisRows, #items)
        scrollH = visRows * rowH + 2
        popup.ScrollFrame:SetHeight(scrollH)

        local totalH = #items * rowH + 2
        local needsScroll = Utils.UpdateScrollBar(popup.ScrollFrame, totalH, scrollH)
        local availW = 290
        local rowW = needsScroll and (availW - 10) or availW
        popup.ScrollChild:SetWidth(rowW)
        popup.ScrollChild:SetHeight(totalH)
        popup.ScrollFrame:SetVerticalScroll(isRetry and math.min(prevScroll, math.max(0, totalH - scrollH)) or 0)

        for i, entry in ipairs(items) do
            local row = self:AcquireBossLootPopupRow(i)
            row.lootEntry = entry
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", popup.ScrollChild, "TOPLEFT", 0, -(i - 1) * rowH)
            row:SetWidth(rowW)

            row.Icon:SetTexture(entry.icon or "Interface\\Icons\\INV_Misc_QuestionMark")
            local qHex = QUALITY_HEX[entry.quality] or "ffffffff"
            row.NameText:SetText("|c" .. qHex .. (entry.name or ("Item #" .. tostring(entry.id))) .. "|r")

            local metaParts = {}
            if entry.dropRate then
                metaParts[#metaParts + 1] = "|cff9a9a9a" .. tostring(entry.dropRate) .. "%|r"
            end
            if entry.unitPrice and entry.unitPrice > 0 then
                metaParts[#metaParts + 1] = FormatMoneyCompact(entry.unitPrice)
            end
            row.MetaText:SetText(table.concat(metaParts, "  "))
            row:Show()
        end
    end

    -- Footer hint
    local hintStr = isStatsView and (L.StatsBossClickHint or L.BossClickHint) or L.BossClickHint
    popup.HintText:SetText(hintStr)
    local footerH = isStatsView and 24 or 36
    popup.BottomDivider:ClearAllPoints()
    popup.BottomDivider:SetPoint("BOTTOMLEFT", popup, "BOTTOMLEFT", 8, footerH + 2)
    popup.BottomDivider:SetPoint("BOTTOMRIGHT", popup, "BOTTOMRIGHT", -8, footerH + 2)

    local totalPopH = 60 + scrollH + 8 + footerH
    popup:SetHeight(totalPopH)

    -- Anchor directly below (or above) the hovered boss button, aligned left or right where there is more space
    local container = (ownerBtn and ownerBtn:GetParent())
    if self.statsFrame and self.statsFrame:IsShown() and isStatsView then
        container = self.statsFrame
    elseif self.frame and self.frame:IsShown() then
        container = self.frame
    end
    container = container or ownerBtn
    popup.ownerContainer = container

    local bScale = (ownerBtn and ownerBtn.GetEffectiveScale and ownerBtn:GetEffectiveScale()) or 1
    local uScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1
    local screenW = (GetScreenWidth and GetScreenWidth() or 1280) * uScale
    local spaceLeft = ((ownerBtn and ownerBtn.GetLeft and ownerBtn:GetLeft()) or 0) * bScale
    local spaceRight = screenW - (((ownerBtn and ownerBtn.GetRight and ownerBtn:GetRight()) or 0) * bScale)
    local spaceBelow = ((ownerBtn and ownerBtn.GetBottom and ownerBtn:GetBottom()) or 0) * bScale
    local neededH = (totalPopH + 24) * (popup:GetEffectiveScale() or bScale)

    popup:ClearAllPoints()
    local openRight = (spaceRight >= spaceLeft)
    popup.openSide = openRight and "RIGHT" or "LEFT"
    if spaceBelow >= neededH then
        if openRight then
            popup:SetPoint("TOPLEFT", ownerBtn, "BOTTOMLEFT", 0, -2)
        else
            popup:SetPoint("TOPRIGHT", ownerBtn, "BOTTOMRIGHT", 0, -2)
        end
    else
        if openRight then
            popup:SetPoint("BOTTOMLEFT", ownerBtn, "TOPLEFT", 0, 2)
        else
            popup:SetPoint("BOTTOMRIGHT", ownerBtn, "TOPRIGHT", 0, 2)
        end
    end
    popup:Show()

    local nextRetry = (retryCount or 0) + 1
    if hasUncached and nextRetry <= 2 and C_Timer and C_Timer.After then
        local capturedBtn = ownerBtn
        local capturedBoss = bossData
        local capturedRun = runData
        local capturedIsStats = isStatsView
        C_Timer.After(0.25, function()
            if DungeonTracker.bossLootPopup and DungeonTracker.bossLootPopup:IsShown() and DungeonTracker.bossLootPopup.ownerBtn == capturedBtn then
                DungeonTracker:ShowBossLootPopup(capturedBtn, capturedBoss, capturedRun, capturedIsStats, nextRetry)
            end
        end)
    end
end

function DungeonTracker:RequestBossLootPopup(ownerBtn, bossData, runData, isStatsView)
    if not ownerBtn or not bossData or not runData then return end
    self.pendingBossHoverToken = (self.pendingBossHoverToken or 0) + 1
    self:ShowBossLootPopup(ownerBtn, bossData, runData, isStatsView)
end

function DungeonTracker:AcquireBossButton(index)
    local bossGrid = self.frame.Body.BossBox.Grid
    local btn = self.bossButtons[index]
    if not btn then
        btn = CreateFrame("Button", nil, bossGrid, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(36, 36)
        btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")

        local icon = btn:CreateTexture(nil, "ARTWORK")
        icon:SetSize(32, 32)
        icon:SetPoint("CENTER", btn, "CENTER", 0, 0)
        btn.Icon = icon
        btn.IconBorder = Utils.ApplyIconBorder(icon, nil, 32)

        local checkTex = btn:CreateTexture(nil, "OVERLAY", nil, 6)
        checkTex:SetSize(18, 18)
        checkTex:SetPoint("CENTER", btn, "CENTER", 0, 0)
        checkTex:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
        checkTex:Hide()
        btn.CheckTex = checkTex

        local lvlText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lvlText:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -2, 2)
        lvlText:SetShadowOffset(1, -1)
        local fontPath = (lvlText.GetFont and lvlText:GetFont()) or "Fonts\\FRIZQT__.TTF"
        pcall(lvlText.SetFont, lvlText, fontPath, 9, "OUTLINE")
        btn.LvlText = lvlText

        btn:SetScript("OnEnter", function(selfBtn)
            local b = selfBtn.bossData
            local run = DungeonTracker:GetActiveRun()
            local dispID, isBrowsing = DungeonTracker:GetDisplayedDataID()
            if not b or not dispID then return end
            local viewRun = (not isBrowsing and run) or { dataID = dispID, bossKills = {} }
            DungeonTracker:RequestBossLootPopup(selfBtn, b, viewRun, isBrowsing)
        end)
        btn:SetScript("OnLeave", function()
            DungeonTracker:HideBossLootPopup(false)
        end)
        btn:SetScript("OnClick", function(selfBtn, mouseBtn)
            local b = selfBtn.bossData
            local run = DungeonTracker:GetActiveRun()
            local dispID, isBrowsing = DungeonTracker:GetDisplayedDataID()
            if not b or not dispID then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)

            if mouseBtn == "RightButton" then
                if isBrowsing or not run then return end
                if DungeonTracker:GetBossKillTime(run, run.dataID, b.bossIndex) then
                    DungeonTracker:SetBossKillTime(run, run.dataID, b.bossIndex, nil)
                else
                    DungeonTracker:SetBossKillTime(run, run.dataID, b.bossIndex, math.max(1, math.floor(run.elapsed or 0)))
                end
                run.suppressedInHistory = nil
                DungeonTracker:CheckCompletionState(run)
                DungeonTracker:SyncActiveRunToHistory(true)
                DungeonTracker:RefreshUI()
                DungeonTracker:NotifyMapsOfBossKillChange()
                if DungeonTracker.bossLootPopup and DungeonTracker.bossLootPopup:IsShown() and DungeonTracker.bossLootPopup.ownerBtn == selfBtn then
                    DungeonTracker:ShowBossLootPopup(selfBtn, b, run, false)
                end
            else
                -- Left-Click: Open or update AtlasLoot Prettier Journal directly to this Boss
                DungeonTracker:HideBossLootPopup(true)
                DungeonTracker:OpenBossInJournal(dispID, b.bossIndex)
            end
        end)

        self.bossButtons[index] = btn
    end
    return btn
end

function DungeonTracker:OpenQuestInJournal(dataID, questID)
    if not dataID then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI then return end

    if not AtlasLoot.GUI.frame and AtlasLoot.GUI.Create then
        AtlasLoot.GUI:Create()
    end
    local frame = AtlasLoot.GUI.frame
    if not frame then return end

    if Prettier.HideCustomModules then
        Prettier:HideCustomModules()
    end

    local targetMod = "AtlasLootJournal_DungeonsAndRaids"
    local dbSel = AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected

    if not frame:IsShown() then
        Prettier.__suppressHomePageOnNextShow = true
        frame:Show()
    end
    if Prettier.HomePage and Prettier.HomePage:IsShown() then
        Prettier.HomePage:Hide()
    end

    local function ApplyQuestSelection()
        if dbSel then
            dbSel[1] = targetMod
            dbSel[2] = dataID
        end
        if frame.subCatSelect then
            local curSub = frame.subCatSelect.selectedId
            if curSub ~= dataID or (dbSel and dbSel[2] ~= dataID) then
                frame.subCatSelect:SetSelected(dataID)
            end
        end
        if Prettier.QuestFrame then
            if questID then
                Prettier.QuestFrame.selectedQuestID = questID
                Prettier.QuestFrame.activeChainStepID = nil
                Prettier.QuestFrame.lastInstanceKey = dataID
            end
            if Prettier.QuestFrame:IsShown() then
                Prettier.QuestFrame:RefreshQuestList(true)
            else
                Prettier.QuestFrame:Show()
            end
        end
        if Prettier.UpdateViewStepperDisplay then
            Prettier:UpdateViewStepperDisplay()
        end
        if frame.Raise then
            frame:Raise()
        end
    end

    if dbSel and dbSel[1] ~= targetMod then
        dbSel[1] = targetMod
        dbSel[2] = dataID
        if frame.moduleSelect then
            frame.moduleSelect:SetSelected(targetMod)
        end
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, ApplyQuestSelection)
        else
            ApplyQuestSelection()
        end
    else
        ApplyQuestSelection()
    end
end

local function StripObjectiveCounter(text)
    if type(text) ~= "string" then return "" end
    local s = text
    s = s:gsub("%s*:%s*%d+%s*/%s*%d+%s*$", "")
    s = s:gsub("^%s*%d+%s*/%s*%d+%s*", "")
    s = s:gsub("%s*%(.-%)%s*$", "")
    return s:match("^%s*(.-)%s*$") or ""
end

local function FormatClassColoredPlayer(playerName, QuestieComms)
    local shortName = tostring(playerName or ""):match("^([^%-]+)") or tostring(playerName or "")
    local classFile = nil
    if QuestieComms and QuestieComms.remotePlayerClasses then
        classFile = QuestieComms.remotePlayerClasses[playerName] or QuestieComms.remotePlayerClasses[shortName]
    end
    if not classFile and UnitClass then
        local okU, _, cf = pcall(UnitClass, playerName)
        if okU and cf then
            classFile = cf
        elseif shortName ~= playerName then
            local okS, _, cf2 = pcall(UnitClass, shortName)
            if okS and cf2 then classFile = cf2 end
        end
    end
    local cc = classFile and _G.RAID_CLASS_COLORS and _G.RAID_CLASS_COLORS[classFile]
    if cc and cc.r and cc.g and cc.b then
        return string.format("|cff%02x%02x%02x%s|r", math.floor(cc.r * 255 + 0.5), math.floor(cc.g * 255 + 0.5), math.floor(cc.b * 255 + 0.5), shortName)
    end
    return "|cffffffff" .. shortName .. "|r"
end

local function AppendQuestiePartyProgress(tooltip, questId, ownProgress)
    if not tooltip or not questId then return end
    questId = tonumber(questId)
    if not questId or questId <= 0 then return end

    local ql = _G.QuestieLoader
    if not ql or type(ql.ImportModule) ~= "function" then return end

    local okC, QuestieComms = pcall(ql.ImportModule, ql, "QuestieComms")
    if not okC or type(QuestieComms) ~= "table" then return end

    local questLogs = nil
    if type(QuestieComms.GetQuest) == "function" then
        local okG, res = pcall(QuestieComms.GetQuest, QuestieComms, questId)
        if okG and type(res) == "table" then
            questLogs = res
        end
    elseif type(QuestieComms.remoteQuestLogs) == "table" then
        questLogs = QuestieComms.remoteQuestLogs[questId]
    end
    if type(questLogs) ~= "table" then return end

    local myName = UnitName and PlainValue(UnitName("player")) or ""
    local myShort = myName:match("^([^%-]+)") or myName

    local members = {}
    for pName, objectivesData in pairs(questLogs) do
        if type(pName) == "string" and pName ~= "" and type(objectivesData) == "table" then
            local pShort = pName:match("^([^%-]+)") or pName
            if pShort ~= myShort then
                local inGroup = false
                if type(QuestieComms.CheckInGroup) == "function" then
                    local okIn, resIn = pcall(QuestieComms.CheckInGroup, QuestieComms, pName)
                    if okIn and resIn then inGroup = true end
                end
                if not inGroup then
                    if (UnitInParty and (UnitInParty(pName) or UnitInParty(pShort)))
                        or (UnitInRaid and (UnitInRaid(pName) or UnitInRaid(pShort))) then
                        inGroup = true
                    end
                end
                if inGroup then
                    members[#members + 1] = { name = pName, short = pShort, objectives = objectivesData }
                end
            end
        end
    end

    if #members == 0 then return end
    table.sort(members, function(a, b) return a.short < b.short end)

    -- Resolve localized objective labels once (own log -> Blizzard C_QuestLog -> QuestieLib)
    local objLabels = {}
    if type(ownProgress) == "table" then
        for idx, o in ipairs(ownProgress) do
            if o and o.text then
                objLabels[idx] = StripObjectiveCounter(o.text)
            end
        end
    end
    if C_QuestLog and C_QuestLog.GetQuestObjectives then
        local okO, cObjs = pcall(C_QuestLog.GetQuestObjectives, questId)
        if okO and type(cObjs) == "table" then
            for idx, o in ipairs(cObjs) do
                if (not objLabels[idx] or objLabels[idx] == "") and o and o.text then
                    objLabels[idx] = StripObjectiveCounter(o.text)
                end
            end
        end
    end
    local okL, QuestieLib = pcall(ql.ImportModule, ql, "QuestieLib")
    if okL and type(QuestieLib) == "table" and type(QuestieLib.GetLoadedQuestObjectives) == "function" then
        local okQO, qObjs = pcall(QuestieLib.GetLoadedQuestObjectives, questId)
        if okQO and type(qObjs) == "table" then
            for idx, o in ipairs(qObjs) do
                if (not objLabels[idx] or objLabels[idx] == "") and o and o.text then
                    objLabels[idx] = StripObjectiveCounter(o.text)
                end
            end
        end
    end

    local isDE = (GetLocale and GetLocale() == "deDE")
    local headerTxt = isDE and "Gruppenfortschritt (Questie):" or "Party Progress (Questie):"
    local doneTxt = isDE and "Fertig" or "Complete"
    local activeTxt = isDE and "Im Questlog" or "In Quest Log"

    tooltip:AddLine(" ")
    tooltip:AddLine(headerTxt, 0.45, 0.85, 1.0)

    for _, m in ipairs(members) do
        local coloredName = FormatClassColoredPlayer(m.name, QuestieComms)
        local objIndices = {}
        for idx in pairs(m.objectives) do
            if type(idx) == "number" then
                objIndices[#objIndices + 1] = idx
            end
        end
        table.sort(objIndices)

        if #objIndices == 0 then
            tooltip:AddLine("• " .. coloredName .. " |cff90d8ff(" .. activeTxt .. ")|r", 0.85, 0.90, 0.95)
        else
            local allDone = true
            local hasCountable = false
            for _, idx in ipairs(objIndices) do
                local ob = m.objectives[idx]
                local req = tonumber(ob and ob.required) or 0
                local ful = tonumber(ob and ob.fulfilled) or 0
                if req > 0 then
                    hasCountable = true
                    if ful < req then allDone = false end
                end
            end

            if hasCountable and allDone then
                if #objIndices == 1 then
                    local ob = m.objectives[objIndices[1]]
                    local ful = tonumber(ob.fulfilled) or 0
                    local req = tonumber(ob.required) or 0
                    tooltip:AddLine(string.format("• %s: |cff40ff40%d/%d|r |TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t", coloredName, ful, req), 0.85, 0.95, 0.85)
                else
                    tooltip:AddLine(string.format("• %s: |cff40ff40%s|r |TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t", coloredName, doneTxt), 0.85, 0.95, 0.85)
                end
            elseif #objIndices == 1 then
                local idx = objIndices[1]
                local ob = m.objectives[idx]
                local ful = tonumber(ob and ob.fulfilled) or 0
                local req = tonumber(ob and ob.required) or 0
                local lbl = objLabels[idx]
                local counter = (req > 0) and string.format("|cffffd100%d/%d|r", ful, req) or ("|cff90d8ff" .. activeTxt .. "|r")
                if lbl and lbl ~= "" then
                    tooltip:AddLine(string.format("• %s: %s |cffcccccc%s|r", coloredName, counter, lbl), 0.9, 0.9, 0.92, true)
                else
                    tooltip:AddLine(string.format("• %s: %s", coloredName, counter), 0.9, 0.9, 0.92)
                end
            else
                tooltip:AddLine("• " .. coloredName, 1, 1, 1)
                for _, idx in ipairs(objIndices) do
                    local ob = m.objectives[idx]
                    local ful = tonumber(ob and ob.fulfilled) or 0
                    local req = tonumber(ob and ob.required) or 0
                    local done = (req > 0 and ful >= req)
                    local lbl = objLabels[idx] or ("#" .. tostring(idx))
                    local colorHex = done and "|cff40ff40" or "|cffffd100"
                    local suffix = done and " |TInterface\\RaidFrame\\ReadyCheck-Ready:10:10:0:0|t" or ""
                    if req > 0 then
                        tooltip:AddLine(string.format("   %s%d/%d|r %s%s", colorHex, ful, req, lbl, suffix), 0.85, 0.88, 0.92, true)
                    else
                        tooltip:AddLine("   • " .. lbl, 0.85, 0.88, 0.92, true)
                    end
                end
            end
        end
    end
end

function DungeonTracker:AcquireQuestRow(index)
    local scrollChild = self.frame.Body.QuestBox.ScrollChild
    local row = self.questRows[index]
    if not row then
        row = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(22)
        row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

        local leftLine = row:CreateTexture(nil, "OVERLAY", nil, 2)
        leftLine:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
        leftLine:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
        leftLine:SetWidth(3)
        leftLine:SetColorTexture(1, 0.82, 0, 1)
        row.LeftLine = leftLine

        local statusIcon = row:CreateTexture(nil, "ARTWORK")
        statusIcon:SetSize(13, 13)
        statusIcon:SetPoint("LEFT", row, "LEFT", 6, 0)
        row.StatusIcon = statusIcon

        local statusTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        statusTxt:SetPoint("RIGHT", row, "RIGHT", -5, 0)
        statusTxt:SetJustifyH("RIGHT")
        statusTxt:SetWordWrap(false)
        row.StatusText = statusTxt

        local nameTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("LEFT", statusIcon, "RIGHT", 5, 0)
        nameTxt:SetPoint("RIGHT", statusTxt, "LEFT", -6, 0)
        nameTxt:SetJustifyH("LEFT")
        nameTxt:SetWordWrap(false)
        row.NameText = nameTxt

        row:SetScript("OnEnter", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            local qEntry = selfRow.questEntry
            if not qEntry or not qEntry.quest then return end
            local q = qEntry.quest
            local status = qEntry.status or { state = "AVAILABLE" }
            local L = GetL()
            local QD = Prettier.QuestData

            GameTooltip:SetOwner(selfRow, "ANCHOR_RIGHT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(qEntry.title or q.name or "Quest", 1, 0.82, 0, true)

            local lvl = tonumber(q.level) or 60
            local minLvl = tonumber(q.requires or q.minLevel) or lvl
            GameTooltip:AddLine(string.format("%s %d (Min %d)", L.LevelLabel or "Level", lvl, minLvl), 0.78, 0.78, 0.82)

            if status.state == "COMPLETED" then
                GameTooltip:AddLine("|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t " .. L.QuestStatusDoneTip, 0.35, 0.90, 0.45, true)
            elseif status.state == "READY" then
                GameTooltip:AddLine("|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t " .. L.QuestStatusReadyTip, 0.30, 1.0, 0.45, true)
            elseif status.state == "IN_LOG" then
                GameTooltip:AddLine("|TInterface\\GossipFrame\\ActiveQuestIcon:12:12:0:0|t " .. L.QuestStatusLogTip, 0.35, 0.85, 1.0, true)
            elseif status.state == "CHAIN_LOCKED" then
                GameTooltip:AddLine("|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t " .. string.format(L.QuestStatusPreTip, status.chainDone or 0, status.chainTotal or 1), 1.0, 0.60, 0.20, true)
                if status.openStep and status.openStep.name then
                    GameTooltip:AddLine("|cffffd100" .. L.QuestNextPrereq .. "|r |cffffffff" .. tostring(status.openStep.name) .. "|r", 0.9, 0.9, 0.9, true)
                end
            else
                GameTooltip:AddLine("|TInterface\\GossipFrame\\AvailableQuestIcon:12:12:0:0|t " .. L.QuestStatusOpenTip, 1.0, 0.82, 0.0, true)
            end

            if status.progress and #status.progress > 0 then
                GameTooltip:AddLine(" ")
                for _, obj in ipairs(status.progress) do
                    if obj and obj.text and obj.text ~= "" then
                        if obj.finished then
                            GameTooltip:AddLine("• " .. obj.text, 0.40, 0.95, 0.50, true)
                        else
                            GameTooltip:AddLine("• " .. obj.text, 0.85, 0.90, 0.95, true)
                        end
                    end
                end
            end

            AppendQuestiePartyProgress(GameTooltip, q.id, status.progress)

            local pickup = (QD and QD:GetQuestField(q.id, "pickup", q.pickup)) or q.pickup
            local turnin = (QD and QD:GetQuestField(q.id, "turnin", q.turnin)) or q.turnin
            if (pickup and pickup ~= "") or (turnin and turnin ~= "") then
                GameTooltip:AddLine(" ")
                if pickup and pickup ~= "" then
                    GameTooltip:AddLine("|cffffd100" .. L.QuestStartsAt .. "|r |cffffffff" .. pickup .. "|r", 1, 1, 1, true)
                end
                if turnin and turnin ~= "" then
                    GameTooltip:AddLine("|cff66e680" .. L.QuestTurnInAt .. "|r |cffffffff" .. turnin .. "|r", 1, 1, 1, true)
                end
            end

            local objective = (QD and QD:GetQuestField(q.id, "objective", q.objective)) or q.objective
            if objective and objective ~= "" then
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine("|cffffd100" .. L.QuestObjectiveHdr .. "|r", 1, 0.82, 0)
                GameTooltip:AddLine(objective, 0.90, 0.90, 0.92, true)
            end

            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(L.QuestRowClickHint, 0.72, 0.78, 0.88, true)
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function(selfRow)
            GameTooltip:Hide()
            local qEntry = selfRow.questEntry
            local st = qEntry and qEntry.status and qEntry.status.state
            if st == "COMPLETED" then
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, { 0.06, 0.06, 0.08, 0.85 }, { 0.18, 0.18, 0.20, 0.75 })
            elseif st == "READY" then
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, { 0.08, 0.18, 0.12, 0.94 }, { 0.25, 0.65, 0.38, 0.85 })
            elseif st == "IN_LOG" then
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, { 0.08, 0.13, 0.18, 0.94 }, { 0.22, 0.46, 0.62, 0.85 })
            else
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
            end
        end)
        row:SetScript("OnClick", function(selfRow, mouseBtn)
            local qEntry = selfRow.questEntry
            if not qEntry or not qEntry.quest then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local q = qEntry.quest
            local run = DungeonTracker:GetActiveRun()
            local dID = (qEntry.dataID) or (run and run.dataID)

            if mouseBtn == "RightButton" then
                if Prettier.QuestFrame and Prettier.QuestFrame.ToggleShareMenu then
                    Prettier.QuestFrame:ToggleShareMenu(selfRow, q)
                elseif Prettier.QuestData and Prettier.QuestFrame and Prettier.QuestFrame.ShowLocationOnWorldMap then
                    local loc = Prettier.QuestData:GetQuestStartMap(q) or Prettier.QuestData:GetQuestTurninMap(q)
                    if loc then
                        Prettier.QuestFrame:ShowLocationOnWorldMap(loc, qEntry.title or q.name, q.turnin, false)
                    end
                end
            elseif IsShiftKeyDown() then
                if Prettier.QuestFrame and Prettier.QuestFrame.ShareQuest then
                    Prettier.QuestFrame:ShareQuest(q, "AUTO")
                end
            else
                DungeonTracker:OpenQuestInJournal(dID, q.id)
            end
        end)

        self.questRows[index] = row
    end
    return row
end

function DungeonTracker:RefreshQuestList()
    if not self.frame or not self.frame.Body or not self.frame.Body.QuestBox then return end
    local L = GetL()
    local db = EnsureDB()
    local run = self:GetActiveRun()
    local questBox = self.frame.Body.QuestBox
    local QD = Prettier.QuestData

    for _, r in ipairs(self.questRows) do r:Hide() end

    local dispID = self:GetDisplayedDataID()
    local rawQuests = (QD and dispID and QD:GetInstanceQuests(dispID)) or {}
    local playerFaction = UnitFactionGroup and PlainValue(UnitFactionGroup("player")) or nil
    local _, playerClass = false, nil
    if UnitClass then
        local okC, _, cls = pcall(UnitClass, "player")
        if okC then playerClass = PlainValue(cls) end
    end

    local allEntries = {}
    local countInLog = 0
    local countReady = 0
    local countOpen  = 0
    local countDone  = 0

    local STATE_RANK = {
        READY        = 1,
        IN_LOG       = 2,
        AVAILABLE    = 3,
        CHAIN_LOCKED = 4,
        COMPLETED    = 5,
    }

    for _, q in ipairs(rawQuests) do
        if type(q) == "table" and q.id then
            local matchesFaction = (not playerFaction)
                or (not q.faction)
                or (q.faction == "Both")
                or (q.faction == playerFaction)
            local matchesClass = (not q.classOnly)
                or (not playerClass)
                or (q.classOnly == playerClass)

            if matchesFaction and matchesClass then
                local status = (QD and QD:GetQuestStatus(q)) or { state = "AVAILABLE" }
                if run and run.isDemo and dispID == run.dataID and run.demoQuestStates and run.demoQuestStates[q.id] then
                    status = { state = run.demoQuestStates[q.id] }
                end
                local st = status.state or "AVAILABLE"
                if st == "COMPLETED" then
                    countDone = countDone + 1
                elseif st == "READY" then
                    countReady = countReady + 1
                    countInLog = countInLog + 1
                elseif st == "IN_LOG" then
                    countInLog = countInLog + 1
                else
                    countOpen = countOpen + 1
                end

                local qTitle = (QD and QD:GetQuestField(q.id, "name", q.name or q.title)) or q.name or q.title or ("Quest #" .. tostring(q.id))
                allEntries[#allEntries + 1] = {
                    quest  = q,
                    dataID = dispID,
                    title  = qTitle,
                    status = status,
                    rank   = STATE_RANK[st] or 3,
                    level  = tonumber(q.level) or 60,
                }
            end
        end
    end

    table.sort(allEntries, function(a, b)
        if a.rank ~= b.rank then
            return a.rank < b.rank
        end
        if a.level ~= b.level then
            return a.level < b.level
        end
        return tostring(a.title) < tostring(b.title)
    end)

    -- Header summary text
    if #allEntries == 0 then
        questBox.HeaderText:SetText(L.QuestHeaderNone)
        questBox.FilterBtn:Hide()
        questBox.ToggleBtn:Hide()
        questBox.EmptyText:Hide()
        questBox.ScrollFrame:Hide()
        questBox:SetHeight(24)
        self:UpdateTrackerFrameHeight()
        return
    end

    questBox.FilterBtn:Show()
    questBox.ToggleBtn:Show()
    questBox.FilterBtn.Text:SetText(self.questFilterMode == 1 and ("|cff55ccff" .. L.QuestFilterActive .. "|r") or ("|cffffd100" .. L.QuestFilterAll .. "|r"))

    local sumParts = {}
    if countReady > 0 then
        sumParts[#sumParts + 1] = string.format(L.QuestSumReady, countReady)
    end
    local activeInLog = countInLog - countReady
    if activeInLog > 0 or (countInLog == 0 and countReady == 0) then
        sumParts[#sumParts + 1] = string.format(L.QuestSumInLog, activeInLog)
    end
    sumParts[#sumParts + 1] = string.format(L.QuestSumOpen, countOpen)
    sumParts[#sumParts + 1] = string.format(L.QuestSumDone, countDone)
    questBox.HeaderText:SetText(string.format(L.QuestHeaderSummary, table.concat(sumParts, " • ")))

    local isExpanded = db.dungeonTrackerQuestsExpanded and true or false
    questBox.ToggleBtn.Text:SetText(isExpanded and "|cffffd100—|r" or "|cffffd100+|r")

    if not isExpanded then
        questBox.EmptyText:Hide()
        questBox.ScrollFrame:Hide()
        Utils.UpdateScrollBar(questBox.ScrollFrame, 10, 20)
        questBox:SetHeight(24)
        self:UpdateTrackerFrameHeight()
        return
    end

    local filtered = {}
    for _, entry in ipairs(allEntries) do
        if self.questFilterMode == 0 or entry.status.state ~= "COMPLETED" then
            filtered[#filtered + 1] = entry
        end
    end

    if #filtered == 0 then
        questBox:SetHeight(23 + 24 + 4)
        questBox.ScrollFrame:Show()
        questBox.EmptyText:SetText(L.QuestEmptyFiltered)
        questBox.EmptyText:Show()
        questBox.ScrollChild:SetHeight(22)
        Utils.UpdateScrollBar(questBox.ScrollFrame, 22, 24)
        self:UpdateTrackerFrameHeight()
        return
    end

    questBox.EmptyText:Hide()
    questBox.ScrollFrame:Show()

    local rowH = 23
    local visibleRows = math.min(5, #filtered)
    local visH = visibleRows * rowH + 2
    local questBoxH = 23 + visH + 4
    questBox:SetHeight(questBoxH)
    self:UpdateTrackerFrameHeight()

    local totalH = #filtered * rowH + 2
    local needsScroll = Utils.UpdateScrollBar(questBox.ScrollFrame, totalH, visH)
    local availW = 298
    local rowW = needsScroll and (availW - 10) or availW
    questBox.ScrollChild:SetWidth(rowW)
    questBox.ScrollChild:SetHeight(totalH)

    for i, entry in ipairs(filtered) do
        local row = self:AcquireQuestRow(i)
        row.questEntry = entry
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", questBox.ScrollChild, "TOPLEFT", 0, -(i - 1) * rowH)
        row:SetWidth(rowW)

        local st = entry.status and entry.status.state or "AVAILABLE"
        local badgeStr = ""
        local titleColor = "|cffffffff"

        if st == "COMPLETED" then
            Utils.SetBackdrop(row, Media.Backdrops.Row, { 0.06, 0.06, 0.08, 0.85 }, { 0.18, 0.18, 0.20, 0.75 })
            row.LeftLine:SetColorTexture(0.30, 0.65, 0.35, 0.65)
            row.StatusIcon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
            row.StatusIcon:SetVertexColor(0.65, 0.78, 0.65, 0.75)
            titleColor = "|cff808085"
            badgeStr = L.QuestBadgeDone
        elseif st == "READY" then
            Utils.SetBackdrop(row, Media.Backdrops.Row, { 0.08, 0.18, 0.12, 0.94 }, { 0.25, 0.65, 0.38, 0.85 })
            row.LeftLine:SetColorTexture(0.25, 0.95, 0.40, 1.0)
            row.StatusIcon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
            row.StatusIcon:SetVertexColor(0.35, 1.0, 0.45, 1.0)
            titleColor = "|cff55ff77"
            badgeStr = L.QuestBadgeReady
        elseif st == "IN_LOG" then
            Utils.SetBackdrop(row, Media.Backdrops.Row, { 0.08, 0.13, 0.18, 0.94 }, { 0.22, 0.46, 0.62, 0.85 })
            row.LeftLine:SetColorTexture(0.25, 0.75, 1.0, 1.0)
            row.StatusIcon:SetTexture("Interface\\GossipFrame\\ActiveQuestIcon")
            row.StatusIcon:SetVertexColor(1, 1, 1, 1)
            titleColor = "|cff66d9ff"

            -- Extract compact live progress (e.g. "3/8") if available
            local progBadge = nil
            if entry.status.progress and #entry.status.progress > 0 then
                if #entry.status.progress == 1 then
                    local curP, maxP = entry.status.progress[1].text:match("(%d+)%s*/%s*(%d+)")
                    if curP and maxP then
                        progBadge = string.format("|cff66d9ff%s/%s|r", curP, maxP)
                    end
                else
                    local doneObjs = 0
                    for _, o in ipairs(entry.status.progress) do
                        if o.finished then doneObjs = doneObjs + 1 end
                    end
                    progBadge = string.format("|cff66d9ff%d/%d|r", doneObjs, #entry.status.progress)
                end
            end
            badgeStr = progBadge or L.QuestBadgeInLog
        elseif st == "CHAIN_LOCKED" then
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)
            row.LeftLine:SetColorTexture(1.0, 0.58, 0.20, 0.90)
            row.StatusIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
            row.StatusIcon:SetVertexColor(1.0, 0.58, 0.20, 0.95)
            titleColor = "|cffe6b88a"
            badgeStr = string.format(L.QuestBadgePrereq, entry.status.chainDone or 0, entry.status.chainTotal or 1)
        else
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)
            row.LeftLine:SetColorTexture(1.0, 0.82, 0.0, 0.85)
            row.StatusIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
            row.StatusIcon:SetVertexColor(1, 1, 1, 1)
            titleColor = "|cffffffff"
            badgeStr = L.QuestBadgeNotInLog
        end

        local lvlColor = (st == "COMPLETED") and "|cff6e6e73" or "|cffffd100"
        row.NameText:SetText(string.format("%s[%d]|r %s%s|r", lvlColor, entry.level, titleColor, entry.title))
        row.StatusText:SetText(badgeStr)
        row:Show()
    end
end

function DungeonTracker:AcquireLootRow(index)
    local scrollChild = self.frame.Body.LootBox.ScrollChild
    local row = self.lootRows[index]
    if not row then
        row = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(22)
        Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetSize(16, 16)
        icon:SetPoint("LEFT", row, "LEFT", 4, 0)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        row.Icon = icon
        row.IconBorder = Utils.ApplyIconBorder(icon, nil, 16)

        local priceTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        priceTxt:SetPoint("RIGHT", row, "RIGHT", -5, 0)
        priceTxt:SetJustifyH("RIGHT")
        priceTxt:SetWordWrap(false)
        row.PriceText = priceTxt

        local nameTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("LEFT", icon, "RIGHT", 6, 0)
        nameTxt:SetPoint("RIGHT", priceTxt, "LEFT", -6, 0)
        nameTxt:SetJustifyH("LEFT")
        nameTxt:SetWordWrap(false)
        row.NameText = nameTxt

        row:SetScript("OnEnter", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            local entry = selfRow.lootEntry
            if not entry then return end
            AnchorTooltipOutsideFrame(selfRow, DungeonTracker.frame)
            if entry.link then
                GameTooltip:SetHyperlink(entry.link)
            elseif entry.id and GameTooltip.SetItemByID then
                GameTooltip:SetItemByID(entry.id)
            end
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function(selfRow)
            GameTooltip:Hide()
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
        end)
        row:SetScript("OnClick", function(selfRow)
            local entry = selfRow.lootEntry
            if not entry or not entry.link then return end
            if IsShiftKeyDown() then
                local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
                if editBox and editBox:IsShown() then
                    editBox:Insert(entry.link)
                elseif ChatEdit_InsertLink then
                    ChatEdit_InsertLink(entry.link)
                end
            end
        end)

        self.lootRows[index] = row
    end
    return row
end

function DungeonTracker:UpdateTrackerFrameHeight()
    if not self.frame or self.isMinimized or not self.frame.Body then return end
    local body = self.frame.Body
    local wingOffset = (body.WingBar and body.WingBar:IsShown()) and 23 or 0
    local bossPart = (body.BossBox and body.BossBox:IsShown()) and ((body.BossBox:GetHeight() or 70) + 4) or 0
    local statsPart = 78
    local questPart = (body.QuestBox and body.QuestBox:IsShown()) and (4 + (body.QuestBox:GetHeight() or 24)) or 0
    local lootBoxH = (body.LootBox and body.LootBox:GetHeight()) or 24
    self.frame:SetHeight(63 + wingOffset + bossPart + statsPart + questPart + 4 + lootBoxH + 4)
end

function DungeonTracker:RefreshLootList()
    if not self.frame or not self.frame.Body then return end
    local L = GetL()
    local db = EnsureDB()
    local run = self:GetActiveRun()
    local lootBox = self.frame.Body.LootBox

    for _, r in ipairs(self.lootRows) do r:Hide() end

    local isExpanded = db.dungeonTrackerLootExpanded and true or false
    if lootBox.ToggleBtn and lootBox.ToggleBtn.Text then
        lootBox.ToggleBtn.Text:SetText(isExpanded and "|cffffd100—|r" or "|cffffd100+|r")
    end

    lootBox.FilterBtn.Text:SetText(self.lootQualityFilter >= 1 and ("|cffffffff" .. (L.FilterWhitePlus or L.FilterGreenPlus) .. "|r") or ("|cffffd100" .. L.FilterAll .. "|r"))

    local items = (run and run.lootedItems) or {}
    local filtered = {}
    for _, it in ipairs(items) do
        local _, _, liveQual = SafeGetItemInfo(it.id)
        if liveQual ~= nil then it.quality = liveQual end
        local q = (it.quality ~= nil) and it.quality or 1
        if q >= self.lootQualityFilter then
            filtered[#filtered + 1] = it
        end
    end
    SortLootEntries(filtered)

    lootBox.HeaderText:SetText(string.format(L.LootHeader, #filtered))

    -- Dynamic height: compact 24px header when collapsed or 0 items; grows 1..5 items when expanded, then scrolls
    if not isExpanded or #items == 0 then
        lootBox.EmptyText:Hide()
        lootBox.ScrollFrame:Hide()
        Utils.UpdateScrollBar(lootBox.ScrollFrame, 10, 20)
        lootBox:SetHeight(24)
        self:UpdateTrackerFrameHeight()
        return
    elseif #filtered == 0 then
        lootBox:SetHeight(23 + 24 + 4)
        lootBox.ScrollFrame:Show()
        lootBox.EmptyText:SetText(L.EmptyLoot)
        lootBox.EmptyText:Show()
        lootBox.ScrollChild:SetHeight(22)
        Utils.UpdateScrollBar(lootBox.ScrollFrame, 22, 24)
        self:UpdateTrackerFrameHeight()
        return
    end

    lootBox.EmptyText:Hide()
    lootBox.ScrollFrame:Show()

    local rowH = 23
    local visibleRows = math.min(5, #filtered)
    local visH = visibleRows * rowH + 2
    local lootBoxH = 23 + visH + 4
    lootBox:SetHeight(lootBoxH)
    self:UpdateTrackerFrameHeight()

    local totalH = #filtered * rowH + 2
    local needsScroll = Utils.UpdateScrollBar(lootBox.ScrollFrame, totalH, visH)
    local availW = 298
    local rowW = needsScroll and (availW - 10) or availW
    lootBox.ScrollChild:SetWidth(rowW)
    lootBox.ScrollChild:SetHeight(totalH)

    for i, entry in ipairs(filtered) do
        local row = self:AcquireLootRow(i)
        row.lootEntry = entry
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", lootBox.ScrollChild, "TOPLEFT", 0, -(i - 1) * rowH)
        row:SetWidth(rowW)

        local liveName, liveLink, liveQuality, _, _, _, _, _, _, liveTex, livePrice = SafeGetItemInfo(entry.id)
        local iconTex = liveTex or entry.icon or "Interface\\Icons\\INV_Misc_QuestionMark"
        local dispName = liveName or entry.name or ("Item #" .. tostring(entry.id))
        local qual = liveQuality or entry.quality or 1
        local uPrice = (livePrice and livePrice > 0 and livePrice) or entry.unitPrice or 0
        if liveLink then entry.link = liveLink end

        row.Icon:SetTexture(iconTex)
        local qHex = QUALITY_HEX[qual] or "ffffffff"
        local countSuffix = (entry.count and entry.count > 1) and (" |cffffd100x" .. tostring(entry.count) .. "|r") or ""
        row.NameText:SetText("|c" .. qHex .. dispName .. "|r" .. countSuffix)

        if uPrice > 0 then
            row.PriceText:SetText(FormatMoneyCompact(uPrice * (entry.count or 1)))
        else
            row.PriceText:SetText("")
        end
        row:Show()
    end
end

function DungeonTracker:RefreshUI()
    if not EnsureThemeRefs() then return end
    local frame = self:CreateFrame()
    if not frame then return end

    local L = GetL()
    local db = EnsureDB()
    local isIn, liveDataID, liveMapID = self:ResolveCurrentInstance()

    if not db.activeDungeonRun then
        local fallbackID = liveDataID
        if not fallbackID and _G.AtlasLootJournal and _G.AtlasLootJournal.db and _G.AtlasLootJournal.db.GUI then
            local sel = _G.AtlasLootJournal.db.GUI.selected
            if sel and sel[1] == "AtlasLootJournal_DungeonsAndRaids" and sel[2] then
                fallbackID = sel[2]
            end
        end
        db.activeDungeonRun = CreateFreshRun(fallbackID or "TheDeadmines", liveMapID, not isIn)
    end

    local run = db.activeDungeonRun
    local dispID, isBrowsing = self:GetDisplayedDataID()
    dispID = dispID or run.dataID
    local isFarmView = (run and run.isFarmSession and not isBrowsing) and true or false
    local instTitle, bosses = self:GetInstanceTitleAndBosses(dispID)

    -- Header
    if isFarmView then
        frame.HeaderBar.Icon:SetTexture("Interface\\Icons\\INV_Misc_Bag_10")
        local farmName = (run.sessionName and run.sessionName ~= "" and run.sessionName) or (L.FarmGroupTitle or "Farm Session")
        frame.HeaderBar.Title:SetText(farmName .. (L.FarmBadge or ""))
    else
        frame.HeaderBar.Icon:SetTexture("Interface\\Icons\\INV_Misc_Head_Dragon_01")
        local previewSuffix = (not isIn and run.isPreview and not run.isDemo and not isBrowsing) and ("|cff888888" .. L.PreviewBadge .. "|r") or ""
        frame.HeaderBar.Title:SetText(instTitle .. previewSuffix)
    end
    if frame.HeaderBar.FarmBtn then
        local isFarmActive = (run and run.isFarmSession and not run.completed) and true or false
        if isFarmActive then
            Utils.SetBackdrop(frame.HeaderBar.FarmBtn, Media.Backdrops.Small, { 0.10, 0.30, 0.21, 0.98 }, { 0.38, 0.92, 0.66, 1 })
        else
            Utils.SetBackdrop(frame.HeaderBar.FarmBtn, Media.Backdrops.Small, { 0.08, 0.22, 0.16, 0.94 }, { 0.24, 0.72, 0.50, 0.90 })
        end
    end
    frame.HeaderBar.MinBtn.Text:SetText(self.isMinimized and "|cffffd100+|r" or "|cffffd100—|r")

    -- Show Return-to-Current-Instance button only when physically inside an instance & viewing a different one
    local showReturnBtn = (isIn and liveDataID and dispID ~= liveDataID) and true or false
    if frame.HeaderBar.ReturnBtn and frame.HeaderBar.TitleBtn then
        frame.HeaderBar.TitleBtn:ClearAllPoints()
        frame.HeaderBar.TitleBtn:SetPoint("LEFT", frame.HeaderBar.Icon, "RIGHT", 5, 0)
        if showReturnBtn then
            frame.HeaderBar.ReturnBtn:Show()
            frame.HeaderBar.TitleBtn:SetPoint("RIGHT", frame.HeaderBar.ReturnBtn, "LEFT", -3, 0)
        else
            frame.HeaderBar.ReturnBtn:Hide()
            frame.HeaderBar.TitleBtn:SetPoint("RIGHT", frame.HeaderBar.DragBtn, "LEFT", -3, 0)
        end
    end

    self:RefreshTimerDisplay()

    if self.isMinimized then
        frame.Body:Hide()
        frame:SetHeight(64)
        return
    end
    frame.Body:Show()

    -- Multi-Wing Switcher Bar (if in Scarlet Monastery, Dire Maul, or Blackrock Spire)
    local wingGroup = (not isBrowsing) and run.instMapID and MULTI_WING_GROUPS[run.instMapID]
    local topOffset = 0
    for _, wb in ipairs(self.wingButtons) do wb:Hide() end
    if wingGroup then
        frame.Body.WingBar:Show()
        local isDE = IsGermanLocale()
        local numW = #wingGroup.wings
        local wWidth = math.floor((308 - (numW - 1) * 4) / numW)
        for i, wDef in ipairs(wingGroup.wings) do
            local wBtn = self.wingButtons[i]
            if not wBtn then
                wBtn = CreateFrame("Button", nil, frame.Body.WingBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                wBtn:SetHeight(18)
                local wt = wBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                wt:SetPoint("CENTER", 0, 0)
                wBtn.Text = wt
                self.wingButtons[i] = wBtn
            end
            wBtn:SetWidth(wWidth)
            wBtn:ClearAllPoints()
            wBtn:SetPoint("TOPLEFT", frame.Body.WingBar, "TOPLEFT", (i - 1) * (wWidth + 4), 0)
            local isAct = (run.dataID == wDef.key)
            if isAct then
                Utils.SetBackdrop(wBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
                wBtn.Text:SetTextColor(1, 0.82, 0, 1)
            else
                Utils.SetBackdrop(wBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
                wBtn.Text:SetTextColor(0.75, 0.75, 0.78, 1)
            end
            wBtn.Text:SetText(isDE and wDef.shortDE or wDef.shortEN)
            wBtn:SetScript("OnClick", function()
                PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
                run.dataID = wDef.key
                DungeonTracker:CheckCompletionState(run)
                DungeonTracker:RefreshUI()
            end)
            wBtn:Show()
        end
        topOffset = -23
    else
        frame.Body.WingBar:Hide()
    end

    -- Boss Portraits Grid (7 per row)
    for _, bBtn in ipairs(self.bossButtons) do bBtn:Hide() end
    local killedCount = 0
    local perRow = 7
    local iconSize = 36
    local gap = 6
    for idx, b in ipairs(bosses) do
        local isKilled = (not isBrowsing) and (self:GetBossKillTime(run, dispID, b.bossIndex) ~= nil)
        if isKilled then killedCount = killedCount + 1 end

        local btn = self:AcquireBossButton(idx)
        btn.bossData = b
        local rowIdx = math.floor((idx - 1) / perRow)
        local colIdx = (idx - 1) % perRow
        btn:ClearAllPoints()
        btn:SetPoint("TOPLEFT", frame.Body.BossBox.Grid, "TOPLEFT", colIdx * (iconSize + gap), -rowIdx * (iconSize + gap))

        local portraitSet = false
        if b.customIcon then
            btn.Icon:SetTexture(b.customIcon)
            btn.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            portraitSet = true
        elseif b.displayID and SetPortraitTextureFromCreatureDisplayID then
            btn.Icon:SetTexCoord(0, 1, 0, 1)
            local ok = pcall(SetPortraitTextureFromCreatureDisplayID, btn.Icon, b.displayID)
            portraitSet = ok
        end
        if not portraitSet then
            btn.Icon:SetTexture("Interface\\Icons\\INV_Misc_Head_Dragon_01")
            btn.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end

        local shortLvl = ""
        if type(b.level) == "number" then
            shortLvl = (b.level == 999) and "??" or tostring(b.level)
        elseif type(b.level) == "table" and b.level[1] then
            shortLvl = tostring(b.level[1])
        end
        btn.LvlText:SetText(shortLvl)

        local borderColor
        if b.isRare then
            borderColor = isKilled and { 0.45, 0.48, 0.52, 1 } or { 0.72, 0.76, 0.82, 1 }
        else
            borderColor = isKilled and { 0.58, 0.48, 0.14, 1 } or { 1.00, 0.82, 0.18, 1 }
        end
        Utils.SetBackdrop(btn, Media.Backdrops.Small, { 0.05, 0.05, 0.06, 1 }, borderColor)
        if btn.IconBorder then
            if btn.IconBorder.SetDesaturated then btn.IconBorder:SetDesaturated(true) end
            btn.IconBorder:SetVertexColor(borderColor[1], borderColor[2], borderColor[3], 1)
        end

        if isKilled then
            if btn.Icon.SetDesaturated then btn.Icon:SetDesaturated(true) end
            btn.Icon:SetVertexColor(0.50, 0.50, 0.50, 1)
            btn.CheckTex:Show()
            btn.LvlText:SetTextColor(0.55, 0.95, 0.55, 1)
        else
            if btn.Icon.SetDesaturated then btn.Icon:SetDesaturated(false) end
            btn.Icon:SetVertexColor(1, 1, 1, 1)
            btn.CheckTex:Hide()
            if b.isRare then
                btn.LvlText:SetTextColor(0.82, 0.85, 0.90, 1)
            else
                btn.LvlText:SetTextColor(1, 0.82, 0, 1)
            end
        end

        btn:Show()
    end

    local totalBosses = #bosses
    local remainingBosses = math.max(0, totalBosses - killedCount)
    frame.Body.BossBox.HeaderText:SetText(string.format(L.BossesHeader, killedCount, totalBosses, remainingBosses))

    local numBossRows = math.max(1, math.ceil(totalBosses / perRow))
    local gridH = numBossRows * iconSize + math.max(0, numBossRows - 1) * gap
    frame.Body.BossBox.Grid:SetHeight(gridH)
    local bossBoxH = 28 + gridH + 6
    frame.Body.BossBox:ClearAllPoints()
    frame.Body.BossBox:SetPoint("TOPLEFT", frame.Body, "TOPLEFT", 0, topOffset)
    frame.Body.BossBox:SetPoint("TOPRIGHT", frame.Body, "TOPRIGHT", 0, topOffset)
    frame.Body.BossBox:SetHeight(bossBoxH)

    -- Compact layout for Open-World Farm Sessions (hide BossBox & QuestBox)
    local statsBox = frame.Body.StatsBox
    local questBox = frame.Body.QuestBox
    local lootBox = frame.Body.LootBox
    if isFarmView then
        frame.Body.WingBar:Hide()
        frame.Body.BossBox:Hide()
        questBox:Hide()
        statsBox:ClearAllPoints()
        statsBox:SetPoint("TOPLEFT", frame.Body, "TOPLEFT", 0, 0)
        statsBox:SetPoint("TOPRIGHT", frame.Body, "TOPRIGHT", 0, 0)
        lootBox:ClearAllPoints()
        lootBox:SetPoint("TOPLEFT", statsBox, "BOTTOMLEFT", 0, -4)
        lootBox:SetPoint("TOPRIGHT", statsBox, "BOTTOMRIGHT", 0, -4)
    else
        frame.Body.BossBox:Show()
        questBox:Show()
        statsBox:ClearAllPoints()
        statsBox:SetPoint("TOPLEFT", frame.Body.BossBox, "BOTTOMLEFT", 0, -4)
        statsBox:SetPoint("TOPRIGHT", frame.Body.BossBox, "BOTTOMRIGHT", 0, -4)
        lootBox:ClearAllPoints()
        lootBox:SetPoint("TOPLEFT", questBox, "BOTTOMLEFT", 0, -4)
        lootBox:SetPoint("TOPRIGHT", questBox, "BOTTOMRIGHT", 0, -4)
    end

    -- Stats Grid (Rohgold, XP, Beutewert, Kills/Tode)
    statsBox.GoldCard.Text:SetText("|cffffd100" .. L.StatRawGold .. ":|r " .. FormatMoneyCompact(run.rawGold or 0))

    local playerLvl = (UnitLevel and UnitLevel("player")) or 60
    local maxLvl = (GetMaxPlayerLevel and GetMaxPlayerLevel()) or 60
    if playerLvl >= maxLvl and (run.xpGained or 0) == 0 then
        statsBox.XPCard.Text:SetText("|cffffd100XP:|r |cff9a9a9a" .. string.format(L.MaxLevelText, playerLvl) .. "|r")
    else
        statsBox.XPCard.Text:SetText("|cffffd100XP:|r |cffb480ff+" .. FormatNumberThousands(run.xpGained or 0) .. "|r")
    end

    local totalVendorVal = 0
    for _, it in ipairs(run.lootedItems or {}) do
        local _, _, _, _, _, _, _, _, _, _, livePrice = SafeGetItemInfo(it.id)
        local uPrice = (livePrice and livePrice > 0 and livePrice) or it.unitPrice or 0
        totalVendorVal = totalVendorVal + uPrice * (it.count or 1)
    end
    statsBox.ValueCard.Text:SetText("|cffffd100" .. (L.StatLootShort or "Loot") .. ":|r " .. FormatMoneyCompact(totalVendorVal))
    statsBox.KillsCard.Text:SetText(string.format("|cffffd100%s:|r |cffffffff%d|r  •  |cffff6060%s: %d|r", L.StatKillsShort or "Kills", run.kills or 0, L.StatDeathsShort or "Deaths", run.deaths or 0))

    if run.startMoney == nil then
        local curM = (GetMoney and tonumber(PlainValue(GetMoney()))) or 0
        run.startMoney = math.max(0, curM - (run.rawGold or 0))
    end
    local startM = run.startMoney or 0
    local totalProfit = (run.rawGold or 0) + totalVendorVal
    if statsBox.BalanceCard then
        if self.goldBalanceMode == 1 then
            statsBox.BalanceCard.Text:SetText(string.format(
                "|cffffd100%s:|r %s   •   |cff40ff40%s:|r %s",
                L.GoldBeforeShort or "Before",
                FormatMoneyCompact(startM),
                L.GoldAfterShort or "After",
                FormatMoneyCompact(startM + totalProfit)
            ))
        else
            statsBox.BalanceCard.Text:SetText(string.format(
                "|cffffd100%s:|r %s   •   |cff40ff40%s: +|r%s",
                L.GoldStartShort or "Start",
                FormatMoneyCompact(startM),
                L.GoldTotalShort or "Total",
                FormatMoneyCompact(totalProfit)
            ))
        end
    end

    self:RefreshQuestList()
    self:RefreshLootList()
    self:UpdateTrackerFrameHeight()
end

function DungeonTracker:RefreshLocale()
    if self.frame then
        self:RefreshUI()
    end
    if self.statsFrame and self.RefreshStatsUI then
        self:RefreshStatsUI()
    end
end

function DungeonTracker:Toggle()
    local frame = self:CreateFrame()
    if not frame then return end
    local db = EnsureDB()
    if frame:IsShown() then
        db.dungeonTrackerOpen = false
        frame:Hide()
    else
        local isIn, liveDataID, liveMapID = self:ResolveCurrentInstance()
        local now = (GetServerTime and GetServerTime()) or time()
        if isIn and liveDataID then
            local cur = db.activeDungeonRun
            local isSameRun = cur
                and not cur.isPreview
                and not cur.isFarmSession
                and ((liveMapID and cur.instMapID == liveMapID) or (cur.dataID == liveDataID))
                and ((now - (cur.lastActiveAt or now)) < 5400)
            if not isSameRun then
                if cur and self:HasRunActivity(cur) then
                    self:SyncActiveRunToHistory()
                end
                db.activeDungeonRun = CreateFreshRun(liveDataID, liveMapID, false)
                self.countedDeadGuids = {}
                self.viewOverrideDataID = nil
            else
                cur.lastActiveAt = now
                if not MULTI_WING_GROUPS[liveMapID] then
                    cur.dataID = liveDataID
                end
            end
            self:InitOrRecoverBagState()
            self:SyncActiveRunToHistory()
            self.lastRunTickTime = GetTime and GetTime() or 0
        elseif not db.activeDungeonRun or db.activeDungeonRun.isPreview then
            -- Opened outside a dungeon without an active Farm Session: show preview (idle, not tracking)
            local sel = _G.AtlasLootJournal and _G.AtlasLootJournal.db and _G.AtlasLootJournal.db.GUI and _G.AtlasLootJournal.db.GUI.selected
            local previewID = (sel and sel[1] == "AtlasLootJournal_DungeonsAndRaids" and sel[2]) or "TheDeadmines"
            if not db.activeDungeonRun or db.activeDungeonRun.dataID ~= previewID then
                db.activeDungeonRun = CreateFreshRun(previewID, nil, true)
            end
        end
        db.dungeonTrackerOpen = true
        self.isMinimized = db.dungeonTrackerMinimized and true or false
        if self.RestoreTrackerPositionAndScale then
            self:RestoreTrackerPositionAndScale()
        end
        frame:Show()
        self:RefreshUI()
    end
end

-- =========================================================================
-- 3B. Dungeon Statistics & Run History Window (Where & When, Loot, Sort & Delete)
-- =========================================================================
function DungeonTracker:GetRunTotalLootValue(run)
    if not run or not run.lootedItems then return 0 end
    local val = 0
    for _, it in ipairs(run.lootedItems) do
        local _, _, _, _, _, _, _, _, _, _, livePrice = SafeGetItemInfo(it.id)
        local uPrice = (livePrice and livePrice > 0 and livePrice) or it.unitPrice or 0
        val = val + uPrice * (it.count or 1)
    end
    return val
end

function DungeonTracker:GetRunKilledBossCount(run)
    if not run or not run.bossKills then return 0 end
    local c = 0
    for _, kTime in pairs(run.bossKills) do
        if kTime then c = c + 1 end
    end
    return c
end

function DungeonTracker:CreateStatsFrame()
    if self.statsFrame then return self.statsFrame end
    if not EnsureThemeRefs() then return nil end

    local L = GetL()
    local db = EnsureDB()

    local sFrame = CreateFrame("Frame", "AtlasLootJournal_Prettier_DungeonStatsFrame", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    sFrame:SetSize(760, 492)
    sFrame:SetFrameStrata("DIALOG")
    sFrame:SetFrameLevel(85)
    sFrame:SetClampedToScreen(true)
    sFrame:SetMovable(true)
    sFrame:EnableMouse(true)
    sFrame:RegisterForDrag("LeftButton")

    Utils.SetBackdrop(sFrame, Media.Backdrops.Row, { 0.05, 0.05, 0.06, 0.96 }, Colors.AccentGold)
    sFrame:Hide()
    self.statsFrame = sFrame

    if type(UISpecialFrames) == "table" then
        local found = false
        for _, fn in ipairs(UISpecialFrames) do
            if fn == "AtlasLootJournal_Prettier_DungeonStatsFrame" then found = true break end
        end
        if not found then
            table.insert(UISpecialFrames, "AtlasLootJournal_Prettier_DungeonStatsFrame")
        end
    end

    local function SaveStatsPosition()
        local db2 = EnsureDB()
        local curScale = sFrame:GetScale() or 1.0
        db2.dungeonStatsScale = curScale
        if sFrame:GetLeft() and sFrame:GetTop() then
            local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
            local effScale = sFrame:GetEffectiveScale() or (curScale * uipScale)
            local screenLeft = sFrame:GetLeft() * effScale
            local screenTop = sFrame:GetTop() * effScale
            local anchorX = (screenLeft / uipScale) / curScale
            local anchorY = (screenTop / uipScale) / curScale
            sFrame:ClearAllPoints()
            sFrame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)
            db2.dungeonStatsPos = {
                point      = "TOPLEFT",
                relPoint   = "BOTTOMLEFT",
                x          = anchorX,
                y          = anchorY,
                screenLeft = screenLeft,
                screenTop  = screenTop,
            }
        end
    end

    local function RestoreStatsPositionAndScale()
        local db2 = EnsureDB()
        local savedScale = math.max(0.60, math.min(1.60, tonumber(db2.dungeonStatsScale) or 1.0))
        sFrame:SetScale(savedScale)
        local pos2 = db2.dungeonStatsPos or { point = "CENTER", relPoint = "CENTER", x = 0, y = 0 }
        sFrame:ClearAllPoints()
        if pos2.screenLeft and pos2.screenTop then
            local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
            local anchorX = (pos2.screenLeft / uipScale) / savedScale
            local anchorY = (pos2.screenTop / uipScale) / savedScale
            sFrame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)
        else
            sFrame:SetPoint(pos2.point or "CENTER", UIParent, pos2.relPoint or "CENTER", pos2.x or 0, pos2.y or 0)
        end
        if sFrame.HeaderBar and sFrame.HeaderBar.ScaleBtn and sFrame.HeaderBar.ScaleBtn.Text then
            sFrame.HeaderBar.ScaleBtn.Text:SetText(string.format("|cffffd100%d%%|r", math.floor(savedScale * 100 + 0.5)))
        end
    end
    self.RestoreStatsPositionAndScale = RestoreStatsPositionAndScale

    local function ApplyStatsScale(desiredScale, refScreenLeft, refScreenTop)
        local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
        local newScale = math.max(0.60, math.min(1.60, tonumber(desiredScale) or 1.0))
        newScale = math.floor(newScale * 100 + 0.5) / 100
        local effScaleNow = sFrame:GetEffectiveScale() or (newScale * uipScale)
        local curLeft = refScreenLeft or ((sFrame:GetLeft() or 300) * effScaleNow)
        local curTop = refScreenTop or ((sFrame:GetTop() or 800) * effScaleNow)
        sFrame:SetScale(newScale)
        local anchorX = (curLeft / uipScale) / newScale
        local anchorY = (curTop / uipScale) / newScale
        sFrame:ClearAllPoints()
        sFrame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", anchorX, anchorY)
        local db2 = EnsureDB()
        db2.dungeonStatsScale = newScale
        db2.dungeonStatsPos = {
            point      = "TOPLEFT",
            relPoint   = "BOTTOMLEFT",
            x          = anchorX,
            y          = anchorY,
            screenLeft = curLeft,
            screenTop  = curTop,
        }
        if sFrame.HeaderBar and sFrame.HeaderBar.ScaleBtn and sFrame.HeaderBar.ScaleBtn.Text then
            sFrame.HeaderBar.ScaleBtn.Text:SetText(string.format("|cffffd100%d%%|r", math.floor(newScale * 100 + 0.5)))
        end
    end

    sFrame:SetScript("OnDragStart", function(f) f:StartMoving() end)
    sFrame:SetScript("OnDragStop", function(f)
        f:StopMovingOrSizing()
        SaveStatsPosition()
    end)
    RestoreStatsPositionAndScale()

    -- 1. Top Header Bar
    local headerBar = CreateFrame("Frame", nil, sFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerBar:SetPoint("TOPLEFT", sFrame, "TOPLEFT", 4, -4)
    headerBar:SetPoint("TOPRIGHT", sFrame, "TOPRIGHT", -4, -4)
    headerBar:SetHeight(26)
    Utils.SetBackdrop(headerBar, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
    headerBar:EnableMouse(true)
    headerBar:RegisterForDrag("LeftButton")
    headerBar:SetScript("OnDragStart", function() sFrame:StartMoving() end)
    headerBar:SetScript("OnDragStop", function()
        sFrame:StopMovingOrSizing()
        SaveStatsPosition()
    end)
    sFrame.HeaderBar = headerBar

    local headerIcon = headerBar:CreateTexture(nil, "ARTWORK")
    headerIcon:SetSize(16, 16)
    headerIcon:SetPoint("LEFT", headerBar, "LEFT", 7, 0)
    headerIcon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    headerIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    Utils.ApplyIconBorder(headerIcon, nil, 16)

    local closeBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(18, 18)
    closeBtn:SetPoint("RIGHT", headerBar, "RIGHT", -4, 0)
    Utils.SetBackdrop(closeBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local closeTxt = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    closeTxt:SetPoint("CENTER", 0, 0)
    closeTxt:SetText("|cffff6060×|r")
    closeBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
    end)
    closeBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    closeBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_CLOSE or 851)
        sFrame:Hide()
    end)

    local scaleBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    scaleBtn:SetSize(38, 18)
    scaleBtn:SetPoint("RIGHT", closeBtn, "LEFT", -4, 0)
    scaleBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    scaleBtn:EnableMouseWheel(true)
    Utils.SetBackdrop(scaleBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local scaleTxt = scaleBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    scaleTxt:SetPoint("CENTER", 0, 0)
    scaleTxt:SetText(string.format("|cffffd100%d%%|r", math.floor((db.dungeonStatsScale or 1.0) * 100 + 0.5)))
    scaleBtn.Text = scaleTxt
    scaleBtn:SetScript("OnMouseWheel", function(_, delta)
        local cur = sFrame:GetScale() or 1.0
        ApplyStatsScale(cur + ((delta and delta > 0) and 0.05 or -0.05))
    end)
    scaleBtn:SetScript("OnClick", function(_, mouseBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if mouseBtn == "RightButton" then
            ApplyStatsScale(1.0)
        else
            local cur = sFrame:GetScale() or 1.0
            local nextScale = cur + 0.10
            if nextScale > 1.50 then nextScale = 0.70 end
            ApplyStatsScale(nextScale)
        end
    end)
    headerBar.ScaleBtn = scaleBtn

    local headerTitle = headerBar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    headerTitle:SetPoint("LEFT", headerIcon, "RIGHT", 7, 0)
    headerTitle:SetPoint("RIGHT", scaleBtn, "LEFT", -6, 0)
    headerTitle:SetJustifyH("LEFT")
    headerTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    headerBar.Title = headerTitle

    -- 2. Summary Cards Strip (4 Cards)
    local sumStrip = CreateFrame("Frame", nil, sFrame)
    sumStrip:SetPoint("TOPLEFT", headerBar, "BOTTOMLEFT", 0, -4)
    sumStrip:SetPoint("TOPRIGHT", headerBar, "BOTTOMRIGHT", 0, -4)
    sumStrip:SetHeight(24)
    sFrame.SummaryStrip = sumStrip

    local function CreateSummaryCard(col, iconPath)
        local cardW = 185
        local c = CreateFrame("Frame", nil, sumStrip, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        c:SetSize(cardW, 24)
        c:SetPoint("TOPLEFT", sumStrip, "TOPLEFT", col * (cardW + 4), 0)
        Utils.SetBackdrop(c, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        local ic = c:CreateTexture(nil, "ARTWORK")
        ic:SetSize(14, 14)
        ic:SetPoint("LEFT", c, "LEFT", 6, 0)
        ic:SetTexture(iconPath)
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        local txt = c:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        txt:SetPoint("LEFT", ic, "RIGHT", 5, 0)
        txt:SetPoint("RIGHT", c, "RIGHT", -5, 0)
        txt:SetJustifyH("LEFT")
        txt:SetWordWrap(false)
        c.Text = txt
        return c
    end
    sumStrip.RunsCard = CreateSummaryCard(0, "Interface\\Icons\\INV_Misc_Head_Dragon_01")
    sumStrip.TimeCard = CreateSummaryCard(1, "Interface\\Icons\\INV_Misc_PocketWatch_01")
    sumStrip.GoldCard = CreateSummaryCard(2, "Interface\\Icons\\INV_Misc_Coin_01")
    sumStrip.XPCard   = CreateSummaryCard(3, "Interface\\Icons\\Spell_Holy_EmpowerChampion")

    -- 3. Search, Sort & Clear All Toolbar
    local toolbar = CreateFrame("Frame", nil, sFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    toolbar:SetPoint("TOPLEFT", sumStrip, "BOTTOMLEFT", 0, -4)
    toolbar:SetPoint("TOPRIGHT", sumStrip, "BOTTOMRIGHT", 0, -4)
    toolbar:SetHeight(26)
    Utils.SetBackdrop(toolbar, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
    sFrame.Toolbar = toolbar

    -- Search Box
    local searchBox = CreateFrame("EditBox", nil, toolbar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchBox:SetSize(148, 20)
    searchBox:SetPoint("LEFT", toolbar, "LEFT", 4, 0)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject("GameFontHighlightSmall")
    searchBox:SetTextInsets(20, 18, 0, 0)
    Utils.SetBackdrop(searchBox, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local sIcon = searchBox:CreateTexture(nil, "ARTWORK")
    sIcon:SetSize(12, 12)
    sIcon:SetPoint("LEFT", searchBox, "LEFT", 5, 0)
    sIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    sIcon:SetVertexColor(0.7, 0.7, 0.7, 1)

    local sPlaceholder = searchBox:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    sPlaceholder:SetPoint("LEFT", sIcon, "RIGHT", 4, 0)
    sPlaceholder:SetPoint("RIGHT", searchBox, "RIGHT", -16, 0)
    sPlaceholder:SetJustifyH("LEFT")
    sPlaceholder:SetWordWrap(false)
    searchBox.Placeholder = sPlaceholder

    local sClear = CreateFrame("Button", nil, searchBox)
    sClear:SetSize(14, 14)
    sClear:SetPoint("RIGHT", searchBox, "RIGHT", -3, 0)
    local sClearTxt = sClear:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    sClearTxt:SetPoint("CENTER", 0, 0)
    sClearTxt:SetText("|cff999999×|r")
    sClear:Hide()
    sClear:SetScript("OnClick", function()
        searchBox:SetText("")
        searchBox:ClearFocus()
    end)

    searchBox:SetScript("OnEscapePressed", function(eb) eb:ClearFocus() end)
    searchBox:SetScript("OnEnterPressed", function(eb) eb:ClearFocus() end)
    searchBox:SetScript("OnTextChanged", function(eb)
        local txt = eb:GetText() or ""
        DungeonTracker.statsSearchText = txt
        if txt == "" then
            sPlaceholder:Show()
            sClear:Hide()
        else
            sPlaceholder:Hide()
            sClear:Show()
        end
        DungeonTracker:RefreshStatsUI()
    end)
    toolbar.SearchBox = searchBox

    -- Clear All Button on the right of Toolbar
    local clearAllBtn = CreateFrame("Button", nil, toolbar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    clearAllBtn:SetSize(96, 20)
    clearAllBtn:SetPoint("RIGHT", toolbar, "RIGHT", -4, 0)
    Utils.SetBackdrop(clearAllBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local clearAllTxt = clearAllBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    clearAllTxt:SetPoint("CENTER", 0, 0)
    clearAllBtn.Text = clearAllTxt
    clearAllBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, { 1.0, 0.35, 0.35, 1.0 })
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(L2.StatsClearAll, 1, 0.35, 0.35)
        GameTooltip:AddLine(L2.StatsClearTooltip, 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    clearAllBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        if not selfBtn.confirmPending then
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        end
    end)
    clearAllBtn:SetScript("OnClick", function(selfBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        local L2 = GetL()
        if selfBtn.confirmPending then
            selfBtn.confirmPending = false
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            DungeonTracker:ClearAllHistoryRuns()
        else
            selfBtn.confirmPending = true
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.35, 0.08, 0.08, 0.95 }, { 1.0, 0.35, 0.35, 1.0 })
            selfBtn.Text:SetText("|cffff6060" .. L2.StatsClearConfirm .. "|r")
            if C_Timer and C_Timer.After then
                C_Timer.After(3.5, function()
                    if selfBtn.confirmPending then
                        selfBtn.confirmPending = false
                        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
                        if sFrame:IsShown() then DungeonTracker:RefreshStatsUI() end
                    end
                end)
            end
        end
    end)
    toolbar.ClearAllBtn = clearAllBtn

    -- Group by Dungeon Toggle Button (left of Clear All)
    local groupBtn = CreateFrame("Button", nil, toolbar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    groupBtn:SetSize(74, 20)
    groupBtn:SetPoint("RIGHT", clearAllBtn, "LEFT", -4, 0)
    Utils.SetBackdrop(groupBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
    local groupTxt = groupBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    groupTxt:SetPoint("CENTER", 0, 0)
    groupBtn.Text = groupTxt
    groupBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        GameTooltip:SetText(DungeonTracker.statsGroupByDungeon and (L2.StatsGroupToggleOn or "Grouped") or (L2.StatsGroupToggleOff or "List"), 1, 0.82, 0)
        GameTooltip:AddLine(L2.StatsGroupToggleTip or "Toggle between runs grouped by dungeon and a flat list.", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    groupBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        if DungeonTracker.statsGroupByDungeon then
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
        else
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        end
    end)
    groupBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.statsGroupByDungeon = not DungeonTracker.statsGroupByDungeon
        DungeonTracker:RefreshStatsUI()
    end)
    toolbar.GroupToggleBtn = groupBtn

    -- Expand / Collapse All Dungeon Groups Button (left of Grouped toggle)
    local expandAllBtn = CreateFrame("Button", nil, toolbar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    expandAllBtn:SetSize(24, 20)
    expandAllBtn:SetPoint("RIGHT", groupBtn, "LEFT", -4, 0)
    Utils.SetBackdrop(expandAllBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local expTxt = expandAllBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    expTxt:SetPoint("CENTER", 0, 0)
    expTxt:SetText("|cffffd100—|r")
    expandAllBtn.Text = expTxt
    expandAllBtn:SetScript("OnEnter", function(selfBtn)
        local L2 = GetL()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
        local tip = selfBtn.hasAnyCollapsed and (L2.StatsExpandAllTip or "Expand all dungeon groups") or (L2.StatsCollapseAllTip or "Collapse all dungeon groups")
        GameTooltip:SetText(tip, 1, 0.82, 0)
        GameTooltip:Show()
    end)
    expandAllBtn:SetScript("OnLeave", function(selfBtn)
        GameTooltip:Hide()
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    expandAllBtn:SetScript("OnClick", function(selfBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.statsCollapsedGroups = DungeonTracker.statsCollapsedGroups or {}
        if selfBtn.hasAnyCollapsed then
            -- Expand all
            for k in pairs(DungeonTracker.statsCollapsedGroups) do
                DungeonTracker.statsCollapsedGroups[k] = nil
            end
        else
            -- Collapse all currently visible dungeon groups
            for _, gKey in ipairs(DungeonTracker.statsVisibleGroupKeys or {}) do
                DungeonTracker.statsCollapsedGroups[gKey] = true
            end
        end
        DungeonTracker:RefreshStatsUI()
    end)
    toolbar.ExpandAllBtn = expandAllBtn

    -- Sort Buttons (Wann, Wo, Dauer, Bosse, Gold, Beute)
    local sortDefs = {
        { key = "date",     localeKey = "StatsSortDate",     width = 54 },
        { key = "dungeon",  localeKey = "StatsSortDungeon",  width = 54 },
        { key = "duration", localeKey = "StatsSortDuration", width = 54 },
        { key = "bosses",   localeKey = "StatsSortBosses",   width = 54 },
        { key = "gold",     localeKey = "StatsSortGold",     width = 54 },
        { key = "items",    localeKey = "StatsSortItems",    width = 54 },
    }
    self.statsSortButtons = {}
    for i, sDef in ipairs(sortDefs) do
        local sBtn = CreateFrame("Button", nil, toolbar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        sBtn:SetSize(sDef.width, 20)
        sBtn:SetPoint("LEFT", searchBox, "RIGHT", 6 + (i - 1) * (sDef.width + 4), 0)
        sBtn.sortKey = sDef.key
        sBtn.localeKey = sDef.localeKey
        local sTxt = sBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        sTxt:SetPoint("CENTER", 0, 0)
        sBtn.Text = sTxt
        sBtn:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            if DungeonTracker.statsSortKey == selfBtn.sortKey then
                DungeonTracker.statsSortAsc = not DungeonTracker.statsSortAsc
            else
                DungeonTracker.statsSortKey = selfBtn.sortKey
                DungeonTracker.statsSortAsc = (selfBtn.sortKey == "dungeon")
            end
            DungeonTracker:RefreshStatsUI()
        end)
        self.statsSortButtons[i] = sBtn
    end

    -- 4. Main Split Content Area (Left: Run List, Right: Selected Run Details & Loot)
    local leftPane = CreateFrame("Frame", nil, sFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    leftPane:SetPoint("TOPLEFT", toolbar, "BOTTOMLEFT", 0, -4)
    leftPane:SetPoint("BOTTOMLEFT", sFrame, "BOTTOMLEFT", 4, 4)
    leftPane:SetWidth(426)
    Utils.SetBackdrop(leftPane, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    sFrame.LeftPane = leftPane

    local runScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_DungeonStatsRunScroll", leftPane, "UIPanelScrollFrameTemplate")
    runScroll:SetPoint("TOPLEFT", leftPane, "TOPLEFT", 4, -4)
    runScroll:SetPoint("BOTTOMRIGHT", leftPane, "BOTTOMRIGHT", -4, 4)
    leftPane.ScrollFrame = runScroll

    local runSb = runScroll.ScrollBar or _G["AtlasLootJournal_Prettier_DungeonStatsRunScrollScrollBar"]
    if runSb then
        runScroll.ScrollBar = runSb
        runSb.__prettierCustomAnchors = true
        runSb:ClearAllPoints()
        runSb:SetPoint("TOPRIGHT", runScroll, "TOPRIGHT", 0, 0)
        runSb:SetPoint("BOTTOMRIGHT", runScroll, "BOTTOMRIGHT", 0, 0)
        runSb:SetWidth(6)
        Utils.SkinScrollBar(runSb)
    end

    local runChild = CreateFrame("Frame", nil, runScroll)
    runChild:SetSize(412, 100)
    runScroll:SetScrollChild(runChild)
    leftPane.ScrollChild = runChild

    local emptyRunsTxt = runScroll:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    emptyRunsTxt:SetPoint("CENTER", runScroll, "CENTER", 0, 0)
    emptyRunsTxt:SetWidth(370)
    emptyRunsTxt:SetJustifyH("CENTER")
    leftPane.EmptyText = emptyRunsTxt

    -- Right Detail Pane ("Was es gab": Selected Run Bosses, Stats & Looted Items)
    local rightPane = CreateFrame("Frame", nil, sFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPane:SetPoint("TOPLEFT", leftPane, "TOPRIGHT", 4, 0)
    rightPane:SetPoint("BOTTOMRIGHT", sFrame, "BOTTOMRIGHT", -4, 4)
    Utils.SetBackdrop(rightPane, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    sFrame.RightPane = rightPane

    local emptySelectTxt = rightPane:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    emptySelectTxt:SetPoint("CENTER", rightPane, "CENTER", 0, 0)
    emptySelectTxt:SetWidth(280)
    emptySelectTxt:SetJustifyH("CENTER")
    rightPane.EmptyText = emptySelectTxt

    local detailContent = CreateFrame("Frame", nil, rightPane)
    detailContent:SetAllPoints(rightPane)
    rightPane.Content = detailContent

    -- Detail Top Info Box
    local detTopBox = CreateFrame("Frame", nil, detailContent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detTopBox:SetPoint("TOPLEFT", detailContent, "TOPLEFT", 4, -4)
    detTopBox:SetPoint("TOPRIGHT", detailContent, "TOPRIGHT", -4, -4)
    detTopBox:SetHeight(44)
    Utils.SetBackdrop(detTopBox, Media.Backdrops.Inset, Colors.Element, Colors.Border)
    detailContent.TopBox = detTopBox

    local detDelBtn = CreateFrame("Button", nil, detTopBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detDelBtn:SetSize(78, 20)
    detDelBtn:SetPoint("TOPRIGHT", detTopBox, "TOPRIGHT", -5, -5)
    Utils.SetBackdrop(detDelBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local detDelTxt = detDelBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detDelTxt:SetPoint("CENTER", 0, 0)
    detDelBtn.Text = detDelTxt
    detDelBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, { 1.0, 0.35, 0.35, 1.0 })
    end)
    detDelBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    detDelBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if DungeonTracker.statsSelectedRunID then
            DungeonTracker:DeleteHistoryRun(DungeonTracker.statsSelectedRunID)
        end
    end)
    detTopBox.DeleteBtn = detDelBtn

    local detTitle = detTopBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    detTitle:SetPoint("TOPLEFT", detTopBox, "TOPLEFT", 8, -6)
    detTitle:SetPoint("RIGHT", detDelBtn, "LEFT", -6, 0)
    detTitle:SetJustifyH("LEFT")
    detTitle:SetWordWrap(false)
    detTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    detTopBox.TitleText = detTitle

    local detSub = detTopBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detSub:SetPoint("BOTTOMLEFT", detTopBox, "BOTTOMLEFT", 8, 6)
    detSub:SetPoint("BOTTOMRIGHT", detTopBox, "BOTTOMRIGHT", -8, 6)
    detSub:SetJustifyH("LEFT")
    detSub:SetWordWrap(false)
    detTopBox.SubText = detSub

    -- Detail Boss Portraits Box
    local detBossBox = CreateFrame("Frame", nil, detailContent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detBossBox:SetPoint("TOPLEFT", detTopBox, "BOTTOMLEFT", 0, -4)
    detBossBox:SetPoint("TOPRIGHT", detTopBox, "BOTTOMRIGHT", 0, -4)
    detBossBox:SetHeight(68)
    Utils.SetBackdrop(detBossBox, Media.Backdrops.Row, Colors.Element, Colors.Border)
    detailContent.BossBox = detBossBox

    local detBossHdr = detBossBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    detBossHdr:SetPoint("TOPLEFT", detBossBox, "TOPLEFT", 8, -5)
    detBossHdr:SetPoint("TOPRIGHT", detBossBox, "TOPRIGHT", -8, -5)
    detBossHdr:SetJustifyH("LEFT")
    detBossBox.HeaderText = detBossHdr

    local detBossGrid = CreateFrame("Frame", nil, detBossBox)
    detBossGrid:SetPoint("TOPLEFT", detBossBox, "TOPLEFT", 8, -22)
    detBossGrid:SetPoint("TOPRIGHT", detBossBox, "TOPRIGHT", -8, -22)
    detBossGrid:SetHeight(40)
    detBossBox.Grid = detBossGrid

    -- Detail 2x2 + Balance Stats Box
    local detStatsBox = CreateFrame("Frame", nil, detailContent)
    detStatsBox:SetPoint("TOPLEFT", detBossBox, "BOTTOMLEFT", 0, -4)
    detStatsBox:SetPoint("TOPRIGHT", detBossBox, "BOTTOMRIGHT", 0, -4)
    detStatsBox:SetHeight(75)
    detailContent.StatsBox = detStatsBox

    local function CreateDetailStatCard(col, row, iconPath)
        local card = CreateFrame("Button", nil, detStatsBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        card:SetSize(154, 23)
        card:SetPoint("TOPLEFT", detStatsBox, "TOPLEFT", col * 158, -row * 25)
        Utils.SetBackdrop(card, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        local ic = card:CreateTexture(nil, "ARTWORK")
        ic:SetSize(13, 13)
        ic:SetPoint("LEFT", card, "LEFT", 5, 0)
        ic:SetTexture(iconPath)
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        local txt = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        txt:SetPoint("LEFT", ic, "RIGHT", 4, 0)
        txt:SetPoint("RIGHT", card, "RIGHT", -4, 0)
        txt:SetJustifyH("LEFT")
        txt:SetWordWrap(false)
        card.Text = txt
        return card
    end
    detStatsBox.GoldCard  = CreateDetailStatCard(0, 0, "Interface\\Icons\\INV_Misc_Coin_01")
    detStatsBox.XPCard    = CreateDetailStatCard(1, 0, "Interface\\Icons\\Spell_Holy_EmpowerChampion")
    detStatsBox.ValueCard = CreateDetailStatCard(0, 1, "Interface\\Icons\\INV_Misc_Bag_10_Blue")
    detStatsBox.KillsCard = CreateDetailStatCard(1, 1, "Interface\\Icons\\Ability_DualWield")

    local detBalCard = CreateFrame("Button", nil, detStatsBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detBalCard:SetSize(312, 23)
    detBalCard:SetPoint("TOPLEFT", detStatsBox, "TOPLEFT", 0, -50)
    detBalCard:SetPoint("TOPRIGHT", detStatsBox, "TOPRIGHT", 0, -50)
    Utils.SetBackdrop(detBalCard, Media.Backdrops.Inset, Colors.Element, Colors.Border)
    local detBalIc = detBalCard:CreateTexture(nil, "ARTWORK")
    detBalIc:SetSize(13, 13)
    detBalIc:SetPoint("LEFT", detBalCard, "LEFT", 5, 0)
    detBalIc:SetTexture("Interface\\Icons\\INV_Misc_Coin_02")
    detBalIc:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    local detBalTxt = detBalCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detBalTxt:SetPoint("LEFT", detBalIc, "RIGHT", 4, 0)
    detBalTxt:SetPoint("RIGHT", detBalCard, "RIGHT", -4, 0)
    detBalTxt:SetJustifyH("LEFT")
    detBalTxt:SetWordWrap(false)
    detBalCard.Text = detBalTxt
    detStatsBox.BalanceCard = detBalCard

    for _, dCard in ipairs({ detStatsBox.GoldCard, detStatsBox.ValueCard, detStatsBox.BalanceCard }) do
        dCard:SetScript("OnEnter", function(selfCard)
            Utils.SetBackdrop(selfCard, Media.Backdrops.Inset, Colors.ElementHover, Colors.AccentGold)
            if DungeonTracker.ShowGoldBreakdownTooltip and selfCard.runData then
                DungeonTracker.ShowGoldBreakdownTooltip(selfCard, selfCard.runData, false)
            end
        end)
        dCard:SetScript("OnLeave", function(selfCard)
            GameTooltip:Hide()
            Utils.SetBackdrop(selfCard, Media.Backdrops.Inset, Colors.Element, Colors.Border)
        end)
        dCard:SetScript("OnClick", function()
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            DungeonTracker.goldBalanceMode = (DungeonTracker.goldBalanceMode == 0) and 1 or 0
            DungeonTracker:RefreshStatsUI()
            if DungeonTracker.frame and DungeonTracker.frame:IsShown() then
                DungeonTracker:RefreshUI()
            end
        end)
    end

    -- Detail Looted Items Box
    local detLootBox = CreateFrame("Frame", nil, detailContent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detLootBox:SetPoint("TOPLEFT", detStatsBox, "BOTTOMLEFT", 0, -4)
    detLootBox:SetPoint("BOTTOMRIGHT", detailContent, "BOTTOMRIGHT", -4, 4)
    Utils.SetBackdrop(detLootBox, Media.Backdrops.Inset, Colors.SurfaceDark, Colors.Border)
    detailContent.LootBox = detLootBox

    local detLootHdr = detLootBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    detLootHdr:SetPoint("TOPLEFT", detLootBox, "TOPLEFT", 8, -6)
    detLootHdr:SetJustifyH("LEFT")
    detLootHdr:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    detLootBox.HeaderText = detLootHdr

    local detFilterBtn = CreateFrame("Button", nil, detLootBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    detFilterBtn:SetSize(52, 16)
    detFilterBtn:SetPoint("TOPRIGHT", detLootBox, "TOPRIGHT", -6, -4)
    Utils.SetBackdrop(detFilterBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local detFilterTxt = detFilterBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detFilterTxt:SetPoint("CENTER", 0, 0)
    detFilterBtn.Text = detFilterTxt
    detFilterBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        DungeonTracker.statsLootFilter = (DungeonTracker.statsLootFilter == 0) and 1 or 0
        DungeonTracker:RefreshStatsUI()
    end)
    detLootBox.FilterBtn = detFilterBtn

    local detLootScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_DungeonStatsLootScroll", detLootBox, "UIPanelScrollFrameTemplate")
    detLootScroll:SetPoint("TOPLEFT", detLootBox, "TOPLEFT", 4, -23)
    detLootScroll:SetPoint("BOTTOMRIGHT", detLootBox, "BOTTOMRIGHT", -4, 4)
    detLootBox.ScrollFrame = detLootScroll

    local detLootSb = detLootScroll.ScrollBar or _G["AtlasLootJournal_Prettier_DungeonStatsLootScrollScrollBar"]
    if detLootSb then
        detLootScroll.ScrollBar = detLootSb
        detLootSb.__prettierCustomAnchors = true
        detLootSb:ClearAllPoints()
        detLootSb:SetPoint("TOPRIGHT", detLootScroll, "TOPRIGHT", 0, 0)
        detLootSb:SetPoint("BOTTOMRIGHT", detLootScroll, "BOTTOMRIGHT", 0, 0)
        detLootSb:SetWidth(6)
        Utils.SkinScrollBar(detLootSb)
    end

    local detLootChild = CreateFrame("Frame", nil, detLootScroll)
    detLootChild:SetSize(300, 100)
    detLootScroll:SetScrollChild(detLootChild)
    detLootBox.ScrollChild = detLootChild

    local detEmptyLootTxt = detLootScroll:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    detEmptyLootTxt:SetPoint("CENTER", detLootScroll, "CENTER", 0, 0)
    detEmptyLootTxt:SetWidth(260)
    detEmptyLootTxt:SetJustifyH("CENTER")
    detLootBox.EmptyText = detEmptyLootTxt

    -- Bottom-Right Scale Grip for Stats Window
    local sGrip = CreateFrame("Button", nil, sFrame)
    sGrip:SetSize(16, 16)
    sGrip:SetPoint("BOTTOMRIGHT", sFrame, "BOTTOMRIGHT", -2, 2)
    sGrip:SetFrameLevel(sFrame:GetFrameLevel() + 30)
    sGrip:EnableMouse(true)
    sGrip:EnableMouseWheel(true)
    sGrip:RegisterForClicks("LeftButtonDown", "LeftButtonUp", "RightButtonUp")
    local sGripTex = sGrip:CreateTexture(nil, "OVERLAY")
    sGripTex:SetSize(14, 14)
    sGripTex:SetPoint("BOTTOMRIGHT", 0, 0)
    sGripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    sGrip:SetScript("OnMouseWheel", function(_, delta)
        local cur = sFrame:GetScale() or 1.0
        ApplyStatsScale(cur + ((delta and delta > 0) and 0.05 or -0.05))
    end)
    sGrip:SetScript("OnMouseDown", function(selfGrip, button)
        if button == "LeftButton" then
            selfGrip.isScaling = true
            sGripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
            local startScale = sFrame:GetScale() or 1.0
            local startX, startY = GetCursorPosition()
            local eff = sFrame:GetEffectiveScale() or 1.0
            local initLeft = (sFrame:GetLeft() or 300) * eff
            local initTop = (sFrame:GetTop() or 800) * eff
            local baseW, baseH = sFrame:GetWidth() or 760, sFrame:GetHeight() or 492
            selfGrip:SetScript("OnUpdate", function()
                if not selfGrip.isScaling then return end
                local cx, cy = GetCursorPosition()
                local uipScale = (UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1.0
                local dScale = ((cx - startX) / (baseW * uipScale) + (startY - cy) / (baseH * uipScale)) * 0.5
                ApplyStatsScale(startScale + dScale, initLeft, initTop)
            end)
        elseif button == "RightButton" then
            ApplyStatsScale(1.0)
        end
    end)
    sGrip:SetScript("OnMouseUp", function(selfGrip)
        if selfGrip.isScaling then
            selfGrip.isScaling = false
            selfGrip:SetScript("OnUpdate", nil)
            sGripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
            SaveStatsPosition()
        end
    end)

    sFrame:HookScript("OnHide", function()
        DungeonTracker:HideBossLootPopup(true)
    end)

    return sFrame
end

function DungeonTracker:AcquireStatsGroupHeader(index)
    local scrollChild = self.statsFrame.LeftPane.ScrollChild
    self.statsGroupHeaders = self.statsGroupHeaders or {}
    local hdr = self.statsGroupHeaders[index]
    if not hdr then
        hdr = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        hdr:SetHeight(25)
        Utils.SetBackdrop(hdr, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)

        local signTxt = hdr:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        signTxt:SetPoint("LEFT", hdr, "LEFT", 6, 0)
        signTxt:SetWidth(12)
        signTxt:SetJustifyH("CENTER")
        hdr.SignText = signTxt

        local sumTxt = hdr:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        sumTxt:SetPoint("RIGHT", hdr, "RIGHT", -6, 0)
        sumTxt:SetJustifyH("RIGHT")
        sumTxt:SetWordWrap(false)
        hdr.SummaryText = sumTxt

        local titleTxt = hdr:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        titleTxt:SetPoint("LEFT", signTxt, "RIGHT", 4, 0)
        titleTxt:SetPoint("RIGHT", sumTxt, "LEFT", -6, 0)
        titleTxt:SetJustifyH("LEFT")
        titleTxt:SetWordWrap(false)
        hdr.TitleText = titleTxt

        hdr:SetScript("OnEnter", function(selfHdr)
            Utils.SetBackdrop(selfHdr, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
        end)
        hdr:SetScript("OnLeave", function(selfHdr)
            Utils.SetBackdrop(selfHdr, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
        end)
        hdr:SetScript("OnClick", function(selfHdr)
            local key = selfHdr.groupDataID
            if not key then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            DungeonTracker.statsCollapsedGroups = DungeonTracker.statsCollapsedGroups or {}
            DungeonTracker.statsCollapsedGroups[key] = not DungeonTracker.statsCollapsedGroups[key]
            DungeonTracker:RefreshStatsUI()
        end)

        self.statsGroupHeaders[index] = hdr
    end
    return hdr
end

function DungeonTracker:AcquireStatsRunRow(index)
    local scrollChild = self.statsFrame.LeftPane.ScrollChild
    local row = self.statsRunRows[index]
    if not row then
        row = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(46)
        row:RegisterForClicks("LeftButtonUp")

        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetSize(32, 32)
        icon:SetPoint("LEFT", row, "LEFT", 6, 0)
        row.Icon = icon
        row.IconBorder = Utils.ApplyIconBorder(icon, nil, 32)

        local delBtn = CreateFrame("Button", nil, row, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        delBtn:SetSize(20, 20)
        delBtn:SetPoint("RIGHT", row, "RIGHT", -6, 0)
        Utils.SetBackdrop(delBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        local delTxt = delBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        delTxt:SetPoint("CENTER", 0, 0)
        delTxt:SetText("|cffff6060×|r")
        delBtn:SetScript("OnEnter", function(selfBtn)
            local L2 = GetL()
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, { 1.0, 0.35, 0.35, 1.0 })
            GameTooltip:SetOwner(selfBtn, "ANCHOR_RIGHT")
            GameTooltip:SetText(L2.StatsDeleteRunTip, 1, 0.35, 0.35)
            GameTooltip:Show()
        end)
        delBtn:SetScript("OnLeave", function(selfBtn)
            GameTooltip:Hide()
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        end)
        delBtn:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local pRow = selfBtn:GetParent()
            if pRow and pRow.runEntry and pRow.runEntry.id then
                DungeonTracker:DeleteHistoryRun(pRow.runEntry.id)
            end
        end)
        row.DeleteBtn = delBtn

        local dateTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        dateTxt:SetPoint("TOPRIGHT", delBtn, "TOPLEFT", -8, 1)
        dateTxt:SetJustifyH("RIGHT")
        row.DateText = dateTxt

        local titleTxt = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        titleTxt:SetPoint("TOPLEFT", icon, "TOPRIGHT", 8, -1)
        titleTxt:SetPoint("RIGHT", dateTxt, "LEFT", -6, 0)
        titleTxt:SetJustifyH("LEFT")
        titleTxt:SetWordWrap(false)
        row.TitleText = titleTxt

        local metaTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        metaTxt:SetPoint("BOTTOMLEFT", icon, "BOTTOMRIGHT", 8, 1)
        metaTxt:SetPoint("RIGHT", delBtn, "LEFT", -8, 0)
        metaTxt:SetJustifyH("LEFT")
        metaTxt:SetWordWrap(false)
        row.MetaText = metaTxt

        row:SetScript("OnEnter", function(selfRow)
            if DungeonTracker.statsSelectedRunID ~= (selfRow.runEntry and selfRow.runEntry.id) then
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            end
        end)
        row:SetScript("OnLeave", function(selfRow)
            local isSel = DungeonTracker.statsSelectedRunID == (selfRow.runEntry and selfRow.runEntry.id)
            if isSel then
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
            else
                Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
            end
        end)
        row:SetScript("OnClick", function(selfRow)
            if not selfRow.runEntry then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            DungeonTracker.statsSelectedRunID = selfRow.runEntry.id
            DungeonTracker:RefreshStatsUI()
        end)

        self.statsRunRows[index] = row
    end
    return row
end

function DungeonTracker:AcquireStatsDetailBossButton(index)
    local grid = self.statsFrame.RightPane.Content.BossBox.Grid
    local btn = self.statsDetailBossButtons[index]
    if not btn then
        btn = CreateFrame("Button", nil, grid, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(34, 34)
        btn:RegisterForClicks("LeftButtonUp")

        local icon = btn:CreateTexture(nil, "ARTWORK")
        icon:SetSize(30, 30)
        icon:SetPoint("CENTER", 0, 0)
        btn.Icon = icon
        btn.IconBorder = Utils.ApplyIconBorder(icon, nil, 30)

        local checkTex = btn:CreateTexture(nil, "OVERLAY", nil, 6)
        checkTex:SetSize(16, 16)
        checkTex:SetPoint("CENTER", 0, 0)
        checkTex:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
        checkTex:Hide()
        btn.CheckTex = checkTex

        local lvlText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lvlText:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -2, 2)
        local fontPath = (lvlText.GetFont and lvlText:GetFont()) or "Fonts\\FRIZQT__.TTF"
        pcall(lvlText.SetFont, lvlText, fontPath, 9, "OUTLINE")
        btn.LvlText = lvlText

        btn:SetScript("OnEnter", function(selfBtn)
            local b = selfBtn.bossData
            local r = selfBtn.runData
            if not b or not r then return end
            DungeonTracker:RequestBossLootPopup(selfBtn, b, r, true)
        end)
        btn:SetScript("OnLeave", function()
            DungeonTracker:HideBossLootPopup(false)
        end)
        btn:SetScript("OnClick", function(selfBtn)
            local b = selfBtn.bossData
            local r = selfBtn.runData
            if not b or not r then return end
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            DungeonTracker:HideBossLootPopup(true)
            DungeonTracker:OpenBossInJournal(r.dataID, b.bossIndex)
        end)

        self.statsDetailBossButtons[index] = btn
    end
    return btn
end

function DungeonTracker:AcquireStatsDetailLootRow(index)
    local scrollChild = self.statsFrame.RightPane.Content.LootBox.ScrollChild
    local row = self.statsDetailLootRows[index]
    if not row then
        row = CreateFrame("Button", nil, scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        row:SetHeight(22)
        Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetSize(16, 16)
        icon:SetPoint("LEFT", row, "LEFT", 4, 0)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        row.Icon = icon
        row.IconBorder = Utils.ApplyIconBorder(icon, nil, 16)

        local priceTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        priceTxt:SetPoint("RIGHT", row, "RIGHT", -5, 0)
        priceTxt:SetJustifyH("RIGHT")
        priceTxt:SetWordWrap(false)
        row.PriceText = priceTxt

        local nameTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("LEFT", icon, "RIGHT", 6, 0)
        nameTxt:SetPoint("RIGHT", priceTxt, "LEFT", -6, 0)
        nameTxt:SetJustifyH("LEFT")
        nameTxt:SetWordWrap(false)
        row.NameText = nameTxt

        row:SetScript("OnEnter", function(selfRow)
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.AccentGold)
            local entry = selfRow.lootEntry
            if not entry then return end
            AnchorTooltipOutsideFrame(selfRow, DungeonTracker.statsFrame)
            if entry.link then
                GameTooltip:SetHyperlink(entry.link)
            elseif entry.id and GameTooltip.SetItemByID then
                GameTooltip:SetItemByID(entry.id)
            end
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function(selfRow)
            GameTooltip:Hide()
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
        end)
        row:SetScript("OnClick", function(selfRow)
            local entry = selfRow.lootEntry
            if not entry or not entry.link then return end
            if IsShiftKeyDown() then
                local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
                if editBox and editBox:IsShown() then
                    editBox:Insert(entry.link)
                elseif ChatEdit_InsertLink then
                    ChatEdit_InsertLink(entry.link)
                end
            end
        end)

        self.statsDetailLootRows[index] = row
    end
    return row
end

function DungeonTracker:RefreshStatsUI()
    if not EnsureThemeRefs() then return end
    local sFrame = self:CreateStatsFrame()
    if not sFrame then return end

    local L = GetL()
    local db = EnsureDB()
    local hist = db.dungeonRunHistory or {}
    local activeRun = db.activeDungeonRun
    local isIn = self:ResolveCurrentInstance()

    -- Header & Toolbar Texts
    sFrame.HeaderBar.Title:SetText(L.StatsWindowTitle)
    sFrame.Toolbar.SearchBox.Placeholder:SetText(L.StatsSearchHint)
    if not sFrame.Toolbar.ClearAllBtn.confirmPending then
        sFrame.Toolbar.ClearAllBtn.Text:SetText("|cffff7070" .. L.StatsClearAll .. "|r")
    end

    for _, sBtn in ipairs(self.statsSortButtons) do
        local lbl = L[sBtn.localeKey] or sBtn.sortKey
        if self.statsSortKey == sBtn.sortKey then
            local arrow = self.statsSortAsc
                and " |TInterface\\Buttons\\UI-SortArrow:8:8:0:-1:16:16:0:16:8:0|t"
                or " |TInterface\\Buttons\\UI-SortArrow:8:8:0:-1:16:16:0:16:0:8|t"
            Utils.SetBackdrop(sBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            sBtn.Text:SetText("|cffffd100" .. lbl .. "|r" .. arrow)
        else
            Utils.SetBackdrop(sBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            sBtn.Text:SetText("|cffcccccc" .. lbl .. "|r")
        end
    end

    -- Overall Summary Totals across all recorded runs
    local totalRuns = #hist
    local completedRuns = 0
    local totalSeconds = 0
    local totalBossesKilled = 0
    local totalRawGold = 0
    local totalLootVal = 0
    local totalXP = 0
    local totalKills = 0
    local totalDeaths = 0

    for _, r in ipairs(hist) do
        if r.completed then completedRuns = completedRuns + 1 end
        totalSeconds = totalSeconds + (r.elapsed or 0)
        totalBossesKilled = totalBossesKilled + self:GetRunKilledBossCount(r)
        totalRawGold = totalRawGold + (r.rawGold or 0)
        totalLootVal = totalLootVal + self:GetRunTotalLootValue(r)
        totalXP = totalXP + (r.xpGained or 0)
        totalKills = totalKills + (r.kills or 0)
        totalDeaths = totalDeaths + (r.deaths or 0)
    end

    sFrame.SummaryStrip.RunsCard.Text:SetText(string.format(L.StatsSumRuns, totalRuns, completedRuns))
    sFrame.SummaryStrip.TimeCard.Text:SetText(string.format(L.StatsSumTimeBoss, FormatDuration(totalSeconds), totalBossesKilled))
    sFrame.SummaryStrip.GoldCard.Text:SetText(string.format(L.StatsSumGoldLoot, FormatMoneyCompact(totalRawGold), FormatMoneyCompact(totalLootVal)))
    sFrame.SummaryStrip.XPCard.Text:SetText(string.format(L.StatsSumXPKills, FormatNumberThousands(totalXP), totalKills, totalDeaths))

    -- Filter & Sort Runs
    local q = NormalizeName(self.statsSearchText or "")
    local filteredRuns = {}
    for _, r in ipairs(hist) do
        local instTitle = self:GetInstanceTitleAndBosses(r.dataID)
        local match = (q == "")
        if not match and NormalizeName(instTitle):find(q, 1, true) then
            match = true
        end
        if not match and r.sessionName and NormalizeName(r.sessionName):find(q, 1, true) then
            match = true
        end
        if not match and r.lootedItems then
            for _, it in ipairs(r.lootedItems) do
                local iName = SafeGetItemInfo(it.id) or it.name or ""
                if NormalizeName(iName):find(q, 1, true) then
                    match = true
                    break
                end
            end
        end
        if match then
            filteredRuns[#filteredRuns + 1] = r
        end
    end

    local sortKey = self.statsSortKey or "date"
    local sortAsc = self.statsSortAsc and true or false
    table.sort(filteredRuns, function(a, b)
        local va, vb
        if sortKey == "dungeon" then
            va = NormalizeName((a.isFarmSession and a.sessionName) or (self:GetInstanceTitleAndBosses(a.dataID)))
            vb = NormalizeName((b.isFarmSession and b.sessionName) or (self:GetInstanceTitleAndBosses(b.dataID)))
        elseif sortKey == "duration" then
            va = a.elapsed or 0
            vb = b.elapsed or 0
        elseif sortKey == "bosses" then
            va = self:GetRunKilledBossCount(a)
            vb = self:GetRunKilledBossCount(b)
        elseif sortKey == "gold" then
            va = (a.rawGold or 0) + self:GetRunTotalLootValue(a)
            vb = (b.rawGold or 0) + self:GetRunTotalLootValue(b)
        elseif sortKey == "items" then
            va = a.lootedItems and #a.lootedItems or 0
            vb = b.lootedItems and #b.lootedItems or 0
        else
            va = a.startedAt or 0
            vb = b.startedAt or 0
        end
        if va == vb then
            return (a.startedAt or 0) > (b.startedAt or 0)
        end
        if sortAsc then
            return va < vb
        else
            return va > vb
        end
    end)

    -- Ensure a valid selected run
    local selectedRun = nil
    for _, r in ipairs(filteredRuns) do
        if r.id == self.statsSelectedRunID then
            selectedRun = r
            break
        end
    end
    if not selectedRun and #filteredRuns > 0 then
        selectedRun = filteredRuns[1]
        self.statsSelectedRunID = selectedRun.id
    end

    -- Update Group Toggle & Expand/Collapse All Button Visuals
    if sFrame.Toolbar and sFrame.Toolbar.GroupToggleBtn then
        local gBtn = sFrame.Toolbar.GroupToggleBtn
        if self.statsGroupByDungeon then
            Utils.SetBackdrop(gBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            gBtn.Text:SetText("|cffffd100" .. (L.StatsGroupToggleOn or "Grouped") .. "|r")
        else
            Utils.SetBackdrop(gBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            gBtn.Text:SetText("|cffffffff" .. (L.StatsGroupToggleOff or "List") .. "|r")
        end
    end
    if sFrame.Toolbar and sFrame.Toolbar.ExpandAllBtn then
        sFrame.Toolbar.ExpandAllBtn:SetShown(self.statsGroupByDungeon and #filteredRuns > 0)
    end
    self.statsVisibleGroupKeys = {}

    -- Render Left Run List (Grouped by Dungeon or Flat List)
    for _, rRow in ipairs(self.statsRunRows) do rRow:Hide() end
    if self.statsGroupHeaders then
        for _, gHdr in ipairs(self.statsGroupHeaders) do gHdr:Hide() end
    end
    local leftPane = sFrame.LeftPane
    if #filteredRuns == 0 then
        leftPane.EmptyText:SetText(L.StatsNoRuns)
        leftPane.EmptyText:Show()
        leftPane.ScrollChild:SetHeight(80)
        Utils.UpdateScrollBar(leftPane.ScrollFrame, 80, leftPane.ScrollFrame:GetHeight() or 380)
    else
        leftPane.EmptyText:Hide()
        local rowH = 48
        local hdrH = 27
        local visH = leftPane.ScrollFrame:GetHeight()
        if not visH or visH <= 20 then visH = 382 end

        local function PopulateRunRow(row, r, yOffset, xIndent, availRowW)
            row.runEntry = r
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", leftPane.ScrollChild, "TOPLEFT", xIndent, -yOffset)
            row:SetWidth(availRowW - xIndent)

            local isSel = (selectedRun and selectedRun.id == r.id)
            if isSel then
                Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
            else
                Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)
            end

            local instTitle, bosses = self:GetInstanceTitleAndBosses(r.dataID)
            local displayTitle = (r.isFarmSession and r.sessionName and r.sessionName ~= "" and r.sessionName) or instTitle
            local firstBoss = bosses and bosses[1]
            local portraitSet = false
            if r.isFarmSession then
                row.Icon:SetTexture("Interface\\Icons\\INV_Misc_Bag_10")
                row.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                portraitSet = true
            elseif firstBoss and firstBoss.customIcon then
                row.Icon:SetTexture(firstBoss.customIcon)
                row.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                portraitSet = true
            elseif firstBoss and firstBoss.displayID and SetPortraitTextureFromCreatureDisplayID then
                row.Icon:SetTexCoord(0, 1, 0, 1)
                local ok = pcall(SetPortraitTextureFromCreatureDisplayID, row.Icon, firstBoss.displayID)
                portraitSet = ok
            end
            if not portraitSet then
                row.Icon:SetTexture("Interface\\Icons\\INV_Misc_Head_Dragon_01")
                row.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            end

            local isLive = ((isIn and activeRun and activeRun.id == r.id) or (r.isFarmSession and activeRun and activeRun.id == r.id and not r.completed)) and true or false
            local prefix = isLive and L.StatsLiveBadge or ""
            local suffix = r.completed and L.StatsDoneBadge or ""
            row.TitleText:SetText(prefix .. "|cffffd100" .. displayTitle .. "|r" .. suffix)
            row.DateText:SetText("|cffb5b5be" .. FormatTimestamp(r.startedAt) .. "|r")

            local killedBosses = self:GetRunKilledBossCount(r)
            local totalBossCount = #bosses
            local combGold = (r.rawGold or 0) + self:GetRunTotalLootValue(r)
            local itemCount = r.lootedItems and #r.lootedItems or 0

            if r.isFarmSession then
                row.MetaText:SetText(string.format(
                    "|cffffffff%s|r  •  %s  •  |cffffd100%s|r",
                    FormatDuration(r.elapsed or 0),
                    FormatMoneyCompact(combGold),
                    string.format(L.StatsItemsCount, itemCount)
                ))
            else
                row.MetaText:SetText(string.format(
                    "|cffffffff%s|r  •  %s: |cff40ff40%d|r/|cffffd100%d|r  •  %s  •  |cffffd100%s|r",
                    FormatDuration(r.elapsed or 0),
                    L.StatsSortBosses,
                    killedBosses,
                    totalBossCount,
                    FormatMoneyCompact(combGold),
                    string.format(L.StatsItemsCount, itemCount)
                ))
            end
            row:Show()
        end

        if self.statsGroupByDungeon then
            -- Build dungeon groups preserving active sort order inside each group
            local groupMap = {}
            local groups = {}
            for _, r in ipairs(filteredRuns) do
                local key = r.dataID or "Unknown"
                local g = groupMap[key]
                if not g then
                    local title = select(1, self:GetInstanceTitleAndBosses(key))
                    g = {
                        dataID     = key,
                        title      = title or tostring(key),
                        runs       = {},
                        latestAt   = 0,
                        totalGold  = 0,
                        totalTime  = 0,
                        totalBoss  = 0,
                        totalItems = 0,
                    }
                    groupMap[key] = g
                    groups[#groups + 1] = g
                end
                g.runs[#g.runs + 1] = r
                if (r.startedAt or 0) > g.latestAt then g.latestAt = r.startedAt or 0 end
                g.totalGold  = g.totalGold + (r.rawGold or 0) + self:GetRunTotalLootValue(r)
                g.totalTime  = g.totalTime + (r.elapsed or 0)
                g.totalBoss  = g.totalBoss + self:GetRunKilledBossCount(r)
                g.totalItems = g.totalItems + (r.lootedItems and #r.lootedItems or 0)
            end

            table.sort(groups, function(a, b)
                local va, vb
                if sortKey == "dungeon" then
                    va, vb = NormalizeName(a.title), NormalizeName(b.title)
                elseif sortKey == "duration" then
                    va, vb = a.totalTime, b.totalTime
                elseif sortKey == "bosses" then
                    va, vb = a.totalBoss, b.totalBoss
                elseif sortKey == "gold" then
                    va, vb = a.totalGold, b.totalGold
                elseif sortKey == "items" then
                    va, vb = a.totalItems, b.totalItems
                else
                    va, vb = a.latestAt, b.latestAt
                end
                if va == vb then return a.latestAt > b.latestAt end
                return sortAsc and (va < vb) or (va > vb)
            end)

            self.statsCollapsedGroups = self.statsCollapsedGroups or {}
            local anyCollapsed = false
            local totalH = 2
            for _, g in ipairs(groups) do
                self.statsVisibleGroupKeys[#self.statsVisibleGroupKeys + 1] = g.dataID
                totalH = totalH + hdrH
                if self.statsCollapsedGroups[g.dataID] then
                    anyCollapsed = true
                else
                    totalH = totalH + (#g.runs * rowH)
                end
                totalH = totalH + 3
            end
            if sFrame.Toolbar and sFrame.Toolbar.ExpandAllBtn then
                sFrame.Toolbar.ExpandAllBtn.hasAnyCollapsed = anyCollapsed
                sFrame.Toolbar.ExpandAllBtn.Text:SetText(anyCollapsed and "|cffffd100+|r" or "|cffffd100—|r")
            end

            local needsScroll = Utils.UpdateScrollBar(leftPane.ScrollFrame, totalH, visH)
            local availW = 416
            local rowW = needsScroll and (availW - 10) or availW
            leftPane.ScrollChild:SetWidth(rowW)
            leftPane.ScrollChild:SetHeight(totalH)

            local yCursor = 0
            local runRowIdx = 0
            for gIdx, g in ipairs(groups) do
                local isCollapsed = self.statsCollapsedGroups[g.dataID] and true or false
                local hdr = self:AcquireStatsGroupHeader(gIdx)
                hdr.groupDataID = g.dataID
                hdr:ClearAllPoints()
                hdr:SetPoint("TOPLEFT", leftPane.ScrollChild, "TOPLEFT", 0, -yCursor)
                hdr:SetWidth(rowW)
                hdr.SignText:SetText(isCollapsed and "|cffffd100+|r" or "|cffffd100—|r")
                hdr.TitleText:SetText(string.format("|cffffd100%s|r  |cff9a9a9a(%d)|r", g.title, #g.runs))
                hdr.SummaryText:SetText(FormatMoneyCompact(g.totalGold) .. "  |cff9a9a9a•  " .. FormatDuration(g.totalTime) .. "|r")
                hdr:Show()
                yCursor = yCursor + hdrH

                if not isCollapsed then
                    for _, r in ipairs(g.runs) do
                        runRowIdx = runRowIdx + 1
                        local row = self:AcquireStatsRunRow(runRowIdx)
                        PopulateRunRow(row, r, yCursor, 10, rowW)
                        yCursor = yCursor + rowH
                    end
                end
                yCursor = yCursor + 3
            end
        else
            local totalH = #filteredRuns * rowH + 2
            local needsScroll = Utils.UpdateScrollBar(leftPane.ScrollFrame, totalH, visH)
            local availW = 416
            local rowW = needsScroll and (availW - 10) or availW
            leftPane.ScrollChild:SetWidth(rowW)
            leftPane.ScrollChild:SetHeight(totalH)

            for i, r in ipairs(filteredRuns) do
                local row = self:AcquireStatsRunRow(i)
                PopulateRunRow(row, r, (i - 1) * rowH, 0, rowW)
            end
        end
    end

    -- Render Right Detail Pane
    local rightPane = sFrame.RightPane
    for _, bBtn in ipairs(self.statsDetailBossButtons) do bBtn:Hide() end
    for _, lRow in ipairs(self.statsDetailLootRows) do lRow:Hide() end

    if not selectedRun then
        rightPane.Content:Hide()
        rightPane.EmptyText:SetText(L.StatsSelectRun)
        rightPane.EmptyText:Show()
        return
    end
    rightPane.EmptyText:Hide()
    rightPane.Content:Show()

    local det = rightPane.Content
    local instTitle, bosses = self:GetInstanceTitleAndBosses(selectedRun.dataID)
    local detTitle = (selectedRun.isFarmSession and selectedRun.sessionName and selectedRun.sessionName ~= "" and selectedRun.sessionName) or instTitle
    det.TopBox.TitleText:SetText(detTitle)
    det.TopBox.DeleteBtn.Text:SetText("|cffff7070" .. L.StatsDeleteRunBtn .. "|r")
    det.TopBox.SubText:SetText(string.format(
        "|cffffd100%s|r |cffffffff%s|r   •   |cffffd100%s|r |cffffffff%s|r",
        L.StatsWhenLabel,
        FormatTimestamp(selectedRun.startedAt),
        L.StatsDurationLabel,
        FormatDuration(selectedRun.elapsed or 0)
    ))

    if selectedRun.isFarmSession then
        det.BossBox:Hide()
        det.StatsBox:ClearAllPoints()
        det.StatsBox:SetPoint("TOPLEFT", det.TopBox, "BOTTOMLEFT", 0, -4)
        det.StatsBox:SetPoint("TOPRIGHT", det.TopBox, "BOTTOMRIGHT", 0, -4)
    else
        det.BossBox:Show()
        det.StatsBox:ClearAllPoints()
        det.StatsBox:SetPoint("TOPLEFT", det.BossBox, "BOTTOMLEFT", 0, -4)
        det.StatsBox:SetPoint("TOPRIGHT", det.BossBox, "BOTTOMRIGHT", 0, -4)
    end

    -- Detail Boss Portraits
    local killedCount = 0
    local perRow = 7
    local iconSize = 34
    local gap = 6
    for idx, b in ipairs(bosses) do
        local isKilled = self:GetBossKillTime(selectedRun, selectedRun.dataID, b.bossIndex) ~= nil
        if isKilled then killedCount = killedCount + 1 end

        local btn = self:AcquireStatsDetailBossButton(idx)
        btn.bossData = b
        btn.runData = selectedRun
        local rowIdx = math.floor((idx - 1) / perRow)
        local colIdx = (idx - 1) % perRow
        btn:ClearAllPoints()
        btn:SetPoint("TOPLEFT", det.BossBox.Grid, "TOPLEFT", colIdx * (iconSize + gap), -rowIdx * (iconSize + gap))

        local portraitSet = false
        if b.customIcon then
            btn.Icon:SetTexture(b.customIcon)
            btn.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            portraitSet = true
        elseif b.displayID and SetPortraitTextureFromCreatureDisplayID then
            btn.Icon:SetTexCoord(0, 1, 0, 1)
            local ok = pcall(SetPortraitTextureFromCreatureDisplayID, btn.Icon, b.displayID)
            portraitSet = ok
        end
        if not portraitSet then
            btn.Icon:SetTexture("Interface\\Icons\\INV_Misc_Head_Dragon_01")
            btn.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end

        local shortLvl = ""
        if type(b.level) == "number" then
            shortLvl = (b.level == 999) and "??" or tostring(b.level)
        elseif type(b.level) == "table" and b.level[1] then
            shortLvl = tostring(b.level[1])
        end
        btn.LvlText:SetText(shortLvl)

        local borderColor
        if b.isRare then
            borderColor = isKilled and { 0.45, 0.48, 0.52, 1 } or { 0.72, 0.76, 0.82, 1 }
        else
            borderColor = isKilled and { 0.58, 0.48, 0.14, 1 } or { 1.00, 0.82, 0.18, 1 }
        end
        Utils.SetBackdrop(btn, Media.Backdrops.Small, { 0.05, 0.05, 0.06, 1 }, borderColor)
        if btn.IconBorder then
            if btn.IconBorder.SetDesaturated then btn.IconBorder:SetDesaturated(true) end
            btn.IconBorder:SetVertexColor(borderColor[1], borderColor[2], borderColor[3], 1)
        end

        if isKilled then
            if btn.Icon.SetDesaturated then btn.Icon:SetDesaturated(true) end
            btn.Icon:SetVertexColor(0.50, 0.50, 0.50, 1)
            btn.CheckTex:Show()
            btn.LvlText:SetTextColor(0.55, 0.95, 0.55, 1)
        else
            if btn.Icon.SetDesaturated then btn.Icon:SetDesaturated(false) end
            btn.Icon:SetVertexColor(1, 1, 1, 1)
            btn.CheckTex:Hide()
            if b.isRare then
                btn.LvlText:SetTextColor(0.82, 0.85, 0.90, 1)
            else
                btn.LvlText:SetTextColor(1, 0.82, 0, 1)
            end
        end
        btn:Show()
    end

    local totalBosses = #bosses
    local remBosses = math.max(0, totalBosses - killedCount)
    det.BossBox.HeaderText:SetText(string.format(L.BossesHeader, killedCount, totalBosses, remBosses))
    local numBossRows = math.max(1, math.ceil(totalBosses / perRow))
    local gridH = numBossRows * iconSize + math.max(0, numBossRows - 1) * gap
    det.BossBox.Grid:SetHeight(gridH)
    det.BossBox:SetHeight(26 + gridH + 6)

    -- Detail Stats 2x2 + Gold Balance Bar
    local selLootVal = self:GetRunTotalLootValue(selectedRun)
    local selProfit = (selectedRun.rawGold or 0) + selLootVal
    local selStartM = selectedRun.startMoney or 0
    det.StatsBox.GoldCard.runData = selectedRun
    det.StatsBox.ValueCard.runData = selectedRun
    det.StatsBox.GoldCard.Text:SetText("|cffffd100" .. L.StatRawGold .. ":|r " .. FormatMoneyCompact(selectedRun.rawGold or 0))
    det.StatsBox.XPCard.Text:SetText("|cffffd100XP:|r |cffb480ff+" .. FormatNumberThousands(selectedRun.xpGained or 0) .. "|r")
    det.StatsBox.ValueCard.Text:SetText("|cffffd100" .. (L.StatLootShort or "Loot") .. ":|r " .. FormatMoneyCompact(selLootVal))
    det.StatsBox.KillsCard.Text:SetText(string.format("|cffffd100%s:|r |cffffffff%d|r  •  |cffff6060%s: %d|r", L.StatKillsShort or "Kills", selectedRun.kills or 0, L.StatDeathsShort or "Deaths", selectedRun.deaths or 0))
    if det.StatsBox.BalanceCard then
        det.StatsBox.BalanceCard.runData = selectedRun
        if self.goldBalanceMode == 1 then
            det.StatsBox.BalanceCard.Text:SetText(string.format(
                "|cffffd100%s:|r %s   •   |cff40ff40%s:|r %s",
                L.GoldBeforeShort or "Before",
                FormatMoneyCompact(selStartM),
                L.GoldAfterShort or "After",
                FormatMoneyCompact(selStartM + selProfit)
            ))
        else
            det.StatsBox.BalanceCard.Text:SetText(string.format(
                "|cffffd100%s:|r %s   •   |cff40ff40%s: +|r%s",
                L.GoldStartShort or "Start",
                FormatMoneyCompact(selStartM),
                L.GoldTotalShort or "Total",
                FormatMoneyCompact(selProfit)
            ))
        end
    end

    -- Detail Looted Items List
    local lootBox = det.LootBox
    lootBox.FilterBtn.Text:SetText(self.statsLootFilter >= 1 and ("|cffffffff" .. (L.FilterWhitePlus or L.FilterGreenPlus) .. "|r") or ("|cffffd100" .. L.FilterAll .. "|r"))
    local rawItems = selectedRun.lootedItems or {}
    local filteredLoot = {}
    for _, it in ipairs(rawItems) do
        local _, _, liveQual = SafeGetItemInfo(it.id)
        if liveQual ~= nil then it.quality = liveQual end
        local q = (it.quality ~= nil) and it.quality or 1
        if q >= self.statsLootFilter then
            filteredLoot[#filteredLoot + 1] = it
        end
    end
    SortLootEntries(filteredLoot)
    lootBox.HeaderText:SetText(string.format(L.LootHeader, #filteredLoot))

    if #filteredLoot == 0 then
        lootBox.EmptyText:SetText(L.EmptyLoot)
        lootBox.EmptyText:Show()
        lootBox.ScrollChild:SetHeight(40)
        Utils.UpdateScrollBar(lootBox.ScrollFrame, 40, lootBox.ScrollFrame:GetHeight() or 140)
    else
        lootBox.EmptyText:Hide()
        local rowH = 23
        local totalH = #filteredLoot * rowH + 2
        local visH = lootBox.ScrollFrame:GetHeight()
        if not visH or visH <= 20 then visH = 160 end
        local needsScroll = Utils.UpdateScrollBar(lootBox.ScrollFrame, totalH, visH)
        local availW = 296
        local rowW = needsScroll and (availW - 10) or availW
        lootBox.ScrollChild:SetWidth(rowW)
        lootBox.ScrollChild:SetHeight(totalH)

        for i, entry in ipairs(filteredLoot) do
            local row = self:AcquireStatsDetailLootRow(i)
            row.lootEntry = entry
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", lootBox.ScrollChild, "TOPLEFT", 0, -(i - 1) * rowH)
            row:SetWidth(rowW)

            local liveName, liveLink, liveQuality, _, _, _, _, _, _, liveTex, livePrice = SafeGetItemInfo(entry.id)
            local iconTex = liveTex or entry.icon or "Interface\\Icons\\INV_Misc_QuestionMark"
            local dispName = liveName or entry.name or ("Item #" .. tostring(entry.id))
            local qual = liveQuality or entry.quality or 1
            local uPrice = (livePrice and livePrice > 0 and livePrice) or entry.unitPrice or 0
            if liveLink then entry.link = liveLink end

            row.Icon:SetTexture(iconTex)
            local qHex = QUALITY_HEX[qual] or "ffffffff"
            local countSuffix = (entry.count and entry.count > 1) and (" |cffffd100x" .. tostring(entry.count) .. "|r") or ""
            row.NameText:SetText("|c" .. qHex .. dispName .. "|r" .. countSuffix)
            if uPrice > 0 then
                row.PriceText:SetText(FormatMoneyCompact(uPrice * (entry.count or 1)))
            else
                row.PriceText:SetText("")
            end
            row:Show()
        end
    end
end

function DungeonTracker:ToggleStats()
    local sFrame = self:CreateStatsFrame()
    if not sFrame then return end
    if sFrame:IsShown() then
        sFrame:Hide()
    else
        self:SyncActiveRunToHistory()
        if self.RestoreStatsPositionAndScale then
            self:RestoreStatsPositionAndScale()
        end
        sFrame:Show()
        self:RefreshStatsUI()
    end
end

-- =========================================================================
-- 4. Event Engine (Dungeon Entry, Boss Kills, Raw Gold, XP & Loot)
-- =========================================================================
function DungeonTracker:Init()
    if self.__initialized then return end
    self.__initialized = true

    local evFrame = CreateFrame("Frame", "AtlasLootJournal_Prettier_DungeonTrackerEvents")
    for _, ev in ipairs({
        "PLAYER_ENTERING_WORLD",
        "ZONE_CHANGED_NEW_AREA",
        "ZONE_CHANGED",
        "ZONE_CHANGED_INDOORS",
        "BAG_UPDATE_DELAYED",
        "BAG_UPDATE",
        "ITEM_COUNT_CHANGED",
        "LOOT_READY",
        "LOOT_OPENED",
        "LOOT_CLOSED",
        "LOOT_SLOT_CLEARED",
        "PLAYER_MONEY",
        "PLAYER_XP_UPDATE",
        "PLAYER_LEVEL_UP",
        "PLAYER_DEAD",
        "ENCOUNTER_END",
        "BOSS_KILL",
        "UNIT_DIED",
        "PARTY_KILL",
        "UNIT_HEALTH",
        "PLAYER_TARGET_CHANGED",
        "UPDATE_MOUSEOVER_UNIT",
        "NAME_PLATE_UNIT_ADDED",
        "NAME_PLATE_UNIT_REMOVED",
        "CHAT_MSG_LOOT",
        "CHAT_MSG_COMBAT_XP_GAIN",
        "CHAT_MSG_COMBAT_HOSTILE_DEATH",
        "CHAT_MSG_SYSTEM",
        "QUEST_LOG_UPDATE",
        "QUEST_ACCEPTED",
        "QUEST_TURNED_IN",
        "QUEST_WATCH_LIST_CHANGED",
        "UNIT_QUEST_LOG_CHANGED",
    }) do
        pcall(evFrame.RegisterEvent, evFrame, ev)
    end

    local lastMoney = GetMoney and PlainValue(GetMoney()) or nil
    local lastXP = UnitXP and PlainValue(UnitXP("player")) or nil
    local lastXPMax = UnitXPMax and PlainValue(UnitXPMax("player")) or nil
    local lastLevel = UnitLevel and PlainValue(UnitLevel("player")) or nil

    local function BuildLootPatterns()
        local function ToLuaPattern(globalFmt)
            if type(globalFmt) ~= "string" or globalFmt == "" then return nil end
            local p = globalFmt:gsub("([%(%)%.%+%-%*%?%[%]%^%$])", "%%%1")
            p = p:gsub("%%%d?%$?s", "(.+)")
            p = p:gsub("%%%d?%$?d", "(%%d+)")
            return "^" .. p .. "$"
        end
        return {
            selfMult   = ToLuaPattern(_G.LOOT_ITEM_SELF_MULTIPLE),
            selfSingle = ToLuaPattern(_G.LOOT_ITEM_SELF),
            pushMult   = ToLuaPattern(_G.LOOT_ITEM_PUSHED_SELF_MULTIPLE),
            pushSingle = ToLuaPattern(_G.LOOT_ITEM_PUSHED_SELF),
            youWon     = ToLuaPattern(_G.LOOT_ROLL_YOU_WON),
            resetInst  = ToLuaPattern(_G.INSTANCE_RESET_SUCCESS),
            unitDies   = ToLuaPattern(_G.UNITDIESOTHER),
            slainByYou = ToLuaPattern(_G.SELFKILLOTHER),
        }
    end
    local lootPatterns = nil

    local function CheckZoneAndAutoOpen()
        local isIn, dataID, instMapID = DungeonTracker:ResolveCurrentInstance()
        local db = EnsureDB()
        local now = (GetServerTime and GetServerTime()) or time()

        if isIn and dataID then
            local shouldAutoOpen = (db.autoOpenDungeonTracker == true)
            local isAlreadyOpen = (DungeonTracker.frame and DungeonTracker.frame:IsShown()) and true or false
            if shouldAutoOpen or isAlreadyOpen then
                local cur = db.activeDungeonRun
                local isSameRun = cur
                    and not cur.isPreview
                    and not cur.isFarmSession
                    and ((instMapID and cur.instMapID == instMapID) or (cur.dataID == dataID))
                    and ((now - (cur.lastActiveAt or now)) < 5400)

                if not isSameRun then
                    if cur and DungeonTracker:HasRunActivity(cur) then
                        DungeonTracker:SyncActiveRunToHistory()
                    end
                    db.activeDungeonRun = CreateFreshRun(dataID, instMapID, false)
                    DungeonTracker.countedDeadGuids = {}
                    DungeonTracker.viewOverrideDataID = nil
                else
                    cur.lastActiveAt = now
                    if not MULTI_WING_GROUPS[instMapID] then
                        cur.dataID = dataID
                    end
                end

                DungeonTracker:InitOrRecoverBagState()
                DungeonTracker:SyncActiveRunToHistory()
                DungeonTracker.lastRunTickTime = GetTime and GetTime() or 0
                local f = DungeonTracker:CreateFrame()
                if f then
                    DungeonTracker.isMinimized = db.dungeonTrackerMinimized and true or false
                    if DungeonTracker.RestoreTrackerPositionAndScale then
                        DungeonTracker:RestoreTrackerPositionAndScale()
                    end
                    if shouldAutoOpen and not f:IsShown() then
                        db.dungeonTrackerOpen = true
                        f:Show()
                    end
                    if f:IsShown() then
                        DungeonTracker:RefreshUI()
                    end
                end
            end
        else
            if not DungeonTracker.bagCountsSnapshot then
                local counts = DungeonTracker:ScanInventoryState()
                DungeonTracker.bagCountsSnapshot = counts
            end
            local cur = db.activeDungeonRun
            if cur and not cur.isPreview and not cur.isFarmSession then
                DungeonTracker:SyncActiveRunToHistory()
                -- Do NOT auto-hide the tracker when leaving/finishing a dungeon; keep it visible until closed manually
                if DungeonTracker.frame and DungeonTracker.frame:IsShown() then
                    DungeonTracker:RefreshUI()
                end
            elseif cur and cur.isFarmSession and not cur.completed then
                -- Keep active Farm Session open & running across /reload unless the user explicitly closed the tracker
                if db.dungeonTrackerOpen ~= false then
                    local f = DungeonTracker:CreateFrame()
                    if f then
                        if not f:IsShown() then
                            f:Show()
                        end
                        DungeonTracker.lastRunTickTime = GetTime and GetTime() or 0
                        DungeonTracker:RefreshUI()
                    end
                elseif not (DungeonTracker.frame and DungeonTracker.frame:IsShown()) then
                    cur.isPaused = true
                end
            end
        end
    end

    DungeonTracker.countedDeadGuids = DungeonTracker.countedDeadGuids or {}
    local lastKillIncrementTime = 0

    local function RecordDeadCorpseGuid(guid, mobName)
        local canTrack, run = DungeonTracker:CanTrackLiveStats()
        if not canTrack or not run then return end
        guid = PlainValue(guid)
        if type(guid) ~= "string" or guid == "" then return end
        local uType, _, _, _, _, npcStr = strsplit("-", guid)
        local npcID = (uType == "Creature" or uType == "Vehicle") and tonumber(npcStr) or nil
        if npcID or (type(mobName) == "string" and mobName ~= "") then
            DungeonTracker:RecordBossKillByNpcOrName(npcID, mobName, nil)
        end
        DungeonTracker.countedDeadGuids = DungeonTracker.countedDeadGuids or {}
        if not DungeonTracker.countedDeadGuids[guid] then
            DungeonTracker.countedDeadGuids[guid] = true
            if uType == "Creature" or uType == "Vehicle" then
                run.kills = (run.kills or 0) + 1
                lastKillIncrementTime = GetTime and GetTime() or 0
                run.suppressedInHistory = nil
                DungeonTracker:SyncActiveRunToHistory()
                DungeonTracker:RefreshUI()
            end
        end
    end

    local function InspectUnitForBossOrWing(unit)
        if not DungeonTracker:CanTrackLiveStats() then return end
        unit = PlainValue(unit)
        if type(unit) ~= "string" or not UnitExists then return end
        local okE, exists = pcall(UnitExists, unit)
        if not okE or not PlainValue(exists) then return end
        local okG, guid = pcall(UnitGUID, unit)
        guid = okG and PlainValue(guid) or nil
        local okN, name = pcall(UnitName, unit)
        name = okN and PlainValue(name) or nil

        local npcID = nil
        if type(guid) == "string" then
            local uType, _, _, _, _, npcStr = strsplit("-", guid)
            if uType == "Creature" or uType == "Vehicle" then
                npcID = tonumber(npcStr)
            end
        end

        if npcID and WING_SIGNATURE_NPCS[npcID] then
            local run = DungeonTracker:GetActiveRun()
            if run and run.instMapID and MULTI_WING_GROUPS[run.instMapID] and run.dataID ~= WING_SIGNATURE_NPCS[npcID] then
                run.dataID = WING_SIGNATURE_NPCS[npcID]
                DungeonTracker:RefreshUI()
            end
        end

        local okD, isDead = pcall(UnitIsDead, unit)
        if okD and PlainValue(isDead) then
            if guid then
                RecordDeadCorpseGuid(guid, name)
            elseif npcID or name then
                DungeonTracker:RecordBossKillByNpcOrName(npcID, name, nil)
            end
        end
    end

    local bagScanPending = false
    local function ScheduleBagScan()
        if bagScanPending then return end
        if C_Timer and C_Timer.After then
            bagScanPending = true
            C_Timer.After(0.12, function()
                bagScanPending = false
                DungeonTracker:ProcessBagSnapshotDiff()
            end)
        else
            DungeonTracker:ProcessBagSnapshotDiff()
        end
    end

    evFrame:SetScript("OnEvent", function(_, event, ...)
        if event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" or event == "ZONE_CHANGED" or event == "ZONE_CHANGED_INDOORS" then
            if event == "PLAYER_ENTERING_WORLD" then
                DungeonTracker:InitMinimapButton()
            end
            lastMoney = GetMoney and PlainValue(GetMoney()) or lastMoney
            lastXP = UnitXP and PlainValue(UnitXP("player")) or lastXP
            lastXPMax = UnitXPMax and PlainValue(UnitXPMax("player")) or lastXPMax
            lastLevel = UnitLevel and PlainValue(UnitLevel("player")) or lastLevel
            CheckZoneAndAutoOpen()
            if event == "PLAYER_ENTERING_WORLD" and C_Timer and C_Timer.After then
                C_Timer.After(1.5, CheckZoneAndAutoOpen)
            end

        elseif event == "BAG_UPDATE_DELAYED" or event == "BAG_UPDATE" or event == "ITEM_COUNT_CHANGED" then
            ScheduleBagScan()

        elseif event == "LOOT_SLOT_CLEARED" then
            -- Do NOT blindly add items here: LOOT_SLOT_CLEARED also fires in groups when
            -- a roll starts, a teammate loots the item, or a Master Looter assigns it elsewhere.
            -- ProcessBagSnapshotDiff() via ScheduleBagScan() verifies the item actually entered our bags.
            local slot = tonumber(PlainValue((...)))
            if slot and DungeonTracker.openLootSlots then
                DungeonTracker.openLootSlots[slot] = nil
            end
            ScheduleBagScan()

        elseif event == "LOOT_CLOSED" then
            DungeonTracker.openLootSlots = {}

        elseif event == "PLAYER_MONEY" then
            local curMoney = GetMoney and PlainValue(GetMoney()) or nil
            if curMoney and lastMoney and curMoney > lastMoney and not IsNonLootUIOpen() then
                local canTrack, run = DungeonTracker:CanTrackLiveStats()
                if canTrack and run then
                    run.rawGold = (run.rawGold or 0) + (curMoney - lastMoney)
                    run.suppressedInHistory = nil
                    DungeonTracker:SyncActiveRunToHistory()
                    DungeonTracker:RefreshUI()
                end
            end
            if curMoney then lastMoney = curMoney end

        elseif event == "PLAYER_XP_UPDATE" or event == "PLAYER_LEVEL_UP" then
            local curXP = UnitXP and PlainValue(UnitXP("player")) or nil
            local curMax = UnitXPMax and PlainValue(UnitXPMax("player")) or nil
            local curLvl = UnitLevel and PlainValue(UnitLevel("player")) or nil
            if curXP and lastXP then
                local gained = 0
                if curLvl and lastLevel and curLvl > lastLevel and lastXPMax then
                    gained = math.max(0, (lastXPMax - lastXP) + curXP)
                elseif curXP > lastXP then
                    gained = curXP - lastXP
                end
                if gained > 0 then
                    local canTrack, run = DungeonTracker:CanTrackLiveStats()
                    if canTrack and run then
                        run.xpGained = (run.xpGained or 0) + gained
                        local nowT = GetTime and GetTime() or 0
                        if not (QuestFrame and QuestFrame:IsShown()) and (nowT - lastKillIncrementTime) > 0.6 then
                            run.kills = (run.kills or 0) + 1
                            lastKillIncrementTime = nowT
                        end
                        run.suppressedInHistory = nil
                        DungeonTracker:SyncActiveRunToHistory()
                        DungeonTracker:RefreshUI()
                    end
                end
            end
            if curXP then lastXP = curXP end
            if curMax then lastXPMax = curMax end
            if curLvl then lastLevel = curLvl end

        elseif event == "PLAYER_DEAD" then
            local canTrack, run = DungeonTracker:CanTrackLiveStats()
            if canTrack and run then
                run.deaths = (run.deaths or 0) + 1
                DungeonTracker:SyncActiveRunToHistory()
                DungeonTracker:RefreshUI()
            end

        elseif event == "PARTY_KILL" then
            local _, targetGUID = ...
            RecordDeadCorpseGuid(targetGUID, nil)

        elseif event == "UNIT_DIED" then
            local destGUID = ...
            RecordDeadCorpseGuid(destGUID, nil)

        elseif event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
            local msg = PlainValue((...))
            if type(msg) == "string" and msg ~= "" then
                lootPatterns = lootPatterns or BuildLootPatterns()
                local deadName = (lootPatterns.unitDies and msg:match(lootPatterns.unitDies))
                    or (lootPatterns.slainByYou and msg:match(lootPatterns.slainByYou))
                if type(deadName) == "string" and deadName ~= "" then
                    DungeonTracker:RecordBossKillByNpcOrName(nil, deadName, nil)
                end
            end

        elseif event == "UNIT_HEALTH" then
            local unit = PlainValue((...))
            if type(unit) == "string" and (unit == "target" or unit == "mouseover" or unit == "focus" or unit == "softenemy" or unit == "pettarget" or unit:find("^nameplate") or unit:find("^boss")) then
                InspectUnitForBossOrWing(unit)
            end

        elseif event == "ENCOUNTER_END" or event == "BOSS_KILL" then
            local encID, encName, _, _, success = ...
            if event == "BOSS_KILL" then
                success = 1
            end
            encID = tonumber(PlainValue(encID))
            encName = PlainValue(encName)
            if success == 1 or success == true then
                DungeonTracker:RecordBossKillByNpcOrName(nil, encName, encID)
            end

        elseif event == "PLAYER_TARGET_CHANGED" or event == "LOOT_OPENED" or event == "LOOT_READY" then
            if not DungeonTracker:CanTrackLiveStats() then
                if event == "LOOT_OPENED" or event == "LOOT_READY" then
                    DungeonTracker.openLootSlots = {}
                end
                return
            end
            InspectUnitForBossOrWing("target")
            if (event == "LOOT_OPENED" or event == "LOOT_READY") and GetNumLootItems then
                DungeonTracker.openLootSlots = {}
                local okN, numSlots = pcall(GetNumLootItems)
                numSlots = okN and tonumber(PlainValue(numSlots)) or 0
                for slot = 1, numSlots do
                    if GetLootSlotLink then
                        local okL, link = pcall(GetLootSlotLink, slot)
                        link = okL and PlainValue(link) or nil
                        if type(link) == "string" then
                            local itemID = tonumber(link:match("item:(%d+)"))
                            if itemID then
                                local qty = 1
                                if GetLootSlotInfo then
                                    local okI, _, _, slotQty = pcall(GetLootSlotInfo, slot)
                                    if okI and tonumber(PlainValue(slotQty)) then
                                        qty = math.max(1, tonumber(PlainValue(slotQty)))
                                    end
                                end
                                DungeonTracker.openLootSlots[slot] = { id = itemID, link = link, qty = qty }
                                DungeonTracker:CheckBossKillByLootItem(itemID)
                            end
                        end
                    end
                    if GetLootSourceInfo then
                        local okS, s1, _, s2, _, s3 = pcall(GetLootSourceInfo, slot)
                        if okS then
                            if s1 then RecordDeadCorpseGuid(s1, nil) end
                            if s2 then RecordDeadCorpseGuid(s2, nil) end
                            if s3 then RecordDeadCorpseGuid(s3, nil) end
                        end
                    end
                end
            end

        elseif event == "UPDATE_MOUSEOVER_UNIT" then
            InspectUnitForBossOrWing("mouseover")

        elseif event == "NAME_PLATE_UNIT_ADDED" or event == "NAME_PLATE_UNIT_REMOVED" then
            local unit = PlainValue((...))
            if type(unit) == "string" then
                InspectUnitForBossOrWing(unit)
            end

        elseif event == "CHAT_MSG_LOOT" then
            ScheduleBagScan()

        elseif event == "QUEST_LOG_UPDATE" or event == "QUEST_ACCEPTED" or event == "QUEST_TURNED_IN" or event == "QUEST_WATCH_LIST_CHANGED" or event == "UNIT_QUEST_LOG_CHANGED" then
            if DungeonTracker.frame and DungeonTracker.frame:IsShown() and not DungeonTracker.questRefreshPending then
                DungeonTracker.questRefreshPending = true
                if C_Timer and C_Timer.After then
                    C_Timer.After(0.20, function()
                        DungeonTracker.questRefreshPending = false
                        if DungeonTracker.frame and DungeonTracker.frame:IsShown() then
                            DungeonTracker:RefreshQuestList()
                        end
                    end)
                else
                    DungeonTracker.questRefreshPending = false
                    DungeonTracker:RefreshQuestList()
                end
            end

        elseif event == "CHAT_MSG_SYSTEM" then
            local msg = PlainValue((...))
            if type(msg) == "string" then
                lootPatterns = lootPatterns or BuildLootPatterns()
                if lootPatterns.resetInst and msg:match(lootPatterns.resetInst) then
                    DungeonTracker:ResetCurrentRun(false)
                end
            end
        end
    end)
end

DungeonTracker:Init()
