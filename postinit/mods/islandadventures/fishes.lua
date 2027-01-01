local _G              = GLOBAL
local require         = _G.require
local STRINGS         = _G.STRINGS
local SEASONS         = _G.SEASONS
local FishFarmable    = require("components/fishfarmable")
local REGISTRY        = require("prefabs/k_fishregistrydefs")
local FISH_DEFS       = REGISTRY.FISHREGISTRY_FISH_DEFS
local FISH_SORT_ORDER = REGISTRY.FISH_SORT_ORDER
local ROE_SORT_ORDER  = REGISTRY.ROE_SORT_ORDER
local UpvalueHacker   = require("tools/hof_upvaluehacker")

require("hof_fishregistryapi")

local SEASONS_ATLAS = "images/ia_plantregistry.xml"
local WORLDS_ATLAS  = "images/hof_fishregistry_ia.xml"

table.insert(Assets, Asset("IMAGE", "images/hof_fishregistry_ia.tex"))
table.insert(Assets, Asset("ATLAS", WORLDS_ATLAS))

if _G.softresolvefilepath(SEASONS_ATLAS) ~= nil then
	_G.FishRegistryAddSeason(SEASONS.MILD,  { atlas = SEASONS_ATLAS, image = "season_mild.tex"  })
	_G.FishRegistryAddSeason(SEASONS.WET,   { atlas = SEASONS_ATLAS, image = "season_wet.tex"   })
	_G.FishRegistryAddSeason(SEASONS.GREEN, { atlas = SEASONS_ATLAS, image = "season_green.tex" })
	_G.FishRegistryAddSeason(SEASONS.DRY,   { atlas = SEASONS_ATLAS, image = "season_dry.tex"   })
end

_G.FishRegistryAddWorld("island",  { atlas = WORLDS_ATLAS, image = "world_island.tex"  })
_G.FishRegistryAddWorld("volcano", { atlas = WORLDS_ATLAS, image = "world_volcano.tex" })

-- These are only for one of the IA worlds.
local ISLAND_WORLDS =
{
	oceanfish_small_8_inv  = { "volcano" }, -- Only volcano is hot enough for us!
	oceanfish_medium_8_inv = { "island"  }, -- No volcano, too hot in there!
	kyno_swordfish_blue    = { "island"  },
}

-- Every fish that works on the Surface also works on the Island and Volcano.
local _IsWorldValid = FishFarmable.IsWorldValid

function FishFarmable:IsWorldValid(...)
	local island_worlds = _G.HofIsIslandWorld() and ISLAND_WORLDS[self.inst.prefab] or nil

	if island_worlds ~= nil then
		for _, world in ipairs(island_worlds) do
			if _G.TheWorld:HasTag(world) then
				return true
			end
		end

		return false
	end

	if _IsWorldValid(self, ...) then
		return true
	end

	if _G.TheWorld:HasTag("island") or _G.TheWorld:HasTag("volcano") then
		for _, world in ipairs(self.valid_worlds) do
			if world == "forest" then
				return true
			end
		end
	end

	return false
end

local ALL_PHASES     = { "day", "dusk", "night" }
local ALL_MOONPHASES = { "new", "quarter", "half", "threequarter", "full" }
local ALL_SEASONS    = { SEASONS.MILD, SEASONS.WET, SEASONS.GREEN, SEASONS.DRY }
local ALL_WORLDS     = { "island", "volcano", "forest", "cave" }

local TROPICALFISH   =
{
	roe_prefab       = "kyno_roe_tropicalfish",

	roe_time         = TUNING.TROPICALFISH_ROETIME,
	baby_time        = TUNING.TROPICALFISH_BABYTIME,

	seasons          = { SEASONS.MILD, SEASONS.AUTUMN },
}

local NEONFISH       =
{
	roe_prefab       = "kyno_roe_neonfish",

	roe_time         = TUNING.NEONFISH_ROETIME,
	baby_time        = TUNING.NEONFISH_BABYTIME,

	seasons          = { SEASONS.WET, SEASONS.WINTER },
}

local PIERROTFISH    =
{
	roe_prefab       = "kyno_roe_pierrotfish",

	roe_time         = TUNING.PIERROTFISH_ROETIME,
	baby_time        = TUNING.PIERROTFISH_BABYTIME,

	seasons          = { SEASONS.GREEN, SEASONS.SPRING },
}

