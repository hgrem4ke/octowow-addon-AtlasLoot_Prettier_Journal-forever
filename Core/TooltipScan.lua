local _G = _G
local AtlasLoot = _G.AtlasLootJournal
local TooltipScan = {}
AtlasLoot.TooltipScan = TooltipScan

-- lua
local match, find = string.match, string.find

-- WoW
local GetSpellLink = GetSpellLink

local cache = {}
setmetatable(cache, { __mode = "kv" })

local AtlasLootJournalScanTooltip = CreateFrame("GAMETOOLTIP", "AtlasLootJournalScanTooltip", nil, "GameTooltipTemplate")
AtlasLootJournalScanTooltip:SetOwner(UIParent, "ANCHOR_NONE")

function TooltipScan.GetTradeskillLink(tradeskillID)
	if not tradeskillID then return end
	if cache[tradeskillID] then
		return cache[tradeskillID][1], cache[tradeskillID][2]
	end
	local TradeskillLink = nil
	local TradeskillName = nil
	AtlasLootJournalScanTooltip:SetOwner(UIParent, "ANCHOR_NONE")
	AtlasLootJournalScanTooltip:ClearLines()
	AtlasLootJournalScanTooltip:SetHyperlink("enchant:"..tradeskillID)
	AtlasLootJournalScanTooltip:Show()
	local text = _G["AtlasLootJournalScanTooltipTextLeft1"]:GetText()
	if text and find(text, ":") then
		TradeskillLink = "|cffffd000|Henchant:"..tradeskillID.."|h["..text.."]|h|r"
		TradeskillName = match(text, "(%w+):")
	else
		TradeskillLink = GetSpellLink(tradeskillID)
	end
	AtlasLootJournalScanTooltip:Hide()
	cache[tradeskillID] = { TradeskillLink, TradeskillName }
	return TradeskillLink, TradeskillName
end

-------------------------------

local AtlasLootJournalQueryTooltip = CreateFrame("GAMETOOLTIP", "AtlasLootJournalQueryTooltip", nil, "GameTooltipTemplate")
AtlasLootJournalQueryTooltip:SetOwner(UIParent, "ANCHOR_TOP")

local queryList = {}
local queryCacheMT = { __mode = "kv" }
local queryCache = { "quest" }
for i = 1, #queryCache do
	queryCache[queryCache[i]] = setmetatable({}, queryCacheMT)
end

local function SetNextQuery()
	if AtlasLootJournalQueryTooltip.curQuery then return end
	local nextQuery = next(queryList)
	if nextQuery then
		queryList[nextQuery] = nil
		nextQuery[1](nextQuery[2], nextQuery[3], nextQuery[4], nextQuery)
	end
end

local function OnTooltipSetQuest(self)
	queryCache.quest[self.questID] = queryCache.quest[self.questID] or _G["AtlasLootJournalQueryTooltipTextLeft1"]:GetText()
	self.onGetFunc(queryCache.quest[self.questID], self.arg1, self.curQuery)
	self.onGetFunc = nil
	self.questID = nil
	self.arg1 = nil
	self.curQuery = nil
	--self:SetScript("OnTooltipSetQuest", nil)
	self:Hide()
	-- give the query a little bit time and it works perfect for more than 1 query :)
	C_Timer.After(0.05, SetNextQuery)
end
--this triggered "bad argument #2 to '?' (Usage: self:SetScript(scriptTypeName [, script]))", comment this shit out
--AtlasLootJournalQueryTooltip:SetScript("OnTooltipSetQuest", OnTooltipSetQuest)

-- /dump AtlasLoot.TooltipScan.GetQuestName(5090, print)
function TooltipScan.GetQuestName(questID, onGetFunc, arg1, preSetQuery)
	if not questID then return end
	if queryCache.quest[questID] then
		onGetFunc(queryCache.quest[questID], arg1)
		--AtlasLootJournalQueryTooltip:SetScript("OnTooltipSetQuest", nil)
		AtlasLootJournalQueryTooltip.onGetFunc = nil
		AtlasLootJournalQueryTooltip.questID = nil
		AtlasLootJournalQueryTooltip.arg1 = nil
		AtlasLootJournalQueryTooltip.curQuery = nil
		AtlasLootJournalQueryTooltip:Hide()
		SetNextQuery()
		return
	end
	preSetQuery = preSetQuery or { TooltipScan.GetQuestName, questID, onGetFunc, arg1 }
	if AtlasLootJournalQueryTooltip.onGetFunc then
		queryList[preSetQuery] = true
		return preSetQuery
	end
	--AtlasLootJournalQueryTooltip:SetOwner(UIParent, "ANCHOR_NONE")
	AtlasLootJournalQueryTooltip:SetOwner(UIParent, "ANCHOR_NONE")
	AtlasLootJournalQueryTooltip:ClearLines()
	AtlasLootJournalQueryTooltip.onGetFunc = onGetFunc
	AtlasLootJournalQueryTooltip.questID = questID
	AtlasLootJournalQueryTooltip.arg1 = arg1
	AtlasLootJournalQueryTooltip.curQuery = preSetQuery
	--AtlasLootJournalQueryTooltip:SetScript("OnTooltipSetQuest", OnTooltipSetQuest)
	AtlasLootJournalQueryTooltip:Show()
	AtlasLootJournalQueryTooltip:SetHyperlink("quest:"..questID)
	return preSetQuery
end

function TooltipScan.Remove(listEntry)
	if AtlasLootJournalQueryTooltip.curQuery and AtlasLootJournalQueryTooltip.curQuery == listEntry then
		AtlasLootJournalQueryTooltip.onGetFunc = nil
		AtlasLootJournalQueryTooltip.questID = nil
		AtlasLootJournalQueryTooltip.arg1 = nil
		AtlasLootJournalQueryTooltip.curQuery = nil
		--AtlasLootJournalQueryTooltip:SetScript("OnTooltipSetQuest", nil)
		AtlasLootJournalQueryTooltip:Hide()
		SetNextQuery()
	else
		queryList[listEntry] = nil
	end
end

function TooltipScan.Clear()
	wipe(queryList)
end
