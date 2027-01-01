local prefabs =
{
	"spoiled_food",
}

-- Funcions for some special foods.
local function FuelTaken(inst, taker)
	if taker ~= nil and taker.SoundEmitter ~= nil then
		taker.SoundEmitter:PlaySound("dontstarve/creatures/leif/livinglog_burn")
	end
end

local BEAT_SOUNDNAME = "BEAT_SOUND"

local function NightVision_PlayBeatingSound(inst)
	inst.SoundEmitter:KillSound(BEAT_SOUNDNAME)
	inst.SoundEmitter:PlaySound("meta4/ancienttree/nightvision/fruit_pulse", BEAT_SOUNDNAME)
end

local function NightVision_OnEntityWake(inst)
	if inst._beatsoundtask ~= nil or inst:IsInLimbo() or inst:IsAsleep() then
		return
	end

	if inst._beatsoundtask ~= nil then
		inst._beatsoundtask:Cancel()
		inst._beatsoundtask = nil
	end

	local fulltime = inst.AnimState:GetCurrentAnimationLength()
	local currenttime = inst.AnimState:GetCurrentAnimationTime()

	inst:PlayBeatingSound()

	inst._beatsoundtask = inst:DoPeriodicTask(fulltime, inst.PlayBeatingSound, fulltime - currenttime)
end

local function NightVision_OnEntitySleep(inst)
	inst.SoundEmitter:KillSound(BEAT_SOUNDNAME)

	if inst._beatsoundtask ~= nil then
		inst._beatsoundtask:Cancel()
		inst._beatsoundtask = nil
	end
end

local function OnPutOnFurniture(inst)
	if TUNING.HOF_KEEPFOOD then
		if inst.components.perishable ~= nil then
			inst.components.perishable:StopPerishing()
		end
	end

	if inst.components.inventoryitem ~= nil then
		inst.components.inventoryitem:OnDropped(0, 1)
	end

	inst:AddTag("outofreach")
end

local function OnTakeOffFurniture(inst)
	if TUNING.HOF_KEEPFOOD then
		if inst.components.perishable ~= nil then
			inst.components.perishable:StartPerishing()
		end
	end

	inst:RemoveTag("outofreach")
end

local function OnRespawned(inst)
	inst:AddDebuff("kyno_reviveprotectionbuff", "kyno_reviveprotectionbuff")
	inst:RemoveEventCallback("ms_respawnedfromghost", OnRespawned)
end

local function OnHaunt(inst, haunter)
	local x, y, z = inst.Transform:GetWorldPosition()
	SpawnPrefab("shadow_puff").Transform:SetPosition(x, y, z)

	TheWorld:PushEvent("ms_sendlightningstrike", inst:GetPosition())

	if haunter ~= nil then
		if not TUNING.HOF_RESURRECTION then
			haunter:ListenForEvent("ms_respawnedfromghost", OnRespawned)
		end
	end

	if inst.components.stackable ~= nil then
		inst.components.stackable:Get():Remove()

		LaunchAtRandomly(inst, nil, TUNING.LAUNCH_SPEED_SMALL)

		if inst.components.inventoryitem ~= nil and inst.components.inventoryitem.is_landed then
			inst.components.inventoryitem:SetLanded(false, true)
		end

		if inst.components.stackable:StackSize() <= 0 then
			inst:Remove()
		end
	else
		inst:Remove()
	end

	return true
end

local function OnShine(inst)
	inst.shinetask = nil

	if not inst.AnimState:IsCurrentAnimation(inst.shineanim) then
		inst.AnimState:PlayAnimation(inst.shineanim)
		inst.AnimState:PushAnimation(inst.idleanim, false)
	end

	if not inst:IsAsleep() then
		inst.shinetask = inst:DoTaskInTime(5 + math.random() * 5, OnShine)
	end
end

local function OnEntityWake(inst)
	if inst.shinetask == nil then
		inst.shinetask = inst:DoTaskInTime(5 + math.random() * 5, OnShine)
	end
end

