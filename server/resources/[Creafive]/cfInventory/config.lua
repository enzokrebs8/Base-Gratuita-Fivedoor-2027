Config = {}

Config.adrenalineCds = {
	{ 318.65,-557.94,28.75 },
	{ 1550.97,3517.93,35.99 },
	{ 283.79,6787.24,15.69 }
}

Config.fishCoords = {
	vector2(2308.64,3906.11), vector2(2180.13,3885.29), vector2(2058.22,3883.56), vector2(2024.97,3942.53),
	vector2(1748.72,3964.53), vector2(1655.65,3886.34), vector2(1547.59,3830.17), vector2(1540.73,3826.94),
	vector2(1535.67,3816.55), vector2(1456.35,3756.87), vector2(1263.44,3670.38), vector2(1172.99,3648.83),
	vector2(967.98,3653.54), vector2(840.55,3679.16), vector2(633.13,3600.70), vector2(361.73,3626.24),
	vector2(310.58,3571.61), vector2(266.92,3493.13), vector2(173.49,3421.45), vector2(128.16,3442.66),
	vector2(143.41,3743.49), vector2(-38.59,3754.16), vector2(-132.62,3716.80), vector2(-116.73,3805.33),
	vector2(-157.23,3838.81), vector2(-204.70,3846.28), vector2(-208.28,3873.08), vector2(-236.88,4076.58),
	vector2(-184.11,4231.52), vector2(-139.54,4253.54), vector2(-45.38,4344.43), vector2(-5.96,4408.34),
	vector2(38.36,4411.02), vector2(150.77,4311.74), vector2(216.02,4342.85), vector2(294.16,4245.62),
	vector2(396.21,4342.24), vector2(438.37,4315.38), vector2(505.22,4178.69), vector2(606.65,4202.34),
	vector2(684.48,4169.83), vector2(773.54,4152.33), vector2(877.34,4172.67), vector2(912.20,4269.57),
	vector2(850.92,4428.91), vector2(922.96,4376.48), vector2(941.32,4328.09), vector2(995.318,4288.70),
	vector2(1050.33,4215.29), vector2(1082.27,4285.61), vector2(1060.97,4365.31), vector2(1072.62,4372.37),
	vector2(1119.24,4317.53), vector2(1275.27,4354.90), vector2(1360.96,4285.09), vector2(1401.09,4283.69),
	vector2(1422.33,4339.60), vector2(1516.60,4393.69), vector2(1597.58,4455.65), vector2(1650.81,4499.17),
	vector2(1781.12,4525.83), vector2(1828.69,4560.26), vector2(1866.59,4554.49), vector2(2162.70,4664.53),
	vector2(2279.31,4660.26), vector2(2290.52,4630.90), vector2(2418.64,4613.91), vector2(2427.06,4597.69),
	vector2(2449.86,4438.97), vector2(2396.62,4353.36), vector2(2383.66,4160.74), vector2(2383.05,4046.07),
	vector2(-1731.86,-1054.66), vector2(-1731.86,-1054.66)
}

