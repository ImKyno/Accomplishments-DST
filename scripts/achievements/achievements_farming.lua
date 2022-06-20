require("init/achievements_strings")

local modName = "kaAchievement"
local plant_defs = require("prefabs/farm_plant_defs").PLANT_DEFS

-- RegisterFarmingAchievements(bundle)
function RegisterFarmingAchievements(bundle)
    if bundle.player ~= nil then
        local player = bundle.player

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

    if bundle.seed ~= nil then
        local seed = bundle.seed
        local function onplanted(src, data)
            -- print("onplanted src", src)
            -- print("onplanted data", data)
            -- dumptable(data)
            if data.doer then
                local player = data.doer

                -- Any seed is planted, increment numPlantedXxxxSeeds.
                if player then
                    local manager = player.components.kaAchievementManager
                    local product = seed.plant_def and seed.plant_def.product or "random"
                    local varName = "numPlanted" .. FirstToUpper(string.lower(product)) .. "Seed"
                    if manager[varName] then
                        manager[varName] = manager[varName] + 1
                        manager:DoAchieve(player, varName, manager[varName])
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
    local entries =
    {
        -- Sow All
        {
            title       = STRINGS.ACCOMPLISHMENTS.FARMING.SOWALL_TITLE,
            desc        = STRINGS.ACCOMPLISHMENTS.FARMING.SOWALL_DESC,
            Record      =
                function(data)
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

                    return string.format("%d of %d", numTypePlanted, maxTypeOfSeeds)
                end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.FARMING.SOWALL_LABEL,
            Check       =
                function(data)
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

                    return numTypePlanted == maxTypeOfSeeds
                end,
        },
    }

    local category = {}
    for k,v in pairs(entries) do
        print(modName, "RegisterFarmingAchievementEntries()", k, v)
        category[k] = v
    end

    local categoryName = "Farming"
    print(modName, string.format("Register%sAchievementEntries()", FirstToUpper(categoryName)), categoryName)
    root[categoryName] = category
end
