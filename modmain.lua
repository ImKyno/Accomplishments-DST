-- Mod Dependencies.
local _G        = GLOBAL
local require   = _G.require
local dumptable = _G.dumptable
local modName   = "KaAchievement"

_G.TheKaAchievementLoader = env.TheKaAchievementLoader or nil
require("kaachievement_utils/utils")
require("kaachievement_utils/rpc")

local PlayerStatusScreen  = require("screens/playerstatusscreen")
local ImageButton         = require("widgets/imagebutton")
local Text                = require("widgets/text")

-- Mod Assets.
Assets =
{
    Asset("IMAGE", "images/achievementsimages/achievements_images.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_images.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_images2.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_images2.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_buttons.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_buttons.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg_black.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg_black.xml"),
}

-- Import all achievement files.
for i,categoryName in ipairs(_G.KAACHIEVEMENT.CATEGORIES) do
    -- require("achievements/achievements_xxxx")
    require("achievements/achievements_" .. string.lower(categoryName))
end

-- PatchRerollFunctions(player)
local function PatchRerollFunctions(player)
    -- Save the data before reroll-ed
    local old_SaveForReroll = player.SaveForReroll
    player.SaveForReroll = function(inst)
        local data = old_SaveForReroll(inst) or {}
        data.kaachievementmanager = inst.components.kaachievementmanager ~= nil and inst.components.kaachievementmanager:OnSave() or nil
        return _G.next(data) ~= nil and data or nil
    end

    -- Load the data back after reroll-ed
    local old_LoadForReroll = player.LoadForReroll
    player.LoadForReroll = function(inst, data)
        old_LoadForReroll(inst, data)
        if data.kaachievementmanager ~= nil and inst.components.kaachievementmanager ~= nil then
            inst.components.kaachievementmanager:OnLoad(data.kaachievementmanager)
        end
    end
end

-- AddPrefabPostInitAny(...)
AddPrefabPostInitAny(function(inst)
    if inst:HasTag("player") then
        local player = inst

        if player.kaAchievementData == nil then player.kaAchievementData = {} end

        if _G.TheNet:GetIsClient() then
            -- Client only.
            player.IsIntegratedBackpackOpen = function(self)
                local backpack = self.replica.inventory and self.replica.inventory:GetOverflowContainer()
                return _G.Profile:GetIntegratedBackpack() and backpack and backpack._isopen or false
            end
        else
            -- Server only.
            player:AddComponent("kaachievementmanager")
        end

        PatchRerollFunctions(player)

        -- Backward compatible with kaAchievementManager (old camelcase manager)
        local old_OnLoad = player.OnLoad
        player.OnLoad = function(inst, data)
            old_OnLoad(inst, data)
            --@PRINT: print(modName, "data.kaachievementmanager", data.kaachievementmanager)

            if data.kaachievementmanager then
                --@PRINT: print("completed_Time_firstnight", data.kaachievementmanager.completed_Time_firstnight)
            end

            --@PRINT: print(modName, "data.kaAchievementManager", data.kaAchievementManager)

            if data.kaAchievementManager then
                --@PRINT: print("completed_Time_firstnight", data.kaAchievementManager.completed_Time_firstnight)
            end

            local manager = player.components.kaachievementmanager
            if data.kaAchievementManager and manager and manager.Merge then
                manager:Merge(data.kaAchievementManager)
            end

            -- Hotfix for wilson1 and wilson2
            -- Reset wilson1 and wilson2 trophy states if it was completed before timestamp 1683427080 (6 May @ 7:38pm PDT).
            -- The wilson1 and wilson2 trophies was replaced with new trophy rules at that time.
            local completedVarName = _G.GetCompletedVarName("Character", "wilson1")
            local completedState = manager[completedVarName]
            if completedState and
               completedState.irl and
               type(completedState.irl) == "number" and
               completedState.irl < 1683427080 then
                manager[completedVarName] = nil
                manager:DoAchieve({category=categoryName, name="wilson1"}, {"hasBecameLunarOrShadowAllegiance"})
            end
            completedVarName = _G.GetCompletedVarName("Character", "wilson2")
            completedState = manager[completedVarName]
            if completedState and
               completedState.irl and
               type(completedState.irl) == "number" and
               completedState.irl < 1683427080 then
                manager[completedVarName] = nil
                manager:DoAchieve({category=categoryName, name="wilson2"}, {"hasPutItemInBeard"})
            end


            -- For bad server_temp saving clean-up.
            local save_file_name = string.format("server_temp/kaachievementmanager_%s", player.userid)
            _G.EraseFiles(nil, {save_file_name})


            -- if not _G.TheNet:GetIsClient() then
            --     if manager.completed_Time_firstnight == nil then
            --         @PRINT: print(modName, "manager.completed_Time_firstnight == nil", "Try retrieving player data from previous save...")
            --         _G.KaLoadPlayerData(player)
            --     else
            --         @PRINT: print(modName, "manager.completed_Time_firstnight ~= nil", "Looks good!")
            --     end
            -- end
        end
    end

    for i,categoryName in ipairs(_G.KAACHIEVEMENT.CATEGORIES) do
        -- Call RegisterXxxxAchievementEntries()
        local func_name = string.format("Register%sAchievements", _G.FirstToUpper(string.lower(categoryName)))
        if _G[func_name] then
            _G[func_name](inst)
        end
    end
end)

