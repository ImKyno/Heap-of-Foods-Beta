local assets =
{
	Asset("ANIM", "anim/kyno_spatulas.zip"),
	Asset("ANIM", "anim/swap_spatula.zip"),
	Asset("ANIM", "anim/swap_spatula_gold.zip"),

	Asset("IMAGE", "images/inventoryimages/hof_inventoryimages.tex"),
	Asset("ATLAS", "images/inventoryimages/hof_inventoryimages.xml"),
	Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages.xml", 256),
}

local ISLAND_ADVENTURES = TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED

if ISLAND_ADVENTURES then
	table.insert(assets, Asset("ANIM", "anim/kyno_spatula_obsidian.zip"))
	table.insert(assets, Asset("ANIM", "anim/swap_spatula_obsidian.zip"))
end

local function OnSetModifyUseConsumption(uses, action, doer, target, item)
	if doer ~= nil and doer.prefab == "warly" then
		return uses * TUNING.KYNO_SPATULA_USES_MULT
	end

	return uses
end

local function OnEquip(inst, owner)
	if owner ~= nil then
		local skin_build = inst:GetSkinBuild()

		if skin_build ~= nil then
			owner:PushEvent("equipskinneditem", inst:GetSkinName())
			owner.AnimState:OverrideItemSkinSymbol("swap_object", skin_build, inst.swap_spatula, inst.GUID, inst.swap_spatula)
		else
			owner.AnimState:OverrideSymbol("swap_object", inst.swap_spatula, inst.swap_spatula)
		end

		owner.AnimState:Show("ARM_carry")
		owner.AnimState:Hide("ARM_normal")
	end
end

local function OnUnequip(inst, owner)
	if owner ~= nil then
		local skin_build = inst:GetSkinBuild()

		if skin_build ~= nil then
			owner:PushEvent("unequipskinneditem", inst:GetSkinName())
		end

		owner.AnimState:Hide("ARM_carry")
		owner.AnimState:Show("ARM_normal")
	end
end

local function main(swap_build, build)
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddSoundEmitter()
	inst.entity:AddNetwork()

	MakeInventoryPhysics(inst)

	local swap_data = { sym_build = swap_build, sym_name = "swap_float" }
	MakeInventoryFloatable(inst, "med", 0.02, { 0.85, 0.45, 0.85 }, true, 1, swap_data)

	inst.AnimState:SetBank("kyno_spatulas")
	inst.AnimState:SetBuild(build or "kyno_spatulas")

	inst:AddTag("weapon")
	inst:AddTag("spatula")

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("inspectable")
	inst:AddComponent("inventoryitem")
	inst:AddComponent("weapon")

	inst:AddComponent("equippable")
	inst.components.equippable:SetOnEquip(OnEquip)
	inst.components.equippable:SetOnUnequip(OnUnequip)

	MakeHauntableLaunch(inst)

	return inst
end

local function fn()
	local inst = main("swap_spatula")

	inst.AnimState:PlayAnimation("idle")

	if not TheWorld.ismastersim then
		return inst
	end

	inst.swap_spatula = "swap_spatula"
	inst.spatula_cooktime_mult = TUNING.KYNO_SPATULA_COOKTIME_MULT

	inst.components.weapon:SetDamage(TUNING.KYNO_SPATULA_DAMAGE)

	inst.components.equippable.restrictedtag = "spatula_worthy"

	inst:AddComponent("finiteuses")
	inst.components.finiteuses:SetMaxUses(TUNING.KYNO_SPATULA_USES)
	inst.components.finiteuses:SetUses(TUNING.KYNO_SPATULA_USES)
	inst.components.finiteuses:SetModifyUseConsumption(OnSetModifyUseConsumption)
	inst.components.finiteuses:SetOnFinished(inst.Remove)

	return inst
end

local function goldmain(swap_build, build)
	local inst = main(swap_build, build)

	inst.AnimState:PlayAnimation("idle_gold", true)

	inst:AddTag("spatula_gold")

	if not TheWorld.ismastersim then
		return inst
	end

	inst.swap_spatula = swap_build
	inst.spatula_cooktime_mult = TUNING.KYNO_SPATULA_GOLD_COOKTIME_MULT

	inst.components.weapon:SetDamage(TUNING.KYNO_SPATULA_GOLD_DAMAGE)

	inst.components.equippable.walkspeedmult = TUNING.KYNO_SPATULA_GOLD_WALKSPEEDMULT
	inst.components.equippable.restrictedtag = "spatula_gold_worthy"

	return inst
end

local function goldfn()
	return goldmain("swap_spatula_gold")
end

-- Same as the Gilded Spatula, but for the IA worlds.
local function obsidianfn()
	return goldmain("swap_spatula_obsidian", "kyno_spatula_obsidian")
end

local prefabs =
{
	Prefab("kyno_spatula", fn, assets),
	Prefab("kyno_spatula_gold", goldfn, assets),
}

if ISLAND_ADVENTURES then
	table.insert(prefabs, Prefab("kyno_spatula_obsidian", obsidianfn, assets))
end

return unpack(prefabs)