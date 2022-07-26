require("kaachievement_utils/strings")
require("kaachievement_utils/constants")

function GetCompletedVarName(category_name, achievement_name)
    return string.format("completed_%s_%s", category_name, achievement_name)
end

-- function PushAchievementScreen()
local function PushAchievementScreen(userid)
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
                TheFrontEnd.kaAchievementsNotifPopUp = KaAchievementsNotifPopUp(TheFrontEnd, ThePlayer)
            end

            if key == KEY_F1 then
                TheFrontEnd.kaAchievementsNotifPopUp:FadeIn()
            elseif key == KEY_F2 then
                TheFrontEnd.kaAchievementsNotifPopUp:FadeOut()
            elseif key == KEY_F4 then
                PushAchievementScreen()
            end
        end
    end
end

