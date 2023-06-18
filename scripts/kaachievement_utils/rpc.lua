require("kaachievement_utils/utils")

local modName = "KaAchievement"
local saving = false

_G.KA_DEBUG_RPC = true

local function DebugRpcPrint(...)
    if _G.KA_DEBUG_RPC then
        print(unpack({...}))
    end
end

local function DebugDumpTable(...)
    if _G.KA_DEBUG_RPC then
        local data = ...
        if type(data) ~= "table" then
            data = {data}
        end

        dumptable(data)
    end
end

-- AddClientModRPCHandler(modName, "Say", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modName, "Say"), _player.userid, _player, _player.name)
AddClientModRPCHandler(modName, "Say", function(player, message)
    if _G.KA_DEBUG_RPC then
        print(modName, 'Say::', player, message)
        -- if player and name then
        --     player.components.talker:Say(name.." Saved!!")
        -- end
    end
end)

-- KaSaveInClient()
local function KaSaveInClient(save_now)
    if ThePlayer == nil then
        print(modName, "KaSaveInClient()", "ThePlayer == nil. Skipped saving.")
        return
    end

    -- @Todo: Check if we can just delay the save, and only save when there is no new save call in 3 seconds.

    -- Found another saving task. Skip this one.
    if saving then return end
    saving = true

    local function _KaSaveInClient()
        saving = false

        -- Before we save in client. We need to load
        local clientData = GetKaAchievementLoader():LoadFromClient() or {}
        local masterSessionId = TheWorld.net.components.shardstate:GetMasterSessionId()
        if clientData[masterSessionId] and clientData[masterSessionId].mark_deleted == true then
            SendModRPCToServer(GetModRPC(modName, "ResetServerData"), ThePlayer.userid)
        end

        SendModRPCToServer(GetModRPC(modName, "RequestServerData"), ThePlayer.userid)

        local data = {}
        local retry = 5
        local retry_period = 1

        local task = nil
        task = scheduler:ExecutePeriodic(retry_period, function()
            print(modName, "Wait for server data...")
            -- Poll data from loader
            if GetKaAchievementLoader().data ~= nil then
                local dataFromServer = GetKaAchievementLoader().data
                local dataFromClient = clientData

                -- Merge with the old client save before we store them back
                for k,v in pairs(dataFromServer or {}) do
                    dataFromClient[k] = v
                end

                local compress = true
                TheSim:SetPersistentString(modName, json.encode(dataFromClient), compress)

                if task then
                    task:Cancel()
                    task = nil
                end
            end
        end, retry)
    end

    local delay = TUNING.KAACHIEVEMENT.RPC.SAVE_DELAY
    if save_now or delay == 0 then
        print(modName, "KaSaveInClient()", "Save now.")
        _KaSaveInClient()
    else
        print(modName, "KaSaveInClient()", "Save in " .. tostring(delay) ..  " seconds.")
        ThePlayer:DoTaskInTime(delay, _KaSaveInClient)
    end
end

-- AddClientModRPCHandler(modName, "SaveInClient", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modName, "SaveInClient"), _player.userid, save_now)
AddClientModRPCHandler(modName, "SaveInClient", function(save_now)
    print(modName, "SaveInClient", save_now)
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
                SendModRPCToClient(GetClientModRPC(modName, "Say"), _player.userid, _player, _player.name)
                SendModRPCToClient(GetClientModRPC(modName, "SaveInClient"), _player.userid, save_now)
            end
        end
    end
end

-- AddClientModRPCHandler(modName, "ClientPopUp", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modName, "ClientPopUp"), _player.userid, category, name)
AddClientModRPCHandler(modName, "ClientPopUp", function(category, name)
    local data =
    {
        category = category,
        name     = name,
    }

    local popupWidget = GetKaAchievementPopupWidget(TheFrontEnd and TheFrontEnd:GetActiveScreen())
    if popupWidget then
        popupWidget:PushBack(data)
    else
        print(modName, "ClientPopUp: popupWidget is nil")
        print(debugstack())
    end
end)

local function GetDataToSend(player)
    assert(player ~= nil)

    local manager = player.components.kaachievementmanager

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

    -- Save the player's kaachievementmanager data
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

-- AddModRPCHandler(modName, "ResetServerData", ...)
-- Client side call: SendModRPCToServer(GetModRPC(modName, "ResetServerData"), requested_id)
AddModRPCHandler(modName, "ResetServerData", function(requester_player, requested_id)
    DebugRpcPrint("RPC: ResetServerData()", "requester_player", requester_player)
    DebugRpcPrint("RPC: ResetServerData()", "requested_id", requested_id)

    assert(requester_player.userid == requested_id)

    requester_player.components.kaachievementmanager:Reset()
    DebugRpcPrint("RPC: ResetServerData()", string.format("Player (%s) is reset.", tostring(requested_id)))
end)

