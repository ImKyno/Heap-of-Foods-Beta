local _G             = GLOBAL
local require        = _G.require
local MAX_NAME_WIDTH = 320

local BrewbookPage = require("widgets/redux/brewbookpage")
local _PopulateRecipeDetailPanel = BrewbookPage.PopulateRecipeDetailPanel

BrewbookPage.PopulateRecipeDetailPanel = function(self, data, ...)
	local result = _PopulateRecipeDetailPanel(self, data, ...)

	if result ~= nil and data ~= nil and data.unlocked and data.name ~= nil then
		for _, child in pairs(result.children or {}) do
			if child.SetAutoSizingString ~= nil and child:GetString() == data.name then
				child:SetAutoSizingString(data.name, MAX_NAME_WIDTH)
				break
			end
		end
	end

	return result
end