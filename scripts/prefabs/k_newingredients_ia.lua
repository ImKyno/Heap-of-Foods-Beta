local assets =
{
	Asset("ANIM", "anim/kyno_ardentpowder.zip"),

	Asset("IMAGE", "images/inventoryimages/hof_inventoryimages_ia.tex"),
	Asset("ATLAS", "images/inventoryimages/hof_inventoryimages_ia.xml"),
	Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages_ia.xml", 256),
}

local function fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddNetwork()

	MakeInventoryPhysics(inst)
	MakeInventoryFloatable(inst)

	inst.AnimState:SetBank("kyno_ardentpowder")
	inst.AnimState:SetBuild("kyno_ardentpowder")
	inst.AnimState:PlayAnimation("idle")

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("inspectable")
	inst:AddComponent("tradable")
	inst:AddComponent("inventoryitem")

	inst:AddComponent("stackable")
	inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM

	MakeHauntableLaunchAndPerish(inst)

	return inst
end

return Prefab("kyno_ardentpowder", fn, assets)