require("init/achievements_strings")
require("init/kaachievementconstants")
require("init/rpc")

-- Mod Dependencies.
local _G        = GLOBAL
local require   = _G.require
local modname   = "KaAchievement"

-- Mod Assets.
Assets =
{
    Asset("IMAGE", "images/achievementsimages/achievementsimages.tex"),
    Asset("ATLAS", "images/achievementsimages/achievementsimages.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg.xml"),

    Asset("IMAGE", "images/achievementsimages/achievements_bg_black.tex"),
    Asset("ATLAS", "images/achievementsimages/achievements_bg_black.xml"),
}

-- Import all achievement files
for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
    -- require("achievements/achievements_xxxx")
    require("achievements/achievements_" .. string.lower(categoryName))
end

-- RegisterAchievementEntriesWithBundle(bundle)
local function RegisterAchievementEntriesWithBundle(bundle)
    for i,categoryName in ipairs(TUNING.KAACHIEVEMENT.CATEGORIES) do
        -- Call RegisterXxxxAchievementEntries()
        _G["Register" .. _G.FirstToUpper(string.lower(categoryName)) .. "Achievements"](bundle)
    end
end

-- AddPlayerPostInit(...)
AddPlayerPostInit(function(player)
    if player.kaAchievementData == nil then player.kaAchievementData = {} end

    -- Server only.
    if not _G.TheNet:GetIsClient() then
        player:AddComponent("kaAchievementManager")
    end

    RegisterAchievementEntriesWithBundle({player=player})
end)

-- AddPrefabPostInit("world", ...)
AddPrefabPostInit("world", function(world)
    RegisterAchievementEntriesWithBundle({world=world})
end)

-- AddPrefabPostInitAny(...)
AddPrefabPostInitAny(function(inst)
    -- Farm seeds
    if inst:HasTag("farm_plant") then
        RegisterAchievementEntriesWithBundle({seed=inst})
    end
end)

local controls = nil  -- For debugging in-game pop-up screen

-- AddClassPostConstruct("widgets/controls", ...)
AddClassPostConstruct("widgets/controls", function(inst)
    local KaAchievementsNotifPopUp = require("widgets/kaachievementsnotifpopup")
    inst.kaAchievementsNotifPopUp = inst.bottom_root:AddChild(KaAchievementsNotifPopUp())
    controls = inst
end)

-- function KeyHandler(key, down)
-- For debugging in-game pop-up screen
function KeyHandler(key, down)
    if down then
        if controls then
            if key == _G.KEY_F1 then
                controls.kaAchievementsNotifPopUp:FadeIn()
            elseif key == _G.KEY_F2 then
                controls.kaAchievementsNotifPopUp:FadeOut()
            end
        end
    end
end

-- For debugging in-game pop-up screen
_G.TheInput:AddKeyHandler(KeyHandler)
