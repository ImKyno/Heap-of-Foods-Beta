local function MakeHat(data)
	local assets =
	{
		Asset("ANIM", "anim/"..data.build..".zip"),

		Asset("ANIM", "anim/kyno_hofbirthday_monkey_queen.zip"),

		Asset("IMAGE", "images/inventoryimages/hof_inventoryimages.tex"),
		Asset("ATLAS", "images/inventoryimages/hof_inventoryimages.xml"),
		Asset("ATLAS_BUILD", "images/inventoryimages/hof_inventoryimages.xml", 256),
	}

	local function OnEquip(inst, owner, from_ground)
		if owner ~= nil then
			owner.AnimState:OverrideSymbol("swap_hat", data.build, "swap_hat")

			owner.AnimState:Show("HAT")
			owner.AnimState:Show("HAIR_HAT")

			owner.AnimState:Hide("HAIR")
			owner.AnimState:Hide("HAIR_NOHAT")

			if owner.isplayer then
				owner.AnimState:Show("HEAD_HAT")
				owner.AnimState:Hide("HEAD")
			end

			owner.tagvar_anniversary_cheermaker = true

			if owner.components.luckuser ~= nil then
				owner.components.luckuser:SetLuckSource(TUNING.KYNO_LUCK_MED, inst)
			end
		end
	end

	local function OnUnequip(inst, owner, from_ground)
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

			owner.tagvar_anniversary_cheermaker = false

			if owner.components.luckuser ~= nil then
				owner.components.luckuser:RemoveLuckSource(inst)
			end
		end
	end

	local function OnEquipToModel(inst, owner, from_ground)
		if owner ~= nil then
			owner.tagvar_anniversary_cheermaker = false
		end

		if owner.components.luckuser ~= nil then
			owner.components.luckuser:RemoveLuckSource(inst)
		end
	end

	local function OnLoad(inst, data)
		if inst.components.legacyentity ~= nil then
			inst.components.legacyentity.loaded = true
			inst.components.legacyentity.islegacy = true
		end
	end

	local function fn()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()
		inst.entity:AddSoundEmitter()
		inst.entity:AddNetwork()

		MakeInventoryPhysics(inst)
		MakeInventoryFloatable(inst)

		inst.AnimState:SetBank(data.bank)
		inst.AnimState:SetBuild(data.build)
		inst.AnimState:PlayAnimation("anim")

		inst:AddTag("hat")
		inst:AddTag("luckysource")
		inst:AddTag("waterproofer")
		inst:AddTag("anniversaryhat")

		inst.components.floater:SetSize("med")
		inst.components.floater:SetVerticalOffset(0.1)
		inst.components.floater:SetScale(0.6)

		if data.nameoverride then
			inst:SetPrefabNameOverride("KYNO_HOFBIRTHDAY_HAT")
		end

		inst.entity:SetPristine()

		if not TheWorld.ismastersim then
			return inst
		end

		inst:AddComponent("tradable")
		inst:AddComponent("snowmandecor")
		inst:AddComponent("inventoryitem")
		inst:AddComponent("inspectable")

		if data.legacy then
			inst:AddComponent("legacyentity")

			inst.OnLoad = OnLoad
		end

		inst:AddComponent("waterproofer")
		inst.components.waterproofer:SetEffectiveness(TUNING.WATERPROOFNESS_SMALL)

		inst:AddComponent("equippable")
		inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
		inst.components.equippable.dapperness = TUNING.DAPPERNESS_TINY
		inst.components.equippable:SetOnEquip(OnEquip)
		inst.components.equippable:SetOnUnequip(OnUnequip)
		inst.components.equippable:SetOnEquipToModel(OnEquipToModel)

		MakeHauntableLaunch(inst)

		return inst
	end

	return Prefab(data.name, fn, assets, prefabs)
end

local hats =
{
	-- Sammy's Unique Anniversary Hat
	{
		name         = "kyno_hofbirthday_sammyhat",
		bank         = "hofbirthday_sammyhat",
		build        = "hat_hofbirthday_sammy",
		imagename    = "kyno_hofbirthday_sammyhat",
		nameoverride = false,
	},

	-- Partitio's Unique Anniversary Hat
	{
		name         = "kyno_hofbirthday_partitiohat",
		bank         = "hofbirthday_partitiohat",
		build        = "hat_hofbirthday_partitio",
		imagename    = "kyno_hofbirthday_partitiohat",
		nameoverride = false,
	},

	-- We started doing the event on the 5th Anniversary, so this is the first hat.
	-- 5th Anniversary (Paragon)
	{
		name         = "kyno_hofbirthday_5hat",
		bank         = "hofbirthday_5hat",
		build        = "hat_hofbirthday_5",
		imagename    = "kyno_hofbirthday_5hat",
		nameoverride = true,
		legacy       = true,
	},

	-- 6th Anniversary (Amethyst)
	{
		name         = "kyno_hofbirthday_6hat",
		bank         = "hofbirthday_6hat",
		build        = "hat_hofbirthday_6",
		imagename    = "kyno_hofbirthday_6hat",
		nameoverride = true,
	},
}

if TUNING.HOF_IS_IAM_ENABLED and TUNING.HOF_IS_IAC_ENABLED then
	-- Pipton's Unique Anniversary Hat
	table.insert(hats,
	{
		name         = "kyno_hofbirthday_piptonhat",
		bank         = "hofbirthday_piptonhat",
		build        = "hat_hofbirthday_pipton",
		imagename    = "kyno_hofbirthday_piptonhat",
		nameoverride = false,
	})

	-- Marcus's Unique Anniversary Hat
	table.insert(hats,
	{
		name         = "kyno_hofbirthday_marcushat",
		bank         = "hofbirthday_marcushat",
		build        = "hat_hofbirthday_marcus",
		imagename    = "kyno_hofbirthday_marcushat",
		nameoverride = false,
	})
end

local prefabs = {}

for i, v in ipairs(hats) do
	table.insert(prefabs, MakeHat(v))
end

return unpack(prefabs)