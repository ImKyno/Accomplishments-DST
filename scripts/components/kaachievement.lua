require "rpc"

--------------------------------------------------------------------------------------------------------------------------------
-- Class KaAchievement
--------------------------------------------------------------------------------------------------------------------------------
local KaAchievement = Class(
    nil,
    function(self, player)
        print("KaAchievement", "_ctor()")
        self.player    = player
        self.variables = {}
    end,
    {}
)

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:OnSave
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:OnSave()
    print("KaAchievement", "OnSave()")
    local data = {}
    for i,v in ipairs(self.variables) do
        print(i, v)
        data[v] = self[v]
    end
    return data
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:OnLoad
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:OnLoad(data)
    print("KaAchievement", "Onload()")
    for i,v in ipairs(self.variables) do
        print(i, v)
        self[v] = data[v]
    end
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:DoAchieve
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:DoAchieve(player, tag, count)
    local announceMessage = string.format("%s: %s%s", player:GetDisplayName(), tag, count and string.format(": %d", count) or "")

    print(announceMessage)
    TheNet:Announce(announceMessage)
    player.components.talker:Say(announceMessage)

    KaUnifiedClientSave(player)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:RegisterVariable(name)
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:RegisterVariable(name)
    print("KaAchievement", "RegisterVariable()", name)

    table.insert(self.variables, name)
    self._[name] = {nil, function(self, value) self.player.kaAchievementData[name]:set(value) end}
end

--------------------------------------------------------------------------------------------------------------------------------
-- OnEat(player)
--------------------------------------------------------------------------------------------------------------------------------
local function OnEat(player)
    print("kaAchievement", "OnEat()")

    local kaAchievement = player.components.kaAchievement

    kaAchievement:RegisterVariable("numEatenFood")

    player:ListenForEvent("oneat", function(player, data)
        print("kaAchievement", "ListenForEvent(): oneat")
        local food = data.food

        --Eat Bacon and Eggs
        if food then
            kaAchievement.numEatenFood = kaAchievement.numEatenFood + 1
            kaAchievement:DoAchieve(player, "numEatenFood", kaAchievement.numEatenFood)
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- OnKilledOther(player)
--------------------------------------------------------------------------------------------------------------------------------
local function OnKilledOther(player)
    print("kaAchievement", "OnKilledOther()")

    local kaAchievement = player.components.kaAchievement

    kaAchievement:RegisterVariable("numKilledMob")

    player:ListenForEvent("killed", function(player, data)
        print("kaAchievement", "ListenForEvent(): killed")
        local victim = data.victim

        if victim then
            local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1
            kaAchievement.numKilledMob = kaAchievement.numKilledMob + stackCount
            kaAchievement:DoAchieve(player, "numKilledMob", kaAchievement.numKilledMob)
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:Init
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:Init(player)
    print("kaAchievement", "Init()")

    OnEat(player)
    OnKilledOther(player)
end

return KaAchievement
