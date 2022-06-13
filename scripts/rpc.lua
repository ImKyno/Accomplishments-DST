local modname = "KaAchievement"

local saving = false

--------------------------------------------------------------------------------------------------------------------------------
-- AddClientModRPCHandler(modname, "Say", ...)
--------------------------------------------------------------------------------------------------------------------------------
AddClientModRPCHandler(modname, "Say", function(player, name)
    print('Say::', player, name)
    if player and name then
        player.components.talker:Say(name.." Saved!!")
    end
end)

--------------------------------------------------------------------------------------------------------------------------------
-- KaSaveInClient()
--------------------------------------------------------------------------------------------------------------------------------
local function KaSaveInClient()
    -- @Todo: Check if we can just delay the save, and only save when there is no new save call in 3 seconds.

    -- Found another saving task. Skip this one.
    if saving then return end
    saving = true

    ThePlayer:DoTaskInTime(3, function()
        saving = false

        -- Read-Modify-Write: Load the current client data and update
        TheSim:GetPersistentString(modname, function(load_success, data)
            if load_success and data then
                local status, data = pcall(function() return json.decode(data) end)

                -- Create an empty data if the client data does not exist or is not valid
                if not data or type(data) ~= "table" then
                    data = {}
                end

                -- The client data-to-store
                -- @Todo: Save the accomplished date
                local userData =
                {
                    servername   = TheNet:GetServerName(),
                    serverdesc   = tostring(TheNet:GetServerDescription()),
                    userid       = ThePlayer.userid,
                    name         = ThePlayer.name,
                    data         =
                    {
                        numEatenFood = ThePlayer.kaAchievementData["numEatenFood"]:value(),
                        numKilledMob = ThePlayer.kaAchievementData["numKilledMob"]:value(),
                    },
                }

                -- @Todo: TheWorld.meta.session_identifier is per-shard. Need to figure out how to merge Forest/Cave data
                --        for the same server.
                assert(TheWorld.meta.session_identifier ~= nil)
                data[TheWorld.meta.session_identifier] = userData

                TheSim:SetPersistentString(modname, json.encode(data), false)
            end
        end)
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- AddClientModRPCHandler(modname, "SaveInClient", ...)
--------------------------------------------------------------------------------------------------------------------------------
AddClientModRPCHandler(modname, "SaveInClient", function()
    KaSaveInClient()
end)

function TestLoadKaAchievement()
    TheSim:GetPersistentString(modname, function(load_success, data)
        if load_success and data then
            print(data)
        else
            print("TestLoadKaAchievement(): Failed to load data")
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaCallClientSave(player)
--
-- @param:
--      (optional) player: the specific client to send RPC to.
--
-- @brief:
--      Unified function for both server/client to save client data. The function will detect wheather it's server or client and
--      do the corresponding works.
--------------------------------------------------------------------------------------------------------------------------------
function KaUnifiedClientSave(player)
    if TheNet:GetIsClient() then
        KaSaveInClient()
    else
        for i, _player in ipairs(AllPlayers) do
            if player == nil or player.userid == _player.userid then
                SendModRPCToClient(GetClientModRPC(modname, "Say"), _player.userid, _player, _player.name)
                SendModRPCToClient(GetClientModRPC(modname, "SaveInClient"), _player.userid)
            end
        end
    end
end
