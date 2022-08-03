return {
ACCOMPLISHMENTS =
{
    UI =
    {
        TITLE = "成就",
        PLAYER_VIEW_TITLE = "{name} 的成就",
        ACHIEVEMENT_VIEW_TITLE = "查看 {name} 的成就",
        DESC = "回顧你的成就",
        UNLOCKED = "已解鎖成就!",
        TITLE_MISSING = "Missing Title",
        DESC_MISSING = "Missing Description.",
        TITLE_HIDDEN = "Concealed Accomplishment",
        DESC_HIDDEN = "這是一個隱藏成就",
        HEADER = "String Here",
        FINISHED_TIME = "第 %s 天",
        FINISHED_TIME_UNKNOWN = "天數不明",
        FINISHED_IRL_TIME_FMT = "%X   %x",  -- https://www.lua.org/pil/22.1.html
        FINISHED_IRL_TIME_UNKNOWN = "日期不明",
        ACHIEVEMENT_BUTTON = "檢視成就",
        FILTER_BUTTON_ALL = "顯示全部",
        SETTINGS_BUTTON = "設定",
        PANEL =
        {
            DELETE = "刪除你目前的進度",
        },
        PANEL_SETTING =
        {
            SHOW_TIME = "顯示時間戳記",
            SHOW_TIME_HOVER = "顯示成就完成的時間",

            SHOW_COUNTER = "顯示進度",
            SHOW_COUNTER_HOVER = "顯示成就目前的進度",

            DELETE = "重置進度",
            DELETE_HOVER = "重置你的成就進度",
            DELETE_TITLE = "重置?",
            DELETE_DESC = "你確定要刪除你的成就資料嗎?\n(一旦重置便無法復原)",
        },
        CLUSTER_PANEL =
        {
            DELETE = "刪除",
            DELETE_TITLE = "刪除?",
            DELETE_DESC = "你確定要刪除這個資料嗎?\n(這會在你下次登入這個伺服器的時候，通知它重置你的資料)",
            EMPTY = "你還沒獲得過任何成就",
        },
        SERVER_LIST =
        {
            SERVERNAME_MISSING = "未知的伺服器",
            DESC_FMT = "最後更新日期: {date}",
        },
        CATEGORY =
        {
            MASTERY = "大師",
            COMBAT = "戰鬥",
            HUNT = "狩獵",
            BOSS = "巨獸",
            TIME = "時間",
            EXPLORATION = "探索",
            FARMING = "農田",
            SOCIAL = "社交",
            -- HIDDEN = "Concealed", Deprecated.
            CHARACTER = "角色",
            ACTIVITY = "Activity",
            MOD = "其它",
        },
        SORT =
        {
            DEFAULT = "排序: 預設",
            ALPHABETICALLY = "排序: 字母",
            UNLOCKED_LOCKED = "排序: 未解鎖/已解鎖",
            LOCKED_UNLOCKED = "排序: 已解鎖/未解鎖",
        },
    },
    MASTERY =
    {
        GENERIC_LABEL = "已完成",

        ALLTROPHY_TITLE = "Defier of Odds",
        ALLTROPHY_DESC = "恭喜你獲得所有成就!",

        ALLCOMBAT_TITLE = "Undefeated Warrior",
        ALLCOMBAT_DESC = "獲得所有戰鬥項目的成就",

        ALLHUNT_TITLE = "Professional Hunter",
        ALLHUNT_DESC = "獲得所有狩獵項目的成就",

        ALLBOSS_TITLE = "Slayer of Worlds",
        ALLBOSS_DESC = "獲得所有巨獸項目的成就",

        ALLTIME_TITLE = "Time Is a Prison",
        ALLTIME_DESC = "獲得所有時間項目的成就",

        ALLEXPLORATION_TITLE = "True Explorer",
        ALLEXPLORATION_DESC = "獲得所有探索項目的成就",

        ALLFARMING_TITLE = "Sit and Relax",
        ALLFARMING_DESC = "獲得所有農田項目的成就",

        ALLSOCIAL_TITLE = "Social Celebrity",
        ALLSOCIAL_DESC = "獲得所有社交項目的成就",

        -- Deprecated.
        -- ALLHIDDEN_TITLE = "It's a Secret After All",
        -- ALLHIDDEN_DESC = "Get all the Accomplishments from Concealed Category.",

        ALLCHARACTER_TITLE = "Jack of All Trades",
        ALLCHARACTER_DESC = "獲得所有角色項目的成就",

        ALLACTIVITY_TITLE = "Master of Activities",
        ALLACTIVITY_DESC = "Get all the Accomplishments from Activity Category.",
    },
    COMBAT =
    {
        GENERIC_LABEL = "已殺死",

        HOUND_TITLE = "The Houndmaster",
        HOUND_DESC = "總共擊殺 100 隻獵犬",

        WORM_TITLE = "Worms Armageddon",
        WORM_DESC = "總共擊殺 100 隻深淵蠕蟲",

        PIGMAN_TITLE = "Slaughterhouse",
        PIGMAN_DESC = "總共擊殺 40 隻豬人",

        BUNNYMAN_TITLE = "Hop! Hop! Hop!",
        BUNNYMAN_DESC = "總共擊殺 40 隻兔人",

        KRAMPUS_TITLE = "Naughty And Nice",
        KRAMPUS_DESC = "總共擊殺 10 隻坎普斯",

        ROCKY_TITLE = "It's Not A Rock!",
        ROCKY_DESC = "總共擊殺 5 隻石龍蝦",

        GHOST_TITLE = "Phasmophobia",
        GHOST_DESC = "在月圓的夜晚殺死 1 個鬼魂",

        SHARK_TITLE = "Maneater",
        SHARK_DESC = "在大海之中殺死 1 隻巨岩鯊",

        WALRUSDART_TITLE = "Back To You, Friend",
        WALRUSDART_DESC = "使用吹箭殺死 1 隻海象",
    },
    HUNT =
    {
        GENERIC_LABEL = "已獵殺",

        GENERIC_TITLE = "Hunter",
        GENERIC_DESC = "總共獵殺 10 隻野獸",

        GREATHUNTER_TITLE = "The Pridestalker",
        GREATHUNTER_DESC = "總共獵殺 20 隻野獸",

        KOALEFANTSUMMER_TITLE = "Summertime Hunting",
        KOALEFANTSUMMER_DESC = "獵殺 1 隻無尾象",

        KOALEFANTWINTER_TITLE = "It's Cold Outside",
        KOALEFANTWINTER_DESC = "獵殺 1 隻無尾冬象",

        WARG_TITLE = "Big Puppy",
        WARG_DESC = "獵殺 1 隻座狼",

        SPAT_TITLE = "Tempering Steel",
        SPAT_DESC = "獵殺 1 隻鋼鐵羊",

        LIGHTNINGGOAT_TITLE = "Lightning Bluff",
        LIGHTNINGGOAT_DESC = "獵殺 1 隻伏特山羊",

        PHLEGM_TITLE = "Sticky Situation",
        PHLEGM_DESC = "讓其它人幫你掙脫鋼鐵羊的黏液",

        ALLHUNT_TITLE = "The Hunt Is On!",
        ALLHUNT_DESC = "獵殺每一種野獸",
        ALLHUNT_LABEL = "已獵殺",
    },
    BOSS =
    {
        GENERIC_LABEL = "已擊敗",

        DEERCLOPS_TITLE = "Death Perception",
        DEERCLOPS_DESC = "擊敗獨眼巨鹿",

        MOOSE_TITLE = "Gone South",
        MOOSE_DESC = "Defeat a Moose. Or a Goose. Or both?",

        DRAGONFLY_TITLE = "No Fly Zone",
        DRAGONFLY_DESC = "擊敗龍蠅",

        RAGEDRAGONFLY_TITLE = "Fire Force",
        RAGEDRAGONFLY_DESC = "擊敗處於暴怒狀態的龍蠅",

        MALBATROSS_TITLE = "Waterfowl Hunting",
        MALBATROSS_DESC = "擊敗邪天翁",

        KLAUS_TITLE = "Merry Doom!",
        KLAUS_DESC = "擊敗克勞斯",

        RAGEKLAUS_TITLE = "Gifted to Death",
        RAGEKLAUS_DESC = "擊敗狂暴化的克勞斯",

        SHADOWCHESS_TITLE = "Checkmate!",
        SHADOWCHESS_DESC = "擊敗暗影西洋軍",

        MINOTAUR_TITLE = "Ancient History",
        MINOTAUR_DESC = "擊敗遠古守護者",

        BEARGER_TITLE = "BEARserker!",
        BEARGER_DESC = "擊敗熊貛",

        BEEQUEEN_TITLE = "Where's My Honey?",
        BEEQUEEN_DESC = "擊敗女王蜂",

        ANTLION_TITLE = "Ant Fodder",
        ANTLION_DESC = "擊敗蟻獅",

        TOADSTOOL_TITLE = "Froggers!",
        TOADSTOOL_DESC = "擊敗毒菌蟾蜍",

        MTOADSTOOL_TITLE = "Toxicity",
        MTOADSTOOL_DESC = "擊敗苦難蟾蜍",
        -- I personally thought this was a good idea, no fun.
        -- TOADSTOOLAXE_TITLE = "Why We Still Here? Just To Suffer?",
        -- TOADSTOOLAXE_DESC = "Defeat a Toadstool with axes.",

        STALKERCAVE_TITLE = "It's Not A Fossil!",
        STALKERCAVE_DESC = "擊敗復活骸骨",

        STALKERATRIUM_TITLE = "Shadow Redeemer",
        STALKERATRIUM_DESC = "擊敗遠古織影者",

        CRABKING_TITLE = "Krusty Krab",
        CRABKING_DESC = "擊敗帝王蟹",

        SPIDERQUEEN_TITLE = "Insecticide Regicide",
        SPIDERQUEEN_DESC = "擊敗蜘蛛女王",
        -- I don't think these 2 should be considered bosses, but mini-bosses?
        LEIF_TITLE = "Alive Forest",
        LEIF_DESC = "擊敗樹人守衛",

        EYEOFTERROR_TITLE = "Eye On You",
        EYEOFTERROR_DESC = "擊敗恐怖之眼",

        TWINSOFTERROR_TITLE = "Ophthalmologist",
        TWINSOFTERROR_DESC = "擊敗雙子魔眼",

        ALTERGUARDIAN_TITLE = "Celestial Onslaught",
        ALTERGUARDIAN_DESC = "擊敗天體英雄",

        LORDFRUITFLY_TITLE = "Bugbusters",
        LORDFRUITFLY_DESC = "擊敗果蠅王",

        DEERCLOPSYULE_TITLE = "I See Red",
        DEERCLOPSYULE_DESC = "在冬季盛宴期間擊敗冬王",

        ALLBOSSES_TITLE = "Conqueror of The Constant",
        ALLBOSSES_DESC = "擊敗所有巨獸",
    },
    TIME =
    {
        GENERIC_LABEL = "天",
        GENERIC_LABEL_PLURAL = "天",

        FIRSTNIGHT_TITLE = "The Beginning",
        FIRSTNIGHT_DESC = "成功活過你的第一個夜晚",

        TWENTY_TITLE = "Not Dead Yet",
        TWENTY_DESC = "連續存活 20 天",

        THIRTYFIVE_TITLE = "Stayin' Alive",
        THIRTYFIVE_DESC = "連續存活 35 天",

        FIFTYFIVE_TITLE = "I Will Survive",
        FIFTYFIVE_DESC = "連續存活 55 天",

        ONEHUNDRED_TITLE = "I'm A Survivor",
        ONEHUNDRED_DESC = "連續存活 100 天",

        FIVEHUNDRED_TITLE = "Enthusiast",
        FIVEHUNDRED_DESC = "連續存活 500 天",

        ONETHOUSAND_TITLE = "Legend",
        ONETHOUSAND_DESC = "連續存活 1000 天",

        POWCAKE_TITLE = "* Elevator Music *",
        POWCAKE_DESC = "讓一個粉末蛋糕腐壞，無論用什麼方法",
        POWCAKE_LABEL = "已腐壞",
    },
    EXPLORATION =
    {
        CAVESBIOME_TITLE = "To the Mines!",
        CAVESBIOME_DESC = "第一次進入洞穴",

        RUINSBIOME_TITLE = "Ruins Raider",
        RUINSBIOME_DESC = "第一次到達遠古遺跡",

        ARCHIVESBIOME_TITLE = "Forbidden Knowledge",
        ARCHIVESBIOME_DESC = "第一次到達遠古資料室",

        DECIDUOUSBIOME_TITLE = "Birchnutter",
        DECIDUOUSBIOME_DESC = "第一次發現樺木森林",

        MOSAICBIOME_TITLE = "Rocks n' Rolls",
        MOSAICBIOME_DESC = "第一次發現馬賽克地形",

        SWAMPBIOME_TITLE = "Tentacles and Mosquitos!",
        SWAMPBIOME_DESC = "第一次發現沼澤",

        MUSHROOMBIOME_TITLE = "Mushroom Kingdom",
        MUSHROOMBIOME_DESC = "第一次發現一個蘑菇森林",

        MOONMUSHBIOME_TITLE = "Moonshine Mushrooms",
        MOONMUSHBIOME_DESC = "第一次發現月亮石窟",

        ALLMUSHBIOME_TITLE = "Mushy Explorer",
        ALLMUSHBIOME_DESC = "發現三種蘑菇森林",
        ALLMUSHBIOME_LABEL = "已發現",

        LUNARBIOME_TITLE = "Fly Me To The Moon",
        LUNARBIOME_DESC = "第一次踏上月島",

        HERMITBIOME_TITLE = "A Lonely Crab",
        HERMITBIOME_DESC = "第一次踏上隱士之島",

        OASISBIOME_TITLE = "Wonderwall",
        OASISBIOME_DESC = "在沙漠中央發現一座神秘的湖泊",

        MONKEYBIOME_TITLE = "Monkey Paradise",
        MONKEYBIOME_DESC = "第一次到達月亮碼頭島",

        WATERLOGBIOME_TITLE = "Drifting Woods",
        WATERLOGBIOME_DESC = "在大海之中發現一座浮在水上的森林",

        ATRIUMBIOME_TITLE = "What Lies Beyond?",
        ATRIUMBIOME_DESC = "第一次到達中庭",
    },
    FARMING =
    {
        SOWALL_TITLE = "Sowing Machine",
        SOWALL_DESC = "種過每一種種子",
        SOWALL_LABEL = "已種植",

        FERTILIZERALL_TITLE = "That Smells For Sure!",
        FERTILIZERALL_DESC = "用每一種肥料施肥",
        FERTILIZERALL_LABEL = "已使用",

        GROWCROP_TITLE = "Plant Caretaker",
        GROWCROP_DESC = "養大 1 個作物",

        GROWGIANTCROP_TITLE = "Reap What You Sow",
        GROWGIANTCROP_DESC = "種出 1 個巨大作物",

        KILLWEED_TITLE = "Evil Garden",
        KILLWEED_DESC = "見識到雜草的力量",

        TILLING_TITLE = "It Ain't Much, But...",
        TILLING_DESC = "總共鋤地 200 次",
        TILLING_LABEL = "次",
        TILLING_LABEL_PLURAL = "次",

        TILLING2_TITLE = "It's Honest Work",
        TILLING2_DESC = "總共鋤地 400 次",

        ROTCROP_TITLE = "I Hate Plants",
        ROTCROP_DESC = "用槌子敲掉 10 個腐爛的巨大作物",
    },
    SOCIAL =
    {
        FIRSTDEATH_TITLE = "Welcome!",
        FIRSTDEATH_DESC = "第一次死亡",

        TENDEATH_TITLE = "Again?!?!",
        TENDEATH_DESC = "總共死過 10 次",

        SIXPLAYERS_TITLE = "We Play Together, We Die Together!",
        SIXPLAYERS_DESC = "在同時有 6 個玩家的世界遊玩",

        SAMECHARACTER_TITLE = "Three's Company",
        SAMECHARACTER_DESC = "在世界上有至少 3 個相同的角色",

        SOAKPLAYER_TITLE = "Summer Vacation",
        SOAKPLAYER_DESC = "用水球潑溼其他玩家 10 次",

        GIVEPLAYER_TITLE = "It's Dangerous To Go Alone!",
        GIVEPLAYER_DESC = "在能確保你自己的生存之後，把一些資源送給一個新來的玩家",

        BOSSFRIEND_TITLE = "Teamwork Is Dreamwork",
        BOSSFRIEND_DESC = "和其他玩家一起擊敗一隻王",

        REVIVEPLAYER_TITLE = "A Giving Heart",
        REVIVEPLAYER_DESC = "復活一個死去的玩家",

        EQUIPALL_TITLE = "Matching Attire",
        EQUIPALL_DESC = "同時在身體、頭部和手部裝備物品",

        KILLPLAYER_TITLE = "You're So Mean!",
        KILLPLAYER_DESC = "殺死另一個玩家",

        SLEEPPLAYER_TITLE = "Soniferous",
        SLEEPPLAYER_DESC = "用曼德拉草使其他玩家睡著",

        DOEMOTE_TITLE = "Express Yourself",
        DOEMOTE_DESC = "用表情動作向其他人表達你的真實心情",

        LITFLARE_TITLE = "Lights On The Sky",
        LITFLARE_DESC = "用信號彈向所有人顯示你的位置",

        HOLDCOMPASS_TITLE = "Intrepid Explorers",
        HOLDCOMPASS_DESC = "用羅盤告訴其他玩家你所在的位置",
    },
    CHARACTER =
    {
        WILSON1_TITLE = "The Beard Monster",
        WILSON1_DESC = "使用威爾森時，超過 20 天不刮鬍子",
        WILSON2_TITLE = "Beardless",
        WILSON2_DESC = "使用威爾森時，在沒有蓄鬍子的狀況下活過冬天",

        WILLOW1_TITLE = "Inflammable",
        WILLOW1_DESC = "使用薇洛時，用你的打火機烤 40 個食物",
        WILLOW1_LABEL = "已烤過",
        WILLOW2_TITLE = "This Is Fine",
        WILLOW2_DESC = "使用薇洛時，讓自己著火 1 分鐘",

        WOLFGANG1_TITLE = "I am Mighty!",
        WOLFGANG1_DESC = "使用沃爾夫岡時，用健身房鍛鍊到最大力量",
        WOLFGANG2_TITLE = "Empty Stomach",
        WOLFGANG2_DESC = "使用沃爾夫岡時，在瘦弱狀態下殺死 40 隻生物",
        WOLFGANG2_LABEL = "已殺死",

        WENDY1_TITLE = "Casper Meets Wendy",
        WENDY1_DESC = "使用溫蒂時，幫助 20 個小驚嚇",
        WENDY1_LABEL = "已幫助",
        WENDY2_TITLE = "Battle Sisters",
        WENDY2_DESC = "使用溫蒂時，和阿比蓋爾一起殺死 40 隻生物",
        WENDY2_LABEL = "已殺死",

        WX781_TITLE = "FIRE UP AND READY TO SERVE",
        WX781_DESC = "使用 WX-78 時，掃描過每一種能夠掃描的生物",
        WX781_LABEL = "已掃描",
        WX782_TITLE = "IT'S ALIVE!!!",
        WX782_DESC = "使用 WX-78 時，修復一個破損的齒輪機器",

        WICKERBOTTOM1_TITLE = "Bookworm",
        WICKERBOTTOM1_DESC = "使用薇克伯頓時，總共唸 40 次書",
        WICKERBOTTOM1_LABEL = "已唸過",
        WICKERBOTTOM2_TITLE = "Knowledge Is Power!",
        WICKERBOTTOM2_DESC = "使用薇克伯頓時，學會製作每一種書",
        WICKERBOTTOM2_LABEL = "已學習",

        -- I'll miss this one so much...
        -- WICKERBOTTOM2_TITLE = "It's Bedtime",
        -- WICKERBOTTOM2_DESC = "As Wickerbottom, fall asleep.",

        WOODIE1_TITLE = "Tree Hugger",
        WOODIE1_DESC = "使用伍迪時，以海狸型態砍斷 500 顆樹",
        WOODIE1_LABEL = "已砍斷",
        WOODIE2_TITLE = "Round 1, Fight!",
        WOODIE2_DESC = "使用伍迪時，以鹿型態殺死 40 隻生物",
        WOODIE2_LABEL = "已殺死",

        WAXWELL1_TITLE = "The Puppetmaster",
        WAXWELL1_DESC = "使用麥斯威爾時，用暗影戰士殺死 40 隻生物",
        WAXWELL1_LABEL = "已殺死",
        WAXWELL2_TITLE = "Total Shadow Mayhem",
        WAXWELL2_DESC = "使用麥斯威爾時，讓理智維持在瘋狂狀態至少 3 分鐘",

        WES1_TITLE = "Balloonmized!",
        WES1_DESC = "使用維斯時，被氣球殺死",
        WES2_TITLE = "Quakin' in My Boots",
        WES2_DESC = "使用維斯時，在地震之中死去",

        WATHGRITHR1_TITLE = "Valhalla Combatant",
        WATHGRITHR1_DESC = "使用薇格弗德時，擊敗 20 隻王",
        WATHGRITHR1_LABEL = "已擊敗",
        WATHGRITHR2_TITLE = "Brunhild's Battlecry",
        WATHGRITHR2_DESC = "使用薇格弗德時，在戰鬥中使用 3 種不同的戰歌",

        WEBBER1_TITLE = "Deadly Family",
        WEBBER1_DESC = "使用韋伯時，用蜘蛛殺死一隻蜘蛛女王",
        WEBBER2_TITLE = "Fuzzy Friends",
        WEBBER2_DESC = "使用韋伯時，和每一種蜘蛛做過朋友",

        WINONA1_TITLE = "FLEX TAPE!",
        WINONA1_DESC = "使用薇諾娜時，用可靠的膠帶修理 40 個物品",
        WINONA2_TITLE = "I Know Your Moves!",
        WINONA2_DESC = "使用薇諾娜時，躲過查理的攻擊 5 次",

        WORTOX1_TITLE = "Dodge This!",
        WORTOX1_DESC = "使用沃拓克斯時，利用你的傳送能力躲過攻擊",
        WORTOX2_TITLE = "Medic!",
        WORTOX2_DESC = "使用沃拓克斯時，總共治療 1000 點血量",

        WORMWOOD1_TITLE = "Soothing Aura",
        WORMWOOD1_DESC = "使用沃姆伍德時，在開花期間關心 100 個作物",
        WORMWOOD2_TITLE = "Spring Is Now",
        WORMWOOD2_DESC = "使用沃姆伍德時，在春天以外的季節開花",

        WARLY1_TITLE = "Delightful Taste",
        WARLY1_DESC = "使用沃利時，吃過所有在他菜單上的料理",
        WARLY1_LABEL = "已吃過",
        WARLY2_TITLE = "Chef's Hour",
        WARLY2_DESC = "使用沃利時，煮出每一種他的專屬料理",
        WARLY2_LABEL = "已烹煮",

        WURT1_TITLE = "Once Upon a Time...",
        WURT1_DESC = "使用沃特時，讀過每一本故事書",
        WURT1_LABEL = "已閱讀",
        WURT2_TITLE = "King Mermthur?",
        WURT2_DESC = "使用沃特時，見證一個魚人加冕為魚人王",

        WALTER1_TITLE = "Head Shot!",
        WALTER1_DESC = "使用沃爾特時，用可靠的彈弓殺死 40 隻生物",
        WALTER2_TITLE = "Best Friends Forever",
        WALTER2_DESC = "使用沃爾特時，讓沃比幫你拿東西",

        WANDA1_TITLE = "Twisted Tempo",
        WANDA1_DESC = "使用旺達時，用回春懷錶抵銷致命的攻擊",
        WANDA2_TITLE = "Timewinder",
        WANDA2_DESC = "使用旺達時，在年老的狀態用警鈴懷錶殺死 40 隻生物",

        WONKEY1_TITLE = "Nanas! Nanas!",
        WONKEY1_DESC = "使用 Wonkey 時，吃下 40 個香蕉",
        WONKEY2_TITLE = "Jack's Run",
        WONKEY2_DESC = "使用 Wonkey 時，戴著海盜頭巾和木劍，連續跑步 1 分鐘",
    },
    ACTIVITY =
    {
        HERMITQUEST_TITLE = "Supreme Helper Minion!",
        HERMITQUEST_DESC = "完成螃蟹隱士的每一項任務",

        COOKBOOK_TITLE = "Hell's Kitchen",
        COOKBOOK_DESC = "煮過每一種料理",
        COOKBOOK_LABEL = "已煮過",

        FAILEDDISH_TITLE = "Bad Cooker Day",
        FAILEDDISH_DESC = "烹飪的時候，總共煮出 10 次失敗料理",

        CATCHFISH_TITLE = "Masterfisher",
        CATCHFISH_DESC = "釣到每一種魚",

        FASTFISH_TITLE = "Fast and Fishious",
        FASTFISH_DESC = "在 30 秒內釣起一隻魚",

        ALLWEAPON_TITLE = "Warmaster",
        ALLWEAPON_DESC = "裝備過每一種武器",
        ALLWEAPON_LABEL = "已裝備",

        PIGKINGMG_TITLE = "Unpig Challenger",
        PIGKINGMG_DESC = "在豬王的小遊戲中贏得勝利",

        CRITTER_TITLE = "A Loyal Companion",
        CRITTER_DESC = "領養一隻毛茸茸的可愛小寵物",

        BEECROWN_TITLE = "My Liege!",
        BEECROWN_DESC = "有其他玩家對戴著蜂王冠的你鞠躬",

        BONEHELM_TITLE = "Insanity!",
        BONEHELM_DESC = "戴上骸骨頭盔",

        EYEBRELLA_TITLE = "Eye To The Sky!",
        EYEBRELLA_DESC = "戴上眼球傘",

        RUINSHAT_TITLE = "I am Royalty",
        RUINSHAT_DESC = "同時穿戴圖勒盔甲和圖勒皇冠",

        FOODKILL_TITLE = "Junk Food",
        FOODKILL_DESC = "靠吃東西自殺",

        STARVATION_TITLE = "Don't Starve",
        STARVATION_DESC = "死於飢餓",

        WINTERHEAT_TITLE = "Too Warm!",
        WINTERHEAT_DESC = "在冬天熱死",

        SUMMERFREEZE_TITLE = "Cool It!",
        SUMMERFREEZE_DESC = "在夏天凍死",

        GRIMGALETTE_TITLE = "The Undertaker",
        GRIMGALETTE_DESC = "因為吃下夢魘派而死",

        ORANGESTAFF_TITLE = "And... Poof!",
        ORANGESTAFF_DESC = "用橙寶石法杖進行瞬移",

        GREENAMULET_TITLE = "50% OFF!",
        GREENAMULET_DESC = "用綠寶石護符製作東西",

        ALCHEMY_TITLE = "Master of Science",
        ALCHEMY_DESC = "建造一個煉金引擎",

        PRESTIHATI_TITLE = "Hat Trick",
        PRESTIHATI_DESC = "建造一個魔法帽子",

        SMANIPULATOR_TITLE = "Master of Shadows",
        SMANIPULATOR_DESC = "建造一個暗影操縱儀",

        PIGKING_TITLE = "Golden Shower",
        PIGKING_DESC = "和豬王交易",

        PLANTFLOWER_TITLE = "What a Lovely Day",
        PLANTFLOWER_DESC = "種一朵漂亮的花，真香",

        PIGFOLLOWER_TITLE = "Pig Pen",
        PIGFOLLOWER_DESC = "同時擁有 6 個豬人跟隨者，開派對囉!",

        BUNNYFOLLOWER_TITLE = "Fluffy Followers",
        BUNNYFOLLOWER_DESC = "同時擁有 6 個兔人跟隨者，太混亂啦!",

        LOBSTERFOLLOWER_TITLE = "Tough Crowd",
        LOBSTERFOLLOWER_DESC = "同時擁有 4 個石龍蝦跟隨者，Snappy!",

        SMALLBIRD_TITLE = "Not Your Momma",
        SMALLBIRD_DESC = "Witness the miracle of Tallbird motherhood.",

        ARCHIVESPOWER_TITLE = "Turn On The Lights!",
        ARCHIVESPOWER_DESC = "喚醒遠古資料室的力量",

        SOOTHTREE_TITLE = "Tree Whisperer",
        SOOTHTREE_DESC = "安撫一個生氣的樹人守衛",

        BIGTENTACLE_TITLE = "Tentacle Express",
        BIGTENTACLE_DESC = "用最不時髦的方式旅行",

        WORMHOLE_TITLE = "Worming My Way In",
        WORMHOLE_DESC = "跳入一個噁心的洞",

        TURTLE_TITLE = "Turtle Turtling!",
        TURTLE_DESC = "同時穿戴蝸牛盔甲和甲殼頭盔",

        DBEEFALO_TITLE = "Beast of the Bottomless Stomach",
        DBEEFALO_DESC = "馴化一頭野生的牛",

        PANDORASCHEST_TITLE = "Big Bounty!",
        PANDORASCHEST_DESC = "開啟一個遺跡迷宮裡的箱子",

        POTATOCUP_TITLE = "There Are Some Who Call Him...",
        POTATOCUP_DESC = "Obtain the legendary Potato Cup.",

        EYETURRET_TITLE = "Impenetrable Defense",
        EYETURRET_DESC = "建造一個眼球雷射塔",

        ONEHP_TITLE = "Not Even Close, Baby!",
        ONEHP_DESC = "在受到攻擊後血量剩下 1 點",

        BEEBOX_TITLE = "Busy Bee",
        BEEBOX_DESC = "從滿到流蜜的蜂箱採收一些蜂蜜",

        OPALSTAFF_TITLE = "Corrupted by The Moon",
        OPALSTAFF_DESC = "見證月亮的力量降臨到一支法杖上",

        CHESTER_TITLE = "Transmutagen",
        CHESTER_DESC = "在月圓的夜晚轉化切斯特",

        HUTCH_TITLE = "Jukebox",
        HUTCH_DESC = "讓哈奇變成一個移動音樂盒",

        SLURPER_TITLE = "Living Hat",
        SLURPER_DESC = "把一隻啜食獸從洞穴帶到地表",

        SEWITEM_TITLE = "Quick And Thimble",
        SEWITEM_DESC = "展現你驚人的裁縫技巧",

        GLOMMER_TITLE = "Bzzort!",
        GLOMMER_DESC = "在月圓的夜晚發現格羅姆之花",

        KRAMPUS_TITLE = "You've Been Naughty",
        KRAMPUS_DESC = "第一次召喚坎普斯",

        LUNARPOTION_TITLE = "Lunar Experiment",
        LUNARPOTION_DESC = "用月亮精華液轉化一樣東西",

        PURPLESTAFF_TITLE = "Travelling Through Space",
        PURPLESTAFF_DESC = "用紫寶石法杖傳送自己",

        ROSEFLOWER_TITLE = "It's Pricky",
        ROSEFLOWER_DESC = "在拔花的時候刺到自己的手指",

        WEREPIG_TITLE = "The Shapeshifter",
        WEREPIG_DESC = "看到一個豬人顯露它的祕密身分",

        TUMBLEWEED_TITLE = "High Noon",
        TUMBLEWEED_DESC = "撿起 20 個風滾草",

        LIGHTNING_TITLE = "Thor's Wrath",
        LIGHTNING_DESC = "被閃電劈中",

        SHAVEBEEFALO_TITLE = "Haircutter",
        SHAVEBEEFALO_DESC = "用某個可憐的動物來展示你驚人的剃毛技巧",

        KRAMPUSSACK_TITLE = "Ma' Lucky Day!",
        KRAMPUSSACK_DESC = "獲得一個坎普斯背包，太幸運啦!",

        ALLRELIC_TITLE = "Relic Collector",
        ALLRELIC_DESC = "學會所有遺跡家具的藍圖",
        ALLRELIC_LABEL = "已學習",

        LIVINGLOG_TITLE = "Echoing Screams",
        LIVINGLOG_DESC = "發現活木的秘密",
    },
}
}