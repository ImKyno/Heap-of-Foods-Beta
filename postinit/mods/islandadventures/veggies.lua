local _G      = GLOBAL
local require = _G.require

-- Only one of each vegetable: the Sweet Potato is theirs, while Aloe and Radish are ours.
local REPLACED_VEGGIES =
{
	aloe             = "kyno_aloe",
	kyno_sweetpotato = "sweet_potato",
	radish           = "kyno_radish",
}

local REPLACEMENTS =
{
	kyno_sweetpotato_ground = "sweet_potato_planted",
}

for old, new in pairs(REPLACED_VEGGIES) do
	for _, suffix in ipairs({ "", "_cooked", "_seeds", "_oversized", "_oversized_rotten", "_oversized_waxed" }) do
		REPLACEMENTS[old..suffix] = new..suffix
	end

	REPLACEMENTS["farm_plant_"..old] = "farm_plant_"..new
end

local _SpawnPrefab = _G.SpawnPrefab

_G.SpawnPrefab = function(name, ...)
	return _SpawnPrefab(REPLACEMENTS[name] or name, ...)
end

local PLANT_DEFS = require("prefabs/farm_plant_defs").PLANT_DEFS

-- Plant Registry.
for veggie in pairs(REPLACED_VEGGIES) do
	if PLANT_DEFS[veggie] ~= nil then
		PLANT_DEFS[veggie].plantregistryinfo = nil
	end
end

-- Seeds can't turn into the replaced ones anymore.
AddSimPostInit(function()
	for veggie in pairs(REPLACED_VEGGIES) do
		if _G.VEGGIES[veggie] ~= nil then
			_G.VEGGIES[veggie].seed_weight = 0
		end
	end
end)

-- Seeds Sack.
_G.SeedsBagAddSeedImage("sweet_potato_seeds", "sweetpotato")

-- Recipe Cards.
local function ReplaceCards(stations)
	for _, recipes in pairs(stations or {}) do
		for _, recipe in pairs(recipes) do
			if recipe.card_def ~= nil and recipe.card_def.ingredients ~= nil then
				for _, ingredient in ipairs(recipe.card_def.ingredients) do
					ingredient[1] = REPLACEMENTS[ingredient[1]] or ingredient[1]
				end
			end
		end
	end
end

ReplaceCards(require("cooking").recipes)
ReplaceCards(require("hof_brewing").recipes)

-- Used by the Scrapbook.
HofVeggieReplacements = REPLACEMENTS