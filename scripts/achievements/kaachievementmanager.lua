local modname = "KaAchievement"

--------------------------------------------------------------------------------------------------------------------------------
-- Class KaAchievementManager
--------------------------------------------------------------------------------------------------------------------------------
KaAchievementManager = Class(function(self)
    self.data = nil
    self.entries = {}
end)

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementManager:Load()
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementManager:Load()
    local filename = modname
    self.data = nil

    -- Read client persistent data and store in the class.
    TheSim:GetPersistentString(filename, function(load_success, data)
        if load_success and data then
            local status, data = pcall(function() return json.decode(data) end)

            -- Create an empty data if the client data does not exist or is not valid
            if not data or type(data) ~= "table" then
                data = {}
            end

            self.data = data

            print(modname, 'client data:', json.encode(data))
        else
            print('Failed to load persistent data', filename)
            -- @Todo: test this path
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementManager:GetData(...)
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementManager:GetData(session_identifier)
    -- Load again if self.data is not valid
    if self.data == nil then
        self:Load()
    end

    local data = nil

    if session_identifier then
        data = {}
        for k,v in pairs(self.data) do
            if k == session_identifier then
                data[k] = deepcopy(self.data[k])
            end
        end
    else
        data = deepcopy(self.data)
    end

    return data
end
