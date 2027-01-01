local _G              = GLOBAL
local require         = _G.require
local AllRecipes      = _G.AllRecipes
local cooking         = require("cooking")
local brewing         = require("hof_brewing")
local UpvalueHacker   = require("tools/hof_upvaluehacker")

-- Same prefabs, but with another look inside the IA worlds.
local BUILDS =
{
	kyno_cavetuber            = "kyno_cavetuber_ardent",
	kyno_cavetuber_blooming   = "kyno_cavetuber_blooming_ardent",
	kyno_contributorsstatue   = "kyno_contributorsstatue_limestone",
	kyno_piggybank_upgraded   = "kyno_piggybank_obsidian",
	kyno_tuber_bloom_build    = "kyno_tuber_bloom_ardent_build",
	kyno_tuber_tree_build     = "kyno_tuber_tree_ardent_build",
	quagmire_mealingstone     = "kyno_mealgrinder_limestone",
	swap_foodsack             = "swap_foodsack_gills",
	ui_piggybank_upgraded_3x2 = "ui_piggybank_obsidian_3x2",
}

local MINIMAP_ICONS =
{
	kyno_cavetubertree       = "kyno_cavetubertree_ardent",
	kyno_cavetubertree_stump = "kyno_cavetubertree_stump_ardent",
}

local ICONS =
{
	kyno_cavetuber                 = "kyno_cavetuber_ardent",
	kyno_cavetuber_blooming        = "kyno_cavetuber_blooming_ardent",
	kyno_cavetuber_blooming_cooked = "kyno_cavetuber_blooming_cooked_ardent",
	kyno_cavetuber_cooked          = "kyno_cavetuber_cooked_ardent",
	kyno_cavetubertree             = "kyno_cavetubertree_ardent",
	kyno_contributorsstatue        = "kyno_contributorsstatue_limestone",
	kyno_foodsack                  = "kyno_foodsack_gills",
	kyno_mealgrinder               = "kyno_mealgrinder_limestone",
}

for _, v in pairs(BUILDS) do
	table.insert(Assets, Asset("ANIM", "anim/"..v..".zip"))
end

table.insert(Assets, Asset("IMAGE", "images/minimapimages/hof_minimapimages_ia.tex"))
table.insert(Assets, Asset("ATLAS", "images/minimapimages/hof_minimapimages_ia.xml"))

AddMinimapAtlas("images/minimapimages/hof_minimapimages_ia.xml")

-- Same for everything made with Cave Tubers, they also need the one that appears in the Crock Pot and Cookbook.
local TUBER_FOODS_BUILD = "kyno_foodrecipes_ia"
local TUBER_FOODS_ATLAS = "images/cookbookimages/hof_cookbookimages_ia.xml"

local TUBER_FOODS =
{
	cavetubertea               = "cavetubertea_ardent",
	juice_cavetuber            = "juice_cavetuber_ardent",
	juice_cavetuber_blooming   = "juice_cavetuber_blooming_ardent",
	pickles_cavetuber          = "pickles_cavetuber_ardent",
	pickles_cavetuber_blooming = "pickles_cavetuber_blooming_ardent",
}

-- These are cold drinks outside of IA worlds.
local HOT_TUBER_FOODS =
{
	cavetubertea             = true,
	juice_cavetuber          = true,
	juice_cavetuber_blooming = true,
}

table.insert(Assets, Asset("ANIM", "anim/"..TUBER_FOODS_BUILD..".zip"))

-- Used by the Scrapbook.
HofIslandLooks = { builds = BUILDS, icons = ICONS, foods = TUBER_FOODS, foods_build = TUBER_FOODS_BUILD }

local function IsIslandWorld()
	local world = _G.TheWorld
	return world ~= nil and (world:HasTag("island") or world:HasTag("volcano"))
end

_G.HofGetBuild = function(build)
	return IsIslandWorld() and (BUILDS[build] or MINIMAP_ICONS[build]) or build
end

_G.HofGetIcon = function(icon)
	return IsIslandWorld() and TUBER_FOODS[icon] or icon
end

local function ContributorsStatuePostInit(inst)
	if IsIslandWorld() then
		inst.MiniMapEntity:SetIcon("kyno_contributorsstatue_limestone.tex")
	end
