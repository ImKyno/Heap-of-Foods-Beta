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

-- Some stupid mod (probably 西米冰箱 workshop-1247040097)
-- is changing TUNING.PERISH_FRIDGE_MULT to a fucking string (???)
local function FixStupidPerishableCrash()
	local mult = TUNING.PERISH_FRIDGE_MULT

	if type(mult) ~= "number" then
		print("Heap of Foods Mod - TUNING.PERISH_FRIDGE_MULT was changed to an invalid value by another mod: "..tostring(mult))
		TUNING.PERISH_FRIDGE_MULT = _G.tonumber(mult) or 0.5
	end
end

local function WorldPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	FixStupidPerishableCrash()

	inst:DoTaskInTime(0, FixStupidPerishableCrash)

	inst:ListenForEvent("playeractivated", function(world, player)
		player:DoTaskInTime(1, _G.TryUnlockSpatula)
	end)
end

AddPrefabPostInit("world", WorldPostInit)