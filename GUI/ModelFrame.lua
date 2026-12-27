local AtlasLoot = _G.AtlasLootJournal
local GUI = AtlasLoot.GUI
local ModelFrame = {}
AtlasLoot.GUI.ModelFrame = ModelFrame
local AL = AtlasLoot.Locales

-- lua
local next = next

if not HasAlternateForm then
	function HasAlternateForm()
		return false
	end
end

-- //\\
local MAX_CREATURES_PER_ENCOUNTER = 9
local BUTTON_COUNT = 0

ModelFrame.SelectedCreature = nil
local Creatures = {}

local cache = {}
local buttons = {}
ModelFrame.buttons = buttons

local function GetButtonFromCache()
	local frame = next(cache)
	if frame then
		cache[frame] = nil
	end
	return frame
end

local function ClearButtonList()
	for i = 1, #buttons do
		local button = buttons[i]
		cache[button] = true
		button.info = nil
		button:Hide()
		buttons[i] = nil
	end
end

local DEFAULT_PAN_Z = 0.28
local DEFAULT_CAM_SCALE = 1.38

function ModelFrame.ApplyCamera(frame)
	frame = frame or ModelFrame.frame
	if not frame then return end
	local zoomLevel = frame.__zoomLevel or 0
	local camScale = math.max(0.35, math.min(3.5, DEFAULT_CAM_SCALE * (0.88 ^ zoomLevel)))
	local zoomX = zoomLevel * 0.16
	if frame.SetPortraitZoom then
		frame:SetPortraitZoom(0)
	end
	if frame.SetCamDistanceScale then
		frame:SetCamDistanceScale(camScale)
	end
	frame:SetPosition(zoomX, frame.__panY or 0, frame.__panZ or DEFAULT_PAN_Z)
	if frame.SetFacing then
		frame:SetFacing(frame.__facing or 0)
	end
end

function ModelFrame.PlayAnimation(frame, animKey, animID)
	frame = frame or ModelFrame.frame
	if not frame then return end
	frame.__activeAnimKey = animKey or "stand"
	frame.__activeAnimID = animID or 0
	if frame.SetAnimation then
		frame:SetAnimation(frame.__activeAnimID)
	end
	if frame.__UpdateAnimBarState then
		frame:__UpdateAnimBarState()
	end
end

function ModelFrame.ResetCamera(frame)
	frame = frame or ModelFrame.frame
	if not frame then return end
	frame.__zoomLevel = 0
	frame.__panY = 0
	frame.__panZ = DEFAULT_PAN_Z
	frame.__facing = 0
	ModelFrame.ApplyCamera(frame)
	ModelFrame.PlayAnimation(frame, "stand", 0)
end

function ModelFrame.ButtonOnClick(self)
	if ModelFrame.SelectedCreature then
		ModelFrame.SelectedCreature:Enable()
	end

	if self.displayInfo and self.displayInfo > 0 then
		ModelFrame.frame:SetDisplayInfo(self.displayInfo)
	elseif ModelFrame.npcID and ModelFrame.frame.SetCreature then
		local cNpc = type(ModelFrame.npcID) == "table" and (ModelFrame.npcID[self.creatureIndex] or ModelFrame.npcID[1]) or ModelFrame.npcID
		if cNpc then
			pcall(ModelFrame.frame.SetCreature, ModelFrame.frame, cNpc)
		end
	end
	ModelFrame.ResetCamera(ModelFrame.frame)
	if C_Timer and C_Timer.After then
		C_Timer.After(0, function()
			if ModelFrame.frame and ModelFrame.frame:IsShown() then
				ModelFrame.ApplyCamera(ModelFrame.frame)
			end
		end)
	end

	self:Disable()
	ModelFrame.SelectedCreature = self
	if ModelFrame.frame and ModelFrame.frame.__UpdateBossLevelDisplay then
		ModelFrame.frame:__UpdateBossLevelDisplay()
	end
end

