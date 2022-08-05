-- Mod Dependencies.
local _G        = GLOBAL
local require   = _G.require
local dumptable = _G.dumptable
local modName   = "KaAchievement"

require("kaachievement_utils/strings")
if GetModConfigData("lang") ~= "en" then
    _G.STRINGS.ACCOMPLISHMENTS = require("kaachievement_utils/strings_" .. GetModConfigData("lang")).ACCOMPLISHMENTS
end

_G.TheKaAchievementLoader = nil
require("kaachievement_utils/utils")
_G.TheKaAchievementLoader = _G.GetKaAchievementLoader()

require("kaachievement_utils/rpc")

local PlayerStatusScreen  = require("screens/playerstatusscreen")
local ImageButton         = require("widgets/imagebutton")
local Text                = require("widgets/text")

-- Mod Assets.
Assets =
{
    Asset("IMAGE", "images/achievementsimages/achievements_images.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_images.xml"),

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
            player:AddComponent("kaAchievementManager")
        end

        PatchRerollFunctions(player)
    end

    for i,categoryName in ipairs(_G.KAACHIEVEMENT.CATEGORIES) do
        -- Call RegisterXxxxAchievementEntries()
        _G["Register" .. _G.FirstToUpper(string.lower(categoryName)) .. "Achievements"](inst)
    end
end)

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

                button:SetNormalScale(.7,.7)
                button:SetFocusScale(.8,.8)
                button:SetOnClick(function()
                    self:Close()
                    _G.PushAchievementScreen(playerListing.userid)
                end)

                local player = _G.UserToPlayer(playerListing.userid)
                local playerName = player and player.name or playerListing.userid
                button:SetHoverText(_G.STRINGS.ACCOMPLISHMENTS.UI.ACHIEVEMENT_BUTTON .. ": " .. playerName, {font = NEWFONT_OUTLINE, size = 24, offset_x = 0, offset_y = 30, colour = WHITE})
                button:SetPosition(377,5)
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

-- Register functions for debug.
modimport("scripts/kaachievement_utils/moddebug")

local supportedLangs =
{
    zht = true,
    kr = true,
}

local langCode = _G.LanguageTranslator.defaultlang

if langCode ~= nil and supportedLangs[langCode] then
    -- Recursive function to process table structure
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

    _G.LanguageTranslator.languages[langCode] = {}
    LinearizeTable("STRINGS", require("kaachievement_utils/strings_" .. langCode), _G.LanguageTranslator.languages[langCode])
end

print(modName, "Loaded modclientmain.lua")
