local _G = GLOBAL

-- Frostjaw gives Fish Hatchery Foundation Kit blueprint and Special rewards.
local function SharkBoiPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	local function OnGiveSpecialRewards(inst)
		if inst.components.trader == nil or inst.components.trader.sharkboi_rewards then
			return
		end

		if inst.components.trader ~= nil then
			inst.components.trader.sharkboi_rewards = true

			local _test = inst.components.trader.test

			inst.components.trader:SetAcceptTest(function(inst, item, giver, ...)
				if item:HasTag("sharkboifood") then
					return not inst.sunkenchestgiven
				end

				if inst.stock ~= nil and inst.stock > 0 then
					return inst.pendingreward == nil and item:HasTag("oceanfish") and item.components.weighable ~= nil
					and item.components.weighable:GetWeight() >= TUNING.KYNO_SHARKBOI_FISH_WEIGHT_THRESHOLD
				end

				return _test ~= nil and _test(inst, item, giver, ...) or false
			end)

			local _onaccept = inst.components.trader.onaccept

			inst.components.trader.onaccept = function(inst, giver, item, ...)
				if item:HasTag("sharkboifood") then
					if not inst.sunkenchestgiven then
						local chest = _G.SpawnPrefab("sunkenchest")

						if chest ~= nil then
							local x, y, z = inst.Transform:GetWorldPosition()
							chest.Transform:SetPosition(x, y, z)

							chest:AddComponent("scenariorunner")
							chest.components.scenariorunner:SetScript("sunkenchest_sharkboi")
							chest.components.scenariorunner:Run()

							_G.LaunchAt(chest, inst, giver, 2, 2, 2.25)

							inst.SoundEmitter:PlaySound("dontstarve/wilson/equip_item_gold")
						end

						inst.sunkenchestgiven = true
					end

					return
				end

				if _onaccept ~= nil then
					_onaccept(inst, giver, item, ...)
				end
			end
		end
	end

	local _OnSave = inst.OnSave
	local _OnLoad = inst.OnLoad

	inst.OnSave = function(inst, data, ...)
		if _OnSave ~= nil then
			_OnSave(inst, data, ...)
		end

		data.blueprintgiven = inst.blueprintgiven or nil
		data.sunkenchestgiven = inst.sunkenchestgiven or nil
	end

	inst.OnLoad = function(inst, data, ...)
		if _OnLoad ~= nil then
			_OnLoad(inst, data, ...)
		end

		if data ~= nil then
			inst.blueprintgiven = data.blueprintgiven
			inst.sunkenchestgiven = data.sunkenchestgiven
		end

		OnGiveSpecialRewards(inst)
	end

	if inst.GiveReward ~= nil then
		local _GiveReward = inst.GiveReward

		inst.GiveReward = function(inst, target)
			local pending = inst.pendingreward
			local isgoodreward = type(pending) == "number" and pending >= 2
			local givesketch = isgoodreward and inst.sketchgiven == nil
			local giveblueprint = isgoodreward and not inst.blueprintgiven

			if givesketch then
				inst.sketchgiven = true
			end

			_GiveReward(inst, target)

			if not giveblueprint then
				return
			end

			if target ~= nil and not target:IsValid() then
				target = nil
			end

			if givesketch then
				if _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.WINTERS_FEAST) then
					local gift = _G.SpawnPrefab("gift")

					gift.components.unwrappable:WrapItems({
						"chesspiece_sharkboi_sketch",
						"kyno_fishfarmplot_construction_blueprint",
						"winter_ornament_boss_sharkboi",
						_G.TryLuckRoll(target, TUNING.SHARKBOI_GIVE_WINTERLIGHTORNAMENT_CHANCE, _G.LuckFormulas.LootDropperChance)
						and _G.GetRandomLightWinterOrnament() or "winter_food"..math.random(_G.NUM_WINTERFOOD),
						"winter_food"..math.random(_G.NUM_WINTERFOOD),
					})

					_G.LaunchAt(gift, inst, target, 1.5, 2, 1.25)
				else
					_G.LaunchAt(_G.SpawnPrefab("chesspiece_sharkboi_sketch"), inst, target, 1.5, 2, 1.25)
					_G.LaunchAt(_G.SpawnPrefab("kyno_fishfarmplot_construction_blueprint"), inst, target, 1.5, 2, 1.25)
				end
			else
				_G.LaunchAt(_G.SpawnPrefab("kyno_fishfarmplot_construction_blueprint"), inst, target, 1.5, 2, 1.25)
			end

			inst.blueprintgiven = true
		end
	end

	if inst.MakeTrader ~= nil then
		local _MakeTrader = inst.MakeTrader

		inst.MakeTrader = function(inst, ...)
			local result = _MakeTrader(inst, ...)

			OnGiveSpecialRewards(inst)

			return result
		end
	end
end

AddPrefabPostInit("sharkboi", SharkBoiPostInit)