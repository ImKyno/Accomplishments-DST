require("init/kaachievementconstants")

local modname = "KaAchievement"

-- Class KaAchievementLoader
KaAchievementLoader = Class(function(self)
    self.data = nil
    self.entries = {}

    -- Register all entries into loader
    for i,categoryName in ipairs(KAACHIEVEMENT.CATEGORIES) do
        -- require("achievements/achievements_xxxx")
        require("achievements/achievements_" .. string.lower(categoryName))

        -- _G.RegisterFoodAchievementEntries(self.entries)
        _G["Register" .. FirstToUpper(string.lower(categoryName)) .. "AchievementEntries"](self.entries)
    end
end)

-- KaAchievementLoader:Load()
-- @return TRUE if data is loaded from server.
function KaAchievementLoader:Load(userid)
    self.data = nil

    -- Doesn't need to request from server if requesting data of oneself.
    if (ThePlayer == nil or ThePlayer.userid ~= userid) and TheWorld then
        print("KaAchievementLoader:Load() from server")
        SendModRPCToServer(GetModRPC(modname, "RequestServerData"), userid)
        return true
    else
        -- Load from client save
        print("KaAchievementLoader:Load() from client")
        local filename = modname

        -- Read client persistent data and store in the class.
        TheSim:GetPersistentString(filename, function(load_success, data)
            if load_success and data then
                local status, data = pcall(function() return json.decode(data) end)

                -- Create an empty data if the client data does not exist or is not valid
                if not data or type(data) ~= "table" then
                    data = {}
                end

                self.data = data

                -- print(modname, 'KaAchievementLoader:Load()', 'client data:', json.encode(data))
            else
                print('Failed to load persistent data', filename)
                -- @Todo: test this path
            end
        end)
    end
end

-- KaAchievementLoader:GetData(session_identifier, userid)
-- @param  session_identifier (optional) the identifier of the cluster
-- @return data filtered with session_identifier
function KaAchievementLoader:GetData(session_identifier, userid)
    local loadedFromServer = false

    if self:Load(userid) then
        loadedFromServer = true
    end

    local data = nil

    if not loadedFromServer then
        assert(self.data ~= nil)
        -- dumptable(self.data)
        data = {}

        for k,v in pairs(self.data) do
            if session_identifier == nil or k == session_identifier then
                data[k] = deepcopy(self.data[k])
            end
        end
    end

    return data, loadedFromServer
end
