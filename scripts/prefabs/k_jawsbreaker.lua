local assets =
{
	Asset("ANIM", "anim/jawsbreaker.zip"),
	Asset("ANIM", "anim/swap_jawsbreaker.zip"),
	Asset("ANIM", "anim/jawsbreaker_ornament.zip"),

	Asset("IMAGE", "images/inventoryimages/hof_inventoryimages.tex"),
	Asset("ATLAS", "images/inventoryimages/hof_inventoryimages.xml"),
	Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages.xml", 256),
}

local assets_ardent =
{
	Asset("ANIM", "anim/jawsbreaker.zip"),
	Asset("ANIM", "anim/jawsbreaker_ardent.zip"),
	Asset("ANIM", "anim/swap_jawsbreaker_ardent.zip"),
	Asset("ANIM", "anim/jawsbreaker_ardent_ornament.zip"),

	Asset("IMAGE", "images/inventoryimages/hof_inventoryimages_ia.tex"),
	Asset("ATLAS", "images/inventoryimages/hof_inventoryimages_ia.xml"),
	Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages_ia.xml", 256),
}

local prefabs =
{
	"reticule",
	"reticuleaoe",
	"reticuleaoeping",
	"splash_green",
}

local prefabs_ardent =
{
	"explode_large",
	"explodering_fx",
	"obsidiancoconade_explode_fx",
	"reticule",
	"reticuleaoe",
	"reticuleaoeping",
	"splash_green",
}

local PROJECTILE_COLLISION_MASK = COLLISION.GROUND

local function OnHit(inst, attacker, target)
	local x, y, z = inst.Transform:GetWorldPosition()

	local jawsbreaker = SpawnPrefab("jawsbreaker")
	jawsbreaker.Transform:SetPosition(x, 0, z)

	if TheWorld.Map:IsOceanAtPoint(x, y, z) then
		SpawnPrefab("splash_green").Transform:SetPosition(x, y, z)

		if jawsbreaker.components.floater ~= nil and jawsbreaker.components.inventoryitem ~= nil then
			jawsbreaker.components.floater.splash = false
			jawsbreaker.components.inventoryitem:SetLanded(true, false)
			jawsbreaker.components.floater.splash = true
		end
	end
	
	inst:Remove()
end

local function OnExplode(inst)
	local x, y, z = inst.Transform:GetWorldPosition()

	SpawnPrefab("obsidiancoconade_explode_fx").Transform:SetPosition(x, y, z)

	for _, fx_prefab in ipairs({ "explode_large", "explodering_fx" }) do
		local fx = SpawnPrefab(fx_prefab)

		fx.Transform:SetPosition(x, y, z)
		fx.Transform:SetScale(1.3, 1.3, 1.3)
	end
end

local function OnHitArdent(inst, attacker, target)
	local x, y, z = inst.Transform:GetWorldPosition()

	if TheWorld.Map:IsOceanAtPoint(x, y, z) then
		SpawnPrefab("splash_green").Transform:SetPosition(x, y, z)
	end

	inst:AddTag("toughworker")

	inst:AddComponent("explosive")
	inst.components.explosive:SetOnExplodeFn(OnExplode)
	inst.components.explosive.explosivedamage = TUNING.COCONADE_OBSIDIAN_DAMAGE
	inst.components.explosive.explosiverange = TUNING.COCONADE_OBSIDIAN_EXPLOSIONRANGE
	inst.components.explosive.buildingdamage = TUNING.COCONADE_OBSIDIAN_BUILDINGDAMAGE

	if attacker ~= nil and attacker:IsValid() then
		if attacker:HasTag("player") and not TheNet:GetPVPEnabled() then
			inst.components.explosive:SetPvpAttacker(attacker)
		else
			inst.components.explosive:SetAttacker(attacker)
		end
	end

	inst.components.explosive:OnBurnt()
end

local function OnEquip(inst, owner)
	owner.AnimState:OverrideSymbol("swap_object", inst.swap_build, "swap_jawsbreaker")
	
	owner.AnimState:Show("ARM_carry")
	owner.AnimState:Hide("ARM_normal")
end

