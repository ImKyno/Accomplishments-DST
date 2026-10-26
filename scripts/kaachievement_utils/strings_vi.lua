return {
ACCOMPLISHMENTS =
{
    UI =
    {
        TITLE = "Thành tựu",
        PLAYER_VIEW_TITLE = "Thành tựu của {name}",
        ACHIEVEMENT_VIEW_TITLE = "Xem thành tựu của {name}",
        DESC = "Xem lại các thành tựu của bạn",
        UNLOCKED = "Đã mở khóa thành tựu!",
        TITLE_MISSING = "Thiếu tiêu đề",
        DESC_MISSING = "Thiếu mô tả.",
        TITLE_HIDDEN = "Thành tựu ẩn",
        DESC_HIDDEN = "Thành tựu này vẫn chưa được khám phá.",
        FINISHED_TIME = "Ngày %s",
        FINISHED_TIME_UNKNOWN = "Ngày không rõ",
        FINISHED_IRL_TIME_FMT = "%X %x",  -- https://www.lua.org/pil/22.1.html
        FINISHED_IRL_TIME_UNKNOWN = "Ngày tháng không rõ",
        ACHIEVEMENT_BUTTON = "Xem thành tựu",
        FILTER_BUTTON_ALL = "Hiện tất cả",
        SETTINGS_BUTTON = "Cài đặt",
        PROGRESS_FMT = "{num}/{max}",
        ANNOUNCE_TROPHY_FMT = "{who} đã đạt được thành tựu: ",

        -- For status announcement
        ANNOUNCE_TYPE =
        {
            TODO =
            {
                "{mouse_icon} Mình cần đạt được: {trophy_name}",
                -- "{mouse_icon} Can someone help me accomplish: {trophy_name}.",
                -- "{mouse_icon} Let's accomplish: {trophy_name} together!",
            },
            DONE =
            {
                "{mouse_icon} Mình đã đạt được: {trophy_name}",
            },
            WHEN_CYCLE =
            {
                "{mouse_icon} Mình đã đạt được: {trophy_name} vào {when_cycle}.",
            },
            WHEN_IRL =
            {
                "{mouse_icon} Mình đã đạt được: {trophy_name} lúc {when_irl}.",
            },
            LABEL =
            {
                "{mouse_icon} Tiến trình của mình cho {trophy_name}: {record} {record_label}.",
            },
            PREFAB_DONE =
            {
                "{mouse_icon} Mình đã có \"{prefab}\" cho thành tựu: {trophy_name}.",
            },
            PREFAB =
            {
                "{mouse_icon} Mình cần có \"{prefab}\" để đạt được thành tựu: {trophy_name}",
            },
        },

        PANEL =
        {
            DELETE = "Xóa tiến trình của bạn",
        },
        PANEL_SETTING =
        {
            VOLUME = "Âm lượng: ",
            VOLUME_HOVER = "Thiết lập âm lượng thông báo",

            SHOW_TIME = "Hiện mốc thời gian",
            SHOW_TIME_HOVER = "Hiện thời gian hoàn thành",

            SHOW_COUNTER = "Hiện tiến trình",
            SHOW_COUNTER_HOVER = "Hiện tiến trình thành tựu",

            ANNOUNEC_TROPHY = "Thông báo cúp",
            ANNOUNEC_TROPHY_HOVER = "Nhận thông báo khi đạt thành tựu",

            DELETE = "Đặt lại tiến trình",
            DELETE_HOVER = "Đặt lại tiến trình thành tựu",
            DELETE_TITLE = "Đặt lại?",
            DELETE_DESC = "Bạn có chắc chắn muốn đặt lại dữ liệu thành tựu của mình không?\n(Hành động này không thể hoàn tác.)",

            LANG = "Chọn ngôn ngữ",
            HOTKEY = "Gán phím tắt",
            HOTKEY_NONE = "Hủy gán",
        },
        CLUSTER_PANEL =
        {
            DELETE = "Xóa",
            DELETE_TITLE = "Xóa?",
            DELETE_DESC = "Bạn có chắc chắn muốn xóa dữ liệu này không?\n(Điều này cũng sẽ thông báo cho máy chủ đặt lại dữ liệu của bạn\ntrong lần tiếp theo bạn tham gia máy chủ.)",
            EMPTY = "Bạn chưa đạt được thành tựu nào.",
        },
        SERVER_LIST =
        {
            SERVERNAME_MISSING = "Máy chủ không xác định",
            DESC_FMT = "Cập nhật lần cuối: %X %x",  -- https://www.lua.org/pil/22.1.html
        },
        CATEGORY =
        {
            MASTERY = "Thành thạo",
            COMBAT = "Chiến đấu",
            HUNT = "Săn bắn",
            BOSS = "Người khổng lồ",
            TIME = "Thời gian",
            EXPLORATION = "Khám phá",
            FARMING = "Trồng trọt",
            SOCIAL = "Xã hội",
            CHARACTER = "Sinh tồn",
            ACTIVITY = "Hoạt động",
            MOD = "Khác",
        },
        SORT =
        {
            DEFAULT = "Sắp xếp: Mặc định",
            ALPHABETICALLY = "Sắp xếp: Theo chữ cái",
            UNLOCKED_LOCKED = "Sắp xếp: Mở khóa/Khóa",
            LOCKED_UNLOCKED = "Sắp xếp: Khóa/Mở khóa",
            COMPLETED_TIME = "Sắp xếp: Mới hoàn thành",
        },
    },
    MASTERY =
    {
        GENERIC_LABEL = "Đã hoàn thành",

        ALLTROPHY_TITLE = "Kẻ thách thức định mệnh",
        ALLTROPHY_DESC = "Đạt tất cả thành tựu. Xin chúc mừng!",

        ALLCOMBAT_TITLE = "Chiến binh bất bại",
        ALLCOMBAT_DESC = "Đạt tất cả thành tựu thuộc danh mục Chiến đấu.",

        ALLHUNT_TITLE = "Thợ săn chuyên nghiệp",
        ALLHUNT_DESC = "Đạt tất cả thành tựu thuộc danh mục Săn bắn.",

        ALLBOSS_TITLE = "Kẻ diệt thế",
        ALLBOSS_DESC = "Đạt tất cả thành tựu thuộc danh mục Người khổng lồ.",

        ALLTIME_TITLE = "Thời gian là ngục tù",
        ALLTIME_DESC = "Đạt tất cả thành tựu thuộc danh mục Thời gian.",

        ALLEXPLORATION_TITLE = "Nhà thám hiểm đích thực",
        ALLEXPLORATION_DESC = "Đạt tất cả thành tựu thuộc danh mục Khám phá.",

        ALLFARMING_TITLE = "Tọa hưởng kỳ thành",
        ALLFARMING_DESC = "Đạt tất cả thành tựu thuộc danh mục Trồng trọt.",

        ALLSOCIAL_TITLE = "Ngôi sao xã hội",
        ALLSOCIAL_DESC = "Đạt tất cả thành tựu thuộc danh mục Xã hội.",

        ALLCHARACTER_TITLE = "Nghệ nhân vạn nghệ",
        ALLCHARACTER_DESC = "Đạt tất cả thành tựu thuộc danh mục Sinh tồn.",

        ALLACTIVITY_TITLE = "Bậc thầy hoạt động",
        ALLACTIVITY_DESC = "Đạt tất cả thành tựu thuộc danh mục Hoạt động.",
    },
    COMBAT =
    {
        GENERIC_LABEL = "Đã hạ gục",

        HOUND_TITLE = "Bậc thầy săn chó",
        HOUND_DESC = "Hạ gục tổng cộng 100 Sói săn.",

        WORM_TITLE = "Ngày tận thế của giun",
        WORM_DESC = "Hạ gục tổng cộng 50 Giun lòng đất.",

        PIGMAN_TITLE = "Nhà giết mổ",
        PIGMAN_DESC = "Hạ gục tổng cộng 40 Người lợn.",

        BUNNYMAN_TITLE = "Nhảy! Nhảy! Nhảy!",
        BUNNYMAN_DESC = "Hạ gục tổng cộng 40 Người thỏ.",

        KRAMPUS_TITLE = "Hư và ngoan",
        KRAMPUS_DESC = "Hạ gục tổng cộng 10 Krampus.",

        ROCKY_TITLE = "Đây không phải đá!",
        ROCKY_DESC = "Hạ gục tổng cộng 5 Tôm hùm đá.",

        GHOST_TITLE = "Hội chứng sợ ma",
        GHOST_DESC = "Hạ gục một Hồn ma vào đêm trăng tròn.",

        SHARK_TITLE = "Kẻ ăn thịt người",
        SHARK_DESC = "Hạ gục một Cá mập đá giữa đại dương.",

        WALRUSDART_TITLE = "Trả lại cho bạn đấy",
        WALRUSDART_DESC = "Hạ gục một Mac Tusk bằng Ống thổi tiêu.",

        BRIGHTSHADESTAFF_TITLE = "Sao băng",
        BRIGHTSHADESTAFF_DESC = "Hạ gục tổng cộng 20 sinh vật bằng Gậy bóng rực rỡ.",

        BRIGHTSHADEPIPE_TITLE = "Oanh tạc mặt trăng",
        BRIGHTSHADEPIPE_DESC = "Hạ gục tổng cộng 20 sinh vật thuộc phe Bóng tối bằng Súng cối Howlitzer.",

        SHADOWSCYTHE_TITLE = "Thu hoạch hắc ám",
        SHADOWSCYTHE_DESC = "Hạ gục tổng cộng 20 sinh vật bằng Liềm bóng tối.",

        SHADOWBOOMERANG_TITLE = "Kích bại hắc ám",
        SHADOWBOOMERANG_DESC = "Hạ gục tổng cộng 20 sinh vật thuộc phe Mặt trăng bằng Boomerang hắc ám.",
    },
    HUNT =
    {
        GENERIC_LABEL = "Đã săn",

        GENERIC_TITLE = "Thợ săn",
        GENERIC_DESC = "Săn lùng tổng cộng 10 Thú dữ.",

        GREATHUNTER_TITLE = "Kẻ săn mồi kiêu hãnh",
        GREATHUNTER_DESC = "Săn lùng tổng cộng 20 Thú dữ.",

        KOALEFANTSUMMER_TITLE = "Đi săn mùa hạ",
        KOALEFANTSUMMER_DESC = "Săn lùng một Koalefant.",

        KOALEFANTWINTER_TITLE = "Ngoài trời lạnh lắm",
        KOALEFANTWINTER_DESC = "Săn lùng một Koalefant mùa đông.",

        WARG_TITLE = "Cún con khổng lồ",
        WARG_DESC = "Săn lùng một Varg.",

        GINGERBREADWARG_TITLE = "Ngọt đắng",
        GINGERBREADWARG_DESC = "Săn lùng một Varg bánh gừng.",

        SPAT_TITLE = "Luyện thép",
        SPAT_DESC = "Săn lùng một Ewecus.",

        LIGHTNINGGOAT_TITLE = "Lời lừa dối của sét",
        LIGHTNINGGOAT_DESC = "Săn lùng một Dê điện.",

        PHLEGM_TITLE = "Tình thế dính dấp",
        PHLEGM_DESC = "Giải thoát bản thân khỏi chất nhầy của Ewecus nhờ sự trợ giúp của người khác.",

        ALLHUNT_TITLE = "Cuộc đi săn bắt đầu!",
        ALLHUNT_DESC = "Săn lùng mọi loại Thú dữ.",
        ALLHUNT_LABEL = "Đã săn",
    },
    BOSS =
    {
        GENERIC_LABEL = "Đã hạ gục",

        DEERCLOPS_TITLE = "Nhận thức tử vong",
        DEERCLOPS_DESC = "Hạ gục Deerclops.",

        MOOSE_TITLE = "Di cư về nam",
        MOOSE_DESC = "Hạ gục Nai sừng tấm. Hay Ngỗng tuyết. Hay cả hai?",

        DRAGONFLY_TITLE = "Vùng cấm bay",
        DRAGONFLY_DESC = "Hạ gục Chuồn chuồn ngô.",

        RAGEDRAGONFLY_TITLE = "Hỏa lực",
        RAGEDRAGONFLY_DESC = "Hạ gục Chuồn chuồn ngô khi nó đang nổi điên.",

        MALBATROSS_TITLE = "Săn chim nước",
        MALBATROSS_DESC = "Hạ gục Malbatross.",

        KLAUS_TITLE = "Giáng sinh diệt vong!",
        KLAUS_DESC = "Hạ gục Klaus.",

        RAGEKLAUS_TITLE = "Món quà tử vong",
        RAGEKLAUS_DESC = "Hạ gục Klaus khi nó đang nổi điên.",

        SHADOWCHESS_TITLE = "Chiếu tướng!",
        SHADOWCHESS_DESC = "Hạ gục các Quân cờ bóng tối.",

        MINOTAUR_TITLE = "Lịch sử cổ đại",
        MINOTAUR_DESC = "Hạ gục Hộ vệ cổ đại.",

        BEARGER_TITLE = "Gấu điên cuồng!",
        BEARGER_DESC = "Hạ gục Bearger.",

        BEEQUEEN_TITLE = "Mật ong của tôi đâu?",
        BEEQUEEN_DESC = "Hạ gục Ong chúa.",

        ANTLION_TITLE = "Mồi cho kiến",
        ANTLION_DESC = "Hạ gục Sư tử kiến (Antlion).",

        TOADSTOOL_TITLE = "Cóc nhái!",
        TOADSTOOL_DESC = "Hạ gục Toadstool.",

        MTOADSTOOL_TITLE = "Độc hại",
        MTOADSTOOL_DESC = "Hạ gục Toadstool đau khổ.",

        -- TOADSTOOLAXE_TITLE = "Why We Still Here? Just To Suffer?",
        -- TOADSTOOLAXE_DESC = "Defeat a Toadstool with axes.",

        STALKERCAVE_TITLE = "Đây không phải hóa thạch!",
        STALKERCAVE_DESC = "Hạ gục Bộ xương hồi sinh.",

        STALKERATRIUM_TITLE = "Kẻ cứu rỗi bóng tối",
        STALKERATRIUM_DESC = "Hạ gục Kẻ dệt nhiên liệu cổ đại.",

        CRABKING_TITLE = "Cua Krusty",
        CRABKING_DESC = "Hạ gục Vua cua.",

        SPIDERQUEEN_TITLE = "Diệt côn trùng, sát quân vương",
        SPIDERQUEEN_DESC = "Hạ gục Nhện chúa.",

        LEIF_TITLE = "Khu rừng thức tỉnh",
        LEIF_DESC = "Hạ gục Người gác cây (Treeguard).",

        EYEOFTERROR_TITLE = "Mắt dán vào bạn",
        EYEOFTERROR_DESC = "Hạ gục Nhãn quan kinh hoàng (Eye of Terror).",

        TWINSOFTERROR_TITLE = "Bác sĩ nhãn khoa",
        TWINSOFTERROR_DESC = "Hạ gục Song nhãn kinh hoàng.",

        ALTERGUARDIAN_TITLE = "Công kích thiên thể",
        ALTERGUARDIAN_DESC = "Hạ gục Nhà vô địch thiên thể.",

        LORDFRUITFLY_TITLE = "Biệt đội diệt côn trùng",
        LORDFRUITFLY_DESC = "Hạ gục Chúa tể ruồi giấm.",

        DAYWALKER_TITLE = "Xiềng xích vỡ vụn",
        DAYWALKER_DESC = "Hạ gục Lợn sói ác mộng.",

        DAYWALKER2_TITLE = "Kẻ tích trữ phế liệu",
        DAYWALKER2_DESC = "Hạ gục Lợn sói phế liệu.",

        DEERCLOPSYULE_TITLE = "Ta thấy màu đỏ",
        DEERCLOPSYULE_DESC = "Hạ gục Deerclops trong sự kiện Lễ hội mùa đông.",

        SHARKBOI_TITLE = "Băng giá",
        SHARKBOI_DESC = "Hạ gục Hàm băng giá (Frostjaw).",

        RABBITKING_TITLE = "Cấm mang thịt",
        RABBITKING_DESC = "Hạ gục Vua thỏ phẫn nộ.",

        WORMBOSS_TITLE = "Tử thần từ lòng đất",
        WORMBOSS_DESC = "Hạ gục Giun lòng đất khổng lồ.",

        WORMBOSSSHADOW_TITLE = "Depths of Darkness",
        WORMBOSSSHADOW_DESC = "Defeat the Blighted Great Depths Worm.",

        MEGABLIGHT_TITLE = "Tai họa giáng lâm",
        MEGABLIGHT_DESC = "Hạ gục Mega Blight.",

        MOONWARG_TITLE = "Kẻ chinh phục sói",
        MOONWARG_DESC = "Hạ gục Varg bị nhập hồn.",

        MOONDEERCLOPS_TITLE = "Kết tinh",
        MOONDEERCLOPS_DESC = "Hạ gục Deerclops pha lê.",

        MOONBEARGER_TITLE = "Quét sạch thiết giáp",
        MOONBEARGER_DESC = "Hạ gục Bearger thiết giáp.",

        WAGBOSSROBOT_TITLE = "Hương vị ngọt ngào của khoa học",
        WAGBOSSROBOT_DESC = "Hạ gục robot W.A.R.B.O.T. giác ngộ.",

        ALTERGUARDIAN2_TITLE = "Tái đấu!",
        ALTERGUARDIAN2_DESC = "Hạ gục Linh hồn thiên thể.",

        ALTERGUARDIANSCION_TITLE = "Quái vật thiên thể",
        ALTERGUARDIANSCION_DESC = "Hạ gục Hậu duệ thiên thể.",

        VAULTGUARD_TITLE = "Tháp phòng thủ",
        VAULTGUARD_DESC = "Hạ gục các Tháp canh cổ đại.",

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

        ALLBOSSES_TITLE = "Kẻ chinh phục The Constant",
        ALLBOSSES_DESC = "Hạ gục tất cả Người khổng lồ.",
    },
    TIME =
    {
        GENERIC_LABEL = "Ngày",
        GENERIC_LABEL_PLURAL = "Ngày",

        FIRSTNIGHT_TITLE = "Khởi đầu",
        FIRSTNIGHT_DESC = "Sinh tồn qua đêm đầu tiên.",

        TWENTY_TITLE = "Chưa thể chết",
        TWENTY_DESC = "Sinh tồn liên tục 20 ngày.",

        THIRTYFIVE_TITLE = "Duy trì sự sống",
        THIRTYFIVE_DESC = "Sinh tồn liên tục 35 ngày.",

        FIFTYFIVE_TITLE = "Tôi sẽ sống sót",
        FIFTYFIVE_DESC = "Sinh tồn liên tục 55 ngày.",

        ONEHUNDRED_TITLE = "Tôi là người sống sót",
        ONEHUNDRED_DESC = "Sinh tồn liên tục 100 ngày.",

        FIVEHUNDRED_TITLE = "Người nhiệt huyết",
        FIVEHUNDRED_DESC = "Sinh tồn liên tục 500 ngày.",

        ONETHOUSAND_TITLE = "Huyền thoại",
        ONETHOUSAND_DESC = "Sinh tồn liên tục 1000 ngày.",

        SAILOR_TITLE = "Du thuyền nhàn nhã",
        SAILOR_DESC = "Trải qua một ngày tuyệt vời trên mặt nước.",

        SAILOR2_TITLE = "Thủy thủ dạn dày",
        SAILOR2_DESC = "Trải qua 3 ngày trên mặt nước.",

        POWCAKE_TITLE = "* Nhạc thang máy *",
        POWCAKE_DESC = "Làm hỏng một Bánh bột ngô (Powdercake), có hoặc không có sự trợ giúp.",
        POWCAKE_LABEL = "Bị hỏng",
    },
    EXPLORATION =
    {
        CAVESBIOME_TITLE = "Đến hầm mỏ!",
        CAVESBIOME_DESC = "Đi xuống Hang động lần đầu tiên.",

        RUINSBIOME_TITLE = "Kẻ cướp bóc tàn tích",
        RUINSBIOME_DESC = "Đột nhập Tàn tích lần đầu tiên.",

        ARCHIVESBIOME_TITLE = "Kiến thức cấm",
        ARCHIVESBIOME_DESC = "Đột nhập Lưu trữ cổ đại lần đầu tiên.",

        DECIDUOUSBIOME_TITLE = "Kẻ nhặt quả phong",
        DECIDUOUSBIOME_DESC = "Khám phá Rừng rụng lá lần đầu tiên.",

        MOSAICBIOME_TITLE = "Đất đá nhấp nhô",
        MOSAICBIOME_DESC = "Khám phá Vùng khảm lần đầu tiên.",

        SWAMPBIOME_TITLE = "Tua cảm và muỗi!",
        SWAMPBIOME_DESC = "Khám phá Đầm lầy lần đầu tiên.",

        MUSHROOMBIOME_TITLE = "Vương quốc nấm",
        MUSHROOMBIOME_DESC = "Khám phá Rừng nấm lần đầu tiên.",

        MOONMUSHBIOME_TITLE = "Nấm ánh trăng",
        MOONMUSHBIOME_DESC = "Khám phá Động mặt trăng lần đầu tiên.",

        ALLMUSHBIOME_TITLE = "Nhà thám hiểm rừng nấm",
        ALLMUSHBIOME_DESC = "Khám phá cả ba Rừng nấm.",
        ALLMUSHBIOME_LABEL = "Đã khám phá",

        LUNARBIOME_TITLE = "Đưa tôi tới mặt trăng",
        LUNARBIOME_DESC = "Khám phá Đảo mặt trăng lần đầu tiên.",

        HERMITBIOME_TITLE = "Bác cua cô đơn",
        HERMITBIOME_DESC = "Tìm thấy Nhà ẩn sĩ lần đầu tiên.",

        OASISBIOME_TITLE = "Ốc đảo kỳ diệu",
        OASISBIOME_DESC = "Tìm thấy một Hồ nước bí ẩn giữa sa mạc.",

        MONKEYBIOME_TITLE = "Thiên đường khỉ",
        MONKEYBIOME_DESC = "Đặt chân tới Đảo Moon Quay lần đầu tiên.",

        WATERLOGBIOME_TITLE = "Cây trôi dạt",
        WATERLOGBIOME_DESC = "Tìm thấy một khu rừng trôi dạt giữa đại dương.",

        WHIRLPOOLBIOME_TITLE = "Vào sâu trong xoáy nước",
        WHIRLPOOLBIOME_DESC = "Tìm thấy Xoáy nước khổng lồ bí ẩn ở đâu đó trên đại dương.",

        VENTBIOME_TITLE = "Hành trình núi lửa",
        VENTBIOME_DESC = "Khám phá Lỗ phun khí lần đầu tiên.",

        ATRIUMBIOME_TITLE = "Điều gì nằm bên kia?",
        ATRIUMBIOME_DESC = "Đột nhập Tòa sảnh cổ đại lần đầu tiên.",

        VAULTBIOME_TITLE = "Hành lang bị lãng quên",
        VAULTBIOME_DESC = "Đột nhập Nơi tôn nghiêm cổ đại lần đầu tiên.",

        RIFTBIOME_TITLE = "Kẻ xâm lăng phương xa",
        RIFTBIOME_DESC = "Tìm thấy một Khe nứt bí ẩn ở đâu đó trên thế giới.",

        SHADOWRIFTBIOME_TITLE = "Nỗi sợ từ lòng đất",
        SHADOWRIFTBIOME_DESC = "Tìm thấy một Khe nứt bí ẩn ở đâu đó dưới hang động.",
    },
    FARMING =
    {
        SOWALL_TITLE = "Máy gieo hạt",
        SOWALL_DESC = "Gieo tất cả các loại hạt giống.",
        SOWALL_LABEL = "Đã trồng",

        FERTILIZERALL_TITLE = "Mùi hương khó quên!",
        FERTILIZERALL_DESC = "Sử dụng tất cả các loại phân bón.",
        FERTILIZERALL_LABEL = "Đã dùng",

        GROWCROP_TITLE = "Người chăm cây",
        GROWCROP_DESC = "Trồng lớn một cây trồng.",

        GROWGIANTCROP_TITLE = "Gieo nhân nào gặt quả nấy",
        GROWGIANTCROP_DESC = "Trồng lớn một cây trồng khổng lồ.",

        KILLWEED_TITLE = "Khu vườn độc ác",
        KILLWEED_DESC = "Witness the strength of a Weed.",

        TILLING_TITLE = "Tuy không nhiều nhưng...",
        TILLING_DESC = "Xới đất tổng cộng 200 lần.",
        TILLING_LABEL = "Lần",
        TILLING_LABEL_PLURAL = "Lần",

        TILLING2_TITLE = "Công việc lương thiện",
        TILLING2_DESC = "Xới đất tổng cộng 400 lần.",

        -- ROTCROP_TITLE = "I Hate Plants",
        -- ROTCROP_DESC = "Smash down 10 Rotten Giant Crops.",
    },
    SOCIAL =
    {
        FIRSTDEATH_TITLE = "Chào mừng!",
        FIRSTDEATH_DESC = "Chết lần đầu tiên.",

        TENDEATH_TITLE = "Lại nữa?!?!",
        TENDEATH_DESC = "Chết lần thứ 10.",

        SIXPLAYERS_TITLE = "Cùng chơi cùng chịu!",
        SIXPLAYERS_DESC = "Chơi trong thế giới có 6 người chơi cùng lúc.",

        SAMECHARACTER_TITLE = "Ba chàng lính ngự lâm",
        SAMECHARACTER_DESC = "Có ít nhất 3 người chơi chọn cùng một nhân vật trong thế giới.",

        SOAKPLAYER_TITLE = "Kỳ nghỉ hè",
        SOAKPLAYER_DESC = "Làm ướt một người chơi tổng cộng 10 lần bằng Bóng nước.",

        GIVEPLAYER_TITLE = "Đi một mình nguy hiểm lắm!",
        GIVEPLAYER_DESC = "Cho nguyên liệu cho một người chơi mới sau khi bạn đã ổn định.",

        BOSSFRIEND_TITLE = "Đồng lòng nhất trí",
        BOSSFRIEND_DESC = "Hạ gục một boss với sự giúp đỡ của người chơi khác.",

        REVIVEPLAYER_TITLE = "Trái tim nhân ái",
        REVIVEPLAYER_DESC = "Hồi sinh một người chơi từ cõi chết.",

        EQUIPALL_TITLE = "Trang bị đồng bộ",
        EQUIPALL_DESC = "Trang bị vật phẩm cầm tay, giáp thân và mũ cùng lúc.",

        KILLPLAYER_TITLE = "Bạn thật xấu tính!",
        KILLPLAYER_DESC = "Hạ gục một người chơi khác.",

        SLEEPPLAYER_TITLE = "Gây ngủ",
        SLEEPPLAYER_DESC = "Ru ngủ một người chơi bằng củ Mandrake.",

        DOEMOTE_TITLE = "Thể hiện bản thân",
        DOEMOTE_DESC = "Thể hiện cảm xúc chân thật của bạn cho mọi người bằng một Biểu cảm (Emote).",

        LITFLARE_TITLE = "Ánh sáng trên bầu trời",
        LITFLARE_DESC = "Cho mọi người biết vị trí của bạn bằng Pháo sáng.",

        HOLDCOMPASS_TITLE = "Nhà thám hiểm quả cảm",
        HOLDCOMPASS_DESC = "Chia sẻ vị trí hiện tại của bạn cho ai đó bằng La bàn.",
    },
    CHARACTER =
    {
        WILSON1_TITLE = "Người được chọn",
        WILSON1_DESC = "Trong vai Wilson, trở thành Shadow Courtier hoặc Lunar Innovator.",
        WILSON2_TITLE = "Lương thực khẩn cấp",
        WILSON2_DESC = "Trong vai Wilson, giấu thức ăn vào trong bộ râu của bạn.",

        WILLOW1_TITLE = "Dễ cháy",
        WILLOW1_DESC = "Trong vai Willow, nấu tổng cộng 40 vật phẩm bằng Bật lửa của Willow.",
        WILLOW1_LABEL = "Đã nấu",
        WILLOW2_TITLE = "Mọi thứ vẫn ổn",
        WILLOW2_DESC = "Trong vai Willow, bị bắt lửa trong vòng 1 phút.",

        WOLFGANG1_TITLE = "Ta rất mạnh mẽ!",
        WOLFGANG1_DESC = "Trong vai Wolfgang, đạt Sức mạnh tối đa khi ở phòng tập Mighty Gym.",
        WOLFGANG2_TITLE = "Bụng đói cồn cào",
        WOLFGANG2_DESC = "Trong vai Wolfgang, hạ gục tổng cộng 40 sinh vật khi ở dạng Yếu ớt.",
        WOLFGANG2_LABEL = "Đã hạ gục",

        WENDY1_TITLE = "Khi Casper gặp Wendy",
        WENDY1_DESC = "Trong vai Wendy, giúp đỡ tổng cộng 10 Pipspook.",
        WENDY1_LABEL = "Đã giúp đỡ",
        WENDY2_TITLE = "Chị em song hành chiến đấu",
        WENDY2_DESC = "Trong vai Wendy, hạ gục tổng cộng 40 sinh vật với sự giúp đỡ của Abigail.",
        WENDY2_LABEL = "Đã hạ gục",

        WX781_TITLE = "KHỞI ĐỘNG VÀ SẴN SÀNG PHỤC VỤ",
        WX781_DESC = "Trong vai WX-78, quét mọi sinh vật có thể bằng Máy quét sinh học Bio Scanalyzer.",
        WX781_LABEL = "Đã quét",
        WX782_TITLE = "NÓ ĐÃ SỐNG LẠI!!!",
        WX782_DESC = "Trong vai WX-78, sửa chữa một Bánh răng hỏng (Broken Clockwork).",

        WICKERBOTTOM1_TITLE = "Mọt sách",
        WICKERBOTTOM1_DESC = "Trong vai Wickerbottom, đọc sách tổng cộng 40 lần.",
        WICKERBOTTOM1_LABEL = "Đã đọc",
        WICKERBOTTOM2_TITLE = "Tri thức là sức mạnh!",
        WICKERBOTTOM2_DESC = "Trong vai Wickerbottom, chế tạo tất cả các cuốn Sách có thể.",
        WICKERBOTTOM2_LABEL = "Đã chế tạo",

        -- I'll miss this one so much...
        -- WICKERBOTTOM2_TITLE = "It's Bedtime",
        -- WICKERBOTTOM2_DESC = "As Wickerbottom, fall asleep.",

        WOODIE1_TITLE = "Người yêu cây cỏ",
        WOODIE1_DESC = "Trong vai Woodie, đốn hạ tổng cộng 500 cây ở dạng Hải ly nhân (Werebeaver).",
        WOODIE1_LABEL = "Đã đốn",
        WOODIE2_TITLE = "Hiệp 1, Chiến!",
        WOODIE2_DESC = "Trong vai Woodie, hạ gục tổng cộng 40 sinh vật ở dạng Nai sừng tấm nhân (Weremoose).",
        WOODIE2_LABEL = "Đã hạ gục",

        WAXWELL1_TITLE = "Kẻ chiết xuất ác mộng",
        WAXWELL1_DESC = "Trong vai Maxwell, thu thập tổng cộng 10 Nhiên liệu ác mộng từ các sinh vật bằng Shadow Sneak.",
        WAXWELL1_LABEL = "Đã thu thập",
        WAXWELL2_TITLE = "Cai ngục",
        WAXWELL2_DESC = "Trong vai Maxwell, giam cầm tổng cộng 40 sinh vật bằng Nhà tù bóng tối (Shadow Prison).",
        WAXWELL2_LABEL = "Đã giam cầm",

        WES1_TITLE = "Hóa bong bóng!",
        WES1_DESC = "Trong vai Wes, chết bởi một quả Bong bóng.",
        WES2_TITLE = "Run bắn cả người",
        WES2_DESC = "Trong vai Wes, chết trong một trận Động đất.",

        WATHGRITHR1_TITLE = "Chiến binh Valhalla",
        WATHGRITHR1_DESC = "Trong vai Wigfrid, hạ gục tổng cộng 20 Người khổng lồ.",
        WATHGRITHR1_LABEL = "Đã hạ gục",
        WATHGRITHR2_TITLE = "Tiếng thét chiến trận của Brunhild",
        WATHGRITHR2_DESC = "Trong vai Wigfrid, sử dụng ít nhất 3 bài hát khác nhau trong một trận chiến.",

        WEBBER1_TITLE = "Gia đình chết chóc",
        WEBBER1_DESC = "Trong vai Webber, hạ gục Nhện chúa bằng cách sử dụng các Nhện tay sai.",
        WEBBER2_TITLE = "Những người bạn nhiều lông",
        WEBBER2_DESC = "Trong vai Webber, kết bạn với tất cả các loại Nhện.",
        WEBBER2_LABEL = "Đã kết bạn",

        WINONA1_TITLE = "Băng keo Flex Tape!",
        WINONA1_DESC = "Trong vai Winona, sử dụng Băng keo đáng tin (Trusty Tape) để sửa chữa tổng cộng 40 vật phẩm.",
        WINONA2_TITLE = "Ta biết bài của ngươi!",
        WINONA2_DESC = "Trong vai Winona, né tránh thành công 5 đòn tấn công từ Charlie.",

        WORTOX1_TITLE = "Né thử xem!",
        WORTOX1_DESC = "Trong vai Wortox, tránh đòn tấn công bằng kỹ năng Dịch chuyển linh hồn (Soul Hop).",
        WORTOX2_TITLE = "Bác sĩ!",
        WORTOX2_DESC = "Trong vai Wortox, hồi phục tổng cộng 1000 máu cho người chơi.",

        WORMWOOD1_TITLE = "Hào quang xoa dịu",
        WORMWOOD1_DESC = "Trong vai Wormwood, chăm sóc tổng cộng 100 cây trồng khi đang Nở hoa.",
        WORMWOOD2_TITLE = "Mùa xuân là đây",
        WORMWOOD2_DESC = "Trong vai Wormwood, nở hoa ngoài mùa xuân.",

        WARLY1_TITLE = "Vị ngon tuyệt hảo",
        WARLY1_DESC = "Trong vai Warly, thưởng thức tất cả các món ăn có trong thực đơn.",
        WARLY1_LABEL = "Đã ăn",
        WARLY2_TITLE = "Giờ của siêu đầu bếp",
        WARLY2_DESC = "Trong vai Warly, nấu tất cả các món ăn độc quyền.",
        WARLY2_LABEL = "Đã nấu",

        WURT1_TITLE = "Ngày xửa ngày xưa...",
        WURT1_DESC = "Trong vai Wurt, đọc tất cả các cuốn truyện cổ tích có thể.",
        WURT1_LABEL = "Đã đọc",
        WURT2_TITLE = "Vua Mermthur?",
        WURT2_DESC = "Trong vai Wurt, chứng kiến một Merm lên ngôi làm Vua Merm.",

        WALTER1_TITLE = "Bắn trúng đầu!",
        WALTER1_DESC = "Trong vai Walter, hạ gục tổng cộng 40 sinh vật bằng Súng cao su đáng tin (Trusty Slingshot).",
        WALTER2_TITLE = "Bạn thân trọn đời",
        WALTER2_DESC = "Trong vai Walter, vận chuyển vật phẩm với sự trợ giúp của Woby.",

        WANDA1_TITLE = "Rối loạn thời gian",
        WANDA1_DESC = "Trong vai Wanda, tránh một đòn chí mạng bằng Đồng hồ phi tuổi tác (Ageless Watch).",
        WANDA2_TITLE = "Kẻ quay ngược thời gian",
        WANDA2_DESC = "Trong vai Wanda, hạ gục tổng cộng 40 sinh vật khi đã già bằng Đồng hồ báo thức (Alarming Clock).",

        WONKEY1_TITLE = "Chuối! Chuối!",
        WONKEY1_DESC = "Trong vai Wonkey, ăn tổng cộng 40 quả Chuối.",
        WONKEY2_TITLE = "Cuộc chạy trốn của Jack",
        WONKEY2_DESC = "Trong vai Wonkey, chạy trong 1 phút khi đang đeo Khăn bịt đầu cướp biển và cầm Mã tấu cướp biển.",
    },
    ACTIVITY =
    {
        HERMITQUEST_TITLE = "Tay sai giúp đỡ tối cao!",
        HERMITQUEST_DESC = "Đạt mức độ thân thiết tối đa với Cua ẩn sĩ (Crabby Hermit).",

        COOKBOOK_TITLE = "Địa ngục trần gian bếp núc",
        COOKBOOK_DESC = "Nấu tất cả các món ăn có thể.",
        COOKBOOK_LABEL = "Đã nấu",

        FAILEDDISH_TITLE = "Ngày bếp núc tồi tệ",
        FAILEDDISH_DESC = "Nấu ăn thất bại tổng cộng 10 lần.",

        CATCHFISH_TITLE = "Mùi cá tanh tưởi",
        CATCHFISH_DESC = "Câu tất cả các loại cá có thể.",
        CATCHFISH_LABEL = "Đã câu",

        FASTFISH_TITLE = "Câu cá siêu tốc",
        FASTFISH_DESC = "Câu một con cá đại dương trong chưa đầy 30 giây.",
        FASTFISH_LABEL = "Giây",
        FASTFISH_LABEL_PLURAL = "Giây",

        HEAVYFISH_TITLE = "Vượt quá thang đo",
        HEAVYFISH_DESC = "Trưng bày một con cá biển nặng trên 200.00 trên Cân Scale-O-Matic.",

        ALLWEAPON_TITLE = "Chiến thần",
        ALLWEAPON_DESC = "Trang bị mọi vũ khí có thể.",
        ALLWEAPON_LABEL = "Đã trang bị",

        PIGKINGMG_TITLE = "Kẻ thách thức lợn",
        PIGKINGMG_DESC = "Thắng trò chơi nhỏ của Vua lợn.",

        JIMBO_TITLE = "Đặt cược lớn",
        JIMBO_DESC = "Đạt ít nhất 600 điểm trong trò chơi nhỏ của Jimbo.",
        JIMBO_LABEL = "Điểm",
        JIMBO_LABEL_PLURAL = "Điểm",

        CRITTER_TITLE = "Người bạn trung thành",
        CRITTER_DESC = "Nhận nuôi một thú cưng nhỏ bé, dễ thương và nhiều lông.",

        BEECROWN_TITLE = "Quân vương của tôi!",
        BEECROWN_DESC = "Đội Mũ miện Ong chúa và khiến ai đó cúi chào bạn.",

        BONEHELM_TITLE = "Điên loạn!",
        BONEHELM_DESC = "Đội Mũ xương.",

        EYEBRELLA_TITLE = "Mắt hướng lên trời!",
        EYEBRELLA_DESC = "Đội Ô mắt (Eyebrella).",

        RUINSHAT_TITLE = "Ta là hoàng gia",
        RUINSHAT_DESC = "Trang bị Giáp Thulecite và Mũ miện Thulecite cùng một lúc.",

        TURTLE_TITLE = "Rùa co cụm!",
        TURTLE_DESC = "Trang bị Giáp mai rùa Snurtle và Mũ Shelmet cùng một lúc.",

        BEARGERVEST_TITLE = "Mùa ngủ đông",
        BEARGERVEST_DESC = "Mặc Áo len ngủ đông (Hibearnation Vest) trong suốt mùa đông.",

        BRIGHTSHADE_TITLE = "Chiến binh bóng rực rỡ",
        BRIGHTSHADE_DESC = "Trang bị Mũ, Giáp và Kiếm bóng rực rỡ cùng một lúc.",

        VOIDCLOTH_TITLE = "Tàn tích hư vô",
        VOIDCLOTH_DESC = "Trang bị Mũ trùm hư vô, Áo choàng hư vô và Liềm bóng tối cùng một lúc.",

        FOODKILL_TITLE = "Thức ăn độc hại",
        FOODKILL_DESC = "Tự sát bằng cách ăn thức ăn.",

        STARVATION_TITLE = "Đừng chết đói",
        STARVATION_DESC = "Chết vì đói.",

        WINTERHEAT_TITLE = "Nóng quá!",
        WINTERHEAT_DESC = "Chết vì nóng trong mùa đông.",

        SUMMERFREEZE_TITLE = "Lạnh ngắt!",
        SUMMERFREEZE_DESC = "Chết vì cóng trong mùa hè.",

        GRIMGALETTE_TITLE = "Kẻ mai táng",
        GRIMGALETTE_DESC = "Chết do ăn bánh Grim Galette.",

        ORANGESTAFF_TITLE = "Và... Biến!",
        ORANGESTAFF_DESC = "Tự dịch chuyển tức thời bằng Gậy dịch chuyển dã nhân (The Lazy Explorer).",

        GREENAMULET_TITLE = "Giảm giá 50%!",
        GREENAMULET_DESC = "Chế tạo vật phẩm khi đang đeo Dây chuyền xây dựng (Construction Amulet).",

        ALCHEMY_TITLE = "Bậc thầy khoa học",
        ALCHEMY_DESC = "Xây dựng Máy luyện kim (Alchemy Engine).",

        PRESTIHATI_TITLE = "Trò ảo thuật với mũ",
        PRESTIHATI_DESC = "Xây dựng Máy chế tạo Prestihatitator.",

        SMANIPULATOR_TITLE = "Bậc thầy bóng tối",
        SMANIPULATOR_DESC = "Xây dựng Máy thao túng bóng tối (Shadow Manipulator).",

        LUNARFORGE_TITLE = "Lò rèn thiên thể",
        LUNARFORGE_DESC = "Xây dựng Lò rèn ánh sáng (Brightsmithy).",

        SHADOWFORGE_TITLE = "Lò rèn tăm tối",
        SHADOWFORGE_DESC = "Xây dựng Bệ chế tạo bóng tối (Shadowcraft Plinth).",

        EYETURRET_TITLE = "Phòng thủ kiên cố",
        EYETURRET_DESC = "Xây dựng Trụ bắn Houndius Shootius.",

        DEERCLOPSSENTRY_TITLE = "Hào quang buốt giá",
        DEERCLOPSSENTRY_DESC = "Xây dựng Máy đóng băng Ice Crystaleyezer.",

        FURNACE_TITLE = "Ấm tận tâm can",
        FURNACE_DESC = "Xây dựng Lò vảy rồng (Scaled Furnace).",

        MANNEQUIN_TITLE = "Thanh lịch và phong cách",
        MANNEQUIN_DESC = "Dựng một Ma-nơ-canh để trưng bày trang phục thời thượng của bạn.",

        DUMMYTARGET_TITLE = "Tất cả chỉ là hình bù nhìn",
        DUMMYTARGET_DESC = "Xây dựng Bao cát tập đấm bất kỳ và thử nghiệm sức mạnh của bạn!",

        PIGKING_TITLE = "Cơn sốt vàng",
        PIGKING_DESC = "Giao dịch thành công với Vua lợn.",

        RABBITKINGTRADE_TITLE = "Xứ sở diệu kỳ",
        RABBITKINGTRADE_DESC = "Giao dịch thành công với Vua thỏ nhân từ.",

        MASTERTRADER_TITLE = "Vua tiệm cầm đồ",
        MASTERTRADER_DESC = "Giao dịch thành công 10 lần với Thương nhân lang thang.",
        MASTERTRADER_LABEL = "Giao dịch",

        PLANTFLOWER_TITLE = "Một ngày thật đẹp trời",
        PLANTFLOWER_DESC = "Trồng một bông hoa xinh đẹp. Ôi chao.",

        PIGFOLLOWER_TITLE = "Chuồng lợn",
        PIGFOLLOWER_DESC = "Có 6 Người lợn đi theo cùng lúc. Thật là một bữa tiệc!",

        BUNNYFOLLOWER_TITLE = "Đội quân thỏ bông",
        BUNNYFOLLOWER_DESC = "Có 6 Người thỏ đi theo cùng lúc. Thật hỗn loạn!",

        LOBSTERFOLLOWER_TITLE = "Nhóm bạn cứng đầu",
        LOBSTERFOLLOWER_DESC = "Có 4 Tôm hùm đá đi theo cùng lúc. Rất hung hăng!",

        SMALLBIRD_TITLE = "Không phải mẹ con đâu",
        SMALLBIRD_DESC = "Chứng kiến phép màu tình mẫu tử của chim Tallbird.",

        ARCHIVESPOWER_TITLE = "Bí mật cổ đại",
        ARCHIVESPOWER_DESC = "Kích hoạt nguồn năng lượng cho Lưu trữ cổ đại.",

        SOOTHTREE_TITLE = "Người thì thầm với cây",
        SOOTHTREE_DESC = "Xoa dịu một Người gác cây (Treeguard) đang nổi giận.",

        BIGTENTACLE_TITLE = "Chuyến tàu tua cảm tốc hành",
        BIGTENTACLE_DESC = "Du hành theo phong cách hoàn toàn ngược lại với sự sang trọng.",

        WORMHOLE_TITLE = "Nhảy vào hố giun",
        WORMHOLE_DESC = "Nhảy xuống một chiếc hố kinh tởm.",

        DBEEFALO_TITLE = "Quái thú dạ dày không đáy",
        DBEEFALO_DESC = "Thuần hóa thành công một con Beefalo hoang dã.",

        PANDORASCHEST_TITLE = "Kho báu lớn!",
        PANDORASCHEST_DESC = "Mở một trong những chiếc Rương tìm thấy trong mê cung Tàn tích.",

        POTATOCUP_TITLE = "Có những người gọi anh ấy là...",
        POTATOCUP_DESC = "Có được chiếc Cúp Khoai Tây huyền thoại.",

        ONEHP_TITLE = "Không thể chạm tới, cưng à!",
        ONEHP_DESC = "Sống sót qua một đòn tấn công khi chỉ còn 1 máu.",

        BEEBOX_TITLE = "Chú ong chăm chỉ",
        BEEBOX_DESC = "Thu hoạch mật ong ngọt ngào từ Thùng ong đầy ắp.",

        OPALSTAFF_TITLE = "Bị mặt trăng tha hóa",
        OPALSTAFF_DESC = "Chứng kiến sức mạnh của Mặt trăng truyền vào một cây gậy trượng.",

        CHESTER_TITLE = "Đột biến gen",
        CHESTER_DESC = "Biến đổi Chester vào đêm trăng tròn.",

        HUTCH_TITLE = "Hộp nhạc di động",
        HUTCH_DESC = "Biến đổi Hutch thành một chiếc hộp nhạc biết đi.",

        HUTCH2_TITLE = "Giáp gai",
        HUTCH2_DESC = "Biến đổi Hutch thành một con cá nóc.",

        SLURPER_TITLE = "Bò lên mặt đất",
        SLURPER_DESC = "Đưa một con Slurper từ Hang động lên Mặt đất.",

        SEWITEM_TITLE = "Đôi tay nhanh nhẹn",
        SEWITEM_DESC = "Trình diễn kỹ năng khâu vá đáng nể của bạn.",

        GLOMMER_TITLE = "Bzzort!",
        GLOMMER_DESC = "Tìm thấy Hoa Glommer vào đêm trăng tròn.",

        KRAMPUS_TITLE = "Ngươi đã không ngoan",
        KRAMPUS_DESC = "Triệu hồi Krampus lần đầu tiên.",

        LUNARPOTION_TITLE = "Thí nghiệm mặt trăng",
        LUNARPOTION_DESC = "Biến đổi một vật phẩm bằng cách sử dụng Tinh chất mặt trăng chưng cất.",

        PURPLESTAFF_TITLE = "Du hành không gian",
        PURPLESTAFF_DESC = "Tự dịch chuyển bản thân bằng Gậy dịch chuyển Telelocator.",

        ROSEFLOWER_TITLE = "Gai đâm đau buốt",
        ROSEFLOWER_DESC = "Bị gai đâm vào tay khi hái hoa.",

        WEREPIG_TITLE = "Kẻ biến hình",
        WEREPIG_DESC = "Chứng kiến một Người lợn để lộ thân phận thực sự của mình.",

        TUMBLEWEED_TITLE = "Đứng bóng",
        TUMBLEWEED_DESC = "Nhặt tổng cộng 20 Cỏ lăn (Tumbleweed).",

        LIGHTNING_TITLE = "Cơn thịnh nộ của Thor",
        LIGHTNING_DESC = "Bị sét đánh.",

        SHAVEBEEFALO_TITLE = "Thợ cắt tóc",
        SHAVEBEEFALO_DESC = "Trình diễn kỹ năng cạo lông đáng nể của bạn trên một con vật tội nghiệp.",

        KRAMPUSSACK_TITLE = "Ngày may mắn của tôi!",
        KRAMPUSSACK_DESC = "Nhận được một chiếc Túi Krampus. Thật may mắn!",

        ALLRELIC_TITLE = "Nhà sưu tập cổ vật",
        ALLRELIC_DESC = "Nhận tất cả các bản vẽ chế tạo có thể cho Cổ vật tàn tích.",
        ALLRELIC_LABEL = "Đã học",

        LIVINGLOG_TITLE = "Tiếng thét vang vọng",
        LIVINGLOG_DESC = "Khám phá bí mật đằng sau Gỗ sống (Living Log).",

        BUSHHAT_TITLE = "Trốn trong bụi cây",
        BUSHHAT_DESC = "Sử dụng Mũ bụi cây để ngụy trang bản thân vào vùng hoang dã.",

        FIRESTAFFPIT_TITLE = "Trò đùa của lửa",
        FIRESTAFFPIT_DESC = "Thắp sáng lò lửa bằng Gậy lửa.",

        INKED_TITLE = "Squidward!",
        INKED_DESC = "Bị mực của mực Skittersquid phun đen mặt.",

        PERDFAN_TITLE = "Cơn lốc lễ hội",
        PERDFAN_DESC = "Hãy để chiếc Quạt may mắn thổi bay tâm trí bạn.",

        MEGAFLARE_TITLE = "Cứ tới đây!",
        MEGAFLARE_DESC = "Thách thức kẻ thù của bạn tới quyết đấu bằng Pháo sáng thù địch (Hostile Flare).",

        WARDROBE_TITLE = "Tuần lễ thời trang",
        WARDROBE_DESC = "Sử dụng Tủ quần áo để thay trang phục phù hợp với tâm trạng mới của bạn.",

        SHELLBLOCK_TITLE = "Đòn thủ phản công",
        SHELLBLOCK_DESC = "Sử dụng Giáp mai rùa Snurtle để chặn một đòn tấn công.",

        FORESTSTALKER_TITLE = "Hộ vệ rừng xanh",
        FORESTSTALKER_DESC = "Hồi sinh Bộ xương hồi sinh ở bên ngoài Hang động.",

        ANTLIONHAT_TITLE = "Kẻ kiến tạo địa hình",
        ANTLIONHAT_DESC = "Kiến tạo địa hình tổng cộng 100 lần bằng Mũ Turf-Raiser.",
        ANTLIONHAT_LABEL = "Đã kiến tạo",

        SHADOWAXE_TITLE = "Chuỗi tàn sát",
        SHADOWAXE_DESC = "Nâng cấp Rìu bóng tối Shadow Maul lên cấp độ tối đa.",

        MEETWANDERINGTRADER_TITLE = "Gương mặt quen thuộc",
        MEETWANDERINGTRADER_DESC = "Gặp Thương nhân lang thang đang đi rải rác trên thế giới.",

        MEETWAGSTAFF_TITLE = "Người sáng lập bí ẩn",
        MEETWAGSTAFF_DESC = "Gặp Robert Wagstaff lần đầu tiên.",

        MEETCHARLIE_TITLE = "Nữ hoàng bóng tối",
        MEETCHARLIE_DESC = "Gặp Charlie lần đầu tiên.",
    },
}
}