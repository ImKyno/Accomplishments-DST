name                        = "󰀭 Accomplishments"
version                     = "1.4-A"
description                 =
ChooseTranslationTable({
[[
󰀭 This mod adds an entire Achievements system to the game!

󰀃 Trivial and dangeours tasks of the game are now filled with many Achievements to unlock! Dare you prove yourself to get all of them and be the Defier of Odds? The Constant is waiting.

󰀏 Each world has its own Achievements, that means you can have multiple worlds with different Achievements to unlock! Increasing the replayability of the game!

󰀏 Achievements can be viewed in-game at the Scoreboard or using the Hotkey "F4". If you have Mods in Menu API, you can check your Achievements at the Compendium.

󰀌 Mod Version: 1.4-A
󰀧 Update: Release
]],
["zht"] =
[[
󰀭 本模組為遊戲增加了一個完整的成就系統。

󰀃 遊戲中的冒險和生存瑣事，現在一個個都變成了任務與成就等著你來解鎖！
　　你敢挑戰完成所有成就來證明自己嗎？

󰀏 每個世界都有自己獨立的成就紀錄，讓你同時擁有不同世界的成就解鎖進度，
　　增加遊戲的可玩性！

󰀏 可以在遊戲內使用熱鍵「F4」查看成就，或按下在玩家列表（tab）右方的
　　小獎盃圖示打開成就。
]],
["zh"] =
[[
󰀭 这个模组为游戏添加了完整的成就系统！

󰀃 游戏的琐碎和危险任务现在充满了许多成就来解锁！ 你敢证明自己获得
　　所有这些并成为挑战者吗？

󰀏 每个世界都有自己的成就，这意味着您可以拥有多个不同成就的世界来解锁！
　　增加游戏的可玩性！

󰀏 可以在游戏内的记分牌或使用热键「F4」查看成就。 或者TAB-名字后的
　　小图标打开成就。
]],
})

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
        hover = "Choose the translation for the mod if needed",
        options =
        {
            {
                description = "English (en)",
                -- hover = "",
                data = "en"
            },
            {
                description = "한국어 (kr)",
                hover = "Credit: AFS Co. Ltd.",
                data = "kr"
            },
            {
                description = "简体中文 (zh)",
                hover = "Credit: 去码头整点薯条",
                data = "zh"
            },
            {
                description = "正體中文 (zht)",
                hover = "Credit: 抹茶拿鐵",
                data = "zht"
            },
        },
        default = "en",
    },
}