Config.weaponAttachs = {
	["attachsFlashlight"] = {
		["WEAPON_PISTOL"] = "COMPONENT_AT_PI_FLSH", ["WEAPON_PISTOL_MK2"] = "COMPONENT_AT_PI_FLSH_02", ["WEAPON_APPISTOL"] = "COMPONENT_AT_PI_FLSH",
		["WEAPON_HEAVYPISTOL"] = "COMPONENT_AT_PI_FLSH", ["WEAPON_MICROSMG"] = "COMPONENT_AT_PI_FLSH", ["WEAPON_SNSPISTOL_MK2"] = "COMPONENT_AT_PI_FLSH_03",
		["WEAPON_PISTOL50"] = "COMPONENT_AT_PI_FLSH", ["WEAPON_COMBATPISTOL"] = "COMPONENT_AT_PI_FLSH", ["WEAPON_CARBINERIFLE"] = "COMPONENT_AT_AR_FLSH",
		["WEAPON_CARBINERIFLE_MK2"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_BULLPUPRIFLE"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_BULLPUPRIFLE_MK2"] = "COMPONENT_AT_AR_FLSH",
		["WEAPON_SPECIALCARBINE"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_SPECIALCARBINE_MK2"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_PUMPSHOTGUN"] = "COMPONENT_AT_AR_FLSH",
		["WEAPON_PUMPSHOTGUN_MK2"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_SMG"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_SMG_MK2"] = "COMPONENT_AT_AR_FLSH",
		["WEAPON_ASSAULTRIFLE"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_ASSAULTRIFLE_MK2"] = "COMPONENT_AT_AR_FLSH", ["WEAPON_ASSAULTSMG"] = "COMPONENT_AT_AR_FLSH"
	},
	["attachsCrosshair"] = {
		["WEAPON_PISTOL_MK2"] = "COMPONENT_AT_PI_RAIL", ["WEAPON_SNSPISTOL_MK2"] = "COMPONENT_AT_PI_RAIL_02", ["WEAPON_MICROSMG"] = "COMPONENT_AT_SCOPE_MACRO",
		["WEAPON_CARBINERIFLE"] = "COMPONENT_AT_SCOPE_MEDIUM", ["WEAPON_CARBINERIFLE_MK2"] = "COMPONENT_AT_SCOPE_MEDIUM_MK2", ["_BULLPUPRIFLE"] = "COMPONENT_AT_SCOPE_SMALL",
		["WEAPON_BULLPUPRIFLE_MK2"] = "COMPONENT_AT_SCOPE_MACRO_02_MK2", ["WEAPON_SPECIALCARBINE"] = "COMPONENT_AT_SCOPE_MEDIUM", ["WEAPON_SPECIALCARBINE_MK2"] = "COMPONENT_AT_SCOPE_MEDIUM_MK2",
		["WEAPON_PUMPSHOTGUN_MK2"] = "COMPONENT_AT_SCOPE_SMALL_MK2", ["WEAPON_SMG"] = "COMPONENT_AT_SCOPE_MACRO_02", ["WEAPON_SMG_MK2"] = "COMPONENT_AT_SCOPE_SMALL_SMG_MK2",
		["WEAPON_ASSAULTRIFLE"] = "COMPONENT_AT_SCOPE_MACRO", ["WEAPON_ASSAULTRIFLE_MK2"] = "COMPONENT_AT_SCOPE_MEDIUM_MK2", ["WEAPON_ASSAULTSMG"] = "COMPONENT_AT_SCOPE_MACRO"
	},
	["attachsMagazine"] = {
		["WEAPON_PISTOL"] = "COMPONENT_PISTOL_CLIP_02", ["WEAPON_PISTOL_MK2"] = "COMPONENT_PISTOL_MK2_CLIP_02", ["WEAPON_COMPACTRIFLE"] = "COMPONENT_COMPACTRIFLE_CLIP_02",
		["WEAPON_APPISTOL"] = "COMPONENT_APPISTOL_CLIP_02", ["WEAPON_HEAVYPISTOL"] = "COMPONENT_HEAVYPISTOL_CLIP_02", ["WEAPON_MACHINEPISTOL"] = "COMPONENT_MACHINEPISTOL_CLIP_02",
		["WEAPON_MICROSMG"] = "COMPONENT_MICROSMG_CLIP_02", ["WEAPON_MINISMG"] = "COMPONENT_MINISMG_CLIP_02", ["WEAPON_SNSPISTOL"] = "COMPONENT_SNSPISTOL_CLIP_02",
		["WEAPON_SNSPISTOL_MK2"] = "COMPONENT_SNSPISTOL_MK2_CLIP_02", ["WEAPON_VINTAGEPISTOL"] = "COMPONENT_VINTAGEPISTOL_CLIP_02", ["WEAPON_PISTOL50"] = "COMPONENT_PISTOL50_CLIP_02",
		["WEAPON_COMBATPISTOL"] = "COMPONENT_COMBATPISTOL_CLIP_02", ["WEAPON_CARBINERIFLE"] = "COMPONENT_CARBINERIFLE_CLIP_02", ["WEAPON_CARBINERIFLE_MK2"] = "COMPONENT_CARBINERIFLE_MK2_CLIP_02",
		["WEAPON_ADVANCEDRIFLE"] = "COMPONENT_ADVANCEDRIFLE_CLIP_02", ["WEAPON_BULLPUPRIFLE"] = "COMPONENT_BULLPUPRIFLE_CLIP_02", ["WEAPON_BULLPUPRIFLE_MK2"] = "COMPONENT_BULLPUPRIFLE_MK2_CLIP_02",
		["WEAPON_SPECIALCARBINE"] = "COMPONENT_SPECIALCARBINE_CLIP_02", ["WEAPON_SMG"] = "COMPONENT_SMG_CLIP_02", ["WEAPON_SMG_MK2"] = "COMPONENT_SMG_MK2_CLIP_02",
		["WEAPON_ASSAULTRIFLE"] = "COMPONENT_ASSAULTRIFLE_CLIP_02", ["WEAPON_ASSAULTRIFLE_MK2"] = "COMPONENT_ASSAULTRIFLE_MK2_CLIP_02", ["WEAPON_ASSAULTSMG"] = "COMPONENT_ASSAULTSMG_CLIP_02",
		["WEAPON_GUSENBERG"] = "COMPONENT_GUSENBERG_CLIP_02"
	},
	["attachsSilencer"] = {
		["WEAPON_PISTOL"] = "COMPONENT_AT_PI_SUPP_02", ["WEAPON_APPISTOL"] = "COMPONENT_AT_PI_SUPP", ["WEAPON_MACHINEPISTOL"] = "COMPONENT_AT_PI_SUPP",
		["WEAPON_BULLPUPRIFLE"] = "COMPONENT_AT_AR_SUPP", ["WEAPON_PUMPSHOTGUN_MK2"] = "COMPONENT_AT_SR_SUPP_03", ["WEAPON_SMG"] = "COMPONENT_AT_PI_SUPP",
		["WEAPON_SMG_MK2"] = "COMPONENT_AT_PI_SUPP", ["WEAPON_ASSAULTSMG"] = "COMPONENT_AT_AR_SUPP_02"
	},
	["attachsGrip"] = {
		["WEAPON_CARBINERIFLE"] = "COMPONENT_AT_AR_AFGRIP", ["WEAPON_CARBINERIFLE_MK2"] = "COMPONENT_AT_AR_AFGRIP_02", ["WEAPON_BULLPUPRIFLE_MK2"] = "COMPONENT_AT_MUZZLE_01",
		["WEAPON_SPECIALCARBINE"] = "COMPONENT_AT_AR_AFGRIP", ["WEAPON_SPECIALCARBINE_MK2"] = "COMPONENT_AT_MUZZLE_01", ["WEAPON_PUMPSHOTGUN_MK2"] = "COMPONENT_AT_MUZZLE_08",
		["WEAPON_SMG_MK2"] = "COMPONENT_AT_MUZZLE_01", ["WEAPON_ASSAULTRIFLE"] = "COMPONENT_AT_AR_AFGRIP", ["WEAPON_ASSAULTRIFLE_MK2"] = "COMPONENT_AT_AR_AFGRIP_02"
	}
}

Config.weaponAmmos = {
	["WEAPON_PISTOL_AMMO"] = { "WEAPON_PISTOL", "WEAPON_PISTOL_MK2", "WEAPON_PISTOL50", "WEAPON_REVOLVER", "WEAPON_COMBATPISTOL", "WEAPON_APPISTOL", "WEAPON_HEAVYPISTOL", "WEAPON_SNSPISTOL", "WEAPON_SNSPISTOL_MK2", "WEAPON_VINTAGEPISTOL" },
	["WEAPON_NAIL_AMMO"] = { "WEAPON_NAILGUN" },
	["WEAPON_SMG_AMMO"] = { "WEAPON_MICROSMG", "WEAPON_MINISMG", "WEAPON_SMG", "WEAPON_SMG_MK2", "WEAPON_GUSENBERG", "WEAPON_MACHINEPISTOL" },
	["WEAPON_RIFLE_AMMO"] = { "WEAPON_COMPACTRIFLE", "WEAPON_CARBINERIFLE", "WEAPON_CARBINERIFLE_MK2", "WEAPON_BULLPUPRIFLE", "WEAPON_BULLPUPRIFLE_MK2", "WEAPON_ADVANCEDRIFLE", "WEAPON_ASSAULTRIFLE", "WEAPON_ASSAULTSMG", "WEAPON_ASSAULTRIFLE_MK2", "WEAPON_SPECIALCARBINE", "WEAPON_SPECIALCARBINE_MK2" },
	["WEAPON_SHOTGUN_AMMO"] = { "WEAPON_PUMPSHOTGUN", "WEAPON_PUMPSHOTGUN_MK2", "WEAPON_SAWNOFFSHOTGUN" },
	["WEAPON_MUSKET_AMMO"] = { "WEAPON_MUSKET" },
	["WEAPON_PETROLCAN_AMMO"] = { "WEAPON_PETROLCAN" }
}

Config.scanCoords = {
	{ -1811.94,-968.5,1.72,357.17 }, { -1788.29,-958.0,3.35,328.82 }, { -1756.9,-942.98,6.91,311.82 }, { -1759.97,-910.12,7.58,334.49 },
	{ -1791.44,-904.11,5.12,39.69 }, { -1827.87,-900.32,2.48,68.04 }, { -1840.76,-882.39,2.81,51.03 }, { -1793.4,-819.9,7.73,328.82 },
	{ -1737.69,-791.3,9.44,317.49 }, { -1714.6,-784.61,9.82,306.15 }, { -1735.88,-757.92,10.11,2.84 }, { -1763.22,-764.65,9.49,65.2 },
	{ -1786.23,-782.4,8.71,99.22 }, { -1809.5,-798.29,7.89,104.89 }, { -1816.35,-827.68,6.44,141.74 }, { -1833.23,-856.58,3.52,147.41 },
	{ -1842.88,-869.45,2.98,144.57 }, { -1865.34,-858.4,2.12,99.22 }, { -1868.01,-835.58,3.0,51.03 }, { -1860.76,-810.59,4.04,8.51 },
	{ -1848.85,-790.99,6.3,348.67 }, { -1834.31,-767.03,8.17,337.33 }, { -1819.3,-742.04,8.85,331.66 }, { -1804.76,-713.39,9.76,331.66 },
	{ -1805.32,-695.22,10.23,348.67 }, { -1824.32,-685.97,10.23,36.86 }, { -1849.16,-699.25,9.45,85.04 }, { -1868.9,-716.3,8.86,110.56 },
	{ -1890.07,-736.57,6.27,124.73 }, { -1909.8,-759.44,3.52,130.4 }, { -1920.19,-782.25,2.8,144.57 }, { -1939.84,-765.34,1.99,85.04 },
	{ -1932.96,-746.47,3.05,8.51 }, { -1954.69,-722.8,3.03,28.35 }, { -1954.53,-688.85,4.06,11.34 }, { -1939.8,-651.94,8.74,351.5 },
	{ -1926.48,-627.37,10.67,348.67 }, { -1920.73,-615.67,10.95,340.16 }, { -1924.48,-596.03,11.56,51.03 }, { -1952.53,-597.0,11.02,70.87 },
	{ -1972.12,-609.32,8.73,102.05 }, { -1989.01,-629.48,5.21,124.73 }, { -2002.97,-659.48,3.03,141.74 }, { -2028.03,-658.61,1.82,107.72 },
	{ -2045.57,-637.91,2.02,65.2 }, { -2031.42,-618.65,3.23,0.0 }, { -2003.74,-603.38,6.3,328.82 }, { -1982.79,-588.43,10.01,317.49 },
	{ -1968.4,-565.72,11.42,323.15 }, { -1980.98,-545.43,11.58,5.67 }, { -1996.36,-552.72,11.68,17.01 }, { -2013.33,-573.78,8.95,102.05 },
	{ -2030.05,-604.62,3.93,133.23 }, { -2035.79,-626.99,3.0,150.24 }, { -2053.05,-626.67,2.31,113.39 }, { -2062.58,-596.05,3.03,45.36 },
	{ -2096.8,-579.13,2.75,53.86 }, { -2116.49,-559.09,2.29,48.19 }, { -2093.8,-539.57,3.74,22.68 }, { -2067.11,-526.37,6.98,328.82 },
	{ -2049.71,-516.4,9.13,308.98 }, { -2029.87,-507.17,11.49,300.48 }, { -2049.27,-492.94,11.17,11.34 }, { -2073.38,-483.05,9.13,42.52 },
	{ -2102.99,-470.71,6.52,56.7 }, { -2119.62,-451.87,6.67,48.19 }, { -2134.43,-460.37,5.24,93.55 }, { -1805.06,-936.1,2.53,189.93 },
	{ -1786.4,-932.99,4.38,269.3}, { -1744.87,-926.96,7.65,269.3 }, { -1763.18,-925.72,6.99,104.89 }, { -1773.65,-895.76,7.35,357.17 },
	{ -1750.28,-883.7,7.75,277.8 }, { -1733.24,-862.29,8.17,311.82 }, { -1703.01,-838.56,9.03,300.48 }, { -1720.85,-834.19,8.95,31.19 },
	{ -1747.12,-839.86,8.39,138.9 }, { -1764.27,-856.95,7.75,147.41 }, { -1776.27,-868.44,7.78,119.06 }, { -1803.86,-872.72,5.34,93.55 },
	{ -1744.12,-901.55,7.7,79.38 }, { -1765.09,-808.12,8.58,31.19 }, { -1773.17,-728.07,10.01,8.51 }, { -1849.14,-729.09,8.85,136.07 },
	{ -1866.65,-758.66,6.96,150.24 }, { -1886.42,-794.12,3.25,158.75 }, { -1795.97,-748.07,9.17,297.64 }, { -1915.8,-682.79,8.0,62.37 },
	{ -1911.86,-651.71,10.26,0.0 }, { -1899.29,-623.49,11.34,345.83 }, { -1847.11,-670.69,10.45,17.01 }, { -1874.69,-647.34,10.92,39.69 },
	{ -1958.9,-629.78,8.34,73.71 }, { -1951.39,-575.59,11.53,343.0 }, { -1991.28,-569.55,10.72,164.41 }, { -2056.68,-569.32,4.57,99.22 },
	{ -2088.29,-560.62,3.27,87.88 }, { -2042.45,-542.51,8.46,308.98 }, { -2020.91,-528.58,11.12,306.15 }, { -2092.91,-499.58,5.37,79.38 },
	{ -2113.6,-521.59,2.27,147.41 }, { -2139.09,-496.06,2.27,48.19 }, { -2122.44,-486.23,3.56,280.63 }, { -2034.27,-577.42,6.74,294.81 },
	{ -2003.72,-536.62,11.78,320.32 }, { -2023.41,-551.31,9.59,255.12 }, { -2014.0,-626.04,3.76,189.93 }, { -1967.67,-656.53,5.24,255.12 },
	{ -1878.77,-672.36,9.76,257.96 }, { -1827.96,-702.26,9.67,240.95 }, { -1855.87,-771.67,6.94,164.41 }, { -1846.08,-830.98,3.79,175.75 },
	{ -1830.72,-804.5,6.67,334.49 }, { -1770.76,-835.92,7.84,311.82 }, { -1724.61,-812.2,9.25,303.31 }, { -1828.9,-719.11,9.3,65.2 },
	{ -1893.81,-707.65,7.73,110.56 }, { -1921.84,-716.82,5.22,212.6 }, { -1891.7,-756.03,4.95,218.27 }, { -1890.51,-818.0,2.95,303.31 },
	{ -1806.69,-770.32,8.29,306.15 }, { -1763.57,-747.01,9.81,303.31 }, { -1980.27,-691.34,3.02,189.93 }
}

Config.boxList = {
	{ 594.43,146.51,97.31,"Medic" }, { 660.57,268.11,102.06,"Medic" }, { 552.50,-197.71,53.76,"Medic" }, { 333.86,-561.83,28.75,"Medic" },
	{ 696.06,-966.19,23.26,"Medic" }, { 1152.45,-1531.43,34.66,"Medic" }, { 1382.03,-2081.88,51.28,"Medic" }, { 589.08,-2802.64,5.34,"Medic" },
	{ -452.97,-2810.19,6.59,"Medic" }, { -1007.09,-2835.14,13.22,"Medic" }, { -2018.03,-361.23,47.41,"Medic" }, { -1727.11,250.50,61.67,"Medic" },
	{ -1089.41,2717.06,18.35,"Medic" }, { 322.07,2870.01,44.33,"Medic" }, { 1162.30,2722.15,37.31,"Medic" }, { 1745.07,3325.18,40.41,"Medic" },
	{ 2013.45,3934.56,31.65,"Medic" }, { 2526.61,4191.89,44.57,"Medic" }, { 2874.13,4861.62,61.49,"Medic" }, { 1985.15,6200.30,41.32,"Medic" },
	{ 1549.42,6613.58,2.15,"Medic" }, { -300.29,6390.89,29.89,"Medic" }, { -815.19,5384.08,33.79,"Medic" }, { -1613.17,5262.20,3.25,"Medic" },
	{ -199.71,3638.30,63.72,"Medic" }, { -1487.49,2688.97,2.96,"Medic" }, { -3266.54,1139.91,1.95,"Medic" }, { 574.19,132.92,98.45,"Weapons" },
	{ 344.74,929.16,202.43,"Weapons" }, { -123.21,1896.61,196.31,"Weapons" }, { -1097.20,2705.98,21.97,"Weapons" }, { -2198.33,4242.54,46.92,"Weapons" },
	{ -1486.84,4983.19,62.66,"Weapons" }, { 1345.95,6396.18,32.39,"Weapons" }, { 2535.65,4661.52,33.06,"Weapons" }, { 1166.19,-1339.58,35.07,"Weapons" },
	{ 1112.41,-2500.32,32.34,"Weapons" }, { 259.26,-3113.36,4.80,"Weapons" }, { -1621.63,-1037.19,12.13,"Weapons" }, { -3421.65,974.54,10.89,"Weapons" },
	{ -1910.37,4624.45,56.06,"Weapons" }, { 895.66,3212.04,40.52,"Weapons" }, { 1802.75,4604.32,36.65,"Weapons" }, { 443.32,6456.24,27.68,"Weapons" },
	{ 64.84,6320.81,37.85,"Weapons" }, { -748.40,5595.82,40.64,"Weapons" }, { -2683.33,2303.38,20.84,"Supplies" }, { -2687.00,2304.36,20.84,"Supplies" },
	{ -1282.21,2559.87,17.36,"Supplies" }, { 160.43,3119.01,42.39,"Supplies" }, { 1062.20,3527.83,33.13,"Supplies" }, { 2364.56,3154.49,47.20,"Supplies" },
	{ 2521.62,2637.86,36.94,"Supplies" }, { 2572.34,477.76,107.68,"Supplies" }, { 1206.30,-1089.56,39.24,"Supplies" }, { 1039.79,-244.01,67.28,"Supplies" },
	{ 499.27,-530.36,23.73,"Supplies" }, { 592.17,-2114.34,4.75,"Supplies" }, { 513.09,-2584.10,13.34,"Supplies" }, { -2.98,-1299.73,28.26,"Supplies" },
	{ 182.61,-1086.84,28.26,"Supplies" }, { 712.27,-852.63,23.24,"Supplies" }
}

Config.tyreList = {
	["wheel_lf"] = 0, ["wheel_rf"] = 1, ["wheel_lm"] = 2,
	["wheel_rm"] = 3, ["wheel_lr"] = 4, ["wheel_rr"] = 5
}

Config.disCoords = {
	{ 1222.5,-704.47,60.46,280.63 }, { 1130.51,-485.59,65.38,73.71 }, { 1145.64,-275.44,68.73,87.88 }, { 870.49,-36.63,78.54,56.7 },
	{ 686.17,270.39,93.18,240.95 }, { 424.75,248.87,102.97,252.29 }, { 320.31,344.97,104.97,164.41 }, { -305.23,379.3,110.1,14.18 },
	{ -585.54,526.74,107.3,215.44 }, { -141.85,-1415.44,30.26,119.06 }, { 78.27,-1442.22,29.08,323.15 }, { 37.9,-1627.08,29.05,320.32 },
	{ 8.93,-1758.65,29.07,48.19 }, { -57.56,-1845.21,26.25,320.32 }, { 165.33,-1862.16,23.88,155.91 }, { 281.15,-2081.27,16.58,110.56 },
	{ 273.47,-2569.7,5.48,204.1 }, { 879.22,-2174.3,30.28,172.92 }, { 1116.02,-1502.53,34.46,272.13 }, { 1318.13,-534.38,71.83,158.75 },
	{ 1272.4,-353.88,68.85,110.56 }, { 653.32,176.89,94.78,68.04 }, { 638.88,285.34,102.97,150.24 }, { 320.97,495.35,152.24,286.3 },
	{ -74.63,495.95,144.22,8.51 }, { 176.89,483.66,141.99,351.5 }, { 181.24,380.51,108.55,0.0 }, { -398.45,337.43,108.48,0.0 },
	{ -472.76,353.61,103.64,337.33 }, { -947.26,574.26,100.76,343.0 }, { -1093.13,597.22,102.83,212.6 }, { -1271.82,452.79,94.8,19.85 },
	{ -1452.14,533.73,118.98,243.78 }, { -1507.85,429.28,110.84,45.36 }, { -1945.59,461.12,101.76,96.38 }, { -2001.96,368.42,94.24,184.26 },
	{ -1325.69,275.44,63.19,221.11 }, { -1281.53,251.9,63.1,0.0 }, { -905.31,-161.16,41.65,25.52 }, { -1023.98,-889.95,5.43,28.35 },
	{ -1318.87,-1141.38,4.26,90.71 }, { -1311.98,-1262.24,4.33,17.01 }, { -1297.72,-1316.22,4.5,0.0 }, { -1245.66,-1408.65,4.08,306.15 },
	{ -1092.76,-1595.64,4.31,306.15 }, { -963.01,-1592.08,4.79,19.85 }, { -915.94,-1541.24,4.79,17.01 }, { -1612.04,172.37,59.56,206.93 },
	{ -1242.87,381.54,75.12,14.18 }, { -1486.76,40.22,54.19,345.83 }, { -1576.99,-81.09,53.9,272.13 }, { -1391.2,75.67,53.46,130.4 },
	{ -1371.61,-26.18,53.01,0.0 }, { -1643.74,-232.78,54.63,252.29 }, { -1656.27,-379.46,45.09,232.45 }, { -1591.38,-643.5,29.93,232.45 },
	{ -1486.49,-735.27,25.29,181.42 }, { -1423.37,-963.41,7.03,56.7 }, { -1277.8,-1149.11,6.08,113.39 }, { -1070.8,-1424.54,5.12,257.96 },
	{ -1069.67,-1250.98,5.49,119.06 }, { -1610.2,-812.21,9.81,138.9 }, { -2061.94,-455.86,11.44,320.32 }, { -2981.69,83.31,11.29,147.41 },
	{ -3045.4,111.55,11.32,320.32 }, { -2960.51,368.42,14.54,31.19 }, { -3052.28,599.99,7.11,289.14 }, { -3253.1,987.45,12.23,0.0 },
	{ -3236.9,1038.27,11.42,266.46 }, { -3156.21,1153.75,20.83,246.62 }, { -1819.34,785.21,137.68,223.94 }, { -1749.7,366.06,89.47,116.23 },
	{ -1194.9,322.62,70.48,17.01 }, { -1207.54,272.21,69.3,286.3 }, { -722.21,-76.25,37.31,243.78 }, { -475.64,-218.96,36.16,212.6 },
	{ -532.25,-270.6,34.98,110.56 }, { -465.2,-451.88,33.97,82.21 }, { -391.09,-456.15,30.72,127.56 }, { -357.4,-767.63,38.55,272.13 },
	{ -330.9,-935.02,30.85,68.04 }, { -27.99,-2547.6,5.78,53.86 }, { -140.18,-2506.08,5.76,53.86 }, { -168.21,-2583.56,5.76,0.0 },
	{ -219.34,-2488.65,5.76,87.88 }, { -340.93,-2430.9,5.76,138.9 }, { -434.24,-2441.94,5.76,232.45 }, { 124.19,-2898.73,5.76,0.0 },
	{ 237.55,-3315.73,5.56,201.26 }, { 150.76,-3184.91,5.63,178.59 }
}

Config.DismantleCategory = {
	["B"] = { "panto","prairie","rhapsody","blista","dilettante","emperor2","emperor","bfinjection","ingot","regina" },
	["B+"] = { "asbo","brioso","club","weevil","felon","felon2","jackal","oracle","zion","zion2","buccaneer","virgo","voodoo","bifta","rancherxl","bjxl","cavalcade","gresley","habanero","rocoto","primo","stratum","pigalle","peyote","manana","streiter" },
	["A"] = { "exemplar","windsor","windsor2","blade","clique","dominator","faction2","gauntlet","moonbeam","nightshade","sabregt2","tampa","rebel","baller","cavalcade2","fq2","huntley","landstalker","patriot","radi","xls","blista2","retinue","stingergt","surano","specter","sultan","schwarzer","schafter2","ruston","rapidgt","raiden","ninef","ninef2","omnis","massacro","jester","feltzer2","futo","carbonizzare" },
	["A+"] = { "voltic","sc1","sultanrs","tempesta","nero","nero2","reaper","gp1","infernus","bullet","banshee2","turismo2","retinue","mamba","infernus2","feltzer3","coquette2","futo2","zr350","tampa2","sugoi","sultan2","schlagen","penumbra","pariah","paragon","jester3","gb200","elegy","furoregt" },
	["S"] = { "zentorno","xa21","visione","vagner","vacca","turismor","t20","osiris","italigtb","entityxf","cheetah","autarch","sultan3","cypher","vectre","growler","comet6","jester4","euros","calico","neon","kuruma","issi7","italigto","komoda","elegy2","coquette4" },
	["S+"] = { "mazdarx72","rangerover","civictyper","subaruimpreza","corvettec7","ferrariitalia","mustang1969","vwtouareg","mercedesg65","bugattiatlantic","m8competition","audirs6","audir8","silvias15","camaro","mercedesamg63","dodgechargerrt69","skyliner342","astonmartindbs","panameramansory","lamborghinihuracanlw","lancerevolutionx","porsche911","jeepcherokee","dodgecharger1970","golfgti","subarubrz","nissangtr","mustangfast","golfmk7","lancerevolution9","shelbygt500","ferrari812","bmwm4gts","ferrarif12","bmwm5e34","toyotasupra2","escalade2021","fordmustang","mclarensenna","lamborghinihuracan","acuransx","toyotasupra","escaladegt900","bentleybacalar" }
}

Config.disPeds = {
	"ig_abigail","a_m_m_afriamer_01","ig_mp_agent14","csb_agent","ig_amandatownley","s_m_y_ammucity_01","u_m_y_antonb","g_m_m_armboss_01",
	"g_m_m_armgoon_01","g_m_m_armlieut_01","ig_ashley","s_m_m_autoshop_01","ig_money","g_m_y_ballaeast_01","g_f_y_ballas_01","g_m_y_ballasout_01",
	"s_m_y_barman_01","u_m_y_baygor","a_m_o_beach_01","ig_bestmen","a_f_y_bevhills_01","a_m_m_bevhills_02","u_m_m_bikehire_01","u_f_y_bikerchic",
	"mp_f_boatstaff_01","s_m_m_bouncer_01","ig_brad","ig_bride","u_m_y_burgerdrug_01","a_m_m_business_01","a_m_y_business_02","s_m_o_busker_01",
	"ig_car3guy2","cs_carbuyer","g_m_m_chiboss_01","g_m_m_chigoon_01","g_m_m_chigoon_02","u_f_y_comjane","ig_dale","ig_davenorton","s_m_y_dealer_01",
	"ig_denise","ig_devin","a_m_y_dhill_01","ig_dom","a_m_y_downtown_01","ig_dreyfuss"
}

Config.disWeapons = { "WEAPON_HEAVYPISTOL","WEAPON_SMG","WEAPON_ASSAULTSMG","WEAPON_APPISTOL","WEAPON_SPECIALCARBINE","WEAPON_PUMPSHOTGUN" }

Config.dismantleVehs = {
	"baller","jackal","mule","youga","mesa","nemesis","primo","biff","bison","seminole","zion2","landstalker","panto",
	"boxville2","premier","scrap","rhapsody","pcj","jester","superd","sentinel","bus","sentinel2","blazer2","asea",
	"regina","pounder","huntley","tornado","rubble","tribike","bjxl","patriot","ingot","serrano","fq2","bobcatxl",
	"journey","bfinjection","sanchez2","surfer2","caddy2","rebel2","bagger","dilettante","blista","hexer",
	"buffalo","emperor2","fugitive","rocoto","dukes","thrust","faggio2","double","camper","massacro","feltzer2",
	"sabregt","ninef2","banshee","infernus","bullet","coquette","phoenix","cavalcade","stratum","minivan","picador",
	"taco","glendale","intruder","ruffian","schafter2","asterope","mixer2","rumpo","exemplar","surfer","cavalcade2",
	"panto","prairie","rhapsody","blista","dilettante","emperor2","emperor","bfinjection","ingot","regina",
	"asbo","brioso","club","weevil","felon","felon2","jackal","oracle","zion","zion2","buccaneer","virgo",
	"voodoo","bifta","rancherxl","bjxl","cavalcade","gresley","habanero","rocoto","primo","stratum","pigalle",
	"peyote","manana","streiter",
	"exemplar","windsor","windsor2","blade","clique","dominator","faction2","gauntlet","moonbeam","nightshade",
	"sabregt2","tampa","rebel","baller","cavalcade2","fq2","huntley","landstalker","patriot","radi","xls","blista2",
	"retinue","stingergt","surano","specter","sultan","schwarzer","schafter2","ruston","rapidgt","raiden","ninef",
	"ninef2","omnis","massacro","jester","feltzer2","futo","carbonizzare",
	"voltic","sc1","sultanrs","tempesta","nero","nero2","reaper","gp1","infernus","bullet","banshee2","turismo2","retinue",
	"mamba","infernus2","feltzer3","coquette2","futo2","zr350","tampa2","sugoi","sultan2","schlagen","penumbra","pariah",
	"paragon","jester3","gb200","elegy","furoregt",
	"zentorno","xa21","visione","vagner","vacca","turismor","t20","osiris","italigtb","entityxf","cheetah","autarch","sultan3",
	"cypher","vectre","growler","comet6","jester4","euros","calico","neon","kuruma","issi7","italigto","komoda","elegy2","coquette4",
	"mazdarx72","rangerover","civictyper","subaruimpreza","corvettec7","ferrariitalia","mustang1969","vwtouareg",
	"mercedesg65","bugattiatlantic","m8competition","audirs6","audir8","silvias15","camaro","mercedesamg63",
	"dodgechargerrt69","skyliner342","astonmartindbs","panameramansory","lamborghinihuracanlw","lancerevolutionx",
	"porsche911","jeepcherokee","dodgecharger1970","golfgti","subarubrz","nissangtr","mustangfast","golfmk7",
	"lancerevolution9","shelbygt500","ferrari812","bmwm4gts","ferrarif12","bmwm5e34","toyotasupra2","escalade2021",
	"fordmustang","mclarensenna","lamborghinihuracan","acuransx","toyotasupra","escaladegt900","bentleybacalar"
}

Config.SETTINGS = {
	back_bone = 24816, x = 0.075, y = -0.15, z = -0.02, x_rotation = 0.0, y_rotation = 165.0, z_rotation = 0.0,
	compatable_weapon_hashes = {
		["w_me_bat"] = -1786099057, ["prop_ld_jerrycan_01"] = 883325847, ["w_ar_carbinerifle"] = -2084633992,
		["w_ar_carbineriflemk2"] = GetHashKey("WEAPON_CARBINERIFLE_Mk2") or 0, ["w_ar_assaultrifle"] = -1074790547, ["w_ar_specialcarbine"] = -1063057011,
		["w_ar_bullpuprifle"] = 2132975508, ["w_ar_advancedrifle"] = -1357824103, ["w_sb_microsmg"] = 324215364,
		["w_sb_assaultsmg"] = -270015777, ["w_sb_smg"] = 736523883, ["w_sb_smgmk2"] = GetHashKey("WEAPON_SMGMk2") or 0,
		["w_sb_gusenberg"] = 1627465347, ["w_sr_sniperrifle"] = 100416529, ["w_sg_assaultshotgun"] = -494615257,
		["w_sg_bullpupshotgun"] = -1654528753, ["w_sg_pumpshotgun"] = 487013001, ["w_ar_musket"] = -1466123874,
		["w_sg_heavyshotgun"] = GetHashKey("WEAPON_HEAVYSHOTGUN") or 0, ["w_lr_firework"] = 2138347493
	}
}

Config.tableList = {
	["tablecoke"] = { 
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "sulfuric", ["amount"] = 1 }, { ["item"] = "cokeseed", ["amount"] = 1 } }, ["needAmount"] = 1, ["item"] = "cocaine", ["itemAmount"] = 3 }
	},
	["tablemeth"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "saline", ["amount"] = 1 }, { ["item"] = "acetone", ["amount"] = 1 } }, ["needAmount"] = 1, ["item"] = "meth", ["itemAmount"] = 3 }
	},
	["tableweed"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "silk", ["amount"] = 1 }, { ["item"] = "weedleaf", ["amount"] = 1 } }, ["needAmount"] = 1, ["item"] = "joint", ["itemAmount"] = 3 }
	},
	["tablelean"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "codeine", ["amount"] = 1 }, { ["item"] = "amphetamine", ["amount"] = 1 } }, ["needAmount"] = 1, ["item"] = "lean", ["itemAmount"] = 3 }
	},
	["tableoxy"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "analgesic", ["amount"] = 1 }, { ["item"] = "ritmoneury", ["amount"] = 1 } }, ["needAmount"] = 1, ["item"] = "oxy", ["itemAmount"] = 3 }
	},
	["foodJuice"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 10, ["item"] = "foodjuice", ["itemAmount"] = 1 }
	}, 
	["foodBurger"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "tomato", ["amount"] = 2 }, { ["item"] = "bread", ["amount"] = 2 }, { ["item"] = "carne", ["amount"] = 1 }, { ["item"] = "ketchup", ["amount"] = 3 } }, ["needAmount"] = 1, ["item"] = "foodbox", ["itemAmount"] = 1 }
	},
	["foodBox"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 10, ["need"] = { { ["item"] = "foodburger", ["amount"] = 1 }, { ["item"] = "foodjuice", ["amount"] = 1 } }, ["needAmount"] = 1, ["item"] = "foodbox", ["itemAmount"] = 1 }
	},
	["milkBottle"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 10, ["need"] = "emptybottle", ["needAmount"] = 1,  ["item"] = "milkbottle", ["itemAmount"] = 1 }
	},
	["scanner"] = {
		[1] = { ["timer"] = 5, ["item"] = "sheetmetal", ["itemAmount"] = 1 }, [2] = { ["timer"] = 5, ["item"] = "roadsigns", ["itemAmount"] = 1 },
		[3] = { ["timer"] = 5, ["item"] = "syringe", ["itemAmount"] = 1 }, [4] = { ["timer"] = 5, ["item"] = "fishingrod", ["itemAmount"] = 1 },
		[5] = { ["timer"] = 5, ["item"] = "plate", ["itemAmount"] = 1 }, [6] = { ["timer"] = 5, ["item"] = "aluminum", ["itemAmount"] = 1 },
		[7] = { ["timer"] = 5, ["item"] = "copper", ["itemAmount"] = 1 }, [8] = { ["timer"] = 5, ["item"] = "lighter", ["itemAmount"] = 1 },
		[9] = { ["timer"] = 5, ["item"] = "battery", ["itemAmount"] = 1 }, [10] = { ["timer"] = 5, ["item"] = "metalcan", ["itemAmount"] = 1 }
	},
	["cemitery"] = {
		[1] = { ["timer"] = 5, ["item"] = "silk", ["itemAmount"] = 1 }, [2] = { ["timer"] = 5, ["item"] = "cotton", ["itemAmount"] = 1 },
		[3] = { ["timer"] = 5, ["item"] = "plaster", ["itemAmount"] = 1 }, [4] = { ["timer"] = 5, ["item"] = "pouch", ["itemAmount"] = 1 },
		[5] = { ["timer"] = 5, ["item"] = "switchblade", ["itemAmount"] = 1 }, [6] = { ["timer"] = 5, ["item"] = "joint", ["itemAmount"] = 1 },
		[7] = { ["timer"] = 5, ["item"] = "weedseed", ["itemAmount"] = 1 }, [8] = { ["timer"] = 5, ["item"] = "cokeseed", ["itemAmount"] = 1 },
		[9] = { ["timer"] = 5, ["item"] = "mushseed", ["itemAmount"] = 1 }, [10] = { ["timer"] = 5, ["item"] = "acetone", ["itemAmount"] = 1 },
		[11] = { ["timer"] = 5, ["item"] = "water", ["itemAmount"] = 1 }, [12] = { ["timer"] = 5, ["item"] = "copper", ["itemAmount"] = 1 },
		[13] = { ["timer"] = 5, ["item"] = "cigarette", ["itemAmount"] = 1 }, [14] = { ["timer"] = 5, ["item"] = "lighter", ["itemAmount"] = 1 },
		[15] = { ["timer"] = 5, ["item"] = "dollars", ["itemAmount"] = 1 }, [16] = { ["timer"] = 5, ["item"] = "elastic", ["itemAmount"] = 1 },
		[17] = { ["timer"] = 5, ["item"] = "rose", ["itemAmount"] = 1 }, [18] = { ["timer"] = 5, ["item"] = "teddy", ["itemAmount"] = 1 },
		[19] = { ["timer"] = 5, ["item"] = "binoculars", ["itemAmount"] = 1 }, [20] = { ["timer"] = 5, ["item"] = "camera", ["itemAmount"] = 1 },
		[21] = { ["timer"] = 5, ["item"] = "silverring", ["itemAmount"] = 1 }, [22] = { ["timer"] = 5, ["item"] = "goldring", ["itemAmount"] = 1 },
		[23] = { ["timer"] = 5, ["item"] = "silvercoin", ["itemAmount"] = 1 }, [24] = { ["timer"] = 5, ["item"] = "goldcoin", ["itemAmount"] = 1 },
		[25] = { ["timer"] = 5, ["item"] = "watch", ["itemAmount"] = 1 }, [26] = { ["timer"] = 5, ["item"] = "bracelet", ["itemAmount"] = 1 },
		[27] = { ["timer"] = 5, ["item"] = "dices", ["itemAmount"] = 1 }, [28] = { ["timer"] = 5, ["item"] = "cup", ["itemAmount"] = 1 },
		[30] = { ["timer"] = 5, ["item"] = "card01", ["itemAmount"] = 1 }, [31] = { ["timer"] = 5, ["item"] = "card04", ["itemAmount"] = 1 },
		[32] = { ["timer"] = 5, ["item"] = "card05", ["itemAmount"] = 1 }, [29] = { ["timer"] = 5, ["item"] = "slipper", ["itemAmount"] = 1 }
	},
	["fishfillet"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 20, ["need"] = "fishfillet", ["needAmount"] = 1, ["item"] = "cookedfishfillet", ["itemAmount"] = 1 }
	},
	["marshmallow"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 20, ["need"] = "sugar", ["needAmount"] = 4, ["item"] = "marshmallow", ["itemAmount"] = 1 }
	},
	["animalmeat"] = {
		["anim"] = { "anim@amb@business@coc@coc_unpack_cut@","fullcut_cycle_v6_cokecutter" },
		[1] = { ["timer"] = 20, ["need"] = "meat", ["needAmount"] = 1,  ["item"] = "cookedmeat", ["itemAmount"] = 1 }
	},
	["emptybottle"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 3, ["need"] = "emptybottle", ["needAmount"] = 1,  ["item"] = "water", ["itemAmount"] = 1 }
	},
	["dollars100"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 10, ["need"] = "dollarsroll", ["needAmount"] = 100, ["item"] = "dollars100", ["itemAmount"] = 1 }
	},
	["dollars500"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 10, ["need"] = "dollarsroll", ["needAmount"] = 500, ["item"] = "dollars500", ["itemAmount"] = 1 }
	},
	["dollars1000"] = {
		["anim"] = { "amb@prop_human_parking_meter@female@idle_a","idle_a_female" },
		[1] = { ["timer"] = 10, ["need"] = "dollarsroll", ["needAmount"] = 1000, ["item"] = "dollars1000", ["itemAmount"] = 1 }
	}
}

