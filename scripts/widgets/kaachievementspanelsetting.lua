require("kaachievement_utils/utils")

local Widget      = require("widgets/widget")
local TEMPLATES   = require("widgets/redux/templates")
local Image       = require("widgets/image")
local ImageButton = require("widgets/imagebutton")
local Text        = require("widgets/text")

local modname     = "KaAchievement"
local filename    = "KaAchievementSettings"

local dialog_w           = 110
local dialog_h           = 0
local text_width         = 120
local height             = 36
local row_spacing        = 10
local divider_h          = 5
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

local function CreateTextSpinner(spinnerdata, selectedIndex)
    local w = TEMPLATES.StandardSpinner(spinnerdata, total_width, height*0.8, CHATFONT, font_size, nil, UICOLOURS.GOLD_UNIMPORTANT)
    w:SetSelectedIndex(selectedIndex)
    return w
end

local function CreateCheckBox(labeltext, hovertext, onclicked, checked)
    local wdg = Widget("labelbutton")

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

local function CreateDeleteButton(panel)
    local button =
        ImageButton("images/global_redux.xml",           -- atlas
                    "button_carny_square_normal.tex",    -- normal
                    "button_carny_square_hover.tex",     -- focus
                    "button_carny_square_disabled.tex",  -- disabled
                    "button_carny_square_down.tex",      -- down
                    "button_carny_square_down.tex")      -- selected

    button.overlay_image = button:AddChild(
        Image("images/achievementsimages/achievements_buttons.xml", "achievements_buttons_delete.tex"))
    button.overlay_image:SetScale(1.2)

    button:SetPosition(0, -60)
    button:SetScale(0.25)

    local function DeleteAccomplishment()
        local PopupDialogScreen = require("screens/redux/popupdialog")

        TheFrontEnd:PushScreen(
            PopupDialogScreen(STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.DELETE_TITLE,
                              STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.DELETE_DESC,
        {
            {
                text = STRINGS.UI.CONTROLSSCREEN.YES,
                cb = function()
                    SendModRPCToServer(GetModRPC(modname, "ResetServerData"), ThePlayer.userid)
                    TheFrontEnd:PopScreen()
                    panel:LoadAndBakePage()
                end
            },
            {
                text = STRINGS.UI.CONTROLSSCREEN.NO,
                cb = function()
                    TheFrontEnd:PopScreen()
                end
            }
        }))
    end

    if TheWorld then
        button:SetOnClick(DeleteAccomplishment)
    end

    return button
end

local function CreateDeleteWidget(labeltext, hovertext, panel)
    local wdg = Widget("labelbutton")

    wdg.label = wdg:AddChild(Text(CHATFONT, font_size, labeltext))
    wdg.label:SetPosition(padding_x+real_checkbox_size+padding_x+text_width/2+total_offset, 0)
    wdg.label:SetRegionSize(text_width, height)
    wdg.label:SetHAlign(ANCHOR_LEFT)
    wdg.label:SetColour(UICOLOURS.GOLD_UNIMPORTANT)

    wdg.button = wdg:AddChild(CreateDeleteButton(panel))
    wdg.button:SetPosition(padding_x+real_checkbox_size/2+total_offset, 0)

    wdg.bg = wdg:AddChild(TEMPLATES.ListItemBackground(bg_w, bg_h))
    wdg.bg:SetPosition(bg_w/2+total_offset, 0)
    wdg.bg:MoveToBack()

    wdg.focus_forward = wdg.button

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

    self:InitSettings()

    self.root = self:AddChild(Widget("root"))
    self.panel = panel

    self.dialog = self.root:AddChild(TEMPLATES.RectangleWindow(dialog_w, dialog_h))
    local r,g,b,a = unpack(UICOLOURS.BROWN_DARK)
    self.dialog:SetBackgroundTint(r,g,b,a)
    self.dialog:SetPosition(0,0)
    -- self.dialog.top:Hide() -- top crown

    self.group = self.root:AddChild(Widget("group"))
    local offset_h = 0

    -- Checkbox for timestamp
    self.cboxShowTimeStamp = self.group:AddChild(
        CreateCheckBox(
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_TIME,
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_TIME_HOVER,
            function() return self.cboxShowTimeStamp:OnClick() end,
            not self:ShouldHideTime()))  -- Default checked status

    self.cboxShowTimeStamp.OnClick = function(cbox)
        cbox.checked = not cbox.checked
        self:SetHideTime(not cbox.checked) -- Check means to show
        self.panel.grid:RefreshView()
        return cbox.checked
    end

    self.cboxShowTimeStamp:SetPosition(0, offset_h-0.5*height)
    offset_h = offset_h - height - row_spacing

    -- Checkbox for counter
    self.cboxShowCounter = self.group:AddChild(
        CreateCheckBox(
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_COUNTER,
            STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.SHOW_COUNTER_HOVER,
            function() return self.cboxShowCounter:OnClick() end,
            not self:ShouldHideCounter()))  -- Default checked status

    self.cboxShowCounter.OnClick = function(cbox)
        cbox.checked = not cbox.checked
        self:SetHideCounter(not cbox.checked) -- Check means to show
        self.panel.grid:RefreshView()
        return cbox.checked
    end

    self.cboxShowCounter:SetPosition(0, offset_h-0.5*height)
    offset_h = offset_h - height - row_spacing

    -- Select spinner
    local langOptions =
    {
        { text = "English (EN)", data = "en" },
        { text = "한국어 (KR)", data = "kr" },
        { text = "简体中文 (ZH)", data = "zh" },
        { text = "正體中文 (ZHT)", data = "zht" },
        { text = "Português (BR)", data = "br" },
    }

    local selectedIndex = 1
    for i,v in ipairs(langOptions) do
        if self:GetLang() == v.data then
            selectedIndex = i
            break
        end
    end
    self.spinnerLang = self.group:AddChild(CreateTextSpinner(langOptions, selectedIndex))

    self.spinnerLang:SetOnChangedFn(function(lang)
        if lang and lang ~= "" then
            self:SetLang(lang)
        end
        -- self.panel.grid:RefreshView()
        self.panel:Bake()
    end)

    self.spinnerLang:SetPosition(0, offset_h-0.5*height)
    offset_h = offset_h - height - row_spacing

    if TheWorld then
        -- Divider
        self.divider = self.group:AddChild(Image("images/global_redux.xml", "item_divider.tex"))
        self.divider:ScaleToSize(dialog_w * 1.5, divider_h)
        self.divider:SetPosition(0, offset_h - 0.5*divider_h)
        offset_h = offset_h - divider_h - row_spacing

        -- Button for delete
        self.deleteButton = self.group:AddChild(
            CreateDeleteWidget(
                STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.DELETE,
                STRINGS.ACCOMPLISHMENTS.UI.PANEL_SETTING.DELETE_HOVER,
                self.panel))

        self.deleteButton:SetPosition(0, offset_h - 0.5*height)
        offset_h = offset_h - height - row_spacing
    end

    local group_h = -offset_h - row_spacing -- Remove one row_spacing
    self.group:SetPosition(0, 0.5*group_h)

    -- Finalize dialog size
    dialog_h = group_h + 2*row_spacing
    self.dialog:SetSize(dialog_w, dialog_h)
