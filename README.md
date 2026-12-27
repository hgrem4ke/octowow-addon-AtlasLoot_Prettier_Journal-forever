# AtlasLoot Prettier Journal - Édition OctoWoW

Adaptation d'AtlasLoot Prettier Journal 1.1.12 (bitekenny / patrickwahler) au serveur **OctoWoW**.
Les données viennent de la base du serveur : https://octowow.st/db/ (relevé du 27.12.2026).

**Ajouté :** 13 instances d'OctoWoW et leurs quêtes, joaillerie, survie et jardinage, recettes, consommables, ensembles, factions, JcJ, collections, zones, entraîneurs, marchands et ressources du serveur.
**Retiré :** ce qui n'existe que dans WoW: Forever de Blizzard.
**Où :** les données propres au serveur sont dans le dossier `Octo/`. Les objets concernés portent la marque `[Octo]` en jeu.
**Liens :** Maj + clic droit sur un objet copie l'adresse de sa fiche dans la base OctoWoW.

Tout ce qui suit est le README de l'addon d'origine, écrit pour WoW: Forever.

---

<div align="center">

# ⚔️ AtlasLoot Prettier Journal ⚔️
### *Complete All-in-One Standalone Loot, Quest, Map, Gear Search, Dungeon Tracker & Wishlist Journal for World of Warcraft: Forever*

