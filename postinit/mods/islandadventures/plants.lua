local _G             = GLOBAL
local require        = _G.require
local UpvalueHacker  = require("tools/hof_upvaluehacker")
local PlantBoostable = require("components/plantboostable")

local WRAPPED_STAGES = {}

-- Palm Tree uses the IA one (loot, treeguard, wind), but Coconuts can be picked like ours.
_G.SetSharedLootTable("hof_palmtree_tall_empty",
{
	{ "log",      1.00 },
	{ "log",      1.00 },
	{ "palmleaf", 1.00 },
})

local function PalmIsAlive(inst)
	return not inst:HasTag("stump") and not inst:HasTag("burnt")
end

local function PalmRefreshLoot(inst)
	if inst.components.lootdropper ~= nil and inst.size == "tall" and PalmIsAlive(inst) then
		local full = inst.components.pickable ~= nil and inst.components.pickable:CanBePicked()
		inst.components.lootdropper:SetChanceLootTable(full and "palmtree_tall" or "hof_palmtree_tall_empty")
	end
end

local function PalmMakeEmpty(inst)
	inst.AnimState:HideSymbol("coconut")
	inst:DoTaskInTime(0, PalmRefreshLoot)
end

local function PalmOnPicked(inst)
	PalmMakeEmpty(inst)

	inst.AnimState:PlayAnimation("chop_tall")

	if inst.PushSway ~= nil then
		inst:PushSway()
	end
end

local function PalmMakeFull(inst)
	inst.AnimState:ShowSymbol("coconut")

	PalmRefreshLoot(inst)
end

local function PalmRemovePickable(inst)
	inst.hof_palm_tall = nil
	inst:RemoveComponent("pickable")
end

local function PalmUpdateCoconuts(inst)
	local pickable = inst.components.pickable

	if pickable == nil then
		return
	end

	if not PalmIsAlive(inst) then
		PalmRemovePickable(inst)
		return
	end

	if inst.size == "tall" then
		if not inst.hof_palm_tall then
			inst.hof_palm_tall = true

			pickable:SetUp("coconut", TUNING.KYNO_KOKONUTTREE_GROWTIME, 1)
			inst.AnimState:ShowSymbol("coconut")
		end
	else
		inst.hof_palm_tall = nil

		if pickable.task ~= nil then
			pickable.task:Cancel()
			pickable.task = nil
		end

		pickable.targettime = nil
		pickable:SetUp(nil)
		pickable.canbepicked = false
	end

	PalmRefreshLoot(inst)
end

local function PalmWrapStages(stages)
	if WRAPPED_STAGES[stages] == nil then
		local new_stages = {}

		for i, stage in ipairs(stages) do
			local new_stage = {}

			for k, v in pairs(stage) do
				new_stage[k] = v
			end

			new_stage.fn = function(inst, ...)
				if stage.fn ~= nil then
					stage.fn(inst, ...)
				end

				PalmUpdateCoconuts(inst)
			end

			new_stages[i] = new_stage
		end

		WRAPPED_STAGES[stages] = new_stages
	end

	return WRAPPED_STAGES[stages]
end