-- AddModRPCHandler(modName, "RequestServerData", ...)
-- Client side call: SendModRPCToServer(GetModRPC(modName, "RequestServerData"), requested_id)
AddModRPCHandler(modName, "RequestServerData", function(requester_player, requested_id)
    DebugRpcPrint("RPC: RequestServerData()", "requester_player", requester_player)
    DebugRpcPrint("RPC: RequestServerData()", "requested_id", requested_id)

    local player = UserToPlayer(requested_id)
    if player then
        DebugRpcPrint("RPC: RequestServerData()", string.format("Player (%s) is found. Return directly.", tostring(requested_id)))
        local dataToSend = GetDataToSend(player)
        SendModRPCToClient(GetClientModRPC(modName, "RespondServerData"), requester_player.userid, json.encode(dataToSend))
    else
        DebugRpcPrint("RPC: RequestServerData()", string.format("Player (%s) is not found. Broadcast the request to all shards.", tostring(requested_id)))
        SendModRPCToShard(GetShardModRPC(modName, "RequestServerDataBroadcast"), nil, requester_player.userid, requested_id)
    end
end)

-- AddShardModRPCHandler(modName, "RequestServerDataBroadcast", ...)
-- Broadcast server call: SendModRPCToShard(GetShardModRPC(modName, "RequestServerDataBroadcast"), sender_list, requester_id, requested_id)
AddShardModRPCHandler(modName, "RequestServerDataBroadcast", function(sender, requester_id, requested_id)
    DebugRpcPrint("RPC: RequestServerDataBroadcast()", "sender", sender)
    DebugRpcPrint("RPC: RequestServerDataBroadcast()", "requester_id", requester_id)
    DebugRpcPrint("RPC: RequestServerDataBroadcast()", "requested_id", requested_id)

    local player  = UserToPlayer(requested_id)

    if player then
        DebugRpcPrint("RPC: RequestServerDataBroadcast()", string.format("Player (%s) is found in shard (%s). Respond to the requester shard (%s).", tostring(requested_id), tostring(TheShard:GetShardId()), tostring(sender)))
        local dataToSend = GetDataToSend(player)
        SendModRPCToShard(GetShardModRPC(modName, "RespondServerDataBroadcast"), sender, requester_id, json.encode(dataToSend))
    else
        DebugRpcPrint("RPC: RequestServerDataBroadcast()", string.format("Player (%s) is not found in shard (%s). Drop in this shard.", tostring(requested_id), tostring(TheShard:GetShardId())))
    end
end)

-- AddShardModRPCHandler(modName, "RespondServerDataBroadcast", ...)
-- Responder server call: SendModRPCToShard(GetShardModRPC(modName, "RespondServerDataBroadcast"), sender, requester_id, data_str)
-- @Note: Specifying "sender" because we only need to respond to the sender shard where the requester is in. There is no need to broadcast to all.
AddShardModRPCHandler(modName, "RespondServerDataBroadcast", function(sender, requester_id, data_str)
    DebugRpcPrint("RPC: RespondServerDataBroadcast()", "sender", sender)
    DebugRpcPrint("RPC: RespondServerDataBroadcast()", "requester_id", requester_id)
    SendModRPCToClient(GetClientModRPC(modName, "RespondServerData"), requester_id, data_str)
end)

