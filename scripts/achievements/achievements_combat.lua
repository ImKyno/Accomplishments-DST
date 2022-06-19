local modName = "kaAchievement"
-- require("init/achievements_strings")
--------------------------------------------------------------------------------------------------------------------------------
-- OnKilledOther(player)
local function OnKilledOther(player)
    print(modName, "OnKilledOther()")

    local manager = player.components.kaAchievementManager

    -- Register a variable.
    manager:RegisterVariable("numKilledMob", 0)
    manager:RegisterVariable("numKilledBee", 0)

    -- Register an event callback function.
    player:ListenForEvent("killed", function(player, data)
        print(modName, "ListenForEvent(): killed")
        local victim = data.victim

        -- Any victim is killed, increment numKilledMob.
        if victim then
            local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1
            manager.numKilledMob = manager.numKilledMob + stackCount
            manager:DoAchieve(player, "numKilledMob", manager.numKilledMob)

            -- Any bee is killed, increment numKilledMob.
            if victim:HasTag("bee") then
                local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1
                manager.numKilledBee = manager.numKilledBee + stackCount
                manager:DoAchieve(player, "numKilledBee", manager.numKilledBee)
            end
        end
    end)
end
--------------------------------------------------------------------------------------------------------------------------------
-- RegisterCombatAchievements(player)
function RegisterCombatAchievements(player)
    -- Register network variable on both server and client sides.
    player.kaAchievementData.numKilledMob = net_shortint(player.GUID, "numKilledMob")
    player.kaAchievementData.numKilledBee = net_shortint(player.GUID, "numKilledBee")

    -- Server only.
    if not TheNet:GetIsClient() then
        OnKilledOther(player)
    end
end
--------------------------------------------------------------------------------------------------------------------------------
-- RegisterCombatAchievementEntries.
function RegisterCombatAchievementEntries(root)
    local entries =
    {
        Hunter =
        {
            title     = STRINGS_ACCOMPLISHMENTS.COMBAT.GENERIC_TITLE,
            desc      = STRINGS_ACCOMPLISHMENTS.COMBAT.GENERIC_DESC,
            Wxp       = function(data) return data and data.numKilledMob end,
            Check     = function(data) return data and data.numKilledMob and data.numKilledMob > 10 or false end,
        },
        BeeHunter =
        {
            title     = STRINGS_ACCOMPLISHMENTS.COMBAT.BEE_TITLE,
            desc      = STRINGS_ACCOMPLISHMENTS.COMBAT.BEE_DESC,
            Wxp       = function(data) return data and data.numKilledBee end,
            Check     = function(data) return data and data.numKilledBee and data.numKilledBee > 3 or false end,
        }
    }

    for k,v in pairs(entries) do
        print(modName, "RegisterFoodAchievementEntries()", k, v)
        if root[k] == nil then
            root[k] = v
        end
    end
end
--------------------------------------------------------------------------------------------------------------------------------