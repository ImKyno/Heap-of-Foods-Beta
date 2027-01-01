local _G = GLOBAL

local function WalaniPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.foodaffinity ~= nil then
		inst.components.foodaffinity:AddPrefabAffinity("chocolate_cake", TUNING.AFFINITY_15_CALORIES_HUGE)
		inst.components.foodaffinity:AddPrefabAffinity("mandrakebeer",   TUNING.AFFINITY_15_CALORIES_HUGE)
	end
end

local function WilburPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.foodaffinity ~= nil then
		inst.components.foodaffinity:AddPrefabAffinity("kyno_banana",       TUNING.AFFINITY_15_CALORIES_SMALL)

		inst.components.foodaffinity:AddPrefabAffinity("banana_pudding",    TUNING.AFFINITY_15_CALORIES_HUGE)
		inst.components.foodaffinity:AddPrefabAffinity("jelly_banana",      TUNING.AFFINITY_15_CALORIES_HUGE)
		inst.components.foodaffinity:AddPrefabAffinity("jelly_cave_banana", TUNING.AFFINITY_15_CALORIES_HUGE)
	end
end

local TREASURE_BLOCKER_TAGS = { "blocker", "structure", "wall" }

local function IsTreasureSpot(pos)
	return _G.TheSim:CountEntities(pos.x, 0, pos.z, 2, nil, nil, TREASURE_BLOCKER_TAGS) == 0
end

local function FindTreasureOffset(pos)
	for _, radius in ipairs({ math.random(6, 12), 16, 22, 28, 34, 40 }) do
		local offset = _G.FindWalkableOffset(pos, math.random() * _G.TWOPI, radius, 18, nil, nil, IsTreasureSpot)

		if offset ~= nil then
			return offset
		end
	end
end

-- The Pirate Rum helps him remember where the treasures are.
local function OnWoodlegsEat(inst, data)
	if data == nil or data.food == nil or data.food.prefab ~= "piraterum"
	or math.random() >= TUNING.KYNO_WOODLEGS_PIRATERUM_TREASURE_CHANCE or inst:IsInInteriorSpace() then
		return
	end

	local pos = inst:GetPosition()
	local offset = FindTreasureOffset(pos)

	if offset ~= nil then
		local treasure = _G.SpawnPrefab("buriedtreasure")

		if treasure ~= nil then
			treasure.Transform:SetPosition(pos.x + offset.x, 0, pos.z + offset.z)
			treasure:SetRandomTreasure()
			treasure:RevealFog(inst)

			inst:PushEvent("treasureuncover")
		end
	end
end

local function WoodlegsPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.foodaffinity ~= nil then
		inst.components.foodaffinity:AddPrefabAffinity("gorge_fishpie", TUNING.AFFINITY_15_CALORIES_HUGE)
		inst.components.foodaffinity:AddPrefabAffinity("piraterum",     TUNING.AFFINITY_15_CALORIES_HUGE)
	end

	-- Pirates can handle their rum!
	if inst.components.eater ~= nil then
		local _custom_stats_mod_fn = inst.components.eater.custom_stats_mod_fn

		inst.components.eater.custom_stats_mod_fn = function(inst, health_delta, hunger_delta, sanity_delta, food, feeder, ...)
			if food ~= nil and food.prefab == "piraterum" then
				health_delta = TUNING.KYNO_WOODLEGS_PIRATERUM_HEALTH
				sanity_delta = TUNING.KYNO_WOODLEGS_PIRATERUM_SANITY
			end

			if _custom_stats_mod_fn ~= nil then
				return _custom_stats_mod_fn(inst, health_delta, hunger_delta, sanity_delta, food, feeder, ...)
			end

			return health_delta, hunger_delta, sanity_delta
		end
	end

	inst:ListenForEvent("oneat", OnWoodlegsEat)
end

AddPrefabPostInit("walani",   WalaniPostInit)
AddPrefabPostInit("wilbur",   WilburPostInit)
AddPrefabPostInit("woodlegs", WoodlegsPostInit)

-- Woodlegs starts with one Pirate Rum.
table.insert(TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.WOODLEGS, "piraterum")