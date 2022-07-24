require("kaachievement_utils/utils")

local Widget      = require("widgets/widget")
local TEMPLATES   = require("widgets/redux/templates")
local ImageButton = require("widgets/imagebutton")
local Text        = require("widgets/text")

local modname     = "KaAchievement"
local screenname  = modname

local function CreateCheckBox(labeltext, hovertext, onclicked, checked)
    local wdg = Widget("labelbutton")

    local text_width         = 120
    local height             = 36
    local checkbox_size      = 50
    local real_checkbox_size = checkbox_size * 0.5
    local spacing            = 0
    local font_size          = 20
    local padding_x          = 10
    local padding_y          = 5
    local total_width        = text_width + real_checkbox_size + 3*padding_x
    local total_offset       = -total_width/2
    local bg_w               = total_width
    local bg_h               = height + padding_y

    wdg.label = wdg:AddChild(Text(CHATFONT, font_size, labeltext))
    wdg.label:SetPosition(padding_x+real_checkbox_size+padding_x+text_width/2+total_offset, 0)
    wdg.label:SetRegionSize(text_width, height)
    wdg.label:SetHAlign(ANCHOR_LEFT)
    wdg.label:SetColour(UICOLOURS.GOLD_UNIMPORTANT)

    wdg.button = wdg:AddChild(TEMPLATES.StandardCheckbox(onclicked, checkbox_size, checked))
    wdg.button:SetPosition(padding_x+real_checkbox_size/2+total_offset, 0)

    wdg.bg = wdg:AddChild(TEMPLATES.ListItemBackground(bg_w, bg_h))
    wdg.bg:SetPosition(bg_w/2+total_offset, 0)
    wdg.bg:MoveToBack()

    wdg.focus_forward = wdg.button
    wdg.checked = checked

    wdg:SetHoverText(hovertext,
        {
            font = NEWFONT_OUTLINE,
            offset_y = 60,
        })
    return wdg
end

-- Class KaAchievementsPanelSetting
local KaAchievementsPanelSetting = Class(Widget, function(self, panel)
    Widget._ctor(self, "KaAchievementsPanelSetting")

    self.root = self:AddChild(Widget("root"))

    local dialog_w = 150
    local dialog_h = 200

    self.dialog = self.root:AddChild(TEMPLATES.RectangleWindow(dialog_w, dialog_h))
    local r,g,b,a = unpack(UICOLOURS.BROWN_DARK)
    self.dialog:SetBackgroundTint(r,g,b,a)
    self.dialog:SetPosition(0,0)
    -- self.dialog.top:Hide() -- top crown

    -- self.check = self.root:AddChild(Image("images/frontend_redux.xml", "accountitem_frame_arrow.tex"))
    -- self.check:ScaleToSize(20, 20)
    -- self.check:SetPosition(0, 0)

    self.cboxShowTimeStamp = self.root:AddChild(
        CreateCheckBox(
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_TIME,
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_TIME_HOVER,
            function() return self.cboxShowTimeStamp:OnClick() end,
            not panel.settings.hideTime))  -- Default checked status

    self.cboxShowTimeStamp.OnClick = function(self)
        self.checked = not self.checked
        panel.settings.hideTime = not self.checked
        panel.grid:RefreshView()
        return self.checked
    end

    self.cboxShowTimeStamp:SetPosition(0, 60)


    self.cboxShowCounter = self.root:AddChild(
        CreateCheckBox(
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_COUNTER,
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_COUNTER_HOVER,
            function() return self.cboxShowCounter:OnClick() end,
            not panel.settings.hideCounter))  -- Default checked status

    self.cboxShowCounter.OnClick = function(self)
        self.checked = not self.checked
        panel.settings.hideCounter = not self.checked
        panel.grid:RefreshView()
        return self.checked
    end

    self.cboxShowCounter:SetPosition(0, 10)
end)

return KaAchievementsPanelSetting
