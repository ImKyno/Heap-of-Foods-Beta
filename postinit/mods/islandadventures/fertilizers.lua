local _G      = GLOBAL
local require = _G.require

local FERTILIZERS =
{
	kyno_mysterymeat        = "mysterymeat",
	kyno_spoiled_fish_large = "spoiled_fish_large",
}

local FERTILIZER_DATA    = require("prefabs/fertilizer_nutrient_defs")
local FERTILIZER_DEFS    = FERTILIZER_DATA.FERTILIZER_DEFS
local SORTED_FERTILIZERS = FERTILIZER_DATA.SORTED_FERTILIZERS

local function GetFertilizerKey(inst)
	local key = FERTILIZERS[inst.prefab]
	return FERTILIZER_DEFS[key] ~= nil and key or inst.prefab
end

for prefab in pairs(FERTILIZERS) do
	AddPrefabPostInit(prefab, function(inst)
		inst.GetFertilizerKey = GetFertilizerKey
	end)
end

-- Ours are added when the prefabs are loaded.
AddSimPostInit(function()
	for i = #SORTED_FERTILIZERS, 1, -1 do
		local key = FERTILIZERS[SORTED_FERTILIZERS[i]]

		if key ~= nil and FERTILIZER_DEFS[key] ~= nil then
			table.remove(SORTED_FERTILIZERS, i)
		end
	end
end)