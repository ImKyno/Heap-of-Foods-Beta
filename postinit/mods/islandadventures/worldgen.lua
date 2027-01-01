-- Island Adventures always load before us, so all of their functions are already available.
local _G                = GLOBAL
local require           = _G.require
local WORLD_TILES       = _G.WORLD_TILES
local Layouts           = require("map/layouts").Layouts
local StaticLayout      = require("map/static_layout")

require("map/network")
require("map/terrain")

local forest_map        = require("map/forest_map")
local terrain           = _G.terrain

local MAX_RETRIES       = 4
local MIN_WATERLOGGED   = 5
local MAX_WATERLOGGED   = 7
local MIN_SALT          = 5
local MAX_SALT          = 7
local FISHBONE_CHANCE   = 0.35 -- Chance to move the Fishbone to the Seaside Island.
local state             = { retries = 0 }

local function IsIslands()
	return state.prefab == "shipwrecked"
end

local function MakeIslandGrounds(grounds, swaps)
	local new_grounds = {}

	for k, tile in pairs(grounds) do
		new_grounds[k] = swaps ~= nil and swaps[tile] or _G.IsOceanTile(tile) and WORLD_TILES.IMPASSABLE or tile
	end

	return new_grounds
end

local function MakeIslandLayout(name, tile_swaps, prefab_swaps)
	local original = Layouts[name]

	if original == nil then
		if TUNING.HOF_DEBUG_MODE then
			print("Heap of Foods Mod - Island Adventures: Layout not found:", name)
		end

		return
	end

	local layout = _G.deepcopy(original)
	layout.ground_types = MakeIslandGrounds(original.ground_types, tile_swaps)

	if prefab_swaps ~= nil then
		local objects = {}

		for prefab, data in pairs(layout.layout) do
			local new_prefab = prefab_swaps[prefab]

			if new_prefab == nil then
				new_prefab = prefab
			end

			if new_prefab then
				objects[new_prefab] = objects[new_prefab] or {}

				for _, v in ipairs(data) do
					v.original_prefab = nil
					table.insert(objects[new_prefab], v)
				end
			end
		end

		layout.layout = objects
	end

	Layouts["HofIA_"..name] = layout
end

local OCEAN_SWAPS =
{
	bullkelp_plant         = "seaweed_planted",
	kyno_jellyfish_spawner = "jellyfish_spawner",
	kyno_ocean_wreck       = "shipwreck",
	kyno_seaweeds_ocean    = "seaweed_planted",
	kyno_swordfish_spawner = "swordfish_spawner",
	seastack               = "rock_coral",
	sunkenchest            = "luggagechest",
}

MakeIslandLayout("SerenityIsland")

-- This one has its own setpiece. There is a Mangrove where the Sea Stacks used to be.
Layouts["HofIA_MeadowIsland"] = StaticLayout.Get("map/static_layouts/hof_meadowisland_ia",
{
	start_mask   = Layouts["MeadowIsland"].start_mask,
	fill_mask    = Layouts["MeadowIsland"].fill_mask,
	add_topology = Layouts["MeadowIsland"].add_topology,
})
Layouts["HofIA_MeadowIsland"].ground_types =
{
	WORLD_TILES.IMPASSABLE,     -- 1
	WORLD_TILES.BEACH,          -- 2
	_G.MEADOWISLAND_GROUNDS[3], -- 3
	WORLD_TILES.TIDALMARSH,     -- 4
	WORLD_TILES.ROAD,           -- 5
	WORLD_TILES.FARMING_SOIL,   -- 6
	WORLD_TILES.FOREST,         -- 7
	WORLD_TILES.MANGROVE,       -- 8
}

MakeIslandLayout("FruitTreeShop",
{
	[WORLD_TILES.DECIDUOUS]     = WORLD_TILES.JUNGLE,
	[WORLD_TILES.FOREST]        = WORLD_TILES.JUNGLE,
	[WORLD_TILES.GRASS]         = WORLD_TILES.JUNGLE,
},
{
	catcoonden                  = "beebox",
	deciduoustree_tall          = "jungletree",
})

