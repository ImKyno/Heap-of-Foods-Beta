function HofGetSeason()
	return TheWorld.state.season
end

function HofIsSeason(season)
	return HofGetSeason() == season
end

function HofIsIslandWorld()
	return TheWorld ~= nil and (TheWorld:HasTag("island") or TheWorld:HasTag("volcano"))
end

function HofGetBuild(build)
	return build
end

function HofGetIcon(icon)
	return icon
end

function SpawnLootForPicker(prefab, amount, picker, pos, inst)
	for i = 1, amount do
		local loot = SpawnPrefab(prefab)

		if loot ~= nil then
			if picker ~= nil and picker.components.inventory ~= nil then
				picker.components.inventory:GiveItem(loot, nil, pos)
			else
				LaunchAt(loot, inst, nil, 1, 1)
			end
		end
	end
end

function ChooseWeightedRandom(choices)
	local function weighted_total(choices)
		local total = 0

		for choice, weight in pairs(choices) do
			total = total + weight
		end

		return total
	end

	local threshold = math.random() * weighted_total(choices)
	local last_choice

	for choice, weight in pairs(choices) do
		threshold = threshold - weight

		if threshold <= 0 then
			return choice
		end

		last_choice = choice
	end

	return last_choice
end

function IsSerenityBiome(inst)
	if inst ~= nil and inst:IsValid() and TheWorld.Map:IsVisualGroundAtPoint(inst.Transform:GetWorldPosition()) then
		local node = TheWorld.Map:FindNodeAtPoint(inst.Transform:GetWorldPosition())
		return node and node.tags and table.contains(node.tags, "SerenityArea")
	end

	return false
end

function IsSerenityBiomeAtPoint(x, y, z)
	if TheWorld.Map:IsVisualGroundAtPoint(x, y, z) then
		local node = TheWorld.Map:FindNodeAtPoint(x, y, z)
		return node and node.tags and table.contains(node.tags, "SerenityArea")
	end

	return false
end

function IsMeadowBiome(inst)
	if inst ~= nil and inst:IsValid() and TheWorld.Map:IsVisualGroundAtPoint(inst.Transform:GetWorldPosition()) then
		local node = TheWorld.Map:FindNodeAtPoint(inst.Transform:GetWorldPosition())
		return node and node.tags and table.contains(node.tags, "MeadowArea")
	end

	return false
end

function IsMeadowBiomeAtPoint(x, y, z)
	if TheWorld.Map:IsVisualGroundAtPoint(x, y, z) then
		local node = TheWorld.Map:FindNodeAtPoint(x, y, z)
		return node and node.tags and table.contains(node.tags, "MeadowArea")
	end

	return false
end

function IsWreckBiome(inst)
	if inst ~= nil and inst:IsValid() and TheWorld.Map:IsVisualGroundAtPoint(inst.Transform:GetWorldPosition()) then
		local node = TheWorld.Map:FindNodeAtPoint(inst.Transform:GetWorldPosition())
		return node and node.tags and table.contains(node.tags, "WreckArea")
	end

	return false
end

function IsWreckBiomeAtPoint(x, y, z)
	if TheWorld.Map:IsVisualGroundAtPoint(x, y, z) then
		local node = TheWorld.Map:FindNodeAtPoint(x, y, z)
		return node and node.tags and table.contains(node.tags, "WreckArea")
	end

	return false
end

