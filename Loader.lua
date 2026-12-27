-----------------------------------------------------------------------
-- Standalone Internal Module Manager (Zero external AddOn dependencies)
-----------------------------------------------------------------------
local _G = getfenv(0)
local type, pairs, ipairs = type, pairs, ipairs
local str_format = string.format

local AtlasLoot = _G.AtlasLootJournal
local Loader = {}
AtlasLoot.Loader = Loader
local AL = AtlasLoot.Locales

local ModuleList = {}
local OptionSteps = {}

-- Bundled standalone modules
local JOURNAL_MODULE_LIST = {
	{
		addonName = "AtlasLootJournal_DungeonsAndRaids",
		name = AL["Dungeons and Raids"],
		tt_title = nil,
		tt_text = AL["Notes-DaR"] or "Loot tables from Dungeons and Raids",
	},
	{
		addonName = "AtlasLootJournal_Crafting",
		name = AL["Crafting"],
		tt_title = nil,
		tt_text = AL["Notes-Crafting"] or "Loot tables of Crafting Items",
	},
	{
		addonName = "AtlasLootJournal_Factions",
		name = AL["Factions"],
		tt_title = nil,
		tt_text = AL["Notes-Factions"] or "Loot tables from Factions",
	},
	{
		addonName = "AtlasLootJournal_PvP",
		name = AL["PvP"],
		tt_title = nil,
		tt_text = AL["Notes-PvP"] or "Loot tables from PvP",
	},
	{
		addonName = "AtlasLootJournal_Collections",
		name = AL["Collections"],
		tt_title = nil,
		tt_text = AL["Notes-Collections"] or "Loot tables from Collections",
	},
	{
		addonName = "AtlasLootJournal_CommerceAuthority",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Verbrauchsgüter",
				frFR = "Consommables",
				esES = "Consumibles",
				esMX = "Consumibles",
				ruRU = "Расходники",
				ptBR = "Consumíveis",
				itIT = "Consumabili",
				koKR = "소모품 안내",
				zhCN = "消耗品指南",
				zhTW = "消耗品指南",
			}
			return names[loc] or "Consumables Guide"
		end)(),
		tt_title = nil,
		tt_text = AL["Notes-ConsumablesGuide"],
	},
	{
		addonName = "AtlasLootJournal_LevelZones",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Levelgebiete",
				frFR = "Zones de niveau",
				esES = "Zonas de nivel",
				esMX = "Zonas de nivel",
				ruRU = "Зоны прокачки",
				ptBR = "Zonas de nível",
				itIT = "Zone di livello",
				koKR = "레벨 지역",
				zhCN = "练级区域",
				zhTW = "練級區域",
			}
			return names[loc] or "Leveling Zones"
		end)(),
		tt_title = nil,
		tt_text = ((_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) == "deDE") and "Levelgebiete, Dungeons, Schlachtzüge & PvP-Zonen im Überblick" or "Overview of Leveling Zones, Dungeons, Raids & PvP Battlegrounds",
	},
	{
		addonName = "AtlasLootJournal_Resources",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Ressourcen",
				frFR = "Ressources",
				esES = "Recursos",
				esMX = "Recursos",
				ruRU = "Ресурсы",
				ptBR = "Recursos",
				itIT = "Risorse",
				koKR = "채집 및 재료",
				zhCN = "采集与材料",
				zhTW = "採集與材料",
			}
			return names[loc] or "Resources", nil
		end)(),
		tt_title = nil,
		tt_text = ((_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) == "deDE") and "Bergbau, Kräuterkunde, Kürschnerei, Angeln & Handwerkswaren / Materialien" or "Mining, Herbalism, Skinning, Fishing & Crafting Materials",
	},
	{
		addonName = "AtlasLootJournal_Trainers",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Lehrer & Dienste",
				frFR = "Maîtres & Services",
				esES = "Instructores y Servicios",
				esMX = "Instructores y Servicios",
				ruRU = "Учителя и Услуги",
				ptBR = "Instrutores e Serviços",
				itIT = "Istruttori e Servizi",
				koKR = "전문가 및 서비스",
				zhCN = "训练师与服务",
				zhTW = "訓練師與服務",
			}
			return names[loc] or "Trainers & Services", nil
		end)(),
		tt_title = nil,
		tt_text = ((_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) == "deDE") and "Sammelberufe, Handwerk, Klassenlehrer, Waffenmeister, Reitlehrer & Dienste in Azeroth" or "Gathering, Crafting, Class Trainers, Weapon Masters, Riding & City Services across Azeroth",
	},
	{
		addonName = "AtlasLootJournal_Vendors",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Händler",
				frFR = "Marchands",
				esES = "Vendedores",
				esMX = "Vendedores",
				ruRU = "Торговцы",
				ptBR = "Comerciantes",
				itIT = "Mercanti",
				koKR = "상인",
				zhCN = "商人",
				zhTW = "商人",
			}
			return names[loc] or "Vendors", nil
		end)(),
		tt_title = nil,
		tt_text = ((_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) == "deDE") and "Alle Handwerksreagenzien, Materialien, Werkzeuge, Klassenreagenzien, Munition & Händler-Standorte auf OctoWoW" or "All crafting reagents, materials, tools, class reagents, ammo & vendor locations in OctoWoW",
	},
	{
		addonName = "AtlasLootJournal_GearSearch",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Ausrüstungssuche",
				frFR = "Recherche d'équipement",
				esES = "Buscador de equipo",
				esMX = "Buscador de equipo",
				ruRU = "Поиск экипировки",
				ptBR = "Busca de Equipamento",
				itIT = "Ricerca Equipaggiamento",
				koKR = "장비 검색",
				zhCN = "装备搜索",
				zhTW = "裝備搜尋",
			}
			return names[loc] or "Gear Search", nil
		end)(),
		tt_title = nil,
		tt_text = ((_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) == "deDE") and "Datenbank nach Ausrüstungs-Slots, Waffen- & Rüstungstyp sowie Levelbereich durchsuchen (mit 3D-Charaktervorschau)" or "Search the entire database by equipment slot, weapon/armor type & level range with 3D character preview",
	},
	{
		addonName = "AtlasLootJournal_Quests",
		name = (function()
			local loc = (_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) or "enUS"
			local names = {
				deDE = "Quests",
				frFR = "Quêtes",
				esES = "Misiones",
				esMX = "Misiones",
				ruRU = "Задания",
				ptBR = "Missões",
				itIT = "Missioni",
				koKR = "퀘스트",
				zhCN = "任务",
				zhTW = "任務",
			}
			return names[loc] or "Quests", nil
		end)(),
		tt_title = nil,
		tt_text = ((_G.AtlasLootJournal and _G.AtlasLootJournal.GetActiveLocale and _G.AtlasLootJournal.GetActiveLocale()) == "deDE") and "Alle Dungeon-, Schlachtzug- & OctoWoW-Quests mit Status, Vorquests, Belohnungen & Karten-Pins im Überblick" or "All Dungeon, Raid & OctoWoW quests with live status, prerequisite chains, rewards & World Map pins",
	},
}
local JOURNAL_MODULE_LIST_NAMES = {}
for i = 1, #JOURNAL_MODULE_LIST do
	JOURNAL_MODULE_LIST_NAMES[JOURNAL_MODULE_LIST[i].addonName] = i
