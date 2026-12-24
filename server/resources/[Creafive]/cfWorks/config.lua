Config = {}

Config.Marker = {-268.53,-957.4,31.22}

Config.JobCenter = {
    pos = vec3(-268.53,-957.4,31.22),
    blip = {
        name = "Central de Empregos",
        sprite = 457,
        color = 3,
        scale = 0.8
    }
}

Config.Jobs = {
    { 
        id = "lixeiro", 
        name = "Lixeiro", 
        description = "Colete o lixo da cidade e ganhe por produtividade.",
        payment = 150,
    },
    { 
        id = "minerador", 
        name = "Minerador", 
        description = "Extraia minérios valiosos nas cavernas da cidade.",
        payment = 200,
    },
    { 
        id = "eletricista", 
        name = "Eletricista", 
        description = "Relaxe no píer e ganhe dinheiro com a pesca.",
        payment = 120,
    }
}

Config.Garbage = {
    props = {
        "prop_bin_01a", "prop_bin_05a", "prop_bin_06a", "prop_bin_07a", "prop_bin_08a",
        "prop_bin_08open", "prop_bin_09a", "prop_bin_10a", "prop_bin_11a", "prop_bin_beach_01d",
        "prop_dumpster_01a", "prop_dumpster_02a", "prop_dumpster_02b", "prop_dumpster_3a", "prop_dumpster_4a"
    },
    cooldown = 30000, -- 30 segundos para a lixeira "resetar"
    anim = { "amb@prop_human_bum_bin@base", "base" },
    item = "techtrash", -- Item que o jogador recebe
    amount = 2, -- Quantidade do item
    xpPerAction = 50, -- XP ganho por lixeira
    moneyPerAction = 15 -- Dinheiro ganho por lixeira
}

Config.Minerador = {
    AreaInicio = vec3(2952.93,2804.77,41.67), 
    Locais = {
        { coords = vec3(2937.79,2772.08,39.73), id = 1 },
        { coords = vec3(2948.77,2768.04,38.94), id = 2 },
        { coords = vec3(2956.41,2771.32,39.36), id = 3 },
        { coords = vec3(2970.89,2774.01,38.16), id = 4 },
        { coords = vec3(2972.5,2797.48,41.2), id = 5 },
        { coords = vec3(2949.33,2819.25,42.63), id = 6 },
        { coords = vec3(2939.85,2813.73,42.8), id = 7 },
        { coords = vec3(2926.46,2793.91,40.66), id = 8 },
    },

    CooldownVolta = 30000,
    Item = "silverring",
    Qtd = math.random(1, 3),
    XP = 80,
    Pagamento = 40
}

Config.Eletricista = {
    props = {
        "prop_streetlight_07a",
        "prop_streetlight_05",
        "prop_streetlight_11c",
        "prop_streetlight_12b",
        "prop_oldlight_01a",
        "prop_streetlight_03d",
        "prop_streetlight_03e",
        "prop_ind_light_02a",
        "prop_streetlight_01b",
        "prop_streetlight_08",
        "prop_streetlight_01",
        "prop_snow_streetlight_09"
    },
    cooldown = 60000,
    Item = "copper",
    XP = 80,
    Pagamento = 45
}