local _G              = GLOBAL
local require         = _G.require
local SPECIALINFO     = _G.STRINGS.SCRAPBOOK.SPECIALINFO
local SCRAPBOOK_ATLAS = "images/scrapbookimages/hof_scrapbookimages_ia.xml"

table.insert(Assets, Asset("IMAGE", "images/scrapbookimages/hof_scrapbookimages_ia.tex"))
table.insert(Assets, Asset("ATLAS", SCRAPBOOK_ATLAS))

local SCRAPBOOK_ICONS =
{
	"kyno_cavetubertree_ardent",
	"kyno_contributorsstatue_limestone",
	"kyno_deciduousforest_seller_marcus",
	"kyno_deciduousforest_shop_tudor",
	"kyno_mealgrinder_limestone",
	"kyno_meadowisland_mermcart_pipton",
	"kyno_meadowisland_seller_pipton",
}

for _, v in ipairs(SCRAPBOOK_ICONS) do
	RegisterScrapbookIconAtlas(SCRAPBOOK_ATLAS, v..".tex")
end

local function UpdateSpecialInfo()
	SPECIALINFO.CAVETUBERTREE = SPECIALINFO.ARDENTTUBERTREE or SPECIALINFO.CAVETUBERTREE
end

AddPrefabPostInit("shipwrecked",  UpdateSpecialInfo)
AddPrefabPostInit("volcanoworld", UpdateSpecialInfo)

if not TUNING.HOF_SCRAPBOOK then
	return
end

local ScrapbookPrefabs = require("scrapbook_prefabs")
local ScrapbookData    = require("screens/redux/scrapbookdata")
local IAScrapbookData  = require("screens/redux/ia_scrapbookdata")

local SCRAPBOOK_ITEMS =
{
	kyno_bucket_bamboo    =
	{
		name              = "kyno_bucket_bamboo",
		type              = "item",
		subcat            = "tool",
		tex               = "kyno_bucket_bamboo.tex",
		prefab            = "kyno_bucket_bamboo",
		fueltype          = "BURNABLE",
		fuelvalue         = 180,
		burnable          = true,
		bank              = "kyno_buckets",
		build             = "kyno_bucket_bamboo",
		anim              = "idle_empty",
		animoffsetbgy     = -70,
		deps              = {"boneshard", "rope", "researchlab", "researchlab2", "ox", "lightninggoat",
		"koalefant_summer", "koalefant_winter", "beefalo", "goatmilk", "kyno_milk_beefalo", "kyno_milk_koalefant"},
		specialinfo       = "BUCKET",
	},

	kyno_itemslicer_obsidian =
	{
		name              = "kyno_itemslicer_obsidian",
		speechname        = "kyno_itemslicer_gold",
		type              = "item",
		subcat            = "tool",
		tex               = "kyno_itemslicer_obsidian.tex",
		prefab            = "kyno_itemslicer_obsidian",
		bank              = "kyno_itemslicer_gold",
		build             = "kyno_itemslicer_obsidian",
		anim              = "idle",
		animoffsety       = 10,
		animoffsetbgx     = -30,
		animoffsetbgy     = -105,
		specialinfo       = "ITEMSLICER2",
	},

	kyno_piptonhat =
	{
		name              = "kyno_piptonhat",
		type              = "item",
		subcat            = "hat",
		tex               = "kyno_piptonhat.tex",
		prefab            = "kyno_piptonhat",
		fueledmax         = 4800,
		fueledrate        = 1,
		fueledtype1       = "USAGE",
		dapperness        = 0.055555555555556,
		waterproofer      = 0.2,
		insulator         = 60,
		insulator_type    = "summer",
		sweable           = true,
		snowmandecor      = true,
		bank              = "piptonhat",
		build             = "hat_pipton",
		anim              = "anim",
		animoffsety       = -13,
		animoffsetbgy     = 30,
		specialinfo       = "SAMMYHAT",
	},

	kyno_hofbirthday_piptonhat =
	{
		name              = "kyno_hofbirthday_piptonhat",
		type              = "item",
		subcat            = "hat",
		tex               = "kyno_hofbirthday_piptonhat.tex",
		prefab            = "kyno_hofbirthday_piptonhat",
		dapperness        = 0.022222222222222,
		waterproofer      = 0.2,
		snowmandecor      = true,
		bank              = "hofbirthday_piptonhat",
		build             = "hat_hofbirthday_pipton",
		anim              = "anim",
		animoffsety       = 20,
		animoffsetbgx     = -30,
		animoffsetbgy     = -50,
		specialinfo       = "HOFBIRTHDAY_PIPTONHAT",
	},

	kyno_hofbirthday_marcushat =
	{
		name              = "kyno_hofbirthday_marcushat",
		type              = "item",
		subcat            = "hat",
		tex               = "kyno_hofbirthday_marcushat.tex",
		prefab            = "kyno_hofbirthday_marcushat",
		dapperness        = 0.022222222222222,
		waterproofer      = 0.2,
		snowmandecor      = true,
		bank              = "hofbirthday_marcushat",
		build             = "hat_hofbirthday_marcus",
		anim              = "anim",
		animoffsety       = 20,
		animoffsetbgx     = -30,
		animoffsetbgy     = -50,
		specialinfo       = "HOFBIRTHDAY_MARCUSHAT",
	},

	kyno_spatula_obsidian =
	{
		name              = "kyno_spatula_obsidian",
		type              = "item",
		subcat            = "tool",
		tex               = "kyno_spatula_obsidian.tex",
		prefab            = "kyno_spatula_obsidian",
		weapondamage      = TUNING.KYNO_SPATULA_GOLD_DAMAGE,
		bank              = "kyno_spatulas",
		build             = "kyno_spatula_obsidian",
		anim              = "idle_gold",
		animoffsety       = 45,
		animoffsetbgy     = -100,
		deps              = {"twigs"},
		specialinfo       = "SPATULA_GOLD",
	},
}