-- AddPrefabPostInit("world", function(world)
AddPrefabPostInit("world", function(world)
    world:ListenForEvent("ms_playerdespawn", function(player)
        --@PRINT: print(modName, "ms_playerdespawn")
        _G.KaSavePlayerData(player)
    end)

    world:ListenForEvent("ms_save", function(inst)
        --@PRINT: print(modName, "ms_save")
        for i,player in ipairs(_G.AllPlayers) do
            _G.KaSavePlayerData(player)
        end
    end)
end)

-- inject the saving code in SerializeUserSession().
local old_SerializeUserSession = _G.SerializeUserSession
_G.SerializeUserSession = function(player, isnewspawn)
    if _G.TheNet:GetIsClient() then
        -- For saving user data in client
        --@PRINT: print(modName, player, isnewspawn, _G.TheWorld.net, "SerializeUserSession(): Try saving trophy data in client.")
        -- We need TheWorld.net for masterSessionId for saving
        if _G.TheWorld.net then
            local save_now = true
            _G.KaUnifiedClientSave(player, save_now)
        else
            --@PRINT: print(modName, "SerializeUserSession(): TheWorld.net is nil. Skip saving.")
        end
    else
        -- Save player data in server_temp
        _G.KaSavePlayerData(player)
    end

    old_SerializeUserSession(player, isnewspawn)
end


-- For debugging.
if _G.TheNet:GetIsClient() then
    _G.TheInput:AddKeyHandler(_G.KaAchievementKeyHandler)
end

-- Inject DoInit in PlayerStatusScreen.
local old_DoInit = PlayerStatusScreen.DoInit
function PlayerStatusScreen:DoInit(ClientObjs, ...)
    old_DoInit(self, ClientObjs, ...)

    if ClientObjs == nil then
        ClientObjs = _G.TheNet:GetClientTable() or {}
    end

    self.kaachievement_buttons = {}
    for _,playerListing in ipairs(self.player_widgets) do
        for _,client in ipairs(ClientObjs) do
            if playerListing.userid == client.userid and ((not playerListing.ishost) or _G.TheNet:GetServerIsClientHosted()) then
                local button = self.kaachievement_buttons[playerListing.userid]

                if button == nil then
                    button = playerListing:AddChild(ImageButton("images/achievementsimages/achievements_buttons.xml", "achievements_buttons_trophy1.tex"))
                end

                button:SetNormalScale(.5,.5)
                button:SetFocusScale(.6,.6)
                button:SetOnClick(function()
                    self:Close()
                    _G.PushAchievementScreen(playerListing.userid)
                end)

                local player = _G.UserToPlayer(playerListing.userid)
                local playerName = tostring(player and player.name or playerListing.userid)
                -- button:SetHoverText(_G.STRINGS.ACCOMPLISHMENTS.UI.ACHIEVEMENT_BUTTON .. ": " .. playerName, {font = NEWFONT_OUTLINE, size = 24, offset_x = 0, offset_y = 30, colour = WHITE})
                button:SetPosition(-306,-13) -- Put it at the bottom right of the player badge.
                -- button:SetPosition(377,5) -- Don't use this. It's on the right which covers the scroll bar.
                button:Hide()

                self.kaachievement_buttons[playerListing.userid] = button

                playerListing.kaAchievementShowTrophyButton = button
            end
        end
    end

    self.kaAchievementRebuild = true
end

-- Inject OnUpdate in PlayerStatusScreen.
local old_PlayerStatusScreen_OnUpdate = PlayerStatusScreen.OnUpdate
function PlayerStatusScreen:OnUpdate(dt, ...)
    old_PlayerStatusScreen_OnUpdate(self, dt, ...)

    if not self.kaAchievementRebuild then return end

    self.kaAchievementRebuild = false

    if self.scroll_list ~= nil then
        local ClientObjs = _G.TheNet:GetClientTable() or {}

        for _,playerListing in ipairs(self.player_widgets) do
            local button = playerListing.kaAchievementShowTrophyButton
            if button then
                button:Show()
            end
        end
    end
end

-- Hijack Klei's achievement helper function.
local old_AwardPlayerAchievement = _G.AwardPlayerAchievement
_G.AwardPlayerAchievement = function(name, player)
    old_AwardPlayerAchievement(name, player)
end


-- chatline.lua, chathistory.lua
local maxChatTypes = 0
local ChatTypes = _G.ChatTypes
local ChatHistory = _G.ChatHistory
for k,v in pairs(ChatTypes) do
    if v > maxChatTypes then maxChatTypes = v end
end
ChatTypes.TrophyAnnouncement       = maxChatTypes + 1
ChatTypes.TrophyStatusAnnouncement = ChatTypes.TrophyAnnouncement + 1

_G.NoWordFilterForChatType[ChatTypes.TrophyAnnouncement]       = false
_G.NoWordFilterForChatType[ChatTypes.TrophyStatusAnnouncement] = false

AddClassPostConstruct("widgets/redux/chatline", require("kaachievement_utils/chatline_classpostconstruct"))
AddClassPostConstruct("widgets/redux/lobbychatline", require("kaachievement_utils/lobbychatline_classpostconstruct"))

ChatHistory.OnTrophyAnnouncement = function(self, sender_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    if self.join_server then return end
    -- AddToHistory(type, sender_userid, sender_netid, sender_name, message, colour, icondata, whisper, localonly, text_filter_context)
    self:AddToHistory(ChatTypes.TrophyAnnouncement, sender_userid, sender_netid, sender_name, "<Trophy Announcement Message>", user_colour, trophy_packet_json_str)
end

ChatHistory.OnTrophyStatusAnnouncement = function(self, sender_name, user_colour, trophy_packet_json_str, sender_userid, sender_netid)
    if self.join_server then return end
    -- AddToHistory(type, sender_userid, sender_netid, sender_name, message, colour, icondata, whisper, localonly, text_filter_context)
    self:AddToHistory(ChatTypes.TrophyStatusAnnouncement, sender_userid, sender_netid, sender_name, "<Trophy Status Announcement Message>", user_colour, trophy_packet_json_str)
end

_G.ANNOUNCEMENT_ICONS["trophy"] = { atlas = "images/achievementsimages/achievements_buttons.xml", texture = "achievements_buttons_showall.tex" }


-- Register functions for debug.
modimport("scripts/kaachievement_utils/moddebug")

--@PRINT: print(modName, "Loaded modmain.lua")