Config.stealItens = {
	[1] = { ["item"] = "pendrive", ["min"] = 1, ["max"] = 1, ["rand"] = 150 }, [2] = { ["item"] = "slipper", ["min"] = 1, ["max"] = 2, ["rand"] = 225 },
	[3] = { ["item"] = "soap", ["min"] = 1, ["max"] = 2, ["rand"] = 225 }, [4] = { ["item"] = "pliers", ["min"] = 1, ["max"] = 2, ["rand"] = 225 },
	[5] = { ["item"] = "deck", ["min"] = 1, ["max"] = 2, ["rand"] = 225 }, [6] = { ["item"] = "floppy", ["min"] = 2, ["max"] = 3, ["rand"] = 225 },
	[7] = { ["item"] = "domino", ["min"] = 2, ["max"] = 3, ["rand"] = 225 }, [8] = { ["item"] = "brush", ["min"] = 1, ["max"] = 4, ["rand"] = 225 },
	[9] = { ["item"] = "rimel", ["min"] = 2, ["max"] = 4, ["rand"] = 225 }, [10] = { ["item"] = "sneakers", ["min"] = 1, ["max"] = 2, ["rand"] = 225 },
	[11] = { ["item"] = "dices", ["min"] = 2, ["max"] = 4, ["rand"] = 225 }, [12] = { ["item"] = "spray04", ["min"] = 2, ["max"] = 3, ["rand"] = 225 },
	[13] = { ["item"] = "spray03", ["min"] = 2, ["max"] = 3, ["rand"] = 225 }, [14] = { ["item"] = "spray02", ["min"] = 2, ["max"] = 3, ["rand"] = 225 },
	[15] = { ["item"] = "spray01", ["min"] = 2, ["max"] = 3, ["rand"] = 225 }, [16] = { ["item"] = "bracelet", ["min"] = 2, ["max"] = 4, ["rand"] = 200 },
	[17] = { ["item"] = "xbox", ["min"] = 1, ["max"] = 2, ["rand"] = 200 }, [18] = { ["item"] = "playstation", ["min"] = 1, ["max"] = 2, ["rand"] = 200 },
	[19] = { ["item"] = "watch", ["min"] = 2, ["max"] = 3, ["rand"] = 200 }, [20] = { ["item"] = "goldcoin", ["min"] = 4, ["max"] = 6, ["rand"] = 175 },
	[21] = { ["item"] = "silvercoin", ["min"] = 4, ["max"] = 8, ["rand"] = 175 }, [22] = { ["item"] = "goldring", ["min"] = 1, ["max"] = 2, ["rand"] = 175 },
	[23] = { ["item"] = "silverring", ["min"] = 1, ["max"] = 2, ["rand"] = 175 }, [24] = { ["item"] = "oxy", ["min"] = 1, ["max"] = 2, ["rand"] = 200 },
	[25] = { ["item"] = "analgesic", ["min"] = 1, ["max"] = 1, ["rand"] = 200 }, [26] = { ["item"] = "firecracker", ["min"] = 1, ["max"] = 2, ["rand"] = 200 },
	[27] = { ["item"] = "pager", ["min"] = 1, ["max"] = 1, ["rand"] = 150 }, [28] = { ["item"] = "GADGET_PARACHUTE", ["min"] = 1, ["max"] = 1, ["rand"] = 175 },
	[29] = { ["item"] = "WEAPON_SNSPISTOL", ["min"] = 1, ["max"] = 1, ["rand"] = 50 }, [30] = { ["item"] = "WEAPON_WRENCH", ["min"] = 1, ["max"] = 1, ["rand"] = 125 },
	[31] = { ["item"] = "WEAPON_POOLCUE", ["min"] = 1, ["max"] = 1, ["rand"] = 125 }, [32] = { ["item"] = "WEAPON_BAT", ["min"] = 1, ["max"] = 1, ["rand"] = 125 },
	[33] = { ["item"] = "notebook", ["min"] = 1, ["max"] = 1, ["rand"] = 75 }, [34] = { ["item"] = "camera", ["min"] = 1, ["max"] = 1, ["rand"] = 175 },
	[35] = { ["item"] = "binoculars", ["min"] = 1, ["max"] = 1, ["rand"] = 175 }, [36] = { ["item"] = "hennessy", ["min"] = 1, ["max"] = 3, ["rand"] = 225 },
	[37] = { ["item"] = "dewars", ["min"] = 1, ["max"] = 3, ["rand"] = 225 }, [38] = { ["item"] = "teddy", ["min"] = 1, ["max"] = 1, ["rand"] = 225 },
	[39] = { ["item"] = "chocolate", ["min"] = 1, ["max"] = 3, ["rand"] = 225 }, [40] = { ["item"] = "lighter", ["min"] = 1, ["max"] = 1, ["rand"] = 225 },
	[41] = { ["item"] = "divingsuit", ["min"] = 1, ["max"] = 1, ["rand"] = 175 }, [42] = { ["item"] = "cellphone", ["min"] = 1, ["max"] = 1, ["rand"] = 150 },
	[43] = { ["item"] = "tyres", ["min"] = 1, ["max"] = 1, ["rand"] = 175 }, [44] = { ["item"] = "notepad", ["min"] = 1, ["max"] = 5, ["rand"] = 225 },
	[45] = { ["item"] = "brokenpick", ["min"] = 1, ["max"] = 3, ["rand"] = 175 }, [46] = { ["item"] = "plate", ["min"] = 1, ["max"] = 1, ["rand"] = 175 },
	[47] = { ["item"] = "emptybottle", ["min"] = 2, ["max"] = 5, ["rand"] = 225 }, [48] = { ["item"] = "bait", ["min"] = 1, ["max"] = 6, ["rand"] = 225 },
	[49] = { ["item"] = "switchblade", ["min"] = 1, ["max"] = 1, ["rand"] = 175 }, [50] = { ["item"] = "card01", ["min"] = 1, ["max"] = 1, ["rand"] = 200 },
	[51] = { ["item"] = "card02", ["min"] = 1, ["max"] = 1, ["rand"] = 200 }
}

