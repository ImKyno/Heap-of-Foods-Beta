local _G         = GLOBAL
local AllRecipes = _G.AllRecipes

-- For sorting recipe.
-- From Island Adventures: https://steamcommunity.com/sharedfiles/filedetails/?id=1467214795
local function SortRecipe(a, b, filter_name, offset)
	local filter = _G.CRAFTING_FILTERS[filter_name]

	if filter and filter.recipes then
		for sortvalue, product in ipairs(filter.recipes) do
			if product == a then
				table.remove(filter.recipes, sortvalue)
				break
			end
		end

		local target_position = #filter.recipes + 1

		for sortvalue, product in ipairs(filter.recipes) do
			if product == b then
				target_position = sortvalue + offset
				break
			end
		end

		table.insert(filter.recipes, target_position, a)
	end
end

local function SortBefore(a, b, filter_name)
	SortRecipe(a, b, filter_name, 0)
end

local function SortAfter(a, b, filter_name)
	SortRecipe(a, b, filter_name, 1)
end

SortAfter("kyno_spatula_obsidian",                        "kyno_spatula_gold",                        "COOKING")

SortAfter("kyno_bucket_bamboo",                           "kyno_bucket_empty",                        "TOOLS")
SortAfter("kyno_spatula_obsidian",                        "kyno_spatula_gold",                        "TOOLS")

SortAfter("kyno_ardentpowder",                            "kyno_opalpreciouspowder",                  "CRAFTING_STATION")
SortAfter("kyno_sugar_bamboo",                            "kyno_sugar",                               "CRAFTING_STATION")

SortAfter("meadowislandtrader_cactus_flower",             "meadowislandtrader_succulent_picked",      "CRAFTING_STATION")
SortAfter("meadowislandtrader_kyno_itemslicer_obsidian",  "meadowislandtrader_kyno_itemslicer_gold",  "CRAFTING_STATION")

if AllRecipes["kyno_sugar_bamboo_w"] ~= nil then
	SortAfter("kyno_sugar_bamboo_w",                      "kyno_sugar_w",                             "CRAFTING_STATION")
end

if AllRecipes["kyno_ardentpowder_w"] ~= nil then
	SortAfter("kyno_ardentpowder_w",                      "kyno_opalpreciouspwoder_w",                "CRAFTING_STATION")
end