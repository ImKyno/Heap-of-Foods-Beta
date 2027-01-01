-- Recipes that replaces some of ours inside the IA worlds.
local keg_recipes = require("hof_brewrecipes_keg")

local nukacola_ardent = shallowcopy(keg_recipes.nukacola_dark)

nukacola_ardent.test = function(brewer, names, tags)
	return names.nukacola and names.dragoonheart and names.kyno_ardentpowder
end

nukacola_ardent.temperature = TUNING.HOT_FOOD_BONUS_TEMP

nukacola_ardent.name = "nukacola_ardent"
nukacola_ardent.bank = "kyno_foodrecipes"
nukacola_ardent.overridebuild = "kyno_foodrecipes_ia"
nukacola_ardent.anim = "nukacola_ardent"

nukacola_ardent.cookbook_atlas = "images/cookbookimages/hof_cookbookimages_ia.xml"
nukacola_ardent.cookbook_tex = "nukacola_ardent.tex"

nukacola_ardent.card_def = {ingredients = {{"nukacola", 1}, {"dragoonheart", 1}, {"kyno_ardentpowder", 1}}}

return
{
	nukacola_ardent = nukacola_ardent,
}