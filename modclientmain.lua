require "kaachievementconstants"

local modname = "KaAchievement"
local screenname = modname
local KaAchievementsPanel = require "widgets/kaachievementspanel"

AddClassPostConstruct("screens/redux/compendiumscreen", function(self)
    local menubutton = self.subscreener:MenuButton(TUNING.KAACHIEVEMENT.SCREEN.TITLE, screenname, TUNING.KAACHIEVEMENT.SCREEN.DESC, self.tooltip)

    local panel = KaAchievementsPanel()
    local old_onclick = menubutton.onclick
    menubutton:SetOnClick(function() panel:PushWaitingPopup() old_onclick(); end)
    panel:Hide()

    self.subscreener.sub_screens[screenname] = self.panel_root:AddChild(panel)
    self.subscreener.menu:AddCustomItem(menubutton)

    -- Set as default selection
    -- self.subscreener:OnMenuButtonSelected(screenname)
end)
