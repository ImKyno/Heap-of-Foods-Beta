local _G           = GLOBAL
local require      = _G.require
local cooking      = require("cooking")
local brewing      = require("hof_brewing")
local ingredients  = cooking.ingredients
local brewables    = brewing.brewingredients

local SUFFIXES     = { "", "_cooked", "_dried" }
local ALIASES      = {}
local BREW_ALIASES = {}

local wrapped      = {}

-- The same ingredient in both mods. Heap of Foods values have the priority.
-- force is for items that Island Adventures doesn't allow in the Crock Pot.
local SHARED_INGREDIENTS =
{
	{ hof = "kyno_aloe",                   ia = { "aloe"                                                                                                 } },
	{ hof = "kyno_blubber",                ia = { "blubber"                                                                                }, force = true },
	{ hof = "kyno_brainrock_coral",        ia = { "coral_brain"                                                                            }, force = true },
	{ hof = "kyno_coffeebeans",            ia = { "coffeebeans"                                                                                          } },
	{ hof = "kyno_crabmeat",               ia = { "crab"                                                                                                 } },
	{ hof = "kyno_dogfish_dead",           ia = { "solofish_dead"                                                                                        } },
	{ hof = "kyno_grouper",                ia = { "pondpurple_grouper", "purple_grouper"                                                                 } },
	{ hof = "kyno_jellyfish",              ia = { "jellyfish"                                                                                            } },
	{ hof = "kyno_jellyfish_dead",         ia = { "jellyfish_dead"                                                                                       } },
	{ hof = "kyno_jellyfish_dried",        ia = { "jellyjerky"                                                                                           } },
	{ hof = "kyno_jellyfish_rainbow",      ia = { "rainbowjellyfish"                                                                                     } },
	{ hof = "kyno_jellyfish_rainbow_dead", ia = { "rainbowjellyfish_dead"                                                                                } },
	{ hof = "kyno_kokonut_cooked",         ia = { "coconut_cooked"                                                                                       } },
	{ hof = "kyno_kokonut_halved",         ia = { "coconut_halved"                                                                                       } },
	{ hof = "kyno_limpets",                ia = { "limpets"                                                                                              } },
	{ hof = "kyno_mussel",                 ia = { "mussel"                                                                                               } },
	{ hof = "kyno_neonfish",               ia = { "pondneon_quattro", "neon_quattro"                                                                     } },
	{ hof = "kyno_pierrotfish",            ia = { "pondpierrot_fish", "pierrot_fish"                                                                     } },
	{ hof = "kyno_radish",                 ia = { "radish"                                                                                               } },
	{ hof = "kyno_seaweeds",               ia = { "seaweed"                                                                                              } },
	{ hof = "kyno_shark_fin",              ia = { "shark_fin"                                                                                            } },
	{ hof = "kyno_sweetpotato",            ia = { "sweet_potato"                                                                                         } },
	{ hof = "kyno_swordfish_dead",         ia = { "swordfish_dead"                                                                                       } },
	{ hof = "kyno_tropicalfish",           ia = { "pondfish_tropical", "fish_tropical", "oceanfish_small_ia_1_inv", "oceanfish_small_ia_1_inv_tidalpool" } },
}

local function CopyTags(data)
	local tags = {}

	for tag, value in pairs(data.tags) do
		tags[tag] = value
	end

	return { tags = tags }
end

local function AddAlias(list, group)
	for _, name in ipairs(group) do
		list[name] = group
	end
end

for _, shared in ipairs(SHARED_INGREDIENTS) do
	for _, suffix in ipairs(SUFFIXES) do
		local hof_name = shared.hof..suffix
		local group = { hof_name }

		for _, ia in ipairs(shared.ia) do
			local ia_name = ia..suffix

			if ingredients[hof_name] ~= nil and (ingredients[ia_name] ~= nil or (shared.force and suffix == "")) then
				ingredients[ia_name] = CopyTags(ingredients[hof_name])
			end

			if brewables[hof_name] ~= nil then
				brewables[ia_name] = CopyTags(brewables[hof_name])
			end

			table.insert(group, ia_name)
		end

		AddAlias(ALIASES, group)
		AddAlias(BREW_ALIASES, group)
	end
end

