require("init/kaachievementconstants")

local modname = "KaAchievement"
local saving = false

-- AddClientModRPCHandler(modname, "Say", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modname, "Say"), _player.userid, _player, _player.name)
AddClientModRPCHandler(modname, "Say", function(player, name)
    print('Say::', player, name)
    if player and name then
        player.components.talker:Say(name.." Saved!!")
    end
end)

-- KaSaveInClient()
local function KaSaveInClient(save_now)
    if ThePlayer == nil then
        print("KaSaveInClient()", "ThePlayer == nil. Skipped saving.")
        return
    end

    -- @Todo: Check if we can just delay the save, and only save when there is no new save call in 3 seconds.

    -- Found another saving task. Skip this one.
    if saving then return end
    saving = true

    local function _KaSaveInClient()
        saving = false

        SendModRPCToServer(GetModRPC(modname, "RequestServerData"), ThePlayer.userid)

        local data = {}
        local giveup_time  = 5
        local retry_period = 0.1
        ThePlayer.ka_load_task = ThePlayer:DoPeriodicTask(retry_period, function()
            -- Poll KaAchievementLoader.data
            ThePlayer.ka_load_task_counter = (ThePlayer.ka_load_task_counter or 0) + 1
            if KaAchievementLoader.data ~= nil then
                TheSim:SetPersistentString(modname, json.encode(KaAchievementLoader.data), false)
                ThePlayer.ka_load_task:Cancel()
                ThePlayer.ka_load_task = nil
            elseif ThePlayer.ka_load_task_counter > (giveup_time / retry_period) then
                -- assert(false and "Cannot save client data. Failed to request from server.")
                print("[Error] KaAchievementLoader: Cannot save client data. Failed to request from server.")
            end
        end)
    end

    local delay = TUNING.KAACHIEVEMENT.RPC.SAVE_DELAY
    if save_now or delay == 0 then
        _KaSaveInClient()
    else
        ThePlayer:DoTaskInTime(delay, _KaSaveInClient)
    end
end

-- AddClientModRPCHandler(modname, "SaveInClient", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modname, "SaveInClient"), _player.userid, save_now)
AddClientModRPCHandler(modname, "SaveInClient", function(save_now)
    KaSaveInClient(save_now)
end)

-- KaCallClientSave(player)
--
-- Unified function for both server/client to save client data.
-- The function will detect wheather it's server or client and do the corresponding works.
--
-- @param player (optional) the specific client to send RPC to.
function KaUnifiedClientSave(player, save_now)
    if TheNet:GetIsClient() then
        KaSaveInClient(save_now)
    else
        for i, _player in ipairs(AllPlayers) do
            if player == nil or player.userid == _player.userid then
                SendModRPCToClient(GetClientModRPC(modname, "Say"), _player.userid, _player, _player.name)
                SendModRPCToClient(GetClientModRPC(modname, "SaveInClient"), _player.userid)
            end
        end
    end
end

-- AddClientModRPCHandler(modname, "ClientPopUp", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modname, "ClientPopUp"), _player.userid, category, name)
AddClientModRPCHandler(modname, "ClientPopUp", function(category, name)
    local data =
    {
        category = category,
        name     = name,
    }

    -- Always create a new pop-up for each event.
    local KaAchievementsNotifPopUp = require("widgets/kaachievementsnotifpopup")
    local popup = KaAchievementsNotifPopUp(ThePlayer)
    local shouldKill = true
    popup:FadeIn(data, TUNING.KAACHIEVEMENT.RPC.POPUP_FADE_DELAY, shouldKill)
end)

-- AddModRPCHandler(modname, "RequestServerData", ...
-- Client side call: SendModRPCToServer(GetModRPC(modname, "RequestServerData"), requested_id)
-- @Todo: Change to AddShardModRPCHandler(), SendModRPCToShard(), GetShardModRPC().
AddModRPCHandler(modname, "RequestServerData", function(requester_player, requested_id)
    print("RPC: RequestServerData()", "requester_player", requester_player)
    print("RPC: RequestServerData()", "requested_id", requested_id)
    SendModRPCToShard(GetShardModRPC(modname, "RequestServerDataBroadcast"), nil, requester_player.userid, requested_id)
end)

-- AddShardModRPCHandler(modname, "RequestServerDataBroadcast", ...
-- Broadcast server call: SendModRPCToShard(GetShardModRPC(modname, "RequestServerDataBroadcast"), sender_list, requester_id, requested_id)
-- @Todo: Change to AddShardModRPCHandler(), SendModRPCToShard(), GetShardModRPC().
AddShardModRPCHandler(modname, "RequestServerDataBroadcast", function(sender, requester_id, requested_id)
    print("RPC: RequestServerDataBroadcast()", "sender", sender)
    print("RPC: RequestServerDataBroadcast()", "requester_id", requester_id)
    print("RPC: RequestServerDataBroadcast()", "requested_id", requested_id)

    local player  = UserToPlayer(requested_id)
    local dataToSend = {}

    if player then
        local manager = player.components.kaAchievementManager

        dataToSend =
        {
            servername   = TheNet:GetServerName(),
            serverdesc   = tostring(TheNet:GetServerDescription()),
            userid       = player.userid,
            name         = player.name,
            prefab       = player.prefab,
            data         = {},
            last_updated = os.time(),
        }

        -- Save the player's KaAchievementManager data
        for i,v in ipairs(manager.variables) do
            dataToSend.data[v] = manager[v]
        end

        -- Save the player icon related data
        for _,client in ipairs(TheNet:GetClientTable() or {}) do
            if player.userid == client.userid and ((client.performance == nil) or TheNet:GetServerIsClientHosted()) then
                dataToSend.client =
                {
                    prefab      = client.prefab,
                    userflags   = client.userflags,
                    base_skin   = client.base_skin,
                    name        = client.name,
                    colour      = client.colour
                }
                break
            end
        end

        local masterSessionId = TheWorld.net.components.shardstate:GetMasterSessionId()
        dataToSend = {[masterSessionId] = dataToSend}

        -- dumptable(dataToSend, 1, 1)

        SendModRPCToClient(GetClientModRPC(modname, "RespondServerData"), requester_id, json.encode(dataToSend))
    else
        print(string.format("Player (%s) is not valid. Maybe the player hasn't joined the server (Master/Caves) you're in.", tostring(requested_id)))
    end
end)

-- AddClientModRPCHandler(modname, "RespondServerData", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modname, "RespondServerData"), _player.userid, data_str)
AddClientModRPCHandler(modname, "RespondServerData", function(data_str)
    -- print("RPC: RespondServerData()", "data_str", string.sub(data_str, 0, 100))
    KaAchievementLoader.data = json.decode(data_str)
    -- dumptable(KaAchievementLoader.data, 1, 1)
end)
