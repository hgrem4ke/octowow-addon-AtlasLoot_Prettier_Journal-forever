-- AtlasLoot Prettier Journal - Media & Design Tokens (Matching Professions Window)
local addonName, Prettier = ...
_G.AtlasLootPrettierJournal = Prettier

Prettier.Media = {
    -- Fonts
    FONT_DEFAULT = _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF",

    -- Textures
    BLANK = "Interface\\Buttons\\WHITE8X8",
    TOOLTIP_BORDER = "Interface\\Tooltips\\UI-Tooltip-Border",
    PORTRAIT_MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask",
    FOREVER_LOGO = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ShopCornerIcon.tga",
    SHOP_BACKGROUND = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ShopBackground.tga",
    SHOP_CORNER_ICON = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ShopCornerIcon.tga",
    SHOP_CLOSE_ICON = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ShopCloseButton.tga",
    MINIMAP_ICON = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MinimapIcon.tga",
    ARROW_LEFT = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ArrowLeft.tga",
    ARROW_RIGHT = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\ArrowRight.tga",

    -- Color Palettes (Authentic Blizzard Shop Window Style)
    Colors = {
        Background = { 0.08, 0.05, 0.03, 0.96 },       -- Warm Dark Espresso Outer Frame
        Surface = { 0.06, 0.04, 0.03, 0.72 },          -- Translucent Inner Box Background (lets Shop art shine through)
        SurfaceDark = { 0.05, 0.04, 0.03, 0.76 },      -- Translucent Canvas
        Element = { 0.11, 0.08, 0.06, 0.90 },          -- Dropdowns / Inputs
        ElementHover = { 0.22, 0.17, 0.11, 0.96 },     -- Button Hover
        ElementActive = { 0.28, 0.22, 0.12, 0.96 },    -- Active / Checked
        
        -- Authentic Blizzard Shop Bronze/Gold Frame Edges
        Border = { 0.46, 0.36, 0.22, 0.88 },           -- Authentic Shop Bronze/Gold Edge
        BorderLight = { 0.62, 0.50, 0.32, 0.95 },      -- Lighter Shop Bronze/Gold Accent
        
        -- Typography (Authentic Blizzard Warm Gold)
        AccentGold = { 1.00, 0.85, 0.15, 1.00 },       -- Warm Blizzard Gold (card.ProfessionName)
        TextTag = { 0.85, 0.72, 0.35, 1.00 },          -- Muted Category Gold (tag)
        TextPrimary = { 1.00, 1.00, 1.00, 1.00 },
        TextNormal = { 1.00, 1.00, 1.00, 1.00 },
        TextSecondary = { 0.70, 0.70, 0.70, 1.00 },    -- Secondary / Subtext (missingText)
        TextMuted = { 0.52, 0.50, 0.46, 1.00 },
        TextGold = { 1.00, 0.85, 0.15, 1.00 },

        -- Item Quality Colors fallback
        Quality = {
            [0] = { 0.62, 0.62, 0.62 }, -- Poor (Grey)
            [1] = { 1.00, 1.00, 1.00 }, -- Common (White)
            [2] = { 0.12, 1.00, 0.00 }, -- Uncommon (Green)
            [3] = { 0.00, 0.44, 0.87 }, -- Rare (Blue)
            [4] = { 0.64, 0.21, 0.93 }, -- Epic (Purple)
            [5] = { 1.00, 0.50, 0.00 }, -- Legendary (Orange)
            [6] = { 0.90, 0.80, 0.50 }, -- Artifact (Gold)
            [7] = { 0.00, 0.80, 1.00 }, -- Heirloom (Light Blue)
        }
    },

    -- Backdrop Presets (Shared static tables to avoid heap allocations in UI hooks)
    Backdrops = {
        Inset = {
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 14,
            edgeSize = 14,
            insets = { left = 3, right = 3, top = 3, bottom = 3 }
        },
        Popup = {
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 12,
            edgeSize = 12,
            insets = { left = 3, right = 3, top = 3, bottom = 3 }
        },
        Button = {
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 10,
            edgeSize = 10,
            insets = { left = 2, right = 2, top = 2, bottom = 2 }
        },
        Small = {
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 8,
            edgeSize = 8,
            insets = { left = 2, right = 2, top = 2, bottom = 2 }
        },
        Row = {
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 8,
            edgeSize = 8,
            insets = { left = 1, right = 1, top = 1, bottom = 1 }
        }
    }
}

