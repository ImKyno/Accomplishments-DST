local modname = "KaAchievement"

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
-- AddClientModRPCHandler(modname, "SaveInClient", ...)
--------------------------------------------------------------------------------------------------------------------------------
AddClientModRPCHandler(modname, "SaveInClient", function()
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

            assert(TheWorld.meta.session_identifier ~= nil)
            data[TheWorld.meta.session_identifier] = userData

            TheSim:SetPersistentString(modname, json.encode(data), false)
        end
    end)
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
