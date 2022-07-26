require("kaachievement_utils/utils")

local modname = "KaAchievement"
local saving = false
local KaAchievementLoader = _G.TheKaAchievementLoader

_G.KA_DEBUG_RPC = true

local function DebugRpcPrint(...)
    if _G.KA_DEBUG_RPC then
        print(...)
    end
end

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

        -- Before we save in client. We need to load
        local clientData = KaAchievementLoader:LoadFromClient() or {}
        local masterSessionId = TheWorld.net.components.shardstate:GetMasterSessionId()
        if clientData[masterSessionId] and clientData[masterSessionId].mark_deleted == true then
            SendModRPCToServer(GetModRPC(modname, "ResetServerData"), ThePlayer.userid)
        end

        SendModRPCToServer(GetModRPC(modname, "RequestServerData"), ThePlayer.userid)

        local data = {}
        local giveup_time  = 5
        local retry_period = 0.1
        ThePlayer.ka_load_task = ThePlayer:DoPeriodicTask(retry_period, function()
            -- Poll KaAchievementLoader.data
            ThePlayer.ka_load_task_counter = (ThePlayer.ka_load_task_counter or 0) + 1
            if KaAchievementLoader.data ~= nil then
                local dataFromServer = KaAchievementLoader.data
                local dataFromClient = clientData

                -- Merge with the old client save before we store them back
                for k,v in pairs(dataFromServer or {}) do
                    dataFromClient[k] = v
                end

                local compress = false
                TheSim:SetPersistentString(modname, json.encode(dataFromClient), compress)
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
        print("KaSaveInClient()", "Save now.")
        _KaSaveInClient()
    else
        print("KaSaveInClient()", "Save in 3 seconds.")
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
                SendModRPCToClient(GetClientModRPC(modname, "SaveInClient"), _player.userid, save_now)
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

    if TheFrontEnd.kaAchievementsNotifPopUp == nil then
        local KaAchievementsNotifPopUp = require("widgets/kaachievementsnotifpopup")
        local popup = KaAchievementsNotifPopUp(ThePlayer)
        TheFrontEnd.kaAchievementsNotifPopUp = popup
    end

    TheFrontEnd.kaAchievementsNotifPopUp:PushBack(data)
end)

local function GetDataToSend(player)
    assert(player ~= nil)

    local manager = player.components.kaAchievementManager

    local dataToSend =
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

    return dataToSend
end

-- AddModRPCHandler(modname, "ResetServerData", ...)
-- Client side call: SendModRPCToServer(GetModRPC(modname, "ResetServerData"), requested_id)
AddModRPCHandler(modname, "ResetServerData", function(requester_player, requested_id)
    DebugRpcPrint("RPC: ResetServerData()", "requester_player", requester_player)
    DebugRpcPrint("RPC: ResetServerData()", "requested_id", requested_id)

    assert(requester_player.userid == requested_id)

    requester_player.components.kaAchievementManager:Reset()
    DebugRpcPrint("RPC: ResetServerData()", string.format("Player (%s) is reset.", tostring(requested_id)))
end)

-- AddModRPCHandler(modname, "RequestServerData", ...)
-- Client side call: SendModRPCToServer(GetModRPC(modname, "RequestServerData"), requested_id)
AddModRPCHandler(modname, "RequestServerData", function(requester_player, requested_id)
    DebugRpcPrint("RPC: RequestServerData()", "requester_player", requester_player)
    DebugRpcPrint("RPC: RequestServerData()", "requested_id", requested_id)

    local player = UserToPlayer(requested_id)
    if player then
        DebugRpcPrint("RPC: RequestServerData()", string.format("Player (%s) is found. Return directly.", tostring(requested_id)))
        local dataToSend = GetDataToSend(player)
        SendModRPCToClient(GetClientModRPC(modname, "RespondServerData"), requester_player.userid, json.encode(dataToSend))
    else
        DebugRpcPrint("RPC: RequestServerData()", string.format("Player (%s) is not found. Broadcast the request to all shards.", tostring(requested_id)))
        SendModRPCToShard(GetShardModRPC(modname, "RequestServerDataBroadcast"), nil, requester_player.userid, requested_id)
    end
end)