Config.lootItens = {
	["Medic"] = {
		["null"] = 75, ["cooldown"] = 3600,
		["list"] = {
			[1] = { ["item"] = "alcohol", ["min"] = 1, ["max"] = 4 }, [2] = { ["item"] = "syringe", ["min"] = 1, ["max"] = 4 },
			[3] = { ["item"] = "codeine", ["min"] = 1, ["max"] = 4 }, [4] = { ["item"] = "amphetamine", ["min"] = 1, ["max"] = 4 },
			[5] = { ["item"] = "acetone", ["min"] = 1, ["max"] = 4 }, [6] = { ["item"] = "adrenaline", ["min"] = 1, ["max"] = 4 },
			[7] = { ["item"] = "cotton", ["min"] = 1, ["max"] = 4 }, [8] = { ["item"] = "plaster", ["min"] = 1, ["max"] = 4 },
			[9] = { ["item"] = "saline", ["min"] = 1, ["max"] = 4 }, [10] = { ["item"] = "sulfuric", ["min"] = 1, ["max"] = 4 },
			[11] = { ["item"] = "analgesic", ["min"] = 1, ["max"] = 4 }
		}
	},
	["Weapons"] = {
		["null"] = 50, ["cooldown"] = 7200,
		["list"] = {
			[1] = { ["item"] = "roadsigns", ["min"] = 1, ["max"] = 4 }, [2] = { ["item"] = "techtrash", ["min"] = 1, ["max"] = 4 },
			[3] = { ["item"] = "pistolbody", ["min"] = 2, ["max"] = 4 }, [4] = { ["item"] = "smgbody", ["min"] = 1, ["max"] = 3 },
			[5] = { ["item"] = "riflebody", ["min"] = 1, ["max"] = 2 }, [6] = { ["item"] = "sheetmetal", ["min"] = 1, ["max"] = 4 },
			[7] = { ["item"] = "explosives", ["min"] = 1, ["max"] = 4 }, [8] = { ["item"] = "aluminum", ["min"] = 2, ["max"] = 6 },
			[9] = { ["item"] = "copper", ["min"] = 2, ["max"] = 6 }, [10] = { ["item"] = "nitro", ["min"] = 1, ["max"] = 4 }
		}
	},
	["Supplies"] = {
		["null"] = 75, ["cooldown"] = 3600,
		["list"] = {
			[1] = { ["item"] = "tarp", ["min"] = 4, ["max"] = 4 }, [2] = { ["item"] = "sheetmetal", ["min"] = 4, ["max"] = 4 },
			[3] = { ["item"] = "roadsigns", ["min"] = 4, ["max"] = 4 }, [4] = { ["item"] = "leather", ["min"] = 4, ["max"] = 4 },
			[5] = { ["item"] = "animalfat", ["min"] = 4, ["max"] = 4 }, [6] = { ["item"] = "cotton", ["min"] = 4, ["max"] = 4 },
			[7] = { ["item"] = "plaster", ["min"] = 4, ["max"] = 4 }, [8] = { ["item"] = "sulfuric", ["min"] = 4, ["max"] = 4 },
			[9] = { ["item"] = "saline", ["min"] = 4, ["max"] = 4 }, [10] = { ["item"] = "alcohol", ["min"] = 4, ["max"] = 4 },
			[11] = { ["item"] = "syringe", ["min"] = 4, ["max"] = 4 }, [12] = { ["item"] = "card01", ["min"] = 1, ["max"] = 1 },
			[13] = { ["item"] = "weedseed", ["min"] = 4, ["max"] = 4 }, [14] = { ["item"] = "cokeseed", ["min"] = 4, ["max"] = 4 },
			[15] = { ["item"] = "mushseed", ["min"] = 4, ["max"] = 4 }, [16] = { ["item"] = "heroine", ["min"] = 4, ["max"] = 4 },
			[17] = { ["item"] = "silk", ["min"] = 4, ["max"] = 4 }, [18] = { ["item"] = "fertilizer", ["min"] = 4, ["max"] = 4 }
		}
	}
}

