local assets =
{
	Asset("ANIM", "anim/kyno_contributorsstatue.zip"),
}

local prefabs =
{
	"rocks",
	"cutstone",
	"rock_break_fx",
}

local VARIANTS = { "A", "B" }
local BODIES   = { "statue_body_spoon", "statue_body_fue", "statue_body_spatula" }

local function OnSetBody(inst, body)
	inst.body = body
	inst.AnimState:OverrideSymbol("statue_body", HofGetBuild("kyno_contributorsstatue"), body)
end

local function OnUpdateAnim(inst, workleft)
	local maxwork = TUNING.KYNO_CONTRIBUTORSSTATUE_WORKLEFT
	local stage = (workleft < maxwork / 3 and "low") or (workleft < maxwork * 2 / 3 and "med") or "full"

	inst.AnimState:PlayAnimation(stage.."_"..VARIANTS[inst.variant], true)
end

local function OnSetOrientation(inst)
	inst.variant = inst.variant % #VARIANTS + 1

	if inst.components.workable ~= nil then
		OnUpdateAnim(inst, inst.components.workable.workleft)
	end
end

local function OnWork(inst, worker, workleft)
	if workleft <= 0 then
		local pos = inst:GetPosition()
		local fx = SpawnPrefab("rock_break_fx")

		if fx ~= nil then
			fx.Transform:SetPosition(pos:Get())
		end

		if inst.components.lootdropper ~= nil then
			inst.components.lootdropper:DropLoot()
		end

		inst:Remove()
	else
		OnUpdateAnim(inst, workleft)
	end
end

local function OnActivate(inst, doer)
	if doer ~= nil and doer:HasTag("player") then
		doer:ShowPopUp(POPUPS.CONTRIBUTORS, true)
	end

	if inst.components.activatable ~= nil then
		inst.components.activatable.inactive = true
	end
end

local function GetVerb()
	return "DAILYRECIPE" -- "See"
end

local function OnSave(inst, data)
	data.body = inst.body
	data.variant = inst.variant
end

local function OnLoad(inst, data)
	if data ~= nil then
		if data.body ~= nil then
			OnSetBody(inst, data.body)
		end

		if data.variant ~= nil and VARIANTS[data.variant] ~= nil then
			inst.variant = data.variant
		end
	end

	if inst.components.workable ~= nil then
		OnUpdateAnim(inst, inst.components.workable.workleft)
	end
end

local function fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddSoundEmitter()
	inst.entity:AddNetwork()

	local minimap = inst.entity:AddMiniMapEntity()
	minimap:SetIcon("kyno_contributorsstatue.tex")

	MakeObstaclePhysics(inst, .66)

	inst.AnimState:SetBank("kyno_contributorsstatue")
	inst.AnimState:SetBuild(HofGetBuild("kyno_contributorsstatue"))
	inst.AnimState:PlayAnimation("full_A", true)

	inst:AddTag("statue")
	inst:AddTag("structure")
	inst:AddTag("rotatableobject")

	inst.GetActivateVerb = GetVerb

	MakeSnowCoveredPristine(inst)

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst.variant = 1
	inst.SetOrientation = OnSetOrientation

	OnSetBody(inst, BODIES[math.random(#BODIES)])

	inst:AddComponent("inspectable")
	inst:AddComponent("lootdropper")
	inst:AddComponent("savedrotation")

	inst:AddComponent("activatable")
	inst.components.activatable.OnActivate = OnActivate
	inst.components.activatable.quickaction = true

	inst:AddComponent("workable")
	inst.components.workable:SetWorkAction(ACTIONS.MINE)
	inst.components.workable:SetOnWorkCallback(OnWork)
	inst.components.workable:SetWorkLeft(TUNING.KYNO_CONTRIBUTORSSTATUE_WORKLEFT)
	inst.components.workable.savestate = true

	MakeHauntableWork(inst)

	MakeSnowCovered(inst)
	SetLunarHailBuildupAmountSmall(inst)

	inst.OnSave = OnSave
	inst.OnLoad = OnLoad

	return inst
end

local function placerfn(inst)
	local build = HofGetBuild("kyno_contributorsstatue")

	inst.AnimState:SetBuild(build)
	inst.AnimState:OverrideSymbol("statue_body", build, "statue_body_spatula")
end

return Prefab("kyno_contributorsstatue", fn, assets, prefabs),
MakePlacer("kyno_contributorsstatue_placer", "kyno_contributorsstatue", "kyno_contributorsstatue", "full_A", false, nil, nil, nil, nil, nil, placerfn)