local function PalmTreePostInit(inst)
	inst:AddTag("pickable_tall")

	if not _G.TheWorld.ismastersim then
		return inst
	end

	if not PalmIsAlive(inst) then
		return
	end

	if inst.components.growable ~= nil and inst.components.growable.stages ~= nil then
		inst.components.growable.stages = PalmWrapStages(inst.components.growable.stages)
	end

	inst:AddComponent("pickable")
	inst.components.pickable.picksound = "dontstarve/wilson/pickup_reeds"
	inst.components.pickable.onpickedfn = PalmOnPicked
	inst.components.pickable.makeemptyfn = PalmMakeEmpty
	inst.components.pickable.makefullfn = PalmMakeFull

	PalmUpdateCoconuts(inst)

	-- There's a chance to drop a Coconut for each chop, it shouldn't happen if they were already picked.
	if inst.components.workable ~= nil and inst.components.workable.onwork ~= nil then
		local _onwork = inst.components.workable.onwork

		inst.components.workable:SetOnWorkCallback(function(inst, ...)
			if inst.size == "tall" and inst.components.pickable ~= nil and not inst.components.pickable:CanBePicked() then
				local chance, unlucky = TUNING.PALMTREE_COCONUT_CHANCE, TUNING.PALMTREE_COCONUT_CHANCE_UNLUCKY

				TUNING.PALMTREE_COCONUT_CHANCE, TUNING.PALMTREE_COCONUT_CHANCE_UNLUCKY = 0, 0

				_onwork(inst, ...)

				TUNING.PALMTREE_COCONUT_CHANCE, TUNING.PALMTREE_COCONUT_CHANCE_UNLUCKY = chance, unlucky

				return
			end

			return _onwork(inst, ...)
		end)
	end

	local _OnSave = inst.OnSave
	local _OnLoad = inst.OnLoad

	inst.OnSave = function(inst, data, ...)
		local pickable = inst.components.pickable

		if inst.size == "tall" and pickable ~= nil and not pickable:CanBePicked() then
			data.hof_coconut_time = pickable.targettime ~= nil and math.max(0, pickable.targettime - _G.GetTime()) or 0
		end

		if _OnSave ~= nil then
			return _OnSave(inst, data, ...)
		end
	end

	inst.OnLoad = function(inst, data, ...)
		if _OnLoad ~= nil then
			_OnLoad(inst, data, ...)
		end

		PalmUpdateCoconuts(inst)

		local pickable = inst.components.pickable

		if pickable ~= nil and inst.size == "tall" and data ~= nil and data.hof_coconut_time ~= nil then
			pickable:MakeEmpty()

			if pickable.targettime ~= nil then
				local elapsed = pickable.targettime - _G.GetTime() - data.hof_coconut_time

				if elapsed > 0 then
					pickable:LongUpdate(elapsed)
				end
			end
		end
	end

	inst:ListenForEvent("workfinished", PalmRemovePickable)
	inst:ListenForEvent("onburnt", PalmRemovePickable)
end

AddPrefabPostInit("palmtree", PalmTreePostInit)

-- Partitio's Boosters.
local function SetLunarThrallProtection(inst, protected)
	inst._lunarthrall_protected = protected == true

	if inst._original_lunarplant_target == nil then
		inst._original_lunarplant_target = inst:HasTag("lunarplant_target")
	end

	if inst._lunarthrall_protected then
		inst:RemoveTag("lunarplant_target")
	elseif inst._original_lunarplant_target then
		inst:AddTag("lunarplant_target")
	end
end

-- Hackable plants don't have the pickable component.
local function OnHacked(inst, data)
	local hackable = inst.components.hackable

	if not inst._bonus_yield or hackable == nil or hackable.product == nil then
		return
	end

	local item = _G.SpawnPrefab(hackable.product)

	if item ~= nil then
		local hacker = data ~= nil and data.hacker or nil

		if hacker ~= nil and hacker.components.inventory ~= nil and hacker:HasTag("player") then
			hacker.components.inventory:GiveItem(item, nil, inst:GetPosition())
		else
			_G.LaunchAt(item, inst, nil, 1, 1)
		end
	end
end

local function BoostablePostInit(inst)
	inst:AddTag("plantboostable")

	if not _G.TheWorld.ismastersim then
		return
	end

	inst.SetLunarThrallProtection = SetLunarThrallProtection

	inst._bonus_yield = false
	inst._lunarthrall_protected = false
	inst._original_transplanted = nil
	inst._vitality_active = false

	if inst.components.plantboostable == nil then
		inst:AddComponent("plantboostable")
	end

	local _OnSave = inst.OnSave
	local _OnLoad = inst.OnLoad

	inst.OnSave = function(inst, data, ...)
		data.bonus_yield = inst._bonus_yield or nil
		data.lunarthrall_protected = inst._lunarthrall_protected or nil
		data.original_transplanted = inst._original_transplanted
		data.vitality_active = inst._vitality_active or nil

		if _OnSave ~= nil then
			return _OnSave(inst, data, ...)
		end
	end

	inst.OnLoad = function(inst, data, ...)
		if _OnLoad ~= nil then
			_OnLoad(inst, data, ...)
		end

		if data == nil then
			return
		end

		if data.bonus_yield then
			inst._bonus_yield = true
			inst:AddTag("plantboosted_yield")
		end

		if data.lunarthrall_protected then
			inst:SetLunarThrallProtection(true)
		end

		inst._original_transplanted = data.original_transplanted

		if data.vitality_active then
			inst._vitality_active = true
			inst:AddTag("plantboosted_vitality")
		end
	end

	inst:ListenForEvent("picked", _G.PlantBoosterBonusYield)
	inst:ListenForEvent("hacked", OnHacked)
