local _G              = GLOBAL
local require         = _G.require
local CorpsesDefs     = require("prefabs/corpses_defs")
local BUILDS_TO_NAMES = CorpsesDefs.BUILDS_TO_NAMES

-- Corpse names, "Dead MISSING NAME".
if BUILDS_TO_NAMES ~= nil and BUILDS_TO_NAMES.bird ~= nil then
    BUILDS_TO_NAMES.bird["kingfisher_build"]                   = "kingfisher"
    BUILDS_TO_NAMES.bird["toucan_build"]                       = "toucan"
    BUILDS_TO_NAMES.bird["toucan_chubby_build"]                = "toucan_chubby"
    BUILDS_TO_NAMES.bird["kyno_bird_robin_blue_night_build"]   = "kyno_bird_robin_blue_night"
    BUILDS_TO_NAMES.bird["kyno_bird_robin_night_build"]        = "kyno_bird_robin_night"
    BUILDS_TO_NAMES.bird["kyno_bird_robin_winter_night_build"] = "kyno_bird_robin_winter_night"
end