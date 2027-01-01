local _G                          = GLOBAL
local require                     = _G.require
local customization_worldgen      = require("map/hof_customizations_worldgen")
local customization_worldsettings = require("map/hof_customizations_worldsettings")
local customization_ia            = require("map/hof_customizations_ia")

local function GetWorlds(v, islands)
	local worlds = {}

	for _, world in ipairs(v.world or { "forest" }) do
		table.insert(worlds, world)
	end

	for _, world in ipairs(islands[v.name] or {}) do
		table.insert(worlds, world)
	end

	return worlds
end

local function IsHidden(v)
	return TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED and customization_ia.hidden[v.name]
end

for k, v in pairs(customization_worldgen) do
	if not IsHidden(v) then
		v.image               = "worldgen_"..v.name

		AddCustomizeItem(v.category, v.group, v.name,
		{
			order             = v.order,
			value             = v.value,
			desc              = GetCustomizeDescription(v.desc),
			world             = GetWorlds(v, customization_ia.worldgen),
			image             = v.image..".tex",
			atlas             = "images/customizationimages/hof_customizationimages_worldgen.xml",
		})
	end
end

for k, v in pairs(customization_worldsettings) do
	if not IsHidden(v) then
		v.image               = v.name

		AddCustomizeItem(v.category, v.group, v.name,
		{
			order             = v.order,
			value             = v.value,
			desc              = GetCustomizeDescription(v.desc),
			world             = GetWorlds(v, customization_ia.worldsettings),
			masteroption      = v.masteroption,
			master_controlled = v.master_controlled,
			image             = v.image..".tex",
			atlas             = "images/customizationimages/hof_customizationimages_worldsettings.xml",
		})
	end
end

if TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED then
	for k, v in pairs(customization_ia.options) do
		AddCustomizeItem(v.category, v.group, k,
		{
			order = v.order,
			value = "default",
			desc  = GetCustomizeDescription(v.desc),
			world = v.world,
			image = v.image,
			atlas = "images/customizationimages/hof_customizationimages_ia.xml",
		})
	end
end