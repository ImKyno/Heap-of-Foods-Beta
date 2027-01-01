local _G      = GLOBAL
local require = _G.require

-- Tiger Shark drops the blueprint for the Fish Hatchery.
AddSimPostInit(function()
	if _G.LootTables ~= nil and _G.LootTables.tigershark ~= nil then
		table.insert(_G.LootTables.tigershark, { "kyno_fishfarmplot_construction_blueprint", 1.00 })
	end
end)

local QUACKEN_BLUEPRINT_CHANCE = 1.00
local ChestKraken              = require("scenarios/chest_kraken")
local _OnCreate                = ChestKraken.OnCreate

ChestKraken.OnCreate = function(inst, ...)
	_OnCreate(inst, ...)

	if inst.components.container ~= nil and math.random() <= QUACKEN_BLUEPRINT_CHANCE then
		local blueprint = _G.SpawnPrefab("kyno_foodsack_blueprint")

		if blueprint ~= nil then
			inst.components.container:GiveItem(blueprint)
		end
	end
end