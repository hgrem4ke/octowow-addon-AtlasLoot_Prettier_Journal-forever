-- AtlasLoot Prettier Journal - Constants
local addonName, Prettier = ...

local getMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or _G.GetAddOnMetadata
Prettier.Title = "AtlasLoot Prettier Journal"
Prettier.Version = (getMeta and getMeta(addonName, "Version")) or "1.1.12-octowow.1"
Prettier.DataStatusDate = "27.12.2026"
Prettier.EnableDungeonTracker = true
Prettier.Tag = "|cff00ccffAtlasLoot|r|cffffd100Prettier Journal|r"

-- Debug flag
Prettier.Debug = false

function Prettier:Log(...)
    if self.Debug then
        print(self.Tag, ...)
    end
end
