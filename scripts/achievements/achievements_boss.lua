require("kaachievement_utils/utils")

local modName = "kaAchievement"
local categoryName = "Boss"

-- @Note: "wathgrithr1" trophy has dependency on these variables.
local variables =
{
    numKilledBossAsWigfrid    = 0,
    numKilledDeerclopsYule    = 0,
    numKilledTwinsOfTerror    = 0,
    numKilledShadowChess      = 0,
    numKilledKlaus            = 0,
    numKilledEnragedKlaus     = 0,
    numKilledEnragedDragonfly = 0,
    numKilledVaultGuard       = 0,
}

-- @Note: "wathgrithr1" trophy has dependency on these variables.
local boss_data =
{
    { index=0,  prefab = "lordfruitfly",                      varName = "numKilledLordFruitFly",    trophyName = "lordfruitfly"       },
    { index=1,  prefab = "leif",                              varName = "numKilledLeif",            trophyName = "leif"               },
    { index=2,  prefab = "leif_sparse",                       varName = "numKilledLeif",            trophyName = "leif"               },
    { index=3,  prefab = "rabbitking_aggressive",             varName = "numKilledRabbitKing",      trophyName = "rabbitking"         },
    { index=4,  prefab = "spiderqueen",                       varName = "numKilledSpiderqueen",     trophyName = "spiderqueen"        },
    { index=5,  prefab = "deerclops",                         varName = "numKilledDeerclops",       trophyName = "deerclops"          },
    -- index=6 - deerclopsyule
    { index=7,  prefab = "moose",                             varName = "numKilledMoose",           trophyName = "moose"              },    
    { index=8,  prefab = "antlion",                           varName = "numKilledAntlion",         trophyName = "antlion"            },
    { index=9,  prefab = "bearger",                           varName = "numKilledBearger",         trophyName = "bearger"            },
    { index=10, prefab = "eyeofterror",                       varName = "numKilledEyeOfTerror",     trophyName = "eyeofterror"        },
    -- index=11 - twinsofterror
    -- index=12 - klaus
    -- index=13 - rageklaus
    { index=14, prefab = "dragonfly",                         varName = "numKilledDragonfly",       trophyName = "dragonfly"          },
    -- index=15 - ragedragonfly
    { index=16, prefab = "beequeen",                          varName = "numKilledBeequeen",        trophyName = "beequeen"           },
    -- index=17 - shadowchess
    { index=18, prefab = "malbatross",                        varName = "numKilledMalbatross",      trophyName = "malbatross"         },
    { index=19, prefab = "sharkboi",                          varName = "numKilledSharkboi",        trophyName = "sharkboi"           },
    { index=20, prefab = "crabking",                          varName = "numKilledCrabking",        trophyName = "crabking"           },
    { index=21, prefab = "daywalker",                         varName = "numKilledDaywalker",       trophyName = "daywalker"          },
    { index=22, prefab = "daywalker2",                        varName = "numKilledDaywalker2",      trophyName = "daywalker2"         },
    { index=23, prefab = "minotaur",                          varName = "numKilledMinotaur",        trophyName = "minotaur"           },
    { index=24, prefab = "toadstool",                         varName = "numKilledToadstool",       trophyName = "toadstool"          },
    { index=25, prefab = "toadstool_dark",                    varName = "numKilledToadstoolMisery", trophyName = "mtoadstool"         },
    { index=26, prefab = "stalker",                           varName = "numKilledStalker",         trophyName = "stalkercave"        },
    { index=27, prefab = "stalker_atrium",                    varName = "numKilledStalkerAtrium",   trophyName = "stalkeratrium"      },
    { index=28, prefab = "worm_boss",                         varName = "numKilledWormBoss",        trophyName = "wormboss"           },
    { index=29, prefab = "worm_boss_shadow",                  varName = "numKilledWormBossShadow",  trophyName = "wormbossshadow"     },
    { index=30, prefab = "shadowthrall_centipede_controller", varName = "numKilledMegaBlight",      trophyName = "megablight"         },
    { index=31, prefab = "alterguardian_phase3",              varName = "numKilledAlterGuardian",   trophyName = "alterguardian"      },
    { index=32, prefab = "mutatedwarg",                       varName = "numKilledMoonWarg",        trophyName = "moonwarg"           },
    { index=33, prefab = "mutateddeerclops",                  varName = "numKilledMoonDeerclops",   trophyName = "moondeerclops"      },
    { index=34, prefab = "mutatedbearger",                    varName = "numKilledMoonBearger",     trophyName = "moonbearger"        },
    { index=35, prefab = "alterguardian_phase1_lunarrift",    varName = "numKilledRevenant",        trophyName = "alterguardian2"     },
    { index=36, prefab = "wagboss_robot",                     varName = "numKilledWagBoss",         trophyName = "wagbossrobot"       },
    { index=37, prefab = "alterguardian_phase4_lunarrift",    varName = "numKilledScion",           trophyName = "alterguardianscion" },
    -- index=38 - vaultguard
    { index=39, prefab = "bat_boss",                          varName = "numKilledBatBoss",         trophyName = "batboss"            },
    { index=40, prefab = "bat_boss_shadow",                   varName = "numKilledBatBossShadow",   trophyName = "batbossshadow"      },
    { index=41, prefab = "rocky_boss",                        varName = "numKilledRockyBoss",       trophyName = "rockyboss"          },
    { index=42, prefab = "rocky_boss_shadow",                 varName = "numKilledRockyBossShadow", trophyName = "rockybossshadow"    },
    { index=43, prefab = "charlie_boss",                      varName = "numKilledCharlieBoss",     trophyName = "charlieboss"        },
    { index=44, prefab = "shrouden",                          varName = "numKilledShrouden",        trophyName = "shrouden"           },
}

