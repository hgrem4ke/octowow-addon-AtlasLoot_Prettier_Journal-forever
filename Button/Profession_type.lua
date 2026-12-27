local AtlasLoot = _G.AtlasLootJournal
local Prof = AtlasLoot.Button:AddType("Profession", "prof")
local Item_ButtonType = AtlasLoot.Button:GetType("Item")
local ItemQuery = Item_ButtonType.Query
local AL = AtlasLoot.Locales
local GetAlTooltip = AtlasLoot.Tooltip.GetTooltip
local Profession = AtlasLoot.Data.Profession

local ProfClickHandler = nil

local PROF_COLOR = "|cffffff00"
local WHITE_TEXT = "|cffffffff%s|r"
local ITEM_COLORS = {}

AtlasLoot.ClickHandler:Add(
	"Profession",
	{
		ChatLink = { "LeftButton", "Shift" },
		ShowExtraItems = { "LeftButton", "None" },
		DressUp = { "LeftButton", "Ctrl" },
		WoWHeadLink = { "RightButton", "Shift" },
		types = {
			ChatLink = true,
			ShowExtraItems = true,
			DressUp = true,
			WoWHeadLink = true,
		},
	},
	{
		{ "ChatLink",       AL["Chat Link"],         AL["Add profession link into chat"] },
		{ "DressUp",        AL["Dress up"],          AL["Shows the item in the Dressing room"] },
		{ "ShowExtraItems", AL["Show extra items"],  AL["Shows extra items (tokens,mats)"] },
		{ "WoWHeadLink",    AL["Show WowHead link"], AL["Shows a copyable link for WoWHead"] },
	}
)

function Prof.OnSet(button, second)
	if not ProfClickHandler then
		ProfClickHandler = AtlasLoot.ClickHandler:GetHandler("Profession")

		-- create item colors
		for i = 0, 7 do
			local _, _, _, itemQuality = C_Item.GetItemQualityColor(i)
			ITEM_COLORS[i] = itemQuality
		end
	end
	if not button then return end
	if second and button.__atlaslootinfo.secType then
		button.secButton.Profession = button.__atlaslootinfo.secType[2]
		button.secButton.SpellID = button.__atlaslootinfo.secType[2]
		Prof.Refresh(button.secButton)
	else
		button.Profession = button.__atlaslootinfo.type[2]
		button.SpellID = button.__atlaslootinfo.type[2]
		Prof.Refresh(button)
	end
end

local function SetCooldownHighlight(button, enabled)
	if not button or button.type == "secButton" then return end
	if enabled then
		if not button.__cdBg then
			local bg = button:CreateTexture(nil, "BACKGROUND")
			bg:SetPoint("TOPLEFT", button, "TOPLEFT", -2, 1)
			bg:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 2, -1)
			bg:SetColorTexture(1.0, 0.68, 0.18, 0.08)
			button.__cdBg = bg
		end
		if not button.__cdAccent then
			local bar = button:CreateTexture(nil, "ARTWORK")
			bar:SetPoint("TOPLEFT", button, "TOPLEFT", -2, 1)
			bar:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", -2, -1)
			bar:SetWidth(2)
			bar:SetColorTexture(1.0, 0.72, 0.22, 0.85)
			button.__cdAccent = bar
		end
		button.__cdBg:Show()
		button.__cdAccent:Show()
	else
		if button.__cdBg then button.__cdBg:Hide() end
		if button.__cdAccent then button.__cdAccent:Hide() end
	end
end

function Prof.OnClear(button)
	ItemQuery:Remove(button)
	ItemQuery:Remove(button.secButton)
	button.Profession = nil
	button.SpellID = nil
	button.ItemID = nil
	button.filterItemID = nil
	button.secButton.Profession = nil
	button.secButton.SpellID = nil
	button.secButton.ItemID = nil
	button.secButton.filterItemID = nil
	SetCooldownHighlight(button, false)

	if button.ExtraFrameShown then
		AtlasLoot.Button:ExtraItemFrame_ClearFrame()
		button.ExtraFrameShown = false
	end
end

function Prof.OnEnter(button)
	local tooltip = GetAlTooltip()
	tooltip:ClearLines()
	tooltip:SetOwner(button, "ANCHOR_RIGHT", -(button:GetWidth() * 0.5), 5)
	tooltip:SetSpellByID(button.SpellID)
	-- OctoWoW : si le client ne connaît pas le sort, on montre l'objet fabriqué ou au moins son nom
	if tooltip.NumLines and tooltip:NumLines() == 0 and AtlasLoot.Octo then
		if button.ItemID then
			tooltip:SetItemByID(button.ItemID)
		end
		if tooltip:NumLines() == 0 then
			local octoName = AtlasLoot.Octo.GetSpell(button.SpellID)
			if octoName then tooltip:AddLine(octoName, 1, 1, 1) end
		end
	end
	local cdInfo = Profession.GetCooldownInfo and Profession.GetCooldownInfo(button.SpellID)
	if cdInfo then
		local labels = Profession.GetCooldownLabels()
		tooltip:AddLine(" ")
		tooltip:AddLine(labels.HEADER, 1, 0.82, 0)
		if cdInfo.cooldown then
			tooltip:AddDoubleLine(labels.COOLDOWN, cdInfo.cooldown, 0.8, 0.8, 0.8, 1, 0.7, 0.28)
		end
		if cdInfo.requirement then
			tooltip:AddLine("|cffcccccc" .. labels.REQUIREMENT .. "|r " .. cdInfo.requirement, 1, 1, 1, true)
		end
		if cdInfo.note then
			tooltip:AddLine(cdInfo.note, 0.65, 0.88, 1, true)
		end
	end
	if AtlasLoot.db.showIDsInTT then
		tooltip:AddDoubleLine("SpellID:", format(WHITE_TEXT, button.SpellID))
	end
	local Prettier = _G.AtlasLoot_Prettier_Standalone
	if Prettier and Prettier.SpecializationData and Prettier.SpecializationData.AppendRecipeSourceToTooltip then
		Prettier.SpecializationData:AppendRecipeSourceToTooltip(tooltip, button.SpellID)
	end
	tooltip:Show()
