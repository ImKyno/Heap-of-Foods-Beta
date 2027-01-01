local _G                               = GLOBAL
local require                          = _G.require
local AllRecipes                       = _G.AllRecipes
local GAME_TYPE                        = _G.RECIPE_GAME_TYPE.SW
local GAMETYPE_DEFS                    = require("prefabs/recipe_gametype_defs")
local SetRecipeIngredientsForGameTypes = GAMETYPE_DEFS.SetRecipeIngredientsForGameTypes
local SetRecipeValidForGameTypes       = GAMETYPE_DEFS.SetRecipeValidForGameTypes

local ING_TOMATO                       = "quagmire_tomato.tex"

local REMOVED_RECIPES =
{
	"kyno_brainrock_nubbin",    -- nubbin
	"kyno_bucket_empty",        -- kyno_bucket_bamboo
	"kyno_fishermermhut_wurt",  -- mermhouse_fisher_crafted
	"kyno_messagebottle_empty", -- ia_messagebottleempty
	"kyno_oceantrap",           -- seatrap
	"kyno_opalpreciouspowder",  -- kyno_ardentpowder
	"kyno_spatula_gold",        -- kyno_spatula_obsidian
}

for _, name in ipairs(REMOVED_RECIPES) do
	SetRecipeValidForGameTypes(name, { _G.RECIPE_GAME_TYPE.ROG, _G.RECIPE_GAME_TYPE.HAM })
end

-- Recipes that only exist inside the IA worlds.
AddRecipe2("kyno_sugar_bamboo", {Ingredient("bamboo", 1)}, TECH.MEALING_ONE,
	{
		nounlock            = true,
		no_deconstruction   = true,
		actionstr           = "MEALGRINDER",
		hint_msg            = "NEEDSMEALING",
		product             = "kyno_sugar",
		numtogive           = 2,
	},
	{"CRAFTING_STATION"}
)

SetRecipeValidForGameTypes("kyno_sugar_bamboo",     GAME_TYPE)

AddRecipe2("kyno_bucket_bamboo", {Ingredient("boneshard", 1), Ingredient("bamboo", 2), Ingredient("rope", 1)}, TECH.SCIENCE_ONE,
	{
	},
	{"TOOLS"}
)

AddRecipe2("kyno_spatula_obsidian", {Ingredient("obsidian", 4), Ingredient("dragoonheart", 1), Ingredient("twigs", 4)}, TECH.LOST,
	{
		hint_msg            = "NEEDSCOOKINGRECIPE_TWO",
	},
	{"TOOLS", "COOKING"}
)

-- Pipton's Shop.
AddRecipe2("meadowislandtrader_kyno_itemslicer_obsidian", {Ingredient("obsidian", 10)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_itemslicer_obsidian_m",
		sg_state            = "give",
		product             = "kyno_itemslicer_obsidian",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_cactus_flower", {Ingredient("kyno_cavetuber_blooming", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "cactus_flower_m",
		sg_state            = "give",
		product             = "cactus_flower",
		atlas               = _G.GetInventoryItemAtlas("cactus_flower.tex"),
		image               = "cactus_flower.tex",
	},
	{"CRAFTING_STATION"}
)

if AllRecipes["kyno_sugar_w"] ~= nil then
	AddRecipe2("kyno_sugar_bamboo_w", {Ingredient("bamboo", 1)}, TECH.FOODPROCESSING_ONE,
		{
			nounlock            = true,
			no_deconstruction   = true,
			actionstr           = "MEALGRINDER",
			product             = "kyno_sugar",
			builder_tag         = "professionalchef",
			numtogive           = 2,
		},
		{"CRAFTING_STATION"}
	)

	SetRecipeValidForGameTypes("kyno_sugar_bamboo_w", GAME_TYPE)
end

AddRecipe2("kyno_ardentpowder", {Ingredient("obsidian", 1), Ingredient("kyno_sugar", 1)}, TECH.MEALING_ONE,
	{
		nounlock            = true,
		no_deconstruction   = true,
		actionstr           = "MEALGRINDER",
		hint_msg            = "NEEDSMEALING",
		numtogive           = 3,
	},
	{"CRAFTING_STATION"}
)

SetRecipeValidForGameTypes("kyno_ardentpowder", GAME_TYPE)

if AllRecipes["kyno_opalpreciouspwoder_w"] ~= nil then
	AddRecipe2("kyno_ardentpowder_w", {Ingredient("obsidian", 1), Ingredient("kyno_sugar", 1)}, TECH.FOODPROCESSING_ONE,
		{
			nounlock            = true,
			no_deconstruction   = true,
			actionstr           = "MEALGRINDER",
			product             = "kyno_ardentpowder",
			builder_tag         = "professionalchef",
			numtogive           = 3,
		},
		{"CRAFTING_STATION"}
	)

	SetRecipeValidForGameTypes("kyno_opalpreciouspwoder_w", { _G.RECIPE_GAME_TYPE.ROG, _G.RECIPE_GAME_TYPE.HAM })
	SetRecipeValidForGameTypes("kyno_ardentpowder_w", GAME_TYPE)