local boss_prefabs = {}
for _,v in ipairs(boss_data) do
    variables[v.varName] = 0
    boss_prefabs[v.prefab] = 1
end

-- function BroadcastEventForNearPlayers(inst, data)
local function BroadcastEventForNearPlayers(inst, data)
    local x,y,z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x,y,z, TUNING.KAACHIEVEMENT.BOSS.BROADCAST_RANGE)
    local numPlayers = 0

    for k,v in pairs(ents) do
        if v:HasTag("player") then
            v:PushEvent("ka_KilledBoss", data)
            numPlayers = numPlayers + 1
        end
    end

    -- For social category "bossfriend" trophy
    if numPlayers > 1 then
        for k,v in pairs(ents) do
            if v:HasTag("player") then
                v:PushEvent("ka_TeamKilledBoss", data)
            end
        end
    end
end

-- OnPlayerKilledBoss(player)
local function OnPlayerKilledBoss(player)
    --@PRINT: print(modName, "OnPlayerKilledBoss()")

    local manager = player.components.kaachievementmanager

    -- Register the variables.
    for k,v in pairs(variables) do
        manager:RegisterVariable(k, v)
    end

    -- Register event callback functions.
    player:ListenForEvent("killed", function(player, data)
        local victim = data.victim
        local killed = false

        if victim then
            if boss_prefabs[victim.prefab] ~= nil then
                killed = true
                BroadcastEventForNearPlayers(victim, data)
            elseif victim.prefab == "klaus" then
                -- Has to be phase two.
                if victim:IsUnchained() then
                    killed = true
                    BroadcastEventForNearPlayers(victim, data)
                end
            elseif victim.prefab == "shadow_rook"   or
                   victim.prefab == "shadow_knight" or
                   victim.prefab == "shadow_bishop" then
                if victim.level >= 3 then
                    killed = true
                    BroadcastEventForNearPlayers(victim, data)
                end
            elseif victim.prefab == "twinofterror1" or victim.prefab == "twinofterror2" then
                local twinmanager = nil

                for k,v in pairs(Ents) do
                    if v.prefab == "twinmanager" then
                        twinmanager = v
                        break
                    end
                end

                if twinmanager then
                    local et = twinmanager.components.entitytracker
                    local t1 = et:GetEntity("twin1")
                    local t2 = et:GetEntity("twin2")
                    if (t1 == nil or t1.components.health:IsDead()) and
                       (t2 == nil or t2.components.health:IsDead()) then
                        killed = true
                        BroadcastEventForNearPlayers(victim, data)
                    end
                else
                    --@PRINT: print(modName, "Error: twinmanager is not available.")
                end
            elseif victim.prefab == "vault_pillar_guard" and victim.trial ~= nil then
                local trial = victim.trial
                local last_guard = true

                for i = 1, 4 do
                    local guard = trial.components.entitytracker:GetEntity("guard"..i)

                    --@PRINT: print(i, guard, guard and guard._vault_death_triggered)

                    if guard ~= nil and guard ~= victim and not guard._vault_death_triggered then
                        last_guard = false
                        break
                    end
                end

                if last_guard then
                    killed = true
                    BroadcastEventForNearPlayers(victim, data)
                else
                    --@PRINT: print(modName, "Error: vault trial is not available.")
                end
            end

            if killed then
                if data.killed_by_follower then
                    --@PRINT: print("[OnPlayerKilledBoss()] player", player, "killed", victim, "assisted by follower", data.killed_by_follower)
                else
                    --@PRINT: print("[OnPlayerKilledBoss()] player", player, "killed", victim)
                end
            end
        end
    end)

    player:ListenForEvent("ka_KilledBoss", function(player, data)
        local victim = data.victim

        --@PRINT: print(modName, "ListenForEvent(): ka_KilledBoss", player, victim)

        -- @Todo: Make the achievement delayed after a few seconds for stalker_atrium and alterguardian_phase3

        -- Adai: It's the way to test if you don't have other players join to test with you.
        -- player.AnimState:SetAddColour(0.2, 0, 0, 1.0)

        local killedBoss = false

        if victim then
            if victim.prefab == "twinofterror1" or victim.prefab == "twinofterror2" then
                manager.numKilledTwinsOfTerror = manager.numKilledTwinsOfTerror + 1
                manager:DoAchieve({category=categoryName, name="twinsofterror"}, {"numKilledTwinsOfTerror"})
                killedBoss = true
            elseif victim.prefab == "shadow_rook"   or
                   victim.prefab == "shadow_knight" or
                   victim.prefab == "shadow_bishop" then
                manager.numKilledShadowChess = manager.numKilledShadowChess + 1
                manager:DoAchieve({category=categoryName, name="shadowchess"}, {"numKilledShadowChess"})
                killedBoss = true
            elseif victim.prefab == "klaus" then
                manager.numKilledKlaus = manager.numKilledKlaus + 1
                manager:DoAchieve({category=categoryName, name="klaus"}, {"numKilledKlaus"})
                killedBoss = true

                if victim.enraged then
                    manager.numKilledEnragedKlaus = manager.numKilledEnragedKlaus + 1
                    manager:DoAchieve({category=categoryName, name="rageklaus"}, {"numKilledEnragedKlaus"})
                end
            elseif victim.prefab == "vault_pillar_guard" and not victim:HasTag("player_aligned") then
                manager.numKilledVaultGuard = manager.numKilledVaultGuard + 1
                manager:DoAchieve({category=categoryName, name="vaultguard"}, {"numKilledVaultGuard"})
                killedBoss = true
            else
                if victim.prefab == "deerclops" and IsSpecialEventActive(SPECIAL_EVENTS.WINTERS_FEAST) then
                    manager.numKilledDeerclopsYule = manager.numKilledDeerclopsYule + 1
                    manager:DoAchieve({category=categoryName, name="deerclopsyule"}, {"numKilledDeerclopsYule"})
                    killedBoss = true
                end

                for _,v in pairs(boss_data) do
                    if victim.prefab == v.prefab then
                        manager[v.varName] = manager[v.varName] + 1
                        manager:DoAchieve({category=categoryName, name=v.trophyName}, {v.varName})
                        killedBoss = true

                        if victim.prefab == "dragonfly" and victim.enraged then
                            manager.numKilledEnragedDragonfly = manager.numKilledEnragedDragonfly + 1
                            manager:DoAchieve({category=categoryName, name="ragedragonfly"}, {"numKilledEnragedDragonfly"})
                        end
                        break
                    end
                end
            end

            if killedBoss then
                manager:DoAchieve({category=categoryName, name="allbosses"})

                if player.prefab == "wathgrithr" then
                    manager.numKilledBossAsWigfrid = manager.numKilledBossAsWigfrid + 1
                    manager:DoAchieve({category="Character", name="wathgrithr1"}, {"numKilledBossAsWigfrid"})
                end
            end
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

local function SetupDayWalkerFunctions(inst)
    inst:ListenForEvent("minhealth", function(inst)
        if inst:HasTag("hostile") and not POPULATING then
            BroadcastEventForNearPlayers(inst, { victim = inst })
        end
    end)
end

local function SetupSharkboiFunctions(inst)
    inst:ListenForEvent("minhealth", function(inst)
        if not POPULATING then
            BroadcastEventForNearPlayers(inst, { victim = inst })
        end
    end)
end

local function SetupRabbitKingFunctions(inst)
    inst:ListenForEvent("minhealth", function(inst)
        if not POPULATING then
            BroadcastEventForNearPlayers(inst, { victim = inst })
        end
    end)
end

local function SetupRevenantFunctions(inst)
    inst:ListenForEvent("minhealth", function(inst)
        if not POPULATING then
            BroadcastEventForNearPlayers(inst, { victim = inst })
        end
    end)
end

-- RegisterBossAchievements(inst)
function RegisterBossAchievements(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variable on both server and client sides.
        for k,v in pairs(variables) do
            player.kaAchievementData[k] = net_shortint(player.GUID, k)
        end

        -- Server only.
        if not TheNet:GetIsClient() then
            OnPlayerKilledBoss(player)
        end
    end

    -- Server only.
    if not TheNet:GetIsClient() then
        if inst.prefab == "daywalker" then
            SetupDayWalkerFunctions(inst)
        end

        if inst.prefab == "daywalker2" then
            SetupDayWalkerFunctions(inst)
        end

        if inst.prefab == "sharkboi" then
            SetupSharkboiFunctions(inst)
        end

        if inst.prefab == "rabbitking_aggressive" then
            SetupRabbitKingFunctions(inst)
        end

        if inst.prefab == "alterguardian_phase1_lunarrift" then
            SetupRevenantFunctions(inst)
        end

        OnNonPlayerKilled(inst)
    end
end

-- RegisterBossAchievementEntries(root)
function RegisterBossAchievementEntries(root)
    local entries =
    {
        {
            index       = 6,
            name        = "deerclopsyule",
            Record      = function(data) return data and data.numKilledDeerclopsYule end,
            Check       = function(data) return data and data.numKilledDeerclopsYule and data.numKilledDeerclopsYule > 0 or false end,
            isHidden    = true,
        },
        {
            index       = 11,
            name        = "twinsofterror",
            Record      = function(data) return data and data.numKilledTwinsOfTerror end,
            Check       = function(data) return data and data.numKilledTwinsOfTerror and data.numKilledTwinsOfTerror > 0 or false end,
        },
        {
            index       = 12,
            name        = "klaus",
            Record      = function(data) return data and data.numKilledKlaus end,
            Check       = function(data) return data and data.numKilledKlaus and data.numKilledKlaus > 0 or false end,
        },
        {
            index       = 13,
            name        = "rageklaus",
            Record      = function(data) return data and data.numKilledEnragedKlaus end,
            Check       = function(data) return data and data.numKilledEnragedKlaus and data.numKilledEnragedKlaus > 0 or false end,
            isHidden    = true,
            allBossesExcluded = true,
        },
        {
            index       = 15,
            name        = "ragedragonfly",
            Record      = function(data) return data and data.numKilledEnragedDragonfly end,
            Check       = function(data) return data and data.numKilledEnragedDragonfly and data.numKilledEnragedDragonfly > 0 or false end,
            isHidden    = true,
            allBossesExcluded = true,
        },
        {
            index       = 17,
            name        = "shadowchess",
            Record      = function(data) return data and data.numKilledShadowChess end,
            Check       = function(data) return data and data.numKilledShadowChess and data.numKilledShadowChess > 0 or false end,
        },
        {
            index       = 38,
            name        = "vaultguard",
            Record      = function(data) return data and data.numKilledVaultGuard end,
            Check       = function(data) return data and data.numKilledVaultGuard and data.numKilledVaultGuard > 0 or false end,
        }
    }

    local trophyNames = {}

    for _,v in pairs(boss_data) do
        if trophyNames[v.trophyName] == nil  then
            trophyNames[v.trophyName] = true
            table.insert(entries,
                {
                    index       = v.index,
                    name        = v.trophyName,
                    Record      = function(data) return data and data[v.varName] end,
                    Check       = function(data) return data and data[v.varName] and data[v.varName] > 0 or false end,
                })
        end
    end

    table.sort(entries, function(a, b)
        local x = a.index or 999
        local y = b.index or 999
        return x < y
    end)

    -- GetNumCompletedTrophy(data)
    -- @return (numDone, maxNum)
    local function GetNumCompletedTrophy(entries, data)
        local numDone = 0
        local maxNum  = 0
        for _,entry in ipairs(entries) do
            if entry.allBossesExcluded ~= true and entry.Check then
                if entry.Check(data) then
                    numDone = numDone + 1
                end
                maxNum = maxNum + 1
            end
        end

        return numDone, maxNum
    end

    table.insert(entries,
        {
            allBossesExcluded = true,
            name        = "allbosses",
            Record      =
                function(data)
                    local numDone, maxNum = GetNumCompletedTrophy(entries, data)
                    return subfmt(STRINGS.ACCOMPLISHMENTS.UI.PROGRESS_FMT, {num=numDone, max=maxNum})
                end,
            Check       =
                function(data)
                    local numDone, maxNum = GetNumCompletedTrophy(entries, data)
                    return numDone == maxNum
                end,
        })

    local category = {}
    for k,v in pairs(entries) do
        --@PRINT: print(modName, "RegisterBossAchievementEntries()", k, v)
        category[k] = v
    end

    --@PRINT: print(modName, "RegisterBossAchievementEntries()", categoryName)
    root[categoryName] = category
end