-- The Bee Box is already full.
for _, v in ipairs(Layouts["HofIA_FruitTreeShop"].layout.beebox or {}) do
	v.properties = { data = { harvestable = { produce = 6 } } }
end

MakeIslandLayout("DinaMemorial",
{
	[WORLD_TILES.FOREST]        = WORLD_TILES.JUNGLE,
},
{
	berrybush                   = "berrybush2",
	evergreen_normal            = "jungletree",
	evergreen_short             = "jungletree",
	evergreen_tall              = "jungletree",
})

MakeIslandLayout("ContributorsGarden",
{
	[WORLD_TILES.GRASS]         = WORLD_TILES.MEADOW,
},
{
	wall_stone                  = "wall_limestone",
})

-- There is always a treasure near Pipton and Marcus.
local TREASURE_LAYOUTS =
{
	"HofIA_FruitTreeShop",
	"HofIA_MeadowIsland",
}

local TREASURE_BLOCKERS =
{
	kyno_deciduousforest_shop = 2,
	kyno_meadowisland_pond    = 1.5,
	kyno_meadowisland_shop    = 2,
	slow_farmplot             = 1.5,
}

local TREASURE_TILES =
{
	[WORLD_TILES.JUNGLE]         = true,
	[_G.MEADOWISLAND_GROUNDS[3]] = true,
}

local function IsTreasureTile(layout, x, y)
	local size = #layout.ground
	local row  = layout.ground[math.floor(y + size / 2) + 1]
	local tile = row ~= nil and row[math.floor(x + size / 2) + 1] or nil

	return tile ~= nil and TREASURE_TILES[layout.ground_types[tile]]
end

local function CanPlaceTreasure(layout, x, y)
	for i = -.5, .5 do
		for j = -.5, .5 do
			if not IsTreasureTile(layout, x + i, y + j) then
				return false
			end
		end
	end

	for prefab, objects in pairs(layout.layout) do
		local range = TREASURE_BLOCKERS[prefab] or .4

		for _, v in ipairs(objects) do
			if prefab ~= "buriedtreasure" and (v.x - x) ^ 2 + (v.y - y) ^ 2 < range * range then
				return false
			end
		end
	end

	return true
end

local function PlaceTreasures()
	for _, name in ipairs(TREASURE_LAYOUTS) do
		local layout = Layouts[name]
		local size   = #layout.ground / 2
		local spots  = {}

		for x = .25 - size, size, .5 do
			for y = .25 - size, size, .5 do
				if CanPlaceTreasure(layout, x, y) then
					table.insert(spots, { x = x, y = y, properties = { data = { hof_treasure = true } } })
				end
			end
		end

		layout.layout.buriedtreasure = #spots > 0 and { spots[math.random(#spots)] } or nil
	end
end

local OCEAN_SETPIECES =
{
	"hof_oceansetpiece_crates",
	"hof_oceansetpiece_crates2",
	"hof_oceansetpiece_seaweeds",
	"hof_oceansetpiece_taroroot",
	"hof_oceansetpiece_waterycress",
	"hof_oceansetpiece_graveyard1",
	"hof_oceansetpiece_graveyard2",
}

for _, name in ipairs(OCEAN_SETPIECES) do
	MakeIslandLayout(name, nil, OCEAN_SWAPS)
end

local SALT_SETPIECES =
{
	"BrinePool1",
	"BrinePool2",
	"BrinePool3",
}

-- Puffernauts guard the Salt Formations instead of Cookie Cutters.
local MAX_PUFFERNAUTS = 3

for _, name in ipairs(SALT_SETPIECES) do
	MakeIslandLayout(name, nil, { cookiecutter_spawner = "kyno_puffermonster_spawner" })

	local layout = Layouts["HofIA_"..name]
	local spawners = layout ~= nil and layout.layout.kyno_puffermonster_spawner or {}

	while #spawners > MAX_PUFFERNAUTS do
		table.remove(spawners)
	end
