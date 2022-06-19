require("init/achievements_strings")

local Image 			= require("widgets/image")
local Widget 			= require("widgets/widget")
local Text 				= require("widgets/text")
local TEMPLATES 		= require("widgets/redux/templates")

local modname 			= "KaAchievement"
local screenname 		= modname

-- Class KaAchievementsPanel.
local KaAchievementsPanel = Class(Widget, function(self, session_identifier)
    Widget._ctor(self, "KaAchievementsPanel")

    self.achievements_root = self:AddChild(Widget("achievements_root"))

    self.dialog = self.achievements_root:AddChild(TEMPLATES.RectangleWindow(736, 406))
    local r,g,b,a = unpack(UICOLOURS.BROWN_DARK)
    self.dialog:SetBackgroundTint(r,g,b,a)
    self.dialog:SetPosition(0, 20)
    self.dialog.top:Hide() -- top crown would be behind our title.

    self.parent_default_focus = self

    self.title = self.achievements_root:AddChild(Text(HEADERFONT, 35, STRINGS.ACCOMPLISHMENTS.UI.SERVER_LIST.SERVERNAME_MISSING, UICOLOURS.HIGHLIGHT_GOLD))
    self.title:SetPosition(0, 260)

    self:LoadAndBakePage(session_identifier)
end)

