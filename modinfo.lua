name                        = "󰀭 Accomplishments"
version                     = "1.4-A"
description                 = [[
󰀭 This mod adds an entire Achievements system to the game!

󰀃 Trivial and dangeours tasks of the game are now filled with many Achievements to unlock! Dare you prove yourself to get all of them and be the Defier of Odds? The Constant is waiting.

󰀏 Each world has its own Achievements, that means you can have multiple worlds with different Achievements to unlock! Increasing the replayability of the game!

󰀏 Achievements can be viewed in-game at the Scoreboard or using the Hotkey "F4". If you have Mods in Menu API, you can check your Achievements at the Compendium.

󰀌 Mod Version: 1.4-A
󰀧 Update: Release
]]

author                      = "Kyno and Adai"
api_version                 = 10
priority                    = 0

dst_compatible              = true
all_clients_require_mod     = true
client_only_mod             = false

server_filter_tags          = {"Accomplishments", "Achievements", "Trophies", "ACM", "Entertainment", "Kyno", "Adai"}

icon                        = "ModiconACM.tex"
icon_atlas                  = "ModiconACM.xml"

configuration_options =
{
    {
        name = "lang",
        label = "Language",
        hover = ChooseTranslationTable({
            "Choose the translation for the mod if needed",
            ["zht"] = "選擇翻譯語言",
        }),
        options =
        {
            {
                description = "English (Default)",
                -- hover = "",
                data = "en"
            },
            {
                description = "Korean",
                data = "kr"
            },
            {
                description = "Traditional Chinese",
                data = "zht"
            },
        },
        default = "en",
    },
}