end

local function FoodsackPostInit(inst)
	if not IsIslandWorld() then
		return
	end

	inst.MiniMapEntity:SetIcon("kyno_foodsack_gills.tex")

	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.inventoryitem ~= nil then
		inst.components.inventoryitem:ChangeImageName("kyno_foodsack_gills")
	end
end

-- Cave Tubers are Ardent Tubers here.
local TUBERS =
{
	kyno_cavetuber                 = "kyno_cavetuber",
	kyno_cavetuber_blooming        = "kyno_cavetuber_blooming",
	kyno_cavetuber_blooming_cooked = "kyno_cavetuber_blooming",
	kyno_cavetuber_cooked          = "kyno_cavetuber",
}

for prefab, build in pairs(TUBERS) do
	AddPrefabPostInit(prefab, function(inst)
		if not IsIslandWorld() then
			return
		end

		inst.AnimState:SetBuild(BUILDS[build])

		if not _G.TheWorld.ismastersim then
			return inst
		end

		if inst.components.inventoryitem ~= nil then
			inst.components.inventoryitem:ChangeImageName(ICONS[prefab])
		end
	end)
end

local function ForEachTuberFood(fn)
	for _, all_recipes in ipairs({ cooking.recipes, brewing.recipes }) do
		for _, recipes in pairs(all_recipes) do
			for name, recipe in pairs(recipes) do
				local food = recipe.basename or recipe.name or name

				if TUBER_FOODS[food] ~= nil then
					fn(name, recipe, TUBER_FOODS[food])
				end
			end
		end
	end
end

local foods_done = {}

ForEachTuberFood(function(name, recipe, icon)
	if foods_done[name] then
		return
	end

	foods_done[name] = true

	AddPrefabPostInit(name, function(inst)
		if not IsIslandWorld() then
			return
		end

		-- The ones with spices.
		if inst.inv_image_bg ~= nil then
			inst.inv_image_bg = { image = icon..".tex" }
			inst.inv_image_bg.atlas = _G.GetInventoryItemAtlas(inst.inv_image_bg.image)
			return
		end

		if not _G.TheWorld.ismastersim then
			return inst
		end

		if inst.components.inventoryitem ~= nil then
			inst.components.inventoryitem:ChangeImageName(icon)
		end
	end)
end)

AddPrefabPostInit("kyno_contributorsstatue", ContributorsStatuePostInit)
AddPrefabPostInit("kyno_foodsack",           FoodsackPostInit)

-- Icons for the ingredients in the Cookbook and Brewbook.
local function BookIconsPostInit()
	for _, page in ipairs({ "widgets/redux/cookbookpage_crockpot", "widgets/redux/brewbookpage" }) do
		local ok, remap = pcall(UpvalueHacker.GetUpvalue, require(page)._SetupRecipeIngredientDetails, "ingredient_icon_remap")

		if ok and remap ~= nil then
			for prefab in pairs(TUBERS) do
				remap[prefab] = ICONS[prefab]
			end
		end
	end
end

-- Icons for the crafting menu.
local function IslandWorldPostInit(inst)
	for _, recipe in pairs(AllRecipes) do
		for _, ingredient in ipairs(recipe.ingredients or {}) do
			if TUBERS[ingredient.type] ~= nil then
				ingredient.image = ICONS[ingredient.type]..".tex"
				ingredient.atlas = nil
			end
		end
	end

	ForEachTuberFood(function(name, recipe, icon)
		recipe.overridebuild = TUBER_FOODS_BUILD

		if HOT_TUBER_FOODS[recipe.basename or recipe.name or name] then
			recipe.temperature = TUNING.HOT_FOOD_BONUS_TEMP
		end

		if recipe.cookbook_tex ~= nil then
			recipe.cookbook_atlas = TUBER_FOODS_ATLAS
			recipe.cookbook_tex   = icon..".tex"
		end
	end)

	if not _G.TheNet:IsDedicated() then
		BookIconsPostInit()
	end

	for prefab, icon in pairs(ICONS) do
		local recipe = AllRecipes[prefab]

		if recipe ~= nil then
			recipe.image = icon..".tex"
			recipe.atlas = nil
		end
	end
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)