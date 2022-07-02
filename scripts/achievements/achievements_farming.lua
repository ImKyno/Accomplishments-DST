require("init/achievements_strings")

local modName = "kaAchievement"
local plant_defs = require("prefabs/farm_plant_defs").PLANT_DEFS
local categoryName = "Farming"

-- RegisterFarmingAchievements(inst)
function RegisterFarmingAchievements(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variables on both server and client sides.
        for k,v in pairs(plant_defs) do
            if k ~= "randomseed" then
                local varName = string.format("numPlanted%sSeed", FirstToUpper(k))
                player.kaAchievementData[varName] = net_shortint(player.GUID, varName)
            end
        end
        player.kaAchievementData["numPlantedRandomSeed"] = net_shortint(player.GUID, "numPlantedRandomSeed")

        -- Server only
        if not TheNet:GetIsClient() then
            -- RegisterVariable()
            for k,v in pairs(plant_defs) do
                if k ~= "randomseed" then
                    local varName = string.format("numPlanted%sSeed", FirstToUpper(k))
                    player.components.kaAchievementManager:RegisterVariable(varName, 0)
                end
            end
            player.components.kaAchievementManager:RegisterVariable("numPlantedRandomSeed", 0)

            -- Adai: Could be used for pinecone, birchnut, or toothtrap
            --[[
            -- Event "deployitem"
            local function ondeployitem(src, data)
                print("ondeployitem src", src)
                print("ondeployitem data", data)
                dumptable(data)
            end

            -- deployer:PushEvent("deployitem", { prefab = self.inst.prefab })
            player:ListenForEvent("deployitem", ondeployitem)
            --]]
        end
    end

    if inst:HasTag("farm_plant") then
        local seed = inst
        local function onplanted(src, data)
            -- print("onplanted src", src)
            -- print("onplanted data", data)
            -- dumptable(data)
            if data.doer then
                local player = data.doer

                -- Any seed is planted, increment numPlantedXxxxSeeds.
                if player and player:HasTag("player") then
                    local manager = player.components.kaAchievementManager
                    if manager then
                        local product = seed.plant_def and seed.plant_def.product or "random"
                        local varName = "numPlanted" .. FirstToUpper(string.lower(product)) .. "Seed"
                        if manager[varName] then
                            manager[varName] = manager[varName] + 1
                            manager:DoAchieve({category=categoryName, name="sowall"}, {varName})
                        end
                    end
                end
            end
        end

        -- plant:PushEvent("on_planted", { doer = planter, seed = self.inst, in_soil = true })
        seed:ListenForEvent("on_planted", onplanted)
    end
end

-- RegisterFarmingAchievementEntries(root)
function RegisterFarmingAchievementEntries(root)
    -- GetNumTypeOfSeedsPlanted(data)
    -- @return (numTypePlanted, maxTypeOfSeeds)
    local function GetNumTypeOfSeedsPlanted(data)
        local maxTypeOfSeeds = 1 -- Random seed is included
        local numTypePlanted = 0

        -- Random seed
        if data["numPlantedRandomSeed"] and data["numPlantedRandomSeed"] > 0 then
            numTypePlanted = numTypePlanted + 1
        end

        -- Other seeds
        for k,v in pairs(plant_defs) do
            if k ~= "randomseed" then
                maxTypeOfSeeds = maxTypeOfSeeds + 1
                local varName = string.format("numPlanted%sSeed", FirstToUpper(k))
                if data[varName] and data[varName] > 0 then
                    numTypePlanted = numTypePlanted + 1
                end
            end
        end

        return numTypePlanted, maxTypeOfSeeds
    end

    local entries =
    {
        -- Sow All
        {
            name        = "sowall",
            Record      =
                function(data)
                    local numTypePlanted, maxTypeOfSeeds = GetNumTypeOfSeedsPlanted(data)
                    return string.format("%d of %d", numTypePlanted, maxTypeOfSeeds)
                end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.FARMING.SOWALL_LABEL,
            Check       =
                function(data)
                    local numTypePlanted, maxTypeOfSeeds = GetNumTypeOfSeedsPlanted(data)
                    return numTypePlanted == maxTypeOfSeeds
                end,
        },
    }

    local category = {}
    for k,v in pairs(entries) do
        print(modName, "RegisterFarmingAchievementEntries()", k, v)
        category[k] = v
    end

    print(modName, string.format("Register%sAchievementEntries()", FirstToUpper(categoryName)), categoryName)
    root[categoryName] = category
end
