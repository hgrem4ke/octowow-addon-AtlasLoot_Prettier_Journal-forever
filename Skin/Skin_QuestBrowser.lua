-- AtlasLoot Prettier Journal - Quests Browser Module ("Quests")
-- Comprehensive database browser for all Dungeon, OctoWoW Dungeon, Raid & World Boss quests
-- from Prettier.QuestData.INSTANCE_QUESTS with live Quest Log / Completion tracking,
-- prerequisite chains, reward item cards (Wishlist + DressUp + Chat Link), World Map pins,
-- and 1-click jump to Dungeon/Raid loot tables.
local addonName, Prettier = ...
if Prettier.QuestBrowser and Prettier.QuestBrowser.__loaded then return end

Prettier.QuestBrowser = Prettier.QuestBrowser or {}
local QuestBrowser = Prettier.QuestBrowser
QuestBrowser.__loaded = true

local Utils, Media, Colors
local function EnsureThemeRefs()
    Utils = Prettier.Utils
    Media = Prettier.Media
    Colors = Media and Media.Colors
    return Utils ~= nil and Media ~= nil and Colors ~= nil
end

local fnGetItemInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
local fnGetItemIconByID = (C_Item and C_Item.GetItemIconByID) or _G.GetItemIconByID

local QUALITY_COLORS = {
    [0] = { 0.62, 0.62, 0.62 },
    [1] = { 1.00, 1.00, 1.00 },
    [2] = { 0.12, 1.00, 0.00 },
    [3] = { 0.00, 0.44, 0.87 },
    [4] = { 0.64, 0.21, 0.93 },
    [5] = { 1.00, 0.50, 0.00 },
}

local QUALITY_HEX = {
    [0] = "ff9d9d9d",
    [1] = "ffffffff",
    [2] = "ff1eff00",
    [3] = "ff0070dd",
    [4] = "ffa335ee",
    [5] = "ffff8000",
}

local function GetQualityRGB(q)
    local c = QUALITY_COLORS[tonumber(q) or 1] or QUALITY_COLORS[1]
    return c[1], c[2], c[3]
end

local function SafeSetFont(fs, size, flags)
    if not fs or not fs.SetFont then return end
    local fontPath = (fs.GetFont and fs:GetFont()) or (Media and Media.FONT_DEFAULT) or _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    if flags and flags ~= "" then
        pcall(fs.SetFont, fs, fontPath, size or 11, flags)
    else
        pcall(fs.SetFont, fs, fontPath, size or 11)
    end
end

