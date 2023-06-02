local Widget = require "widgets/widget"
local Image = require "widgets/image"
local Text = require "widgets/text"
local TextButton = require "widgets/textbutton"

require("kaachievement_utils/utils")

local function TrophyMessageBadge()
    local Widget = require "widgets/widget"
    local trophymessage = Widget("chat_trophy_message_badge")

    trophymessage.bg = trophymessage:AddChild(Image("images/servericons.xml", "bg_brown.tex"))
    trophymessage.bg:SetScale(0.22)
    trophymessage.bg:SetPosition(0,31)

    trophymessage.trophymessage_img = trophymessage:AddChild(Image("images/servericons.xml", "dedicated.tex"))
    trophymessage.trophymessage_img:SetScale(0.19)
    trophymessage.trophymessage_img:SetPosition(0, 31)

    trophymessage:Hide()
    trophymessage:SetClickable(false)

    trophymessage.SetAlpha = function(self, a)
        if a > 0.01 then
            self:Show()
            self.bg:SetTint(1,1,1, a)
            self.trophymessage_img:SetTint(1,1,1, a)
        else
            self:Hide()
        end
    end

    trophymessage:SetScale(0.5)

    trophymessage.GetSize = function(self)
        return self.trophymessage_img:GetScaledSize()
    end

    return trophymessage
end

local function UpdateTrophyAnnouncementPosition(self)
    local w1, h1 = self.trophy_btn.text:GetRegionSize()
    self.trophy_btn:SetPosition(w1 * 0.5 - 290, 0)

    local w2, h2 = self.trophy_txt:GetRegionSize()
    self.trophy_txt:SetPosition(((w1 + w2) * 0.5), 0)

    local w3, h3 = 0, 0
    if self.trophy_txt2.shown then
        w3, h3 = self.trophy_txt2:GetRegionSize()
        self.trophy_txt2:SetPosition(((w1 + w3) * 0.5) + w2, 0)
    end

    self.trophy_btn.image:SetPosition((w2 + w3) * 0.5, 0, 0)
    self.trophy_btn.image:SetSize(w1 + w2 + w3, math.max(h1, h2, h3))
end

local function UpdateTrophyAnnouncementSize(self, size)
    self.trophy_btn:SetTextSize(size)
    self.trophy_txt:SetSize(size)
    self.trophy_txt2:SetSize(size)
    self:UpdateTrophyAnnouncementPosition()
end

-- local function GetFormattedTrophyStatusString(data, announceType)
--     if announceType == nil then return nil end

--     local fmt = nil
--     for TYPE,type in pairs(KAACHIEVEMENT.ANNOUNCE_TYPE) do
--         local candidates = STRINGS.ACCOMPLISHMENTS.UI.ANNOUNCE_TYPE[TYPE]
--         if announceType == type and candidates ~= nil then
--             fmt = GetRandomItem(candidates)
--             break
--         end
--     end

--     if fmt then
--         local replacement =
--         {
--             -- mouse_icon = STRINGS.LMB,    -- json cannot decode STRINGS.LMB, let's delay this replacement in chatline.
--             trophy_name = data.title,
--         }

--         return subfmt(fmt, replacement)
--     end

--     return nil
-- end

