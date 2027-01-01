-- Same as hof_foodrecipes_items, but these only exist with Island Adventures.
local item_recipes = require("hof_foodrecipes_items")

local jawsbreaker_ardent = shallowcopy(item_recipes.jawsbreaker)

jawsbreaker_ardent.test = function(cooker, names, tags)
	return names.kyno_shark_fin and names.obsidian and tags.sugar and (tags.sweetener and tags.sweetener >= 2)
end

jawsbreaker_ardent.name = "jawsbreaker_ardent"
jawsbreaker_ardent.priority = 110
jawsbreaker_ardent.cooker = "cookpot"
jawsbreaker_ardent.overridebuild = "jawsbreaker_ardent"
jawsbreaker_ardent.oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_JAWSBREAKER_ARDENT

jawsbreaker_ardent.cookbook_atlas = "images/cookbookimages/hof_cookbookimages_ia.xml"
jawsbreaker_ardent.cookbook_tex = "jawsbreaker_ardent.tex"

jawsbreaker_ardent.card_def = {ingredients = {{"kyno_shark_fin", 1}, {"obsidian", 1}, {"kyno_sugar", 1}, {"honey", 1}}}

return
{
	jawsbreaker_ardent = jawsbreaker_ardent,
}