local function OnUnequip(inst, owner)
	owner.AnimState:ClearOverrideSymbol("swap_object")
	
	owner.AnimState:Hide("ARM_carry")
	owner.AnimState:Show("ARM_normal")
end

local function OnThrown(inst)
	inst:AddTag("NOCLICK")
	inst.persists = false

	if inst.components.inventoryitem ~= nil then
		inst.components.inventoryitem:SetLanded(false, false)
		inst.components.inventoryitem.pushlandedevents = false
	end

	inst.AnimState:PlayAnimation("spin_loop", true)
	inst.AnimState:SetDeltaTimeMultiplier(1.5)

	inst.Physics:SetMass(1)
	inst.Physics:SetFriction(0)
	inst.Physics:SetDamping(0)
	inst.Physics:SetCollisionGroup(COLLISION.CHARACTERS)
	inst.Physics:ClearCollisionMask()
	inst.Physics:SetCollisionMask(PROJECTILE_COLLISION_MASK)
	inst.Physics:SetCapsule(.2, .2)
end

local function ReticuleTargetFn()
	local pos = Vector3()
	
	for r = 6.5, 3.5, -.25 do
		pos.x, pos.y, pos.z = ThePlayer.entity:LocalToWorldSpace(r, 0, 0)
		if TheWorld.Map:IsOceanAtPoint(pos.x, pos.y, pos.z, false) then
			return pos
		end
	end
	
	return pos
end

local function ReticuleTargetFnArdent()
	return Vector3(ThePlayer.entity:LocalToWorldSpace(12, 0, 0))
end

local function OnAddProjectile(inst)
	if inst.components.complexprojectile ~= nil then
		inst.components.complexprojectile:SetHorizontalSpeed(15)
		inst.components.complexprojectile:SetGravity(-35)
		inst.components.complexprojectile:SetLaunchOffset(Vector3(.25, 1, 0))
		inst.components.complexprojectile:SetOnLaunch(OnThrown)
		inst.components.complexprojectile:SetOnHit(OnHit)
	end
end

local function OnAddProjectileArdent(inst)
	OnAddProjectile(inst)

	if inst.components.complexprojectile ~= nil then
		inst.components.complexprojectile:SetHorizontalSpeed(27)
		inst.components.complexprojectile:SetOnHit(OnHitArdent)
	end
end

local function ThrowArdent(self, pt, thrower)
	if thrower == nil or not thrower:HasTag("player") or thrower.components.inventory == nil then
		return self:_Throw(pt, thrower)
	end

	local projectile = thrower.components.inventory ~= nil and thrower.components.inventory:DropItem(self.inst, false)

	if projectile ~= nil then
		if projectile.components.oceanthrowable ~= nil then
			projectile.components.oceanthrowable:AddProjectile()
		end

		if projectile.components.complexprojectile ~= nil then
			projectile.components.complexprojectile:Launch(Vector3(pt:Get()), thrower)
		end
	end

	return true
end

local function OnPutInInventory(inst, owner)
    if owner ~= nil and owner:IsValid() then
        owner:PushEvent("learncookbookstats", inst.prefab)
    end
end

local function OnEaten(inst, eater)
	local JAWSBREAKER_TAGS = TUNING.JAWSBREAKER_TAGS

	-- See hof_stategraphs.lua for more info, shark works differently. 
	if eater:HasOneOfTags(JAWSBREAKER_TAGS) then
		if eater.components.health ~= nil and not eater.components.health:IsDead() then
			eater.components.health:Kill()
		end
	end
end

local function ExplodeOnEater(eater)
	local jawsbreaker = SpawnPrefab("jawsbreaker_ardent")

	jawsbreaker.Transform:SetPosition(eater.Transform:GetWorldPosition())
	OnHitArdent(jawsbreaker, eater)

	if eater:IsValid() and eater.components.health ~= nil and not eater.components.health:IsDead() then
		eater.components.health:DoDelta(-TUNING.KYNO_JAWSBREAKER_ARDENT_EATEN_DAMAGE, nil, "jawsbreaker_ardent", nil, nil, true)
	end
end

-- Waits for the food to be removed from the eater first.
local function OnEatenArdent(inst, eater)
	eater:DoTaskInTime(0, ExplodeOnEater)
end

