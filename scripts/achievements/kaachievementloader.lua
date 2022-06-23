require("init/kaachievementconstants")

local modname = "KaAchievement"

-- Class KaAchievementLoader
KaAchievementLoader = Class(function(self)
    self.data = nil
    self.entries = {}

    -- Register all entries into loader
    for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
        -- require("achievements/achievements_xxxx")
        require("achievements/achievements_" .. string.lower(categoryName))

        -- _G.RegisterFoodAchievementEntries(self.entries)
        _G["Register" .. FirstToUpper(string.lower(categoryName)) .. "AchievementEntries"](self.entries)
    end
end)

-- KaAchievementLoader:Load()
function KaAchievementLoader:Load()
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

-- KaAchievementLoader:GetData(...)
-- @param  session_identifier (optional) the identifier of the cluster
-- @return data filtered with session_identifier
function KaAchievementLoader:GetData(session_identifier)
    -- Load again if self.data is not valid
    if self.data == nil or TUNING.KAACHIEVEMENT.ALWAYS_RELOAD_DATA then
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
