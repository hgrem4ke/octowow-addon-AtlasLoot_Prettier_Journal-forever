-- AtlasLoot Prettier Journal (OctoWoW) - Profession Specializations Guide Database
-- Pros, cons, recommended classes, key recipes and trainers, checked against https://octowow.st/db/
local addonName, Prettier = ...

local SpecData = {}
Prettier.SpecializationData = SpecData

-- =========================================================================
-- 1. UI Labels (All 12 Locales)
-- =========================================================================
local UI_LABELS = {
    deDE = {
        TAB_SHORT            = "Spezialis.",
        TAB_FULL             = "Berufsspezialisierungen (Vor- & Nachteile)",
        TAB_DESC             = "OctoWoW: Erklärungen, Vor- & Nachteile, Rezepte & Lehrer",
        COUNT_FMT            = "%d Spezialisierungen",
        HDR_OVERVIEW         = "Übersicht & Schwerpunkt (OctoWoW)",
        HDR_PROS             = "Vorteile (+)",
        HDR_CONS             = "Nachteile (-)",
        HDR_RECOMMENDED      = "Empfohlen für:",
        HDR_KEY_RECIPES      = "Wichtige Rezepte & OctoWoW-Rezepte",
        HDR_UNLOCK           = "Freischaltung & Lehrer",
        HDR_REQUIREMENTS     = "Voraussetzung:",
        HDR_PROFESSION       = "Beruf:",
        HDR_TRAINER_LOC      = "Lehrer-Standort:",
        REQ_FMT              = "Skill %d & Stufe %d",
        REQ_NONE             = "Keine feste Spezialisierung",
        GRP_LW               = "Lederverarbeitung",
        GRP_BS               = "Schmiedekunst",
        GRP_ENG              = "Ingenieurskunst",
        GRP_JC               = "Juwelierskunst",
        GRP_OTHER            = "Weitere Berufe (Ohne feste Spezialisierung)",
        TT_CLICK_SPEC        = "Linksklick:Vor- & Nachteile anzeigen",
        TT_SHIFT_SPEC        = "Shift-Klick:Kurzinfo in den Chat posten",
        NO_TRAINER_NOTE      = "Für diesen Eintrag gibt es keinen einzelnen Spezialisierungslehrer.",
        HDR_RECIPE_SOURCE    = "Rezept-Herkunft:",
        SRC_TRAINER          = "Direkt beim Spezialisierungs-Lehrer erlernbar",
        SRC_WORLD_DROP       = "Welt-Drop / Auktionshaus",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "Rechtsklick:Fundort auf Weltkarte markieren",
    },
    enUS = {
        TAB_SHORT            = "Specializ.",
        TAB_FULL             = "Profession Specializations (Pros & Cons)",
        TAB_DESC             = "OctoWoW: explanations, pros & cons, recipes & trainers",
        COUNT_FMT            = "%d Specializations",
        HDR_OVERVIEW         = "Overview & Focus (OctoWoW)",
        HDR_PROS             = "Pros (+)",
        HDR_CONS             = "Cons (-)",
        HDR_RECOMMENDED      = "Recommended for:",
        HDR_KEY_RECIPES      = "Key Recipes & OctoWoW Recipes",
        HDR_UNLOCK           = "How to Unlock & Trainers",
        HDR_REQUIREMENTS     = "Requirements:",
        HDR_PROFESSION       = "Profession:",
        HDR_TRAINER_LOC      = "Trainer Location:",
        REQ_FMT              = "Skill %d & Level %d",
        REQ_NONE             = "No exclusive specialization",
        GRP_LW               = "Leatherworking",
        GRP_BS               = "Blacksmithing",
        GRP_ENG              = "Engineering",
        GRP_JC               = "Jewelcrafting",
        GRP_OTHER            = "Other Professions (No Fixed Specialization)",
        TT_CLICK_SPEC        = "Left-Click:View Pros & Cons",
        TT_SHIFT_SPEC        = "Shift-Click:Post summary in Chat",
        NO_TRAINER_NOTE      = "No single specialization trainer applies to this entry.",
        HDR_RECIPE_SOURCE    = "Recipe Source:",
        SRC_TRAINER          = "Learned directly from Specialization Trainer",
        SRC_WORLD_DROP       = "World Drop / Auction House",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "Right-Click:Mark source on World Map",
    },
    frFR = {
        TAB_SHORT            = "Spécialis.",
        TAB_FULL             = "Spécialisations de métiers (Avantages & Inconvénients)",
        TAB_DESC             = "OctoWoW : explications, avantages, inconvénients, recettes et maîtres",
        COUNT_FMT            = "%d spécialisations",
        HDR_OVERVIEW         = "Présentation (OctoWoW)",
        HDR_PROS             = "Avantages (+)",
        HDR_CONS             = "Inconvénients (-)",
        HDR_RECOMMENDED      = "Recommandé pour :",
        HDR_KEY_RECIPES      = "Recettes clés et recettes OctoWoW",
        HDR_UNLOCK           = "Déblocage & Maîtres",
        HDR_REQUIREMENTS     = "Prérequis :",
        HDR_PROFESSION       = "Métier :",
        HDR_TRAINER_LOC      = "Maître :",
        REQ_FMT              = "Compétence %d & Niveau %d",
        REQ_NONE             = "Pas de spécialisation exclusive",
        GRP_LW               = "Travail du cuir",
        GRP_BS               = "Forge",
        GRP_ENG              = "Ingénierie",
        GRP_JC               = "Joaillerie",
        GRP_OTHER            = "Autres métiers (Sans spécialisation fixe)",
        TT_CLICK_SPEC        = "Clic gauche:Voir les avantages & inconvénients",
        TT_SHIFT_SPEC        = "Maj-Clic:Poster le résumé dans le chat",
        NO_TRAINER_NOTE      = "Aucun maître de spécialisation unique pour cette entrée.",
        HDR_RECIPE_SOURCE    = "Source de la recette :",
        SRC_TRAINER          = "Appris directement auprès du maître de spécialisation",
        SRC_WORLD_DROP       = "Butin mondial / Hôtel des ventes",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "Clic droit:Marquer sur la carte du monde",
    },
    esES = {
        TAB_SHORT            = "Especializ.",
        TAB_FULL             = "Especializaciones de profesión (Ventajas y Desventajas)",
        TAB_DESC             = "OctoWoW: Explicaciones, ventajas, desventajas, recetas OctoWoW e instructores",
        COUNT_FMT            = "%d especializaciones",
        HDR_OVERVIEW         = "Descripción y Enfoque (OctoWoW)",
        HDR_PROS             = "Ventajas (+)",
        HDR_CONS             = "Desventajas (-)",
        HDR_RECOMMENDED      = "Recomendado para:",
        HDR_KEY_RECIPES      = "Recetas clave y Destacados OctoWoW",
        HDR_UNLOCK           = "Desbloqueo e Instructores",
        HDR_REQUIREMENTS     = "Requisitos:",
        HDR_PROFESSION       = "Profesión:",
        HDR_TRAINER_LOC      = "Instructor:",
        REQ_FMT              = "Habilidad %d y Nivel %d",
        REQ_NONE             = "Sin especialización exclusiva",
        GRP_LW               = "Peletería",
        GRP_BS               = "Herrería",
        GRP_ENG              = "Ingeniería",
        GRP_JC               = "Joyería",
        GRP_OTHER            = "Otras profesiones (Sin especialización fija)",
        TT_CLICK_SPEC        = "Clic izquierdo:Ver ventajas y desventajas",
        TT_SHIFT_SPEC        = "Mayús-Clic:Publicar resumen en el chat",
        NO_TRAINER_NOTE      = "No hay un único instructor de especialización para esta entrada.",
        HDR_RECIPE_SOURCE    = "Origen de la receta:",
        SRC_TRAINER          = "Se aprende directamente del instructor de especialización",
        SRC_WORLD_DROP       = "Botín mundial / Casa de Subastas",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "Clic derecho:Marcar en el mapa del mundo",
    },
    ruRU = {
        TAB_SHORT            = "Специал.",
        TAB_FULL             = "Специализации профессий (Плюсы и Минусы)",
        TAB_DESC             = "OctoWoW: Объяснения, плюсы и минусы, рецепты OctoWoW и учителя",
        COUNT_FMT            = "%d специализаций",
        HDR_OVERVIEW         = "Обзор и направленность (OctoWoW)",
        HDR_PROS             = "Преимущества (+)",
        HDR_CONS             = "Недостатки (-)",
        HDR_RECOMMENDED      = "Рекомендуется для:",
        HDR_KEY_RECIPES      = "Ключевые рецепты и новинки OctoWoW",
        HDR_UNLOCK           = "Получение и учителя",
        HDR_REQUIREMENTS     = "Требования:",
        HDR_PROFESSION       = "Профессия:",
        HDR_TRAINER_LOC      = "Учитель:",
        REQ_FMT              = "Навык %d и Уровень %d",
        REQ_NONE             = "Нет эксклюзивной специализации",
        GRP_LW               = "Кожевничество",
        GRP_BS               = "Кузнечное дело",
        GRP_ENG              = "Инженерное дело",
        GRP_JC               = "Ювелирное дело",
        GRP_OTHER            = "Другие профессии (Без фиксированной специализации)",
        TT_CLICK_SPEC        = "ЛКМ:Показать плюсы и минусы",
        TT_SHIFT_SPEC        = "Shift-Клик:Отправить сводку в чат",
        NO_TRAINER_NOTE      = "Для этой записи нет отдельного учителя специализации.",
        HDR_RECIPE_SOURCE    = "Источник рецепта:",
        SRC_TRAINER          = "Изучается напрямую у учителя специализации",
        SRC_WORLD_DROP       = "Мировая добыча / Аукцион",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "ПКМ:Отметить на карте мира",
    },
    ptBR = {
        TAB_SHORT            = "Especializ.",
        TAB_FULL             = "Especializações de Profissão (Prós e Contras)",
        TAB_DESC             = "OctoWoW: Explicações, prós e contras, receitas OctoWoW e instrutores",
        COUNT_FMT            = "%d especializações",
        HDR_OVERVIEW         = "Visão Geral e Foco (OctoWoW)",
        HDR_PROS             = "Vantagens (+)",
        HDR_CONS             = "Desvantagens (-)",
        HDR_RECOMMENDED      = "Recomendado para:",
        HDR_KEY_RECIPES      = "Receitas Principais e Destaques OctoWoW",
        HDR_UNLOCK           = "Desbloqueio e Instrutores",
        HDR_REQUIREMENTS     = "Requisitos:",
        HDR_PROFESSION       = "Profissão:",
        HDR_TRAINER_LOC      = "Instrutor:",
        REQ_FMT              = "Perícia %d e Nível %d",
        REQ_NONE             = "Sem especialização exclusiva",
        GRP_LW               = "Couraria",
        GRP_BS               = "Ferraria",
        GRP_ENG              = "Engenharia",
        GRP_JC               = "Joalheria",
        GRP_OTHER            = "Outras Profissões (Sem Especialização Fixa)",
        TT_CLICK_SPEC        = "Clique esquerdo:Ver prós e contras",
        TT_SHIFT_SPEC        = "Shift-Clique:Enviar resumo no chat",
        NO_TRAINER_NOTE      = "Não há um único instrutor de especialização para esta entrada.",
        HDR_RECIPE_SOURCE    = "Origem da Receita:",
        SRC_TRAINER          = "Aprendido diretamente com o instrutor de especialização",
        SRC_WORLD_DROP       = "Saque mundial / Casa de Leilões",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "Clique direito:Marcar no Mapa-múndi",
    },
    itIT = {
        TAB_SHORT            = "Specializz.",
        TAB_FULL             = "Specializzazioni di Professione (Pro e Contro)",
        TAB_DESC             = "OctoWoW: Spiegazioni, pro e contro, ricette OctoWoW e istruttori",
        COUNT_FMT            = "%d specializzazioni",
        HDR_OVERVIEW         = "Panoramica e Focus (OctoWoW)",
        HDR_PROS             = "Vantaggi (+)",
        HDR_CONS             = "Svantaggi (-)",
        HDR_RECOMMENDED      = "Consigliato per:",
        HDR_KEY_RECIPES      = "Ricette chiave e Novità OctoWoW",
        HDR_UNLOCK           = "Sblocco e Istruttori",
        HDR_REQUIREMENTS     = "Requisiti:",
        HDR_PROFESSION       = "Professione:",
        HDR_TRAINER_LOC      = "Istruttore:",
        REQ_FMT              = "Abilità %d e Livello %d",
        REQ_NONE             = "Nessuna specializzazione esclusiva",
        GRP_LW               = "Conciatura",
        GRP_BS               = "Forgiatura",
        GRP_ENG              = "Ingegneria",
        GRP_JC               = "Oreficeria",
        GRP_OTHER            = "Altre Professioni (Nessuna Specializzazione Fissa)",
        TT_CLICK_SPEC        = "Clic sinistro:Mostra pro e contro",
        TT_SHIFT_SPEC        = "Maiusc-Clic:Invia riepilogo in chat",
        NO_TRAINER_NOTE      = "Nessun singolo istruttore di specializzazione per questa voce.",
        HDR_RECIPE_SOURCE    = "Fonte della ricetta:",
        SRC_TRAINER          = "Appreso direttamente dall'istruttore di specializzazione",
        SRC_WORLD_DROP       = "Bottino mondiale / Casa d'Aste",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "Clic destro:Segna sulla mappa del mondo",
    },
    koKR = {
        TAB_SHORT            = "전문기술",
        TAB_FULL             = "전문기술 전문화 (장점 및 단점)",
        TAB_DESC             = "OctoWoW: 설명, 장점과 단점, OctoWoW 도안 및 전문가 위치",
        COUNT_FMT            = "%d개 전문화",
        HDR_OVERVIEW         = "개요 및 핵심 특징 (OctoWoW)",
        HDR_PROS             = "장점 (+)",
        HDR_CONS             = "단점 (-)",
        HDR_RECOMMENDED      = "추천 직업:",
        HDR_KEY_RECIPES      = "핵심 도안 및 OctoWoW 신규 장비",
        HDR_UNLOCK           = "습득 방법 및 전문가",
        HDR_REQUIREMENTS     = "요구 조건:",
        HDR_PROFESSION       = "전문기술:",
        HDR_TRAINER_LOC      = "전문가 위치:",
        REQ_FMT              = "숙련도 %d 및 레벨 %d",
        REQ_NONE             = "고정 전문화 없음",
        GRP_LW               = "가죽세공",
        GRP_BS               = "대장기술",
        GRP_ENG              = "기계공학",
        GRP_JC               = "보석세공",
        GRP_OTHER            = "기타 전문기술 (고정 전문화 없음)",
        TT_CLICK_SPEC        = "좌클릭:장점과 단점 보기",
        TT_SHIFT_SPEC        = "Shift-클릭:채팅창에 요약 공유",
        NO_TRAINER_NOTE      = "이 항목에는 단일 전문화 기술 전문가가 없습니다.",
        HDR_RECIPE_SOURCE    = "도안 획득처:",
        SRC_TRAINER          = "전문화 기술 전문가에게 직접 습득",
        SRC_WORLD_DROP       = "월드 드롭 / 경매장",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "우클릭:세계 지도에 위치 표시",
    },
    zhCN = {
        TAB_SHORT            = "专业专精",
        TAB_FULL             = "专业分支专精（优缺点与详解）",
        TAB_DESC             = "OctoWoW：详细介绍、优缺点对比、OctoWoW 新配方与训练师",
        COUNT_FMT            = "%d 项专精",
        HDR_OVERVIEW         = "概述与定位（OctoWoW）",
        HDR_PROS             = "优点 (+)",
        HDR_CONS             = "缺点 (-)",
        HDR_RECOMMENDED      = "推荐职业：",
        HDR_KEY_RECIPES      = "核心配方与 OctoWoW 亮点",
        HDR_UNLOCK           = "解锁方式与训练师",
        HDR_REQUIREMENTS     = "学习条件：",
        HDR_PROFESSION       = "专业：",
        HDR_TRAINER_LOC      = "训练师位置：",
        REQ_FMT              = "技能 %d 且等级 %d",
        REQ_NONE             = "无互斥专精分支",
        GRP_LW               = "制皮",
        GRP_BS               = "锻造",
        GRP_ENG              = "工程学",
        GRP_JC               = "珠宝加工",
        GRP_OTHER            = "其他专业（无固定互斥专精）",
        TT_CLICK_SPEC        = "左键点击:查看优缺点详解",
        TT_SHIFT_SPEC        = "Shift+点击:发送简介到聊天框",
        NO_TRAINER_NOTE      = "此条目没有单一专属专精训练师。",
        HDR_RECIPE_SOURCE    = "配方来源：",
        SRC_TRAINER          = "直接在专精训练师处学习",
        SRC_WORLD_DROP       = "世界掉落 / 拍卖行",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "右键点击:在世界地图上标记来源位置",
    },
    zhTW = {
        TAB_SHORT            = "專業專精",
        TAB_FULL             = "專業分支專精（優缺點與詳解）",
        TAB_DESC             = "OctoWoW：詳細介紹、優缺點對比、OctoWoW 新配方與訓練師",
        COUNT_FMT            = "%d 項專精",
        HDR_OVERVIEW         = "概述與定位（OctoWoW）",
        HDR_PROS             = "優點 (+)",
        HDR_CONS             = "缺點 (-)",
        HDR_RECOMMENDED      = "推薦職業：",
        HDR_KEY_RECIPES      = "核心配方與 OctoWoW 亮點",
        HDR_UNLOCK           = "解鎖方式與訓練師",
        HDR_REQUIREMENTS     = "學習條件：",
        HDR_PROFESSION       = "專業：",
        HDR_TRAINER_LOC      = "訓練師位置：",
        REQ_FMT              = "技能 %d 且等級 %d",
        REQ_NONE             = "無互斥專精分支",
        GRP_LW               = "製皮",
        GRP_BS               = "鍛造",
        GRP_ENG              = "工程學",
        GRP_JC               = "珠寶設計",
        GRP_OTHER            = "其他專業（無固定互斥專精）",
        TT_CLICK_SPEC        = "左鍵點擊:查看優缺點詳解",
        TT_SHIFT_SPEC        = "Shift+點擊:傳送簡介到聊天框",
        NO_TRAINER_NOTE      = "此條目沒有單一專屬專精訓練師。",
        HDR_RECIPE_SOURCE    = "配方來源：",
        SRC_TRAINER          = "直接在專精訓練師處學習",
        SRC_WORLD_DROP       = "世界掉落 / 拍賣場",
        SRC_FOREVER          = "OctoWoW",
        TT_RCLICK_MAP        = "右鍵點擊:在世界地圖上標記來源位置",
    },
}
UI_LABELS.enGB = UI_LABELS.enUS
UI_LABELS.esMX = UI_LABELS.esES

