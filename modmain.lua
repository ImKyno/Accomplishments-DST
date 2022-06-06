local _G = GLOBAL

--------------------------------------------------------------------------------------------------------------------------------
-- Assets
--------------------------------------------------------------------------------------------------------------------------------
Assets =
{
    -- Empty for now
}

--------------------------------------------------------------------------------------------------------------------------------
-- AddPlayerPostInit
--------------------------------------------------------------------------------------------------------------------------------
AddPlayerPostInit(function(inst)
    if inst.kaAchievementData == nil then inst.kaAchievementData = {} end

    inst.kaAchievementData.numEatenFood = _G.net_shortint(inst.GUID, "numEatenFood")
    inst.kaAchievementData.numKilledMob = _G.net_shortint(inst.GUID, "numKilledMob")

    inst:AddComponent("kaAchievement")

    if not _G.TheNet:GetIsClient() then
        inst.components.kaAchievement:Init(inst)
    end
end)
