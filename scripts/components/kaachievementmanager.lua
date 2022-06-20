require("init/rpc")

local modName = "KaAchievement"

-- Class KaAchievementManager
local KaAchievementManager = Class(
    nil,
    function(self, player)
        print(modName, "_ctor()")
        self.player    = player
        self.variables = {}
    end,
    {}
)

-- KaAchievementManager:OnSave()
function KaAchievementManager:OnSave()
    print(modName, "OnSave()")
    local data = {}
    for i,v in ipairs(self.variables) do
        print(i, v, self[v])
        data[v] = self[v]
    end
    return data
end

-- KaAchievementManager:OnLoad(...)
function KaAchievementManager:OnLoad(data)
    print(modName, "Onload()")
    for i,v in ipairs(self.variables) do
        print(i, v, data[v])
        if data[v] then
            self[v] = data[v]
        end
    end
end

-- KaAchievementManager:DoAchieve(...)
function KaAchievementManager:DoAchieve(player, tag, count)
    local announceMessage = string.format("%s: %s%s", player:GetDisplayName(), tag, count and string.format(": %d", count) or "")

    print(announceMessage)
    TheNet:Announce(announceMessage)
    player:DoTaskInTime(0, function()
        player.components.talker:Say(announceMessage)
    end)

    KaUnifiedClientSave(player)
end

-- KaAchievementManager:DebugSet(...)
function KaAchievementManager:DebugSet(name, value)
    if self[name] ~= nil then
        self[name] = value
        print("KaAchievementManager", string.format("\"%s\" is set to %s.", name, tostring(value)))
    else
        print("KaAchievementManager", string.format("\"%s\" is not a valid variable name.", name))
    end
end

-- KaAchievementManager:RegisterVariable(...)
function KaAchievementManager:RegisterVariable(name, initVal)
    print(modName, "RegisterVariable()", name)

    table.insert(self.variables, name)
    self._[name] = {initVal, function(self, value) self.player.kaAchievementData[name]:set(value) end}
end

return KaAchievementManager
