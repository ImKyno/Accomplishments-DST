require("init/achievements_strings")

local modName = "kaAchievement"
local plant_defs = require("prefabs/farm_plant_defs").PLANT_DEFS
local categoryName = "Farming"

local variables =
{
    numPlantedRandomSeed = 0,
}

for k,v in pairs(plant_defs) do
    if k ~= "randomseed" then
        local varName = string.format("numPlanted%sSeed", FirstToUpper(k))
        variables[varName] = 0
    end
end

-- SetupPlayerFunctions(player)
local function SetupPlayerFunctions(player)
    local manager = player.components.kaAchievementManager

    -- Register the variables.
    for k,v in pairs(variables) do
        manager:RegisterVariable(k, v)
    end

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

-- SetupFarmPlantFunctions(inst)
local function SetupFarmPlantFunctions(inst)
    local seed = inst

    local function onplanted(src, data)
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

-- RegisterXxxxAchievements(inst)
_G[string.format("Register%sAchievements", categoryName)] = function(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variable on both server and client sides.
        for k,v in pairs(variables) do
            player.kaAchievementData[k] = net_shortint(player.GUID, k)
        end

        -- Server only.
        if not TheNet:GetIsClient() then
            SetupPlayerFunctions(player)
        end
    elseif inst:HasTag("farm_plant") then
        -- Server only.
        if not TheNet:GetIsClient() then
            SetupFarmPlantFunctions(inst)
        end
    end
end

-- RegisterXxxxAchievementEntries(root)
local registerEntriesFuncName = string.format("Register%sAchievementEntries", categoryName)
_G[registerEntriesFuncName] = function(root)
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
        print(modName, registerEntriesFuncName, k, v)
        category[k] = v
    end

    print(modName, registerEntriesFuncName, categoryName)
    root[categoryName] = category
end
