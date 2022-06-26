local modname = "KaAchievement"
local _G = GLOBAL

require("achievements/kaachievementloader")
local KaAchievementLoader = _G.KaAchievementLoader()

-- function ka_resettrophy(player, category, name)
-- Reset trophies for the player
-- Example 1: ka_resettrophy(ThePlayer)                       -- Reset all trophies
-- Example 2: ka_resettrophy(ThePlayer, "Food")               -- Reset all trophies in the "Food" category
-- Example 3: ka_resettrophy(ThePlayer, "Food", "generic")
-- Example 4: ka_resettrophy(ThePlayer, "Combat", "bunnyman")
_G.ka_resettrophy = function(player, category, name)
    player = player or _G.ConsoleCommandPlayer()
    local manager = player.components.kaAchievementManager
    if manager then
        if name == nil then
            for category_name,category_entries in pairs(KaAchievementLoader.entries) do
                if category == nil or category == category_name then
                    for _,v in ipairs(category_entries) do
                        if v.name then
                            manager:DebugReset(manager:GetCompletedVarName(category_name, v.name))
                        end
                    end
                end
            end
        else
            manager:DebugReset(manager:GetCompletedVarName(category, name))
        end
    end
end

-- function ka_resetvar(player, varName)
-- Example 1: ka_resetvar(ThePlayer)                          -- Reset all registered variables
-- Example 2: ka_resetvar(ThePlayer, "numEatenFood")
_G.ka_resetvar = function(player, varName)
    player = player or _G.ConsoleCommandPlayer()
    local manager = player.components.kaAchievementManager
    if manager then
        if varName == nil then
            for k,v in pairs(manager.initVals) do
                manager:DebugReset(k)
            end
        else
            manager:DebugReset(varName)
        end

        -- Update trophy status
        manager:DoAchieve()
    end
end

-- function ka_setvar(player, varName, value)
-- Example 1: ka_setvar(ThePlayer, "numEatenFood", 0)
-- Example 2: ka_setvar(ThePlayer, "completed_Food_generic", nil)
_G.ka_setvar = function(player, varName, value)
    player = player or _G.ConsoleCommandPlayer()
    local manager = player.components.kaAchievementManager
    if manager then
        manager:DebugSet(varName, value)

        -- Update trophy status
        manager:DoAchieve()
    end
end

-- function ka_pushnotif(player, category, name)
-- Example 1: ka_pushnotif(ThePlayer, "Food", "generic")
_G.ka_pushnotif = function(player, category, name)
    SendModRPCToClient(GetClientModRPC(modname, "ClientPopUp"), player and player.userid or _G.ThePlayer.userid, category, name)
end

print(modname, "loaded moddebug.lua successfully.")