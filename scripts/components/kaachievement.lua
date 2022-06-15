require "rpc"

--------------------------------------------------------------------------------------------------------------------------------
-- Class KaAchievement
--------------------------------------------------------------------------------------------------------------------------------
local KaAchievement = Class(
    nil,
    function(self, inst) self.inst = inst end,
    {}
)

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:OnSave
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:OnSave()
    local data = {
        numEatenFood = self.numEatenFood,
        numKilledMob = self.numKilledMob,
    }
    return data
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:OnLoad
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:OnLoad(data)
    self.numEatenFood = data.numEatenFood or 0
    self.numKilledMob = data.numKilledMob or 0
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:DoAchieve
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:DoAchieve(inst, tag, count)
    local announceMessage = string.format("%s: %s%s", inst:GetDisplayName(), tag, count and string.format(": %d", count) or "")

    print(announceMessage)
    TheNet:Announce(announceMessage)
    inst.components.talker:Say(announceMessage)

    KaUnifiedClientSave(inst)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:OnEat
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:OnEat(inst)
    inst:ListenForEvent("oneat", function(inst, data)
        local food = data.food

        --Eat Bacon and Eggs
        if food then
            self.numEatenFood = self.numEatenFood + 1
            self:DoAchieve(inst, "numEatenFood", self.numEatenFood)
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:OnKilledOther
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:OnKilledOther(inst)
    inst:ListenForEvent("killed", function(inst, data)
        local victim = data.victim

        if victim then
            local stackCount = victim.components.stackable and victim.components.stackable:StackSize() or 1
            self.numKilledMob = self.numKilledMob + stackCount
            self:DoAchieve(inst, "numKilledMob", self.numKilledMob)
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:Register
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:Register()
    assert(self._ ~= nil)
    self._["numEatenFood"] = {nil, function(self, value) self.inst.kaAchievementData["numEatenFood"]:set(value) end}
    self._["numKilledMob"] = {nil, function(self, value) self.inst.kaAchievementData["numKilledMob"]:set(value) end}
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievement:Init
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievement:Init(inst)
    self:Register()

    inst:DoTaskInTime(.1, function()
        self:OnEat(inst)
        self:OnKilledOther(inst)
    end)
end

return KaAchievement
