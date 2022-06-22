require("init/achievements_strings")
require("init/kaachievementconstants")
require("init/rpc")

-- Mod Dependencies.
local _G 		= GLOBAL
local require	= _G.require
local modname 	= "KaAchievement"

-- Mod Assets.
Assets =
{
    Asset("IMAGE", "images/achievementsimages/achievementsimages.tex"),
	Asset("ATLAS", "images/achievementsimages/achievementsimages.xml"),
}

-- Import all achievement files
for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
    -- require("achievements/achievements_xxxx")
    require("achievements/achievements_" .. string.lower(categoryName))
end

-- RegisterAchievementEntriesWithBundle(bundle)
local function RegisterAchievementEntriesWithBundle(bundle)
    for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
        -- Call RegisterXxxxAchievementEntries()
        _G["Register" .. _G.FirstToUpper(string.lower(categoryName)) .. "Achievements"](bundle)
    end
end

-- AddPlayerPostInit(...)
AddPlayerPostInit(function(player)
    if player.kaAchievementData == nil then player.kaAchievementData = {} end

    -- Server only.
    if not _G.TheNet:GetIsClient() then
        player:AddComponent("kaAchievementManager")
    end

    RegisterAchievementEntriesWithBundle({player=player})
end)

-- AddPrefabPostInit("world", ...)
AddPrefabPostInit("world", function(world)
    RegisterAchievementEntriesWithBundle({world=world})
end)

-- AddPrefabPostInitAny(...)
AddPrefabPostInitAny(function(inst)
    -- Farm seeds
    if inst:HasTag("farm_plant") then
        RegisterAchievementEntriesWithBundle({seed=inst})
    end
end)
