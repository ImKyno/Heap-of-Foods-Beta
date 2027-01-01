local _G              = GLOBAL
local require         = _G.require
local STRINGS         = _G.STRINGS
local SEASONS         = _G.SEASONS
local FishFarmable    = require("components/fishfarmable")
local REGISTRY        = require("prefabs/k_fishregistrydefs")
local FISH_DEFS       = REGISTRY.FISHREGISTRY_FISH_DEFS
local FISH_SORT_ORDER = REGISTRY.FISH_SORT_ORDER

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

-- Every fish that works on the Surface also works on the Island and Volcano.
local _IsWorldValid = FishFarmable.IsWorldValid

function FishFarmable:IsWorldValid(...)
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

-- Live fishes share the prefab with the dead ones if the DST fish tweaks are disabled.
if _G.IA_CONFIG ~= nil and _G.IA_CONFIG.dlcfishtweaks == 0 then
	FISHES.fish_tropical  = TROPICALFISH
	FISHES.neon_quattro   = NEONFISH
	FISHES.pierrot_fish   = PIERROTFISH
	FISHES.purple_grouper = GROUPER
end

local function GetFishKey(inst)
	return inst.prefab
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

local REGISTRY_FISHES =
{
	{ prefab = "pondfish_tropical",                  after = "kyno_tropicalfish",        bank = "fish_tropical",    build = "fish_tropical",        anim = "idle",        xpos = -9 },
	{ prefab = "oceanfish_small_ia_1_inv",           after = "pondfish_tropical",        bank = "oceanfish_small",  build = "oceanfish_small_ia_1", anim = "flop_pst",    xpos = 0  },
	{ prefab = "oceanfish_small_ia_1_inv_tidalpool", after = "oceanfish_small_ia_1_inv", bank = "oceanfish_small",  build = "oceanfish_small_ia_1", anim = "flop_pst",    xpos = 0  },
	{ prefab = "pondneon_quattro",                   after = "kyno_neonfish",            bank = "fish5",            build = "fish5",                anim = "idle"                   },
	{ prefab = "pondpierrot_fish",                   after = "kyno_pierrotfish",         bank = "fish4",            build = "fish4",                anim = "idle"                   },
	{ prefab = "pondpurple_grouper",                 after = "kyno_grouper",             bank = "fish3",            build = "fish3",                anim = "idle"                   },
	{ prefab = "jellyfish",                          after = "kyno_jellyfish",           bank = "jellyfish",        build = "jellyfish",            anim = "idle_ground", ypos = 49 },
	{ prefab = "rainbowjellyfish",                   after = "kyno_jellyfish_rainbow",   bank = "rainbowjellyfish", build = "rainbowjellyfish",     anim = "idle_ground", ypos = 49 },
	{ prefab = "lobster",                            after = "wobster_sheller_land",     bank = "ia_lobster",       build = "lobster_build",        anim = "idle"                   },
}

-- Depending on their config the Tropical Fish is either a pond fish or an ocean fish.
if _G.IA_CONFIG ~= nil then
	local tweaks = _G.IA_CONFIG.dlcfishtweaks

	for i = #REGISTRY_FISHES, 1, -1 do
		local data = REGISTRY_FISHES[i]

		if tweaks == 0 then
			if string.sub(data.prefab, 1, 9) == "oceanfish" then
				table.remove(REGISTRY_FISHES, i)
			elseif string.sub(data.prefab, 1, 4) == "pond" then
				data.prefab = data.prefab == "pondfish_tropical" and "fish_tropical" or string.sub(data.prefab, 5)
			end
		elseif tweaks == 2 then
			if data.prefab == "pondfish_tropical" then
				table.remove(REGISTRY_FISHES, i)
			elseif data.prefab == "oceanfish_small_ia_1_inv" then
				data.after = "kyno_tropicalfish"
			end
		elseif string.sub(data.prefab, 1, 9) == "oceanfish" then
			table.remove(REGISTRY_FISHES, i)
		end
	end
end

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
			seasons    = fish.seasons or ALL_SEASONS,
			worlds     = ALL_WORLDS,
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

local function Contains(list, value)
	for _, v in ipairs(list) do
		if v == value then
			return true
		end
	end

	return false
end

for _, def in pairs(FISH_DEFS) do
	if Contains(def.worlds, "forest") and not Contains(def.worlds, "island") then
		local worlds = {} -- This table is shared between them, don't change the original.

		for _, v in ipairs(def.worlds) do
			table.insert(worlds, v)
		end

		table.insert(worlds, "island")
		table.insert(worlds, "volcano")

		def.worlds = worlds

		-- There's only space for a few icons. All four seasons means that any season is fine.
		if #def.seasons < 4 then
			local seasons = {}

			for _, v in ipairs(def.seasons) do
				table.insert(seasons, v)
			end

			for _, v in ipairs(def.seasons) do
				if VANILLA_TO_IA[v] ~= nil and not Contains(seasons, VANILLA_TO_IA[v]) then
					table.insert(seasons, VANILLA_TO_IA[v])
				end
			end

			def.seasons = seasons
		end
	end
end

-- The Chilled Swordfish can be caught during the Hurricane Season.
local SWORDFISH_SEASONS = { SEASONS.WINTER, SEASONS.WET }
local SWORDFISH_WORLDS  = { "cave", "island" } -- No volcano, too hot in there!

