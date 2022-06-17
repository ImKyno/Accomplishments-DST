local modName = "kaAchievement"

--------------------------------------------------------------------------------------------------------------------------------
-- OnEat(player)
--------------------------------------------------------------------------------------------------------------------------------
local function OnEat(player)
    print(modName, "OnEat()")

    local kaAchievement = player.components.kaAchievement

    -- Register variables
    kaAchievement:RegisterVariable("numEatenFood", 0)
    kaAchievement:RegisterVariable("numEatenHoney", 0)

    -- Register an event callback function
    player:ListenForEvent("oneat", function(player, data)
        print(modName, "ListenForEvent(): oneat")
        local food = data.food

        -- Any food is eaten, increment numEatenFood
        if food then
            kaAchievement.numEatenFood = kaAchievement.numEatenFood + 1
            kaAchievement:DoAchieve(player, "numEatenFood", kaAchievement.numEatenFood)

            -- Any honey is eaten, increment numEatenHoney
            if food:HasTag("honeyed") then
                kaAchievement.numEatenHoney = kaAchievement.numEatenHoney + 1
                kaAchievement:DoAchieve(player, "numEatenHoney", kaAchievement.numEatenHoney)
            end
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- RegisterFoodAchievements(player)
--------------------------------------------------------------------------------------------------------------------------------
function RegisterFoodAchievements(player)
    -- Register network variable on both server and client sides.
    player.kaAchievementData.numEatenFood  = net_shortint(player.GUID, "numEatenFood")
    player.kaAchievementData.numEatenHoney = net_shortint(player.GUID, "numEatenHoney")

    -- Server only
    if not TheNet:GetIsClient() then
        OnEat(player)
    end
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
        },
        HoneyEater =
        {
            title     = "Honey Eater",
            desc      = "Eat 5 honeys.",
            Wxp       = function(data) return data and data.numEatenHoney end,
            Check     = function(data) return data and data.numEatenHoney and data.numEatenHoney > 5 or false end,
        }
    }

    for k,v in pairs(entries) do
        print(modName, "RegisterFoodAchievementEntries()", k, v)
        if root[k] == nil then
            root[k] = v
        end
    end
end