Config.stealpedsList = {
	{ item = "notepad", min = 1, max = 5 }, { item = "mouse", min = 1, max = 1 }, { item = "silverring", min = 1, max = 1 },
	{ item = "goldring", min = 1, max = 1 }, { item = "watch", min = 1, max = 2 }, { item = "ominitrix", min = 1, max = 1 },
	{ item = "bracelet", min = 1, max = 1 }, { item = "spray01", min = 1, max = 2 }, { item = "spray02", min = 1, max = 2 },
	{ item = "spray03", min = 1, max = 2 }, { item = "spray04", min = 1, max = 2 }, { item = "dices", min = 1, max = 2 },
	{ item = "dish", min = 1, max = 3 }, { item = "WEAPON_SHOES", min = 1, max = 2 }, { item = "rimel", min = 1, max = 3 },
	{ item = "blender", min = 1, max = 1 }, { item = "switch", min = 1, max = 3 }, { item = "brush", min = 1, max = 2 },
	{ item = "domino", min = 1, max = 3 }, { item = "floppy", min = 1, max = 4 }, { item = "deck", min = 1, max = 2 },
	{ item = "pliers", min = 1, max = 2 }, { item = "slipper", min = 1, max = 1 }, { item = "soap", min = 1, max = 1 },
	{ item = "dollars", min = 425, max = 525 }, { item = "card01", min = 1, max = 1 }, { item = "card02", min = 1, max = 1 },
	{ item = "card03", min = 1, max = 1 }, { item = "card04", min = 1, max = 1 }, { item = "card05", min = 1, max = 1 }
}

Config.favelasCds = {
	{1506.14,-2473.23,72.62},
    {1273.81,-124.82,87.62},
    {1428.04,-768.9,73.25},
	{-3122.04,1790.39,22.02},
    {-3091.58,1423.89,33.38}
}

Config.drugsList = {
	{ item = "cocaine", priceMin = 300, priceMax = 550, randMin = 2, randMax = 5 },
	{ item = "meth", priceMin = 300, priceMax = 550, randMin = 2, randMax = 5 },
	{ item = "joint", priceMin = 300, priceMax = 550, randMin = 2, randMax = 5 },
	{ item = "oxy", priceMin = 300, priceMax = 550, randMin = 2, randMax = 5 },
	{ item = "lean", priceMin = 300, priceMax = 550, randMin = 2, randMax = 5 },
}

