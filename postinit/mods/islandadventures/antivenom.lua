local _G      = GLOBAL
local require = _G.require
local STRINGS = _G.STRINGS
local cooking = require("cooking")
local brewing = require("hof_brewing")

-- Foods that also cures poison.
local ANTIVENOM_FOODS =
{
	chimas          = true,
	juice_aloe      = true,
	pickles_aloe    = true,
	wine_aloe       = true,
	waterycressbowl = true,
}

local function OnEat(inst, data)
	local food = data ~= nil and data.food or nil

	if food == nil or food.prefab == nil then
		return
	end

	local name = string.gsub(food.prefab, "_spice_.*$", "")

	if ANTIVENOM_FOODS[name] and inst.components.poisonable ~= nil and inst.components.poisonable:IsPoisoned() then
		inst.components.poisonable:Cure()
	end
end

AddPlayerPostInit(function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	inst:ListenForEvent("oneat", OnEat)
end)

-- For the Cookbook and the Brewbook.
for _, cookers in ipairs({ cooking.recipes, brewing.recipes }) do
	for _, recipes in pairs(cookers) do
		for name in pairs(ANTIVENOM_FOODS) do
			if recipes[name] ~= nil and recipes[name].oneat_desc == nil then
				recipes[name].oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_ANTIVENOM
			end
		end
	end
end