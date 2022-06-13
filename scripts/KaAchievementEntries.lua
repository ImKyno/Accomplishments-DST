CheckType =
{
    NE = 0,
    EQ = 1,
    LT = 2,
    LE = 3,
    GT = 4,
    GE = 5,
}

KaAchievementEntries =
{
    numKilledMob =
    {
        title     = "Hunter",
        desc      = "Kill 10 mobs.",
        target    = 10,
        checkType = CheckType.GE,
    },
    numEatenFood =
    {
        title     = "Eater",
        desc      = "Eat 5 foods.",
        target    = 5,
        checkType = CheckType.GE,
    },
    Check = function(nameEntry, value)
        local task   = KaAchievementEntries[nameEntry]
        local result = false

        if task ~= nil and value ~= nil then
            if task.checkType == CheckType.GE then
                result = (value >= task.target)
            else
                assert(false)  -- Should not go here
                result = false
            end
        end

        return result
    end
}
