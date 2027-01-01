local _G      = GLOBAL
local require = _G.require
local SEASONS = _G.SEASONS

local IA_TO_VANILLA =
{
	[SEASONS.MILD]  = SEASONS.AUTUMN,
	[SEASONS.WET]   = SEASONS.WINTER,
	[SEASONS.GREEN] = SEASONS.SPRING,
	[SEASONS.DRY]   = SEASONS.SUMMER,
}

_G.HofGetSeason = function()
	local season = _G.TheWorld.state.season
	return IA_TO_VANILLA[season] or season
end

-- Gives the IA seasons to our crops. They skip crops that were already converted.
local FARM_PLANT_DEFS = require("prefabs/farm_plant_defs")

if FARM_PLANT_DEFS.InitializeIASeasonDefaults ~= nil then
	FARM_PLANT_DEFS.InitializeIASeasonDefaults()
else
	for _, data in pairs(FARM_PLANT_DEFS.PLANT_DEFS) do
		if data.good_seasons ~= nil then
			for ia_season, season in pairs(IA_TO_VANILLA) do
				if data.good_seasons[season] then
					data.good_seasons[ia_season] = true
				end
			end
		end
	end
end