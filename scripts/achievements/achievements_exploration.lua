require("init/achievements_strings")

local modName = "kaAchievement"
local categoryName = "Exploration"

local bool_variables =
{
    hasBeenInCavesBiome         = false,
    hasBeenInRuinsBiome         = false,
    hasBeenInArchivesBiome      = false,
    hasBeenInDeciduousBiome     = false,
    hasBeenInMosaicBiome        = false,
    hasBeenInSwampBiome         = false,
    hasBeenInRedMushroomBiome   = false,
    hasBeenInGreenMushroomBiome = false,
    hasBeenInBlueMushroomBiome  = false,
    hasBeenInMoonMushroomBiome  = false,
    hasBeenInAllmushBiome       = false,
    hasBeenInLunarBiome         = false,
    hasBeenInHermitBiome        = false,
    hasBeenInOasisBiome         = false,
    hasBeenInMonkeyBiome        = false,
}

-- SetupPlayerFunctions(player)
local function SetupPlayerFunctions(player)
    local manager = player.components.kaAchievementManager

    -- Register the variables.
    for k,v in pairs(bool_variables) do
        manager:RegisterVariable(k, v)
    end

    player:ListenForEvent("changearea", function(inst, data)
        local id = data and data.id
        if id then
            print("changearea", id)
            if string.find(id, "CaveExitRoom") then     -- caves
                -- Delay some time to show the pop-up animation.
                player:DoTaskInTime(10, function()
                    manager["hasBeenInCavesBiome"] = true
                    manager:DoAchieve({category=categoryName, name="cavesbiome"}, {"hasBeenInCavesBiome"})
                end)
            elseif string.find(id, "Ruined") then       -- ruins
                manager["hasBeenInRuinsBiome"] = true
                manager:DoAchieve({category=categoryName, name="ruinsbiome"}, {"hasBeenInRuinsBiome"})
            elseif string.find(id, "ArchiveMazeRooms") then  -- archive
                manager["hasBeenInArchivesBiome"] = true
                manager:DoAchieve({category=categoryName, name="archivesbiome"}, {"hasBeenInArchivesBiome"})
            elseif string.find(id, "BGDeciduous") then  -- deciduous
                manager["hasBeenInDeciduousBiome"] = true
                manager:DoAchieve({category=categoryName, name="deciduousbiome"}, {"hasBeenInDeciduousBiome"})
            elseif string.find(id, "BGNoise") then      -- mosaic
                manager["hasBeenInMosaicBiome"] = true
                manager:DoAchieve({category=categoryName, name="mosaicbiome"}, {"hasBeenInMosaicBiome"})
            elseif string.find(id, "Marsh") or string.find(id, "Swamp") then  -- swamp
                manager["hasBeenInSwampBiome"] = true
                manager:DoAchieve({category=categoryName, name="swampbiome"}, {"hasBeenInSwampBiome"})
            elseif string.find(id, "RedMush") then      -- red mushroom
                manager["hasBeenInRedMushroomBiome"] = true
                manager:DoAchieve({category=categoryName, name="mushroombiome"}, {"hasBeenInRedMushroomBiome"})
                manager:DoAchieve({category=categoryName, name="allmushbiome"}, {})
            elseif string.find(id, "GreenMush") then    -- green mushroom
                manager["hasBeenInGreenMushroomBiome"] = true
                manager:DoAchieve({category=categoryName, name="mushroombiome"}, {"hasBeenInGreenMushroomBiome"})
                manager:DoAchieve({category=categoryName, name="allmushbiome"}, {})
            elseif string.find(id, "BlueMush") then     -- blue mushroom
                manager["hasBeenInBlueMushroomBiome"] = true
                manager:DoAchieve({category=categoryName, name="mushroombiome"}, {"hasBeenInBlueMushroomBiome"})
                manager:DoAchieve({category=categoryName, name="allmushbiome"}, {})
            elseif string.find(id, "MoonMush") then     -- moonmush
                manager["hasBeenInMoonMushroomBiome"] = true
                manager:DoAchieve({category=categoryName, name="moonmushbiome"}, {"hasBeenInMoonMushroomBiome"})
            elseif string.find(id, "MoonIsland") then   -- luna
                manager["hasBeenInLunarBiome"] = true
                manager:DoAchieve({category=categoryName, name="lunarbiome"}, {"hasBeenInLunarBiome"})
            elseif string.find(id, "Hermit") then       -- hermit
                manager["hasBeenInHermitBiome"] = true
                manager:DoAchieve({category=categoryName, name="hermitbiome"}, {"hasBeenInHermitBiome"})
            elseif string.find(id, "Oasis") then        -- oasis
                manager["hasBeenInOasisBiome"] = true
                manager:DoAchieve({category=categoryName, name="oasisbiome"}, {"hasBeenInOasisBiome"})
            elseif string.find(id, "MonkeyIsland") then -- monkey
                manager["hasBeenInMonkeyBiome"] = true
                manager:DoAchieve({category=categoryName, name="monkeybiome"}, {"hasBeenInMonkeyBiome"})
            end
        end
    end)
