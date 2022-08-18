require("kaachievement_utils/utils")

local Widget      = require("widgets/widget")
local TEMPLATES   = require("widgets/redux/templates")
local Image       = require("widgets/image")
local ImageButton = require("widgets/imagebutton")
local Text        = require("widgets/text")

local modName     = "KaAchievement"

local dialog_w    = 130
local dialog_h    = 200
local icon_size   = 40
local icons_per_row = 5
local total_width = dialog_w / 0.7
local spacing     = (total_width - icons_per_row * icon_size) / (icons_per_row + 1)
local v_spacing   = math.max(spacing, 3)

-- Class KaAchievementsCandidatesWidget
local KaAchievementsCandidatesWidget = Class(Widget, function(self, unlockedList)
    Widget._ctor(self, "KaAchievementsCandidatesWidget")

    self.root = self:AddChild(Widget("root"))

    self.dialog = self.root:AddChild(TEMPLATES.RectangleWindow(dialog_w, 0))
    local r,g,b,a = unpack(UICOLOURS.BROWN_DARK)
    self.dialog:SetBackgroundTint(r,g,b,a)
    self.dialog:SetPosition(0,0)
    -- self.dialog.top:Hide() -- top crown

    -- Example of the unlockedList:
    -- unlockedList =
    -- {
    --     seeds = true,
    --     spear = false,
    --     oceanfish_small_5 = true,
    -- }

    self.counter = 0
    self:Bake(unlockedList or {})
end)

function KaAchievementsCandidatesWidget:Bake(unlockedList)
    unlockedList = unlockedList or {}

    if self.unlockedList then
        if self.unlockedList == unlockedList and unlockedList ~= {} then
            if self:IsVisible() or self.counter == 0 then
                self:Hide()
            else
                self:Show()
            end
            return
        end
    end

    if self.group then
        self.group:Kill()
    end

    self.group = self.root:AddChild(Widget("group"))
    self.candidates = {}

    if true then
        for j,size in ipairs({"small", "medium"}) do
            for i = 1, 9 do
                local prefab = string.format("oceanfish_%s_%d", size, i)
                local unlocked = unlockedList[prefab] and true or nil
                local candidate =
                {
                    prefab   = prefab,
                    hover    = STRINGS.NAMES[string.format("OCEANFISH_%s_%d", string.upper(size), i)] .. "\n" .. prefab,
                    tex      = string.format("oceanfish_%s_%d_inv.tex", size, i),
                    unlocked = unlocked,
                }

                table.insert(self.candidates, candidate)
            end
        end
    end

    if true then
        for prefab,bool in pairs(KaAllWeapons) do
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        local PLANT_DEFS = require("prefabs/farm_plant_defs").PLANT_DEFS

        for k,v in pairs(PLANT_DEFS) do
            local prefab = k
            local texName = (k == "randomseed" and "seeds" or (k.."_seeds"))
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(texName)] .. "\n" .. texName,
                tex      = texName .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        local fertDefs = require("prefabs/fertilizer_nutrient_defs")

        for i,v in ipairs(fertDefs.SORTED_FERTILIZERS) do
            local prefab = v
            local fertDef = fertDefs.FERTILIZER_DEFS[prefab]
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[fertDef.name] .. "\n" .. prefab,
                tex      = fertDef.inventoryimage,
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        local allFoods = {}
        local preparedFoods = require("preparedfoods")
        local preparedNonFoods = require("preparednonfoods")

        for k,_ in pairs(preparedFoods) do allFoods[k] = true end
        for k,_ in pairs(preparedNonFoods) do allFoods[k] = true end

        for k,v in pairs(allFoods) do
            local prefab = k
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        for k,v in pairs(KaAllRelics) do
            local prefab = k
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        for k,v in pairs(KaAllBooks) do
            local prefab = k
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        local preparedfoods_warly = require("preparedfoods_warly")
        for k,v in pairs(preparedfoods_warly) do
            local prefab = k
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        for k,v in pairs(KaAllSpiders) do
            local prefab = k
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = prefab,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    if true then
        for k,v in pairs(KaWx78Modules) do
            local prefab = k
            local unlocked = unlockedList[prefab] and true or nil
            local candidate =
            {
                prefab   = k,
                hover    = STRINGS.NAMES[string.upper(prefab)] .. "\n" .. prefab,
                tex      = prefab .. ".tex",
                unlocked = unlocked,
            }

            table.insert(self.candidates, candidate)
        end
    end

    local max_rows = 0
    local counter = 0

    for i,candidate in ipairs(self.candidates) do
        if unlockedList[candidate.prefab] ~= nil or candidate.unlocked then
            local img = self.group:AddChild(Image(GetInventoryItemAtlas(candidate.tex), candidate.tex))
            local col = counter % icons_per_row             -- 0-based
            local row = math.floor(counter / icons_per_row) -- 0-based

            max_rows = math.max(max_rows, row + 1)

            img:ScaleToSize(icon_size * 0.9, icon_size * 0.9)
            img:SetPosition(icon_size/2 + spacing + col * (icon_size + spacing), - icon_size/2 - v_spacing - row * (icon_size + v_spacing))
            img:SetHoverText(candidate.hover)

            if not candidate.unlocked then
                img:SetTint(unpack(UICOLOURS.BLACK))
            else
                img.check_icon = img:AddChild(Image("images/frontend_redux.xml", "accountitem_frame_arrow.tex")) -- This is the "check" icon
                img.check_icon:ScaleToSize(icon_size*0.5, icon_size*0.5)
                img.check_icon:SetPosition(icon_size*0.45, -icon_size*0.45)
            end

            self.group:AddChild(img)
            counter = counter + 1
        end
    end

    local total_height = max_rows * icon_size + (max_rows + 1) * v_spacing
    self.group:SetPosition(-total_width/2, total_height/2)

    -- local bg = self.root:AddChild(Image("images/global.xml", "square.tex"))
    -- bg:SetPosition(0, 0)
    -- bg:SetTint(0,1,0,0.2)
    -- bg:ScaleToSize(total_width, total_height)

    self.dialog:SetSize(dialog_w, total_height)

    self.unlockedList = unlockedList
    self.counter = counter

    if counter == 0 then
        print(modName, "KaAchievementsCandidatesWidget", "counter == 0, hide the widget.")
        self:Hide()
    else
        self:Show()
    end
end

return KaAchievementsCandidatesWidget