local function OnLanded(inst)
	local x, y, z = inst.Transform:GetWorldPosition()
	
	if TheWorld.Map:IsOceanAtPoint(x, y, z, false) then
		inst.AnimState:PlayAnimation("idle_water", true)
	else
		inst.AnimState:PlayAnimation("idle")
	end
end

local function commonfn(build, reticulefn)
	local inst = CreateEntity()
	
	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddSoundEmitter()
	inst.entity:AddNetwork()

	inst.Transform:SetTwoFaced()
	
	MakeInventoryPhysics(inst)
	MakeInventoryFloatable(inst, "med", .02, .72)

	inst.AnimState:SetBank("jawsbreaker")
	inst.AnimState:SetBuild(build)

	if build ~= "jawsbreaker" then
		inst.AnimState:OverrideSymbol("jawsbreaker", build, build)
	end

	inst.AnimState:PlayAnimation("idle")
	inst.AnimState:SetDeltaTimeMultiplier(.75)

	inst:AddComponent("reticule")
	inst.components.reticule.targetfn = reticulefn
	inst.components.reticule.ease = true

	inst:AddTag("honeyed")
	inst:AddTag("nospice")
	inst:AddTag("luckyitem")
	inst:AddTag("marinefood")
	inst:AddTag("jawsbreaker")
	inst:AddTag("winter_ornament")
	inst:AddTag("allow_action_on_impassable")
	inst:AddTag("itemshowcaser_valid")
	inst:AddTag("dailyrecipe_sign_valid")
	
	inst.entity:SetPristine()
	
	if not TheWorld.ismastersim then
		return inst
	end

	inst.swap_build = "swap_"..build

	inst.winter_ornamentid = build
	inst.winter_ornament_build = build.."_ornament"

	inst:AddComponent("locomotor")
	inst:AddComponent("inspectable")
	inst:AddComponent("inventoryitem")
	inst:AddComponent("bait")
	
	inst:AddComponent("oceanthrowable")
	inst.components.oceanthrowable:SetOnAddProjectileFn(OnAddProjectile)
	
	inst:AddComponent("luckitem")
	inst.components.luckitem:SetLuck(TUNING.KYNO_LUCK_MEDLARGE)

	inst:AddComponent("stackable")
	inst.components.stackable.maxsize = TUNING.STACK_SIZE_MEDITEM
	
	inst:AddComponent("equippable")
	inst.components.equippable:SetOnEquip(OnEquip)
	inst.components.equippable:SetOnUnequip(OnUnequip)
	inst.components.equippable.equipstack = true
	
	inst:AddComponent("weapon")
	inst.components.weapon:SetDamage(TUNING.UNARMED_DAMAGE)

	inst:AddComponent("forcecompostable")
	inst.components.forcecompostable.green = true
	
	inst:AddComponent("edible")
	inst.components.edible.healthvalue = -30
	inst.components.edible.hungervalue = 12.5
	inst.components.edible.sanityvalue = 33
	inst.components.edible.foodtype = FOODTYPE.RAW
	inst.components.edible.secondaryfoodtype = FOODTYPE.MEAT
	inst.components.edible:SetOnEatenFn(OnEaten)
	
	inst:ListenForEvent("on_landed", OnLanded)
	inst:ListenForEvent("onputininventory", OnPutInInventory)
	
	MakeHauntableLaunch(inst)

	return inst
end

local function fn()
	return commonfn("jawsbreaker", ReticuleTargetFn)
end

local function ardentfn()
	local inst = commonfn("jawsbreaker_ardent", ReticuleTargetFnArdent)

	if not TheWorld.ismastersim then
		return inst
	end

	inst.components.oceanthrowable:SetOnAddProjectileFn(OnAddProjectileArdent)
	inst.components.edible:SetOnEatenFn(OnEatenArdent)

	inst:AddComponent("throwable")
	inst.components.throwable._Throw = inst.components.throwable.Throw
	inst.components.throwable.Throw = ThrowArdent

	return inst
end

local prefs = { Prefab("jawsbreaker", fn, assets, prefabs) }

if TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED then
	table.insert(prefs, Prefab("jawsbreaker_ardent", ardentfn, assets_ardent, prefabs_ardent))
end

return unpack(prefs)