end

-- Same as the Waterlogged biome, but with some Lotus and Bioluminescence instead of Fireflies.
local function LotusArea()
	local stuff = { "oceantree", "oceanvine", "oceanvine_deco" }

	local function AddSome(prefab, amount, chance)
		for i = 1, amount do
			if math.random() < chance then
				table.insert(stuff, prefab)
			end
		end
	end

	AddSome("oceantree",               6, 0.1)
	AddSome("oceanvine",               1, 0.2)
	AddSome("oceanvine_deco",          3, 0.3)
	AddSome("oceanvine_cocoon",        2, 0.3)
	AddSome("watertree_root",          3, 0.3)
	AddSome("kyno_lotus_ocean",        2, 0.4)
	AddSome("bioluminescence",         6, 0.4)
	AddSome("bioluminescence_spawner", 1, 0.3)

	return stuff
end

local WATERLOGGED =
{
	"Waterlogged1",
	"Waterlogged2",
	"Waterlogged3",
}

for _, name in ipairs(WATERLOGGED) do
	MakeIslandLayout(name)

	if Layouts["HofIA_"..name] ~= nil then
		Layouts["HofIA_"..name].areas = { treearea = LotusArea }
	end
end

local function AddTopology(layout, left, top, size, map_width, map_height)
	local topology = state.topology
	local add_topology = layout.add_topology

	if topology == nil or topology.nodes == nil or add_topology == nil then
		return
	end

	local TILE_SCALE = _G.TILE_SCALE
	local x = left * TILE_SCALE - (map_width * 0.5 * TILE_SCALE)
	local y = top * TILE_SCALE - (map_height * 0.5 * TILE_SCALE)
	local length = size * TILE_SCALE
	local index = #topology.ids + 1

	topology.ids[index] = add_topology.room_id
	topology.story_depths[index] = 0

	topology.nodes[index] =
	{
		area       = length * length,
		c          = 1,
		cent       = { x + length / 2, y + length / 2 },
		neighbours = {},
		poly       = { { x, y }, { x + length, y }, { x + length, y + length }, { x, y + length } },
		tags       = add_topology.tags,
		type       = add_topology.node_type or _G.NODE_TYPE.Default,
		x          = x + length / 2,
		y          = y + length / 2,
		validedges = {},
	}

	for tx = left, left + size do
		for ty = top, top + size do
			_G.WorldSim:SetTileNodeId(tx, ty, index)
		end
	end
end

local function GetBlockedTiles(width, height)
	if state.tiles == nil then
		local WorldSim = _G.WorldSim

		state.tiles = {}

		for x = 0, width - 1 do
			state.tiles[x] = {}

			for y = 0, height - 1 do
				state.tiles[x][y] = (WorldSim:GetTile(x, y) ~= WORLD_TILES.IMPASSABLE
				or WorldSim:IsTileReserved(x, y)) and 1 or 0
			end
		end
	end

	return state.tiles
end

local function MakeBlockedMap(width, height)
	local tiles = GetBlockedTiles(width, height)
	local map = { [-1] = {} }

	for y = -1, height - 1 do
		map[-1][y] = 0
	end

	for x = 0, width - 1 do
		local column, previous, blocked = { [-1] = 0 }, map[x - 1], tiles[x]

		for y = 0, height - 1 do
			column[y] = blocked[y] + previous[y] + column[y - 1] - previous[y - 1]
		end

		map[x] = column
	end

	return map
end

local function FindPosition(blocked, width, height, size, edge)
	local found, amount = nil, 0

	for x = edge, width - edge - size do
		for y = edge, height - edge - size do
			local x2, y2 = x + size - 1, y + size - 1

			if blocked[x2][y2] - blocked[x - 1][y2] - blocked[x2][y - 1] + blocked[x - 1][y - 1] == 0 then
				amount = amount + 1

				if math.random(amount) == 1 then
					found = { x, y }
				end
			end
		end
	end

	return found
