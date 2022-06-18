local Widget = require "widgets/widget"
local Text = require "widgets/text"
local Image = require "widgets/image"

local TEMPLATES = require "widgets/redux/templates"
local PopupDialogScreen = require "screens/redux/popupdialog"
local KaAchievementsPopup = require "widgets/kaachievementspopup"

local units_per_row = 2
local num_rows = math.ceil(19 / units_per_row)

local dialog_size_x = 830
local dialog_width = dialog_size_x + (60*2) -- nineslice sides are 60px each
local row_height = 30 * units_per_row
local row_width = dialog_width*0.9
local dialog_size_y = row_height*(num_rows + 0.25)

local modname = "KaAchievement"

--------------------------------------------------------------------------------------------------------------------------------
-- Class KaAchievementsClusterPanel
--------------------------------------------------------------------------------------------------------------------------------
local KaAchievementsClusterPanel = Class(Widget, function(self)
    Widget._ctor(self, "KaAchievementsClusterPanel")

    -- @note: We can learn from this PlayerHistory class
    -- self.player_history = PlayerHistory:GetRows()

    -- Load user data
    self:LoadUserData(modname)

    for k,v in pairs(self.data or {}) do
        print(k,v)
        for kk,vv in pairs(v or {}) do
            print(kk,vv)
        end
    end

    self.root = self:AddChild(Widget("ROOT"))
    self.root:SetPosition(0,0)

    self.dialog = self.root:AddChild(TEMPLATES.RectangleWindow(dialog_size_x, dialog_size_y))
    self.dialog:SetPosition(0, 10)

    self:DoInit()
    self.encounters_scroll_list:SetPosition(-15, 0)

    self.focus_forward = self.encounters_scroll_list
end)

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementsClusterPanel:LoadUserData(...)
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementsClusterPanel:LoadUserData(filename)
    -- Read client persistent data and store in the class.
    TheSim:GetPersistentString(filename, function(load_success, data)
        if load_success and data then
            local status, data = pcall(function() return json.decode(data) end)

            -- Create an empty data if the client data does not exist or is not valid
            if not data or type(data) ~= "table" then
                data = {}
            end

            self.data = {}

            print(modname, 'client data:', json.encode(data))

            for k,v in pairs(data) do
                v.session_identifier = k
                table.insert(self.data, v)
            end
        else
            print('Failed to load persistent data', filename)
            -- @Todo: test this path
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- get_character_icon(...)
--------------------------------------------------------------------------------------------------------------------------------
local function get_character_icon(character)
    local atlas = "images/saveslot_portraits"
    if not table.contains(DST_CHARACTERLIST, character) then
        if table.contains(MODCHARACTERLIST, character) then
            atlas = atlas.."/"..character
        else
            character = #character > 0 and "mod" or "unknown"
        end
    end
    return atlas..".xml", character..".tex"
end

--------------------------------------------------------------------------------------------------------------------------------
-- BuildCharacterPortrait(...)
--------------------------------------------------------------------------------------------------------------------------------
local function BuildCharacterPortrait(name)
    local portrait_scale = 0.25 * units_per_row
    local base = Widget(name)
    base:SetScale(portrait_scale, portrait_scale, 1)

    base.portraitbg = base:AddChild(Image("images/saveslot_portraits.xml", "background.tex"))
    base.portraitbg:SetClickable(false)
    base.portrait = base:AddChild(Image())
    base.portrait:SetClickable(false)

    base.SetCharacter = function(self, character)
        if character ~= nil then
            self.portrait:SetTexture(get_character_icon(character))
            self:Show()
        else
            self:Hide()
        end
    end

    return base
end

--------------------------------------------------------------------------------------------------------------------------------
-- ecounter_widget_constructor(...)
--------------------------------------------------------------------------------------------------------------------------------
local function ecounter_widget_constructor(context, i)
    local top_y = -12

    local w = Widget("control-encounter")
    w.root = w:AddChild(Widget("encounter-hideable_root"))

    local onclickdown = function() end
    local onclickup   = function()
        TheFrontEnd:PushScreen(KaAchievementsPopup(context.screen.data[i].session_identifier))
    end

    local bg = w.root:AddChild(TEMPLATES.ListItemBackground(row_width, row_height, onclickup))
    bg:SetOnGainFocus(function() context.screen.encounters_scroll_list:OnWidgetFocus(w) end)
    bg:SetOnDown(onclickdown)
    -- bg.AllowOnControlWhenSelected = true -- Adai: Don't know what this does

    w.widgets = w.root:AddChild(Widget("encounter-data_root"))
    w.widgets:SetPosition(-row_width/2, 0)

    local spacing = 15
    local x = spacing

    w.widgets.character = w.widgets:AddChild(BuildCharacterPortrait("character"))
    x = x + row_height/2
    w.widgets.character:SetPosition(x , 0)
    x = x + row_height/2 + spacing

    w.widgets.playername = w.widgets:AddChild(Text(HEADERFONT, 26))
    w.widgets.playername:SetColour(UICOLOURS.GOLD)
    w.widgets.playername._position = { x = x, y = 10, w = 400 }

    w.widgets.desc = w.widgets:AddChild(Text(CHATFONT, 22))
    w.widgets.desc:SetColour(UICOLOURS.GOLD_UNIMPORTANT)
    w.widgets.desc._position = { x = x, y = -13, w = 570 }

    local button_x = row_width - spacing - 20

    w.widgets.delete_btn = w.widgets:AddChild(TEMPLATES.IconButton("images/button_icons.xml", "delete.tex", STRINGS.UI.PLAYERSTATUSSCREEN.CLEAR, false, false,
        function()
            TheFrontEnd:PushScreen(PopupDialogScreen( "Delete?", "Are you sure you want to delete this data?",
            {
                {
                    text = STRINGS.UI.CONTROLSSCREEN.YES,
                    cb = function()
                        -- PlayerHistory:RemoveUser(w.widgets.delete_btn._userid)

                        -- context.screen.player_history = PlayerHistory:GetRows()
                        -- context.screen.encounters_scroll_list:SetItemsData( context.screen.player_history )
                        TheFrontEnd:PopScreen()
                    end
                },
                {
                    text = STRINGS.UI.CONTROLSSCREEN.NO,
                    cb = function()
                        TheFrontEnd:PopScreen()
                    end
                }
            }))
        end,
        {
            offset_x = 0,
            offset_y = 20,
        }))
    w.widgets.delete_btn:SetPosition(button_x, 0)
    w.widgets.delete_btn:SetScale(0.8)
    w.widgets.delete_btn:SetHelpTextMessage("Delete data")

    w.widgets.delete_btn:SetFocusChangeDir(MOVE_LEFT, bg)

    button_x = button_x - spacing - 20

    local function SequenceFocusHorizontal(left, right)
        left:SetFocusChangeDir(MOVE_RIGHT, right)
        right:SetFocusChangeDir(MOVE_LEFT, left)
    end

    w.focus_forward = bg

    return w
end

--------------------------------------------------------------------------------------------------------------------------------
-- SetTruncatedLeftJustifiedString(...)
--------------------------------------------------------------------------------------------------------------------------------
local function SetTruncatedLeftJustifiedString(txt, str)
    txt:SetTruncatedString(str or "", txt._position.w, nil, true)
    local width, height = txt:GetRegionSize()
    txt:SetPosition(txt._position.x + width/2, txt._position.y)
end

--------------------------------------------------------------------------------------------------------------------------------
-- SetTruncatedRightJustifiedString(...)
--------------------------------------------------------------------------------------------------------------------------------
local function SetTruncatedRightJustifiedString(txt, str)
    txt:SetTruncatedString(str or "", txt._position.w, nil, true)
    local width, height = txt:GetRegionSize()
    txt:SetPosition(txt._position.x - width/2, txt._position.y)
end

--------------------------------------------------------------------------------------------------------------------------------
-- encounter_widget_update(...)
--------------------------------------------------------------------------------------------------------------------------------
local function encounter_widget_update(context, w, data, index)
    if w == nil then
        return
    elseif data == nil then
        w.root:Hide()
        return
    else
        w.root:Show()

        w.widgets.character:SetCharacter(data.prefab or "unknown")

        SetTruncatedLeftJustifiedString(w.widgets.playername, data.name or "")

        local data_str = data.last_updated ~= nil and str_date(data.last_updated) or STRINGS.UI.MORGUESCREEN.UNKNOWN_DAYS -- todo: make this localization friendly
        local filtered_text = ApplyLocalWordFilter(data.servername, TEXT_FILTER_CTX_SERVERNAME)
        SetTruncatedLeftJustifiedString(w.widgets.desc, subfmt("Last updated: {date}, on {servername}", {date = data_str, servername = ServerPreferences:IsNameAndDescriptionHidden(data.servername) and STRINGS.UI.SERVERLISTINGSCREEN.HIDDEN_NAME or filtered_text or STRINGS.UI.MORGUESCREEN.UNKNOWN_DAYS}))

        w.widgets.delete_btn._userid = data.userid
    end
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementsClusterPanel:DoInit()
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementsClusterPanel:DoInit()
    self.encounters_scroll_list = self.root:AddChild(TEMPLATES.ScrollingGrid(
            self.data,
            {
                scroll_context = {
                    screen = self,
                },
                widget_width  = row_width,
                widget_height = row_height,
                num_visible_rows = num_rows,
                num_columns = 1,
                item_ctor_fn = ecounter_widget_constructor,
                apply_fn = encounter_widget_update,
                scrollbar_offset = 20,
                scrollbar_height_offset = -60
            }))

end

return KaAchievementsClusterPanel
