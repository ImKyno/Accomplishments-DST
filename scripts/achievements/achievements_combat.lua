require("init/achievements_strings")

local modName = "kaAchievement"
local categoryName = "Combat"

-- OnKilledOther(player)
local function OnKilledOther(player)
    print(modName, "OnKilledOther()")

    local manager = player.components.kaAchievementManager

    -- Register a variable.
    manager:RegisterVariable("numKilledMob", 0)
    manager:RegisterVariable("numKilledBee", 0)
    manager:RegisterVariable("numKilledHound", 0)
    manager:RegisterVariable("numKilledPigman", 0)
    manager:RegisterVariable("numKilledBunnyman", 0)

    -- Register an event callback function.
    player:ListenForEvent("killed", function(player, data)
        print(modName, "ListenForEvent(): killed")
        local victim = data.victim

        -- Any victim is killed, increment numKilledMob.
        if victim then
            local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1
            manager.numKilledMob = manager.numKilledMob + stackCount
            manager:DoAchieve({category=categoryName, name="generic"}, {"numKilledMob"})

            -- Any bee is killed, increment numKilledBee.
            if victim:HasTag("bee") then
                manager.numKilledBee = manager.numKilledBee + stackCount
                manager:DoAchieve({category=categoryName, name="bee"}, {"numKilledBee"})
            end

            -- Any hound is killed, increment numKilledHound.
            if victim:HasTag("hound") then
                manager.numKilledHound = manager.numKilledHound + stackCount
                manager:DoAchieve({category=categoryName, name="hound"}, {"numKilledHound"})
            end

            -- Any pigman is killed, increment numKilledPigman.
            if victim:HasTag("pig") and not victim:HasTag("manrabbit") then
                manager.numKilledPigman = manager.numKilledPigman + stackCount
                manager:DoAchieve({category=categoryName, name="pigman"}, {"numKilledPigman"})
            end

            -- Any bunnyman is killed, increment numKilledBunnyman.
            if victim:HasTag("manrabbit") then
                manager.numKilledBunnyman = manager.numKilledBunnyman + stackCount
                manager:DoAchieve({category=categoryName, name="bunnyman"}, {"numKilledBunnyman"})
            end
        end
    end)
end

-- RegisterCombatAchievements(bundle)
function RegisterCombatAchievements(bundle)
    if bundle.player == nil then return end
    local player = bundle.player

    -- Register network variable on both server and client sides.
    player.kaAchievementData.numKilledMob = net_shortint(player.GUID, "numKilledMob")
    player.kaAchievementData.numKilledBee = net_shortint(player.GUID, "numKilledBee")
    player.kaAchievementData.numKilledHound = net_shortint(player.GUID, "numKilledHound")
    player.kaAchievementData.numKilledPigman = net_shortint(player.GUID, "numKilledPigman")
    player.kaAchievementData.numKilledBunnyman = net_shortint(player.GUID, "numKilledBunnyman")

    -- Server only.
    if not TheNet:GetIsClient() then
        OnKilledOther(player)
    end
end

-- RegisterCombatAchievementEntries(root)
function RegisterCombatAchievementEntries(root)
    local entries =
    {
        -- Hunter
        {
            name        = "generic",
            Record      = function(data) return data and data.numKilledMob end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.COMBAT.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledMob and data.numKilledMob >= 10 or false end,
        },
        -- BeeHunter
        {
            name        = "bee",
            Record      = function(data) return data and data.numKilledBee end,
            -- RecordLabel = STRINGS.ACCOMPLISHMENTS.COMBAT.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledBee and data.numKilledBee >= 3 or false end,
        },
        -- Houndmaster
        {
            name        = "hound",
            Record      = function(data) return data and data.numKilledHound end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.COMBAT.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledHound and data.numKilledHound >= 300 or false end,
        },
        -- Slaughter
        {
            name        = "pigman",
            Record      = function(data) return data and data.numKilledPigman end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.COMBAT.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledPigman and data.numKilledPigman >= 100 or false end,
        },
        -- Hop! Hop! Hop!
        {
            name        = "bunnyman",
            Record      = function(data) return data and data.numKilledBunnyman end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.COMBAT.GENERIC_LABEL,
            Check       = function(data) return data and data.numKilledBunnyman and data.numKilledBunnyman >= 100 or false end,
        },
    }

    local category = {}
    for k,v in pairs(entries) do
        print(modName, "RegisterCombatAchievementEntries()", k, v)
        category[k] = v
    end

    print(modName, "RegisterCombatAchievementEntries()", categoryName)
    root[categoryName] = category
end