local GROUPER        =
{
	roe_prefab       = "kyno_roe_grouper",

	roe_time         = TUNING.GROUPER_ROETIME,
	baby_time        = TUNING.GROUPER_BABYTIME,

	phases           = { "dusk", "night" },
}

local FISHES =
{
	pondfish_tropical                    = TROPICALFISH,
	oceanfish_small_ia_1_inv             = TROPICALFISH,
	oceanfish_small_ia_1_inv_tidalpool   = TROPICALFISH,
	pondneon_quattro                     = NEONFISH,
	pondpierrot_fish                     = PIERROTFISH,
	pondpurple_grouper                   = GROUPER,

	jellyfish                            =
	{
		roe_prefab                       = "kyno_roe_jellyfish",

		roe_time                         = TUNING.JELLYFISH_ROETIME,
		baby_time                        = TUNING.JELLYFISH_BABYTIME,
	},

	rainbowjellyfish                     =
	{
		roe_prefab                       = "kyno_roe_jellyfish_rainbow",

		roe_time                         = TUNING.JELLYFISH_RAINBOW_ROETIME,
		baby_time                        = TUNING.JELLYFISH_RAINBOW_BABYTIME,

		phases                           = { "dusk", "night" },
	},

	lobster                              =
	{
		roe_prefab                       = "kyno_roe_wobster",

		roe_time                         = TUNING.WOBSTER_ROETIME,
		baby_time                        = TUNING.WOBSTER_BABYTIME,

		phases                           = { "dusk", "night" },
	},
}

FISHES.lobster_sheller_land = FISHES.lobster

if _G.IA_CONFIG ~= nil and _G.IA_CONFIG.dlcfishtweaks == 0 then
	FISHES.fish_tropical  = TROPICALFISH
	FISHES.neon_quattro   = NEONFISH
	FISHES.pierrot_fish   = PIERROTFISH
	FISHES.purple_grouper = GROUPER
end

-- The same fish in both mods, the Fish Registry only shows ours.
local FISH_KEYS =
{
	fish_tropical                        = "kyno_tropicalfish",
	pondfish_tropical                    = "kyno_tropicalfish",
	oceanfish_small_ia_1_inv             = "kyno_tropicalfish",
	oceanfish_small_ia_1_inv_tidalpool   = "kyno_tropicalfish",
	neon_quattro                         = "kyno_neonfish",
	pondneon_quattro                     = "kyno_neonfish",
	pierrot_fish                         = "kyno_pierrotfish",
	pondpierrot_fish                     = "kyno_pierrotfish",
	purple_grouper                       = "kyno_grouper",
	pondpurple_grouper                   = "kyno_grouper",
	jellyfish                            = "kyno_jellyfish",
	rainbowjellyfish                     = "kyno_jellyfish_rainbow",
	lobster_sheller_land                 = "lobster",
}

local function GetFishKey(inst)
	return FISH_KEYS[inst.prefab] or inst.prefab
end

local function OnResearchFish(inst)
	return inst:GetFishKey()
end

local function MakeFishPostInit(prefab, data)
	return function(inst)
		inst:AddTag("fishfarmable")
		inst:AddTag("fishresearchable")

		inst.GetFishKey = GetFishKey

		if not _G.TheWorld.ismastersim then
			return inst
		end

		if inst.components.fishresearchable == nil then
			inst:AddComponent("fishresearchable")
		end

		if inst.components.fishresearchable ~= nil then
			inst.components.fishresearchable:SetResearchFn(OnResearchFish)
		end

		if inst.components.fishfarmable == nil then
			inst:AddComponent("fishfarmable")
		end

		if inst.components.fishfarmable ~= nil then
			inst.components.fishfarmable:SetTimes(data.roe_time, data.baby_time)
			inst.components.fishfarmable:SetProducts(data.roe_prefab, prefab)
			inst.components.fishfarmable:SetPhases(data.phases or ALL_PHASES)
			inst.components.fishfarmable:SetMoonPhases(ALL_MOONPHASES)
			inst.components.fishfarmable:SetSeasons(data.seasons or ALL_SEASONS)
			inst.components.fishfarmable:SetWorlds(ALL_WORLDS)
		end
	end
