local _G      = GLOBAL
local require = _G.require

local OPALAPPLE_CHANCE = TUNING.KYNO_OPALPRECIOUSAPPLE_CHANCE

AddSimPostInit(function()
	if _G.LootTables == nil then
		return
	end

	-- Tiger Shark drops the blueprint for the Fish Hatchery.
	if _G.LootTables.tigershark ~= nil then
		table.insert(_G.LootTables.tigershark, { "kyno_fishfarmplot_construction_blueprint", 1.00             })
		table.insert(_G.LootTables.tigershark, { "kyno_opalpreciousapple",                   OPALAPPLE_CHANCE })
	end

	-- Sealnado.
	if _G.LootTables.twister ~= nil then
		table.insert(_G.LootTables.twister, { "kyno_opalpreciousapple", OPALAPPLE_CHANCE })
	end
end)

local ChestKraken = require("scenarios/chest_kraken")
local _OnCreate   = ChestKraken.OnCreate

ChestKraken.OnCreate = function(inst, ...)
	_OnCreate(inst, ...)

	if inst.components.container ~= nil and math.random() <= TUNING.KYNO_KRAKEN_BLUEPRINT_CHANCE then
		local blueprint = _G.SpawnPrefab("kyno_foodsack_blueprint")

		if blueprint ~= nil then
			inst.components.container:GiveItem(blueprint)
		end
	end

	if inst.components.container ~= nil and math.random() <= TUNING.KYNO_KRAKEN_JAWSBREAKER_CHANCE then
		local jawsbreaker = _G.SpawnPrefab("jawsbreaker_ardent")

		if jawsbreaker ~= nil then
			if jawsbreaker.components.stackable ~= nil then
				jawsbreaker.components.stackable:SetStackSize(math.random(TUNING.KYNO_KRAKEN_JAWSBREAKER_QUANTITY))
			end

			inst.components.container:GiveItem(jawsbreaker)
		end
	end

	if inst.components.container ~= nil and math.random() <= OPALAPPLE_CHANCE then
		local apple = _G.SpawnPrefab("kyno_opalpreciousapple")

		if apple ~= nil then
			inst.components.container:GiveItem(apple)
		end
	end
end

AddSimPostInit(function()
    local treasurelootlist = _G.GetTreasureLootDefinitionTable()

    if treasurelootlist ~= nil then
        treasurelootlist["Jawsbreaker"] =
        {
            chest = "treasurechest",
            loot =
            {
                dubloon = 10,
                jawsbreaker = 3,
				jawsbreaker_ardent = 2,
				obsidian = math.random(5),
            },

            random_loot =
            {
                tunacan = 1,
                blueprint = 1,
                purplegem = 1,
                redgem = 1,
                bluegem = 1,
                cookingrecipecard = 1,
                scrapbook_page = 1,
            },
        }
    end
end)