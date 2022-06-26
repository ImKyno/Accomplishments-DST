require("init/achievements_strings")

local modName = "kaAchievement"
local categoryName = "Boss"

local variables =
{
    "numKilledDeerclops",
    "numKilledDeerclopsYule",
    -- "numKilledMoose",
    -- "numKilledDragonfly",
    -- "numKilledMalbatross",
    -- "numKilledKlaus",
    -- "numKilledMinotaur",
    -- "numKilledBearger",
    -- "numKilledBeeQueen",
    -- "numKilledAntlion",
    -- "numKilledToadstool",
    -- "numKilledToadStoolMisery",
    -- "numKilledStalkerCave",
    -- "numKilledStalkerAtrium",
    -- "numKilledCrabKing",
    -- "numKilledSpiderQueen",
    -- "numKilledEyeOfTerror",
    -- "numKilledAlterGuardian",
    -- "numKilledLordFruitfly",

    -- Special cases
    -- "numKilledShadowChess",
    -- "numKilledLeif",
    -- "numKilledTwinsOfTerror",
}

-- OnKilledBoss(player)
local function OnKilledBoss(player)
    print(modName, "OnKilledBoss()")

    local manager = player.components.kaAchievementManager

    -- Register the variables.
    for i,v in pairs(variables) do
        manager:RegisterVariable(v, 0)
    end

    -- Register event callback functions.
    player:ListenForEvent("killed", function(player, data)
        print(modName, "ListenForEvent(): killed")
        local victim = data.victim

        if victim then
            if victim.prefab == "deerclops" then
                local x,y,z = victim.Transform:GetWorldPosition()
                local ents = TheSim:FindEntities(x,y,z, TUNING.KAACHIEVEMENT.BOSS.AOE_RANGE)
                for k,v in pairs(ents) do
                    if v:HasTag("player") then
                        v:PushEvent("ka_KilledBoss", data)
                    end
                end
            end
        end
    end)

    player:ListenForEvent("ka_KilledBoss", function(player, data)
        print(modName, "ListenForEvent(): ka_KilledBoss")
        local victim = data.victim

        -- Test
        player.AnimState:SetAddColour(0.2, 0, 0, 1.0)

        if victim then
            if victim.prefab == "deerclops" then
                manager.numKilledDeerclops = manager.numKilledDeerclops + 1
                manager:DoAchieve({category=categoryName, name="deerclops"}, {"numKilledDeerclops"})

                -- Special trophy for the Christmas Deerclops
                if IsSpecialEventActive(SPECIAL_EVENTS.WINTERS_FEAST) then
                    manager.numKilledDeerclopsYule = manager.numKilledDeerclopsYule + 1
                    manager:DoAchieve({category=categoryName, name="deerclopsyule"}, {"numKilledDeerclopsYule"})
                end
            end
        end
    end)
end

-- RegisterBossAchievements(bundle)
function RegisterBossAchievements(bundle)
    if bundle.player == nil then return end
    local player = bundle.player

    -- Register network variable on both server and client sides.
    for i,v in pairs(variables) do
        player.kaAchievementData[v] = net_shortint(player.GUID, v)
    end

    -- Server only.
    if not TheNet:GetIsClient() then
        OnKilledBoss(player)
    end
end

-- RegisterBossAchievementEntries(root)
function RegisterBossAchievementEntries(root)
    local entries =
    {
        -- Deerclops
        {
            name        = "deerclops",
            Record      = function(data) return data and data.numKilledDeerclops end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.BOSS.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledDeerclops and data.numKilledDeerclops > 0 or false end,
        },
        -- Christmas Deerclops
        {
            name        = "deerclopsyule",
            Record      = function(data) return data and data.numKilledDeerclopsYule end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.BOSS.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledDeerclopsYule and data.numKilledDeerclopsYule > 0 or false end,
        },
    }

    local category = {}
    for k,v in pairs(entries) do
        print(modName, "RegisterBossAchievementEntries()", k, v)
        category[k] = v
    end

    print(modName, "RegisterBossAchievementEntries()", categoryName)
    root[categoryName] = category
end