end

for prefab, data in pairs(FISHES) do
	AddPrefabPostInit(prefab, MakeFishPostInit(prefab, data))
end

AddSimPostInit(function()
	local registry = _G.TheFishRegistry

	if registry == nil or registry.fishes == nil then
		return
	end

	for fish, key in pairs(FISH_KEYS) do
		if registry.fishes[fish] then
			registry.fishes[key] = true
		end
	end
end)

-- Only the ones that we don't have. Their Wobster is different if the DST fish tweaks are enabled.
local IS_SHELLER = _G.IA_CONFIG ~= nil and _G.IA_CONFIG.dlcfishtweaks == 2

local REGISTRY_FISHES =
{
	IS_SHELLER
	and { prefab = "lobster", after = "wobster_sheller_land", bank = "lobster",    build = "ia_lobster_sheller",  anim = "idle",      xpos = 0, ypos = 43 }
	or  { prefab = "lobster", after = "wobster_sheller_land", bank = "ia_lobster", build = "lobster_build_color", anim = "scrapbook", xpos = 0, ypos = 46 },
}

local function InsertAfter(list, value, after)
	for i, v in ipairs(list) do
		if v == after then
			table.insert(list, i + 1, value)

			return
		end
	end

	table.insert(list, value)
end

for _, data in ipairs(REGISTRY_FISHES) do
	local fish = FISHES[data.prefab]

	if fish ~= nil and FISH_DEFS[data.prefab] == nil then
		FISH_DEFS[data.prefab] =
		{
			name       = string.upper(data.prefab),

			bank       = data.bank,
			build      = data.build,
			anim       = data.anim,

			scale      = 0.20,
			xpos       = data.xpos or -5,
			ypos       = data.ypos or 40,

			phases     = fish.phases or ALL_PHASES,
			moonphases = ALL_MOONPHASES,
			seasons    = fish.seasons or { SEASONS.AUTUMN, SEASONS.WINTER, SEASONS.SPRING, SEASONS.SUMMER },
			worlds     = { "forest", "cave" },
		}

		InsertAfter(FISH_SORT_ORDER, data.prefab, data.after)
	end
end

local VANILLA_TO_IA =
{
	[SEASONS.AUTUMN] = SEASONS.MILD,
	[SEASONS.WINTER] = SEASONS.WET,
	[SEASONS.SPRING] = SEASONS.GREEN,
	[SEASONS.SUMMER] = SEASONS.DRY,
}

local IA_SEASONS = { SEASONS.MILD, SEASONS.WET, SEASONS.GREEN, SEASONS.DRY }

local function GetIslandSeasons(list)
	local found, seasons = {}, {}

	for _, v in ipairs(list) do
		found[VANILLA_TO_IA[v] or v] = true
	end

	for _, v in ipairs(IA_SEASONS) do
		if found[v] then
			table.insert(seasons, v)
		end
	end

	return seasons
end

local REMOVED_FISHES =
{
	wobster_sheller_land          = true,
	wobster_monkeyisland_land     = true,

	kyno_roe_wobster_monkeyisland = true,
}

local function IslandRegistryPostInit(inst)
	for _, list in ipairs({ FISH_SORT_ORDER, ROE_SORT_ORDER }) do
		for i = #list, 1, -1 do
			if REMOVED_FISHES[list[i]] then
				table.remove(list, i)
			end
		end
	end

	for fish, def in pairs(FISH_DEFS) do
		def.seasons = GetIslandSeasons(def.seasons)
		def.worlds  = ISLAND_WORLDS[fish] or { "island", "volcano" }
	end
end

AddPrefabPostInit("shipwrecked",  IslandRegistryPostInit)
AddPrefabPostInit("volcanoworld", IslandRegistryPostInit)

-- The Chilled Swordfish can be caught during the Hurricane Season.
local SWORDFISH_SEASONS = { SEASONS.WINTER, SEASONS.WET }
local SWORDFISH_WORLDS  = { "cave", "island" }

AddPrefabPostInit("kyno_swordfish_blue", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.fishfarmable ~= nil then
		inst.components.fishfarmable:SetSeasons(SWORDFISH_SEASONS)
		inst.components.fishfarmable:SetWorlds(SWORDFISH_WORLDS)
	end
end)