end

local BOOSTABLE_PLANTS =
{
	"bambootree",
	"berrybush2_snake",
	"berrybush_juicy_snake",
	"berrybush_snake",
	"bush_vine",
	"coffeebush",
	"elephantcactus",
	"grass_water",
	"palmtree",
	"reeds_water",
	"seaweed_planted",
}

for _, v in ipairs(BOOSTABLE_PLANTS) do
	AddPrefabPostInit(v, BoostablePostInit)
end

local function SpawnGrowFX(inst)
	local fx = _G.SpawnPrefab("farm_plant_happy")

	if fx ~= nil then
		fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
	end
end

local function BoostHackable(inst, booster)
	if inst._original_transplanted == nil then
		inst._original_transplanted = inst.components.hackable.transplanted or false
	end

	inst._bonus_yield = false

	inst:RemoveTag("plantboosted_yield")

	inst:SetLunarThrallProtection(false)

	if inst._vitality_active then
		inst._vitality_active = false

		inst:RemoveTag("plantboosted_vitality")

		if inst.components.hackable ~= nil then
			inst.components.hackable.transplanted = inst._original_transplanted
		end
	end

	if booster:HasTag("vitalitybooster") then
		inst._vitality_active = true

		inst:AddTag("plantboosted_vitality")
		inst:SetLunarThrallProtection(true)

		if inst.components.hackable ~= nil then
			inst.components.hackable.transplanted = false
		end
	elseif booster:HasTag("yieldbooster") then
		inst._bonus_yield = true
		inst:AddTag("plantboosted_yield")
	end

	if inst.components.hackable:CanBeFertilized() then
		local fertilizer = _G.SpawnPrefab("poop")

		if fertilizer ~= nil then
			if inst.components.hackable ~= nil then 
				inst.components.hackable:Fertilize(fertilizer)
			end

			fertilizer:Remove()
		end
	end

	if inst.components.hackable ~= nil and not inst.components.hackable:CanBeHacked() then
		if inst.components.hackable.task ~= nil then
			inst.components.hackable.task:Cancel()
			inst.components.hackable.task = nil
		end

		inst.components.hackable:Regen()
	end

	SpawnGrowFX(inst)
end

local _ApplyBooster = PlantBoostable.ApplyBooster

function PlantBoostable:ApplyBooster(booster, doer, ...)
	local inst = self.inst

	if inst.components.pickable == nil and inst.components.hackable ~= nil then
		BoostHackable(inst, booster)
		return true
	end

	-- Small Palm Trees don't have Coconuts yet, so they grow instead.
	if inst.prefab == "palmtree" then
		if not PalmIsAlive(inst) then
			return false
		end

		if inst.size ~= "tall" then
			if inst.components.growable == nil then
				return false
			end

			if inst.components.growable ~= nil then
				inst.components.growable:DoGrowth()
			end

			SpawnGrowFX(inst)

			return true
		end
	end

	return _ApplyBooster(self, booster, doer, ...)
end

-- Strong winds for our trees, yay.
local function GetWindAnims(inst, type)
	return type == 1 and inst.anims["blown"..math.random(1, 2)]
	or type == 2 and inst.anims.blown_pst
	or type == 3 and inst.anims.blown_pre
	or inst.anims.sway1
end

local function GetWindAnimsSway(inst, type)
	return type == 1 and "sway"..math.random(1, 2).."_loop" or "chop"
end

local function PushSway(inst)
	inst.AnimState:PushAnimation(inst.anims["sway"..math.random(1, 2)], true)
end

local function PushSwaySimple(inst)
	inst.AnimState:PushAnimation("sway"..math.random(1, 2).."_loop", true)
end

local function CanPlayWindAnim(inst)
	return inst.anims ~= nil and inst.anims.blown_pre ~= nil
end

