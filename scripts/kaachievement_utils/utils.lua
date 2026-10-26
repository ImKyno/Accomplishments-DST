local KA_DEBUG_UTILS = false
local modName = "KaAchievement"
local settingsFileName = "KaAchievementSettings"
local PlayerHud = require("screens/playerhud")

STRINGS.ACCOMPLISHMENTS = require("kaachievement_utils/strings_en").ACCOMPLISHMENTS

-- Copied from Klei
local function DoTranslateStringTable(base, tbl)
    for k,v in pairs(tbl) do
        local path = base.."."..k
        if type(v) == "table" then
            DoTranslateStringTable(path, v)
        else
            local str
            if LanguageTranslator.use_longest_locs then
                str = LanguageTranslator:GetLongestTranslatedString(path)
            else
                str = LanguageTranslator:GetTranslatedString(path)
            end

            if str and str ~= "" then
                tbl[k] = str
            end
        end
    end
end


-- (Helper function) Recursive function to process table structure
local function LinearizeTable(base, src, dst)
    _G.assert(dst ~= src)
    for k,v in pairs(src) do
        local path = base.."."..k
        if type(v) == "table" then
            LinearizeTable(path, v, dst)
        else
            dst[path] = v
        end
    end
end


-- (Helper function) Recursive function to merge table
function KaMergeTable(t1, t2)
    for k,v in pairs(t2) do
        if type(v) == "table" then
            if type(t1[k] or false) == "table" then
                t1[k] = KaMergeTable(t1[k] or {}, t2[k] or {})
            else
                t1[k] = v
            end
        else
            t1[k] = v
        end
    end
    return t1
end


-- [API] This is an external API. Modify with caution!
function KaRegisterTrophyStrings(categoryName, stringTables)
    local categoryName_upper = string.upper(categoryName)

    -- English strings are mandatory
    assert(stringTables.trophyStrings ~= nil)
    assert(stringTables.trophyStrings.en ~= nil)
    assert(stringTables.fancyNames ~= nil)
    assert(stringTables.fancyNames.en ~= nil)

    local trophyStrings = stringTables.trophyStrings
    local fancyNames    = stringTables.fancyNames

    -- Upload the strings into STRINGS.
    STRINGS.ACCOMPLISHMENTS[categoryName_upper] = KaMergeTable(STRINGS.ACCOMPLISHMENTS[categoryName_upper] or {}, trophyStrings.en)
    STRINGS.ACCOMPLISHMENTS.UI.CATEGORY[categoryName_upper] = fancyNames.en

    local path = string.format("STRINGS.ACCOMPLISHMENTS.UI.CATEGORY.%s", categoryName_upper)

    for langCode,_ in pairs(LanguageTranslator.languages) do
        LinearizeTable("STRINGS.ACCOMPLISHMENTS." .. categoryName_upper, trophyStrings[langCode] or trophyStrings.en, LanguageTranslator.languages[langCode])
        LanguageTranslator.languages[langCode][path] = fancyNames[langCode] or fancyNames.en
    end
end


-- Copied from Klei
function KaTranslateStringTable(tbl)
    local root = "STRINGS"
    DoTranslateStringTable(root, tbl)
end

function ApplyLocalization()
    local supportedLangs =
    {
        en  = true,
        es  = true,
        kr  = true,
        zh  = true,
        zht = true,
        br  = true,
        ru  = true,
        vi  = true,
    }

    for langCode,_ in pairs(supportedLangs) do
        if _G.LanguageTranslator.languages[langCode] == nil then
            _G.LanguageTranslator.languages[langCode] = {}
        end
        LinearizeTable("STRINGS", require("kaachievement_utils/strings_" .. langCode), _G.LanguageTranslator.languages[langCode])
    end

    TheSim:GetPersistentString("KaAchievementSettings", function(load_success, data)
        if load_success and data then
            local status, data = pcall(function() return json.decode(data) end)

            if status and data and data.lang and data.lang ~= nil then
                LanguageTranslator.defaultlang = data.lang
                --@PRINT: print(modName, 'Setting language to', data.lang)
                KaTranslateStringTable(STRINGS)
            end
        else
            --@PRINT: print(modName, 'Failed to load persistent data', "KaAchievementSettings")
        end
    end)
