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
local icons_per_row = 4
local total_width = dialog_w / 0.7
local spacing     = (total_width - icons_per_row * icon_size) / (icons_per_row + 1)

-- Class KaAchievementsCandidatesWidget
local KaAchievementsCandidatesWidget = Class(Widget, function(self)
    Widget._ctor(self, "KaAchievementsCandidatesWidget")

    self.root = self:AddChild(Widget("root"))

    self.dialog = self.root:AddChild(TEMPLATES.RectangleWindow(dialog_w, dialog_h))
    local r,g,b,a = unpack(UICOLOURS.BROWN_DARK)
    self.dialog:SetBackgroundTint(r,g,b,a)
    self.dialog:SetPosition(0,0)
    -- self.dialog.top:Hide() -- top crown

    self.group = self.root:AddChild(Widget("group"))

    self.candidates = {}
    if true then
        for j,size in ipairs({"small", "medium"}) do
            for i = 1, 9 do
                local candidate =
                {
                    hover    = STRINGS.NAMES[string.format("OCEANFISH_%s_%d", string.upper(size), i)],
                    tex      = string.format("oceanfish_%s_%d_inv.tex", size, i),
                    unlocked = (i == 2) or (i == 6),
                }
                table.insert(self.candidates, candidate)
            end
        end
    end

    if false then
        local weapons =
        {
            batbat          = true,
            blowdart_fire   = true,
            blowdart_pipe   = true,
            blowdart_sleep  = true,
            blowdart_yellow = true,
            boomerang       = true,
            firestaff       = true,
            glasscutter     = true,
            hambat          = true,
            icestaff        = true,
            nightstick      = true,
            nightsword      = true,
            ruins_bat       = true,
            spear           = true,
            staff_tornado   = true,
            trident         = true,
            whip            = true,
            bullkelp_root   = true,
            tentaclespike   = true,
            waterplant_bomb = true,
            cutless         = true,
        }

        for k,v in pairs(weapons) do
            local candidate =
            {
                hover    = STRINGS.NAMES[string.upper(k)],
                tex      = k .. ".tex",
                unlocked = true,
            }
            table.insert(self.candidates, candidate)
        end
    end

    if false then
        local PLANT_DEFS = require("prefabs/farm_plant_defs").PLANT_DEFS

        for k,v in pairs(PLANT_DEFS) do
            local prefabName = (k == "randomseed" and "seeds" or (k.."_seeds"))
            local candidate =
            {
                hover    = STRINGS.NAMES[string.upper(prefabName)],
                tex      = prefabName .. ".tex",
                unlocked = true,
            }
            table.insert(self.candidates, candidate)
        end
    end

    self.images = {}
    local max_rows = 0

    for i,candidate in ipairs(self.candidates) do
        local img = self.group:AddChild(Image(GetInventoryItemAtlas(candidate.tex), candidate.tex))
        local col = (i - 1) % icons_per_row             -- 0-based
        local row = math.floor((i - 1) / icons_per_row) -- 0-based
        max_rows = math.max(max_rows, row + 1)

        img:ScaleToSize(icon_size * 0.9, icon_size * 0.9)
        img:SetPosition(icon_size/2 + spacing + col * (icon_size + spacing), - icon_size/2 - spacing - row * (icon_size + spacing))
        img:SetHoverText(candidate.hover)

        if not candidate.unlocked then
            img:SetTint(unpack(UICOLOURS.BLACK))
        else
            img.check_icon = img:AddChild(Image("images/frontend_redux.xml", "accountitem_frame_arrow.tex")) -- This is the "check" icon
            img.check_icon:ScaleToSize(icon_size*0.5, icon_size*0.5)
            img.check_icon:SetPosition(icon_size*0.45, -icon_size*0.45)
        end

        table.insert(self.images, img)

        self.group:AddChild(img)
    end

    local total_height = max_rows * icon_size + (max_rows + 1) * spacing
    self.group:SetPosition(-total_width/2, total_height/2)

    -- local bg = self.root:AddChild(Image("images/global.xml", "square.tex"))
    -- bg:SetPosition(0, 0)
    -- bg:SetTint(0,1,0,0.2)
    -- bg:ScaleToSize(total_width, total_height)

    print("max_rows", max_rows)
    print("icon_size", icon_size)
    print("spacing", spacing)
    print("total_height", total_height)

    self.dialog:SetSize(dialog_w, total_height)
end)

return KaAchievementsCandidatesWidget
