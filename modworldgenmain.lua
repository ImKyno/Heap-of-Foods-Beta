local _G          = GLOBAL
local require     = _G.require
local WORLD_TILES = _G.WORLD_TILES

require("map/hof_lockandkey")

local INIT_WORLDGEN =
{
	"worldtiledefs",
	"static_layouts", -- Needs to load after hof_worldtiledefs.
	"storygen",
	"worldgen",
	"worldsettings",
}

for _, v in pairs(INIT_WORLDGEN) do
	modimport("main/map/hof_"..v)
end

modimport("postinit/map/terrain") -- Terrain filter needs to load after hof_worldtiledefs.

-- Island Adventures worldgen, needs to load after everything above.
if TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED then
	modimport("postinit/mods/islandadventures/worldgen")
end