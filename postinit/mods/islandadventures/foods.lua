local _G               = GLOBAL
local require          = _G.require
local cooking          = require("cooking")
local brewing          = require("hof_brewing")
local PIG_COIN_ECONOMY = require("hof_pigcoineconomy")
local AddBrewerRecipe  = _G.AddBrewerRecipe

table.insert(PrefabFiles, "k_newingredients_ia")
table.insert(Assets, Asset("IMAGE", "images/cookbookimages/hof_cookbookimages_ia.tex"))
table.insert(Assets, Asset("ATLAS", "images/cookbookimages/hof_cookbookimages_ia.xml"))

if cooking.ingredients["dragoonheart"] == nil then
	AddIngredientValues({"dragoonheart"}, { meat = 1 })
end

AddIngredientValues({"kyno_ardentpowder"}, { precious  = 1, sugar = 2 })

if cooking.ingredients["obsidian"] == nil then
	AddIngredientValues({"obsidian"}, { elemental = 1, inedible = 1 })
end

_G.AddBrewingValues({"kyno_ardentpowder"}, { precious  = 1, sugar = 2 })
_G.AddBrewingValues({"dragoonheart"},      { meat      = 1            })

local FOODS = {}
local BREWS = require("hof_brewrecipes_ia")

for _, file in ipairs({ "hof_foodrecipes_ia", "hof_foodrecipes_items_ia" }) do
	for name, recipe in pairs(require(file)) do
		FOODS[name] = recipe
	end
end

local COOKPOTS =
{
	cookpot         = {},
	portablecookpot = { "portablecookpot" },
}

-- Everything that cooks the original one also cooks this one.
for cooker, recipes in pairs(cooking.recipes) do
	if recipes.opalpreciouscream ~= nil then
		table.insert(COOKPOTS.cookpot, cooker)
	end
end

for name, recipe in pairs(FOODS) do
	for _, cooker in ipairs(COOKPOTS[recipe.cooker]) do
		AddCookerRecipe(cooker, recipe)
	end

	table.insert(cooking.recipe_cards, { recipe_name = name, cooker_name = recipe.cooker })
end

-- They go to the same page from the original ones.
local CATEGORY = require("hof_foodrecipes_warly").lazydessert.cookbook_category

if CATEGORY == "portablecookpot" then
	for name, recipe in pairs(FOODS) do
		if recipe.cooker == "portablecookpot" then
			cooking.cookbook_recipes["mod"][name]     = nil
			cooking.cookbook_recipes[CATEGORY][name]  = recipe
			recipe.cookbook_category                  = CATEGORY
		end
	end
end

for name, recipe in pairs(BREWS) do
	for _, brewer in ipairs({ "kyno_woodenkeg", "kyno_portablebrewer", "kyno_wx78_inventorybrewer" }) do
		AddBrewerRecipe(brewer, recipe)
	end

	table.insert(brewing.recipe_cards, { recipe_name = name, brewer_name = "kyno_woodenkeg" })
end

PIG_COIN_ECONOMY.RegisterRecipes(FOODS)
PIG_COIN_ECONOMY.RegisterRecipes(BREWS)

for name in pairs(FOODS) do
	table.insert(TUNING.HOF_NOSPICE_FOODS, name)
end

-- These can't be cooked in IA worlds, but still exist if brought from another world.
local HIDDEN_ISLAND =
{
	avocadotoast         = true,
	catfishstick         = true,
	cheese_koalefant     = true,
	crabkingfeast        = true,
	duckyouglermz        = true,
	eeltacos             = true,
	eyeballspaghetti     = true,
	fltsandwich          = true,
	gummybeargers        = true,
	hornocupia           = true,
	lavaeeggboiled       = true,
	lazydessert          = true,
	lunarsoup            = true, -- I'm not sure if IA has moon stuff?
	lunartequila         = true,
	mimicmosa            = true,
	monkeyislandmeal     = true,
	nukacola_dark        = true, -- nukacola_ardent
	opalpreciouscream    = true, -- ardentcream
	opalpreciouslollipop = true, -- ardentlollipop
	poisonfrogglebunwich = true,
	roastedhazelnuts     = true,
	snakebonesoup        = true,
	sporecap_skewers     = true,
	sporecappie          = true,
	toadstoolcola        = true,
}

-- And these can't be cooked outside of IA worlds.
local HIDDEN_MAINLAND =
{
	ardentcream          = true,
	ardentlollipop       = true,
	jawsbreaker_ardent   = true,
	nukacola_ardent      = true,
}

local wrapped = {}

local function BlockRecipes(all_recipes)
	for _, recipes in pairs(all_recipes) do
		for name, recipe in pairs(recipes) do
			local island, mainland = HIDDEN_ISLAND[name], HIDDEN_MAINLAND[name]

			if (island or mainland) and recipe.test ~= nil and not wrapped[recipe] then
				local _test = recipe.test

				wrapped[recipe] = true

				recipe.test = function(...)
					if _G.HofIsIslandWorld() then
						if island then
							return false
						end
					elseif mainland then
						return false
					end

					return _test(...)
				end
			end
		end
	end
end

BlockRecipes(cooking.recipes)
BlockRecipes(brewing.recipes)

local function HideFromBook(book, hidden)
	for _, recipes in pairs(book) do
		for name in pairs(hidden) do
			recipes[name] = nil
		end
	end
end

local function HideCards(cards, hidden)
	for i = #cards, 1, -1 do
		if hidden[cards[i].recipe_name] then
			table.remove(cards, i)
		end
	end
end

local function IslandWorldPostInit(inst)
	require("hof_brewrecipes_keg").piraterum.oneat_desc = _G.STRINGS.UI.COOKBOOK.FOOD_EFFECTS_SAILING
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)

AddSimPostInit(function()
	if _G.TheWorld == nil then
		return
	end

	local hidden = _G.HofIsIslandWorld() and HIDDEN_ISLAND or HIDDEN_MAINLAND

	HideFromBook(cooking.cookbook_recipes, hidden)
	HideFromBook(brewing.brewbook_recipes, hidden)

	HideCards(cooking.recipe_cards, hidden)
	HideCards(brewing.recipe_cards, hidden)

	local dailyrecipe = _G.TheWorld.net ~= nil and _G.TheWorld.net.components.dailyrecipe or nil

	if dailyrecipe ~= nil then
		for name in pairs(hidden) do
			dailyrecipe.excluded[name] = true
		end
	end
end)