local function GetRandomPosition(caster, teleportee, target_in_ocean)
	if target_in_ocean then
		local pt = TheWorld.Map:FindRandomPointInOcean(20)

		if pt ~= nil then
			return pt
		end

		local from_pt = teleportee:GetPosition()
		local offset = FindSwimmableOffset(from_pt, math.random() * 2 * PI, 90, 16)
		or FindSwimmableOffset(from_pt, math.random() * 2 * PI, 60, 16)
		or FindSwimmableOffset(from_pt, math.random() * 2 * PI, 30, 16)
		or FindSwimmableOffset(from_pt, math.random() * 2 * PI, 15, 16)

		if offset ~= nil then
			return from_pt + offset
		end

		return teleportee:GetPosition()
	else
		local centers = {}

		for i, node in ipairs(TheWorld.topology.nodes) do
			if TheWorld.Map:IsPassableAtPoint(node.x, 0, node.y) and node.type ~= NODE_TYPE.SeparatedRoom then
				table.insert(centers, {x = node.x, z = node.y})
			end
		end

		if #centers > 0 then
			local pos = centers[math.random(#centers)]
			return Point(pos.x, 0, pos.z)
		else
			return caster:GetPosition()
		end
	end
end

local function TeleportEnd(teleportee, locpos, loctarget, eater)
	if loctarget ~= nil and loctarget:IsValid() and loctarget.onteleto ~= nil then
		loctarget:onteleto()
	end

	local teleportfx = SpawnPrefab("explode_reskin")
	teleportfx.Transform:SetPosition(teleportee.Transform:GetWorldPosition())

	if teleportee.components.talker ~= nil then
		teleportee.components.talker:Say(GetString(teleportee, "ANNOUNCE_TOWNPORTALTELEPORT"))
	end

	if teleportee:HasTag("player") then
		teleportee.sg.statemem.teleport_task = nil
		teleportee.sg:GoToState(teleportee:HasTag("playerghost") and "appear" or "wakeup")
	else
		teleportee:Show()

		if teleportee.DynamicShadow ~= nil then
			teleportee.DynamicShadow:Enable(true)
		end

		if teleportee.components.health ~= nil then
			teleportee.components.health:SetInvincible(false)
		end

		teleportee:PushEvent("teleported")
	end
end

local function TeleportContinue(teleportee, locpos, loctarget, eater)
	if teleportee.Physics ~= nil then
		teleportee.Physics:Teleport(locpos.x, 0, locpos.z)
	else
		teleportee.Transform:SetPosition(locpos.x, 0, locpos.z)
	end

	if teleportee:HasTag("player") then
		teleportee:SnapCamera()
		teleportee:ScreenFade(true, 1)
		teleportee.sg.statemem.teleport_task = teleportee:DoTaskInTime(1, TeleportEnd, locpos, loctarget)
	else
		TeleportEnd(teleportee, locpos, loctarget)
	end
end

local function TeleportStart(teleportee, eater, caster, loctarget, target_in_ocean)
	local ground = TheWorld

	local locpos = teleportee.components.teleportedoverride ~= nil and teleportee.components.teleportedoverride:GetDestPosition()
	or loctarget == nil and GetRandomPosition(eater, teleportee, target_in_ocean)
	or loctarget.teletopos ~= nil and loctarget:teletopos()
	or loctarget:GetPosition()

	if teleportee.components.locomotor ~= nil then
		teleportee.components.locomotor:StopMoving()
	end

	local teleportfx = SpawnPrefab("explode_reskin")
	teleportfx.Transform:SetPosition(teleportee.Transform:GetWorldPosition())

	local isplayer = teleportee:HasTag("player")

	if isplayer then
		teleportee.sg:GoToState("forcetele")
	else
		if teleportee.components.health ~= nil then
			teleportee.components.health:SetInvincible(true)
		end

		if teleportee.DynamicShadow ~= nil then
			teleportee.DynamicShadow:Enable(false)
		end

		teleportee:Hide()
	end

	if isplayer then
		teleportee.sg.statemem.teleport_task = teleportee:DoTaskInTime(3, TeleportContinue, locpos, loctarget)
	else
		TeleportContinue(teleportee, locpos, loctarget)
	end
end

local TELEPORT_MUST_TAGS = { "locomotor" }
local TELEPORT_CANT_TAGS = { "playerghost", "INLIMBO" }

function OnFoodTeleport(inst, eater)
	local caster = inst.components.inventoryitem.owner or eater

	if eater == nil then
		eater = caster
	end

	local x, y, z = eater.Transform:GetWorldPosition()
	local target_in_ocean = eater.components.locomotor ~= nil and eater.components.locomotor:IsAquatic()
	local loctarget = eater.components.minigame_participator ~= nil and eater.components.minigame_participator:GetMinigame()
	or eater.components.teleportedoverride ~= nil and eater.components.teleportedoverride:GetDestTarget()
	or eater.components.hitchable ~= nil and eater:HasTag("hitched") and eater.components.hitchable.hitched or nil

	if eater:HasTag("player") then
		TeleportStart(eater, inst, caster, loctarget, target_in_ocean)
	end
end

function OnFoodNaughtiness(inst, eater)
	SpawnPrefab("krampuswarning_lvl3").Transform:SetPosition(inst.Transform:GetWorldPosition())

	local function KrampusSpawnPoint(pt)
		if not TheWorld.Map:IsAboveGroundAtPoint(pt:Get()) then
			pt = FindNearbyLand(pt, 1) or pt
		end

		local offset = FindWalkableOffset(pt, math.random() * 2 * PI, 15, 12, true)

		if offset ~= nil then
			offset.x = offset.x + pt.x
			offset.z = offset.z + pt.z
			return offset
		end
	end

	local spawn_pt = KrampusSpawnPoint(eater:GetPosition())

	if spawn_pt ~= nil then
		local krampus = SpawnPrefab("krampus")
		krampus.Physics:Teleport(spawn_pt:Get())
	end
end

function OnFoodRollFortune(inst, eater)
	if math.random() < TUNING.KYNO_FORTUNECOOKIEBUFF_TRIGGER_CHANCE then
		local good_luck = false

		if eater.components.luckuser ~= nil then
			good_luck = TryLuckRoll(eater, TUNING.KYNO_FORTUNECOOKIEBUFF_GOODLUCK_CHANCE, HofLuckFormulas.FoodFortuneGood)
		else
			good_luck = math.random() < TUNING.KYNO_FORTUNECOOKIEBUFF_GOODLUCK_CHANCE
		end

		-- This bypasses the Food Healing Sickness.
		if good_luck then
			if eater.components.health ~= nil then
				eater.components.health:DoDelta(9999)
			end

			if eater.components.hunger ~= nil then
				eater.components.hunger:DoDelta(9999)
			end

			if eater.components.sanity ~= nil then
				eater.components.sanity:DoDelta(9999)
			end

			if eater.components.talker ~= nil and eater:HasTag("player") then
				eater.components.talker:Say(STRINGS.FORTUNE_COOKIE_GOOD[math.random(#STRINGS.FORTUNE_COOKIE_GOOD)])
			end
		else
			if eater.components.health ~= nil then
				eater.components.health:SetPercent(.2)
			end

			if eater.components.hunger ~= nil then
				eater.components.hunger:DoDelta(-9999)
			end

			if eater.components.sanity ~= nil then
				eater.components.sanity:DoDelta(-9999)
			end

			if eater.components.talker ~= nil and eater:HasTag("player") then
				eater.components.talker:Say(STRINGS.FORTUNE_COOKIE_BAD[math.random(#STRINGS.FORTUNE_COOKIE_BAD)])
			end
		end
	else
		if eater.components.talker ~= nil and eater:HasTag("player") then
			eater.components.talker:Say(STRINGS.FORTUNE_COOKIE_QUOTES[math.random(#STRINGS.FORTUNE_COOKIE_QUOTES)])
		end
	end
end

function GetOceanTrapInventoryPrefab(fish)
	if TUNING.HOF_OCEANTRAP_PREFAB_INDEX[fish.prefab] ~= nil then
		return TUNING.HOF_OCEANTRAP_PREFAB_INDEX[fish.prefab]
	end

	-- Default fallback for oceanfish.
	return fish.prefab.."_inv"
end

function SpawnWhaleCarcassEnemies(inst, player)
	local function EnemySpawnPoint(pt)
		if not TheWorld.Map:IsAboveGroundAtPoint(pt:Get()) then
			pt = FindNearbyOcean(pt, 1) or pt
		end

		local offset = FindSwimmableOffset(pt, math.random() * 8 * PI, 20, 12, true)

		if offset ~= nil then
			offset.x = offset.x + pt.x
			offset.z = offset.z + pt.z
			return offset
		end
	end

	local spawn_pt = EnemySpawnPoint(inst:GetPosition())
	local spawn_pirate = false
	local spawn_enemy = false

	if player ~= nil and player.components.luckuser ~= nil then
		spawn_pirate = TryLuckRoll(player, TUNING.KYNO_WHALE_PIRATE_CHANCE, HofLuckFormulas.WhaleCarcassEnemies)
		spawn_enemy = not spawn_pirate and TryLuckRoll(player, TUNING.KYNO_WHALE_ENEMY_CHANCE, HofLuckFormulas.WhaleCarcassEnemies)
	else
		local roll = math.random()
		spawn_pirate = roll < TUNING.KYNO_WHALE_PIRATE_CHANCE
		spawn_enemy = not spawn_pirate and roll < TUNING.KYNO_WHALE_ENEMY_CHANCE
	end

	if spawn_pirate and TUNING.PIRATE_RAIDS_ENABLED and player ~= nil and TheWorld.components.piratespawner ~= nil then
		local platform = player:GetCurrentPlatform()

		if platform ~= nil then
			TheWorld.components.piratespawner:SpawnPiratesForPlayer(player)
		end
	elseif spawn_enemy and player ~= nil then
		if spawn_pt ~= nil then
			local prefab = nil

			if TUNING.SHARK_SPAWN_CHANCE > 0 and TUNING.GNARWAIL_SPAWN_CHANCE > 0 then
				prefab = math.random() < TUNING.KYNO_WHALE_SHARK_CHANCE and "shark" or "gnarwail"
			elseif TUNING.SHARK_SPAWN_CHANCE > 0 then
				prefab = "shark"
			elseif TUNING.GNARWAIL_SPAWN_CHANCE > 0 then
				prefab = "gnarwail"
			else
				return
			end

			local enemy = SpawnPrefab(prefab)
			enemy.Physics:Teleport(spawn_pt:Get())

			if enemy.components.combat ~= nil then
				enemy.components.combat:SetTarget(player)
			end
		end
	end
end

function ForceCombatGiveUp(player)
	local x, y, z = player.Transform:GetWorldPosition()
	local ents = TheSim:FindEntities(x, y, z, 30, { "_combat" }, { "INLIMBO" })

	for _, ent in ipairs(ents) do
		if ent.components.combat ~= nil and ent.components.combat.target == player then
			ent.components.combat:GiveUp()
		end
	end
end

function SpawnDailyRecipeCard(recipe, giver, pos, inst)
	if recipe == nil then
		return nil
	end

	local data = TheWorld.net.components.dailyrecipe ~= nil and TheWorld.net.components.dailyrecipe:GetDailyRecipeData(recipe)

	if data == nil then
		return nil
	end

	local isbrewing = data.system == "brewing"

	local prefab = isbrewing and "kyno_brewingrecipecard" or "cookingrecipecard"
	local card = SpawnPrefab(prefab)

	if card == nil then
		return nil
	end

	card.recipe_name = recipe

	if isbrewing then
		card.brewer_name = data.cooker
	else
		card.cooker_name = data.cooker
	end

	if card.components.named ~= nil then
		card.components.named:SetName(subfmt(STRINGS.NAMES.COOKINGRECIPECARD, { item = data.name }))
	end

	if giver ~= nil and giver.components.inventory ~= nil then
		giver.components.inventory:GiveItem(card)
	elseif pos ~= nil then
		card.Transform:SetPosition(pos:Get())
	else
		LaunchAt(card, inst, nil, 1, 1)
	end

	return card
end

-- Use to replace loot prefabs in their LootTables.
function ReplaceLootTablePrefab(prefab, from, to)
	for i, tbl in ipairs(LootTables[prefab]) do
		if tbl[1] == from then
			tbl[1] = to
		end
	end
end

-- For Elder Mandrake.
function HasVeggieInInventoryFor_Checker(item)
	return item.components.edible ~= nil and item.components.edible.foodtype == FOODTYPE.VEGGIE
	and not item:HasTag("smallcreature")
end

function HasVeggieInInventoryFor(inst)
	local inventory = inst.components.inventory

	if inventory == nil then
		return false
	end

	if inventory:EquipHasTag("hidesveggies") then
		return false
	end

	return inventory:FindItem(HasVeggieInInventoryFor_Checker) ~= nil
end

local SLEEPTARGETS_CANT_TAGS = { "soundproof", "playerghost", "FX", "DECOR", "INLIMBO" }
local SLEEPTARGETS_ONEOF_TAGS = { "sleeper" }

function DoAreaSleepFromFood(inst, knockout)
	local range = TUNING.KYNO_ELDERMANDRAKE_SLEEP_RANGE - 5
	local duration = TUNING.KYNO_ELDERMANDRAKE_SLEEP_DURATION - 5

	local x, y, z = inst.Transform:GetWorldPosition()
	local ents = TheSim:FindEntities(x, y, z, range, nil, SLEEPTARGETS_CANT_TAGS, SLEEPTARGETS_ONEOF_TAGS)

	for i, v in ipairs(ents) do
		if not (v.components.freezable ~= nil and v.components.freezable:IsFrozen())
		and not (v.components.pinnable ~= nil and v.components.pinnable:IsStuck())
		and not (v.components.fossilizable ~= nil and v.components.fossilizable:IsFossilized()) then
			local mount = v.components.rider ~= nil and v.components.rider:GetMount() or nil

			if mount ~= nil then
				mount:PushEvent("ridersleep", { sleepiness = 7, sleeptime = duration })
			end

			if v:HasTag("player") then
				v:PushEvent("yawn", { grogginess = 4, knockoutduration = duration })
			elseif v.components.sleeper ~= nil then
				v.components.sleeper:AddSleepiness(7, duration)
			elseif v.components.grogginess ~= nil then
				v.components.grogginess:AddGrogginess(4, duration)
			else
				v:PushEvent("knockedout")
			end
		end
	end
end

function PlantBoosterBonusYield(inst, data)
	if not inst._bonus_yield then
		return
	end

	local picker = data ~= nil and data.picker or nil
	local pt = inst:GetPosition()

	-- Farm Plants use lootdropper for picking.
	if inst.components.pickable ~= nil then
		local use_lootdropper = inst.components.pickable.use_lootdropper_for_product

		if use_lootdropper ~= nil and inst.components.lootdropper ~= nil then
			local loot = inst.components.lootdropper:GenerateLoot()

			for _, prefab in ipairs(loot) do
				local item = SpawnPrefab(prefab)

				if item ~= nil then 
					if picker ~= nil and picker.components.inventory ~= nil and item.components.inventoryitem ~= nil then
						picker.components.inventory:GiveItem(item, nil, pt)
					else
						LaunchAt(item, inst, nil, 1, 1)
					end
				end
			end
		else
			local product = inst.components.pickable ~= nil and inst.components.pickable.product or nil

			if product ~= nil then
				local item = SpawnPrefab(product)

				if item ~= nil then
					if picker ~= nil and picker.components.inventory ~= nil and item.components.inventoryitem ~= nil then
						picker.components.inventory:GiveItem(item, nil, pt)
					else
						LaunchAt(item, inst, nil, 1, 1)
					end
				end
			end
		end
	end
end

function SetupInstakillOnHit(config)
	-- chance          = 1.0 (100%)
	-- blocked_tags    = {}
	-- blocked_prefabs = {}
	-- require_night   = false
	-- fx_prefab       = nil

	return function(attacker, data)
		local target = (data ~= nil and (data.target or data.victim)) or nil

		if target == nil or not target:IsValid() then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Instakill: Target is nil.")
			end

			return
		end

		if attacker == nil or not attacker:IsValid() then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Instakill: Attacker is nil.")
			end

			return
		end

		if target.components.health == nil or target.components.health:IsDead() then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Instakill: Target does not have Health component.")
			end

			return
		end

		if config.blocked_tags ~= nil then
			for _, tag in ipairs(config.blocked_tags) do
				if target:HasTag(tag) then
					if TUNING.HOF_DEBUG_MODE then
						print("Heap of Foods Mod - Instakill: Blocked! Reason: Invalid Tag.")
					end

					return
				end
			end
		end

		if config.blocked_prefabs ~= nil then
			for _, prefab in ipairs(config.blocked_prefabs) do
				if target.prefab == prefab then
					if TUNING.HOF_DEBUG_MODE then
						print("Heap of Foods Mod - Instakill: Blocked! Reason: Invalid Prefab.")
					end

					return
				end
			end
		end

		if config.require_night and not TheWorld.state.isnight then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Instakill: Blocked! Reason: Invalid Phase.")
			end

			return
		end

		local chance = config.chance or 1.0

		if math.random() > chance then
			if TUNING.HOF_DEBUG_MODE then
				print("Heap of Foods Mod - Instakill: Blocked! Reason: Lower Chance.")
			end

			return
		end

		if TUNING.HOF_DEBUG_MODE then
			print("Heap of Foods Mod - Instakill: Target:", target, target.prefab)
			print("Heap of Foods Mod - Instakill: Attacker:", attacker, attacker.prefab)
			print("Heap of Foods Mod - Instakill: Is Night:", TheWorld.state.isnight)
		end

		if config.fx_prefab ~= nil then
			local fx = SpawnPrefab(config.fx_prefab)

			if fx ~= nil then
				fx.Transform:SetPosition(target.Transform:GetWorldPosition())
			end
		end

		target.components.health:Kill()

		if TUNING.HOF_DEBUG_MODE then
			print("Heap of Foods Mod - Instakill: Killed:", target.prefab)
		end
	end
end

-- This event is pushed in the world but saved in the listener.
function PushOversizedGrownEvent(inst)
	TheWorld:PushEvent("ms_oversizedcropgrown", { plant = inst })

	if TUNING.HOF_DEBUG_MODE then
		print("Heap of Foods Mod - Growable: Oversized Crop grown:", inst)
	end
end

-- Launch at random position if launcher is nil.
function LaunchAtRandomly(inst, launcher, basespeed)
	if inst ~= nil and inst.Physics ~= nil and inst.Physics:IsActive() then
		local x, y, z = inst.Transform:GetWorldPosition()
		local vx, vz

		if launcher ~= nil and launcher.Transform ~= nil then
			local x1, y1, z1 = launcher.Transform:GetWorldPosition()
			vx, vz = x - x1, z - z1
		else
			local angle = math.random() * TWOPI
			local spd = (basespeed or 5) + math.random() * 2

			inst.Physics:Teleport(x, .1, z)
			inst.Physics:SetVel(math.cos(angle) * spd, 10, math.sin(angle) * spd)

			return
		end

		local spd = math.sqrt(vx * vx + vz * vz)
		local angle = spd > 0 and math.atan2(vz / spd, vx / spd) + (math.random() * 20 - 10) * DEGREES or math.random() * TWOPI
		spd = (basespeed or 5) + math.random() * 2

		inst.Physics:Teleport(x, .1, z)
		inst.Physics:SetVel(math.cos(angle) * spd, 10, math.sin(angle) * spd)
	end
end

-- Checking if another Mod is enabled through their crafting recipes. (client-side).
function ModdedRecipeExists(...)
	for _, recipe in ipairs({...}) do
		if AllRecipes[recipe] ~= nil then
			return true
		end
	end

	return false
end

function IsPlayerSkillActivated(inst, skill)
	return inst.components.skilltreeupdater ~= nil and inst.components.skilltreeupdater:IsActivated(skill)
end

function IsWX78PossessedBody(wx)
	return wx ~= nil and wx.prefab == "wx78_possessedbody"
end

function IsWX78PossessedBackupBody(wx)
	return wx ~= nil and wx.prefab == "wx78_backupbody" and wx.is_possessed == true
end

function WX78UsesBrewerTransfer(wx)
	return IsWX78PossessedBody(wx) or IsWX78PossessedBackupBody(wx)
end

-- Used by Backup/Possessed Body to transfer data.
function GetWX78TransferKey(wx, inst)
	if wx == nil or not wx:IsValid() then
		return nil
	end

	-- Possessed Body transfer keeps the same key on the chip.
	-- While the original body is reconstructed through wx78_backupbody.
	if WX78UsesBrewerTransfer(wx) then
		if inst ~= nil and inst._brewer_transfer_key ~= nil then
			return inst._brewer_transfer_key
		end

		return tostring(wx.GUID)
	end

	return tostring(wx.GUID)
end

function StartAnimalFeederCooldown(inst, time)
	if inst._animalfeeder_cooldown_task ~= nil then
		inst._animalfeeder_cooldown_task:Cancel()
		inst._animalfeeder_cooldown_task = nil
	end

	inst._animalfeeder_cooldown = true
	inst._next_animalfeeder_time = time
	inst._animalfeeder_cooldown_start = GetTime()

	inst._animalfeeder_cooldown_task = inst:DoTaskInTime(time, function(inst)
		inst._animalfeeder_cooldown_task = nil
		inst._animalfeeder_cooldown = nil
		inst._next_animalfeeder_time = nil
		inst._animalfeeder_cooldown_start = nil
	end)
end

local FOOD_SPEED_MULTIPLIER_KEYS =
{
	positive = "kyno_speedbuff_positive",
	negative = "kyno_speedbuff_negative",
}

function UpdateFoodSpeedMultiplier(inst, target, key, modifier, group)
	if inst == nil or target == nil or not target:IsValid() then
		return
	end

	group = group or "positive"

	local data = inst._speedmultiplier_data

	if data == nil then
		data = {}
		inst._speedmultiplier_data = data
	end

	local active = target._food_speedmultiplier_active

	if active == nil then
		active = {}
		target._food_speedmultiplier_active = active
	end

	local previous = active[group]

	if previous ~= nil and previous.inst ~= inst then
		if TUNING.HOF_LEGACY_SPEED then
			if target.components.locomotor ~= nil then
				target.components.locomotor:RemoveExternalSpeedMultiplier(target, previous.key)
			end
		elseif target.components.playerspeedmult ~= nil then
			target.components.playerspeedmult:RemoveSpeedMult(FOOD_SPEED_MULTIPLIER_KEYS[group])
		end
	end

	data.key = key
	data.modifier = modifier
	data.group = group

	active[group] = { inst = inst, key = key, modifier = modifier }

	if TUNING.HOF_LEGACY_SPEED then
		if target.components.locomotor ~= nil then
			target.components.locomotor:SetExternalSpeedMultiplier(target, key, modifier)
		end
	elseif target.components.playerspeedmult ~= nil then
		target.components.playerspeedmult:SetSpeedMult(FOOD_SPEED_MULTIPLIER_KEYS[group], modifier)
	end
end

function RemoveFoodSpeedMultiplier(inst, target)
	if inst == nil then
		return
	end

	local data = inst._speedmultiplier_data

	if data == nil then
		return
	end

	if target ~= nil and target:IsValid() then
		local active = target._food_speedmultiplier_active
		local current = active ~= nil and active[data.group] or nil

		if current ~= nil and current.inst == inst then
			active[data.group] = nil

			if TUNING.HOF_LEGACY_SPEED then
				if target.components.locomotor ~= nil then
					target.components.locomotor:RemoveExternalSpeedMultiplier(target, current.key)
				end
			elseif target.components.playerspeedmult ~= nil then
				target.components.playerspeedmult:RemoveSpeedMult(FOOD_SPEED_MULTIPLIER_KEYS[data.group])
			end
		end
	end

	inst._speedmultiplier_data = nil
end

local function HasRequiredRecipes()
	for _, file in ipairs(TUNING.HOF_RECIPES_FILES) do
		for name, recipe in pairs(require(file)) do
			if not recipe.no_cookbook and TheCookbook:IsUnlocked(name) == nil then
				return false
			end
		end
	end

	return true
end

local function GetCookbookProgress()
	local total, unlocked = 0, 0

	for _, file in ipairs(TUNING.HOF_RECIPES_FILES) do
		for name, recipe in pairs(_G.require(file)) do
			if not recipe.no_cookbook then
				total = total + 1

				if _G.TheCookbook:IsUnlocked(name) ~= nil then
					unlocked = unlocked + 1
				end
			end
		end
	end

	return total > 0 and unlocked / total or 0
end

function TryUnlockSpatula()
	local player = _G.ThePlayer
	local builder = player ~= nil and player.replica.builder or nil

	if builder ~= nil then
		local progress = GetCookbookProgress()

		for recname, required in pairs(TUNING.HOF_SPATULA_UNLOCKS) do
			if progress >= required and not builder:KnowsRecipe(recname) then
				SendModRPCToServer(GetModRPC("Spatula", "UnlockSpatula"), recname)
			end
		end
	end
end