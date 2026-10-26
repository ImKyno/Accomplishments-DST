return { -- Translation Credit: Kilowide
ACCOMPLISHMENTS =
{
    UI =
    {
        TITLE = "Logros",
        PLAYER_VIEW_TITLE = "Logros de {name}",
        ACHIEVEMENT_VIEW_TITLE = "Ver los logros de {name}",
        DESC = "Un resumen de tus logros", --A review of your achievements
        UNLOCKED = "¡Logro desbloqueado!",
        TITLE_MISSING = "Falta el título.",
        DESC_MISSING = "Falta la descripción.",
        TITLE_HIDDEN = "Logro oculto",
        DESC_HIDDEN = "Este logro aún no ha sido descubierto.",
        FINISHED_TIME = "Día %s",
        FINISHED_TIME_UNKNOWN = "Día desconocido",
        FINISHED_IRL_TIME_FMT = "%X %x",  -- https://www.lua.org/pil/22.1.html
        FINISHED_IRL_TIME_UNKNOWN = "Fecha desconocida",
        ACHIEVEMENT_BUTTON = "Ver logros",
        FILTER_BUTTON_ALL = "Todos",
        SETTINGS_BUTTON = "Configuraciones",
        PROGRESS_FMT = "{num} de {max}",
        ANNOUNCE_TROPHY_FMT = "{who} ha desbloqueado el logro: ",

        ANNOUNCE_TYPE =
        {
            TODO =
            {
                "{mouse_icon} Necesito desbloquear el logro:  {trophy_name}",
                -- "{mouse_icon} Can someone help me accomplish: {trophy_name}.",
                -- "{mouse_icon} Let's accomplish: {trophy_name} together!",
            },
            DONE =
            {
                "{mouse_icon} Tengo desbloqueado el logro:  {trophy_name}",
            },
            WHEN_CYCLE =
            {
                "{mouse_icon} Tengo desbloqueado el logro:  {trophy_name} en {when_cycle}.",
            },
            WHEN_IRL =
            {
                "{mouse_icon} Tengo desbloqueado el logro:  {trophy_name} en {when_irl}.",
            },
            LABEL =
            {
                "{mouse_icon} Mi progreso del logro  {trophy_name}: {record} {record_label}.",
            },
            PREFAB_DONE =
            {
                "{mouse_icon} Ya tengo \"{prefab}\" para el logro:  {trophy_name}.",
            },
            PREFAB =
            {
                "{mouse_icon} Necesito tener \"{prefab}\" para poder el logro:  {trophy_name}",
            },
        },

        PANEL =
        {
            DELETE = "Borrar tu progreso",
        },
        PANEL_SETTING =
        {
            VOLUME = "Volumen: ",
            VOLUME_HOVER = "Volumen de la notificación",

            SHOW_TIME = "Marcas de Tiempo",
            SHOW_TIME_HOVER = "Muestra el momento del\ndesbloqueo del logro",

            SHOW_COUNTER = "Mostrar Progreso",
            SHOW_COUNTER_HOVER = "Muestra el progreso de\nlos logros",

            ANNOUNEC_TROPHY = "Anunciar Logro",
            ANNOUNEC_TROPHY_HOVER = "Recibe una alerta\nal desbloquear\nun logro",

            DELETE = "Borrar Progreso",
            DELETE_HOVER = "Borra el progreso\nde los logros",
            DELETE_TITLE = "¿Borrar?",
            DELETE_DESC = "¿Estás seguro de que deseas borrar los datos de tus logros?\n(Esta acción no se puede deshacer).",

            LANG = "Idioma",
            HOTKEY = "Tecla de acceso rápido",
            HOTKEY_NONE = "Desvincular",
        },
        CLUSTER_PANEL =
        {
            DELETE = "Eliminar",
            DELETE_TITLE = "¿Borrar?",
            DELETE_DESC = "¿Estás seguro de que deseas eliminar estos datos?\n(Esto también notificará al servidor para que restablezca sus datos\nla próxima vez que se una al servidor).",
            EMPTY = "Aún no tienes ningún logro.",
        },
        SERVER_LIST =
        {
            SERVERNAME_MISSING = "Servidor desconocido",
            DESC_FMT = "Última actualización: %X %x",  -- https://www.lua.org/pil/22.1.html
        },
        CATEGORY =
        {
            MASTERY = "Maestría",
            COMBAT = "Combate",
            HUNT = "Caza",
            BOSS = "Gigantes",
            TIME = "Tiempo",
            EXPLORATION = "Exploración",
            FARMING = "Agricultura",
            SOCIAL = "Socialización",
            CHARACTER = "Sobreviviente",
            ACTIVITY = "Actividades",
            MOD = "Otros",
        },
        SORT =
        {
            DEFAULT = "Orden: Predeterminado",
            ALPHABETICALLY = "Orden: Alfabéticamente",
            UNLOCKED_LOCKED = "Orden: Desbloqueado/Bloqueado",
            LOCKED_UNLOCKED = "Orden: Bloqueado/Desbloqueado",
            COMPLETED_TIME = "Orden: Último logro",
        },
    },
    MASTERY =
    {
        GENERIC_LABEL = "Logros", --Accomplished

        ALLTROPHY_TITLE = "Desafiando las posibilidades",
        ALLTROPHY_DESC = "Consigue todos los Logros. ¡Felicidades!",

        ALLCOMBAT_TITLE = "Guerrero invicto",
        ALLCOMBAT_DESC = "Consigue todos los Logros de la categoría Combate.",

        ALLHUNT_TITLE = "Cazador profesional",
        ALLHUNT_DESC = "Consigue todos los Logros de la categoría Caza.",

        ALLBOSS_TITLE = "Destructor de mundos",
        ALLBOSS_DESC = "Consigue todos los Logros de la categoría Gigantes.",

        ALLTIME_TITLE = "El tiempo es una prisión",
        ALLTIME_DESC = "Consigue todos los Logros de la categoría Tiempo.",

        ALLEXPLORATION_TITLE = "Verdadero explorador",
        ALLEXPLORATION_DESC = "Consigue todos los Logros de la categoría Exploración.",

        ALLFARMING_TITLE = "Siéntate y relájate",
        ALLFARMING_DESC = "Consigue todos los Logros de la categoría Agricultura.",

        ALLSOCIAL_TITLE = "Toda una celebridad",
        ALLSOCIAL_DESC = "Consigue todos los Logros de la categoría Socialización.",

        ALLCHARACTER_TITLE = "Experto en todo, maestro de nada",
        ALLCHARACTER_DESC = "Consigue todos los Logros de la categoría Superviviente.",

        ALLACTIVITY_TITLE = "Maestro de ceremonias",
        ALLACTIVITY_DESC = "Consigue todos los Logros de la categoría Actividades.",
    },
    COMBAT =
    {
        GENERIC_LABEL = "Derrotados",

        HOUND_TITLE = "Encantador de perros",
        HOUND_DESC = "Derrota a un total de 100 Sabuesos.",

        WORM_TITLE = "Worms Armageddon",
        WORM_DESC = "Derrota a un total de 50 Gusanos de las profundidades.",

        PIGMAN_TITLE = "Matadero",
        PIGMAN_DESC = "Derrota a un total de 40 Hombres Cerdo.",

        BUNNYMAN_TITLE = "¡Brincar! ¡Brincar! ¡Brincar!",
        BUNNYMAN_DESC = "Derrota a un total de 40 Hombres Conejo.",

        KRAMPUS_TITLE = "Travieso y agradable",
        KRAMPUS_DESC = "Derrota a un total de 10 Krampus.",

        ROCKY_TITLE = "¡No es una roca!",
        ROCKY_DESC = "Derrota a un total de 5 Langostas de roca.",

        GHOST_TITLE = "Fasmofobia",
        GHOST_DESC = "Derrota a un Fantasma durante una noche de Luna llena.",

        SHARK_TITLE = "Come-hombres",
        SHARK_DESC = "Derrota a un Mandíbula de roca en medio del océano.",

        WALRUSDART_TITLE = "De vuelta a ti, amigo",
        WALRUSDART_DESC = "Derrota a Mac Tusk con un Dardo.",

        BRIGHTSHADESTAFF_TITLE = "Estrellas fugaces",
        BRIGHTSHADESTAFF_DESC = "Derrota a un total de 20 Criaturas con el Bastón de Sombra Brillante.",

        BRIGHTSHADEPIPE_TITLE = "Bombardeo Lunar",
        BRIGHTSHADEPIPE_DESC = "Derrota a un total de 20 criaturas alineadas con las Sombras usando el Aullador.",

        SHADOWSCYTHE_TITLE = "Cosecha oscura",
        SHADOWSCYTHE_DESC = "Derrota a un total de 20 Criaturas con el Segador de Sombras.",

        SHADOWBOOMERANG_TITLE = "Asalto Sombrío",
        SHADOWBOOMERANG_DESC = "Derrota a un total de 20 criaturas alineadas con la Luna usando el Gloomerang.",
    },
    HUNT =
    {
        GENERIC_LABEL = "Cazadas",

        GENERIC_TITLE = "Cazador",
        GENERIC_DESC = "Caza un total de 10 Bestias.",

        GREATHUNTER_TITLE = "Acechador",
        GREATHUNTER_DESC = "Caza un total de 20 Bestias.",

        KOALEFANTSUMMER_TITLE = "Caza de verano",
        KOALEFANTSUMMER_DESC = "Caza un Koalefante.",

        KOALEFANTWINTER_TITLE = "Está frío afuera",
        KOALEFANTWINTER_DESC = "Caza un Koalefante de invierno.",

        WARG_TITLE = "Perrito grande",
        WARG_DESC = "Caza un Huargo.",

        GINGERBREADWARG_TITLE = "Agridulce",
        GINGERBREADWARG_DESC = "Caza un Huargo de pan de jengibre.",

        SPAT_TITLE = "Acero templado",
        SPAT_DESC = "Caza una Mocoveja.",

        LIGHTNINGGOAT_TITLE = "Farol del relámpago",
        LIGHTNINGGOAT_DESC = "Caza una Cabra Eléctrica.",

        PHLEGM_TITLE = "Situación complicada",
        PHLEGM_DESC = "Libérate del moco de la Mocoveja con la ayuda de alguien.",

        ALLHUNT_TITLE = "¡La caza ha comenzado!",
        ALLHUNT_DESC = "Caza a todas las Bestias.",
        ALLHUNT_LABEL = "Cazadas",
    },
    BOSS =
    {
        GENERIC_LABEL = "Derrotados",

        DEERCLOPS_TITLE = "Percepción de la muerte",
        DEERCLOPS_DESC = "Derrota a un Ciervo Cíclope.",

        MOOSE_TITLE = "Al Sur",
        MOOSE_DESC = "Derrota a un Alce. O un Ganso. ¿O ambos?",

        DRAGONFLY_TITLE = "Se prohibe volar",
        DRAGONFLY_DESC = "Derrota a una Mosca Dragón.",

        RAGEDRAGONFLY_TITLE = "¡Alto al fuego!",
        RAGEDRAGONFLY_DESC = "Derrota a una Mosca Dragón mientras está enfurecida.",

        MALBATROSS_TITLE = "Caza de aves acuáticas",
        MALBATROSS_DESC = "Derrota a un Malbatross.",

        KLAUS_TITLE = "¡Feliz perdición!",
        KLAUS_DESC = "Derrota a un Klaus.",

        RAGEKLAUS_TITLE = "Dotado para la muerte",
        RAGEKLAUS_DESC = "Derrota a un Klaus enfurecido.",

        SHADOWCHESS_TITLE = "¡Jaque mate!",
        SHADOWCHESS_DESC = "Derrota a las Piezas de las Sombras.",

        MINOTAUR_TITLE = "Historia Ancestral",
        MINOTAUR_DESC = "Derrota al Guardián Ancestral.",

        BEARGER_TITLE = "BEARserker!",
        BEARGER_DESC = "Derrota a un Osotejón.",

        BEEQUEEN_TITLE = "¿Dónde está mi miel?",
        BEEQUEEN_DESC = "Derrota a una Abeja Reina.",

        ANTLION_TITLE = "Comida para lombrices",
        ANTLION_DESC = "Derrota a la Hormiga León.",

        TOADSTOOL_TITLE = "¡Renacuajo!",
        TOADSTOOL_DESC = "Derrota a un Sapo Venenoso.",

        MTOADSTOOL_TITLE = "Toxicidad",
        MTOADSTOOL_DESC = "Derrota a un Sapo Venenoso Miserable.",

        STALKERCAVE_TITLE = "¡No es un fósil!",
        STALKERCAVE_DESC = "Derrota al Esqueleto Reanimado.",

        STALKERATRIUM_TITLE = "Redentor de las sombras",
        STALKERATRIUM_DESC = "Derrota al Tejedor de Combustible Ancestral.",

        CRABKING_TITLE = "Crustáceo cascarudo",
        CRABKING_DESC = "Derrota al Rey Cangrejo.",

        SPIDERQUEEN_TITLE = "Regicida insecticida",
        SPIDERQUEEN_DESC = "Derrota a una Araña Reina.",

        LEIF_TITLE = "Bosque viviente",
        LEIF_DESC = "Derrota a un Árbol Guardián.",

        EYEOFTERROR_TITLE = "Ojo en ti",
        EYEOFTERROR_DESC = "Derrota al Ojo del Terror.",

        TWINSOFTERROR_TITLE = "Oftalmólogo",
        TWINSOFTERROR_DESC = "Derrota a los Gemelos del Terror.",

        ALTERGUARDIAN_TITLE = "Embestida celestial",
        ALTERGUARDIAN_DESC = "Derrota al Campeón Celestial.",

        LORDFRUITFLY_TITLE = "Cazadores de insectos",
        LORDFRUITFLY_DESC = "Derrota al Señor de las Moscas de la Fruta.",

        DAYWALKER_TITLE = "Cadenas rotas",
        DAYWALKER_DESC = "Derrota al Hombre-Cerdo de Pesadilla.",

        DAYWALKER2_TITLE = "Acumulador de basura",
        DAYWALKER2_DESC = "Derrota al hombre-cerdo Desaliñado.",

        DEERCLOPSYULE_TITLE = "Veo rojo",
        DEERCLOPSYULE_DESC = "Derrota a un Ciervo Cíclope durante el evento de la Fiesta de Invierno.",

        SHARKBOI_TITLE = "Congelación",
        SHARKBOI_DESC = "Derrota al Mandíbula Helada.",

        RABBITKING_TITLE = "No Se Permite Carne",
        RABBITKING_DESC = "Derrota al Rey Conejo Irritable.",

        WORMBOSS_TITLE = "Muerte Desde Abajo",
        WORMBOSS_DESC = "Derrota al Gran Gusano de las Profundidades.",

        WORMBOSSSHADOW_TITLE = "Depths of Darkness",
        WORMBOSSSHADOW_DESC = "Defeat the Blighted Great Depths Worm.",

        MEGABLIGHT_TITLE = "Caída de la Plaga",
        MEGABLIGHT_DESC = "Derrota a la Mega Plaga.",

        MOONWARG_TITLE = "Vencedor De Sabuesos",
        MOONWARG_DESC = "Derrota al Varg Poseído.",

        MOONDEERCLOPS_TITLE = "Cristalizado",
        MOONDEERCLOPS_DESC = "Derrota al Ciervo Cíclope Cristalizado.",

        MOONBEARGER_TITLE = "Barrido De Tanques",
        MOONBEARGER_DESC = "Derrota al Osotejón Blindado.",

        WAGBOSSROBOT_TITLE = "El Dulce Olor De La Ciencia",
        WAGBOSSROBOT_DESC = "Derrota al W.A.R.B.O.T. Iluminado",

        ALTERGUARDIAN2_TITLE = "Revancha!",
        ALTERGUARDIAN2_DESC = "Derrota al Revenant Celestial.",

        ALTERGUARDIANSCION_TITLE = "Abominación Celestial",
        ALTERGUARDIANSCION_DESC = "Derrota al Vástago Celestial.",

        VAULTGUARD_TITLE = "Defensa Imponente",
        VAULTGUARD_DESC = "Derrota las Torres de Guardia Ancestrales.",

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

        ALLBOSSES_TITLE = "Conquistador del Constante",
        ALLBOSSES_DESC = "Derrota a todos los Gigantes.",
    },
    TIME =
    {
        GENERIC_LABEL = "Días",
        GENERIC_LABEL_PLURAL = "Días",

        FIRSTNIGHT_TITLE = "El principio",
        FIRSTNIGHT_DESC = "Sobrevive a tu primera noche.",

        TWENTY_TITLE = "No he muerto aún",
        TWENTY_DESC = "Sobrevive 20 días consecutivos.",

        THIRTYFIVE_TITLE = "Sobreviviendo",
        THIRTYFIVE_DESC = "Sobrevive 35 días consecutivos.",

        FIFTYFIVE_TITLE = "Sobreviviré",
        FIFTYFIVE_DESC = "Sobrevive 55 días consecutivos.",

        ONEHUNDRED_TITLE = "Soy un sobreviviente",
        ONEHUNDRED_DESC = "Sobrevive 100 días consecutivos.",

        FIVEHUNDRED_TITLE = "Entusiasta",
        FIVEHUNDRED_DESC = "Sobrevive 500 días consecutivos.",

        ONETHOUSAND_TITLE = "Leyenda",
        ONETHOUSAND_DESC = "Sobrevive 1000 días consecutivos.",

        SAILOR_TITLE = "Crucero Placentero",
        SAILOR_DESC = "Pasa un día agradable sobre el agua.",

        SAILOR2_TITLE = "Marinero Salado",
        SAILOR2_DESC = "Pasa 3 días sobre el agua.",

        POWCAKE_TITLE = "* Música de ascensor *",
        POWCAKE_DESC = "Estropea un bizcocho en polvo, con o sin ayuda.",
        POWCAKE_LABEL = "Estropeado",
    },
    EXPLORATION =
    {
        CAVESBIOME_TITLE = "¡A las minas!",
        CAVESBIOME_DESC = "Ve a las Cuevas por primera vez.",

        RUINSBIOME_TITLE = "Asaltante de Las Ruinas",
        RUINSBIOME_DESC = "Invade Las Ruinas por primera vez.",

        ARCHIVESBIOME_TITLE = "Conocimiento prohibido",
        ARCHIVESBIOME_DESC = "Invade Los Archivos por primera vez.",

        DECIDUOUSBIOME_TITLE = "Abedules",
        DECIDUOUSBIOME_DESC = "Descubre el Bosque Caducifolio por primera vez.",

        MOSAICBIOME_TITLE = "Rocks n' Rolls",
        MOSAICBIOME_DESC = "Descubre el Bioma Mosaico por primera vez.",

        SWAMPBIOME_TITLE = "¡Tentáculos y mosquitos!",
        SWAMPBIOME_DESC = "Descubre el Pantano por primera vez.",

        MUSHROOMBIOME_TITLE = "Reino Champiñón",
        MUSHROOMBIOME_DESC = "Descubre un Bosque de Hongos por primera vez.",

        MOONMUSHBIOME_TITLE = "Hongos a la luz de la luna",
        MOONMUSHBIOME_DESC = "Descubre la Gruta Lunar por primera vez.",

        ALLMUSHBIOME_TITLE = "Explorador micológico",
        ALLMUSHBIOME_DESC = "Descubre los tres Bosques de Hongos.",
        ALLMUSHBIOME_LABEL = "Descubiertos",

        LUNARBIOME_TITLE = "Llévame a la luna",
        LUNARBIOME_DESC = "Descubre la Isla Lunar por primera vez.",

        HERMITBIOME_TITLE = "Un cangrejo solitario",
        HERMITBIOME_DESC = "Descubre la Casa del Ermitaño por primera vez.",

        OASISBIOME_TITLE = "Oasis maravilloso",
        OASISBIOME_DESC = "Encuentra un Lago Misterioso en medio del Desierto.",

        MONKEYBIOME_TITLE = "Paraíso de los monos",
        MONKEYBIOME_DESC = "Invade el Muelle de la Luna por primera vez.",

        WATERLOGBIOME_TITLE = "Bosques a la deriva",
        WATERLOGBIOME_DESC = "Encuentra un Bosque a la Deriva en medio del Océano.",

        WHIRLPOOLBIOME_TITLE = "Hacia el Remolino",
        WHIRLPOOLBIOME_DESC = "Encuentra un misterioso Remolino Gigante en algún lugar del Océano.",

        VENTBIOME_TITLE = "Aventura Volcánica",
        VENTBIOME_DESC = "Descubre la Fumarola por primera vez.",

        ATRIUMBIOME_TITLE = "¿Qué hay más allá?",
        ATRIUMBIOME_DESC = "Invade el Atrio por primera vez.",

        VAULTBIOME_TITLE = "Salones Olvidados",
        VAULTBIOME_DESC = "Invade el Sánctum por primera vez.",

        RIFTBIOME_TITLE = "Invasores del más allá",
        RIFTBIOME_DESC = "Encuentra una Grieta Misteriosa en algún lugar del mundo.",

        SHADOWRIFTBIOME_TITLE = "Terrores de las profundidades",
        SHADOWRIFTBIOME_DESC = "Encuentra una Grieta Misteriosa en algún lugar de Las Cuevas.",
    },
    FARMING =
    {
        SOWALL_TITLE = "Máquina sembradora",
        SOWALL_DESC = "Siembra todo tipo de Semillas.",
        SOWALL_LABEL = "Sembradas",

        FERTILIZERALL_TITLE = "¡Eso huele seguro!",
        FERTILIZERALL_DESC = "Utilice todo tipo de Fertilizante.",
        FERTILIZERALL_LABEL = "Utilizados",

        GROWCROP_TITLE = "Cuidador de plantas",
        GROWCROP_DESC = "Cultiva una Planta.",

        GROWGIANTCROP_TITLE = "Cosecha lo que siembra",
        GROWGIANTCROP_DESC = "Cultiva una Planta Gigante.",

        KILLWEED_TITLE = "Jardín malvado",
        KILLWEED_DESC = "Sea testigo de la fuerza de una Mala Hierba.",

        TILLING_TITLE = "No es mucho, pero...",
        TILLING_DESC = "Cultiva un total de 200 veces.",
        TILLING_LABEL = "Veces",
        TILLING_LABEL_PLURAL = "Veces",

        TILLING2_TITLE = "Es un trabajo honesto",
        TILLING2_DESC = "Cultiva un total de 400 veces.",

        -- ROTCROP_TITLE = "Odio las plantas",
        -- ROTCROP_DESC = "Destruye 10 Cultivos Gigantes Podridos.",
    },
    SOCIAL =
    {
        FIRSTDEATH_TITLE = "¡Bienvenido!",
        FIRSTDEATH_DESC = "Muere por primera vez.",

        TENDEATH_TITLE = "¡¿¡¿De nuevo?!?!",
        TENDEATH_DESC = "Muere por décima vez.",

        SIXPLAYERS_TITLE = "¡Jugamos juntos, morimos juntos!",
        SIXPLAYERS_DESC = "Juega en un mundo con 6 Jugadores simultáneos.",

        SAMECHARACTER_TITLE = "Compañía de tres",
        SAMECHARACTER_DESC = "Tener al menos 3 Supervivientes iguales en el mundo.",

        SOAKPLAYER_TITLE = "Vacaciones de verano",
        SOAKPLAYER_DESC = "Moja a un jugador un total de 10 veces usando Globos de Agua.",

        GIVEPLAYER_TITLE = "¡Es peligroso ir solo!",
        GIVEPLAYER_DESC = "Dale recursos a un Jugador Nuevo después de establecerte.",

        BOSSFRIEND_TITLE = "La unión hace la fuerza",
        BOSSFRIEND_DESC = "Derrota a un Jefe con la ayuda de otro Jugador.",

        REVIVEPLAYER_TITLE = "Un corazón generoso",
        REVIVEPLAYER_DESC = "Resucita a un Jugador de entre los muertos.",

        EQUIPALL_TITLE = "Equipadito",
        EQUIPALL_DESC = "Equipa una Armadura, un Sombrero y un Objeto en tu Mano al mismo tiempo.",

        KILLPLAYER_TITLE = "¡Eres tan malo!",
        KILLPLAYER_DESC = "Derrota a otro Jugador.",

        SLEEPPLAYER_TITLE = "Somnífero",
        SLEEPPLAYER_DESC = "Haz que un Jugador se duerma con una Mandrágora.",

        DOEMOTE_TITLE = "Exprésate",
        DOEMOTE_DESC = "Muéstrales a todos tus Verdaderos Sentimientos con un gesto.",

        LITFLARE_TITLE = "Luces en el cielo",
        LITFLARE_DESC = "Muestra a todos tu Ubicación Actual con una Bengala.",

        HOLDCOMPASS_TITLE = "Exploradores osados",
        HOLDCOMPASS_DESC = "Comparte tu Ubicación Actual con alguien usando una Brújula.",
    },
    CHARACTER =
    {
        WILSON1_TITLE = "El elegido",
        WILSON1_DESC = "Como Wilson, conviértete en un Cortesano Sombrío o un Innovador Lunar.",
        WILSON2_TITLE = "Comida de emergencia",
        WILSON2_DESC = "Como Wilson, esconde Comida dentro de tu Barba.",

        WILLOW1_TITLE = "Inflamable",
        WILLOW1_DESC = "Como Willow, cocina un total de 40 Cosas con el Encendedor.",
        WILLOW1_LABEL = "Cocinadas",
        WILLOW2_TITLE = "Esto esta bien",
        WILLOW2_DESC = "Como Willow, quémate con Fuego durante 1 Minuto.",

        WOLFGANG1_TITLE = "¡Soy Poderoso!",
        WOLFGANG1_DESC = "Como Wolfgang, alcanza el Máximo Poder en el Gimnasio Poderoso.",
        WOLFGANG2_TITLE = "Estomago vacio",
        WOLFGANG2_DESC = "Como Wolfgang, derrota a un total de 40 Criaturas mientras estás Débil.",
        WOLFGANG2_LABEL = "Derrotadas",

        WENDY1_TITLE = "Casper y La Mágica Wendy",
        WENDY1_DESC = "Como Wendy, ayuda a un total de 10 Fantasmitas.",
        WENDY1_LABEL = "Asistidos",
        WENDY2_TITLE = "Hermanas de batalla",
        WENDY2_DESC = "Como Wendy, derrota a un total de 40 Criaturas con la ayuda de Abigail.",
        WENDY2_LABEL = "Derrotadas",

        WX781_TITLE = "DISPONIBLE Y LISTO PARA SERVIR",
        WX781_DESC = "Como WX-78, escanea todas las criaturas posibles con el Analizador Biológico.",
        WX781_LABEL = "Escaneadas",
        WX782_TITLE = "¡¡¡ESTÁ VIVO!!!",
        WX782_DESC = "Como WX-78, repara un Mecanismo de Relojería Roto.",

        WICKERBOTTOM1_TITLE = "Ratón de biblioteca",
        WICKERBOTTOM1_DESC = "Como Wickerbottom, lee Libros un total de 40 veces.",
        WICKERBOTTOM1_LABEL = "Lecturas",
        WICKERBOTTOM2_TITLE = "¡El conocimiento es poder!",
        WICKERBOTTOM2_DESC = "Como Wickerbottom, crea todos los Libros Posibles.",
        WICKERBOTTOM2_LABEL = "Elaborados",

        WOODIE1_TITLE = "Abrazador de árboles",
        WOODIE1_DESC = "Como Woodie, tala un total de 500 Árboles con el Hombre-Castor.",
        WOODIE1_LABEL = "Talados",
        WOODIE2_TITLE = "Ronda 1, ¡Pelea!",
        WOODIE2_DESC = "Como Woodie, derrota a un total de 40 Criaturas con el Hombre-Alce.",
        WOODIE2_LABEL = "Derrotadas",

        WAXWELL1_TITLE = "Extractor de pesadilla",
        WAXWELL1_DESC = "Como Maxwell, recolecta 10 Combustibles de Pesadilla de Criaturas con Sombras Furtivas.",
        WAXWELL1_LABEL = "Recolectados",
        WAXWELL2_TITLE = "Oficial de prisión",
        WAXWELL2_DESC = "Como Maxwell, encarcela a un total de 40 Criaturas en la Prisión de las Sombras.",
        WAXWELL2_LABEL = "Encarceladas",

        WES1_TITLE = "¡Globomizado!",
        WES1_DESC = "Como Wes, muere por un Globo.",
        WES2_TITLE = "Temblando en mis botas",
        WES2_DESC = "Como Wes, muere durante un Terremoto.",

        WATHGRITHR1_TITLE = "Combatiente del Valhalla",
        WATHGRITHR1_DESC = "Como Wigfrid, derrota a un total de 20 Gigantes.",
        WATHGRITHR1_LABEL = "Derrotados",
        WATHGRITHR2_TITLE = "El grito de batalla de Brunhilda",
        WATHGRITHR2_DESC = "Como Wigfrid, usa al menos 3 canciones diferentes durante una batalla.",

        WEBBER1_TITLE = "Familia mortal",
        WEBBER1_DESC = "Como Webber, derrota a una Araña Reina con Arañas.",
        WEBBER2_TITLE = "Amigos peludos",
        WEBBER2_DESC = "Como Webber, hazte amigo de todo tipo de Araña.",
        WEBBER2_LABEL = "Amigas",

        WINONA1_TITLE = "¡CINTA FLEXIBLE!",
        WINONA1_DESC = "Como Winona, usa la Cinta Confiable para reparar un total de 40 Cosas.",
        WINONA2_TITLE = "¡Conozco tus movimientos!",
        WINONA2_DESC = "Como Winona, evita 5 golpes de Charlie.",

        WORTOX1_TITLE = "¡Esquiva esto!",
        WORTOX1_DESC = "Como Wortox, evita que te golpeen usando tus Habilidades de Teletransportación.",
        WORTOX2_TITLE = "¡Médico!",
        WORTOX2_DESC = "Como Wortox, cura un total de 1000 Puntos de Vida a un Jugador.",

        WORMWOOD1_TITLE = "Aura calmante",
        WORMWOOD1_DESC = "Como Wormwood, cuida un total de 100 cultivos mientras floreces.",
        WORMWOOD2_TITLE = "La primavera es ahora",
        WORMWOOD2_DESC = "Como Wormwood, florece en la estación de Primavera.",

        WARLY1_TITLE = "Qué sabrocito... *ñam ñam*",
        WARLY1_DESC = "Como Warly, come todos los platos disponibles en el menú.",
        WARLY1_LABEL = "Ingeridos",
        WARLY2_TITLE = "Hora del chef",
        WARLY2_DESC = "Como Warly, cocina cada uno de los platos exclusivos.",
        WARLY2_LABEL = "Cocinados",

        WURT1_TITLE = "Había una vez...",
        WURT1_DESC = "Como Wurt, lee todos los libros de cuentos de hadas posibles.",
        WURT1_LABEL = "Leídos",
        WURT2_TITLE = "¿Rey Mermturo?",
        WURT2_DESC = "Como Wurt, sé testigo de la coronación de un Merm como Rey de los Merms.",

        WALTER1_TITLE = "¡Head Shot!",
        WALTER1_DESC = "Como Walter, derrota a un total de 40 criaturas con la Resortera Confiable.",
        WALTER2_TITLE = "Mejores amigos para siempre",
        WALTER2_DESC = "Como Walter, lleva algo con la ayuda de Woby.",

        WANDA1_TITLE = "Tempo Retorcido",
        WANDA1_DESC = "Como Wanda, evita un golpe fatal con el Reloj Antiedad.",
        WANDA2_TITLE = "Carrete del Tiempo",
        WANDA2_DESC = "Como Wanda, derrota a 40 criaturas siendo Anciana con el Reloj Despertador.",

        WONKEY1_TITLE = "¡Nanas! ¡Nanas!",
        WONKEY1_DESC = "Como Wonkey, come un total de 40 plátanos.",
        WONKEY2_TITLE = "La carrera de Jack",
        WONKEY2_DESC = "Como Wonkey, corre durante 1 minuto con una Bandana de Pirata y un Chafarote.",
    },
    ACTIVITY =
    {
        HERMITQUEST_TITLE = "¡Ayudante supremo!",
        HERMITQUEST_DESC = "Alcanza el máximo nivel de amistad con el Ermitaño Malhumorado.",

        COOKBOOK_TITLE = "Cocina del infierno",
        COOKBOOK_DESC = "Cocina todos los Platos Posibles.",
        COOKBOOK_LABEL = "Cocinados",

        FAILEDDISH_TITLE = "Día de la mala cocina",
        FAILEDDISH_DESC = "Falla un total de 10 veces al intentar cocinar algo.",

        CATCHFISH_TITLE = "Huele a pescado",
        CATCHFISH_DESC = "Pesca todos los Peces Posibles.",
        CATCHFISH_LABEL = "Pescados",

        FASTFISH_TITLE = "Rápido y Furiescado",
        FASTFISH_DESC = "Atrapa un Pez del Océano en menos de 30 segundos.",
        FASTFISH_LABEL = "Segundos",
        FASTFISH_LABEL_PLURAL = "Segundos",

        HEAVYFISH_TITLE = "Fuera de Escala",
        HEAVYFISH_DESC = "Exhibe un Pez Oceánico que pese más de 200.00 en la Báscula-O-Mática.",

        ALLWEAPON_TITLE = "Maestro de guerra",
        ALLWEAPON_DESC = "Equipa todas las Armas Posibles.",
        ALLWEAPON_LABEL = "Equipadas",

        PIGKINGMG_TITLE = "Desafiante",
        PIGKINGMG_DESC = "Gana el minijuego del Rey Cerdo.",

        JIMBO_TITLE = "Gran Apuesta",
        JIMBO_DESC = "Consigue al menos 600 puntos en el minijuego de Jimbo.",
        JIMBO_LABEL = "Punto",
        JIMBO_LABEL_PLURAL = "Puntos",

        CRITTER_TITLE = "Un compañero leal",
        CRITTER_DESC = "Adopta para ti una Pequeña Criatura peluda y linda.",

        BEECROWN_TITLE = "¡Mi señor!",
        BEECROWN_DESC = "Use una Corona de Abeja Reina y tenga a alguien que se incline ante usted.",

        BONEHELM_TITLE = "¡Locura!",
        BONEHELM_DESC = "Usa un Casco de Hueso.",

        EYEBRELLA_TITLE = "¡Ojo al cielo!",
        EYEBRELLA_DESC = "Usa una Ojombrilla.",

        RUINSHAT_TITLE = "Soy de la realeza",
        RUINSHAT_DESC = "Usa un Traje de Thulecita y una Corona de Thulecita al mismo tiempo.",

        TURTLE_TITLE = "¡Tortugueando como una tortuga!",
        TURTLE_DESC = "Usa una Armadura de Caparazón y un Casco de Caparazón al mismo tiempo.",

        BEARGERVEST_TITLE = "Temporada de hibernación",
        BEARGERVEST_DESC = "Usa un Chaleco de Hibernación durante el Invierno.",

        BRIGHTSHADE_TITLE = "Guerrero sombrío deslumbrante",
        BRIGHTSHADE_DESC = "Use un Casco Deslumbrante, una Armadura y una Espada al mismo tiempo.",

        VOIDCLOTH_TITLE = "Sobrante del vacío",
        VOIDCLOTH_DESC = "Usa una Capucha del Vacío, una Túnica y el Segador de Sombras al mismo tiempo.",

        FOODKILL_TITLE = "Comida chatarra",
        FOODKILL_DESC = "Mátate comiendo comida.",

        STARVATION_TITLE = "Don't Starve",
        STARVATION_DESC = "Muere de hambre.",

        WINTERHEAT_TITLE = "¡Muy caluroso!",
        WINTERHEAT_DESC = "Muere por el Calor durante el Invierno.",

        SUMMERFREEZE_TITLE = "¡Cerebro congelado!",
        SUMMERFREEZE_DESC = "Muere por Congelación durante el Verano.",

        GRIMGALETTE_TITLE = "El enterrador",
        GRIMGALETTE_DESC = "Muere comiendo una Galette Sombría.",

        ORANGESTAFF_TITLE = "Y... ¡Puf!",
        ORANGESTAFF_DESC = "Telepufteate con el Explorador Perezoso.",

        GREENAMULET_TITLE = "¡50% DE DESCUENTO!",
        GREENAMULET_DESC = "Crea algo con el Amuleto de Construcción.",

        ALCHEMY_TITLE = "Maestro de la ciencia",
        ALCHEMY_DESC = "Construye un Motor de Alquimia.",

        PRESTIHATI_TITLE = "El truco del sombrero",
        PRESTIHATI_DESC = "Construye un Prestisombrerizador.",

        SMANIPULATOR_TITLE = "Maestro de las sombras",
        SMANIPULATOR_DESC = "Construye un Manipulador de Sombras.",

        LUNARFORGE_TITLE = "La Forja Celestial",
        LUNARFORGE_DESC = "Construye una Herrería Deslumbrante.",

        SHADOWFORGE_TITLE = "La forja más oscura",
        SHADOWFORGE_DESC = "Construye un Pedestal de Arte de las Sombras.",

        EYETURRET_TITLE = "Defensa impenetrable",
        EYETURRET_DESC = "Construye un Sabuesus Protectus.",

        DEERCLOPSSENTRY_TITLE = "Aura Helada",
        DEERCLOPSSENTRY_DESC = "Construye un Cristalojizador de Hielo.",

        FURNACE_TITLE = "Calidez hasta el núcleo",
        FURNACE_DESC = "Construye un Horno A Escala.",

        MANNEQUIN_TITLE = "Conquistando al mundo con Estilo y Elegancia",
        MANNEQUIN_DESC = "Construye un Maniquí para lucir tus elegantes Atuendos.",

        DUMMYTARGET_TITLE = "Todos son maniquíes",
        DUMMYTARGET_DESC = "¡Construye un Saco de Boxeo de cualquier tipo y prueba tu fuerza!",

        PIGKING_TITLE = "Fiebre del oro",
        PIGKING_DESC = "Llega a un acuerdo con el Rey Cerdo.",

        RABBITKINGTRADE_TITLE = "Mundo Maravilloso",
        RABBITKINGTRADE_DESC = "Llega a un acuerdo con el Benevolente Rey Conejo.",

        MASTERTRADER_TITLE = "Estrellas De Empeño",
        MASTERTRADER_DESC = "Haz un trato 10 veces con Comerciante Errante.",
        MASTERTRADER_LABEL = "Tratos",

        PLANTFLOWER_TITLE = "Que hermoso día",
        PLANTFLOWER_DESC = "Haz crecer una bonita flor. Aww.",

        PIGFOLLOWER_TITLE = "Corral de cerdos",
        PIGFOLLOWER_DESC = "Ten 6 seguidores Hombres-Cerdo al mismo tiempo. ¡Que fiesta!",

        BUNNYFOLLOWER_TITLE = "Seguidores esponjosos",
        BUNNYFOLLOWER_DESC = "Tener 6 seguidores Hombres-Conejo al mismo tiempo. ¡Caótico!",

        LOBSTERFOLLOWER_TITLE = "Rocas mamadísimas",
        LOBSTERFOLLOWER_DESC = "Tener 4 seguidores simultáneos de langosta de roca. ¡Rápido!",

        SMALLBIRD_TITLE = "¡Tu no mami!",
        SMALLBIRD_DESC = "Sea testigo del milagro de la maternidad del pájaro alto.",

        ARCHIVESPOWER_TITLE = "Secretos Antiguos",
        ARCHIVESPOWER_DESC = "Activa el poder de Los Archivos Antiguos.",

        SOOTHTREE_TITLE = "Susurrador de árboles",
        SOOTHTREE_DESC = "Tranquiliza a un Árbol Guardián enfurecido.",

        BIGTENTACLE_TITLE = "Tentáculo exprés",
        BIGTENTACLE_DESC = "Viaja en el contrario exacto del estilo.",

        WORMHOLE_TITLE = "Abriéndome paso",
        WORMHOLE_DESC = "Salta por un Agujero Asqueroso.",

        DBEEFALO_TITLE = "Bestia del estómago sin fondo",
        DBEEFALO_DESC = "Domestica un Beefalo Salvaje.",

        PANDORASCHEST_TITLE = "¡Gran recompensa!",
        PANDORASCHEST_DESC = "Abre uno de los Cofres que se encuentran en el Laberinto de Las Ruinas.",

        POTATOCUP_TITLE = "Hay quienes lo llaman...",
        POTATOCUP_DESC = "Obtén la legendaria Copa de Patata.",

        ONEHP_TITLE = "¡Ni siquiera cerca, cariño!",
        ONEHP_DESC = "Sobrevive a un Ataque con 1 Punto de Salud.",

        BEEBOX_TITLE = "Abeja trabajólica",
        BEEBOX_DESC = "Cosecha un poco de miel muy dulce de una Caja de Abejas Desbordada.",

        OPALSTAFF_TITLE = "Corrompido por La Luna",
        OPALSTAFF_DESC = "Sea testigo del poder de La Luna descender en un Bastón.",

        CHESTER_TITLE = "Transmutágeno",
        CHESTER_DESC = "Transforma a Chester durante una Noche de Luna Llena.",

        HUTCH_TITLE = "Tocadiscos",
        HUTCH_DESC = "Transforma a Hutch en una Caja de Música andante.",

        HUTCH2_TITLE = "Armadura de Espinas",
        HUTCH2_DESC = "Transforma a Hutch en un pez globo.",

        SLURPER_TITLE = "Subiendo a Sorbos",
        SLURPER_DESC = "Trae un Sorbedor de Las Cuevas a La Superficie.",

        SEWITEM_TITLE = "Rápido y Dedal",
        SEWITEM_DESC = "Demuestra tus formidables habilidades de Costura.",

        GLOMMER_TITLE = "¡Bzzort!",
        GLOMMER_DESC = "Descubra La Flor de Glommer durante una Noche de Luna Llena.",

        KRAMPUS_TITLE = "Has sido travieso",
        KRAMPUS_DESC = "Invoca a Krampus por primera vez.",

        LUNARPOTION_TITLE = "Experimento lunar",
        LUNARPOTION_DESC = "Transforma algo usando La Esencia Lunar Infusionada.",

        PURPLESTAFF_TITLE = "Viajando por el espacio",
        PURPLESTAFF_DESC = "Teletranspórtate con el Bastón Telelocalizador.",

        ROSEFLOWER_TITLE = "Es Espinoso",
        ROSEFLOWER_DESC = "Clávate una Espina tu dedo recogiendo una Flor.",

        WEREPIG_TITLE = "El Cambiaformas",
        WEREPIG_DESC = "Sé testigo de cómo un Hombre-Cerdo revela su identidad secreta.",

        TUMBLEWEED_TITLE = "Mediodía",
        TUMBLEWEED_DESC = "Deshace un total de 20 plantas rodadoras.",

        LIGHTNING_TITLE = "La ira de Thor",
        LIGHTNING_DESC = "Sé alcanzado por un rayo.",

        SHAVEBEEFALO_TITLE = "Peluquero",
        SHAVEBEEFALO_DESC = "Demuestra tus formidables habilidades de afeitado en un pobre animal.",

        KRAMPUSSACK_TITLE = "¡Mi día de suerte!",
        KRAMPUSSACK_DESC = "Consigue un saco de Krampus. ¡Afortunado!",

        ALLRELIC_TITLE = "Coleccionista de Reliquias",
        ALLRELIC_DESC = "Consigue todos los planos posibles para las Reliquias de las Ruinas.",
        ALLRELIC_LABEL = "Aprendidos",

        LIVINGLOG_TITLE = "Gritos Resonantes",
        LIVINGLOG_DESC = "Descubra el secreto detrás del Tronco Viviente.",

        BUSHHAT_TITLE = "Sé uno con la Naturaleza",
        BUSHHAT_DESC = "Utilice un Sombrero de Arbusto para camuflarse en la naturaleza.",

        FIRESTAFFPIT_TITLE = "El Truco de las llamas",
        FIRESTAFFPIT_DESC = "Enciende una Hoguera con un Bastón de Fuego.",

        INKED_TITLE = "¡Calamardo!",
        INKED_DESC = "Ensúciate la cara con tinta de un Calamar Saltón.",

        PERDFAN_TITLE = "Huracán Festivo",
        PERDFAN_DESC = "Deja que un Abanico Suertudo te sorprenda.",

        MEGAFLARE_TITLE = "¡Sigan Viniendo!",
        MEGAFLARE_DESC = "Desafía a tus enemigos a un enfrentamiento con la Bengala Hostil.",

        WARDROBE_TITLE = "Semana de la Moda",
        WARDROBE_DESC = "Utilice el Armario para cambiarse de ropa y adaptarla a su nuevo estado de ánimo.",

        SHELLBLOCK_TITLE = "Golpe Defensivo",
        SHELLBLOCK_DESC = "Usa una Armadura de Caparazón para bloquear un ataque.",

        FORESTSTALKER_TITLE = "Guardián del Bosque",
        FORESTSTALKER_DESC = "Devuelve la vida al Esqueleto Reanimado fuera de Las Cuevas.",

        ANTLIONHAT_TITLE = "El Terraformador",
        ANTLIONHAT_DESC = "Terraforma un total de 100 veces con el Sombrero de Hormiga.",
        ANTLIONHAT_LABEL = "Terraformados",

        SHADOWAXE_TITLE = "Racha Asesina",
        SHADOWAXE_DESC = "Eleva el Mazo Sombrío al nivel máximo.",

        MEETWANDERINGTRADER_TITLE = "Una Cara Familiar",
        MEETWANDERINGTRADER_DESC = "Conoce al Comerciante Errante que deambula por el mundo.",

        MEETWAGSTAFF_TITLE = "El Fundador Críptico",
        MEETWAGSTAFF_DESC = "Conozca a Robert Wagstaff por primera vez.",

        MEETCHARLIE_TITLE = "La Reina de las Sombras",
        MEETCHARLIE_DESC = "Conoce a Charlie por primera vez.",
    },
}
}