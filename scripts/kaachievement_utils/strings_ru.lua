return {
ACCOMPLISHMENTS =
{
    UI =
    {
        TITLE = "Достижения",
        PLAYER_VIEW_TITLE = "Достижения {name}",
        ACHIEVEMENT_VIEW_TITLE = "Просмотр достижений {name}",
        DESC = "Обзор ваших свершений",
        UNLOCKED = "Достижение открыто!",
        TITLE_MISSING = "Нет названия",
        DESC_MISSING = "Нет описания.",
        TITLE_HIDDEN = "Скрытое достижение",
        DESC_HIDDEN = "Это достижение ещё предстоит обнаружить.",
        FINISHED_TIME = "День %s",
        FINISHED_TIME_UNKNOWN = "День неизвестен",
        FINISHED_IRL_TIME_FMT = "%X %x",  -- https://www.lua.org/pil/22.1.html
        FINISHED_IRL_TIME_UNKNOWN = "Дата неизвестна",
        ACHIEVEMENT_BUTTON = "Посмотреть достижения",
        FILTER_BUTTON_ALL = "Показать все",
        SETTINGS_BUTTON = "Настройки",
        PROGRESS_FMT = "{num}/{max}",
        ANNOUNCE_TROPHY_FMT = "{who} достиг: ",

        -- For status announcement
        ANNOUNCE_TYPE =
        {
            TODO =
            {
                "{mouse_icon} Мне нужно достичь:  {trophy_name}",
                -- "{mouse_icon} Can someone help me accomplish: {trophy_name}.",
                -- "{mouse_icon} Let's accomplish: {trophy_name} together!",
            },
            DONE =
            {
                "{mouse_icon} Я достиг:  {trophy_name}",
            },
            WHEN_CYCLE =
            {
                "{mouse_icon} Я достиг:  {trophy_name} в {when_cycle}.",
            },
            WHEN_IRL =
            {
                "{mouse_icon} Я достиг:  {trophy_name} {when_irl}.",
            },
            LABEL =
            {
                "{mouse_icon} Мой прогресс по  {trophy_name}: {record} {record_label}.",
            },
            PREFAB_DONE =
            {
                "{mouse_icon} У меня уже есть \"{prefab}\" для достижения:  {trophy_name}.",
            },
            PREFAB =
            {
                "{mouse_icon} Мне нужно получить \"{prefab}\", чтобы достичь:  {trophy_name}",
            },
        },

        PANEL =
        {
            DELETE = "Удалить ваш прогресс",
        },
        PANEL_SETTING =
        {
            VOLUME = "Громкость: ",
            VOLUME_HOVER = "Установить громкость уведомлений",

            SHOW_TIME = "Показывать время",
            SHOW_TIME_HOVER = "Показывать время получения достижения",

            SHOW_COUNTER = "Показывать прогресс",
            SHOW_COUNTER_HOVER = "Показывать прогресс достижения",

            ANNOUNEC_TROPHY = "Объявлять о достижении",
            ANNOUNEC_TROPHY_HOVER = "Получать объявления о достижениях",

            DELETE = "Сбросить прогресс",
            DELETE_HOVER = "Сбросить прогресс достижений",
            DELETE_TITLE = "Сбросить?",
            DELETE_DESC = "Вы уверены, что хотите сбросить данные достижений?\n(Это действие нельзя отменить.)",

            LANG = "Выбрать язык",
            HOTKEY = "Назначить горячую клавишу",
            HOTKEY_NONE = "Убрать",
        },
        CLUSTER_PANEL =
        {
            DELETE = "Удалить",
            DELETE_TITLE = "Удалить?",
            DELETE_DESC = "Вы уверены, что хотите удалить эти данные?\n(Сервер также будет уведомлён о необходимости сбросить ваши данные\nпри следующем входе на сервер.)",
            EMPTY = "У вас пока нет достижений.",
        },
        SERVER_LIST =
        {
            SERVERNAME_MISSING = "Неизвестный сервер",
            DESC_FMT = "Последнее обновление: %X %x",  -- https://www.lua.org/pil/22.1.html
        },
        CATEGORY =
        {
            MASTERY = "Мастерство",
            COMBAT = "Бой",
            HUNT = "Охота",
            BOSS = "Гиганты",
            TIME = "Время",
            EXPLORATION = "Исследование",
            FARMING = "Фермерство",
            SOCIAL = "Общение",
            CHARACTER = "Выживший",
            ACTIVITY = "Активность",
            MOD = "Прочее",
        },
        SORT =
        {
            DEFAULT = "Сортировка: по умолчанию",
            ALPHABETICALLY = "Сортировка: по алфавиту",
            UNLOCKED_LOCKED = "Сортировка: открытые/скрытые",
            LOCKED_UNLOCKED = "Сортировка: скрытые/открытые",
            COMPLETED_TIME = "Сортировка: по дате получения",
        },
    },
    MASTERY =
    {
        GENERIC_LABEL = "Достигнуто",

        ALLTROPHY_TITLE = "Бросающий вызов судьбе",
        ALLTROPHY_DESC = "Получите все достижения. Поздравляем!",

        ALLCOMBAT_TITLE = "Непобеждённый воин",
        ALLCOMBAT_DESC = "Получите все достижения из категории «Бой».",

        ALLHUNT_TITLE = "Профессиональный охотник",
        ALLHUNT_DESC = "Получите все достижения из категории «Охота».",

        ALLBOSS_TITLE = "Убийца миров",
        ALLBOSS_DESC = "Получите все достижения из категории «Гиганты».",

        ALLTIME_TITLE = "Время — тюрьма",
        ALLTIME_DESC = "Получите все достижения из категории «Время».",

        ALLEXPLORATION_TITLE = "Истинный исследователь",
        ALLEXPLORATION_DESC = "Получите все достижения из категории «Исследование».",

        ALLFARMING_TITLE = "Присядь и расслабься",
        ALLFARMING_DESC = "Получите все достижения из категории «Фермерство».",

        ALLSOCIAL_TITLE = "Звезда общества",
        ALLSOCIAL_DESC = "Получите все достижения из категории «Общение».",

        ALLCHARACTER_TITLE = "Мастер на все руки",
        ALLCHARACTER_DESC = "Получите все достижения из категории «Выживший».",

        ALLACTIVITY_TITLE = "Мастер занятий",
        ALLACTIVITY_DESC = "Получите все достижения из категории «Активность».",
    },
    COMBAT =
    {
        GENERIC_LABEL = "Побеждено",

        HOUND_TITLE = "Повелитель гончих",
        HOUND_DESC = "Победите в общей сложности 100 гончих.",

        WORM_TITLE = "Уничтожитель червей",
        WORM_DESC = "Победите в общей сложности 50 глубинных червей.",

        PIGMAN_TITLE = "Скотобойня",
        PIGMAN_DESC = "Победите в общей сложности 40 свинов.",

        BUNNYMAN_TITLE = "Прыг-скок!",
        BUNNYMAN_DESC = "Победите в общей сложности 40 кроликов.",

        KRAMPUS_TITLE = "Ты поступил плохо!",
        KRAMPUS_DESC = "Победите в общей сложности 10 крампусов.",

        ROCKY_TITLE = "Это не камень!",
        ROCKY_DESC = "Победите в общей сложности 5 каменных лобстеров.",

        GHOST_TITLE = "Фазмофобия",
        GHOST_DESC = "Победите призрака в ночь полнолуния.",

        SHARK_TITLE = "Людоед",
        SHARK_DESC = "Победите каменную челюсть посреди океана.",

        WALRUSDART_TITLE = "Зуб за зуб",
        WALRUSDART_DESC = "Победите Моржа с помощью духовой трубки.",

        BRIGHTSHADESTAFF_TITLE = "Падающие звёзды",
        BRIGHTSHADESTAFF_DESC = "Победите в общей сложности 20 существ с помощью посоха из светлоцвета.",

        BRIGHTSHADEPIPE_TITLE = "Лунный Обстрел",
        BRIGHTSHADEPIPE_DESC = "Уничтожьте 20 существ, связанных с Тенью, с помощью Хаулицера.",

        SHADOWSCYTHE_TITLE = "Тёмная жатва",
        SHADOWSCYTHE_DESC = "Победите в общей сложности 20 существ с помощью теневого жнеца.",

        SHADOWBOOMERANG_TITLE = "Теневая Атака",
        SHADOWBOOMERANG_DESC = "Уничтожьте 20 существ, связанных с Луной, с помощью Глумеранга.",
    },
    HUNT =
    {
        GENERIC_LABEL = "Выслежено",

        GENERIC_TITLE = "Охотник",
        GENERIC_DESC = "Выследите в общей сложности 10 зверей.",

        GREATHUNTER_TITLE = "Гордый охотник",
        GREATHUNTER_DESC = "Выследите в общей сложности 20 зверей.",

        KOALEFANTSUMMER_TITLE = "Летняя охота",
        KOALEFANTSUMMER_DESC = "Выследите Коалослона.",

        KOALEFANTWINTER_TITLE = "На улице холодно",
        KOALEFANTWINTER_DESC = "Выследите зимнего Коалослона.",

        WARG_TITLE = "Большой пёсик",
        WARG_DESC = "Выследите варга.",

        GINGERBREADWARG_TITLE = "Горькая сладость",
        GINGERBREADWARG_DESC = "Выследите пряничного варга.",

        SPAT_TITLE = "Закалка стали",
        SPAT_DESC = "Выследите Слизовцу .",

        LIGHTNINGGOAT_TITLE = "Молниеносный блеф",
        LIGHTNINGGOAT_DESC = "Выследите Вольт-козу.",

        PHLEGM_TITLE = "Липкая ситуация",
        PHLEGM_DESC = "Освободитесь от слизи Слизовцы с чьей-либо помощью.",

        ALLHUNT_TITLE = "Охота началась!",
        ALLHUNT_DESC = "Выследите всех зверей.",
        ALLHUNT_LABEL = "Выслежено",
    },
    BOSS =
    {
        GENERIC_LABEL = "Побеждён",

        DEERCLOPS_TITLE = "Противостоять смерти",
        DEERCLOPS_DESC = "Победите Циклопа-оленя.",

        MOOSE_TITLE = "Улетел на юг",
        MOOSE_DESC = "Победите лося. Или гуся. А может, обоих?",

        DRAGONFLY_TITLE = "Бесполётная зона",
        DRAGONFLY_DESC = "Победите Драконью муху.",

        RAGEDRAGONFLY_TITLE = "Огненная сила",
        RAGEDRAGONFLY_DESC = "Победите разъярённую Драконью муху .",

        MALBATROSS_TITLE = "Охота на водоплавающих",
        MALBATROSS_DESC = "Победите Мальбатроса.",

        KLAUS_TITLE = "Весёлая погибель!",
        KLAUS_DESC = "Победите Клауса.",

        RAGEKLAUS_TITLE = "Задарен до смерти",
        RAGEKLAUS_DESC = "Победите разъярённого Клауса.",

        SHADOWCHESS_TITLE = "Шах и мат!",
        SHADOWCHESS_DESC = "Победите теневые фигуры.",

        MINOTAUR_TITLE = "Древняя история",
        MINOTAUR_DESC = "Победите Древнего Стража.",

        BEARGER_TITLE = "Берсеркер!",
        BEARGER_DESC = "Победите Медведя-барсука.",

        BEEQUEEN_TITLE = "Где мой мёд?",
        BEEQUEEN_DESC = "Победите Пчелиную матку.",

        ANTLION_TITLE = "Корм для муравьёв",
        ANTLION_DESC = "Победите Муравьиного льва.",

        TOADSTOOL_TITLE = "Лягушатник!",
        TOADSTOOL_DESC = "Победите Жабу-поганку.",

        MTOADSTOOL_TITLE = "Токсичность",
        MTOADSTOOL_DESC = "Победите Страдающую Жабу-поганку.",

        -- TOADSTOOLAXE_TITLE = "Почему мы всё ещё здесь? Просто чтобы страдать?",
        -- TOADSTOOLAXE_DESC = "Победите Жабу-поганку топорами.",

        STALKERCAVE_TITLE = "Это не ископаемое!",
        STALKERCAVE_DESC = "Победите воскрешённый скелет.",

        STALKERATRIUM_TITLE = "Теневой искупитель",
        STALKERATRIUM_DESC = "Победите Древнего Топливопряда.",

        CRABKING_TITLE = "Красти Краб",
        CRABKING_DESC = "Победите короля крабов.",

        SPIDERQUEEN_TITLE = "Свержение Королевы",
        SPIDERQUEEN_DESC = "Победите Королеву Пауков.",

        LEIF_TITLE = "Живой лес",
        LEIF_DESC = "Победите Энта.",

        EYEOFTERROR_TITLE = "Смотрю на тебя",
        EYEOFTERROR_DESC = "Победите Глаз Ужаса.",

        TWINSOFTERROR_TITLE = "Офтальмолог",
        TWINSOFTERROR_DESC = "Победите Близнецов Ужаса.",

        ALTERGUARDIAN_TITLE = "Небесный натиск",
        ALTERGUARDIAN_DESC = "Победите Небесного Чемпиона.",

        LORDFRUITFLY_TITLE = "Охотники за жуками",
        LORDFRUITFLY_DESC = "Победите Повелителя плодовых мух.",

        DAYWALKER_TITLE = "Разбитые цепи",
        DAYWALKER_DESC = "Победите кошмарного Свина-оборотня.",

        DAYWALKER2_TITLE = "Барахольщик",
        DAYWALKER2_DESC = "Победите Металлического Свина-оборотня.",

        DEERCLOPSYULE_TITLE = "Я в бешенстве!",
        DEERCLOPSYULE_DESC = "Победите Циклопа-оленя во время события «Зимний банкет».",

        SHARKBOI_TITLE = "Обморожение",
        SHARKBOI_DESC = "Победите Ледяную челюсть.",

        RABBITKING_TITLE = "Мясо запрещено",
        RABBITKING_DESC = "Победите разгневанного Кроля-Короля.",

        WORMBOSS_TITLE = "Смерть из глубин",
        WORMBOSS_DESC = "Победите Огромного Глубинного Червя.",

        WORMBOSSSHADOW_TITLE = "Depths of Darkness",
        WORMBOSSSHADOW_DESC = "Defeat the Blighted Great Depths Worm.",

        MEGABLIGHT_TITLE = "Падение Скверны",
        MEGABLIGHT_DESC = "Победите Мега-Скверну.",

        MOONWARG_TITLE = "Покоритель гончих",
        MOONWARG_DESC = "Победите Одержимого Варга.",

        MOONDEERCLOPS_TITLE = "Кристаллизация",
        MOONDEERCLOPS_DESC = "Победите Кристального Циклоп-оленя.",

        MOONBEARGER_TITLE = "Зачистка танка",
        MOONBEARGER_DESC = "Победите Бронированного Медведя-Барсука.",

        WAGBOSSROBOT_TITLE = "Сладкий запах науки",
        WAGBOSSROBOT_DESC = "Победите просветлённым В.О.И.Н.Б.О.Т.а",

        ALTERGUARDIAN2_TITLE = "Реванш!",
        ALTERGUARDIAN2_DESC = "Победите Небесный Ревенанта.",

        ALTERGUARDIANSCION_TITLE = "Небесная мерзость",
        ALTERGUARDIANSCION_DESC = "Победите Небесного Отпрыска.",

        VAULTGUARD_TITLE = "Величественная Оборона",
        VAULTGUARD_DESC = "Уничтожьте Древние Сторожевые Башни.",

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

        ALLBOSSES_TITLE = "Покоритель Константы",
        ALLBOSSES_DESC = "Победите всех Гигантов.",
    },
    TIME =
    {
        GENERIC_LABEL = "День",
        GENERIC_LABEL_PLURAL = "Дней",

        FIRSTNIGHT_TITLE = "Начало",
        FIRSTNIGHT_DESC = "Переживите первую ночь.",

        TWENTY_TITLE = "Ещё не умер",
        TWENTY_DESC = "Проживите 20 дней подряд.",

        THIRTYFIVE_TITLE = "Живучий",
        THIRTYFIVE_DESC = "Проживите 35 дней подряд.",

        FIFTYFIVE_TITLE = "Я выживу",
        FIFTYFIVE_DESC = "Проживите 55 дней подряд.",

        ONEHUNDRED_TITLE = "Я выживший",
        ONEHUNDRED_DESC = "Проживите 100 дней подряд.",

        FIVEHUNDRED_TITLE = "Энтузиаст",
        FIVEHUNDRED_DESC = "Проживите 500 дней подряд.",

        ONETHOUSAND_TITLE = "Легенда",
        ONETHOUSAND_DESC = "Проживите 1000 дней подряд.",

        SAILOR_TITLE = "Приятная Прогулка",
        SAILOR_DESC = "Проведите чудесный день на воде.",

        SAILOR2_TITLE = "Морской Волк",
        SAILOR2_DESC = "Проведите 3 дней на воде.",

        POWCAKE_TITLE = "* Музыка в лифте *",
        POWCAKE_DESC = "Дайте испортиться Порошковому пирогу, с помощью или без.",
        POWCAKE_LABEL = "Испорчен",
    },
    EXPLORATION =
    {
        CAVESBIOME_TITLE = "В пещеры!",
        CAVESBIOME_DESC = "Впервые спуститесь в пещеры.",

        RUINSBIOME_TITLE = "Расхититель руин",
        RUINSBIOME_DESC = "Впервые проникните в руины.",

        ARCHIVESBIOME_TITLE = "Запретное знание",
        ARCHIVESBIOME_DESC = "Впервые проникните в архивы.",

        DECIDUOUSBIOME_TITLE = "Берёзовый орешек",
        DECIDUOUSBIOME_DESC = "Впервые откройте Лиственный лес.",

        MOSAICBIOME_TITLE = "Камни и перекаты",
        MOSAICBIOME_DESC = "Впервые откройте Мозаичный биом.",

        SWAMPBIOME_TITLE = "Щупальца и комары!",
        SWAMPBIOME_DESC = "Впервые откройте Болото.",

        MUSHROOMBIOME_TITLE = "Грибное королевство",
        MUSHROOMBIOME_DESC = "Впервые откройте Грибной лес.",

        MOONMUSHBIOME_TITLE = "Грибы в лунном свете",
        MOONMUSHBIOME_DESC = "Впервые откройте Лунный Грот.",

        ALLMUSHBIOME_TITLE = "Грибной исследователь",
        ALLMUSHBIOME_DESC = "Откройте все три грибных леса.",
        ALLMUSHBIOME_LABEL = "Открыто",

        LUNARBIOME_TITLE = "Унеси меня на Луну",
        LUNARBIOME_DESC = "Впервые откройте Лунный остров.",

        HERMITBIOME_TITLE = "Одинокий краб",
        HERMITBIOME_DESC = "Впервые найдите дом отшельника.",

        OASISBIOME_TITLE = "Спасительная лужа",
        OASISBIOME_DESC = "Найдите таинственное озеро посреди пустыни.",

        MONKEYBIOME_TITLE = "Обезьяний рай",
        MONKEYBIOME_DESC = "Впервые достигните Лунной пристани.",

        WATERLOGBIOME_TITLE = "Дрейфующий лес",
        WATERLOGBIOME_DESC = "Найдите Затонувший лес посреди океана.",

        WHIRLPOOLBIOME_TITLE = "В Пучину Водоворота",
        WHIRLPOOLBIOME_DESC = "Найдите загадочный Гигантский Водоворот где-то в океане.",

        VENTBIOME_TITLE = "Вулканическое Приключение",
        VENTBIOME_DESC = "Впервые откройте Фумаролу.",

        ATRIUMBIOME_TITLE = "Что лежит за гранью?",
        ATRIUMBIOME_DESC = "Впервые проникните в атриум.",

        VAULTBIOME_TITLE = "Забытые Залы",
        VAULTBIOME_DESC = "Впервые проникните в Санктум.",

        RIFTBIOME_TITLE = "Захватчики из иных миров",
        RIFTBIOME_DESC = "Найдите таинственный разлом где-то в мире.",

        SHADOWRIFTBIOME_TITLE = "Ужасы из глубин",
        SHADOWRIFTBIOME_DESC = "Найдите таинственный разлом где-то в пещерах.",
    },
    FARMING =
    {
        SOWALL_TITLE = "Сеяльная машина",
        SOWALL_DESC = "Посейте все виды семян.",
        SOWALL_LABEL = "Посажено",

        FERTILIZERALL_TITLE = "Пахнет, это точно!",
        FERTILIZERALL_DESC = "Используйте все виды удобрений.",
        FERTILIZERALL_LABEL = "Использовано",

        GROWCROP_TITLE = "Смотритель растений",
        GROWCROP_DESC = "Вырастите урожай.",

        GROWGIANTCROP_TITLE = "Что посеешь, то и пожнёшь",
        GROWGIANTCROP_DESC = "Вырастите гигантский урожай.",

        KILLWEED_TITLE = "Злой сад",
        KILLWEED_DESC = "Станьте свидетелем силы сорняка.",

        TILLING_TITLE = "Это немного, но...",
        TILLING_DESC = "Вспахайте землю в общей сложности 200 раз.",
        TILLING_LABEL = "Раз",
        TILLING_LABEL_PLURAL = "Раз",

        TILLING2_TITLE = "Это честная работа",
        TILLING2_DESC = "Вспахайте землю в общей сложности 400 раз.",

        -- ROTCROP_TITLE = "Ненавижу растения",
        -- ROTCROP_DESC = "Разбейте 10 сгнивших гигантских культур.",
    },
    SOCIAL =
    {
        FIRSTDEATH_TITLE = "Добро пожаловать!",
        FIRSTDEATH_DESC = "Умрите впервые.",

        TENDEATH_TITLE = "Опять?!?!",
        TENDEATH_DESC = "Умрите в 10-й раз.",

        SIXPLAYERS_TITLE = "Играем вместе, умираем вместе!",
        SIXPLAYERS_DESC = "Играйте в мире с 6 одновременными игроками.",

        SAMECHARACTER_TITLE = "Третий — не лишний",
        SAMECHARACTER_DESC = "Соберите в мире хотя бы 3 одинаковых выживших.",

        SOAKPLAYER_TITLE = "Летние каникулы",
        SOAKPLAYER_DESC = "Намочите игрока в общей сложности 10 раз с помощью водяных шаров.",

        GIVEPLAYER_TITLE = "Одному идти опасно!",
        GIVEPLAYER_DESC = "Передайте ресурсы новому игроку, когда сами уже обустроились.",

        BOSSFRIEND_TITLE = "Командная работа — работа мечты",
        BOSSFRIEND_DESC = "Победите босса с помощью другого игрока.",

        REVIVEPLAYER_TITLE = "Щедрое сердце",
        REVIVEPLAYER_DESC = "Верните игрока с того света.",

        EQUIPALL_TITLE = "Подходящий наряд",
        EQUIPALL_DESC = "Экипируйте одновременно предмет в руку, нательную броню и головной убор.",

        KILLPLAYER_TITLE = "Какой ты злой!",
        KILLPLAYER_DESC = "Победите другого игрока.",

        SLEEPPLAYER_TITLE = "Усыпляющий",
        SLEEPPLAYER_DESC = "Усыпите игрока с помощью мандрагоры.",

        DOEMOTE_TITLE = "Вырази себя",
        DOEMOTE_DESC = "Покажите всем свои истинные чувства с помощью эмоции.",

        LITFLARE_TITLE = "Огни в небе",
        LITFLARE_DESC = "Покажите всем своё текущее местоположение с помощью сигнальной ракеты.",

        HOLDCOMPASS_TITLE = "Бесстрашные исследователи",
        HOLDCOMPASS_DESC = "Поделитесь с кем-нибудь своим местоположением с помощью компаса.",
    },
    CHARACTER =
    {
        WILSON1_TITLE = "Избранный",
        WILSON1_DESC = "Играя за Уилсона, станьте теневым придворным или лунным новатором.",
        WILSON2_TITLE = "Неприкосновенный запас еды",
        WILSON2_DESC = "Играя за Уилсона, спрячьте еду в бороде.",

        WILLOW1_TITLE = "Огнеопасная",
        WILLOW1_DESC = "Играя за Уиллоу, приготовьте в общей сложности 40 предметов с помощью её зажигалки.",
        WILLOW1_LABEL = "Приготовлено",
        WILLOW2_TITLE = "Всё в порядке",
        WILLOW2_DESC = "Играя за Уиллоу, горите в течение 1 минуты.",

        WOLFGANG1_TITLE = "Я могуч!",
        WOLFGANG1_DESC = "Играя за Вольфганга, достигните максимальной мощи, находясь в Могучем тренажёре.",
        WOLFGANG2_TITLE = "Пустой желудок",
        WOLFGANG2_DESC = "Играя за Вольфганга, победите в общей сложности 40 существ в хилом облике.",
        WOLFGANG2_LABEL = "Побеждено",

        WENDY1_TITLE = "Каспер встречает Венди",
        WENDY1_DESC = "Играя за Венди, помогите в общей сложности 10 сиянию скорби.",
        WENDY1_LABEL = "Помощь",
        WENDY2_TITLE = "Боевые сёстры",
        WENDY2_DESC = "Играя за Венди, победите в общей сложности 40 существ с помощью Абигейл.",
        WENDY2_LABEL = "Побеждено",

        WX781_TITLE = "ВКЛЮЧЁН И ГОТОВ К РАБОТЕ",
        WX781_DESC = "Играя за WX-78, просканируйте всех возможных существ с помощью биоскан-анализатора.",
        WX781_LABEL = "Просканировано",
        WX782_TITLE = "ОНО ЖИВОЕ!!!",
        WX782_DESC = "Играя за WX-78, почините сломанный механизм.",

        WICKERBOTTOM1_TITLE = "Книжный червь",
        WICKERBOTTOM1_DESC = "Играя за Викерботтом, прочтите книги в общей сложности 40 раз.",
        WICKERBOTTOM1_LABEL = "Прочитано",
        WICKERBOTTOM2_TITLE = "Знание — сила!",
        WICKERBOTTOM2_DESC = "Играя за Викерботтом, изготовьте все возможные книги.",
        WICKERBOTTOM2_LABEL = "Изготовлено",

        -- I'll miss this one so much...
        -- WICKERBOTTOM2_TITLE = "Пора спать",
        -- WICKERBOTTOM2_DESC = "Играя за Викерботтом, засните.",

        WOODIE1_TITLE = "Обожатель деревьев",
        WOODIE1_DESC = "Играя за Вуди, срубите в общей сложности 500 деревьев в облике бобра-оборотня.",
        WOODIE1_LABEL = "Срублено",
        WOODIE2_TITLE = "Раунд 1, бой!",
        WOODIE2_DESC = "Играя за Вуди, победите в общей сложности 40 существ в облике лося-оборотня.",
        WOODIE2_LABEL = "Побеждено",

        WAXWELL1_TITLE = "Извлекатель кошмаров",
        WAXWELL1_DESC = "Играя за Максвелла, соберите в общей сложности 10 единиц кошмарного топлива с существ с помощью теневой ловушки.",
        WAXWELL1_LABEL = "Собрано",
        WAXWELL2_TITLE = "Тюремный надзиратель",
        WAXWELL2_DESC = "Играя за Максвелла, заключите в тюрьму в общей сложности 40 существ с помощью теневой тюрьмы.",
        WAXWELL2_LABEL = "Заключено",

        WES1_TITLE = "Шарикизация!",
        WES1_DESC = "Играя за Уэса, умрите от воздушного шарика.",
        WES2_TITLE = "Трясусь в сапогах",
        WES2_DESC = "Играя за Уэса, умрите во время землетрясения.",

        WATHGRITHR1_TITLE = "Боец Вальгаллы",
        WATHGRITHR1_DESC = "Играя за Вигфрид, победите в общей сложности 20 Гигантов.",
        WATHGRITHR1_LABEL = "Побеждено",
        WATHGRITHR2_TITLE = "Боевой клич Брунгильды",
        WATHGRITHR2_DESC = "Играя за Вигфрид, используйте хотя бы 3 разные песни во время битвы.",

        WEBBER1_TITLE = "Смертельная семейка",
        WEBBER1_DESC = "Играя за Веббера, победите паучиху с помощью пауков.",
        WEBBER2_TITLE = "Пушистые друзья",
        WEBBER2_DESC = "Играя за Веббера, подружитесь со всеми видами пауков.",
        WEBBER2_LABEL = "Подружено",

        WINONA1_TITLE = "КЛЕЙКАЯ ЛЕНТА!",
        WINONA1_DESC = "Играя за Вайнону, используйте надёжную ленту для починки в общей сложности 40 предметов.",
        WINONA2_TITLE = "Я знаю твои движения!",
        WINONA2_DESC = "Играя за Вайнону, избегите 5 ударов Чарли.",

        WORTOX1_TITLE = "Увернись от этого!",
        WORTOX1_DESC = "Играя за Вортокса, избегите удара с помощью способности «Прыжок души».",
        WORTOX2_TITLE = "Медик!",
        WORTOX2_DESC = "Играя за Вортокса, исцелите в общей сложности 1000 единиц здоровья игрока.",

        WORMWOOD1_TITLE = "Успокаивающая аура",
        WORMWOOD1_DESC = "Играя за Вормвуда, ухаживайте в общей сложности за 100 растениями во время цветения.",
        WORMWOOD2_TITLE = "Весна пришла",
        WORMWOOD2_DESC = "Играя за Вормвуда, зацветите вне весеннего сезона.",

        WARLY1_TITLE = "Восхитительный вкус",
        WARLY1_DESC = "Играя за Варли, съешьте все блюда, доступные в меню.",
        WARLY1_LABEL = "Съедено",
        WARLY2_TITLE = "Час шеф-повара",
        WARLY2_DESC = "Играя за Варли, приготовьте все эксклюзивные блюда.",
        WARLY2_LABEL = "Приготовлено",

        WURT1_TITLE = "Давным-давно...",
        WURT1_DESC = "Играя за Вурт, прочтите все доступные книги сказок.",
        WURT1_LABEL = "Прочитано",
        WURT2_TITLE = "Король Мермтур?",
        WURT2_DESC = "Играя за Вурт, станьте свидетелем коронации мерма на царство.",

        WALTER1_TITLE = "Хэдшот!",
        WALTER1_DESC = "Играя за Уолтера, победите в общей сложности 40 существ с помощью верной рогатки.",
        WALTER2_TITLE = "Лучшие друзья навсегда",
        WALTER2_DESC = "Играя за Уолтера, перенесите что-нибудь с помощью Воби.",

        WANDA1_TITLE = "Искривлённый темп",
        WANDA1_DESC = "Играя за Ванду, избегите смертельного удара с помощью Часов Нестарения.",
        WANDA2_TITLE = "Хроноворот",
        WANDA2_DESC = "Играя за Ванду, победите в общей сложности 40 существ в пожилом возрасте с помощью Будильных часов.",

        WONKEY1_TITLE = "Бананы! Бананы!",
        WONKEY1_DESC = "Играя за Вонки, съешьте в общей сложности 40 бананов.",
        WONKEY2_TITLE = "Побег Джека",
        WONKEY2_DESC = "Играя за Вонки, бегайте в течение 1 минуты в пиратской бандане и с абордажной саблей.",
    },
    ACTIVITY =
    {
        HERMITQUEST_TITLE = "Верховный помощник-миньон!",
        HERMITQUEST_DESC = "Добейтесь максимальной дружбы с Ворчливым Отшельником.",

        COOKBOOK_TITLE = "Адская кухня",
        COOKBOOK_DESC = "Приготовьте все возможные блюда.",
        COOKBOOK_LABEL = "Приготовлено",

        FAILEDDISH_TITLE = "Неудачный день повара",
        FAILEDDISH_DESC = "Потерпите неудачу в общей сложности 10 раз при попытке что-то приготовить.",

        CATCHFISH_TITLE = "Пахнет рыбой",
        CATCHFISH_DESC = "Поймайте всю возможную рыбу.",
        CATCHFISH_LABEL = "Поймано",

        FASTFISH_TITLE = "Рыбий Форсаж",
        FASTFISH_DESC = "Поймайте океанскую рыбу быстрее чем за 30 секунд.",
        FASTFISH_LABEL = "Секунда",
        FASTFISH_LABEL_PLURAL = "Секунд",

        HEAVYFISH_TITLE = "Вне Категорий",
        HEAVYFISH_DESC = "Поместите на Весы-О-Матик океаническую рыбу весом более 200.00.",

        ALLWEAPON_TITLE = "Мастер войны",
        ALLWEAPON_DESC = "Экипируйте всё возможное оружие.",
        ALLWEAPON_LABEL = "Экипировано",

        PIGKINGMG_TITLE = "Победитель свинов",
        PIGKINGMG_DESC = "Выиграйте в мини-игре Короля свиней.",

        JIMBO_TITLE = "Высокие ставки",
        JIMBO_DESC = "Наберите хотя бы 600 очков в мини-игре Джимбо.",
        JIMBO_LABEL = "Очко",
        JIMBO_LABEL_PLURAL = "Очков",

        CRITTER_TITLE = "Верный компаньон",
        CRITTER_DESC = "Заведите себе пушистого и милого маленького питомца.",

        BEECROWN_TITLE = "Мой повелитель!",
        BEECROWN_DESC = "Наденьте корону пчеломатки и заставьте кого-нибудь поклониться вам.",

        BONEHELM_TITLE = "Безумие!",
        BONEHELM_DESC = "Наденьте костяной шлем.",

        EYEBRELLA_TITLE = "Глаз в небо!",
        EYEBRELLA_DESC = "Наденьте глазозонт.",

        RUINSHAT_TITLE = "Я королевская особа",
        RUINSHAT_DESC = "Наденьте тулецитовую броню и тулецитовую корону одновременно.",

        TURTLE_TITLE = "Черепаха в панцире!",
        TURTLE_DESC = "Наденьте Панцирь улипахи и Шлем-панцирь одновременно.",

        BEARGERVEST_TITLE = "Сезон зимней спячки",
        BEARGERVEST_DESC = "Наденьте Жилет медвежьей спячки зимой.",

        BRIGHTSHADE_TITLE = "Воин света",
        BRIGHTSHADE_DESC = "Наденьте шлем, броню и меч из светлоцвета одновременно.",

        VOIDCLOTH_TITLE = "Темный Последователь",
        VOIDCLOTH_DESC = "Наденьте капюшон, мантию пустоты и теневого жнеца одновременно.",

        FOODKILL_TITLE = "Вредная еда",
        FOODKILL_DESC = "Убейте себя, съев еду.",

        STARVATION_TITLE = "Не голодай",
        STARVATION_DESC = "Умрите от голода.",

        WINTERHEAT_TITLE = "Слишком жарко!",
        WINTERHEAT_DESC = "Умрите от жары зимой.",

        SUMMERFREEZE_TITLE = "Остынь!",
        SUMMERFREEZE_DESC = "Умрите от холода летом.",

        GRIMGALETTE_TITLE = "Гробовщик",
        GRIMGALETTE_DESC = "Умрите, съев зловещий пирог.",

        ORANGESTAFF_TITLE = "И... Пуф!",
        ORANGESTAFF_DESC = "Телепортируйтесь с помощью ленивого исследователя.",

        GREENAMULET_TITLE = "Скидка 50%!",
        GREENAMULET_DESC = "Создайте что-нибудь с амулетом строительства.",

        ALCHEMY_TITLE = "Мастер науки",
        ALCHEMY_DESC = "Постройте Алхимический двигатель.",

        PRESTIHATI_TITLE = "Фокус со шляпой",
        PRESTIHATI_DESC = "Постройте Шляпусник.",

        SMANIPULATOR_TITLE = "Мастер теней",
        SMANIPULATOR_DESC = "Постройте Теневой манипулятор.",

        LUNARFORGE_TITLE = "Небесная кузница",
        LUNARFORGE_DESC = "Постройте Светлокузню.",

        SHADOWFORGE_TITLE = "Темнейшая кузница",
        SHADOWFORGE_DESC = "Постройте Теневой постамент.",

        EYETURRET_TITLE = "Неприступная защита",
        EYETURRET_DESC = "Постройте Гончиус стрелятиус.",

        FURNACE_TITLE = "Тепло до самых костей",
        FURNACE_DESC = "Постройте Чешуйчатую печь.",

        MANNEQUIN_TITLE = "Элегантность и стиль",
        MANNEQUIN_DESC = "Постройте манекен, чтобы демонстрировать свои стильные наряды.",

        DUMMYTARGET_TITLE = "Они все манекены",
        DUMMYTARGET_DESC = "Постройте боксёрскую грушу любого вида и испытайте свою мощь!",

        PIGKING_TITLE = "Золотая лихорадка",
        PIGKING_DESC = "Заключите сделку с Королём свиней.",

        RABBITKINGTRADE_TITLE = "Страна чудес",
        RABBITKINGTRADE_DESC = "Заключите сделку с добрым Кролем-королем.",

        MASTERTRADER_TITLE = "Звёзды ломбарда",
        MASTERTRADER_DESC = "Заключите сделку 10 раз со Странствующим торговцем.",
        MASTERTRADER_LABEL = "Сделок",

        PLANTFLOWER_TITLE = "Какой чудесный день",
        PLANTFLOWER_DESC = "Вырастите красивый цветок. Оу.",

        PIGFOLLOWER_TITLE = "Свинарник",
        PIGFOLLOWER_DESC = "Заведите 6  последователей-свинов одновременно. Вот это вечеринка!",

        BUNNYFOLLOWER_TITLE = "Пушистые последователи",
        BUNNYFOLLOWER_DESC = "Заведите 6 последователей-кроликов одновременно. Хаос!",

        LOBSTERFOLLOWER_TITLE = "Суровая публика",
        LOBSTERFOLLOWER_DESC = "Заведите 4 последователей-каменных лобстеров одновременно. Клёво!",

        SMALLBIRD_TITLE = "Я тебе не мамочка",
        SMALLBIRD_DESC = "Станьте свидетелем чуда материнства высоких птиц.",

        ARCHIVESPOWER_TITLE = "Древние Тайны",
        ARCHIVESPOWER_DESC = "Включите питание архива.",

        SOOTHTREE_TITLE = "Древесный шепот",
        SOOTHTREE_DESC = "Успокойте разъярённого Энта.",

        BIGTENTACLE_TITLE = "Щупальцевый экспресс",
        BIGTENTACLE_DESC = "Путешествуйте совершенно не стильно.",

        WORMHOLE_TITLE = "Пролезай в червоточину!",
        WORMHOLE_DESC = "Прыгните в отвратительную дыру.",

        DBEEFALO_TITLE = "Зверь с бездонным желудком",
        DBEEFALO_DESC = "Приручите дикого бифало.",

        PANDORASCHEST_TITLE = "Большая награда!",
        PANDORASCHEST_DESC = "Откройте один из сундуков, найденных в лабиринте руин.",

        POTATOCUP_TITLE = "Есть те, кто зовёт его...",
        POTATOCUP_DESC = "Получите легендарный Картофельный кубок.",

        ONEHP_TITLE = "Даже не близко, детка!",
        ONEHP_DESC = "Переживите атаку с 1 единицей здоровья.",

        BEEBOX_TITLE = "Занятая пчела",
        BEEBOX_DESC = "Соберите сладкий-пресладкий мёд из переполненного улья.",

        OPALSTAFF_TITLE = "Развращён луной",
        OPALSTAFF_DESC = "Станьте свидетелем того, как сила Луны нисходит в посох.",

        CHESTER_TITLE = "Трансмутаген",
        CHESTER_DESC = "Трансформируйте Честера в ночь полнолуния.",

        HUTCH_TITLE = "Музыкальный автомат",
        HUTCH_DESC = "Трансформируйте Хатча в ходячую музыкальную шкатулку.",

        SLURPER_TITLE = "Путь Наверх Вприхлёб",
        SLURPER_DESC = "Вынесите Проглота из пещер на поверхность.",

        SEWITEM_TITLE = "Быстро и с напёрстком",
        SEWITEM_DESC = "Продемонстрируйте свои потрясающие навыки шитья.",

        GLOMMER_TITLE = "Бззорт!",
        GLOMMER_DESC = "Найдите цветок Гломмера в ночь полнолуния.",

        KRAMPUS_TITLE = "Ты был непослушным",
        KRAMPUS_DESC = "Призовите Крампуса в первый раз.",

        LUNARPOTION_TITLE = "Лунный эксперимент",
        LUNARPOTION_DESC = "Трансформируйте что-нибудь с помощью настоянной лунной эссенции.",

        PURPLESTAFF_TITLE = "Путешествие сквозь пространство",
        PURPLESTAFF_DESC = "Телепортируйтесь с помощью Посох телелокации.",

        ROSEFLOWER_TITLE = "Колючее",
        ROSEFLOWER_DESC = "Уколите палец, собирая цветок.",

        WEREPIG_TITLE = "Оборотень",
        WEREPIG_DESC = "Станьте свидетелем того, как свин раскрывает свою тайную личность.",

        TUMBLEWEED_TITLE = "Ровно в полдень",
        TUMBLEWEED_DESC = "Соберите в общей сложности 20 перекати-поле.",

        LIGHTNING_TITLE = "Гнев Тора",
        LIGHTNING_DESC = "Получите удар молнии.",

        SHAVEBEEFALO_TITLE = "Парикмахер",
        SHAVEBEEFALO_DESC = "Продемонстрируйте свои потрясающие навыки бритья на бедном животном.",

        KRAMPUSSACK_TITLE = "Мой счастливый день!",
        KRAMPUSSACK_DESC = "Получите мешок Крампуса. Повезло!",

        ALLRELIC_TITLE = "Коллекционер реликвий",
        ALLRELIC_DESC = "Получите все возможные чертежи реликвий руин.",
        ALLRELIC_LABEL = "Изучено",

        LIVINGLOG_TITLE = "Эхом отдающиеся крики",
        LIVINGLOG_DESC = "Раскройте секрет живого бревна.",

        BUSHHAT_TITLE = "Прятки в кустах",
        BUSHHAT_DESC = "Используйте кустовую шляпу, чтобы замаскироваться под дикую природу.",

        FIRESTAFFPIT_TITLE = "Трюк с огнём",
        FIRESTAFFPIT_DESC = "Зажгите кострище с помощью огненного посоха.",

        INKED_TITLE = "Сквидвард!",
        INKED_DESC = "Испачкайте лицо чернилами кальмара.",

        PERDFAN_TITLE = "Праздничный ураган",
        PERDFAN_DESC = "Позвольте удачливому вееру сдуть ваш разум.",

        MEGAFLARE_TITLE = "Продолжайте в том же духе!",
        MEGAFLARE_DESC = "Бросьте вызов врагам с помощью Вражеской сигнальной ракеты.",

        WARDROBE_TITLE = "Неделя моды",
        WARDROBE_DESC = "Используйте гардероб, чтобы сменить одежду под новое настроение.",

        SHELLBLOCK_TITLE = "Оборонительный удар",
        SHELLBLOCK_DESC = "Используйте панцирь улипахи, чтобы заблокировать атаку.",

        FORESTSTALKER_TITLE = "Лесной страж",
        FORESTSTALKER_DESC = "Верните к жизни Оживлённый скелет за пределами пещер.",

        ANTLIONHAT_TITLE = "Терраформер",
        ANTLIONHAT_DESC = "Терраформируйте в общей сложности 100 раз с помощью Дёрносборочного шлема.",
        ANTLIONHAT_LABEL = "Терраформировано",

        SHADOWAXE_TITLE = "Серия Убийств",
        SHADOWAXE_DESC = "Повысьте Теневую Кувалду до максимального уровня.",

        MEETWANDERINGTRADER_TITLE = "Знакомое лицо",
        MEETWANDERINGTRADER_DESC = "Встретьте Странствующего торговца, бродящего по миру.",

        MEETWAGSTAFF_TITLE = "Загадочный основатель",
        MEETWAGSTAFF_DESC = "Встретьте Роберта Вагстаффа в первый раз.",

        MEETCHARLIE_TITLE = "Королева теней",
        MEETCHARLIE_DESC = "Встретьте Чарли в первый раз.",
    },
}
}