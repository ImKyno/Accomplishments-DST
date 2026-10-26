return { -- Translation Credit: 去码头整点薯条, 好黑好黑的大黑(hhhhddh)
ACCOMPLISHMENTS =
{
    UI =
    {
        TITLE = "成就大全",
        PLAYER_VIEW_TITLE = "{name} 的成就",
        ACHIEVEMENT_VIEW_TITLE = "查看 {name} 的成就",
        DESC = "回顾你的成就",
        UNLOCKED = "成就解锁！",
        TITLE_MISSING = "缺少标题",
        DESC_MISSING = "缺少说明。",
        TITLE_HIDDEN = "隐藏的成就",
        DESC_HIDDEN = "这一成就还有待发现。",
        FINISHED_TIME = "日期 %s",
        FINISHED_TIME_UNKNOWN = "未知日",
        FINISHED_IRL_TIME_FMT = "%X %x",  -- https://www.lua.org/pil/22.1.html
        FINISHED_IRL_TIME_UNKNOWN = "日期未知",
        ACHIEVEMENT_BUTTON = "查看成就",
        FILTER_BUTTON_ALL = "显示所有",
        SETTINGS_BUTTON = "设置",
        PROGRESS_FMT = "{num}/{max}",
        ANNOUNCE_TROPHY_FMT = "{who} 达成了成就：",

        -- For status announcement
        ANNOUNCE_TYPE =
        {
            TODO =
            {
                "{mouse_icon} 我需要完成：{trophy_name}",
                -- "{mouse_icon} 有人能帮我完成：{trophy_name} 吗？",
                -- "{mouse_icon} 让我们一起完成：{trophy_name} 吧！",
            },
            DONE =
            {
                "{mouse_icon} 我已经完成了：{trophy_name}",
            },
            WHEN_CYCLE =
            {
                "{mouse_icon} 我在 {when_cycle} 完成了：{trophy_name}。",
            },
            WHEN_IRL =
            {
                "{mouse_icon} 我在 {when_irl} 完成了：{trophy_name}。",
            },
            LABEL =
            {
                "{mouse_icon} 我的 {trophy_name} 进度：{record} {record_label}。",
            },
            PREFAB_DONE =
            {
                "{mouse_icon} 我已经为成就 {trophy_name} 获得了 \"{prefab}\"。",
            },
            PREFAB =
            {
                "{mouse_icon} 我需要获得 \"{prefab}\" 才能完成：{trophy_name}",
            },
        },

        PANEL =
        {
            DELETE = "删除您的进度",
        },
        PANEL_SETTING =
        {
            VOLUME = "提示音量: ",
            VOLUME_HOVER = "设定成就提示音效音量",

            SHOW_TIME = "显示时间戳记",
            SHOW_TIME_HOVER = "显示成就完成的时间",

            SHOW_COUNTER = "显示成就进度",
            SHOW_COUNTER_HOVER = "显示成就目前的进度",

            ANNOUNEC_TROPHY = "显示成就公告",
            ANNOUNEC_TROPHY_HOVER = "显示玩家成就达成公告",

            DELETE = "重置进度",
            DELETE_HOVER = "重置成就进度",
            DELETE_TITLE = "重置?",
            DELETE_DESC = "您确定要重置您的成就数据吗？\n（此操作无法撤消。）",

            LANG = "选择语言",
            HOTKEY = "设定热键",
            HOTKEY_NONE = "未设定热键",
        },
        CLUSTER_PANEL =
        {
            DELETE = "删除",
            DELETE_TITLE = "删除?",
            DELETE_DESC = "您确定要删除此数据吗？\n（这也会在您下次加入服务器时通知服务器重置您的数据。）",
            EMPTY = "您还没有任何成就。",
        },
        SERVER_LIST =
        {
            SERVERNAME_MISSING = "未知服务器",
            DESC_FMT = "最后更新：%X %x",  -- https://www.lua.org/pil/22.1.html
        },
        CATEGORY =
        {
            MASTERY = "精通",
            COMBAT = "战斗",
            HUNT = "狩猎",
            BOSS = "巨兽",
            TIME = "时间",
            EXPLORATION = "探索",
            FARMING = "农业",
            SOCIAL = "社交",
            CHARACTER = "幸存者",
            ACTIVITY = "活动",
            MOD = "其他",
        },
        SORT =
        {
            DEFAULT = "排序：默认",
            ALPHABETICALLY = "排序：按字母顺序",
            UNLOCKED_LOCKED = "排序：解锁/锁定",
            LOCKED_UNLOCKED = "排序：锁定/解锁",
            COMPLETED_TIME = "排序：解鎖順序",
        },
    },
    MASTERY =
    {
        GENERIC_LABEL = "已完成",

        ALLTROPHY_TITLE = "几率挑战者",
        ALLTROPHY_DESC = "获得所有成就。恭喜！",

        ALLCOMBAT_TITLE = "不败的战士",
        ALLCOMBAT_DESC = "获得【战斗】类别的所有成就。",

        ALLHUNT_TITLE = "职业猎人",
        ALLHUNT_DESC = "获得【狩猎】类别的所有成就。",

        ALLBOSS_TITLE = "巨兽杀手",
        ALLBOSS_DESC = "获得【巨兽】类别的所有成就。",

        ALLTIME_TITLE = "时间就是监狱",
        ALLTIME_DESC = "获得【时间】类别的所有成就。",

        ALLEXPLORATION_TITLE = "真正的探险家",
        ALLEXPLORATION_DESC = "获得【探索】类别的所有成就。",

        ALLFARMING_TITLE = "坐下来放松",
        ALLFARMING_DESC = "获得【农业】类别的所有成就。",

        ALLSOCIAL_TITLE = "社会名人",
        ALLSOCIAL_DESC = "获得【社交】类别的所有成就。",

        ALLCHARACTER_TITLE = "万事通",
        ALLCHARACTER_DESC = "获得【幸存者】类别的所有成就。",

        ALLACTIVITY_TITLE = "活动大师",
        ALLACTIVITY_DESC = "获得【活动】类别的所有成就。",
    },
    COMBAT =
    {
        GENERIC_LABEL = "已击败",

        HOUND_TITLE = "驯犬师",
        HOUND_DESC = "总共击败 100 只猎犬。",

        WORM_TITLE = "蠕虫的世界末日",
        WORM_DESC = "总共击败 50 只深渊蠕虫。",

        PIGMAN_TITLE = "屠宰场",
        PIGMAN_DESC = "总共击败 40 个猪人。",

        BUNNYMAN_TITLE = "跳！跳！跳！",
        BUNNYMAN_DESC = "总共击败 40 个兔人。",

        KRAMPUS_TITLE = "淘气又可爱",
        KRAMPUS_DESC = "总共击败 10 个坎普斯",

        ROCKY_TITLE = "这不是一块岩石！",
        ROCKY_DESC = "总共击败 5 只岩龙虾。",

        GHOST_TITLE = "恐惧症",
        GHOST_DESC = "在满月之夜击败一只幽灵。",

        SHARK_TITLE = "食人兽",
        SHARK_DESC = "在海洋中击败岩石大白鲨。",

        WALRUSDART_TITLE = "回到你身边，朋友",
        WALRUSDART_DESC = "使用吹镖击海象爸爸。",

        BRIGHTSHADESTAFF_TITLE = "流星",
        BRIGHTSHADESTAFF_DESC = "使用亮茄法杖总共击败 20 个生物。",

        BRIGHTSHADEPIPE_TITLE = "月光齐射",
        BRIGHTSHADEPIPE_DESC = "使用嚎鸣炮累计击败20只暗影阵营生物。",

        SHADOWSCYTHE_TITLE = "黑暗收割",
        SHADOWSCYTHE_DESC = "使用暗影镰刀总共击败 20 个生物。",

        SHADOWBOOMERANG_TITLE = "暗影突袭",
        SHADOWBOOMERANG_DESC = "使用幽暗回旋镖累计击败20只月亮阵营生物。",
    },
    HUNT =
    {
        GENERIC_LABEL = "已猎杀",

        GENERIC_TITLE = "猎人",
        GENERIC_DESC = "总共猎杀 10 只野兽。",

        GREATHUNTER_TITLE = "傲慢者",
        GREATHUNTER_DESC = "总共猎杀 20 只野兽。",

        KOALEFANTSUMMER_TITLE = "夏季狩猎",
        KOALEFANTSUMMER_DESC = "追捕一只考拉象。",

        KOALEFANTWINTER_TITLE = "外面很冷",
        KOALEFANTWINTER_DESC = "猎杀一只冬季考拉象。",

        WARG_TITLE = "大大的小狗",
        WARG_DESC = "追捕一个座狼。",

        GINGERBREADWARG_TITLE = "苦甜参半",
        GINGERBREADWARG_DESC = "追捕一只姜饼座狼。",

        SPAT_TITLE = "钢羊猎手",
        SPAT_DESC = "追捕一只钢羊。",

        LIGHTNINGGOAT_TITLE = "闪电？虚张声势！",
        LIGHTNINGGOAT_DESC = "追捕一只伏特山羊。",

        PHLEGM_TITLE = "棘手的情况",
        PHLEGM_DESC = "在某人的帮助下将你自己从钢羊粘液中解放出来。",

        ALLHUNT_TITLE = "狩猎开始！",
        ALLHUNT_DESC = "猎杀所有野兽。",
        ALLHUNT_LABEL = "已猎杀",
    },
    BOSS =
    {
        GENERIC_LABEL = "已击败",

        DEERCLOPS_TITLE = "死亡感知",
        DEERCLOPS_DESC = "击败鹿角怪。",

        MOOSE_TITLE = "往南走",
        MOOSE_DESC = "击败麋鹿鹅。",

        DRAGONFLY_TITLE = "禁飞区",
        DRAGONFLY_DESC = "击败龙蝇。",

        RAGEDRAGONFLY_TITLE = "火力压制",
        RAGEDRAGONFLY_DESC = "在龙蝇被激怒时击败它。",

        MALBATROSS_TITLE = "水禽狩猎",
        MALBATROSS_DESC = "击败邪天翁。",

        KLAUS_TITLE = "末日快乐！",
        KLAUS_DESC = "击败克劳斯。",

        RAGEKLAUS_TITLE = "生不如死",
        RAGEKLAUS_DESC = "击败愤怒的克劳斯。",

        SHADOWCHESS_TITLE = "将死！",
        SHADOWCHESS_DESC = "击败暗影棋子。",

        MINOTAUR_TITLE = "远古巨兽",
        MINOTAUR_DESC = "击败远古守护者。",

        BEARGER_TITLE = "永别了！伐木工",
        BEARGER_DESC = "击败熊獾。",

        BEEQUEEN_TITLE = "我的蜂蜜呢？",
        BEEQUEEN_DESC = "击败蜂后。",

        ANTLION_TITLE = "蚂蚁饲料",
        ANTLION_DESC = "击败蚁狮。",

        TOADSTOOL_TITLE = "地下大青蛙！",
        TOADSTOOL_DESC = "击败毒菌蟾蜍。",

        MTOADSTOOL_TITLE = "以毒攻毒",
        MTOADSTOOL_DESC = "击败悲剧蟾蜍。",

        STALKERCAVE_TITLE = "这不是化石！",
        STALKERCAVE_DESC = "击败复活的骨架。",

        STALKERATRIUM_TITLE = "暗影救赎者",
        STALKERATRIUM_DESC = "击败远古编织者。",

        CRABKING_TITLE = "脆皮蟹",
        CRABKING_DESC = "击败蟹王。",

        SPIDERQUEEN_TITLE = "弑虫者",
        SPIDERQUEEN_DESC = "击败蜘蛛女王。",

        LEIF_TITLE = "生机勃勃的森林",
        LEIF_DESC = "击败树人。",

        EYEOFTERROR_TITLE = "我盯着你",
        EYEOFTERROR_DESC = "击败恐惧之眼。",

        TWINSOFTERROR_TITLE = "巨型眼科医生",
        TWINSOFTERROR_DESC = "击败恐怖之眼双子。",

        ALTERGUARDIAN_TITLE = "来自天界的猛攻",
        ALTERGUARDIAN_DESC = "击败天体英雄。",

        LORDFRUITFLY_TITLE = "杀虫剂",
        LORDFRUITFLY_DESC = "击败果蝇王。",

        DAYWALKER_TITLE = "碎链者",
        DAYWALKER_DESC = "击败噩梦疯猪。",

        DAYWALKER2_TITLE = "垃圾囤积者",
        DAYWALKER2_DESC = "击败破烂狼猪。",

        DEERCLOPSYULE_TITLE = "我看到红色",
        DEERCLOPSYULE_DESC = "在冬季盛宴活动中击败巨鹿。",

        SHARKBOI_TITLE = "霜咬",
        SHARKBOI_DESC = "击败冰鲨。",

        RABBITKING_TITLE = "禁止肉食",
        RABBITKING_DESC = "击败愤怒的兔王。",

        WORMBOSS_TITLE = "来自地底的死亡",
        WORMBOSS_DESC = "击败深渊巨虫。",

        WORMBOSSSHADOW_TITLE = "Depths of Darkness",
        WORMBOSSSHADOW_DESC = "Defeat the Blighted Great Depths Worm.",

        MEGABLIGHT_TITLE = "疫灾陨落",
        MEGABLIGHT_DESC = "击败超级疫灾。",

        MOONWARG_TITLE = "猎犬征服者",
        MOONWARG_DESC = "击败被附身的座狼。",

        MOONDEERCLOPS_TITLE = "水晶化",
        MOONDEERCLOPS_DESC = "击败水晶鹿角怪。",

        MOONBEARGER_TITLE = "坦克清扫",
        MOONBEARGER_DESC = "击败装甲熊獾。",

        WAGBOSSROBOT_TITLE = "科学的甜美气息",
        WAGBOSSROBOT_DESC = "击败启蒙W.A.R.B.O.T.。",

        ALTERGUARDIAN2_TITLE = "再战！",
        ALTERGUARDIAN2_DESC = "击败天体复仇者。",

        ALTERGUARDIANSCION_TITLE = "天体异形",
        ALTERGUARDIANSCION_DESC = "击败天体后裔。",

        VAULTGUARD_TITLE = "高耸防线",
        VAULTGUARD_DESC = "击败远古守卫塔。",

        BATBOSS_TITLE = "Wings of Terror",
        BATBOSS_DESC = "Defeat the Hound Batilisk.",

        BATBOSSSHADOW_TITLE = "Blighted Skies",
        BATBOSSSHADOW_DESC = "Defeat the Blighted Hound Batilisk.",

        ROCKYBOSS_TITLE = "Slice and Dice",
        ROCKYBOSS_DESC = "Defeat the Rock Master.",

        ROCKYBOSSSHADOW_TITLE = "Rock, Papers, Death!",
        ROCKYBOSSSHADOW_DESC = "Defeat the Blighted Rock Master.",

        CHARLIEBOSS_TITLE = "The Final Act",
        CHARLIEBOSS_DESC = "Defeat the Shrouded Queen.",

        SHROUDEN_TITLE = "Harbinger of Ruination",
        SHROUDEN_DESC = "Defeat the Umbral Abomination.",

        ALLBOSSES_TITLE = "巨兽征服者",
        ALLBOSSES_DESC = "击败所有巨兽首领。",
    },
    TIME =
    {
        GENERIC_LABEL = "天",
        GENERIC_LABEL_PLURAL = "天",

        FIRSTNIGHT_TITLE = "开始",
        FIRSTNIGHT_DESC = "度过你的第一个夜晚。",

        TWENTY_TITLE = "还没死",
        TWENTY_DESC = "连续生存 20 天。",

        THIRTYFIVE_TITLE = "保持活力",
        THIRTYFIVE_DESC = "连续生存 35 天。",

        FIFTYFIVE_TITLE = "我会活下来",
        FIFTYFIVE_DESC = "连续生存 55 天。",

        ONEHUNDRED_TITLE = "我是幸存者",
        ONEHUNDRED_DESC = "连续生存 100 天。",

        FIVEHUNDRED_TITLE = "爱好者",
        FIVEHUNDRED_DESC = "连续生存 500 天。",

        ONETHOUSAND_TITLE = "传奇",
        ONETHOUSAND_DESC = "连续生存 1000 天。",

        SAILOR_TITLE = "愉快巡航",
        SAILOR_DESC = "在水上度过愉快的一天。",

        SAILOR2_TITLE = "老水手",
        SAILOR2_DESC = "在水上度过3天。",

        POWCAKE_TITLE = "*电音*",
        POWCAKE_DESC = "在有或没有帮助的情况下让粉蛋糕腐烂。",
        POWCAKE_LABEL = "已腐坏",
    },
    EXPLORATION =
    {
        CAVESBIOME_TITLE = "去矿井！",
        CAVESBIOME_DESC = "第一次进入洞穴。",

        RUINSBIOME_TITLE = "废墟入侵者",
        RUINSBIOME_DESC = "第一次探索远古遗迹。",

        ARCHIVESBIOME_TITLE = "禁忌的知识",
        ARCHIVESBIOME_DESC = "第一次探索远古档案馆。",

        DECIDUOUSBIOME_TITLE = "桦栗果",
        DECIDUOUSBIOME_DESC = "第一次发现落叶林。",

        MOSAICBIOME_TITLE = "岩石路",
        MOSAICBIOME_DESC = "第一次发现镶嵌地貌。",

        SWAMPBIOME_TITLE = "触手和蚊子！",
        SWAMPBIOME_DESC = "第一次发现沼泽。",

        MUSHROOMBIOME_TITLE = "蘑菇王国",
        MUSHROOMBIOME_DESC = "第一次发现蘑菇林。",

        MOONMUSHBIOME_TITLE = "月光蘑菇",
        MOONMUSHBIOME_DESC = "第一次发现月亮蘑菇林。",

        ALLMUSHBIOME_TITLE = "糊状探险家",
        ALLMUSHBIOME_DESC = "发现三种蘑菇林。",
        ALLMUSHBIOME_LABEL = "已探索",

        LUNARBIOME_TITLE = "带我飞向月球",
        LUNARBIOME_DESC = "第一次发现月岛。",

        HERMITBIOME_TITLE = "一只孤独的螃蟹",
        HERMITBIOME_DESC = "首次找到隐士的家。",

        OASISBIOME_TITLE = "绿洲的救赎",
        OASISBIOME_DESC = "在沙漠中找到绿洲。",

        MONKEYBIOME_TITLE = "猴子乐园",
        MONKEYBIOME_DESC = "第一次发现月亮码头。",

        WATERLOGBIOME_TITLE = "海上森林",
        WATERLOGBIOME_DESC = "在海洋中找到一片海带森林。",

        WHIRLPOOLBIOME_TITLE = "驶入漩涡",
        WHIRLPOOLBIOME_DESC = "在海洋某处找到神秘的巨型漩涡。",

        VENTBIOME_TITLE = "火山探险",
        VENTBIOME_DESC = "首次发现喷气孔区域。",

        ATRIUMBIOME_TITLE = "后面是什么？",
        ATRIUMBIOME_DESC = "第一次探索远古大门。",

        VAULTBIOME_TITLE = "遗忘殿堂",
        VAULTBIOME_DESC = "首次闯入圣所。",

        RIFTBIOME_TITLE = "来自上空的侵略者",
        RIFTBIOME_DESC = "在地表找到天体裂隙。",

        SHADOWRIFTBIOME_TITLE = "来自下方的恐怖",
        SHADOWRIFTBIOME_DESC = "在洞穴中找到暗影裂隙。",
    },
    FARMING =
    {
        SOWALL_TITLE = "播种机",
        SOWALL_DESC = "播种各种种子。",
        SOWALL_LABEL = "已种植",

        FERTILIZERALL_TITLE = "那肯定有味道！",
        FERTILIZERALL_DESC = "使用各种肥料。",
        FERTILIZERALL_LABEL = "已使用",

        GROWCROP_TITLE = "植物管理员",
        GROWCROP_DESC = "种植作物。",

        GROWGIANTCROP_TITLE = "收获你所播种的",
        GROWGIANTCROP_DESC = "种出一株巨大作物。",

        KILLWEED_TITLE = "邪恶花园",
        KILLWEED_DESC = "见证杂草的力量。",

        TILLING_TITLE = "虽然不多，但是...",
        TILLING_DESC = "总共锄地 200 次。",
        TILLING_LABEL = "次",
        TILLING_LABEL_PLURAL = "次",

        TILLING2_TITLE = "这是诚实的工作",
        TILLING2_DESC = "总共锄地 400 次。",

        -- ROTCROP_TITLE = "我讨厌植物",
        -- ROTCROP_DESC = "摧毁 10 个腐烂的巨大作物。",
    },
    SOCIAL =
    {
        FIRSTDEATH_TITLE = "欢迎！",
        FIRSTDEATH_DESC = "第一次死亡。",

        TENDEATH_TITLE = "又一次？！？！",
        TENDEATH_DESC = "第 10 次死亡。",

        SIXPLAYERS_TITLE = "我们一起玩，我们一起死！",
        SIXPLAYERS_DESC = "在一个同时有 6 名玩家的世界中进行游戏。",

        SAMECHARACTER_TITLE = "三连",
        SAMECHARACTER_DESC = "世界上至少有 3 个相同的角色。",

        SOAKPLAYER_TITLE = "打水仗",
        SOAKPLAYER_DESC = "使用水球泼湿玩家总共 10 次。",

        GIVEPLAYER_TITLE = "一个人去很危险！",
        GIVEPLAYER_DESC = "将自己建立的资源提供给新玩家。",

        BOSSFRIEND_TITLE = "团队合作就是梦想",
        BOSSFRIEND_DESC = "与其他玩家一起击败首领。",

        REVIVEPLAYER_TITLE = "一颗奉献的心",
        REVIVEPLAYER_DESC = "复活一名玩家。",

        EQUIPALL_TITLE = "配套服装",
        EQUIPALL_DESC = "同时装备盔甲、帽子和手持物品。",

        KILLPLAYER_TITLE = "你太卑鄙了！",
        KILLPLAYER_DESC = "击败其他玩家。",

        SLEEPPLAYER_TITLE = "有你真好！",
        SLEEPPLAYER_DESC = "让玩家和曼德拉草一起睡觉。",

        DOEMOTE_TITLE = "表达自己",
        DOEMOTE_DESC = "使用表情展示你的感受。",

        LITFLARE_TITLE = "天空之光",
        LITFLARE_DESC = "使用信号弹向所有人展示你的位置。",

        HOLDCOMPASS_TITLE = "无畏的探险家",
        HOLDCOMPASS_DESC = "与使用指南针的人分享你的位置。",
    },
    CHARACTER =
    {
        WILSON1_TITLE = "天选之人",
        WILSON1_DESC = "作为威尔逊，成为暗影朝臣或月亮革新者。",
        WILSON2_TITLE = "应急食品",
        WILSON2_DESC = "作为威尔逊，在胡子中储存食物。",

        WILLOW1_TITLE = "易燃",
        WILLOW1_DESC = "作为薇洛，用打火机烹饪总共 40 件物品。",
        WILLOW1_LABEL = "已烹饪",
        WILLOW2_TITLE = "这很好",
        WILLOW2_DESC = "作为薇洛，着火 1 分钟。",

        WOLFGANG1_TITLE = "我很强大！",
        WOLFGANG1_DESC = "作为沃尔夫冈，在强壮形态下达到最大力量。",
        WOLFGANG2_TITLE = "空腹",
        WOLFGANG2_DESC = "作为沃尔夫冈，在虚弱形态下总共击败 40 个怪物。",
        WOLFGANG2_LABEL = "已击败",

        WENDY1_TITLE = "卡斯帕遇见温蒂",
        WENDY1_DESC = "作为温蒂，总共协助阿比盖尔 10 次。",
        WENDY1_LABEL = "已协助",
        WENDY2_TITLE = "战斗姐妹",
        WENDY2_DESC = "作为温蒂，在阿比盖尔的协助下总共击败 40 只怪物。",
        WENDY2_LABEL = "已击败",

        WX781_TITLE = "启动并准备服务",
        WX781_DESC = "作为 WX-78，使用生物扫描仪扫描所有可能的生物。",
        WX781_LABEL = "已扫描",
        WX782_TITLE = "它还活着！！！",
        WX782_DESC = "作为 WX-78，修理损坏的发条战车。",

        WICKERBOTTOM1_TITLE = "书虫",
        WICKERBOTTOM1_DESC = "作为薇克伯顿，总共阅读书籍 40 次。",
        WICKERBOTTOM1_LABEL = "已阅读",
        WICKERBOTTOM2_TITLE = "知识就是力量！",
        WICKERBOTTOM2_DESC = "作为薇克伯顿，尽可能学习每一本书。",
        WICKERBOTTOM2_LABEL = "已学习",

        -- I'll miss this one so much...
        -- WICKERBOTTOM2_TITLE = "It's Bedtime",
        -- WICKERBOTTOM2_DESC = "As Wickerbottom, fall asleep.",

        WOODIE1_TITLE = "树拥抱者",
        WOODIE1_DESC = "作为伍迪，用海狸形态砍伐总共 500 棵树。",
        WOODIE1_LABEL = "已砍伐",
        WOODIE2_TITLE = "第一轮，战斗！",
        WOODIE2_DESC = "作为伍迪，使用露西斧击败总共 40 只怪物。",
        WOODIE2_LABEL = "已击败",

        WAXWELL1_TITLE = "暗影萃取者",
        WAXWELL1_DESC = "作为麦斯威尔，从被暗影陷阱影响的生物身上收集 10 个噩梦燃料。",
        WAXWELL1_LABEL = "已收集",
        WAXWELL2_TITLE = "狱卒",
        WAXWELL2_DESC = "作为麦斯威尔，使用暗影牢笼总共囚禁 40 个生物。",
        WAXWELL2_LABEL = "已囚禁",

        WES1_TITLE = "气球化了！",
        WES1_DESC = "作为韦斯，死于气球。",
        WES2_TITLE = "足下的震撼",
        WES2_DESC = "作为韦斯，在地震中死去。",

        WATHGRITHR1_TITLE = "英灵殿斗士",
        WATHGRITHR1_DESC = "作为薇格弗德，总共击败 20 个首领。",
        WATHGRITHR1_LABEL = "已击败",
        WATHGRITHR2_TITLE = "布伦希尔德的战吼",
        WATHGRITHR2_DESC = "作为薇格弗德，在战斗中使用至少 3 首不同的战歌。",

        WEBBER1_TITLE = "致命的家庭",
        WEBBER1_DESC = "作为韦伯，和蜘蛛朋友一同击败蜘蛛女王。",
        WEBBER2_TITLE = "模糊朋友",
        WEBBER2_DESC = "作为韦伯，与各种蜘蛛交朋友。",
        WEBBER2_LABEL = "已交友",

        WINONA1_TITLE = "柔性胶带！",
        WINONA1_DESC = "作为薇诺娜，使用胶带修补总共 40 件物品。",
        WINONA2_TITLE = "我知道你的动作！",
        WINONA2_DESC = "作为薇诺娜，躲避查理的 5 次攻击。",

        WORTOX1_TITLE = "躲开这个！",
        WORTOX1_DESC = "作为沃拓克斯，使用灵魂跳跃避免被击中。",
        WORTOX2_TITLE = "医生！",
        WORTOX2_DESC = "作为沃拓克斯，为一名玩家治疗总计 1000 点生命值。",

        WORMWOOD1_TITLE = "舒缓光环",
        WORMWOOD1_DESC = "作为沃姆伍德，在开花期间总共照料 100 种作物。",
        WORMWOOD2_TITLE = "春天来了",
        WORMWOOD2_DESC = "作为沃姆伍德，在开花状态下度过春季。",

        WARLY1_TITLE = "令人愉快的味道",
        WARLY1_DESC = "作为沃利，吃过菜单上的每一道菜。",
        WARLY1_LABEL = "已吃过",
        WARLY2_TITLE = "厨师时间",
        WARLY2_DESC = "作为沃利，烹饪每一道独家菜肴。",
        WARLY2_LABEL = "已烹饪",

        WURT1_TITLE = "从前从前...",
        WURT1_DESC = "作为沃特，阅读所有可能的童话书。",
        WURT1_LABEL = "已阅读",
        WURT2_TITLE = "梅姆图尔国王？",
        WURT2_DESC = "作为沃特，见证人鱼向鱼人之王加冕。",

        WALTER1_TITLE = "爆头！",
        WALTER1_DESC = "作为沃尔特，使用弹弓总共击败 40 个怪物。",
        WALTER2_TITLE = "永远的好朋友",
        WALTER2_DESC = "作为沃尔特，在沃比的帮助下搬运一些东西。",

        WANDA1_TITLE = "扭曲的节奏",
        WANDA1_DESC = "作为旺达，用回溯怀表避免致命一击。",
        WANDA2_TITLE = "时间绕线器",
        WANDA2_DESC = "作为旺达，在年老的时候用警报时钟打败总共 40 只怪物。",

        WONKEY1_TITLE = "娜娜！娜娜！",
        WONKEY1_DESC = "作为旺基，总共吃掉 40 根香蕉。",
        WONKEY2_TITLE = "杰克奔跑",
        WONKEY2_DESC = "作为旺基，穿着海盗头巾和无皮手套跑 1 分钟。",
    },
    ACTIVITY =
    {
        HERMITQUEST_TITLE = "最高助手奴才！",
        HERMITQUEST_DESC = "与脾气暴躁的隐士达到最高友谊。",

        COOKBOOK_TITLE = "地狱厨房",
        COOKBOOK_DESC = "尽可能烹制每一道菜。",
        COOKBOOK_LABEL = "已烹饪",

        FAILEDDISH_TITLE = "糟糕的炊具日",
        FAILEDDISH_DESC = "尝试烹饪时总共失败了 10 次。",

        CATCHFISH_TITLE = "有鱼腥味",
        CATCHFISH_DESC = "钓到所有可能的鱼。",
        CATCHFISH_LABEL = "已钓过",

        FASTFISH_TITLE = "又快又好鱼",
        FASTFISH_DESC = "在 30 秒内钓到一条海鱼。",
        FASTFISH_LABEL = "秒",
        FASTFISH_LABEL_PLURAL = "秒",

        HEAVYFISH_TITLE = "重量级选手",
        HEAVYFISH_DESC = "在自动称重器上展示一条重量超过200.00的海洋鱼类。",

        ALLWEAPON_TITLE = "战帅",
        ALLWEAPON_DESC = "装备所有可能的武器。",
        ALLWEAPON_LABEL = "已装备",

        PIGKINGMG_TITLE = "解猪挑战者",
        PIGKINGMG_DESC = "赢得猪王的小游戏。",

        JIMBO_TITLE = "高风险",
        JIMBO_DESC = "在金博的小游戏中获得至少 600 分。",
        JIMBO_LABEL = "分",
        JIMBO_LABEL_PLURAL = "分",

        CRITTER_TITLE = "忠诚的伙伴",
        CRITTER_DESC = "收养一个宠物。",

        BEECROWN_TITLE = "我的君主！",
        BEECROWN_DESC = "戴上蜂王冠，有人向你鞠躬。",

        BONEHELM_TITLE = "疯狂！",
        BONEHELM_DESC = "戴上骨头头盔。",

        EYEBRELLA_TITLE = "仰望天空！",
        EYEBRELLA_DESC = "戴上眼球伞。",

        RUINSHAT_TITLE = "我是皇室成员",
        RUINSHAT_DESC = "同时穿戴铥矿套装和铥矿皇冠。",

        TURTLE_TITLE = "龟龟龟！",
        TURTLE_DESC = "同时穿戴蜗壳护甲和蜗壳头盔。",

        BEARGERVEST_TITLE = "冬眠季",
        BEARGERVEST_DESC = "在冬天穿着熊獾背心。",

        BRIGHTSHADE_TITLE = "亮茄勇士",
        BRIGHTSHADE_DESC = "同时穿戴亮茄盔甲、亮茄头盔和亮茄剑。",

        VOIDCLOTH_TITLE = "虚空遗民",
        VOIDCLOTH_DESC = "同时穿戴虚空斗篷、虚空长袍和暗影镰刀。",

        FOODKILL_TITLE = "垃圾食品",
        FOODKILL_DESC = "吃东西自杀。",

        STARVATION_TITLE = "不要饿死",
        STARVATION_DESC = "饿死。",

        WINTERHEAT_TITLE = "太热了！",
        WINTERHEAT_DESC = "冬天死于高温。",

        SUMMERFREEZE_TITLE = "冷！",
        SUMMERFREEZE_DESC = "夏天冻死。",

        GRIMGALETTE_TITLE = "殡仪员",
        GRIMGALETTE_DESC = "死于吃恐怖国王饼。",

        ORANGESTAFF_TITLE = "还有...噗！",
        ORANGESTAFF_DESC = "用懒人传送杖传送自己。",

        GREENAMULET_TITLE = "50% 折扣！",
        GREENAMULET_DESC = "用绿色护身符制作一些东西。",

        ALCHEMY_TITLE = "理学硕士",
        ALCHEMY_DESC = "建造炼金引擎。",

        PRESTIHATI_TITLE = "帽子戏法",
        PRESTIHATI_DESC = "建造灵子分解器。",

        SMANIPULATOR_TITLE = "阴影大师",
        SMANIPULATOR_DESC = "建造影子操纵器。",

        LUNARFORGE_TITLE = "天堂熔炉",
        LUNARFORGE_DESC = "建造亮茄熔炉。",

        SHADOWFORGE_TITLE = "黑暗熔炉",
        SHADOWFORGE_DESC = "建造暗影操纵器。",

        EYETURRET_TITLE = "进攻就是最好的防御",
        EYETURRET_DESC = "建造眼球炮塔。",

        DEERCLOPSSENTRY_TITLE = "冰寒光环",
        DEERCLOPSSENTRY_DESC = "建造一个冰晶眼。",

        FURNACE_TITLE = "暖到心里了",
        FURNACE_DESC = "建造鳞片火炉。",

        MANNEQUIN_TITLE = "优雅又有范",
        MANNEQUIN_DESC = "制作一个人体模型来展示你的服装。",

        DUMMYTARGET_TITLE = "它们都是蠢货",
        DUMMYTARGET_DESC = "建造任意一种拳击袋并测试你的力量！",

        PIGKING_TITLE = "淘金热",
        PIGKING_DESC = "与猪王交易。",

        RABBITKINGTRADE_TITLE = "仙境",
        RABBITKINGTRADE_DESC = "与仁慈的兔王交易。",

        MASTERTRADER_TITLE = "典当之星",
        MASTERTRADER_DESC = "与游商交易 10 次。",
        MASTERTRADER_LABEL = "交易",

        PLANTFLOWER_TITLE = "多么美好的一天",
        PLANTFLOWER_DESC = "种一朵花。",

        PIGFOLLOWER_TITLE = "猪圈",
        PIGFOLLOWER_DESC = "同时拥有 6 名猪人追随者。",

        BUNNYFOLLOWER_TITLE = "毛茸茸的追随者",
        BUNNYFOLLOWER_DESC = "同时拥有 6 个兔人追随者。",

        LOBSTERFOLLOWER_TITLE = "艰难的人群",
        LOBSTERFOLLOWER_DESC = "同时拥有 4 名石龙虾追随者。",

        SMALLBIRD_TITLE = "不是你妈妈",
        SMALLBIRD_DESC = "孵化高脚鸟蛋。",

        ARCHIVESPOWER_TITLE = "远古秘辛",
        ARCHIVESPOWER_DESC = "激活档案馆电源。",

        SOOTHTREE_TITLE = "树语者",
        SOOTHTREE_DESC = "安抚被激怒的树人。",

        BIGTENTACLE_TITLE = "触手快递",
        BIGTENTACLE_DESC = "通过触手洞旅行。",

        WORMHOLE_TITLE = "未知的冒险",
        WORMHOLE_DESC = "跳进虫洞。",

        DBEEFALO_TITLE = "无底胃兽",
        DBEEFALO_DESC = "驯服一头皮弗娄牛。",

        PANDORASCHEST_TITLE = "大赏金！",
        PANDORASCHEST_DESC = "打开迷宫中的一个箱子。",

        POTATOCUP_TITLE = "有人称他为...",
        POTATOCUP_DESC = "获得传说中的土豆杯。",

        ONEHP_TITLE = "还没接近，宝贝！",
        ONEHP_DESC = "在一次攻击中仅剩 1 生命值。",

        BEEBOX_TITLE = "忙碌的蜜蜂",
        BEEBOX_DESC = "从蜂箱中采集蜂蜜。",

        OPALSTAFF_TITLE = "被月亮腐蚀",
        OPALSTAFF_DESC = "使用唤月法杖召唤月亮。",

        CHESTER_TITLE = "变形剂",
        CHESTER_DESC = "在满月之夜让切斯特变身。",

        HUTCH_TITLE = "点唱机",
        HUTCH_DESC = "将哈奇变成冰切斯特。",

        HUTCH2_TITLE = "尖刺护甲",
        HUTCH2_DESC = "将哈奇变成河豚。",

        SLURPER_TITLE = "一路猛吸到地表",
        SLURPER_DESC = "把缀食者从洞穴带到地表。",

        SEWITEM_TITLE = "快速顶针",
        SEWITEM_DESC = "缝纫一件物品。",

        GLOMMER_TITLE = "丑的可爱！",
        GLOMMER_DESC = "在满月之夜发现格罗姆。",

        KRAMPUS_TITLE = "你太淘气了",
        KRAMPUS_DESC = "第一次召唤坎普斯。",

        LUNARPOTION_TITLE = "月球实验",
        LUNARPOTION_DESC = "使用月亮精华浸泡液改变某物。",

        PURPLESTAFF_TITLE = "太空旅行",
        PURPLESTAFF_DESC = "用传送法杖传送自己。",

        ROSEFLOWER_TITLE = "它很棘手",
        ROSEFLOWER_DESC = "被玫瑰花丛刺伤。",

        WEREPIG_TITLE = "变形者",
        WEREPIG_DESC = "见证猪人变成狼猪。",

        TUMBLEWEED_TITLE = "正午",
        TUMBLEWEED_DESC = "总共拾取 20 株风滚草。",

        LIGHTNING_TITLE = "雷神之怒",
        LIGHTNING_DESC = "被闪电击中。",

        SHAVEBEEFALO_TITLE = "理发师",
        SHAVEBEEFALO_DESC = "剃皮弗娄牛的毛。",

        KRAMPUSSACK_TITLE = "妈妈的幸运日！",
        KRAMPUSSACK_DESC = "得到坎普斯的背包。",

        ALLRELIC_TITLE = "遗物收藏家",
        ALLRELIC_DESC = "获取所有远古遗迹蓝图。",
        ALLRELIC_LABEL = "已获取",

        LIVINGLOG_TITLE = "回声尖叫",
        LIVINGLOG_DESC = "获得活木。",

        BUSHHAT_TITLE = "藏在草丛里",
        BUSHHAT_DESC = "使用灌木帽隐藏自己。",

        FIRESTAFFPIT_TITLE = "火焰魔术师",
        FIRESTAFFPIT_DESC = "使用火焰法杖点燃石头营火。",

        INKED_TITLE = "章鱼哥！",
        INKED_DESC = "被鱿鱼喷墨。",

        PERDFAN_TITLE = "节日龙卷风",
        PERDFAN_DESC = "使用珀尔风扇。",

        MEGAFLARE_TITLE = "放马过来！",
        MEGAFLARE_DESC = "使用敌对信号弹挑衅敌人。",

        WARDROBE_TITLE = "时尚周",
        WARDROBE_DESC = "使用衣柜更换衣物。",

        SHELLBLOCK_TITLE = "抵御攻击",
        SHELLBLOCK_DESC = "使用蜗牛护甲格挡一次攻击。",

        FORESTSTALKER_TITLE = "森林管理员",
        FORESTSTALKER_DESC = "在洞穴外复活远古编织者。",

        ANTLIONHAT_TITLE = "地形改造家",
        ANTLIONHAT_DESC = "使用沙漠护目镜改变 100 次地形。",
        ANTLIONHAT_LABEL = "已改变",

        SHADOWAXE_TITLE = "杀戮狂潮",
        SHADOWAXE_DESC = "将暗影重槌提升至最高等级。",

        MEETWANDERINGTRADER_TITLE = "熟悉的面孔",
        MEETWANDERINGTRADER_DESC = "遇见在世界中游荡的游商。",

        MEETWAGSTAFF_TITLE = "神秘创始人",
        MEETWAGSTAFF_DESC = "第一次面见瓦格斯塔夫。",

        MEETCHARLIE_TITLE = "暗影女王",
        MEETCHARLIE_DESC = "第一次面见查理。",
    },
}
}