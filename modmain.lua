-- Mod Dependencies.
local _G        = GLOBAL
local require   = _G.require
local dumptable = _G.dumptable
local modname   = "KaAchievement"

require("init/achievements_strings")
require("init/kaachievementconstants")
require("init/rpc")

local KaAchievementsPopup = require("screens/kaachievementspopup");
local PlayerStatusScreen  = require("screens/playerstatusscreen")
local ImageButton         = require("widgets/imagebutton")
local Text                = require("widgets/text")

-- Mod Assets.
Assets =
{
    Asset("IMAGE", "images/achievementsimages/achievementsimages.tex"),
    Asset("ATLAS", "images/achievementsimages/achievementsimages.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_buttons.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_buttons.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg_black.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg_black.xml"),
}

-- Import all achievement files
for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
    -- require("achievements/achievements_xxxx")
    require("achievements/achievements_" .. string.lower(categoryName))
end

-- RegisterAchievementEntriesWithBundle(bundle)
local function RegisterAchievementEntriesWithBundle(bundle)
    for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
        -- Call RegisterXxxxAchievementEntries()
        _G["Register" .. _G.FirstToUpper(string.lower(categoryName)) .. "Achievements"](bundle)
    end
end

-- AddPlayerPostInit(...)
AddPlayerPostInit(function(player)
    if player.kaAchievementData == nil then player.kaAchievementData = {} end

    if _G.TheNet:GetIsClient() then
        -- Client only.
        player.IsIntegratedBackpackOpen = function(self)
            local backpack = self.replica.inventory:GetOverflowContainer()
            return _G.Profile:GetIntegratedBackpack() and backpack and backpack._isopen or false
        end
    else
        -- Server only.
        player:AddComponent("kaAchievementManager")
    end

    RegisterAchievementEntriesWithBundle({player=player})

    -- Save the data before reroll-ed
    local old_SaveForReroll = player.SaveForReroll
    player.SaveForReroll = function(inst)
        local data = old_SaveForReroll(inst) or {}
        data.kaAchievementManager = inst.components.kaAchievementManager ~= nil and inst.components.kaAchievementManager:OnSave() or nil
        return _G.next(data) ~= nil and data or nil
    end

    -- Load the data back after reroll-ed
    local old_LoadForReroll = player.LoadForReroll
    player.LoadForReroll = function(inst, data)
        old_LoadForReroll(inst, data)
        if data.kaAchievementManager ~= nil and inst.components.kaAchievementManager ~= nil then
            inst.components.kaAchievementManager:OnLoad(data.kaAchievementManager)
        end
    end
end)

-- AddPrefabPostInit("world", ...)
AddPrefabPostInit("world", function(world)
    RegisterAchievementEntriesWithBundle({world=world})
end)

-- AddPrefabPostInitAny(...)
AddPrefabPostInitAny(function(inst)
    -- Farm seeds
    if inst:HasTag("farm_plant") then
        RegisterAchievementEntriesWithBundle({seed=inst})
    end

    if inst.prefab == "walrus" then
        inst:ListenForEvent("attacked", function(inst, data)
            if inst.components.health and inst.components.health:IsDead() and data.attacker then
                data.victim = inst
                data.attacker:PushEvent("ka_KilledOther", data)
            end
        end)
    elseif inst.prefab == "powcake" then
        RegisterAchievementEntriesWithBundle({powcake=inst})
    end
end)

-- @Todo: Rename to something special to avoid being accidentally accessed by other mods
_G.controls = nil  -- For debugging in-game pop-up screen

-- AddClassPostConstruct("widgets/controls", ...)
AddClassPostConstruct("widgets/controls", function(inst)
    local KaAchievementsNotifPopUp = require("widgets/kaachievementsnotifpopup")
    inst.kaAchievementsNotifPopUp = inst.bottom_root:AddChild(KaAchievementsNotifPopUp(_G.ThePlayer))
    _G.controls = inst
end)

-- function PushAchievementScreen()
local function PushAchievementScreen(userid)
    local ThePlayer = _G.ThePlayer
    local TheWorld = _G.TheWorld
    local TheFrontEnd = _G.TheFrontEnd
    if ThePlayer and TheWorld and TheFrontEnd then
        _G.KaUnifiedClientSave(ThePlayer);

        if TheFrontEnd.achievementScreen then
            TheFrontEnd:PopScreen(TheFrontEnd.achievementScreen)
            TheFrontEnd.achievementScreen = nil
        end

        TheFrontEnd.achievementScreen = KaAchievementsPopup(TheWorld.net.components.shardstate:GetMasterSessionId(), userid or ThePlayer.userid);
        TheFrontEnd:PushScreen(TheFrontEnd.achievementScreen);
    end
end

-- function KeyHandler(key, down)
-- For debugging in-game pop-up screen
function KeyHandler(key, down)
    if down then
        if _G.controls then
            if key == _G.KEY_F1 then
                _G.controls.kaAchievementsNotifPopUp:FadeIn()
            elseif key == _G.KEY_F2 then
                _G.controls.kaAchievementsNotifPopUp:FadeOut()
            elseif key == _G.KEY_F4 then
                PushAchievementScreen()
            end
        end
    end
end

-- For debugging in-game pop-up screen
_G.TheInput:AddKeyHandler(KeyHandler)

-- Inject DoInit in PlayerStatusScreen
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

                button:SetNormalScale(.7,.7)
                button:SetFocusScale(.8,.8)
                button:SetOnClick(function()
                    self:Close()
                    PushAchievementScreen(playerListing.userid)
                end)
                button:SetHoverText(_G.STRINGS.ACCOMPLISHMENTS.UI.ACHIEVEMENT_BUTTON .. ": " .. playerListing.userid, {font = NEWFONT_OUTLINE, size = 24, offset_x = 0, offset_y = 30, colour = WHITE})
                button:SetPosition(377,5)
                button:Hide()

                self.kaachievement_buttons[playerListing.userid] = button

                playerListing.kaAchievementShowTrophyButton = button
            end
        end
    end

    self.kaAchievementRebuild = true
end

-- Inject OnUpdate in PlayerStatusScreen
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

-- Register functions for debug
modimport("moddebug.lua")