function ModelFrame:AddButton(name, desc, displayInfo)
	local button = GetButtonFromCache()
	if not button then
		BUTTON_COUNT = BUTTON_COUNT + 1
		local frameName = "AtlasLootJournal-GUI-ModelFrame-Button"..BUTTON_COUNT

		button = CreateFrame("Button", frameName, ModelFrame.frame, "AtlasLootJournalCreatureButtonTemplate")
	end
	button:Show()
	buttons[#buttons + 1] = button
	button.creatureIndex = #buttons
	button.displayInfo = displayInfo
	button.name = name
	button.description = desc
	if ModelFrame.customIcon and #buttons == 1 then
		button.creature:SetTexture(ModelFrame.customIcon)
		button.creature:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	elseif displayInfo and displayInfo > 0 then
		button.creature:SetTexCoord(0, 1, 0, 1)
		SetPortraitTextureFromCreatureDisplayID(button.creature, displayInfo)
	end

	if #buttons == 1 then
		button:SetPoint("TOPLEFT", ModelFrame.frame, "TOPLEFT", 4, -34)
		ModelFrame.ButtonOnClick(button)
	else
		button:SetPoint("TOPLEFT", buttons[#buttons - 1], "BOTTOMLEFT", 0, -4)
	end

	return button
end

function ModelFrame:Create()
	if self.frame then return end
	local frameName = "AtlasLootJournal_GUI-ModelFrame"

	self.frame = CreateFrame("PlayerModel", frameName, GUI.frame, "ModelWithControlsTemplate")
	local frame = self.frame
	frame:ClearAllPoints()
	frame:SetParent(GUI.frame)
	frame:SetPoint("TOPLEFT", GUI.frame.contentFrame.itemBG)
	frame:SetWidth(560)
	frame:SetHeight(450)
	frame.minZoom = 0.0
	frame.maxZoom = 0.0
	frame.Refresh = ModelFrame.Refresh
	frame.Clear = ModelFrame.Clear
	frame.buttons = buttons
	frame:Hide()

	if frame.controlFrame then
		frame.controlFrame:Hide()
		frame.controlFrame:SetScript("OnShow", function(cf) cf:Hide() end)
	end

	frame.__zoomLevel = 0
	frame.__panY = 0
	frame.__panZ = DEFAULT_PAN_Z
	frame.__facing = 0
	frame.__activeAnimKey = "stand"
	frame.__activeAnimID = 0

	-- Override Blizzard's Portrait-Zoom mouse wheel with Center-Body Zoom
	frame:EnableMouseWheel(true)
	frame:SetScript("OnMouseWheel", function(f, delta)
		local step = (delta and delta > 0) and 1 or -1
		f.__zoomLevel = math.max(-6, math.min(12, (f.__zoomLevel or 0) + step))
		ModelFrame.ApplyCamera(f)
	end)

	-- Override Mouse Drag: Left-Click = Rotate, Right-Click = Pan (Center/Vertical/Horizontal)
	frame:EnableMouse(true)
	frame:SetScript("OnMouseDown", function(f, btn)
		local cx, cy = GetCursorPosition()
		f.__dragLastX = cx
		f.__dragLastY = cy
		if btn == "LeftButton" then
			f.__isRotating = true
		elseif btn == "RightButton" then
			f.__isPanning = true
		end
	end)
	frame:SetScript("OnMouseUp", function(f, btn)
		if btn == "LeftButton" then
			f.__isRotating = false
		elseif btn == "RightButton" then
			f.__isPanning = false
		else
			f.__isRotating = false
			f.__isPanning = false
		end
	end)
	frame:SetScript("OnHide", function(f)
		f.__isRotating = false
		f.__isPanning = false
	end)
	frame:SetScript("OnUpdate", function(f)
		if not f.__isRotating and not f.__isPanning then return end
		local cx, cy = GetCursorPosition()
		local scale = f:GetEffectiveScale() or 1
		local dx = (cx - (f.__dragLastX or cx)) / scale
		local dy = (cy - (f.__dragLastY or cy)) / scale
		f.__dragLastX = cx
		f.__dragLastY = cy

		if f.__isRotating then
			f.__facing = ((f.__facing or 0) + dx * 0.012) % (math.pi * 2)
			if f.SetFacing then
				f:SetFacing(f.__facing)
			end
		elseif f.__isPanning then
			f.__panY = math.max(-1.5, math.min(1.5, (f.__panY or 0) + dx * 0.0035))
			f.__panZ = math.max(-1.2, math.min(1.5, (f.__panZ or DEFAULT_PAN_Z) + dy * 0.0035))
			ModelFrame.ApplyCamera(f)
		end
	end)

	frame:SetScript("OnModelLoaded", function(f)
		ModelFrame.ApplyCamera(f)
		if f.__activeAnimID and f.__activeAnimID ~= 0 and f.SetAnimation then
			f:SetAnimation(f.__activeAnimID)
		end
	end)

	frame:SetScript("OnAnimFinished", function(f)
		if f.__activeAnimKey == "die" then
			if f.HasAnimation and f:HasAnimation(6) then
				f:SetAnimation(6)
			end
		elseif f.__activeAnimID and f.SetAnimation then
			f:SetAnimation(f.__activeAnimID)
		end
	end)

	ModelFrame.ApplyCamera(frame)
end

function ModelFrame:Show()
	if not ModelFrame.frame then ModelFrame:Create() end
	if not ModelFrame.frame:IsShown() or GUI.frame.contentFrame.shownFrame ~= ModelFrame.frame then
		GUI:HideContentFrame()
		ModelFrame.frame:Show()
		GUI.frame.contentFrame.shownFrame = ModelFrame.frame
	end
	if self.DisplayIDs then
		self:SetDisplayID(self.DisplayIDs)
	else
		return GUI.ItemFrame:Show()
	end
end

function ModelFrame:Refresh()
	if not ModelFrame.frame then ModelFrame:Create() end
	ModelFrame:Show()
end

--[[
	table = {
		{displayID, "name", "info"},
	}
]] --
function ModelFrame:SetDisplayID(displayID)
	if not self.frame then ModelFrame:Create() end
	ClearButtonList()
	ModelFrame.frame:ClearModel()
	wipe(Creatures)
	ModelFrame.SelectedCreature = nil
	if not displayID then
		ModelFrame.frame:Hide()
		return
	end
	for k, v in ipairs(displayID) do
		local cName = v[2]
		if type(cName) == "string" and AtlasLoot.TranslateText then
			cName = AtlasLoot.TranslateText(cName) or cName
		end
		ModelFrame:AddButton(cName, v[3], v[1])
	end
end

function ModelFrame.Clear()
	ClearButtonList()
	ModelFrame.frame:Hide()
end
