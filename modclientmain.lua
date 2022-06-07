local modname = "KaAchievement"
local screenname = modname

local KaAchievementsPanel = require "widgets/kaachievementspanel"

AddClassPostConstruct("screens/redux/compendiumscreen", function(self)
    local panel = KaAchievementsPanel()
    panel:Hide()

    self.subscreener.sub_screens[screenname] = self.panel_root:AddChild(panel)

    local menubutton = self.subscreener:MenuButton("Kyno Adai Achievements", screenname, "Description of KaAchievements", self.tooltip)

    self.subscreener.menu:AddCustomItem(menubutton)

    -- Set as default selection
    -- self.subscreener:OnMenuButtonSelected(screenname)
end)
