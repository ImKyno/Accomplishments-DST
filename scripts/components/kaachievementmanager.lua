require("init/rpc")
require("achievements/kaachievementloader")

local modName = "KaAchievement"
local KaAchievementLoader = KaAchievementLoader()

-- Class KaAchievementManager
local KaAchievementManager = Class(
    nil,
    function(self, player)
        print(modName, "_ctor()")
        self.player    = player
        self.variables = {}

        for category_name,category_entries in pairs(KaAchievementLoader.entries) do
            for _,v in ipairs(category_entries) do
                if v.name then
                    local completedVarName = self:GetCompletedVarName(category_name, v.name)
                    table.insert(self.variables, completedVarName)
                    print(completedVarName)
                end
            end
        end
    end,
    {}
)

-- KaAchievementManager:GetCompletedVarName()
function KaAchievementManager:GetCompletedVarName(category_name, achievement_name)
    return string.format("completed_%s_%s", category_name, achievement_name)
end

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
function KaAchievementManager:DoAchieve(targetAchievementData, varNameList)
    for _,varName in pairs(varNameList) do
        local varVal = self[varName]
        local announceMessage = string.format("%s: %s", varName, tostring(varVal))

        print(announceMessage)
        TheNet:Announce(announceMessage)
        -- self.player:DoTaskInTime(0, function()
        --     self.player.components.talker:Say(announceMessage)
        -- end)
    end

    print("DoAchieve()", targetAchievementData.category, targetAchievementData.name)
    for _,v in ipairs(KaAchievementLoader.entries[targetAchievementData.category] or {}) do
        if v.name == targetAchievementData.name then
            local completedVarName = self:GetCompletedVarName(targetAchievementData.category, v.name)

            -- If haven't passed ever, check if pass this time.
            if not self[completedVarName] then
                local pass = v.Check(self)

                print(pass, self[completedVarName])

                if pass then
                    SendModRPCToClient(GetClientModRPC(modName, "ClientPopUp"), self.player.userid, targetAchievementData.category, v.name)
                    self[completedVarName] = true
                end
            end

            -- No need to search. Break the loop.
            break
        end
    end

    KaUnifiedClientSave(self.player)
end

-- KaAchievementManager:DebugSet(...)
-- ThePlayer.components.kaAchievementManager:DebugSet("numKilledPig", 99)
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