end

local function PlaceIsland(name, margins, add_entity)
	local WorldSim = _G.WorldSim
	local obj_layout = require("map/object_layout")

	if Layouts[name] == nil then
		return false
	end

	local width, height = WorldSim:GetWorldSize()
	local edge = (TUNING.MAPWRAPPER_WARN_RANGE or 14) + 8
	local blocked = MakeBlockedMap(width, height)
	local layout = obj_layout.LayoutForDefinition(name)
	local size = #layout.ground

	for _, margin in ipairs(margins) do
		local total = size + margin * 2
		local position = FindPosition(blocked, width, height, total, edge)

		if position ~= nil then
			local left, top = position[1] + margin, position[2] + margin
			local prefabs = obj_layout.ConvertLayoutToEntitylist(layout)

			local ignore_filter = _G.SpawnUtil.GetShouldIgnoreFilter()
			_G.SpawnUtil.SetShouldIgnoreFilter(true)

			obj_layout.ReserveAndPlaceLayout("POSITIONED", layout, prefabs, add_entity, { left - 1, top - 1 })

			_G.SpawnUtil.SetShouldIgnoreFilter(ignore_filter)

			for x = position[1], position[1] + total - 1 do
				for y = position[2], position[2] + total - 1 do
					WorldSim:ReserveTile(x, y)
					state.tiles[x][y] = 1
				end
			end

			AddTopology(layout, left, top, size, width, height)

			if TUNING.HOF_DEBUG_MODE then
				print(string.format("Heap of Foods Mod - Island Adventures: Placed %s at (%d, %d) with margin %d.",
				name, left, top, margin))
			end

			return true
		end
	end

	if TUNING.HOF_DEBUG_MODE then
		print("Heap of Foods Mod - Island Adventures: Couldn't find a place for "..name)
	end

	return false
end

