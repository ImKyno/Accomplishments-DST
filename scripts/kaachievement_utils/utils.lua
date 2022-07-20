require("kaachievement_utils/strings")
require("kaachievement_utils/constants")

function GetCompletedVarName(category_name, achievement_name)
    return string.format("completed_%s_%s", category_name, achievement_name)
end
