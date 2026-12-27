-- ----------------------------------------------------------------------------
-- Textes de l'édition OctoWoW
-- Les noms des lieux, boss et objets propres au serveur restent en anglais, comme en jeu.
-- ----------------------------------------------------------------------------
local AtlasLoot = _G.AtlasLootJournal

-- Textes anglais dont la clé n'est pas affichable telle quelle
local EN = AtlasLoot.AllLocales and AtlasLoot.AllLocales["enUS"]
if EN then
	EN["Notes-ConsumablesGuide"] = "Flasks, elixirs, potions, food, oils, gems, belt buckles and survival items of OctoWoW, sorted by effect."
end

-- Les liens copiables mènent à la base de données du serveur (https://octowow.st/db/)
for locale, text in pairs({
	enUS = { "Show OctoWoW DB link", "Shows a copyable link to the OctoWoW database", "Enable OctoWoW DB links." },
	deDE = { "OctoWoW-DB-Link anzeigen", "Zeigt einen kopierbaren Link zur OctoWoW-Datenbank", "OctoWoW-DB-Links aktivieren." },
	frFR = { "Afficher le lien OctoWoW DB", "Affiche un lien copiable vers la base de données OctoWoW", "Activer les liens OctoWoW DB." },
	esES = { "Mostrar enlace de OctoWoW DB", "Muestra un enlace copiable a la base de datos de OctoWoW", "Activar los enlaces de OctoWoW DB." },
	itIT = { "Mostra il link OctoWoW DB", "Mostra un link copiabile al database di OctoWoW", "Attiva i link OctoWoW DB." },
	ptBR = { "Mostrar link do OctoWoW DB", "Mostra um link copiável para a base de dados do OctoWoW", "Ativar os links do OctoWoW DB." },
	ruRU = { "Показать ссылку OctoWoW DB", "Показывает ссылку на базу данных OctoWoW для копирования", "Включить ссылки OctoWoW DB." },
	koKR = { "OctoWoW DB 링크 표시", "OctoWoW 데이터베이스의 복사 가능한 링크를 표시합니다", "OctoWoW DB 링크 사용" },
	zhCN = { "显示 OctoWoW 数据库链接", "显示可复制的 OctoWoW 数据库链接", "启用 OctoWoW 数据库链接" },
	zhTW = { "顯示 OctoWoW 資料庫連結", "顯示可複製的 OctoWoW 資料庫連結", "啟用 OctoWoW 資料庫連結" },
	esMX = { "Mostrar enlace de OctoWoW DB", "Muestra un enlace copiable a la base de datos de OctoWoW", "Activar los enlaces de OctoWoW DB." },
}) do
	local t = locale == "enUS" and EN or (locale ~= "enUS" and AtlasLoot.GetLocales(locale))
	if t then
		t["Show WowHead link"] = text[1]
		t["Shows a copyable link for WoWHead"] = text[2]
		t["Enable WoWHead links."] = text[3]
	end
end

-- « Ouro » (temple d'Ahn'Qiraj) était pris pour le mot portugais « ouro » et affiché « or »
if AtlasLoot.ReverseKeyMap then AtlasLoot.ReverseKeyMap["Ouro"] = nil end

-- Textes français
local AL = AtlasLoot.GetLocales("frFR")
if not AL then return end

-- Catégories
AL["OctoWoW"] = "OctoWoW"
AL["OctoWoW Dungeons"] = "Donjons OctoWoW"
AL["OctoWoW Raids"] = "Raids OctoWoW"
AL["OctoWoW Rares"] = "Monstres rares OctoWoW"
AL["OctoWoW Rares (levels 10 - 49)"] = "Monstres rares OctoWoW (niveaux 10 à 49)"
AL["OctoWoW Rares (levels 50 - 63)"] = "Monstres rares OctoWoW (niveaux 50 à 63)"
AL["OctoWoW Trash"] = "Monstres communs (OctoWoW)"
AL["OctoWoW Recipes"] = "Recettes OctoWoW"
AL["OctoWoW Poisons"] = "Poisons OctoWoW"
AL["OctoWoW factions"] = "Factions OctoWoW"
AL["OctoWoW variants"] = "Variantes OctoWoW"
AL["Capitals"] = "Capitales"
AL["Rare elite"] = "Rare élite"
AL["Elite"] = "Élite"
AL["Rare"] = "Rare"
AL["Level %s"] = "Niveau %s"

-- Métiers
AL["Survival & Gardening"] = "Survie et jardinage"
AL["Survival"] = "Survie"
AL["Jewelcrafting"] = "Joaillerie"
AL["Goldsmithing"] = "Orfèvrerie"
AL["Gemology"] = "Gemmologie"
AL["Remedies & Rations"] = "Remèdes et rations"
AL["Camp & Gardening"] = "Campement et jardinage"
AL["Fishing Gear"] = "Matériel de pêche"
AL["Traps & Utilities"] = "Pièges et utilitaires"
AL["Tools & Lanterns"] = "Outils et lanternes"
AL["Materials"] = "Matériaux"
AL["Crafting Sets"] = "Ensembles fabriqués"

-- Provenance
AL["Trainer: %s"] = "Entraîneur : %s"
AL["Trainer (profession trainers)"] = "Entraîneurs du métier"
AL["Learned with the profession"] = "Appris avec le métier"
AL["Vendor: %s"] = "Vendeur : %s"
AL["Quest: %s"] = "Quête : %s"
AL["Drop: %s"] = "Butin : %s"
AL["World drop (%d creatures, up to %s%%)"] = "Butin mondial (%d créatures, jusqu'à %s %%)"
AL["Contained in: %s"] = "Contenu dans : %s"
AL["Object: %s"] = "Objet à fouiller : %s"
AL["Chests and objects (%d)"] = "Coffres et objets (%d)"
AL["Pickpocketing (%d creatures)"] = "Vol à la tire (%d créatures)"
AL["Reputation: %s - %s"] = "Réputation : %s - %s"
AL["Source not listed"] = "Provenance non répertoriée"
AL["Source not listed in the OctoWoW database"] = "Provenance absente de la base OctoWoW"
AL["Molten Core - exchange: Melus Ironeye (Blackrock Mountain)"] = "Cœur du Magma - échange : Melus Ironeye (mont Rochenoire)"
AL["Molten Core - exchange: Kazud Fireforged (Blackrock Mountain)"] = "Cœur du Magma - échange : Kazud Fireforged (mont Rochenoire)"
AL["Molten Core - exchange: Geldra Bronzewhiskers (Blackrock Mountain)"] = "Cœur du Magma - échange : Geldra Bronzewhiskers (mont Rochenoire)"
AL["Blackwing Lair / MC / Onyxia - exchange: Melus Ironeye (Blackrock Mountain)"] = "Repaire de l'Aile noire / MC / Onyxia - échange : Melus Ironeye (mont Rochenoire)"
AL["Blackwing Lair / MC / Onyxia - exchange: Kazud Fireforged (Blackrock Mountain)"] = "Repaire de l'Aile noire / MC / Onyxia - échange : Kazud Fireforged (mont Rochenoire)"
AL["Blackwing Lair / MC / Onyxia - exchange: Geldra Bronzewhiskers (Blackrock Mountain)"] = "Repaire de l'Aile noire / MC / Onyxia - échange : Geldra Bronzewhiskers (mont Rochenoire)"
AL["Karazhan Crypt / Blackrock Spire"] = "Karazhan Crypt / Pic Rochenoire"
AL["Molten Core / Blackrock Depths"] = "Cœur du Magma / Profondeurs de Rochenoire"

-- Rôles des variantes d'ensembles
AL["Affliction"] = "Affliction"
AL["Shadow"] = "Ombre"
AL["Holy damage"] = "Dégâts du Sacré"
AL["Arcane"] = "Arcanes"
AL["Balance"] = "Équilibre"
AL["Feral damage"] = "Farouche (dégâts)"
AL["Feral tank"] = "Farouche (tank)"
AL["Damage"] = "Dégâts"
AL["Caster"] = "Lanceur de sorts"
AL["Healing"] = "Soins"
AL["Enhancement"] = "Amélioration"
AL["Elemental"] = "Élémentaire"
AL["Retribution"] = "Vindicte"
AL["Tank"] = "Tank"

-- Guide des consommables
AL["Consumables Guide"] = "Consommables"
AL["Notes-ConsumablesGuide"] = "Flacons, élixirs, potions, nourriture, huiles, gemmes, boucles de ceinture et objets de survie d'OctoWoW, classés par effet."
AL["Flasks & special brews"] = "Flacons et breuvages"
AL["Elixirs: offence"] = "Élixirs offensifs"
AL["Elixirs: defence & scrolls"] = "Élixirs défensifs et parchemins"
AL["Flasks, elixirs & potions"] = "Flacons, élixirs et potions"
AL["Food & drinks"] = "Nourriture et boissons"
AL["Weapon oils & stones"] = "Huiles et pierres d'arme"
AL["Gems for rings & amulets"] = "Gemmes de bague et d'amulette"
AL["Buckles, kits & scopes"] = "Boucles, renforts et lunettes"
AL["Item enhancements"] = "Améliorations d'objets"
AL["Survival, fishing & bandages"] = "Survie, pêche et bandages"

-- JcJ
AL["Season gear"] = "Équipement de saison"
AL["Season sets"] = "Ensembles de saison"
AL["Season weapons"] = "Armes de saison"
AL["PvP accessories"] = "Accessoires JcJ"
AL["PvP season gear"] = "Équipement JcJ de saison"
AL["Blood Ring Arena"] = "Arène de l'Anneau de sang"

-- Collections
AL["Shop, events & unlisted"] = "Boutique, évènements et non répertorié"
AL["Toys & Services"] = "Jouets et services"
AL["Music boxes"] = "Boîtes à musique"
AL["Supply caches"] = "Caisses et coffrets"

-- Factions
AL["Syndicate"] = "Syndicat"
AL["Wildhammer Clan"] = "Clan Marteau-hardi"
AL["Earthen Ring"] = "Cercle terrestre"
AL["Gnomeregan Exiles"] = "Exilés de Gnomeregan"
AL["Draenei Exiles"] = "Exilés draeneï"
AL["Silvermoon Remnant"] = "Silvermoon Remnant (hauts elfes)"
AL["Revantusk Trolls"] = "Trolls vengebroches"
AL["Durotar Labor Union"] = "Durotar Labor Union (gobelins)"
AL["Wardens of Time"] = "Gardiens du temps"
AL["Steamwheedle Blood Ring"] = "Anneau de sang de Gentepression"
AL["Kul Tiras"] = "Kul Tiras"
AL["Theramore"] = "Theramore"
AL["Dalaran"] = "Dalaran"
AL["Sanv Tribe"] = "Tribu Sanv"
AL["Moro'gai Tribe"] = "Tribu Moro'gai"
AL["OctoWoW Sets"] = "Ensembles OctoWoW"
AL["Drops"] = "Butin"
AL["Quartermaster: %s"] = "Intendant : %s"
