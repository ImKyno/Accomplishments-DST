require("init/kaachievementconstants")

local _G 					= GLOBAL
local modname 				= "KaAchievement"
local screenname 			= modname
local KaAchievementsPanel 	= require("widgets/kaachievementspanel")
local ClusterPanel 			= require("widgets/kaachievementsclusterpanel")

-- AddClassPostConstruct("screens/redux/compendiumscreen", ...)
AddClassPostConstruct("screens/redux/compendiumscreen", function(self)
    local menubutton = self.subscreener:MenuButton(_G.STRINGS.ACCOMPLISHMENTS.UI.TITLE, screenname, _G.STRINGS.ACCOMPLISHMENTS.UI.DESC, self.tooltip)

    local panel = ClusterPanel()
    panel:Hide()

    self.subscreener.sub_screens[screenname] = self.panel_root:AddChild(panel)
    self.subscreener.menu:AddCustomItem(menubutton)

    -- Set as default selection.
    -- self.subscreener:OnMenuButtonSelected(screenname)
end)

require("achievements/kaachievementloader")

-- Register all entries into loader
_G.KaAchievementLoader = _G.KaAchievementLoader()

for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
    -- require("achievements/achievements_xxxx")
    require("achievements/achievements_" .. string.lower(categoryName))

    -- _G.RegisterXxxxAchievementEntries(_G.KaAchievementLoader.entries)
    _G["Register" .. _G.FirstToUpper(string.lower(categoryName)) .. "AchievementEntries"](_G.KaAchievementLoader.entries)
end