local function FormatMoneyString(copper)
    copper = tonumber(copper) or 0
    if copper <= 0 then return nil end
    if _G.GetCoinTextureString then
        local ok, str = pcall(_G.GetCoinTextureString, copper)
        if ok and str and str ~= "" then return str end
    end
    local gold = math.floor(copper / 10000)
    local silver = math.floor((copper % 10000) / 100)
    local remCopper = copper % 100
    local parts = {}
    if gold > 0 then parts[#parts + 1] = string.format("|cffffd700%dg|r", gold) end
    if silver > 0 then parts[#parts + 1] = string.format("|cffc7c7cf%ds|r", silver) end
    if remCopper > 0 then parts[#parts + 1] = string.format("|cffeda55f%dc|r", remCopper) end
    return table.concat(parts, " ")
end

-- =========================================================================
-- 1. 12-Language Localization Table
-- =========================================================================
local QUEST_BROWSER_LOCALES = {
    enUS = {
        ModuleTitle        = "Quests",
        ModuleSubtitle     = "All Dungeon, Raid & OctoWoW Quests",
        CatAll             = "All",
        CatDungeons        = "Dungeons",
        CatForever         = "OctoWoW",
        CatRaids           = "Raids",
        CatInLog           = "In Log",
        FactionAll         = "All",
        FactionAlliance    = "Alliance",
        FactionHorde       = "Horde",
        FactionBoth        = "Both Factions",
        StatusAll          = "All",
        StatusOpen         = "Open",
        StatusCompleted    = "Done",
        SearchPlaceholder  = "Search quest, dungeon, NPC or reward...",
        ExpandAll          = "Expand All",
        CollapseAll        = "Collapse All",
        StatsSummaryFmt    = "%d Quests  •  %d Done",
        NoResults          = "No quests match the current filter.",
        SelectQuestHint    = "Select a quest from the list to view full details.",
        BadgeInLog         = "In Log",
        BadgeReady         = "Ready",
        BadgeDone          = "Done",
        BadgeChain         = "Chain",
        StatusCompletedTxt = "Completed",
        StatusReadyTxt     = "Ready to Turn In",
        StatusInLogTxt     = "Active in Quest Log",
        StatusChainTxt     = "Prerequisite Chain (%d/%d completed)",
        StatusAvailableTxt = "Available",
        LabelLevelFmt      = "Level %d",
        LabelReqFmt        = "Min. Level %d",
        LabelPickup        = "Quest Giver (Pickup)",
        LabelObjective     = "Objective",
        LabelTurnIn        = "Turn-In",
        LabelPrereqChain   = "Prerequisite Quest Chain",
        LabelRewards       = "Rewards",
        LabelRewardChoice  = "Choose one of:",
        LabelRewardFixed   = "You will receive:",
        LabelStartItem     = "Quest Starter Item",
        LabelNote          = "Note",
        LabelProgress      = "Current Progress",
        BtnShowOnMap       = "Show on Map",
        BtnOpenInstance    = "Open Instance",
        BtnMapShort        = "Map",
        RewardTipShift     = "|cffffd100Shift-Click:|r Link in chat",
        RewardTipCtrl      = "|cffffd100Ctrl-Click:|r Preview on model",
        RewardTipRight     = "|cffffd100Right-Click:|r Toggle Wishlist",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "World Bosses",
        UnknownText        = "Unknown",
        SecEKDungeons      = "Eastern Kingdoms — Dungeons",
        SecKalDungeons     = "Kalimdor — Dungeons",
        SecEKRaids         = "Eastern Kingdoms — Raids",
        SecKalRaids        = "Kalimdor — Raids",
        SecWorldBosses     = "World Bosses",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Click:|r Copy OctoWoW DB quest link",
        WowheadCopyHint    = "Press Ctrl+C to copy  •  Esc to close",
        WowheadChainTip    = "|cffffd100Right-Click:|r Copy OctoWoW DB link",
    },
    deDE = {
        ModuleTitle        = "Quests",
        ModuleSubtitle     = "Alle Dungeon-, Raid- & OctoWoW-Quests",
        CatAll             = "Alle",
        CatDungeons        = "Dungeons",
        CatForever         = "OctoWoW",
        CatRaids           = "Raids",
        CatInLog           = "Im Log",
        FactionAll         = "Alle",
        FactionAlliance    = "Allianz",
        FactionHorde       = "Horde",
        FactionBoth        = "Beide Fraktionen",
        StatusAll          = "Alle",
        StatusOpen         = "Offen",
        StatusCompleted    = "Fertig",
        SearchPlaceholder  = "Quest, Dungeon, NPC oder Belohnung suchen...",
        ExpandAll          = "Alle auf",
        CollapseAll        = "Alle zu",
        StatsSummaryFmt    = "%d Quests  •  %d Fertig",
        NoResults          = "Keine Quests für den aktuellen Filter gefunden.",
        SelectQuestHint    = "Wähle eine Quest aus der Liste, um alle Details zu sehen.",
        BadgeInLog         = "Im Log",
        BadgeReady         = "Bereit",
        BadgeDone          = "Fertig",
        BadgeChain         = "Kette",
        StatusCompletedTxt = "Abgeschlossen",
        StatusReadyTxt     = "Bereit zur Abgabe",
        StatusInLogTxt     = "Aktiv im Questlog",
        StatusChainTxt     = "Vorquest-Reihe (%d/%d abgeschlossen)",
        StatusAvailableTxt = "Verfügbar",
        LabelLevelFmt      = "Stufe %d",
        LabelReqFmt        = "Ab Stufe %d",
        LabelPickup        = "Questgeber (Annahme)",
        LabelObjective     = "Ziel",
        LabelTurnIn        = "Abgabe",
        LabelPrereqChain   = "Vorquest-Reihe",
        LabelRewards       = "Belohnungen",
        LabelRewardChoice  = "Wähle eines davon:",
        LabelRewardFixed   = "Du erhältst:",
        LabelStartItem     = "Queststart-Gegenstand",
        LabelNote          = "Hinweis",
        LabelProgress      = "Aktueller Fortschritt",
        BtnShowOnMap       = "Auf Karte zeigen",
        BtnOpenInstance    = "Instanz öffnen",
        BtnMapShort        = "Karte",
        RewardTipShift     = "|cffffd100Shift-Klick:|r Im Chat verlinken",
        RewardTipCtrl      = "|cffffd100Strg-Klick:|r Anprobe",
        RewardTipRight     = "|cffffd100Rechtsklick:|r Wunschliste umschalten",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "Weltbosse",
        UnknownText        = "Unbekannt",
        SecEKDungeons      = "Östliche Königreiche — Dungeons",
        SecKalDungeons     = "Kalimdor — Dungeons",
        SecEKRaids         = "Östliche Königreiche — Schlachtzüge",
        SecKalRaids        = "Kalimdor — Schlachtzüge",
        SecWorldBosses     = "Weltbosse",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Klick:|r OctoWoW-DB-Link kopieren",
        WowheadCopyHint    = "Strg+C zum Kopieren  •  Esc zum Schließen",
        WowheadChainTip    = "|cffffd100Rechtsklick:|r OctoWoW-DB-Link kopieren",
    },
    frFR = {
        ModuleTitle        = "Quêtes",
        ModuleSubtitle     = "Toutes les quêtes de Donjons, Raids & OctoWoW",
        CatAll             = "Toutes",
        CatDungeons        = "Donjons",
        CatForever         = "OctoWoW",
        CatRaids           = "Raids",
        CatInLog           = "Journal",
        FactionAll         = "Toutes",
        FactionAlliance    = "Alliance",
        FactionHorde       = "Horde",
        FactionBoth        = "Deux factions",
        StatusAll          = "Toutes",
        StatusOpen         = "Ouvertes",
        StatusCompleted    = "Terminées",
        SearchPlaceholder  = "Rechercher quête, donjon, PNJ ou récompense...",
        ExpandAll          = "Tout ouvrir",
        CollapseAll        = "Tout fermer",
        StatsSummaryFmt    = "%d Quêtes  •  %d Terminées",
        NoResults          = "Aucune quête ne correspond à ce filtre.",
        SelectQuestHint    = "Sélectionnez une quête pour afficher ses détails.",
        BadgeInLog         = "Journal",
        BadgeReady         = "Prête",
        BadgeDone          = "Fait",
        BadgeChain         = "Suite",
        StatusCompletedTxt = "Terminée",
        StatusReadyTxt     = "Prête à rendre",
        StatusInLogTxt     = "Active dans le journal",
        StatusChainTxt     = "Suite de quêtes (%d/%d terminées)",
        StatusAvailableTxt = "Disponible",
        LabelLevelFmt      = "Niveau %d",
        LabelReqFmt        = "Niv. min. %d",
        LabelPickup        = "Donneur de quête",
        LabelObjective     = "Objectif",
        LabelTurnIn        = "Rendre à",
        LabelPrereqChain   = "Suite de quêtes prérequise",
        LabelRewards       = "Récompenses",
        LabelRewardChoice  = "Choisissez parmi :",
        LabelRewardFixed   = "Vous recevrez :",
        LabelStartItem     = "Objet de départ",
        LabelNote          = "Note",
        LabelProgress      = "Progression",
        BtnShowOnMap       = "Voir sur la carte",
        BtnOpenInstance    = "Ouvrir l'instance",
        BtnMapShort        = "Carte",
        RewardTipShift     = "|cffffd100Maj-Clic :|r Lien dans le chat",
        RewardTipCtrl      = "|cffffd100Ctrl-Clic :|r Aperçu sur le modèle",
        RewardTipRight     = "|cffffd100Clic droit :|r Basculer liste de souhaits",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "Boss mondiaux",
        UnknownText        = "Inconnu",
        SecEKDungeons      = "Royaumes de l'Est — Donjons",
        SecKalDungeons     = "Kalimdor — Donjons",
        SecEKRaids         = "Royaumes de l'Est — Raids",
        SecKalRaids        = "Kalimdor — Raids",
        SecWorldBosses     = "Boss mondiaux",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Clic :|r Copier le lien OctoWoW DB",
        WowheadCopyHint    = "Ctrl+C pour copier  •  Échap pour fermer",
        WowheadChainTip    = "|cffffd100Clic droit :|r Copier le lien OctoWoW DB",
    },
    esES = {
        ModuleTitle        = "Misiones",
        ModuleSubtitle     = "Todas las misiones de Mazmorras, Bandas y OctoWoW",
        CatAll             = "Todas",
        CatDungeons        = "Mazmorras",
        CatForever         = "OctoWoW",
        CatRaids           = "Bandas",
        CatInLog           = "En registro",
        FactionAll         = "Todas",
        FactionAlliance    = "Alianza",
        FactionHorde       = "Horda",
        FactionBoth        = "Ambas facciones",
        StatusAll          = "Todas",
        StatusOpen         = "Abiertas",
        StatusCompleted    = "Hechas",
        SearchPlaceholder  = "Buscar misión, mazmorra, PNJ o recompensa...",
        ExpandAll          = "Expandir",
        CollapseAll        = "Contraer",
        StatsSummaryFmt    = "%d Misiones  •  %d Hechas",
        NoResults          = "No se encontraron misiones para este filtro.",
        SelectQuestHint    = "Selecciona una misión para ver todos los detalles.",
        BadgeInLog         = "Activa",
        BadgeReady         = "Lista",
        BadgeDone          = "Hecha",
        BadgeChain         = "Cadena",
        StatusCompletedTxt = "Completada",
        StatusReadyTxt     = "Lista para entregar",
        StatusInLogTxt     = "Activa en el registro",
        StatusChainTxt     = "Cadena previa (%d/%d completadas)",
        StatusAvailableTxt = "Disponible",
        LabelLevelFmt      = "Nivel %d",
        LabelReqFmt        = "Nivel mín. %d",
        LabelPickup        = "Inicio de misión",
        LabelObjective     = "Objetivo",
        LabelTurnIn        = "Entrega",
        LabelPrereqChain   = "Cadena de requisitos",
        LabelRewards       = "Recompensas",
        LabelRewardChoice  = "Elige uno:",
        LabelRewardFixed   = "Recibirás:",
        LabelStartItem     = "Objeto de inicio",
        LabelNote          = "Nota",
        LabelProgress      = "Progreso",
        BtnShowOnMap       = "Ver en mapa",
        BtnOpenInstance    = "Abrir instancia",
        BtnMapShort        = "Mapa",
        RewardTipShift     = "|cffffd100Mayús-Clic:|r Enlazar en el chat",
        RewardTipCtrl      = "|cffffd100Ctrl-Clic:|r Vista previa en modelo",
        RewardTipRight     = "|cffffd100Clic der.:|r Alternar lista de deseos",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "Jefes de mundo",
        UnknownText        = "Desconocido",
        SecEKDungeons      = "Reinos del Este — Mazmorras",
        SecKalDungeons     = "Kalimdor — Mazmorras",
        SecEKRaids         = "Reinos del Este — Bandas",
        SecKalRaids        = "Kalimdor — Bandas",
        SecWorldBosses     = "Jefes de mundo",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Clic:|r Copiar enlace de OctoWoW DB",
        WowheadCopyHint    = "Ctrl+C para copiar  •  Esc para cerrar",
        WowheadChainTip    = "|cffffd100Clic der.:|r Copiar enlace de OctoWoW DB",
    },
    ruRU = {
        ModuleTitle        = "Задания",
        ModuleSubtitle     = "Все задания подземелий, рейдов и OctoWoW",
        CatAll             = "Все",
        CatDungeons        = "Подземелья",
        CatForever         = "OctoWoW",
        CatRaids           = "Рейды",
        CatInLog           = "В журнале",
        FactionAll         = "Все",
        FactionAlliance    = "Альянс",
        FactionHorde       = "Орда",
        FactionBoth        = "Обе фракции",
        StatusAll          = "Все",
        StatusOpen         = "Открытые",
        StatusCompleted    = "Готово",
        SearchPlaceholder  = "Поиск задания, подземелья, НИП или награды...",
        ExpandAll          = "Развернуть",
        CollapseAll        = "Свернуть",
        StatsSummaryFmt    = "%d Заданий  •  %d Выполнено",
        NoResults          = "Подходящих заданий не найдено.",
        SelectQuestHint    = "Выберите задание из списка для просмотра подробностей.",
        BadgeInLog         = "В журнале",
        BadgeReady         = "Готово",
        BadgeDone          = "Сдано",
        BadgeChain         = "Цепочка",
        StatusCompletedTxt = "Выполнено",
        StatusReadyTxt     = "Готово к сдаче",
        StatusInLogTxt     = "Активно в журнале",
        StatusChainTxt     = "Предзадания (%d/%d выполнено)",
        StatusAvailableTxt = "Доступно",
        LabelLevelFmt      = "Уровень %d",
        LabelReqFmt        = "Мин. ур. %d",
        LabelPickup        = "Начало задания",
        LabelObjective     = "Цель",
        LabelTurnIn        = "Сдача задания",
        LabelPrereqChain   = "Цепочка предзаданий",
        LabelRewards       = "Награды",
        LabelRewardChoice  = "На выбор:",
        LabelRewardFixed   = "Вы получите:",
        LabelStartItem     = "Предмет начала",
        LabelNote          = "Примечание",
        LabelProgress      = "Прогресс",
        BtnShowOnMap       = "Показать на карте",
        BtnOpenInstance    = "Открыть подземелье",
        BtnMapShort        = "Карта",
        RewardTipShift     = "|cffffd100Shift-Клик:|r Ссылка в чат",
        RewardTipCtrl      = "|cffffd100Ctrl-Клик:|r Примерить",
        RewardTipRight     = "|cffffd100ПКМ:|r Список желаемого",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "Мировые боссы",
        UnknownText        = "Неизвестно",
        SecEKDungeons      = "Восточные королевства — Подземелья",
        SecKalDungeons     = "Калимдор — Подземелья",
        SecEKRaids         = "Восточные королевства — Рейды",
        SecKalRaids        = "Калимдор — Рейды",
        SecWorldBosses     = "Мировые боссы",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Клик:|r Скопировать ссылку OctoWoW DB",
        WowheadCopyHint    = "Ctrl+C чтобы скопировать  •  Esc чтобы закрыть",
        WowheadChainTip    = "|cffffd100ПКМ:|r Скопировать ссылку OctoWoW DB",
    },
    ptBR = {
        ModuleTitle        = "Missões",
        ModuleSubtitle     = "Todas as missões de Masmorras, Raides e OctoWoW",
        CatAll             = "Todas",
        CatDungeons        = "Masmorras",
        CatForever         = "OctoWoW",
        CatRaids           = "Raides",
        CatInLog           = "No Registro",
        FactionAll         = "Todas",
        FactionAlliance    = "Aliança",
        FactionHorde       = "Horda",
        FactionBoth        = "Ambas as facções",
        StatusAll          = "Todas",
        StatusOpen         = "Abertas",
        StatusCompleted    = "Concluídas",
        SearchPlaceholder  = "Buscar missão, masmorra, NPC ou recompensa...",
        ExpandAll          = "Expandir",
        CollapseAll        = "Recolher",
        StatsSummaryFmt    = "%d Missões  •  %d Concluídas",
        NoResults          = "Nenhuma missão encontrada para este filtro.",
        SelectQuestHint    = "Selecione uma missão para ver os detalhes.",
        BadgeInLog         = "Ativa",
        BadgeReady         = "Pronta",
        BadgeDone          = "Feita",
        BadgeChain         = "Cadeia",
        StatusCompletedTxt = "Concluída",
        StatusReadyTxt     = "Pronta para entregar",
        StatusInLogTxt     = "Ativa no registro",
        StatusChainTxt     = "Cadeia prévia (%d/%d concluídas)",
        StatusAvailableTxt = "Disponível",
        LabelLevelFmt      = "Nível %d",
        LabelReqFmt        = "Nível mín. %d",
        LabelPickup        = "Início da missão",
        LabelObjective     = "Objetivo",
        LabelTurnIn        = "Entregar em",
        LabelPrereqChain   = "Cadeia de pré-requisitos",
        LabelRewards       = "Recompensas",
        LabelRewardChoice  = "Escolha um:",
        LabelRewardFixed   = "Você receberá:",
        LabelStartItem     = "Item inicial",
        LabelNote          = "Nota",
        LabelProgress      = "Progresso atual",
        BtnShowOnMap       = "Ver no Mapa",
        BtnOpenInstance    = "Abrir Instância",
        BtnMapShort        = "Mapa",
        RewardTipShift     = "|cffffd100Shift-Clique:|r Enviar link no chat",
        RewardTipCtrl      = "|cffffd100Ctrl-Clique:|r Prévia no modelo",
        RewardTipRight     = "|cffffd100Clique Dir.:|r Alternar lista de desejos",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "Chefes Mundiais",
        UnknownText        = "Desconhecido",
        SecEKDungeons      = "Reinos do Leste — Masmorras",
        SecKalDungeons     = "Kalimdor — Masmorras",
        SecEKRaids         = "Reinos do Leste — Raides",
        SecKalRaids        = "Kalimdor — Raides",
        SecWorldBosses     = "Chefes Mundiais",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Clique:|r Copiar link do OctoWoW DB",
        WowheadCopyHint    = "Ctrl+C para copiar  •  Esc para fechar",
        WowheadChainTip    = "|cffffd100Clique Dir.:|r Copiar link do OctoWoW DB",
    },
    itIT = {
        ModuleTitle        = "Missioni",
        ModuleSubtitle     = "Tutte le missioni di Spedizioni, Incursioni e OctoWoW",
        CatAll             = "Tutte",
        CatDungeons        = "Spedizioni",
        CatForever         = "OctoWoW",
        CatRaids           = "Incursioni",
        CatInLog           = "Nel Registro",
        FactionAll         = "Tutte",
        FactionAlliance    = "Alleanza",
        FactionHorde       = "Orda",
        FactionBoth        = "Entrambe le fazioni",
        StatusAll          = "Tutte",
        StatusOpen         = "Aperte",
        StatusCompleted    = "Completate",
        SearchPlaceholder  = "Cerca missione, spedizione, PNG o ricompensa...",
        ExpandAll          = "Espandi",
        CollapseAll        = "Comprimi",
        StatsSummaryFmt    = "%d Missioni  •  %d Completate",
        NoResults          = "Nessuna missione trovata per questo filtro.",
        SelectQuestHint    = "Seleziona una missione per visualizzare i dettagli.",
        BadgeInLog         = "Attiva",
        BadgeReady         = "Pronta",
        BadgeDone          = "Fatta",
        BadgeChain         = "Catena",
        StatusCompletedTxt = "Completata",
        StatusReadyTxt     = "Pronta da consegnare",
        StatusInLogTxt     = "Attiva nel registro",
        StatusChainTxt     = "Catena preliminare (%d/%d completate)",
        StatusAvailableTxt = "Disponibile",
        LabelLevelFmt      = "Livello %d",
        LabelReqFmt        = "Liv. min. %d",
        LabelPickup        = "Inizio missione",
        LabelObjective     = "Obiettivo",
        LabelTurnIn        = "Consegna",
        LabelPrereqChain   = "Catena di prerequisiti",
        LabelRewards       = "Ricompense",
        LabelRewardChoice  = "Scegli uno:",
        LabelRewardFixed   = "Riceverai:",
        LabelStartItem     = "Oggetto iniziale",
        LabelNote          = "Nota",
        LabelProgress      = "Progresso attuale",
        BtnShowOnMap       = "Mostra su mappa",
        BtnOpenInstance    = "Apri istanza",
        BtnMapShort        = "Mappa",
        RewardTipShift     = "|cffffd100Maiusc-Clic:|r Collega in chat",
        RewardTipCtrl      = "|cffffd100Ctrl-Clic:|r Anteprima modello",
        RewardTipRight     = "|cffffd100Clic destro:|r Lista desideri",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "Boss mondiali",
        UnknownText        = "Sconosciuto",
        SecEKDungeons      = "Regni Orientali — Spedizioni",
        SecKalDungeons     = "Kalimdor — Spedizioni",
        SecEKRaids         = "Regni Orientali — Incursioni",
        SecKalRaids        = "Kalimdor — Incursioni",
        SecWorldBosses     = "Boss mondiali",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100Clic:|r Copia link OctoWoW DB",
        WowheadCopyHint    = "Ctrl+C per copiare  •  Esc per chiudere",
        WowheadChainTip    = "|cffffd100Clic destro:|r Copia link OctoWoW DB",
    },
    koKR = {
        ModuleTitle        = "퀘스트",
        ModuleSubtitle     = "모든 던전, 공격대 및 OctoWoW 퀘스트",
        CatAll             = "전체",
        CatDungeons        = "던전",
        CatForever         = "OctoWoW",
        CatRaids           = "공격대",
        CatInLog           = "진행 중",
        FactionAll         = "전체",
        FactionAlliance    = "얼라이언스",
        FactionHorde       = "호드",
        FactionBoth        = "양 진영",
        StatusAll          = "전체",
        StatusOpen         = "미완료",
        StatusCompleted    = "완료",
        SearchPlaceholder  = "퀘스트, 던전, NPC 또는 보상 검색...",
        ExpandAll          = "모두 펼치기",
        CollapseAll        = "모두 접기",
        StatsSummaryFmt    = "퀘스트 %d개  •  완료 %d개",
        NoResults          = "현재 필터와 일치하는 퀘스트가 없습니다.",
        SelectQuestHint    = "목록에서 퀘스트를 선택하여 상세 정보를 확인하세요.",
        BadgeInLog         = "진행 중",
        BadgeReady         = "완료 가능",
        BadgeDone          = "완료",
        BadgeChain         = "연계",
        StatusCompletedTxt = "완료됨",
        StatusReadyTxt     = "완료 보고 가능",
        StatusInLogTxt     = "퀘스트 목록에서 진행 중",
        StatusChainTxt     = "선행 퀘스트 (%d/%d 완료)",
        StatusAvailableTxt = "수락 가능",
        LabelLevelFmt      = "레벨 %d",
        LabelReqFmt        = "최소 레벨 %d",
        LabelPickup        = "퀘스트 시작",
        LabelObjective     = "목표",
        LabelTurnIn        = "퀘스트 완료",
        LabelPrereqChain   = "선행 퀘스트 연계",
        LabelRewards       = "보상",
        LabelRewardChoice  = "보상 선택:",
        LabelRewardFixed   = "확정 보상:",
        LabelStartItem     = "퀘스트 시작 아이템",
        LabelNote          = "참고",
        LabelProgress      = "현재 진행도",
        BtnShowOnMap       = "지도에서 보기",
        BtnOpenInstance    = "인스턴스 열기",
        BtnMapShort        = "지도",
        RewardTipShift     = "|cffffd100Shift-클릭:|r 대화창에 링크",
        RewardTipCtrl      = "|cffffd100Ctrl-클릭:|r 미리보기",
        RewardTipRight     = "|cffffd100우클릭:|r 위시리스트 전환",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "필드 보스",
        UnknownText        = "알 수 없음",
        SecEKDungeons      = "동부 왕국 — 던전",
        SecKalDungeons     = "칼림도어 — 던전",
        SecEKRaids         = "동부 왕국 — 공격대",
        SecKalRaids        = "칼림도어 — 공격대",
        SecWorldBosses     = "필드 보스",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100클릭:|r OctoWoW DB 링크 복사",
        WowheadCopyHint    = "Ctrl+C로 복사  •  Esc로 닫기",
        WowheadChainTip    = "|cffffd100우클릭:|r OctoWoW DB 링크 복사",
    },
    zhCN = {
        ModuleTitle        = "任务",
        ModuleSubtitle     = "所有地下城、团队副本与 OctoWoW 任务",
        CatAll             = "全部",
        CatDungeons        = "地下城",
        CatForever         = "OctoWoW",
        CatRaids           = "团队副本",
        CatInLog           = "任务日志",
        FactionAll         = "全部",
        FactionAlliance    = "联盟",
        FactionHorde       = "部落",
        FactionBoth        = "双阵营",
        StatusAll          = "全部",
        StatusOpen         = "未完成",
        StatusCompleted    = "已完成",
        SearchPlaceholder  = "搜索任务、副本、NPC或奖励...",
        ExpandAll          = "全部展开",
        CollapseAll        = "全部折叠",
        StatsSummaryFmt    = "%d 个任务  •  已完成 %d 个",
        NoResults          = "没有符合当前筛选条件的任务。",
        SelectQuestHint    = "从列表中选择一个任务以查看详细信息。",
        BadgeInLog         = "进行中",
        BadgeReady         = "可交付",
        BadgeDone          = "已完成",
        BadgeChain         = "任务链",
        StatusCompletedTxt = "已完成",
        StatusReadyTxt     = "可交付任务",
        StatusInLogTxt     = "任务日志进行中",
        StatusChainTxt     = "前置任务链 (%d/%d 已完成)",
        StatusAvailableTxt = "可接取",
        LabelLevelFmt      = "等级 %d",
        LabelReqFmt        = "最低等级 %d",
        LabelPickup        = "任务起始",
        LabelObjective     = "任务目标",
        LabelTurnIn        = "任务交付",
        LabelPrereqChain   = "前置任务链",
        LabelRewards       = "任务奖励",
        LabelRewardChoice  = "任选其一：",
        LabelRewardFixed   = "你将获得：",
        LabelStartItem     = "任务触发物品",
        LabelNote          = "备注",
        LabelProgress      = "当前进度",
        BtnShowOnMap       = "在地图上显示",
        BtnOpenInstance    = "打开副本",
        BtnMapShort        = "地图",
        RewardTipShift     = "|cffffd100Shift-点击：|r发送到聊天栏",
        RewardTipCtrl      = "|cffffd100Ctrl-点击：|r试穿预览",
        RewardTipRight     = "|cffffd100右键点击：|r切换愿望清单",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "世界首领",
        UnknownText        = "未知",
        SecEKDungeons      = "东部王国 — 地下城",
        SecKalDungeons     = "卡利姆多 — 地下城",
        SecEKRaids         = "东部王国 — 团队副本",
        SecKalRaids        = "卡利姆多 — 团队副本",
        SecWorldBosses     = "世界首领",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100点击：|r复制 OctoWoW DB 任务链接",
        WowheadCopyHint    = "按 Ctrl+C 复制  •  Esc 关闭",
        WowheadChainTip    = "|cffffd100右键点击：|r复制 OctoWoW DB 链接",
    },
    zhTW = {
        ModuleTitle        = "任務",
        ModuleSubtitle     = "所有地城、團隊副本與 OctoWoW 任務",
        CatAll             = "全部",
        CatDungeons        = "地城",
        CatForever         = "OctoWoW",
        CatRaids           = "團隊副本",
        CatInLog           = "任務日誌",
        FactionAll         = "全部",
        FactionAlliance    = "聯盟",
        FactionHorde       = "部落",
        FactionBoth        = "雙陣營",
        StatusAll          = "全部",
        StatusOpen         = "未完成",
        StatusCompleted    = "已完成",
        SearchPlaceholder  = "搜尋任務、副本、NPC或獎勵...",
        ExpandAll          = "全部展開",
        CollapseAll        = "全部摺疊",
        StatsSummaryFmt    = "%d 個任務  •  已完成 %d 個",
        NoResults          = "沒有符合目前篩選條件的任務。",
        SelectQuestHint    = "從清單中選擇一個任務以檢視詳細資訊。",
        BadgeInLog         = "進行中",
        BadgeReady         = "可回報",
        BadgeDone          = "已完成",
        BadgeChain         = "任務鏈",
        StatusCompletedTxt = "已完成",
        StatusReadyTxt     = "可回報任務",
        StatusInLogTxt     = "任務日誌進行中",
        StatusChainTxt     = "前置任務鏈 (%d/%d 已完成)",
        StatusAvailableTxt = "可接取",
        LabelLevelFmt      = "等級 %d",
        LabelReqFmt        = "最低等級 %d",
        LabelPickup        = "任務起始",
        LabelObjective     = "任務目標",
        LabelTurnIn        = "任務回報",
        LabelPrereqChain   = "前置任務鏈",
        LabelRewards       = "任務獎勵",
        LabelRewardChoice  = "任選其一：",
        LabelRewardFixed   = "你將獲得：",
        LabelStartItem     = "任務觸發物品",
        LabelNote          = "備註",
        LabelProgress      = "目前進度",
        BtnShowOnMap       = "在地圖上顯示",
        BtnOpenInstance    = "開啟副本",
        BtnMapShort        = "地圖",
        RewardTipShift     = "|cffffd100Shift-點擊：|r傳送到聊天欄",
        RewardTipCtrl      = "|cffffd100Ctrl-點擊：|r試穿預覽",
        RewardTipRight     = "|cffffd100右鍵點擊：|r切換願望清單",
        ForeverTag         = "OctoWoW",
        WorldBossesName    = "世界首領",
        UnknownText        = "未知",
        SecEKDungeons      = "東部王國 — 地城",
        SecKalDungeons     = "卡林多 — 地城",
        SecEKRaids         = "東部王國 — 團隊副本",
        SecKalRaids        = "卡林多 — 團隊副本",
        SecWorldBosses     = "世界首領",
        WowheadBtn         = "Octo DB",
        WowheadTip         = "|cffffd100點擊：|r複製 OctoWoW DB 任務連結",
        WowheadCopyHint    = "按 Ctrl+C 複製  •  Esc 關閉",
        WowheadChainTip    = "|cffffd100右鍵點擊：|r複製 OctoWoW DB 連結",
    },
}
QUEST_BROWSER_LOCALES.enGB = QUEST_BROWSER_LOCALES.enUS
QUEST_BROWSER_LOCALES.esMX = QUEST_BROWSER_LOCALES.esES

local function GetQBText(key)
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    local tab = QUEST_BROWSER_LOCALES[loc] or QUEST_BROWSER_LOCALES.enUS
    return tab[key] or QUEST_BROWSER_LOCALES.enUS[key] or key
end

function QuestBrowser:GetLocaleTable()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    local base = QUEST_BROWSER_LOCALES.enUS
    local cur = QUEST_BROWSER_LOCALES[loc]
    if not cur or cur == base then return base end
    local merged = {}
    for k, v in pairs(base) do merged[k] = v end
    for k, v in pairs(cur) do merged[k] = v end
    return merged
end

-- =========================================================================
-- 2. Instance Metadata (Icons, Categories, Level Ordering)
-- =========================================================================
local CATEGORY_ORDER = { "all", "dungeons", "forever", "raids", "in_log" }
local CATEGORY_ICONS = {
    all      = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga",
    dungeons = "Interface\\Icons\\INV_Misc_Key_03",
    forever  = "Interface\\Icons\\INV_Misc_Gem_Sapphire_02",
    raids    = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    in_log   = "Interface\\Icons\\INV_Misc_Book_08",
}

-- Canonical metadata for all instances present in QuestData.INSTANCE_QUESTS
local SECTION_ORDER = {
    ek_dungeons  = 1,
    kal_dungeons = 2,
    ek_raids     = 3,
    kal_raids    = 4,
    world_bosses = 5,
}
local SECTION_LOCALE_KEY = {
    ek_dungeons  = "SecEKDungeons",
    kal_dungeons = "SecKalDungeons",
    ek_raids     = "SecEKRaids",
    kal_raids    = "SecKalRaids",
    world_bosses = "SecWorldBosses",
}

local INSTANCE_META = {
    -- Donjons OctoWoW (isForever = contenu propre au serveur)
    FrostmaneHollow           = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 13, maxLvl = 17, icon = "Interface\\Icons\\INV_Misc_Head_Troll_01", fallbackName = "Frostmane Hollow" },
    WindhornCanyon            = { cat = "forever", section = "kal_dungeons", isForever = true,  minLvl = 24, maxLvl = 30, icon = "Interface\\Icons\\INV_Misc_Horn_01", fallbackName = "Windhorn Canyon" },
    DragonmawRetreat          = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 26, maxLvl = 33, icon = "Interface\\Icons\\INV_Misc_Head_Orc_01", fallbackName = "Dragonmaw Retreat" },
    CrescentGrove             = { cat = "forever", section = "kal_dungeons", isForever = true,  minLvl = 32, maxLvl = 38, icon = "Interface\\Icons\\INV_Staff_30", fallbackName = "Crescent Grove" },
    StormwroughtRuins         = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 32, maxLvl = 39, icon = "Interface\\Icons\\INV_Misc_Shell_01", fallbackName = "Stormwrought Ruins" },
    GilneasCity               = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 42, maxLvl = 49, icon = "Interface\\Icons\\INV_Crown_01", fallbackName = "Gilneas City" },
    HateforgeQuarry           = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 51, maxLvl = 58, icon = "Interface\\Icons\\INV_Pick_02", fallbackName = "Hateforge Quarry" },
    KarazhanCrypt             = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 58, maxLvl = 60, icon = "Interface\\Icons\\INV_Misc_Bone_ElfSkull_01", fallbackName = "Karazhan Crypt" },
    TheBlackMorass            = { cat = "forever", section = "kal_dungeons", isForever = true,  minLvl = 60, maxLvl = 60, icon = "Interface\\Icons\\INV_Misc_PocketWatch_01", fallbackName = "The Black Morass" },
    StormwindVault            = { cat = "forever", section = "ek_dungeons", isForever = true,  minLvl = 60, maxLvl = 60, icon = "Interface\\Icons\\INV_Misc_Key_13", fallbackName = "Stormwind Vault" },

    -- Classic Dungeons
    Ragefire                  = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 13, maxLvl = 18, icon = "Interface\\Icons\\Spell_Fire_LavaSpawn",              fallbackName = "Ragefire Chasm" },
    WailingCaverns            = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 15, maxLvl = 24, icon = "Interface\\Icons\\Spell_Nature_GuardianWard",         fallbackName = "Wailing Caverns" },
    TheDeadmines              = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 17, maxLvl = 26, icon = "Interface\\Icons\\INV_Sword_24",                      fallbackName = "The Deadmines" },
    ShadowfangKeep            = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 20, maxLvl = 30, icon = "Interface\\Icons\\Spell_Shadow_ChillTouch",           fallbackName = "Shadowfang Keep" },
    BlackfathomDeeps          = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 24, maxLvl = 32, icon = "Interface\\Icons\\INV_Misc_Head_Murloc_01",           fallbackName = "Blackfathom Deeps" },
    TheStockade               = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 24, maxLvl = 32, icon = "Interface\\Icons\\INV_Misc_Bandana_03",               fallbackName = "The Stockade" },
    Gnomeregan                = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 29, maxLvl = 38, icon = "Interface\\Icons\\INV_Gizmo_02",                      fallbackName = "Gnomeregan" },
    RazorfenKraul             = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 29, maxLvl = 38, icon = "Interface\\Icons\\INV_Misc_Head_Quillboar_01",        fallbackName = "Razorfen Kraul" },
    ScarletMonasteryGraveyard = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 30, maxLvl = 38, icon = "Interface\\Icons\\Spell_Shadow_RaiseDead",            fallbackName = "SM: Graveyard" },
    ScarletMonasteryLibrary   = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 33, maxLvl = 41, icon = "Interface\\Icons\\INV_Misc_Book_09",                  fallbackName = "SM: Library" },
    ScarletMonasteryArmory    = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 36, maxLvl = 44, icon = "Interface\\Icons\\INV_Shoulder_23",                   fallbackName = "SM: Armory" },
    ScarletMonasteryCathedral = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 38, maxLvl = 45, icon = "Interface\\Icons\\Spell_Holy_Resurrection",           fallbackName = "SM: Cathedral" },
    RazorfenDowns             = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 37, maxLvl = 46, icon = "Interface\\Icons\\Spell_Shadow_AnimateDead",          fallbackName = "Razorfen Downs" },
    Uldaman                   = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 41, maxLvl = 51, icon = "Interface\\Icons\\INV_Misc_StoneTablet_05",           fallbackName = "Uldaman" },
    ["Zul'Farrak"]            = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 44, maxLvl = 54, icon = "Interface\\Icons\\INV_Sword_41",                      fallbackName = "Zul'Farrak" },
    Maraudon                  = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 46, maxLvl = 55, icon = "Interface\\Icons\\Spell_Nature_EarthBind",            fallbackName = "Maraudon" },
    ["TheTempleOfAtal'Hakkar"]= { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 50, maxLvl = 56, icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Green",        fallbackName = "Sunken Temple" },
    BlackrockDepths           = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 52, maxLvl = 60, icon = "Interface\\Icons\\INV_Hammer_05",                     fallbackName = "Blackrock Depths" },
    LowerBlackrockSpire       = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 55, maxLvl = 60, icon = "Interface\\Icons\\INV_Misc_Head_Orc_01",              fallbackName = "Lower Blackrock Spire" },
    UpperBlackrockSpire       = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 58, maxLvl = 60, icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",        fallbackName = "Upper Blackrock Spire" },
    DireMaulEast              = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 55, maxLvl = 60, icon = "Interface\\Icons\\Spell_Nature_ForceOfNature",        fallbackName = "Dire Maul East" },
    DireMaulWest              = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 57, maxLvl = 60, icon = "Interface\\Icons\\Spell_Arcane_StarFire",             fallbackName = "Dire Maul West" },
    DireMaulNorth             = { cat = "dungeons", section = "kal_dungeons", isForever = false, minLvl = 57, maxLvl = 60, icon = "Interface\\Icons\\INV_Crown_02",                      fallbackName = "Dire Maul North" },
    Scholomance               = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 58, maxLvl = 60, icon = "Interface\\Icons\\Spell_Shadow_ShadeTrueSight",       fallbackName = "Scholomance" },
    Stratholme                = { cat = "dungeons", section = "ek_dungeons",  isForever = false, minLvl = 58, maxLvl = 60, icon = "Interface\\Icons\\Spell_Shadow_DeathPact",            fallbackName = "Stratholme" },

    -- Raids & World Bosses
    LowerKarazhanHalls        = { cat = "raids", section = "ek_raids", isForever = true,  minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_Book_05", fallbackName = "Lower Karazhan Halls" },
    EmeraldSanctum            = { cat = "raids", section = "kal_raids", isForever = true,  minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_Gem_Emerald_02", fallbackName = "Emerald Sanctum" },
    TowerOfKarazhan           = { cat = "raids", section = "ek_raids", isForever = true,  minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_Orb_05", fallbackName = "Tower of Karazhan" },
    ["Zul'Gurub"]             = { cat = "raids",    section = "ek_raids",     isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_ZulGurubTrinket",              fallbackName = "Zul'Gurub" },
    TheRuinsofAhnQiraj        = { cat = "raids",    section = "kal_raids",    isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_QirajIdol_Strife",             fallbackName = "Ruins of Ahn'Qiraj" },
    MoltenCore                = { cat = "raids",    section = "ek_raids",     isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\Spell_Fire_Incinerate",            fallbackName = "Molten Core" },
    Onyxia                    = { cat = "raids",    section = "kal_raids",    isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",          fallbackName = "Onyxia's Lair" },
    BlackwingLair             = { cat = "raids",    section = "ek_raids",     isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",       fallbackName = "Blackwing Lair" },
    TheTempleofAhnQiraj       = { cat = "raids",    section = "kal_raids",    isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_AhnQirajTrinket_05",      fallbackName = "Temple of Ahn'Qiraj" },
    Naxxramas                 = { cat = "raids",    section = "ek_raids",     isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\Spell_Shadow_AbominationExplosion",fallbackName = "Naxxramas" },
    WorldBosses               = { cat = "raids",    section = "world_bosses", isForever = false, minLvl = 60, maxLvl = 60, isRaid = true, icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Blue",        fallbackName = "World Bosses" },
}

-- =========================================================================
-- 3. State & Data Helpers
-- =========================================================================
QuestBrowser.activeCategory   = "all"
QuestBrowser.factionFilter    = nil -- Initialized lazily to player's faction ("Alliance" / "Horde") or "ALL"
QuestBrowser.statusFilter     = "ALL" -- "ALL", "OPEN", "COMPLETED"
QuestBrowser.searchQuery      = ""
QuestBrowser.expandedGroups   = {}
QuestBrowser.allExpanded      = false
QuestBrowser.selectedInstance = nil
QuestBrowser.selectedQuest    = nil
QuestBrowser.expandedChainStepKey = nil
QuestBrowser.headerButtons    = {}
QuestBrowser.sectionDividers  = {}
QuestBrowser.questButtons     = {}
QuestBrowser.detailWidgets    = {}

local function GetDefaultFactionFilter()
    local pf = UnitFactionGroup and UnitFactionGroup("player")
    if pf == "Alliance" or pf == "Horde" then
        return pf
    end
    return "ALL"
end

function QuestBrowser:GetCategoryLabel(catId)
    if catId == "all"      then return GetQBText("CatAll") end
    if catId == "dungeons" then return GetQBText("CatDungeons") end
    if catId == "forever"  then return GetQBText("CatForever") end
    if catId == "raids"    then return GetQBText("CatRaids") end
    if catId == "in_log"   then return GetQBText("CatInLog") end
    return GetQBText("CatAll")
end

function QuestBrowser:GetLocalizedInstanceName(instKey)
    if not instKey then return "" end
    local AtlasLoot = _G.AtlasLootJournal
    if AtlasLoot and AtlasLoot.ItemDB then
        local modData = AtlasLoot.ItemDB:Get("AtlasLootJournal_DungeonsAndRaids")
        if modData and modData[instKey] then
            local entry = modData[instKey]
            local name = (entry.GetName and entry:GetName()) or entry.name
            if type(name) == "string" and name ~= "" then
                return name
            end
        end
    end
    if Prettier.LevelZones and Prettier.LevelZones.GetLocalizedNameByAtlasKey then
        local lzName = Prettier.LevelZones:GetLocalizedNameByAtlasKey(instKey)
        if lzName and lzName ~= "" then return lzName end
    end
    if instKey == "WorldBosses" then
        return GetQBText("WorldBossesName")
    end
    local meta = INSTANCE_META[instKey]
    return (meta and meta.fallbackName) or instKey
end

local function GetInstanceMeta(instKey)
    local meta = INSTANCE_META[instKey]
    if meta then return meta end
    return {
        cat = "dungeons",
        isForever = false,
        minLvl = 60,
        maxLvl = 60,
        icon = "Interface\\Icons\\INV_Misc_Note_01",
        fallbackName = instKey,
    }
end

local function QuestMatchesFaction(quest, filter)
    if not filter or filter == "ALL" then return true end
    local qf = quest.faction
    if not qf or qf == "" or qf == "Both" or qf == "Neutral" then return true end
    return qf == filter
end

local function QuestMatchesStatus(status, filter)
    if not filter or filter == "ALL" then return true end
    if filter == "COMPLETED" then
        return status.state == "COMPLETED"
    elseif filter == "OPEN" then
        return status.state ~= "COMPLETED"
    end
    return true
end

local function QuestMatchesSearch(quest, instName, queryLower)
    if not queryLower or queryLower == "" then return true end
    local QuestData = Prettier.QuestData
    if tostring(quest.id or ""):find(queryLower, 1, true) then return true end
    if instName and instName:lower():find(queryLower, 1, true) then return true end

    local qName = (QuestData and QuestData:GetQuestField(quest.id, "name", quest.name)) or quest.name or ""
    if qName:lower():find(queryLower, 1, true) then return true end
    if quest.name and quest.name:lower():find(queryLower, 1, true) then return true end

    local qPickup = (QuestData and QuestData:GetQuestField(quest.id, "pickup", quest.pickup)) or quest.pickup or ""
    if qPickup:lower():find(queryLower, 1, true) then return true end

    local qTurnin = (QuestData and QuestData:GetQuestField(quest.id, "turnin", quest.turnin)) or quest.turnin or ""
    if qTurnin:lower():find(queryLower, 1, true) then return true end

    local qObj = (QuestData and QuestData:GetQuestField(quest.id, "objective", quest.objective)) or quest.objective or ""
    if qObj:lower():find(queryLower, 1, true) then return true end

    if quest.rewardItems then
        for _, r in ipairs(quest.rewardItems) do
            local rID = type(r) == "table" and tonumber(r[1] or r.id) or tonumber(r)
            local rName = type(r) == "table" and (r[2] or r.name) or nil
            if rName and rName:lower():find(queryLower, 1, true) then return true end
            if rID and fnGetItemInfo then
                local liveName = fnGetItemInfo(rID)
                if liveName and liveName:lower():find(queryLower, 1, true) then return true end
            end
        end
    end

    return false
end

function QuestBrowser:BuildFilteredGroups()
    local QuestData = Prettier.QuestData
    if not QuestData or not QuestData.INSTANCE_QUESTS then
        return {}, 0, 0
    end

    if not self.factionFilter then
        self.factionFilter = GetDefaultFactionFilter()
    end

    local cat = self.activeCategory or "all"
    local facFilter = self.factionFilter
    local statFilter = self.statusFilter or "ALL"
    local qLower = (self.searchQuery and self.searchQuery ~= "") and self.searchQuery:lower() or nil

    local groups = {}
    local totalVisible = 0
    local totalCompleted = 0

    for instKey, quests in pairs(QuestData.INSTANCE_QUESTS) do
        if type(quests) == "table" and #quests > 0 then
            local meta = GetInstanceMeta(instKey)
            local catMatch = false
            if cat == "all" or cat == "in_log" then
                catMatch = true
            elseif cat == "dungeons" then
                catMatch = (meta.cat == "dungeons")
            elseif cat == "forever" then
                catMatch = (meta.isForever == true)
            elseif cat == "raids" then
                catMatch = (meta.cat == "raids" or meta.isRaid == true)
            end

            if catMatch then
                local instName = self:GetLocalizedInstanceName(instKey)
                local filteredQuests = {}
                local doneCount = 0
                local inLogCount = 0
                local earnedXP = 0
                local totalXP = 0

                for _, q in ipairs(quests) do
                    if QuestMatchesFaction(q, facFilter) then
                        local status = QuestData:GetQuestStatus(q)
                        local isInLog = (status.state == "IN_LOG" or status.state == "READY")
                        local passInLog = (cat ~= "in_log") or isInLog

                        if passInLog and QuestMatchesStatus(status, statFilter) and QuestMatchesSearch(q, instName, qLower) then
                            filteredQuests[#filteredQuests + 1] = {
                                quest = q,
                                status = status,
                                instKey = instKey,
                                instName = instName,
                            }
                            local qxp = tonumber(q.xp) or 0
                            totalXP = totalXP + qxp
                            if status.state == "COMPLETED" then
                                doneCount = doneCount + 1
                                earnedXP = earnedXP + qxp
                            end
                            if isInLog then
                                inLogCount = inLogCount + 1
                            end
                        end
                    end
                end

                if #filteredQuests > 0 then
                    table.sort(filteredQuests, function(a, b)
                        local la = tonumber(a.quest.level) or 60
                        local lb = tonumber(b.quest.level) or 60
                        if la ~= lb then return la < lb end
                        local na = QuestData:GetQuestField(a.quest.id, "name", a.quest.name) or ""
                        local nb = QuestData:GetQuestField(b.quest.id, "name", b.quest.name) or ""
                        return na < nb
                    end)

                    groups[#groups + 1] = {
                        instKey = instKey,
                        instName = instName,
                        meta = meta,
                        quests = filteredQuests,
                        doneCount = doneCount,
                        totalCount = #filteredQuests,
                        inLogCount = inLogCount,
                        earnedXP = earnedXP,
                        totalXP = totalXP,
                    }
                    totalVisible = totalVisible + #filteredQuests
                    totalCompleted = totalCompleted + doneCount
                end
            end
        end
    end

    table.sort(groups, function(a, b)
        local sa = SECTION_ORDER[a.meta.section or "ek_dungeons"] or 99
        local sb = SECTION_ORDER[b.meta.section or "ek_dungeons"] or 99
        if sa ~= sb then return sa < sb end
        local la = a.meta.minLvl or 60
        local lb = b.meta.minLvl or 60
        if la ~= lb then return la < lb end
        return a.instName < b.instName
    end)

    return groups, totalVisible, totalCompleted
end

-- =========================================================================
-- 4. Styling Helpers
-- =========================================================================
local function SetUnderlyingRightPanelsHidden(isHidden)
    if Prettier.SyncRightSidebarVisibility then
        Prettier:SyncRightSidebarVisibility(isHidden)
        return
    end
end

local function StyleTabButtonState(btn, isActive)
    if not btn or not Colors then return end
    btn.isActive = isActive
    if isActive then
        Utils.SetBackgroundColor(btn, Colors.ElementActive)
        Utils.SetBorderColor(btn, Colors.AccentGold)
        if btn.label then
            btn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        end
    else
        Utils.SetBackgroundColor(btn, Colors.Element)
        Utils.SetBorderColor(btn, Colors.Border)
        if btn.label then
            btn.label:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
        end
    end
end

local function StyleFilterPillState(btn, isActive, accentColor)
    if not btn or not Colors then return end
    btn.isActive = isActive
    local ac = accentColor or Colors.AccentGold
    if isActive then
        Utils.SetBackgroundColor(btn, Colors.ElementActive)
        Utils.SetBorderColor(btn, ac)
        if btn.label then
            btn.label:SetTextColor(ac[1], ac[2], ac[3], 1.0)
        end
    else
        Utils.SetBackgroundColor(btn, Colors.Element)
        Utils.SetBorderColor(btn, Colors.Border)
        if btn.label then
            btn.label:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
        end
    end
end

local function LayoutCenteredIconButton(btn, iconPath, textStr, iconSize)
    iconSize = iconSize or 13
    if not btn.icon then
        btn.icon = btn:CreateTexture(nil, "ARTWORK")
        btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    if not btn.label then
        btn.label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        SafeSetFont(btn.label, 10, "")
    end

    btn.icon:SetSize(iconSize, iconSize)
    btn.icon:SetTexture(iconPath)
    btn.label:SetText(textStr or "")

    local textW = (btn.label.GetUnboundedStringWidth and btn.label:GetUnboundedStringWidth()) or btn.label:GetStringWidth() or 30
    local gap = 4
    local totalW = iconSize + gap + textW
    local startX = -math.floor(totalW / 2)

    btn.icon:ClearAllPoints()
    btn.icon:SetPoint("LEFT", btn, "CENTER", startX, 0)
    btn.label:ClearAllPoints()
    btn.label:SetPoint("LEFT", btn.icon, "RIGHT", gap, 0)
end

-- Lien vers la fiche de la quête dans la base de données OctoWoW
function QuestBrowser:GetWowheadQuestURL(questID)
    local id = tonumber(questID)
    if not id or id <= 0 then return nil end
    return string.format("https://octowow.st/db/?quest=%d", id)
end

function QuestBrowser:ShowWowheadLinkDialog(questID, questTitle)
    local url = self:GetWowheadQuestURL(questID)
    if not url then return end
    if not EnsureThemeRefs() then return end

    if not self.wowheadDialog then
        local dlg = CreateFrame("Frame", "AtlasLootJournal_Prettier_WowheadLinkDialog", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        dlg:SetSize(410, 96)
        dlg:SetPoint("CENTER", UIParent, "CENTER", 0, 80)
        dlg:SetFrameStrata("FULLSCREEN_DIALOG")
        dlg:SetFrameLevel(300)
        dlg:EnableMouse(true)
        dlg:SetMovable(true)
        dlg:RegisterForDrag("LeftButton")
        dlg:SetScript("OnDragStart", dlg.StartMoving)
        dlg:SetScript("OnDragStop", dlg.StopMovingOrSizing)
        Utils.SetBackdrop(dlg, Media.Backdrops.Popup or Media.Backdrops.Row, Colors.Background, Colors.AccentGold)
        dlg:Hide()

        local closeBtn = CreateFrame("Button", nil, dlg, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        closeBtn:SetSize(20, 20)
        closeBtn:SetPoint("TOPRIGHT", dlg, "TOPRIGHT", -8, -8)
        Utils.SetBackdrop(closeBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        local cLbl = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        cLbl:SetPoint("CENTER")
        cLbl:SetText("|cffffcc66×|r")
        closeBtn:SetScript("OnClick", function() dlg:Hide() end)

        local titleFS = dlg:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        titleFS:SetPoint("TOPLEFT", dlg, "TOPLEFT", 12, -11)
        titleFS:SetPoint("RIGHT", closeBtn, "LEFT", -8, 0)
        titleFS:SetJustifyH("LEFT")
        titleFS:SetWordWrap(false)
        SafeSetFont(titleFS, 11, "")
        titleFS:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        dlg.Title = titleFS

        local ebWrap = CreateFrame("Frame", nil, dlg, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        ebWrap:SetPoint("TOPLEFT", dlg, "TOPLEFT", 12, -34)
        ebWrap:SetPoint("TOPRIGHT", dlg, "TOPRIGHT", -12, -34)
        ebWrap:SetHeight(26)
        Utils.SetBackdrop(ebWrap, Media.Backdrops.Small, Colors.SurfaceDark, Colors.AccentGold)

        local eb = CreateFrame("EditBox", nil, ebWrap)
        eb:SetPoint("TOPLEFT", ebWrap, "TOPLEFT", 8, -2)
        eb:SetPoint("BOTTOMRIGHT", ebWrap, "BOTTOMRIGHT", -8, 2)
        eb:SetAutoFocus(true)
        eb:SetFontObject(GameFontHighlightSmall)
        SafeSetFont(eb, 11, "")
        eb:SetTextColor(1, 1, 1, 1)
        eb:SetScript("OnEscapePressed", function() dlg:Hide() end)
        eb:SetScript("OnEnterPressed", function() dlg:Hide() end)
        eb:SetScript("OnTextChanged", function(selfBox)
            if dlg.expectedURL and selfBox:GetText() ~= dlg.expectedURL then
                selfBox:SetText(dlg.expectedURL)
                selfBox:HighlightText()
            end
        end)
        dlg.EditBox = eb

        local hintFS = dlg:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        hintFS:SetPoint("BOTTOMLEFT", dlg, "BOTTOMLEFT", 12, 10)
        hintFS:SetPoint("BOTTOMRIGHT", dlg, "BOTTOMRIGHT", -12, 10)
        hintFS:SetJustifyH("CENTER")
        SafeSetFont(hintFS, 10, "")
        dlg.Hint = hintFS

        self.wowheadDialog = dlg
    end

    local dlg = self.wowheadDialog
    dlg.expectedURL = url
    local displayTitle = (questTitle and questTitle ~= "")
        and string.format("OctoWoW DB — %s (#%d)", questTitle, tonumber(questID))
        or string.format("OctoWoW DB — Quest #%d", tonumber(questID))
    dlg.Title:SetText(displayTitle)
    dlg.Hint:SetText(GetQBText("WowheadCopyHint"))
    dlg:Show()
    dlg.EditBox:SetText(url)
    dlg.EditBox:SetFocus()
    dlg.EditBox:HighlightText()
end

-- =========================================================================
-- 5. Jump to Dungeon / Raid Instance
-- =========================================================================
function QuestBrowser:OpenInstanceInJournal(instKey)
    if not instKey then return end
    local AtlasLoot = _G.AtlasLootJournal
    local mainFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame
    if not mainFrame then return end

    if self:IsShown() and Prettier.PushNavHistory then
        Prettier:PushNavHistory({
            module = "QuestBrowser",
            label = GetQBText("ModuleTitle"),
            subLabel = self:GetLocalizedInstanceName(instKey),
            category = self.activeCategory or "all",
            selectedInstance = self.selectedInstance,
            selectedQuest = self.selectedQuest,
            searchText = self.searchQuery or "",
        })
    end

    PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    self:Hide()

    if AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.selected then
        AtlasLoot.db.GUI.selected[1] = "AtlasLootJournal_DungeonsAndRaids"
        AtlasLoot.db.GUI.selected[2] = instKey
        AtlasLoot.db.GUI.selected[3] = 1
    end

    if mainFrame.moduleSelect then
        mainFrame.moduleSelect:SetSelected("AtlasLootJournal_DungeonsAndRaids")
    end
    if mainFrame.subCatSelect then
        mainFrame.subCatSelect:SetSelected(instKey)
    end
end

-- =========================================================================
-- 6. UI Creation (Left Accordion Panel + Right Detail Panel)
-- =========================================================================
function QuestBrowser:Create()
    if not EnsureThemeRefs() then return nil end
    if self.leftMainPanel and self.rightDetailPanel then
        return self.leftMainPanel
    end

    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame or not AtlasLoot.GUI.frame.contentFrame then
        return nil
    end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    -- ---------------------------------------------------------------------
    -- A. Left Main Panel (Inside contentFrame)
    -- ---------------------------------------------------------------------
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_QuestBrowserBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    leftPanel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    leftPanel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    leftPanel:SetFrameLevel(contentFrame:GetFrameLevel() + 22)
    leftPanel:EnableMouse(true)
    leftPanel:Hide()
    Utils.SetBackdrop(leftPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.leftMainPanel = leftPanel

    local topBox = CreateFrame("Frame", nil, leftPanel)
    topBox:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 10, -8)
    topBox:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -10, -8)
    topBox:SetHeight(82)
    self.topBox = topBox

    -- Row 1: 5 Category Tabs
    leftPanel.catTabs = {}
    local numCats = #CATEGORY_ORDER
    local tabGap = 5
    local totalTabW = 516
    local tabW = math.floor((totalTabW - (numCats - 1) * tabGap) / numCats)

    for idx, catId in ipairs(CATEGORY_ORDER) do
        local tab = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        tab:SetSize(tabW, 22)
        tab:SetPoint("TOPLEFT", topBox, "TOPLEFT", (idx - 1) * (tabW + tabGap), 0)
        tab.catId = catId
        Utils.SetBackdrop(tab, Media.Backdrops.Small, Colors.Element, Colors.Border)

        LayoutCenteredIconButton(tab, CATEGORY_ICONS[catId] or CATEGORY_ICONS.all, self:GetCategoryLabel(catId), 13)
        StyleTabButtonState(tab, self.activeCategory == catId)

        tab:SetScript("OnEnter", function(selfBtn)
            if not selfBtn.isActive then
                Utils.SetBorderColor(selfBtn, Colors.BorderLight)
                Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                if selfBtn.label then
                    selfBtn.label:SetTextColor(Colors.TextPrimary[1], Colors.TextPrimary[2], Colors.TextPrimary[3], 1.0)
                end
            end
        end)
        tab:SetScript("OnLeave", function(selfBtn)
            if not selfBtn.isActive then
                StyleTabButtonState(selfBtn, false)
            end
        end)
        tab:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB or 841)
            QuestBrowser:SelectCategory(selfBtn.catId)
        end)
        leftPanel.catTabs[idx] = tab
    end

    -- Row 2: Faction Pills (left) + Status Pills (center) + Stats Counter (right)
    local row2Y = -28
    leftPanel.factionBtns = {}
    local facDefs = {
        { id = "ALL",      labelKey = "FactionAll",      color = Colors.AccentGold },
        { id = "Alliance", labelKey = "FactionAlliance", color = { 0.35, 0.65, 1.0, 1.0 } },
        { id = "Horde",    labelKey = "FactionHorde",    color = { 0.95, 0.35, 0.35, 1.0 } },
    }
    local curX = 0
    for idx, fDef in ipairs(facDefs) do
        local btn = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(idx == 1 and 44 or 60, 20)
        btn:SetPoint("TOPLEFT", topBox, "TOPLEFT", curX, row2Y)
        btn.filterId = fDef.id
        btn.labelKey = fDef.labelKey
        btn.accentColor = fDef.color
        Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        local lbl = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lbl:SetPoint("CENTER")
        SafeSetFont(lbl, 10, "")
        lbl:SetText(GetQBText(fDef.labelKey))
        btn.label = lbl

        btn:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            QuestBrowser.factionFilter = selfBtn.filterId
            QuestBrowser:UpdateFilterPillsVisuals()
            QuestBrowser:RefreshList()
        end)
        leftPanel.factionBtns[idx] = btn
        curX = curX + btn:GetWidth() + 4
    end

    -- Separator gap
    curX = curX + 8
    leftPanel.statusBtns = {}
    local statDefs = {
        { id = "ALL",       labelKey = "StatusAll",       color = Colors.AccentGold },
        { id = "OPEN",      labelKey = "StatusOpen",      color = { 0.35, 0.85, 1.0, 1.0 } },
        { id = "COMPLETED", labelKey = "StatusCompleted", color = { 0.30, 0.88, 0.45, 1.0 } },
    }
    for idx, sDef in ipairs(statDefs) do
        local btn = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(idx == 1 and 44 or 54, 20)
        btn:SetPoint("TOPLEFT", topBox, "TOPLEFT", curX, row2Y)
        btn.filterId = sDef.id
        btn.labelKey = sDef.labelKey
        btn.accentColor = sDef.color
        Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)

        local lbl = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lbl:SetPoint("CENTER")
        SafeSetFont(lbl, 10, "")
        lbl:SetText(GetQBText(sDef.labelKey))
        btn.label = lbl

        btn:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            QuestBrowser.statusFilter = selfBtn.filterId
            QuestBrowser:UpdateFilterPillsVisuals()
            QuestBrowser:RefreshList()
        end)
        leftPanel.statusBtns[idx] = btn
        curX = curX + btn:GetWidth() + 4
    end

    -- Stats summary right-aligned on Row 2
    local statsText = topBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statsText:SetPoint("TOPRIGHT", topBox, "TOPRIGHT", -2, row2Y - 4)
    SafeSetFont(statsText, 10, "")
    statsText:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
    leftPanel.statsText = statsText

    -- Row 3: Search Box + Expand/Collapse All button
    local row3Y = -54
    local expandBtn = CreateFrame("Button", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    expandBtn:SetSize(82, 22)
    expandBtn:SetPoint("TOPRIGHT", topBox, "TOPRIGHT", 0, row3Y)
    Utils.SetBackdrop(expandBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local expLbl = expandBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    expLbl:SetPoint("CENTER")
    SafeSetFont(expLbl, 10, "")
    expLbl:SetText(GetQBText("ExpandAll"))
    expandBtn.label = expLbl
    expandBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
    end)
    expandBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.Border)
        Utils.SetBackgroundColor(selfBtn, Colors.Element)
    end)
    expandBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        QuestBrowser:ToggleExpandAll()
    end)
    leftPanel.expandBtn = expandBtn

    local searchWrap = CreateFrame("Frame", nil, topBox, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchWrap:SetPoint("TOPLEFT", topBox, "TOPLEFT", 0, row3Y)
    searchWrap:SetPoint("TOPRIGHT", expandBtn, "TOPLEFT", -6, 0)
    searchWrap:SetHeight(22)
    Utils.SetBackdrop(searchWrap, Media.Backdrops.Small, Colors.Surface, Colors.Border)
    leftPanel.searchWrap = searchWrap

    local searchIcon = searchWrap:CreateTexture(nil, "ARTWORK")
    searchIcon:SetSize(12, 12)
    searchIcon:SetPoint("LEFT", searchWrap, "LEFT", 7, 0)
    searchIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    searchIcon:SetVertexColor(0.75, 0.75, 0.78, 0.9)

    local clearBtn = CreateFrame("Button", nil, searchWrap)
    clearBtn:SetSize(16, 16)
    clearBtn:SetPoint("RIGHT", searchWrap, "RIGHT", -4, 0)
    local clearTex = clearBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    clearTex:SetPoint("CENTER")
    clearTex:SetText("|cffaaaaaa×|r")
    clearBtn:Hide()

    local searchBox = CreateFrame("EditBox", nil, searchWrap)
    searchBox:SetPoint("LEFT", searchIcon, "RIGHT", 6, 0)
    searchBox:SetPoint("RIGHT", clearBtn, "LEFT", -4, 0)
    searchBox:SetHeight(20)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject(GameFontHighlightSmall)
    SafeSetFont(searchBox, 11, "")
    searchBox:SetTextColor(1, 1, 1, 1)
    leftPanel.searchBox = searchBox

    local placeholder = searchBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    placeholder:SetPoint("LEFT", searchBox, "LEFT", 1, 0)
    SafeSetFont(placeholder, 10, "")
    placeholder:SetText(GetQBText("SearchPlaceholder"))
    leftPanel.searchPlaceholder = placeholder

    searchBox:SetScript("OnTextChanged", function(selfBox)
        local txt = selfBox:GetText() or ""
        if txt == "" then
            placeholder:Show()
            clearBtn:Hide()
        else
            placeholder:Hide()
            clearBtn:Show()
        end
        QuestBrowser.searchQuery = txt
        QuestBrowser:RefreshList()
    end)
    searchBox:SetScript("OnEscapePressed", function(selfBox)
        selfBox:ClearFocus()
    end)
    searchBox:SetScript("OnEnterPressed", function(selfBox)
        selfBox:ClearFocus()
    end)
    clearBtn:SetScript("OnClick", function()
        searchBox:SetText("")
        searchBox:ClearFocus()
    end)

    -- Divider line below topBox
    local topDivider = leftPanel:CreateTexture(nil, "ARTWORK")
    topDivider:SetHeight(1)
    topDivider:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 10, -93)
    topDivider:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -10, -93)
    topDivider:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.7)
    leftPanel.topDivider = topDivider

    -- ScrollFrame for Accordion List
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_QuestBrowserScroll", leftPanel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 10, -98)
    scrollFrame:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -10, 8)
    leftPanel.ScrollFrame = scrollFrame
    self.scrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G[scrollFrame:GetName() .. "ScrollBar"]
    if sb then
        scrollFrame.ScrollBar = sb
        sb.__prettierCustomAnchors = true
        sb:ClearAllPoints()
        sb:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", 0, 0)
        sb:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", 0, 0)
        sb:SetWidth(6)
        Utils.SkinScrollBar(sb)
    end

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(492, 400)
    scrollFrame:SetScrollChild(scrollChild)
    leftPanel.ScrollChild = scrollChild
    self.scrollChild = scrollChild

    local emptyText = scrollFrame:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    emptyText:SetPoint("CENTER", scrollFrame, "CENTER", 0, 10)
    emptyText:SetText(GetQBText("NoResults"))
    emptyText:Hide()
    leftPanel.EmptyText = emptyText

    -- ---------------------------------------------------------------------
    -- B. Right Detail Panel (Covers Right Sidebar, 320px wide)
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_QuestBrowserDetailPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPanel:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -22, -82)
    rightPanel:SetPoint("BOTTOM", contentFrame, "BOTTOM", 0, 0)
    rightPanel:SetWidth(320)
    rightPanel:SetFrameLevel(mainFrame:GetFrameLevel() + 25)
    rightPanel:EnableMouse(true)
    rightPanel:Hide()
    Utils.SetBackdrop(rightPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.rightDetailPanel = rightPanel

    -- Right Header Card
    local headerCard = CreateFrame("Frame", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerCard:SetPoint("TOPLEFT", rightPanel, "TOPLEFT", 8, -8)
    headerCard:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", -8, -8)
    headerCard:SetHeight(56)
    Utils.SetBackdrop(headerCard, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
    rightPanel.HeaderCard = headerCard

    local hIcon = headerCard:CreateTexture(nil, "ARTWORK")
    hIcon:SetSize(26, 26)
    hIcon:SetPoint("LEFT", headerCard, "LEFT", 10, 0)
    hIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
    headerCard.Icon = hIcon

    local hTitle = headerCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    hTitle:SetPoint("TOPLEFT", hIcon, "TOPRIGHT", 9, 4)
    hTitle:SetPoint("RIGHT", headerCard, "RIGHT", -68, 0)
    hTitle:SetJustifyH("LEFT")
    hTitle:SetWordWrap(false)
    SafeSetFont(hTitle, 12, "")
    headerCard.Title = hTitle

    local hWowheadBtn = CreateFrame("Button", nil, headerCard, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    hWowheadBtn:SetSize(58, 18)
    hWowheadBtn:SetPoint("TOPRIGHT", headerCard, "TOPRIGHT", -7, -6)
    Utils.SetBackdrop(hWowheadBtn, Media.Backdrops.Small, { 0.16, 0.10, 0.06, 0.94 }, { 0.68, 0.48, 0.22, 0.90 })
    local hwLbl = hWowheadBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hwLbl:SetPoint("CENTER")
    SafeSetFont(hwLbl, 9, "")
    hwLbl:SetTextColor(1.0, 0.82, 0.35, 1.0)
    hwLbl:SetText(GetQBText("WowheadBtn"))
    hWowheadBtn.label = hwLbl
    hWowheadBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
        Utils.SetBackgroundColor(selfBtn, { 0.24, 0.15, 0.08, 1.0 })
        local q = QuestBrowser.selectedQuest
        if q and q.id and tonumber(q.id) and tonumber(q.id) > 0 then
            GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
            GameTooltip:SetText(GetQBText("WowheadBtn") .. " (#" .. tostring(q.id) .. ")", 1, 0.82, 0)
            GameTooltip:AddLine(QuestBrowser:GetWowheadQuestURL(q.id) or "", 0.45, 0.85, 1.0)
            GameTooltip:AddLine(GetQBText("WowheadTip"), 0.85, 0.85, 0.85)
            GameTooltip:Show()
        end
    end)
    hWowheadBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBorderColor(selfBtn, { 0.68, 0.48, 0.22, 0.90 })
        Utils.SetBackgroundColor(selfBtn, { 0.16, 0.10, 0.06, 0.94 })
        GameTooltip:Hide()
    end)
    hWowheadBtn:SetScript("OnClick", function()
        local q = QuestBrowser.selectedQuest
        if q and q.id and tonumber(q.id) and tonumber(q.id) > 0 then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local qTitle = (Prettier.QuestData and Prettier.QuestData:GetQuestField(q.id, "name", q.name)) or q.name
            QuestBrowser:ShowWowheadLinkDialog(q.id, qTitle)
        end
    end)
    headerCard.WowheadBtn = hWowheadBtn

    local hSub = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hSub:SetPoint("TOPLEFT", hTitle, "BOTTOMLEFT", 0, -3)
    hSub:SetPoint("RIGHT", headerCard, "RIGHT", -10, 0)
    hSub:SetJustifyH("LEFT")
    hSub:SetWordWrap(false)
    SafeSetFont(hSub, 10, "")
    hSub:SetTextColor(Colors.TextSecondary[1], Colors.TextSecondary[2], Colors.TextSecondary[3], 1.0)
    headerCard.SubTitle = hSub

    local hInst = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hInst:SetPoint("TOPLEFT", hSub, "BOTTOMLEFT", 0, -2)
    hInst:SetPoint("RIGHT", headerCard, "RIGHT", -10, 0)
    hInst:SetJustifyH("LEFT")
    hInst:SetWordWrap(false)
    SafeSetFont(hInst, 10, "")
    hInst:SetTextColor(0.45, 0.85, 1.0, 1.0)
    headerCard.InstLabel = hInst

    -- Bottom Footer Action Bar on Right Panel
    local footerBar = CreateFrame("Frame", nil, rightPanel)
    footerBar:SetPoint("BOTTOMLEFT", rightPanel, "BOTTOMLEFT", 8, 8)
    footerBar:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -8, 8)
    footerBar:SetHeight(28)
    rightPanel.FooterBar = footerBar

    local btnOpenInst = CreateFrame("Button", nil, footerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btnOpenInst:SetPoint("TOPLEFT", footerBar, "TOPLEFT", 0, 0)
    btnOpenInst:SetPoint("BOTTOMLEFT", footerBar, "BOTTOMLEFT", 0, 0)
    btnOpenInst:SetWidth(148)
    Utils.SetBackdrop(btnOpenInst, Media.Backdrops.Small, Colors.Element, Colors.Border)
    LayoutCenteredIconButton(btnOpenInst, "Interface\\Icons\\INV_Misc_Key_03", GetQBText("BtnOpenInstance"), 14)
    btnOpenInst:SetScript("OnEnter", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
        Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
    end)
    btnOpenInst:SetScript("OnLeave", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.Border)
        Utils.SetBackgroundColor(selfBtn, Colors.Element)
    end)
    btnOpenInst:SetScript("OnClick", function()
        if QuestBrowser.selectedInstance then
            QuestBrowser:OpenInstanceInJournal(QuestBrowser.selectedInstance)
        end
    end)
    rightPanel.BtnOpenInst = btnOpenInst

    local btnShowMap = CreateFrame("Button", nil, footerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btnShowMap:SetPoint("TOPRIGHT", footerBar, "TOPRIGHT", 0, 0)
    btnShowMap:SetPoint("BOTTOMRIGHT", footerBar, "BOTTOMRIGHT", 0, 0)
    btnShowMap:SetWidth(148)
    Utils.SetBackdrop(btnShowMap, Media.Backdrops.Small, Colors.Element, Colors.Border)
    LayoutCenteredIconButton(btnShowMap, "Interface\\Icons\\INV_Misc_Map02", GetQBText("BtnShowOnMap"), 14)
    btnShowMap:SetScript("OnEnter", function(selfBtn)
        if selfBtn.mapLoc then
            Utils.SetBorderColor(selfBtn, Colors.AccentGold)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        end
    end)
    btnShowMap:SetScript("OnLeave", function(selfBtn)
        Utils.SetBorderColor(selfBtn, Colors.Border)
        Utils.SetBackgroundColor(selfBtn, Colors.Element)
    end)
    btnShowMap:SetScript("OnClick", function(selfBtn)
        if selfBtn.mapLoc and Prettier.QuestFrame and Prettier.QuestFrame.ShowLocationOnWorldMap then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            Prettier.QuestFrame:ShowLocationOnWorldMap(selfBtn.mapLoc, selfBtn.mapQuestTitle, selfBtn.mapTurnInText, selfBtn.isTurnInPin)
        end
    end)
    rightPanel.BtnShowMap = btnShowMap

    -- Scrollable Detail Content Area
    local detailScroll = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_QuestBrowserDetailScroll", rightPanel, "UIPanelScrollFrameTemplate")
    detailScroll:SetPoint("TOPLEFT", headerCard, "BOTTOMLEFT", 0, -8)
    detailScroll:SetPoint("BOTTOMRIGHT", footerBar, "TOPRIGHT", 0, 8)
    rightPanel.DetailScroll = detailScroll

    local dsb = detailScroll.ScrollBar or _G[detailScroll:GetName() .. "ScrollBar"]
    if dsb then
        detailScroll.ScrollBar = dsb
        dsb.__prettierCustomAnchors = true
        dsb:ClearAllPoints()
        dsb:SetPoint("TOPRIGHT", detailScroll, "TOPRIGHT", 0, 0)
        dsb:SetPoint("BOTTOMRIGHT", detailScroll, "BOTTOMRIGHT", 0, 0)
        dsb:SetWidth(6)
        Utils.SkinScrollBar(dsb)
    end

    local detailChild = CreateFrame("Frame", nil, detailScroll)
    detailChild:SetSize(296, 360)
    detailScroll:SetScrollChild(detailChild)
    rightPanel.DetailChild = detailChild

    local detailEmpty = detailScroll:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    detailEmpty:SetPoint("CENTER", detailScroll, "CENTER", 0, 0)
    detailEmpty:SetWidth(260)
    detailEmpty:SetText(GetQBText("SelectQuestHint"))
    detailEmpty:Hide()
    rightPanel.DetailEmpty = detailEmpty

    return leftPanel
end

-- =========================================================================
-- 7. Accordion Row Pools & List Refresh
-- =========================================================================
local MQL_ROW_BG          = { 0.17, 0.11, 0.06, 0.95 }
local MQL_ROW_BG_HOVER    = { 0.24, 0.16, 0.09, 0.98 }
local MQL_ROW_BORDER      = { 0.42, 0.30, 0.17, 0.90 }
local MQL_ROW_BORDER_HOV  = { 0.78, 0.60, 0.28, 1.00 }
local MQL_DIVIDER_LINE    = { 0.50, 0.38, 0.22, 0.72 }

local function AcquireSectionDivider(self, idx)
    local div = self.sectionDividers[idx]
    if div then return div end

    div = CreateFrame("Frame", nil, self.scrollChild)
    div:SetHeight(24)

    local label = div:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("CENTER", div, "CENTER", 0, 0)
    SafeSetFont(label, 11, "")
    label:SetTextColor(0.86, 0.74, 0.52, 0.95)
    label:SetShadowOffset(1, -1)
    label:SetShadowColor(0, 0, 0, 0.85)
    div.label = label

    local leftLine = div:CreateTexture(nil, "ARTWORK")
    leftLine:SetHeight(1)
    leftLine:SetPoint("LEFT", div, "LEFT", 6, 0)
    leftLine:SetPoint("RIGHT", label, "LEFT", -12, 0)
    leftLine:SetColorTexture(MQL_DIVIDER_LINE[1], MQL_DIVIDER_LINE[2], MQL_DIVIDER_LINE[3], MQL_DIVIDER_LINE[4])
    div.leftLine = leftLine

    local rightLine = div:CreateTexture(nil, "ARTWORK")
    rightLine:SetHeight(1)
    rightLine:SetPoint("LEFT", label, "RIGHT", 12, 0)
    rightLine:SetPoint("RIGHT", div, "RIGHT", -6, 0)
    rightLine:SetColorTexture(MQL_DIVIDER_LINE[1], MQL_DIVIDER_LINE[2], MQL_DIVIDER_LINE[3], MQL_DIVIDER_LINE[4])
    div.rightLine = rightLine

    self.sectionDividers[idx] = div
    return div
end

local function AcquireHeaderButton(self, idx)
    local btn = self.headerButtons[idx]
    if btn then return btn end

    btn = CreateFrame("Button", nil, self.scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetHeight(28)
    Utils.SetBackdrop(btn, Media.Backdrops.Row, MQL_ROW_BG, MQL_ROW_BORDER)

    -- Subtle inner warm top sheen like Master Questlog
    local topSheen = btn:CreateTexture(nil, "BORDER")
    topSheen:SetHeight(1)
    topSheen:SetPoint("TOPLEFT", btn, "TOPLEFT", 2, -2)
    topSheen:SetPoint("TOPRIGHT", btn, "TOPRIGHT", -2, -2)
    topSheen:SetColorTexture(0.65, 0.48, 0.25, 0.22)
    btn.topSheen = topSheen

    local chev = btn:CreateTexture(nil, "ARTWORK")
    chev:SetSize(14, 14)
    chev:SetPoint("LEFT", btn, "LEFT", 8, 0)
    btn.chev = chev

    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetSize(17, 17)
    icon:SetPoint("LEFT", chev, "RIGHT", 7, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    btn.icon = icon

    -- Right-side Quest Count Badge (e.g. 5/5)
    local countBadge = CreateFrame("Frame", nil, btn, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    countBadge:SetHeight(18)
    countBadge:SetPoint("RIGHT", btn, "RIGHT", -7, 0)
    Utils.SetBackdrop(countBadge, Media.Backdrops.Small, { 0.10, 0.07, 0.04, 0.92 }, MQL_ROW_BORDER)
    local countText = countBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    countText:SetPoint("CENTER")
    SafeSetFont(countText, 10, "")
    countBadge.text = countText
    btn.countBadge = countBadge

    local logPill = CreateFrame("Frame", nil, btn, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    logPill:SetHeight(18)
    logPill:SetPoint("RIGHT", countBadge, "LEFT", -5, 0)
    Utils.SetBackdrop(logPill, Media.Backdrops.Small, { 0.08, 0.19, 0.26, 0.92 }, { 0.24, 0.62, 0.82, 0.85 })
    local logText = logPill:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    logText:SetPoint("CENTER")
    SafeSetFont(logText, 9, "")
    logText:SetTextColor(0.45, 0.88, 1.0, 1.0)
    logPill.text = logText
    logPill:Hide()
    btn.logPill = logPill

    local title = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("LEFT", icon, "RIGHT", 8, 0)
    title:SetPoint("RIGHT", countBadge, "LEFT", -8, 0)
    title:SetJustifyH("LEFT")
    title:SetWordWrap(false)
    SafeSetFont(title, 13, "")
    title:SetTextColor(0.96, 0.82, 0.54, 1.0)
    title:SetShadowOffset(1, -1)
    title:SetShadowColor(0, 0, 0, 0.92)
    btn.title = title

    btn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, MQL_ROW_BG_HOVER)
        Utils.SetBorderColor(selfBtn, MQL_ROW_BORDER_HOV)
    end)
    btn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackgroundColor(selfBtn, MQL_ROW_BG)
        Utils.SetBorderColor(selfBtn, MQL_ROW_BORDER)
    end)
    btn:SetScript("OnClick", function(selfBtn)
        if not selfBtn.instKey then return end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        QuestBrowser.expandedGroups[selfBtn.instKey] = not QuestBrowser.expandedGroups[selfBtn.instKey]
        QuestBrowser:RefreshList()
    end)

    self.headerButtons[idx] = btn
    return btn
end

local function AcquireQuestButton(self, idx)
    local row = self.questButtons[idx]
    if row then return row end

    row = CreateFrame("Button", nil, self.scrollChild, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    row:SetHeight(24)
    Utils.SetBackdrop(row, Media.Backdrops.Small, Colors.Element, Colors.Border)

    local leftLine = row:CreateTexture(nil, "OVERLAY")
    leftLine:SetWidth(3)
    leftLine:SetPoint("TOPLEFT", row, "TOPLEFT", 1, -1)
    leftLine:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 1, 1)
    leftLine:Hide()
    row.leftLine = leftLine

    local statusIcon = row:CreateTexture(nil, "ARTWORK")
    statusIcon:SetSize(13, 13)
    statusIcon:SetPoint("LEFT", row, "LEFT", 7, 0)
    row.statusIcon = statusIcon

    local facIcon = row:CreateTexture(nil, "ARTWORK")
    facIcon:SetSize(13, 13)
    facIcon:SetPoint("LEFT", statusIcon, "RIGHT", 4, 0)
    row.facIcon = facIcon

    -- Right-side status pill
    local badge = CreateFrame("Frame", nil, row, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    badge:SetHeight(16)
    badge:SetPoint("RIGHT", row, "RIGHT", -6, 0)
    Utils.SetBackdrop(badge, Media.Backdrops.Small, Colors.Surface, Colors.Border)
    local bText = badge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bText:SetPoint("CENTER")
    SafeSetFont(bText, 9, "")
    badge.text = bText
    badge:Hide()
    row.badge = badge

    -- Mini reward item icons (up to 2)
    row.rewardIcons = {}
    for r = 1, 2 do
        local tex = row:CreateTexture(nil, "ARTWORK")
        tex:SetSize(15, 15)
        tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        tex:Hide()
        row.rewardIcons[r] = tex
    end

    local text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    text:SetPoint("LEFT", facIcon, "RIGHT", 5, 0)
    text:SetPoint("RIGHT", row, "RIGHT", -10, 0)
    text:SetJustifyH("LEFT")
    text:SetWordWrap(false)
    SafeSetFont(text, 11, "")
    row.text = text

    row:SetScript("OnEnter", function(selfBtn)
        if not selfBtn.isSelected then
            Utils.SetBorderColor(selfBtn, Colors.BorderLight)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        end
    end)
    row:SetScript("OnLeave", function(selfBtn)
        if not selfBtn.isSelected then
            QuestBrowser:ApplyQuestRowStyle(selfBtn)
        end
    end)
    row:SetScript("OnClick", function(selfBtn)
        if not selfBtn.questData then return end
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        QuestBrowser.selectedInstance = selfBtn.instKey
        QuestBrowser.selectedQuest = selfBtn.questData
        QuestBrowser:RefreshList()
        QuestBrowser:RenderRightDetailPanel()
    end)

    self.questButtons[idx] = row
    return row
end

function QuestBrowser:ApplyQuestRowStyle(row)
    if not row or not Colors then return end
    if row.isSelected then
        Utils.SetBackgroundColor(row, Colors.ElementActive)
        Utils.SetBorderColor(row, Colors.AccentGold)
        row.leftLine:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        row.leftLine:Show()
    elseif row.isCompleted then
        Utils.SetBackgroundColor(row, { 0.06, 0.06, 0.08, 0.85 })
        Utils.SetBorderColor(row, { 0.18, 0.18, 0.20, 0.75 })
        row.leftLine:Hide()
    elseif row.isInLog then
        Utils.SetBackgroundColor(row, { 0.08, 0.12, 0.16, 0.94 })
        Utils.SetBorderColor(row, { 0.22, 0.44, 0.58, 0.85 })
        if row.isReady then
            row.leftLine:SetColorTexture(0.30, 0.88, 0.45, 0.90)
        else
            row.leftLine:SetColorTexture(0.25, 0.72, 0.95, 0.90)
        end
        row.leftLine:Show()
    else
        Utils.SetBackgroundColor(row, Colors.Element)
        Utils.SetBorderColor(row, Colors.Border)
        row.leftLine:Hide()
    end
end

function QuestBrowser:ToggleExpandAll()
    local groups = self:BuildFilteredGroups()
    self.hasInitializedExpand = true
    self.allExpanded = not self.allExpanded
    for _, g in ipairs(groups) do
        self.expandedGroups[g.instKey] = self.allExpanded
    end
    if self.leftMainPanel and self.leftMainPanel.expandBtn and self.leftMainPanel.expandBtn.label then
        self.leftMainPanel.expandBtn.label:SetText(self.allExpanded and GetQBText("CollapseAll") or GetQBText("ExpandAll"))
    end
    self:RefreshList()
end

function QuestBrowser:UpdateCategoryTabsVisuals()
    local panel = self.leftMainPanel
    if not panel or not panel.catTabs then return end
    for _, tab in ipairs(panel.catTabs) do
        LayoutCenteredIconButton(tab, CATEGORY_ICONS[tab.catId] or CATEGORY_ICONS.all, self:GetCategoryLabel(tab.catId), 13)
        StyleTabButtonState(tab, self.activeCategory == tab.catId)
    end
end

function QuestBrowser:UpdateFilterPillsVisuals()
    local panel = self.leftMainPanel
    if not panel then return end
    if not self.factionFilter then
        self.factionFilter = GetDefaultFactionFilter()
    end
    if panel.factionBtns then
        for _, btn in ipairs(panel.factionBtns) do
            if btn.label then btn.label:SetText(GetQBText(btn.labelKey)) end
            StyleFilterPillState(btn, self.factionFilter == btn.filterId, btn.accentColor)
        end
    end
    if panel.statusBtns then
        for _, btn in ipairs(panel.statusBtns) do
            if btn.label then btn.label:SetText(GetQBText(btn.labelKey)) end
            StyleFilterPillState(btn, (self.statusFilter or "ALL") == btn.filterId, btn.accentColor)
        end
    end
end

function QuestBrowser:RefreshList()
    if not EnsureThemeRefs() then return end
    local panel = self.leftMainPanel
    if not panel or not self.scrollChild then return end

    local QuestData = Prettier.QuestData
    local groups, totalVisible, totalCompleted = self:BuildFilteredGroups()

    if panel.statsText then
        panel.statsText:SetText(string.format(GetQBText("StatsSummaryFmt"), totalVisible, totalCompleted))
    end

    -- Auto-expand when searching or in_log; on very first open only, expand first group
    local forceExpand = (self.searchQuery and self.searchQuery ~= "") or (self.activeCategory == "in_log")
    if not self.hasInitializedExpand and not forceExpand and groups[1] then
        self.hasInitializedExpand = true
        self.expandedGroups[groups[1].instKey] = true
    end

    -- Auto-select first quest if none selected
    if not self.selectedQuest and groups[1] and groups[1].quests[1] then
        self.selectedInstance = groups[1].instKey
        self.selectedQuest = groups[1].quests[1].quest
        self:RenderRightDetailPanel()
    end

    local hIdx = 0
    local dIdx = 0
    local qIdx = 0
    local yOffset = -2
    local lastSection = nil

    for _, group in ipairs(groups) do
        local secKey = group.meta.section or (group.meta.isRaid and "ek_raids" or "ek_dungeons")
        if secKey ~= lastSection then
            lastSection = secKey
            if dIdx > 0 then yOffset = yOffset - 4 end
            dIdx = dIdx + 1
            local div = AcquireSectionDivider(self, dIdx)
            div:ClearAllPoints()
            div:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 0, yOffset)
            local locKey = SECTION_LOCALE_KEY[secKey] or "CatDungeons"
            div.label:SetText(GetQBText(locKey))
            div:Show()
            yOffset = yOffset - 26
        end

        hIdx = hIdx + 1
        local hdr = AcquireHeaderButton(self, hIdx)
        local isOpen = forceExpand or (self.expandedGroups[group.instKey] == true)
        hdr.instKey = group.instKey

        hdr:ClearAllPoints()
        hdr:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 0, yOffset)
        if isOpen then
            hdr.chev:SetTexture("Interface\\Buttons\\UI-MinusButton-Up")
            hdr.chev:SetVertexColor(1.0, 0.85, 0.35, 1.0)
        else
            hdr.chev:SetTexture("Interface\\Buttons\\UI-PlusButton-Up")
            hdr.chev:SetVertexColor(0.95, 0.80, 0.48, 0.95)
        end
        hdr.icon:SetTexture(group.meta.icon or "Interface\\Icons\\INV_Misc_Note_01")

        local plainName = (group.instName or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
        local hasBuiltInLvl = plainName:find("%(%d") ~= nil
        local lvlStr = ""
        if not hasBuiltInLvl then
            lvlStr = (group.meta.minLvl == group.meta.maxLvl)
                and string.format("  |cffc4ae86[%d]|r", group.meta.minLvl)
                or string.format("  |cffc4ae86[%d-%d]|r", group.meta.minLvl, group.meta.maxLvl)
        end
        local foreverBadge = group.meta.isForever and (" |TInterface\\Icons\\INV_Misc_Gem_Sapphire_02:12:12:0:0:64:64:6:58:6:58|t") or ""
        hdr.title:SetTextColor(0.96, 0.82, 0.54, 1.0)
        hdr.title:SetText(string.format("%s%s%s", group.instName, foreverBadge, lvlStr))

        local allDone = (group.doneCount == group.totalCount and group.totalCount > 0)
        hdr.countBadge.text:SetText(string.format("%d/%d", group.doneCount, group.totalCount))
        if allDone then
            Utils.SetBackgroundColor(hdr.countBadge, { 0.08, 0.24, 0.14, 0.94 })
            Utils.SetBorderColor(hdr.countBadge, { 0.28, 0.78, 0.42, 0.90 })
            hdr.countBadge.text:SetTextColor(0.45, 0.98, 0.60, 1.0)
        else
            Utils.SetBackgroundColor(hdr.countBadge, { 0.10, 0.07, 0.04, 0.92 })
            Utils.SetBorderColor(hdr.countBadge, MQL_ROW_BORDER)
            hdr.countBadge.text:SetTextColor(0.86, 0.78, 0.64, 1.0)
        end
        local cw = (hdr.countBadge.text.GetUnboundedStringWidth and hdr.countBadge.text:GetUnboundedStringWidth()) or hdr.countBadge.text:GetStringWidth() or 22
        hdr.countBadge:SetWidth(math.max(36, math.ceil(cw + 14)))

        if group.inLogCount > 0 then
            hdr.logPill.text:SetText(string.format("%d %s", group.inLogCount, GetQBText("BadgeInLog")))
            local lw = (hdr.logPill.text.GetUnboundedStringWidth and hdr.logPill.text:GetUnboundedStringWidth()) or hdr.logPill.text:GetStringWidth() or 30
            hdr.logPill:SetWidth(math.max(46, math.ceil(lw + 12)))
            hdr.logPill:Show()
            hdr.title:ClearAllPoints()
            hdr.title:SetPoint("LEFT", hdr.icon, "RIGHT", 8, 0)
            hdr.title:SetPoint("RIGHT", hdr.logPill, "LEFT", -6, 0)
        else
            hdr.logPill:Hide()
            hdr.title:ClearAllPoints()
            hdr.title:SetPoint("LEFT", hdr.icon, "RIGHT", 8, 0)
            hdr.title:SetPoint("RIGHT", hdr.countBadge, "LEFT", -8, 0)
        end

        Utils.SetBackgroundColor(hdr, MQL_ROW_BG)
        Utils.SetBorderColor(hdr, MQL_ROW_BORDER)
        hdr:Show()
        yOffset = yOffset - 32

        if isOpen then
            for _, entry in ipairs(group.quests) do
                qIdx = qIdx + 1
                local row = AcquireQuestButton(self, qIdx)
                local q = entry.quest
                local status = entry.status
                local isCompleted = (status.state == "COMPLETED")
                local isReady = (status.state == "READY")
                local isInLog = (status.state == "IN_LOG" or isReady)
                local isChainLocked = (status.state == "CHAIN_LOCKED")
                local isSelected = (self.selectedQuest and self.selectedQuest.id == q.id and self.selectedInstance == entry.instKey)

                row.instKey = entry.instKey
                row.questData = q
                row.isCompleted = isCompleted
                row.isInLog = isInLog
                row.isReady = isReady
                row.isSelected = isSelected

                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", self.scrollChild, "TOPLEFT", 10, yOffset)

                if isCompleted then
                    row.statusIcon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
                    row.statusIcon:SetVertexColor(0.65, 0.78, 0.65, 0.75)
                elseif isInLog then
                    row.statusIcon:SetTexture("Interface\\GossipFrame\\ActiveQuestIcon")
                    row.statusIcon:SetVertexColor(1, 1, 1, 1)
                elseif isChainLocked then
                    row.statusIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
                    row.statusIcon:SetVertexColor(1.0, 0.55, 0.20, 0.92)
                else
                    row.statusIcon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
                    row.statusIcon:SetVertexColor(1, 1, 1, 1)
                end

                if q.faction == "Alliance" then
                    row.facIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-Alliance")
                    row.facIcon:SetTexCoord(0.08, 0.62, 0.05, 0.60)
                elseif q.faction == "Horde" then
                    row.facIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-Horde")
                    row.facIcon:SetTexCoord(0.08, 0.62, 0.05, 0.60)
                else
                    row.facIcon:SetTexture("Interface\\COMMON\\Indicator-Yellow")
                    row.facIcon:SetTexCoord(0, 1, 0, 1)
                end
                if row.facIcon.SetDesaturated then row.facIcon:SetDesaturated(isCompleted) end
                row.facIcon:SetVertexColor(isCompleted and 0.60 or 1, isCompleted and 0.60 or 1, isCompleted and 0.60 or 1, isCompleted and 0.65 or 1)

                -- Right anchor chain: badge -> reward icons -> title
                local rightAnchor = row
                local rightOffset = -6
                local qbChain = QuestData.GetFullChain and QuestData:GetFullChain(q.id, self.factionFilter, entry.instKey) or nil
                local hasChain = (qbChain and qbChain.totalSteps and qbChain.totalSteps > 1)

                if isInLog or isChainLocked or hasChain then
                    local L = Prettier.L or {}
                    local label
                    if isReady then
                        label = GetQBText("BadgeReady")
                    elseif isInLog then
                        label = GetQBText("BadgeInLog")
                    elseif hasChain then
                        local stepIdx = qbChain.currentIndex or 1
                        local stepTotal = qbChain.totalSteps
                        if qbChain.isChainStart then
                            label = string.format("%s %d/%d", L.QuestChainStartTag or "Start", stepIdx, stepTotal)
                        else
                            label = string.format("%d/%d", stepIdx, stepTotal)
                        end
                    else
                        label = GetQBText("BadgeChain")
                    end
                    row.badge.text:SetText(label)
                    if isReady then
                        Utils.SetBackgroundColor(row.badge, { 0.08, 0.24, 0.14, 0.92 })
                        Utils.SetBorderColor(row.badge, { 0.28, 0.78, 0.42, 0.85 })
                        row.badge.text:SetTextColor(0.45, 0.98, 0.60, 1.0)
                    elseif isInLog then
                        Utils.SetBackgroundColor(row.badge, { 0.08, 0.19, 0.26, 0.92 })
                        Utils.SetBorderColor(row.badge, { 0.24, 0.62, 0.82, 0.80 })
                        row.badge.text:SetTextColor(0.45, 0.88, 1.0, 1.0)
                    elseif isCompleted and hasChain then
                        Utils.SetBackgroundColor(row.badge, { 0.10, 0.10, 0.12, 0.85 })
                        Utils.SetBorderColor(row.badge, { 0.28, 0.28, 0.32, 0.75 })
                        row.badge.text:SetTextColor(0.55, 0.55, 0.58, 1.0)
                    elseif isChainLocked then
                        Utils.SetBackgroundColor(row.badge, { 0.24, 0.14, 0.06, 0.92 })
                        Utils.SetBorderColor(row.badge, { 0.82, 0.48, 0.20, 0.80 })
                        row.badge.text:SetTextColor(1.0, 0.72, 0.35, 1.0)
                    elseif hasChain and qbChain.isChainStart then
                        Utils.SetBackgroundColor(row.badge, { 0.22, 0.17, 0.05, 0.94 })
                        Utils.SetBorderColor(row.badge, { 0.88, 0.70, 0.22, 0.90 })
                        row.badge.text:SetTextColor(1.0, 0.86, 0.30, 1.0)
                    else
                        Utils.SetBackgroundColor(row.badge, { 0.16, 0.14, 0.08, 0.92 })
                        Utils.SetBorderColor(row.badge, { 0.65, 0.55, 0.25, 0.82 })
                        row.badge.text:SetTextColor(0.95, 0.82, 0.45, 1.0)
                    end
                    local bw = (row.badge.text.GetUnboundedStringWidth and row.badge.text:GetUnboundedStringWidth()) or row.badge.text:GetStringWidth() or 26
                    row.badge:SetWidth(math.max(32, math.ceil(bw + 12)))
                    row.badge:Show()
                    rightAnchor = row.badge
                    rightOffset = -5
                else
                    row.badge:Hide()
                end

                -- Mini reward item icons
                local shownIcons = 0
                if q.rewardItems and #q.rewardItems > 0 then
                    for r = 1, math.min(2, #q.rewardItems) do
                        local rEntry = q.rewardItems[r]
                        local rID = type(rEntry) == "table" and tonumber(rEntry[1] or rEntry.id) or tonumber(rEntry)
                        if rID and rID > 0 then
                            local tex = row.rewardIcons[r]
                            local iconTex = fnGetItemIconByID and fnGetItemIconByID(rID)
                            if not iconTex and fnGetItemInfo then
                                local _, _, _, _, _, _, _, _, _, t = fnGetItemInfo(rID)
                                iconTex = t
                            end
                            tex:SetTexture(iconTex or "Interface\\Icons\\INV_Misc_QuestionMark")
                            tex:ClearAllPoints()
                            if rightAnchor == row then
                                tex:SetPoint("RIGHT", row, "RIGHT", rightOffset, 0)
                            else
                                tex:SetPoint("RIGHT", rightAnchor, "LEFT", rightOffset, 0)
                            end
                            tex:Show()
                            rightAnchor = tex
                            rightOffset = -3
                            shownIcons = r
                        end
                    end
                end
                for r = shownIcons + 1, 2 do
                    row.rewardIcons[r]:Hide()
                end

                row.text:ClearAllPoints()
                row.text:SetPoint("LEFT", row.facIcon, "RIGHT", 5, 0)
                if rightAnchor == row then
                    row.text:SetPoint("RIGHT", row, "RIGHT", -6, 0)
                else
                    row.text:SetPoint("RIGHT", rightAnchor, "LEFT", -6, 0)
                end

                local qTitle = (QuestData and QuestData:GetQuestField(q.id, "name", q.name)) or q.name or ("Quest #" .. tostring(q.id))
                if isCompleted then
                    row.text:SetText(string.format("|cff6e6e73[%d]|r |cff808085%s|r", q.level or 60, qTitle))
                else
                    local col = "|cffffffff"
                    if isInLog then
                        col = "|cff66d9ff"
                    elseif isChainLocked then
                        col = "|cffe6b88a"
                    end
                    row.text:SetText(string.format("|cffffd100[%d]|r %s%s|r", q.level or 60, col, qTitle))
                end

                self:ApplyQuestRowStyle(row)
                row:Show()
                yOffset = yOffset - 26
            end
            yOffset = yOffset - 4
        end
    end

    for i = hIdx + 1, #self.headerButtons do
        self.headerButtons[i]:Hide()
    end
    for i = dIdx + 1, #self.sectionDividers do
        self.sectionDividers[i]:Hide()
    end
    for i = qIdx + 1, #self.questButtons do
        self.questButtons[i]:Hide()
    end

    if #groups == 0 then
        panel.EmptyText:SetText(GetQBText("NoResults"))
        panel.EmptyText:Show()
    else
        panel.EmptyText:Hide()
    end

    local totalHeight = math.max(100, math.abs(yOffset) + 12)
    self.scrollChild:SetHeight(totalHeight)

    local visibleH = (panel.ScrollFrame and panel.ScrollFrame:GetHeight()) or 360
    if visibleH <= 10 then visibleH = 360 end
    local needsScroll = Utils.UpdateScrollBar(panel.ScrollFrame, totalHeight, visibleH)
    local availW = (panel.ScrollFrame and panel.ScrollFrame:GetWidth()) or 504
    if availW <= 100 then availW = 504 end
    local finalW = needsScroll and (math.floor(availW) - 12) or math.floor(availW)
    self.scrollChild:SetWidth(finalW)

    for i = 1, hIdx do
        self.headerButtons[i]:SetWidth(finalW)
    end
    for i = 1, dIdx do
        self.sectionDividers[i]:SetWidth(finalW)
    end
    for i = 1, qIdx do
        self.questButtons[i]:SetWidth(finalW - 10)
    end
end

-- =========================================================================
-- 8. Right Detail Panel Renderer (Fully Pooled — Zero Frame/FontString Leaks)
-- =========================================================================
local function EnsureDetailPools(self)
    if not self.detailPools then
        self.detailPools = {
            sections   = { items = {}, used = 0 },
            bodies     = { items = {}, used = 0 },
            mapBtns    = { items = {}, used = 0 },
            rewards    = { items = {}, used = 0 },
            chainBtns  = { items = {}, used = 0 },
            detailBox  = nil,
            refBtns    = { items = {}, used = 0 },
            banner     = nil,
        }
    end
    return self.detailPools
end

local function ClearDetailWidgets(self)
    local pools = EnsureDetailPools(self)
    local listPools = { pools.sections, pools.bodies, pools.mapBtns, pools.rewards, pools.chainBtns, pools.refBtns }
    for _, p in ipairs(listPools) do
        for i = 1, #p.items do
            p.items[i]:Hide()
            p.items[i]:ClearAllPoints()
        end
        p.used = 0
    end
    if pools.banner then
        pools.banner:Hide()
        pools.banner:ClearAllPoints()
    end
    if pools.detailBox then
        pools.detailBox:Hide()
        pools.detailBox:ClearAllPoints()
    end
    wipe(self.detailWidgets)
end

local function CreateSectionLabel(parent, text, yOffset, width)
    local pool = EnsureDetailPools(QuestBrowser).sections
    pool.used = pool.used + 1
    local fs = pool.items[pool.used]
    if not fs then
        fs = parent:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetJustifyH("LEFT")
        SafeSetFont(fs, 10, "")
        pool.items[pool.used] = fs
    end
    fs:ClearAllPoints()
    fs:SetPoint("TOPLEFT", parent, "TOPLEFT", 2, yOffset)
    fs:SetWidth(width)
    fs:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
    fs:SetText(text)
    fs:Show()
    return fs
end

local function CreateBodyText(parent, text, yOffset, width, r, g, b)
    local pool = EnsureDetailPools(QuestBrowser).bodies
    pool.used = pool.used + 1
    local fs = pool.items[pool.used]
    if not fs then
        fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        fs:SetJustifyH("LEFT")
        fs:SetWordWrap(true)
        SafeSetFont(fs, 10, "")
        pool.items[pool.used] = fs
    end
    fs:ClearAllPoints()
    fs:SetPoint("TOPLEFT", parent, "TOPLEFT", 4, yOffset)
    fs:SetWidth(width - 4)
    fs:SetTextColor(r or 0.90, g or 0.90, b or 0.92, 1.0)
    fs:SetText(text)
    fs:Show()
    local h = math.max(14, math.ceil(fs:GetStringHeight() or 14))
    return fs, h
end

local function CreateInlineMapButton(parent, loc, questTitle, turnInText, isTurnInPin)
    local pool = EnsureDetailPools(QuestBrowser).mapBtns
    pool.used = pool.used + 1
    local btn = pool.items[pool.used]
    if not btn then
        btn = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(56, 18)
        btn:SetScript("OnEnter", function(selfBtn)
            Utils.SetBorderColor(selfBtn, Colors.AccentGold)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
        end)
        btn:SetScript("OnLeave", function(selfBtn)
            Utils.SetBorderColor(selfBtn, Colors.Border)
            Utils.SetBackgroundColor(selfBtn, Colors.Element)
        end)
        btn:SetScript("OnClick", function(selfBtn)
            if selfBtn._loc and Prettier.QuestFrame and Prettier.QuestFrame.ShowLocationOnWorldMap then
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                Prettier.QuestFrame:ShowLocationOnWorldMap(selfBtn._loc, selfBtn._questTitle, selfBtn._turnInText, selfBtn._isTurnInPin)
            end
        end)
        pool.items[pool.used] = btn
    end
    if btn:GetParent() ~= parent then
        btn:SetParent(parent)
    end
    btn._loc = loc
    btn._questTitle = questTitle
    btn._turnInText = turnInText
    btn._isTurnInPin = isTurnInPin
    Utils.SetBackdrop(btn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    LayoutCenteredIconButton(btn, "Interface\\Icons\\INV_Misc_Map02", GetQBText("BtnMapShort"), 11)
    btn:Show()
    return btn
end

local function CreateRewardCard(parent, itemEntry, width)
    local itemID, fallbackName, fallbackQuality, extraSub
    if type(itemEntry) == "table" then
        itemID = tonumber(itemEntry[1] or itemEntry.id)
        fallbackName = itemEntry[2] or itemEntry.name
        fallbackQuality = tonumber(itemEntry[3] or itemEntry.quality)
        if type(itemEntry[4]) == "string" then extraSub = itemEntry[4] end
    else
        itemID = tonumber(itemEntry)
    end
    if itemID and itemID <= 0 then itemID = nil end

    local QuestData = Prettier.QuestData
    if QuestData and QuestData.LocalizeFreeText then
        if fallbackName then fallbackName = QuestData:LocalizeFreeText(fallbackName) end
        if extraSub then extraSub = QuestData:LocalizeFreeText(extraSub) end
    end

    local itemName, itemLink, itemQuality, itemTexture
    if itemID and fnGetItemInfo then
        local n, l, q, _, _, _, _, _, _, t = fnGetItemInfo(itemID)
        itemName, itemLink, itemQuality, itemTexture = n, l, q, t
    end
    if not itemTexture and itemID and fnGetItemIconByID then
        itemTexture = fnGetItemIconByID(itemID)
    end

    local finalName = itemName or fallbackName or (itemID and ("Item #" .. tostring(itemID)) or "")
    local finalQuality = itemQuality or fallbackQuality or 1
    local qr, qg, qb = GetQualityRGB(finalQuality)

    local pool = EnsureDetailPools(QuestBrowser).rewards
    pool.used = pool.used + 1
    local card = pool.items[pool.used]
    if not card then
        card = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        card:RegisterForClicks("LeftButtonUp", "RightButtonUp")

        local icon = card:CreateTexture(nil, "ARTWORK")
        icon:SetSize(24, 24)
        icon:SetPoint("LEFT", card, "LEFT", 4, 0)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        card.icon = icon

        local wishStar = card:CreateTexture(nil, "OVERLAY")
        wishStar:SetSize(12, 12)
        wishStar:SetPoint("TOPRIGHT", card, "TOPRIGHT", -4, -3)
        wishStar:SetTexture("Interface\\COMMON\\ReputationStar")
        wishStar:SetTexCoord(0, 0.5, 0, 0.5)
        wishStar:SetVertexColor(1.0, 0.84, 0.15, 1.0)
        wishStar:Hide()
        card.wishStar = wishStar

        local nameFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameFS:SetJustifyH("LEFT")
        nameFS:SetWordWrap(false)
        SafeSetFont(nameFS, 10, "")
        card.nameFS = nameFS

        local subFS = card:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        subFS:SetPoint("TOPLEFT", nameFS, "BOTTOMLEFT", 0, -1)
        subFS:SetPoint("RIGHT", card, "RIGHT", -8, 0)
        subFS:SetJustifyH("LEFT")
        subFS:SetWordWrap(false)
        SafeSetFont(subFS, 9, "")
        card.subFS = subFS

        card:SetScript("OnEnter", function(selfBtn)
            Utils.SetBorderColor(selfBtn, Colors.AccentGold)
            Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
            local id = selfBtn._itemID
            if id then
                GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
                if GameTooltip.SetItemByID then
                    GameTooltip:SetItemByID(id)
                else
                    GameTooltip:SetHyperlink("item:" .. tostring(id))
                end
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(GetQBText("RewardTipShift"), 0.8, 0.8, 0.8)
                GameTooltip:AddLine(GetQBText("RewardTipCtrl"), 0.8, 0.8, 0.8)
                GameTooltip:AddLine(GetQBText("RewardTipRight"), 0.8, 0.8, 0.8)
                GameTooltip:Show()
            end
        end)
        card:SetScript("OnLeave", function(selfBtn)
            Utils.SetBorderColor(selfBtn, Colors.Border)
            Utils.SetBackgroundColor(selfBtn, Colors.Element)
            GameTooltip:Hide()
        end)
        card:SetScript("OnClick", function(selfBtn, button)
            local id = selfBtn._itemID
            if not id then return end
            local link = selfBtn._itemLink or ("item:" .. tostring(id))
            if button == "RightButton" then
                if Prettier.Wishlist and Prettier.Wishlist.ToggleItem then
                    Prettier.Wishlist:ToggleItem(id)
                    if Prettier.Wishlist:IsItemInWishlist(id) then
                        selfBtn.wishStar:Show()
                    else
                        selfBtn.wishStar:Hide()
                    end
                end
                return
            end
            if IsShiftKeyDown() and ChatEdit_InsertLink then
                ChatEdit_InsertLink(link)
            elseif IsControlKeyDown() and DressUpItemLink then
                DressUpItemLink(link)
            end
        end)
        pool.items[pool.used] = card
    end

    card._itemID = itemID
    card._itemLink = itemLink
    card:SetSize(width, 32)
    Utils.SetBackdrop(card, Media.Backdrops.Small, Colors.Element, Colors.Border)
    card.icon:SetTexture(itemTexture or "Interface\\Icons\\INV_Misc_QuestionMark")

    if itemID and Prettier.Wishlist and Prettier.Wishlist:IsItemInWishlist(itemID) then
        card.wishStar:Show()
    else
        card.wishStar:Hide()
    end

    card.nameFS:SetTextColor(qr, qg, qb, 1.0)
    card.nameFS:SetText(finalName)
    card.nameFS:ClearAllPoints()
    if extraSub and extraSub ~= "" then
        card.nameFS:SetPoint("TOPLEFT", card.icon, "TOPRIGHT", 7, -2)
        card.nameFS:SetPoint("RIGHT", card, "RIGHT", -18, 0)
        card.subFS:SetText(extraSub)
        card.subFS:Show()
    else
        card.nameFS:SetPoint("LEFT", card.icon, "RIGHT", 7, 0)
        card.nameFS:SetPoint("RIGHT", card, "RIGHT", -18, 0)
        card.subFS:Hide()
    end

    card:Show()
    return card
end

function QuestBrowser:RenderRightDetailPanel()
    if not EnsureThemeRefs() then return end
    local rp = self.rightDetailPanel
    if not rp or not rp.DetailChild then return end

    ClearDetailWidgets(self)

    local q = self.selectedQuest
    local instKey = self.selectedInstance
    local QuestData = Prettier.QuestData

    if not q or not QuestData then
        rp.HeaderCard.Title:SetText(GetQBText("ModuleTitle"))
        rp.HeaderCard.SubTitle:SetText(GetQBText("ModuleSubtitle"))
        rp.HeaderCard.InstLabel:SetText("")
        rp.DetailEmpty:SetText(GetQBText("SelectQuestHint"))
        rp.DetailEmpty:Show()
        rp.BtnOpenInst:Disable()
        rp.BtnOpenInst:SetAlpha(0.45)
        rp.BtnShowMap.mapLoc = nil
        rp.BtnShowMap:Disable()
        rp.BtnShowMap:SetAlpha(0.45)
        return
    end

    rp.DetailEmpty:Hide()
    local status = QuestData:GetQuestStatus(q)
    local qTitle = QuestData:GetQuestField(q.id, "name", q.name) or ("Quest #" .. tostring(q.id))
    local instName = self:GetLocalizedInstanceName(instKey)

    -- Header Card
    if status.state == "COMPLETED" then
        rp.HeaderCard.Icon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
    elseif status.state == "IN_LOG" or status.state == "READY" then
        rp.HeaderCard.Icon:SetTexture("Interface\\GossipFrame\\ActiveQuestIcon")
    else
        rp.HeaderCard.Icon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
    end
    rp.HeaderCard.Title:SetText(qTitle)

    local facStr = (q.faction == "Alliance" and GetQBText("FactionAlliance"))
        or (q.faction == "Horde" and GetQBText("FactionHorde"))
        or GetQBText("FactionBoth")
    local subParts = { string.format(GetQBText("LabelLevelFmt"), q.level or 60) }
    if q.requires and q.requires > 0 then
        subParts[#subParts + 1] = string.format(GetQBText("LabelReqFmt"), q.requires)
    end
    subParts[#subParts + 1] = facStr
    rp.HeaderCard.SubTitle:SetText(table.concat(subParts, "  •  "))
    rp.HeaderCard.InstLabel:SetText(instName)

    -- Footer Buttons
    rp.BtnOpenInst:Enable()
    rp.BtnOpenInst:SetAlpha(1.0)
    LayoutCenteredIconButton(rp.BtnOpenInst, "Interface\\Icons\\INV_Misc_Key_03", GetQBText("BtnOpenInstance"), 14)

    local startMap = QuestData:GetQuestStartMap(q)
    local turninMap = QuestData:GetQuestTurninMap(q)
    local turnInText = QuestData:GetQuestField(q.id, "turnin", q.turnin)
    local primaryMap = startMap or turninMap
    LayoutCenteredIconButton(rp.BtnShowMap, "Interface\\Icons\\INV_Misc_Map02", GetQBText("BtnShowOnMap"), 14)
    if primaryMap then
        rp.BtnShowMap.mapLoc = primaryMap
        rp.BtnShowMap.mapQuestTitle = qTitle
        rp.BtnShowMap.mapTurnInText = turnInText
        rp.BtnShowMap.isTurnInPin = (not startMap and turninMap ~= nil)
        rp.BtnShowMap:Enable()
        rp.BtnShowMap:SetAlpha(1.0)
    else
        rp.BtnShowMap.mapLoc = nil
        rp.BtnShowMap:Disable()
        rp.BtnShowMap:SetAlpha(0.45)
    end

    -- Build Scrollable Detail Cards
    local child = rp.DetailChild
    local w = 288
    local y = -2

    local function Track(widget)
        self.detailWidgets[#self.detailWidgets + 1] = widget
        return widget
    end

    -- 1. Status Banner (reused singleton)
    local pools = EnsureDetailPools(self)
    local banner = pools.banner
    if not banner then
        banner = CreateFrame("Frame", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        local bText = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        bText:SetPoint("LEFT", banner, "LEFT", 8, 0)
        bText:SetPoint("RIGHT", banner, "RIGHT", -8, 0)
        bText:SetJustifyH("LEFT")
        SafeSetFont(bText, 10, "")
        banner.bText = bText
        pools.banner = banner
    end
    banner:ClearAllPoints()
    banner:SetPoint("TOPLEFT", child, "TOPLEFT", 0, y)
    banner:SetSize(w, 24)
    banner:Show()
    local bText = banner.bText
    if status.state == "COMPLETED" then
        Utils.SetBackdrop(banner, Media.Backdrops.Small, { 0.08, 0.22, 0.12, 0.92 }, { 0.28, 0.78, 0.42, 0.85 })
        bText:SetTextColor(0.45, 0.98, 0.60, 1.0)
        bText:SetText(GetQBText("StatusCompletedTxt"))
    elseif status.state == "READY" then
        Utils.SetBackdrop(banner, Media.Backdrops.Small, { 0.08, 0.24, 0.14, 0.92 }, { 0.30, 0.88, 0.45, 0.90 })
        bText:SetTextColor(0.45, 0.98, 0.60, 1.0)
        bText:SetText(GetQBText("StatusReadyTxt"))
    elseif status.state == "IN_LOG" then
        Utils.SetBackdrop(banner, Media.Backdrops.Small, { 0.08, 0.18, 0.26, 0.92 }, { 0.25, 0.72, 0.95, 0.85 })
        bText:SetTextColor(0.45, 0.88, 1.0, 1.0)
        bText:SetText(GetQBText("StatusInLogTxt"))
    elseif status.state == "CHAIN_LOCKED" then
        Utils.SetBackdrop(banner, Media.Backdrops.Small, { 0.24, 0.14, 0.06, 0.92 }, { 0.85, 0.50, 0.20, 0.85 })
        bText:SetTextColor(1.0, 0.76, 0.38, 1.0)
        bText:SetText(string.format(GetQBText("StatusChainTxt"), status.chainDone or 0, status.chainTotal or 1))
    else
        Utils.SetBackdrop(banner, Media.Backdrops.Small, Colors.Element, Colors.Border)
        bText:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
        bText:SetText(GetQBText("StatusAvailableTxt"))
    end
    y = y - 32

    -- 1b. Live Quest Log Objective Progress (if in log)
    if status.progress and #status.progress > 0 then
        Track(CreateSectionLabel(child, GetQBText("LabelProgress"), y, w))
        y = y - 15
        for _, line in ipairs(status.progress) do
            local done = type(line) == "table" and line.finished
            local txt = type(line) == "table" and (line.text or "") or tostring(line)
            local fs, h = CreateBodyText(child, "• " .. txt, y, w, done and 0.45 or 0.92, done and 0.95 or 0.92, done and 0.55 or 0.95)
            Track(fs)
            y = y - h - 3
        end
        y = y - 6
    end

    -- 2. Pickup (Quest Giver)
    local pickupText = QuestData:GetQuestField(q.id, "pickup", q.pickup)
    if pickupText and pickupText ~= "" then
        local sec = Track(CreateSectionLabel(child, GetQBText("LabelPickup"), y, w - 62))
        if startMap then
            local mBtn = Track(CreateInlineMapButton(child, startMap, qTitle, turnInText, false))
            mBtn:SetPoint("TOPRIGHT", child, "TOPLEFT", w, y + 2)
        end
        y = y - 16
        local fs, h = CreateBodyText(child, pickupText, y, w)
        Track(fs)
        y = y - h - 10
    end

    -- 3. Objective
    local objText = QuestData:GetQuestField(q.id, "objective", q.objective)
    if objText and objText ~= "" then
        Track(CreateSectionLabel(child, GetQBText("LabelObjective"), y, w))
        y = y - 15
        local fs, h = CreateBodyText(child, objText, y, w, 0.85, 0.88, 0.94)
        Track(fs)
        y = y - h - 10
    end

    -- 4. Turn-In
    if turnInText and turnInText ~= "" then
        Track(CreateSectionLabel(child, GetQBText("LabelTurnIn"), y, w - 62))
        if turninMap then
            local mBtn = Track(CreateInlineMapButton(child, turninMap, qTitle, turnInText, true))
            mBtn:SetPoint("TOPRIGHT", child, "TOPLEFT", w, y + 2)
        end
        y = y - 16
        local fs, h = CreateBodyText(child, turnInText, y, w)
        Track(fs)
        y = y - h - 10
    end

    -- 5. Start Item (if any)
    if q.startItem then
        Track(CreateSectionLabel(child, GetQBText("LabelStartItem"), y, w))
        y = y - 16
        local sCard = Track(CreateRewardCard(child, q.startItem, w))
        sCard:SetPoint("TOPLEFT", child, "TOPLEFT", 0, y)
        y = y - 38
    end

    -- 6. Full Quest Chain (Prerequisites -> Current -> Follow-ups; Clickable expandable step cards + hover tooltip + Map pin)
    local fullChain = QuestData.GetFullChain and QuestData:GetFullChain(q.id, self.factionFilter, self.selectedInstance) or nil
    local chain = fullChain and fullChain.steps or nil
    local firstOpenIdx = fullChain and fullChain.firstIncompleteIndex or nil
    if chain and #chain > 1 then
        local L = Prettier.L or {}
        local chainTitle = string.format(L.QuestChainFullHeader or "Quest Chain (%d/%d):", fullChain.currentIndex or 1, fullChain.totalSteps or #chain)
        Track(CreateSectionLabel(child, chainTitle:gsub(":$", ""), y, w))
        y = y - 18
        for idx, step in ipairs(chain) do
            local stepKey = tostring(q.id) .. ":" .. tostring(idx)
            local isStepExpanded = (self.expandedChainStepKey == stepKey)
            local isCurrentStep = (step.id == q.id)
            local isNextStep = (firstOpenIdx == idx and not step.completed)
            local hasDetails = (step.pickup and step.pickup ~= "") or (step.objective and step.objective ~= "") or (step.turnin and step.turnin ~= "")
            local hasStepMap = step.startMap and step.startMap.mapID

            local chainPool = pools.chainBtns
            chainPool.used = chainPool.used + 1
            local stepBtn = chainPool.items[chainPool.used]
            if not stepBtn then
                stepBtn = CreateFrame("Button", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                stepBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                local expIcon = stepBtn:CreateTexture(nil, "ARTWORK")
                expIcon:SetSize(11, 11)
                expIcon:SetPoint("LEFT", stepBtn, "LEFT", 5, 0)
                stepBtn.expIcon = expIcon

                local sText = stepBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                sText:SetJustifyH("LEFT")
                sText:SetWordWrap(false)
                SafeSetFont(sText, 10, "")
                stepBtn.sText = sText
                chainPool.items[chainPool.used] = stepBtn
            end
            stepBtn:ClearAllPoints()
            stepBtn:SetPoint("TOPLEFT", child, "TOPLEFT", 0, y)
            stepBtn:SetSize(w, 24)
            stepBtn:Show()
            if isStepExpanded then
                Utils.SetBackdrop(stepBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            elseif isNextStep then
                Utils.SetBackdrop(stepBtn, Media.Backdrops.Small, { 0.16, 0.12, 0.06, 0.92 }, { 0.82, 0.55, 0.22, 0.85 })
            elseif step.completed then
                Utils.SetBackdrop(stepBtn, Media.Backdrops.Small, { 0.06, 0.09, 0.07, 0.85 }, { 0.20, 0.34, 0.22, 0.75 })
            else
                Utils.SetBackdrop(stepBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            end

            local expIcon = stepBtn.expIcon
            if isStepExpanded then
                expIcon:SetTexture("Interface\\Buttons\\UI-MinusButton-Up")
                expIcon:SetVertexColor(1.0, 0.82, 0.20, 1.0)
            else
                expIcon:SetTexture("Interface\\Buttons\\UI-PlusButton-Up")
                expIcon:SetVertexColor(0.75, 0.75, 0.78, 0.90)
            end

            local stepColor = isCurrentStep and "|cffffd100" or (step.completed and "|cff66dd77" or (step.inLog and "|cff66d9ff" or (isNextStep and "|cffffd166" or "|cffe8e8ec")))
            local mark = step.completed and "|TInterface\\RaidFrame\\ReadyCheck-Ready:11:11:0:0|t"
                or (step.inLog and "|TInterface\\GossipFrame\\ActiveQuestIcon:11:11:0:0|t" or (tostring(idx) .. "."))
            local roleTag = ""
            if isCurrentStep then
                roleTag = " |cffffd100(" .. (L.QuestChainCurrentTag or "Current") .. ")|r"
            elseif idx == 1 then
                roleTag = " |cffffb833(" .. (L.QuestChainStartTag or "Start") .. ")|r"
            elseif step.role == "FOLLOWUP" then
                roleTag = " |cff7ec8e3(" .. (L.QuestChainFollowupTag or "Follow-up") .. ")|r"
            end
            local stepLbl = string.format("%s%s [%d] %s|r%s", stepColor, mark, step.level or q.level or 60, step.name or "", roleTag)

            local sText = stepBtn.sText
            sText:ClearAllPoints()
            sText:SetPoint("LEFT", expIcon, "RIGHT", 5, 0)
            sText:SetPoint("RIGHT", stepBtn, "RIGHT", hasStepMap and -62 or -6, 0)
            sText:SetText(stepLbl)

            if hasStepMap then
                local smBtn = Track(CreateInlineMapButton(stepBtn, step.startMap, step.name or qTitle, step.turnin, false))
                smBtn:SetPoint("RIGHT", stepBtn, "RIGHT", -3, 0)
            end

            stepBtn:SetScript("OnEnter", function(selfBtn)
                if not isStepExpanded then
                    Utils.SetBorderColor(selfBtn, Colors.AccentGold)
                    Utils.SetBackgroundColor(selfBtn, Colors.ElementHover)
                end
                GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
                GameTooltip:SetText(string.format("[%d] %s", step.level or q.level or 60, step.name or ""), 1, 0.82, 0)
                if step.completed then
                    GameTooltip:AddLine(GetQBText("StatusCompletedTxt"), 0.45, 0.95, 0.55)
                elseif step.inLog then
                    GameTooltip:AddLine(GetQBText("StatusInLogTxt"), 0.45, 0.88, 1.0)
                elseif isNextStep then
                    GameTooltip:AddLine(GetQBText("StatusAvailableTxt"), 1.0, 0.82, 0.35)
                end
                if step.pickup and step.pickup ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(GetQBText("LabelPickup") .. ":", 1, 0.82, 0)
                    GameTooltip:AddLine(step.pickup, 0.95, 0.95, 0.95, true)
                end
                if step.objective and step.objective ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(GetQBText("LabelObjective") .. ":", 1, 0.82, 0)
                    GameTooltip:AddLine(step.objective, 0.85, 0.88, 0.95, true)
                end
                if step.turnin and step.turnin ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(GetQBText("LabelTurnIn") .. ":", 1, 0.82, 0)
                    GameTooltip:AddLine(step.turnin, 0.80, 0.95, 0.80, true)
                end
                if step.id and tonumber(step.id) and tonumber(step.id) > 0 then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine(GetQBText("WowheadChainTip"), 0.85, 0.85, 0.85)
                end
                GameTooltip:Show()
            end)
            stepBtn:SetScript("OnLeave", function(selfBtn)
                GameTooltip:Hide()
                if isStepExpanded then
                    Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
                elseif isNextStep then
                    Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.16, 0.12, 0.06, 0.92 }, { 0.82, 0.55, 0.22, 0.85 })
                elseif step.completed then
                    Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, { 0.06, 0.09, 0.07, 0.85 }, { 0.20, 0.34, 0.22, 0.75 })
                else
                    Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
                end
            end)
            stepBtn:SetScript("OnClick", function(_, mouseBtn)
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                if mouseBtn == "RightButton" then
                    if step.id and tonumber(step.id) and tonumber(step.id) > 0 then
                        QuestBrowser:ShowWowheadLinkDialog(step.id, step.name)
                    end
                    return
                end
                if QuestBrowser.expandedChainStepKey == stepKey then
                    QuestBrowser.expandedChainStepKey = nil
                else
                    QuestBrowser.expandedChainStepKey = stepKey
                end
                QuestBrowser:RenderRightDetailPanel()
            end)

            y = y - 26

            -- Expanded inline detail box for this chain step (reused singleton)
            if isStepExpanded then
                local detailBox = pools.detailBox
                if not detailBox then
                    detailBox = CreateFrame("Frame", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    detailBox.l1 = detailBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    SafeSetFont(detailBox.l1, 9, "")
                    detailBox.t1 = detailBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    detailBox.t1:SetJustifyH("LEFT")
                    detailBox.t1:SetWordWrap(true)
                    SafeSetFont(detailBox.t1, 10, "")

                    detailBox.l2 = detailBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    SafeSetFont(detailBox.l2, 9, "")
                    detailBox.t2 = detailBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    detailBox.t2:SetJustifyH("LEFT")
                    detailBox.t2:SetWordWrap(true)
                    SafeSetFont(detailBox.t2, 10, "")

                    detailBox.l3 = detailBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    SafeSetFont(detailBox.l3, 9, "")
                    detailBox.t3 = detailBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    detailBox.t3:SetJustifyH("LEFT")
                    detailBox.t3:SetWordWrap(true)
                    SafeSetFont(detailBox.t3, 10, "")

                    detailBox.tEmpty = detailBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
                    detailBox.tEmpty:SetJustifyH("LEFT")
                    SafeSetFont(detailBox.tEmpty, 10, "")
                    pools.detailBox = detailBox
                end
                detailBox:ClearAllPoints()
                detailBox:SetPoint("TOPLEFT", child, "TOPLEFT", 6, y + 1)
                detailBox:SetWidth(w - 6)
                Utils.SetBackdrop(detailBox, Media.Backdrops.Small, Colors.Surface, Colors.Border)
                detailBox.l1:Hide(); detailBox.t1:Hide()
                detailBox.l2:Hide(); detailBox.t2:Hide()
                detailBox.l3:Hide(); detailBox.t3:Hide()
                detailBox.tEmpty:Hide()

                local dy = -6
                local dw = w - 18

                if step.pickup and step.pickup ~= "" then
                    detailBox.l1:ClearAllPoints()
                    detailBox.l1:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.l1:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    detailBox.l1:SetText(GetQBText("LabelPickup"))
                    detailBox.l1:Show()
                    dy = dy - 12
                    detailBox.t1:ClearAllPoints()
                    detailBox.t1:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.t1:SetWidth(dw)
                    detailBox.t1:SetTextColor(0.95, 0.95, 0.95, 1.0)
                    detailBox.t1:SetText(step.pickup)
                    detailBox.t1:Show()
                    dy = dy - math.max(13, math.ceil(detailBox.t1:GetStringHeight() or 13)) - 6
                end

                if step.objective and step.objective ~= "" then
                    detailBox.l2:ClearAllPoints()
                    detailBox.l2:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.l2:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    detailBox.l2:SetText(GetQBText("LabelObjective"))
                    detailBox.l2:Show()
                    dy = dy - 12
                    detailBox.t2:ClearAllPoints()
                    detailBox.t2:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.t2:SetWidth(dw)
                    detailBox.t2:SetTextColor(0.84, 0.88, 0.95, 1.0)
                    detailBox.t2:SetText(step.objective)
                    detailBox.t2:Show()
                    dy = dy - math.max(13, math.ceil(detailBox.t2:GetStringHeight() or 13)) - 6
                end

                if step.turnin and step.turnin ~= "" then
                    detailBox.l3:ClearAllPoints()
                    detailBox.l3:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.l3:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                    detailBox.l3:SetText(GetQBText("LabelTurnIn"))
                    detailBox.l3:Show()
                    dy = dy - 12
                    detailBox.t3:ClearAllPoints()
                    detailBox.t3:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.t3:SetWidth(dw)
                    detailBox.t3:SetTextColor(0.80, 0.95, 0.80, 1.0)
                    detailBox.t3:SetText(step.turnin)
                    detailBox.t3:Show()
                    dy = dy - math.max(13, math.ceil(detailBox.t3:GetStringHeight() or 13)) - 6
                end

                if not hasDetails then
                    detailBox.tEmpty:ClearAllPoints()
                    detailBox.tEmpty:SetPoint("TOPLEFT", detailBox, "TOPLEFT", 6, dy)
                    detailBox.tEmpty:SetWidth(dw)
                    detailBox.tEmpty:SetText(GetQBText("UnknownText"))
                    detailBox.tEmpty:Show()
                    dy = dy - 18
                end

                local boxH = math.max(24, math.abs(dy) + 2)
                detailBox:SetHeight(boxH)
                detailBox:Show()
                y = y - boxH - 4
            end
        end
        y = y - 6
    end

    -- 7. Rewards (XP / Money / Summary + Reward Item Cards)
    local staticRew = QuestData:GetStaticRewardSummary(q)
    local hasItems = q.rewardItems and #q.rewardItems > 0
    if staticRew or hasItems then
        Track(CreateSectionLabel(child, GetQBText("LabelRewards"), y, w))
        y = y - 16

        if staticRew then
            local parts = {}
            if staticRew.xp and staticRew.xp > 0 then
                parts[#parts + 1] = string.format("|cffb48aff%d XP|r", staticRew.xp)
            end
            if staticRew.money and staticRew.money > 0 then
                local mStr = FormatMoneyString(staticRew.money)
                if mStr then parts[#parts + 1] = mStr end
            end
            if staticRew.summaryText and staticRew.summaryText ~= "" then
                parts[#parts + 1] = "|cffdddddd" .. staticRew.summaryText .. "|r"
            end
            if #parts > 0 then
                local fs, h = CreateBodyText(child, table.concat(parts, "  •  "), y, w)
                Track(fs)
                y = y - h - 6
            end
        end

        if hasItems then
            local subLabel = q.rewardChoice and GetQBText("LabelRewardChoice") or GetQBText("LabelRewardFixed")
            local fs, h = CreateBodyText(child, subLabel, y, w, 0.72, 0.72, 0.76)
            Track(fs)
            y = y - h - 4

            for _, itemEntry in ipairs(q.rewardItems) do
                local card = Track(CreateRewardCard(child, itemEntry, w))
                card:SetPoint("TOPLEFT", child, "TOPLEFT", 0, y)
                y = y - 35
            end
            y = y - 4
        end
    end

    -- 8. Note (with automatic clickable OctoWoW DB links for referenced quest IDs like "(96335)")
    local noteText = QuestData:GetQuestField(q.id, "note", q.note)
    if noteText and noteText ~= "" then
        Track(CreateSectionLabel(child, GetQBText("LabelNote"), y, w))
        y = y - 15
        local fs, h = CreateBodyText(child, noteText, y, w, 0.78, 0.78, 0.82)
        Track(fs)
        y = y - h - 6

        local seenRef = {}
        for refIdStr in noteText:gmatch("%((%d%d%d%d+)%)") do
            local refID = tonumber(refIdStr)
            if refID and refID > 0 and not seenRef[refID] then
                seenRef[refID] = true
                local refName = QuestData:GetQuestField(refID, "name", nil)
                local refLabel = refName
                    and string.format("OctoWoW DB: %s (#%d)", refName, refID)
                    or string.format("OctoWoW DB: Quest #%d", refID)

                local refPool = pools.refBtns
                refPool.used = refPool.used + 1
                local refBtn = refPool.items[refPool.used]
                if not refBtn then
                    refBtn = CreateFrame("Button", nil, child, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
                    local rIcon = refBtn:CreateTexture(nil, "ARTWORK")
                    rIcon:SetSize(13, 13)
                    rIcon:SetPoint("LEFT", refBtn, "LEFT", 6, 0)
                    rIcon:SetTexture("Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\QuestIcon.tga")

                    local rLbl = refBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    rLbl:SetPoint("LEFT", rIcon, "RIGHT", 6, 0)
                    rLbl:SetPoint("RIGHT", refBtn, "RIGHT", -8, 0)
                    rLbl:SetJustifyH("LEFT")
                    rLbl:SetWordWrap(false)
                    SafeSetFont(rLbl, 10, "")
                    rLbl:SetTextColor(1.0, 0.84, 0.42, 1.0)
                    refBtn.rLbl = rLbl

                    refBtn:SetScript("OnEnter", function(selfBtn)
                        Utils.SetBorderColor(selfBtn, Colors.AccentGold)
                        Utils.SetBackgroundColor(selfBtn, { 0.22, 0.15, 0.08, 1.0 })
                        GameTooltip:SetOwner(selfBtn, "ANCHOR_LEFT")
                        GameTooltip:SetText(selfBtn._refName or ("Quest #" .. tostring(selfBtn._refID)), 1, 0.82, 0)
                        GameTooltip:AddLine(QuestBrowser:GetWowheadQuestURL(selfBtn._refID) or "", 0.45, 0.85, 1.0)
                        GameTooltip:AddLine(GetQBText("WowheadTip"), 0.85, 0.85, 0.85)
                        GameTooltip:Show()
                    end)
                    refBtn:SetScript("OnLeave", function(selfBtn)
                        Utils.SetBorderColor(selfBtn, { 0.56, 0.40, 0.20, 0.88 })
                        Utils.SetBackgroundColor(selfBtn, { 0.15, 0.10, 0.06, 0.92 })
                        GameTooltip:Hide()
                    end)
                    refBtn:SetScript("OnClick", function(selfBtn)
                        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                        QuestBrowser:ShowWowheadLinkDialog(selfBtn._refID, selfBtn._refName)
                    end)
                    refPool.items[refPool.used] = refBtn
                end

                refBtn._refID = refID
                refBtn._refName = refName
                refBtn:ClearAllPoints()
                refBtn:SetPoint("TOPLEFT", child, "TOPLEFT", 2, y)
                refBtn:SetSize(w - 4, 22)
                Utils.SetBackdrop(refBtn, Media.Backdrops.Small, { 0.15, 0.10, 0.06, 0.92 }, { 0.56, 0.40, 0.20, 0.88 })
                refBtn.rLbl:SetText(refLabel)
                refBtn:Show()
                y = y - 25
            end
        end
        y = y - 4
    end

    local prevScroll = (rp.DetailScroll and rp.DetailScroll.GetVerticalScroll and rp.DetailScroll:GetVerticalScroll()) or 0
    local sameQuest = (self.lastRenderedQuestID == q.id)
    self.lastRenderedQuestID = q.id

    local totalH = math.max(120, math.abs(y) + 12)
    child:SetHeight(totalH)
    local visH = (rp.DetailScroll and rp.DetailScroll:GetHeight()) or 320
    if visH <= 10 then visH = 320 end
    local needsScroll = Utils.UpdateScrollBar(rp.DetailScroll, totalH, visH)
    child:SetWidth(needsScroll and 286 or 296)
    if rp.DetailScroll and rp.DetailScroll.SetVerticalScroll then
        if sameQuest then
            local maxScroll = math.max(0, totalH - visH)
            rp.DetailScroll:SetVerticalScroll(math.min(prevScroll, maxScroll))
        else
            rp.DetailScroll:SetVerticalScroll(0)
        end
    end
end

-- =========================================================================
-- 9. Public Lifecycle API (Show, Hide, SelectCategory, RefreshTheme/Locale)
-- =========================================================================
function QuestBrowser:GetHeaderTitle()
    local catLabel = self:GetCategoryLabel(self.activeCategory or "all")
    return string.format("|cffffd100%s|r  |cff888888—  %s|r", GetQBText("ModuleTitle"), catLabel)
end

function QuestBrowser:UpdateHeaderTitle()
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if not contentFrame or not contentFrame.title then return end
    contentFrame.title:SetText(self:GetHeaderTitle())
end

function QuestBrowser:SelectCategory(catKey)
    if not catKey or catKey == "" then catKey = "all" end
    self.activeCategory = catKey
    if Prettier.SyncQuestsSubDropDown then
        Prettier:SyncQuestsSubDropDown(catKey)
    end
    if self:IsShown() then
        self:UpdateHeaderTitle()
        self:UpdateCategoryTabsVisuals()
        self:RefreshList()
    end
end

function QuestBrowser:IsShown()
    return (self.leftMainPanel and self.leftMainPanel:IsShown()) or false
end

function QuestBrowser:Show(optionalCategory)
    if not EnsureThemeRefs() then return end
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame
    local contentFrame = mainFrame.contentFrame

    -- Hide other custom modules first
    if Prettier.LevelZones and Prettier.LevelZones:IsShown() then
        Prettier.LevelZones:Hide()
    end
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
    if Prettier.MapFrame and Prettier.MapFrame:IsShown() then
        Prettier.MapFrame:Hide()
    end
    if Prettier.QuestFrame and Prettier.QuestFrame:IsShown() then
        Prettier.QuestFrame:Hide()
    end

    local leftPanel = self:Create()
    if not leftPanel or not self.rightDetailPanel then return end

    if optionalCategory and optionalCategory ~= "" then
        self.activeCategory = optionalCategory
    elseif not self.activeCategory then
        self.activeCategory = "all"
    end
    if not self.factionFilter then
        self.factionFilter = GetDefaultFactionFilter()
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

    self:UpdateCategoryTabsVisuals()
    self:UpdateFilterPillsVisuals()
    self:RefreshList()
    self:RenderRightDetailPanel()

    if Prettier.SyncQuestsSubDropDown then
        Prettier:SyncQuestsSubDropDown(self.activeCategory)
    end
    if Prettier.UpdateNavBackButton then
        Prettier:UpdateNavBackButton()
    end
end

function QuestBrowser:Hide()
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

function QuestBrowser:RefreshLocale()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    if self.leftMainPanel.searchPlaceholder then
        self.leftMainPanel.searchPlaceholder:SetText(GetQBText("SearchPlaceholder"))
    end
    if self.leftMainPanel.expandBtn and self.leftMainPanel.expandBtn.label then
        self.leftMainPanel.expandBtn.label:SetText(self.allExpanded and GetQBText("CollapseAll") or GetQBText("ExpandAll"))
    end
    self:UpdateCategoryTabsVisuals()
    self:UpdateFilterPillsVisuals()
    if self:IsShown() then
        self:UpdateHeaderTitle()
        self:RefreshList()
        self:RenderRightDetailPanel()
    end
end

function QuestBrowser:RefreshTheme()
    if not EnsureThemeRefs() then return end
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    Utils.SetBackdrop(self.leftMainPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    Utils.SetBackdrop(self.rightDetailPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    if self.rightDetailPanel.HeaderCard then
        Utils.SetBackdrop(self.rightDetailPanel.HeaderCard, Media.Backdrops.Row, Colors.ElementHover, Colors.Border)
    end
    if self.leftMainPanel.searchWrap then
        Utils.SetBackdrop(self.leftMainPanel.searchWrap, Media.Backdrops.Small, Colors.Surface, Colors.Border)
    end
    self:UpdateCategoryTabsVisuals()
    self:UpdateFilterPillsVisuals()
    if self.scrollFrame and self.scrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.scrollFrame.ScrollBar)
    end
    if self.rightDetailPanel.DetailScroll and self.rightDetailPanel.DetailScroll.ScrollBar then
        Utils.SkinScrollBar(self.rightDetailPanel.DetailScroll.ScrollBar)
    end
    if self:IsShown() then
        self:RefreshList()
        self:RenderRightDetailPanel()
    end
end

function Prettier:SkinQuestBrowser()
    if Prettier.QuestBrowser then
        Prettier.QuestBrowser:Create()
        Prettier.QuestBrowser:RefreshTheme()
    end
end

-- Live Quest Log & Completion Event Watcher (Debounced to avoid burst re-renders)
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("QUEST_LOG_UPDATE")
eventFrame:RegisterEvent("QUEST_TURNED_IN")
eventFrame:RegisterEvent("QUEST_ACCEPTED")
local pendingRefresh = false
eventFrame:SetScript("OnEvent", function()
    if not (QuestBrowser and QuestBrowser:IsShown()) then return end
    if pendingRefresh then return end
    pendingRefresh = true
    if C_Timer and C_Timer.After then
        C_Timer.After(0.05, function()
            pendingRefresh = false
            if QuestBrowser and QuestBrowser:IsShown() then
                QuestBrowser:RefreshList()
                QuestBrowser:RenderRightDetailPanel()
            end
        end)
    else
        pendingRefresh = false
        QuestBrowser:RefreshList()
        QuestBrowser:RenderRightDetailPanel()
    end
end)
