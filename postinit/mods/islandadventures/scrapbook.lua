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
		deps              = {"bamboo", "boneshard", "rope", "researchlab", "researchlab2", "ox", "lightninggoat",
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
		deps              = {"kyno_meadowisland_seller"},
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
		deps              = {"obsidian", "dragoonheart", "twigs"},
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

		SCRAPBOOK_ITEMS[name] = data
	end
end

for k, v in pairs(SCRAPBOOK_ITEMS) do
	ScrapbookPrefabs[k] = true
	ScrapbookData[k] = v
end

for _, v in ipairs({ "tigershark", "krakenchest" }) do
	local data = IAScrapbookData[v]

	if data ~= nil then
		data.deps = data.deps or {}

		if not table.contains(data.deps, "blueprint") then
			table.insert(data.deps, "blueprint")
		end
	end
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

	if ScrapbookData.kyno_cavetubertree ~= nil then
		ScrapbookData.kyno_cavetubertree.workable = "HACK"
	end
end

local function UpdateTraders()
	local pipton        = ScrapbookData.kyno_meadowisland_seller
	local marcus        = ScrapbookData.kyno_deciduousforest_seller
	local house         = ScrapbookData.kyno_deciduousforest_shop
	local wagon         = ScrapbookData.kyno_meadowisland_mermcart

	if pipton ~= nil then
		pipton.tex         = "kyno_meadowisland_seller_pipton.tex"
		pipton.build       = "merm_trader2_build"
		pipton.deps        = { "kyno_meadowisland_shop", "kyno_meadowisland_mermcart", "kyno_piptonhat" }
		pipton.specialinfo = "PIPTON"
	end

	if marcus ~= nil then
		marcus.tex            = "kyno_deciduousforest_seller_marcus.tex"
		marcus.build          = "kyno_deciduousforest_trader_marcus_build"
		marcus.specialinfo    = "MARCUS"
	end

	if house ~= nil then
		house.tex   = "kyno_deciduousforest_shop_tudor.tex"
		house.build = "kyno_deciduousforest_shop_tudor"
	end

	if wagon ~= nil then
		wagon.tex   = "kyno_meadowisland_mermcart_pipton.tex"
		wagon.build = "kyno_meadowisland_mermcart_pipton"
	end
end

local function IslandWorldPostInit(inst)
	UpdateLooks()
	UpdateTraders()
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)