local function MakePreparedFood(data)	
	local foodassets =
	{
		Asset("ANIM", "anim/kyno_spices.zip"),
		Asset("ANIM", "anim/cook_pot_food.zip"),
	
		Asset("IMAGE", "images/inventoryimages/hof_inventoryimages.tex"),
		Asset("ATLAS", "images/inventoryimages/hof_inventoryimages.xml"),
		Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages.xml", 256),
	}
	
	if data.overridebuild then
		table.insert(foodassets, Asset("ANIM", "anim/"..data.overridebuild..".zip"))
	end
	
	local spicename = data.spice ~= nil and string.lower(data.spice) or nil
	
	if spicename ~= nil then
		table.insert(foodassets, Asset("ANIM", "anim/spices.zip"))
		table.insert(foodassets, Asset("ANIM", "anim/plate_food.zip"))
		table.insert(foodassets, Asset("INV_IMAGE", spicename.."_over"))
	end

	local function DisplayNameFn(inst)
		return subfmt(STRINGS.NAMES[data.spice.."_FOOD"], { food = STRINGS.NAMES[string.upper(data.basename)] })
	end

	local function fn()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()
		inst.entity:AddSoundEmitter()
		inst.entity:AddFollower()
		inst.entity:AddNetwork()

		MakeInventoryPhysics(inst)
		MakeInventoryFloatable(inst)

		if data.scale ~= nil then
			inst.AnimState:SetScale(data.scale, data.scale, data.scale)
		else
			inst.AnimState:SetScale(1.1, 1.1, 1.1)
		end

		local food_symbol_build = nil
		
		if spicename ~= nil then
			inst.AnimState:SetBank("plate_food")
			inst.AnimState:SetBuild("plate_food")
			inst.AnimState:PlayAnimation("idle")
			
			inst.AnimState:OverrideSymbol("swap_garnish", "spices", spicename)
			-- inst.AnimState:OverrideSymbol("swap_garnish", "kyno_spices", spicename)

			inst:AddTag("spicedfood")

			inst.inv_image_bg = { image = (data.basename or data.name)..".tex" }
			inst.inv_image_bg.atlas = GetInventoryItemAtlas(inst.inv_image_bg.image)
			
			food_symbol_build = data.overridebuild or "cook_pot_food"
		else
			inst.AnimState:SetBank(data.bank or "kyno_foodrecipes")
			inst.AnimState:SetBuild(data.overridebuild or "cook_pot_food")
			inst.AnimState:PlayAnimation(data.anim or data.name, data.loopanim or false)
		end

		inst.AnimState:OverrideSymbol("swap_food", data.overridebuild or "cook_pot_food", data.basename or data.name)

		if data.bloom ~= nil then
			inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
		end

		inst:AddTag("preparedfood")
		inst:AddTag("preparedfood_hof")
		inst:AddTag("furnituredecor")
		
		if data.fireproof ~= nil then
			inst:AddTag("fireprooffood")
		end
		
		if data.luckitem ~= nil then
			inst:AddTag(data.luckitem.luck > 0 and "luckyitem" or "unluckyitem")
		end

		if data.were_mode ~= nil then
			inst:AddTag("wereitem")
			inst:AddTag("monstermeat")
			inst:AddTag("unsafefood")
		end

		if data.named ~= nil then
			inst:AddTag("_named")
		end

		if data.tags ~= nil then
			for i, v in pairs(data.tags) do
				inst:AddTag(v)
			end
		end

		if data.basename ~= nil then
			inst:SetPrefabNameOverride(data.basename)
			
			if data.spice ~= nil then
				inst.displaynamefn = DisplayNameFn
			end
		end
		
		if data.pickupsound ~= nil then
			inst.pickupsound = data.pickupsound
		end

		inst.entity:SetPristine()

		if not TheWorld.ismastersim then
			return inst
		end

		if data.named ~= nil then
			inst:RemoveTag("_named")
		end

		inst.food_symbol_build = food_symbol_build or data.overridebuild
		inst.food_basename = data.basename
		inst.wet_prefix = data.wet_prefix
		
		-- For refunding Empty Bottles when harvesting.
		inst.bottlesize = data.bottlesize or 1
		
		inst:AddComponent("bait")
		
		inst:AddComponent("stackable")
		inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM
		
		inst:AddComponent("inspectable")
		if data.nameoverride ~= nil then
			inst.components.inspectable.nameoverride = data.nameoverride
		end
		
		inst:AddComponent("tradable")
		if data.rocktribute ~= nil then
			inst.components.tradable.rocktribute = data.rocktribute
		end
		
		if data.goldvalue ~= nil then
			inst.components.tradable.goldvalue = data.goldvalue
		end

		if data.isfuel ~= nil then
			inst:AddComponent("fuel")
			inst.components.fuel.fuelvalue = TUNING.MED_FUEL
			inst.components.fuel:SetOnTakenFn(FuelTaken)
		end
		
		inst:AddComponent("inventoryitem")
		if spicename ~= nil then
			inst.components.inventoryitem:ChangeImageName(spicename.."_over")
		elseif data.basename ~= nil then
			inst.components.inventoryitem:ChangeImageName(data.basename)
		end
		
		if data.luckitem ~= nil then
			inst:AddComponent("luckitem")
			inst.components.luckitem:SetLuck(data.luckitem.luck)
		end
		
		if data.perishtime ~= nil and data.perishtime > 0 then
			inst:AddComponent("perishable")
			inst.components.perishable:SetPerishTime(data.perishtime)
			inst.components.perishable:StartPerishing()
			
			if data.perishproduct ~= nil then 
				inst.components.perishable.onperishreplacement = data.perishproduct
			else
				inst.components.perishable.onperishreplacement = "spoiled_food"
			end
		end

		inst:AddComponent("edible")
		inst.components.edible.healthvalue = data.health
		inst.components.edible.hungervalue = data.hunger
		inst.components.edible.sanityvalue = data.sanity or 0
		inst.components.edible.foodtype = data.foodtype or FOODTYPE.GENERIC
		inst.components.edible.secondaryfoodtype = data.secondaryfoodtype or nil
		inst.components.edible.temperaturedelta = data.temperature or 0
		inst.components.edible.temperatureduration = data.temperatureduration or 0
		inst.components.edible.nochill = data.nochill or nil
		inst.components.edible.spice = data.spice
		inst.components.edible:SetOnEatenFn(data.oneatenfn)
		inst.components.edible.degrades_with_spoilage = data.degrades_with_spoilage == nil or data.degrades_with_spoilage

		inst:AddComponent("furnituredecor")
		inst.components.furnituredecor.onputonfurniture = OnPutOnFurniture
		inst.components.furnituredecor.ontakeofffurniture = OnTakeOffFurniture
		
		if data.nightvision ~= nil then
			inst.PlayBeatingSound = NightVision_PlayBeatingSound
	
			inst.OnEntityWake = NightVision_OnEntityWake
			inst.OnEntitySleep = NightVision_OnEntitySleep
			
			inst:ListenForEvent("exitlimbo", inst.OnEntityWake)
			inst:ListenForEvent("enterlimbo", inst.OnEntitySleep)
		end

		if data.named ~= nil then
			inst:AddComponent("named")
			inst.components.named.possiblenames = data.named
			inst.components.named:PickNewName()
		end

		if data.were_mode ~= nil then
			inst.were_mode = data.were_mode
		end

		if data.fireproof ~= nil then

		else
			MakeSmallBurnable(inst)
			MakeSmallPropagator(inst)
		end
		
		if data.reviver ~= nil then
			inst:AddComponent("hauntable")
			inst.components.hauntable:SetHauntValue(TUNING.HAUNT_INSTANT_REZ)

			if TUNING.HOF_RESURRECTION then
				inst:ListenForEvent("activateresurrection", OnHaunt)
			else
				AddHauntableCustomReaction(inst, OnHaunt, true, false, true)
			end
		else
			MakeHauntableLaunchAndPerish(inst)
		end

		if data.shine ~= nil then
			inst.shineanim = data.shineanim or "sparkle"
			inst.idleanim = data.anim or "idle"

			OnShine(inst)
			inst.OnEntityWake = OnEntityWake
		end

		return inst
	end

	return Prefab(data.name, fn, foodassets, prefabs)
end

local prefs = {}

for k, v in pairs(require("hof_foodrecipes")) do
	table.insert(prefs, MakePreparedFood(v))
end

for k, v in pairs(require("hof_foodrecipes_seasonal")) do
	table.insert(prefs, MakePreparedFood(v))
end

for k, v in pairs(require("hof_foodrecipes_warly")) do
	table.insert(prefs, MakePreparedFood(v))
end

if TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED then
	for k, v in pairs(require("hof_foodrecipes_ia")) do
		table.insert(prefs, MakePreparedFood(v))
	end
end

for k, v in pairs(require("hof_spicedfoods")) do
	table.insert(prefs, MakePreparedFood(v))
end

return unpack(prefs)