-- AddClientModRPCHandler(modName, "RespondServerData", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modName, "RespondServerData"), _player.userid, data_str)
AddClientModRPCHandler(modName, "RespondServerData", function(data_str)
    DebugRpcPrint("RPC: RespondServerData()", "data_str")
    -- DebugRpcPrint("RPC: RespondServerData()", "data_str", string.sub(data_str, 0, 100))
    GetKaAchievementLoader().data = json.decode(data_str)
    -- dumptable(GetKaAchievementLoader().data, 1, 1)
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



-- ClientRequestBroadcast
-- @brief
--     This function is called from client side.
-- Client side call: SendModRPCToServer(GetModRPC(modName, "ClientRequestBroadcast"), data_str)
-- Example: SendModRPCToServer(GetModRPC("KaAchievement", "ClientRequestBroadcast"), json.encode({from_who=TheNet:GetClientTable()[1].userid, to_whom=TheNet:GetClientTable()[1].userid}))
AddModRPCHandler(modName, "ClientRequestBroadcast", function(requester_player, data_str)
    DebugRpcPrint("RPC: ClientRequestBroadcast()", requester_player, data_str)

    local data = json.decode(data_str)

    if type(data) == "table" then
        local player = UserToPlayer(data.to_whom) -- to_whom could be nil, meaning to broadcast to all players.

        if player then
            -- The target player is in the same shard, send RPC directly.
            DebugRpcPrint("RPC: ClientRequestBroadcast()", string.format("Player (%s: %s) is found. Call RPC::ShardToClient", player.userid, player.name))
            SendModRPCToClient(GetClientModRPC(modName, "ShardToClient"), data.to_whom, data_str)
        else
            -- The target player is not in the same shard, broadcast RPC.
            DebugRpcPrint("RPC: ClientRequestBroadcast()", string.format("Player (%s) is not found. Call RPC::ServerBroadcast", tostring(data.to_whom)))
            SendModRPCToShard(GetShardModRPC(modName, "ServerBroadcast"), data.sender_list, data_str)
        end
    end
end)


function DecodeServerPacket(data)
    if data.packet_type == KAACHIEVEMENT.RPC_PACKET_TYPE.SERVER_SAVE_DATA then
        DebugRpcPrint("RPC: DecodeServerPacket()", "SERVER_SAVE_DATA")
        if data.save_file_name and data.string_to_save then
            local compress = true
            KaSaveFileServer(data.save_file_name, data.string_to_save, compress)
        else
            DebugRpcPrint("RPC: DecodeServerPacket()", "SERVER_SAVE_DATA", "save_file_name == nil or string_to_save == nil")
            DebugDumpTable(data)
        end
    elseif data.packet_type == KAACHIEVEMENT.RPC_PACKET_TYPE.SERVER_LOAD_DATA then
        DebugRpcPrint("RPC: DecodeServerPacket()", "SERVER_LOAD_DATA")
        if data.load_file_name and data.requester_server then
            KaLoadFileServer(data.load_file_name, nil, function(player_data_str)
                -- Shard RPC invoked another RPC in the same frame and will be dropped! Delay shard RPCs sending more shard RPCs to itself by a frame minimally or try handling RPCs in a different way.
                DebugRpcPrint("RPC: DecodeServerPacket()", "KaLoadFileServer callback")
                SendModRPCToShard(GetShardModRPC("KaAchievement", "ServerBroadcast"), nil, json.encode(
                    {
                        packet_type         = KAACHIEVEMENT.RPC_PACKET_TYPE.SERVER_MERGE_PLAYER_DATA,
                        to_server           = data.requester_server,
                        player_data_str     = player_data_str,
                        merge_player_userid = data.merge_player_userid,
                    }))
            end)
        else
            DebugRpcPrint("RPC: DecodeServerPacket()", "SERVER_LOAD_DATA", "load_file_name == nil or data.requester_server == nil")
            DebugDumpTable(data)
        end
    elseif data.packet_type == KAACHIEVEMENT.RPC_PACKET_TYPE.SERVER_MERGE_PLAYER_DATA then
        DebugRpcPrint("RPC: DecodeServerPacket()", "SERVER_MERGE_PLAYER_DATA")
        if data.player_data_str then
            DebugRpcPrint("RPC: DecodeServerPacket()", "data", data or "nil")
            DebugDumpTable(data)
            KaMergePlayerData(data.merge_player_userid, data.player_data_str)
        else
            DebugRpcPrint("RPC: DecodeServerPacket()", "SERVER_MERGE_PLAYER_DATA", "load_file_name == nil")
            DebugDumpTable(data)
        end
    else
        DebugRpcPrint("RPC: DecodeServerPacket()", "Unknown packet type", data.packet_type or "nil")
    end
end


function DecodeClientPacket(data)
    if data.packet_type == KAACHIEVEMENT.RPC_PACKET_TYPE.ANNOUNCE_TROPHY_COMPLETION then
        local trophy_packet =
        {
            userid        = data.from_who,
            category_name = data.category_name,
            trophy_name   = data.trophy_name
        }
        KaTrophyAnnounce(data.player_name, data.player_colour, json.encode(trophy_packet), data.from_who, TheNet:GetNetIdForUser(data.from_who))
    elseif data.packet_type == KAACHIEVEMENT.RPC_PACKET_TYPE.ANNOUNCE_TROPHY_STATUS then
        local userid = data.from_who
        local clientTable = TheNet:GetClientTableForUser(userid)
        local trophy_packet =
        {
            userid        = userid,
            category_name = data.category_name,
            trophy_name   = data.trophy_name,
            announce_type = data.announce_type,
            when_cycle    = data.when_cycle,
            when_irl      = data.when_irl,
            record        = data.record,
            random_seed   = math.floor(math.random() * 100) + 1,
            prefab        = data.prefab,
        }

        local trophy_str = json.encode(trophy_packet)
        DebugRpcPrint("RPC: DecodeClientPacket()", "ANNOUNCE_TROPHY_STATUS", "trophy_str", trophy_str)

        KaTrophyStatusAnnounce(clientTable.name, clientTable.colour, trophy_str, userid, TheNet:GetNetIdForUser(userid))
    else
        DebugRpcPrint("RPC: DecodeClientPacket()", "Unknown packet type", data.packet_type or "nil")
    end
end


-- AddShardModRPCHandler(modName, "ServerBroadcast", ...)
-- Server call: SendModRPCToShard(GetShardModRPC(modName, "ServerBroadcast"), sender_list, data_str)
-- Example: SendModRPCToShard(GetShardModRPC("KaAchievement", "ServerBroadcast"), nil, json.encode({from_who=TheNet:GetClientTable()[1].userid, to_whom=TheNet:GetClientTable()[1].userid}))
-- @note:
--     sender       is the shard ID. Master is usually 1, while other shards (e.g. Caves) could be some other number.
--     sender_list  is usually nil, which means it's to be broadcast to all shards.
--     from_who     is the userid from which this RPC is sent.
--     to_whom      is the userid to which this RPC will be sent. If nil, broadcast to all online players.
--     data_str     is the json-encoded string of the RPC packet.
AddShardModRPCHandler(modName, "ServerBroadcast", function(sender, data_str)
    DebugRpcPrint("RPC: ServerBroadcast()", "sender", sender)
    DebugRpcPrint("RPC: ServerBroadcast()", "data_str", #data_str > 512 and (data_str:sub(1,512) .. "(truncated)") or data_str)

    local function ServerBroadcastOne(to_whom, data_str)
        local player = UserToPlayer(to_whom)
        if player then
            -- The target player is in the same shard, send RPC directly.
            DebugRpcPrint("RPC: ClientRequestBroadcast()", string.format("Player (%s: %s) is found. Call RPC::ShardToClient", player.userid, player.name))
            SendModRPCToClient(GetClientModRPC(modName, "ShardToClient"), to_whom, data_str)
        else
            -- The target player is not in the same shard, drop it.
            DebugRpcPrint("RPC: ClientRequestBroadcast()", string.format("Player (%s) is not found. Drop in this shard.", to_whom))
        end
    end

    local data = json.decode(data_str)

    if type(data) == "table" then
        if data.to_whom then
            ServerBroadcastOne(data.to_whom)
        elseif data.to_server then
            DebugRpcPrint("RPC: ServerBroadcast(): data.to_server ~= nil")
            -- DebugDumpTable(data)
            if TheWorld then
                local this_id = TheWorld.meta.session_identifier
                if this_id == data.to_server then
                    DebugRpcPrint("RPC: ServerBroadcast():", string.format("[%s] Receive to_server (%s) packet.", this_id, data.to_server))
                    DecodeServerPacket(data)
                else
                    DebugRpcPrint("RPC: ServerBroadcast():", string.format("[%s] Drop to_server (%s) packet.", this_id, data.to_server))
                end
            end
        else
            DebugRpcPrint("RPC: ServerBroadcast():", "data.to_whom == nil and data.to_server == nil", "broadcast to all clients")
            -- DebugDumpTable(data)
            local clientTable = TheNet:GetClientTable() or nil

            if clientTable ~= nil then
                for i,client in ipairs(clientTable) do
                    if (client.performance == nil) or _G.TheNet:GetServerIsClientHosted() then
                        ServerBroadcastOne(client.userid, data_str)
                    end
                end
            else
                for i,v in ipairs(AllPlayers) do
                    ServerBroadcastOne(v.userid, data_str)
                end
            end
        end
    end
end)


-- AddClientModRPCHandler(modName, "ShardToClient", ...)
-- Server side call: SendModRPCToClient(GetClientModRPC(modName, "ShardToClient"), to_whom, data_str)
-- Example: SendModRPCToClient(GetClientModRPC("KaAchievement", "ShardToClient"), TheNet:GetClientTable()[1].userid, json.encode{from_who=TheNet:GetClientTable()[1].userid, to_whom=TheNet:GetClientTable()[1].userid})
-- @note:
--     to_whom      is the userid to which this RPC will be sent. The player must be in the caller shard.
--     data_str     is the json-encoded string of the RPC packet.
AddClientModRPCHandler(modName, "ShardToClient", function(data_str)
    DebugRpcPrint("RPC: ShardToClient()", "data_str", data_str or "nil")

    if data_str then
        local data = json.decode(data_str)
        if type(data) == "table" then
            DecodeClientPacket(data)
        end
    end
end)
