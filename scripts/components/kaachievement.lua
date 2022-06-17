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
function KaAchievement:RegisterVariable(name, initVal)
    print("KaAchievement", "RegisterVariable()", name)

    table.insert(self.variables, name)
    self._[name] = {initVal, function(self, value) self.player.kaAchievementData[name]:set(value) end}
end

return KaAchievement
