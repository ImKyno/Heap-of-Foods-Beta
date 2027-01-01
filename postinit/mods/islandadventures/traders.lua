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

-- Strings with these suffixes replace the ones without them inside the IA worlds.
-- STRINGS.NAMES.KYNO_MEADOWISLAND_SHOP_PIPTON -> STRINGS.NAMES.KYNO_MEADOWISLAND_SHOP
local SUFFIXES = { "_PIPTON", "_MARCUS" }

local function ReplaceStrings(strings)
	local replacements = {}

	for k, v in pairs(strings) do
		if type(k) == "string" then
			for _, suffix in ipairs(SUFFIXES) do
				if #k > #suffix and string.sub(k, -#suffix) == suffix then
					replacements[string.sub(k, 1, -#suffix - 1)] = v
				end
			end
		end
	end

	for k, v in pairs(replacements) do
		-- Lists are replaced, the others only replace the lines they have.
		if type(v) == "table" and type(strings[k]) == "table" and v[1] == nil then
			for name, line in pairs(v) do
				strings[k][name] = line
			end
		else
			strings[k] = v
		end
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
	ReplaceStrings(STRINGS)
	ReplaceStrings(STRINGS.NAMES)
	ReplaceStrings(STRINGS.UI.CRAFTING_FILTERS)
	ReplaceStrings(STRINGS.SCRAPBOOK.SPECIALINFO)

	for _, character in pairs(STRINGS.CHARACTERS) do
		ReplaceStrings(character)

		if character.DESCRIBE ~= nil then
			ReplaceStrings(character.DESCRIBE)
		end
	end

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