local _G           = GLOBAL
local require      = _G.require
local CookbookData = require("cookbookdata")

for _, method in ipairs({"AddRecipe", "LearnFoodStats"}) do
	local _Method = CookbookData[method]

	CookbookData[method] = function(self, ...)
		local updated = _Method(self, ...)

		if updated then
			_G.TryUnlockSpatula()
		end

		return updated
	end
end

local function WorldPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	inst:ListenForEvent("playeractivated", function(world, player)
		player:DoTaskInTime(1, _G.TryUnlockSpatula)
	end)
end

AddPrefabPostInit("world", WorldPostInit)