-- =========================================================================
-- 2. Specialization Definitions (Metadata, Icons, Requirements & Trainers)
-- =========================================================================
SpecData.Groups = {
    {
        key = "lw_specs",
        professionKey = "leatherworking",
        titleKey = "GRP_LW",
        icon = "Interface\\Icons\\INV_Misc_ArmorKit_17",
        specs = { "tribal_lw", "elemental_lw", "dragonscale_lw" },
    },
    {
        key = "bs_specs",
        professionKey = "blacksmithing",
        titleKey = "GRP_BS",
        icon = "Interface\\Icons\\Trade_BlackSmithing",
        specs = { "armorsmith", "weaponsmith", "axesmith", "hammersmith", "swordsmith" },
    },
    {
        key = "eng_specs",
        professionKey = "engineering",
        titleKey = "GRP_ENG",
        icon = "Interface\\Icons\\Trade_Engineering",
        specs = { "gnomish_eng", "goblin_eng" },
    },
    {
        key = "jc_specs",
        professionKey = "jewelcrafting",
        titleKey = "GRP_JC",
        icon = "Interface\\Icons\\INV_Misc_Gem_01",
        specs = { "goldsmith", "gemology" },
    },
    {
        key = "other_specs",
        professionKey = nil,
        titleKey = "GRP_OTHER",
        icon = "Interface\\Icons\\INV_Misc_Book_09",
        specs = { "other_professions" },
    },
}

SpecData.Specs = {
    tribal_lw = {
        id = "tribal_lw",
        groupKey = "lw_specs",
        noteKey = "SPEC_TRIBAL_LW",
        icon = "Interface\\Icons\\INV_Helmet_04",
        skillReq = 225,
        levelReq = 40,
        badgeColor = "|cffabd473",
        recipeSpells = { 20853, 22927, 23709, 47035, 54007, 10621, 19062, 19068, 19080, 19084, 19086, 19097, 19053, 19063, 19066, 19073, 19074, 19081, 19087, 19104 },
        trainers = {
            { name = "Caryssia Moonhunter", zone = "Feralas", subZone = "Camp Mojache", x = 89.4, y = 46.5, faction = "Alliance", mapID = 1444 },
            { name = "Se'Jib", zone = "Schlingendorntal", subZone = "Grom'gol", x = 36.5, y = 34.1, faction = "Horde", mapID = 1434 },
        },
    },
    elemental_lw = {
        id = "elemental_lw",
        groupKey = "lw_specs",
        noteKey = "SPEC_ELEM_LW",
        icon = "Interface\\Icons\\Spell_Fire_FlameBlades",
        skillReq = 225,
        levelReq = 40,
        badgeColor = "|cffff8040",
        recipeSpells = { 37, 20854, 22928, 23710, 54015, 57012, 57014, 57016, 57018, 19061, 19067, 19078, 19079, 19090, 19095, 26279, 36909, 57008, 57010, 19059, 19076, 19101 },
        trainers = {
            { name = "Sarah Tanner", zone = "Sengende Schlucht", subZone = "Thoriumspitze", x = 63.6, y = 76.0, faction = "Alliance", mapID = 1427 },
            { name = "Brumn Winterhoof", zone = "Arathihochland", subZone = "Go'Sheks Hof", x = 28.3, y = 45.1, faction = "Horde", mapID = 1417 },
        },
    },
    dragonscale_lw = {
        id = "dragonscale_lw",
        groupKey = "lw_specs",
        noteKey = "SPEC_DRAGON_LW",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_07",
        skillReq = 225,
        levelReq = 40,
        badgeColor = "|cff40d9ff",
        recipeSpells = { 19106, 20855, 22926, 23708, 24703, 46659, 54013, 10619, 10650, 19050, 19054, 19060, 19077, 19085, 19089, 19094, 19107, 24654, 24655, 36911, 46653, 46654, 46655, 46695, 54001 },
        trainers = {
            { name = "Peter Galen", zone = "Azshara", subZone = "Ruinen von Eldarath", x = 37.6, y = 65.4, faction = "Alliance", mapID = 1447 },
            { name = "Thorkaf Dragoneye", zone = "Ödland", subZone = "Kargath", x = 62.7, y = 57.4, faction = "Horde", mapID = 1418 },
        },
    },
    armorsmith = {
        id = "armorsmith",
        groupKey = "bs_specs",
        noteKey = "SPEC_ARMORSMITH",
        icon = "Interface\\Icons\\INV_Chest_Plate04",
        skillReq = 200,
        levelReq = 40,
        badgeColor = "|cffffd100",
        recipeSpells = { 16729, 16741, 16746, 20872, 20873, 20874, 20876, 23636, 23637, 24399, 27829, 36907, 46667, 57187, 57189, 57191, 15296, 16650, 16655, 16660, 16661, 16667, 16724, 16728, 16742, 16744, 16745, 54003, 54005 },
        trainers = {
            { name = "Grumnus Steelshaper", zone = "Eisenschmiede", subZone = "Die Große Schmiede", x = 50.0, y = 42.8, faction = "Alliance", mapID = 1455 },
            { name = "Okothos Ironrager", zone = "Orgrimmar", subZone = "Tal der Ehre", x = 79.8, y = 24.1, faction = "Horde", mapID = 1454 },
        },
    },
    weaponsmith = {
        id = "weaponsmith",
        groupKey = "bs_specs",
        noteKey = "SPEC_WEAPONSMITH",
        icon = "Interface\\Icons\\INV_Sword_39",
        skillReq = 200,
        levelReq = 40,
        badgeColor = "|cffffa040",
        recipeSpells = { 23638, 23639, 46657, 10003, 10007, 10011, 10015, 15292, 15294, 16965, 16986, 16987, 16995, 46658 },
        trainers = {
            { name = "Ironus Coldsteel", zone = "Eisenschmiede", subZone = "Die Große Schmiede", x = 50.3, y = 43.6, faction = "Alliance", mapID = 1455 },
            { name = "Borgus Steelhand", zone = "Sturmwind", subZone = "Zwergendistrikt", x = 59.4, y = 34.3, faction = "Alliance", mapID = 1453 },
            { name = "Borgosh Corebender", zone = "Orgrimmar", subZone = "Tal der Ehre", x = 79.4, y = 23.7, faction = "Horde", mapID = 1454 },
        },
    },
    axesmith = {
        id = "axesmith",
        groupKey = "bs_specs",
        noteKey = "SPEC_WEAPONSMITH",
        icon = "Interface\\Icons\\INV_Axe_09",
        skillReq = 250,
        levelReq = 50,
        badgeColor = "|cffff5050",
        recipeSpells = { 20897, 23653, 16970, 16991, 16994 },
        trainers = {
            { name = "Kilram", zone = "Winterspring", subZone = "Ewige Warte", x = 61.2, y = 37.2, faction = "Neutral", mapID = 1452 },
        },
    },
    hammersmith = {
        id = "hammersmith",
        groupKey = "bs_specs",
        noteKey = "SPEC_WEAPONSMITH",
        icon = "Interface\\Icons\\INV_Hammer_09",
        skillReq = 250,
        levelReq = 50,
        badgeColor = "|cffb885f2",
        recipeSpells = { 23650, 27830, 45487, 57193, 16973, 16983, 16988, 16993 },
        trainers = {
            { name = "Lilith die Geschmeidige", name_en = "Lilith the Lithe", zone = "Winterspring", subZone = "Ewige Warte", x = 61.2, y = 37.2, faction = "Neutral", mapID = 1452 },
        },
    },
    swordsmith = {
        id = "swordsmith",
        groupKey = "bs_specs",
        noteKey = "SPEC_WEAPONSMITH",
        icon = "Interface\\Icons\\INV_Sword_25",
        skillReq = 250,
        levelReq = 50,
        badgeColor = "|cff66d9ff",
        recipeSpells = { 20890, 23652, 27832, 46661, 16978, 16985, 16990, 16992, 46652 },
        trainers = {
            { name = "Seril Geißelbann", name_en = "Seril Scourgebane", zone = "Winterspring", subZone = "Ewige Warte", x = 61.2, y = 37.2, faction = "Neutral", mapID = 1452 },
        },
    },
    gnomish_eng = {
        id = "gnomish_eng",
        groupKey = "eng_specs",
        noteKey = "SPEC_GNOME_ENG",
        icon = "Interface\\Icons\\INV_Gizmo_02",
        skillReq = 200,
        levelReq = 30,
        badgeColor = "|cff40d9ff",
        recipeSpells = { 12897, 12903, 12905, 12907, 23129, 12759, 12899, 12902, 12906, 23096 },
        trainers = {
            { name = "Tinkmaster Overspark", zone = "Eisenschmiede", subZone = "Tüftlerstadt", x = 69.5, y = 50.3, faction = "Alliance", mapID = 1455 },
            { name = "Oglethorpe Obnoticus", zone = "Schlingendorntal", subZone = "Beutebucht", x = 28.4, y = 76.3, faction = "Neutral", mapID = 1434 },
        },
    },
    goblin_eng = {
        id = "goblin_eng",
        groupKey = "eng_specs",
        noteKey = "SPEC_GOBLIN_ENG",
        icon = "Interface\\Icons\\Spell_Fire_SelfDestruct",
        skillReq = 200,
        levelReq = 30,
        badgeColor = "|cffff6040",
        recipeSpells = { 8895, 12717, 12718, 12758, 12715, 12716, 12754, 12755, 12760, 12908, 13240, 23078 },
        trainers = {
            { name = "Nixx Sprocketspring", zone = "Tanaris", subZone = "Gadgetzan", x = 52.5, y = 27.3, faction = "Neutral", mapID = 1446 },
            { name = "Vazario Linkgrease", zone = "Brachland", subZone = "Ratschet", x = 62.7, y = 36.2, faction = "Neutral", mapID = 1413 },
        },
    },
    goldsmith = {
        id = "goldsmith",
        groupKey = "jc_specs",
        noteKey = "SPEC_GOLDSMITH",
        icon = "Interface\\Icons\\INV_Jewelry_Ring_14",
        skillReq = 225,
        levelReq = 34,
        badgeColor = "|cffffd100",
        recipeSpells = { 41267, 41269, 41696, 41698, 41702, 41782, 41788, 41790, 41792, 41796, 41800, 41255, 41307, 41317, 41710, 41780, 41303, 41305, 41309, 41311, 41313, 41315, 41271 },
        trainers = {
            { name = "The Artificer", zone = "Desolace", subZone = "", x = 38.1, y = 30.0, faction = "Neutral", mapID = 1443 },
            { name = "Mayva Togview", zone = "Eisenschmiede", subZone = "", x = 58.9, y = 25.5, faction = "Alliance", mapID = 1455 },
            { name = "Gulmire Fartower", zone = "Unterstadt", subZone = "", x = 76.8, y = 76.5, faction = "Horde", mapID = 1458 },
        },
    },
    gemology = {
        id = "gemology",
        groupKey = "jc_specs",
        noteKey = "SPEC_GEMOLOGY",
        icon = "Interface\\Icons\\INV_Misc_Gem_Ruby_01",
        skillReq = 225,
        levelReq = 34,
        badgeColor = "|cff40d9ff",
        recipeSpells = { 36591, 41609, 41613, 41615, 41619, 41821, 41617, 41621, 41625, 41637, 41639, 41641, 41643 },
        trainers = {
            { name = "Thegren", zone = "Loch Modan", subZone = "Ruins of Corthan", x = 28.3, y = 97.8, faction = "Neutral", mapID = 1432 },
            { name = "Mayva Togview", zone = "Eisenschmiede", subZone = "", x = 58.9, y = 25.5, faction = "Alliance", mapID = 1455 },
            { name = "Gulmire Fartower", zone = "Unterstadt", subZone = "", x = 76.8, y = 76.5, faction = "Horde", mapID = 1458 },
        },
    },
    other_professions = {
        id = "other_professions",
        groupKey = "other_specs",
        noteKey = nil,
        icon = "Interface\\Icons\\Trade_Alchemy",
        skillReq = 0,
        levelReq = 0,
        badgeColor = "|cffc0c0c0",
        recipeSpells = { 57111, 17579, 45989, 57129, 57131, 115, 45457, 54011, 36915, 45459, 45461, 57518, 41758, 36579, 44, 48, 45006, 45625, 57047, 57049, 30069, 30045, 30057, 30039 },
        trainers = {},
    },
}

-- =========================================================================
-- 3. Localized Specialization Content (OctoWoW)
-- =========================================================================
local CONTENT = {}

