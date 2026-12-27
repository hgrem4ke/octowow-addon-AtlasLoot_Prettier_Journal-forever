local ALName, ALPrivate = ...
local AL = {}
_G.AtlasLootJournal.Locales = AL

--lua
local _G = _G
local rawset = _G.rawset
local type = _G.type
local format = string.format

-- Store all locales in memory so language can be switched at runtime without restarting
local allLocales = {
	["enUS"] = {
		["Notes-CommerceAuthority"] = "Azeroth Commerce Authority (A) / Durotar Supply and Logistics (H): All 315 profession recipes, reputation rewards, Waylaid Crates & Craftsman's Writs",
		["ACA_OverviewTooltip"] = "All quartermaster rewards for the Azeroth Commerce Authority (Alliance: Redridge Mountains - Three Corners) and Durotar Supply and Logistics (Horde: The Barrens - West of Crossroads): Reins of the Pack Kodo mount, Tabards, Minimule pet, Advertising License & Profession Certifications.",
		["ACA_CratesAndWritsTooltip"] = "All Waylaid Crates (raw materials & crafted goods) for farming Merchant's Favor, plus all Craftsman's Writs and Uncertified Scribe tools for raising reputation from Neutral to Exalted.",
		["ACA_CampInfoTooltip"] = "All vendor locations and coordinates at the trade hub camp (Alliance: Redridge Mountains 10.5, 72.4 | Horde: The Barrens 49.8, 29.5).",
		["ACA_SystemGuideTooltip"] = "Quick Guide: Waylaid Crates reward Merchant's Favor (currency). Craftsman's Writs (and Forged Delivery Receipts at Friendly) reward Reputation.",
	},
}
local localeProxies = {}
local reverseKeyMap = {}
_G.AtlasLootJournal.AllLocales = allLocales
_G.AtlasLootJournal.ReverseKeyMap = reverseKeyMap

local function GetActiveLocale()
	local loc = ALPrivate.ACCOUNT_LOCALE or (_G.GetLocale and _G.GetLocale()) or "enUS"
	if loc == "enGB" then loc = "enUS" end
	if loc == "esMX" then loc = "esES" end
	return loc
end
_G.AtlasLootJournal.GetActiveLocale = GetActiveLocale

function _G.AtlasLootJournal.GetLocales(locale)
	if not locale then return AL end
	if not allLocales[locale] then
		allLocales[locale] = {}
		localeProxies[locale] = setmetatable({}, {
			__index = function(self, key)
				return allLocales[locale][key] or key
			end,
			__newindex = function(self, key, value)
				local actualVal = (value == true) and key or value
				rawset(allLocales[locale], key, actualVal)
				if type(actualVal) == "string" and type(key) == "string" and actualVal ~= key then
					reverseKeyMap[actualVal] = key
					if key == "Tier %s Sets" then
						for _, t in ipairs({ "1", "2", "2.5", "3" }) do
							local fmtVal = format(actualVal, t)
							local fmtKey = format(key, t)
							reverseKeyMap[fmtVal] = fmtKey
							rawset(allLocales[locale], fmtKey, fmtVal)
						end
					end
				end
			end,
		})
	end
	return localeProxies[locale]
end

local function TranslateSingleKey(str, locTab, enTab)
	local engKey = reverseKeyMap[str] or str
	if locTab and locTab[engKey] then
		return locTab[engKey], true
	end
	if enTab and enTab[engKey] then
		return enTab[engKey], true
	end
	if reverseKeyMap[str] then
		return engKey, true
	end
	return str, false
end

function _G.AtlasLootJournal.TranslateText(str)
	if type(str) ~= "string" or str == "" then return str end
	local loc = GetActiveLocale()
	local locTab = allLocales[loc]
	local enTab = allLocales["enUS"]

	local direct, matched = TranslateSingleKey(str, locTab, enTab)
	if matched then
		return direct
	end

	-- 1. Handle NPC / Role tags in angle brackets: "Tamelyn Aldridge <Supply Officer> (10.7, 71.3)"
	if str:find("<[^>]+>") then
		local replaced = str:gsub("<([^>]+)>", function(inner)
			return "<".._G.AtlasLootJournal.TranslateText(inner)..">"
		end)
		if replaced ~= str then
			return replaced
		end
	end

	-- 2. Handle trailing parenthesized currency/info suffix: "Title (30 - 90 Merchant's Favor)"
	local basePart, parenPart = str:match("^(.-)%s*(%b())$")
	if basePart and basePart ~= "" and parenPart then
		local trBase = _G.AtlasLootJournal.TranslateText(basePart)
		local innerParen = parenPart:sub(2, -2)
		local numPrefix, currName = innerParen:match("^([%d%s%-]+)%s+(.+)$")
		local trParen = parenPart
		if numPrefix and currName then
			trParen = "("..numPrefix.." ".._G.AtlasLootJournal.TranslateText(currName)..")"
		else
			local trInner, innerMatched = TranslateSingleKey(innerParen, locTab, enTab)
			if innerMatched then
				trParen = "("..trInner..")"
			end
		end
		if trBase ~= basePart or trParen ~= parenPart then
			return trBase.." "..trParen
		end
	end

	-- 3. Handle composite separators: ": ", " - ", " & "
	for _, sep in ipairs({ ": ", " - ", " & " }) do
		local sStart, sEnd = str:find(sep, 1, true)
		if sStart then
			local left = str:sub(1, sStart - 1)
			local right = str:sub(sEnd + 1)
			if left ~= "" and right ~= "" then
				local trLeft = _G.AtlasLootJournal.TranslateText(left)
				local trRight = _G.AtlasLootJournal.TranslateText(right)
				if trLeft ~= left or trRight ~= right then
					return trLeft..sep..trRight
				end
			end
		end
	end

	return direct
end

setmetatable(AL, {
	__index = function(self, key)
		local loc = GetActiveLocale()
		local locTab = allLocales[loc]
		if locTab and locTab[key] then
			return locTab[key]
		end
		local enTab = allLocales["enUS"]
		if enTab and enTab[key] then
			return enTab[key]
		end
		return key
	end,
	__newindex = function(self, key, value)
		local loc = ALPrivate.ACCOUNT_LOCALE or "enUS"
		local proxy = _G.AtlasLootJournal.GetLocales(loc)
		proxy[key] = value
	end,
})