local function WindTreePostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.workable == nil or not PalmIsAlive(inst) then
		return
	end

	_G.MakeTreeBlowInWindGust(inst, TUNING.PALMTREE_WINDBLOWN_SPEED, TUNING.PALMTREE_WINDBLOWN_FALL_CHANCE)

	if inst.anims ~= nil then
		inst.PushSway = PushSway
		inst.WindGetAnims = GetWindAnims
		inst.WindCanAnim = CanPlayWindAnim
	else
		inst.PushSway = PushSwaySimple
		inst.WindGetAnims = GetWindAnimsSway

		-- Sugarwood Trees don't grow back by themselves, so the wind never takes them down.
		if inst.components.blowinwindgust ~= nil then
			inst.components.blowinwindgust:SetDestroyChance(0)
		end
	end
end

local WIND_TREES =
{
	"kyno_kokonuttree",
	"kyno_kokonuttree_normal",
	"kyno_kokonuttree_short",
	"kyno_kokonuttree_tall",
	"kyno_meadowisland_tree",
	"kyno_meadowisland_tree_normal",
	"kyno_meadowisland_tree_short",
	"kyno_meadowisland_tree_tall",
	"kyno_sugartree",
}

for _, v in ipairs(WIND_TREES) do
	AddPrefabPostInit(v, WindTreePostInit)
end

-- Cave Tubers are found in the Volcano instead. They bloom during the Dry Season and need a Machete.
local ARDENT_TUBERS =
{
	"CAVETUBERTEA",
	"JUICE_CAVETUBER",
	"JUICE_CAVETUBER_BLOOMING",
	"KYNO_CAVETUBER",
	"KYNO_CAVETUBER_BLOOMING",
	"KYNO_CAVETUBER_BLOOMING_COOKED",
	"KYNO_CAVETUBER_COOKED",
	"KYNO_CAVETUBERTREE",
	"KYNO_CAVETUBERTREE_BLOOMING",
	"PICKLES_CAVETUBER",
	"PICKLES_CAVETUBER_BLOOMING",
}

local function ArdentTuberPostInit(inst)
	TUNING.KYNO_CAVETUBERTREE_BLOOM_SEASON = _G.SEASONS.DRY

	for _, name in ipairs(ARDENT_TUBERS) do
		_G.STRINGS.NAMES[name] = _G.STRINGS.NAMES[string.gsub(name, "CAVETUBER", "ARDENTTUBER")] or _G.STRINGS.NAMES[name]
	end

	for _, character in pairs(_G.STRINGS.CHARACTERS) do
		local DESCRIBE = character.DESCRIBE or {}

		for _, name in ipairs(ARDENT_TUBERS) do
			local lines = DESCRIBE[(string.gsub(name, "CAVETUBER", "ARDENTTUBER"))]

			if type(lines) == "table" and type(DESCRIBE[name]) == "table" then
				for k, v in pairs(lines) do
					DESCRIBE[name][k] = v
				end
			elseif lines ~= nil then
				DESCRIBE[name] = lines
			end
		end
	end
end

AddPrefabPostInit("shipwrecked",  ArdentTuberPostInit)
AddPrefabPostInit("volcanoworld", ArdentTuberPostInit)

AddPrefabPostInit("kyno_cavetubertree", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if _G.HofIsIslandWorld() and inst.components.workable ~= nil then
		inst.components.workable:SetWorkAction(_G.ACTIONS.HACK)
	end
end)

-- The other Machetes will recoil, same as the Axes on the Surface.
AddStategraphPostInit("wilson", function(sg)
	local hack = sg.states["hack"]

	if hack == nil or hack.timeline == nil or hack.timeline[1] == nil then
		return
	end

	local _hack = hack.timeline[1].fn

	hack.timeline[1].fn = function(inst, ...)
		local action = inst.sg.statemem.action
		local target = action ~= nil and action:IsValid() and action.target or nil

		if target ~= nil and target:HasTag("cavetubertree") then
			inst.sg.statemem.recoilstate = "attack_recoil"
		end

		_hack(inst, ...)
	end
end)

-- The only Machete that is strong enough for them.
AddPrefabPostInit("obsidianmachete", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.tool ~= nil then
		inst.components.tool:EnableToughWork(true)
	end
end)