if ScrapbookData.turf_tidalmarsh ~= nil then
	ScrapbookData.turf_tidalmarsh.bank  = "turf_sw"
	ScrapbookData.turf_tidalmarsh.build = "turf_sw"
	ScrapbookData.turf_tidalmarsh.deps  = { "cutreeds", "spoiled_food" }
end

local SCRAPBOOK_FOODS =
{
	ardentcream     = "opalpreciouscream",
	ardentlollipop  = "opalpreciouslollipop",
	nukacola_ardent = "nukacola_dark",
}

for name, original in pairs(SCRAPBOOK_FOODS) do
	if ScrapbookData[original] ~= nil then
		local data = _G.shallowcopy(ScrapbookData[original])

		data.name           = name
		data.prefab         = name
		data.tex            = name..".tex"
		data.bank           = "kyno_foodrecipes"
		data.build          = "kyno_foodrecipes_ia"
		data.anim           = name
		data.overridesymbol = nil
		data.deps           = _G.shallowcopy(data.deps or {})

		SCRAPBOOK_ITEMS[name] = data
	end
end

if SCRAPBOOK_ITEMS.nukacola_ardent ~= nil then
	SCRAPBOOK_ITEMS.nukacola_ardent.specialinfo = "FOODEFFECTS_NUKACOLA_ARDENT"
end

if ScrapbookData.jawsbreaker ~= nil then
	local data = _G.shallowcopy(ScrapbookData.jawsbreaker)

	data.name         = "jawsbreaker_ardent"
	data.prefab       = "jawsbreaker_ardent"
	data.tex          = "jawsbreaker_ardent.tex"
	data.weapondamage = 350
	data.build        = "jawsbreaker_ardent"
	data.overridesymbol = { "jawsbreaker", "jawsbreaker_ardent", "jawsbreaker_ardent" }
	data.specialinfo  = "FOODEFFECTS_JAWSBREAKER_ARDENT"
	data.deps         = _G.shallowcopy(data.deps or {})

	SCRAPBOOK_ITEMS.jawsbreaker_ardent = data
end

-- Cold drinks that are hot inside the IA worlds.
local HOT_FOODS =
{
	cavetubertea             = "FOODEFFECTS_ARDENTTUBERTEA",
	juice_cavetuber          = "FOODEFFECTS_INCREASETEMP",
	juice_cavetuber_blooming = "FOODEFFECTS_INCREASETEMP",
}

for k, v in pairs(SCRAPBOOK_ITEMS) do
	ScrapbookPrefabs[k] = true
	ScrapbookData[k] = v
end

-- Veggies that were replaced, IA adds their own entries later.
for prefab in pairs(HofVeggieReplacements) do
	ScrapbookPrefabs[prefab] = nil
end

for _, scrapbook in ipairs({ ScrapbookData, IAScrapbookData }) do
	for prefab in pairs(HofVeggieReplacements) do
		scrapbook[prefab] = nil
	end

	for _, data in pairs(scrapbook) do
		for i, dep in ipairs(data.deps or {}) do
			data.deps[i] = HofVeggieReplacements[dep] or dep
		end
	end
end