[![WoW Forever](https://img.shields.io/badge/World%20of%20Warcraft-Forever%20(16001)-00ccff?style=for-the-badge&logo=battle.net&logoColor=ffd100&labelColor=1a0f08)](https://github.com/patrickwahler/WOW-Forever-AtlasLoot-Prettier-Standalone)
[![Version](https://img.shields.io/badge/Version-1.1.11-ffd100?style=for-the-badge&labelColor=1a0f08)](https://github.com/patrickwahler/WOW-Forever-AtlasLoot-Prettier-Standalone/releases)
[![Database Sync](https://img.shields.io/badge/Forever%20DB-19.12.2026-2ecc71?style=for-the-badge&labelColor=1a0f08)](https://github.com/patrickwahler/WOW-Forever-AtlasLoot-Prettier-Standalone/releases)
[![Architecture](https://img.shields.io/badge/100%25%20Standalone-Zero%20Dependencies-2ecc71?style=for-the-badge&labelColor=1a0f08)](#️-100-standalone-architecture)
[![Languages](https://img.shields.io/badge/Languages-12%20Locales-9b59b6?style=for-the-badge&labelColor=1a0f08)](#-12-language-localization)
[![UI Themes](https://img.shields.io/badge/UI%20Themes-Blizzard%20Shop%20%26%20Dark-c69b6d?style=for-the-badge&labelColor=1a0f08)](#-key-systems--features)

---

> **"Step into the Tavern of Treasures."**  
> **AtlasLoot Prettier Journal** unifies the complete *Warcraft Forever* & *Classic* database with a handcrafted **Blizzard Shop Tavern UI** (and customizable **Modern Dark Theme**), a **12-Module Start Page Dashboard**, interactive **Dungeon & World Maps**, a **367-Quest Browser**, a **3D Character Paperdoll Gear Search**, a **Live Dungeon & Open-World Farm Tracker**, a **Warcraft Forever Profession Specializations Guide**, **Profession Cooldowns & Transmutes**, **3D Boss Model & Animation Previews**, **Boss Kill Counters**, and a **Multi-Character Wishlist** — all inside a **single, 100% self-contained addon** with zero external dependencies.

</div>

---

## 🏛️ 100% Standalone Architecture

No external `AtlasLootClassic` or `ForeverDungeonJournal` installation required! Everything runs completely self-contained from a single directory (`AtlasLoot_Prettier_Journal`) in its own conflict-free namespace (`AtlasLootJournal`):

- **In-Combat Safe Virtual Module Loader (`Loader.lua`):** All database modules are embedded directly and load instantaneously — even in combat without triggering `C_AddOns.LoadAddOn` taint or lockouts.
- **Native Warcraft Forever Event Tracking:** Uses native client events (`UNIT_DIED`, `PARTY_KILL`, `BOSS_KILL`, `ENCOUNTER_END`) instead of restricted combat log events — **zero Blizzard "Action Blocked" popups**.
- **Bundled Maps, Patches & Portraits (`Media/`):** Ships with custom *Warcraft Forever* dungeon maps, pre-patched Classic dungeon maps (`Media/Maps/`), parchment skull-cover patches (`Media/MapPatches/`), and pre-rendered circular boss portraits (`Media/Portraits/`).
- **Side-by-Side Compatible:** Uses dedicated SavedVariables (`AtlasLoot_Prettier_StandaloneDB` & `AtlasLootJournalDB`) so it never collides with other addons.

---

## 🧭 Start Page Dashboard & All 12 Integrated Modules

Click the **Home** button in the toolbar (or enable *"Show on open"*) to open the full-width **Start Page Dashboard** with all 12 modules in a 4×3 artwork card grid, character summary, live Wishlist & Quest Log counters, and Back-button navigation. Inside a dungeon, opening the journal jumps straight to your current instance.

1. **Dungeons & Raids:** Complete Classic & *Warcraft Forever* dungeon, raid, and world boss loot tables across 43 instances (including all 9 Forever dungeons and *Onyxia's Lair*), with drop rates, smart class armor/weapon filtering, a **3-Column Mega-Menu with live search**, Forever emerald badges, and automatic **Boss Kill Counters**.
2. **Quests Browser:** Dedicated browser for all **367** Dungeon, Forever Dungeon, Raid & World Boss quests across 43 instances — 5 category tabs (*All, Dungeons, Forever, Raids, In Log*), faction & completion filters, live search, expandable prerequisite quest chains, interactive reward item cards, World Map pins, and language-aware **Wowhead Forever** copy-link dialogs.
3. **Gear Search (3D Character Paperdoll):** Authentic Classic Character Paperdoll UI with a rotatable/zoomable **3D DressUpModel** and **19 clickable equipment slots**. Searches the entire standalone database with *My Level Range vs. All Levels*, *Usable by My Class*, subtype, multi-select Source & Quality filters, live search, and iLvl/ReqLvl/Quality/Name sorting.
4. **Leveling Zones:** Leveling guide for Eastern Kingdoms, Kalimdor (including *Warcraft Forever* zones like *Isle of Zephras, Riverlands, Shen'dralas,* and *Hyjal*), Dungeons, Raids, and Battlegrounds with World Map waypoints and 1-click jumps to dungeon loot.
5. **Crafting:** Complete Classic & *Warcraft Forever* professions database with **58 localized Forever Crafting Sets**, a dedicated **Cooldowns & Transmutes** overview (`[CD]` badges, Salt Shaker / Refined Deeprock Salt, Transmutes, Mooncloth, SnowMaster 9000), a full **Warcraft Forever Profession Specializations Guide** (Pros, Cons, recommended classes, Forever 300 & Commerce Authority highlights), localized **Recipe Sources** in all crafting tooltips, and **Right-Click World Map pins**.
6. **Factions:** All Classic & *Warcraft Forever* reputation vendors and rewards, including the 4 **Steamwheedle Cartel** city vendors (*Booty Bay, Everlook, Gadgetzan, Ratchet* — 26 Forever rewards) plus 16 additional factions (*Barkskin Burrow, Guardians of Hyjal, Nightclaw Druids, Kirin Tor, Earthen Ring, Powderfuse, The Watchers, Bolder'ok Clan, High Order, Windshapers, Shen'dralar, Darkmoon Faire, Ravenholdt,* etc.).
7. **PvP:** Classic Battlegrounds, Honor Rank sets, the **Darkspear Islands 15v15 Battleground**, and the **Forever PvP Hub** with **59 Forever PvP Class & Spec Sets**, Armor, 44 Weapons, and Mounts.
8. **Collections:** Tier Sets (Classic T1–T3 + Forever T1), Dungeon Sets (D1, D2, Forever Dungeons), **Forever Sets** (Spec-Sets, Crafting Sets, World/Reputation Sets), *Tarnished Undermine Reals*, Mounts, Companions, Tabards, and World Event rewards.
9. **Commerce Authority:** Dedicated *Azeroth Commerce Authority* (Alliance) & *Durotar Supply and Logistics* (Horde) database covering Reputation, Supply Crates, Writs, Merchant's Favor Recipes, and Trade Hub NPC coordinates.
10. **Resources & Materials:** Gathering & materials guide for Mining, Herbalism, Skinning, Fishing, and Crafting Materials with automatic player profession skill detection across all 12 locales.
11. **Trainers & Services:** Searchable directory of Gathering, Crafting, Class, Weapon, Riding, Portal, Pet, Demon, Barber, and Transmog trainers with rank color coding, faction filters, World Map pins, and a dedicated **Specializations** tab.
12. **Vendors:** Complete *Warcraft Forever* vendor directory for crafting reagents, cooking & fishing supplies, class reagents, ammo, tools, and emblems with dual item/location search and World Map navigation.

---

## ✨ Key Systems & Features

### 🏪 1. Blizzard Shop Tavern & Modern Dark Themes
- Switch live in Options between the ornate **Blizzard Shop Tavern Theme** and the sleek **Modern Dark Theme** with a **Custom Accent Color Picker**.
- **Smooth Window Scaling:** Drag the bottom-right resize grip to scale the main window (**60% – 150%**) or Tracker (**60% – 160%**), or **Right-Click** the grip to reset to **100%**.
- **Built-In Interactive Changelog:** Version selector overlay with clickable item cards and 1-click navigation to newly added drops.

### 🌍 2. Interactive Dungeon Maps & World Map Detail View (`[M]`)
- **In-Journal `[Map]` Tab:** Full support for all Classic dungeons (including multi-floor instances) and all 9 custom **Warcraft Forever Dungeons** (*Hall of Thanes, Ruins of Lordaeron, Excavation Site: Wetlands, City of Dalaran, The Drowned City, Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold,* and *Shaper's Terrace*). Zoom (`Mouse Wheel`), pan (`Left-Drag`), switch floors or view the **Instance Entrance** map, and click circular boss portrait pins.
- **Custom World Map Dungeon Detail View:** Opening the World Map (`M`) inside a dungeon launches an interactive Dungeon Detail View with **Bosses**, **Loot**, and **Quests** tabs and instant switching back to the World Map or Main Journal.

### ⏱️ 3. Live Dungeon Run Tracker HUD & Open-World Farm Tracker
- **Automatic Dungeon HUD:** Tracks Run Timer, Boss Face Portraits (wing-scoped for multi-wing instances), Raw Gold, Loot Vendor Value, XP & XP/hr, Kills/Deaths, Instance Quests, and a filterable Looted Items feed.
- **Open-World Farm Sessions & Run History:** Track Open-World farm sessions (persists across `/reload`) and inspect past runs in the Dungeon Statistics window.

### ⭐ 4. Multi-Character Wishlist, Ownership Scanner & 3D Boss Models
- **Slide-Out Wishlist Panel:** Click `[★ Wishlist]` in the header (or **Right-Click** the Minimap / Addon Compartment icon) with 1-click jump to source and automatic bag & equipment ownership checkmarks (`✓`).
- **3D Boss Model Viewer (`[Model]` Tab):** Center-body zoom, mouse-drag rotation and panning, plus a 2-row animation preview bar (*Stand, Walk, Run, Attack, Cast, Roar, Laugh, Dance, Die, Reset*).

---

## 🌐 12-Language Localization

Full localization across all 12 official World of Warcraft client locales:
`enUS` / `enGB` • `deDE` • `frFR` • `esES` / `esMX` • `ptBR` • `ruRU` • `itIT` • `koKR` • `zhCN` • `zhTW`

---

## 🎮 Controls & Shortcuts

| Target | Action | Function |
| :--- | :--- | :--- |
| **Minimap / Addon Compartment** | `Left-Click` | Toggle main window |
| **Minimap / Addon Compartment** | `Right-Click` | Toggle Wishlist side panel |
| **Minimap / Addon Compartment** | `Shift + Left-Click` | Open Options & Theme dialog |
| **Loot / Reward / Gear Search Item** | `Left-Click` | Open linked Token / Set / Recipe or jump to source |
| **Loot / Reward / Gear Search Item** | `Right-Click` | Add/remove Wishlist (or Wishlist context menu) |
| **Loot / Reward / Gear Search Item** | `Shift + Left-Click` | Insert item link into active chat |
| **Loot / Reward / Gear Search Item** | `Ctrl + Left-Click` | Preview item in Dressing Room / 3D Paperdoll |
| **Loot Item** | `Shift + Right-Click` | Open Wowhead Forever Link Copy Dialog (`Ctrl+C`) |
| **Crafting Recipe Card / Spec Row** | `Right-Click` | Open World Map with pulsing pin at source location |
| **Boss List Entry** | `Alt + Left / Right-Click` | Increment (`+1`) / Decrement (`-1`) Boss Kill Counter |
| **Tracker Boss Portrait** | `Left-Click` / `Right-Click` | Open boss loot / manually toggle defeated status |
| **Dungeon Map** | `Wheel` / `Left-Drag` / `Right-Click` | Zoom around cursor / pan / reset zoom |
| **3D Model Frame** | `Wheel` / `Left-Drag` / `Right-Drag` | Center-body zoom / rotate / pan camera |
| **Bottom-Right Resize Grip (`◢`)** | `Left-Drag` / `Right-Click` | Scale window (60%–150% / Tracker 60%–160%) / reset to 100% |

---

## 💬 Slash Commands

| Command | Description |
| :--- | :--- |
| `/alj` or `/atlasjournal` | Toggle the **AtlasLoot Prettier Journal** main window |
| `/alj options` | Open the Options & Theme menu |
| `/alj tracker` | Toggle the Live Dungeon & Farm Tracker HUD |
| `/alj mmb` | Toggle the Minimap button on/off |
| `/alj reset` | Reset window positions, scale, and Minimap button position |
| `/alj slash` | Print all available slash commands in chat |
| `/aljprettier` or `/atlasjournalprettier` | Force an immediate refresh of the active UI skin |

---

## 🚀 Installation

1. Install via the **CurseForge App**, or download the latest **`AtlasLoot_Prettier_Journal-v1.1.11.zip`** from the [Releases](https://github.com/patrickwahler/WOW-Forever-AtlasLoot-Prettier-Standalone/releases) page.
2. Extract the `AtlasLoot_Prettier_Journal` folder into your **World of Warcraft Forever** `AddOns` directory:
   ```text
   World of Warcraft\_forever_\Interface\AddOns\AtlasLoot_Prettier_Journal
   ```
3. Launch the game or run `/reload` — no other AtlasLoot or Dungeon Journal addons are required!

---

## 📂 Project Structure

```text
AtlasLoot_Prettier_Journal/
├── AtlasLoot_Prettier_Journal.toc      # All-in-One TOC (Interface 16001, v1.1.11, SavedVariables & Compartment)
├── embeds.xml                          # Embedded libraries (LibStub, Ace3, LibDBIcon, LibDataBroker)
├── Init.lua / Loader.lua               # Bootstrap & in-combat-safe virtual module loader
├── MiniMapButton.lua                   # Minimap icon & LibDataBroker integration
├── Media/                              # Design tokens, Maps, MapPatches, Portraits & Shop/Dark UI assets
├── Data/                               # ItemSet, Profession, Recipe, Token, VendorPrice, Droprate, etc.
├── Core/                               # Constants, Locales, QuestData, SpecializationData, Trainer/Vendor/ResourceData, Wishlist, ChangelogData
├── Skin/                               # MainFrame, HomePage, DropDowns, Lists, ItemButtons, MapFrame, QuestFrame, QuestBrowser, GearSearch, DungeonTracker, WorldMapDungeon, LevelZones, Resources, Trainers, Vendors, BiS, Controls, InfoDialog, ChangelogDialog
└── Modules/                            # Embedded databases (DungeonsAndRaids, Crafting, Factions, PvP, Collections, CommerceAuthority, Data, Options)
```

---

<div align="center">

**Crafted with ❤️ for the Warcraft Forever Community**  
*Standalone Architecture, UI Themes, Start Page, Interactive Maps, Quests Browser, Gear Search, Live Dungeon & Farm Tracker, Specializations Guide & Wishlist by **bitekenny / Patrick Wahler***  
*Built in homage to the legendary **Atlas** & **AtlasLoot** lineage*

</div>