end

-- RegisterXxxxAchievements(inst)
_G[string.format("Register%sAchievements", categoryName)] = function(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variable on both server and client sides.
        for k,v in pairs(bool_variables) do
            player.kaAchievementData[k] = net_bool(player.GUID, k)
        end

        -- Server only.
        if not TheNet:GetIsClient() then
            SetupPlayerFunctions(inst)
        end
    end
end

-- RegisterXxxxAchievementEntries(root)
local registerEntriesFuncName = string.format("Register%sAchievementEntries", categoryName)
_G[registerEntriesFuncName] = function(root)
    local entries =
    {
        {
            name        = "cavesbiome",
            Record      = function(data) return data and data.hasBeenInCavesBiome end,
            Check       = function(data) return data and data.hasBeenInCavesBiome end,
        },
        {
            name        = "ruinsbiome",
            Record      = function(data) return data and data.hasBeenInRuinsBiome end,
            Check       = function(data) return data and data.hasBeenInRuinsBiome end,
        },
        {
            name        = "archivesbiome",
            Record      = function(data) return data and data.hasBeenInArchivesBiome end,
            Check       = function(data) return data and data.hasBeenInArchivesBiome end,
        },
        {
            name        = "deciduousbiome",
            Record      = function(data) return data and data.hasBeenInDeciduousBiome end,
            Check       = function(data) return data and data.hasBeenInDeciduousBiome end,
        },
        {
            name        = "mosaicbiome",
            Record      = function(data) return data and data.hasBeenInMosaicBiome end,
            Check       = function(data) return data and data.hasBeenInMosaicBiome end,
        },
        {
            name        = "swampbiome",
            Record      = function(data) return data and data.hasBeenInSwampBiome end,
            Check       = function(data) return data and data.hasBeenInSwampBiome end,
        },
        {
            name        = "mushroombiome",
            Record      = function(data) return data and data.hasBeenInRedMushroomBiome   or
                                                         data.hasBeenInGreenMushroomBiome or
                                                         data.hasBeenInBlueMushroomBiome  end,
            Check       = function(data) return data and data.hasBeenInRedMushroomBiome   or
                                                         data.hasBeenInGreenMushroomBiome or
                                                         data.hasBeenInBlueMushroomBiome  end,
        },
        {
            name        = "moonmushbiome",
            Record      = function(data) return data and data.hasBeenInMoonMushroomBiome end,
            Check       = function(data) return data and data.hasBeenInMoonMushroomBiome end,
        },
        {
            name        = "allmushbiome",
            Record      =
                function(data)
                    local count = 0
                    if data then
                        count = count + (data.hasBeenInRedMushroomBiome   and 1 or 0)
                        count = count + (data.hasBeenInGreenMushroomBiome and 1 or 0)
                        count = count + (data.hasBeenInBlueMushroomBiome  and 1 or 0)
                    end
                    return string.format("%d of 3", count)
                end,
            Check       = function(data) return data and data.hasBeenInRedMushroomBiome   and
                                                         data.hasBeenInGreenMushroomBiome and
                                                         data.hasBeenInBlueMushroomBiome  end,
        },
        {
            name        = "lunarbiome",
            Record      = function(data) return data and data.hasBeenInLunarBiome end,
            Check       = function(data) return data and data.hasBeenInLunarBiome end,
        },
        {
            name        = "hermitbiome",
            Record      = function(data) return data and data.hasBeenInHermitBiome end,
            Check       = function(data) return data and data.hasBeenInHermitBiome end,
        },
        {
            name        = "oasisbiome",
            Record      = function(data) return data and data.hasBeenInOasisBiome end,
            Check       = function(data) return data and data.hasBeenInOasisBiome end,
        },
        {
            name        = "monkeybiome",
            Record      = function(data) return data and data.hasBeenInMonkeyBiome end,
            Check       = function(data) return data and data.hasBeenInMonkeyBiome end,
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