-- =========================================================================
-- Multi-Theme Engine: "shop" (Blizzard Shop / Tavern) vs. "dark" (Translucent Black Flat UI)
-- =========================================================================
local THEME_DEFINITIONS = {
    ["shop"] = {
        Colors = {
            Background    = { 0.08, 0.05, 0.03, 0.96 },
            Surface       = { 0.06, 0.04, 0.03, 0.72 },
            SurfaceDark   = { 0.05, 0.04, 0.03, 0.76 },
            Element       = { 0.11, 0.08, 0.06, 0.90 },
            ElementHover  = { 0.22, 0.17, 0.11, 0.96 },
            ElementActive = { 0.28, 0.22, 0.12, 0.96 },
            Border        = { 0.46, 0.36, 0.22, 0.88 },
            BorderLight   = { 0.62, 0.50, 0.32, 0.95 },
            AccentGold    = { 1.00, 0.85, 0.15, 1.00 },
            TextTag       = { 0.85, 0.72, 0.35, 1.00 },
            TextGold      = { 1.00, 0.85, 0.15, 1.00 },
        },
        Backdrops = {
            Inset  = { edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tileSize = 14, edgeSize = 14, inset = 3 },
            Popup  = { edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tileSize = 12, edgeSize = 12, inset = 3 },
            Button = { edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tileSize = 10, edgeSize = 10, inset = 2 },
            Small  = { edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tileSize = 8,  edgeSize = 8,  inset = 2 },
            Row    = { edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tileSize = 8,  edgeSize = 8,  inset = 1 },
        }
    },
    ["dark"] = {
        Colors = {
            Background    = { 0.03, 0.04, 0.05, 0.86 }, -- Deep Translucent Matte Black
            Surface       = { 0.04, 0.05, 0.06, 0.76 }, -- Translucent Dark Slate-Black Inner Box
            SurfaceDark   = { 0.03, 0.04, 0.05, 0.84 }, -- Translucent Dark Canvas
            Element       = { 0.07, 0.09, 0.11, 0.88 }, -- Flat Dark Buttons / Dropdowns
            ElementHover  = { 0.11, 0.16, 0.19, 0.95 }, -- Subtle Dark Teal-Slate Hover
            ElementActive = { 0.08, 0.23, 0.19, 0.95 }, -- Ellesmere Mint-Dark Active Fill
            Border        = { 0.14, 0.18, 0.21, 0.92 }, -- Crisp 1px Dark Slate Border
            BorderLight   = { 0.18, 0.82, 0.64, 0.95 }, -- Mint/Emerald Highlight Border
            AccentGold    = { 0.22, 0.88, 0.68, 1.00 }, -- Ellesmere Mint/Emerald Typography & Active Accent
            TextTag       = { 0.20, 0.80, 0.62, 1.00 },
            TextGold      = { 0.22, 0.88, 0.68, 1.00 },
        },
        Backdrops = {
            Inset  = { edgeFile = "Interface\\Buttons\\WHITE8X8", tileSize = 8, edgeSize = 1, inset = 1 },
            Popup  = { edgeFile = "Interface\\Buttons\\WHITE8X8", tileSize = 8, edgeSize = 1, inset = 1 },
            Button = { edgeFile = "Interface\\Buttons\\WHITE8X8", tileSize = 8, edgeSize = 1, inset = 1 },
            Small  = { edgeFile = "Interface\\Buttons\\WHITE8X8", tileSize = 8, edgeSize = 1, inset = 1 },
            Row    = { edgeFile = "Interface\\Buttons\\WHITE8X8", tileSize = 8, edgeSize = 1, inset = 1 },
        }
    }
}