-- Everything below only changes inside the IA worlds.
local function UpdateLooks()
	local BUILDS = HofIslandLooks.builds

	for prefab, icon in pairs(HofIslandLooks.icons) do
		local data = ScrapbookData[prefab]

		if data ~= nil then
			data.tex = icon..".tex"
			data.build = BUILDS[data.build] or data.build

			if data.overridesymbol ~= nil then
				data.overridesymbol[2] = BUILDS[data.overridesymbol[2]] or data.overridesymbol[2]
			end
		end
	end

	for prefab, icon in pairs(HofIslandLooks.foods) do
		local data = ScrapbookData[prefab]

		if data ~= nil then
			data.tex = icon..".tex"
			data.build = HofIslandLooks.foods_build

			if data.overridesymbol ~= nil then
				data.overridesymbol[2] = HofIslandLooks.foods_build
			end
		end
	end

	for prefab, specialinfo in pairs(HOT_FOODS) do
		if ScrapbookData[prefab] ~= nil then
			ScrapbookData[prefab].specialinfo = specialinfo
		end
	end

	if ScrapbookData.piraterum ~= nil then
		ScrapbookData.piraterum.specialinfo = "FOODEFFECTS_SAILING"
	end

	if ScrapbookData.kyno_cavetubertree ~= nil then
		ScrapbookData.kyno_cavetubertree.workable = "HACK"
	end
end

-- Recipes are different in the IA worlds. Island Adventures doesn't have Scrapbook pages,
-- so their items can't be listed here, we just remove the ones that aren't used.
local ISLAND_DEPS =
{
	kyno_contributorsstatue = { cutstone          = false, marble                    = false },
	kyno_fishfarmplot_kit   = { sharkboi          = false                                    },
	kyno_fishregistryhat    = { kyno_seaweeds     = false                                    },
	kyno_floatilizer        = { kelp              = false                                    },
	kyno_foodammo_tomato    = { slurtleslime      = false                                    },
	kyno_foodsack           = { malbatross        = false, malbatross_feathered_weave = false },
	kyno_itemshowcaser      = { moonglass         = false                                    },
	kyno_milk_beefalo       = { kyno_bucket_empty = "kyno_bucket_bamboo"                     },
	kyno_milk_koalefant     = { kyno_bucket_empty = "kyno_bucket_bamboo"                     },
	kyno_musselstick_item   = { rope              = false, twigs                     = false },
	kyno_piggybank          = { marble            = false                                    },
}

local function UpdateDeps()
	-- Replaced by the Bamboo Bucket.
	if ScrapbookData.kyno_bucket_empty ~= nil then
		ScrapbookData.kyno_bucket_empty.deps = {}
	end

	for prefab, changes in pairs(ISLAND_DEPS) do
		local data = ScrapbookData[prefab]

		if data ~= nil then
			local deps = {}

			for _, dep in ipairs(data.deps or {}) do
				local change = changes[dep]

				if change == nil then
					change = dep
				end

				if change then
					table.insert(deps, change)
				end
			end

			data.deps = deps
		end
	end
end

local function UpdateTraders()
	local pipton        = ScrapbookData.kyno_meadowisland_seller
	local marcus        = ScrapbookData.kyno_deciduousforest_seller
	local house         = ScrapbookData.kyno_deciduousforest_shop
	local wagon         = ScrapbookData.kyno_meadowisland_mermcart

	-- This one is still from Sammy.
	if ScrapbookData.kyno_sammyhat ~= nil then
		ScrapbookData.kyno_sammyhat.deps = {}
	end

	if pipton ~= nil then
		pipton.tex         = "kyno_meadowisland_seller_pipton.tex"
		pipton.build       = "merm_trader2_build"
		pipton.deps        = { "kyno_meadowisland_shop", "kyno_meadowisland_mermcart", "kyno_piptonhat" }
		pipton.specialinfo = "PIPTON"
	end

	if marcus ~= nil then
		marcus.tex         = "kyno_deciduousforest_seller_marcus.tex"
		marcus.build       = "kyno_deciduousforest_trader_marcus_build"
		marcus.specialinfo = "MARCUS"
	end

	if house ~= nil then
		house.tex         = "kyno_deciduousforest_shop_tudor.tex"
		house.scale       = 0.8
		house.build       = "kyno_deciduousforest_shop_tudor"
		house.animoffsetx = -15
		house.animoffsety = -25
	end

	if wagon ~= nil then
		wagon.tex           = "kyno_meadowisland_mermcart_pipton.tex"
		wagon.build         = "kyno_meadowisland_mermcart_pipton"
		wagon.animoffsety   = -30
		wagon.animoffsetbgy = 10
	end
end

local function IslandWorldPostInit(inst)
	UpdateLooks()
	UpdateDeps()
	UpdateTraders()
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)