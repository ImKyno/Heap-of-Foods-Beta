local _G          = GLOBAL
local require     = _G.require
local WORLD_TILES = _G.WORLD_TILES

-- I don't know why but there's a bug when "EnableModError()" is enabled that prevents
-- you from even launching a server with the mod enabled. This seems to solve the issue (?)
if WORLD_TILES.HOF_FIELDS ~= nil or WORLD_TILES.HOF_TIDALMARSH ~= nil then
	return
end

-- Land Tiles.
AddTile("HOF_FIELDS", "LAND",
	{
		ground_name 	= "HOF Fields",
		old_static_id   = 65,
	},
	{
		name            = "jungle",
		noise_texture   = "levels/textures/hof/fields_noise.tex",
		runsound        = "dontstarve/movement/run_grass",
		walksound       = "dontstarve/movement/walk_grass",
		mudsound        = "dontstarve/movement/run_mud",
		snowsound       = "dontstarve/movement/run_snow",
		hard            = false,
	},
	{
		name            = "map_edge",
		noise_texture   = "levels/textures/hof/fields_mini.tex",
	},
	{
		name            = "fields",
		anim            = "fields",
		bank_build      = "kyno_turfs_hof",
		pickupsound     = "vegetation_grassy",
	}
)

AddTile("HOF_TIDALMARSH", "LAND",
	{
		ground_name     = "HOF Tidal Marsh",
		old_static_id   = 80,
	},
	{
		name            = "tidalmarsh",
		noise_texture   = "levels/textures/hof/tidalmarsh_noise.tex",
		runsound        = "dontstarve/movement/run_marsh",
		walksound       = "dontstarve/movement/walk_marsh",
		mudsound        = "dontstarve/movement/run_mud",
		snowsound       = "dontstarve/movement/run_snow",
		hard            = false,
	},
	{
		name            = "map_edge",
		noise_texture   = "levels/textures/hof/tidalmarsh_mini.tex",
	},
	{
		name            = "tidalmarsh",
		anim            = "tidalmarsh",
		bank_build      = "kyno_turfs_hof",
		pickupsound     = "squidgy",
	}
)

-- PARKFIELD and CITYSTONE already exists, we are just making an inventory item for them.
local GROUND_TURFS =
{
	[WORLD_TILES.QUAGMIRE_PARKFIELD] = "turf_pinkpark",
	[WORLD_TILES.QUAGMIRE_CITYSTONE] = "turf_stonecity",
}

require("worldtiledefs").turf[WORLD_TILES.QUAGMIRE_PARKFIELD] =
{
	name        = "pinkpark",
	anim        = "pinkpark",
	bank_build  = "kyno_turfs_hof",
	pickupsound = "vegetation_grassy",
}

require("worldtiledefs").turf[WORLD_TILES.QUAGMIRE_CITYSTONE] =
{
	name        = "stonecity",
	anim        = "stonecity",
	bank_build  = "kyno_turfs_hof",
	pickupsound = "rock",
	hard        = true,
	roadways    = true,
}

-- It sounds like a carpet by default.
for _, data in ipairs(require("worldtiledefs").ground) do
	if data[1] == WORLD_TILES.QUAGMIRE_PARKFIELD then
		data[2].runsound  = "dontstarve/movement/run_grass"
		data[2].walksound = "dontstarve/movement/walk_grass"
	end
end

ChangeTileRenderOrder(WORLD_TILES.QUAGMIRE_PARKFIELD,        WORLD_TILES.DECIDUOUS,      true)
ChangeTileRenderOrder(WORLD_TILES.QUAGMIRE_CITYSTONE,        WORLD_TILES.ROCKY,          true)
ChangeTileRenderOrder(WORLD_TILES.HOF_TIDALMARSH,            WORLD_TILES.MARSH,          true)
ChangeTileRenderOrder(WORLD_TILES.HOF_FIELDS,                WORLD_TILES.DECIDUOUS,      true)

-- To match The Architect Pack and Not Enough Turfs.
if WORLD_TILES.TIDALMARSH ~= nil and WORLD_TILES.FIELDS ~= nil and
WORLD_TILES.SWIRLGRASSMONO ~= nil and WORLD_TILES.PINKSTONE ~= nil then
	ChangeTileRenderOrder(WORLD_TILES.QUAGMIRE_PARKFIELD, WORLD_TILES.SWIRLGRASSMONO, true)
	ChangeTileRenderOrder(WORLD_TILES.QUAGMIRE_CITYSTONE, WORLD_TILES.PINKSTONE,      true)
	ChangeTileRenderOrder(WORLD_TILES.HOF_TIDALMARSH,     WORLD_TILES.TIDALMARSH,     true)
	ChangeTileRenderOrder(WORLD_TILES.HOF_FIELDS,         WORLD_TILES.FIELDS,         true)
end