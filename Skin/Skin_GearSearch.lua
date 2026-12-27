-- AtlasLoot Prettier Journal - Gear Search ("Ausrüstungssuche") Module
-- Interactive Character Paperdoll UI with 3D DressUpModel, racial background,
-- clickable equipment slots, level-range & subtype filtering, and live DB search.
local addonName, Prettier = ...
if Prettier.GearSearch and Prettier.GearSearch.__loaded then return end

Prettier.GearSearch = Prettier.GearSearch or {}
local GearSearch = Prettier.GearSearch
GearSearch.__loaded = true

local Utils, Media, Colors
local function EnsureThemeRefs()
    Utils = Prettier.Utils
    Media = Prettier.Media
    Colors = Media and Media.Colors
    return Utils ~= nil and Media ~= nil and Colors ~= nil
end

-- Safe Classic API wrappers
local fnGetItemInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
local fnClientItemInstant = (C_Item and C_Item.GetItemInfoInstant) or _G.GetItemInfoInstant
-- OctoWoW : quand le client ne connaît pas un objet du serveur, on se sert du classement enregistré dans l'addon
local function fnGetItemInfoInstant(itemID)
    if fnClientItemInstant then
        local id, iType, iSubType, equipLoc, icon, classID, subClassID = fnClientItemInstant(itemID)
        if id then return id, iType, iSubType, equipLoc, icon, classID, subClassID end
    end
    local Octo = _G.AtlasLootJournal and _G.AtlasLootJournal.Octo
    if Octo and Octo.GetItemInstant then
        local id, iType, iSubType, equipLoc, icon, classID, subClassID = Octo.GetItemInstant(itemID)
        local fnSubName = (C_Item and C_Item.GetItemSubClassInfo) or _G.GetItemSubClassInfo
        if id and fnSubName then
            local ok, name = pcall(fnSubName, classID, subClassID)
            if ok and type(name) == "string" and name ~= "" then iSubType = name end
        end
        return id, iType, iSubType, equipLoc, icon, classID, subClassID
    end
end
local fnGetItemSubClassInfo = (C_Item and C_Item.GetItemSubClassInfo) or _G.GetItemSubClassInfo
local fnRequestLoadItemDataByID = C_Item and C_Item.RequestLoadItemDataByID

local QUALITY_COLORS_FALLBACK = {
    [0] = { 0.62, 0.62, 0.62 }, -- Poor
    [1] = { 1.00, 1.00, 1.00 }, -- Common
    [2] = { 0.12, 1.00, 0.00 }, -- Uncommon
    [3] = { 0.00, 0.44, 0.87 }, -- Rare
    [4] = { 0.64, 0.21, 0.93 }, -- Epic
    [5] = { 1.00, 0.50, 0.00 }, -- Legendary
    [6] = { 0.90, 0.80, 0.50 }, -- Artifact
    [7] = { 0.00, 0.80, 1.00 }, -- Heirloom
}

local function GetQualityRGB(quality)
    local q = quality or 1
    if C_Item and C_Item.GetItemQualityColor then
        local r, g, b = C_Item.GetItemQualityColor(q)
        if r and g and b then return r, g, b end
    end
    if _G.ITEM_QUALITY_COLORS and _G.ITEM_QUALITY_COLORS[q] then
        local c = _G.ITEM_QUALITY_COLORS[q]
        return c.r or 1, c.g or 1, c.b or 1
    end
    if _G.GetItemQualityColor then
        local r, g, b = _G.GetItemQualityColor(q)
        if r and g and b then return r, g, b end
    end
    local fb = QUALITY_COLORS_FALLBACK[q] or QUALITY_COLORS_FALLBACK[1]
    return fb[1], fb[2], fb[3]
end

