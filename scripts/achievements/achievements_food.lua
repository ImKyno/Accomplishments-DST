require("init/achievements_strings")

local modName = "kaAchievement"

-- OnEat(player)
local function OnEat(player)
    print(modName, "OnEat()")

    local manager = player.components.kaAchievementManager

    -- Register variables.
    manager:RegisterVariable("numEatenFood", 0)
    manager:RegisterVariable("numEatenHoney", 0)

    -- Register an event callback function
    player:ListenForEvent("oneat", function(player, data)
        print(modName, "ListenForEvent(): oneat")
        local food = data.food

        -- Any food is eaten, increment numEatenFood.
        if food then
            manager.numEatenFood = manager.numEatenFood + 1
            manager:DoAchieve(player, "numEatenFood", manager.numEatenFood)

            -- Any honey is eaten, increment numEatenHoney.
            if food:HasTag("honeyed") then
                manager.numEatenHoney = manager.numEatenHoney + 1
                manager:DoAchieve(player, "numEatenHoney", manager.numEatenHoney)
            end
        end
    end)
end

-- RegisterFoodAchievements(bundle)
function RegisterFoodAchievements(bundle)
    if bundle.player == nil then return end
    local player = bundle.player

    -- Register network variable on both server and client sides.
    player.kaAchievementData.numEatenFood  = net_shortint(player.GUID, "numEatenFood")
    player.kaAchievementData.numEatenHoney = net_shortint(player.GUID, "numEatenHoney")

    -- Server only.
    if not TheNet:GetIsClient() then
        OnEat(player)
    end
end

-- RegisterFoodAchievementEntries(root)
function RegisterFoodAchievementEntries(root)
    local entries =
    {
        -- Eater
        {
            title       = STRINGS.ACCOMPLISHMENTS.FOOD.GENERIC_TITLE,
            desc        = STRINGS.ACCOMPLISHMENTS.FOOD.GENERIC_DESC,
            Record      = function(data) return data and data.numEatenFood end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.FOOD.GENERIC_LABEL,
            Check       = function(data) return data and data.numEatenFood and data.numEatenFood >= 5 or false end,
        },
        -- HoneyEater
        {
            title       = STRINGS.ACCOMPLISHMENTS.FOOD.HONEY_TITLE,
            desc        = STRINGS.ACCOMPLISHMENTS.FOOD.HONEY_DESC,
            Record      = function(data) return data and data.numEatenHoney end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.FOOD.GENERIC_LABEL,
            Check       = function(data) return data and data.numEatenHoney and data.numEatenHoney >= 5 or false end,
        },
    }

    local category = {}
    for k,v in pairs(entries) do
        print(modName, "RegisterFoodAchievementEntries()", k, v)
        category[k] = v
    end

    local categoryName = "Food"
    print(modName, "RegisterFoodAchievementEntries()", categoryName)
    root[categoryName] = category
end
