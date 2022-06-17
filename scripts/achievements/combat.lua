--------------------------------------------------------------------------------------------------------------------------------
-- OnKilledOther(player)
--------------------------------------------------------------------------------------------------------------------------------
function OnKilledOther(player)
    print("kaAchievement", "OnKilledOther()")

    local kaAchievement = player.components.kaAchievement

    -- Register a variable
    kaAchievement:RegisterVariable("numKilledMob", 0)

    -- Register an event callback function
    player:ListenForEvent("killed", function(player, data)
        print("kaAchievement", "ListenForEvent(): killed")
        local victim = data.victim

        -- Any victim is killed, increment numKilledMob
        if victim then
            local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1
            kaAchievement.numKilledMob = kaAchievement.numKilledMob + stackCount
            kaAchievement:DoAchieve(player, "numKilledMob", kaAchievement.numKilledMob)
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- RegisterCombatAchievements(player)
--------------------------------------------------------------------------------------------------------------------------------
function RegisterCombatAchievements(player)
    OnKilledOther(player)
end