Config.chestCoords = {
	{ "Police",-422.24,1084.99,327.68,"1" },
	{ "Mechanic",950.58,-969.12,39.75,"1" },
	{ "Verdes",-137.03,-1608.34,35.03,"1" }, 
 	{ "Pretos",1403.25,1152.32,114.33,"1" },
	{ "Azul",-576.21,291.37,79.18,"1" },
	{ "Laranjas",93.13,-1291.42,29.2,"1" },
	{ "Roxos",106.87,-1983.03,20.96,"1" },
	{ "Paramedic",-439.25,-319.29,34.91,"1" },
}

Config.chestInfos = {
	["1"] = { { event = "chest:openSystem", label = "Abrir baú", tunnel = "shop" } },
	["2"] = { { event = "chest:openSystem", label = "Bandeja", tunnel = "shop" } }
}

Config.noStore = {
	["cheese"] = true, ["foodburger"] = true, ["foodjuice"] = true, ["foodbox"] = true,
	["octopus"] = true, ["shrimp"] = true, ["carp"] = true, ["codfish"] = true,
	["catfish"] = true, ["goldenfish"] = true, ["horsefish"] = true, ["tilapia"] = true,
	["pacu"] = true, ["pirarucu"] = true, ["tambaqui"] = true, ["energetic"] = true,
	["milkbottle"] = true, ["water"] = true, ["coffee"] = true, ["cola"] = true,
	["tacos"] = true, ["fries"] = true, ["soda"] = true, ["orange"] = true,
	["apple"] = true, ["strawberry"] = true, ["coffee2"] = true, ["grape"] = true,
	["tange"] = true, ["banana"] = true, ["passion"] = true, ["tomato"] = true,
	["mushroom"] = true, ["orangejuice"] = true, ["tangejuice"] = true, ["grapejuice"] = true,
	["strawberryjuice"] = true, ["bananajuice"] = true, ["passionjuice"] = true, ["bread"] = true,
	["ketchup"] = true, ["cannedsoup"] = true, ["canofbeans"] = true, ["meat"] = true,
	["fishfillet"] = true, ["marshmallow"] = true, ["cookedfishfillet"] = true, ["cookedmeat"] = true,
	["hamburger"] = true, ["hamburger2"] = true, ["pizza"] = true, ["pizza2"] = true,
	["hotdog"] = true, ["donut"] = true, ["chocolate"] = true, ["sandwich"] = true,
	["absolut"] = true, ["chandon"] = true, ["dewars"] = true, ["hennessy"] = true,
	["nigirizushi"] = true, ["sushi"] = true, ["cupcake"] = true, ["milkshake"] = true,
	["cappuccino"] = true
}

Config.shopList = {
	{ -551.1,-191.07,38.22,"Identity",false }, { -553.3,-192.34,38.22,"Identity",false }, { -544.33,-185.59,52.2,"Identity2",false },
	{ 25.75,-1345.83,29.49,"Departament",true }, { 2556.48,382.09,108.61,"Departament",true }, { 1164.82,-323.63,69.2,"Departament",true },
	{ -706.16,-914.55,19.21,"Departament",true }, { -47.39,-1758.63,29.42,"Departament",true }, { 373.94,326.99,103.56,"Departament",true },
	{ -3243.03,1001.33,12.82,"Departament",true }, { 1729.3,6415.39,35.03,"Departament",true }, { 547.9,2670.4,42.16,"Departament",true },
	{ 1960.66,3741.37,32.33,"Departament",true }, { 2677.97,3280.83,55.23,"Departament",true }, { 1697.35,4923.46,42.06,"Departament",true },
	{ -1819.55,793.51,138.08,"Departament",true }, { 1392.03,3606.1,34.98,"Departament",true }, { -2966.41,391.59,15.05,"Departament",true },
	{ -3040.18,585.49,7.9,"Departament",true }, { 1134.33,-983.09,46.4,"Departament",true }, { 1165.26,2710.79,38.15,"Departament",true },
	{ -1486.77,-377.56,40.15,"Departament",true }, { -1221.42,-907.91,12.32,"Departament",true },
	{ 1692.28,3760.94,34.69,"Ammunation",false }, { 253.79,-50.5,69.94,"Ammunation",false }, { 842.41,-1035.28,28.19,"Ammunation",false },
	{ -331.62,6084.93,31.46,"Ammunation",false }, { -662.29,-933.62,21.82,"Ammunation",false }, { -1304.17,-394.62,36.7,"Ammunation",false },
	{ -1118.95,2699.73,18.55,"Ammunation",false }, { 2567.98,292.65,108.73,"Ammunation",false }, { -3173.51,1088.38,20.84,"Ammunation",false },
	{ 22.59,-1105.54,29.79,"Ammunation",false }, { 810.22,-2158.99,29.62,"Ammunation",false },
	{ -172.87,6381.21,31.48,"Pharmacy",false }, { 1690.07,3581.68,35.62,"Pharmacy",false }, { 326.5,-1074.43,29.47,"Pharmacy",false },
	{ 114.62,-5.3,67.82,"Pharmacy",false }, {-452.05,-324.4,34.91,"Paramedic",false }, { 1822.70,3686.64,34.26,"Paramedic",false },
	{ -254.64,6326.95,32.82,"Paramedic",false }, { -424.32,1083.17,327.68,"Police",false }, {-323.34,-146.58,39.01,"Bennys",false},
	{-1410.09,-439.45,35.91,"Hayes",false},
	{ -428.57,-1728.35,19.78,"Recycle",false }, { 180.55,2793.45,45.65,"Recycle",false }, { -195.79,6264.95,31.49,"Recycle",false },
	{ -622.45,-229.83,38.05,"Miners",false }, {-1194.88,-894.07,13.88,"Burguershot",false}, { -1816.64,-1193.73,14.31,"Fishing",false },
	{ 1523.69,3782.48,34.51,"Fishing2",true }, { -695.56,5802.12,17.32,"Hunting",false }, { -679.13,5839.52,17.32,"Hunting2",false },
	{728.27,-1068.9,28.31,"credential",false}, { 707.39,-966.96,30.41,"Criminal",false }, { 716.34,-961.59,30.4,"Criminal2",false },
	{ 711.47,-969.85,30.4,"Criminal3",false }, { 713.21,-972.05,30.4,"Criminal4",false },
	{ 563.19,2752.92,42.87,"Petz",false }, { -307.63,-164.17,40.42,"Imoveis",false }, { 1655.77,4874.38,42.04,"Imoveis",false },
	{ -1082.25,-247.52,37.76,"Premium",false }, {-657.29,-857.64,24.5,"Eletronicos",false}, {60.88,-1741.95,29.28,"MegaMall",false},
	{ 273.83,-1253.46,28.29,"Fuel",false}, { 2680.90,3266.40,54.39,"Fuel",false}, { -2104.53,-311.01,12.16,"Fuel",false},
	{ -2551.39,2327.11,32.24,"Fuel",false}, { 186.97,6606.21,31.06,"Fuel",false}, { 818.99,-1026.24,25.44,"Fuel",false},
	{ 1207.07,-1398.16,34.39,"Fuel",false}, { 1178.97,-339.54,68.37,"Fuel",false}, { 629.64,263.84,102.27,"Fuel",false},
	{ 2588.41,358.56,107.66,"Fuel",false}, { 174.99,-1568.44,28.33,"Fuel",false}, { -329.81,-1471.63,29.73,"Fuel",false},
	{ 1786.08,3329.86,40.42,"Fuel",false}, { 50.31,2778.54,57.05,"Fuel",false}, { 264.98,2607.18,43.99,"Fuel",false},
	{ 1035.45,2674.44,38.71,"Fuel",false}, { 1209.59,2658.36,36.9,"Fuel",false}, { 2539.8,2594.81,36.96,"Fuel",false},
	{ 2001.55,3772.21,31.4,"Fuel",false}, { 1684.6,4931.66,41.23,"Fuel",false}, { 1705.74,6414.61,31.77,"Fuel",false},
	{ -97.06,6416.77,30.65,"Fuel",false}, { -1808.71,799.96,137.69,"Fuel",false}, { -1438.07,-268.69,45.41,"Fuel",false},
	{ -732.64,-932.51,18.22,"Fuel",false}, { -532.28,-1212.71,17.33,"Fuel",false}, { -72.03,-1765.1,28.53,"Fuel",false}
}

Config.shopInfos = {
	["1"] = { { event = "shops:openSystem", label = "Abrir", tunnel = "shop" }, { event = "crafting:ammunationStore", label = "Criar", tunnel = "shop" } },
	["2"] = { { event = "shops:openSystem", label = "Abrir", tunnel = "shop" } }
}

