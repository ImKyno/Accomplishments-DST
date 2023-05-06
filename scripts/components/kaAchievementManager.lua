require("kaachievement_utils/rpc")

local modName = "KaAchievement"

-- Class kaachievementmanager
local kaachievementmanager = Class(
    nil,
    function(self, player)
        self.player    = player
        self.variables = {}
        self.initVals  = {}
        self.isDirty   = false

        for category_name,category_entries in pairs(GetKaAchievementLoader().entries) do
            for _,v in ipairs(category_entries) do
                if v.name then
                    local completedVarName = GetCompletedVarName(category_name, v.name)
                    table.insert(self.variables, completedVarName)
                    -- print(completedVarName)
                end
            end
        end
    end,
    {}
)

-- kaachievementmanager:OnSave()
function kaachievementmanager:OnSave()
    -- print(modName, "OnSave()")
    local data = {}
    for i,v in ipairs(self.variables) do
        -- print(i, v, self[v])
        data[v] = self[v]
    end
    return data
end

-- kaachievementmanager:OnLoad(...)
function kaachievementmanager:OnLoad(data)
    -- print(modName, "Onload()")
    for i,v in ipairs(self.variables) do
        -- print(i, v, data[v])
        if data[v] then
            self[v] = data[v]
        end
    end
end

-- kaachievementmanager:Merge(...)
function kaachievementmanager:Merge(data)
    print(modName, "Merge()")

    local function IsCompletedVar(t)
        local s = "completed_"
        return tostring(t):sub(1,#s) == s
    end

    for i,v in ipairs(self.variables) do
        print(i, v, data[v])
        if data[v] then
            if self[v] == nil then
                -- If self is nil, just accept the data.
                print("merge nil:", v, self[v], data[v])
                self[v] = data[v]
            elseif IsCompletedVar(v)  then
                -- For completed_* variables, we use the one with the oldest completion time in record.
                if type(data[v].irl) == "number" and type(self[v].irl) == "number" and data[v].irl < self[v].irl then
                    print("merge completed_*:", v, self[v].irl, data[v].irl)
                    self[v] = data[v]
                end
            elseif type(self[v]) == "number" and type(data[v]) == "number" then
                -- For number type variables
                print("merge number:", v, self[v], data[v])
                if v == "timeFastFished" then
                    -- For "timeFastFished", we accept the smaller value
                    if data[v] < self[v] then
                        self[v] = data[v]
                    end
                else
                    -- Accept the larger counter
                    if data[v] > self[v] then
                        self[v] = data[v]
                    end
                end
            elseif type(self[v]) == "boolean" and type(data[v]) == "boolean" then
                -- For boolean type variables
                print("merge boolean:", v, self[v], data[v])
                self[v] = self[v] or data[v]
            else
                -- Discard
                print("Discard:")
                dumptable(self[v])
                dumptable(data[v])
            end
        end
    end
end

-- kaachievementmanager:Reset()
function kaachievementmanager:Reset()
    -- print(modName, "Reset()")
    for i,v in ipairs(self.variables) do
        if self.initVals[v] ~= nil then
            -- print(i, v, string.format("%s is reset to %s", tostring(v), tostring(self.initVals[v])))
            self[v] = self.initVals[v]
        else
            -- print(i, v, string.format("%s does not have initial value. Set to nil.", tostring(v)))
            self[v] = nil
        end
    end
end

-- function GetAchievedTime()
local function GetAchievedTime()
    local data =
    {
        cycles = TheWorld.state.cycles, -- integer
        seg    = TheWorld.state.time,   -- value range in [0, 1)
        irl    = os.time(),
    }
    return data
end

-- kaachievementmanager:DoAchieve(...)
function kaachievementmanager:DoAchieve(trophyData, varNameList)
    for _,varName in pairs(varNameList or {}) do
        local varVal = self[varName]
        local announceMessage = string.format("%s: %s: %s", tostring(self.player and self.player.name), tostring(varName), tostring(varVal))

        print(modName, tostring(self.player), tostring(self.player and self.player.name), announceMessage)
        -- TheNet:Announce(announceMessage)
    end

    trophyData = trophyData or {}
    print(modName, "DoAchieve()", trophyData.category, trophyData.name)

    for kk,vv in pairs(GetKaAchievementLoader().entries) do
        if trophyData.category == nil or trophyData.category == kk or kk == "Mastery" then
            for _,v in ipairs(vv) do
                if trophyData.name == nil or v.name == trophyData.name or kk == "Mastery" then
                    local completedVarName = GetCompletedVarName(kk, v.name)

                    local pass = v.Check(self)

                    -- Only log when changed.
                    if kk ~= "Mastery" or ((not self[completedVarName]) ~= (not pass)) then
                        print(modName, "Check " .. tostring(v.name) .. " (before, after):", tabletodictstring(self[completedVarName]), pass)
                    end

                    -- If haven't passed ever, check if pass this time.
                    if pass then
                        if not self[completedVarName] then
                            print(modName, string.format("Passed. Set %s to true", completedVarName))
                            SendModRPCToClient(GetClientModRPC(modName, "ClientPopUp"), self.player.userid, kk, v.name)
                            self[completedVarName] = GetAchievedTime()
                            KaBroadcastAnnounceTrophy(self.player.userid, kk, v.name)
                            self.isDirty = true
                        end
                    else
                        if self[completedVarName] ~= nil then
                            print(modName, string.format("Reset %s to nil", completedVarName))
                            self[completedVarName] = nil
                            self.isDirty = true
                        end
                    end

                    if trophyData.name ~= nil and kk ~= "Mastery" then
                        -- No need to search. Break the loop.
                        break
                    end
                end
            end
        end
    end

    print(modName, "self.isDirty", self.isDirty)

    if self.isDirty == true then
        local save_now = false
        KaUnifiedClientSave(self.player, save_now)
    end

    self.isDirty = false
end

-- kaachievementmanager:GetInitVal(...)
-- ThePlayer.components.kaachievementmanager:GetInitVal("numKilledPig")
function kaachievementmanager:GetInitVal(name)
    return self.initVals[name]
end

-- kaachievementmanager:DebugReset(...)
-- ThePlayer.components.kaachievementmanager:DebugReset("numKilledPig")
function kaachievementmanager:DebugReset(name)
    self:DebugSet(name, self:GetInitVal(name))
end

-- kaachievementmanager:DebugSet(...)
-- ThePlayer.components.kaachievementmanager:DebugSet("numKilledPig", 99)
function kaachievementmanager:DebugSet(name, value)
    if self[name] ~= nil then
        self[name] = value
        print(modName, string.format("\"%s\" is set to %s.", name, tostring(value)))
    else
        print(modName, string.format("\"%s\" is not a valid variable name.", name))
    end
end

-- kaachievementmanager:RegisterVariable(...)
function kaachievementmanager:RegisterVariable(name, initVal)
    print(modName, "RegisterVariable()", name)

    table.insert(self.variables, name)
    self._[name] =
    {
        initVal,
        function(self, value)
            if self.player.kaAchievementData[name]:value() ~= value then
                self.isDirty = true
                self.player.kaAchievementData[name]:set(value)
            end
        end
    }

    -- Store the initialization mod
    self.initVals[name] = initVal
end

return kaachievementmanager
