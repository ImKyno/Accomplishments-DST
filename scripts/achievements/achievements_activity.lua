require("init/achievements_strings")

local modName = "kaAchievement"
local categoryName = "Activity"

local variables =
{
    
}

local bool_variables =
{
    hasAdoptedCritter = false
}

-- We manually update this if klei adds new weapons?
-- Exclude exclusive weapons. i.e: Wigfrid's Battle Spear
local weapons =
{
    batbat          = true,
    blowdart_fire   = true,
    blowdart_pipe   = true,
    blowdart_sleep  = true,
    blowdart_yellow = true,
    boomerang       = true,
    firestaff       = true,
    glasscutter     = true,
    hambat          = true,
    icestaff        = true,
    nightstick      = true,
    nightsword      = true,
    ruins_bat       = true,
    spear           = true,
    staff_tornado   = true,
    trident         = true,
    whip            = true,
	bullkelp_root   = true,
	tentaclespike   = true,
	waterplant_bomb = true,
	cutless         = true,
}

for k,v in pairs(weapons) do
    bool_variables["equipped_" .. k] = false
end

-- SetupPlayerFunctions(player)
local function SetupPlayerFunctions(player)
    local manager = player.components.kaAchievementManager

    -- Register the variables.
    for k,v in pairs(variables) do
        manager:RegisterVariable(k, v)
    end

    for k,v in pairs(bool_variables) do
        manager:RegisterVariable(k, v)
    end

    -- Register event callback functions.
    -- self.inst:PushEvent("equip", { item = item, eslot = eslot })
    player:ListenForEvent("equip", function(player, data)
        if data.item and weapons[data.item.prefab] and data.eslot == EQUIPSLOTS.HANDS then
            local varName = "equipped_" .. data.item.prefab
            manager[varName] = true
            manager:DoAchieve({category=categoryName, name="allweapon"}, {varName})
        end
    end)

    -- -- self.inst:PushEvent("builditem", { item = prod, recipe = recipe, skin = skin, prototyper = self.current_prototyper })
    -- player:ListenForEvent("builditem", function(player, data)
    --     print("builditem")
    --     dumptable(data)
    -- end)

    -- -- self.inst:PushEvent("buildstructure", { item = prod, recipe = recipe, skin = skin })
    -- player:ListenForEvent("buildstructure", function(player, data)
    --     print("buildstructure")
    --     dumptable(data)
    -- end)

    player:ListenForEvent("ka_AdopttedCritter", function(player, data)
        if not manager.hasAdoptedCritter then
            manager.hasAdoptedCritter = true
            manager:DoAchieve({category=categoryName, name="critter"}, {"hasAdoptedCritter"})
        end
    end)
end

-- SetupCritterFunctions(critter)
local function SetupCritterFunctions(critter)
    critter:DoTaskInTime(0, function()
        local leader = critter.components.follower.leader
        if leader then
            leader:PushEvent("ka_AdopttedCritter", critter)
        end
    end)
end

-- RegisterXxxxAchievements(inst)
_G[string.format("Register%sAchievements", categoryName)] = function(inst)
    if inst:HasTag("player") then
        local player = inst

        -- Register network variable on both server and client sides.
        for k,v in pairs(variables) do
            player.kaAchievementData[k] = net_shortint(player.GUID, k)
        end

        for k,v in pairs(bool_variables) do
            player.kaAchievementData[k] = net_bool(player.GUID, k)
        end

        -- Server only.
        if not TheNet:GetIsClient() then
            SetupPlayerFunctions(player)
        end
    elseif inst:HasTag("critter") then
        -- Server only.
        if not TheNet:GetIsClient() then
            SetupCritterFunctions(inst)
        end
    end
end

-- RegisterXxxxAchievementEntries(root)
local registerEntriesFuncName = string.format("Register%sAchievementEntries", categoryName)
_G[registerEntriesFuncName] = function(root)
    -- GetNumEquippedWeapons(data)
    -- @return (numDone, maxNum)
    local function GetNumEquippedWeapons(data)
        local numDone = 0
        local maxNum  = 0

        for k,v in pairs(weapons) do
            if data["equipped_" .. k] then
                numDone = numDone + 1
            end
            maxNum = maxNum + 1
        end

        return numDone, maxNum
    end

    local entries =
    {
        -- @Todo: Add "hermitquest"
        -- @Todo: Add "cookbook"
        -- @Todo: Add "catchfish"
        -- @Todo: Add "fastfish"
        {
            name        = "allweapon",
            Record      =
                function(data)
                    local numDone, maxNum = GetNumEquippedWeapons(data)
                    return string.format("%d of %d", numDone, maxNum)
                end,
            RecordLabel = STRINGS.ACCOMPLISHMENTS.ACTIVITY.ALLWEAPON_LABEL,
            Check       =
                function(data)
                    local numDone, maxNum = GetNumEquippedWeapons(data)
                    return numDone == maxNum
                end,
        },
        -- @Todo: Add "pigkingmg"
        {
            name        = "critter",
            Record      = function(data) return data and data.hasAdoptedCritter end,
            Check       = function(data) return data and data.hasAdoptedCritter or false end,
        },
        -- @Todo: Add "beecrown"
        -- @Todo: Add "bonehelm"
        -- @Todo: Add "eyebrella"
        -- @Todo: Add "ruinshat"
        -- @Todo: Add "foodkill"
        -- @Todo: Add "starvation"
        -- @Todo: Add "orangestaff"
        -- @Todo: Add "greenamulet"
        -- @Todo: Add "alchemy"
        -- @Todo: Add "prestihati"
        -- @Todo: Add "smanipulator"
        -- @Todo: Add "pigking"
        -- @Todo: Add "plantflower"
        -- @Todo: Add "pigfollower"
        -- @Todo: Add "bunnyfollower"
        -- @Todo: Add "lobsterfollower"
        -- @Todo: Add "smallbird"
        -- @Todo: Add "archivespower"
        -- @Todo: Add "soothtree"
        -- @Todo: Add "bigtentacle"
        -- @Todo: Add "wormhole"
        -- @Todo: Add "turtle"
        -- @Todo: Add "dbeefalo"
        -- @Todo: Add "pandoraschest"
        -- @Todo: Add "potatocup"
        -- @Todo: Add "eyeturret"
        -- @Todo: Add "onehp"
        -- @Todo: Add "beebox"
        -- @Todo: Add "opalstaff"
        -- @Todo: Add "chester"
        -- @Todo: Add "hutch"
        -- @Todo: Add "doemote"
        -- @Todo: Add "slurper"
        -- @Todo: Add "sewitem"
        -- @Todo: Add "glommer"
        -- @Todo: Add "krampus"
        -- @Todo: Add "lunarpotion"
        -- @Todo: Add "purplestaff"
        -- @Todo: Add "roseflower"
        -- @Todo: Add "werepig"
        -- @Todo: Add "tumbleweed"
        -- @Todo: Add "lightning"
        -- @Todo: Add "alltrophy"
    }

    local category = {}
    for k,v in pairs(entries) do
        print(modName, registerEntriesFuncName, k, v)
        category[k] = v
    end

    print(modName, registerEntriesFuncName, categoryName)
    root[categoryName] = category
end