end

local BUNDLED_MODULES = {
	["AtlasLootJournal_DungeonsAndRaids"] = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Crafting"]         = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Factions"]         = { lootModule = "1", loaded = true },
	["AtlasLootJournal_PvP"]              = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Collections"]      = { lootModule = "1", loaded = true },
	["AtlasLootJournal_CommerceAuthority"] = { lootModule = "1", loaded = true },
	["AtlasLootJournal_LevelZones"]       = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Resources"]        = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Trainers"]         = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Vendors"]          = { lootModule = "1", loaded = true },
	["AtlasLootJournal_GearSearch"]       = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Quests"]           = { lootModule = "1", loaded = true },
	["AtlasLootJournal_Data"]             = { lootModule = nil, loaded = true },
	["AtlasLootJournal_Options"]          = { lootModule = nil, loaded = false, isInternalLazy = true },
}

for modName, info in pairs(BUNDLED_MODULES) do
	ModuleList[modName] = {
		index = 0,
		enabled = true,
		loaded = info.loaded,
		loadReason = "DEMAND_LOADED",
		standardModule = JOURNAL_MODULE_LIST_NAMES[modName],
		moduleName = modName,
		lootModule = info.lootModule,
		isInternal = true,
		isInternalLazy = info.isInternalLazy,
	}
end

function Loader:RegisterOptionStep(func)
	if type(func) == "function" then
		OptionSteps[#OptionSteps + 1] = func
	end
end

function Loader.Init()
	for modName, info in pairs(BUNDLED_MODULES) do
		if not ModuleList[modName] then
			ModuleList[modName] = {
				index = 0,
				enabled = true,
				loaded = info.loaded,
				loadReason = "DEMAND_LOADED",
				standardModule = JOURNAL_MODULE_LIST_NAMES[modName],
				moduleName = modName,
				lootModule = info.lootModule,
				isInternal = true,
				isInternalLazy = info.isInternalLazy,
			}
		else
			ModuleList[modName].enabled = true
		end
	end
	if AtlasLoot.Data and AtlasLoot.Data.AutoSelect and AtlasLoot.Data.AutoSelect.RefreshOptions then
		AtlasLoot.Data.AutoSelect:RefreshOptions()
	end
end

AtlasLoot:AddInitFunc(Loader.Init)

function Loader:LoadModule(moduleName, onLoadFunction)
	local mod = moduleName and ModuleList[moduleName]
	if not mod then return end

	if mod.isInternalLazy and not mod.loaded then
		mod.loaded = true
		if moduleName == "AtlasLootJournal_Options" then
			for i = 1, #OptionSteps do
				OptionSteps[i]()
			end
		end
	end
	if onLoadFunction then
		onLoadFunction(moduleName)
	end
	return true
end

function Loader:IsModuleLoaded(moduleName)
	local mod = moduleName and ModuleList[moduleName]
	return mod and mod.loaded or false
end

function Loader:GetLootModuleList()
	local data = { module = {}, custom = {} }
	for i = 1, #JOURNAL_MODULE_LIST do
		local moduleTable = JOURNAL_MODULE_LIST[i]
		local mod = moduleTable.addonName and ModuleList[moduleTable.addonName]
		if mod and mod.lootModule == "1" and mod.enabled then
			local displayName
			if AtlasLoot.db and AtlasLoot.db.GUI and AtlasLoot.db.GUI.ExpansionIcon and moduleTable.icon and moduleTable.name then
				displayName = str_format("|T%s:0:0|t %s", moduleTable.icon, moduleTable.name)
			else
				displayName = moduleTable.name
			end
			data.module[#data.module + 1] = {
				addonName = moduleTable.addonName,
				name = displayName,
				tt_title = moduleTable.tt_title or moduleTable.name,
				tt_text = moduleTable.tt_text,
			}
		end
	end
	return data
end

function Loader:LoadAllModules()
	for i = 1, #JOURNAL_MODULE_LIST do
		Loader:LoadModule(JOURNAL_MODULE_LIST[i].addonName)
	end
end

function Loader.IsMapsModuleAviable()
	return false
end
