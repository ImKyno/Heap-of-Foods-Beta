local _G               = GLOBAL
local TECH             = _G.TECH
local Ingredient       = _G.Ingredient
local AllRecipes       = _G.AllRecipes
local Recipe2          = _G.Recipe2
local TechTree         = require("techtree")
local RecipeFilter     = require("recipes_filter")

-- Atlases for Recipes.
local DefaultAtlas     = "images/inventoryimages.xml"
local DefaultAtlas1    = "images/inventoryimages1.xml"
local DefaultAtlas2    = "images/inventoryimages2.xml"
local DefaultAtlas3    = "images/inventoryimages3.xml"

-- Sammy The Merchant.
AddRecipe2("meadowislandtrader_kyno_itemslicer_gold", {Ingredient("goldnugget", 20)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_itemslicer_gold_m",
		sg_state            = "give",
		product             = "kyno_itemslicer_gold",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_bucket_metal", {Ingredient("antliontrinket", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_bucket_metal_m",
		sg_state            = "give",
		product             = "kyno_bucket_metal",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_slow_farmplot_blueprint", {Ingredient("kyno_turnip", 10)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		sg_state            = "give",
		product             = "slow_farmplot_blueprint",
		atlas               = DefaultAtlas,
		image               = "blueprint_rare.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_fast_farmplot_blueprint", {Ingredient("kyno_radish", 20)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		sg_state            = "give",
		product             = "fast_farmplot_blueprint",
		atlas               = DefaultAtlas,
		image               = "blueprint_rare.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_goldenapple", {Ingredient("coolant", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_goldenapple_m",
		sg_state            = "give",
		product             = "kyno_goldenapple",
		fxover              = { bank = "inventory_fx_enchanted", build = "inventory_fx_enchanted", anim = "idle" },
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_opalpreciousapple", {Ingredient("coolant", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_opalpreciousapple_m",
		sg_state            = "give",
		product             = "kyno_opalpreciousapple",
		fxover              = { bank = "inventory_fx_enchanted", build = "inventory_fx_enchanted", anim = "idle" },
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_foliage", {Ingredient("kyno_wheat", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "foliage_m",
		sg_state            = "give",
		product             = "foliage",
		atlas               = _G.GetInventoryItemAtlas("foliage.tex"),
		image               = "foliage.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_succulent_picked", {Ingredient("kelp", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "succulent_picked_m",
		sg_state            = "give",
		product             = "succulent_picked",
		atlas               = _G.GetInventoryItemAtlas("succulent_picked.tex"),
		image               = "succulent_picked.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_barnacle", {Ingredient("fishmeat_small", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "barnacle_m",
		sg_state            = "give",
		product             = "barnacle",
		atlas               = _G.GetInventoryItemAtlas("barnacle.tex"),
		image               = "barnacle.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_trinket_4", {Ingredient("goldnugget", 5)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "trinket_4_m",
		sg_state            = "give",
		product             = "trinket_4",
		atlas               = _G.GetInventoryItemAtlas("trinket_4.tex"),
		image               = "trinket_4.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_trinket_13", {Ingredient("goldnugget", 5)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "trinket_13_m",
		sg_state            = "give",
		product             = "trinket_13",
		atlas               = _G.GetInventoryItemAtlas("trinket_13.tex"),
		image               = "trinket_13.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_tallbirdegg", {Ingredient("kyno_chicken_egg", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "tallbirdegg_m",
		sg_state            = "give",
		product             = "tallbirdegg",
		atlas               = _G.GetInventoryItemAtlas("tallbirdegg.tex"),
		image               = "tallbirdegg.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_butter", {Ingredient("butterflywings", 10)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "butter_m",
		sg_state            = "give",
		product             = "butter",
		atlas               = _G.GetInventoryItemAtlas("butter.tex"),
		image               = "butter.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_mandrake", {Ingredient("glommerwings", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "mandrake_m",
		sg_state            = "give",
		product             = "mandrake",
		atlas               = _G.GetInventoryItemAtlas("mandrake.tex"),
		image               = "mandrake.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_moon_cap", {Ingredient("kyno_white_cap", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "moon_cap_m",
		sg_state            = "give",
		product             = "moon_cap",
		atlas               = _G.GetInventoryItemAtlas("moon_cap.tex"),
		image               = "moon_cap.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_pineapple", {Ingredient("durian", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_pineapple_m",
		sg_state            = "give",
		product             = "kyno_pineapple",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_roe_pondfish", {Ingredient("bird_egg", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_roe_m",
		sg_state            = "give",
		product             = "kyno_roe_pondfish",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_shark_fin", {Ingredient("trunk_summer", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_shark_fin_m",
		sg_state            = "give",
		product             = "kyno_shark_fin",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_poison_froglegs", {Ingredient("froglegs", 5)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_poison_froglegs_m",
		sg_state            = "give",
		product             = "kyno_poison_froglegs",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_moon_froglegs", {Ingredient("moonglass_charged", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_moon_froglegs_m",
		sg_state            = "give",
		product             = "kyno_moon_froglegs",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_crabkingmeat", {Ingredient("kyno_crabmeat", 5)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_crabkingmeat_m",
		sg_state            = "give",
		product             = "kyno_crabkingmeat",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_worm_bone", {Ingredient("boneshard", 5)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_worm_bone_m",
		sg_state            = "give",
		product             = "kyno_worm_bone",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_dug_kyno_coffeebush", {Ingredient("dug_berrybush", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "dug_kyno_coffeebush_m",
		sg_state            = "give",
		product             = "dug_kyno_coffeebush",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_nukashine_sugarfree", {Ingredient("nukashine", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "nukashine_sugarfree_m",
		sg_state            = "give",
		product             = "nukashine_sugarfree",
		image               = "nukashine.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_bottlecap", {Ingredient("gears", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_bottlecap_m",
		sg_state            = "give",
		product             = "kyno_bottlecap",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_tunacan", {Ingredient("meat", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_tunacan_m",
		sg_state            = "give",
		product             = "kyno_tunacan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_meatcan", {Ingredient("fishmeat", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_meatcan_m",
		sg_state            = "give",
		product             = "kyno_meatcan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_tomatocan", {Ingredient("kyno_seaweeds", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_tomatocan_m",
		sg_state            = "give",
		product             = "kyno_tomatocan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_beancan", {Ingredient("corn", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_beancan_m",
		sg_state            = "give",
		product             = "kyno_beancan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_energycan", {Ingredient("cutlichen", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_energycan_m",
		sg_state            = "give",
		product             = "kyno_energycan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_cokecan", {Ingredient("kyno_coffeebeans_cooked", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_cokecan_m",
		sg_state            = "give",
		product             = "kyno_cokecan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_sodacan", {Ingredient("fig", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_sodacan_m",
		sg_state            = "give",
		product             = "kyno_sodacan",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_oceanfish_small_6_inv", {Ingredient("red_cap", 4)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "oceanfish_small_6_inv_m",
		sg_state            = "give",
		product             = "oceanfish_small_6_inv",
		atlas               = _G.GetInventoryItemAtlas("oceanfish_small_6_inv.tex"),
		image               = "oceanfish_small_6_inv.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_oceanfish_medium_8_inv", {Ingredient("bluegem", 8)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "oceanfish_medium_8_inv_m",
		sg_state            = "give",
		product             = "oceanfish_medium_8_inv",
		atlas               = _G.GetInventoryItemAtlas("oceanfish_medium_8_inv.tex"),
		image               = "oceanfish_medium_8_inv.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_oceanfish_small_7_inv", {Ingredient("plantmeat", 4)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "oceanfish_small_7_inv_m",
		sg_state            = "give",
		product             = "oceanfish_small_7_inv",
		atlas               = _G.GetInventoryItemAtlas("oceanfish_small_7_inv.tex"),
		image               = "oceanfish_small_7_inv.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_oceanfish_small_8_inv", {Ingredient("redgem", 8)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "oceanfish_small_8_inv_m",
		sg_state            = "give",
		product             = "oceanfish_small_8_inv",
		atlas               = _G.GetInventoryItemAtlas("oceanfish_small_8_inv.tex"),
		image               = "oceanfish_small_8_inv.tex",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_piko", {Ingredient("rabbit", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_piko_m",
		sg_state            = "give",
		product             = "kyno_piko",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_piko_orange", {Ingredient("rabbit", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_piko_orange_m",
		sg_state            = "give",
		product             = "kyno_piko_orange",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_chicken2", {Ingredient("crow", 1)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_chicken_m",
		sg_state            = "give",
		product             = "kyno_chicken2",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_seeds_kit_rice", {Ingredient("kyno_aloe_seeds", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_seeds_kit_rice_m",
		sg_state            = "give",
		product             = "kyno_seeds_kit_rice",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_seeds_kit_firenettles", {Ingredient("kyno_radish_seeds", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_seeds_kit_firenettles_m",
		sg_state            = "give",
		product             = "kyno_seeds_kit_firenettles",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_seeds_kit_icenettles", {Ingredient("kyno_cucumber_seeds", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_seeds_kit_icenettles_m",
		sg_state            = "give",
		product             = "kyno_seeds_kit_icenettles",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_seeds_kit_forgetmelots", {Ingredient("kyno_turnip_seeds", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_seeds_kit_forgetmelots_m",
		sg_state            = "give",
		product             = "kyno_seeds_kit_forgetmelots",
	},
	{"CRAFTING_STATION"}
)

AddRecipe2("meadowislandtrader_kyno_seeds_kit_tillweed", {Ingredient("kyno_fennel_seeds", 3)}, TECH.LOST,
	{
		limitedamount       = true,
		nounlock            = true,
		no_deconstruction   = true,
		hint_msg            = "NEEDSMEADOWSHOP",
		actionstr           = "MEADOWSHOP",
		description         = "kyno_seeds_kit_tillweed_m",
		sg_state            = "give",
		product             = "kyno_seeds_kit_tillweed",
	},
	{"CRAFTING_STATION"}
)