-- Recipes that replaces some of ours inside the IA worlds.
local common_recipes = require("hof_foodrecipes")
local warly_recipes  = require("hof_foodrecipes_warly")

local function CopyRecipe(original, data)
	local recipe = shallowcopy(original)

	for k, v in pairs(data) do
		recipe[k] = v
	end

	return recipe
end

local kyno_foods_ia =
{
	ardentcream = CopyRecipe(common_recipes.opalpreciouscream,
	{
		test     = function(cooker, names, tags) return names.kyno_ardentpowder and tags.dairy
		and tags.sweetener and names.dragoonheart end,

		cooker   = "cookpot",
		card_def = {ingredients = {{"kyno_ardentpowder", 1}, {"butter", 1}, {"honey", 1}, {"dragoonheart", 1}}},
	}),

	ardentlollipop = CopyRecipe(warly_recipes.opalpreciouslollipop,
	{
		test     = function(cooker, names, tags) return names.kyno_ardentpowder and tags.sweetener
		and names.dragoonheart and names.twigs end,

		cooker   = "portablecookpot",
		card_def = {ingredients = {{"kyno_ardentpowder", 1}, {"dragoonheart", 1}, {"honey", 1}, {"twigs", 1}}},

		named    = STRINGS.KYNO_ARDENTLOLLIPOP_NAMES,
	}),
}

for k, recipe in pairs(kyno_foods_ia) do
	recipe.name = k
	recipe.bank = "kyno_foodrecipes"
	recipe.anim = k
	recipe.shineanim = k.."_sparkle"
	recipe.overridebuild = "kyno_foodrecipes_ia"
	recipe.cookbook_atlas = "images/cookbookimages/hof_cookbookimages_ia.xml"
	recipe.cookbook_tex = k..".tex"
	recipe.website_page = nil -- TO DO: UPDATE WEBSITE.
end

return kyno_foods_ia