-- AddShardModRPCHandler(modname, "RequestServerDataBroadcast", ...)
-- Broadcast server call: SendModRPCToShard(GetShardModRPC(modname, "RequestServerDataBroadcast"), sender_list, requester_id, requested_id)
AddShardModRPCHandler(modname, "RequestServerDataBroadcast", function(sender, requester_id, requested_id)
    DebugRpcPrint("RPC: RequestServerDataBroadcast()", "sender", sender)
    DebugRpcPrint("RPC: RequestServerDataBroadcast()", "requester_id", requester_id)
    DebugRpcPrint("RPC: RequestServerDataBroadcast()", "requested_id", requested_id)

    local player  = UserToPlayer(requested_id)

    if player then
        DebugRpcPrint("RPC: RequestServerDataBroadcast()", string.format("Player (%s) is found in shard (%s). Respond to the requester shard (%s).", tostring(requested_id), tostring(TheShard:GetShardId()), tostring(sender)))
        local dataToSend = GetDataToSend(player)
        SendModRPCToShard(GetShardModRPC(modname, "RespondServerDataBroadcast"), sender, requester_id, json.encode(dataToSend))
    else
        DebugRpcPrint("RPC: RequestServerDataBroadcast()", string.format("Player (%s) is not found in shard (%s). Drop in this shard.", tostring(requested_id), tostring(TheShard:GetShardId())))
    end
end)

-- AddShardModRPCHandler(modname, "RespondServerDataBroadcast", ...)
-- Responder server call: SendModRPCToShard(GetShardModRPC(modname, "RespondServerDataBroadcast"), sender, requester_id, data_str)
-- @Note: Specifying "sender" because we only need to respond to the sender shard where the requester is in. There is no need to broadcast to all.
AddShardModRPCHandler(modname, "RespondServerDataBroadcast", function(sender, requester_id, data_str)
    DebugRpcPrint("RPC: RespondServerDataBroadcast()", "sender", sender)
    DebugRpcPrint("RPC: RespondServerDataBroadcast()", "requester_id", requester_id)
    SendModRPCToClient(GetClientModRPC(modname, "RespondServerData"), requester_id, data_str)
end)

-- AddClientModRPCHandler(modname, "RespondServerData", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modname, "RespondServerData"), _player.userid, data_str)
AddClientModRPCHandler(modname, "RespondServerData", function(data_str)
    DebugRpcPrint("RPC: RespondServerData()", "data_str")
    -- DebugRpcPrint("RPC: RespondServerData()", "data_str", string.sub(data_str, 0, 100))
    KaAchievementLoader.data = json.decode(data_str)
    -- dumptable(KaAchievementLoader.data, 1, 1)
end)


--[[
Senario: Player A client asks for the stats of Player B who is in the other shard:

1. Player A client -> Shard #0: RequestServerData()
2. Shard #0 checks Player B is not available, broadcast the request.
3. Shard #0 -> All Shards: RequestServerDataBroadcast()
4. Shard #X drops the request since the player is not available.
5. Shard #1 generates packet.
6. Shard #1 -> Shard #0: RespondServerDataBroadcast()
7. Shard #0 -> Player A client: RespondServerData()

                          Player A
                             | ^
        RequestServerData()  | | RespondServerData()
                             | |
                             v |        RequestServerDataBroadcast()
                         Shard #0  ----------------------------------->  Shard #X (Drop it since the player is not available.)
                             | ^
                             | |
RequestServerDataBroadcast() | |  RespondServerDataBroadcast()
                             | |
                             v |
                         Shard #1 (where Player B is)

--]]