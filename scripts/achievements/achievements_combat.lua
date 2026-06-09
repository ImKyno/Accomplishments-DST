require("kaachievement_utils/utils")

local modName = "kaAchievement"
local categoryName = "Combat"

-- OnKilledOther(player)
local function OnKilledOther(player)
    --@PRINT: modName, "OnKilledOther()")

    local manager = player.components.kaachievementmanager

    -- Register a variable.
    manager:RegisterVariable("numKilledHound",           0)
    manager:RegisterVariable("numKilledWorm",            0)
    manager:RegisterVariable("numKilledPigman",          0)
    manager:RegisterVariable("numKilledBunnyman",        0)
    manager:RegisterVariable("numKilledKrampus",         0)
    manager:RegisterVariable("numKilledRocky",           0)
    manager:RegisterVariable("numKilledGhost",           0)
    manager:RegisterVariable("numKilledShark",           0)
    manager:RegisterVariable("numDartKilledWalrus",      0)
    manager:RegisterVariable("numBrightshadeKilled",     0)
    manager:RegisterVariable("numBrightshadePipeKilled", 0)
    manager:RegisterVariable("numScytheKilled",          0)
    manager:RegisterVariable("numShadowBoomerangKilled", 0)

    -- Register an event callback function.
    player:ListenForEvent("killed", function(player, data)
        local victim = data.victim
        local killed = false

        --@PRINT: print(modName, "ListenForEvent(): killed", player, victim)

        if victim then
            local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1

            -- Any hound is killed, increment numKilledHound.
            if victim:HasTag("hound") then
                manager.numKilledHound = manager.numKilledHound + stackCount
                manager:DoAchieve({category=categoryName, name="hound"}, {"numKilledHound"})
                killed = true
            end

            -- Any worm is killed, increment numKilledWorm.
            if victim:HasTag("worm") then
                manager.numKilledWorm = manager.numKilledWorm + stackCount
                manager:DoAchieve({category=categoryName, name="worm"}, {"numKilledWorm"})
                killed = true
            end

            -- Any pigman is killed, increment numKilledPigman.
            if victim:HasTag("pig") and not victim:HasTag("manrabbit") then
                manager.numKilledPigman = manager.numKilledPigman + stackCount
                manager:DoAchieve({category=categoryName, name="pigman"}, {"numKilledPigman"})
                killed = true
            end

            -- Any bunnyman is killed, increment numKilledBunnyman.
            if victim:HasTag("manrabbit") then
                manager.numKilledBunnyman = manager.numKilledBunnyman + stackCount
                manager:DoAchieve({category=categoryName, name="bunnyman"}, {"numKilledBunnyman"})
                killed = true
            end

            -- Any krampus is killed, increment numKilledKrampus.
            if victim.prefab == "krampus" then
                manager.numKilledKrampus = manager.numKilledKrampus + stackCount
                manager:DoAchieve({category=categoryName, name="krampus"}, {"numKilledKrampus"})
                killed = true
            end

            -- Any rocky is killed, increment numKilledRocky.
            if victim:HasTag("rocky") then
                manager.numKilledRocky = manager.numKilledRocky + stackCount
                manager:DoAchieve({category=categoryName, name="rocky"}, {"numKilledRocky"})
                killed = true
            end

            -- Any ghost is killed at night, increment numKilledGhost.
            if victim:HasTag("ghost") and TheWorld.state.isfullmoon then
                manager.numKilledGhost = manager.numKilledGhost + stackCount
                manager:DoAchieve({category=categoryName, name="ghost"}, {"numKilledGhost"})
                killed = true
            end

            -- Any shark is killed, increment numKilledShark.
            if victim:HasTag("shark") then
                manager.numKilledShark = manager.numKilledShark + stackCount
                manager:DoAchieve({category=categoryName, name="shark"}, {"numKilledShark"})
                killed = true
            end

            if killed then
                if data.killed_by_follower then
                    --@PRINT: print("[OnKilledOther()] player", player, "killed", victim, "assisted by follower", data.killed_by_follower)
                else
                    --@PRINT: print("[OnKilledOther()] player", player, "killed", victim)
                end
            end
        end
    end)

    player:ListenForEvent("ka_KilledOther", function(player, data)
        local victim = data.victim
        local weapon = data.weapon

        if victim then
            if victim.prefab == "walrus" and weapon and weapon.prefab == "blowdart_pipe" then
                manager.numDartKilledWalrus = manager.numDartKilledWalrus + 1
                manager:DoAchieve({category=categoryName, name="walrusdart"}, {"numDartKilledWalrus"})
            elseif victim:HasTag("shadow_aligned") and weapon then
                if weapon.prefab == "houndstooth_blowpipe" or weapon.prefab == "houndstooth_proj" then
                    manager.numBrightshadePipeKilled = manager.numBrightshadePipeKilled + 1
                    manager:DoAchieve({category=categoryName, name="brightshadepipe"}, {"numBrightshadePipeKilled"})
                end
            elseif victim:HasTag("lunar_aligned") and weapon then
                if weapon.prefab == "voidcloth_boomerang" or weapon.prefab == "voidcloth_boomerang_proj" then
                    manager.numShadowBoomerangKilled = manager.numShadowBoomerangKilled + 1
                    manager:DoAchieve({category=categoryName, name="shadowboomerang"}, {"numShadowBoomerangKilled"})
                end
            end
        end
    end)

    -- @Note: "ka_KilledOtherWithWeapon" event has dependency on achievement_character.lua
    player:ListenForEvent("ka_KilledOtherWithWeapon", function(player, data)
        local weapon = data.weapon
        if weapon and weapon.prefab == "staff_lunarplant" then
            manager.numBrightshadeKilled = manager.numBrightshadeKilled + 1
            manager:DoAchieve({category=categoryName, name="brightshadestaff"}, {"numBrightshadeKilled"})
        elseif weapon and weapon.prefab == "voidcloth_scythe" then
            manager.numScytheKilled = manager.numScytheKilled + 1
            manager:DoAchieve({category=categoryName, name="shadowscythe"}, {"numScytheKilled"})
        end
    end)