-- The regular ones are poisonous.
local function PoisonousTuberPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if _G.HofIsIslandWorld() and inst.components.edible ~= nil then
		local _oneaten = inst.components.edible.oneaten

		inst.components.edible:SetOnEatenFn(function(inst, eater, ...)
			if _oneaten ~= nil then
				_oneaten(inst, eater, ...)
			end

			if eater ~= nil and eater.components.poisonable ~= nil then
				eater.components.poisonable:Poison()
			end
		end)
	end
end

AddPrefabPostInit("kyno_cavetuber",        PoisonousTuberPostInit)
AddPrefabPostInit("kyno_cavetuber_cooked", PoisonousTuberPostInit)

-- Ramming the Great Tree Trunk with the Quackering Ram is the same as hitting it with a boat.
local RAM_BOAT =
{
	components =
	{
		boatphysics =
		{
			max_velocity = 1,
			GetVelocity  = function() return 1 end,
		},
	},
}

AddPrefabPostInit("quackeringram", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if inst.components.rammer ~= nil then
		local HitCommon    = UpvalueHacker.GetUpvalue(inst.components.rammer.onramtargetfn, "HitCommon")
		local _CheckRamHit = inst.components.rammer.CheckRamHit

		inst.components.rammer.CheckRamHit = function(self, ...)
			_CheckRamHit(self, ...)

			local sailor = self.sailor

			if self.oncooldown or sailor == nil or sailor.Physics == nil or not self.inst:IsValid() then
				return
			end

			-- They are too big for the regular range.
			local x, y, z = self.inst.Transform:GetWorldPosition()
			local range   = sailor.Physics:GetRadius() + self.hitRadius * 2

			for _, ent in ipairs(_G.TheSim:FindEntities(x, y, z, range + 4, { "cocoon_home" })) do
				if ent.prefab == "watertree_pillar" and self:IsInHitCone(ent) then
					ent:PushEvent("on_collide", { other = RAM_BOAT, hit_dot_velocity = 1 })

					if HitCommon ~= nil then
						HitCommon(self.inst, ent)
					else
						if self.inst.components.finiteuses ~= nil then
							self.inst.components.finiteuses:Use()
						end

						self:StartCooldown()
					end

					break
				end
			end
		end
	end
end)

-- Chilled Nettles only grow during the Hurricane Season.
local NETTLE_PAUSE  = "hof_hurricane"
local NETTLE_SEASON = _G.SEASONS.WET

local WEED_SEED_TABLE    = require("prefabs/weed_defs").weighted_seed_table
local NETTLE_SEED_WEIGHT = WEED_SEED_TABLE.weed_icenettle

local function UpdateNettleSeeds(inst, season)
	WEED_SEED_TABLE.weed_icenettle = season == NETTLE_SEASON and NETTLE_SEED_WEIGHT or nil
end

local function NettleWorldPostInit(inst)
	if not inst.ismastersim then
		return inst
	end

	inst:WatchWorldState("season", UpdateNettleSeeds)
	UpdateNettleSeeds(inst, inst.state.season)
end

AddPrefabPostInit("shipwrecked",  NettleWorldPostInit)
AddPrefabPostInit("volcanoworld", NettleWorldPostInit)

local function UpdateNettle(inst)
	local growable = inst.components.growable
	local timer    = inst.components.timer

	if _G.TheWorld.state.season == NETTLE_SEASON then
		if growable ~= nil then
			growable.pausereasons[NETTLE_PAUSE] = nil

			if inst.components.burnable == nil or not inst.components.burnable:IsBurning() then
				growable:Resume()
			end
		end

		if timer ~= nil and timer:TimerExists("spread") then
			timer:ResumeTimer("spread")
		end
	else
		if growable ~= nil then
			growable:Pause(NETTLE_PAUSE)
		end

		if timer ~= nil and timer:TimerExists("spread") then
			timer:PauseTimer("spread")
		end
	end
end

AddPrefabPostInit("weed_icenettle", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if not _G.HofIsIslandWorld() then
		return
	end

	if inst.components.growable ~= nil then
		local _StartGrowing = inst.components.growable.StartGrowing

		inst.components.growable.StartGrowing = function(self, ...)
			_StartGrowing(self, ...)

			if _G.TheWorld.state.season ~= NETTLE_SEASON then
				self:Pause(NETTLE_PAUSE)
			end
		end
	end

	inst:WatchWorldState("season", UpdateNettle)
	inst:DoTaskInTime(0, UpdateNettle)
end)