end

ApplyLocalization()

require("kaachievement_utils/constants")

function GetCompletedVarName(category_name, achievement_name)
    return string.format("completed_%s_%s", category_name, achievement_name)
end

-- function PushAchievementScreen()
function PushAchievementScreen(userid, sessionId)
    assert(TheFrontEnd ~= nil)

    if TheFrontEnd.screenroot.achievementScreen == nil then
        local KaAchievementsPopup = require("screens/kaachievementspopup");
        local userid = userid or (ThePlayer and ThePlayer.userid) or TheNet:GetUserID() or nil
        local sessionId = sessionId or (TheWorld and TheWorld.net.components.shardstate:GetMasterSessionId()) or nil
        TheFrontEnd.screenroot.achievementScreen = TheFrontEnd.screenroot:AddChild(KaAchievementsPopup(sessionId, userid));
        TheFrontEnd:PushScreen(TheFrontEnd.screenroot.achievementScreen);
    end
end

-- function PopAchievementScreen()
function PopAchievementScreen()
    assert(TheFrontEnd ~= nil)

    if TheFrontEnd.screenroot.achievementScreen then
        TheFrontEnd.screenroot.achievementScreen:_Close()
    end
end

function GetKaAchievementPopupWidget(screen)
    local screenroot = TheFrontEnd and TheFrontEnd.screenroot

    if screen then
        screenroot = screen
    end

    if screenroot then
        if screenroot.kaAchievementsNotifPopUp == nil then
            local KaAchievementsNotifPopUp = require("widgets/kaachievementsnotifpopup")
            screenroot.kaAchievementsNotifPopUp = screenroot:AddChild(KaAchievementsNotifPopUp(ThePlayer))
        end
        assert(screenroot.kaAchievementsNotifPopUp ~= nil)
    end
    return screenroot and screenroot.kaAchievementsNotifPopUp
end

-- function KeyHandler(key, down)
-- For debugging.
local lastKeyDownTimeStamp = nil
function KaAchievementKeyHandler(key, down)
    local timestamp = GetTime()
    local deltaTime = timestamp - (lastKeyDownTimeStamp or 0)
    if down and deltaTime > 0.2 then
        lastKeyDownTimeStamp = timestamp
        if TheFrontEnd then
            if KA_DEBUG_UTILS then
                local popupWidget = GetKaAchievementPopupWidget(TheFrontEnd:GetActiveScreen())
                if popupWidget ~= nil then
                    if key == KEY_F1 then
                        popupWidget:PushFake()
                    elseif key == KEY_F2 and popupWidget:IsVisible() then
                        popupWidget:FadeOut()
                    end
                else
                    --@PRINT: print(modName, "KaAchievementKeyHandler: popupWidget is nil")
                    --@PRINT: print(debugstack())
                end
            end

            if key == GetKaAchievementSettings().hotkey and (KA_DEBUG_UTILS or (TheWorld ~= nil and MOD_RPC[modName] ~= nil)) then
                local saveToPushScreen = not PlayerHud.IsConsoleScreenOpen() and
                                         not PlayerHud.IsChatInputScreenOpen() and
                                         not (ThePlayer and ThePlayer.HUD and ThePlayer.HUD:IsCraftingOpen())

                if saveToPushScreen then
                    if TheFrontEnd.screenroot.achievementScreen then
                        PopAchievementScreen()
                    else
                        PushAchievementScreen()
                    end
                end
            end
        end
    end
end

function GetKaAchievementLoader()
    if _G.TheKaAchievementLoader == nil then
        local KaAchievementLoader = require("kaachievementloader")
        _G.TheKaAchievementLoader = KaAchievementLoader()
    end
    return _G.TheKaAchievementLoader
end

function GetKaAchievementSettings()
    local settings = TheFrontEnd and TheFrontEnd.KaAchievementSettings

    local default_settings =
    {
        volume         = 0.5,     -- in range [0.0, 1.0]
        hideTime       = true,
        hideCounter    = true,
        announceTrophy = false,
        filter         = false,
        sort           = 0,
        lang           = "en",
        showSetting    = false,
        hotkey         = KEY_F4,
    }

    if settings == nil then
        settings = {}

        TheSim:GetPersistentString(settingsFileName, function(load_success, data)
            if load_success and data then
                local status, data = pcall(function() return json.decode(data) end)

                if status then
                    settings = data
                end
            else
                --@PRINT: print(modName, 'Failed to load persistent data', settingsFileName)
            end
        end)
    end

    for k,v in pairs(default_settings) do
        if settings[k] == nil then
            settings[k] = v
        end
    end

    return settings
