local _G            = GLOBAL
local require       = _G.require
local WORLD_TILES   = _G.WORLD_TILES
local UpvalueHacker = require("tools/hof_upvaluehacker")

table.insert(PrefabFiles, "k_pineapplebush_snake")

AddPrefabPostInit("shipwrecked", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	for _, v in ipairs({ "nightbirdspawner", "sugarflyspawner" }) do
		if inst.components[v] == nil then
			inst:AddComponent(v)
		end
	end
end)

local DAY_BIRDS =
{
	BEACH              = { "toucan", "toucan_chubby" },
	ROCKY              = { "toucan", "toucan_chubby" },

	HOF_TIDALMARSH     = { "toucan", "toucan_chubby" },
	HOF_FIELDS         = { "kingfisher"              },
	FIELDS             = { "kingfisher"              }, -- Used instead of ours if Hamlet is enabled.

	QUAGMIRE_PARKFIELD = { "quagmire_pigeon"         },
	QUAGMIRE_CITYSTONE = { "quagmire_pigeon"         },
}

local NIGHT_BIRDS =
{
	ASH                       = { "kyno_bird_robin_night" },
	BEACH                     = { "kyno_bird_robin_night" },
	HOF_FIELDS                = { "kyno_bird_robin_night" },
	HOF_TIDALMARSH            = { "kyno_bird_robin_night" },
	JUNGLE                    = { "kyno_bird_robin_night" },
	MAGMAFIELD                = { "kyno_bird_robin_night" },
	MEADOW                    = { "kyno_bird_robin_night" },
	TIDALMARSH                = { "kyno_bird_robin_night" },

	MANGROVE                  = {},
	MANGROVE_SHORE            = {},
	OCEAN_CORAL               = {},
	OCEAN_CORAL_SHORE         = {},
	OCEAN_DEEP                = {},
	OCEAN_DEEP_SHORE          = {},
	OCEAN_MEDIUM              = {},
	OCEAN_MEDIUM_SHORE        = {},
	OCEAN_SHALLOW             = {},
	OCEAN_SHALLOW_SHORE       = {},
	OCEAN_SHIPGRAVEYARD       = {},
	OCEAN_SHIPGRAVEYARD_SHORE = {},
}

AddComponentPostInit("birdspawner", function(self)
	if self.SetBirdTypesForSWTile == nil then
		return
	end

	for tile, birds in pairs(DAY_BIRDS) do
		if WORLD_TILES[tile] ~= nil then
			self:SetBirdTypesForSWTile(WORLD_TILES[tile], birds)
		end
	end
end)

AddComponentPostInit("nightbirdspawner", function(self)
	local NIGHTBIRD_TYPES = UpvalueHacker.GetUpvalue(self.SpawnBird, "PickBird", "NIGHTBIRD_TYPES")

	if NIGHTBIRD_TYPES == nil then
		return
	end

	for tile, birds in pairs(NIGHT_BIRDS) do
		if WORLD_TILES[tile] ~= nil and NIGHTBIRD_TYPES[WORLD_TILES[tile]] == nil then
			NIGHTBIRD_TYPES[WORLD_TILES[tile]] = birds
		end
	end
end)

local REWARD_SWAPS =
{
	kyno_seaweeds_root = "seaweed_stalk",
	kyno_shark_fin     = "shark_fin",
	kyno_blubber       = "blubber",
}

local OCTOPUSKING_LOOT = _G.rawget(_G, "OCTOPUSKING_LOOT")

if OCTOPUSKING_LOOT ~= nil and OCTOPUSKING_LOOT.chestloot ~= nil then
	for dish, reward in pairs(TUNING.OCTOPUSKING_OCEAN_LOOT.chestloot) do
		if OCTOPUSKING_LOOT.chestloot[dish] == nil then
			local prefab = REWARD_SWAPS[reward.prefab] or reward.prefab

			OCTOPUSKING_LOOT.chestloot[dish] = prefab

			-- They only give one of the item, so the remaining ones are traded with the dish.
			if reward.amount ~= nil and reward.amount > 1 then
				AddPrefabPostInit(dish, function(inst)
					if not _G.TheWorld.ismastersim then
						return inst
					end

					if _G.TheWorld:HasTag("island") then
						if inst.components.tradable ~= nil then
							local tradefor = {}

							for _, v in ipairs(inst.components.tradable.tradefor or {}) do
								table.insert(tradefor, v)
							end

							for i = 1, reward.amount - 1 do
								table.insert(tradefor, prefab)
							end

							inst.components.tradable.tradefor = tradefor
						end
					end
				end)
			end
		end
	end
end

local TRAWLNET_LOOT = require("prefabs/trawlnet_loot_defs")

-- Chances: 1 = Very Low, 2 = Low, 4 = Medium, 8 = High.
local TRAWLNET_CANS =
{
	{ "kyno_beancan",         2 },
	{ "kyno_meatcan",         2 },
	{ "kyno_tomatocan",       2 },
	{ "kyno_cokecan",         2 },
	{ "kyno_energycan",       2 },
	{ "kyno_sodacan",         2 },
	{ "jawsbreaker",          1 },
	{ "sugarbombs_explosive", 1 },
}

for depth, chance in pairs({ medium = 2, deep = 4 }) do
	local loot = TRAWLNET_LOOT.HURRICANE_LOOT ~= nil and TRAWLNET_LOOT.HURRICANE_LOOT[depth]

	if loot then
		table.insert(loot, { "kyno_swordfish_blue", chance })
	end
end

for _, depth in ipairs({ "deep" }) do
	local loot = TRAWLNET_LOOT.DRY_LOOT ~= nil and TRAWLNET_LOOT.DRY_LOOT[depth]

	if loot then
		table.insert(loot, { "jawsbreaker_ardent", 1 })
	end
end

-- There are no ponds with Live Eels in the islands.
local TRAWLNET_EEL_CHANCE = TUNING.KYNO_EEL_TRAWL_CHANCE

for _, season in ipairs({ "ISLANDS_LOOT", "HURRICANE_LOOT", "DRY_LOOT" }) do
	for _, depth in ipairs({ "shallow", "medium", "deep" }) do
		local loot = TRAWLNET_LOOT[season] ~= nil and TRAWLNET_LOOT[season][depth]

		if loot then
			table.insert(loot, { "pondeel", TRAWLNET_EEL_CHANCE })
		end
	end

	for _, depth in ipairs({ "medium", "deep" }) do
		local loot = TRAWLNET_LOOT[season] ~= nil and TRAWLNET_LOOT[season][depth]

		if loot then
			for _, can in ipairs(TRAWLNET_CANS) do
				table.insert(loot, { can[1], can[2] })
			end
		end
	end
end