local Text = require "widgets/text"
local ImageButton = require "widgets/imagebutton"
local TEMPLATES = require "widgets/redux/templates"

require("kaachievement_utils/utils")

local CAN_CLICK = false -- Adai: Apparently we don't want users to click the button.

local chat_size = 20
local focus_chat_size = CAN_CLICK and chat_size * 1.167 or chat_size

local icon_yoffset = -8.166
local username_maxwidth = 120
local username_maxchars = 30
local username_padding = 3
local icon_padding = 6.67 + 3
local line_maxwidth = 238
local line_maxchars = 50
local multiline_indent = 10

local btn_offset = Vector3(5,0,0)

local function CalculateClosestSpacesAndTabs(desired_width, space_width, first_tab_width, tab_width)
    local first_tab_diff = first_tab_width - tab_width
    local max_tabs = math.ceil((desired_width - first_tab_diff) / tab_width)

    local best_diff = math.diff(max_tabs * tab_width + first_tab_diff, desired_width)
    local best_space_count, best_tab_count = 0, max_tabs
    local best_use_first_tab = true

    local current_tab_count = max_tabs
    while current_tab_count > 0 and best_diff ~= 0 do
        current_tab_count = current_tab_count - 1

        if current_tab_count > 0 then
            local remaining_width = desired_width - (current_tab_count * tab_width)
            local min_spaces = math.floor(remaining_width / space_width) * space_width
            local max_spaces = min_spaces + space_width

            local remaining_width_first_tab = desired_width - (current_tab_count * tab_width + first_tab_diff)
            local min_spaces_first_tab = math.floor(remaining_width_first_tab / space_width) * space_width
            local max_spaces_first_tab = min_spaces_first_tab + space_width

            local min_diff = math.diff(min_spaces, remaining_width)
            local max_diff = math.diff(max_spaces, remaining_width)

            local min_diff_first_tab = math.diff(min_spaces_first_tab, remaining_width_first_tab)
            local max_diff_first_tab = math.diff(max_spaces_first_tab, remaining_width_first_tab)

            local best = math.min(min_diff, max_diff, min_diff_first_tab, max_diff_first_tab, best_diff)

            if best == min_diff then
                best_diff = min_diff
                best_space_count, best_tab_count = min_spaces / space_width, current_tab_count
                best_use_first_tab = false
            elseif best == max_diff then
                best_diff = max_diff
                best_space_count, best_tab_count = max_spaces / space_width, current_tab_count
                best_use_first_tab = false
            elseif best == min_diff_first_tab then
                best_diff = min_diff_first_tab
                best_space_count, best_tab_count = min_spaces_first_tab / space_width, current_tab_count
                best_use_first_tab = true
            elseif best == max_diff_first_tab then
                best_diff = max_diff_first_tab
                best_space_count, best_tab_count = max_spaces_first_tab / space_width, current_tab_count
                best_use_first_tab = true
            end
        else
            local min_spaces = math.floor(desired_width / space_width) * space_width
            local max_spaces = min_spaces + space_width

            local min_diff = math.diff(min_spaces, desired_width)
            local max_diff = math.diff(max_spaces, desired_width)

            local best = math.min(min_diff, max_diff, best_diff)

            if best == min_diff then
                best_diff = min_diff
                best_space_count, best_tab_count = min_spaces / space_width, 0
                best_use_first_tab = false
            elseif best == max_diff then
                best_diff = max_diff
                best_space_count, best_tab_count = max_spaces / space_width, 0
                best_use_first_tab = false
            end
        end
    end

    assert(not best_use_first_tab or best_tab_count > 0)

    local str = ""

    for i = 1, best_space_count do
        str = str.." "
    end

    for i = 1, best_tab_count do
        if best_use_first_tab then
            str = "\t"..str
        else
            str = str.."\t"
        end
    end

    return str
end