-- -------------------------------------------------------------------------
-- GERMAN (deDE)
-- -------------------------------------------------------------------------
CONTENT.deDE = {
    tribal_lw = {
        name = "Stammeslederverarbeitung",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "Druiden (Heiler/Feral/Eule), Schurken, Krieger (Pre-Raid), Schamanen, Gold-Farmer",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Ab Lederverarbeitung 225 & Stufe 40 (nach der Wildledermeister-Questreihe in Feralas). Allianz: Caryssia Moonhunter (Feralas); Horde: Se'Jib (Schlingendorntal).",
    },
    elemental_lw = {
        name = "Elementarlederverarbeitung",
        shortTag = "OctoWoW's elemental epics",
        recommended = "Schurken, Feral-Druiden, Jäger (Leder-Slots), Raid-Resistenz-Crafter",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Insgesamt geringeres Gold-Potenzial als Stammeslederverarbeitung.",
            "Viele Rezepte verlangen teure Elementar-Essenzen (Feuer, Luft, Wasser).",
            "Ein Wechsel auf eine andere Spezialisierung erfordert komplettes Verlernen (Verlust von Commerce-Authority-Rezepten).",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Direkt ab Lederverarbeitung 225 & Stufe 40 ohne Vorquest. Allianz: Sarah Tanner (Sengende Schlucht); Horde: Brumn Winterhoof (Arathihochland).",
    },
    dragonscale_lw = {
        name = "Drachenlederverarbeitung",
        shortTag = "Schwere Rüstung (Mail) & Drachenschuppen",
        recommended = "Jäger, Verstärker-/Elementar-/Heil-Schamanen, Resistenz-Sets",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "Drachenschuppen sind zeitaufwendig zu farmen und im Auktionshaus oft knapp.",
            "Für reine Lederträger (Schurken/Druiden) kaum sinnvoll.",
            "Geringere breite Gold-Nachfrage als Stammeslederverarbeitung.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Direkt ab Lederverarbeitung 225 & Stufe 40 ohne Vorquest. Allianz: Peter Galen (Azshara); Horde: Thorkaf Dragoneye (Ödland).",
    },
    armorsmith = {
        name = "Rüstungsschmied",
        shortTag = "Platten-BiS, Tank-Sets & Top-Gold",
        recommended = "Krieger (Tank & Furor), Paladine, Gold-orientierte Schmiede",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "The best plans are rare, expensive drops.",
            "No access to master weaponsmith weapons.",
            "The Towerforge weapon (Demolisher) needs a master hammersmith.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Ab Schmiedekunst 200 & Stufe 40 über 'Die Kunst des Rüstungsschmiedes'. Allianz: Grumnus Steelshaper (Eisenschmiede); Horde: Okothos Ironrager (Orgrimmar).",
    },
    weaponsmith = {
        name = "Waffenschmied (Basis)",
        shortTag = "Vorstufe für Axt-, Hammer- & Schwertmeister",
        recommended = "Krieger, Paladine, Schamanen, Schurken (Waffen-Crafter)",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Ab Schmiedekunst 200 & Stufe 40 über 'Der Weg des Waffenschmiedes'. Allianz: Ironus Coldsteel (IF) / Borgus Steelhand (SW); Horde: Borgosh Corebender (OG).",
    },
    axesmith = {
        name = "Axtschmiedemeister",
        shortTag = "Nachtlauer (Raid-Meta) & Arkanitschnitter",
        recommended = "Krieger (2H/PvP/Support), Verstärker-Schamanen, Gilden-Crafter",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "Nightfall helps the whole raid.",
            "Arcanite Reaper and Annihilator stay popular.",
        },
        cons = {
            "Nachtlauer erfordert Ehrfürchtig bei der Thoriumbruderschaft und sehr teure Materialien.",
            "Weniger alltägliche Gold-Aufträge als ein Rüstungsschmied.",
            "Strikt auf 1H-/2H-Äxte spezialisiert.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "Erfordert Waffenschmied + Skill 250 & Stufe 50 bei Kilram in der Ewigen Warte (Winterspring).",
    },
    hammersmith = {
        name = "Hammerschmiedemeister",
        shortTag = "PvP-Streitkolben & Ebenholzhand",
        recommended = "Paladine, Krieger (Mensch/PvP), Schamanen",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "Ebenholzhand (Ebon Hand) ist ein starker 1H-Streitkolben, besonders für Menschen-Krieger.",
            "Starke PvP-Waffen mit Betäubungs-/Proc-Effekten (Meisterhafter Sturmhammer, Überzeuger).",
            "Kaum Konkurrenz auf dem Server für exklusive Kolben-Rezepte.",
        },
        cons = {
            "Geringere Raid-Nachfrage als Axtschmiedemeister (kein Nachtlauer).",
            "Wichtig: Der Sulfuronhammer (für Hand von Ragnaros) benötigt KEINEN Hammerschmied.",
            "Hohe Thoriumbruderschaft-Ruf- und Materialkosten.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Erfordert Waffenschmied + Skill 250 & Stufe 50 bei Lilith die Geschmeidige in der Ewigen Warte (Winterspring).",
    },
    swordsmith = {
        name = "Schwertschmiedemeister",
        shortTag = "Tank- & Caster-Schwerter, Frostwache",
        recommended = "Krieger (Tank/Mensch), Schurken, Paladine, Magier/Hexer (Weisenklinge)",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "Schwarzwache (Blackguard) ist ein exzellentes Tank-Schwert mit Parieren und Verteidigung.",
            "Weisenklinge (Sageblade) und Frostwache decken attraktive Nischen ab.",
            "Starke Synergie mit Menschen-Schwertspezialisierung.",
        },
        cons = {
            "Geringste Nachfrage der drei Waffenschmied-Meisterschaften wegen vieler Raid-Schwerter.",
            "Teure Herstellungskosten für Schwarzwache & Verderbnis.",
            "Keine unverzichtbare Raid-Utility wie Nachtlauer.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "Erfordert Waffenschmied + Skill 250 & Stufe 50 bei Seril Geißelbann in der Ewigen Warte (Winterspring).",
    },
    gnomish_eng = {
        name = "Gnomen-Ingenieurskunst",
        shortTag = "Gadgets, Kampfhuhn, Loot-A-Rang & Utility",
        recommended = "PvP-Spieler, Raid-Supporter (Kampfhuhn!), Gnome (-20% Fehlfunktion!), Utility-Fokus",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "Ab Ingenieurskunst 200 & Stufe 30 über 'Gnomen-Ingenieurskunst'. Allianz: Tinkmaster Overspark (Eisenschmiede); Neutral/Horde: Oglethorpe Obnoticus (Beutebucht).",
    },
    goblin_eng = {
        name = "Goblin-Ingenieurskunst",
        shortTag = "Pioniersprengladungen, Gleiter, Nitro-Boosts & AoE",
        recommended = "Raid-DPS (Speedruns/Parse), PvP-Burst, Tanks (AoE-Aggro), Open-World-Spieler",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "Engineering 200 and level 30, quest \"Goblin Engineering\". Neutral: Nixx Sprocketspring (Gadgetzan) or Vazario Linkgrease (Ratchet).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- ENGLISH (enUS / enGB)
-- -------------------------------------------------------------------------
CONTENT.enUS = {
    tribal_lw = {
        name = "Tribal Leatherworking",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "Druids, rogues, healing shamans and priests, crafters who sell their pieces",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Leatherworking 225 and level 40, quest \"Tribal Leatherworking\": bring a Wild Leather Vest and a Wild Leather Helmet. Alliance: Caryssia Moonhunter (Feralas); Horde: Se'Jib (Stranglethorn Vale).",
    },
    elemental_lw = {
        name = "Elemental Leatherworking",
        shortTag = "OctoWoW's elemental epics",
        recommended = "Rogues, druids, shamans, resistance crafters",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Elemental essences are expensive.",
            "Many patterns are rare drops.",
            "Taking this branch closes the other two.",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Leatherworking 225 and level 40, quest \"Elemental Leatherworking\". Alliance: Sarah Tanner (Searing Gorge); Horde: Brumn Winterhoof (Arathi Highlands).",
    },
    dragonscale_lw = {
        name = "Dragonscale Leatherworking",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "Hunters, shamans, resistance sets",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "Dragonscales take a long time to farm.",
            "Little use for rogues and druids.",
            "Taking this branch closes the other two.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Leatherworking 225 and level 40, quest \"Dragonscale Leatherworking\". Alliance: Peter Galen (Azshara); Horde: Thorkaf Dragoneye (Badlands).",
    },
    armorsmith = {
        name = "Armorsmith",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "Warriors, paladins, shamans, guild crafters",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "The best plans are rare, expensive drops.",
            "No access to master weaponsmith weapons.",
            "The Towerforge weapon (Demolisher) needs a master hammersmith.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Blacksmithing 200 and level 40, quest \"The Art of the Armorsmith\". Alliance: Grumnus Steelshaper (Ironforge); Horde: Okothos Ironrager (Orgrimmar).",
    },
    weaponsmith = {
        name = "Weaponsmith",
        shortTag = "Base of the three masteries",
        recommended = "Warriors, paladins, shamans, rogues",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Blacksmithing 200 and level 40, quest \"The Way of the Weaponsmith\". Alliance: Ironus Coldsteel (Ironforge) or Borgus Steelhand (Stormwind); Horde: Borgosh Corebender (Orgrimmar).",
    },
    axesmith = {
        name = "Master Axesmith",
        shortTag = "Nightfall and Arcanite Reaper",
        recommended = "Warriors, shamans, guild crafters",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "Nightfall helps the whole raid.",
            "Arcanite Reaper and Annihilator stay popular.",
        },
        cons = {
            "Nightfall needs Thorium Brotherhood reputation and costly materials.",
            "No server-specific axe in the database.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "Weaponsmith, Blacksmithing 250 and level 50, from Kilram in Everlook (Winterspring).",
    },
    hammersmith = {
        name = "Master Hammersmith",
        shortTag = "Ebon Hand, Dawnstone and Demolisher",
        recommended = "Paladins, warriors, shamans",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "Dawnstone Hammer: a two-handed healing mace.",
            "Towerforge Demolisher belongs to the Towerforge set.",
            "Little competition at the auction house.",
        },
        cons = {
            "Lower demand than axes.",
            "Raid materials for the best pieces.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Weaponsmith, Blacksmithing 250 and level 50, from Lilith the Lithe in Everlook (Winterspring).",
    },
    swordsmith = {
        name = "Master Swordsmith",
        shortTag = "Blackguard, Sageblade, Dream's Herald",
        recommended = "Warriors, rogues, paladins, casters",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "Blackguard for tanks, Sageblade for casters.",
            "Dream's Herald and Untempered Runeblade exist only on OctoWoW.",
        },
        cons = {
            "Strong competition from raid swords.",
            "Blackguard and Corruption are expensive to make.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "Weaponsmith, Blacksmithing 250 and level 50, from Seril Scourgebane in Everlook (Winterspring).",
    },
    gnomish_eng = {
        name = "Gnomish Engineering",
        shortTag = "Gadgets, control and Battle Chicken",
        recommended = "PvP players, raid support, gadget lovers",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "Engineering 200 and level 30, quest \"Gnome Engineering\". Alliance: Tinkmaster Overspark (Ironforge); Horde and neutral: Oglethorpe Obnoticus (Booty Bay).",
    },
    goblin_eng = {
        name = "Goblin Engineering",
        shortTag = "Sappers, mortar and explosives",
        recommended = "Raiders, tanks (area threat), PvP",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "Engineering 200 and level 30, quest \"Goblin Engineering\". Neutral: Nixx Sprocketspring (Gadgetzan) or Vazario Linkgrease (Ratchet).",
    },
    goldsmith = {
        name = "Goldsmith",
        shortTag = "Rings, circlets, trinkets and staves",
        recommended = "Casters, healers, crafters who sell jewelry",
        overview = "One of the two specializations of Jewelcrafting, a profession OctoWoW adds. It makes high-end jewelry: rings, circlets, off-hands and staves.",
        pros = {
            "Eleven epic pieces, among them Golden Runed Ring, Ring of Unleashed Potential and Crown of Molten Ascension.",
            "Jewelry that is useful long before level 60 (Gemkeeper's Folio, Stellar Gemguards).",
            "The Artificer teaches nine recipes, no drops needed.",
        },
        cons = {
            "The best plans come from raids.",
            "Choosing Goldsmith closes Gemology.",
        },
        recipes = "Golden Runed Ring, Ring of Unleashed Potential, Crown of Molten Ascension, Blackwing Signet of Command, Blazefury Circlet, Rudeus' Focusing Cane, Twilight Opal Cascade",
        unlock = "Jewelcrafting and level 34, quest \"Mastering Goldsmithing\": Mayva Togview (Ironforge) or Gulmire Fartower (Undercity). The chain leads to The Artificer (Desolace).",
    },
    gemology = {
        name = "Gemology",
        shortTag = "Gemstones for rings and amulets",
        recommended = "Everyone, tanks and healers above all",
        overview = "The other Jewelcrafting specialization. It cuts gemstones that permanently enchant a ring or an amulet of item level 25 or higher.",
        pros = {
            "A permanent bonus on rings and neck, slots no other profession improves according to the database.",
            "Strength, Intellect, healing, resistances, block: a choice for each role.",
            "Thegren teaches four gemstones, no drops needed.",
        },
        cons = {
            "Gemstones bind when picked up.",
            "Choosing Gemology closes Goldsmith.",
        },
        recipes = "Azerothian Ruby (+6 Strength), Shining Sapphire (+6 Intellect), Beautiful Diamond (+12 healing), Flawless Black (+3 all resistances), Gorgeous Mountain (+1% block)",
        unlock = "Jewelcrafting and level 34, quest \"Mastering Gemology\": Mayva Togview (Ironforge) or Gulmire Fartower (Undercity), then Thegren (Ruins of Corthan, north of the Badlands).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- FRENCH (frFR)
-- -------------------------------------------------------------------------
CONTENT.frFR = {
    tribal_lw = {
        name = "Travail du cuir tribal",
        shortTag = "Cuir de soin, Diablosaure et Timbermaw",
        recommended = "Druides, voleurs, chamans et prêtres côté soin, artisans qui vendent leurs pièces",
        overview = "La branche du cuir la plus demandée. Elle garde les classiques (ensemble Diablosaure, Peau de la nature, Heaume tête-de-loup) et reçoit deux pièces épiques de soin propres au serveur : Verdant Dreamer's Breastplate et Corehound Gloves.",
        pros = {
            "Diablosaure et Peau de la nature se vendent bien à tous les paliers.",
            "Pièces de soin en cuir propres à OctoWoW : Verdant Dreamer's Breastplate et Corehound Gloves.",
            "Ensembles Chimère, Sabre-de-givre et Plume-de-fer réservés à cette branche.",
        },
        cons = {
            "Le cuir de diablosaure d'Un'Goro est très disputé.",
            "Pas d'armures en mailles pour les chasseurs et les chamans.",
            "Prendre cette branche ferme les deux autres.",
        },
        recipes = "Ensemble Diablosaure, Peau de la nature, Heaume tête-de-loup, Bottes et ceinture du chien du Magma | OctoWoW : Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Travail du cuir 225 et niveau 40, quête « Tribal Leatherworking » : apporter un gilet et un casque en cuir sauvage. Alliance : Caryssia Moonhunter (Féralas) ; Horde : Se'Jib (Strangleronce).",
    },
    elemental_lw = {
        name = "Travail du cuir élémentaire",
        shortTag = "Pièces épiques élémentaires d'OctoWoW",
        recommended = "Voleurs, druides, chamans, artisans des sets de résistance",
        overview = "La branche qui gagne le plus de recettes sur OctoWoW : neuf pièces propres au serveur s'ajoutent à la Cape changeante, aux ensembles Tempétueux, Vivant et Volcanique et aux pièces en fusion du Cœur du Magma.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet et Windwalker Boots n'existent que sur OctoWoW.",
            "Molten Leggings complètent le casque et la ceinture en fusion.",
            "La Cape changeante reste très recherchée.",
        },
        cons = {
            "Les essences élémentaires coûtent cher.",
            "Beaucoup de patrons viennent de butins rares.",
            "Prendre cette branche ferme les deux autres.",
        },
        recipes = "Cape changeante, Armure tempétueuse, Casque et ceinture en fusion | OctoWoW : Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Travail du cuir 225 et niveau 40, quête « Elemental Leatherworking ». Alliance : Sarah Tanner (Gorge des Vents brûlants) ; Horde : Brumn Winterhoof (hautes-terres d'Arathi).",
    },
    dragonscale_lw = {
        name = "Travail du cuir d'écailles de dragon",
        shortTag = "Mailles, écailles rouges et chromatiques",
        recommended = "Chasseurs, chamans, sets de résistance",
        overview = "La branche des armures en mailles. OctoWoW termine l'ensemble en écailles rouges (jambières, épaulières, bottes), ajoute des bottes en écailles bleues, le Prismatic Scale Barbute, et deux pièces épiques : Stormscale Leggings et Chromatic Leggings.",
        pros = {
            "Seule branche du cuir qui fabrique des mailles.",
            "L'ensemble en écailles rouges devient complet sur OctoWoW.",
            "Stormscale Leggings et Chromatic Leggings, épiques, pour les chamans et les chasseurs.",
        },
        cons = {
            "Les écailles de dragon sont longues à récolter.",
            "Peu d'intérêt pour les voleurs et les druides.",
            "Prendre cette branche ferme les deux autres.",
        },
        recipes = "Écailles de dragon noires, bleues et vertes, Cape et gantelets chromatiques, Cuirasse en écailles d'Onyxia | OctoWoW : Red Dragonscale (3 pièces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Travail du cuir 225 et niveau 40, quête « Dragonscale Leatherworking ». Alliance : Peter Galen (Azshara) ; Horde : Thorkaf Dragoneye (Terres ingrates).",
    },
    armorsmith = {
        name = "Fabricant d'armures",
        shortTag = "Plaques, sombrefer et Towerforge",
        recommended = "Guerriers, paladins, chamans, artisans de guilde",
        overview = "La branche des armures de forge. Elle garde le Heaume Cœur-de-lion, les Jambières titanesques et tout le sombrefer, et reçoit l'ensemble Towerforge (mailles, plans de Karazhan) ainsi que des pièces de plaques propres au serveur.",
        pros = {
            "Heaume Cœur-de-lion, Jambières titanesques et Gantelets de la forteresse.",
            "Ensemble Towerforge : couronne, cuirasse et épaulières.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection et deux pièces des Timbermaw.",
        },
        cons = {
            "Les meilleurs plans sont des butins rares et chers.",
            "Pas d'accès aux armes des maîtres d'armes.",
            "L'arme de l'ensemble Towerforge (Demolisher) demande un maître fabricant de marteaux.",
        },
        recipes = "Heaume Cœur-de-lion, Jambières titanesques, Gantelets de la forteresse, ensemble en sombrefer | OctoWoW : Towerforge Crown, Breastplate et Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Forge 200 et niveau 40, quête « The Art of the Armorsmith ». Alliance : Grumnus Steelshaper (Forgefer) ; Horde : Okothos Ironrager (Orgrimmar).",
    },
    weaponsmith = {
        name = "Fabricant d'armes",
        shortTag = "Base des trois maîtrises",
        recommended = "Guerriers, paladins, chamans, voleurs",
        overview = "La branche de base des armes. À Forge 250 et au niveau 50, elle s'ouvre sur une maîtrise à Long-Guet : haches, marteaux ou épées. Elle donne déjà accès à deux dagues propres à OctoWoW.",
        pros = {
            "Ouvre les trois maîtrises d'armes.",
            "Ornate Bloodstone Dagger et Bloodletter Razor, propres au serveur.",
            "Noire amnistie et Furie noire sans maîtrise supplémentaire.",
        },
        cons = {
            "Peu de recettes avant de choisir une maîtrise.",
            "Pas d'accès aux armures de la branche Fabricant d'armures.",
        },
        recipes = "Lame fantôme, Champion en vrai-argent, Cherchecœur, Noire amnistie, Furie noire | OctoWoW : Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Forge 200 et niveau 40, quête « The Way of the Weaponsmith ». Alliance : Ironus Coldsteel (Forgefer) ou Borgus Steelhand (Hurlevent) ; Horde : Borgosh Corebender (Orgrimmar).",
    },
    axesmith = {
        name = "Maître fabricant de haches",
        shortTag = "Crépuscule et Faucheuse en arcanite",
        recommended = "Guerriers, chamans, artisans de guilde",
        overview = "La maîtrise la plus recherchée par les guildes grâce à Crépuscule (Nightfall), qui augmente les dégâts des sorts subis par la cible.",
        pros = {
            "Crépuscule rend service à tout le raid.",
            "Faucheuse en arcanite et Annihilateur restent prisés.",
        },
        cons = {
            "Crépuscule demande la réputation de la Confrérie du thorium et des composants coûteux.",
            "Aucune hache propre à OctoWoW dans la base de données.",
        },
        recipes = "Crépuscule, Destructeur en sombrefer, Faucheuse en arcanite, Annihilateur, Tranchant de l'aube",
        unlock = "Fabricant d'armes, Forge 250 et niveau 50, auprès de Kilram à Long-Guet (Berceau-de-l'Hiver).",
    },
    hammersmith = {
        name = "Maître fabricant de marteaux",
        shortTag = "Main d'ébène, Dawnstone et Demolisher",
        recommended = "Paladins, guerriers, chamans",
        overview = "La maîtrise des masses. OctoWoW y ajoute deux armes épiques à deux mains : Dawnstone Hammer pour les soigneurs et Towerforge Demolisher, qui complète l'ensemble Towerforge.",
        pros = {
            "Dawnstone Hammer : une masse de soin à deux mains.",
            "Towerforge Demolisher fait partie de l'ensemble Towerforge.",
            "Peu de concurrence à l'hôtel des ventes.",
        },
        cons = {
            "Demande plus faible que pour les haches.",
            "Composants de raid pour les meilleures pièces.",
        },
        recipes = "Main d'ébène, Persuadeur, Marteau-tempête de maître, Marteau des titans | OctoWoW : Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Fabricant d'armes, Forge 250 et niveau 50, auprès de Lilith la Souple à Long-Guet (Berceau-de-l'Hiver).",
    },
    swordsmith = {
        name = "Maître fabricant d'épées",
        shortTag = "Garde-noir, Lame de sage, Dream's Herald",
        recommended = "Guerriers, voleurs, paladins, lanceurs de sorts",
        overview = "La maîtrise des épées. En plus de Garde-noir et de la Lame de sage, OctoWoW propose Dream's Herald (épée à une main à dégâts de Nature) et Untempered Runeblade (épée à deux mains).",
        pros = {
            "Garde-noir pour les tanks, Lame de sage pour les lanceurs de sorts.",
            "Dream's Herald et Untempered Runeblade n'existent que sur OctoWoW.",
        },
        cons = {
            "Forte concurrence des épées de raid.",
            "Garde-noir et Corruption coûtent cher.",
        },
        recipes = "Garde-noir, Lame de sage, Saccageur en sombrefer, Garde-givre, Corruption, Champion en arcanite | OctoWoW : Dream's Herald, Untempered Runeblade",
        unlock = "Fabricant d'armes, Forge 250 et niveau 50, auprès de Seril à Long-Guet (Berceau-de-l'Hiver).",
    },
    gnomish_eng = {
        name = "Ingénierie gnome",
        shortTag = "Gadgets, contrôle et Poulet de combat",
        recommended = "Joueurs JcJ, soutien de raid, amateurs de gadgets",
        overview = "La branche des gadgets : Poulet de combat, Coiffe de contrôle mental, Rayon mortel, Projecteur de filet. Les recettes propres à OctoWoW en ingénierie n'exigent pas de spécialisation dans la base de données.",
        pros = {
            "Poulet de combat gnome utile en groupe de mêlée.",
            "Coiffe de contrôle mental, Rayon mortel et Projecteur de filet en JcJ.",
        },
        cons = {
            "Ne fabrique pas la Charge de sapeur gobelin.",
            "Les gadgets peuvent se retourner contre leur utilisateur.",
        },
        recipes = "Poulet de combat gnome, Coiffe de contrôle mental, Rayon mortel, Projecteur de filet, Agrandisseur de monde, Robot-alarme",
        unlock = "Ingénierie 200 et niveau 30, quête « Gnome Engineering ». Alliance : Suprétincelle (Forgefer) ; Horde et neutre : Oglethorpe Obnoticus (Baie-du-Butin).",
    },
    goblin_eng = {
        name = "Ingénierie gobeline",
        shortTag = "Sapeurs, mortier et explosifs",
        recommended = "Raid, tanks (menace de zone), JcJ",
        overview = "La branche des explosifs : Charge de sapeur gobelin, Grosse bombe, mortier, casque-fusée. Les recettes propres à OctoWoW en ingénierie n'exigent pas de spécialisation dans la base de données.",
        pros = {
            "Charge de sapeur gobelin : gros dégâts de zone immédiats.",
            "Ventes régulières d'explosifs.",
        },
        cons = {
            "Les explosions blessent aussi leur lanceur.",
            "Pas de Poulet de combat ni de Rayon mortel.",
        },
        recipes = "Charge de sapeur gobelin, Grosse bombe, Mortier gobelin, Casque-fusée gobelin, Bottes-fusées gobelines, Câbles de démarrage XL",
        unlock = "Ingénierie 200 et niveau 30, quête « Goblin Engineering ». Neutre : Nixx Sprocketspring (Gadgetzan) ou Vazario Linkgrease (Cabestan).",
    },
    goldsmith = {
        name = "Orfèvrerie",
        shortTag = "Bagues, diadèmes, bijoux et bâtons",
        recommended = "Lanceurs de sorts, soigneurs, artisans qui vendent des bijoux",
        overview = "L'une des deux spécialisations de la joaillerie, métier propre à OctoWoW. Elle fabrique les bijoux de haut niveau : bagues, diadèmes, mains gauches et bâtons.",
        pros = {
            "Onze pièces épiques, dont Golden Runed Ring, Ring of Unleashed Potential et Crown of Molten Ascension.",
            "Des bijoux utilisables bien avant le niveau 60 (Gemkeeper's Folio, Stellar Gemguards).",
            "The Artificer apprend neuf recettes sans butin.",
        },
        cons = {
            "Les meilleurs plans viennent des raids.",
            "Choisir l'orfèvrerie ferme la gemmologie.",
        },
        recipes = "Golden Runed Ring, Ring of Unleashed Potential, Crown of Molten Ascension, Blackwing Signet of Command, Blazefury Circlet, Rudeus' Focusing Cane, Twilight Opal Cascade",
        unlock = "Joaillerie et niveau 34, quête « Mastering Goldsmithing » : Mayva Togview (Forgefer) ou Gulmire Fartower (Fossoyeuse). La suite mène chez The Artificer (Désolace).",
    },
    gemology = {
        name = "Gemmologie",
        shortTag = "Gemmes pour bagues et amulettes",
        recommended = "Tout le monde, surtout les tanks et les soigneurs",
        overview = "L'autre spécialisation de la joaillerie. Elle taille des gemmes qui enchantent de façon permanente une bague ou une amulette de niveau 25 ou plus.",
        pros = {
            "Un bonus permanent sur les bagues et le collier, des emplacements qu'aucun autre métier n'améliore dans la base de données.",
            "Force, Intelligence, soins, résistances, blocage : un choix pour chaque rôle.",
            "Thegren apprend quatre gemmes sans butin.",
        },
        cons = {
            "Les gemmes sont liées quand elles sont ramassées.",
            "Choisir la gemmologie ferme l'orfèvrerie.",
        },
        recipes = "Azerothian Ruby (+6 Force), Shining Sapphire (+6 Intelligence), Beautiful Diamond (+12 soins), Flawless Black (+3 à toutes les résistances), Gorgeous Mountain (+1 % de blocage)",
        unlock = "Joaillerie et niveau 34, quête « Mastering Gemology » : Mayva Togview (Forgefer) ou Gulmire Fartower (Fossoyeuse), puis Thegren (Ruins of Corthan, au nord des Terres ingrates).",
    },
    other_professions = {
        name = "Couture, alchimie, enchantement, cuisine et survie",
        shortTag = "Pas de spécialisation",
        recommended = "Tous les joueurs",
        overview = "Ces métiers n'ont pas de spécialisation sur OctoWoW : toutes leurs recettes sont ouvertes à tous. Le serveur en ajoute beaucoup, à retrouver dans « Artisanat » (marque [Octo]) et dans « Consommables ».",
        pros = {
            "Alchimie : nouveaux élixirs et nouvelles potions, avec leurs effets dans « Consommables ».",
            "Couture et enchantement : recettes du sanctuaire d'Émeraude, de Karazhan et des factions du serveur.",
            "Survie et jardinage : remèdes, rations, bois, lanternes et potager.",
        },
        cons = {
            "Les meilleures recettes demandent une réputation ou un butin de raid.",
        },
        recipes = "Voir « Artisanat » pour toutes les recettes et « Consommables » pour les potions, plats et améliorations",
        unlock = "Aucune quête de spécialisation : les maîtres de métier habituels suffisent.",
    },
}

-- -------------------------------------------------------------------------
-- SPANISH (esES / esMX)
-- -------------------------------------------------------------------------
CONTENT.esES = {
    tribal_lw = {
        name = "Peletería tribal",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "Druidas (Resto/Feral/Equilibrio), Pícaros, Guerreros, Chamanes, Oro",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Peletería 225 y Nivel 40 (tras cadena Cuero salvaje). Alianza: Caryssia Moonhunter (Feralas); Horda: Se'Jib (Tuercespina).",
    },
    elemental_lw = {
        name = "Peletería elemental",
        shortTag = "OctoWoW's elemental epics",
        recommended = "Pícaros, Druidas Feral, Cazadores, Resistencia en Bandas",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Elemental essences are expensive.",
            "Many patterns are rare drops.",
            "Taking this branch closes the other two.",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Directo a Peletería 225 y Nivel 40. Alianza: Sarah Tanner (Garganta de Fuego); Horda: Brumn Winterhoof (Arathi).",
    },
    dragonscale_lw = {
        name = "Peletería dragontina",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "Cazadores, Chamanes (Mejora/Elemental/Resto)",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "Las escamas de dragón llevan tiempo de farmear.",
            "Poca utilidad para clases de cuero puro.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Directo a Peletería 225 y Nivel 40. Alianza: Peter Galen (Azshara); Horda: Thorkaf Dragoneye (Tierras Inhóspitas).",
    },
    armorsmith = {
        name = "Forjador de armaduras",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "Guerreros (Tanque y Furia), Paladines, Herreros de Oro",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "Los planos top son botines rarísimos y caros.",
            "Sin acceso a armas exclusivas de Maestros forjadores de armas.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Herrería 200 y Nivel 40. Alianza: Grumnus Steelshaper (Forjaz); Horda: Okothos Ironrager (Orgrimmar).",
    },
    weaponsmith = {
        name = "Forjador de armas (Base)",
        shortTag = "Requisito Maestro Hacha/Martillo/Espada",
        recommended = "Guerreros, Paladines, Chamanes, Pícaros",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Herrería 200 y Nivel 40. Alianza: Ironus Coldsteel (IF) / Borgus Steelhand (SW); Horda: Borgosh Corebender (OG).",
    },
    axesmith = {
        name = "Maestro forjador de hachas",
        shortTag = "Ocaso (Meta Banda) y Segadora",
        recommended = "Guerreros, Chamanes Mejora, Artesanos de Hermandad",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "Ocaso (Nightfall) sigue siendo clave para las hermandades en banda.",
            "Segadora de arcanita y Aniquilador brillan en PvP y PvE.",
        },
        cons = {
            "Ocaso exige Exaltado con la Hermandad del Torio y materiales caros.",
            "Menos volumen diario de oro que Forjador de armaduras.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "Forjador de armas + Habilidad 250 y Nivel 50 con Kilram en Vista Eterna (Cuna del Invierno).",
    },
    hammersmith = {
        name = "Maestro forjador de martillos",
        shortTag = "Mazas PvP y Mano de ébano",
        recommended = "Paladines, Guerreros (Humanos/PvP), Chamanes",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "Mano de ébano excelente para Guerreros humanos.",
            "Armas PvP divertidas y mínima competencia.",
        },
        cons = {
            "Menor demanda que Maestro forjador de hachas.",
            "El Martillo de Sulfuron NO requiere esta especialización.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Forjador de armas + Habilidad 250 y Nivel 50 con Lilith la Ágil en Vista Eterna.",
    },
    swordsmith = {
        name = "Maestro forjador de espadas",
        shortTag = "Espadas Tanque/Caster y Guardahielo",
        recommended = "Guerreros (Tanque/Humanos), Pícaros, Paladines, Magos/Brujos",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "Guardanegra ofrece gran parada y defensa para tanques.",
            "Gran sinergia con la especialización en espadas de Humanos.",
        },
        cons = {
            "Menor demanda de las 3 maestrías por abundancia de espadas de banda.",
            "Alto coste de materiales para Guardanegra y Corrupción.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "Forjador de armas + Habilidad 250 y Nivel 50 con Seril en Vista Eterna.",
    },
    gnomish_eng = {
        name = "Ingeniería gnómica",
        shortTag = "Artilugios, Pollo de batalla y Loot-A-Rang",
        recommended = "Jugadores PvP, Apoyo en Banda, Gnomos (-20% fallos), Utilidad",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "Ingeniería 200 y Nivel 30. Alianza: Sobrechispa (Forjaz); Neutral/Horda: Oglethorpe Obnoticus (Bahía del Botín).",
    },
    goblin_eng = {
        name = "Ingeniería goblin",
        shortTag = "Zapadores, Planeador, Nitro-Boosts y AoE",
        recommended = "DPS Banda, Ráfaga PvP, Tanques (Amenaza AoE), Mundo abierto",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "Ingeniería 200 y Nivel 30. Neutral: Nixx Sprocketspring (Gadgetzan), Vazario Linkgrease (Trinquete) o Melbin Powderfuse (Tierras Fluviales).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- RUSSIAN (ruRU)
-- -------------------------------------------------------------------------
CONTENT.ruRU = {
    tribal_lw = {
        name = "Кожевничество: традиции предков",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "Друиды (Исцеление/Сила зверя/Баланс), Разбойники, Воины, Шаманы, Золото",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Кожевничество 225 и 40 ур. (после цепочки в Фераласе). Альянс: Кариссия Лунная Охотница; Орда: Се'Джиб.",
    },
    elemental_lw = {
        name = "Кожевничество: сила стихий",
        shortTag = "OctoWoW's elemental epics",
        recommended = "Разбойники, Ферал-друиды, Охотники, Сопротивление в рейдах",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Elemental essences are expensive.",
            "Many patterns are rare drops.",
            "Taking this branch closes the other two.",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Сразу с Кожевничества 225 и 40 ур. Альянс: Сара Таннер (Тлеющее ущелье); Орда: Брумн Зимнее Копыто (Арати).",
    },
    dragonscale_lw = {
        name = "Кожевничество: чешуя драконов",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "Охотники, Шаманы (Совершенствование/Стихии/Исцеление)",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "Чешую драконов долго добывать.",
            "Мало пользы для классов в коже.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Сразу с Кожевничества 225 и 40 ур. Альянс: Питер Гален (Азшара); Орда: Торкаф Драконий Глаз (Бесплодные земли).",
    },
    armorsmith = {
        name = "Бронник",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "Воины (Танк и Неистовство), Паладины, Заработок золота",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "Топовые чертежи крайне редки и дороги.",
            "Нет доступа к эксклюзивному оружию мастеров-оружейников.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Кузнечное дело 200 и 40 ур. Альянс: Грумнус Сталевар (Стальгорн); Орда: Окотос (Оргриммар).",
    },
    weaponsmith = {
        name = "Оружейник (База)",
        shortTag = "Основа для Мастера топоров/молотов/мечей",
        recommended = "Воины, Паладины, Шаманы, Разбойники",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Кузнечное дело 200 и 40 ур. Альянс: Иронус (Стальгорн) / Боргус (Штормград); Орда: Боргош (Оргриммар).",
    },
    axesmith = {
        name = "Мастер ковки топоров",
        shortTag = "Сумерки (Рейд-мета) и Арканитовый жнец",
        recommended = "Воины, Шаманы Совершенствования, Гильдейские кузнецы",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "Сумерки (Nightfall) — ключевое оружие поддержки рейдовых гильдий.",
            "Арканитовый жнец и Аннигилятор популярны в PvP и PvE.",
        },
        cons = {
            "Сумерки требуют Превознесения у Братства Тория и дорогих материалов.",
            "Меньший ежедневный доход, чем у Бронника.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "Оружейник + Навык 250 и 50 ур. у Килрама в Круговзоре (Зимние Ключи).",
    },
    hammersmith = {
        name = "Мастер ковки молотов",
        shortTag = "PvP-дробящее и Эбеновая рука",
        recommended = "Паладины, Воины (Люди/PvP), Шаманы",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "Эбеновая рука — отличная булава для воинов-людей.",
            "Интересное PvP-оружие и минимум конкуренции.",
        },
        cons = {
            "Спрос ниже, чем у мастера топоров.",
            "Сульфуронский молот НЕ требует этой специализации.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Оружейник + Навык 250 и 50 ур. у Лилит Гибкой в Круговзоре.",
    },
    swordsmith = {
        name = "Мастер ковки мечей",
        shortTag = "Мечи для танков/кастеров и Ледяной страж",
        recommended = "Воины (Танк/Люди), Разбойники, Паладины, Маги/Чернокнижники",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "Черный страж дает отличное парирование и защиту для танков.",
            "Синергия со специализацией на мечах у людей.",
        },
        cons = {
            "Наименьший спрос среди трех ветвей.",
            "Дорогие материалы для Черного стража и Порчи.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "Оружейник + Навык 250 и 50 ур. у Серила в Круговзоре.",
    },
    gnomish_eng = {
        name = "Гномское инженерное дело",
        shortTag = "Гаджеты, Боевой цыпленок и Loot-A-Rang",
        recommended = "PvP-игроки, Поддержка рейда, Гномы (-20% осечек!), Утилити",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "Инженерное дело 200 и 30 ур. Альянс: Оверспарк (Стальгорн); Нейтр./Орда: Оглторп (Пиратская Бухта).",
    },
    goblin_eng = {
        name = "Гоблинское инженерное дело",
        shortTag = "Саперные заряды, Планер, Нитро-ускорители и AoE",
        recommended = "Рейд-ДД, PvP-бурст, Танки (AoE-агро), Открытый мир",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "Инженерное дело 200 и 30 ур. Нейтр.: Никс (Прибамбасск), Вазарио (Кабестан) или Melbin Powderfuse (Речные земли).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- PORTUGUESE (ptBR)
-- -------------------------------------------------------------------------
CONTENT.ptBR = {
    tribal_lw = {
        name = "Couraria Tribal",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "Druidas (Resto/Feral/Equilíbrio), Ladinos, Guerreiros, Xamãs, Ouro",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Couraria 225 e Nível 40 (após Couro Selvagem). Aliança: Caryssia Moonhunter (Feralas); Horda: Se'Jib (Espinhaço).",
    },
    elemental_lw = {
        name = "Couraria Elemental",
        shortTag = "OctoWoW's elemental epics",
        recommended = "Ladinos, Druidas Ferais, Caçadores, Resistências de Raide",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Elemental essences are expensive.",
            "Many patterns are rare drops.",
            "Taking this branch closes the other two.",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Direto em Couraria 225 e Nível 40. Aliança: Sarah Tanner (Garganta Abrasadora); Horda: Brumn Winterhoof (Arathi).",
    },
    dragonscale_lw = {
        name = "Couraria de Escama de Dragão",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "Caçadores, Xamãs (Aperfeiçoamento/Elemental/Resto)",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "Escamas de dragão demoram para farmar.",
            "Pouco útil para classes de couro puro.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Direto em Couraria 225 e Nível 40. Aliança: Peter Galen (Azshara); Horda: Thorkaf Dragoneye (Ermos).",
    },
    armorsmith = {
        name = "Forjador de Armaduras",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "Guerreiros (Tanque e Fúria), Paladinos, Ferreiros de Ouro",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "Planos top são raríssimos e caros.",
            "Sem acesso a armas exclusivas dos Mestres Forjadores de Armas.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Ferraria 200 e Nível 40. Aliança: Grumnus Steelshaper (Altaforja); Horda: Okothos Ironrager (Orgrimmar).",
    },
    weaponsmith = {
        name = "Forjador de Armas (Base)",
        shortTag = "Pré-requisito Mestre Machado/Martelo/Espada",
        recommended = "Guerreiros, Paladinos, Xamãs, Ladinos",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Ferraria 200 e Nível 40. Aliança: Ironus Coldsteel (IF) / Borgus Steelhand (SW); Horda: Borgosh Corebender (OG).",
    },
    axesmith = {
        name = "Mestre Forjador de Machados",
        shortTag = "Ocaso (Meta Raide) e Ceifador",
        recommended = "Guerreiros, Xamãs Aperfeiçoamento, Artesãos de Guilda",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "Ocaso (Nightfall) é vital para guildas de raide.",
            "Ceifador de Arcanita e Aniquilador brilham no PvP e PvE.",
        },
        cons = {
            "Ocaso exige Exaltado com a Irmandade do Tório e materiais caros.",
            "Menos ouro diário que Forjador de Armaduras.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "Forjador de Armas + Perícia 250 e Nível 50 com Kilram em Vista Eterna.",
    },
    hammersmith = {
        name = "Mestre Forjador de Martelos",
        shortTag = "Maças PvP e Mão de Ébano",
        recommended = "Paladinos, Guerreiros (Humanos/PvP), Xamãs",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "Mão de Ébano excelente para Guerreiros Humanos.",
            "Armas PvP divertidas e pouquíssima concorrência.",
        },
        cons = {
            "Menor demanda que Mestre Forjador de Machados.",
            "Martelo de Sulfuron NÃO exige esta especialização.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Forjador de Armas + Perícia 250 e Nível 50 com Lilith, a Ágil em Vista Eterna.",
    },
    swordsmith = {
        name = "Mestre Forjador de Espadas",
        shortTag = "Espadas Tanque/Caster e Guardagelo",
        recommended = "Guerreiros (Tanque/Humanos), Ladinos, Paladinos, Magos/Bruxos",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "Guardanegra oferece ótimo aparo e defesa para tanques.",
            "Ótima sinergia com especialização em Espadas dos Humanos.",
        },
        cons = {
            "Menor demanda entre as 3 maestrias.",
            "Alto custo de materiais para Guardanegra e Corrupção.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "Forjador de Armas + Perícia 250 e Nível 50 com Seril em Vista Eterna.",
    },
    gnomish_eng = {
        name = "Engenharia Gnômica",
        shortTag = "Engenhocas, Galinha de Batalha e Loot-A-Rang",
        recommended = "Jogadores PvP, Suporte de Raide, Gnomos (-20% falhas!), Utilidade",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "Engenharia 200 e Nível 30. Aliança: Superchispa (Altaforja); Neutro/Horda: Oglethorpe Obnoticus (Angra do Butim).",
    },
    goblin_eng = {
        name = "Engenharia Goblínica",
        shortTag = "Sapadores, Planador, Nitro-Boosts e AoE",
        recommended = "DPS Raide, Explosão PvP, Tanques (Ameaça AoE), Mundo aberto",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "Engenharia 200 e Nível 30. Neutro: Nixx Sprocketspring (Geringontzan), Vazario Linkgrease (Catraca) ou Melbin Powderfuse (Terras Fluviais).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- ITALIAN (itIT)
-- -------------------------------------------------------------------------
CONTENT.itIT = {
    tribal_lw = {
        name = "Conciatura Tribale",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "Druidi (Rigenerazione/Ferino/Equilibrio), Ladri, Guerrieri, Sciamani, Oro",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "Conciatura 225 e Livello 40 (dopo Cuoio Selvaggio). Alleanza: Caryssia Moonhunter (Feralas); Orda: Se'Jib (Rovotorto).",
    },
    elemental_lw = {
        name = "Conciatura Elementale",
        shortTag = "OctoWoW's elemental epics",
        recommended = "Ladri, Druidi Ferini, Cacciatori, Resistenze Raid",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Elemental essences are expensive.",
            "Many patterns are rare drops.",
            "Taking this branch closes the other two.",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "Diretto a Conciatura 225 e Livello 40. Alleanza: Sarah Tanner (Gorgia Rovente); Orda: Brumn Winterhoof (Arathi).",
    },
    dragonscale_lw = {
        name = "Conciatura di Scaglie di Drago",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "Cacciatori, Sciamani (Potenziamento/Elementale/Resto)",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "Le scaglie di drago richiedono tempo per essere raccolte.",
            "Poco utile per classi di solo cuoio.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "Diretto a Conciatura 225 e Livello 40. Alleanza: Peter Galen (Azshara); Orda: Thorkaf Dragoneye (Maleterre).",
    },
    armorsmith = {
        name = "Fabbro d'Armature",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "Guerrieri (Tank e Furia), Paladini, Fabbri orientati all'oro",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "I progetti migliori sono rarissimi e costosi.",
            "Nessun accesso alle armi esclusive dei Maestri Fabbri d'Armi.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "Forgiatura 200 e Livello 40. Alleanza: Grumnus Steelshaper (Forgiardente); Orda: Okothos Ironrager (Orgrimmar).",
    },
    weaponsmith = {
        name = "Fabbro d'Armi (Base)",
        shortTag = "Prerequisito Maestro Asce/Martelli/Spade",
        recommended = "Guerrieri, Paladini, Sciamani, Ladri",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "Forgiatura 200 e Livello 40. Alleanza: Ironus Coldsteel (IF) / Borgus Steelhand (SW); Orda: Borgosh Corebender (OG).",
    },
    axesmith = {
        name = "Maestro Fabbro d'Asce",
        shortTag = "Crepuscolo (Meta Raid) e Mietitrice",
        recommended = "Guerrieri, Sciamani Potenziamento, Artigiani di Gilda",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "Crepuscolo (Nightfall) è fondamentale per le gilde raid.",
            "Mietitrice d'Arcanite e Annientatore eccellono in PvP e PvE.",
        },
        cons = {
            "Crepuscolo richiede Osannato con la Fratellanza del Torio e materiali costosi.",
            "Meno oro quotidiano rispetto al Fabbro d'Armature.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "Fabbro d'Armi + Abilità 250 e Livello 50 da Kilram a Lungavista.",
    },
    hammersmith = {
        name = "Maestro Fabbro di Martelli",
        shortTag = "Mazze PvP e Mano d'Ebano",
        recommended = "Paladini, Guerrieri (Umani/PvP), Sciamani",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "Mano d'Ebano ottima per Guerrieri Umani.",
            "Armi PvP divertenti e concorrenza minima.",
        },
        cons = {
            "Minore richiesta rispetto al Maestro Fabbro d'Asce.",
            "Il Martello di Sulfuron NON richiede questa specializzazione.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "Fabbro d'Armi + Abilità 250 e Livello 50 da Lilith a Lungavista.",
    },
    swordsmith = {
        name = "Maestro Fabbro di Spade",
        shortTag = "Spade Tank/Caster e Guardiagelo",
        recommended = "Guerrieri (Tank/Umani), Ladri, Paladini, Maghi/Stregoni",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "Guardianera offre eccellente parata e difesa per tank.",
            "Ottima sinergia con la specializzazione Spade degli Umani.",
        },
        cons = {
            "Domanda più bassa tra le 3 maestrie.",
            "Materiali costosi per Guardianera e Corruzione.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "Fabbro d'Armi + Abilità 250 e Livello 50 da Seril a Lungavista.",
    },
    gnomish_eng = {
        name = "Ingegneria Gnomica",
        shortTag = "Gadget, Pollo da Battaglia e Loot-A-Rang",
        recommended = "Giocatori PvP, Supporto Raid, Gnomi (-20% guasti!), Utilità",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "Ingegneria 200 e Livello 30. Alleanza: Granfavilla (Forgiardente); Neutrale/Orda: Oglethorpe Obnoticus (Baia del Bottino).",
    },
    goblin_eng = {
        name = "Ingegneria Goblin",
        shortTag = "Genieri, Aliante, Nitro-Boost e AoE",
        recommended = "DPS Raid, Burst PvP, Tank (Minaccia AoE), Mondo aperto",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "Ingegneria 200 e Livello 30. Neutrale: Nixx Sprocketspring (Meccania), Vazario Linkgrease (Porto Paranco) o Melbin Powderfuse (Terre Fluviali).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- KOREAN (koKR)
-- -------------------------------------------------------------------------
CONTENT.koKR = {
    tribal_lw = {
        name = "전통 가죽세공",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "드루이드(회복/야성/조화), 도적, 전사, 주술사, 골드 파밍",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "가죽세공 225 & 40레벨 (페랄라스 선행 퀘스트 후). 얼라이언스: 카리시아 문헌터 / 호드: 세지브.",
    },
    elemental_lw = {
        name = "원소 가죽세공",
        shortTag = "OctoWoW's elemental epics",
        recommended = "도적, 야성 드루이드, 사냥꾼, 레이드 저항 장비",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "Elemental essences are expensive.",
            "Many patterns are rare drops.",
            "Taking this branch closes the other two.",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "가죽세공 225 & 40레벨 (선행 퀘스트 없음). 얼라이언스: 사라 태너 / 호드: 브룸 윈터후프.",
    },
    dragonscale_lw = {
        name = "용비늘 가죽세공",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "사냥꾼, 고양/정기/복원 주술사",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "용비늘 파밍에 시간이 많이 걸림.",
            "순수 가죽 직업에게는 활용도가 낮음.",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "가죽세공 225 & 40레벨 (선행 퀘스트 없음). 얼라이언스: 피터 갈렌 / 호드: 토르카프 드래곤아이.",
    },
    armorsmith = {
        name = "방어구 제작 대가",
        shortTag = "판금 BiS, 탱커 세트 & 최고 수익",
        recommended = "전사(탱커/분노), 성기사, 골드 중심 대장장이",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "최상위 도면이 극악의 드롭률로 매우 비쌈.",
            "무기 제작 대가 전용 무기 제작 불가.",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "대장기술 200 & 40레벨. 얼라이언스: 그룸누스 (아이언포지) / 호드: 오코토스 (오그리마).",
    },
    weaponsmith = {
        name = "무기 제작 대가 (기본)",
        shortTag = "도끼/망치/검 대가 선행 과정",
        recommended = "전사, 성기사, 주술사, 도적",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "대장기술 200 & 40레벨. 얼라이언스: 아이로누스(IF) / 보르구스(SW) / 호드: 보르고쉬(OG).",
    },
    axesmith = {
        name = "도끼 제작 대가",
        shortTag = "일몰 (레이드 필수) & 아케이나이트 도끼",
        recommended = "전사, 고양 주술사, 길드 대장장이",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "일몰(Nightfall)은 모든 레이드 길드의 핵심 시너지 무기.",
            "아케이나이트 도끼와 절멸자는 PvP/PvE에서 인기.",
        },
        cons = {
            "토륨 대장조합 확고한 동맹과 고가 재료 필요.",
            "방어구 제작 대가보다 일상 수익은 낮음.",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "무기 제작 대가 + 숙련 250 & 50레벨 (눈망루 마을 킬람).",
    },
    hammersmith = {
        name = "망치 제작 대가",
        shortTag = "PvP 둔기 & 흑단의 손",
        recommended = "성기사, 전사(인간/PvP), 주술사",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "흑단의 손은 인간 전사에게 매력적인 한손 둔기.",
            "재미있는 PvP 무기와 낮은 경쟁률.",
        },
        cons = {
            "도끼 제작 대가보다 레이드 수요가 낮음.",
            "설퍼론 망치는 이 전문화가 필요하지 않음.",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "무기 제작 대가 + 숙련 250 & 50레벨 (눈망루 마을 릴리스).",
    },
    swordsmith = {
        name = "검 제작 대가",
        shortTag = "탱커/캐스터 검 & 서리수호검",
        recommended = "전사(탱커/인간), 도적, 성기사, 마법사/흑마법사",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "검은수호검은 방어/무기 막기가 뛰어난 탱커 검.",
            "인간 도검 전문화와의 시너지.",
        },
        cons = {
            "3대 대가 중 수요가 가장 낮음.",
            "검은수호검과 타락 재료비가 높음.",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "무기 제작 대가 + 숙련 250 & 50레벨 (눈망루 마을 세릴).",
    },
    gnomish_eng = {
        name = "노움 기계공학",
        shortTag = "장치, 전투 닭, Loot-A-Rang & 유틸",
        recommended = "PvP 유저, 레이드 지원, 노움(오작동 -20%!), 유틸리티",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "기계공학 200 & 30레벨. 얼라이언스: 오버스파크(아이언포지) / 중립·호드: 오글소프(무법항).",
    },
    goblin_eng = {
        name = "고블린 기계공학",
        shortTag = "공병 폭탄, 글라이더, 니트로 & 광역 DPS",
        recommended = "레이드 딜러, PvP 폭딜, 탱커(광역 어그로), 오픈월드",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "기계공학 200 & 30레벨. 중립: 닉스(가젯잔), 바자리오(톱니항), Melbin Powderfuse(강변지대).",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- SIMPLIFIED CHINESE (zhCN)
-- -------------------------------------------------------------------------
CONTENT.zhCN = {
    tribal_lw = {
        name = "部族制皮",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "德鲁伊（恢复/野性/平衡）、盗贼、战士、萨满、金币玩家",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "制皮 225 且 40 级（需先完成菲拉斯蛮皮大师任务链）。联盟：凯雷希亚·月爪；部落：瑟伊布。",
    },
    elemental_lw = {
        name = "元素制皮",
        shortTag = "OctoWoW's elemental epics",
        recommended = "盗贼、野德、猎人、团本抗性装备",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "赚钱能力低于部族制皮。",
            "元素精华材料成本较高。",
            "洗掉专业会丢失已购买的商会配方。",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "制皮 225 且 40 级直接学习（无前置任务链）。联盟：萨拉·坦纳（灼热峡谷）；部落：布鲁姆·冬蹄（阿拉希）。",
    },
    dragonscale_lw = {
        name = "龙鳞制皮",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "猎人、增强/元素/恢复萨满",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "龙鳞材料收集耗时较长。",
            "对纯皮甲职业价值有限。",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "制皮 225 且 40 级直接学习（无前置任务链）。联盟：彼得·加林（艾萨拉）；部落：索卡夫·龙眼（荒芜之地）。",
    },
    armorsmith = {
        name = "防具锻造",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "战士（坦克/狂暴）、圣骑士、金币向锻造师",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "顶级图纸极稀有且昂贵。",
            "无法打造武器大师专属武器（如夜幕）。",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "锻造 200 且 40 级。联盟：格鲁努斯（铁炉堡）；部落：奥克索斯（奥格瑞玛）。",
    },
    weaponsmith = {
        name = "武器锻造（基础）",
        shortTag = "铸斧/铸锤/铸剑大师前置",
        recommended = "战士、圣骑士、萨满、盗贼",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "锻造 200 且 40 级。联盟：埃隆努斯（铁炉堡）/ 博古斯（暴风城）；部落：博古什（奥格瑞玛）。",
    },
    axesmith = {
        name = "铸斧大师",
        shortTag = "夜幕（团本核心）与奥金斧",
        recommended = "战士、增强萨满、公会锻造师",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "夜幕（Nightfall）是各大公会竞相追捧的团本神斧。",
            "奥金斧与歼灭者在 PvP/PvE 经久不衰。",
        },
        cons = {
            "夜幕需要瑟银兄弟会崇拜及昂贵材料。",
            "日常代工量低于防具锻造。",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "武器锻造 + 250 技能且 50 级（冬泉谷永望镇 基尔拉姆）。",
    },
    hammersmith = {
        name = "铸锤大师",
        shortTag = "PvP锤与黑手",
        recommended = "圣骑士、人类战士/PvP、萨满",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "黑手非常适合人类战士。",
            "趣味 PvP 武器，服务器竞争极小。",
        },
        cons = {
            "团本需求低于铸斧大师。",
            "萨弗隆战锤不需要铸锤大师即可打造。",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "武器锻造 + 250 技能且 50 级（冬泉谷永望镇 莉莉丝）。",
    },
    swordsmith = {
        name = "铸剑大师",
        shortTag = "坦克/法系剑与寒冰护卫者",
        recommended = "坦克战士/人类、盗贼、圣骑士、法师/术士",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "黑色卫士提供极佳招架与防御属性。",
            "完美契合人类剑类专精。",
        },
        cons = {
            "三系中整体需求最低。",
            "黑色卫士与腐蚀造价高昂。",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "武器锻造 + 250 技能且 50 级（冬泉谷永望镇 瑟里尔）。",
    },
    gnomish_eng = {
        name = "侏儒工程学",
        shortTag = "黑科技、作战小鸡与 Loot-A-Rang",
        recommended = "PvP玩家、团本辅助、侏儒（故障率 -20%！）、功能向",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "工程学 200 且 30 级。联盟：欧沃斯巴克（铁炉堡）；中立/部落：奥格索普（藏宝海湾）。",
    },
    goblin_eng = {
        name = "地精工程学",
        shortTag = "工兵炸药、滑翔翼、氮气推进与 AoE",
        recommended = "团本DPS、PvP爆发、坦克（群拉）、野外探索",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "工程学 200 且 30 级。中立：尼克斯（加基森）、瓦萨里奥（棘齿城）或 Melbin Powderfuse（河湾地/泥鳍码头）。",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

-- -------------------------------------------------------------------------
-- TRADITIONAL CHINESE (zhTW)
-- -------------------------------------------------------------------------
CONTENT.zhTW = {
    tribal_lw = {
        name = "部族製皮",
        shortTag = "Healing leather, Devilsaur and Corehound",
        recommended = "德魯伊（恢復/野性/平衡）、盜賊、戰士、薩滿、金幣玩家",
        overview = "The most requested leather branch. It keeps the classics (Devilsaur set, Hide of the Wild, Wolfshead Helm) and gains two epic healing pieces that exist only on this server: Verdant Dreamer's Breastplate and Corehound Gloves.",
        pros = {
            "Devilsaur pieces and Hide of the Wild sell well at every stage.",
            "OctoWoW healing leather: Verdant Dreamer's Breastplate and Corehound Gloves.",
            "Chimeric, Frostsaber and Ironfeather sets belong to this branch.",
        },
        cons = {
            "Devilsaur leather in Un'Goro is heavily contested.",
            "No mail armor for hunters and shamans.",
            "Taking this branch closes the other two.",
        },
        recipes = "Devilsaur set, Hide of the Wild, Wolfshead Helm, Corehound Boots and Belt | OctoWoW: Verdant Dreamer's Breastplate, Corehound Gloves",
        unlock = "製皮 225 且 40 級（需先完成菲拉斯蠻皮大師任務鏈）。聯盟：凱雷希亞·月爪；部落：瑟伊布。",
    },
    elemental_lw = {
        name = "元素製皮",
        shortTag = "OctoWoW's elemental epics",
        recommended = "盜賊、野德、獵人、團本抗性裝備",
        overview = "The branch that gains the most on OctoWoW: nine server-specific pieces join Shifting Cloak, the Stormshroud, Living and Volcanic sets and the Molten pieces from Molten Core.",
        pros = {
            "Harness of the High Thane, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet and Windwalker Boots exist only on OctoWoW.",
            "Molten Leggings complete the Molten Helm and Belt.",
            "Shifting Cloak stays in high demand.",
        },
        cons = {
            "賺錢能力低於部族製皮。",
            "元素精華材料成本較高。",
            "洗掉專業會遺失已購買的商會配方。",
        },
        recipes = "Shifting Cloak, Stormshroud Armor, Molten Helm and Belt | OctoWoW: Harness of the High Thane, Molten Leggings, Earthguard Tunic, Flamewrath Leggings, Depthstalker Helmet, Windwalker Boots, Breastplate of the Earth, Boots of the Wind",
        unlock = "製皮 225 且 40 級直接學習（無前置任務鏈）。聯盟：薩拉·坦納；部落：布魯姆·冬蹄。",
    },
    dragonscale_lw = {
        name = "龍鱗製皮",
        shortTag = "Mail, red dragonscale and chromatic pieces",
        recommended = "獵人、增強/元素/恢復薩滿",
        overview = "The mail armor branch. OctoWoW completes the red dragonscale set (leggings, shoulders, boots) and adds Blue Dragonscale Boots, Prismatic Scale Barbute and two epics: Stormscale Leggings and Chromatic Leggings.",
        pros = {
            "The only leather branch that makes mail.",
            "The red dragonscale set is complete on OctoWoW.",
            "Epic Stormscale Leggings and Chromatic Leggings for shamans and hunters.",
        },
        cons = {
            "龍鱗材料收集耗時較長。",
            "對純皮甲職業價值有限。",
        },
        recipes = "Black, blue and green dragonscale, Chromatic Cloak and Gauntlets, Onyxia Scale Breastplate | OctoWoW: Red Dragonscale (3 pieces), Blue Dragonscale Boots, Prismatic Scale Barbute, Stormscale Leggings, Chromatic Leggings",
        unlock = "製皮 225 且 40 級直接學習（無前置任務鏈）。聯盟：彼得·加林；部落：索卡夫·龍眼。",
    },
    armorsmith = {
        name = "防具鍛造",
        shortTag = "Plate, Dark Iron and Towerforge",
        recommended = "戰士（坦克/狂暴）、聖騎士、金幣向鍛造師",
        overview = "The armor branch of blacksmithing. It keeps Lionheart Helm, Titanic Leggings and all Dark Iron armor, and gains the Towerforge set (mail, plans from Karazhan) plus server-specific plate pieces.",
        pros = {
            "Lionheart Helm, Titanic Leggings and Stronghold Gauntlets.",
            "Towerforge set: crown, breastplate and pauldrons.",
            "Rune-Inscribed Plate Leggings, Pauldron of Deflection and two Timbermaw pieces.",
        },
        cons = {
            "頂級圖紙極稀有且昂貴。",
            "無法打造武器大師專屬武器（如夜幕）。",
        },
        recipes = "Lionheart Helm, Titanic Leggings, Stronghold Gauntlets, Dark Iron set | OctoWoW: Towerforge Crown, Breastplate and Pauldrons, Rune-Inscribed Plate Leggings, Pauldron of Deflection, Fury of the Timbermaw, Pauldrons of the Timbermaw",
        unlock = "鍛造 200 且 40 級。聯盟：格魯努斯（鐵爐堡）；部落：奧克索斯（奧格瑪）。",
    },
    weaponsmith = {
        name = "武器鍛造（基礎）",
        shortTag = "鑄斧/鑄錘/鑄劍大師前置",
        recommended = "戰士、聖騎士、薩滿、盜賊",
        overview = "The base weapon branch. At Blacksmithing 250 and level 50 it opens a mastery in Everlook: axes, hammers or swords. It already gives access to two daggers that exist only on OctoWoW.",
        pros = {
            "Opens the three weapon masteries.",
            "Server-specific Ornate Bloodstone Dagger and Bloodletter Razor.",
            "Black Amnesty and Blackfury need no further mastery.",
        },
        cons = {
            "Few recipes before you choose a mastery.",
            "No access to armorsmith armor.",
        },
        recipes = "Phantom Blade, Truesilver Champion, Heartseeker, Black Amnesty, Blackfury | OctoWoW: Ornate Bloodstone Dagger, Bloodletter Razor",
        unlock = "鍛造 200 且 40 級。聯盟：埃隆努斯（鐵爐堡）/ 博古斯（暴風城）；部落：博古什（奧格瑪）。",
    },
    axesmith = {
        name = "鑄斧大師",
        shortTag = "夜幕（團本核心）與奧金斧",
        recommended = "戰士、增強薩滿、公會鍛造師",
        overview = "The mastery guilds ask for most, thanks to Nightfall, which increases the spell damage its target takes.",
        pros = {
            "夜幕（Nightfall）是各大公會競相追捧的團本神斧。",
            "奧金斧與殲滅者在 PvP/PvE 經久不衰。",
        },
        cons = {
            "夜幕需要瑟銀兄弟會崇拜及昂貴材料。",
            "日常代工量低於防具鍛造。",
        },
        recipes = "Nightfall, Dark Iron Destroyer, Arcanite Reaper, Annihilator, Dawn's Edge",
        unlock = "武器鍛造 + 250 技能且 50 級（冬泉谷永望鎮 基爾拉姆）。",
    },
    hammersmith = {
        name = "鑄錘大師",
        shortTag = "PvP錘與黑手",
        recommended = "聖騎士、人類戰士/PvP、薩滿",
        overview = "The mace mastery. OctoWoW adds two epic two-handers: Dawnstone Hammer for healers and Towerforge Demolisher, which completes the Towerforge set.",
        pros = {
            "黑手非常適合人類戰士。",
            "趣味 PvP 武器，伺服器競爭極小。",
        },
        cons = {
            "團本需求低於鑄斧大師。",
            "薩弗隆戰錘不需要鑄錘大師即可打造。",
        },
        recipes = "Ebon Hand, Persuader, Masterwork Stormhammer, Hammer of the Titans | OctoWoW: Dawnstone Hammer, Towerforge Demolisher",
        unlock = "武器鍛造 + 250 技能且 50 級（冬泉谷永望鎮 莉莉絲）。",
    },
    swordsmith = {
        name = "鑄劍大師",
        shortTag = "坦克/法系劍與寒冰護衛者",
        recommended = "坦克戰士/人類、盜賊、聖騎士、法師/術士",
        overview = "The sword mastery. Besides Blackguard and Sageblade, OctoWoW offers Dream's Herald (one-hand sword with nature damage) and Untempered Runeblade (two-hand sword).",
        pros = {
            "黑色衛士提供極佳招架與防禦屬性。",
            "完美契合人類劍類專精。",
        },
        cons = {
            "三系中整體需求最低。",
            "黑色衛士與腐蝕造價高昂。",
        },
        recipes = "Blackguard, Sageblade, Dark Iron Reaver, Frostguard, Corruption, Arcanite Champion | OctoWoW: Dream's Herald, Untempered Runeblade",
        unlock = "武器鍛造 + 250 技能且 50 級（冬泉谷永望鎮 瑟里爾）。",
    },
    gnomish_eng = {
        name = "地精工程學（侏儒）",
        shortTag = "黑科技、作戰小雞與 Loot-A-Rang",
        recommended = "PvP玩家、團本輔助、地精（故障率 -20%！）、功能向",
        overview = "The gadget branch: Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Gnomish Battle Chicken helps melee groups.",
            "Mind Control Cap, Death Ray and Net-o-Matic in PvP.",
        },
        cons = {
            "Cannot craft Goblin Sapper Charges.",
            "Gadgets can backfire on their user.",
        },
        recipes = "Gnomish Battle Chicken, Mind Control Cap, Death Ray, Net-o-Matic Projector, World Enlarger, Alarm-O-Bot",
        unlock = "工程學 200 且 30 級。聯盟：歐沃斯巴克（鐵爐堡）；中立/部落：奧格索普（藏寶海灣）。",
    },
    goblin_eng = {
        name = "哥布林工程學",
        shortTag = "工兵炸藥、滑翔翼、氮氣推進與 AoE",
        recommended = "團本DPS、PvP爆發、坦克（群拉）、野外探索",
        overview = "The explosives branch: Goblin Sapper Charge, The Big One, mortar, Rocket Helmet. OctoWoW's own engineering recipes need no specialization according to the database.",
        pros = {
            "Goblin Sapper Charge: large instant area damage.",
            "Steady sales of explosives.",
        },
        cons = {
            "Explosions also hurt their user.",
            "No Battle Chicken and no Death Ray.",
        },
        recipes = "Goblin Sapper Charge, The Big One, Goblin Mortar, Goblin Rocket Helmet, Goblin Rocket Boots, Goblin Jumper Cables XL",
        unlock = "工程學 200 且 30 級。中立：尼克斯（加基森）、瓦薩里奧（棘齒城）或 Melbin Powderfuse（河灣地/泥鰭碼頭）。",
    },
    other_professions = {
        name = "Tailoring, Alchemy, Enchanting, Cooking and Survival",
        shortTag = "No specialization",
        recommended = "All players",
        overview = "These professions have no specialization on OctoWoW: every recipe is open to everyone. The server adds many of them, listed in \"Crafting\" (marked [Octo]) and in \"Consumables Guide\".",
        pros = {
            "Alchemy: new elixirs and potions, with their effects in \"Consumables Guide\".",
            "Tailoring and Enchanting: recipes from Emerald Sanctum, Karazhan and the server's factions.",
            "Survival & Gardening: remedies, rations, wood, lanterns and a vegetable garden.",
        },
        cons = {
            "The best recipes need reputation or raid drops.",
        },
        recipes = "See \"Crafting\" for every recipe and \"Consumables Guide\" for potions, food and enhancements",
        unlock = "No specialization quest: the usual profession trainers are enough.",
    },
}

CONTENT.enGB = CONTENT.enUS
CONTENT.esMX = CONTENT.esES

-- =========================================================================
-- 4. Public Accessor Helpers
-- =========================================================================
local function GetActiveLocale()
    local loc = (Prettier.GetEffectiveLocale and Prettier:GetEffectiveLocale()) or (GetLocale and GetLocale()) or "enUS"
    if loc == "enGB" then loc = "enUS" end
    if loc == "esMX" then loc = "esES" end
    return loc
end

function SpecData:GetLabel(key)
    local loc = GetActiveLocale()
    local tbl = UI_LABELS[loc] or UI_LABELS.enUS
    return tbl[key] or UI_LABELS.enUS[key] or key
end

function SpecData:GetSpecContent(specId)
    local loc = GetActiveLocale()
    local tbl = CONTENT[loc] or CONTENT.enUS
    return (tbl and tbl[specId]) or (CONTENT.enUS and CONTENT.enUS[specId])
end

function SpecData:GetSpecById(specId)
    return self.Specs[specId]
end

local NOTEKEY_TO_SPEC = {
    SPEC_TRIBAL_LW   = "tribal_lw",
    SPEC_ELEM_LW     = "elemental_lw",
    SPEC_DRAGON_LW   = "dragonscale_lw",
    SPEC_ARMORSMITH  = "armorsmith",
    SPEC_WEAPONSMITH = "weaponsmith",
    SPEC_GNOME_ENG   = "gnomish_eng",
    SPEC_GOBLIN_ENG  = "goblin_eng",
    SPEC_GOLDSMITH   = "goldsmith",
    SPEC_GEMOLOGY    = "gemology",
}

function SpecData:GetSpecByNoteKey(noteKey, trainerName)
    if trainerName then
        local lower = string.lower(trainerName)
        if lower:find("kilram", 1, true) then
            return self.Specs.axesmith, self:GetSpecContent("axesmith")
        elseif lower:find("lilith", 1, true) then
            return self.Specs.hammersmith, self:GetSpecContent("hammersmith")
        elseif lower:find("seril", 1, true) then
            return self.Specs.swordsmith, self:GetSpecContent("swordsmith")
        end
    end
    local specId = noteKey and NOTEKEY_TO_SPEC[noteKey]
    if not specId then return nil, nil end
    return self.Specs[specId], self:GetSpecContent(specId)
end

function SpecData:GetPrimaryTrainer(spec, activeFaction)
    if not spec or not spec.trainers or #spec.trainers == 0 then
        return nil
    end
    local wantFaction = activeFaction
    if not wantFaction or wantFaction == "ALL" then
        wantFaction = (UnitFactionGroup and UnitFactionGroup("player")) or "Alliance"
    end
    for _, t in ipairs(spec.trainers) do
        if t.faction == wantFaction then
            return t
        end
    end
    for _, t in ipairs(spec.trainers) do
        if t.faction == "Neutral" then
            return t
        end
    end
    return spec.trainers[1]
end

-- =========================================================================
-- 5. Recipe Source Resolver (WHERE to obtain each recipe)
-- =========================================================================
-- Curated fallback hints + map coordinates for Right-Click World Map pinning
local CURATED_RECIPE_SOURCES = {
    -- Tribal LW
    [19097] = { de = "Drop: Klon-Schleim (Krater von Un'Goro)", en = "Drop: Cloned Ooze (Un'Goro Crater)", zone = "Krater von Un'Goro", subZone = "Krater von Un'Goro", x = 50.0, y = 48.0, mapID = 1449 },
    [19084] = { de = "Händler: Nergal (Krater von Un'Goro — Marshals Zuflucht)", en = "Vendor: Nergal (Un'Goro Crater — Marshal's Refuge)", zone = "Krater von Un'Goro", subZone = "Marshals Zuflucht", x = 43.3, y = 7.7, mapID = 1449 },
    [22927] = { de = "Düsterbruch Nord — Knot Thimblejacks Truhe", en = "Dire Maul North — Knot Thimblejack's Cache", zone = "Feralas", subZone = "Düsterbruch", x = 59.0, y = 44.0, mapID = 1444 },
    [10621] = { de = "Direkt beim Stammeslederverarbeitungs-Lehrer", en = "Tribal Leatherworking Trainer", useTrainer = true },
    [20853] = { de = "Ruf: Thoriumbruderschaft (Respektvoll) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Revered) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [19086] = { de = "Drop: Vilebranch-Hexe (Hinterland)", en = "Drop: Vilebranch Hideskinner (The Hinterlands)", zone = "Hinterland", subZone = "Jintha'Alor", x = 64.0, y = 70.0, mapID = 1425 },
    [19062] = { de = "Drop: Vilebranch-Kopfjäger (Hinterland)", en = "Drop: Vilebranch Headhunter (The Hinterlands)", zone = "Hinterland", subZone = "Jintha'Alor", x = 64.0, y = 70.0, mapID = 1425 },
    [19068] = { de = "Ruf: Holzschlundfeste (Freundlich) — Meilosh (Teufelswald)", en = "Rep: Timbermaw Hold (Friendly) — Meilosh (Felwood)", zone = "Teufelswald", subZone = "Holzschlundfeste", x = 65.7, y = 2.9, mapID = 1448 },
    [19080] = { de = "Ruf: Holzschlundfeste (Freundlich) — Meilosh (Teufelswald)", en = "Rep: Timbermaw Hold (Friendly) — Meilosh (Felwood)", zone = "Teufelswald", subZone = "Holzschlundfeste", x = 65.7, y = 2.9, mapID = 1448 },
    -- Elemental LW
    [22928] = { de = "Düsterbruch Nord — Knot Thimblejacks Truhe", en = "Dire Maul North — Knot Thimblejack's Cache", zone = "Feralas", subZone = "Düsterbruch", x = 59.0, y = 44.0, mapID = 1444 },
    [10632] = { de = "Direkt beim Elementarlederverarbeitungs-Lehrer", en = "Elemental Leatherworking Trainer", useTrainer = true },
    [10630] = { de = "Direkt beim Elementarlederverarbeitungs-Lehrer", en = "Elemental Leatherworking Trainer", useTrainer = true },
    [19079] = { de = "Drop: Arkkoran-Orakel (Azshara)", en = "Drop: Arkkoran Oracle (Azshara)", zone = "Azshara", subZone = "Tempel von Arkkoran", x = 77.0, y = 42.0, mapID = 1447 },
    [19067] = { de = "Drop: Elementar-Mobs (Azshara)", en = "Drop: Azshara / High-level Elemental Mobs", zone = "Azshara", subZone = "Ruinen von Eldarath", x = 52.0, y = 50.0, mapID = 1447 },
    [19090] = { de = "Drop: Sohn von Arkkoroc (Azshara)", en = "Drop: Son of Arkkoroc (Azshara)", zone = "Azshara", subZone = "Tempel von Arkkoran", x = 77.0, y = 42.0, mapID = 1447 },
    [26279] = { de = "Drop: Schattenhammer-Kultisten / Templer (Silithus)", en = "Drop: Twilight Cultists / Abyssal Templars (Silithus)", zone = "Silithus", subZone = "Schattenhammerposten", x = 30.0, y = 45.0, mapID = 1451 },
    [19076] = { de = "Drop: Feuerwachenzerstörer (Untere Schwarzfelsspitze)", en = "Drop: Firebrand Grunt / Legionnaire (LBRS)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (LBRS)", x = 35.0, y = 85.0, mapID = 1428 },
    [19059] = { de = "Drop: Feuerwachenzerstörer (Brennende Steppe)", en = "Drop: Firegut Brute (Burning Steppes)", zone = "Brennende Steppe", subZone = "Schreckensfels", x = 82.0, y = 46.0, mapID = 1428 },
    [19101] = { de = "Drop: Purpurroter Legionär (Westliche Pestländer)", en = "Drop: Crimson Legionnaire (Western Plaguelands)", zone = "Westliche Pestländer", subZone = "Herdweiler", x = 45.0, y = 18.0, mapID = 1422 },
    [19095] = { de = "Drop: Verrottender Schlamm (Westliche Pestländer)", en = "Drop: Decaying Horror (Western Plaguelands)", zone = "Westliche Pestländer", subZone = "Teufelssteinfeld", x = 38.0, y = 55.0, mapID = 1422 },
    [19078] = { de = "Drop: Totenwaldschamane (Teufelswald)", en = "Drop: Deadwood Shaman (Felwood)", zone = "Teufelswald", subZone = "Totenwalddorf", x = 48.0, y = 88.0, mapID = 1448 },
    [19061] = { de = "Drop: Totenwaldgärtner (Teufelswald)", en = "Drop: Deadwood Gardener (Felwood)", zone = "Teufelswald", subZone = "Totenwalddorf", x = 48.0, y = 88.0, mapID = 1448 },
    -- Dragonscale LW
    [19085] = { de = "Drop: Anvilrage-Schmied (Schwarzfelstiefen)", en = "Drop: Anvilrage Smith (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [19107] = { de = "Drop: Anvilrage-Hauptmann (Schwarzfelstiefen)", en = "Drop: Anvilrage Captain (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [19094] = { de = "Drop: Anvilrage-Marschall (Schwarzfelstiefen)", en = "Drop: Anvilrage Marshal (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [20855] = { de = "Ruf: Thoriumbruderschaft (Respektvoll) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Revered) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [19077] = { de = "Händler: Blimo Gadgetspring (Azshara)", en = "Vendor: Blimo Gadgetspring (Azshara)", zone = "Azshara", subZone = "Südliches Azshara", x = 45.3, y = 90.9, mapID = 1447 },
    [19089] = { de = "Drop: Klippengänger (Azshara)", en = "Drop: Cliff Walker (Azshara)", zone = "Azshara", subZone = "Klippengipfel", x = 45.0, y = 60.0, mapID = 1447 },
    [24654] = { de = "Drop: Blauschuppen-Drachkin (Azshara / Winterspring)", en = "Drop: Blue Dragonkin (Azshara / Winterspring)", zone = "Winterspring", subZone = "Mazthoril", x = 58.0, y = 60.0, mapID = 1452 },
    [19050] = { de = "Händler: Masat T'andr (Sümpfe des Elends)", en = "Vendor: Masat T'andr (Swamp of Sorrows)", zone = "Sümpfe des Elends", subZone = "Sümpfe des Elends", x = 26.4, y = 31.6, mapID = 1435 },
    [19060] = { de = "Drop: Murkwurm (Versunkener Tempel)", en = "Drop: Murk Worm (Sunken Temple)", zone = "Sümpfe des Elends", subZone = "Versunkener Tempel", x = 70.0, y = 55.0, mapID = 1435 },
    [24655] = { de = "Drop: Grüner Drachkin (Versunkener Tempel)", en = "Drop: Green Dragonkin (Sunken Temple)", zone = "Sümpfe des Elends", subZone = "Versunkener Tempel", x = 70.0, y = 55.0, mapID = 1435 },
    [19054] = { de = "Händler: Plugger Spazzring (Schwarzfelstiefen)", en = "Vendor: Plugger Spazzring (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [22926] = { de = "Düsterbruch Nord — Knot Thimblejacks Truhe", en = "Dire Maul North — Knot Thimblejack's Cache", zone = "Feralas", subZone = "Düsterbruch", x = 59.0, y = 44.0, mapID = 1444 },
    [24703] = { de = "Ruf: Zirkel des Cenarius (Ehrfürchtig) — Silithus", en = "Rep: Cenarion Circle (Exalted) — Silithus", zone = "Silithus", subZone = "Burg Cenarius", x = 51.2, y = 38.8, mapID = 1451 },
    -- Armorsmith
    [16729] = { de = "Seltener Welt-Drop (Stufe 55+) / Raid-Bosse (MC/Onyxia)", en = "Rare World Drop (Lv 55+) / Raid Bosses (MC/Onyxia)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (MC)", x = 35.0, y = 85.0, mapID = 1428 },
    [27829] = { de = "Seltener Welt-Drop (Stufe 58+) / AQ & Raid-Bosse", en = "Rare World Drop (Lv 58+) / Raid Bosses", zone = "Silithus", subZone = "Ahn'Qiraj", x = 29.0, y = 92.0, mapID = 1451 },
    [16741] = { de = "Seltener Welt-Drop (Stufe 55+) / Raid-Bosse", en = "Rare World Drop (Lv 55+) / Raid Bosses", zone = "Brennende Steppe", subZone = "Der Schwarzfels (MC)", x = 35.0, y = 85.0, mapID = 1428 },
    [16724] = { de = "Seltener Welt-Drop (Stufe 55+)", en = "Rare World Drop (Lv 55+)", zone = "Brennende Steppe", subZone = "Der Schwarzfels", x = 35.0, y = 85.0, mapID = 1428 },
    [16746] = { de = "Seltener Welt-Drop (Stufe 55+)", en = "Rare World Drop (Lv 55+)", zone = "Brennende Steppe", subZone = "Der Schwarzfels", x = 35.0, y = 85.0, mapID = 1428 },
    [23636] = { de = "Ruf: Thoriumbruderschaft (Respektvoll) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Revered) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [15295] = { de = "Händler: Plugger Spazzring (Schwarzfelstiefen)", en = "Vendor: Plugger Spazzring (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [15296] = { de = "Quest: Die Spektrale Kelch-Aufgabe (Schwarzfelstiefen)", en = "Quest: Spectral Chalice (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [20874] = { de = "Ruf: Thoriumbruderschaft (Freundlich) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Friendly) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [23637] = { de = "Ruf: Thoriumbruderschaft (Ehrfürchtig) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Exalted) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [20876] = { de = "Ruf: Thoriumbruderschaft (Wohlwollend) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Honored) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [24399] = { de = "Ruf: Thoriumbruderschaft (Ehrfürchtig) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Exalted) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [16742] = { de = "Quest: Verzauberter Thoriumhelm (Düsterbruch)", en = "Quest: Enchanted Thorium Platemail (Dire Maul)", zone = "Feralas", subZone = "Düsterbruch", x = 59.0, y = 44.0, mapID = 1444 },
    [16745] = { de = "Quest: Verzauberte Thoriumbrustplatte (Düsterbruch)", en = "Quest: Enchanted Thorium Platemail (Dire Maul)", zone = "Feralas", subZone = "Düsterbruch", x = 59.0, y = 44.0, mapID = 1444 },
    [16744] = { de = "Quest: Verzauberte Thoriumgamaschen (Düsterbruch)", en = "Quest: Enchanted Thorium Platemail (Dire Maul)", zone = "Feralas", subZone = "Düsterbruch", x = 59.0, y = 44.0, mapID = 1444 },
    -- Weaponsmith & Masters
    [10007] = { de = "Direkt beim Waffenschmied-Lehrer", en = "Weaponsmith Trainer", useTrainer = true },
    [10015] = { de = "Direkt beim Waffenschmied-Lehrer", en = "Weaponsmith Trainer", useTrainer = true },
    [23653] = { de = "Ruf: Thoriumbruderschaft (Ehrfürchtig) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Exalted) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [16994] = { de = "Drop: Bannok Grimaxe (Untere Schwarzfelsspitze)", en = "Drop: Bannok Grimaxe (Lower Blackrock Spire)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (LBRS)", x = 35.0, y = 85.0, mapID = 1428 },
    [16991] = { de = "Drop: Quartiermeister Zigris (Untere Schwarzfelsspitze)", en = "Drop: Quartermaster Zigris (Lower Blackrock Spire)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (LBRS)", x = 35.0, y = 85.0, mapID = 1428 },
    [23650] = { de = "Ruf: Thoriumbruderschaft (Ehrfürchtig) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Exalted) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [16993] = { de = "Drop: Golem Lord Argelmach (Schwarzfelstiefen)", en = "Drop: Golem Lord Argelmach (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [27830] = { de = "Ruf: Argentumdämmerung (Ehrfürchtig) / Stratholme", en = "Rep: Argent Dawn (Exalted) / Stratholme", zone = "Östliche Pestländer", subZone = "Kapelle des hoffnungsvollen Lichts", x = 81.4, y = 59.8, mapID = 1423 },
    [23652] = { de = "Ruf: Thoriumbruderschaft (Ehrfürchtig) — Lokhtos (BRT)", en = "Rep: Thorium Brotherhood (Exalted) — Lokhtos (BRD)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [27832] = { de = "Ruf: Argentumdämmerung (Ehrfürchtig)", en = "Rep: Argent Dawn (Exalted)", zone = "Östliche Pestländer", subZone = "Kapelle des hoffnungsvollen Lichts", x = 81.4, y = 59.8, mapID = 1423 },
    [16985] = { de = "Drop: Schwarzgarde-Schwertkämpfer (Stratholme)", en = "Drop: Black Guard Swordsmith (Stratholme)", zone = "Östliche Pestländer", subZone = "Stratholme", x = 31.0, y = 14.0, mapID = 1423 },
    [16992] = { de = "Drop: Aufseher Stilgiss (Schwarzfelstiefen)", en = "Drop: Overseer Stilgiss (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    -- Engineering
    [23489] = { de = "Gnomen-Ingenieurs-Lehrer: Jhordy Lapforge (Gadgetzan)", en = "Gnomish Engineering Trainer: Jhordy Lapforge (Gadgetzan)", zone = "Tanaris", subZone = "Gadgetzan", x = 52.3, y = 27.0, mapID = 1446 },
    [23129] = { de = "Drop: Waffen-Techniker (Schwarzfelstiefen)", en = "Drop: Weapon Technician (Blackrock Depths)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (BRT)", x = 35.0, y = 85.0, mapID = 1428 },
    [23486] = { de = "Goblin-Ingenieurs-Lehrer: Zap Farflinger (Ewige Warte)", en = "Goblin Engineering Trainer: Zap Farflinger (Everlook)", zone = "Winterspring", subZone = "Ewige Warte", x = 61.2, y = 37.6, mapID = 1452 },
    -- Other Professions
    [24091] = { de = "Ruf: Stamm der Zandalar (Respektvoll) — Rin'wosho", en = "Rep: Zandalar Tribe (Revered) — Rin'wosho", zone = "Schlingendorntal", subZone = "Insel Yojamba", x = 15.1, y = 16.0, mapID = 1434 },
    [24092] = { de = "Ruf: Stamm der Zandalar (Wohlwollend) — Rin'wosho", en = "Rep: Zandalar Tribe (Honored) — Rin'wosho", zone = "Schlingendorntal", subZone = "Insel Yojamba", x = 15.1, y = 16.0, mapID = 1434 },
    [24093] = { de = "Ruf: Stamm der Zandalar (Freundlich) — Rin'wosho", en = "Rep: Zandalar Tribe (Friendly) — Rin'wosho", zone = "Schlingendorntal", subZone = "Insel Yojamba", x = 15.1, y = 16.0, mapID = 1434 },
    [18560] = { de = "Händler: Qia (Winterspring — Ewige Warte)", en = "Vendor: Qia (Winterspring — Everlook)", zone = "Winterspring", subZone = "Ewige Warte", x = 61.2, y = 37.2, mapID = 1452 },
    [18457] = { de = "Drop: Feuerbrand-Pyromant (Untere Schwarzfelsspitze)", en = "Drop: Firebrand Pyromancer (Lower Blackrock Spire)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (LBRS)", x = 35.0, y = 85.0, mapID = 1428 },
    [17187] = { de = "Händler: Alchemist Pestlezugg (Tanaris — Gadgetzan)", en = "Vendor: Alchemist Pestlezugg (Tanaris — Gadgetzan)", zone = "Tanaris", subZone = "Gadgetzan", x = 50.9, y = 27.0, mapID = 1446 },
    [17635] = { de = "Drop: General Drakkisath (Obere Schwarzfelsspitze)", en = "Drop: General Drakkisath (Upper Blackrock Spire)", zone = "Brennende Steppe", subZone = "Der Schwarzfels (UBRS)", x = 35.0, y = 85.0, mapID = 1428 },
    [17637] = { de = "Drop: Ras Frostraunen (Scholomance)", en = "Drop: Ras Frostwhisper (Scholomance)", zone = "Westliche Pestländer", subZone = "Scholomance", x = 69.0, y = 73.0, mapID = 1422 },
    [20034] = { de = "Drop: Scharlachroter Zauberbinder (Westliche Pestländer)", en = "Drop: Scarlet Spellbinder (Western Plaguelands)", zone = "Westliche Pestländer", subZone = "Herdweiler", x = 55.0, y = 26.0, mapID = 1422 },
}

function SpecData:GetRecipeMapTarget(spellID, ownerSpec)
    if not spellID then return nil end
    local curated = CURATED_RECIPE_SOURCES[spellID]
    local loc = GetActiveLocale()

    if curated and curated.mapID and curated.x and curated.y then
        local title = (loc == "deDE") and curated.de or curated.en
        return {
            name = title,
            name_en = curated.en,
            zone = curated.zone,
            subZone = curated.subZone or "",
            x = curated.x,
            y = curated.y,
            mapID = curated.mapID,
            rank = "Spezialisierung",
            faction = "Neutral",
        }
    end

    -- Learned directly from Specialization Trainer
    if ownerSpec then
        local trainer = self:GetPrimaryTrainer(ownerSpec, nil)
        if trainer then
            return trainer
        end
    end

    return nil
end

function SpecData:GetRecipeSourceLines(spellID)
    if not spellID then return nil end
    -- La base de données OctoWoW passe avant les sources du jeu d'origine
    local Octo = _G.AtlasLootJournal and _G.AtlasLootJournal.Octo
    local octoLines = Octo and Octo.GetRecipeLines and Octo.GetRecipeLines(spellID)
    if octoLines and #octoLines > 0 then
        return octoLines, Octo.GetRecipeItem(spellID)
    end
    local AtlasLoot = _G.AtlasLootJournal
    local Recipe = AtlasLoot and AtlasLoot.Data and AtlasLoot.Data.Recipe
    local Sources = AtlasLoot and AtlasLoot.Addons and AtlasLoot.Addons.GetAddon and AtlasLoot.Addons:GetAddon("Sources")

    local recipeItemID = Recipe and Recipe.GetRecipeForSpell and Recipe.GetRecipeForSpell(spellID)
    local resultLines = {}

    if recipeItemID and Sources and Sources.GetItemSourceLines then
        local srcLines = Sources:GetItemSourceLines(recipeItemID)
        if srcLines and #srcLines > 0 then
            for i = 1, #srcLines do
                resultLines[#resultLines + 1] = srcLines[i]
            end
        end
    end

    -- Add curated source info if AtlasLoot Sources didn't already list one
    if #resultLines == 0 then
        local curated = CURATED_RECIPE_SOURCES[spellID]
        if curated then
            local loc = GetActiveLocale()
            local txt = (loc == "deDE") and curated.de or curated.en
            resultLines[#resultLines + 1] = "|cff88d8ff" .. txt .. "|r"
        elseif not recipeItemID then
            resultLines[#resultLines + 1] = "|cff40ff60" .. self:GetLabel("SRC_TRAINER") .. "|r"
        else
            resultLines[#resultLines + 1] = "|cffffd100" .. self:GetLabel("SRC_WORLD_DROP") .. "|r"
        end
    end

    return resultLines, recipeItemID
end

function SpecData:AppendRecipeSourceToTooltip(tooltip, spellID)
    if not tooltip or not spellID then return end
    local lines, recipeItemID = self:GetRecipeSourceLines(spellID)
    if not lines or #lines == 0 then return end

    tooltip:AddLine(" ")
    tooltip:AddLine("|cffffd100" .. self:GetLabel("HDR_RECIPE_SOURCE") .. "|r")
    if recipeItemID then
        local rName = (C_Item and C_Item.GetItemInfo and C_Item.GetItemInfo(recipeItemID))
            or (_G.GetItemInfo and _G.GetItemInfo(recipeItemID))
        if rName then
            tooltip:AddLine("|cffcccccc" .. rName .. "|r")
        end
    end
    for i = 1, #lines do
        tooltip:AddLine(lines[i], 0.90, 0.90, 0.95, true)
    end
end
