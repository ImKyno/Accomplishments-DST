local Widget = require "widgets/widget"
local Image = require "widgets/image"
local Text = require "widgets/text"
local easing = require "easing"

local scale = 1
local fade_pos = Vector3(0, 0)
local pop_alpha = 1.0
local fade_alpha = 0

-- Class KaAchievementsNotifPopUp
local KaAchievementsNotifPopUp = Class(Widget, function(self, player, data)
    Widget._ctor(self, "KaAchievementsNotifPopUp")

    self.player = player

    self.root = self:AddChild(Widget("ROOT"))
    self.root:SetVAnchor(ANCHOR_BOTTOM)
    self.root:SetHAnchor(ANCHOR_MIDDLE)
    self.root:SetScaleMode(SCALEMODE_PROPORTIONAL)

    self.root:SetCanFadeAlpha(true)
    self.alpha = pop_alpha

    -- Adai: ImageButton will have a stupid clicking sound and the button-down animation.
    --       Instead use Image and maybe TheInput:IsMouseDown(MOUSEBUTTON_LEFT) to detect mouse event.
    local rect_w, rect_h = 429 * scale, 104 * scale
    self.rect = self.root:AddChild(Image("images/achievementsimages/achievements_bg_black.xml", "achievements_bg_black.tex"))
    self.rect:ScaleToSize(rect_w, rect_h)
    self.rect:SetTint(0,0,0,0.8)
    self.rect:SetPosition(0,0)

    local icon_size = 60 * scale
    local icon_padding = (rect_h - icon_size)/2
    local icon_x = -rect_w/2 + icon_size/2 + icon_padding
    self.icon = self.root:AddChild(Image("images/achievementsimages/achievementsimages.xml", "achievements_locked.tex"))
    self.icon:ScaleToSize(icon_size,icon_size)
    self.icon:SetPosition(icon_x,0)

    local desc_w = rect_w - rect_h
    local desc_x = rect_h/2
    self.name = self.root:AddChild(Text(HEADERFONT, 23*scale, ""))
    self.name:SetColour(UICOLOURS.GOLD_FOCUS)
    self.name:SetRegionSize(desc_w, 23*scale)
    self.name:SetHAlign(ANCHOR_LEFT)
    self.name:SetPosition(desc_x, 11*scale)

    self.desc = self.root:AddChild(Text(CHATFONT, 23*scale, ""))
    self.desc:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
    self.desc:SetRegionSize(desc_w, 33*scale)
    self.desc:SetHAlign(ANCHOR_LEFT)
    self.desc:EnableWordWrap(true)
    self.desc:SetPosition(desc_x, -14*scale)

    -- Set self.data and update icon and text
    self:SetData(data or {category="activity", name="bunnyfollower"})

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

    self:Hide()
    -- self:StartUpdating() -- To trigger self:OnUpdate(). Use self:StopUpdating() to stop.
end)

-- function KaAchievementsNotifPopUp:SetData(data)
function KaAchievementsNotifPopUp:SetData(data)
    self.icon:SetTexture("images/achievementsimages/achievementsimages.xml",
                         string.format("achievements_%s_%s.tex", data.category, data.name),
                         "achievements_empty.tex")
    self.name:SetString(STRINGS.ACCOMPLISHMENTS[string.upper(data.category)][string.upper(data.name) .. "_TITLE"])
    -- We don't show the detail of the achievement here.
    -- self.desc:SetString(STRINGS.ACCOMPLISHMENTS[string.upper(data.category)][string.upper(data.name) .. "_DESC"])
    self.desc:SetString(STRINGS.ACCOMPLISHMENTS.UI.UNLOCKED)
end

-- function KaAchievementsNotifPopUp:OnUpdate(_dt)
function KaAchievementsNotifPopUp:OnUpdate(_dt)
    if TheNet:IsServerPaused() then return end

    if TheInput:IsMouseDown(MOUSEBUTTON_LEFT) then
        -- @Todo: Fade it out when user click on it.
    end

    modprint("OnUpdate()")
end

-- @Todo: Use OnUpdate() to do the animation for dynamic target position instead.
-- function KaAchievementsNotifPopUp:GetTargetPosition()
function KaAchievementsNotifPopUp:GetTargetPosition()
    return self.player and
           self.player.IsIntegratedBackpackOpen and
           self.player:IsIntegratedBackpackOpen() and
           Vector3(0, 190 * scale) or
           Vector3(0, 150 * scale)
end

-- function KaAchievementsNotifPopUp:Fade(fade_time, alpha, pos, ease_fn)
function KaAchievementsNotifPopUp:Fade(fade_time, alpha, stay, ease_fn)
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
            if not stay then
                local pos = self:GetTargetPosition()
                self.root:SetPosition(ease_fn(erode_amount, cur_pos.x, pos.x-cur_pos.x, 1),
                                      ease_fn(erode_amount, cur_pos.y, pos.y-cur_pos.y, 1))
            end
            self.alpha = ease_fn(erode_amount, self.alpha, alpha-self.alpha, 1)
            self:SetFadeAlpha(self.alpha)
            ticks = ticks + 1
            Yield()
        end

        if not stay then
            local pos = self:GetTargetPosition()
            self.root:SetPosition(pos.x, pos.y)
        end
        self.alpha = alpha
        self:SetFadeAlpha(self.alpha)
        self.task = nil

        if self.alpha == 0 then
            self:Hide()
        end
    end)
end

-- function KaAchievementsNotifPopUp:FadeIn(data, fadeOutDelay)
function KaAchievementsNotifPopUp:FadeIn(data, fadeOutDelay)
    if data then
        self:SetData(data)
    end

    self.root:SetPosition(fade_pos.x, fade_pos.y)
    self.alpha = fade_alpha
    self:SetFadeAlpha(self.alpha)

    self:Show()

    self:Fade(1, pop_alpha, false, easing.outQuad)

    -- @Todo: Change to whatever sound you would like to use.
    if TheFocalPoint and TheFocalPoint.SoundEmitter then
        TheFocalPoint:DoTaskInTime(0.6, function()
            TheFocalPoint.SoundEmitter:PlaySound("dontstarve/common/shrine/shrine_final")
        end)
    end

    if fadeOutDelay then
        TheFocalPoint:DoTaskInTime(fadeOutDelay, function()
            self:FadeOut()
        end)
    end
end

-- function KaAchievementsNotifPopUp:FadeOut()
function KaAchievementsNotifPopUp:FadeOut()
    self:Fade(1, fade_alpha, true, easing.linear)
end

return KaAchievementsNotifPopUp
