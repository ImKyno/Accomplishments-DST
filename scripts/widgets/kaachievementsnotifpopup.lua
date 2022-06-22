local Widget = require "widgets/widget"
local Image = require "widgets/image"
local Text = require "widgets/text"
local easing = require "easing"

local scale = 1
local pop_pos = Vector3(0, 150 * scale) -- @Todo: Set y offset to 190 if backpack is integrated at the bottom
local fade_pos = Vector3(0, 0)
local pop_alpha = 1.0
local fade_alpha = 0

-- @Todo: Make data a parameter to be passed in
local data =
{
    achievement_title = "The Final Act",
    achievement_desc  = "Accomplishment Unlocked!",
}

local KaAchievementsNotifPopUp = Class(Widget, function(self)
    Widget._ctor(self, "KaAchievementsNotifPopUp")

    self.root = self:AddChild(Widget("ROOT"))
    self.root:SetVAnchor(ANCHOR_BOTTOM)
    self.root:SetHAnchor(ANCHOR_MIDDLE)
    self.root:SetScaleMode(SCALEMODE_PROPORTIONAL)
    self.root:SetPosition(pop_pos.x, pop_pos.y)

    self.root:SetCanFadeAlpha(true)
    self.alpha = pop_alpha

    -- Adai: ImageButton will have a stupid clicking sound and the button-down animation.
    --       Instead use Image and maybe TheInput:IsMouseDown(MOUSEBUTTON_LEFT) to detect mouse event.
    local rect_w, rect_h = 330 * scale, 80 * scale
    self.rect = self.root:AddChild(Image("images/global.xml", "square.tex"))
    self.rect:ScaleToSize(rect_w, rect_h)
    self.rect:SetTint(0,0,0,0.8)
    self.rect:SetPosition(0,0)

    local icon_size = 60 * scale
    local icon_padding = (rect_h - icon_size)/2
    local icon_x = -rect_w/2 + icon_size/2 + icon_padding
    self.icon = self.root:AddChild(Image("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", "achievement_locked.tex"))
    self.icon:ScaleToSize(icon_size,icon_size)
    self.icon:SetPosition(icon_x,0)
    self.icon:SetTexture("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", "wilson_victory.tex")

    local desc_w = rect_w - rect_h
    local desc_x = rect_h/2
    self.name = self.root:AddChild(Text(HEADERFONT, 23*scale, ""))
    self.name:SetColour(UICOLOURS.GOLD_FOCUS)
    self.name:SetRegionSize(desc_w, 23*scale)
    self.name:SetHAlign(ANCHOR_LEFT)
    self.name:SetPosition(desc_x, 11*scale)
    self.name:SetString(data.achievement_title)

    self.desc = self.root:AddChild(Text(CHATFONT, 23*scale, ""))
    self.desc:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
    self.desc:SetRegionSize(desc_w, 33*scale)
    self.desc:SetHAlign(ANCHOR_LEFT)
    self.desc:EnableWordWrap(true)
    self.desc:SetPosition(desc_x, -14*scale)
    self.desc:SetString(data.achievement_desc)

    if false then
        self.name_shadow = self.root:AddChild(Image("images/global.xml", "square.tex"))
        self.name_shadow:ScaleToSize(self.name:GetRegionSize())
        self.name_shadow:SetTint(1,0,0,0.2)
        self.name_shadow:SetPosition(self.name:GetPosition())

        self.desc_shadow = self.root:AddChild(Image("images/global.xml", "square.tex"))
        self.desc_shadow:ScaleToSize(self.desc:GetRegionSize())
        self.desc_shadow:SetTint(0,1,0,0.2)
        self.desc_shadow:SetPosition(self.desc:GetPosition())
    end

    -- self:StartUpdating() -- To trigger self:OnUpdate(). Use self:StopUpdating() to stop.
end)

function KaAchievementsNotifPopUp:OnUpdate(_dt)
    if TheNet:IsServerPaused() then return end

    if TheInput:IsMouseDown(MOUSEBUTTON_LEFT) then
        -- @Todo: Fade it out when user click on it.
    end

    modprint("OnUpdate()")
end

function KaAchievementsNotifPopUp:Fade(fade_time, alpha, pos, ease_fn)
    if self.task then
        KillThread(self.task)
        self.task = nil
    end

    local time_to_fade = fade_time or 1
    local tick_time = TheSim:GetTickTime()
    local ease_fn = ease_fn or easing.linear -- https://easings.net/
    local cur_pos = self.root:GetPosition()

    self.task = self.inst:StartThread(function()
        local ticks = 0
        while ticks * tick_time < time_to_fade do
            local erode_amount = ticks * tick_time / time_to_fade
            if pos then
                self.root:SetPosition(ease_fn(erode_amount, cur_pos.x, pos.x-cur_pos.x, 1),
                                      ease_fn(erode_amount, cur_pos.y, pos.y-cur_pos.y, 1))
            end
            self.alpha = ease_fn(erode_amount, self.alpha, alpha-self.alpha, 1)
            self:SetFadeAlpha(self.alpha)
            ticks = ticks + 1
            Yield()
        end

        if pos then
            self.root:SetPosition(pos.x, pos.y)
        end
        self.alpha = alpha
        self:SetFadeAlpha(self.alpha)
        self.task = nil
    end)
end

function KaAchievementsNotifPopUp:FadeIn()
    self.root:SetPosition(fade_pos.x, fade_pos.y)
    self.alpha = fade_alpha
    self:SetFadeAlpha(self.alpha)

    self:Fade(1, pop_alpha, pop_pos, easing.outQuad)

    -- @Todo: Change to whatever sound you would like to use.
    if ThePlayer and ThePlayer.SoundEmitter then
        ThePlayer.SoundEmitter:PlaySound("dontstarve/wilson/equip_item_gold")
        ThePlayer:DoTaskInTime(0.8, function()
            ThePlayer.SoundEmitter:PlaySound("summerevent/plaza/ringing")
        end)
    end
end

function KaAchievementsNotifPopUp:FadeOut()
    self:Fade(1, fade_alpha, nil, easing.linear)
end

return KaAchievementsNotifPopUp
