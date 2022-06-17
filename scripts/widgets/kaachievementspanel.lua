-- Yup, this is almost the same as PortraitBackgroundExplorerPanel.
local Image = require "widgets/image"
local Widget = require "widgets/widget"
local Text = require "widgets/text"

local TEMPLATES = require "widgets/redux/templates"

require "dlcsupport"
require "misc_items"
require "util"
require "achievements/food"
require "achievements/combat"

local kaAchievementEntries = {}

local modname = "KaAchievement"
local screenname = modname

local KaAchievementsPanel = Class(Widget, function(self, overrides, menubutton)
    Widget._ctor(self, "KaAchievementsPanel")

	self.overrides = overrides or {}

    self.achievements_root = self:AddChild(Widget("achievements_root"))
	self.achievements_root:SetPosition(self.overrides.offset_x or 0, self.overrides.offset_y or 0)

    self.dialog = self.achievements_root:AddChild(TEMPLATES.RectangleWindow(736, 406))
    local r,g,b = unpack(UICOLOURS.BROWN_DARK)
    self.dialog:SetBackgroundTint(r,g,b,0.8) -- need high opacity because of text behind
    self.dialog:SetPosition(0, -5)
    self.dialog.top:Hide() -- top crown would be behind our title.

	if not self.overrides.no_title then
		local title = self.achievements_root:AddChild(Text(HEADERFONT, 28, STRINGS.UI.ACHIEVEMENTS.SCREENTITLE, self.overrides.primary_font_colour or UICOLOURS.HIGHLIGHT_GOLD))
		title:SetPosition(0, 222)
	end

	self.parent_default_focus = self

    self.parentOnClick = menubutton.onclick
    self.menubutton    = menubutton
    menubutton:SetOnClick(function() self:PushWaitingPopup() end)

    -- @Todo: Move to somewhere for better API.
    RegisterFoodAchievementEntries(kaAchievementEntries)
    RegisterCombatAchievementEntries(kaAchievementEntries)
end)