local SWORDFISH_SHOAL_CHANCE = .15

-- Ocean fishes from us and DST, they use the same seasons from the Fish Registry.
local OCEAN_TILES =
{
	SHALLOW  = { "OCEAN_SHALLOW", "OCEAN_SHALLOW_SHORE", "OCEAN_CORAL", "OCEAN_CORAL_SHORE"                 },
	MEDIUM   = { "OCEAN_MEDIUM",  "OCEAN_MEDIUM_SHORE"                                                      },
	DEEP     = { "OCEAN_DEEP",    "OCEAN_DEEP_SHORE",    "OCEAN_SHIPGRAVEYARD", "OCEAN_SHIPGRAVEYARD_SHORE" },
	CORAL    = { "OCEAN_CORAL",  "OCEAN_CORAL_SHORE"                                                        },
	MANGROVE = { "MANGROVE",     "MANGROVE_SHORE"                                                           },
}

local function IsGlassCarpTime()
	local state = _G.TheWorld.state
	return state.isnight and (state.moonphase == "full" or state.moonphase == "glassed")
end

local function IsNightTime()
	return _G.TheWorld.state.isnight
end

-- The Kois only appear during their event.
local function IsYearOfTheEvent()
	return _G.IsAny_YearOfThe_EventActive()
end

local OCEAN_FISHES =
{
	oceanfish_pufferfish =
	{
		seasons = { SEASONS.DRY },
		weights = { SHALLOW = 1, MEDIUM = .5, DEEP = .25 },
	},

	oceanfish_sturgeon =
	{
		seasons = { SEASONS.WET, SEASONS.DRY },
		weights = { SALT = 1 }, -- Only near Salt Formations.
	},

	-- Anywhere, but only during the Full Moon.
	oceanfish_glass_carp =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .5, MEDIUM = .5, DEEP = .5, MANGROVE = .5, WATERLOGGED = .5 },
		test    = IsGlassCarpTime,
	},

	oceanfish_midnight_carp =
	{
		seasons = { SEASONS.MILD, SEASONS.WET },
		weights = { MEDIUM = .5 },
		test    = IsNightTime,
	},

	-- From DST, they live in similar depths.
	oceanfish_small_1 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .125, MEDIUM = .125 },
	},

	oceanfish_small_2 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .25, MANGROVE = .125, WATERLOGGED = .25 },
	},

	oceanfish_small_3 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .05, MEDIUM = .05, DEEP = .05 },
	},

	oceanfish_small_4 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .5, MANGROVE = .05, WATERLOGGED = .05 },
	},

	oceanfish_small_5 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .25 },
	},

	oceanfish_small_6 =
	{
		seasons = { SEASONS.MILD },
		weights = { MEDIUM = .25, MANGROVE = .25, WATERLOGGED = .5 },
	},

	oceanfish_small_7 =
	{
		seasons = { SEASONS.GREEN },
		weights = { SHALLOW = .25, MANGROVE = .25, WATERLOGGED = .5 },
	},

	oceanfish_small_8 =
	{
		seasons = { SEASONS.DRY },
		weights = { MEDIUM = .25 },
	},

	oceanfish_small_9 =
	{
		seasons = IA_SEASONS,
		weights = { CORAL = .25 },
	},

	oceanfish_medium_1 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .125, MEDIUM = .25 },
	},

	oceanfish_medium_2 =
	{
		seasons = IA_SEASONS,
		weights = { MEDIUM = .125, DEEP = .25 },
	},

	oceanfish_medium_3 =
	{
		seasons = IA_SEASONS,
		weights = { DEEP = .25 },
	},

	oceanfish_medium_4 =
	{
		seasons = IA_SEASONS,
		weights = { MEDIUM = .125, DEEP = .25 },
	},

	oceanfish_medium_5 =
	{
		seasons = IA_SEASONS,
		weights = { MEDIUM = .25, DEEP = .125 },
	},

	oceanfish_medium_6 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .125, MEDIUM = .125, DEEP = .125 },
		test    = IsYearOfTheEvent,
		event   = true,
	},

	oceanfish_medium_7 =
	{
		seasons = IA_SEASONS,
		weights = { SHALLOW = .125, MEDIUM = .125, DEEP = .125 },
		test    = IsYearOfTheEvent,
		event   = true,
	},

	oceanfish_medium_8 =
	{
		seasons = { SEASONS.WET },
		weights = { MEDIUM = .25 },
	},

	oceanfish_medium_9 =
	{
		seasons = IA_SEASONS,
		weights = { WATERLOGGED = 1 },
	},
}