end

local function OnNonPlayerKilled(inst)
    if inst:HasTag("player") then return end
    if inst.OnNonPlayerKilled then return end
    inst.OnNonPlayerKilled = true

    -- Register event callback functions.
    inst:ListenForEvent("killed", function(inst, data)
        local follower = inst.components.follower
        local leader = follower and follower:GetLeader()
        --@PRINT: print(inst, "killed", data and data.victim or "nil", "leader:", leader)
        if leader and leader:HasTag("player") then
            --@PRINT: print("Push killed event to ", leader)
            data.killed_by_follower = inst
            leader:PushEvent("killed", data)
        end
    end)
end

-- RegisterCombatAchievements(inst)
function RegisterCombatAchievements(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variable on both server and client sides.
        player.kaAchievementData.numKilledHound           = net_shortint(player.GUID, "numKilledHound")
        player.kaAchievementData.numKilledWorm            = net_shortint(player.GUID, "numKilledWorm")
        player.kaAchievementData.numKilledPigman          = net_shortint(player.GUID, "numKilledPigman")
        player.kaAchievementData.numKilledBunnyman        = net_shortint(player.GUID, "numKilledBunnyman")
        player.kaAchievementData.numKilledKrampus         = net_shortint(player.GUID, "numKilledKrampus")
        player.kaAchievementData.numKilledRocky           = net_shortint(player.GUID, "numKilledRocky")
        player.kaAchievementData.numKilledGhost           = net_shortint(player.GUID, "numKilledGhost")
        player.kaAchievementData.numKilledShark           = net_shortint(player.GUID, "numKilledShark")
        player.kaAchievementData.numDartKilledWalrus      = net_shortint(player.GUID, "numDartKilledWalrus")
        player.kaAchievementData.numBrightshadeKilled     = net_shortint(player.GUID, "numBrightshadeKilled")
        player.kaAchievementData.numBrightshadePipeKilled = net_shortint(player.GUID, "numBrightshadePipeKilled")
        player.kaAchievementData.numScytheKilled          = net_shortint(player.GUID, "numScytheKilled")
        player.kaAchievementData.numShadowBoomerangKilled = net_shortint(player.GUID, "numShadowBoomerangKilled")

        -- Server only.
        if not TheNet:GetIsClient() then
            OnKilledOther(player)
        end
    else
        -- Server only.
        if not TheNet:GetIsClient() then
            OnNonPlayerKilled(inst)
        end
    end

    if inst.prefab == "walrus" or inst:HasTag("shadow_aligned") or inst:HasTag("lunar_aligned") then
        inst:ListenForEvent("attacked", function(inst, data)
            if inst.components.health and inst.components.health:IsDead() and data.attacker then
                data.victim = inst
                data.attacker:PushEvent("ka_KilledOther", data)
            end
        end)
    end
end

-- RegisterCombatAchievementEntries(root)
function RegisterCombatAchievementEntries(root)
    local entries =
    {
        {
            name        = "hound",
            Record      = function(data) return data and data.numKilledHound end,
            Check       = function(data) return data and data.numKilledHound and data.numKilledHound >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_HUGE or false end,
        },
        {
            name        = "worm",
            Record      = function(data) return data and data.numKilledWorm end,
            Check       = function(data) return data and data.numKilledWorm and data.numKilledWorm >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_LARGE or false end,
        },
        {
            name        = "pigman",
            Record      = function(data) return data and data.numKilledPigman end,
            Check       = function(data) return data and data.numKilledPigman and data.numKilledPigman >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MEDLARGE or false end,
        },
        {
            name        = "bunnyman",
            Record      = function(data) return data and data.numKilledBunnyman end,
            Check       = function(data) return data and data.numKilledBunnyman and data.numKilledBunnyman >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MEDLARGE or false end,
        },
        {
            name        = "krampus",
            Record      = function(data) return data and data.numKilledKrampus end,
            Check       = function(data) return data and data.numKilledKrampus and data.numKilledKrampus >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MEDSMALL or false end,
        },
        {
            name        = "rocky",
            Record      = function(data) return data and data.numKilledRocky end,
            Check       = function(data) return data and data.numKilledRocky and data.numKilledRocky >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_SMALL or false end,
        },
        {
            name        = "ghost",
            Record      = function(data) return data and data.numKilledGhost end,
            RecordLabel = "",
            Check       = function(data) return data and data.numKilledGhost and data.numKilledGhost >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_TINY or false end,
        },
        {
            name        = "shark",
            Record      = function(data) return data and data.numKilledShark end,
            RecordLabel = "",
            Check       = function(data) return data and data.numKilledShark and data.numKilledShark >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_TINY or false end,
        },
        {
            name        = "walrusdart",
            Record      = function(data) return data and data.numDartKilledWalrus end,
            RecordLabel = "",
            Check       = function(data) return data and data.numDartKilledWalrus and data.numDartKilledWalrus >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_TINY or false end,
        },
        {
            name        = "brightshadestaff",
            Record      = function(data) return data and data.numBrightshadeKilled end,
            Check       = function(data) return data and data.numBrightshadeKilled and data.numBrightshadeKilled >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MED or false end,
        },
        {
            name        = "brightshadepipe",
            Record      = function(data) return data and data.numBrightshadePipeKilled end,
            Check       = function(data) return data and data.numBrightshadePipeKilled and data.numBrightshadePipeKilled >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MED or false end,
        },
        {
            name        = "shadowscythe",
            Record      = function(data) return data and data.numScytheKilled end,
            Check       = function(data) return data and data.numScytheKilled and data.numScytheKilled >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MED or false end,
        },
        {
            name        = "shadowboomerang",
            Record      = function(data) return data and data.numShadowBoomerangKilled end,
            Check       = function(data) return data and data.numShadowBoomerangKilled and data.numShadowBoomerangKilled >= TUNING.KAACHIEVEMENT.VALUE.AMOUNT_MED or false end,
        }
    }

    local category = {}
    for k,v in pairs(entries) do
        --@PRINT: print(modName, "RegisterCombatAchievementEntries()", k, v)
        category[k] = v
    end

    --@PRINT: print(modName, "RegisterCombatAchievementEntries()", categoryName)
    root[categoryName] = category
end