-- =========================================================================
-- 1. 12-Language Localization Table
-- =========================================================================
local GEAR_LOCALES = {
    enUS = {
        ModuleTitle        = "Gear Search",
        ModuleSubtitle     = "Character Slot & Database Search",
        LevelClassFmt      = "Level %d, %s",
        AllSlots           = "All Slots",
        ResetPreview       = "Reset",
        ResetPreviewTip    = "Reset 3D model to your currently equipped gear",
        ModelHint          = "Drag to rotate  •  Ctrl-Click item to preview",
        MyLevelRange       = "My Level",
        MyLevelRangeFmt    = "Lvl %d-%d",
        AllLevels          = "All Levels",
        UsableOnly         = "My Class",
        UsableOnlyTip      = "Show only items usable by your class",
        AllTypes           = "All Types",
        SearchPlaceholder  = "Search item, type or source...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Req Lvl",
        SortQuality        = "Quality",
        SortName           = "Name",
        MatchesFmt         = "%d items",
        LoadingFmt         = "Loading... (%d%%)",
        NoResults          = "No matching items found for this filter.",
        SelectSlotHint     = "Click any slot on the character to filter.",
        EquippedLabel      = "Equipped:",
        EmptySlot          = "Empty",
        DbItemsCountFmt    = "%d items in database",
        ClickToFilterSlot  = "|cffffd100Left-Click:|r Search this slot",
        ClickToClearSlot   = "|cffffd100Left-Click:|r Show all slots",
        RowHintPreview     = "|cffffd100Ctrl-Click:|r Preview on 3D model",
        RowHintJump        = "|cffffd100Left-Click:|r Jump to source in Journal",
        RowHintShift       = "|cffffd100Shift-Click:|r Link in chat",
        RowHintWish        = "|cffffd100Right-Click:|r Wishlist menu",
        ReqLvlFmt          = "Req %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Dungeon / Raid",
        SrcCrafting        = "Crafting",
        SrcFactions        = "Faction",
        SrcPvP             = "PvP",
        SrcCollections     = "Collections",
        SrcCommerce        = "Commerce",
        -- Slot names
        SlotHEAD           = "Head",
        SlotNECK           = "Neck",
        SlotSHOULDER       = "Shoulder",
        SlotBACK           = "Back",
        SlotCHEST          = "Chest",
        SlotSHIRT          = "Shirt",
        SlotTABARD         = "Tabard",
        SlotWRIST          = "Wrist",
        SlotHANDS          = "Hands",
        SlotWAIST          = "Waist",
        SlotLEGS           = "Legs",
        SlotFEET           = "Feet",
        SlotFINGER         = "Finger",
        SlotTRINKET        = "Trinket",
        SlotMAINHAND       = "Main Hand",
        SlotOFFHAND        = "Off Hand",
        SlotRANGED         = "Ranged / Relic",
        SubRelic           = "Relic / Idol / Libram / Totem",
        SubHeldOffHand     = "Held In Off-hand",
        QualAll            = "All",
        Qual1              = "White",
        Qual2              = "Green",
        Qual3              = "Blue",
        Qual4              = "Epic",
        Qual5              = "Leg.",
        QualTipMulti       = "Click to toggle (multi-select)",
        SrcQuest           = "Quest",
        AllSources         = "All Sources",
        SourcesCountFmt    = "%d Sources",
    },
    deDE = {
        ModuleTitle        = "Ausrüstungssuche",
        ModuleSubtitle     = "Charakter-Slots & Datenbanksuche",
        LevelClassFmt      = "Stufe %d, %s",
        AllSlots           = "Alle Slots",
        ResetPreview       = "Reset",
        ResetPreviewTip    = "3D-Modell auf deine aktuell angelegte Ausrüstung zurücksetzen",
        ModelHint          = "Ziehen zum Drehen  •  Strg-Klick = Anprobe",
        MyLevelRange       = "Mein Level",
        MyLevelRangeFmt    = "Lvl %d-%d",
        AllLevels          = "Alle Level",
        UsableOnly         = "Meine Klasse",
        UsableOnlyTip      = "Nur Gegenstände anzeigen, die deine Klasse tragen kann",
        AllTypes           = "Alle Typen",
        SearchPlaceholder  = "Item, Typ oder Quelle suchen...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Stufe",
        SortQuality        = "Qualität",
        SortName           = "Name",
        MatchesFmt         = "%d Treffer",
        LoadingFmt         = "Lade... (%d%%)",
        NoResults          = "Keine passenden Gegenstände für diesen Filter gefunden.",
        SelectSlotHint     = "Klicke links auf einen Slot, um zu filtern.",
        EquippedLabel      = "Angelegt:",
        EmptySlot          = "Leer",
        DbItemsCountFmt    = "%d Gegenstände in Datenbank",
        ClickToFilterSlot  = "|cffffd100Linksklick:|r Diesen Slot durchsuchen",
        ClickToClearSlot   = "|cffffd100Linksklick:|r Alle Slots anzeigen",
        RowHintPreview     = "|cffffd100Strg-Klick:|r Am 3D-Modell anprobieren",
        RowHintJump        = "|cffffd100Linksklick:|r Zur Quelle im Journal springen",
        RowHintShift       = "|cffffd100Shift-Klick:|r Im Chat verlinken",
        RowHintWish        = "|cffffd100Rechtsklick:|r Wunschlisten-Menü",
        ReqLvlFmt          = "Ab %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Dungeon / Raid",
        SrcCrafting        = "Handwerk",
        SrcFactions        = "Fraktion",
        SrcPvP             = "PvP",
        SrcCollections     = "Sammlungen",
        SrcCommerce        = "Handelsbehörde",
        SlotHEAD           = "Kopf",
        SlotNECK           = "Hals",
        SlotSHOULDER       = "Schultern",
        SlotBACK           = "Rücken",
        SlotCHEST          = "Brust",
        SlotSHIRT          = "Hemd",
        SlotTABARD         = "Wappenrock",
        SlotWRIST          = "Handgelenke",
        SlotHANDS          = "Hände",
        SlotWAIST          = "Taille",
        SlotLEGS           = "Beine",
        SlotFEET           = "Füße",
        SlotFINGER         = "Finger",
        SlotTRINKET        = "Schmuck",
        SlotMAINHAND       = "Waffenhand",
        SlotOFFHAND        = "Nebenhand",
        SlotRANGED         = "Fernkampf / Relikt",
        SubRelic           = "Relikt / Götze / Buchband / Totem",
        SubHeldOffHand     = "In Schildhand geführt",
        QualAll            = "Alle",
        Qual1              = "Weiß",
        Qual2              = "Grün",
        Qual3              = "Blau",
        Qual4              = "Episch",
        Qual5              = "Leg.",
        QualTipMulti       = "Klicken zum Umschalten (Mehrfachauswahl)",
        SrcQuest           = "Quest",
        AllSources         = "Alle Quellen",
        SourcesCountFmt    = "%d Quellen",
    },
    frFR = {
        ModuleTitle        = "Recherche d'équipement",
        ModuleSubtitle     = "Emplacements & Base de données",
        LevelClassFmt      = "Niveau %d, %s",
        AllSlots           = "Tous les slots",
        ResetPreview       = "Réinit.",
        ResetPreviewTip    = "Réinitialiser le modèle 3D sur votre équipement actuel",
        ModelHint          = "Glisser pour pivoter  •  Ctrl-Clic = Essayer",
        MyLevelRange       = "Mon niveau",
        MyLevelRangeFmt    = "Niv. %d-%d",
        AllLevels          = "Tous niveaux",
        UsableOnly         = "Ma classe",
        UsableOnlyTip      = "Afficher uniquement les objets utilisables par votre classe",
        AllTypes           = "Tous types",
        SearchPlaceholder  = "Rechercher objet, type ou source...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Niv. req.",
        SortQuality        = "Qualité",
        SortName           = "Nom",
        MatchesFmt         = "%d objets",
        LoadingFmt         = "Chargement... (%d%%)",
        NoResults          = "Aucun objet trouvé pour ce filtre.",
        SelectSlotHint     = "Cliquez sur un emplacement du personnage pour filtrer.",
        EquippedLabel      = "Équipé :",
        EmptySlot          = "Vide",
        DbItemsCountFmt    = "%d objets dans la base",
        ClickToFilterSlot  = "|cffffd100Clic gauche :|r Filtrer cet emplacement",
        ClickToClearSlot   = "|cffffd100Clic gauche :|r Afficher tous les emplacements",
        RowHintPreview     = "|cffffd100Ctrl-Clic :|r Essayer sur le modèle 3D",
        RowHintJump        = "|cffffd100Clic gauche :|r Aller à la source",
        RowHintShift       = "|cffffd100Maj-Clic :|r Lier dans le chat",
        RowHintWish        = "|cffffd100Clic droit :|r Menu liste de souhaits",
        ReqLvlFmt          = "Niv %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Donjon / Raid",
        SrcCrafting        = "Artisanat",
        SrcFactions        = "Faction",
        SrcPvP             = "JcJ",
        SrcCollections     = "Collections",
        SrcCommerce        = "Commerce",
        SlotHEAD           = "Tête",
        SlotNECK           = "Cou",
        SlotSHOULDER       = "Épaules",
        SlotBACK           = "Dos",
        SlotCHEST          = "Torse",
        SlotSHIRT          = "Chemise",
        SlotTABARD         = "Tabard",
        SlotWRIST          = "Poignets",
        SlotHANDS          = "Mains",
        SlotWAIST          = "Taille",
        SlotLEGS           = "Jambes",
        SlotFEET           = "Pieds",
        SlotFINGER         = "Doigt",
        SlotTRINKET        = "Bijou",
        SlotMAINHAND       = "Main droite",
        SlotOFFHAND        = "Main gauche",
        SlotRANGED         = "À distance / Relique",
        SubRelic           = "Relique / Idole / Libram / Totem",
        SubHeldOffHand     = "Tenu en main gauche",
        QualAll            = "Tous",
        Qual1              = "Blanc",
        Qual2              = "Vert",
        Qual3              = "Bleu",
        Qual4              = "Épique",
        Qual5              = "Lég.",
        QualTipMulti       = "Cliquer pour basculer (sélection multiple)",
        SrcQuest           = "Quête",
        AllSources         = "Toutes sources",
        SourcesCountFmt    = "%d sources",
    },
    esES = {
        ModuleTitle        = "Buscador de equipo",
        ModuleSubtitle     = "Ranuras de personaje y base de datos",
        LevelClassFmt      = "Nivel %d, %s",
        AllSlots           = "Todas las ranuras",
        ResetPreview       = "Reiniciar",
        ResetPreviewTip    = "Restablecer el modelo 3D a tu equipo actual",
        ModelHint          = "Arrastra para girar  •  Ctrl-Clic = Probar",
        MyLevelRange       = "Mi nivel",
        MyLevelRangeFmt    = "Niv. %d-%d",
        AllLevels          = "Todos los niveles",
        UsableOnly         = "Mi clase",
        UsableOnlyTip      = "Mostrar solo objetos utilizables por tu clase",
        AllTypes           = "Todos los tipos",
        SearchPlaceholder  = "Buscar objeto, tipo o fuente...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Nivel",
        SortQuality        = "Calidad",
        SortName           = "Nombre",
        MatchesFmt         = "%d objetos",
        LoadingFmt         = "Cargando... (%d%%)",
        NoResults          = "No se encontraron objetos para este filtro.",
        SelectSlotHint     = "Haz clic en una ranura del personaje para filtrar.",
        EquippedLabel      = "Equipado:",
        EmptySlot          = "Vacío",
        DbItemsCountFmt    = "%d objetos en la base de datos",
        ClickToFilterSlot  = "|cffffd100Clic izquierdo:|r Buscar esta ranura",
        ClickToClearSlot   = "|cffffd100Clic izquierdo:|r Mostrar todas las ranuras",
        RowHintPreview     = "|cffffd100Ctrl-Clic:|r Probar en modelo 3D",
        RowHintJump        = "|cffffd100Clic izquierdo:|r Ir a la fuente",
        RowHintShift       = "|cffffd100Mayús-Clic:|r Enlazar en el chat",
        RowHintWish        = "|cffffd100Clic derecho:|r Menú lista de deseos",
        ReqLvlFmt          = "Niv %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Mazmorra / Banda",
        SrcCrafting        = "Profesiones",
        SrcFactions        = "Facción",
        SrcPvP             = "JcJ",
        SrcCollections     = "Colecciones",
        SrcCommerce        = "Comercio",
        SlotHEAD           = "Cabeza",
        SlotNECK           = "Cuello",
        SlotSHOULDER       = "Hombros",
        SlotBACK           = "Espalda",
        SlotCHEST          = "Pecho",
        SlotSHIRT          = "Camisa",
        SlotTABARD         = "Tabardo",
        SlotWRIST          = "Muñecas",
        SlotHANDS          = "Manos",
        SlotWAIST          = "Cintura",
        SlotLEGS           = "Piernas",
        SlotFEET           = "Pies",
        SlotFINGER         = "Dedo",
        SlotTRINKET        = "Abalorio",
        SlotMAINHAND       = "Mano principal",
        SlotOFFHAND        = "Mano secundaria",
        SlotRANGED         = "A distancia / Reliquia",
        SubRelic           = "Reliquia / Ídolo / Tratado / Tótem",
        SubHeldOffHand     = "Sostener con mano izq.",
        QualAll            = "Todos",
        Qual1              = "Blanco",
        Qual2              = "Verde",
        Qual3              = "Azul",
        Qual4              = "Épico",
        Qual5              = "Leg.",
        QualTipMulti       = "Clic para alternar (selección múltiple)",
        SrcQuest           = "Misión",
        AllSources         = "Todas fuentes",
        SourcesCountFmt    = "%d fuentes",
    },
    ptBR = {
        ModuleTitle        = "Busca de Equipamento",
        ModuleSubtitle     = "Espaços do Personagem e Banco de Dados",
        LevelClassFmt      = "Nível %d, %s",
        AllSlots           = "Todos os espaços",
        ResetPreview       = "Redefinir",
        ResetPreviewTip    = "Redefinir modelo 3D para seu equipamento atual",
        ModelHint          = "Arraste para girar  •  Ctrl-Clique = Provar",
        MyLevelRange       = "Meu nível",
        MyLevelRangeFmt    = "Nív. %d-%d",
        AllLevels          = "Todos os níveis",
        UsableOnly         = "Minha classe",
        UsableOnlyTip      = "Mostrar apenas itens utilizáveis pela sua classe",
        AllTypes           = "Todos os tipos",
        SearchPlaceholder  = "Buscar item, tipo ou fonte...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Nível",
        SortQuality        = "Qualidade",
        SortName           = "Nome",
        MatchesFmt         = "%d itens",
        LoadingFmt         = "Carregando... (%d%%)",
        NoResults          = "Nenhum item encontrado para este filtro.",
        SelectSlotHint     = "Clique em um espaço do personagem para filtrar.",
        EquippedLabel      = "Equipado:",
        EmptySlot          = "Vazio",
        DbItemsCountFmt    = "%d itens no banco de dados",
        ClickToFilterSlot  = "|cffffd100Clique esquerdo:|r Buscar este espaço",
        ClickToClearSlot   = "|cffffd100Clique esquerdo:|r Mostrar todos os espaços",
        RowHintPreview     = "|cffffd100Ctrl-Clique:|r Provar no modelo 3D",
        RowHintJump        = "|cffffd100Clique esquerdo:|r Ir para a fonte",
        RowHintShift       = "|cffffd100Shift-Clique:|r Linkar no chat",
        RowHintWish        = "|cffffd100Clique direito:|r Menu lista de desejos",
        ReqLvlFmt          = "Nív %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Masmorra / Raide",
        SrcCrafting        = "Profissões",
        SrcFactions        = "Facção",
        SrcPvP             = "JxJ",
        SrcCollections     = "Coleções",
        SrcCommerce        = "Comércio",
        SlotHEAD           = "Cabeça",
        SlotNECK           = "Pescoço",
        SlotSHOULDER       = "Ombros",
        SlotBACK           = "Costas",
        SlotCHEST          = "Torso",
        SlotSHIRT          = "Camisa",
        SlotTABARD         = "Tabardo",
        SlotWRIST          = "Pulsos",
        SlotHANDS          = "Mãos",
        SlotWAIST          = "Cintura",
        SlotLEGS           = "Pernas",
        SlotFEET           = "Pés",
        SlotFINGER         = "Dedo",
        SlotTRINKET        = "Berloque",
        SlotMAINHAND       = "Mão principal",
        SlotOFFHAND        = "Mão secundária",
        SlotRANGED         = "Longo alcance / Relíquia",
        SubRelic           = "Relíquia / Ídolo / Libram / Totem",
        SubHeldOffHand     = "Empunhado na mão sec.",
        QualAll            = "Todos",
        Qual1              = "Branco",
        Qual2              = "Verde",
        Qual3              = "Azul",
        Qual4              = "Épico",
        Qual5              = "Lend.",
        QualTipMulti       = "Clique para alternar (seleção múltipla)",
        SrcQuest           = "Missão",
        AllSources         = "Todas fontes",
        SourcesCountFmt    = "%d fontes",
    },
    itIT = {
        ModuleTitle        = "Ricerca Equipaggiamento",
        ModuleSubtitle     = "Slot Personaggio e Database",
        LevelClassFmt      = "Livello %d, %s",
        AllSlots           = "Tutti gli slot",
        ResetPreview       = "Ripristina",
        ResetPreviewTip    = "Ripristina il modello 3D al tuo equipaggiamento attuale",
        ModelHint          = "Trascina per ruotare  •  Ctrl-Clic = Prova",
        MyLevelRange       = "Il mio livello",
        MyLevelRangeFmt    = "Liv. %d-%d",
        AllLevels          = "Tutti i livelli",
        UsableOnly         = "La mia classe",
        UsableOnlyTip      = "Mostra solo oggetti utilizzabili dalla tua classe",
        AllTypes           = "Tutti i tipi",
        SearchPlaceholder  = "Cerca oggetto, tipo o fonte...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Livello",
        SortQuality        = "Qualità",
        SortName           = "Nome",
        MatchesFmt         = "%d oggetti",
        LoadingFmt         = "Caricamento... (%d%%)",
        NoResults          = "Nessun oggetto trovato per questo filtro.",
        SelectSlotHint     = "Clicca su uno slot del personaggio per filtrare.",
        EquippedLabel      = "Equipaggiato:",
        EmptySlot          = "Vuoto",
        DbItemsCountFmt    = "%d oggetti nel database",
        ClickToFilterSlot  = "|cffffd100Clic sinistro:|r Cerca questo slot",
        ClickToClearSlot   = "|cffffd100Clic sinistro:|r Mostra tutti gli slot",
        RowHintPreview     = "|cffffd100Ctrl-Clic:|r Prova sul modello 3D",
        RowHintJump        = "|cffffd100Clic sinistro:|r Vai alla fonte",
        RowHintShift       = "|cffffd100Maiusc-Clic:|r Collega in chat",
        RowHintWish        = "|cffffd100Clic destro:|r Menu lista dei desideri",
        ReqLvlFmt          = "Liv %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Spedizione / Incursione",
        SrcCrafting        = "Professioni",
        SrcFactions        = "Fazione",
        SrcPvP             = "PvP",
        SrcCollections     = "Collezioni",
        SrcCommerce        = "Commercio",
        SlotHEAD           = "Testa",
        SlotNECK           = "Collo",
        SlotSHOULDER       = "Spalle",
        SlotBACK           = "Schiena",
        SlotCHEST          = "Torso",
        SlotSHIRT          = "Camicia",
        SlotTABARD         = "Insegna",
        SlotWRIST          = "Polsi",
        SlotHANDS          = "Mani",
        SlotWAIST          = "Fianchi",
        SlotLEGS           = "Gambe",
        SlotFEET           = "Piedi",
        SlotFINGER         = "Dito",
        SlotTRINKET        = "Monile",
        SlotMAINHAND       = "Mano primaria",
        SlotOFFHAND        = "Mano secondaria",
        SlotRANGED         = "A distanza / Reliquia",
        SubRelic           = "Reliquia / Idolo / Libram / Totem",
        SubHeldOffHand     = "Accessorio mano sec.",
        QualAll            = "Tutti",
        Qual1              = "Bianco",
        Qual2              = "Verde",
        Qual3              = "Blu",
        Qual4              = "Epico",
        Qual5              = "Legg.",
        QualTipMulti       = "Clicca per attivare (selezione multipla)",
        SrcQuest           = "Missione",
        AllSources         = "Tutte fonti",
        SourcesCountFmt    = "%d fonti",
    },
    ruRU = {
        ModuleTitle        = "Поиск экипировки",
        ModuleSubtitle     = "Слоты персонажа и база данных",
        LevelClassFmt      = "Уровень %d, %s",
        AllSlots           = "Все слоты",
        ResetPreview       = "Сброс",
        ResetPreviewTip    = "Сбросить 3D-модель к текущей экипировке",
        ModelHint          = "Тяните для вращения  •  Ctrl-Клик = Примерка",
        MyLevelRange       = "Мой уровень",
        MyLevelRangeFmt    = "Ур. %d-%d",
        AllLevels          = "Все уровни",
        UsableOnly         = "Мой класс",
        UsableOnlyTip      = "Показать только предметы для вашего класса",
        AllTypes           = "Все типы",
        SearchPlaceholder  = "Поиск предмета, типа или источника...",
        SortILvl           = "iLvl",
        SortReqLvl         = "Уровень",
        SortQuality        = "Качество",
        SortName           = "Имя",
        MatchesFmt         = "%d предм.",
        LoadingFmt         = "Загрузка... (%d%%)",
        NoResults          = "Подходящих предметов не найдено.",
        SelectSlotHint     = "Нажмите на слот персонажа для фильтрации.",
        EquippedLabel      = "Надето:",
        EmptySlot          = "Пусто",
        DbItemsCountFmt    = "%d предметов в базе",
        ClickToFilterSlot  = "|cffffd100ЛКМ:|r Искать в этом слоте",
        ClickToClearSlot   = "|cffffd100ЛКМ:|r Показать все слоты",
        RowHintPreview     = "|cffffd100Ctrl-Клик:|r Примерить на 3D-модели",
        RowHintJump        = "|cffffd100ЛКМ:|r Перейти к источнику",
        RowHintShift       = "|cffffd100Shift-Клик:|r Ссылка в чат",
        RowHintWish        = "|cffffd100ПКМ:|r Меню списка желаемого",
        ReqLvlFmt          = "Ур. %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "Подземелье / Рейд",
        SrcCrafting        = "Ремесло",
        SrcFactions        = "Фракция",
        SrcPvP             = "PvP",
        SrcCollections     = "Коллекции",
        SrcCommerce        = "Торговля",
        SlotHEAD           = "Голова",
        SlotNECK           = "Шея",
        SlotSHOULDER       = "Плечи",
        SlotBACK           = "Спина",
        SlotCHEST          = "Грудь",
        SlotSHIRT          = "Рубашка",
        SlotTABARD         = "Гербовая накидка",
        SlotWRIST          = "Запястья",
        SlotHANDS          = "Кисти рук",
        SlotWAIST          = "Пояс",
        SlotLEGS           = "Ноги",
        SlotFEET           = "Ступни",
        SlotFINGER         = "Палец",
        SlotTRINKET        = "Аксессуар",
        SlotMAINHAND       = "Правая рука",
        SlotOFFHAND        = "Левая рука",
        SlotRANGED         = "Дальний бой / Реликвия",
        SubRelic           = "Реликвия / Идол / Манускрипт / Тотем",
        SubHeldOffHand     = "Левая рука",
        QualAll            = "Все",
        Qual1              = "Бел.",
        Qual2              = "Зел.",
        Qual3              = "Син.",
        Qual4              = "Эпик",
        Qual5              = "Лег.",
        QualTipMulti       = "Нажмите для выбора (мультивыбор)",
        SrcQuest           = "Задание",
        AllSources         = "Все источники",
        SourcesCountFmt    = "%d источн.",
    },
    koKR = {
        ModuleTitle        = "장비 검색",
        ModuleSubtitle     = "캐릭터 슬롯 및 데이터베이스 검색",
        LevelClassFmt      = "레벨 %d, %s",
        AllSlots           = "모든 슬롯",
        ResetPreview       = "초기화",
        ResetPreviewTip    = "3D 모델을 현재 장착 장비로 초기화",
        ModelHint          = "드래그하여 회전  •  Ctrl-클릭 = 미리보기",
        MyLevelRange       = "내 레벨대",
        MyLevelRangeFmt    = "레벨 %d-%d",
        AllLevels          = "모든 레벨",
        UsableOnly         = "내 직업만",
        UsableOnlyTip      = "내 직업이 착용 가능한 아이템만 표시",
        AllTypes           = "모든 유형",
        SearchPlaceholder  = "아이템, 유형 또는 출처 검색...",
        SortILvl           = "템렙",
        SortReqLvl         = "요구레벨",
        SortQuality        = "품질",
        SortName           = "이름",
        MatchesFmt         = "%d개 항목",
        LoadingFmt         = "불러오는 중... (%d%%)",
        NoResults          = "조건에 맞는 아이템이 없습니다.",
        SelectSlotHint     = "캐릭터 슬롯을 클릭하여 필터링하세요.",
        EquippedLabel      = "장착 중:",
        EmptySlot          = "비어 있음",
        DbItemsCountFmt    = "DB에 %d개 아이템",
        ClickToFilterSlot  = "|cffffd100좌클릭:|r 이 슬롯 검색",
        ClickToClearSlot   = "|cffffd100좌클릭:|r 모든 슬롯 보기",
        RowHintPreview     = "|cffffd100Ctrl-클릭:|r 3D 모델에 미리보기",
        RowHintJump        = "|cffffd100좌클릭:|r 도감 출처로 이동",
        RowHintShift       = "|cffffd100Shift-클릭:|r 채팅창에 링크",
        RowHintWish        = "|cffffd100우클릭:|r 위시리스트 메뉴",
        ReqLvlFmt          = "요구 %d",
        ILvlFmt            = "iLvl %d",
        SrcDungeons        = "던전 / 공격대",
        SrcCrafting        = "전문 기술",
        SrcFactions        = "평판",
        SrcPvP             = "PvP",
        SrcCollections     = "수집품",
        SrcCommerce        = "상업청",
        SlotHEAD           = "머리",
        SlotNECK           = "목",
        SlotSHOULDER       = "어깨",
        SlotBACK           = "등",
        SlotCHEST          = "가슴",
        SlotSHIRT          = "속옷",
        SlotTABARD         = "휘장",
        SlotWRIST          = "손목",
        SlotHANDS          = "손",
        SlotWAIST          = "허리",
        SlotLEGS           = "다리",
        SlotFEET           = "발",
        SlotFINGER         = "손가락",
        SlotTRINKET        = "장신구",
        SlotMAINHAND       = "주장비",
        SlotOFFHAND        = "보조장비",
        SlotRANGED         = "원거리 / 성물",
        SubRelic           = "성물 / 우상 / 성서 / 토템",
        SubHeldOffHand     = "보조장비",
        QualAll            = "전체",
        Qual1              = "일반",
        Qual2              = "고급",
        Qual3              = "희귀",
        Qual4              = "영웅",
        Qual5              = "전설",
        QualTipMulti       = "클릭하여 전환 (다중 선택)",
        SrcQuest           = "퀘스트",
        AllSources         = "모든 출처",
        SourcesCountFmt    = "출처 %d개",
    },
    zhCN = {
        ModuleTitle        = "装备搜索",
        ModuleSubtitle     = "角色部位与数据库检索",
        LevelClassFmt      = "等级 %d, %s",
        AllSlots           = "全部部位",
        ResetPreview       = "重置",
        ResetPreviewTip    = "将3D模型重置为当前装备",
        ModelHint          = "拖动旋转  •  Ctrl-点击试穿",
        MyLevelRange       = "我的等级",
        MyLevelRangeFmt    = "%d-%d级",
        AllLevels          = "全部等级",
        UsableOnly         = "仅本职业",
        UsableOnlyTip      = "仅显示当前职业可装备的物品",
        AllTypes           = "全部类型",
        SearchPlaceholder  = "搜索物品、类型或来源...",
        SortILvl           = "装等",
        SortReqLvl         = "需要等级",
        SortQuality        = "品质",
        SortName           = "名称",
        MatchesFmt         = "%d 件物品",
        LoadingFmt         = "加载中... (%d%%)",
        NoResults          = "未找到符合条件的物品。",
        SelectSlotHint     = "点击左侧角色装备栏位进行筛选。",
        EquippedLabel      = "已装备：",
        EmptySlot          = "空",
        DbItemsCountFmt    = "数据库共 %d 件装备",
        ClickToFilterSlot  = "|cffffd100左键点击：|r 检索此部位",
        ClickToClearSlot   = "|cffffd100左键点击：|r 显示全部部位",
        RowHintPreview     = "|cffffd100Ctrl-点击：|r 在3D模型上试穿",
        RowHintJump        = "|cffffd100左键点击：|r 跳转至掉落来源",
        RowHintShift       = "|cffffd100Shift-点击：|r 发送到聊天框",
        RowHintWish        = "|cffffd100右键点击：|r 愿望清单菜单",
        ReqLvlFmt          = "需%d级",
        ILvlFmt            = "装等 %d",
        SrcDungeons        = "地下城 / 团队",
        SrcCrafting        = "专业制造",
        SrcFactions        = "声望",
        SrcPvP             = "PvP",
        SrcCollections     = "藏品",
        SrcCommerce        = "商务局",
        SlotHEAD           = "头部",
        SlotNECK           = "颈部",
        SlotSHOULDER       = "肩部",
        SlotBACK           = "背部",
        SlotCHEST          = "胸部",
        SlotSHIRT          = "衬衣",
        SlotTABARD         = "战袍",
        SlotWRIST          = "手腕",
        SlotHANDS          = "手部",
        SlotWAIST          = "腰部",
        SlotLEGS           = "腿部",
        SlotFEET           = "脚部",
        SlotFINGER         = "手指",
        SlotTRINKET        = "饰品",
        SlotMAINHAND       = "主手",
        SlotOFFHAND        = "副手",
        SlotRANGED         = "远程 / 圣物",
        SubRelic           = "圣物 / 神像 / 圣契 / 图腾",
        SubHeldOffHand     = "副手物品",
        QualAll            = "全部",
        Qual1              = "普通",
        Qual2              = "优秀",
        Qual3              = "精良",
        Qual4              = "史诗",
        Qual5              = "传说",
        QualTipMulti       = "点击切换（支持多选）",
        SrcQuest           = "任务",
        AllSources         = "全部来源",
        SourcesCountFmt    = "%d 个来源",
    },
    zhTW = {
        ModuleTitle        = "裝備搜尋",
        ModuleSubtitle     = "角色部位與資料庫檢索",
        LevelClassFmt      = "等級 %d, %s",
        AllSlots           = "全部部位",
        ResetPreview       = "重置",
        ResetPreviewTip    = "將3D模型重置為目前裝備",
        ModelHint          = "拖動旋轉  •  Ctrl-點擊試穿",
        MyLevelRange       = "我的等級",
        MyLevelRangeFmt    = "%d-%d級",
        AllLevels          = "全部等級",
        UsableOnly         = "僅本職業",
        UsableOnlyTip      = "僅顯示目前職業可裝備的物品",
        AllTypes           = "全部類型",
        SearchPlaceholder  = "搜尋物品、類型或來源...",
        SortILvl           = "裝等",
        SortReqLvl         = "需要等級",
        SortQuality        = "品質",
        SortName           = "名稱",
        MatchesFmt         = "%d 件物品",
        LoadingFmt         = "載入中... (%d%%)",
        NoResults          = "未找到符合條件的物品。",
        SelectSlotHint     = "點擊左側角色裝備欄位進行篩選。",
        EquippedLabel      = "已裝備：",
        EmptySlot          = "空",
        DbItemsCountFmt    = "資料庫共 %d 件裝備",
        ClickToFilterSlot  = "|cffffd100左鍵點擊：|r 檢索此部位",
        ClickToClearSlot   = "|cffffd100左鍵點擊：|r 顯示全部部位",
        RowHintPreview     = "|cffffd100Ctrl-點擊：|r 在3D模型上試穿",
        RowHintJump        = "|cffffd100左鍵點擊：|r 跳轉至掉落來源",
        RowHintShift       = "|cffffd100Shift-點擊：|r 發送到聊天框",
        RowHintWish        = "|cffffd100右鍵點擊：|r 願望清單選單",
        ReqLvlFmt          = "需%d級",
        ILvlFmt            = "裝等 %d",
        SrcDungeons        = "地城 / 團隊",
        SrcCrafting        = "專業製造",
        SrcFactions        = "聲望",
        SrcPvP             = "PvP",
        SrcCollections     = "收藏",
        SrcCommerce        = "商務局",
        SlotHEAD           = "頭部",
        SlotNECK           = "頸部",
        SlotSHOULDER       = "肩部",
        SlotBACK           = "背部",
        SlotCHEST          = "胸部",
        SlotSHIRT          = "襯衣",
        SlotTABARD         = "外袍",
        SlotWRIST          = "手腕",
        SlotHANDS          = "手部",
        SlotWAIST          = "腰部",
        SlotLEGS           = "腿部",
        SlotFEET           = "腳部",
        SlotFINGER         = "手指",
        SlotTRINKET        = "飾品",
        SlotMAINHAND       = "主手",
        SlotOFFHAND        = "副手",
        SlotRANGED         = "遠程 / 聖物",
        SubRelic           = "聖物 / 神像 / 聖契 / 圖騰",
        SubHeldOffHand     = "副手物品",
        QualAll            = "全部",
        Qual1              = "普通",
        Qual2              = "優秀",
        Qual3              = "精良",
        Qual4              = "史詩",
        Qual5              = "傳說",
        QualTipMulti       = "點擊切換（支援多選）",
        SrcQuest           = "任務",
        AllSources         = "全部來源",
        SourcesCountFmt    = "%d 個來源",
    },
}
GEAR_LOCALES.enGB = GEAR_LOCALES.enUS
GEAR_LOCALES.esMX = GEAR_LOCALES.esES

