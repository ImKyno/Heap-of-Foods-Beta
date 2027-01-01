-- Recipes that replaces some of ours inside the IA worlds.
local keg_recipes = require("hof_brewrecipes_keg")

local nukacola_ardent = shallowcopy(keg_recipes.nukacola_dark)

nukacola_ardent.test = function(brewer, names, tags)
	return names.nukacola and names.obsidian and tags.frozen
end

nukacola_ardent.name = "nukacola_ardent"
nukacola_ardent.bank = "kyno_foodrecipes"
nukacola_ardent.overridebuild = "kyno_foodrecipes_ia"
nukacola_ardent.anim = "nukacola_ardent"

nukacola_ardent.cookbook_atlas = "images/cookbookimages/hof_cookbookimages_ia.xml"
nukacola_ardent.cookbook_tex = "nukacola_ardent.tex"

nukacola_ardent.website_page = nil -- TO DO: UPDATE WEBSITE.
nukacola_ardent.card_def = {ingredients = {{"nukacola", 1}, {"dragoonheart", 1}, {"ice", 1}}}

return
{
	nukacola_ardent = nukacola_ardent,
}