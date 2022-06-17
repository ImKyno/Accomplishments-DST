local modName = "kaAchievement"

--------------------------------------------------------------------------------------------------------------------------------
-- OnEat(player)
--------------------------------------------------------------------------------------------------------------------------------
local function OnEat(player)
    print(modName, "OnEat()")

    local kaAchievement = player.components.kaAchievement

    -- Register a variable
    kaAchievement:RegisterVariable("numEatenFood", 0)

    -- Register an event callback function
    player:ListenForEvent("oneat", function(player, data)
        print(modName, "ListenForEvent(): oneat")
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

--------------------------------------------------------------------------------------------------------------------------------
-- RegisterFoodAchievementEntries
--------------------------------------------------------------------------------------------------------------------------------
function RegisterFoodAchievementEntries(root)
    local entries =
    {
        Eater =
        {
            title     = "Eater",
            desc      = "Eat 5 foods.",
            Wxp       = function(data) return data and data.numEatenFood end,
            Check     = function(data) return data and data.numEatenFood and data.numEatenFood > 5 or false end,
        }
    }

    for k,v in pairs(entries) do
        print(modName, "RegisterFoodAchievementEntries()", k, v)
        if root[k] == nil then
            root[k] = v
        end
    end
end