-- Their Roe is generic while we have one for each fish.
for _, name in ipairs({ "roe", "roe_cooked" }) do
	if ingredients[name] ~= nil then
		ingredients[name].tags.fish = 0.25
		ingredients[name].tags.meat = 0.25
		ingredients[name].tags.roe  = 1
	end
end

-- Brewers treat it as the Tropical Fish Roe, which is the most common fish on their hatchery.
if brewables["kyno_roe_tropicalfish"] ~= nil then
	brewables["roe"] = CopyTags(brewables["kyno_roe_tropicalfish"])
	AddAlias(BREW_ALIASES, { "kyno_roe_tropicalfish", "roe" })
end

for _, name in ipairs({ "lobster", "lobster_sheller_land" }) do
	if ingredients[name] ~= nil then
		ingredients[name].tags.wobster = 1
	end
end

-- Recipes check for prefab names, so we hand them a list where both items count as the same.
local function MakeAliasFn(aliases)
	return function(names)
		local result

		for name in pairs(names) do
			local group = aliases[name]

			if group ~= nil then
				if result == nil then
					result = {}

					for k, v in pairs(names) do
						result[k] = v
					end
				end

				local amount = 0

				for _, alias in ipairs(group) do
					amount = amount + (names[alias] or 0)
				end

				for _, alias in ipairs(group) do
					result[alias] = amount
				end
			end
		end

		return result or names
	end
end

local function WrapRecipes(recipes, GetNames)
	for _, recipe in pairs(recipes) do
		if not wrapped[recipe] and recipe.test ~= nil then
			wrapped[recipe] = true

			local _test = recipe.test

			recipe.test = function(cooker, names, tags, ...)
				return _test(cooker, GetNames(names), tags, ...)
			end
		end
	end
end

local function ReplaceTest(name, test)
	local replaced = {}

	for _, recipes in pairs(cooking.recipes) do
		local recipe = recipes[name]

		if recipe ~= nil and recipe.test ~= nil and not replaced[recipe] then
			replaced[recipe] = true
			recipe.test = test(recipe.test)
		end
	end
end

-- Ours needs Eel and Barnacle, which can't be found in the islands. Theirs is made with three tropical fishes.
ReplaceTest("tropicalbouillabaisse", function(_test)
	return function(cooker, names, tags, ...)
		return ((names.kyno_grouper or names.kyno_grouper_cooked)
		and (names.kyno_pierrotfish or names.kyno_pierrotfish_cooked)
		and (names.kyno_neonfish or names.kyno_neonfish_cooked)
		and tags.veggie) or _test(cooker, names, tags, ...)
	end
end)

ReplaceTest("caviar", function(_test)
	return function(cooker, names, tags, ...)
		return (tags.roe and tags.veggie) or _test(cooker, names, tags, ...)
	end
end)

ReplaceTest("tiroemisu", function(_test)
	return function(cooker, names, tags, ...)
		return (tags.roe and names.coffeebeans_cooked == 2 and (tags.dairy or tags.sweetener or tags.egg))
		or _test(cooker, names, tags, ...)
	end
end)

ReplaceTest("sea_pudding", function(_test)
	return function(cooker, names, tags, ...)
		return ((names.kyno_tropicalfish or names.kyno_tropicalfish_cooked) and tags.mussel
		and names.kyno_grouper and tags.algae) or _test(cooker, names, tags, ...)
	end
end)

local SEA_PUDDING_CARD =
{
	ingredients =
	{
		{ "kyno_tropicalfish", 1 }, { "kyno_mussel", 1 }, { "kyno_grouper", 1 }, { "kyno_seaweeds", 1 },
	},
}

local function IslandWorldPostInit(inst)
	require("hof_foodrecipes").sea_pudding.card_def = SEA_PUDDING_CARD
end

AddPrefabPostInit("shipwrecked",  IslandWorldPostInit)
AddPrefabPostInit("volcanoworld", IslandWorldPostInit)

local GetCookingNames = MakeAliasFn(ALIASES)
local GetBrewingNames = MakeAliasFn(BREW_ALIASES)

for cooker, recipes in pairs(cooking.recipes) do
	if cooker ~= "portablespicer" then
		WrapRecipes(recipes, GetCookingNames)
	end
end

for _, recipes in pairs(brewing.recipes) do
	WrapRecipes(recipes, GetBrewingNames)
end