local function GetLastLineLength(textwidget)
    local lines = textwidget:GetString():split("\n")
    local textbox = require("widgets/text")(textwidget.font, textwidget.size)
    textbox:SetString(lines[#lines])
    local line_length = textbox:GetRegionSize()
    textbox:Kill()
    return line_length
end

local function AddLinePrefixes(textwidget, prefix, multiline_indent_str)
    local lines = textwidget:GetString():split("\n")
    for i, line in ipairs(lines) do
        lines[i] = (i == 1 and prefix or multiline_indent_str)..line
    end
    textwidget:SetString(table.concat(lines, "\n"))
end

local function UpdateTextWidget(self, textwidget, minimum_offset, extra_y_offset)
    if not self.inital_update then
        local first_line_offset = math.max(minimum_offset, multiline_indent)

        textwidget:SetMultilineTruncatedString(textwidget:GetString(), 100, {line_maxwidth - first_line_offset, line_maxwidth - multiline_indent}, line_maxchars, false)

        AddLinePrefixes(textwidget, CalculateClosestSpacesAndTabs(first_line_offset, self.space_width, self.first_tab_width, self.tab_width), self.multiline_indent_str)
    end

    local message_width, message_height = textwidget:GetRegionSize()
    local extra_line_message_offset = ((#textwidget:GetString():split("\n")) - 1) * chat_size

    local y = not self.inital_update and ((extra_y_offset or 0) + extra_line_message_offset * -0.5) or textwidget:GetPosition().y
    textwidget:SetPosition(message_width * 0.5, y)
    return extra_line_message_offset
end

local function UpdatePositions(self)
    local next_offset = 0

    if self.type == ChatTypes.TrophyAnnouncement or self.type == ChatTypes.TrophyStatusAnnouncement then
        if self.icon then
            if self.user then
                local username_width = self.user:GetRegionSize()
                self.user:SetPosition(next_offset + username_width * 0.5, 0)
                next_offset = next_offset + username_width + username_padding
            end

            if not self.inital_update then
                self.icon:SetScale(self.icon:GetScale() * 0.667)
                self.icon:Show()
            end
            local bg_width = self.icon:GetSize()
            self.icon:SetPosition(next_offset + bg_width * 0.5 + 1.5, icon_yoffset)
            next_offset = next_offset + bg_width + icon_padding
        end

        local extra_line_height = UpdateTextWidget(self, self.trophy_btn.text, next_offset)

        local extra_trophy_line_height = UpdateTextWidget(self, self.trophy_txt, GetLastLineLength(self.trophy_btn.text), extra_line_height * -0.5)

        local extra_trophy_line_height2 = UpdateTextWidget(self, self.trophy_txt2, GetLastLineLength(self.trophy_txt), extra_line_height * -0.5 - extra_trophy_line_height)

        self.extra_line_count = math.max(0, #self.trophy_btn.text:GetString():split("\n") - 1) +
                                math.max(0, #self.trophy_txt:GetString():split("\n") - 1) +
                                math.max(0, #self.trophy_txt2:GetString():split("\n") - 1)

        self.trophy_btn:SetPosition(self.trophy_btn.text:GetPosition())
        self.trophy_btn.text:SetPosition(0, 0, 0)

        local prev_pos = self.trophy_txt:GetPosition()
        self.trophy_txt:SetPosition((prev_pos + Vector3(-self.trophy_btn:GetPosition().x, 0, 0)):Get())

        local prev_pos = self.trophy_txt2:GetPosition()
        self.trophy_txt2:SetPosition((prev_pos + Vector3(-self.trophy_btn:GetPosition().x, 0, 0)):Get())

        self.trophy_btn:ForceImageSize(0, 0)

        -- Debug self.trophy_txt
        -- if not self.shadow then
        --     self.shadow = self.trophy_txt:AddChild(Image("images/global.xml", "square.tex"))
        -- end
        -- self.shadow:ScaleToSize(self.trophy_txt:GetRegionSize())
        -- self.shadow:SetTint(1,0,0,0.2)

        -- Debug self.trophy_btn.text
        -- if not self.shadow2 then
        --     self.shadow2 = self.trophy_btn.text:AddChild(Image("images/global.xml", "square.tex"))
        -- end
        -- self.shadow2:ScaleToSize(self.trophy_btn.text:GetRegionSize())
        -- self.shadow2:SetTint(0,1,0,0.2)

        -- Debug self.trophy_txt2
        -- if not self.shadow3 then
        --     self.shadow3 = self.trophy_txt2:AddChild(Image("images/global.xml", "square.tex"))
        -- end
        -- self.shadow3:ScaleToSize(self.trophy_txt2:GetRegionSize())
        -- self.shadow3:SetTint(0,0,1,0.2)
    end

    self.inital_update = true
end

local function lobbychatline_classpostconstruct(self, chat_font, type, message, m_colour, sender, s_colour, icondata)
    --@PRINT: print("lobbychatline_classpostconstruct")

    if self.type == ChatTypes.TrophyAnnouncement or self.type == ChatTypes.TrophyStatusAnnouncement then
        if icondata == nil then
            return
        end

        self.trophy_data = json.decode(icondata)

        if self.icon then
            self.icon:Kill()
            self.icon = nil
        end
        self.icon = self.root:AddChild(TEMPLATES.AnnouncementBadge())
        self.icon:SetAnnouncement("trophy")
        -- -- Add some offset to fit in the circle bg.
        self.icon.announcement_img:SetScale(0.7)
        self.icon.announcement_img:SetPosition(-0.5, 32)

        local user_colour = s_colour
        local user_name = sender

        self.trophy_btn = self.root:AddChild(ImageButton())
        self.trophy_btn.text:SetHAlign(ANCHOR_LEFT)
        self.trophy_btn:SetFont(chat_font)
        self.trophy_btn:SetTextSize(chat_size)
        self.trophy_btn:SetImageNormalColour(0, 0, 0, 0)
        self.trophy_btn:SetTextColour(1, 1, 1, 1)
        self.trophy_btn:SetTextFocusColour(1, 1, 1, 1)

        local trophy_chat_string = nil
        local trophy_chat_string2 = nil

        if self.type == ChatTypes.TrophyAnnouncement then
            trophy_chat_string = subfmt(STRINGS.ACCOMPLISHMENTS.UI.ANNOUNCE_TROPHY_FMT, {who=sender})
        elseif self.type == ChatTypes.TrophyStatusAnnouncement then
            local fmt = STRINGS.ACCOMPLISHMENTS.UI.DESC_MISSING
            for TYPE,type in pairs(KAACHIEVEMENT.ANNOUNCE_TYPE) do
                if type == self.trophy_data.announce_type then
                    local candidates = STRINGS.ACCOMPLISHMENTS.UI.ANNOUNCE_TYPE[TYPE]
                    fmt = KaGetTheIndexedItem(candidates, self.trophy_data.random_seed or 1)
                    break
                end
            end
            if fmt then
                local chat_string = subfmt(fmt,
                    {
                        who          = sender,
                        mouse_icon   = STRINGS.LMB,
                        when_cycle   = self.trophy_data.when_cycle and string.format(STRINGS.ACCOMPLISHMENTS.UI.FINISHED_TIME, self.trophy_data.when_cycle + 1)
                                                                   or  STRINGS.ACCOMPLISHMENTS.UI.FINISHED_TIME_UNKNOWN,
                        when_irl     = self.trophy_data.when_irl and os.date(STRINGS.ACCOMPLISHMENTS.UI.FINISHED_IRL_TIME_FMT, self.trophy_data.when_irl)
                                                                 or  STRINGS.ACCOMPLISHMENTS.UI.FINISHED_IRL_TIME_UNKNOWN,
                        record       = self.trophy_data.record or "",
                        record_label = GetTrophyLabel(self.trophy_data.category_name, self.trophy_data.trophy_name, self.trophy_data.record) or "",
                        prefab       = self.trophy_data.prefab and STRINGS.NAMES[string.upper(self.trophy_data.prefab)] or "MISSING NAME",
                    })
                local st, en = string.find(chat_string, "{trophy_name}")
                if st and en then
                    trophy_chat_string = chat_string:sub(1, st-1)
                    trophy_chat_string2 = chat_string:sub(en+1)
                end
            end
        end

        if trophy_chat_string then
            self.trophy_btn:SetText(trophy_chat_string)
        else
            self.trophy_btn:Hide()
        end

        if not CAN_CLICK then
            self.trophy_btn.clickoffset = Vector3(0, 0, 0)
        end

        -- Do nothing when hover and unhover.
        self.OnGainFocus = function() end
        self.OnLoseFocus = function() end

        self.trophy_txt = self.trophy_btn:AddChild(Text(chat_font, chat_size))
        self.trophy_txt:SetHAlign(ANCHOR_LEFT)
        self.trophy_txt:SetPosition(0, 0)

        local trophy_title = self.trophy_data.category_name and
                             self.trophy_data.trophy_name and
                             GetTrophyTitle(self.trophy_data.category_name, self.trophy_data.trophy_name) or
                             ""
        self.trophy_txt:SetColour(UICOLOURS.GOLD_FOCUS)
        self.trophy_txt:SetString(trophy_title)

        self.trophy_txt2 = self.trophy_btn:AddChild(Text(chat_font, chat_size))
        self.trophy_txt2:SetHAlign(ANCHOR_LEFT)
        self.trophy_txt2:SetPosition(0, 0)
        self.trophy_txt2:SetColour(UICOLOURS.WHITE)
        self.trophy_txt2:SetString(trophy_chat_string2 or "")

        -------------------------------
        self.message:Kill()
        self.message = nil

        if self.type == ChatTypes.TrophyAnnouncement then
            self.user:Kill()
            self.user = nil
        elseif self.type == ChatTypes.TrophyStatusAnnouncement then
            if sender and self.user == nil then
                self.user = self.root:AddChild(Text(chat_font, chat_size))
                self.user:SetHAlign(ANCHOR_RIGHT)

                self.user:SetTruncatedString(sender, username_maxwidth, username_maxchars, true)
                self.user:SetColour(s_colour)
            end
        end
        -------------------------------

        self.inital_update = nil
        UpdatePositions(self)
    end
end

return lobbychatline_classpostconstruct