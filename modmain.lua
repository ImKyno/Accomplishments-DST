--------------------------------------------------------------------------------------------------------------------------------
-- Mod Dependencies.
local _G 		= GLOBAL
local require	= _G.require
local modname 	= "KaAchievement"

require("init/rpc")
require("init/kaachievementconstants")
--------------------------------------------------------------------------------------------------------------------------------
-- Mod Assets.
Assets =
{
    -- Empty for now
}
--------------------------------------------------------------------------------------------------------------------------------
-- AddPlayerPostInit(...)
AddPlayerPostInit(function(player)
    if player.kaAchievementData == nil then player.kaAchievementData = {} end

    -- Server only.
    if not _G.TheNet:GetIsClient() then
        player:AddComponent("kaAchievementManager")
    end

    -- Food Achievements.
    require("achievements/achievements_food")
    _G.RegisterFoodAchievements(player)

    -- Combat Achievements.
    require("achievements/achievements_combat")
    _G.RegisterCombatAchievements(player)
end)
--------------------------------------------------------------------------------------------------------------------------------