require("init/achievements_strings")

local KaAchievementsPanel = require("widgets/kaachievementspanel")
local Screen              = require("widgets/screen")
local TEMPLATES           = require("widgets/redux/templates")
local Text                = require("widgets/text")
local PlayerBadge         = require("widgets/playerbadge")
local Widget              = require("widgets/widget")

-- Class KaAchievementsPopup.
local KaAchievementsPopup = Class(Screen, function(self, session_identifier, userid)
    Screen._ctor(self, "KaAchievementsPopup")
    self.session_identifier = session_identifier

    self:DoInit(userid)

    self.default_focus = self.achievements
end)

-- KaAchievementsPopup:DoInit(userid)
function KaAchievementsPopup:DoInit(userid)
    self.root = self:AddChild(TEMPLATES.ScreenRoot())
    self.bg = self.root:AddChild(TEMPLATES.BackgroundTint(0.75)) -- Set the background transparency.

    if not TheInput:ControllerAttached() then
        self.back_button = self.root:AddChild(TEMPLATES.BackButton(
                function()
                    self:_Close()
                end
            ))
    end

    -- Flags and placeholder header
    --[[
    self.level_text = self.root:AddChild(Text(HEADERFONT, 28, STRINGS.ACCOMPLISHMENTS.UI.HEADER, UICOLOURS.HIGHLIGHT_GOLD))
    self.level_text:SetPosition(0, 270)
    local w,h  = self.level_text:GetRegionSize()

    self.badge = self.root:AddChild(TEMPLATES.FestivalNumberBadge(FESTIVAL_EVENTS.QUAGMIRE))
    self.badge:SetRank(97)
    self.badge:SetScale(0.85)
    self.badge.num:SetSize(30/0.85)
    self.badge:SetPosition(w/2 + 35, 275)

    self.badge2 = self.root:AddChild(TEMPLATES.FestivalNumberBadge(FESTIVAL_EVENTS.LAVAARENA))
    self.badge2:SetRank(10)
    self.badge2.num:SetSize(30)
    self.badge2:SetPosition(-w/2 -40, 270)
    --]]

    self.achievements = self.root:AddChild(KaAchievementsPanel(self.session_identifier, userid))
    self.achievements:SetPosition(0, -30)

    for _,client in ipairs(TheNet:GetClientTable() or {}) do
        if userid == client.userid and ((client.performance == nil) or _G.TheNet:GetServerIsClientHosted()) then
            local player_head = self.root:AddChild(Widget("player_head"))
            player_head:SetPosition(-520,0)

            player_head.badge = player_head:AddChild(PlayerBadge("", DEFAULT_PLAYER_COLOUR, false, 0))
            player_head.badge:SetScale(1)
            player_head.badge:SetPosition(0,0)
            player_head.badge:Set(client.prefab or "", client.colour or DEFAULT_PLAYER_COLOUR, false, client.userflags or 0, client.base_skin)
            player_head.badge:Show()

            player_head.name = player_head:AddChild(Text(UIFONT, 35, ""))
            player_head.name._align = { maxwidth = 200, maxchars = 36 }
            player_head.name:SetTruncatedString(client.name, player_head.name._align.maxwidth, player_head.name._align.maxchars, true)
            local w, h = player_head.name:GetRegionSize()
            player_head.name:SetScale(1)
            player_head.name:SetPosition(0,-72)
            player_head.name:SetColour(unpack(client.colour or DEFAULT_PLAYER_COLOUR))
            player_head.name:SetHAlign(ANCHOR_MIDDLE)

            player_head.title = player_head:AddChild(Text(UIFONT, 35, ""))
            player_head.title._align = { maxwidth = 200, maxchars = 36 }
            player_head.title:SetTruncatedString("The Baby", player_head.title._align.maxwidth, player_head.title._align.maxchars, true)
            local w, h = player_head.title:GetRegionSize()
            player_head.title:SetScale(0.95)
            player_head.title:SetPosition(0,62)
            player_head.title:SetColour(unpack(client.colour or DEFAULT_PLAYER_COLOUR))
            player_head.title:SetHAlign(ANCHOR_MIDDLE)

            self.player_head = player_head
            break
        end
    end
end

-- KaAchievementsPopup:OnControl()
function KaAchievementsPopup:OnControl(control, down)
    if KaAchievementsPopup._base.OnControl(self, control, down) then return true end

    if not down and control == CONTROL_CANCEL then
        self:_Close()
        return true
    end
end

-- KaAchievementsPopup:GetHelpText()
function KaAchievementsPopup:GetHelpText()
    local controller_id = TheInput:GetControllerID()
    local t = {}

    table.insert(t, TheInput:GetLocalizedControl(controller_id, CONTROL_CANCEL) .. " " .. STRINGS.UI.SERVERLISTINGSCREEN.BACK)

    return table.concat(t, "  ")
end

-- KaAchievementsPopup:_Close()
function KaAchievementsPopup:_Close()
    TheFrontEnd:PopScreen()
end

return KaAchievementsPopup