local OCEAN_FISH_SHOAL_CHANCE = .4

local function IsInSeason(data)
	for _, season in ipairs(data.seasons) do
		if _G.TheWorld.state.season == season then
			return data.test == nil or data.test()
		end
	end

	return false
end

-- Our Waterlogged biomes don't have their own turf in the IA worlds, so this looks for the Great Tree Trunk.
local WATERLOGGED_RANGE = 30
local WATERLOGGED_TAGS  = { "shadecanopy" }

local function IsWaterlogged(x, y, z)
	for _, v in ipairs(_G.TheSim:FindEntities(x, y, z, WATERLOGGED_RANGE, WATERLOGGED_TAGS)) do
		if v.prefab == "watertree_pillar" then
			return true
		end
	end

	return false
end

local SALT_RANGE = 25
local SALT_TAGS  = { "ignorewalkableplatforms" }

local function IsNearSalt(x, y, z)
	for _, v in ipairs(_G.TheSim:FindEntities(x, y, z, SALT_RANGE, SALT_TAGS)) do
		if v.prefab == "saltstack" then
			return true
		end
	end

	return false
end

local function GetFishChoices(depths)
	local choices = {}

	for name, data in pairs(OCEAN_FISHES) do
		for _, depth in ipairs(depths) do
			if data.weights[depth] ~= nil and IsInSeason(data) then
				choices[name] = data.weights[depth]
			end
		end
	end

	return choices
end

local OCEANFISH_DATA = require("prefabs/oceanfishdef")

if _G.IA_CONFIG.dlcfishtweaks == 2 then
	local SCHOOLS = OCEANFISH_DATA.school

	for _, season in ipairs({ SEASONS.MILD, SEASONS.WET, SEASONS.GREEN, SEASONS.DRY }) do
		for tile, school in pairs(SCHOOLS[season] or {}) do
			SCHOOLS[season][tile] = _G.shallowcopy(school)
		end
	end

	local function AddToSchools(name, data)
		for _, season in ipairs(data.seasons) do
			for depth, weight in pairs(data.weights) do
				for _, tile in ipairs(OCEAN_TILES[depth] or {}) do
					local school = SCHOOLS[season] ~= nil and SCHOOLS[season][_G.WORLD_TILES[tile]] or nil

					if school ~= nil then
						school[name] = weight
					end
				end
			end
		end
	end

	for name, data in pairs(OCEAN_FISHES) do
		if not data.event then
			AddToSchools(name, data)
		end
	end

	local MAX_TRIES          = 5
	local SALT_SCHOOL_CHANCE = .5

	AddComponentPostInit("schoolspawner", function(self)
		local _PickSchool = UpvalueHacker.GetUpvalue(self.SpawnSchool, "PickSchool")

		if _PickSchool == nil then
			return
		end

		local function PickSchool(spawnpoint, ...)
			if not _G.HofIsIslandWorld() then
				return _PickSchool(spawnpoint, ...)
			end

			local school

			-- Picks again if that fish can't appear right now.
			for i = 1, MAX_TRIES do
				school = _PickSchool(spawnpoint, ...)

				if school ~= nil then
					break
				end
			end

			if school ~= nil and IsWaterlogged(spawnpoint:Get()) then
				local choices = GetFishChoices({ "WATERLOGGED" })
				choices.oceanfish_small_ia_1 = 1

				return OCEANFISH_DATA.fish[_G.weighted_random_choice(choices)] or school
			end

			if school ~= nil and IsInSeason(OCEAN_FISHES.oceanfish_sturgeon) and math.random() < SALT_SCHOOL_CHANCE
			and IsNearSalt(spawnpoint:Get()) then
				return OCEANFISH_DATA.fish.oceanfish_sturgeon
			end

			return school
		end

		UpvalueHacker.SetUpvalue(self.SpawnSchool, PickSchool, "PickSchool")
	end)

	-- There's no Lunar Island here.
	AddPrefabPostInit("shipwrecked", function()
		OCEANFISH_DATA.fish.oceanfish_glass_carp.schoolbiomes = nil

		for name, data in pairs(OCEAN_FISHES) do
			if data.event and data.test() then
				AddToSchools(name, data)
			end
		end
	end)
