local KA_DEBUG_UTILS = false

STRINGS.ACCOMPLISHMENTS = require("kaachievement_utils/strings_en").ACCOMPLISHMENTS

function ApplyLocalization()
    local supportedLangs =
    {
        kr = true,
        zh = true,
        zht = true,
    }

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

    for langCode,_ in pairs(supportedLangs) do
        if _G.LanguageTranslator.languages[langCode] == nil then
            _G.LanguageTranslator.languages[langCode] = {}
        end
        LinearizeTable("STRINGS", require("kaachievement_utils/strings_" .. langCode), _G.LanguageTranslator.languages[langCode])
    end
end

ApplyLocalization()

require("kaachievement_utils/constants")

function GetCompletedVarName(category_name, achievement_name)
    return string.format("completed_%s_%s", category_name, achievement_name)
end

-- function PushAchievementScreen()
function PushAchievementScreen(userid)
    local userid = userid or (ThePlayer and ThePlayer.userid) or TheNet:GetUserID()
    local TheFrontEnd = TheFrontEnd

    assert(TheFrontEnd ~= nil)

    if TheFrontEnd.achievementScreen then
        TheFrontEnd:PopScreen(TheFrontEnd.achievementScreen)
        TheFrontEnd.achievementScreen = nil
    end

    local KaAchievementsPopup = require("screens/kaachievementspopup");
    TheFrontEnd.achievementScreen = KaAchievementsPopup(TheWorld and TheWorld.net.components.shardstate:GetMasterSessionId() or nil, userid);
    TheFrontEnd:PushScreen(TheFrontEnd.achievementScreen);
end

-- function KeyHandler(key, down)
-- For debugging.
function KaAchievementKeyHandler(key, down)
    if down then
        local TheFrontEnd = TheFrontEnd
        if TheFrontEnd then
            if TheFrontEnd.kaAchievementsNotifPopUp == nil then
                local KaAchievementsNotifPopUp = require("widgets/kaachievementsnotifpopup")
                TheFrontEnd.kaAchievementsNotifPopUp = KaAchievementsNotifPopUp(ThePlayer)
            end

            if KA_DEBUG_UTILS then
                if key == KEY_F1 then
                    TheFrontEnd.kaAchievementsNotifPopUp:PushFake()
                elseif key == KEY_F2 then
                    TheFrontEnd.kaAchievementsNotifPopUp:FadeOut()
                end
            end

            if key == KEY_F4 and (KA_DEBUG_UTILS or TheWorld ~= nil)then
                PushAchievementScreen()
            end
        end
    end
end

function GetKaAchievementLoader()
    if _G.TheKaAchievementLoader == nil then
        local KaAchievementLoader = require("kaachievementloader")
        _G.TheKaAchievementLoader = KaAchievementLoader()
    end
    return _G.TheKaAchievementLoader
end