end

function Prof.OnLeave(button)
	GetAlTooltip():Hide()
end

function Prof.OnMouseAction(button, mouseButton)
	if not mouseButton then return end
	mouseButton = ProfClickHandler:Get(mouseButton)
	if mouseButton == "ChatLink" then
		if button.SpellID then
			AtlasLoot.Button:AddChatLink(Profession.GetChatLink(button.SpellID))
		elseif button.ItemID and button.type ~= "secButton" then
			local itemInfo, itemLink = C_Item.GetItemInfo(button.ItemID)
			AtlasLoot.Button:AddChatLink(itemLink)
		end
	elseif mouseButton == "WoWHeadLink" then
		AtlasLoot.Button:OpenWoWHeadLink(button, "spell", button.SpellID)
	elseif mouseButton == "DressUp" then
		if button.ItemID then
			local itemInfo, itemLink = C_Item.GetItemInfo(button.ItemID)
			if itemLink then
				DressUpItemLink(itemLink)
			end
		end
	elseif mouseButton == "ShowExtraItems" then
		if Profession.IsProfessionSpell(button.SpellID) then
			button.ExtraFrameShown = true
			AtlasLoot.Button:ExtraItemFrame_GetFrame(button, Profession.GetDataForExtraFrame(button.SpellID))
		end
	end
end

-- TODO: Add Query?
function Prof.Refresh(button)
	local spellName, spellTexture
	if C_Spell and C_Spell.GetSpellInfo then
		local temp = C_Spell.GetSpellInfo(button.SpellID)
		if temp then
			spellName, spellTexture = temp.name, temp.iconID
		elseif C_Spell.RequestLoadSpellData then
			C_Spell.RequestLoadSpellData(button.SpellID)
		end
	end
	if not spellName and _G.GetSpellInfo then
		spellName, _, spellTexture = _G.GetSpellInfo(button.SpellID)
	end
	local Octo = AtlasLoot.Octo
	if not spellName and Octo then
		spellName, spellTexture = Octo.GetSpell(button.SpellID)
	end

	if Profession.IsProfessionSpell(button.SpellID) then
		local _, itemName, itemQuality, itemTexture, itemCount
		button.ItemID = Profession.GetCreatedItemID(button.SpellID)
		button.filterItemID = button.ItemID
		if button.ItemID then
			itemName, _, itemQuality, _, _, _, _, _, _, itemTexture = C_Item.GetItemInfo(button.ItemID)
			if not itemName then
				ItemQuery:Add(button)
				-- OctoWoW : affichage immédiat, complété à la réponse du serveur
				if Octo then itemName, itemQuality, itemTexture = Octo.GetItem(button.ItemID) end
				if not itemName then return false end
			end
			itemCount = Profession.GetNumCreatedItems(button.SpellID)
		end
		itemQuality = itemQuality or 0

		button.overlay:Show()
		-- enchanting border
		if not button.ItemID or button.type == "secButton" then
			itemQuality = "gold"
		end
		button.overlay:SetQualityBorder(itemQuality)

		if button.type == "secButton" then
			itemTexture = nil
			itemCount = nil
		else
			local displayName = spellName or itemName or UNKNOWN
			button.RawName = displayName
			if itemName then
				button.name:SetText("|c"..ITEM_COLORS[itemQuality or 0]..displayName)
			else
				button.name:SetText(PROF_COLOR..displayName)
			end
			local extraText = Profession.GetSpellDescriptionWithRank(button.SpellID, true) or ""
			local cdInfo = Profession.GetCooldownInfo and Profession.GetCooldownInfo(button.SpellID)
			if cdInfo and cdInfo.badge then
				extraText = "|cffffb347[" .. cdInfo.badge .. "]|r  " .. extraText
			end
			if Octo and Octo.IsCustomSpell(button.SpellID) then
				extraText = Octo.BADGE.." "..extraText
			end
			button.extra:SetText(extraText)
			SetCooldownHighlight(button, cdInfo and cdInfo.cooldown ~= nil)
		end
		if itemCount and itemCount > 1 then
			button.count:SetText(itemCount)
			button.count:Show()
		end
		if AtlasLoot.db.ContentPhase.enableOnCrafting then
			local phaseT, active = Profession.GetPhaseTextureForSpellID(button.SpellID)
			if phaseT and not active then
				button.phaseIndicator:SetTexture(phaseT)
				button.phaseIndicator:Show()
			end
		end

		--Profession.GetPhaseTextureForSpellID(spellID)
		button.icon:SetTexture(itemTexture or Profession.GetIcon(button.SpellID) or spellTexture or "Interface\\Icons\\INV_Misc_QuestionMark")
	end
end

--[[
function Prof.GetStringContent(str)
	return {str_match(str, "(%w+):(%d+)")}
end
]] --
