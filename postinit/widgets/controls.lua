local _G           = GLOBAL
local MAX_ATTEMPTS = 5

local function OnPlayerJoined(player, attempt)
	local builder = player.replica.builder

	if builder ~= nil and builder:KnowsRecipe("kyno_spatula") and builder:KnowsRecipe("kyno_spatula_gold") then
		return
	end

	_G.TryUnlockSpatula()

	if attempt < MAX_ATTEMPTS then
		player:DoTaskInTime(2, OnPlayerJoined, attempt + 1)
	end
end

-- Rrrgh another check to unlock it when the HUD loads for the first time.
-- Cause it was not unlocking if you previously had all recipes unlocked.
AddClassPostConstruct("widgets/controls", function(self)
	self.owner:DoTaskInTime(1, OnPlayerJoined, 1)
end)