local function chatline_classpostconstruct(self, chat_font, user_width, user_max_chars, message_width, message_max_chars)
    -- print("chatline_classpostconstruct")

    self.message_width = 9999
    self.message_max_chars = 9999

    local chat_size = 30
    local focus_chat_size = chat_size * 1.167

    --TROPHIES--
    self.trophy_btn = self.root:AddChild(TextButton("trophy_btn"))
    self.trophy_btn.text:SetHAlign(ANCHOR_LEFT)
    self.trophy_btn.text:SetVAlign(ANCHOR_MIDDLE)
    self.trophy_btn:SetFont(chat_font)
    self.trophy_btn:SetTextSize(chat_size)
    -- self.trophy_btn:SetImageNormalColour(0, 0, 0, 0)
    self.trophy_btn:SetTextColour(1, 1, 1, 1)
    self.trophy_btn:SetTextFocusColour(1, 1, 1, 1)
    self.trophy_btn:SetOnClick(function()
        if self.trophy_data == nil then
            print("### NO trophy data received")
            return
        end

        print("PushAchievementScreen()", "self.trophy_data")
        dumptable(self.trophy_data)

        PushAchievementScreen(self.trophy_data.userid)

        if TheFrontEnd.screenroot.achievementScreen ~= nil then
            TheFrontEnd.screenroot.achievementScreen:ScrollToTrophy(self.trophy_data.category_name, self.trophy_data.trophy_name)
        end
    end)
    self.trophy_btn:SetControl(CONTROL_PRIMARY) --mouse left click only!

    -- This is the middle part of the string, basically the "{trophy_name}".
    self.trophy_txt = self.trophy_btn:AddChild(Text(chat_font, chat_size))
    self.trophy_txt:SetVAlign(ANCHOR_MIDDLE)

    -- This is the last part of the string.
    self.trophy_txt2 = self.trophy_btn:AddChild(Text(chat_font, chat_size))
    self.trophy_txt2:SetVAlign(ANCHOR_MIDDLE)

    --ICONS--
    self.trophymessage = self.root:AddChild(TrophyMessageBadge())
    self.trophymessage:SetPosition(-315, -12.5)

    --------------------------------------------------------------------------------
    self.UpdateTrophyAnnouncementSize = UpdateTrophyAnnouncementSize
    self.UpdateTrophyAnnouncementPosition = UpdateTrophyAnnouncementPosition

    local _OnGainFocus = self.OnGainFocus
    self.OnGainFocus = function(self)
        _OnGainFocus(self)
        self:UpdateTrophyAnnouncementSize(focus_chat_size)
    end

    local _OnLoseFocus = self.OnLoseFocus
    self.OnLoseFocus = function(self)
        _OnLoseFocus(self)
        self:UpdateTrophyAnnouncementSize(chat_size)
    end

    local _UpdateAlpha = self.UpdateAlpha
    self.UpdateAlpha = function(self, alpha)
        _UpdateAlpha(self, alpha)
        if alpha > 0 then
            if self.type == ChatTypes.TrophyAnnouncement or self.type == ChatTypes.TrophyStatusAnnouncement then
                self.message:UpdateAlpha(0)
                self.user:UpdateAlpha(0)
                self.user:UpdateAlpha(alpha)

                self.skin_btn.text:UpdateAlpha(0)
                self.skin_txt:UpdateAlpha(0)

                self.trophy_btn.text:UpdateAlpha(alpha)
                self.trophy_txt:UpdateAlpha(alpha)
                self.trophy_txt2:UpdateAlpha(alpha)
                self.announcement:SetAlpha(alpha)
            else
                self.trophy_btn.text:UpdateAlpha(0)
                self.trophy_txt:UpdateAlpha(0)
                self.trophy_txt2:UpdateAlpha(0)
            end
        end
    end

    local _SetChatData = self.SetChatData
    self.SetChatData = function(self, type, alpha, message, m_colour, sender, s_colour, icondata)
        self.type = type

        if self.type == ChatTypes.TrophyAnnouncement or self.type == ChatTypes.TrophyStatusAnnouncement then
            if icondata == nil then
                return
            end

            self.trophy_data = json.decode(icondata)

            -- Debug
            -- print("self.trophy_data", self.trophy_data)
            -- dumptable(self.trophy_data)

            self.skin_data = nil

            if alpha > 0 then
                self.root:Show()
                self.skin_btn:Hide()
                self.skin_txt:Hide()
                self.flair:Hide()
                self.announcement:Hide()
                self.systemmessage:Hide()
            else
                self.root:Hide()
            end

            self.message:Hide()

            -- Use the way how skin announcement works.
            local SHOW_USER_NAME_ON_LEFT = false

            if self.type == ChatTypes.TrophyStatusAnnouncement then
                SHOW_USER_NAME_ON_LEFT = true
            end

            if not SHOW_USER_NAME_ON_LEFT then
                self.user:Hide()
            else
                if sender then
                    self.user:Show()
                    self.user:SetTruncatedString(sender, self.user_width, self.user_max_chars, true)
                    self.user:SetPosition(self.user:GetRegionSize() * -0.5 - 330, 0)

                    local r,g,b = unpack(s_colour)
                    self.user:SetColour(r, g, b, alpha)
                else
                    self.user:Hide()
                end
            end

            self.trophy_btn:Show()
            self.trophy_txt:Show()
            self.trophy_txt2:Show()

            local trophy_title = self.trophy_data.category_name and
                                 self.trophy_data.trophy_name and
                                 GetTrophyTitle(self.trophy_data.category_name, self.trophy_data.trophy_name) or
                                 ""

            -- Trophy string color
            -- local r, g, b = unpack(s_colour)
            -- self.trophy_btn:SetTextColour(r, g, b, alpha)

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
                            record_label = GetTrophyLabel(self.trophy_data.category_name, self.trophy_data.trophy_name) or "",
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
                self.trophy_btn.text:UpdateAlpha(alpha)
            else
                self.trophy_btn:Hide()
            end

            -- Trophy name color
            local r, g, b = unpack(UICOLOURS.GOLD_FOCUS)
            self.trophy_txt:SetColour(r, g, b, alpha)
            self.trophy_txt:SetString(trophy_title)

            if trophy_chat_string2 then
                local r, g, b = unpack(UICOLOURS.WHITE)
                self.trophy_txt2:SetColour(r, g, b, alpha)
                self.trophy_txt2:SetString(trophy_chat_string2)
            else
                self.trophy_txt2:Hide()
            end

            self:UpdateTrophyAnnouncementPosition()
        else
            self.trophy_btn:Hide()
            self.trophy_txt:Hide()
            self.trophy_txt2:Hide()
            _SetChatData(self, type, alpha, message, m_colour, sender, s_colour, icondata)
        end

        if self.type == ChatTypes.TrophyAnnouncement or self.type == ChatTypes.TrophyStatusAnnouncement then
            self.announcement:SetAnnouncement("trophy")
            self.announcement:SetAlpha(alpha)
            -- Add some offset to fit in the circle bg.
            self.announcement.announcement_img:SetScale(0.7)
            self.announcement.announcement_img:SetPosition(-0.5, 32)
        else
            -- Restore to the default values.
            self.announcement.announcement_img:SetScale(1.35)
            self.announcement.announcement_img:SetPosition(0, 31)
        end
    end
end

return chatline_classpostconstruct