local function PlaceIslands(add_entity)
	for _, name in ipairs({ "MeadowIsland", "SerenityIsland" }) do
		if not PlaceIsland("HofIA_"..name, { 8, 6, 4, 2 }, add_entity) then
			state.missing = true

			if state.retries < MAX_RETRIES then
				return
			end
		end
	end

	for i = 1, math.random(MIN_WATERLOGGED, MAX_WATERLOGGED) do
		PlaceIsland("HofIA_"..WATERLOGGED[math.random(#WATERLOGGED)], { 6, 4, 2 }, add_entity)
	end

	for i = 1, math.random(MIN_SALT, MAX_SALT) do
		PlaceIsland("HofIA_"..SALT_SETPIECES[math.random(#SALT_SETPIECES)], { 5, 3, 1 }, add_entity)
	end

	for _, name in ipairs(OCEAN_SETPIECES) do
		for i = 1, math.random(TUNING.HOF_MIN_OCEANSETPIECES, TUNING.HOF_MAX_OCEANSETPIECES) do
			PlaceIsland("HofIA_"..name, { 6, 3, 1 }, add_entity)
		end
	end
end

local function HookWaterSetPieces()
	if state.hooked or _G.rawget(_G, "PlaceWaterSetPieces") == nil then
		return
	end

	state.hooked = true

	local _PlaceWaterSetPieces = _G.PlaceWaterSetPieces

	_G.PlaceWaterSetPieces = function(set_pieces, add_entity, checkFn, ...)
		local ret = { _PlaceWaterSetPieces(set_pieces, add_entity, checkFn, ...) }

		if IsIslands() and not state.placed then
			state.placed = true
			PlaceIslands(add_entity)
		end

		return _G.unpack(ret)
	end
end

local _SaveEncode = _G.Graph.SaveEncode

function _G.Graph:SaveEncode(map, encoded, ...)
	if IsIslands() and state.topology == nil then
		state.topology = encoded
	end

	return _SaveEncode(self, map, encoded, ...)
end

local _GlobalPostPopulate = _G.Graph.GlobalPostPopulate

function _G.Graph:GlobalPostPopulate(entities, ...)
	local is_root = IsIslands() and not state.populated

	if is_root then
		state.populated = true
	end

	local ret = { _GlobalPostPopulate(self, entities, ...) }

	if is_root and entities ~= nil then
		local fishbone = entities["packim_fishbone"]
		local marker = entities["kyno_packimbaggims_fishbone_marker"]

		if fishbone ~= nil and fishbone[1] ~= nil and marker ~= nil and marker[1] ~= nil and math.random() < FISHBONE_CHANCE then
			fishbone[1].x = marker[1].x
			fishbone[1].z = marker[1].z
		end

		local shop = entities["kyno_deciduousforest_shop"]

		if shop == nil or shop[1] == nil then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Island Adventures: Couldn't find a place for Partitio's Warehouse")
			end

			state.missing = true
		end

		local garden = entities["kyno_contributors_marker"]

		if garden == nil or garden[1] == nil then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Island Adventures: Couldn't find a place for the Contributors Garden")
			end

			state.missing = true
		end
	end

	return _G.unpack(ret)
end

AddTaskSetPreInitAny(function(tasksetdata)
	if tasksetdata.location == "shipwrecked" then
		tasksetdata.water_prefill_setpieces = tasksetdata.water_prefill_setpieces or {}
	end
end)

local _Generate = forest_map.Generate

forest_map.Generate = function(prefab, ...)
	state.prefab    = prefab
	state.topology  = nil
	state.tiles     = nil
	state.placed    = nil
	state.missing   = nil
	state.populated = nil

	if IsIslands() then
		PlaceTreasures()

		require("map/water")
		HookWaterSetPieces()
	end

	local save = _Generate(prefab, ...)

	if IsIslands() and save ~= nil and state.missing then
		if state.retries < MAX_RETRIES then
			state.retries = state.retries + 1

			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Island Adventures: Some islands are missing, generating the world again...")
			end

			return nil
		end

		if TUNING.HOF_DEBUG_MODE then
			print("Heap of Foods Mod - Island Adventures: Some islands are missing, but the world will be used anyway.")
		end
	end

	return save
end

AddGlobalClassPostConstruct("map/storygen", "Story", function(self)
	for _, tag in ipairs({ "FruitTreeShop_Spawner", "ContributorsGarden_Spawner", "DinaMemorial_Spawner" }) do
		local _Tag = self.map_tags.Tag[tag]

		if _Tag ~= nil then
			self.map_tags.Tag[tag] = function(...)
				local tag_type, name = _Tag(...)

				if IsIslands() and name ~= nil and Layouts["HofIA_"..name] ~= nil then
					name = "HofIA_"..name
				end

				return tag_type, name
			end
		end
	end
end)

local PARTITIO_ROOMS =
{
	"Jungle",
	"JungleDense",
	"JungleFlower",
	"JungleNoBerry",
	"JungleNoFlowers",
	"JungleNoMushroom",
	"JungleNoRock",
	"JungleShroomin",
	"JungleSparse",
}

for _, name in ipairs(PARTITIO_ROOMS) do
	AddRoomPreInit(name, function(room)
		room.tags = room.tags or {}
		table.insert(room.tags, "FruitTreeShop_Spawner")
	end)
end

local CONTRIBUTORS_ROOMS =
{
	"MeadowBees",
	"MeadowBerries",
	"MeadowCarroty",
	"MeadowMandrake",
	"NoOxMeadow",
}

for _, name in ipairs(CONTRIBUTORS_ROOMS) do
	AddRoomPreInit(name, function(room)
		room.tags = room.tags or {}
		table.insert(room.tags, "ContributorsGarden_Spawner")
	end)
end

local MEMORIAL_ROOMS =
{
	"JungleBamboozled",
	"JungleDenseBerries",
	"JungleDenseMedHome",
	"JungleDenseVery",
	"JungleRockyDrop",
	"JungleSkeleton",
}

for _, name in ipairs(MEMORIAL_ROOMS) do
	AddRoomPreInit(name, function(room)
		room.tags = room.tags or {}
		table.insert(room.tags, "DinaMemorial_Spawner")
	end)
end

local ROOM_PREFABS =
{
	WaterShallow =
	{
		kyno_cucumber_ground       = 1.5,
		kyno_waterycress_ocean     = .5,
	},

	WaterMedium =
	{
		kyno_taroroot_ocean        = 4,
	},

	WaterCoral =
	{
		kyno_waterycress_ocean     = .15,
	},

	WaterDeep =
	{
		kyno_puffermonster_spawner = .5,
	},

	WaterShipGraveyard =
	{
		kyno_puffermonster_spawner = .1,
	},

	Jungle           = { kyno_pineapplebush_snake = .03 },
	JungleDense      = { kyno_pineapplebush_snake = .03 },
	JungleFlower     = { kyno_pineapplebush_snake = .03 },
	JungleNoBerry    = { kyno_pineapplebush_snake = .05 },
	JungleNoRock     = { kyno_pineapplebush_snake = .03 },
	JungleNoMushroom = { kyno_pineapplebush_snake = .03 },
	JungleSparse     = { kyno_pineapplebush_snake = .03 },
}

for name, prefabs in pairs(ROOM_PREFABS) do
	AddRoomPreInit(name, function(room)
		room.contents.distributeprefabs = room.contents.distributeprefabs or {}

		for prefab, value in pairs(prefabs) do
			room.contents.distributeprefabs[prefab] = value
		end
	end)
end

local MEADOW_ROOMS =
{
	"MeadowBees",
	"MeadowBerries",
	"MeadowCarroty",
	"MeadowMandrake",
	"MeadowQueen",
	"NoOxMeadow",
}

local JUNGLE_ROOMS =
{
	"Jungle",
	"JungleDense",
	"JungleDenseBerries",
	"JungleDenseMedHome",
	"JungleDenseVery",
	"JungleFlower",
	"JungleNoBerry",
	"JungleNoFlowers",
	"JungleNoMushroom",
	"JungleRockyDrop",
	"JungleSkeleton",
	"JungleSparse",
}

local MARSH_ROOMS =
{
	"TidalMarsh",
	"TidalMermMarsh",
	"ToxicTidalMarsh",
}

local MAGMA_ROOMS =
{
	"BG_Magma",
	"GenericMagmaNoThreat",
	"Magma",
	"MagmaForest",
	"MagmaGold",
	"MagmaGoldBoon",
	"MagmaSpiders",
	"MagmaTallBird",
}

local VOLCANO_ROOMS =
{
	"VolcanoAsh",
	"VolcanoNoise",
	"VolcanoStart",
}

-- Percentage of everything that spawns in the room.
local ROOM_SHARES =
{
	{ rooms = MEADOW_ROOMS,  prefab = "kyno_aloe_ground",       share = .03 },
	{ rooms = MEADOW_ROOMS,  prefab = "kyno_rockflippable",     share = .03 },
	{ rooms = JUNGLE_ROOMS,  prefab = "kyno_aspargos_ground",   share = .03 },
	{ rooms = JUNGLE_ROOMS,  prefab = "kyno_rockflippable",     share = .03 },
	{ rooms = JUNGLE_ROOMS,  prefab = "kyno_truffles_ground",   share = .02 },
	{ rooms = MARSH_ROOMS,   prefab = "kyno_turnip_ground",     share = .04 },
	{ rooms = MARSH_ROOMS,   prefab = "kyno_mushstump_natural", share = .04 },
	{ rooms = MAGMA_ROOMS,   prefab = "kyno_rockflippable",     share = .04 },
	{ rooms = VOLCANO_ROOMS, prefab = "kyno_cavetubertree",     share = .05 },
}

for _, data in ipairs(ROOM_SHARES) do
	for _, name in ipairs(data.rooms) do
		AddRoomPreInit(name, function(room)
			local prefabs = room.contents.distributeprefabs
			local total = 0

			for _, value in pairs(prefabs or {}) do
				if type(value) == "number" then
					total = total + value
				end
			end

			if total > 0 then
				prefabs[data.prefab] = total * data.share
			end
		end)
	end
end

-- Some of the Grass will be Wild Wheat instead.
local WHEAT_PERCENT = .08

for _, name in ipairs(MEADOW_ROOMS) do
	AddRoomPreInit(name, function(room)
		local prefabs = room.contents.distributeprefabs
		local amount = 0

		for _, grass in ipairs({ "grass", "perma_grass" }) do
			if prefabs ~= nil and type(prefabs[grass]) == "number" then
				amount = amount + prefabs[grass] * WHEAT_PERCENT
				prefabs[grass] = prefabs[grass] * (1 - WHEAT_PERCENT)
			end
		end

		if amount > 0 then
			prefabs.kyno_wildwheat = amount
		end
	end)
end

local function AllowTiles(prefab, tiles)
	local filter = terrain.filter[prefab]

	if filter == nil then
		return
	end

	for _, name in ipairs(tiles) do
		for i = #filter, 1, -1 do
			if filter[i] == WORLD_TILES[name] then
				table.remove(filter, i)
			end
		end
	end
end

AllowTiles("kyno_cucumber_ground",   { "OCEAN_SHALLOW"                })
AllowTiles("kyno_truffles_ground",   { "JUNGLE"                       })
AllowTiles("kyno_taroroot_ocean",    { "OCEAN_MEDIUM"                 })
AllowTiles("kyno_waterycress_ocean", { "OCEAN_SHALLOW", "OCEAN_CORAL" })

-- Keep them away from the shore.
for _, prefab in ipairs({ "kyno_cucumber_ground", "kyno_taroroot_ocean", "kyno_waterycress_ocean" }) do
	_G.pcall(_G.SpawnUtil.AddWaterCommonSpawn, prefab)
end

local LAND_PREFABS =
{
	"kyno_aloe_ground",
	"kyno_aspargos_ground",
	"kyno_cavetubertree",
	"kyno_mushstump_natural",
	"kyno_pineapplebush_snake",
	"kyno_rockflippable",
	"kyno_turnip_ground",
	"kyno_wildwheat",
}

for _, prefab in ipairs(LAND_PREFABS) do
	_G.pcall(_G.SpawnUtil.AddLandCommonSpawn, prefab)
end

-- Their world settings also work for our version of the same things.
local SHARED_SETTINGS =
{
	crate       = { "kyno_meadowisland_crate"                         },
	fishermerm  = { "kyno_meadowisland_fishermermhut"                 },
	limpets     = { "kyno_limpetrock"                                 },
	tidalpool   = { "kyno_meadowisland_pond"                          },
	waterygrave = { "kyno_serenityisland_crate", "kyno_watery_crate"  },
}

for setting, prefabs in pairs(SHARED_SETTINGS) do
	local list = forest_map.TRANSLATE_TO_PREFABS[setting]

	if list ~= nil then
		for _, prefab in ipairs(prefabs) do
			table.insert(list, prefab)
		end
	end
end

-- Same for the Fishermerms from the Meadow Island.
local WSO                 = require("worldsettings_overrides")
local _fishermerm_setting = WSO.Pre.fishermerm_setting

WSO.Pre.fishermerm_setting = function(...)
	if _fishermerm_setting ~= nil then
		_fishermerm_setting(...)
	end

	if WSO.Pre.fishermerms_setting ~= nil then
		WSO.Pre.fishermerms_setting(...)
	end
end