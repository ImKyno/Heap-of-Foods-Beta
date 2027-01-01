local _G               = GLOBAL
local require          = _G.require
local PIG_COIN_ECONOMY = require("hof_pigcoineconomy")

-- There's no Pig King, so the Pig Elder buys the dishes instead.
local function PigElderPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if not _G.HofIsIslandWorld() then
		return
	end

	if inst.components.trader ~= nil then
		local _test = inst.components.trader.test

		inst.components.trader:SetAcceptTest(function(inst, item, giver, ...)
			if PIG_COIN_ECONOMY.PrefabHasValue(item) then
				return true
			end

			return _test ~= nil and _test(inst, item, giver, ...) or false
		end)

		local _onaccept = inst.components.trader.onaccept

		inst.components.trader.onaccept = function(inst, giver, item, ...)
			if _onaccept ~= nil then
				_onaccept(inst, giver, item, ...)
			end

			if PIG_COIN_ECONOMY.PrefabHasValue(item) then
				inst:DoTaskInTime(2 / 3, function()
					inst.SoundEmitter:PlaySound("dontstarve/pig/PigKingThrowGold")
					PIG_COIN_ECONOMY.GiveCoins(inst, giver, item)
				end)
			end
		end
	end
end

AddPrefabPostInit("kyno_serenityisland_shop", PigElderPostInit)

local YAARCTOPUS_VALUES =
{
	caviar        = { 6, 2, 0 },
	tiroemisu     = { 4, 2, 0 },
	wobsterbisque = { 6, 1, 0 },
	wobsterdinner = { 8, 2, 0 },
}

local function GetDishValue(item)
	if item == nil or item.prefab == nil then
		return nil
	end

	local name = string.gsub(item.prefab, "_gourmet$", "")

	if _G.OCTOPUSKING_LOOT == nil or _G.OCTOPUSKING_LOOT.chestloot[name] == nil then
		return nil
	end

	return PIG_COIN_ECONOMY.GetValueByPrefab(name) or YAARCTOPUS_VALUES[name]
end

local CHEST_TIME   = 111 * _G.FRAMES
local CHEST_RADIUS = 8

local function PutCoinsInChest(inst, value)
	local chest = _G.FindEntity(inst, CHEST_RADIUS, function(ent)
		return ent.prefab == "octopuschest" and not ent.hof_coins
		and ent:GetTimeAlive() < 1 and ent.components.container ~= nil
	end)

	if chest == nil then
		return
	end

	chest.hof_coins = true

	for i, amount in ipairs(value) do
		if amount > 0 then
			local coin = _G.SpawnPrefab("kyno_pigcoin"..i)

			if coin ~= nil then
				if coin.components.stackable ~= nil then
					coin.components.stackable:SetStackSize(amount)
				end

				if chest.components.container ~= nil then
					chest.components.container:GiveItem(coin, nil, nil, true, false)
				end
			end
		end
	end
end

local function OctopusKingPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.trader ~= nil then
		local _onaccept = inst.components.trader.onaccept

		inst.components.trader.onaccept = function(inst, giver, item, ...)
			local value = GetDishValue(item)

			if _onaccept ~= nil then
				_onaccept(inst, giver, item, ...)
			end

			if value ~= nil then
				inst:DoTaskInTime(CHEST_TIME, PutCoinsInChest, value)
			end
		end
	end
end

AddPrefabPostInit("octopusking", OctopusKingPostInit)