end

function SaveKaAchievementSettings(settings)
    local compress = false
    TheSim:SetPersistentString(settingsFileName, json.encode(settings), compress)
end

function GetTrophyTitle(category_name, trophy_name)
    category_name = string.upper(category_name)
    trophy_name = string.upper(trophy_name)
    local category_strings = STRINGS.ACCOMPLISHMENTS[category_name]
    return category_strings and category_strings[trophy_name .. "_TITLE"]
end

function GetTrophyDesc(category_name, trophy_name)
    category_name = string.upper(category_name)
    trophy_name = string.upper(trophy_name)
    local category_strings = STRINGS.ACCOMPLISHMENTS[category_name]
    return category_strings and category_strings[trophy_name .. "_DESC"]
end

function GetTrophyLabel(category_name, trophy_name, record)
    category_name = string.upper(category_name)
    trophy_name = string.upper(trophy_name)
    local category_strings = STRINGS.ACCOMPLISHMENTS[category_name]
    if category_strings then
        local plural = record and type(record) == "number" and record > 1
        if plural and category_strings[trophy_name .. "_LABEL_PLURAL"] then
            return category_strings[trophy_name .. "_LABEL_PLURAL"]
        elseif category_strings[trophy_name .. "_LABEL"] then
            return category_strings[trophy_name .. "_LABEL"]
        end
        return category_strings["GENERIC_LABEL"]
    end
    return nil
end

function KaBroadcastAnnounceTrophy(userid, category_name, trophy_name)
    if userid then
        local player = UserToPlayer(userid)
        local clientTable = TheNet:GetClientTable()
        local player_name = nil
        local player_colour = nil

        if player then
            player_name = player.name
            player_colour = player.playercolour
        elseif clientTable then
            for i,client in ipairs(clientTable) do
                if (client.performance == nil) or _G.TheNet:GetServerIsClientHosted() then
                    if client.userid == userid then
                        player_name = client.name
                        player_colour = client.colour
                        break
                    end
                end
            end
        end

        if player_name and player_colour then
            local clientTable = TheNet:GetClientTable() or nil

            local function sendRpc(data)
                local data_str = json.encode(data)
                --@PRINT: print("KaBroadcastAnnounceTrophy(): ", data_str)
                SendModRPCToShard(GetShardModRPC(modName, "ServerBroadcast"), nil, data_str)
            end
            local data =
            {
                from_who      = userid,
                to_whom       = nil,    -- nil means to broadcast to every online user.
                packet_type   = KAACHIEVEMENT.RPC_PACKET_TYPE.ANNOUNCE_TROPHY_COMPLETION,
                player_name   = player_name,
                player_colour = player_colour,
                category_name = category_name,
                trophy_name   = trophy_name
            }

            sendRpc(data)
        else
            --@PRINT: print("KaBroadcastAnnounceTrophy", string.format("player (%s) == nil", userid))
        end
    else
        --@PRINT: print("KaBroadcastAnnounceTrophy", "userid == nil")
    end
end

