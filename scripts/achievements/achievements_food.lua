-- We're not using this anymore. (For now)
--[[
require("init/achievements_strings")

local modName = "kaAchievement"
local categoryName = "Food"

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
            manager:DoAchieve({category=categoryName, name="generic"}, {"numEatenFood"})

            -- Any honey is eaten, increment numEatenHoney.
            if food:HasTag("honeyed") then
                manager.numEatenHoney = manager.numEatenHoney + 1
                manager:DoAchieve({category=categoryName, name="honey"}, {"numEatenHoney"})
            end
        end
    end)
end

-- RegisterFoodAchievements(inst)
function RegisterFoodAchievements(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variable on both server and client sides.
        player.kaAchievementData.numEatenFood  = net_shortint(player.GUID, "numEatenFood")
        player.kaAchievementData.numEatenHoney = net_shortint(player.GUID, "numEatenHoney")

        -- Server only.
        if not TheNet:GetIsClient() then
            OnEat(player)
        end
    end
end

-- RegisterFoodAchievementEntries(root)
function RegisterFoodAchievementEntries(root)
    local entries =
    {
        -- Eater
        {
            name        = "generic",
            Record      = function(data) return data and data.numEatenFood end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.FOOD.GENERIC_LABEL,
            Check       = function(data) return data and data.numEatenFood and data.numEatenFood >= 5 or false end,
        },
        -- HoneyEater
        {
            name        = "honey",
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

    print(modName, "RegisterFoodAchievementEntries()", categoryName)
    root[categoryName] = category
end
]]--