function KaAchievementsPanel:_BuildAchievementsExplorer()
    local row_w = 720;
    local row_h = 60;
    local icon_size = 50;
    local reward_width = 80;
    local icon_spacing = 5;
    local row_spacing = 5;

    local function ScrollWidgetsCtor(context, index)
        local w = Widget("achievement-cell-".. index)
        w.ongainfocusfn = function() self.grid:OnWidgetFocus(w) end

        local function OnPortraitFocused(is_enabled)
        end
        local function OnPortraitClicked()
        end

        -- Using a valid character to silence load errors.

        w.frame = w:AddChild(Image("images/frontend_redux.xml", "achievement_backing.tex"))
        w.frame:ScaleToSize(row_w,row_h)
        w.frame:SetPosition(0,0)

        w.title = w:AddChild(Text(HEADERFONT, 22, ""))
        w.title:SetColour(self.overrides.primary_font_colour or UICOLOURS.HIGHLIGHT_GOLD)
        w.title:SetRegionSize(row_w, 24)
        w.title:SetHAlign(ANCHOR_LEFT)
        w.title:SetPosition(0,-row_h/2+20)
        w.count = w:AddChild(Text(HEADERFONT, 22, ""))
        w.count:SetColour(self.overrides.primary_font_colour or UICOLOURS.HIGHLIGHT_GOLD)
        w.count:SetRegionSize(row_w, 24)
        w.count:SetHAlign(ANCHOR_RIGHT)
        w.count:SetPosition(0,-row_h/2+20)
        w.divider = w:AddChild(Image(self.overrides.divider_atlas or "images/global_redux.xml", self.overrides.divider_tex or "item_divider.tex"))
        w.divider:ScaleToSize(row_w,self.overrides.divider_h or 5)
        w.divider:SetPosition(0,-row_h/2+5)

        w.reward_num = w:AddChild(Text(HEADERFONT, 25, ""))
        w.reward_num:SetColour(UICOLOURS.GOLD_SELECTED)
        w.reward_num:SetRegionSize(reward_width, 25)
        w.reward_num:SetPosition(row_w/2-reward_width/2-5,8)
        w.reward_label = w:AddChild(Text(HEADERFONT, 16, ""))
        w.reward_label:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
        w.reward_label:SetRegionSize(reward_width, 16)
        w.reward_label:SetPosition(row_w/2-reward_width/2-5,-10)
        w.reward_label:SetString("in record")

        w.name = w:AddChild(Text(HEADERFONT, 18, ""))
        w.name:SetColour(UICOLOURS.GOLD_SELECTED)
        w.name:SetRegionSize(row_w - reward_width -icon_spacing - icon_size - icon_spacing - 10, 18)
        w.name:SetHAlign(ANCHOR_LEFT)
        w.name:SetPosition(-10,14)

        w.desc = w:AddChild(Text(CHATFONT, 18, ""))
        w.desc:SetColour(UICOLOURS.GREY)
        w.desc:SetRegionSize(row_w - reward_width -icon_spacing - icon_size - icon_spacing - 10, 40)
        w.desc:SetHAlign(ANCHOR_LEFT)
        w.desc:EnableWordWrap(true)
        w.desc:SetPosition(-10,-9)

        w.icon = w:AddChild(Image("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", "achievement_locked.tex"))
        w.icon:ScaleToSize(icon_size,icon_size)
        w.icon:SetPosition(-325,0)

        w.ic_completed = w:AddChild(Image("images/frontend_redux.xml", "accountitem_frame_arrow.tex"))
        w.ic_completed:ScaleToSize(icon_size/2.2,icon_size/2.2)
        w.ic_completed:SetPosition(-306,-17)

        return w

    end

    local function ScrollWidgetApply(context, widget, data, index)
        if data then
            if data.category == true then
                widget.title:SetString(data.title)
                widget.count:SetString(data.count)
                widget.title:Show()
                widget.count:Show()
                widget.divider:Show()
                widget.frame:Hide()
                widget.reward_num:Hide()
                widget.reward_label:Hide()
                widget.name:Hide()
                widget.desc:Hide()
                widget.icon:Hide()
                widget.ic_completed:Hide()
            else
                widget.title:Hide()
                widget.count:Hide()
                widget.divider:Hide()
                widget.name:SetString(data.achievement_title)
                widget.desc:SetString(data.achievement_desc)
                widget.reward_num:SetString(data.wxp)
                widget.name:Show()
                widget.desc:Show()
                widget.reward_num:Show()
                widget.reward_label:Show()
                widget.icon:Show()
                widget.frame:Show()
                if data.completed then
                    widget.ic_completed:Hide()
                    widget.name:SetColour(UICOLOURS.GOLD_FOCUS)
                    widget.desc:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
                    widget.reward_num:SetColour(UICOLOURS.GOLD_FOCUS)
                    widget.reward_label:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
                    widget.icon:SetTexture("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", data.icon..".tex")
                else
                    widget.ic_completed:Hide()
                    widget.name:SetColour(UICOLOURS.GREY)
                    widget.desc:SetColour(UICOLOURS.GOLD_SELECTED)
                    widget.reward_num:SetColour(UICOLOURS.GREY)
                    widget.reward_label:SetColour(UICOLOURS.GREY)
                    widget.icon:SetTexture("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", "achievement_locked.tex")
                end
            end
			widget:Show()
        else
            widget:Hide()
        end
    end

    local scrollitems = {}

    -- Debug only
    -- @Todo: Delete before release
    -- print('line', debug.getinfo(1).currentline)
    -- for k, v in pairs(self.data or {}) do
    --     print(k, v)
    -- end
    -- print('line', debug.getinfo(1).currentline)

    -- Real data
    for worldId, worldData in pairs(self.data or {}) do
        if worldData then
            assert(worldData.userid == TheNet:GetUserID())

            local data = worldData.data

            if data then
                -- Count total number of achievements
                local count = 0
                for taskKey, taskVal in pairs(data) do
                    count = count + 1
                end

                -- Count how many have been completed.
                local completed = 0
                for _,entry in pairs(kaAchievementEntries or {}) do
                    if entry.Check and entry.Check(data) then
                        completed = completed + 1
                    end
                end

                -- Add a new category
                table.insert(scrollitems, {
                    category=true, title=worldData.servername, count=subfmt(STRINGS.UI.XPUTILS.XPPROGRESS, {num=completed, max=count})
                })

                -- Insert each achievement
                for _,entry in pairs(kaAchievementEntries) do
                    table.insert(scrollitems, {
                        category          = false,
                        achievement_title = entry.title or TUNING.KAACHIEVEMENT.ENTRIES.TITLE_MISSING,
                        achievement_desc  = entry.desc or TUNING.KAACHIEVEMENT.ENTRIES.DESC_MISSING,
                        wxp               = entry.Wxp and entry.Wxp(data) or 0,
                        completed         = entry.Check and entry.Check(data) or false,
                        icon              = "wilson_victory",
                    })
                end
            end
        end
    end

    local grid = TEMPLATES.ScrollingGrid(
        scrollitems,
        {
            context                 = {},
            widget_width            = row_w+50,
            widget_height           = row_h+row_spacing,
            num_visible_rows        = 6,
            num_columns             = 1,
            item_ctor_fn            = ScrollWidgetsCtor,
            apply_fn                = ScrollWidgetApply,
            scrollbar_offset        = self.overrides.scrollbar_offset or 0,
            scrollbar_height_offset = -60,
			scroll_per_click        = 0.5,
        })

    return grid
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementsPanel:LoadUserData(...)
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementsPanel:LoadUserData(filename)
    -- Read client persistent data and store in the class.
    TheSim:GetPersistentString(filename, function(load_success, data)
        if load_success and data then
            local status, data = pcall(function() return json.decode(data) end)

            -- Create an empty data if the client data does not exist or is not valid
            if not data or type(data) ~= "table" then
                data = {}
            end

            self.data = data

            print(modname, 'client data:', json.encode(data))

            -- Pretending that we are actually loading something big. Wait for 1 second.
            self.inst:DoTaskInTime(0, function()
                if self.hasWaitScreen then
                    TheFrontEnd:PopScreen()
                    self.hasWaitScreen = false
                end

                -- Reset the menubutton to load again next time
                -- @Todo: Skip the load?
                -- @Note: We actually don't need to load again.
                -- self.menubutton:SetOnClick(self.parentOnClick)
                self.menubutton:SetOnClick(function() self:PushWaitingPopup() end)

                self.parentOnClick(screenname)

                if self.grid then
                    self.dialog:RemoveChild(self.grid)
                    self.grid:Hide()
                    self.grid = nil
                end

                -- Bake page
                local grid = nil

                grid = self.dialog:InsertWidget( self:_BuildAchievementsExplorer() )
                grid:SetPosition(-10,0)

                self.grid = grid
                self.focus_forward = grid
                self.default_focus = grid

            end)
        else
            print('Failed to load persistent data', filename)
            -- @Todo: test this path
        end
    end)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementsPanel:CreateWaitingPopup()
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementsPanel:CreateWaitingPopup()
    local GenericWaitingPopup = require "screens/redux/genericwaitingpopup"
    return GenericWaitingPopup("KaAchievementsLoadingPopup", "Loading", nil, true)
end

--------------------------------------------------------------------------------------------------------------------------------
-- KaAchievementsPanel:PushWaitingPopup()
--------------------------------------------------------------------------------------------------------------------------------
function KaAchievementsPanel:PushWaitingPopup()
    -- We need to delay a frame so that the popping of the screens happens at the right time in the frame.
    self.inst:DoTaskInTime(0, function()
        local waitingPopup = self:CreateWaitingPopup()
        TheFrontEnd:PushScreen(waitingPopup)
        self.hasWaitScreen = true
    end, self)

    self:LoadUserData(modname)
end

return KaAchievementsPanel
