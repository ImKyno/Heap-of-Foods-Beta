local _G                 = GLOBAL
local require            = _G.require
local STRINGS            = _G.STRINGS
local Ingredient         = _G.Ingredient
local CONSTRUCTION_PLANS = _G.CONSTRUCTION_PLANS
local TAB_ATLAS          = "images/tabimages/hof_tabimages_ia.xml"

for _, v in ipairs({ "hat_pipton", "hat_hofbirthday_pipton", "hat_hofbirthday_marcus", "kyno_deciduousforest_trader_marcus_build", "kyno_deciduousforest_shop_tudor", "kyno_meadowisland_mermcart_pipton", "merm_trader2_build" }) do
	table.insert(Assets, Asset("ANIM", "anim/"..v..".zip"))
end

table.insert(Assets, Asset("IMAGE", "images/tabimages/hof_tabimages_ia.tex"))
table.insert(Assets, Asset("ATLAS", TAB_ATLAS))

-- Sammy is replaced by Pipton.
local function PiptonPostInit(inst)
	if not _G.HofIsIslandWorld() then
		return
	end

	inst.MiniMapEntity:SetIcon("kyno_meadowisland_seller_pipton.tex")

	inst.AnimState:ClearOverrideBuild("kyno_meadowisland_trader_build")
	inst.AnimState:SetBuild("merm_trader2_build")

	if not _G.TheWorld.ismastersim then
		return inst
	end

	inst.hat              = "kyno_piptonhat"
	inst.birthdayhat      = "kyno_hofbirthday_piptonhat"
	inst.birthdayhatbuild = "hat_hofbirthday_pipton"

	-- The name is saved, the ones from old worlds still have Sammy's name.
	inst:DoTaskInTime(0, function()
		if inst.components.named ~= nil then
			inst.components.named:PickNewName()
		end
	end)
end

AddPrefabPostInit("kyno_meadowisland_seller", PiptonPostInit)

local function PiptonWagonPostInit(inst)
	if _G.HofIsIslandWorld() then
		inst.AnimState:SetBuild("kyno_meadowisland_mermcart_pipton")
		inst.MiniMapEntity:SetIcon("kyno_meadowisland_mermcart_pipton.tex")
	end
end

AddPrefabPostInit("kyno_meadowisland_mermcart", PiptonWagonPostInit)

local MARCUS_SOUNDS =
{
	attack = "ia/creatures/wild_boar/attack",
	hit    = "ia/creatures/wild_boar/oink",
	death  = "ia/creatures/wild_boar/grunt",
	talk   = "ia/creatures/wild_boar/grunt",
	buff   = "ia/creatures/wild_boar/grunt",
}

-- Partitio is replaced by Marcus, a Wildbore.
local function MarcusPostInit(inst)
	if not _G.HofIsIslandWorld() then
		return
	end

	inst.MiniMapEntity:SetIcon("kyno_deciduousforest_seller_marcus.tex")

	inst.AnimState:ClearOverrideBuild("kyno_deciduousforest_trader_build")
	inst.AnimState:AddOverrideBuild("kyno_deciduousforest_trader_marcus_build")

	if not _G.TheWorld.ismastersim then
		return inst
	end

	inst.sounds           = MARCUS_SOUNDS
	inst.birthdayhat      = "kyno_hofbirthday_marcushat"
	inst.birthdayhatbuild = "hat_hofbirthday_marcus"

	inst:DoTaskInTime(0, function()
		if inst.components.named ~= nil then
			inst.components.named:PickNewName()
		end
	end)
end

AddPrefabPostInit("kyno_deciduousforest_seller", MarcusPostInit)

local function MarcusHousePostInit(inst)
	if _G.HofIsIslandWorld() then
		inst.AnimState:SetBuild("kyno_deciduousforest_shop_tudor")
		inst.MiniMapEntity:SetIcon("kyno_deciduousforest_shop_tudor.tex")
	end
end

AddPrefabPostInit("kyno_deciduousforest_shop", MarcusHousePostInit)

