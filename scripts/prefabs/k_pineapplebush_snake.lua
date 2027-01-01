local prefabs =
{
	"kyno_pineapplebush",
	"snake",
}

local SNAKE_CHANCE = .25
local SNAKE_DIST_SQ = 4

local function SpawnSnake(inst)
	local snake = SpawnPrefab("snake")

	if snake ~= nil then
		local pt = inst:GetPosition()
		local offset = FindWalkableOffset(pt, math.random() * TWOPI, 1, 8, true, false)

		snake.Transform:SetPosition((offset ~= nil and pt + offset or pt):Get())

		inst.SoundEmitter:PlaySound("dontstarve/wilson/pickup_reeds")
	end
end

local function CheckSnake(inst)
	if TUNING.SNAKE_ENABLED == false then
		return
	end

	local player_distsq = inst:GetDistanceSqToClosestPlayer(true)

	if player_distsq ~= nil and player_distsq < SNAKE_DIST_SQ and math.random() < SNAKE_CHANCE then
		SpawnSnake(inst)
	end
end

local function StopChecking(inst)
	if inst.snake_task ~= nil then
		inst.snake_task:Cancel()
		inst.snake_task = nil
	end
end

local function StartChecking(inst)
	StopChecking(inst)

	inst.snake_task = inst:DoPeriodicTask(6, CheckSnake, 1 + math.random() * 5)
end

local function fn()
	local inst = Prefabs["kyno_pineapplebush"].fn()

	inst:SetPrefabName("kyno_pineapplebush_snake")
	inst:SetPrefabNameOverride("kyno_pineapplebush")

	if not TheWorld.ismastersim then
		return inst
	end

	if inst.components.inspectable ~= nil then
		inst.components.inspectable.nameoverride = "kyno_pineapplebush"
	end

	inst:ListenForEvent("entitywake", StartChecking)
	inst:ListenForEvent("entitysleep", StopChecking)

	return inst
end

return Prefab("kyno_pineapplebush_snake", fn, nil, prefabs)