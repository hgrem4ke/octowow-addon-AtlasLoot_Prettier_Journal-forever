-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
local _G = getfenv(0)
local type = type
local abs, sqrt = math.abs, math.sqrt

-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local AtlasLoot = _G.AtlasLootJournal
local LibStub = _G.LibStub
local MiniMapButton = {}
AtlasLoot.MiniMapButton = MiniMapButton
local SlashCommands = AtlasLoot.SlashCommands
local AL = AtlasLoot.Locales
local ALButton = LibStub("LibDBIcon-1.0")

local TT_H_1, TT_H_2 = "|cff00FF00"..AL["AtlasLoot"].."|r", string.format("|cffFFFFFF%s|r", AtlasLoot.__addonversion)
local TT_ENTRY = "|cFFCFCFCF%s:|r %s" --|cffFFFFFF%s|r"


-- LDB
if not LibStub:GetLibrary("LibDataBroker-1.1", true) then return end

--Make an LDB object
local LDB_NAME = "AtlasLootPrettierJournal"
local MiniMapLDB = LibStub:GetLibrary("LibDataBroker-1.1"):NewDataObject(LDB_NAME, {
	type = "launcher",
	text = "|cffffd100AtlasLoot|r |cff00ccffPrettier Journal|r",
	icon = "Interface\\AddOns\\AtlasLoot_Prettier_Journal\\Media\\MinimapIcon.tga",
	OnTooltipShow = function(tooltip)
		tooltip:AddDoubleLine("|cffffd100AtlasLoot|r |cff00ccffPrettier Journal|r", TT_H_2);
		tooltip:AddLine(format(TT_ENTRY, AL["Left Click"], AL["Open AtlasLoot"]))
		if AtlasLoot.db.enableAutoSelect then
			tooltip:AddLine(format(TT_ENTRY, AL["Middle Click"], AL["Open AtlasLoot without auto select"]))
		end
		tooltip:AddLine(format(TT_ENTRY, AL["Shift + Left Click"], AL["Open Options"]))
		local Prettier = _G.AtlasLootPrettierJournal
		local wishLabel = (Prettier and Prettier.L and Prettier.L.Wishlist) or AL["Open Favourites"]
		tooltip:AddLine(format(TT_ENTRY, AL["Right Click"], wishLabel))
	end,
	OnClick = function(self, button)
		if button == "RightButton" then
			local Prettier = _G.AtlasLootPrettierJournal
			if Prettier and Prettier.Wishlist and Prettier.Wishlist.ToggleSidePanel then
				if AtlasLoot.GUI and AtlasLoot.GUI.frame and not AtlasLoot.GUI.frame:IsShown() then
					SlashCommands:Run("")
				end
				Prettier.Wishlist:ToggleSidePanel()
			else
				AtlasLoot.Addons:GetAddon("Favourites").GUI:Toggle()
			end
		elseif button == "MiddleButton" and AtlasLoot.db.enableAutoSelect then
			AtlasLoot.db.enableAutoSelect = false
			SlashCommands:Run("")
			AtlasLoot.db.enableAutoSelect = true
		else
			if IsShiftKeyDown() then
				local Prettier = _G.AtlasLootPrettierJournal
				if Prettier and Prettier.ToggleOptionsDialog then
					Prettier.ToggleOptionsDialog()
				else
					SlashCommands:Run("options")
				end
			else
				SlashCommands:Run("")
			end
		end
	end,
})

local function CenterMinimapButton()
	local btn = (ALButton and ALButton.GetMinimapButton and ALButton:GetMinimapButton(LDB_NAME)) or _G["LibDBIcon10_" .. LDB_NAME]
	if not btn then return end
	btn:SetSize(31, 31)

	-- Ensure the MiniMap-TrackingBorder ring (53x53 at TOPLEFT 0,0) and inner icon/background share the exact geometric center (18, -16.6)
	local borderTex = btn.border
	local bgTex = btn.background
	if not borderTex or not bgTex then
		local regions = { btn:GetRegions() }
		for i = 1, #regions do
			local reg = regions[i]
			if reg and reg.GetObjectType and reg:GetObjectType() == "Texture" then
				local layer = reg.GetDrawLayer and reg:GetDrawLayer()
				if layer == "OVERLAY" and not borderTex then
					borderTex = reg
				elseif layer == "BACKGROUND" and not bgTex then
					bgTex = reg
				end
			end
		end
	end

	if borderTex then
		borderTex:ClearAllPoints()
		borderTex:SetPoint("TOPLEFT", btn, "TOPLEFT", 0, 0)
		borderTex:SetSize(53, 53)
	end
	if bgTex then
		bgTex:ClearAllPoints()
		bgTex:SetPoint("CENTER", btn, "TOPLEFT", 17, -17.6)
		bgTex:SetSize(22, 22)
	end
	if btn.icon then
		btn.icon:ClearAllPoints()
		btn.icon:SetPoint("CENTER", btn, "TOPLEFT", 17, -17.6)
		btn.icon:SetSize(20, 20)
	end

	if not btn.__prettierCenterHooked then
		btn.__prettierCenterHooked = true
		btn:HookScript("OnShow", CenterMinimapButton)
	end
end

function MiniMapButton.Init()
	SlashCommands:Add("mmb", MiniMapButton.Toggle, AL["/al mmb - Toggle MiniMapButton"])
	SlashCommands:AddResetFunction(MiniMapButton.ResetFrames, "frames", "mmb")

	if AtlasLoot.db and AtlasLoot.db.minimap then
		if AtlasLoot.db.minimap.shown == nil then
			AtlasLoot.db.minimap.shown = true
		end
		AtlasLoot.db.minimap.hide = not AtlasLoot.db.minimap.shown
	end
	if MiniMapLDB then
		ALButton:Register(LDB_NAME, MiniMapLDB, AtlasLoot.db.minimap)
		CenterMinimapButton()
		if AtlasLoot.db and AtlasLoot.db.minimap and not AtlasLoot.db.minimap.hide then
			ALButton:Show(LDB_NAME)
		end
	end
end

AtlasLoot:AddInitFunc(MiniMapButton.Init)

function MiniMapButton.ResetFrames()
	AtlasLoot.db.minimap.minimapPos = 218
	ALButton:Refresh(LDB_NAME, AtlasLoot.db.minimap)
	CenterMinimapButton()
end

function MiniMapButton.Toggle()
	AtlasLoot.db.minimap.shown = not AtlasLoot.db.minimap.shown
	AtlasLoot.db.minimap.hide = not AtlasLoot.db.minimap.hide
	if not AtlasLoot.db.minimap.hide then
		ALButton:Show(LDB_NAME)
		CenterMinimapButton()
	else
		ALButton:Hide(LDB_NAME)
	end
end

function MiniMapButton.Options_Toggle()
	if AtlasLoot.db.minimap.shown then
		ALButton:Show(LDB_NAME)
		AtlasLoot.db.minimap.hide = nil
		CenterMinimapButton()
	else
		ALButton:Hide(LDB_NAME)
		AtlasLoot.db.minimap.hide = true
	end
end

function MiniMapButton.Lock_Toggle()
	if AtlasLoot.db.minimap.locked then
		ALButton:Lock(LDB_NAME);
	else
		ALButton:Unlock(LDB_NAME);
	end
end