-- BuildAchievementsExplorer(...)
local function BuildAchievementsExplorer(cliendData)
    local row_w = 720;
    local row_h = 60;
    local icon_size = 50;
    local reward_width = 80;
    local icon_spacing = 5;
    local row_spacing = 5;

    local function ScrollWidgetsCtor(context, index)
        local w = Widget("achievement-cell-".. index)

        w.frame = w:AddChild(Image("images/frontend_redux.xml", "achievement_backing.tex"))
        w.frame:ScaleToSize(row_w,row_h)
        w.frame:SetPosition(0,0)

        w.title = w:AddChild(Text(HEADERFONT, 22, ""))
        w.title:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
        w.title:SetRegionSize(row_w, 24)
        w.title:SetHAlign(ANCHOR_LEFT)
        w.title:SetPosition(0,-row_h/2+20)
        w.count = w:AddChild(Text(HEADERFONT, 22, ""))
        w.count:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
        w.count:SetRegionSize(row_w, 24)
        w.count:SetHAlign(ANCHOR_RIGHT)
        w.count:SetPosition(0,-row_h/2+20)
        w.divider = w:AddChild(Image("images/global_redux.xml", "item_divider.tex"))
        w.divider:ScaleToSize(row_w,5)
        w.divider:SetPosition(0,-row_h/2+5)

        w.recordNum = w:AddChild(Text(HEADERFONT, 25, ""))
        w.recordNum:SetColour(UICOLOURS.GOLD_SELECTED)
        w.recordNum:SetRegionSize(reward_width, 25)
        w.recordNum:SetPosition(row_w/2-reward_width/2-5,8)
        w.recordLabel = w:AddChild(Text(HEADERFONT, 16, ""))
        w.recordLabel:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
        w.recordLabel:SetRegionSize(reward_width, 16)
        w.recordLabel:SetPosition(row_w/2-reward_width/2-5,-13)
        w.recordLabel:SetString("in record")

        w.name = w:AddChild(Text(HEADERFONT, 18, ""))
        w.name:SetColour(UICOLOURS.GOLD_SELECTED)
        w.name:SetRegionSize(row_w - reward_width - icon_spacing - icon_size - icon_spacing - 10, 18)
        w.name:SetHAlign(ANCHOR_LEFT)
        w.name:SetPosition(-10,11)

        w.desc = w:AddChild(Text(CHATFONT, 18, ""))
        w.desc:SetColour(UICOLOURS.GREY)
        w.desc:SetRegionSize(row_w - reward_width - icon_spacing - icon_size - icon_spacing - 10, 40)
        w.desc:SetHAlign(ANCHOR_LEFT)
        w.desc:EnableWordWrap(true)
        w.desc:SetPosition(-10,-12)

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
                widget.recordNum:Hide()
                widget.recordLabel:Hide()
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
                widget.recordNum:SetString(data.record)
                if data.recordLabel then
                    widget.recordLabel:SetString(data.recordLabel)
                end
                widget.name:Show()
                widget.desc:Show()
                widget.recordNum:Show()
                widget.recordLabel:Show()
                widget.icon:Show()
                widget.frame:Show()
                if data.completed then
                    widget.ic_completed:Hide()
                    widget.name:SetColour(UICOLOURS.GOLD_FOCUS)
                    widget.desc:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
                    widget.recordNum:SetColour(UICOLOURS.GOLD_FOCUS)
                    widget.recordLabel:SetColour(UICOLOURS.HIGHLIGHT_GOLD)
                    widget.icon:SetTexture("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", data.icon..".tex")
                else
                    widget.ic_completed:Hide()
                    widget.name:SetColour(UICOLOURS.GREY)
                    widget.desc:SetColour(UICOLOURS.GOLD_SELECTED)
                    widget.recordNum:SetColour(UICOLOURS.GREY)
                    widget.recordLabel:SetColour(UICOLOURS.GREY)
                    widget.icon:SetTexture("images/"..FESTIVAL_EVENTS.LAVAARENA.."_achievements.xml", "achievement_locked.tex")
                end
            end
            widget:Show()
        else
            widget:Hide()
        end
    end

    local scrollitems = {}

    -- Real data.
    for worldId, worldData in pairs(cliendData or {}) do
        if worldData then
            assert(worldData.userid == TheNet:GetUserID())

            local data = worldData.data

            if data then
                -- Add a new world name.
                -- table.insert(scrollitems, {
                --     category=true, title=worldData.servername, count=subfmt(STRINGS.UI.XPUTILS.XPPROGRESS, {num=completed, max=count})
                -- })
                for category_title,category in pairs(KaAchievementLoader.entries) do
                    local count = 0
                    local completed = 0
                    for _,entry in pairs(category) do
                        -- Count total number of achievements.
                        count = count + 1

                        -- Count how many have been completed.
                        if entry.Check and entry.Check(data) then
                            completed = completed + 1
                        end
                    end

                    -- Add a new category.
                    table.insert(scrollitems, {
                        category=true, title=category_title, count=subfmt(STRINGS.UI.XPUTILS.XPPROGRESS, {num=completed, max=count})
                    })

                    -- Insert each achievement.
                    for _,entry in pairs(category) do
                        table.insert(scrollitems, {
                            category          = false,
                            achievement_title = entry.title or STRINGS.ACCOMPLISHMENTS.UI.TITLE_MISSING,
                            achievement_desc  = entry.desc or STRINGS.ACCOMPLISHMENTS.UI.DESC_MISSING,
                            record            = entry.Record and entry.Record(data) or 0,
                            recordLabel       = entry.RecordLabel and (type(entry.RecordLabel) == "function" and entry.RecordLabel(data) or entry.RecordLabel) or nil,
                            completed         = entry.Check and entry.Check(data) or false,
                            icon              = "wilson_victory",
                        })
                    end
                end
            end
        end
    end

    local grid = TEMPLATES.ScrollingGrid(
        scrollitems,
        {
            scroll_context          = {},
            widget_width            = row_w+50,
            widget_height           = row_h+row_spacing,
            num_visible_rows        = 6,
            num_columns             = 1,
            item_ctor_fn            = ScrollWidgetsCtor,
            apply_fn                = ScrollWidgetApply,
            scrollbar_offset        = 0,
            scrollbar_height_offset = -60,
            scroll_per_click        = 0.5,
        })

    return grid
end

-- KaAchievementsPanel:LoadAndBakePage()
function KaAchievementsPanel:LoadAndBakePage(session_identifier)
    self.data = KaAchievementLoader:GetData(session_identifier)

    -- If data is too large to load, we should use a GenericWaitingPopup.
    -- Need to delay 1 frame for the data to load.
    self.inst:DoTaskInTime(0, function()
        -- Recycle the previous grid if any.
        if self.grid then
            self.dialog:RemoveChild(self.grid)
            self.grid:Hide()
            self.grid = nil
        end

        -- Bake page.
        local grid = nil

        grid = self.dialog:InsertWidget( BuildAchievementsExplorer(self.data) )
        grid:SetPosition(-10,0)

        self.grid = grid
        self.focus_forward = grid
        self.default_focus = grid

        -- Should only have one
        for k,v in pairs(self.data) do
            self.title:SetString(v.servername)
        end
    end)
end

return KaAchievementsPanel
