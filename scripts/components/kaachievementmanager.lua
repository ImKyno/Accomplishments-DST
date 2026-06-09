require("kaachievement_utils/rpc")

local modName = "KaAchievement"

-- Class KaAchievementManager
local KaAchievementManager = Class(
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
                    --@PRINT: print(completedVarName)
                end
            end
        end
    end,
    {}
)

-- KaAchievementManager:OnSave()
function KaAchievementManager:OnSave()
    --@PRINT: print(modName, "OnSave()")
    local data = {}
    for i,v in ipairs(self.variables) do
        --@PRINT: print(i, v, self[v])
        data[v] = self[v]
    end
    return data
end

-- KaAchievementManager:OnLoad(...)
function KaAchievementManager:OnLoad(data)
    --@PRINT: print(modName, "Onload()")
    for i,v in ipairs(self.variables) do
        --@PRINT: print(i, v, data[v])
        if data[v] then
            if self[v] == nil or type(self[v]) == type(data[v]) then
                self[v] = data[v]
            else
                --@PRINT: print(v, "type(self[v])", type(self[v]), "mismatch", "type(data[v])", type(data[v]))
                --@PRINT: print(v, "self[v]:", self[v], "data[v]", data[v])
                if type(self[v]) == "number" and type(data[v]) == "boolean" then
                    self[v] = data[v] and 1 or 0
                    --@PRINT: print(v, "Converted from boolean to number")
                elseif type(self[v]) == "boolean" and type(data[v]) == "number" then
                    self[v] = data[v] ~= 0 and true or false
                    --@PRINT: print(v, "Converted from number to boolean")
                else
                    --@PRINT: print(v, "Cannot resolve type mismatch. Discarded.")
                end
            end
        end
    end
end

-- KaAchievementManager:Merge(...)
function KaAchievementManager:Merge(data)
    --@PRINT: print(modName, "Merge()")

    local function IsCompletedVar(t)
        local s = "completed_"
        return tostring(t):sub(1,#s) == s
    end

    for i,v in ipairs(self.variables) do
        --@PRINT: print(i, v, data[v])
        if data[v] then
            --@PRINT: print(v, "IsCompletedVar(v)", IsCompletedVar(v))
            if self[v] == nil then
                -- If self is nil, just accept the data.
                --@PRINT: print("merge nil:", v, self[v], data[v])
                self[v] = data[v]
            elseif IsCompletedVar(v)  then
                -- For completed_* variables, we use the one with the oldest completion time in record.
                if type(data[v].irl) == "number" and type(self[v].irl) == "number" and data[v].irl < self[v].irl then
                    --@PRINT: print("merge completed_*:", v, self[v].irl, data[v].irl)
                    self[v] = data[v]
                end
            elseif type(self[v]) == "number" and type(data[v]) == "number" then
                -- For number type variables
                --@PRINT: print("merge number:", v, self[v], data[v])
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
                --@PRINT: print("merge boolean:", v, self[v], data[v])
                self[v] = self[v] or data[v]
            else
                -- Discard
                --@PRINT: print("Discard:")
                dumptable(self[v])
                dumptable(data[v])
            end
        end
    end
end

-- KaAchievementManager:Reset()
function KaAchievementManager:Reset()
    --@PRINT: print(modName, "Reset()")
    for i,v in ipairs(self.variables) do
        if self.initVals[v] ~= nil then
            --@PRINT: print(i, v, string.format("%s is reset to %s", tostring(v), tostring(self.initVals[v])))
            self[v] = self.initVals[v]
        else
            --@PRINT: print(i, v, string.format("%s does not have initial value. Set to nil.", tostring(v)))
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

-- KaAchievementManager:DoAchieve(...)
function KaAchievementManager:DoAchieve(trophyData, varNameList)
    for _,varName in pairs(varNameList or {}) do
        local varVal = self[varName]
        local announceMessage = string.format("%s: %s: %s", tostring(self.player and self.player.name), tostring(varName), tostring(varVal))

        --@PRINT: print(modName, tostring(self.player), tostring(self.player and self.player.name), announceMessage)
        -- TheNet:Announce(announceMessage)
    end

    trophyData = trophyData or {}
    --@PRINT: print(modName, "DoAchieve()", trophyData.category, trophyData.name)

    for kk,vv in pairs(GetKaAchievementLoader().entries) do
        if trophyData.category == nil or trophyData.category == kk or kk == "Mastery" then
            for _,v in ipairs(vv) do
                if trophyData.name == nil or v.name == trophyData.name or kk == "Mastery" then
                    local completedVarName = GetCompletedVarName(kk, v.name)

                    local pass = v.Check(self)

                    -- Only log when changed.
                    if kk ~= "Mastery" or ((not self[completedVarName]) ~= (not pass)) then
                        --@PRINT: print(modName, "Check " .. tostring(v.name) .. " (before, after):", tabletodictstring(self[completedVarName]), pass)
                    end

                    -- If haven't passed ever, check if pass this time.
                    if pass then
                        if not self[completedVarName] then
                            --@PRINT: print(modName, string.format("Passed. Set %s to true", completedVarName))
                            SendModRPCToClient(GetClientModRPC(modName, "ClientPopUp"), self.player.userid, kk, v.name)
                            self[completedVarName] = GetAchievedTime()
                            KaBroadcastAnnounceTrophy(self.player.userid, kk, v.name)
                        end
                    else
                        if self[completedVarName] ~= nil then
                            --@PRINT: print(modName, string.format("Reset %s to nil", completedVarName))
                            self[completedVarName] = nil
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

    -- Adai: We don't save here. We save the data in client only when world saves or player leaves.
end

-- KaAchievementManager:GetInitVal(...)
-- ThePlayer.components.KaAchievementManager:GetInitVal("numKilledPig")
function KaAchievementManager:GetInitVal(name)
    return self.initVals[name]
end

-- KaAchievementManager:DebugReset(...)
-- ThePlayer.components.KaAchievementManager:DebugReset("numKilledPig")
function KaAchievementManager:DebugReset(name)
    self:DebugSet(name, self:GetInitVal(name))
end

-- KaAchievementManager:DebugSet(...)
-- ThePlayer.components.KaAchievementManager:DebugSet("numKilledPig", 99)
function KaAchievementManager:DebugSet(name, value)
    if self[name] ~= nil then
        self[name] = value
        --@PRINT: print(modName, string.format("\"%s\" is set to %s.", name, tostring(value)))
    else
        --@PRINT: print(modName, string.format("\"%s\" is not a valid variable name.", name))
    end
end

-- KaAchievementManager:RegisterVariable(...)
function KaAchievementManager:RegisterVariable(name, initVal)
    --@PRINT: print(modName, "RegisterVariable()", name)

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

return KaAchievementManager