end

SetRecipeValidForGameTypes("kyno_bucket_bamboo",    GAME_TYPE)
SetRecipeValidForGameTypes("kyno_spatula_obsidian", GAME_TYPE)

TUNING.HOF_SPATULA_TAGS.kyno_spatula_obsidian = TUNING.HOF_SPATULA_TAGS.kyno_spatula_gold

local function IslandWorldPostInit(inst)
	TUNING.HOF_SPATULA_UNLOCKS.kyno_spatula_obsidian = TUNING.HOF_SPATULA_UNLOCKS.kyno_spatula_gold
	TUNING.HOF_SPATULA_UNLOCKS.kyno_spatula_gold     = nil

	-- There's no Frostjaw here, the blueprint comes from the Tiger Shark.
	AllRecipes["kyno_fishfarmplot_construction"].hint_msg = "NEEDSTIGERSHARK"
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)

-- These only change the ingredients inside the Shipwrecked worlds.
-- Recipes where materials can't be found in the islands.
local RECIPES =
{
	kyno_contributorsstatue                           = { { "limestonenugget", 3 }                                                                       },
	kyno_floatilizer                                  = { { "poop",            3 },             { "seaweed",         2 }, { "rocks",                 4 } },
	kyno_foodammo_tomato                              = { { "tomato",          1, ING_TOMATO }, { "tar",             1 }                                 },
	kyno_foodsack                                     = { { "saltrock",       10 },             { "shark_gills",     4 }, { "bluegem",               1 } },
	kyno_itemshowcaser                                = { { "boards",          3 },             { "rope",            3 }, { "ia_messagebottleempty", 2 } },
	kyno_mealgrinder                                  = { { "limestonenugget", 2 },             { "flint",           2 }, { "cutstone",              2 } },
	kyno_musselstick_item                             = { { "bamboo",          3 },             { "vine",            1 }, { "boards",                1 } },
	kyno_piggybank                                    = { { "batnose",         1 },             { "limestonenugget", 6 }, { "pigskin",               1 } },
	turf_stonecity                                    = { { "limestonenugget", 1 },             { "flint",           2 }                                 },

	-- Pipton's Shop.
	meadowislandtrader_kyno_bucket_metal              = { { "tigereye",        1 } },
	meadowislandtrader_kyno_chicken2                  = { { "toucan",          1 } },
	meadowislandtrader_kyno_energycan                 = { { "seaweed",         3 } },
	meadowislandtrader_kyno_piko                      = { { "crab",            1 } },
	meadowislandtrader_kyno_piko_orange               = { { "crab",            1 } },
	meadowislandtrader_kyno_sodacan                   = { { "coconut",         3 } },
	meadowislandtrader_kyno_shark_fin                 = { { "blubber",         3 } },
	meadowislandtrader_mandrake                       = { { "doydoyfeather",   3 } },
	meadowislandtrader_succulent_picked               = { { "seaweed",         1 } },
}

local SWAPS =
{
	kyno_bucket_empty        = "kyno_bucket_bamboo",
	kyno_messagebottle_empty = "ia_messagebottleempty",
	kyno_coffeebeans         = "coffeebeans",
	kyno_coffeebeans_cooked  = "coffeebeans_cooked",
	kyno_jellyfish           = "jellyfish",
	kyno_jellyfish_rainbow   = "rainbowjellyfish",
	kyno_kokonut             = "coconut",
	kyno_limpets             = "limpets",
	kyno_mussel              = "mussel",
	kyno_seaweeds            = "seaweed",
	kyno_shark_fin           = "shark_fin",
}

local function MakeIngredient(data)
	return _G.Ingredient(data[1], data[2], nil, nil, data[3])
end

for name, data in pairs(RECIPES) do
	if AllRecipes[name] ~= nil then
		local ingredients = {}

		for _, v in ipairs(data) do
			table.insert(ingredients, MakeIngredient(v))
		end

		SetRecipeIngredientsForGameTypes(name, GAME_TYPE, ingredients)
	end
end

for name, recipe in pairs(AllRecipes) do
	if RECIPES[name] == nil and recipe.ingredients ~= nil and
	(recipe.ingredient_sets == nil or recipe.ingredient_sets[GAME_TYPE] == nil) then
		local found = false

		for _, v in ipairs(recipe.ingredients) do
			if SWAPS[v.type] ~= nil then
				found = true
				break
			end
		end

		if found then
			local ingredients = {}

			for _, v in ipairs(recipe.ingredients) do
				table.insert(ingredients, SWAPS[v.type] ~= nil and _G.Ingredient(SWAPS[v.type], v.amount) or v)
			end

			SetRecipeIngredientsForGameTypes(name, GAME_TYPE, ingredients)
		end
	end
end