local function GetGearLocale()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    return GEAR_LOCALES[loc] or GEAR_LOCALES.enUS
end

-- =========================================================================
-- 2. Paperdoll Slot Definitions & EquipLoc Mapping
-- =========================================================================
local PAPERDOLL_SLOTS = {
    -- Left column (8)
    { key = "HEAD",     invName = "HeadSlot",          slotId = 1,  col = "LEFT",   idx = 1, labelKey = "SlotHEAD",     icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Head",          isArmor = true },
    { key = "NECK",     invName = "NeckSlot",          slotId = 2,  col = "LEFT",   idx = 2, labelKey = "SlotNECK",     icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Neck" },
    { key = "SHOULDER", invName = "ShoulderSlot",      slotId = 3,  col = "LEFT",   idx = 3, labelKey = "SlotSHOULDER", icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Shoulder",      isArmor = true },
    { key = "BACK",     invName = "BackSlot",          slotId = 15, col = "LEFT",   idx = 4, labelKey = "SlotBACK",     icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Chest" },
    { key = "CHEST",    invName = "ChestSlot",         slotId = 5,  col = "LEFT",   idx = 5, labelKey = "SlotCHEST",    icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Chest",         isArmor = true },
    { key = "SHIRT",    invName = "ShirtSlot",         slotId = 4,  col = "LEFT",   idx = 6, labelKey = "SlotSHIRT",    icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Shirt" },
    { key = "TABARD",   invName = "TabardSlot",        slotId = 19, col = "LEFT",   idx = 7, labelKey = "SlotTABARD",   icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Tabard" },
    { key = "WRIST",    invName = "WristSlot",         slotId = 9,  col = "LEFT",   idx = 8, labelKey = "SlotWRIST",    icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Wrists",        isArmor = true },
    -- Right column (8)
    { key = "HANDS",    invName = "HandsSlot",         slotId = 10, col = "RIGHT",  idx = 1, labelKey = "SlotHANDS",    icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Hands",         isArmor = true },
    { key = "WAIST",    invName = "WaistSlot",         slotId = 6,  col = "RIGHT",  idx = 2, labelKey = "SlotWAIST",    icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Waist",         isArmor = true },
    { key = "LEGS",     invName = "LegsSlot",          slotId = 7,  col = "RIGHT",  idx = 3, labelKey = "SlotLEGS",     icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Legs",          isArmor = true },
    { key = "FEET",     invName = "FeetSlot",          slotId = 8,  col = "RIGHT",  idx = 4, labelKey = "SlotFEET",     icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Feet",          isArmor = true },
    { key = "FINGER",   invName = "Finger0Slot",       slotId = 11, col = "RIGHT",  idx = 5, labelKey = "SlotFINGER",   icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Finger",        btnKey = "FINGER1" },
    { key = "FINGER",   invName = "Finger1Slot",       slotId = 12, col = "RIGHT",  idx = 6, labelKey = "SlotFINGER",   icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Finger",        btnKey = "FINGER2" },
    { key = "TRINKET",  invName = "Trinket0Slot",      slotId = 13, col = "RIGHT",  idx = 7, labelKey = "SlotTRINKET",  icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Trinket",       btnKey = "TRINKET1" },
    { key = "TRINKET",  invName = "Trinket1Slot",      slotId = 14, col = "RIGHT",  idx = 8, labelKey = "SlotTRINKET",  icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Trinket",       btnKey = "TRINKET2" },
    -- Bottom row (3)
    { key = "MAINHAND", invName = "MainHandSlot",      slotId = 16, col = "BOTTOM", idx = 1, labelKey = "SlotMAINHAND", icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-MainHand",      isWeapon = true },
    { key = "OFFHAND",  invName = "SecondaryHandSlot", slotId = 17, col = "BOTTOM", idx = 2, labelKey = "SlotOFFHAND",  icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-SecondaryHand", isOffHand = true },
    { key = "RANGED",   invName = "RangedSlot",        slotId = 18, col = "BOTTOM", idx = 3, labelKey = "SlotRANGED",   icon = "Interface\\PaperDoll\\UI-PaperDoll-Slot-Ranged",        isRanged = true },
}

local SLOT_DEF_BY_KEY = {}
for _, def in ipairs(PAPERDOLL_SLOTS) do
    if not SLOT_DEF_BY_KEY[def.key] then
        SLOT_DEF_BY_KEY[def.key] = def
    end
end

local SUBDROPDOWN_SLOT_ORDER = {
    "ALL", "HEAD", "NECK", "SHOULDER", "BACK", "CHEST", "WRIST",
    "HANDS", "WAIST", "LEGS", "FEET", "FINGER", "TRINKET",
    "MAINHAND", "OFFHAND", "RANGED", "SHIRT", "TABARD",
}

local SUBDROPDOWN_SLOT_ICONS = {
    ALL      = "Interface\\Icons\\INV_Chest_Plate06",
    HEAD     = "Interface\\Icons\\INV_Helmet_08",
    NECK     = "Interface\\Icons\\INV_Jewelry_Necklace_07",
    SHOULDER = "Interface\\Icons\\INV_Shoulder_23",
    BACK     = "Interface\\Icons\\INV_Misc_Cape_18",
    CHEST    = "Interface\\Icons\\INV_Chest_Chain_03",
    WRIST    = "Interface\\Icons\\INV_Bracer_07",
    HANDS    = "Interface\\Icons\\INV_Gauntlets_05",
    WAIST    = "Interface\\Icons\\INV_Belt_04",
    LEGS     = "Interface\\Icons\\INV_Pants_03",
    FEET     = "Interface\\Icons\\INV_Boots_05",
    FINGER   = "Interface\\Icons\\INV_Jewelry_Ring_03",
    TRINKET  = "Interface\\Icons\\INV_Jewelry_Talisman_07",
    MAINHAND = "Interface\\Icons\\INV_Sword_39",
    OFFHAND  = "Interface\\Icons\\INV_Shield_06",
    RANGED   = "Interface\\Icons\\INV_Weapon_Bow_07",
    SHIRT    = "Interface\\Icons\\INV_Shirt_05",
    TABARD   = "Interface\\Icons\\INV_Shirt_GuildTabard_01",
}

-- Map WoW itemEquipLoc -> list of paperdoll slot keys
local EQUIP_LOC_TO_SLOTS = {
    INVTYPE_HEAD           = { "HEAD" },
    INVTYPE_NECK           = { "NECK" },
    INVTYPE_SHOULDER       = { "SHOULDER" },
    INVTYPE_CLOAK          = { "BACK" },
    INVTYPE_CHEST          = { "CHEST" },
    INVTYPE_ROBE           = { "CHEST" },
    INVTYPE_BODY           = { "SHIRT" },
    INVTYPE_TABARD         = { "TABARD" },
    INVTYPE_WRIST          = { "WRIST" },
    INVTYPE_HAND           = { "HANDS" },
    INVTYPE_WAIST          = { "WAIST" },
    INVTYPE_LEGS           = { "LEGS" },
    INVTYPE_FEET           = { "FEET" },
    INVTYPE_FINGER         = { "FINGER" },
    INVTYPE_TRINKET        = { "TRINKET" },
    INVTYPE_WEAPON         = { "MAINHAND", "OFFHAND" },
    INVTYPE_2HWEAPON       = { "MAINHAND" },
    INVTYPE_WEAPONMAINHAND = { "MAINHAND" },
    INVTYPE_WEAPONOFFHAND  = { "OFFHAND" },
    INVTYPE_SHIELD         = { "OFFHAND" },
    INVTYPE_HOLDABLE       = { "OFFHAND" },
    INVTYPE_RANGED         = { "RANGED" },
    INVTYPE_RANGEDRIGHT    = { "RANGED" },
    INVTYPE_THROWN         = { "RANGED" },
    INVTYPE_RELIC          = { "RANGED" },
}

local CLASS_ARMOR = Enum and Enum.ItemClass and Enum.ItemClass.Armor or 4
local CLASS_WEAPON = Enum and Enum.ItemClass and Enum.ItemClass.Weapon or 2

local ARMOR_SUBTYPES = { 1, 2, 3, 4 } -- Cloth, Leather, Mail, Plate
local MAINHAND_SUBTYPES = { 15, 7, 8, 0, 1, 4, 5, 6, 10, 13, 20 } -- Dagger, 1H Sword, 2H Sword, 1H Axe, 2H Axe, 1H Mace, 2H Mace, Polearm, Staff, Fist, Fishing Pole
local OFFHAND_SUBTYPES = {
    { classID = CLASS_ARMOR,  subClassID = 6 },               -- Shield
    { classID = CLASS_ARMOR,  subClassID = 0, equipLoc = "INVTYPE_HOLDABLE" }, -- Held in Off-hand
    { classID = CLASS_WEAPON, subClassID = 15 },              -- Dagger
    { classID = CLASS_WEAPON, subClassID = 7 },               -- 1H Sword
    { classID = CLASS_WEAPON, subClassID = 0 },               -- 1H Axe
    { classID = CLASS_WEAPON, subClassID = 4 },               -- 1H Mace
    { classID = CLASS_WEAPON, subClassID = 13 },              -- Fist
}
local RANGED_SUBTYPES = {
    { classID = CLASS_WEAPON, subClassID = 2 },               -- Bow
    { classID = CLASS_WEAPON, subClassID = 3 },               -- Gun
    { classID = CLASS_WEAPON, subClassID = 18 },              -- Crossbow
    { classID = CLASS_WEAPON, subClassID = 19 },              -- Wand
    { classID = CLASS_WEAPON, subClassID = 16 },              -- Thrown
    { classID = CLASS_ARMOR,  subClassID = -1, equipLoc = "INVTYPE_RELIC" }, -- Relic/Idol/Libram/Totem
}

-- =========================================================================
-- 3. Module State
-- =========================================================================
GearSearch.selectedSlot = "ALL"
GearSearch.levelMode = "MY_RANGE" -- "MY_RANGE" or "ALL"
GearSearch.usableOnly = true
GearSearch.selectedSubtype = "ALL" -- "ALL" or "C:S" or "LOC:INVTYPE_..."
GearSearch.selectedQualities = {} -- empty = All; keys 1..5 = true for multi-select
GearSearch.selectedSources = {} -- empty = All; keys = srcKey ("SrcDungeons", "SrcQuest", ...)
GearSearch.searchText = ""
GearSearch.sortMode = "ILVL" -- "ILVL", "REQLVL", "QUALITY", "NAME"
GearSearch.selectedItemID = nil
GearSearch.rowPool = {}

GearSearch.dbIndexed = false
GearSearch.allItems = {}
GearSearch.itemsBySlot = {}
GearSearch.itemByID = {}
GearSearch.pendingLoadQueue = {}
GearSearch.pendingLoadSet = {}
GearSearch.requestedItemSet = {}
GearSearch.loadTickerActive = false
GearSearch.refreshTimer = nil

local SORT_ORDER = { "ILVL", "REQLVL", "QUALITY", "NAME" }

function GearSearch:GetSlotLabel(slotKey)
    local L = GetGearLocale()
    if not slotKey or slotKey == "ALL" then
        return L.AllSlots or "All Slots"
    end
    local def = SLOT_DEF_BY_KEY[slotKey]
    if def and def.labelKey and L[def.labelKey] then
        return L[def.labelKey]
    end
    return slotKey
end

function GearSearch:GetSubDropDownOrder()
    return SUBDROPDOWN_SLOT_ORDER
end

function GearSearch:GetSubDropDownIcons()
    return SUBDROPDOWN_SLOT_ICONS
end

-- =========================================================================
-- 4. Fast AtlasLoot ItemDB Indexer (Synchronous Instant Metadata)
-- =========================================================================
local SCAN_MODULES = {
    { id = "AtlasLootJournal_DungeonsAndRaids",  srcKey = "SrcDungeons",    prio = 1 },
    { id = "AtlasLootJournal_Factions",          srcKey = "SrcFactions",    prio = 2 },
    { id = "AtlasLootJournal_Crafting",          srcKey = "SrcCrafting",    prio = 3 },
    { id = "AtlasLootJournal_PvP",               srcKey = "SrcPvP",         prio = 4 },
    { id = "AtlasLootJournal_Collections",       srcKey = "SrcCollections", prio = 5 },
    { id = "AtlasLootJournal_CommerceAuthority", srcKey = "SrcCommerce",    prio = 6 },
}

local function CleanDisplayText(txt)
    if type(txt) ~= "string" then return "" end
    txt = txt:gsub("|c%x%x%x%x%x%x%x%x", "")
    txt = txt:gsub("|r", "")
    txt = txt:gsub("|T.-|t", "")
    txt = txt:gsub("^%s+", ""):gsub("%s+$", "")
    return txt
end

local function SafeResolveName(obj, fallback)
    if not obj then return fallback or "" end
    if type(obj) == "string" then return CleanDisplayText(obj) end
    if type(obj) == "table" and obj.GetName then
        local ok, res = pcall(obj.GetName, obj)
        if ok and type(res) == "string" and res ~= "" then
            return CleanDisplayText(res)
        end
    end
    return fallback or ""
end

function GearSearch:BuildIndex()
    if self.dbIndexed then return end
    local AtlasLoot = _G.AtlasLootJournal
    local ItemDB = AtlasLoot and AtlasLoot.ItemDB
    local Storage = ItemDB and ItemDB.Storage
    if not Storage then return end

    local Profession = AtlasLoot.Data and AtlasLoot.Data.Profession

    wipe(self.allItems)
    wipe(self.itemsBySlot)
    wipe(self.itemByID)

    for _, slotKey in ipairs(SUBDROPDOWN_SLOT_ORDER) do
        self.itemsBySlot[slotKey] = {}
    end

    for _, modMeta in ipairs(SCAN_MODULES) do
        local modData = Storage[modMeta.id]
        if type(modData) == "table" then
            for instKey, instTable in pairs(modData) do
                if type(instKey) == "string" and instKey:sub(1, 2) ~= "__" and type(instTable) == "table" and type(instTable.items) == "table" then
                    local instName = SafeResolveName(instTable, instKey)
                    local instTableType = instTable.TableType
                    local isCraftingMod = (modMeta.id == "AtlasLootJournal_Crafting")

                    for bossIdx, bossTable in ipairs(instTable.items) do
                        if type(bossTable) == "table" and not bossTable.IgnoreAsSource then
                            local bossName = ""
                            if instTable.GetNameForItemTable then
                                local ok, bn = pcall(instTable.GetNameForItemTable, instTable, bossIdx)
                                if ok and type(bn) == "string" then
                                    bossName = CleanDisplayText(bn)
                                end
                            end
                            if bossName == "" then
                                bossName = CleanDisplayText(bossTable.name or "")
                            end

                            local bossTableType = bossTable.TableType or instTableType
                            local isProfTable = isCraftingMod
                            if type(bossTableType) == "number" and modData.__atlaslootdata and modData.__atlaslootdata.itemTableType then
                                local tt = modData.__atlaslootdata.itemTableType[bossTableType]
                                if type(tt) == "table" and tt[1] == "Profession" then
                                    isProfTable = true
                                end
                            end

                            for diffKey, diffTable in pairs(bossTable) do
                                if type(diffKey) == "number" and type(diffTable) == "table" then
                                    for _, row in ipairs(diffTable) do
                                        if type(row) == "table" and row[2] then
                                            local rawId = row[2]
                                            local itemID = nil

                                            if type(rawId) == "number" and rawId > 0 then
                                                if isProfTable and Profession and Profession.GetCreatedItemID then
                                                    itemID = Profession.GetCreatedItemID(rawId)
                                                    if not itemID then
                                                        -- Some crafting entries already use direct itemIDs
                                                        local _, _, _, eq = fnGetItemInfoInstant(rawId)
                                                        if eq and EQUIP_LOC_TO_SLOTS[eq] then
                                                            itemID = rawId
                                                        end
                                                    end
                                                else
                                                    itemID = rawId
                                                end
                                            elseif type(rawId) == "string" then
                                                local num = tonumber(rawId:match("^i(%d+)$") or rawId:match("item:(%d+)"))
                                                if num and num > 0 then
                                                    itemID = num
                                                end
                                            end

                                            if itemID and not self.itemByID[itemID] and fnGetItemInfoInstant then
                                                local _, _, itemSubType, itemEquipLoc, icon, classID, subClassID = fnGetItemInfoInstant(itemID)
                                                local targetSlots = itemEquipLoc and EQUIP_LOC_TO_SLOTS[itemEquipLoc]
                                                if targetSlots then
                                                    local srcText = instName
                                                    if bossName ~= "" and bossName ~= instName then
                                                        srcText = (instName ~= "" and (instName .. " — " .. bossName)) or bossName
                                                    end
                                                    local entry = {
                                                        itemID      = itemID,
                                                        equipLoc    = itemEquipLoc,
                                                        slots       = targetSlots,
                                                        icon        = icon or 134400,
                                                        classID     = classID or 0,
                                                        subClassID  = subClassID or 0,
                                                        subTypeName = itemSubType or "",
                                                        module      = modMeta.id,
                                                        srcKey      = modMeta.srcKey,
                                                        instance    = instKey,
                                                        boss        = bossIdx,
                                                        diff        = diffKey,
                                                        sourceText  = srcText,
                                                        -- Lazy-populated from GetItemInfo
                                                        name        = nil,
                                                        link        = nil,
                                                        quality     = nil,
                                                        iLvl        = nil,
                                                        reqLvl      = nil,
                                                        cached      = false,
                                                    }
                                                    self.itemByID[itemID] = entry
                                                    self.allItems[#self.allItems + 1] = entry
                                                    self.itemsBySlot.ALL[#self.itemsBySlot.ALL + 1] = entry
                                                    for i = 1, #targetSlots do
                                                        local sk = targetSlots[i]
                                                        if self.itemsBySlot[sk] then
                                                            self.itemsBySlot[sk][#self.itemsBySlot[sk] + 1] = entry
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- Also index all Dungeon & Raid Quest Rewards from Prettier.QuestData
    local QD = Prettier.QuestData
    local instQuests = QD and QD.INSTANCE_QUESTS
    local dnrStorage = Storage["AtlasLootJournal_DungeonsAndRaids"]
    if type(instQuests) == "table" and fnGetItemInfoInstant then
        local L = GetGearLocale()
        local questPrefix = L.SrcQuest or "Quest"
        local getQuestTitle = QD.GetLocalizedTitle
        for instKey, qList in pairs(instQuests) do
            if type(qList) == "table" then
                local instObj = dnrStorage and dnrStorage[instKey]
                local instName = SafeResolveName(instObj, instKey)
                for _, q in ipairs(qList) do
                    if type(q) == "table" and type(q.rewardItems) == "table" then
                        local qName = (getQuestTitle and getQuestTitle(q)) or q.name or ""
                        local qReq = tonumber(q.requires) or tonumber(q.level) or 0
                        for _, ri in ipairs(q.rewardItems) do
                            local itemID = type(ri) == "table" and tonumber(ri[1]) or tonumber(ri)
                            if itemID and itemID > 0 and not self.itemByID[itemID] then
                                local _, _, itemSubType, itemEquipLoc, icon, classID, subClassID = fnGetItemInfoInstant(itemID)
                                local targetSlots = itemEquipLoc and EQUIP_LOC_TO_SLOTS[itemEquipLoc]
                                if targetSlots then
                                    local srcText = questPrefix .. ": " .. instName
                                    if qName ~= "" then
                                        srcText = srcText .. " — " .. CleanDisplayText(qName)
                                    end
                                    local entry = {
                                        itemID       = itemID,
                                        equipLoc     = itemEquipLoc,
                                        slots        = targetSlots,
                                        icon         = icon or 134400,
                                        classID      = classID or 0,
                                        subClassID   = subClassID or 0,
                                        subTypeName  = itemSubType or "",
                                        module       = "AtlasLootJournal_DungeonsAndRaids",
                                        srcKey       = "SrcQuest",
                                        instance     = instKey,
                                        boss         = 1,
                                        diff         = 1,
                                        sourceText   = srcText,
                                        isQuest      = true,
                                        questFaction = q.faction,
                                        questReqLvl  = qReq,
                                        name         = nil,
                                        link         = nil,
                                        quality      = type(ri) == "table" and tonumber(ri[3]) or nil,
                                        iLvl         = nil,
                                        reqLvl       = nil,
                                        cached       = false,
                                    }
                                    self.itemByID[itemID] = entry
                                    self.allItems[#self.allItems + 1] = entry
                                    self.itemsBySlot.ALL[#self.itemsBySlot.ALL + 1] = entry
                                    for i = 1, #targetSlots do
                                        local sk = targetSlots[i]
                                        if self.itemsBySlot[sk] then
                                            self.itemsBySlot[sk][#self.itemsBySlot[sk] + 1] = entry
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    self.dbIndexed = true
end

local function PopulateItemCache(entry)
    if entry.cached then return true end
    if not fnGetItemInfo then return false end
    local name, link, quality, iLvl, reqLvl, _, itemSubType, _, _, texture = fnGetItemInfo(entry.itemID)
    if name then
        entry.name = name
        entry.link = link
        entry.quality = quality or 1
        entry.iLvl = iLvl or 0
        entry.reqLvl = reqLvl or 0
        if itemSubType and itemSubType ~= "" then
            entry.subTypeName = itemSubType
        end
        if texture then
            entry.icon = texture
        end
        entry.cached = true
        return true
    end
    -- OctoWoW : nom, qualité et niveaux connus de l'addon en attendant la réponse du serveur
    local Octo = _G.AtlasLootJournal and _G.AtlasLootJournal.Octo
    if Octo and Octo.GetItemInstant and entry.octo == nil then
        local octoName, octoQuality, octoIcon = Octo.GetItem(entry.itemID)
        local _, _, _, _, _, _, _, octoLevel, octoReq = Octo.GetItemInstant(entry.itemID)
        entry.octo = (octoName and octoLevel) and true or false
        if entry.octo then
            entry.name, entry.quality, entry.iLvl, entry.reqLvl = octoName, octoQuality or 1, octoLevel, octoReq or 0
            entry.icon = octoIcon or entry.icon
        end
    end
    return false
end

function GearSearch:PumpItemLoadQueue()
    if not self.loadTickerActive then return end
    if not self:IsShown() or #self.pendingLoadQueue == 0 then
        self.loadTickerActive = false
        return
    end

    local batchSize = 35
    local processed = 0
    while processed < batchSize and #self.pendingLoadQueue > 0 do
        local itemID = table.remove(self.pendingLoadQueue, 1)
        self.pendingLoadSet[itemID] = nil
        local entry = self.itemByID[itemID]
        if entry and not entry.cached then
            if not PopulateItemCache(entry) and fnRequestLoadItemDataByID then
                pcall(fnRequestLoadItemDataByID, itemID)
            end
            processed = processed + 1
        end
    end

    if #self.pendingLoadQueue > 0 and C_Timer and C_Timer.After then
        C_Timer.After(0.06, function()
            GearSearch:PumpItemLoadQueue()
        end)
    else
        self.loadTickerActive = false
        self:ScheduleRefresh()
    end
end

function GearSearch:RequestItemsForList(list)
    if not list or #list == 0 then return 0, 0 end
    local queuedNew = 0
    local cachedCount = 0
    local total = #list
    for i = 1, total do
        local entry = list[i]
        if entry.cached or PopulateItemCache(entry) then
            cachedCount = cachedCount + 1
        elseif not self.requestedItemSet[entry.itemID] then
            self.requestedItemSet[entry.itemID] = true
            if not self.pendingLoadSet[entry.itemID] then
                self.pendingLoadSet[entry.itemID] = true
                self.pendingLoadQueue[#self.pendingLoadQueue + 1] = entry.itemID
                queuedNew = queuedNew + 1
            end
        end
    end

    if queuedNew > 0 and not self.loadTickerActive then
        self.loadTickerActive = true
        self:PumpItemLoadQueue()
    end

    return cachedCount, total
end

function GearSearch:ScheduleRefresh()
    if self.refreshTimer then return end
    if C_Timer and C_Timer.After then
        self.refreshTimer = true
        C_Timer.After(0.20, function()
            GearSearch.refreshTimer = nil
            if not GearSearch:IsShown() then return end
            -- Never jump the list while the user is actively hovering over results
            if GearSearch.resultsScrollFrame and GearSearch.resultsScrollFrame:IsMouseOver() then
                GearSearch.deferredRefresh = true
                return
            end
            GearSearch.deferredRefresh = nil
            GearSearch:RefreshResults()
        end)
    else
        self:RefreshResults()
    end
end

-- =========================================================================
-- 5. Subtype Options & Filtering Logic
-- =========================================================================
local function GetLocalizedSubClassName(classID, subClassID)
    if fnGetItemSubClassInfo then
        local ok, name = pcall(fnGetItemSubClassInfo, classID, subClassID)
        if ok and type(name) == "string" and name ~= "" then
            return name
        end
    end
    return tostring(subClassID)
end

function GearSearch:GetSubtypeOptionsForSlot(slotKey)
    local L = GetGearLocale()
    local opts = {
        { id = "ALL", label = L.AllTypes or "All Types" },
    }
    local def = SLOT_DEF_BY_KEY[slotKey]

    if slotKey == "ALL" then
        for _, sc in ipairs(ARMOR_SUBTYPES) do
            opts[#opts + 1] = { id = CLASS_ARMOR .. ":" .. sc, label = GetLocalizedSubClassName(CLASS_ARMOR, sc) }
        end
        for _, sc in ipairs(MAINHAND_SUBTYPES) do
            opts[#opts + 1] = { id = CLASS_WEAPON .. ":" .. sc, label = GetLocalizedSubClassName(CLASS_WEAPON, sc) }
        end
        opts[#opts + 1] = { id = CLASS_ARMOR .. ":6", label = GetLocalizedSubClassName(CLASS_ARMOR, 6) }
        opts[#opts + 1] = { id = "LOC:INVTYPE_HOLDABLE", label = L.SubHeldOffHand or "Held In Off-hand" }
        for _, r in ipairs(RANGED_SUBTYPES) do
            if r.equipLoc then
                opts[#opts + 1] = { id = "LOC:" .. r.equipLoc, label = L.SubRelic or "Relic" }
            else
                opts[#opts + 1] = { id = r.classID .. ":" .. r.subClassID, label = GetLocalizedSubClassName(r.classID, r.subClassID) }
            end
        end
    elseif def and def.isArmor then
        for _, sc in ipairs(ARMOR_SUBTYPES) do
            opts[#opts + 1] = { id = CLASS_ARMOR .. ":" .. sc, label = GetLocalizedSubClassName(CLASS_ARMOR, sc) }
        end
    elseif def and def.isWeapon then
        for _, sc in ipairs(MAINHAND_SUBTYPES) do
            opts[#opts + 1] = { id = CLASS_WEAPON .. ":" .. sc, label = GetLocalizedSubClassName(CLASS_WEAPON, sc) }
        end
    elseif def and def.isOffHand then
        for _, item in ipairs(OFFHAND_SUBTYPES) do
            if item.equipLoc then
                opts[#opts + 1] = { id = "LOC:" .. item.equipLoc, label = L.SubHeldOffHand or "Held In Off-hand" }
            else
                opts[#opts + 1] = { id = item.classID .. ":" .. item.subClassID, label = GetLocalizedSubClassName(item.classID, item.subClassID) }
            end
        end
    elseif def and def.isRanged then
        for _, item in ipairs(RANGED_SUBTYPES) do
            if item.equipLoc then
                opts[#opts + 1] = { id = "LOC:" .. item.equipLoc, label = L.SubRelic or "Relic" }
            else
                opts[#opts + 1] = { id = item.classID .. ":" .. item.subClassID, label = GetLocalizedSubClassName(item.classID, item.subClassID) }
            end
        end
    end

    return opts
end

function GearSearch:GetMyLevelBounds()
    local lvl = UnitLevel("player") or 60
    if lvl <= 0 then lvl = 60 end
    local minLvl = math.max(1, lvl - 10)
    local maxLvl = math.min(60, lvl + 5)
    if lvl >= 60 then
        minLvl = 55
        maxLvl = 60
    end
    return minLvl, maxLvl, lvl
end

local function EntryMatchesSubtype(entry, subtypeFilter)
    if not subtypeFilter or subtypeFilter == "ALL" then return true end
    local locTarget = subtypeFilter:match("^LOC:(.+)$")
    if locTarget then
        return entry.equipLoc == locTarget
    end
    local cStr, sStr = subtypeFilter:match("^(%d+):(%d+)$")
    if cStr and sStr then
        return entry.classID == tonumber(cStr) and entry.subClassID == tonumber(sStr)
    end
    return true
end

function GearSearch:GetFilteredResults()
    self:BuildIndex()
    local slotKey = self.selectedSlot or "ALL"
    local baseList = self.itemsBySlot[slotKey] or self.allItems or {}

    local loadedCount, totalCount = self:RequestItemsForList(baseList)

    local AtlasLoot = _G.AtlasLootJournal
    local ClassFilter = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.ClassFilter
    local _, playerClass = UnitClass("player")
    local playerFaction = UnitFactionGroup and UnitFactionGroup("player")
    local useClassFilter = self.usableOnly and ClassFilter and ClassFilter.ClassCanUseItem and playerClass

    local minLvl, maxLvl = self:GetMyLevelBounds()
    local filterByLevel = (self.levelMode == "MY_RANGE")

    local hasQualFilter = false
    if self.selectedQualities then
        for _, v in pairs(self.selectedQualities) do
            if v then hasQualFilter = true break end
        end
    end

    local hasSourceFilter = false
    if self.selectedSources then
        for _, v in pairs(self.selectedSources) do
            if v then hasSourceFilter = true break end
        end
    end

    local tokens = {}
    local rawSearch = (self.searchText or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if rawSearch ~= "" then
        for w in string.gmatch(string.lower(rawSearch), "%S+") do
            tokens[#tokens + 1] = w
        end
    end

    local results = {}
    for i = 1, #baseList do
        local entry = baseList[i]
        local ok = true

        if ok and not EntryMatchesSubtype(entry, self.selectedSubtype) then
            ok = false
        end

        if ok and hasSourceFilter then
            if not (entry.srcKey and self.selectedSources[entry.srcKey]) then
                ok = false
            end
        end

        if ok and entry.isQuest and self.usableOnly and playerFaction and (entry.questFaction == "Alliance" or entry.questFaction == "Horde") then
            if entry.questFaction ~= playerFaction then
                ok = false
            end
        end

        if ok and useClassFilter then
            local canUse = ClassFilter.ClassCanUseItem(playerClass, entry.itemID)
            if not canUse then
                ok = false
            end
        end

        if ok and hasQualFilter then
            if entry.cached or entry.octo then
                if not self.selectedQualities[entry.quality or 1] then
                    ok = false
                end
            else
                ok = false
            end
        end

        if ok and filterByLevel then
            if entry.cached or entry.octo then
                local effLvl = (entry.reqLvl and entry.reqLvl > 0) and entry.reqLvl
                    or (entry.questReqLvl and entry.questReqLvl > 0 and entry.questReqLvl)
                    or (entry.iLvl and entry.iLvl > 0 and math.max(1, entry.iLvl - 5) or 0)
                if effLvl > 0 then
                    if effLvl < minLvl or effLvl > maxLvl then
                        ok = false
                    end
                end
            else
                -- Hide uncached items while level filter is active; they appear as soon as loaded
                ok = false
            end
        end

        if ok and #tokens > 0 then
            local hayName = string.lower(entry.name or "")
            local haySub  = string.lower(entry.subTypeName or "")
            local haySrc  = string.lower(entry.sourceText or "")
            for t = 1, #tokens do
                local tok = tokens[t]
                if not (string.find(hayName, tok, 1, true) or string.find(haySub, tok, 1, true) or string.find(haySrc, tok, 1, true)) then
                    ok = false
                    break
                end
            end
        end

        if ok then
            results[#results + 1] = entry
        end
    end

    local sortMode = self.sortMode or "ILVL"
    table.sort(results, function(a, b)
        if sortMode == "REQLVL" then
            local ra, rb = a.reqLvl or 0, b.reqLvl or 0
            if ra ~= rb then return ra > rb end
            local ia, ib = a.iLvl or 0, b.iLvl or 0
            if ia ~= ib then return ia > ib end
        elseif sortMode == "QUALITY" then
            local qa, qb = a.quality or 0, b.quality or 0
            if qa ~= qb then return qa > qb end
            local ia, ib = a.iLvl or 0, b.iLvl or 0
            if ia ~= ib then return ia > ib end
        elseif sortMode == "NAME" then
            local na, nb = a.name or "", b.name or ""
            if na ~= nb then return na < nb end
        else -- ILVL
            local ia, ib = a.iLvl or 0, b.iLvl or 0
            if ia ~= ib then return ia > ib end
            local qa, qb = a.quality or 0, b.quality or 0
            if qa ~= qb then return qa > qb end
        end
        return (a.name or "") < (b.name or "")
    end)

    return results, loadedCount, totalCount
end

-- =========================================================================
-- 6. Underlying Right Panels Visibility Helper (Matches Vendors/Trainers)
-- =========================================================================
local function SetUnderlyingRightPanelsHidden(hide)
    local AtlasLoot = _G.AtlasLootJournal
    if not AtlasLoot or not AtlasLoot.GUI or not AtlasLoot.GUI.frame then return end
    local mainFrame = AtlasLoot.GUI.frame
    local bossFrame = mainFrame.boss and mainFrame.boss.frame
    local extraFrame = mainFrame.extra and mainFrame.extra.frame
    local diffFrame = mainFrame.difficulty and mainFrame.difficulty.frame
    local raidFrame = mainFrame.raidSelect and mainFrame.raidSelect.frame
    local sidebarToggle = mainFrame.__prettierSidebarToggle

    if hide then
        if bossFrame then bossFrame:Hide() end
        if extraFrame then extraFrame:Hide() end
        if diffFrame then diffFrame:Hide() end
        if raidFrame then raidFrame:Hide() end
        if sidebarToggle then sidebarToggle:Hide() end
        if Prettier.SyncRightSidebarVisibility then
            Prettier:SyncRightSidebarVisibility(true)
        end
    else
        if bossFrame then bossFrame:Show() end
        if extraFrame then extraFrame:Show() end
        if diffFrame then diffFrame:Show() end
        if Prettier.SyncRightSidebarVisibility then
            Prettier:SyncRightSidebarVisibility(false)
        end
    end
end

-- =========================================================================
-- 7. Racial Background & Character Model Helpers
-- =========================================================================
local RACE_ATLAS_MAP = {
    human      = "dressingroom-background-human",
    dwarf      = "dressingroom-background-dwarf",
    nightelf   = "dressingroom-background-nightelf",
    gnome      = "dressingroom-background-gnome",
    orc        = "dressingroom-background-orc",
    scourge    = "dressingroom-background-scourge",
    undead     = "dressingroom-background-scourge",
    tauren     = "dressingroom-background-tauren",
    troll      = "dressingroom-background-troll",
    bloodelf   = "dressingroom-background-bloodelf",
    draenei    = "dressingroom-background-draenei",
    goblin     = "dressingroom-background-goblin",
    worgen     = "dressingroom-background-worgen",
    highelf    = "dressingroom-background-bloodelf",
    skyborne   = "dressingroom-background-nightelf",
}

local function ApplyRacialBackground(stage)
    if not stage or not stage.bgFull or not stage.bgTL then return end
    local _, raceFile = UnitRace("player")
    local rf = raceFile or "Human"
    if rf == "Undead" then rf = "Scourge" end
    local rfLower = string.lower(rf)

    local function ShowFull()
        stage.bgFull:Show()
        stage.bgTL:Hide()
        stage.bgTR:Hide()
        stage.bgBL:Hide()
        stage.bgBR:Hide()
    end

    local function ShowQuads()
        stage.bgFull:Hide()
        stage.bgTL:Show()
        stage.bgTR:Show()
        stage.bgBL:Show()
        stage.bgBR:Show()
    end

    -- 1. Modern Classic Atlas API (dressingroom-background-<race>)
    --    C_Texture.GetAtlasInfo only returns non-nil if the atlas genuinely exists in this client.
    if C_Texture and C_Texture.GetAtlasInfo and stage.bgFull.SetAtlas then
        local candidates = {
            RACE_ATLAS_MAP[rfLower],
            "dressingroom-background-" .. rfLower,
            "dressup-background-" .. rfLower,
            "dressingroom-background-human",
        }
        for _, atlasName in ipairs(candidates) do
            if atlasName and C_Texture.GetAtlasInfo(atlasName) then
                stage.bgFull:SetAtlas(atlasName, false)
                ShowFull()
                return
            end
        end
    end

    -- 2. Copy live textures from Blizzard's CharacterModelFrame if already populated
    local cmTL = _G.CharacterModelFrameBackgroundTopLeft
    local cmTR = _G.CharacterModelFrameBackgroundTopRight
    local cmBL = _G.CharacterModelFrameBackgroundBotLeft
    local cmBR = _G.CharacterModelFrameBackgroundBotRight
    if cmTL and cmTL.GetTexture then
        local t1 = cmTL:GetTexture()
        local t2 = cmTR and cmTR:GetTexture()
        local t3 = cmBL and cmBL:GetTexture()
        local t4 = cmBR and cmBR:GetTexture()
        if t1 and t1 ~= "" and t2 and t3 and t4 then
            stage.bgTL:SetTexture(t1)
            stage.bgTR:SetTexture(t2)
            stage.bgBL:SetTexture(t3)
            stage.bgBR:SetTexture(t4)
            ShowQuads()
            return
        end
    end

    -- 3. Classic 4-quadrant DressUpBackground-<Race>1..4 (DressUpTexturePath takes raceFile, NOT "player"!)
    local basePath = nil
    if _G.DressUpTexturePath then
        local ok, p = pcall(_G.DressUpTexturePath, rf)
        if ok and type(p) == "string" and p ~= "" then
            basePath = p
        end
    end
    if not basePath then
        basePath = "Interface\\DressUpFrame\\DressUpBackground-" .. rf
    end

    stage.bgTL:SetTexture(basePath .. "1")
    stage.bgTR:SetTexture(basePath .. "2")
    stage.bgBL:SetTexture(basePath .. "3")
    stage.bgBR:SetTexture(basePath .. "4")
    ShowQuads()
end

function GearSearch:ResetCharacterModel()
    local model = self.charModel
    if not model then return end
    model:ClearModel()
    model:SetUnit("player")
    model:SetFacing(0)
    if model.SetPortraitZoom then
        model:SetPortraitZoom(0)
    end
    if model.SetPosition then
        model:SetPosition(0, 0, -0.05)
    end
    self.modelFacing = 0
    self.modelZoom = 0
end

function GearSearch:UpdateCharacterHeader()
    local leftPanel = self.leftMainPanel
    if not leftPanel then return end
    local L = GetGearLocale()

    local pName = UnitName("player") or "Character"
    local pLvl = UnitLevel("player") or 60
    local pClassLoc, pClassFile = UnitClass("player")
    local cc = (RAID_CLASS_COLORS and pClassFile and RAID_CLASS_COLORS[pClassFile]) or { r = 1, g = 1, b = 1 }

    if leftPanel.Portrait then
        local coords = (CLASS_ICON_TCOORDS and pClassFile and CLASS_ICON_TCOORDS[pClassFile])
        if coords then
            leftPanel.Portrait:SetTexture("Interface\\Glues\\CharacterCreate\\UI-CharacterCreate-Classes")
            local pad = 0.025
            leftPanel.Portrait:SetTexCoord(coords[1] + pad, coords[2] - pad, coords[3] + pad, coords[4] - pad)
        else
            leftPanel.Portrait:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
            leftPanel.Portrait:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
    end

    if leftPanel.FactionIcon then
        local fac = UnitFactionGroup and UnitFactionGroup("player")
        if fac == "Alliance" then
            leftPanel.FactionIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-ALLIANCE")
            leftPanel.FactionIcon:SetTexCoord(0.02, 0.62, 0.02, 0.62)
            leftPanel.FactionIcon:Show()
            if leftPanel.FactionWrap then leftPanel.FactionWrap:Show() end
        elseif fac == "Horde" then
            leftPanel.FactionIcon:SetTexture("Interface\\TargetingFrame\\UI-PVP-HORDE")
            leftPanel.FactionIcon:SetTexCoord(0.02, 0.62, 0.02, 0.62)
            leftPanel.FactionIcon:Show()
            if leftPanel.FactionWrap then leftPanel.FactionWrap:Show() end
        else
            if leftPanel.FactionWrap then leftPanel.FactionWrap:Hide() end
        end
    end

    if leftPanel.CharName then
        leftPanel.CharName:SetText(pName)
        leftPanel.CharName:SetTextColor(cc.r, cc.g, cc.b, 1)
    end
    if leftPanel.CharSub then
        leftPanel.CharSub:SetText(string.format(L.LevelClassFmt or "Level %d, %s", pLvl, pClassLoc or ""))
    end
    if leftPanel.AllSlotsBtn and leftPanel.AllSlotsBtn.label then
        leftPanel.AllSlotsBtn.label:SetText(L.AllSlots or "All Slots")
        local isAll = (self.selectedSlot == "ALL")
        if isAll then
            Utils.SetBackdrop(leftPanel.AllSlotsBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            leftPanel.AllSlotsBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        else
            Utils.SetBackdrop(leftPanel.AllSlotsBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            leftPanel.AllSlotsBtn.label:SetTextColor(0.85, 0.82, 0.75, 1)
        end
    end
    if leftPanel.ResetBtn and leftPanel.ResetBtn.label then
        leftPanel.ResetBtn.label:SetText(L.ResetPreview or "Reset")
    end
    if leftPanel.ModelHint then
        leftPanel.ModelHint:SetText(L.ModelHint or "")
    end
end

function GearSearch:UpdatePaperdollSlots()
    if not self.slotButtons then return end
    local activeSlot = self.selectedSlot or "ALL"

    for _, btn in ipairs(self.slotButtons) do
        local def = btn.slotDef
        local tex = GetInventoryItemTexture("player", def.slotId)
        local quality = GetInventoryItemQuality("player", def.slotId)

        if tex then
            btn.Icon:SetTexture(tex)
            btn.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            btn.Icon:SetDesaturated(false)
            btn.Icon:SetAlpha(1.0)
        else
            local _, emptyTex = GetInventorySlotInfo(def.invName)
            btn.Icon:SetTexture(emptyTex or def.icon)
            btn.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            btn.Icon:SetDesaturated(true)
            btn.Icon:SetAlpha(0.55)
        end

        local isSelected = (activeSlot == def.key)
        local br, bg, bb = 0.35, 0.32, 0.28
        if quality and quality >= 2 then
            br, bg, bb = GetQualityRGB(quality)
        end

        if btn.QualityOverlay then
            if isSelected then
                btn.QualityOverlay:SetVertexColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1.0)
                btn.QualityOverlay:Show()
            elseif quality and quality >= 2 then
                btn.QualityOverlay:SetVertexColor(br, bg, bb, 0.92)
                btn.QualityOverlay:Show()
            else
                btn.QualityOverlay:SetVertexColor(0.35, 0.32, 0.28, 0.75)
                btn.QualityOverlay:Show()
            end
        end

        if isSelected then
            btn:SetBackdropBorderColor(1.0, 0.90, 0.45, 1.0)
            btn.SelectedGlow:Show()
        else
            btn:SetBackdropBorderColor(0.85, 0.80, 0.75, 1.0)
            btn.SelectedGlow:Hide()
        end
    end
end

-- =========================================================================
-- 8. Subtype & Source Popup Menus
-- =========================================================================
local SOURCE_FILTER_ORDER = {
    "SrcDungeons",
    "SrcQuest",
    "SrcCrafting",
    "SrcFactions",
    "SrcPvP",
    "SrcCollections",
    "SrcCommerce",
}

function GearSearch:HideSourceMenu()
    if self.sourceMenu then
        self.sourceMenu:Hide()
    end
end

function GearSearch:HideSubtypeMenu()
    if self.subtypeMenu then
        self.subtypeMenu:Hide()
    end
    self:HideSourceMenu()
end

function GearSearch:RefreshSourceMenuVisuals()
    local menu = self.sourceMenu
    if not menu or not menu.buttons then return end
    local L = GetGearLocale()
    local anyOn = false
    for _, sk in ipairs(SOURCE_FILTER_ORDER) do
        if self.selectedSources and self.selectedSources[sk] then
            anyOn = true
            break
        end
    end

    local allBtn = menu.buttons[1]
    if allBtn then
        allBtn.Text:SetText(L.AllSources or "All Sources")
        if not anyOn then
            if allBtn.Check then allBtn.Check:Show() end
            allBtn.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        else
            if allBtn.Check then allBtn.Check:Hide() end
            allBtn.Text:SetTextColor(0.88, 0.86, 0.80, 1)
        end
    end

    for i, sk in ipairs(SOURCE_FILTER_ORDER) do
        local b = menu.buttons[i + 1]
        if b then
            local label = L[sk] or sk
            b.Text:SetText(label)
            if self.selectedSources and self.selectedSources[sk] then
                if b.Check then b.Check:Show() end
                b.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
            else
                if b.Check then b.Check:Hide() end
                b.Text:SetTextColor(0.92, 0.90, 0.85, 1)
            end
        end
    end
end

function GearSearch:ToggleSourceMenu(anchorBtn)
    if not EnsureThemeRefs() then return end
    if self.subtypeMenu then self.subtypeMenu:Hide() end
    if self.sourceMenu and self.sourceMenu:IsShown() then
        self.sourceMenu:Hide()
        return
    end

    if not self.sourceMenu then
        local menu = CreateFrame("Frame", "AtlasLootJournal_Prettier_GearSourceMenu", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        menu:SetFrameStrata("FULLSCREEN_DIALOG")
        menu:SetFrameLevel(200)
        menu:SetClampedToScreen(true)
        menu:EnableMouse(true)
        Utils.SetBackdrop(menu, Media.Backdrops.Inset, { 0.06, 0.05, 0.05, 0.98 }, Colors.AccentGold)
        menu.buttons = {}
        menu:Hide()
        self.sourceMenu = menu
    end

    local menu = self.sourceMenu
    local L = GetGearLocale()
    local items = { { id = "ALL", label = L.AllSources or "All Sources" } }
    for _, sk in ipairs(SOURCE_FILTER_ORDER) do
        items[#items + 1] = { id = sk, label = L[sk] or sk }
    end

    local rowH = 21
    local pad = 6
    local maxW = 158
    for i, opt in ipairs(items) do
        local b = menu.buttons[i]
        if not b then
            b = CreateFrame("Button", nil, menu)
            b:SetHeight(rowH)
            local hl = b:CreateTexture(nil, "HIGHLIGHT")
            hl:SetAllPoints()
            hl:SetColorTexture(1, 0.82, 0, 0.16)
            local chk = b:CreateTexture(nil, "OVERLAY")
            chk:SetSize(14, 14)
            chk:SetPoint("LEFT", b, "LEFT", 4, 0)
            chk:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
            chk:Hide()
            b.Check = chk
            local txt = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            txt:SetPoint("LEFT", chk, "RIGHT", 4, 0)
            txt:SetPoint("RIGHT", b, "RIGHT", -6, 0)
            txt:SetJustifyH("LEFT")
            txt:SetWordWrap(false)
            b.Text = txt
            b:SetScript("OnClick", function(selfBtn)
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                if selfBtn.optId == "ALL" then
                    wipe(GearSearch.selectedSources)
                    menu:Hide()
                else
                    if GearSearch.selectedSources[selfBtn.optId] then
                        GearSearch.selectedSources[selfBtn.optId] = nil
                    else
                        GearSearch.selectedSources[selfBtn.optId] = true
                    end
                    -- If all 7 sources are checked, snap cleanly back to All
                    local cnt = 0
                    for _, sk in ipairs(SOURCE_FILTER_ORDER) do
                        if GearSearch.selectedSources[sk] then cnt = cnt + 1 end
                    end
                    if cnt == #SOURCE_FILTER_ORDER then
                        wipe(GearSearch.selectedSources)
                    end
                end
                GearSearch:RefreshSourceMenuVisuals()
                GearSearch:UpdateFilterControls()
                GearSearch:RefreshResults()
            end)
            menu.buttons[i] = b
        end
        b.optId = opt.id
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", menu, "TOPLEFT", pad, -(pad + (i - 1) * rowH))
        b:Show()
    end

    self:RefreshSourceMenuVisuals()
    for i = 1, #items do
        local sw = (menu.buttons[i].Text:GetStringWidth() or 90) + 32
        if sw > maxW then maxW = sw end
    end
    for i = 1, #items do
        menu.buttons[i]:SetWidth(maxW)
    end

    menu:SetSize(maxW + pad * 2, #items * rowH + pad * 2)
    menu:ClearAllPoints()
    menu:SetPoint("TOPRIGHT", anchorBtn, "BOTTOMRIGHT", 0, -2)
    menu:Show()
end

function GearSearch:ToggleSubtypeMenu(anchorBtn)
    if not EnsureThemeRefs() then return end
    self:HideSourceMenu()
    if self.subtypeMenu and self.subtypeMenu:IsShown() then
        self.subtypeMenu:Hide()
        return
    end

    if not self.subtypeMenu then
        local menu = CreateFrame("Frame", "AtlasLootJournal_Prettier_GearSubtypeMenu", UIParent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        menu:SetFrameStrata("FULLSCREEN_DIALOG")
        menu:SetFrameLevel(200)
        menu:SetClampedToScreen(true)
        menu:EnableMouse(true)
        Utils.SetBackdrop(menu, Media.Backdrops.Inset, { 0.06, 0.05, 0.05, 0.98 }, Colors.AccentGold)
        menu.buttons = {}
        menu:Hide()
        self.subtypeMenu = menu
    end

    local menu = self.subtypeMenu
    local opts = self:GetSubtypeOptionsForSlot(self.selectedSlot or "ALL")

    for i = 1, #menu.buttons do
        menu.buttons[i]:Hide()
    end

    local rowH = 20
    local pad = 6
    local maxW = 155
    for i, opt in ipairs(opts) do
        local b = menu.buttons[i]
        if not b then
            b = CreateFrame("Button", nil, menu)
            b:SetHeight(rowH)
            local hl = b:CreateTexture(nil, "HIGHLIGHT")
            hl:SetAllPoints()
            hl:SetColorTexture(1, 0.82, 0, 0.16)
            local txt = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            txt:SetPoint("LEFT", b, "LEFT", 8, 0)
            txt:SetPoint("RIGHT", b, "RIGHT", -8, 0)
            txt:SetJustifyH("LEFT")
            txt:SetWordWrap(false)
            b.Text = txt
            b:SetScript("OnClick", function(selfBtn)
                PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
                GearSearch.selectedSubtype = selfBtn.optId
                menu:Hide()
                GearSearch:UpdateFilterControls()
                GearSearch:RefreshResults()
            end)
            menu.buttons[i] = b
        end
        b.optId = opt.id
        b.Text:SetText(opt.label)
        if opt.id == self.selectedSubtype then
            b.Text:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        else
            b.Text:SetTextColor(0.92, 0.90, 0.85, 1)
        end
        local sw = (b.Text:GetStringWidth() or 80) + 20
        if sw > maxW then maxW = sw end
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", menu, "TOPLEFT", pad, -(pad + (i - 1) * rowH))
        b:Show()
    end

    for i = 1, #opts do
        menu.buttons[i]:SetWidth(maxW)
    end

    menu:SetSize(maxW + pad * 2, #opts * rowH + pad * 2)
    menu:ClearAllPoints()
    menu:SetPoint("TOPLEFT", anchorBtn, "BOTTOMLEFT", 0, -2)
    menu:Show()
end

-- =========================================================================
-- 9. Filter Controls & Results List Rendering
-- =========================================================================
function GearSearch:UpdateFilterControls()
    local rp = self.rightDetailPanel
    if not rp or not EnsureThemeRefs() then return end
    local L = GetGearLocale()

    -- Header Slot Icon & Name
    local slotKey = self.selectedSlot or "ALL"
    if rp.HeaderIcon then
        rp.HeaderIcon:SetTexture(SUBDROPDOWN_SLOT_ICONS[slotKey] or SUBDROPDOWN_SLOT_ICONS.ALL)
        rp.HeaderIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    if rp.HeaderTitle then
        rp.HeaderTitle:SetText(self:GetSlotLabel(slotKey))
    end

    -- Level Mode Segmented Buttons
    local minLvl, maxLvl = self:GetMyLevelBounds()
    local isMyRange = (self.levelMode == "MY_RANGE")
    if rp.MyLevelBtn then
        rp.MyLevelBtn.label:SetText(string.format(L.MyLevelRangeFmt or "Lvl %d-%d", minLvl, maxLvl))
        if isMyRange then
            Utils.SetBackdrop(rp.MyLevelBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            rp.MyLevelBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        else
            Utils.SetBackdrop(rp.MyLevelBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            rp.MyLevelBtn.label:SetTextColor(0.78, 0.76, 0.72, 1)
        end
    end
    if rp.AllLevelsBtn then
        rp.AllLevelsBtn.label:SetText(L.AllLevels or "All Levels")
        if not isMyRange then
            Utils.SetBackdrop(rp.AllLevelsBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
            rp.AllLevelsBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        else
            Utils.SetBackdrop(rp.AllLevelsBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
            rp.AllLevelsBtn.label:SetTextColor(0.78, 0.76, 0.72, 1)
        end
    end

    -- Subtype Selector Button
    if rp.SubtypeBtn then
        local opts = self:GetSubtypeOptionsForSlot(slotKey)
        local curLabel = L.AllTypes or "All Types"
        local found = false
        for _, opt in ipairs(opts) do
            if opt.id == self.selectedSubtype then
                curLabel = opt.label
                found = true
                break
            end
        end
        if not found then
            self.selectedSubtype = "ALL"
            curLabel = L.AllTypes or "All Types"
        end
        rp.SubtypeBtn.label:SetText(curLabel)
        if #opts <= 1 then
            rp.SubtypeBtn:SetAlpha(0.5)
            rp.SubtypeBtn:Disable()
        else
            rp.SubtypeBtn:SetAlpha(1.0)
            rp.SubtypeBtn:Enable()
        end
    end

    -- Source Filter Button (Multi-Select Dropdown)
    if rp.SourceBtn then
        local activeList = {}
        for _, sk in ipairs(SOURCE_FILTER_ORDER) do
            if self.selectedSources and self.selectedSources[sk] then
                activeList[#activeList + 1] = sk
            end
        end
        if #activeList == 0 then
            rp.SourceBtn.label:SetText(L.AllSources or "All Sources")
            rp.SourceBtn.label:SetTextColor(0.92, 0.90, 0.85, 1)
            Utils.SetBackdrop(rp.SourceBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        elseif #activeList == 1 then
            rp.SourceBtn.label:SetText(L[activeList[1]] or activeList[1])
            rp.SourceBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
            Utils.SetBackdrop(rp.SourceBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
        else
            rp.SourceBtn.label:SetText(string.format(L.SourcesCountFmt or "%d Sources", #activeList))
            rp.SourceBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
            Utils.SetBackdrop(rp.SourceBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
        end
    end

    -- Usable By My Class Checkbox
    if rp.UsableCheck then
        rp.UsableCheck.Label:SetText(L.UsableOnly or "My Class")
        if self.usableOnly then
            rp.UsableCheck.Tick:Show()
            Utils.SetBackdrop(rp.UsableCheck.Box, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
        else
            rp.UsableCheck.Tick:Hide()
            Utils.SetBackdrop(rp.UsableCheck.Box, Media.Backdrops.Small, Colors.Element, Colors.Border)
        end
    end

    -- Search Placeholder
    if rp.SearchBox and rp.SearchBox.Placeholder then
        rp.SearchBox.Placeholder:SetText(L.SearchPlaceholder or "Search...")
    end

    -- Sort Button
    if rp.SortBtn then
        local sortLabel = L.SortILvl or "iLvl"
        if self.sortMode == "REQLVL" then sortLabel = L.SortReqLvl or "Req Lvl"
        elseif self.sortMode == "QUALITY" then sortLabel = L.SortQuality or "Quality"
        elseif self.sortMode == "NAME" then sortLabel = L.SortName or "Name" end
        rp.SortBtn.label:SetText(sortLabel .. " v")
    end

    -- Multi-Select Quality Filter Pills
    if rp.QualityButtons then
        local anyActive = false
        for q = 1, 5 do
            if self.selectedQualities and self.selectedQualities[q] then
                anyActive = true
                break
            end
        end

        local allBtn = rp.QualityButtons[0]
        if allBtn then
            allBtn.label:SetText(L.QualAll or "All")
            if not anyActive then
                Utils.SetBackdrop(allBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
                allBtn.label:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
            else
                Utils.SetBackdrop(allBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
                allBtn.label:SetTextColor(0.76, 0.74, 0.68, 1)
            end
        end

        for q = 1, 5 do
            local qb = rp.QualityButtons[q]
            if qb then
                qb.label:SetText(L["Qual" .. q] or tostring(q))
                local r, g, b = GetQualityRGB(q)
                local isOn = self.selectedQualities and self.selectedQualities[q]
                if isOn then
                    Utils.SetBackdrop(qb, Media.Backdrops.Small, { r * 0.24, g * 0.24, b * 0.24, 0.94 }, { r, g, b, 1.0 })
                    qb.label:SetTextColor(r, g, b, 1.0)
                else
                    Utils.SetBackdrop(qb, Media.Backdrops.Small, Colors.Element, Colors.Border)
                    qb.label:SetTextColor(r * 0.85, g * 0.85, b * 0.85, anyActive and 0.55 or 0.92)
                end
            end
        end
    end
end

function GearSearch:AcquireResultRow(idx)
    if self.rowPool[idx] then
        return self.rowPool[idx]
    end
    local parent = self.resultsScrollChild
    local row = CreateFrame("Button", nil, parent, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    row:SetHeight(44)
    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)

    local accent = row:CreateTexture(nil, "OVERLAY")
    accent:SetWidth(3)
    accent:SetPoint("TOPLEFT", row, "TOPLEFT", 1, -2)
    accent:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 1, 2)
    accent:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    accent:Hide()
    row.LeftAccent = accent

    local iconFrame = CreateFrame("Frame", nil, row, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    iconFrame:SetSize(32, 32)
    iconFrame:SetPoint("LEFT", row, "LEFT", 7, 0)
    Utils.SetBackdrop(iconFrame, Media.Backdrops.Small, { 0, 0, 0, 1 }, Colors.Border)
    row.IconFrame = iconFrame

    local icon = iconFrame:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("TOPLEFT", iconFrame, "TOPLEFT", 2, -2)
    icon:SetPoint("BOTTOMRIGHT", iconFrame, "BOTTOMRIGHT", -2, 2)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    row.Icon = icon

    local title = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    title:SetPoint("TOPLEFT", iconFrame, "TOPRIGHT", 7, -1)
    title:SetPoint("TOPRIGHT", row, "TOPRIGHT", -44, -1)
    title:SetJustifyH("LEFT")
    title:SetWordWrap(false)
    row.Title = title

    local lvlText = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    lvlText:SetPoint("TOPRIGHT", row, "TOPRIGHT", -7, -5)
    lvlText:SetJustifyH("RIGHT")
    row.LvlText = lvlText

    local sub = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("BOTTOMLEFT", iconFrame, "BOTTOMRIGHT", 7, 1)
    sub:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -7, 1)
    sub:SetJustifyH("LEFT")
    sub:SetWordWrap(false)
    sub:SetTextColor(0.72, 0.70, 0.65, 1)
    row.SubText = sub

    row:SetScript("OnEnter", function(selfRow)
        if not selfRow.entry then return end
        if GearSearch.selectedItemID ~= selfRow.entry.itemID then
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementHover, Colors.BorderLight)
        end
        GameTooltip:SetOwner(selfRow, "ANCHOR_LEFT")
        GameTooltip:SetItemByID(selfRow.entry.itemID)
        local L = GetGearLocale()
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("|cff00ccff" .. (selfRow.entry.sourceText or "") .. "|r")
        GameTooltip:AddLine(L.RowHintJump or "", 0.85, 0.85, 0.85)
        GameTooltip:AddLine(L.RowHintPreview or "", 0.85, 0.85, 0.85)
        GameTooltip:AddLine(L.RowHintShift or "", 0.75, 0.75, 0.75)
        GameTooltip:AddLine(L.RowHintWish or "", 0.75, 0.75, 0.75)
        GameTooltip:Show()
    end)

    row:SetScript("OnLeave", function(selfRow)
        GameTooltip:Hide()
        if not selfRow.entry then return end
        if GearSearch.selectedItemID == selfRow.entry.itemID then
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
        else
            Utils.SetBackdrop(selfRow, Media.Backdrops.Row, Colors.Element, Colors.Border)
        end
    end)

    row:SetScript("OnClick", function(selfRow, button)
        local entry = selfRow.entry
        if not entry then return end

        if IsShiftKeyDown() and button == "LeftButton" then
            local link = entry.link or select(2, fnGetItemInfo(entry.itemID))
            if link and ChatEdit_InsertLink then
                ChatEdit_InsertLink(link)
            end
            return
        end

        -- Right-Click: Open native Wishlist Context Menu (without re-sorting or jumping list!)
        if button == "RightButton" then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            if Prettier.Wishlist and Prettier.Wishlist.ShowContextMenu then
                selfRow.__prettierWishlistData = {
                    itemID       = entry.itemID,
                    itemString   = "item:" .. entry.itemID,
                    name         = entry.name or ("Item #" .. entry.itemID),
                    icon         = entry.icon,
                    quality      = entry.quality or 1,
                    module       = entry.module,
                    instance     = entry.instance,
                    subCat       = entry.instance,
                    boss         = entry.boss,
                    diff         = entry.diff,
                    page         = 0,
                    dropLocation = entry.sourceText or "",
                }
                Prettier.Wishlist:ShowContextMenu(selfRow)
            end
            return
        end

        -- Ctrl+Left-Click: TryOn on 3D Paperdoll Character Model (visual highlight only, never re-sorts!)
        if button == "LeftButton" and IsControlKeyDown() then
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            GearSearch.selectedItemID = entry.itemID
            if GearSearch.charModel and GearSearch.charModel.TryOn then
                pcall(GearSearch.charModel.TryOn, GearSearch.charModel, entry.link or ("item:" .. entry.itemID))
            end
            for _, r in ipairs(GearSearch.rowPool) do
                if r:IsShown() and r.entry then
                    if r.entry.itemID == GearSearch.selectedItemID then
                        Utils.SetBackdrop(r, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
                        r.LeftAccent:Show()
                    else
                        Utils.SetBackdrop(r, Media.Backdrops.Row, Colors.Element, Colors.Border)
                        r.LeftAccent:Hide()
                    end
                end
            end
            return
        end

        -- Alt+Left-Click: Quick-toggle Wishlist without re-sorting
        if button == "LeftButton" and IsAltKeyDown() then
            if Prettier.Wishlist then
                if Prettier.Wishlist:HasItem(entry.itemID) then
                    Prettier.Wishlist:RemoveItem(entry.itemID)
                else
                    Prettier.Wishlist:AddItem({
                        itemID       = entry.itemID,
                        itemString   = "item:" .. entry.itemID,
                        name         = entry.name or ("Item #" .. entry.itemID),
                        icon         = entry.icon,
                        quality      = entry.quality or 1,
                        module       = entry.module,
                        instance     = entry.instance,
                        subCat       = entry.instance,
                        boss         = entry.boss,
                        diff         = entry.diff,
                        page         = 0,
                        dropLocation = entry.sourceText or "",
                    })
                end
                local isWish = Prettier.Wishlist:HasItem(entry.itemID)
                local starPrefix = isWish and "|cffffd100★ |r" or ""
                selfRow.Title:SetText(starPrefix .. (entry.name or ("Item #" .. entry.itemID)))
            end
            return
        end

        -- Left-Click: Jump directly to Boss / Loot Source in Journal (with Back button)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        if Prettier.PushNavHistory then
            local qCopy = {}
            for k, v in pairs(GearSearch.selectedQualities or {}) do
                if v then qCopy[k] = true end
            end
            local sCopy = {}
            for k, v in pairs(GearSearch.selectedSources or {}) do
                if v then sCopy[k] = true end
            end
            Prettier:PushNavHistory({
                module            = "GearSearch",
                selectedSlot      = GearSearch.selectedSlot,
                levelMode         = GearSearch.levelMode,
                usableOnly        = GearSearch.usableOnly,
                selectedSubtype   = GearSearch.selectedSubtype,
                selectedQualities = qCopy,
                selectedSources   = sCopy,
                searchText        = GearSearch.searchText,
                sortMode          = GearSearch.sortMode,
                title             = GetGearLocale().ModuleTitle,
            })
        end
        GearSearch:Hide()
        if Prettier.Wishlist and Prettier.Wishlist.NavigateToItem then
            Prettier.Wishlist:NavigateToItem({
                itemID   = entry.itemID,
                module   = entry.module,
                instance = entry.instance,
                subCat   = entry.instance,
                boss     = entry.boss,
                diff     = entry.diff,
                page     = 0,
            })
            if entry.isQuest and Prettier.QuestFrame and Prettier.QuestFrame.Show then
                Prettier.QuestFrame:Show()
            end
        end
    end)

    self.rowPool[idx] = row
    return row
end

function GearSearch:RefreshResults()
    if not self.rightDetailPanel or not self.resultsScrollChild or not EnsureThemeRefs() then return end
    local L = GetGearLocale()
    local results, loadedCount, totalCount = self:GetFilteredResults()

    if self.rightDetailPanel.CountBadge then
        if self.loadTickerActive and loadedCount < totalCount and totalCount > 0 then
            local pct = math.floor((loadedCount / totalCount) * 100)
            self.rightDetailPanel.CountBadge:SetText(string.format(L.LoadingFmt or "Loading... (%d%%)", pct))
            self.rightDetailPanel.CountBadge:SetTextColor(0.25, 0.85, 1.0, 1)
        else
            self.rightDetailPanel.CountBadge:SetText(string.format(L.MatchesFmt or "%d items", #results))
            self.rightDetailPanel.CountBadge:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
        end
    end

    for i = 1, #self.rowPool do
        self.rowPool[i]:Hide()
    end

    if #results == 0 then
        if self.rightDetailPanel.EmptyText then
            self.rightDetailPanel.EmptyText:SetText(L.NoResults or "No matching items found.")
            self.rightDetailPanel.EmptyText:Show()
        end
        self.resultsScrollChild:SetHeight(60)
        Utils.UpdateScrollBar(self.resultsScrollFrame, 60, self.resultsScrollFrame:GetHeight() or 320)
        return
    end

    if self.rightDetailPanel.EmptyText then
        self.rightDetailPanel.EmptyText:Hide()
    end

    -- Cap rendered rows at 200 for silky-smooth FPS even on "All Slots + All Levels"
    local maxDisplay = math.min(#results, 200)
    local playerLvl = UnitLevel("player") or 60
    local yOffset = 0
    local rowStep = 47

    for i = 1, maxDisplay do
        local entry = results[i]
        local row = self:AcquireResultRow(i)
        row.entry = entry
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", self.resultsScrollChild, "TOPLEFT", 0, yOffset)

        local isSelected = (self.selectedItemID == entry.itemID)
        if isSelected then
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.ElementActive, Colors.AccentGold)
            row.LeftAccent:Show()
        else
            Utils.SetBackdrop(row, Media.Backdrops.Row, Colors.Element, Colors.Border)
            row.LeftAccent:Hide()
        end

        row.Icon:SetTexture(entry.icon or 134400)
        local q = entry.quality or 1
        local qr, qg, qb = GetQualityRGB(q)
        Utils.SetBackdrop(row.IconFrame, Media.Backdrops.Small, { 0, 0, 0, 1 }, { qr, qg, qb, 0.95 })

        local isWish = Prettier.Wishlist and Prettier.Wishlist.HasItem and Prettier.Wishlist:HasItem(entry.itemID)
        local starPrefix = isWish and "|cffffd100★ |r" or ""
        local displayName = entry.name or ("Item #" .. entry.itemID)
        row.Title:SetText(starPrefix .. displayName)
        row.Title:SetTextColor(qr, qg, qb, 1)

        -- Level display on top-right
        if entry.reqLvl and entry.reqLvl > 0 then
            local lr, lg, lb = 0.35, 0.95, 0.45
            if entry.reqLvl > playerLvl then
                lr, lg, lb = 1.0, 0.45, 0.35
            elseif entry.reqLvl < playerLvl - 12 then
                lr, lg, lb = 0.65, 0.65, 0.65
            end
            row.LvlText:SetText(string.format(L.ReqLvlFmt or "Req %d", entry.reqLvl))
            row.LvlText:SetTextColor(lr, lg, lb, 1)
        elseif entry.iLvl and entry.iLvl > 0 then
            row.LvlText:SetText(string.format(L.ILvlFmt or "iLvl %d", entry.iLvl))
            row.LvlText:SetTextColor(0.75, 0.75, 0.72, 1)
        else
            row.LvlText:SetText("")
        end

        -- Subtext: SubType • Source
        local subParts = {}
        if entry.subTypeName and entry.subTypeName ~= "" then
            subParts[#subParts + 1] = "|cffffd100" .. entry.subTypeName .. "|r"
        end
        if entry.sourceText and entry.sourceText ~= "" then
            subParts[#subParts + 1] = entry.sourceText
        elseif entry.srcKey and L[entry.srcKey] then
            subParts[#subParts + 1] = L[entry.srcKey]
        end
        row.SubText:SetText(table.concat(subParts, "  •  "))

        row:Show()
        yOffset = yOffset - rowStep
    end

    local totalH = math.max(80, maxDisplay * rowStep + 6)
    self.resultsScrollChild:SetHeight(totalH)

    local visibleH = (self.resultsScrollFrame and self.resultsScrollFrame:GetHeight()) or 320
    if visibleH <= 10 then visibleH = 320 end
    local needsScroll = Utils.UpdateScrollBar(self.resultsScrollFrame, totalH, visibleH)
    local availW = math.floor((self.resultsScrollFrame and self.resultsScrollFrame:GetWidth()) or 296)
    if availW <= 100 then availW = 296 end
    local finalW = needsScroll and (availW - 12) or availW
    self.resultsScrollChild:SetWidth(finalW)

    for i = 1, maxDisplay do
        if self.rowPool[i] then
            self.rowPool[i]:SetWidth(finalW)
        end
    end
end

-- =========================================================================
-- 10. Frame Construction (Left Paperdoll + Right Filter/Results)
-- =========================================================================
function GearSearch:Create()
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
    local L = GetGearLocale()

    -- ---------------------------------------------------------------------
    -- A. Left Main Panel: Classic Paperdoll Character Mask
    -- ---------------------------------------------------------------------
    local leftPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_GearSearchBox", contentFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    leftPanel:SetPoint("TOPLEFT", contentFrame, "TOPLEFT", 6, -36)
    leftPanel:SetPoint("BOTTOMRIGHT", contentFrame, "BOTTOMRIGHT", -6, 6)
    leftPanel:SetFrameLevel(contentFrame:GetFrameLevel() + 22)
    leftPanel:EnableMouse(true)
    leftPanel:Hide()
    Utils.SetBackdrop(leftPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.leftMainPanel = leftPanel

    -- Top Character Header Strip (Portrait + Name + Level/Class + Action Buttons)
    local headerBar = CreateFrame("Frame", nil, leftPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerBar:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 6, -6)
    headerBar:SetPoint("TOPRIGHT", leftPanel, "TOPRIGHT", -6, -6)
    headerBar:SetHeight(52)
    Utils.SetBackdrop(headerBar, Media.Backdrops.Small, { 0.08, 0.06, 0.05, 0.96 }, Colors.Border)
    leftPanel.HeaderBar = headerBar

    -- Class Icon Frame (pixel-aligned gold border matching Prettier Journal style)
    local portraitWrap = CreateFrame("Frame", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    portraitWrap:SetSize(38, 38)
    portraitWrap:SetPoint("LEFT", headerBar, "LEFT", 8, 0)
    Utils.SetBackdrop(portraitWrap, Media.Backdrops.Small, { 0.05, 0.04, 0.03, 1 }, Colors.AccentGold)

    local portrait = portraitWrap:CreateTexture(nil, "ARTWORK")
    portrait:SetPoint("TOPLEFT", portraitWrap, "TOPLEFT", 2, -2)
    portrait:SetPoint("BOTTOMRIGHT", portraitWrap, "BOTTOMRIGHT", -2, 2)
    leftPanel.Portrait = portrait

    -- Faction Emblem (Alliance / Horde) right next to Class Icon
    local factionWrap = CreateFrame("Frame", nil, headerBar)
    factionWrap:SetSize(34, 34)
    factionWrap:SetPoint("LEFT", portraitWrap, "RIGHT", 6, 0)
    leftPanel.FactionWrap = factionWrap

    local factionIcon = factionWrap:CreateTexture(nil, "ARTWORK")
    factionIcon:SetAllPoints(factionWrap)
    leftPanel.FactionIcon = factionIcon

    -- Character Name & Level/Class
    local charName = headerBar:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    charName:SetPoint("TOPLEFT", factionWrap, "TOPRIGHT", 8, -2)
    charName:SetJustifyH("LEFT")
    leftPanel.CharName = charName

    local charSub = headerBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    charSub:SetPoint("TOPLEFT", charName, "BOTTOMLEFT", 0, -2)
    charSub:SetJustifyH("LEFT")
    charSub:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    leftPanel.CharSub = charSub

    -- Reset Preview Button
    local resetBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    resetBtn:SetSize(64, 24)
    resetBtn:SetPoint("RIGHT", headerBar, "RIGHT", -8, 0)
    Utils.SetBackdrop(resetBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local resetLbl = resetBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    resetLbl:SetPoint("CENTER")
    resetBtn.label = resetLbl
    resetBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.BorderLight)
        GameTooltip:SetOwner(selfBtn, "ANCHOR_TOP")
        GameTooltip:SetText(GetGearLocale().ResetPreviewTip or "Reset 3D model", 1, 0.82, 0)
        GameTooltip:Show()
    end)
    resetBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
        GameTooltip:Hide()
    end)
    resetBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch.selectedItemID = nil
        GearSearch:ResetCharacterModel()
        GearSearch:RefreshResults()
    end)
    leftPanel.ResetBtn = resetBtn

    -- All Slots Button
    local allSlotsBtn = CreateFrame("Button", nil, headerBar, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    allSlotsBtn:SetSize(86, 24)
    allSlotsBtn:SetPoint("RIGHT", resetBtn, "LEFT", -6, 0)
    Utils.SetBackdrop(allSlotsBtn, Media.Backdrops.Small, Colors.ElementActive, Colors.AccentGold)
    local allLbl = allSlotsBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    allLbl:SetPoint("CENTER")
    allSlotsBtn.label = allLbl
    allSlotsBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.AccentGold)
    end)
    allSlotsBtn:SetScript("OnLeave", function()
        GearSearch:UpdateCharacterHeader()
    end)
    allSlotsBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch:SelectSlot("ALL")
    end)
    leftPanel.AllSlotsBtn = allSlotsBtn

    -- Main Paperdoll Stage (Racial Background + 3D DressUpModel + 19 Clickable Slots)
    local stage = CreateFrame("Frame", nil, leftPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    stage:SetPoint("TOPLEFT", headerBar, "BOTTOMLEFT", 0, -6)
    stage:SetPoint("BOTTOMRIGHT", leftPanel, "BOTTOMRIGHT", -6, 6)
    stage:SetClipsChildren(true)
    Utils.SetBackdrop(stage, Media.Backdrops.Small, { 0.04, 0.03, 0.03, 1 }, Colors.Border)
    self.paperdollStage = stage

    -- Blizzard Racial Background Textures (monochrome/desaturated + top/bottom vignette like CharacterFrame)
    local bgContainer = CreateFrame("Frame", nil, stage)
    bgContainer:SetPoint("TOPLEFT", stage, "TOPLEFT", 2, -2)
    bgContainer:SetPoint("BOTTOMRIGHT", stage, "BOTTOMRIGHT", -2, 2)
    bgContainer:SetFrameLevel(stage:GetFrameLevel() + 1)

    local bgFull = bgContainer:CreateTexture(nil, "BACKGROUND")
    bgFull:SetAllPoints(bgContainer)
    bgFull:SetDesaturated(true)
    bgFull:SetVertexColor(0.62, 0.62, 0.65)
    bgFull:SetAlpha(0.88)
    stage.bgFull = bgFull

    local bgTL = bgContainer:CreateTexture(nil, "BACKGROUND")
    bgTL:SetPoint("TOPLEFT", bgContainer, "TOPLEFT", 0, 0)
    bgTL:SetPoint("BOTTOMRIGHT", bgContainer, "TOPLEFT", 412, -260)
    bgTL:SetDesaturated(true)
    bgTL:SetVertexColor(0.62, 0.62, 0.65)
    bgTL:SetAlpha(0.88)
    stage.bgTL = bgTL

    local bgTR = bgContainer:CreateTexture(nil, "BACKGROUND")
    bgTR:SetPoint("TOPLEFT", bgTL, "TOPRIGHT", 0, 0)
    bgTR:SetPoint("BOTTOMRIGHT", bgContainer, "TOPRIGHT", 0, -260)
    bgTR:SetDesaturated(true)
    bgTR:SetVertexColor(0.62, 0.62, 0.65)
    bgTR:SetAlpha(0.88)
    stage.bgTR = bgTR

    local bgBL = bgContainer:CreateTexture(nil, "BACKGROUND")
    bgBL:SetPoint("TOPLEFT", bgTL, "BOTTOMLEFT", 0, 0)
    bgBL:SetPoint("BOTTOMRIGHT", bgContainer, "BOTTOMLEFT", 412, 0)
    bgBL:SetTexCoord(0, 1, 0, 0.78)
    bgBL:SetDesaturated(true)
    bgBL:SetVertexColor(0.62, 0.62, 0.65)
    bgBL:SetAlpha(0.88)
    stage.bgBL = bgBL

    local bgBR = bgContainer:CreateTexture(nil, "BACKGROUND")
    bgBR:SetPoint("TOPLEFT", bgTL, "BOTTOMRIGHT", 0, 0)
    bgBR:SetPoint("BOTTOMRIGHT", bgContainer, "BOTTOMRIGHT", 0, 0)
    bgBR:SetTexCoord(0, 1, 0, 0.78)
    bgBR:SetDesaturated(true)
    bgBR:SetVertexColor(0.62, 0.62, 0.65)
    bgBR:SetAlpha(0.88)
    stage.bgBR = bgBR

    -- Subtle overall darken layer
    local bgOverlay = bgContainer:CreateTexture(nil, "BORDER")
    bgOverlay:SetAllPoints(bgContainer)
    bgOverlay:SetColorTexture(0.02, 0.02, 0.02, 0.28)

    local function ApplyVerticalGradient(tex, botA, topA)
        tex:SetColorTexture(1, 1, 1, 1)
        if tex.SetGradient and _G.CreateColor then
            tex:SetGradient("VERTICAL", _G.CreateColor(0, 0, 0, botA), _G.CreateColor(0, 0, 0, topA))
        elseif tex.SetGradientAlpha then
            tex:SetGradientAlpha("VERTICAL", 0, 0, 0, botA, 0, 0, 0, topA)
        else
            tex:SetColorTexture(0, 0, 0, math.max(botA, topA) * 0.5)
        end
    end

    -- Top Vignette Gradient (matches WoW Character Frame dark top fade)
    local topVignette = bgContainer:CreateTexture(nil, "ARTWORK")
    topVignette:SetPoint("TOPLEFT", bgContainer, "TOPLEFT", 0, 0)
    topVignette:SetPoint("TOPRIGHT", bgContainer, "TOPRIGHT", 0, 0)
    topVignette:SetHeight(125)
    ApplyVerticalGradient(topVignette, 0.0, 0.92)

    -- Bottom Vignette Gradient (for crisp weapon slots & hint readability)
    local botVignette = bgContainer:CreateTexture(nil, "ARTWORK")
    botVignette:SetPoint("BOTTOMLEFT", bgContainer, "BOTTOMLEFT", 0, 0)
    botVignette:SetPoint("BOTTOMRIGHT", bgContainer, "BOTTOMRIGHT", 0, 0)
    botVignette:SetHeight(72)
    ApplyVerticalGradient(botVignette, 0.78, 0.0)

    ApplyRacialBackground(stage)

    -- 3D Interactive Character Model (DressUpModel supports TryOn!)
    local model = CreateFrame("DressUpModel", "AtlasLootJournal_Prettier_GearSearchModel", stage)
    model:SetPoint("TOPLEFT", stage, "TOPLEFT", 58, -6)
    model:SetPoint("BOTTOMRIGHT", stage, "BOTTOMRIGHT", -58, 56)
    model:SetFrameLevel(stage:GetFrameLevel() + 3)
    model:EnableMouse(true)
    model:EnableMouseWheel(true)
    self.charModel = model
    self.modelFacing = 0
    self.modelZoom = 0

    model:SetScript("OnMouseDown", function(selfModel, btn)
        if btn == "LeftButton" then
            selfModel.isRotating = true
            selfModel.lastX = GetCursorPosition()
        end
    end)
    model:SetScript("OnMouseUp", function(selfModel, btn)
        if btn == "LeftButton" then
            selfModel.isRotating = false
        end
    end)
    model:SetScript("OnUpdate", function(selfModel)
        if selfModel.isRotating then
            local curX = GetCursorPosition()
            local delta = (curX - (selfModel.lastX or curX)) * 0.015
            selfModel.lastX = curX
            GearSearch.modelFacing = (GearSearch.modelFacing or 0) + delta
            selfModel:SetFacing(GearSearch.modelFacing)
        end
    end)
    model:SetScript("OnMouseWheel", function(selfModel, delta)
        GearSearch.modelZoom = math.max(-0.5, math.min(1.8, (GearSearch.modelZoom or 0) + delta * 0.25))
        if selfModel.SetPosition then
            selfModel:SetPosition(GearSearch.modelZoom, 0, -0.05)
        end
    end)

    -- Subtle bottom hint under weapon slots
    local modelHint = stage:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    modelHint:SetPoint("BOTTOM", stage, "BOTTOM", 0, 5)
    modelHint:SetTextColor(0.76, 0.72, 0.64, 0.85)
    leftPanel.ModelHint = modelHint

    -- Create all 19 Paperdoll Equipment Slot Buttons (Original Blizzard Bronze Frame + WhiteIconFrame Quality Border)
    local ORNATE_SLOT_BACKDROP = {
        bgFile   = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
        tile     = true,
        tileSize = 16,
        edgeSize = 32,
        insets   = { left = 8, right = 8, top = 8, bottom = 8 },
    }

    self.slotButtons = {}
    local slotSize = 46
    local colGap = 41
    local colTopY = -8

    for _, def in ipairs(PAPERDOLL_SLOTS) do
        local btn = CreateFrame("Button", nil, stage, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        btn:SetSize(slotSize, slotSize)
        btn:SetFrameLevel(stage:GetFrameLevel() + 6)
        btn.slotDef = def

        if def.col == "LEFT" then
            btn:SetPoint("TOPLEFT", stage, "TOPLEFT", 10, colTopY - (def.idx - 1) * colGap)
        elseif def.col == "RIGHT" then
            btn:SetPoint("TOPRIGHT", stage, "TOPRIGHT", -10, colTopY - (def.idx - 1) * colGap)
        else
            -- Bottom 3 weapon slots centered: offsets -46, 0, +46
            local xOff = (def.idx - 2) * 46
            btn:SetPoint("BOTTOM", stage, "BOTTOM", xOff, 22)
        end

        btn:SetBackdrop(ORNATE_SLOT_BACKDROP)
        btn:SetBackdropColor(0.03, 0.03, 0.03, 0.96)
        btn:SetBackdropBorderColor(0.85, 0.80, 0.75, 1.0)

        local icon = btn:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("TOPLEFT", btn, "TOPLEFT", 8, -8)
        icon:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -8, 8)
        btn.Icon = icon

        -- Original Blizzard chamfered Icon Quality Border (WhiteIconFrame)
        local qOverlay = btn:CreateTexture(nil, "OVERLAY", nil, 1)
        qOverlay:SetPoint("TOPLEFT", btn, "TOPLEFT", 7, -7)
        qOverlay:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -7, 7)
        qOverlay:SetTexture("Interface\\Common\\WhiteIconFrame")
        qOverlay:SetVertexColor(0.35, 0.32, 0.28, 0.75)
        btn.QualityOverlay = qOverlay

        local selGlow = btn:CreateTexture(nil, "OVERLAY", nil, 2)
        selGlow:SetPoint("TOPLEFT", btn, "TOPLEFT", -11, 11)
        selGlow:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", 11, -11)
        selGlow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
        selGlow:SetBlendMode("ADD")
        selGlow:SetVertexColor(1, 0.84, 0.18, 0.95)
        selGlow:Hide()
        btn.SelectedGlow = selGlow

        local hl = btn:CreateTexture(nil, "HIGHLIGHT")
        hl:SetPoint("TOPLEFT", btn, "TOPLEFT", 8, -8)
        hl:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", -8, 8)
        hl:SetColorTexture(1, 0.88, 0.45, 0.24)

        btn:SetScript("OnEnter", function(selfBtn)
            local d = selfBtn.slotDef
            local GL = GetGearLocale()
            GameTooltip:SetOwner(selfBtn, d.col == "RIGHT" and "ANCHOR_LEFT" or "ANCHOR_RIGHT")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(GearSearch:GetSlotLabel(d.key), 1, 0.82, 0)

            local eqLink = GetInventoryItemLink("player", d.slotId)
            if eqLink then
                GameTooltip:AddDoubleLine(GL.EquippedLabel or "Equipped:", eqLink, 0.72, 0.72, 0.72, 1, 1, 1)
            else
                GameTooltip:AddDoubleLine(GL.EquippedLabel or "Equipped:", GL.EmptySlot or "Empty", 0.72, 0.72, 0.72, 0.55, 0.55, 0.55)
            end

            local cnt = (GearSearch.itemsBySlot[d.key] and #GearSearch.itemsBySlot[d.key]) or 0
            GameTooltip:AddLine(string.format(GL.DbItemsCountFmt or "%d items in database", cnt), 0.45, 0.85, 1)
            GameTooltip:AddLine(" ")
            if GearSearch.selectedSlot == d.key then
                GameTooltip:AddLine(GL.ClickToClearSlot or "", 0.85, 0.85, 0.85)
            else
                GameTooltip:AddLine(GL.ClickToFilterSlot or "", 0.85, 0.85, 0.85)
            end
            GameTooltip:Show()
        end)

        btn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)

        btn:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            local targetSlot = selfBtn.slotDef.key
            if GearSearch.selectedSlot == targetSlot then
                GearSearch:SelectSlot("ALL")
            else
                GearSearch:SelectSlot(targetSlot)
            end
        end)

        self.slotButtons[#self.slotButtons + 1] = btn
    end

    -- ---------------------------------------------------------------------
    -- B. Right Panel: Filter Controls & Matching DB Items List
    -- ---------------------------------------------------------------------
    local rightPanel = CreateFrame("Frame", "AtlasLootJournal_Prettier_GearSearchDetailPanel", mainFrame, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    rightPanel:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -22, -82)
    rightPanel:SetPoint("BOTTOM", contentFrame, "BOTTOM", 0, 0)
    rightPanel:SetWidth(320)
    rightPanel:SetFrameLevel(mainFrame:GetFrameLevel() + 25)
    rightPanel:EnableMouse(true)
    rightPanel:Hide()
    Utils.SetBackdrop(rightPanel, Media.Backdrops.Row, Colors.SurfaceDark, Colors.Border)
    self.rightDetailPanel = rightPanel

    -- 1. Header Card (Selected Slot + Match Count)
    local headerCard = CreateFrame("Frame", nil, rightPanel, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    headerCard:SetPoint("TOPLEFT", rightPanel, "TOPLEFT", 8, -8)
    headerCard:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", -8, -8)
    headerCard:SetHeight(34)
    Utils.SetBackdrop(headerCard, Media.Backdrops.Small, { 0.08, 0.06, 0.05, 0.96 }, Colors.Border)

    local hIcon = headerCard:CreateTexture(nil, "ARTWORK")
    hIcon:SetSize(22, 22)
    hIcon:SetPoint("LEFT", headerCard, "LEFT", 7, 0)
    rightPanel.HeaderIcon = hIcon

    local hTitle = headerCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    hTitle:SetPoint("LEFT", hIcon, "RIGHT", 7, 0)
    hTitle:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    rightPanel.HeaderTitle = hTitle

    local countBadge = headerCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    countBadge:SetPoint("RIGHT", headerCard, "RIGHT", -8, 0)
    rightPanel.CountBadge = countBadge

    -- 2. Level Range Toggle + Usable By My Class Row
    local lvlRow = CreateFrame("Frame", nil, rightPanel)
    lvlRow:SetPoint("TOPLEFT", headerCard, "BOTTOMLEFT", 0, -6)
    lvlRow:SetPoint("TOPRIGHT", headerCard, "BOTTOMRIGHT", 0, -6)
    lvlRow:SetHeight(24)

    local myLvlBtn = CreateFrame("Button", nil, lvlRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    myLvlBtn:SetPoint("TOPLEFT", lvlRow, "TOPLEFT", 0, 0)
    myLvlBtn:SetPoint("BOTTOMLEFT", lvlRow, "BOTTOMLEFT", 0, 0)
    myLvlBtn:SetWidth(92)
    local myLvlLbl = myLvlBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    myLvlLbl:SetPoint("CENTER")
    myLvlBtn.label = myLvlLbl
    myLvlBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch.levelMode = "MY_RANGE"
        GearSearch:UpdateFilterControls()
        GearSearch:RefreshResults()
    end)
    rightPanel.MyLevelBtn = myLvlBtn

    local allLvlBtn = CreateFrame("Button", nil, lvlRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    allLvlBtn:SetPoint("TOPLEFT", myLvlBtn, "TOPRIGHT", 4, 0)
    allLvlBtn:SetPoint("BOTTOMLEFT", myLvlBtn, "BOTTOMRIGHT", 4, 0)
    allLvlBtn:SetWidth(92)
    local allLvlLbl = allLvlBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    allLvlLbl:SetPoint("CENTER")
    allLvlBtn.label = allLvlLbl
    allLvlBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch.levelMode = "ALL"
        GearSearch:UpdateFilterControls()
        GearSearch:RefreshResults()
    end)
    rightPanel.AllLevelsBtn = allLvlBtn

    -- Usable Only Checkbox (aligned on right of Row 1)
    local usableCheck = CreateFrame("Button", nil, lvlRow)
    usableCheck:SetPoint("LEFT", allLvlBtn, "RIGHT", 8, 0)
    usableCheck:SetPoint("RIGHT", lvlRow, "RIGHT", 0, 0)
    usableCheck:SetHeight(24)

    local cbBox = CreateFrame("Frame", nil, usableCheck, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    cbBox:SetSize(16, 16)
    cbBox:SetPoint("LEFT", usableCheck, "LEFT", 0, 0)
    usableCheck.Box = cbBox

    local cbTick = cbBox:CreateTexture(nil, "OVERLAY")
    cbTick:SetPoint("TOPLEFT", cbBox, "TOPLEFT", 2, -2)
    cbTick:SetPoint("BOTTOMRIGHT", cbBox, "BOTTOMRIGHT", -2, 2)
    cbTick:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
    usableCheck.Tick = cbTick

    local cbLabel = usableCheck:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    cbLabel:SetPoint("LEFT", cbBox, "RIGHT", 5, 0)
    cbLabel:SetPoint("RIGHT", usableCheck, "RIGHT", 0, 0)
    cbLabel:SetJustifyH("LEFT")
    cbLabel:SetWordWrap(false)
    usableCheck.Label = cbLabel

    usableCheck:SetScript("OnEnter", function(selfCb)
        GameTooltip:SetOwner(selfCb, "ANCHOR_TOP")
        GameTooltip:SetText(GetGearLocale().UsableOnlyTip or "", 1, 0.82, 0, 1, true)
        GameTooltip:Show()
    end)
    usableCheck:SetScript("OnLeave", function() GameTooltip:Hide() end)
    usableCheck:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch.usableOnly = not GearSearch.usableOnly
        GearSearch:UpdateFilterControls()
        GearSearch:RefreshResults()
    end)
    rightPanel.UsableCheck = usableCheck

    -- 3. Subtype Selector | Multi-Select Source Filter Row
    local filterRow = CreateFrame("Frame", nil, rightPanel)
    filterRow:SetPoint("TOPLEFT", lvlRow, "BOTTOMLEFT", 0, -6)
    filterRow:SetPoint("TOPRIGHT", lvlRow, "BOTTOMRIGHT", 0, -6)
    filterRow:SetHeight(24)

    local subtypeBtn = CreateFrame("Button", nil, filterRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    subtypeBtn:SetPoint("TOPLEFT", filterRow, "TOPLEFT", 0, 0)
    subtypeBtn:SetPoint("BOTTOMRIGHT", filterRow, "BOTTOM", -3, 0)
    Utils.SetBackdrop(subtypeBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local subLbl = subtypeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subLbl:SetPoint("LEFT", subtypeBtn, "LEFT", 8, 0)
    subLbl:SetPoint("RIGHT", subtypeBtn, "RIGHT", -18, 0)
    subLbl:SetJustifyH("LEFT")
    subLbl:SetWordWrap(false)
    subtypeBtn.label = subLbl
    local subArrow = subtypeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    subArrow:SetPoint("RIGHT", subtypeBtn, "RIGHT", -6, 0)
    subArrow:SetText("v")
    subArrow:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    subtypeBtn:SetScript("OnEnter", function(selfBtn)
        if selfBtn:IsEnabled() then
            Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.BorderLight)
        end
    end)
    subtypeBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    subtypeBtn:SetScript("OnClick", function(selfBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch:ToggleSubtypeMenu(selfBtn)
    end)
    rightPanel.SubtypeBtn = subtypeBtn

    local sourceBtn = CreateFrame("Button", nil, filterRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    sourceBtn:SetPoint("TOPLEFT", filterRow, "TOP", 3, 0)
    sourceBtn:SetPoint("BOTTOMRIGHT", filterRow, "BOTTOMRIGHT", 0, 0)
    Utils.SetBackdrop(sourceBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local srcLbl = sourceBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    srcLbl:SetPoint("LEFT", sourceBtn, "LEFT", 8, 0)
    srcLbl:SetPoint("RIGHT", sourceBtn, "RIGHT", -18, 0)
    srcLbl:SetJustifyH("LEFT")
    srcLbl:SetWordWrap(false)
    sourceBtn.label = srcLbl
    local srcArrow = sourceBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    srcArrow:SetPoint("RIGHT", sourceBtn, "RIGHT", -6, 0)
    srcArrow:SetText("v")
    srcArrow:SetTextColor(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 1)
    sourceBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.BorderLight)
    end)
    sourceBtn:SetScript("OnLeave", function()
        GearSearch:UpdateFilterControls()
    end)
    sourceBtn:SetScript("OnClick", function(selfBtn)
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        GearSearch:ToggleSourceMenu(selfBtn)
    end)
    rightPanel.SourceBtn = sourceBtn

    -- 3b. Multi-Select Quality Filter Row (All | White | Green | Blue | Epic | Legendary)
    local qualityRow = CreateFrame("Frame", nil, rightPanel)
    qualityRow:SetPoint("TOPLEFT", filterRow, "BOTTOMLEFT", 0, -6)
    qualityRow:SetPoint("TOPRIGHT", filterRow, "BOTTOMRIGHT", 0, -6)
    qualityRow:SetHeight(22)

    rightPanel.QualityButtons = {}
    local qualGap = 4
    local qualTotalW = 304
    local qualBtnW = math.floor((qualTotalW - qualGap * 5) / 6)

    for idx = 0, 5 do
        local qb = CreateFrame("Button", nil, qualityRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
        qb:SetSize(qualBtnW, 22)
        if idx == 0 then
            qb:SetPoint("LEFT", qualityRow, "LEFT", 0, 0)
        elseif idx == 5 then
            qb:SetPoint("LEFT", rightPanel.QualityButtons[idx - 1], "RIGHT", qualGap, 0)
            qb:SetPoint("RIGHT", qualityRow, "RIGHT", 0, 0)
        else
            qb:SetPoint("LEFT", rightPanel.QualityButtons[idx - 1], "RIGHT", qualGap, 0)
        end
        qb.qualityID = idx

        local qLbl = qb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        qLbl:SetPoint("CENTER", qb, "CENTER", 0, 0)
        qLbl:SetWordWrap(false)
        qb.label = qLbl

        qb:SetScript("OnEnter", function(selfBtn)
            local GL = GetGearLocale()
            GameTooltip:SetOwner(selfBtn, "ANCHOR_TOP")
            if selfBtn.qualityID == 0 then
                GameTooltip:SetText(GL.QualAll or "All", 1, 0.82, 0)
            else
                local r, g, b = GetQualityRGB(selfBtn.qualityID)
                local fullName = _G["ITEM_QUALITY" .. selfBtn.qualityID .. "_DESC"] or (GL["Qual" .. selfBtn.qualityID] or "")
                GameTooltip:SetText(fullName, r, g, b)
                GameTooltip:AddLine(GL.QualTipMulti or "Click to toggle (multi-select)", 0.8, 0.8, 0.8)
            end
            GameTooltip:Show()
        end)
        qb:SetScript("OnLeave", function() GameTooltip:Hide() end)
        qb:SetScript("OnClick", function(selfBtn)
            PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
            if selfBtn.qualityID == 0 then
                wipe(GearSearch.selectedQualities)
            else
                local q = selfBtn.qualityID
                if GearSearch.selectedQualities[q] then
                    GearSearch.selectedQualities[q] = nil
                else
                    GearSearch.selectedQualities[q] = true
                end
                -- If all 5 qualities are selected, snap cleanly back to "All"
                local countOn = 0
                for k = 1, 5 do
                    if GearSearch.selectedQualities[k] then countOn = countOn + 1 end
                end
                if countOn == 5 then
                    wipe(GearSearch.selectedQualities)
                end
            end
            GearSearch:UpdateFilterControls()
            GearSearch:RefreshResults()
        end)

        rightPanel.QualityButtons[idx] = qb
    end

    -- 4. Live Search Box + Sort Toggle Row
    local searchRow = CreateFrame("Frame", nil, rightPanel)
    searchRow:SetPoint("TOPLEFT", qualityRow, "BOTTOMLEFT", 0, -6)
    searchRow:SetPoint("TOPRIGHT", qualityRow, "BOTTOMRIGHT", 0, -6)
    searchRow:SetHeight(24)

    local sortBtn = CreateFrame("Button", nil, searchRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    sortBtn:SetPoint("TOPRIGHT", searchRow, "TOPRIGHT", 0, 0)
    sortBtn:SetPoint("BOTTOMRIGHT", searchRow, "BOTTOMRIGHT", 0, 0)
    sortBtn:SetWidth(70)
    Utils.SetBackdrop(sortBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    local sortLbl = sortBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sortLbl:SetPoint("CENTER")
    sortBtn.label = sortLbl
    sortBtn:SetScript("OnEnter", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.ElementHover, Colors.BorderLight)
    end)
    sortBtn:SetScript("OnLeave", function(selfBtn)
        Utils.SetBackdrop(selfBtn, Media.Backdrops.Small, Colors.Element, Colors.Border)
    end)
    sortBtn:SetScript("OnClick", function()
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
        local curIdx = 1
        for i, m in ipairs(SORT_ORDER) do
            if m == GearSearch.sortMode then curIdx = i break end
        end
        GearSearch.sortMode = SORT_ORDER[(curIdx % #SORT_ORDER) + 1]
        GearSearch:UpdateFilterControls()
        GearSearch:RefreshResults()
    end)
    rightPanel.SortBtn = sortBtn

    local searchWrap = CreateFrame("Frame", nil, searchRow, _G.BackdropTemplateMixin and "BackdropTemplate" or nil)
    searchWrap:SetPoint("TOPLEFT", searchRow, "TOPLEFT", 0, 0)
    searchWrap:SetPoint("BOTTOMRIGHT", sortBtn, "BOTTOMLEFT", -6, 0)
    Utils.SetBackdrop(searchWrap, Media.Backdrops.Small, { 0.04, 0.03, 0.03, 0.96 }, Colors.Border)

    local searchBox = CreateFrame("EditBox", nil, searchWrap)
    searchBox:SetPoint("TOPLEFT", searchWrap, "TOPLEFT", 7, -1)
    searchBox:SetPoint("BOTTOMRIGHT", searchWrap, "BOTTOMRIGHT", -20, 1)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject("GameFontHighlightSmall")
    searchBox:SetTextColor(1, 1, 1, 1)

    local placeholder = searchBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    placeholder:SetPoint("LEFT", searchBox, "LEFT", 0, 0)
    placeholder:SetText(L.SearchPlaceholder or "Search...")
    searchBox.Placeholder = placeholder

    local clearBtn = CreateFrame("Button", nil, searchWrap)
    clearBtn:SetSize(16, 16)
    clearBtn:SetPoint("RIGHT", searchWrap, "RIGHT", -3, 0)
    local clearTxt = clearBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    clearTxt:SetPoint("CENTER")
    clearTxt:SetText("x")
    clearTxt:SetTextColor(0.7, 0.7, 0.7, 1)
    clearBtn:Hide()
    clearBtn:SetScript("OnClick", function()
        searchBox:SetText("")
        searchBox:ClearFocus()
    end)
    searchBox.ClearBtn = clearBtn

    searchBox:SetScript("OnEscapePressed", function(selfBox) selfBox:ClearFocus() end)
    searchBox:SetScript("OnEnterPressed", function(selfBox) selfBox:ClearFocus() end)
    searchBox:SetScript("OnTextChanged", function(selfBox)
        local txt = selfBox:GetText() or ""
        if txt ~= "" then
            selfBox.Placeholder:Hide()
            selfBox.ClearBtn:Show()
        else
            selfBox.Placeholder:Show()
            selfBox.ClearBtn:Hide()
        end
        GearSearch.searchText = txt
        GearSearch:RefreshResults()
    end)
    rightPanel.SearchBox = searchBox
    self.searchBox = searchBox

    -- 5. Scrollable Results List
    local scrollFrame = CreateFrame("ScrollFrame", "AtlasLootJournal_Prettier_GearSearchScrollFrame", rightPanel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", searchRow, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", rightPanel, "BOTTOMRIGHT", -10, 8)
    self.resultsScrollFrame = scrollFrame

    local sb = scrollFrame.ScrollBar or _G["AtlasLootJournal_Prettier_GearSearchScrollFrameScrollBar"]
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
    scrollChild:SetSize(292, 320)
    scrollFrame:SetScrollChild(scrollChild)
    self.resultsScrollChild = scrollChild

    scrollFrame:HookScript("OnLeave", function(selfSF)
        if GearSearch.deferredRefresh and not selfSF:IsMouseOver() then
            GearSearch.deferredRefresh = nil
            GearSearch:RefreshResults()
        end
    end)

    local emptyText = scrollFrame:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    emptyText:SetPoint("CENTER", scrollFrame, "CENTER", 0, 10)
    emptyText:SetWidth(260)
    emptyText:SetJustifyH("CENTER")
    emptyText:Hide()
    rightPanel.EmptyText = emptyText

    -- Event watcher for live equipment updates & async item data caching
    if not self.eventFrame then
        local ef = CreateFrame("Frame")
        ef:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
        ef:RegisterEvent("PLAYER_LEVEL_UP")
        ef:RegisterEvent("GET_ITEM_INFO_RECEIVED")
        ef:SetScript("OnEvent", function(_, event, arg1, arg2)
            if not GearSearch:IsShown() then return end
            if event == "PLAYER_EQUIPMENT_CHANGED" then
                GearSearch:UpdatePaperdollSlots()
                GearSearch:ResetCharacterModel()
            elseif event == "PLAYER_LEVEL_UP" then
                GearSearch:UpdateCharacterHeader()
                GearSearch:UpdateFilterControls()
                GearSearch:RefreshResults()
            elseif event == "GET_ITEM_INFO_RECEIVED" then
                if arg1 and arg2 and GearSearch.itemByID[arg1] then
                    local entry = GearSearch.itemByID[arg1]
                    if not entry.cached then
                        PopulateItemCache(entry)
                        GearSearch:ScheduleRefresh()
                    end
                end
            end
        end)
        self.eventFrame = ef
    end

    return leftPanel
end

-- =========================================================================
-- 11. Public Module Lifecycle API (Show / Hide / SelectSlot / Theme / Locale)
-- =========================================================================
function GearSearch:GetHeaderTitle()
    local L = GetGearLocale()
    local slotLabel = self:GetSlotLabel(self.selectedSlot or "ALL")
    return string.format("|cffffd100%s|r  |cff888888—  %s|r", L.ModuleTitle or "Gear Search", slotLabel)
end

function GearSearch:UpdateHeaderTitle()
    local AtlasLoot = _G.AtlasLootJournal
    local contentFrame = AtlasLoot and AtlasLoot.GUI and AtlasLoot.GUI.frame and AtlasLoot.GUI.frame.contentFrame
    if not contentFrame or not contentFrame.title then return end
    contentFrame.title:SetText(self:GetHeaderTitle())
end

function GearSearch:IsShown()
    return (self.leftMainPanel and self.leftMainPanel:IsShown()) or false
end

function GearSearch:SelectSlot(slotKey)
    if not slotKey or slotKey == "" then slotKey = "ALL" end
    self.selectedSlot = slotKey
    self.selectedSubtype = "ALL"
    self:HideSubtypeMenu()

    if Prettier.SyncGearSearchSubDropDown then
        Prettier:SyncGearSearchSubDropDown(slotKey)
    end
    if self:IsShown() then
        self:UpdateHeaderTitle()
        self:UpdateCharacterHeader()
        self:UpdatePaperdollSlots()
        self:UpdateFilterControls()
        self:RefreshResults()
    end
end

function GearSearch:Show(optionalSlot)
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

    if optionalSlot and optionalSlot ~= "" then
        self.selectedSlot = optionalSlot
    elseif not self.selectedSlot then
        self.selectedSlot = "ALL"
    end

    if AtlasLoot.GUI.HideContentFrame then
        AtlasLoot.GUI:HideContentFrame()
    end

    self:BuildIndex()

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

    ApplyRacialBackground(self.paperdollStage)
    self:ResetCharacterModel()
    self:UpdateCharacterHeader()
    self:UpdatePaperdollSlots()
    self:UpdateFilterControls()
    self:RefreshResults()

    if Prettier.SyncGearSearchSubDropDown then
        Prettier:SyncGearSearchSubDropDown(self.selectedSlot)
    end
    if Prettier.UpdateNavBackButton then
        Prettier:UpdateNavBackButton()
    end
end

function GearSearch:Hide()
    self:HideSubtypeMenu()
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

function GearSearch:RefreshLocale()
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    if self:IsShown() then
        self:UpdateHeaderTitle()
        self:UpdateCharacterHeader()
        self:UpdateFilterControls()
        self:RefreshResults()
    end
end

function GearSearch:RefreshTheme()
    if not EnsureThemeRefs() then return end
    if not self.leftMainPanel or not self.rightDetailPanel then return end
    if self.resultsScrollFrame and self.resultsScrollFrame.ScrollBar then
        Utils.SkinScrollBar(self.resultsScrollFrame.ScrollBar)
    end
    if self:IsShown() then
        self:UpdateCharacterHeader()
        self:UpdatePaperdollSlots()
        self:UpdateFilterControls()
        self:RefreshResults()
    end
end
