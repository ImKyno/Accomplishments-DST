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
AddPlayerPostInit(function(inst)
    if inst.kaAchievementData == nil then inst.kaAchievementData = {} end

    inst.kaAchievementData.numEatenFood = _G.net_shortint(inst.GUID, "numEatenFood")
    inst.kaAchievementData.numKilledMob = _G.net_shortint(inst.GUID, "numKilledMob")

    -- Server only
    if not _G.TheNet:GetIsClient() then
        inst:AddComponent("kaAchievement")
        inst.components.kaAchievement:Init(inst)
    end
end)