else
	for name in pairs(OCEAN_FISHES) do
		AddPrefabPostInit(name.."_inv", function(inst)
			inst.build = inst.build or "fish01" -- For the fishing animation.
		end)
	end
end

local TILE_DEPTHS = {}

for depth, tiles in pairs(OCEAN_TILES) do
	for _, tile in ipairs(tiles) do
		local id = _G.WORLD_TILES[tile]

		if id ~= nil then
			TILE_DEPTHS[id] = TILE_DEPTHS[id] or {}
			table.insert(TILE_DEPTHS[id], depth)
		end
	end
end

local function GetShoalFish(inst)
	if math.random() >= OCEAN_FISH_SHOAL_CHANCE then
		return nil
	end

	local x, y, z = inst.Transform:GetWorldPosition()

	local depths  = IsWaterlogged(x, y, z) and { "WATERLOGGED" }
	or TILE_DEPTHS[_G.TheWorld.Map:GetTileAtPoint(x, y, z)] or { "SHALLOW" }

	local choices = GetFishChoices(depths)

	if IsInSeason(OCEAN_FISHES.oceanfish_sturgeon) and IsNearSalt(x, y, z) then
		choices.oceanfish_sturgeon = OCEAN_FISHES.oceanfish_sturgeon.weights.SALT
	end

	return _G.next(choices) ~= nil and _G.weighted_random_choice(choices).."_inv" or nil
end

local function IsSwordfishTime()
	return _G.TheWorld.state.ishurricane and math.random() < SWORDFISH_SHOAL_CHANCE
end

-- It doesn't have an ocean fish, so one of the fishes from the Shoal looks like an Ice Bream until it's caught.
table.insert(Assets, Asset("ANIM", "anim/oceanfish_medium.zip"))
table.insert(Assets, Asset("ANIM", "anim/oceanfish_medium_8.zip"))

-- While sailing the fish goes straight to the inventory, there's no land for it to fall.
local function GetSailingOwner(weighable)
	local userid = weighable ~= nil and weighable.owner_userid or nil

	if userid ~= nil then
		for _, player in ipairs(_G.AllPlayers) do
			if player.userid == userid then
				return player.IsSailing ~= nil and player:IsSailing() and player.components.inventory ~= nil and player or nil
			end
		end
	end
end

local MakeSwordfish
MakeSwordfish = function(inst)
	if inst.components.oceanfishable ~= nil then
		inst.extrafishfn = MakeSwordfish -- For the Skilled Fisherman buff.

		local _makeprojectilefn = inst.components.oceanfishable.makeprojectilefn

		inst.AnimState:SetBank("oceanfish_medium")
		inst.AnimState:SetBuild("oceanfish_medium_8")

		inst.components.oceanfishable.makeprojectilefn = function(inst, ...)
			local projectile = _makeprojectilefn(inst, ...)

			if projectile == nil or projectile.components.complexprojectile == nil then
				return projectile
			end

			projectile.fish_def = nil -- They replace the projectile with this fish while sailing.

			local _onhitfn = projectile.components.complexprojectile.onhitfn

			projectile.components.complexprojectile:SetOnHit(function(inst, ...)
				local x, y, z = inst.Transform:GetWorldPosition()

				local weighable = inst.components.weighable
				local owner = GetSailingOwner(weighable)

				if owner == nil and not _G.TheWorld.Map:IsPassableAtPoint(x, y, z) then
					return _onhitfn(inst, ...)
				end

				local fish = _G.SpawnPrefab("kyno_swordfish_blue")

				if fish.components.weighable ~= nil and weighable ~= nil then
					fish.components.weighable.owner_userid = weighable.owner_userid
					fish.components.weighable.owner_name   = weighable.owner_name
				end

				fish.Transform:SetPosition(x, y, z)

				if owner ~= nil then
					owner.components.inventory:GiveItem(fish, nil, inst:GetPosition())
				elseif fish.components.inventoryitem ~= nil then
					fish.components.inventoryitem:SetLanded(true, false)
					fish.components.inventoryitem:MakeMoistureAtLeast(TUNING.MAX_WETNESS)
					fish.components.inventoryitem.ondropfn(fish)
				end

				inst:Remove()
			end)

			return projectile
		end
	end