-- Both of them talk about each other, so their names are swapped.
local RENAMES =
{
	{ "Sammy",                                                "Pipton" },
	{ STRINGS.NAMES.KYNO_MEADOWISLAND_SELLER_SCRAPBOOK,       "Pipton" },
	{ "Partitio",                                             "Marcus" },
	{ STRINGS.NAMES.KYNO_DECIDUOUSFOREST_SELLER_SCRAPBOOK,    "Marcus" },
}

-- These items are still from Sammy and Partitio.
local KEEP_NAMES = { "SAMMYHAT", "PARTITIOHAT", "PIPTONHAT", "MARCUSHAT" }

local function Rename(text)
	text = string.gsub(text, "Pipton", "\1")

	for _, v in ipairs(RENAMES) do
		text = string.gsub(text, v[1], v[2])
	end

	text = string.gsub(text, "Marcus's", "Marcus'")

	return (string.gsub(text, "\1", "Sammy"))
end

local function CanRename(key)
	for _, v in ipairs(KEEP_NAMES) do
		if type(key) == "string" and string.find(key, v, 1, true) then
			return false
		end
	end

	return true
end

local function RenameStrings(strings)
	for k, v in pairs(strings) do
		if CanRename(k) then
			if type(v) == "table" then
				RenameStrings(v)
			elseif type(v) == "string" then
				strings[k] = Rename(v)
			end
		end
	end
end

local function RenameOurs(strings, find)
	for k, v in pairs(strings) do
		if type(k) == "string" and string.find(k, find) and CanRename(k) then
			if type(v) == "table" then
				RenameStrings(v)
			elseif type(v) == "string" then
				strings[k] = Rename(v)
			end
		end
	end
end

local function ReplaceLines(name, suffix)
	local lines = {}

	for k, v in pairs(STRINGS) do
		if type(k) == "string" and string.find(k, "^"..name.."_.*"..suffix.."$") then
			lines[string.sub(k, 1, -#suffix - 1)] = v
		end
	end

	for k, v in pairs(lines) do
		STRINGS[k] = v
	end
end

-- Their tabs on the crafting menu.
local TABS =
{
	kyno_meadowisland_seller    = { filter = "MEADOWSHOP",    image = "kyno_tab_meadow_pipton.tex"    },
	kyno_deciduousforest_seller = { filter = "DECIDUOUSSHOP", image = "kyno_tab_deciduous_marcus.tex" },
}

local function UpdateTabs()
	for prefab, data in pairs(TABS) do
		local prototyper = _G.PROTOTYPER_DEFS[prefab]
		local filter     = _G.CRAFTING_FILTERS[data.filter]

		if prototyper ~= nil then
			prototyper.icon_atlas  = TAB_ATLAS
			prototyper.icon_image  = data.image
			prototyper.filter_text = STRINGS.UI.CRAFTING_FILTERS[data.filter]
		end

		if filter ~= nil then
			filter.atlas = TAB_ATLAS
			filter.image = data.image
		end
	end
end

local function IslandWorldPostInit(inst)
	RenameOurs(STRINGS.NAMES,                 "^KYNO_")
	RenameOurs(STRINGS.UI.CRAFTING_FILTERS,   "SHOP$")
	RenameOurs(STRINGS.SCRAPBOOK.SPECIALINFO, "^SAMMY")
	RenameOurs(STRINGS.SCRAPBOOK.SPECIALINFO, "^PARTITIO")
	RenameOurs(STRINGS,                       "^MEADOWISLANDTRADER$")
	RenameOurs(STRINGS,                       "^DECIDUOUSFORESTTRADER$")

	for _, character in pairs(STRINGS.CHARACTERS) do
		RenameOurs(character, "KYNO_")

		if character.DESCRIBE ~= nil then
			RenameOurs(character.DESCRIBE, "^KYNO_")
		end
	end

	ReplaceLines("MEADOWISLANDTRADER",    "_PIPTON")
	ReplaceLines("DECIDUOUSFORESTTRADER", "_MARCUS")

	CONSTRUCTION_PLANS["kyno_deciduousforest_shop"] =
	{
		Ingredient("kyno_truffles",   20),
		Ingredient("limestonenugget", 10),
		Ingredient("boards",          5),
		Ingredient("bottlelantern",   1),
	}

	UpdateTabs()
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)