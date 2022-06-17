local _G = GLOBAL
local modname = "KaAchievement"

--------------------------------------------------------------------------------------------------------------------------------
-- Imports
--------------------------------------------------------------------------------------------------------------------------------
_G.require("rpc")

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

    player.kaAchievementData.numEatenFood = _G.net_shortint(player.GUID, "numEatenFood")
    player.kaAchievementData.numKilledMob = _G.net_shortint(player.GUID, "numKilledMob")

    -- Server only
    if not _G.TheNet:GetIsClient() then
        player:AddComponent("kaAchievement")

        _G.require("achievements/food")
        _G.OnEat(player)

        _G.require("achievements/combat")
        _G.OnKilledOther(player)
    end
end)
