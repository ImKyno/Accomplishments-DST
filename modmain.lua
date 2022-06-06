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

    inst:AddComponent("kaAchievement")

    if not _G.TheNet:GetIsClient() then
        inst.components.kaAchievement:Init(inst)
    end
end)

--------------------------------------------------------------------------------------------------------------------------------
-- AddPrefabPostInit("world", ...)
--------------------------------------------------------------------------------------------------------------------------------
AddPrefabPostInit("world", function(inst)
    if not _G.TheNet:GetIsClient() then
        local old_OnSave = inst.OnSave
        inst.OnSave = function(...)
            if old_OnSave then old_OnSave(...) end

            for i, player in ipairs(_G.AllPlayers) do
                SendModRPCToClient(GetClientModRPC(modname, "Say"), player.userid, player, player.name)
                SendModRPCToClient(GetClientModRPC(modname, "SaveInClient"), player.userid)
            end
        end
    end
end)