function Prettier:GetUITheme()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if db and (db.uiTheme == "dark" or db.uiTheme == "shop") then
        return db.uiTheme
    end
    return "shop"
end

function Prettier:GetDefaultDarkAccentColor()
    return 0.22, 0.88, 0.68
end

function Prettier:GetDarkAccentColor()
    local db = _G.AtlasLoot_Prettier_StandaloneDB
    if db and type(db.darkAccentColor) == "table" then
        local r = tonumber(db.darkAccentColor[1] or db.darkAccentColor.r)
        local g = tonumber(db.darkAccentColor[2] or db.darkAccentColor.g)
        local b = tonumber(db.darkAccentColor[3] or db.darkAccentColor.b)
        if r and g and b then
            return math.max(0, math.min(1, r)), math.max(0, math.min(1, g)), math.max(0, math.min(1, b))
        end
    end
    return self:GetDefaultDarkAccentColor()
end

function Prettier:GetAccentHex()
    local c = self.Media and self.Media.Colors and self.Media.Colors.AccentGold
    if c then
        local r = math.max(0, math.min(255, math.floor((c[1] or 1) * 255 + 0.5)))
        local g = math.max(0, math.min(255, math.floor((c[2] or 0.85) * 255 + 0.5)))
        local b = math.max(0, math.min(255, math.floor((c[3] or 0.15) * 255 + 0.5)))
        return string.format("|cff%02x%02x%02x", r, g, b)
    end
    return "|cffffd100"
end

function Prettier:ApplyThemeTokens(themeKey)
    themeKey = (themeKey == "dark") and "dark" or "shop"
    local def = THEME_DEFINITIONS[themeKey]
    if not def then return end

    -- 1. Mutate Color tables in-place so all upvalue references stay live
    local cols = self.Media.Colors
    for k, src in pairs(def.Colors) do
        if cols[k] then
            cols[k][1] = src[1]
            cols[k][2] = src[2]
            cols[k][3] = src[3]
            cols[k][4] = src[4]
        end
    end

    -- 1b. In "dark" theme, apply user-selected custom text & active button accent color
    -- while keeping all translucent black background/surface/border tokens unchanged
    if themeKey == "dark" then
        local r, g, b = self:GetDarkAccentColor()
        cols.AccentGold[1], cols.AccentGold[2], cols.AccentGold[3], cols.AccentGold[4] = r, g, b, 1.00
        cols.TextGold[1],   cols.TextGold[2],   cols.TextGold[3],   cols.TextGold[4]   = r, g, b, 1.00
        cols.TextTag[1],    cols.TextTag[2],    cols.TextTag[3],    cols.TextTag[4]    = math.min(1, r * 0.90), math.min(1, g * 0.90), math.min(1, b * 0.90), 1.00
        cols.BorderLight[1], cols.BorderLight[2], cols.BorderLight[3], cols.BorderLight[4] = math.min(1, r * 0.92), math.min(1, g * 0.92), math.min(1, b * 0.92), 0.95
        cols.ElementActive[1] = math.min(1, 0.03 + r * 0.23)
        cols.ElementActive[2] = math.min(1, 0.04 + g * 0.23)
        cols.ElementActive[3] = math.min(1, 0.05 + b * 0.23)
        cols.ElementActive[4] = 0.95
        cols.ElementHover[1]  = math.min(1, 0.05 + r * 0.14)
        cols.ElementHover[2]  = math.min(1, 0.06 + g * 0.14)
        cols.ElementHover[3]  = math.min(1, 0.08 + b * 0.14)
        cols.ElementHover[4]  = 0.95
    end

    -- 2. Mutate Backdrop tables in-place so all references stay live
    local bds = self.Media.Backdrops
    for bKey, bSrc in pairs(def.Backdrops) do
        local target = bds[bKey]
        if target then
            target.edgeFile = bSrc.edgeFile
            target.tileSize = bSrc.tileSize
            target.edgeSize = bSrc.edgeSize
            target.insets.left   = bSrc.inset
            target.insets.right  = bSrc.inset
            target.insets.top    = bSrc.inset
            target.insets.bottom = bSrc.inset
        end
    end
end

