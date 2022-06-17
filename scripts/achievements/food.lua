--------------------------------------------------------------------------------------------------------------------------------
-- OnEat(player)
--------------------------------------------------------------------------------------------------------------------------------
function OnEat(player)
    print("kaAchievement", "OnEat()")

    local kaAchievement = player.components.kaAchievement

    -- Register a variable
    kaAchievement:RegisterVariable("numEatenFood", 0)

    -- Register an event callback function
    player:ListenForEvent("oneat", function(player, data)
        print("kaAchievement", "ListenForEvent(): oneat")
        local food = data.food

        -- Any food is eaten, increment numEatenFood
        if food then
            kaAchievement.numEatenFood = kaAchievement.numEatenFood + 1
            kaAchievement:DoAchieve(player, "numEatenFood", kaAchievement.numEatenFood)
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- RegisterFoodAchievements(player)
--------------------------------------------------------------------------------------------------------------------------------
function RegisterFoodAchievements(player)
    OnEat(player)
end