Config.shops = {
	["weedShop"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["silk"] = 3 } },
	["Lesterilegal"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["notepad"] = 3, ["keyboard"] = 30, ["mouse"] = 55, ["watch"] = 30, ["playstation"] = 55, ["xbox"] = 95, ["legos"] = 3, ["ominitrix"] = 30, ["bracelet"] = 55, ["dildo"] = 95, ["alicate"] = 3 } },
	["Ilegal"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["silk"] = 3, ["weedseed"] = 30, ["cokeseed"] = 55, ["mushseed"] = 95 } },
	["lixodp"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["notepad"] = 5, ["keyboard"] = 5, ["mouse"] = 5, ["watch"] = 5, ["playstation"] = 5, ["xbox"] = 5, ["legos"] = 5, ["ominitrix"] = 5, ["bracelet"] = 5, ["dildo"] = 5, ["alicate"] = 5 } },
	["Fuel"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["WEAPON_PETROLCAN_AMMO"] = 1, ["WEAPON_PETROLCAN"] = 500 } },
	["maconhapub"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["bucket"] = 30, ["compost"] = 55, ["cannabisseed"] = 95 } },
	["credential"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["credential"] = 500 } },
	["Imoveis"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["contract1"] = 125000, ["contract2"] = 300000, ["contract3"] = 75000, ["contract4"] = 175000, ["contract5"] = 125000, ["contract6"] = 250000, ["contract7"] = 75000, ["contract8"] = 250000, ["contract9"] = 175000, ["contract10"] = 100000 } },
	["Colheita"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["tomato"] = 40, ["banana"] = 80, ["passion"] = 60, ["grape"] = 75, ["tange"] = 80, ["orange"] = 40, ["apple"] = 55, ["strawberry"] = 100 } },
	["Identity"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["identity"] = 500 } },
	["Identity2"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["fidentity"] = 10000 } },
	["Petz"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["rottweiler"] = 25000, ["husky"] = 25000, ["shepherd"] = 25000, ["retriever"] = 25000, ["poodle"] = 25000, ["pug"] = 25000, ["westy"] = 25000, ["cat"] = 25000 } },
	["Departament"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["notepad"] = 10, ["energetic"] = 200, ["emptybottle"] = 30, ["cigarette"] = 10, ["lighter"] = 200, ["chocolate"] = 15, ["coffee"] = 100, ["sandwich"] = 100, ["water"] = 100, ["backpack"] = 5000 } },
	["MegaMall"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["teddy"] = 75, ["WEAPON_BRICK"] = 25, ["postit"] = 20, ["rope"] = 1000, ["emptybottle"] = 50, ["cigarette"] = 20, ["lighter"] = 200, ["rose"] = 50, ["silk"] = 3, ["firecracker"] = 300, ["campfire"] = 3000, ["chair01"] = 500, ["tyres"] = 500, ["toolbox"] = 1000 } },
	["MegaMall2"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["teddy"] = 75, ["WEAPON_BRICK"] = 25, ["postit"] = 20, ["rope"] = 2500, ["emptybottle"] = 50, ["cigarette"] = 20, ["lighter"] = 200, ["rose"] = 50, ["silk"] = 3, ["firecracker"] = 300, ["campfire"] = 3000, ["chair01"] = 500 } },
	["Eletronicos"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["radio"] = 2000, ["cellphone"] = 2000, ["vape"] = 3500 } },
	["hk"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["WEAPON_SNSPISTOL"] = 30000 } },
	["Bennys"] = { ["mode"] = "Buy", ["type"] = "Cash", ["perm"] = "Bennys", ["list"] = { ["tyres"] = 225, ["toolbox"] = 625, ["advtoolbox"] = 1525, ["WEAPON_CROWBAR"] = 725, ["WEAPON_WRENCH"] = 725 } },
	["Hayes"] = { ["mode"] = "Buy", ["type"] = "Cash", ["perm"] = "Hayes", ["list"] = { ["tyres"] = 225, ["toolbox"] = 625, ["advtoolbox"] = 1525, ["WEAPON_CROWBAR"] = 725, ["WEAPON_WRENCH"] = 725 } },
	["Weapons"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["pistolbody"] = 425, ["smgbody"] = 525, ["riflebody"] = 625 } },
	["Oxy"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["oxy"] = 35 } },
	["Pharmacy"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["analgesic"] = 125, ["gauze"] = 450, ["bandage"] = 500 } },
	["Paramedic"] = { ["mode"] = "Buy", ["type"] = "Cash", ["perm"] = "Paramedic", ["list"] = { ["badge02"] = 10, ["gauze"] = 70, ["bandage"] = 100, ["medkit"] = 150, ["adrenaline"] = 300, ["gdtkit"] = 20, ["analgesic"] = 20, ["sinkalmy"] = 325, ["ritmoneury"] = 425, ["wheelchair"] = 250, ["medicbag"] = 100, ["barrier"] = 50, ["syringe"] = 10, ["syringe01"] = 10, ["syringe02"] = 10, ["syringe03"] = 10, ["syringe04"] = 10 } },
	["Ammunation"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["GADGET_PARACHUTE"] = 2000, ["WEAPON_HATCHET"] = 4000, ["WEAPON_BAT"] = 4000, ["WEAPON_BATTLEAXE"] = 4000, ["WEAPON_GOLFCLUB"] = 4000, ["WEAPON_HAMMER"] = 4000, ["WEAPON_MACHETE"] = 4000, ["WEAPON_POOLCUE"] = 4000, ["WEAPON_STONE_HATCHET"] = 4000, ["WEAPON_KNUCKLE"] = 1000, ["WEAPON_FLASHLIGHT"] = 1000, ["WEAPON_WRENCH"] = 2000, ["WEAPON_CROWBAR"] = 2000 } },
	["Premium"] = { ["mode"] = "Buy", ["type"] = "Premium", ["list"] = { ["chip"] = 25, ["premium"] = 75, ["premiumplate"] = 50, ["newgarage"] = 30, ["newchars"] = 50, ["namechange"] = 50, ["rottweiler"] = 25, ["husky"] = 25, ["shepherd"] = 25, ["retriever"] = 25, ["poodle"] = 25, ["pug"] = 25, ["westy"] = 25, ["cat"] = 25 } },
	["Fishing"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["octopus"] = 20, ["shrimp"] = 20, ["carp"] = 18, ["horsefish"] = 18, ["tilapia"] = 20, ["codfish"] = 22, ["catfish"] = 22, ["goldenfish"] = 24, ["pirarucu"] = 24, ["pacu"] = 24, ["tambaqui"] = 24 } },
	["Fishing2"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["bait"] = 5, ["fishingrod"] = 725 } },
	["Burguershot"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["hamburger2"] = 500, ["hamburger3"] = 500, ["hamburger4"] = 500, ["hamburger5"] = 500, ["orangejuice"] = 500, ["bananajuice"] = 500, ["strawberryjuice"] = 500, ["grapejuice"] = 500 } },
	["Hunting2"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["switchblade"] = 525, ["WEAPON_MUSKET"] = 30000, ["WEAPON_MUSKET_AMMO"] = 7 } },
	["Hunting"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["meat"] = 175, ["animalpelt"] = 250, ["coffee2"] = 6, ["animalfat"] = 150, ["leather"] = 25, ["wheat"] = 15, ["tomato"] = 40, ["banana"] = 80, ["passion"] = 60, ["grape"] = 75, ["tange"] = 80, ["orange"] = 40, ["apple"] = 55, ["strawberry"] = 100 } },
	["Recycle"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["notepad"] = 5, ["plastic"] = 10, ["glass"] = 10, ["rubber"] = 10, ["aluminum"] = 15, ["copper"] = 15, ["radio"] = 485, ["rope"] = 435, ["cellphone"] = 325, ["binoculars"] = 135, ["emptybottle"] = 15, ["switchblade"] = 215, ["camera"] = 135, ["vape"] = 2375, ["rose"] = 15, ["lighter"] = 75, ["teddy"] = 35, ["tyres"] = 100, ["bait"] = 2, ["firecracker"] = 50, ["fishingrod"] = 365, ["silvercoin"] = 10, ["goldcoin"] = 20, ["techtrash"] = 60, ["tarp"] = 20, ["sheetmetal"] = 20, ["roadsigns"] = 20, ["explosives"] = 30, ["codeine"] = 15, ["amphetamine"] = 20, ["acetone"] = 15, ["cotton"] = 20, ["plaster"] = 15, ["sulfuric"] = 12, ["saline"] = 20, ["alcohol"] = 15, ["pistolbody"] = 425, ["smgbody"] = 525, ["riflebody"] = 625 } },
	["Miners"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["emerald"] = 85, ["diamond"] = 75, ["ruby"] = 55, ["sapphire"] = 45, ["amethyst"] = 35, ["amber"] = 25, ["turquoise"] = 15 } },
	["coffeeMachine"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["coffee"] = 200 } },
	["sodaMachine"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["cola"] = 150, ["soda"] = 150 } },
	["donutMachine"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["donut"] = 150, ["chocolate"] = 150 } },
	["burgerMachine"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["hamburger"] = 150 } },
	["hotdogMachine"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["hotdog"] = 150 } },
	["Chihuahua"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["hotdog"] = 150, ["hamburger"] = 150, ["coffee"] = 150, ["cola"] = 150, ["soda"] = 150 } },
	["waterMachine"] = { ["mode"] = "Buy", ["type"] = "Cash", ["list"] = { ["water"] = 150 } },
	["Police"] = { ["mode"] = "Buy", ["type"] = "Cash", ["perm"] = "Police", ["list"] = { ["vest"] = 100, ["gsrkit"] = 50, ["gdtkit"] = 30, ["barrier"] = 50, ["handcuff"] = 50, ["attachsFlashlight"] = 300, ["attachsCrosshair"] = 300, ["attachsSilencer"] = 300, ["attachsMagazine"] = 300, ["attachsGrip"] = 300, ["WEAPON_SMG"] = 300, ["WEAPON_PUMPSHOTGUN"] = 300, ["WEAPON_CARBINERIFLE"] = 300, ["WEAPON_SMOKEGRENADE"] = 75, ["WEAPON_CARBINERIFLE_MK2"] = 300, ["WEAPON_STUNGUN"] = 150, ["WEAPON_COMBATPISTOL"] = 300, ["WEAPON_HEAVYPISTOL"] = 300, ["WEAPON_NIGHTSTICK"] = 50, ["WEAPON_PISTOL_AMMO"] = 2, ["WEAPON_SMG_AMMO"] = 2, ["WEAPON_RIFLE_AMMO"] = 2, ["WEAPON_SHOTGUN_AMMO"] = 2, ["badge07"] = 5 } },
	["Criminal"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["keyboard"] = 45, ["mouse"] = 45, ["playstation"] = 50, ["xbox"] = 50, ["dish"] = 45, ["pan"] = 70, ["fan"] = 45, ["blender"] = 45, ["switch"] = 20, ["cup"] = 70, ["lampshade"] = 60 } },
	["Criminal2"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["silverring"] = 45, ["goldring"] = 70, ["watch"] = 50, ["bracelet"] = 50, ["dildo"] = 45, ["spray01"] = 45, ["spray02"] = 45, ["spray03"] = 45, ["spray04"] = 45, ["slipper"] = 40, ["rimel"] = 45, ["brush"] = 45, ["soap"] = 40 } },
	["Criminal3"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["eraser"] = 40, ["legos"] = 45, ["ominitrix"] = 45, ["dices"] = 20, ["domino"] = 35, ["floppy"] = 30, ["horseshoe"] = 45, ["deck"] = 40 } },
	["Criminal4"] = { ["mode"] = "Sell", ["type"] = "Cash", ["list"] = { ["goldbar"] = 450, ["pliers"] = 40, ["pager"] = 110, ["card01"] = 275, ["card02"] = 275, ["card03"] = 300, ["card04"] = 225, ["card05"] = 315, ["pendrive"] = 275 } }
}

Config.nameMale = { "James","John","Robert","Michael","William","David","Richard","Charles","Joseph","Thomas","Christopher","Daniel","Paul","Mark","Donald","George","Kenneth","Steven","Edward","Brian","Ronald","Anthony","Kevin","Jason","Matthew","Gary","Timothy","Jose","Larry","Jeffrey","Frank","Scott","Eric","Stephen","Andrew","Raymond","Gregory","Joshua","Jerry","Dennis","Walter","Patrick","Peter","Harold","Douglas","Henry","Carl","Arthur","Ryan","Roger","Joe","Juan","Jack","Albert","Jonathan","Justin","Terry","Gerald","Keith","Samuel","Willie","Ralph","Lawrence","Nicholas","Roy","Benjamin","Bruce","Brandon","Adam","Harry","Fred","Wayne","Billy","Steve","Louis","Jeremy","Aaron","Randy","Howard","Eugene","Carlos","Russell","Bobby","Victor","Martin","Ernest","Phillip","Todd","Jesse","Craig","Alan","Shawn","Clarence","Sean","Philip","Chris","Johnny","Earl","Jimmy","Antonio" }
Config.nameFemale = { "Mary","Patricia","Linda","Barbara","Elizabeth","Jennifer","Maria","Susan","Margaret","Dorothy","Lisa","Nancy","Karen","Betty","Helen","Sandra","Donna","Carol","Ruth","Sharon","Michelle","Laura","Sarah","Kimberly","Deborah","Jessica","Shirley","Cynthia","Angela","Melissa","Brenda","Amy","Anna","Rebecca","Virginia","Kathleen","Pamela","Martha","Debra","Amanda","Stephanie","Carolyn","Christine","Marie","Janet","Catherine","Frances","Ann","Joyce","Diane","Alice","Julie","Heather","Teresa","Doris","Gloria","Evelyn","Jean","Cheryl","Mildred","Katherine","Joan","Ashley","Judith","Rose","Janice","Kelly","Nicole","Judy","Christina","Kathy","Theresa","Beverly","Denise","Tammy","Irene","Jane","Lori","Rachel","Marilyn","Andrea","Kathryn","Louise","Sara","Anne","Jacqueline","Wanda","Bonnie","Julia","Ruby","Lois","Tina","Phyllis","Norma","Paula","Diana","Annie","Lillian","Emily","Robin" }
Config.userName2 = { "Smith","Johnson","Williams","Jones","Brown","Davis","Miller","Wilson","Moore","Taylor","Anderson","Thomas","Jackson","White","Harris","Martin","Thompson","Garcia","Martinez","Robinson","Clark","Rodriguez","Lewis","Lee","Walker","Hall","Allen","Young","Hernandez","King","Wright","Lopez","Hill","Scott","Green","Adams","Baker","Gonzalez","Nelson","Carter","Mitchell","Perez","Roberts","Turner","Phillips","Campbell","Parker","Evans","Edwards","Collins","Stewart","Sanchez","Morris","Rogers","Reed","Cook","Morgan","Bell","Murphy","Bailey","Rivera","Cooper","Richardson","Cox","Howard","Ward","Torres","Peterson","Gray","Ramirez","James","Watson","Brooks","Kelly","Sanders","Price","Bennett","Wood","Barnes","Ross","Henderson","Coleman","Jenkins","Perry","Powell","Long","Patterson","Hughes","Flores","Washington","Butler","Simmons","Foster","Gonzales","Bryant","Alexander","Russell","Griffin","Diaz","Hayes" }
Config.userLocate = { "Sul","Norte" }


