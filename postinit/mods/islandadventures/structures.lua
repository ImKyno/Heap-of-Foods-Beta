local _G      = GLOBAL
local require = _G.require
local Fueled  = require("components/fueled")

-- Cookware on the Obsidian Fire Pit and Chiminea.
local function IslandFirePitPostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end
	
	if inst.components.burnable ~= nil then
		inst.components.burnable.OverrideBurnFXBuild = function() end
		inst.components.burnable.OverrideBurnFXFinalOffset = function() end
	end

	HofFirePitPostInit(inst)
end

AddPrefabPostInit("obsidianfirepit", IslandFirePitPostInit)
AddPrefabPostInit("chiminea",        IslandFirePitPostInit)

-- The Chiminea is bigger than the Fire Pits, so these ones need to be in front of it.
local CHIMINEA_OFFSET = 4

local HANGERS =
{
	"kyno_cookware_hanger",
	"kyno_cookware_syrup",
	"kyno_cookware_small",
	"kyno_cookware_big",
}

local function OnChimineaDirty(inst)
	if inst._onchiminea:value() then
		inst.AnimState:SetFinalOffset(CHIMINEA_OFFSET)
	end
end

local function CheckForChiminea(inst)
	local x, y, z = inst.Transform:GetWorldPosition()

	for _, ent in ipairs(_G.TheSim:FindEntities(x, y, z, .1, { "cookware_installable" })) do
		if ent.prefab == "chiminea" then
			inst._onchiminea:set(true)
			OnChimineaDirty(inst)
			break
		end
	end
end

local function HangerPostInit(inst)
	inst._onchiminea = _G.net_bool(inst.GUID, "kyno_cookware_hanger._onchiminea", "onchimineadirty")

	if not _G.TheWorld.ismastersim then
		inst:ListenForEvent("onchimineadirty", OnChimineaDirty)

		return inst
	end

	inst:DoTaskInTime(0, CheckForChiminea)
end

for _, v in ipairs(HANGERS) do
	AddPrefabPostInit(v, HangerPostInit)
end

-- The Oven protects the fire from the wind.
local _DoDelta = Fueled.DoDelta
function Fueled:DoDelta(amount, doer, ...)
	local inst = self.inst

	if inst.wind_fueled_rate ~= nil and inst:HasTag("firepit_has_oven") then
		local rate = inst.wind_fueled_rate
		inst.wind_fueled_rate = nil

		local ret = { _DoDelta(self, amount, doer, ...) }

		if inst.wind_fueled_rate == nil then
			inst.wind_fueled_rate = rate
		end

		return _G.unpack(ret)
	end

	return _DoDelta(self, amount, doer, ...)
end

-- Our crates are replaced with their Watery Graves, but they keep our loot.
local CRATE_GHOST_CHANCE = .1

local function OnCrateFinished(inst, worker)
	local pos = inst:GetPosition()
	local pt = pos

	if worker ~= nil and worker:HasTag("player") and _G.IA_CONFIG.dlcfishtweaks ~= 2 then
		pt = worker:GetPosition()
		worker.SoundEmitter:PlaySound("ia/common/loot_reveal")
	else
		local fx = _G.SpawnPrefab("collapse_small")
		fx.Transform:SetPosition(pos:Get())
	end

	if worker ~= nil and worker.components.sanity ~= nil then
		worker.components.sanity:DoDelta(-TUNING.SANITY_SMALL)
	end

	if inst.ghost == nil and _G.TryLuckRoll(worker, CRATE_GHOST_CHANCE, _G.LuckFormulas.ChildSpawnerRareChild) then
		local ghost = _G.SpawnPrefab("pirateghost")

		if ghost ~= nil then
			ghost.Transform:SetPosition(pos.x - .3, pos.y, pos.z - .3)
		end
	else
		local crate = _G.SpawnPrefab("kyno_serenityisland_crate") -- Only used for the loot.

		if inst.components.lootdropper ~= nil then
			inst.components.lootdropper:SpawnLootPrefab("seaweed", pt)

			for _, prefab in ipairs(crate.components.lootdropper:GenerateLoot()) do
				inst.components.lootdropper:SpawnLootPrefab(prefab, pt)
			end
		end

		crate:Remove()
	end

	_G.SpawnPrefab("kyno_serenityisland_crate_spawner").Transform:SetPosition(pos:Get())

	inst:Remove()
end

local function MakeCrate(inst)
	inst.hof_crate = true

	if inst.OnStartRegrowth ~= nil then
		_G.RemoveFromRegrowthManager(inst) -- They have a spawner.
	end

	if inst.components.workable ~= nil then
		inst.components.workable:SetOnFinishCallback(OnCrateFinished)
	end
end

AddPrefabPostInit("waterygrave", function(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	local _OnSave = inst.OnSave
	local _OnLoad = inst.OnLoad

	inst.OnSave = function(inst, data, ...)
		data.hof_crate = inst.hof_crate

		if _OnSave ~= nil then
			return _OnSave(inst, data, ...)
		end
	end

	inst.OnLoad = function(inst, data, ...)
		if data ~= nil and data.hof_crate then
			MakeCrate(inst)
		end

		if _OnLoad ~= nil then
			return _OnLoad(inst, data, ...)
		end
	end
end)

local function ReplaceCrate(inst)
	local crate = _G.SpawnPrefab("waterygrave")

	if crate == nil then
		return
	end

	if inst.OnStartRegrowth ~= nil then
		_G.RemoveFromRegrowthManager(inst)
	end

	crate.Transform:SetPosition(inst.Transform:GetWorldPosition())
	MakeCrate(crate)

	inst:Remove()
end

local function CratePostInit(inst)
	if not _G.TheWorld.ismastersim then
		return inst
	end

	if _G.HofIsIslandWorld() then
		inst:DoTaskInTime(0, ReplaceCrate)
	end
end

AddPrefabPostInit("kyno_serenityisland_crate", CratePostInit)
AddPrefabPostInit("kyno_watery_crate",         CratePostInit)