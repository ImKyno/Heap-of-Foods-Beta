local assets = 
{
	Asset("ANIM", "anim/hat_sammy.zip"),
	
	Asset("IMAGE", "images/inventoryimages/hof_inventoryimages.tex"),
	Asset("ATLAS", "images/inventoryimages/hof_inventoryimages.xml"),
	Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages.xml", 256),
}

local ISLAND_ADVENTURES = TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED

if ISLAND_ADVENTURES then
	table.insert(assets, Asset("ANIM", "anim/hat_pipton.zip"))
end

local function OnEquip(inst, owner, from_ground)
	if owner ~= nil then
		owner.AnimState:OverrideSymbol("swap_hat", inst.hatbuild, "swap_hat")
	
		owner.AnimState:Show("HAT")
		owner.AnimState:Show("HAIR_HAT")
	
		owner.AnimState:Hide("HAIR")
		owner.AnimState:Hide("HAIR_NOHAT")
	
		if owner.isplayer then
			owner.AnimState:Show("HEAD_HAT")
			owner.AnimState:Hide("HEAD")
		end
	
		if inst.components.fueled ~= nil then
			inst.components.fueled:StartConsuming()
		end
	
		if owner.components.hunger ~= nil then
			owner.components.hunger.burnratemodifiers:SetModifier(inst, TUNING.KYNO_SAMMYHAT_HUNGERRATE, "sammyhat")
		end
	end
end

local function OnUnequip(inst, owner)
	if owner ~= nil then
		owner.AnimState:ClearOverrideSymbol("swap_hat")
	
		owner.AnimState:Hide("HAT")
		owner.AnimState:Hide("HAIR_HAT")
	
		owner.AnimState:Show("HAIR")
		owner.AnimState:Show("HAIR_NOHAT")

		if owner.isplayer then
			owner.AnimState:Show("HEAD")
			owner.AnimState:Hide("HEAD_HAT")
		end
	
		if inst.components.fueled ~= nil then
			inst.components.fueled:StopConsuming()
		end
	
		if owner.components.hunger ~= nil then
			owner.components.hunger.burnratemodifiers:RemoveModifier(inst, "sammyhat")
		end
	end
end

local function OnEquipToModel(inst, owner, from_ground)
	if owner ~= nil then
		if inst.components.fueled ~= nil then
			inst.components.fueled:StopConsuming()
		end
	
		if owner.components.hunger ~= nil then
			owner.components.hunger.burnratemodifiers:RemoveModifier(inst, "sammyhat")
		end
	end
end

local function OnEquipVanity(inst, owner, from_ground)
	if owner ~= nil then
		if inst.components.fueled ~= nil then
			inst.components.fueled:StopConsuming()
		
			if inst.components.fueled.no_sewing ~= nil then
				inst.components.fueled.__no_sewing = inst.components.fueled.no_sewing
				inst.components.fueled.no_sewing = true
			end
		end
	
		if owner.components.hunger ~= nil then
			owner.components.hunger.burnratemodifiers:RemoveModifier(inst, "sammyhat")
		end
	end
end

local function OnUnequipVanity(inst, owner)
	if owner ~= nil then
		if inst.components.equippable ~= nil then
			inst.components.equippable:Unequip(owner)
		end
		
		if inst.components.fueled ~= nil then
			if inst.components.fueled.no_sewing ~= nil then
				inst.components.fueled.no_sewing = inst.components.fueled.__no_sewing
			end
		end
	end
end

local function MakeHat(bank, build)
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddSoundEmitter()
	inst.entity:AddNetwork()

	MakeInventoryPhysics(inst)
	MakeInventoryFloatable(inst)

	inst.AnimState:SetBank(bank)
	inst.AnimState:SetBuild(build)
	inst.AnimState:PlayAnimation("anim")

	inst:AddTag("hat")
	inst:AddTag("waterproofer")
	inst:AddTag("sammyhat")
	
	inst.components.floater:SetSize("med")
	inst.components.floater:SetVerticalOffset(0.1)
	inst.components.floater:SetScale(0.6)

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end
	
	inst.hatbuild = build

	inst.onequipvanity = OnEquipVanity
	inst.onunequipvanity = OnUnequipVanity
		
	inst:AddComponent("inspectable")
	inst:AddComponent("inventoryitem")
	inst:AddComponent("tradable")
	inst:AddComponent("snowmandecor")
	
	inst:AddComponent("waterproofer")
	inst.components.waterproofer:SetEffectiveness(TUNING.WATERPROOFNESS_SMALL)
	
	inst:AddComponent("insulator")
	inst.components.insulator:SetInsulation(TUNING.INSULATION_SMALL)
	inst.components.insulator:SetSummer()
	
	inst:AddComponent("fueled")
	inst.components.fueled.fueltype = FUELTYPE.USAGE
	inst.components.fueled:InitializeFuelLevel(TUNING.KYNO_SAMMYHAT_PERISHTIME)
	inst.components.fueled:SetDepletedFn(inst.Remove)
	inst.components.fueled.no_sewing = false
	
	inst:AddComponent("equippable")
	inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
	inst.components.equippable.dapperness = TUNING.DAPPERNESS_MED
	inst.components.equippable:SetOnEquip(OnEquip)
	inst.components.equippable:SetOnUnequip(OnUnequip)
	inst.components.equippable:SetOnEquipToModel(OnEquipToModel)

	MakeHauntableLaunch(inst)

	return inst
end

local function fn()
	return MakeHat("sammyhat", "hat_sammy")
end

-- Pipton replaces Sammy in the IA worlds.
local function piptonfn()
	return MakeHat("piptonhat", "hat_pipton")
end

if ISLAND_ADVENTURES then
	return Prefab("kyno_sammyhat", fn, assets),
	Prefab("kyno_piptonhat", piptonfn, assets)
end

return Prefab("kyno_sammyhat", fn, assets)