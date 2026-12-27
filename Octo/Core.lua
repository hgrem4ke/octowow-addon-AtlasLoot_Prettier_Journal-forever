-- ----------------------------------------------------------------------------
-- AtlasLoot Prettier Journal - Édition OctoWoW
-- Données propres au serveur, relevées sur https://octowow.st/db/
--
-- Le client ne connaît pas toujours les objets et les sorts ajoutés par le serveur
-- (métiers Joaillerie et Survie, nouveaux donjons, etc.). Ce module fournit un nom,
-- une qualité et une icône de secours, et sait d'où vient chaque recette.
-- ----------------------------------------------------------------------------
local _G = _G
local AtlasLoot = _G.AtlasLootJournal
if not AtlasLoot then return end

local type, tonumber, pairs, ipairs = type, tonumber, pairs, ipairs
local format, strmatch = string.format, string.match

local Octo = AtlasLoot.Octo or {}
AtlasLoot.Octo = Octo

Octo.DB_URL = "https://octowow.st/db/"
Octo.BADGE = "|cff2fd6c3[Octo]|r"
Octo.ICON_PATH = "Interface\\Icons\\"

local ITEMS, SPELLS = {}, {}

-- [id] = "qualité|icône|nom" (icône vide : icône propre au serveur, à demander au client)
-- Équipements : "qualité:classe.sous-classe.emplacement.niveau.niveau requis|icône|nom"
function Octo:AddItems(list)
	for id, info in pairs(list) do ITEMS[id] = info end
end

-- [id] = "icône|nom"
function Octo:AddSpells(list)
	for id, info in pairs(list) do SPELLS[id] = info end
end

function Octo.IsCustomItem(itemID)
	return (itemID and ITEMS[itemID]) and true or false
end

function Octo.IsCustomSpell(spellID)
	return (spellID and SPELLS[spellID]) and true or false
end

-- nom, qualité, icône
function Octo.GetItem(itemID)
	local info = itemID and ITEMS[itemID]
	if not info then return end
	local quality, icon, name = strmatch(info, "^(%d+)[^|]*|([^|]*)|(.+)$")
	if not name then return end
	return name, tonumber(quality), (icon ~= "" and Octo.ICON_PATH..icon) or nil
end

local EQUIP_LOC = {
	"INVTYPE_HEAD", "INVTYPE_NECK", "INVTYPE_SHOULDER", "INVTYPE_BODY", "INVTYPE_CHEST", "INVTYPE_WAIST", "INVTYPE_LEGS",
	"INVTYPE_FEET", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_FINGER", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_SHIELD",
	"INVTYPE_RANGED", "INVTYPE_CLOAK", "INVTYPE_2HWEAPON", "INVTYPE_BAG", "INVTYPE_TABARD", "INVTYPE_ROBE",
	"INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_HOLDABLE", "INVTYPE_AMMO", "INVTYPE_THROWN",
	"INVTYPE_RANGEDRIGHT", "INVTYPE_QUIVER", "INVTYPE_RELIC",
}

-- Noms anglais des sous-types, que l'addon sait traduire
local SUB_TYPE = {
	[2] = {
		[0] = "One-Handed Axes", [1] = "Two-Handed Axes", [2] = "Bows", [3] = "Guns", [4] = "One-Handed Maces", [5] = "Two-Handed Maces",
		[6] = "Polearms", [7] = "One-Handed Swords", [8] = "Two-Handed Swords", [10] = "Staves", [13] = "Fist Weapons", [15] = "Daggers",
		[16] = "Thrown", [18] = "Crossbows", [19] = "Wands", [20] = "Fishing Pole",
	},
	[4] = { [0] = "Miscellaneous", [1] = "Cloth", [2] = "Leather", [3] = "Mail", [4] = "Plate", [6] = "Shields", [7] = "Libram", [8] = "Idol", [9] = "Totem" },
}

-- Même ordre que GetItemInfoInstant, suivi du niveau d'objet et du niveau requis.
-- Sert à classer un équipement du serveur que le client ne connaît pas encore.
function Octo.GetItemInstant(itemID)
	local info = itemID and ITEMS[itemID]
	if not info then return end
	local class, sub, slot, level, req, icon = strmatch(info, "^%d+:(%d+)%.(%d+)%.(%d+)%.(%d+)%.(%d+)|([^|]*)|")
	if not class then return end
	class, sub = tonumber(class), tonumber(sub)
	return itemID, class == 2 and "Weapon" or "Armor", (SUB_TYPE[class] and SUB_TYPE[class][sub]) or "Miscellaneous", EQUIP_LOC[tonumber(slot)], (icon ~= "" and Octo.ICON_PATH..icon) or nil, class, sub, tonumber(level), tonumber(req)
end

-- nom, icône
function Octo.GetSpell(spellID)
	local info = spellID and SPELLS[spellID]
	if not info then return end
	local icon, name = strmatch(info, "^([^|]*)|(.+)$")
	if not name then return end
	return name, (icon ~= "" and Octo.ICON_PATH..icon) or nil
end

-- Identifiant de carte d'une zone d'après son nom. Celui des zones propres au serveur n'est pas
-- connu à l'avance : on parcourt une seule fois les cartes déclarées par le client.
local MAP_IDS, mapsScanned = {}, false
local function ScanMaps()
	mapsScanned = true
	local C_Map = _G.C_Map
	if not C_Map or not C_Map.GetMapChildrenInfo then return end
	for _, root in ipairs({ 1414, 1415, 947 }) do
		local ok, children = pcall(C_Map.GetMapChildrenInfo, root, nil, true)
		if ok and type(children) == "table" then
			for _, info in ipairs(children) do
				if info.name and info.mapID and not MAP_IDS[info.name] then
					MAP_IDS[info.name] = info.mapID
				end
			end
		end
	end
end

function Octo.FindMapID(zoneName)
	if type(zoneName) ~= "string" or zoneName == "" then return end
	if not mapsScanned then ScanMaps() end
	return MAP_IDS[zoneName]
end

-- Lien vers la fiche de la base de données du serveur
function Octo.GetLink(kind, id)
	if not kind or not id then return end
	return format("%s?%s=%s", Octo.DB_URL, kind, tostring(id))
end
