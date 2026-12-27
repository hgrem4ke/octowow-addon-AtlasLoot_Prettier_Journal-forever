local addonname = "AtlasLootJournal_PvP"
local private = {}
_G.AtlasLootJournal.__PvPPrivate = private
local AtlasLoot = _G.AtlasLootJournal

private.MOUNTS_LINK = {
    [AtlasLoot.CLASSIC_VERSION_NUM]     = "PvPMounts",
    [AtlasLoot.BC_VERSION_NUM]          = "PvPMountsBCC",
    [AtlasLoot.WRATH_VERSION_NUM]       = "PvPMountsWrath",
}