Config.storeVehs = {
	["ratloader"] = { ["woodlog"] = true },
	["stockade"] = { ["pouch"] = true },
	["trash"] = { ["glassbottle"] = true, ["plasticbottle"] = true, ["elastic"] = true, ["metalcan"] = true, ["battery"] = true },
	["taco"] = {
		["cheese"] = true, ["foodburger"] = true, ["foodjuice"] = true, ["foodbox"] = true,
		["octopus"] = true, ["shrimp"] = true, ["carp"] = true, ["codfish"] = true,
		["catfish"] = true, ["goldenfish"] = true, ["horsefish"] = true, ["tilapia"] = true,
		["pacu"] = true, ["pirarucu"] = true, ["tambaqui"] = true, ["energetic"] = true,
		["milkbottle"] = true, ["water"] = true, ["coffee"] = true, ["cola"] = true,
		["tacos"] = true, ["fries"] = true, ["soda"] = true, ["orange"] = true,
		["apple"] = true, ["strawberry"] = true, ["coffee2"] = true, ["grape"] = true,
		["tange"] = true, ["banana"] = true, ["passion"] = true, ["tomato"] = true,
		["mushroom"] = true, ["orangejuice"] = true, ["tangejuice"] = true, ["grapejuice"] = true,
		["strawberryjuice"] = true, ["bananajuice"] = true, ["passionjuice"] = true, ["bread"] = true,
		["ketchup"] = true, ["cannedsoup"] = true, ["canofbeans"] = true, ["meat"] = true,
		["fishfillet"] = true, ["marshmallow"] = true, ["cookedfishfillet"] = true, ["cookedmeat"] = true,
		["hamburger"] = true, ["hamburger2"] = true, ["pizza"] = true, ["pizza2"] = true,
		["hotdog"] = true, ["donut"] = true, ["chocolate"] = true, ["sandwich"] = true,
		["absolut"] = true, ["chandon"] = true, ["dewars"] = true, ["hennessy"] = true,
		["nigirizushi"] = true, ["sushi"] = true, ["cupcake"] = true, ["milkshake"] = true,
		["cappuccino"] = true
	}
}

Config.craftCoords = {
	["1"] = { 82.45,-1553.26,29.59,"Lixeiro" },
	["2"] = { 287.36,2843.6,44.7,"Lixeiro" },
	["3"] = { -413.68,6171.99,31.48,"Lixeiro" },
	["4"] = { 845.46,2123.06,52.64,"Utilspub" },
	["5"] = { -1051.81,-232.21,44.01,"LavagemPUB" },
	["6"] = { -1194.89,-898.37,13.88,"Burguer" },
	["7"] = { -1191.09,-898.29,13.88,"BurguerJuice" },

	["8"] = {-134.74,-1609.58,35.03,"Verdes"}, -- Maconha
	["9"] = {110.73,-1981.13,20.96,"Roxos"}, -- Cocaína 
	["10"] = {1405.86,1137.88,109.74,"Pretos"}, -- Armas
	["11"] = {-571.41,290.04,79.18,"Azul"}, -- Munição, colete
	["12"] = {95.0,-1292.9,29.27,"Laranjas"}, -- Lavagem
	["13"] = {95.0,-1292.9,29.27,"Ciano"}, -- Armas
}

Config.craftList = {
	["Burguer"] = {
		["perm"] = "Burguer",
		["list"] = {
			["hamburger2"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["tomato"] = 1, ["bread"] = 1, ["ketchup"] = 1, ["carne"] = 1 } },
			["hamburger3"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["tomato"] = 1, ["bread"] = 1, ["ketchup"] = 1, ["carne"] = 1 } },
			["hamburger4"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["tomato"] = 1, ["bread"] = 1, ["ketchup"] = 1, ["carne"] = 1 } },
			["hamburger5"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["tomato"] = 1, ["bread"] = 1, ["ketchup"] = 1, ["carne"] = 1 } }
		}
	},
	["BurguerJuice"] = {
		["perm"] = "Burguer",
		["list"] = {
			["orangejuice"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["emptybottle"] = 1, ["orange"] = 1 } },
			["grapejuice"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["emptybottle"] = 1, ["grape"] = 2 } },
			["bananajuice"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["emptybottle"] = 1, ["banana"] = 2 } },
			["strawberryjuice"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["emptybottle"] = 1, ["strawberry"] = 2 } }
		}
	},
	["LavagemPUB"] = {
		["list"] = {
			["dollars"] = { ["amount"] = 1000, ["destroy"] = false, ["require"] = { ["dollarsroll"] = 2000 } }
		}
	},
	["Utilspub"] = {
		["list"] = {
			["lockpick"] = { ["amount"] = 1, ["destroy"] = true, ["require"] = { ["aluminum"] = 6, ["copper"] = 6, ["glass"] = 4, ["rubber"] = 4, ["plastic"] = 4 } },
			["c4"] = { ["amount"] = 1, ["destroy"] = true, ["require"] = { ["aluminum"] = 10, ["copper"] = 9, ["glass"] = 8, ["rubber"] = 8, ["plastic"] = 10 } },
			["lockpick2"] = { ["amount"] = 1, ["destroy"] = true, ["require"] = { ["aluminum"] = 6, ["copper"] = 6, ["glass"] = 4, ["rubber"] = 4, ["plastic"] = 4 } }
		}
	},
	["Lockpick"] = {
		["list"] = {
			["lockpick2"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["aluminum"] = 12, ["copper"] = 10 } },
			["lockpick"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["aluminum"] = 12, ["copper"] = 10 } },
			["handcuff"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["aluminum"] = 20, ["copper"] = 18 } }
		}
	},
	["Lixeiro"] = {
		["list"] = {
			["glass"] = { ["amount"] = 3, ["destroy"] = false, ["require"] = { ["glassbottle"] = 1 } },
			["plastic"] = { ["amount"] = 3, ["destroy"] = false, ["require"] = { ["plasticbottle"] = 1 } },
			["rubber"] = { ["amount"] = 3, ["destroy"] = false, ["require"] = { ["elastic"] = 1 } },
			["aluminum"] = { ["amount"] = 3, ["destroy"] = false, ["require"] = { ["metalcan"] = 1 } },
			["copper"] = { ["amount"] = 3, ["destroy"] = false, ["require"] = { ["battery"] = 1 } }
		}
	},
	["fuelShop"] = {
		["list"] = {
			["WEAPON_PETROLCAN"] = { ["amount"] = 1, ["destroy"] = false, ["require"] = { ["dollars"] = 50 } },
			["WEAPON_PETROLCAN_AMMO"] = { ["amount"] = 4500, ["destroy"] = false, ["require"] = { ["dollars"] = 200 } }
		}
	},

	["Verdes"] = {
		["perm"] = "Verdes",
		["list"] = {
			["joint"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["silk"] = 1,
					["weedleaf"] = 1
				}
			}
		}
	},
	["Roxos"] = {
		["perm"] = "Roxos",
		["list"] = {
			["cocaine"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["sulfuric"] = 1,
					["cokeseed"] = 1
				}
			}
		}
	},
	["Ciano"] = {
		["perm"] = "Ciano",
		["list"] = {
			["cocaine"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["sulfuric"] = 1,
					["cokeseed"] = 1
				}
			}
		}
	},
	["Azul"] = {
		["perm"] = "Azul",
		["list"] = {
			["WEAPON_PISTOL_AMMO"] = {
				["amount"] = 10,
				["destroy"] = false,
				["require"] = {
					["polvora"] = 12,
					["gunpowder"] = 10
				}
			},
			["lockpick2"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["aluminum"] = 12,
					["copper"] = 10
				}
			},
			["WEAPON_SMG_AMMO"] = {
				["amount"] = 10,
				["destroy"] = false,
				["require"] = {
					["polvora"] = 14,
					["gunpowder"] = 12
				}
			},
			["WEAPON_RIFLE_AMMO"] = {
				["amount"] = 10,
				["destroy"] = false,
				["require"] = {
					["polvora"] = 16,
					["gunpowder"] = 14
				}
			},
			["lockpick"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["aluminum"] = 14,
					["copper"] = 12
				}
			},
			["vest"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["aluminum"] = 16,
					["copper"] = 10
				}
			}
		}
	},
	["Pretos"] = {
		["perm"] = "Pretos",
		["list"] = {
			["WEAPON_APPISTOL"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 50,
					["cabo"] = 50
				}
			},
			["WEAPON_SNSPISTOL"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 15,
					["cabo"] = 15
				}
			},
			["WEAPON_MINISMG"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 30,
					["cabo"] = 50
				}
			},
			["WEAPON_PISTOL_MK2"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 20,
					["cabo"] = 20
				}
			},
			["WEAPON_VINTAGEPISTOL"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 35,
					["cabo"] = 35
				}
			},
			["WEAPON_COMPACTRIFLE"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 50,
					["cabo"] = 50
				}
			},
			["WEAPON_SPECIALCARBINE"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 50,
					["cabo"] = 50
				}
			},
			["WEAPON_SMG_MK2"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 50,
					["cabo"] = 50
				}
			},
			["WEAPON_ASSAULTRIFLE"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 35,
					["cabo"] = 35
				}
			},
			["WEAPON_ASSAULTRIFLE_MK2"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 50,
					["cabo"] = 50
				}
			},
			["WEAPON_MICROSMG"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 20,
					["cabo"] = 20
				}
			},
			["WEAPON_REVOLVER"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 15,
					["cabo"] = 15
				}
			},
			["WEAPON_ASSAULTSMG"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["peca"] = 20,
					["cabo"] = 20
				}
			}
		}
	},
	["Laranjas"] = {
		["perm"] = "Laranjas",
		["list"] = {
			["card01"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["plastic"] = 20,
					["rubber"] = 18
				}
			},
			["card02"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["plastic"] = 20,
					["rubber"] = 18
				}
			},
			["card03"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["plastic"] = 10,
					["rubber"] = 8
				}
			},
			["card04"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["plastic"] = 30,
					["rubber"] = 20
				}
			},
			["card05"] = {
				["amount"] = 1,
				["destroy"] = false,
				["require"] = {
					["plastic"] = 40,
					["rubber"] = 28
				}
			},
			["dollars"] = {
				["amount"] = 100000,
				["destroy"] = false,
				["require"] = {
					["dollarsroll"] = 100000,
					["pendrive"] = 1
				}
			}
		}
	}
}