function KaTrophyAnnounce(user_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    --@PRINT: print("KaTrophyAnnounce", user_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    if GetKaAchievementSettings().announceTrophy then
        if user_name and user_colour and trophy_packet_json_str then
            ChatHistory:OnTrophyAnnouncement(user_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
        end
    else
        --@PRINT: print("KaTrophyAnnounce", "Trophy announcement is disabled. Skipped.")
    end
end

function KaTrophyStatusAnnounce(user_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    --@PRINT: print("KaTrophyStatusAnnounce", user_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    if user_name and user_colour and trophy_packet_json_str then
        ChatHistory:OnTrophyStatusAnnouncement(user_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    end
end

function KaGetNumDone(dict, fn)
    local maxNum = 0
    local numDone = 0
    local candidates = {}

    for k,v in pairs(dict) do
        maxNum = maxNum + 1
        if fn(k,v) then
            numDone = numDone + 1
            candidates[k] = true
        else
            candidates[k] = false
        end
    end

    return numDone, maxNum, candidates
end

-- We manually update this if klei adds new weapons?
-- Exclude exclusive weapons. i.e: Wigfrid's Battle Spear
KaAllWeapons =
{
    batbat               = true,
    blowdart_fire        = true,
    blowdart_pipe        = true,
    blowdart_sleep       = true,
    blowdart_yellow      = true,
    boomerang            = true,
    firestaff            = true,
    glasscutter          = true,
    hambat               = true,
    icestaff             = true,
    nightstick           = true,
    nightsword           = true,
    ruins_bat            = true,
    spear                = true,
    staff_tornado        = true,
    trident              = true,
    whip                 = true,
    bullkelp_root        = true,
    tentaclespike        = true,
    waterplant_bomb      = true,
    cutless              = true,
    fence_rotator        = true,
    oar_monkey           = true, -- I'm not sure, but the name says Battle Paddle.
    shieldofterror       = true,
    rabbitkingspear      = true,
    sword_lunarplant     = true,
    staff_lunarplant     = true,
    houndstooth_blowpipe = true,
    bomb_lunarplant      = true,
    voidcloth_scythe     = true,
    voidcloth_boomerang  = true,
    shadow_battleaxe     = true,
}

KaAllRelics =
{
    ruinsrelic_table    = true,
    ruinsrelic_chair    = true,
    ruinsrelic_vase     = true,
    ruinsrelic_plate    = true,
    ruinsrelic_bowl     = true,
    ruinsrelic_chipbowl = true,
}

KaAllBooks =
{
    book_tentacles             = true,
    book_birds                 = true,
    book_brimstone             = true,
    book_sleep                 = true,
    -- book_gardening          = true,
    book_horticulture          = true,
    book_silviculture          = true,
    book_horticulture_upgraded = true,
    book_fish                  = true,
    book_fire                  = true,
    book_web                   = true,
    book_temperature           = true,
    book_light                 = true,
    book_light_upgraded        = true,
    book_rain                  = true,
    book_moon                  = true,
    book_bees                  = true,
    book_research_station      = true,
}

KaAllSpiders =
{
    spider         = true,
    spider_warrior = true,
    spider_hider   = true,
    spider_spitter = true,
    spider_dropper = true,
    spider_moon    = true,
    spider_healer  = true,
    spider_water   = true,
}

local module_defs = require("wx78_moduledefs").module_definitions

KaWx78Modules = {}
for i,def in ipairs(module_defs) do
    KaWx78Modules["wx78module_" .. def.name] = true
end

KaAllFish =
{
    wobster_sheller   = true,
    wobster_moonglass = true,
}

local fish_defs = require("prefabs/oceanfishdef").fish

for k,_ in pairs(fish_defs) do
    KaAllFish[k] = true
end

-- https://www.lua.org/pil/19.3.html
function KaPairsByKeys(t, f)
    local a = {}
    for n in pairs(t) do table.insert(a, n) end
        table.sort(a, f)
        local i = 0      -- iterator variable
        local iter = function ()   -- iterator function
            i = i + 1
            if a[i] == nil then return nil
            else return a[i], t[a[i]]
        end
    end
    return iter
end

function KaPlayNotificationSound()
    local identifier = "kaachievement_notify"
    local soundEmitter = TheFocalPoint and TheFocalPoint.SoundEmitter or TheFrontEnd:GetSound()
    if soundEmitter then
        soundEmitter:KillSound(identifier)
        soundEmitter:PlaySound("dontstarve/common/shrine/shrine_final", identifier, GetKaAchievementSettings().volume or 1.0)
    end
end

function KaGetTheIndexedItem(choices, index)
    if index == nil then return GetRandomItem(choices) end
    local numChoices = GetTableSize(choices)

    if numChoices < 1 then
        return
    end

    local choice = index % numChoices

    local picked = nil
    for k,v in pairs(choices) do
        picked = v
        if choice <= 0 then
            break
        end
        choice = choice - 1
    end
    assert(picked~=nil)
    return picked
end

-- data can be table
function KaSaveFileServer(save_file_name, data, compress)
    if not TheNet:GetIsClient() then
        local varname = nil
        local fastmode = true
        local data_str = DataDumper(ZipAndEncodeSaveData(data), varname, fastmode)
        --@PRINT: print(modName, "KaSaveFileServer():", "Trying to save file", save_file_name)
        TheSim:SetPersistentString(save_file_name, data_str, compress)
    else
        --@PRINT: print(modName, "KaSaveFileServer():", "This is server-side function. Are you server?")
    end
end


function KaLoadFileServer(save_file_name, dump, callback_fn)
    if not TheNet:GetIsClient() then
        --@PRINT: print(modName, "KaLoadFileServer():", "Trying to load file", save_file_name)
        TheSim:GetPersistentString(save_file_name, function(success, data)
            if success and data ~= nil then
                local fn = loadstring(data)
                if fn then
                    local data_decoded = DecodeAndUnzipSaveData(fn())
                    if dump then
                        dumptable(data_decoded)
                    end
                    if callback_fn then
                        FunctionOrValue(callback_fn, data_decoded)
                    end
                else
                    --@PRINT: print(modName, "KaLoadFileServer():", "fn == nil")
                end
            else
                --@PRINT: print(modName, "KaLoadFileServer():", "Failed to load file", save_file_name)
            end
        end)
    else
        --@PRINT: print(modName, "KaLoadFileServer():", "This is server-side function. Are you server?")
    end
end

function KaGetMaseterSessionId()
    if TheWorld and TheWorld.net and TheWorld.net.components.shardstate then
        return TheWorld.net.components.shardstate:GetMasterSessionId()
    end
    return nil
end


local temp_file_path = "./"
function KaSavePlayerData(player)
    -- if not TheNet:GetIsClient() then
    --     local manager = player and player.components and player.components.kaachievementmanager or nil
    --     local master_session_id = KaGetMaseterSessionId()
    --     if manager and master_session_id then
    --         local varname = nil
    --         local fastmode = true
    --         local data_str = DataDumper(ZipAndEncodeSaveData(player.components.kaachievementmanager:OnSave()), varname, fastmode)
    --         local compress = true
    --         local save_file_name = temp_file_path .. string.format("kaachievementmanager_%s", player.userid)

    --         SendModRPCToShard(GetShardModRPC("KaAchievement", "ServerBroadcast"), nil, json.encode(
    --             {
    --                 packet_type    = KAACHIEVEMENT.RPC_PACKET_TYPE.SERVER_SAVE_DATA,
    --                 to_server      = master_session_id,
    --                 save_file_name = save_file_name,
    --                 string_to_save = data_str,
    --             }))
    --         -- TheSim:SetPersistentString(save_file_name, data_str, compress)
    --         @PRINT: print(modName, string.format("Saved player (%s, %s) data in %s.", player.userid, player.name, temp_file_path))
    --     else
    --         @PRINT: print(modName, "KaSavePlayerData():", "manager == nil")
    --     end
    -- end
end

function KaMergePlayerData(userid, data)
    if type(userid) == "string" then
        local player = UserToPlayer(userid)
        if player and player.components.kaachievementmanager then
            --@PRINT: print(modName, "KaMergePlayerData():", player.name)

            local fn = loadstring(data)
            if fn then
                local data_for_merge = DecodeAndUnzipSaveData(fn())
                -- dumptable(data_for_merge)
                player.components.kaachievementmanager:Merge(data_for_merge)
            else
                --@PRINT: print(modName, "KaMergePlayerData():", "fn == nil")
            end
        end
    end
end

-- KaLoadPlayerData(nil)
function KaLoadPlayerData(player_or_userid)
    -- if not TheNet:GetIsClient() then
    --     if player_or_userid then
    --         local userid = type(player_or_userid) == "string" and player_or_userid or player_or_userid.userid
    --         local load_file_name = temp_file_path .. string.format("kaachievementmanager_%s", userid)
    --         @PRINT: print(modName, "KaLoadPlayerData():", "Try loading...", load_file_name)

    --         local master_session_id = KaGetMaseterSessionId()
    --         if master_session_id == TheWorld.meta.session_identifier then
    --             -- It's the master server, load directly.
    --             local dump = false
    --             KaLoadFileServer(load_file_name, dump, function(data)
    --                 KaMergePlayerData(userid, data)
    --             end)
    --         else
    --             -- It's the slave server, request from master.
    --             SendModRPCToShard(GetShardModRPC("KaAchievement", "ServerBroadcast"), nil, json.encode(
    --                 {
    --                     packet_type         = KAACHIEVEMENT.RPC_PACKET_TYPE.SERVER_LOAD_DATA,
    --                     to_server           = master_session_id,
    --                     load_file_name      = load_file_name,
    --                     requester_server    = TheWorld.meta.session_identifier,
    --                     merge_player_userid = userid,
    --                 }))
    --         end
    --     else
    --         @PRINT: print(modName, "KaLoadPlayerData():", "player_or_userid == nil")
    --     end
    -- end
end


function KaClientRequestBroadcast(data)
    local data_str = json.encode(data)
    SendModRPCToServer(GetModRPC(modName, "ClientRequestBroadcast"), data_str)
end


-- Status announcement
function KaAnnounceTrophyStatus(data, announceType)
    assert(#KAACHIEVEMENT.ANNOUNCE_TYPE == #STRINGS.ACCOMPLISHMENTS.UI.ANNOUNCE_TYPE)

    local packet_data =
    {
        from_who      = ThePlayer.userid,
        to_whom       = nil,    -- nil means to broadcast to every online user.
        packet_type   = KAACHIEVEMENT.RPC_PACKET_TYPE.ANNOUNCE_TROPHY_STATUS,
        player_name   = ThePlayer.name,
        player_colour = ThePlayer.playercolour,
        category_name = data.category,
        trophy_name   = data.name,
        announce_type = announceType,
        when_cycle    = announceType == KAACHIEVEMENT.ANNOUNCE_TYPE.WHEN_CYCLE and data.when_cycle or nil,
        when_irl      = announceType == KAACHIEVEMENT.ANNOUNCE_TYPE.WHEN_IRL and data.when_irl or nil,
        record        = announceType == KAACHIEVEMENT.ANNOUNCE_TYPE.LABEL and data.record or nil,
        prefab        = (announceType == KAACHIEVEMENT.ANNOUNCE_TYPE.PREFAB or
                         announceType == KAACHIEVEMENT.ANNOUNCE_TYPE.PREFAB_DONE) and data.prefab or nil
    }

    KaClientRequestBroadcast(packet_data)
end

function KaFindTrophyImageAtlas(trophy_category, trophy_name)
    if KAACHIEVEMENT.EXTRA_TROPHY_IMAGE_PATH[trophy_category] then
        return KAACHIEVEMENT.EXTRA_TROPHY_IMAGE_PATH[trophy_category]
    end

    local atlas  = "images/achievementsimages/achievements_images.xml"
    local atlas2 = "images/achievementsimages/achievements_images2.xml"

    -- These textures are defined in achievements_images2.xml
    local atlas2_trophies =
    {
        "activity_deerclopssentry",
        "activity_heavyfish",
        "activity_hutch2",
        "activity_jimbo",
        "activity_mastertrader",
        "activity_meetwanderingtrader",
        "activity_shadowaxe",
        "activity_rabbitkingtrade",
        "boss_alterguardian2",
        "boss_alterguardianscion",
        "boss_batboss",
        "boss_batbossshadow",
        "boss_charlieboss",
        "boss_daywalker2",
        "boss_megablight",
        "boss_moonbearger",
        "boss_moondeerclops",
        "boss_moonwarg",
        "boss_rabbitking",
        "boss_rockyboss",
        "boss_rockybossshadow",
        "boss_sharkboi",
        "boss_shrouden",
        "boss_vaultguard",
        "boss_wagbossrobot",
        "boss_wormbossshadow",
        "combat_brightshadepipe",
        "combat_shadowboomerang",
        "exploration_vaultbiome",
        "exploration_ventbiome",
        "exploration_whirlpoolbiome",
        "time_sailor",
        "time_sailor2",
    }

    if table.contains(atlas2_trophies, string.format("%s_%s", string.lower(trophy_category), string.lower(trophy_name))) then
        return atlas2
    end
    return atlas
end
