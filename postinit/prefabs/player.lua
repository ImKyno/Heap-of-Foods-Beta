local _G      = GLOBAL
local require = _G.require

local function GetBaseFoodPrefab(prefab)
	local spice_pos = prefab:find("_spice_")

	if spice_pos then
		return prefab:sub(1, spice_pos - 1)
	end

	return prefab
end

-- Fish Registry player extension.
local function OnLearnFish(inst, data)
	local fishregistryupdater = data ~= nil and inst.components.fishregistryupdater

	if fishregistryupdater then
		fishregistryupdater:LearnFish(data.fish)
	end
end

local function OnLearnRoe(inst, data)
	local fishregistryupdater = data ~= nil and inst.components.fishregistryupdater

	if fishregistryupdater then
		fishregistryupdater:LearnRoe(data.roe)
	end
end

local function OnRespawned(inst)
	inst:AddDebuff("kyno_reviveprotectionbuff", "kyno_reviveprotectionbuff")
	inst:RemoveEventCallback("ms_respawnedfromghost", OnRespawned)
end

-- Cannot heal by eating food while under the effect of Food Healing Sickness.
local function OnHealingSickness(inst)
	if inst.components.eater ~= nil and inst.components.debuffable ~= nil then
		local _custom_stats_mod_fn = inst.components.eater.custom_stats_mod_fn

		inst.components.eater.custom_stats_mod_fn = function(inst, health_delta, hunger_delta, sanity_delta, food, feeder, ...)
			if _custom_stats_mod_fn ~= nil then
				health_delta, hunger_delta, sanity_delta =
				_custom_stats_mod_fn(inst, health_delta, hunger_delta, sanity_delta, food, feeder, ...)
			end

			if inst.components.debuffable ~= nil
			and inst.components.debuffable:HasDebuff("kyno_healingsicknessbuff") and health_delta > 0 then
				health_delta = 0
			end

			if inst.components.debuffable ~= nil
			and inst.components.debuffable:HasDebuff("kyno_healingsicknessbuff") and sanity_delta > 0 then
				sanity_delta = 0
			end

			return health_delta, hunger_delta, sanity_delta
		end
	end
end

local function OnGiveSpatulaTag(inst, recipe)
	local tag = TUNING.HOF_SPATULA_TAGS[recipe]

	if tag ~= nil then
		inst:AddTag(tag)
	end
end

-- These are popups that should be closed that do not have an automatic close handler elsewhere.
local function OnClosePopups(inst)
	inst:ShowPopUp(_G.POPUPS.DAILYRECIPECARD, false)
	inst:ShowPopUp(_G.POPUPS.CONTRIBUTORS, false)
end

local function PlayerPostInit(inst)
	inst:AddComponent("fishregistryupdater")

	inst.kyno_craftingbuff_active = net_bool(inst.GUID, "kyno_craftingbuff.active", "kyno_craftingbuff_dirty")

	if not _G.TheWorld.ismastersim then
		return inst
	end

	-- Food Healing Sickness from Enchanted Shimmer Apple.
	OnHealingSickness(inst)

	if inst.components.eater ~= nil then
		local _oneatfn = inst.components.eater.oneatfn

		inst.components.eater:SetOnEatFn(function(inst, food)
			if _oneatfn ~= nil then
				_oneatfn(inst, food)
			end

			if food == nil then
				return
			end

			-- Daily Recipes.
			local bonus = TUNING.HOF_DAILYRECIPES_BONUS
			local base_recipe = GetBaseFoodPrefab(food.prefab)

			if _G.TheWorld ~= nil and _G.TheWorld.net ~= nil and _G.TheWorld.net.components.dailyrecipe ~= nil then
				local recipe = _G.TheWorld.net.components.dailyrecipe:GetDailyRecipe()

				if base_recipe == recipe then
					if inst.components.health ~= nil then
						if inst.components.debuffable ~= nil
						and not inst.components.debuffable:HasDebuff("kyno_healingsicknessbuff") then
							inst.components.health:DoDelta(bonus)
						end
					end

					if inst.components.hunger ~= nil then
						inst.components.hunger:DoDelta(bonus)
					end

					if inst.components.sanity ~= nil then
						if inst.components.debuffable ~= nil
						and not inst.components.debuffable:HasDebuff("kyno_healingsicknessbuff") then
							inst.components.sanity:DoDelta(bonus)
						end
					end

					inst:AddDebuff("kyno_luckbuff", "kyno_luckbuff")
					inst:PushEvent("dailyrecipeeaten")
				end
			end
		end)
	end

	if inst.components.trader ~= nil then
		local _test = inst.components.trader.test

		inst.components.trader:SetAcceptTest(function(inst, item, giver, ...)
			if item ~= nil and item:HasTag("foodreviver") and inst:HasTag("playerghost") then
				return inst:IsOnPassablePoint()
			end

			return _test ~= nil and _test(inst, item, giver, ...) or false
		end)

		local _onaccept = inst.components.trader.onaccept

		inst.components.trader.onaccept = function(inst, giver, item, ...)
			if item ~= nil and item:HasTag("foodreviver") and inst:HasTag("playerghost") then
				local x, y, z = item.Transform:GetWorldPosition()

				-- Using a proxy item since the original item goes to the ghost's inventory (LIMBO)
				-- and does not trigger the ressurrection functions.
				local proxy = _G.SpawnPrefab("kyno_foodreviver_proxy")
				proxy.Transform:SetPosition(x, y, z)

				inst:PushEvent("respawnfromghost", { source = proxy, user = giver })

				if TUNING.HOF_RESURRECTION then
					inst:DoTaskInTime(0.2, function()
						local fx = _G.SpawnPrefab("halloween_firepuff_cold_3")
						fx.Transform:SetPosition(x, y, z)
					end)
				else
					inst:ListenForEvent("ms_respawnedfromghost", OnRespawned)
				end

				if giver.components.sanity ~= nil then
					giver.components.sanity:DoDelta(TUNING.REVIVE_OTHER_SANITY_BONUS)
				end

				item:DoTaskInTime(1, function()
					item:Remove()
				end)
			end

			if _onaccept ~= nil then
				return _onaccept(inst, giver, item, ...)
			end
		end
	end

	local _OnPreLoad = inst.OnPreLoad

	inst.OnPreLoad = function(inst, data, ...)
		if data ~= nil and data.builder ~= nil and data.builder.recipes ~= nil then
			for _, recipe in ipairs(data.builder.recipes) do
				OnGiveSpatulaTag(inst, recipe)
			end
		end

		if _OnPreLoad ~= nil then
			return _OnPreLoad(inst, data, ...)
		end
	end

	inst.OnLearnFish = OnLearnFish
	inst.OnLearnRoe = OnLearnRoe

	inst:ListenForEvent("learnfish", inst.OnLearnFish)
	inst:ListenForEvent("learnroe", inst.OnLearnRoe)

	inst:ListenForEvent("ms_closepopups", OnClosePopups)

	inst:ListenForEvent("unlockrecipe", function(inst, data)
		if data ~= nil and data.recipe ~= nil then
			OnGiveSpatulaTag(inst, data.recipe)
		end
	end)
end

AddPlayerPostInit(PlayerPostInit)