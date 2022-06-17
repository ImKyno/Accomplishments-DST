local _G = GLOBAL
local modname = "KaAchievement"

--------------------------------------------------------------------------------------------------------------------------------
-- Imports
--------------------------------------------------------------------------------------------------------------------------------
_G.require "rpc"
_G.require "kaachievementconstants"

--------------------------------------------------------------------------------------------------------------------------------
-- Assets
--------------------------------------------------------------------------------------------------------------------------------
Assets =
{
    -- Empty for now
}

--------------------------------------------------------------------------------------------------------------------------------
-- AddPlayerPostInit(...)
--------------------------------------------------------------------------------------------------------------------------------
AddPlayerPostInit(function(player)
    if player.kaAchievementData == nil then player.kaAchievementData = {} end

    -- Server only
    if not _G.TheNet:GetIsClient() then
        player:AddComponent("kaAchievementManager")
    end

    -- Food Achievements
    _G.require "achievements/food"
    _G.RegisterFoodAchievements(player)

    -- Combat Achievements
    _G.require "achievements/combat"
    _G.RegisterCombatAchievements(player)
end)