end

AddPrefabPostInit("fishinhole", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.fishable ~= nil then
		local _getfishfn = inst.components.fishable.getfishfn

		inst.components.fishable:SetGetFishFn(function(inst, ...)
			return IsSwordfishTime() and "kyno_swordfish_blue" or GetShoalFish(inst)
			or (_getfishfn ~= nil and _getfishfn(inst, ...)) or nil
		end)
	elseif inst.components.childspawner ~= nil then
		local _onspawned = inst.components.childspawner.onspawned

		inst.components.childspawner:SetSpawnedFn(function(inst, child, ...)
			if child ~= nil and IsSwordfishTime() then
				MakeSwordfish(child)
			end

			if _onspawned ~= nil then
				_onspawned(inst, child, ...)
			end
		end)
	end
end)

local POND_FISHES =
{
	[SEASONS.AUTUMN] = "oceanfish_small_ia_1_inv_tidalpool", -- Same as their Tidal Pools, the other one has no build.
	[SEASONS.WINTER] = "pondneon_quattro",
	[SEASONS.SPRING] = "pondpierrot_fish",
	[SEASONS.SUMMER] = "pondpurple_grouper",
}

AddPrefabPostInit("kyno_meadowisland_pond", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if _G.TheWorld:HasTag("island") and inst.components.fishable ~= nil then
		local _getfishfn = inst.components.fishable.getfishfn

		inst.components.fishable:SetGetFishFn(function(inst, ...)
			return POND_FISHES[_G.HofGetSeason()] or (_getfishfn ~= nil and _getfishfn(inst, ...)) or nil
		end)
	end
end)

local WATERLOGGED_TRAWL_CHANCE = TUNING.KYNO_WATERLOGGED_TRAWL_CHANCE
local SALT_TRAWL_CHANCE        = TUNING.KYNO_SALTFORMATION_TRAWL_CHANCE

-- Skilled Fisherman buff for the Trawl Net.
AddComponentPostInit("boattrawler", function(self)
	local _TrawlLoot = self.TrawlLoot

	function self:TrawlLoot(loot, ...)
		local sailor = self.sailor

		if sailor ~= nil and sailor.tagvar_skilledfisherman and loot ~= nil then
			local items = {}

			for _, item in pairs(loot) do
				table.insert(items, item)

				-- Only the ones that were just caught, otherwise fishes dropped by players could be duplicated.
				if item:IsValid() and item:HasTag("fishfarmable") and item:GetTimeAlive() <= 0 then
					table.insert(items, _G.SpawnPrefab(item.prefab))

					if _G.TryLuckRoll(sailor, TUNING.KYNO_FISHINGBUFF_EXTRA_FISH_CHANCE, _G.HofLuckFormulas.SkilledFisherman) then
						table.insert(items, _G.SpawnPrefab(item.prefab))
					end
				end
			end

			loot = items
		end

		return _TrawlLoot(self, loot, ...)
	end

	-- There may be no Shoals near the Waterlogged biomes and Salt Formations.
	if _G.IA_CONFIG.dlcfishtweaks ~= 2 then
		local _GenerateLootPrefab = self.GenerateLootPrefab

		function self:GenerateLootPrefab(...)
			if self.sailor ~= nil and math.random() < WATERLOGGED_TRAWL_CHANCE and _G.HofIsIslandWorld()
			and IsWaterlogged(self.sailor.Transform:GetWorldPosition()) then
				return "oceanfish_medium_9_inv"
			end

			if self.sailor ~= nil and math.random() < SALT_TRAWL_CHANCE and _G.HofIsIslandWorld()
			and IsInSeason(OCEAN_FISHES.oceanfish_sturgeon) and IsNearSalt(self.sailor.Transform:GetWorldPosition()) then
				return "oceanfish_sturgeon_inv"
			end

			return _GenerateLootPrefab(self, ...)
		end
	end
end)