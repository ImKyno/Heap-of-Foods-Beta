local _G = GLOBAL

-- Milking Water Beefalo.
local function OnMilked(inst, milker)
	local kick_chance = milker:HasTag("beefalo") and TUNING.KYNO_MILKABLE_KICK_CHANCE_BEEFALOHAT
	or TUNING.KYNO_MILKABLE_KICK_CHANCE_NORMAL

	local should_kick

	if milker.components.luckuser ~= nil then
		should_kick = _G.TryLuckRoll(milker, kick_chance, _G.HofLuckFormulas.MilkableAnimalKick)
	else
		should_kick = math.random() <= kick_chance
	end

	local is_asleep = inst.components.sleeper ~= nil and inst.components.sleeper:IsAsleep()

	local is_frozen = inst.components.freezable ~= nil
	and (inst.components.freezable:IsFrozen() or inst.components.freezable:IsThawing())

	if is_asleep or is_frozen then
		return
	end

	if should_kick and milker.components.combat ~= nil then
		if inst.sounds ~= nil and inst.sounds.angry ~= nil then
			inst.SoundEmitter:PlaySound(inst.sounds.angry)
		end

		milker.components.combat:GetAttacked(inst, TUNING.KYNO_MILKABLE_NORMAL_DAMAGE)

		milker:PushEvent("kick")
	elseif inst.sounds ~= nil and inst.sounds.grunt ~= nil then
		inst.SoundEmitter:PlaySound(inst.sounds.grunt)
	end
end

local function OxPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("milkableanimal")
	inst.components.milkableanimal:SetUp("kyno_milk_beefalo")
	inst.components.milkableanimal.onmilkedfn = OnMilked
end

AddPrefabPostInit("ox", OxPostInit)

-- Sammy sells the Ardent Cleaver instead of the Grand Cleaver.
local GOLD_RECIPE     = "meadowislandtrader_kyno_itemslicer_gold"
local OBSIDIAN_RECIPE = "meadowislandtrader_kyno_itemslicer_obsidian"
local CACTUS_RECIPE   = "meadowislandtrader_cactus_flower"

local function SammyPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if not _G.HofIsIslandWorld() then
		return
	end

	local OBSIDIAN_WARE = { recipe = OBSIDIAN_RECIPE, min = 6, max = 6, limit = 6 }

	inst.WARES.ALWAYS[1].kyno_itemslicer_gold     = nil
	inst.WARES.ALWAYS[1].kyno_itemslicer_obsidian = OBSIDIAN_WARE

	-- Only during Dry.
	inst.WARES.SEASONAL[_G.SEASONS.SUMMER].cactus_flower = { recipe = CACTUS_RECIPE, min = 4, max = 8 }
	inst.FORGETABLE_RECIPES[CACTUS_RECIPE]               = true

	-- For the ones that were already selling the old one.
	inst:DoTaskInTime(0, function()
		local station = inst.components.craftingstation

		if station ~= nil and station:KnowsRecipe(GOLD_RECIPE) then
			station:ForgetRecipe(GOLD_RECIPE)
			inst:AddWares({ kyno_itemslicer_obsidian = OBSIDIAN_WARE })
		end
	end)
end

AddPrefabPostInit("kyno_meadowisland_seller", SammyPostInit)