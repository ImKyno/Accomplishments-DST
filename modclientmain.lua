local _G                   = GLOBAL
local modName              = "KaAchievement"
local screenname           = modName

require("kaachievement_utils/strings")
if GetModConfigData("lang") ~= "en" then
    _G.STRINGS.ACCOMPLISHMENTS = require("kaachievement_utils/strings_" .. GetModConfigData("lang")).ACCOMPLISHMENTS
end

_G.TheKaAchievementLoader = nil
require("kaachievement_utils/utils")
_G.TheKaAchievementLoader = _G.GetKaAchievementLoader()

-- Mod Assets.
Assets =
{
    Asset("IMAGE", "images/achievementsimages/achievements_images.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_images.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_buttons.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_buttons.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg_black.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg_black.xml"),
}

-- AddClassPostConstruct("screens/redux/compendiumscreen", ...)
AddClassPostConstruct("screens/redux/compendiumscreen", function(self)
    local menubutton = self.subscreener:MenuButton(_G.STRINGS.ACCOMPLISHMENTS.UI.TITLE, screenname, _G.STRINGS.ACCOMPLISHMENTS.UI.DESC, self.tooltip)

    local panel = require("widgets/kaachievementsclusterpanel")()
    panel:Hide()

    self.subscreener.sub_screens[screenname] = self.panel_root:AddChild(panel)
    self.subscreener.menu:AddCustomItem(menubutton)

    -- Set as default selection.
    -- self.subscreener:OnMenuButtonSelected(screenname)
end)

_G.TheInput:AddKeyHandler(_G.KaAchievementKeyHandler)

local supportedLangs =
{
    zht = true,
    kr = true,
}

local langCode = _G.LanguageTranslator.defaultlang

if langCode ~= nil and supportedLangs[langCode] then
    -- Recursive function to process table structure
    local function LinearizeTable(base, src, dst)
        _G.assert(dst ~= src)
        for k,v in pairs(src) do
            local path = base.."."..k
            if type(v) == "table" then
                LinearizeTable(path, v, dst)
            else
                dst[path] = v
            end
        end
    end

    _G.LanguageTranslator.languages[langCode] = {}
    LinearizeTable("STRINGS", require("kaachievement_utils/strings_" .. langCode), _G.LanguageTranslator.languages[langCode])
end

print(modName, "Loaded modclientmain.lua")
