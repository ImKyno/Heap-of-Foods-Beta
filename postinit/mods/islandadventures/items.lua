local _G      = GLOBAL
local require = _G.require
local ATLAS   = "images/inventoryimages/hof_inventoryimages_ia.xml"

-- Icons for the items that only exist with Island Adventures.
table.insert(Assets, Asset("IMAGE", "images/inventoryimages/hof_inventoryimages_ia.tex"))
table.insert(Assets, Asset("ATLAS", ATLAS))
table.insert(Assets, Asset("ATLAS_BUILD", ATLAS, 256))

local ICONS =
{
	"ardentcream",
	"ardentlollipop",
	"kyno_ardentpowder",
	"kyno_bucket_bamboo",
	"cavetubertea_ardent",
	"jawsbreaker_ardent",
	"juice_cavetuber_ardent",
	"juice_cavetuber_blooming_ardent",
	"kyno_cavetuber_ardent",
	"kyno_cavetuber_blooming_ardent",
	"kyno_cavetuber_blooming_cooked_ardent",
	"kyno_cavetuber_cooked_ardent",
	"kyno_contributorsstatue_limestone",
	"kyno_foodsack_gills",
	"kyno_itemslicer_obsidian",
	"kyno_piptonhat",
	"kyno_hofbirthday_marcushat",
	"kyno_hofbirthday_piptonhat",
	"kyno_mealgrinder_limestone",
	"kyno_piggybank_obsidian",
	"kyno_spatula_obsidian",
	"nukacola_ardent",
	"pickles_cavetuber_ardent",
	"pickles_cavetuber_blooming_ardent",
}

for _, v in ipairs(ICONS) do
	RegisterInventoryItemAtlas(_G.resolvefilepath(ATLAS), v..".tex")
	RegisterInventoryItemAtlas(_G.resolvefilepath(ATLAS), _G.hash(v..".tex"))
end

local TURFS       = require("worldtiledefs").turf
local WORLD_TILES = _G.WORLD_TILES
local TURF_ATLAS  = "images/ia_inventoryimages.xml"

if WORLD_TILES.HOF_TIDALMARSH ~= nil and WORLD_TILES.TIDALMARSH ~= nil then
	TURFS[WORLD_TILES.HOF_TIDALMARSH] = nil

	AddSimPostInit(function()
		TURFS[WORLD_TILES.HOF_TIDALMARSH] = TURFS[WORLD_TILES.TIDALMARSH]
	end)

	if _G.softresolvefilepath(TURF_ATLAS) ~= nil then
		RegisterInventoryItemAtlas(_G.resolvefilepath(TURF_ATLAS), "turf_tidalmarsh.tex")
		RegisterInventoryItemAtlas(_G.resolvefilepath(TURF_ATLAS), _G.hash("turf_tidalmarsh.tex"))
	end
end