FISH_DEFS.kyno_swordfish_blue.seasons = SWORDFISH_SEASONS
FISH_DEFS.kyno_swordfish_blue.worlds  = SWORDFISH_WORLDS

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

-- Our ocean fishes, they use the same seasons from the Fish Registry.
local OCEAN_TILES =
{
	SHALLOW = { "OCEAN_SHALLOW", "OCEAN_SHALLOW_SHORE", "OCEAN_CORAL", "OCEAN_CORAL_SHORE"                 },
	MEDIUM  = { "OCEAN_MEDIUM",  "OCEAN_MEDIUM_SHORE"                                                      },
	DEEP    = { "OCEAN_DEEP",    "OCEAN_DEEP_SHORE",    "OCEAN_SHIPGRAVEYARD", "OCEAN_SHIPGRAVEYARD_SHORE" },
}

local function IsGlassCarpTime()
	local state = _G.TheWorld.state
	return state.isnight and (state.moonphase == "full" or state.moonphase == "glassed")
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
		weights = { MEDIUM  = .25, DEEP   = .5 },
	},

	oceanfish_glass_carp =
	{
		seasons = { SEASONS.MILD, SEASONS.WET, SEASONS.GREEN, SEASONS.DRY },
		weights = { SHALLOW = .5, MEDIUM = .5, DEEP = .5 },
		test    = IsGlassCarpTime,
	},
}

local OCEAN_FISH_SHOAL_CHANCE = .15

local function IsInSeason(data)
	for _, season in ipairs(data.seasons) do
		if _G.TheWorld.state.season == season then
			return data.test == nil or data.test()
		end
	end

	return false
end

local OCEANFISH_DATA = require("prefabs/oceanfishdef")

if _G.IA_CONFIG.dlcfishtweaks == 2 then
	local SCHOOLS = OCEANFISH_DATA.school

	for _, season in ipairs({ SEASONS.MILD, SEASONS.WET, SEASONS.GREEN, SEASONS.DRY }) do
		for tile, school in pairs(SCHOOLS[season] or {}) do
			SCHOOLS[season][tile] = _G.shallowcopy(school)
		end
	end

	for name, data in pairs(OCEAN_FISHES) do
		for _, season in ipairs(data.seasons) do
			for depth, weight in pairs(data.weights) do
				for _, tile in ipairs(OCEAN_TILES[depth]) do
					local school = SCHOOLS[season] ~= nil and SCHOOLS[season][_G.WORLD_TILES[tile]] or nil

					if school ~= nil then
						school[name] = weight
					end
				end
			end
		end
	end

	-- There's no Lunar Island here.
	AddPrefabPostInit("shipwrecked", function()
		OCEANFISH_DATA.fish.oceanfish_glass_carp.schoolbiomes = nil
	end)
else
	for name in pairs(OCEAN_FISHES) do
		AddPrefabPostInit(name.."_inv", function(inst)
			inst.build = inst.build or "fish01" -- For the fishing animation.
		end)
	end
end

local function GetShoalFish()
	local choices = {}

	for name, data in pairs(OCEAN_FISHES) do
		if IsInSeason(data) then
			table.insert(choices, name.."_inv")
		end
	end

	return #choices > 0 and math.random() < OCEAN_FISH_SHOAL_CHANCE and choices[math.random(#choices)] or nil
end

local function IsSwordfishTime()
	return _G.TheWorld.state.ishurricane and math.random() < SWORDFISH_SHOAL_CHANCE
end

-- It doesn't have an ocean fish, so one of the fishes from the Shoal looks like an Ice Bream until it's caught.
table.insert(Assets, Asset("ANIM", "anim/oceanfish_medium.zip"))
table.insert(Assets, Asset("ANIM", "anim/oceanfish_medium_8.zip"))

local function MakeSwordfish(inst)
	if inst.components.oceanfishable ~= nil then
		local _makeprojectilefn = inst.components.oceanfishable.makeprojectilefn

		inst.AnimState:SetBank("oceanfish_medium")
		inst.AnimState:SetBuild("oceanfish_medium_8")

		inst.components.oceanfishable.makeprojectilefn = function(inst, ...)
			local projectile = _makeprojectilefn(inst, ...)

			if projectile == nil or projectile.components.complexprojectile == nil then
				return projectile
			end

			local _onhitfn = projectile.components.complexprojectile.onhitfn

			projectile.components.complexprojectile:SetOnHit(function(inst, ...)
				local x, y, z = inst.Transform:GetWorldPosition()

				if not _G.TheWorld.Map:IsPassableAtPoint(x, y, z) then
					return _onhitfn(inst, ...)
				end

				local fish = _G.SpawnPrefab("kyno_swordfish_blue")
				local weighable = inst.components.weighable

				if fish.components.weighable ~= nil and weighable ~= nil then
					fish.components.weighable.owner_userid = weighable.owner_userid
					fish.components.weighable.owner_name   = weighable.owner_name
				end

				fish.Transform:SetPosition(x, y, z)

				if fish.components.inventoryitem ~= nil then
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
			return IsSwordfishTime() and "kyno_swordfish_blue" or GetShoalFish()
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