end)

function KaAchievementsPanelSetting:InitSettings()
    TheSim:GetPersistentString(filename, function(load_success, data)
        if load_success and data then
            local status, data = pcall(function() return json.decode(data) end)

            if status then
                self.settings = data
            end
        else
            print(modname, 'Failed to load persistent data', filename)
        end

        if self.settings == nil then
            self.settings =
            {
                hideTime    = true,
                hideCounter = true,
                filter      = false,
                sort        = 0,
                lang        = "en",
                showSetting = false,
            }
        end
    end)
end

function KaAchievementsPanelSetting:ShouldHideTime()
    return self.settings.hideTime and true or false
end

function KaAchievementsPanelSetting:SetHideTime(hide)
    self.settings.hideTime = hide and true or false
    self:SaveSettings()
end

function KaAchievementsPanelSetting:ShouldHideCounter()
    return self.settings.hideCounter and true or false
end

function KaAchievementsPanelSetting:SetHideCounter(hide)
    self.settings.hideCounter = hide and true or false
    self:SaveSettings()
end

function KaAchievementsPanelSetting:ShouldShowSetting()
    return self.settings.showSetting and true or false
end

function KaAchievementsPanelSetting:SetShowSetting(show)
    self.settings.showSetting = show and true or false
    self:SaveSettings()
end

function KaAchievementsPanelSetting:GetFilter()
    return self.settings.filter or false
end

function KaAchievementsPanelSetting:SetFilter(filter)
    self.settings.filter = filter or false
    self:SaveSettings()
end

function KaAchievementsPanelSetting:GetSort()
    return self.settings.sort or 0
end

function KaAchievementsPanelSetting:SetSort(sort)
    self.settings.sort = sort or 0
    self:SaveSettings()
end

function KaAchievementsPanelSetting:GetLang()
    return self.settings.lang or "en"
end

function KaAchievementsPanelSetting:SetLang(lang)
    self.settings.lang = lang or "en"
    if lang == nil or lang == "en" then
        LanguageTranslator.defaultlang = nil
        STRINGS.ACCOMPLISHMENTS = loadfile("kaachievement_utils/strings_en")().ACCOMPLISHMENTS
    else
        LanguageTranslator.defaultlang = lang
        KaTranslateStringTable(STRINGS)
    end
    self:SaveSettings()
end

function KaAchievementsPanelSetting:SaveSettings()
    local compress = false
    TheSim:SetPersistentString(filename, json.encode(self.settings), compress)
end

function KaAchievementsPanelSetting:OnShow(was_hidden)
    self:SetShowSetting(true)
end

function KaAchievementsPanelSetting:OnHide(was_visible)
    self:SetShowSetting(false)
end

return KaAchievementsPanelSetting
