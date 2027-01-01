-- World settings that are also available for the IA worlds.
-- Only for the things that generate there and doesn't have a setting from IA already.
local map     = require("map/forest_map")
local WSO     = require("worldsettings_overrides")
local ISLAND  = { "shipwrecked" }
local VOLCANO = { "volcanoworld" }
local BOTH    = { "shipwrecked", "volcanoworld" }

map.TRANSLATE_TO_PREFABS["ardenttubertrees"] = { "kyno_cavetubertree" }

WSO.Pre.ardenttubertrees_setting = function(...)
	WSO.Pre.cavetubertrees_setting(...)
end

return
{
	-- Only for the IA worlds.
	options =
	{
		ardenttubertrees         = { category = LEVELCATEGORY.WORLDGEN, desc = "worldgen_frequency_descriptions", group = "hof_regrow",   order = 2, world = VOLCANO, image = "worldgen_ardenttubertrees.tex" },
		ardenttubertrees_setting = { category = LEVELCATEGORY.SETTINGS, desc = "speed_descriptions",              group = "hof_regrow_r", order = 3, world = VOLCANO, image = "ardenttubertrees_setting.tex"  },
	},

	-- These ones are removed from every world, IA already has their own.
	hidden =
	{
		brainrocks            = true,
		dogfishes             = true,
		jellyfishes           = true,
		jellyfishes2          = true,
		oceanwrecks           = true,
		swordfishes           = true,
		weedsea               = true,

		brainrocks_setting    = true,
		dogfishes_setting     = true,
		fishermerms_setting   = true,
		jellyfishes_setting   = true,
		jellyfishes2_setting  = true,
		oceanhunts_setting    = true,
		oceanhuntalts_setting = true,
		oceanwrecks_setting   = true,
		swordfishes_setting   = true,
		weedsea_setting       = true,
	},

	worldgen =
	{
		aloes           = ISLAND,
		asparaguses     = ISLAND,
		chickens        = ISLAND,
		lotusplants     = ISLAND,
		mermhuts        = ISLAND,
		mushstumps      = ISLAND,
		pebblecrabs     = ISLAND,
		pikotrees       = ISLAND,
		pineapplebushes = ISLAND,
		puffermonsters  = ISLAND,
		rockflippables  = ISLAND,
		saltponds       = ISLAND,
		seacucumbers    = ISLAND,
		spotbushes      = ISLAND,
		sugarflowers    = ISLAND,
		sugartrees      = ISLAND,
		taroroots       = ISLAND,
		teatrees        = ISLAND,
		truffles        = ISLAND,
		turnips         = ISLAND,
		waterycresses   = ISLAND,
		wildwheats      = ISLAND,
	},

	worldsettings =
	{
		aloes_setting            = ISLAND,
		asparaguses_setting      = ISLAND,
		chickens_setting         = ISLAND,
		hofbirthday              = BOTH,
		islandcrates_setting     = ISLAND,
		limpetrocks_setting      = ISLAND,
		lotusplants_setting      = ISLAND,
		mushstumps_setting       = ISLAND,
		nightbirds_setting       = ISLAND,
		oceancrates_setting      = ISLAND,
		pebblecrabs_setting      = ISLAND,
		pikos_setting            = ISLAND,
		pikosorange_setting      = ISLAND,
		pineapplebushes_setting  = ISLAND,
		puffermonsters_setting   = ISLAND,
		rockflippables_setting   = ISLAND,
		ruinedsugartrees_setting = ISLAND,
		seacucumbers_setting     = ISLAND,
		spotbushes_setting       = ISLAND,
		sugarflies_setting       = ISLAND,
		sugarflowers_setting     = ISLAND,
		sugartrees_setting       = ISLAND,
		taroroots_setting        = ISLAND,
		teatrees_setting         = ISLAND,
		truffles_setting         = ISLAND,
		turnips_setting          = ISLAND,
		waterycresses_setting    = ISLAND,
		wildwheats_setting       = ISLAND,
		worldgrowth_setting      = BOTH,
	},
}