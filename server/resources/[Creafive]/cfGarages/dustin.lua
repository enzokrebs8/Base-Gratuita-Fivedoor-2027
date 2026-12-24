-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRPC = Tunnel.getInterface("vRP")
vRP = Proxy.getInterface("vRP")

local webhookoscar = "" -- Configure um NOVO webhook após revogar o antigo. -- LOG COMANDO /CAR

function SendWebhookMessage(webhook,message)
	if webhook ~= nil and webhook ~= "" then
		PerformHttpRequest(webhook, function(err, text, headers) end, 'POST', json.encode({content = message}), { ['Content-Type'] = 'application/json' })
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("cfGarages",cRP)
vPLAYER = Tunnel.getInterface("player")
vCLIENT = Tunnel.getInterface("cfGarages")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIAVEIS
-----------------------------------------------------------------------------------------------------------------------------------------
local vehSpawn = {}
local vehSignal = {}
local searchTimers = {}
GlobalState["vehPlates"] = {}

vRP.prepare("vehicles/updateFavorite", "UPDATE summerz_vehicles SET favorite = @favorite WHERE user_id = @user_id AND vehicle = @vehicle")
-----------------------------------------------------------------------------------------------------------------------------------------
-- SERVERVEHICLE
-----------------------------------------------------------------------------------------------------------------------------------------
local function serverVehicle(model,x,y,z,heading,vehPlate,nitroFuel,vehDoors,vehBody)
	local spawnVehicle = 0
	local mHash = GetHashKey(model)
	local myVeh = CreateVehicle(mHash,x,y,z,heading,true,true)

	while not DoesEntityExist(myVeh) and spawnVehicle <= 1000 do
		spawnVehicle = spawnVehicle + 1
		Citizen.Wait(100)
	end

	if DoesEntityExist(myVeh) then
		if vehPlate ~= nil then
			SetVehicleNumberPlateText(myVeh,vehPlate)
		else
			vehPlate = vRP.generatePlate()
			SetVehicleNumberPlateText(myVeh,vehPlate)
		end

		SetVehicleBodyHealth(myVeh,(vehBody or 1000) + 0.0)

		if vehDoors then
			local decodedDoors = json.decode(vehDoors)
			if decodedDoors ~= nil then
				for k,v in pairs(decodedDoors) do
					if v then
						SetVehicleDoorBroken(myVeh,parseInt(k),true)
					end
				end
			end
		end

		local netVeh = NetworkGetNetworkIdFromEntity(myVeh)

		if model ~= "wheelchair" then
			local idNetwork = NetworkGetEntityFromNetworkId(netVeh)
			SetVehicleDoorsLocked(idNetwork,2)

			local Nitro = GlobalState["Nitro"] or {}
			Nitro[vehPlate] = nitroFuel or 0
			GlobalState["Nitro"] = Nitro
		end

		return true,netVeh,mHash,myVeh
	end

	return false
end

exports("createTowVehicle",function(...)
    if GetInvokingResource() ~= "emergency" then return false end
    return serverVehicle(...)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- GARAGELOCATES (TODAS GRATUITAS: payment = false)
-----------------------------------------------------------------------------------------------------------------------------------------
local garageLocates = {
	["1"] = { name = "Garage", payment = false },
	["2"] = { name = "Garage", payment = false },
	["3"] = { name = "Garage", payment = false },
	["4"] = { name = "Garage", payment = false },
	["5"] = { name = "Garage", payment = false },
	["6"] = { name = "Garage", payment = false },
	["7"] = { name = "Garage", payment = false },
	["8"] = { name = "Garage", payment = false },
	["9"] = { name = "Garage", payment = false },
	["10"] = { name = "Garage", payment = false },
	["11"] = { name = "Garage", payment = false },
	["12"] = { name = "Garage", payment = false },
	["13"] = { name = "Garage", payment = false },
	["14"] = { name = "Garage", payment = false },
	["15"] = { name = "Garage", payment = false },
	["16"] = { name = "Garage", payment = false },
	["17"] = { name = "Garage", payment = false },
	["18"] = { name = "Garage", payment = false },
	["19"] = { name = "Garage", payment = false },
	["20"] = { name = "Garage", payment = false },
	["21"] = { name = "Garage", payment = false },
	["22"] = { name = "Garage", payment = false },
	["23"] = { name = "Garage", payment = false },
	["24"] = { name = "Garage", payment = false },
	["25"] = { name = "Garage", payment = false },
	["41"] = { name = "Paramedic", payment = false, perm = "Paramedic" },
	["42"] = { name = "heliParamedic", payment = false, perm = "Paramedic" },
	["43"] = { name = "Paramedic", payment = false, perm = "Paramedic" },
	["44"] = { name = "heliParamedic", payment = false, perm = "Paramedic" },
	["45"] = { name = "Paramedic", payment = false, perm = "Paramedic" },
	["61"] = { name = "Police", payment = false, perm = "Police" },
	["62"] = { name = "heliPolice", payment = false, perm = "Police" },
	["63"] = { name = "Police", payment = false, perm = "Police" },
	["64"] = { name = "heliPolice", payment = false, perm = "Police" },
	["65"] = { name = "Police", payment = false, perm = "Police" },
	["66"] = { name = "heliPolice", payment = false, perm = "Police" },
	["68"] = { name = "busPolice", payment = false, perm = "Police" },
	["69"] = { name = "Police", payment = false, perm = "Police" },
	["70"] = { name = "Police", payment = false, perm = "Police" },
	["71"] = { name = "heliPolice", payment = false, perm = "Police" },
	["156"] = { name = "GTM", payment = false, perm = "Police" },
	["91"] = { name = "Ballas", payment = false, perm = "Ballas" },
	["92"] = { name = "Families", payment = false, perm = "Families" },
	["93"] = { name = "Vagos", payment = false, perm = "Vagos" },
	["94"] = { name = "Aztecas", payment = false, perm = "Aztecas" },
	["95"] = { name = "Bloods", payment = false, perm = "Bloods" },
	["96"] = { name = "Triads", payment = false, perm = "Triads" },
	["97"] = { name = "Razors", payment = false, perm = "Razors" },
	["121"] = { name = "Boats", payment = false },
	["122"] = { name = "Boats", payment = false },
	["123"] = { name = "Boats", payment = false },
	["124"] = { name = "Boats", payment = false },
	["125"] = { name = "Boats", payment = false },
	["126"] = { name = "Boats", payment = false },
	["141"] = { name = "Lumberman", payment = false },
	["142"] = { name = "Driver", payment = false },
	["143"] = { name = "Garbageman", payment = false },
	["144"] = { name = "Transporter", payment = false },
	["145"] = { name = "Taxi", payment = false },
	["146"] = { name = "TowDriver", payment = false },
	["147"] = { name = "Garbageman", payment = false },
	["148"] = { name = "Garbageman", payment = false },
	["149"] = { name = "Taxi", payment = false },
	["150"] = { name = "Trucker", payment = false },
	["151"] = { name = "Bikes", payment = false },
	["152"] = { name = "Paramedic", perm = "Paramedic", payment = false },
	["153"] = { name = "Police", perm = "Police", payment = false },
	["154"] = { name = "Mafia", payment = false },
	["155"] = { name = "TheLost", payment = false },
	["157"] = { name = "Garage", payment = false },
	["158"] = { name = "Garage", payment = false },
	["159"] = { name = "Garage", payment = false },
	["160"] = { name = "Garage", payment = false },
	["161"] = { name = "Garage", payment = false },
	["162"] = { name = "Bennys", perm = "Mechanic", payment = false },
	["163"] = { name = "Bikes", payment = false },
	["164"] = { name = "heliPolice", perm = "Police", payment = false },
	["165"] = { name = "Garage", payment = false },
	["166"] = { name = "heliParamedic", perm = "Paramedic", payment = false },
	["167"] = { name = "Police", payment = false, perm = "Police" },
	["168"] = { name = "SPEED", payment = false, perm = "Police" },
	["169"] = { name = "DIP", payment = false, perm = "Police" },
	["170"] = { name = "TATICA", payment = false, perm = "Police" },
	["171"] = { name = "GTM", payment = false, perm = "Police" },
	["172"] = { name = "Works", payment = false }
}
AddEventHandler("signalRemove",function(vehPlate)
	vehSignal[vehPlate] = true
end)

AddEventHandler("plateReveryone",function(vehPlate)
	if GlobalState["vehPlates"][vehPlate] then
		local vehPlates = GlobalState["vehPlates"]
		vehPlates[vehPlate] = nil
		GlobalState["vehPlates"] = vehPlates
	end
end)

AddEventHandler("plateEveryone",function(vehPlate)
	local vehPlates = GlobalState["vehPlates"]
	vehPlates[vehPlate] = true
	GlobalState["vehPlates"] = vehPlates
end)

AddEventHandler("platePlayers",function(vehPlate,user_id)
	local userPlate = vRP.userPlate(vehPlate)
	if not userPlate then
		local vehPlates = GlobalState["vehPlates"]
		vehPlates[vehPlate] = user_id
		GlobalState["vehPlates"] = vehPlates
	end
end)

AddEventHandler("plateRobberys",function(vehPlate,vehName)
	if vehPlate ~= nil and vehName ~= nil then
		local source = source
		local user_id = vRP.getUserId(source)
		if user_id then
			if GlobalState["vehPlates"][vehPlate] ~= user_id then
				local vehPlates = GlobalState["vehPlates"]
				vehPlates[vehPlate] = user_id
				GlobalState["vehPlates"] = vehPlates
			end

			vRP.generateItem(user_id,"vehkey-"..vehPlate,1,true,false)

			if math.random(100) >= 50 then
				local ped = GetPlayerPed(source)
				local coords = GetEntityCoords(ped)

				local policeResult = vRP.numPermission("Police")
				for k,v in pairs(policeResult) do
					async(function()
						TriggerClientEvent("NotifyPush",v,{ code = 31, title = "Roubo de Veículo", x = coords["x"], y = coords["y"], z = coords["z"], vehicle = vehicleName(vehName).." - "..vehPlate, time = "Recebido às "..os.date("%H:%M"), blipColor = 44 })
					end)
				end
			end
		end
	end
end)

local workGarages = {
	["Paramedic"] = { "Wrasprinter", "Wrgle53" },
	["Trucker"] = { "packer" },
	["Works"] = { "trash", "burrito3", "tiptruck" },
	["Bennys"] = { "ndr1200mec", "ndguincho" },
	["Police"] = { "VRa3", "VRa4", "VRdm1200", "VRq8", "VRraptor", "VRrs5", "VRrs6", "VRrs6av", "VRtahoe" },
	["heliPolice"] = { "polmav", "B412" },
	["busPolice"] = { "bcat", "pbus" },
	["Driver"] = { "coach" },
	["Boats"] = { "dinghy", "jetmax", "marquis", "seashark", "speeder", "squalo", "suntrap", "toro", "tropic" },
	["Transporter"] = { "stockade" },
	["Lumberman"] = { "ratloader" },
	["TowDriver"] = { "flatbed", "towtruck2" },
	["Garbageman"] = { "trash" },
	["Taxi"] = { "taxi" },
	["Bikes"] = { "bmx", "cruiser", "fixter", "scorcher", "tribike", "tribike2", "tribike3" }
}

local serverGaragePoints = {
	["1"] = { x = 55.44, y = -876.17, z = 30.67, ["1"] = { 60.44,-866.47,30.23,340.16 }, ["2"] = { 57.26,-865.35,30.25,340.16 }, ["3"] = { 54.03,-864.21,30.25,340.16 }, ["4"] = { 50.73,-863.01,30.26,340.16 }, ["5"] = { 60.52,-866.53,30.14,340.16 }, ["6"] = { 50.73,-873.28,30.11,158.75 }, ["7"] = { 47.36,-872.07,30.13,158.75 }, ["8"] = { 44.15,-870.9,30.13,158.75 } },
	["2"] = { x = 599.04, y = 2745.33, z = 42.04, ["1"] = { 604.82,2738.27,41.64,187.09 }, ["2"] = { 601.75,2738.08,41.65,184.26 }, ["3"] = { 598.63,2737.85,41.69,184.26 }, ["4"] = { 595.59,2737.55,41.7,184.26 } },
	["3"] = { x = -136.8, y = 6356.84, z = 31.49, ["1"] = { -133.72,6349.01,31.16,42.52 }, ["2"] = { -136.1,6346.53,31.16,42.52 } },
	["4"] = { x = 275.23, y = -345.56, z = 45.17, ["1"] = { 266.06,-332.07,44.58,252.29 }, ["2"] = { 267.18,-328.9,44.58,252.29 }, ["3"] = { 268.32,-325.67,44.58,252.29 }, ["4"] = { 269.53,-322.4,44.58,252.29 }, ["5"] = { 270.77,-319.14,44.58,252.29 } },
	["5"] = { x = 596.43, y = 90.68, z = 93.13, ["1"] = { 599.82,102.03,92.57,249.45 }, ["2"] = { 598.69,98.42,92.57,249.45 } },
	["6"] = { x = -340.57, y = 266.04, z = 85.68, ["1"] = { -349.47,272.54,84.77,272.13 }, ["2"] = { -349.5,275.91,84.69,272.13 }, ["3"] = { -349.56,279.3,84.62,272.13 }, ["4"] = { -349.67,282.6,84.59,274.97 }, ["5"] = { -349.74,286.16,84.59,272.13 }, ["6"] = { -349.8,289.76,84.6,272.13 }, ["7"] = { -349.85,293.28,84.6,272.13 }, ["8"] = { -349.87,296.72,84.6,272.13 } },
	["7"] = { x = -2030.03, y = -465.99, z = 11.59, ["1"] = { -2037.4,-461.02,11.07,138.9 }, ["2"] = { -2039.78,-459.07,11.07,138.9 }, ["3"] = { -2042.12,-457.1,11.07,138.9 }, ["4"] = { -2044.47,-455.11,11.07,138.9 }, ["5"] = { -2046.85,-453.09,11.07,138.9 }, ["6"] = { -2049.12,-451.17,11.07,138.9 }, ["7"] = { -2051.51,-449.23,11.07,138.9 } },
	["8"] = { x = -1184.94, y = -1509.99, z = 4.65, ["1"] = { -1183.29,-1495.81,4.04,121.89 }, ["2"] = { -1185.23,-1493.28,4.04,121.89 }, ["3"] = { -1186.87,-1490.71,4.04,121.89 }, ["4"] = { -1188.69,-1488.27,4.04,121.89 } },
	["9"] = { x = 101.23, y = -1073.64, z = 29.37, ["1"] = { 105.9,-1063.14,28.88,246.62 }, ["2"] = { 107.42,-1059.61,28.88,246.62 }, ["3"] = { 108.88,-1056.23,28.88,246.62 }, ["4"] = { 110.27,-1052.86,28.88,246.62 } },
	["10"] = { x = 213.97, y = -808.43, z = 31.0, ["1"] = { 221.93,-804.11,30.35,249.45 }, ["2"] = { 222.9,-801.61,30.33,249.45 }, ["3"] = { 223.92,-799.2,30.33,249.45 }, ["4"] = { 224.85,-796.69,30.33,249.45 } },
	["11"] = { x = -348.89, y = -874.02, z = 31.31, ["1"] = { -343.62,-875.51,30.75,167.25 }, ["2"] = { -339.98,-876.27,30.75,167.25 }, ["3"] = { -336.35,-876.98,30.75,167.25 }, ["4"] = { -332.72,-877.71,30.75,167.25 } },
	["12"] = { x = 67.72, y = 12.3, z = 69.22, ["1"] = { 63.87,16.5,68.87,340.16 }, ["2"] = { 60.78,17.6,68.92,340.16 }, ["3"] = { 57.76,18.76,69.03,340.16 }, ["4"] = { 54.8,19.92,69.25,340.16 } },
	["13"] = { x = 361.96, y = 297.8, z = 103.88, ["1"] = { 371.06,284.68,102.94,340.16 }, ["2"] = { 374.8,283.39,102.85,340.16 }, ["3"] = { 378.62,282.06,102.78,340.16 } },
	["14"] = { x = 1035.84, y = -763.87, z = 58.0, ["1"] = { 1046.56,-774.55,57.69,90.71 }, ["2"] = { 1046.56,-778.24,57.68,90.71 }, ["3"] = { 1046.55,-782.0,57.68,90.71 }, ["4"] = { 1046.54,-785.65,57.66,90.71 } },
	["15"] = { x = -796.69, y = -2022.85, z = 9.17, ["1"] = { -779.77,-2040.03,8.56,314.65 }, ["2"] = { -777.36,-2042.58,8.56,314.65 }, ["3"] = { -774.92,-2044.9,8.56,314.65 } },
	["16"] = { x = 453.28, y = -1146.77, z = 29.5, ["1"] = { 467.33,-1151.89,28.96,85.04 }, ["2"] = { 467.16,-1154.75,28.96,85.04 }, ["3"] = { 467.1,-1157.73,28.96,87.88 } },
	["17"] = { x = 528.65, y = -146.25, z = 58.37, ["1"] = { 540.99,-136.2,59.13,178.59 }, ["2"] = { 544.84,-136.25,59.01,178.59 }, ["3"] = { 548.83,-136.31,59.01,181.42 }, ["4"] = { 552.81,-136.41,58.99,178.59 } },
	["18"] = { x = -1159.56, y = -739.39, z = 19.88, ["1"] = { -1144.95,-745.49,19.34,104.89 }, ["2"] = { -1142.76,-748.44,19.19,107.72 }, ["3"] = { -1140.18,-751.41,19.06,107.72 }, ["4"] = { -1137.99,-754.36,18.91,107.72 }, ["5"] = { -1135.43,-757.3,18.75,107.72 }, ["6"] = { -1133.12,-760.4,18.59,107.72 }, ["7"] = { -1130.59,-763.27,18.43,107.72 } },
	["19"] = { x = -791.48, y = 336.48, z = 85.7, ["1"] = { -791.64,331.67,85.38,181.42 } },
	["20"] = { x = -800.45, y = 336.61, z = 85.7, ["1"] = { -800.38,331.9,85.38,181.42 } },
	["21"] = { x = 935.95, y = 0.36, z = 78.76, ["1"] = { 933.29,-3.74,78.44,147.41 } },
	["22"] = { x = 1725.21, y = 4711.77, z = 42.11, ["1"] = { 1722.82,4700.38,42.28,87.88 } },
	["23"] = { x = 1624.05, y = 3566.14, z = 35.15, ["1"] = { 1633.27,3563.91,34.91,303.31 } },
	["24"] = { x = 1143.8, y = 2667.46, z = 38.15, ["1"] = { 1137.41,2674.26,37.83,0.0 } },
	["25"] = { x = -73.35, y = -2004.6, z = 18.27, ["1"] = { -59.61,-1990.85,17.69,155.91 }, ["2"] = { -63.69,-1989.71,17.69,167.25 }, ["3"] = { -67.6,-1989.01,17.69,170.08 }, ["4"] = { -71.34,-1988.57,17.69,172.92 }, ["5"] = { -74.96,-1988.07,17.69,170.08 }, ["6"] = { -78.64,-1987.63,17.69,170.08 }, ["7"] = { -82.27,-1987.19,17.69,170.08 } },
	["41"] = { x = 340.08, y = -576.19, z = 28.8, ["1"] = { 333.34,-574.76,28.48,340.16 } },
	["42"] = { x = 338.19, y = -586.91, z = 74.16, ["1"] = { 351.76,-588.19,74.16,337.33 } },
	["43"] = { x = -253.92, y = 6339.42, z = 32.42, ["1"] = { -258.47,6347.58,32.1,269.3 }, ["2"] = { -261.6,6344.21,32.1,269.3 }, ["3"] = { -264.97,6340.84,32.1,272.13 } },
	["44"] = { x = -271.7, y = 6321.75, z = 32.42, ["1"] = { -273.13,6329.85,32.1,133.23 } },
	["45"] = { x = 1206.15, y = -1474.68, z = 34.85, ["1"] = { 1196.58,-1468.52,34.93,0.0 }, ["2"] = { 1200.73,-1468.58,34.93,0.0 }, ["3"] = { 1204.83,-1468.62,34.93,0.0 } },
	["61"] = { x = 443.49, y = -974.47, z = 25.7, ["1"] = { 436.84,-986.18,25.38,87.88 }, ["2"] = { 436.8,-988.86,25.38,87.88 }, ["3"] = { 436.86,-991.6,25.38,87.88 }, ["4"] = { 436.88,-994.28,25.38,87.88 }, ["5"] = { 436.9,-997.0,25.38,87.88 }, ["6"] = { 425.97,-997.08,25.38,272.13 }, ["7"] = { 425.98,-994.43,25.38,272.13 }, ["8"] = { 425.99,-991.7,25.38,272.13 }, ["9"] = { 425.94,-989.05,25.38,272.13 }, ["10"] = { 426.07,-984.27,25.38,269.3 }, ["11"] = { 426.06,-981.56,25.38,272.13 }, ["12"] = { 426.07,-978.93,25.38,272.13 }, ["13"] = { 426.0,-976.19,25.38,272.13 }, ["14"] = { 445.85,-986.14,25.38,269.3 }, ["15"] = { 445.88,-988.76,25.38,272.13 }, ["16"] = { 445.86,-991.56,25.38,272.13 }, ["17"] = { 445.93,-994.28,25.38,272.13 }, ["18"] = { 445.92,-997.01,25.38,272.13 } },
	["62"] = { x = -950.79, y = -2030.29, z = 11.32, ["1"] = { -951.32,-2020.72,11.32,223.94 } },
	["63"] = { x = 1839.35, y = 3691.23, z = 33.97, ["1"] = { 1844.43,3689.35,33.78,303.31 }, ["2"] = { 1846.28,3686.09,33.78,303.31 }, ["3"] = { 1848.23,3682.71,33.78,303.31 } },
	["64"] = { x = 1844.42, y = 3707.33, z = 33.97, ["1"] = { 1853.31,3706.24,33.97,28.35 } },
	["65"] = { x = -459.37, y = 6016.01, z = 31.49, ["1"] = { -469.04,6038.77,31.0,226.78 }, ["2"] = { -472.45,6035.42,31.0,226.78 }, ["3"] = { -476.09,6031.71,31.0,226.78 }, ["4"] = { -479.61,6028.09,31.0,226.78 }, ["5"] = { -482.7,6024.95,31.0,226.78 } },
	["66"] = { x = -479.48, y = 6011.12, z = 31.29, ["1"] = { -475.04,5988.45,31.73,317.49 } },
	["67"] = { x = 1840.78, y = 2545.84, z = 45.66, ["1"] = { 1833.59,2542.09,45.54,272.13 } },
	["68"] = { x = 1840.79, y = 2538.28, z = 45.66, ["1"] = { 1833.59,2542.09,45.54,272.13 } },
	["69"] = { x = 377.58, y = 791.66, z = 187.64, ["1"] = { 374.46,796.86,187.03,178.59 } },
	["71"] = { x = 381.17, y = -1634.05, z = 29.28, ["1"] = { -968.34,-2069.53,9.4,130.4 } },
	["91"] = { x = 84.47, y = -1972.8, z = 20.84, ["1"] = { 88.7,-1967.4,20.51,323.15 } },
	["92"] = { x = -25.01, y = -1433.2, z = 30.65, ["1"] = { -25.01,-1437.79,30.41,178.59 } },
	["93"] = { x = 337.43, y = -2036.08, z = 21.35, ["1"] = { 332.6,-2031.48,20.98,138.9 } },
	["94"] = { x = 504.18, y = -1798.77, z = 28.49, ["1"] = { 498.32,-1803.21,28.22,51.03 } },
	["95"] = { x = 232.26, y = -1757.15, z = 29.0, ["1"] = { 238.84,-1760.94,28.78,320.32 } },
	["96"] = { x = -816.25, y = -726.19, z = 23.78, ["1"] = { -816.3,-731.23,23.54,181.42 } },
	["97"] = { x = 496.3, y = -103.58, z = 61.33, ["1"] = { 500.42,-105.01,61.81,252.29 } },
	["121"] = { x = -1728.06, y = -1050.69, z = 1.7, ["1"] = { -1734.05,-1057.01,0.94,133.23 } },
	["122"] = { x = 1966.55, y = 3976.15, z = 31.49, ["1"] = { 1971.66,3985.42,30.13,331.66 } },
	["123"] = { x = -776.63, y = -1494.93, z = 2.29, ["1"] = { -786.5,-1498.89,-0.57,110.56 } },
	["124"] = { x = -895.04, y = 5687.46, z = 3.03, ["1"] = { -907.5,5684.52,0.76,102.05 } },
	["125"] = { x = 1509.64, y = 3788.7, z = 33.51, ["1"] = { 1493.4,3797.23,29.89,50.19 } },
	["126"] = { x = 4971.79, y = -5170.93, z = 2.27, ["1"] = { 4952.76,-5163.61,-0.39,65.2 } },
	["141"] = { x = -841.16, y = 5401.22, z = 34.61, ["1"] = { -838.58,5407.5,34.54,357.17 } },
	["142"] = { x = 453.74, y = -600.6, z = 28.59, ["1"] = { 462.81,-606.03,28.49,212.6 }, ["2"] = { 461.54,-612.34,28.49,215.44 }, ["3"] = { 460.98,-619.81,28.49,215.44 } },
	["143"] = { x = 84.18, y = -1552.0, z = 29.59, ["1"] = { 80.56,-1541.11,29.17,48.19 }, ["2"] = { 76.58,-1545.85,29.17,48.19 }, ["3"] = { 72.59,-1550.58,29.17,48.19 } },
	["144"] = { x = 355.15, y = 275.79, z = 103.15, ["1"] = { 359.95,272.31,102.72,340.16 }, ["2"] = { 364.05,270.74,102.68,340.16 }, ["3"] = { 368.1,269.31,102.67,340.16 } },
	["145"] = { x = 905.6, y = -165.08, z = 74.11, ["1"] = { 916.21,-170.61,74.04,99.22 }, ["2"] = { 918.35,-167.18,74.22,99.22 }, ["3"] = { 920.64,-163.54,74.43,99.22 } },
	["146"] = { x = -154.58, y = -1174.61, z = 23.99, ["1"] = { -141.94,-1180.86,23.86,87.88 } },
	["147"] = { x = 283.93, y = 2849.5, z = 43.64, ["1"] = { 277.34,2840.0,43.29,28.35 } },
	["148"] = { x = -412.39, y = 6171.06, z = 31.48, ["1"] = { -401.19,6167.31,31.24,317.49 } },
	["149"] = { x = 1695.55, y = 4787.69, z = 42.01, ["1"] = { 1691.56,4782.3,41.52,87.88 }, ["2"] = { 1691.54,4778.38,41.53,87.88 }, ["3"] = { 1691.56,4774.37,41.53,87.88 }, ["4"] = { 1691.57,4770.32,41.53,87.88 }, ["5"] = { 1691.5,4766.35,41.53,87.88 }, ["6"] = { 1691.52,4762.46,41.52,87.88 } },
	["150"] = { x = 1241.65, y = -3262.85, z = 5.53, ["1"] = { 1271.56,-3287.96,6.10,91.00 }, ["2"] = { 1271.82,-3282.63,6.10,91.00 }, ["3"] = { 1271.95,-3271.04,6.10,91.00 }, ["4"] = { 1272.11,-3266.03,6.10,91.00 } },
	["151"] = { x = -1030.44, y = -2728.23, z = 13.7, ["1"] = { -1027.87,-2726.7,13.67,325.99 } },
	["152"] = { x = -460.56, y = -336.61, z = 34.49, ["1"] = { -459.45,-332.21,34.36,79.38 } },
	["170"] = { x = 2525.9, y = -366.0, z = 93.15, ["1"] = { 2538.36,-372.96,92.99,348.67 }, ["2"] = { 2542.01,-373.08,92.99,348.67 }, ["3"] = { 2545.88,-372.02,92.81,351.5 }, ["4"] = { 2549.62,-372.09,92.81,351.5 }, ["5"] = { 2553.25,-372.31,92.81,351.5 }, ["6"] = { 2556.98,-372.19,92.81,351.5 } },
	["154"] = { x = -641.03, y = -1226.92, z = 11.2, ["1"] = { -639.74,-1224.25,11.44,308.98 }, ["2"] = { -641.82,-1220.72,11.41,303.31 }, ["3"] = { -643.47,-1217.72,11.37,303.31 } },
	["155"] = { x = 976.73, y = -128.69, z = 74.09, ["1"] = { 970.99,-125.28,74.34,147.41 } },
	["162"] = { x = 910.88, y = -972.75, z = 39.75, ["1"] = { 916.0,-975.36,39.75,269.3 } },
	["163"] = { x = 137.37, y = -1085.53, z = 29.18, ["1"] = { 136.32,-1083.28,29.18,0.0 } },
	["164"] = { x = 2505.91, y = -428.26, z = 118.23, ["1"] = { 2511.35,-426.76,118.72,42.52 } },
	["165"] = { x = -423.56, y = -342.54, z = 24.23, ["1"] = { -428.51,-331.66,24.23,195.6 } },
	["166"] = { x = -437.41, y = -322.41, z = 78.17, ["1"] = { -456.34,-292.07,78.17,11.34 } },
	["167"] = { x = -425.55, y = 1196.14, z = 325.64, ["1"] = { -422.54,1198.57,325.64,238.12 }, ["2"] = { -420.68,1202.44,325.64,243.78 }, ["3"] = { -419.9,1207.11,325.64,238.12 }, ["4"] = { -418.04,1211.03,325.64,240.95 } },
	["168"] = { x = -908.59, y = -2037.16, z = 9.42, ["1"] = { -900.34,-2037.75,9.3,226.78 }, ["2"] = { -903.04,-2039.98,9.3,232.45 }, ["3"] = { -905.49,-2042.45,9.3,232.45 }, ["4"] = { -908.01,-2044.9,9.3,232.45 }, ["5"] = { -910.53,-2047.35,9.3,229.61 } },
	["169"] = { x = 61.13, y = -751.66, z = 44.21, ["1"] = { 55.46,-748.85,44.11,343.0 }, ["2"] = { 57.96,-741.99,44.11,340.16 }, ["3"] = { 53.24,-755.67,44.11,343.0 } },
	["171"] = { x = -968.25, y = -2065.99, z = 9.4, ["1"] = { -969.82,-2070.48,9.4,138.9 } },
	["172"] = { x = -240.76, y = -994.03, z = 29.28, ["1"] = { -235.52,-990.63,28.93,155.91 } }
}
local function isWorkVehicle(workVal)
    return workVal == true or workVal == 1 or tostring(workVal) == "true" or tostring(workVal) == "1"
end

function cRP.Vehicles(Garage)
    local source = source
    local user_id = vRP.getUserId(source)
    
    if not user_id then return false end
    if exports["cfHud"]:Wanted(user_id) then
        TriggerClientEvent("Notify", source, "vermelho", "Você está procurado.", 3000)
        return false
    end
    if (vRP.getFines(user_id) or 0) > 0 then
        TriggerClientEvent("Notify", source, "vermelho", "Multas pendentes encontradas.", 3000)
        return false
    end

    local config = garageLocates[Garage]
    if not config then return false end
    local garageName = config["name"]

    if string.sub(garageName, 1, 5) == "Homes" then
        local consult = vRP.query("propertys/userPermissions", { name = garageName, user_id = user_id })
        if not consult or consult[1] == nil then return false end
        
        local ownerConsult = vRP.query("propertys/userOwnermissions", { name = garageName })
        if ownerConsult and ownerConsult[1] and ownerConsult[1]["tax"] <= os.time() then
            TriggerClientEvent("Notify", source, "amarelo", "Taxa da propriedade atrasada.", 10000)
            return false
        end
    end

    if config["perm"] and not vRP.hasPermission(user_id, config["perm"]) then
        return false
    end

    local Vehicle = {}

    if workGarages[garageName] then
        for _, model in pairs(workGarages[garageName]) do
            table.insert(Vehicle, {
                id = model,
                name = vehicleName(model),
                model = model,
                plate = "TRABALHO",
                fuel = 100,
                health = { engine = 100, body = 100 },
                inGarage = true,
                emoji = "🛠️",
                favorite = false
            })
        end
    else
        local result = vRP.query("vehicles/getVehicles", { user_id = user_id })
        for k, v in ipairs(result or {}) do
            if not isWorkVehicle(v["work"]) then
                local plate = v["plate"]
                local isOut = (vehSpawn[plate] ~= nil)

                table.insert(Vehicle, {
                    id = v["vehicle"],
                    name = vehicleName(v["vehicle"]),
                    model = v["vehicle"],
                    plate = plate,
                    fuel = v["fuel"] or 100,
                    health = {
                        engine = parseInt((v["engine"] or 1000) / 10),
                        body = parseInt((v["body"] or 1000) / 10)
                    },
                    inGarage = not isOut,
                    favorite = (tonumber(v["favorite"]) == 1)
                })
            end
        end
    end

    return Vehicle
end

function cRP.Impound()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local myVehicle = {}
		local vehicle = vRP.query("vehicles/getVehicles",{ user_id = user_id })

		for k,v in ipairs(vehicle or {}) do
			if (tonumber(v["arrest"]) or 0) >= os.time() then
				table.insert(myVehicle,{ ["model"] = vehicle[k]["vehicle"], ["name"] = vehicleName(vehicle[k]["vehicle"]) })
			end
		end

		return myVehicle
	end
end

RegisterServerEvent("garages:Impound")
AddEventHandler("garages:Impound",function(vehName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local vehPrice = vehiclePrice(vehName)
		TriggerClientEvent("dynamic:closeSystem",source)

		if vRP.request(source,"A liberação do veículo tem o custo de <b>$"..parseFormat(vehPrice * 0.25).."</b> dólares, deseja prosseguir com a liberação do mesmo?") then
			if vRP.paymentFull(user_id,vehPrice * 0.25) then
				vRP.execute("vehicles/paymentArrest",{ user_id = user_id, vehicle = vehName })
				TriggerClientEvent("Notify",source,"verde","Veículo liberado.",5000)
			else
				TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
			end
		end
	end
end)

local retirando = {}

RegisterServerEvent("garages:Spawn")
AddEventHandler("garages:Spawn",function(Table)
    local source = source
    local user_id = vRP.getUserId(source)
    print("^3[cfGarages DEBUG] Spawn chamado! user_id:", user_id, "Table:", Table, "^7")
    if not user_id then return end

    if type(Table) ~= "string" or #Table > 120 then
        print("^1[cfGarages DEBUG] Falhou no tipo/tamanho de Table^7")
        return
    end

    local splitName = splitString(Table,"-")
    local vehName = splitName[1]
    local garageName = splitName[2]
    print("^3[cfGarages DEBUG] vehName:", vehName, "garageName:", garageName, "^7")
    if not vehName or not garageName or splitName[3] then
        print("^1[cfGarages DEBUG] Falhou no splitName^7")
        return
    end

    local config = garageLocates[garageName]
    if not config then
        print("^1[cfGarages DEBUG] Garage config nao encontrada para:", garageName, "^7")
        TriggerClientEvent("Notify",source,"vermelho","Garagem não encontrada.",5000)
        return
    end
    if config.perm and not vRP.hasPermission(user_id,config.perm) then
        print("^1[cfGarages DEBUG] Sem permissao:", config.perm, "^7")
        TriggerClientEvent("Notify",source,"vermelho","Você não possui permissão nesta garagem.",5000)
        return
    end

    local points = serverGaragePoints[garageName]
    if not points then
        local raw = LoadResourceFile("logsystem","garageLocates.json")
        local dynamic = raw and json.decode(raw)
        points = dynamic and dynamic[garageName]
    end

    local ped = GetPlayerPed(source)
    if not points or not ped or ped == 0 then
        print("^1[cfGarages DEBUG] Sem points ou ped^7")
        TriggerClientEvent("Notify",source,"vermelho","Pontos de spawn da garagem não encontrados.",5000)
        return
    end

    local vehicle = vRP.query("vehicles/selectVehicles",{ user_id = user_id, vehicle = vehName })
    print("^3[cfGarages DEBUG] Query vehicle resultado:", json.encode(vehicle), "^7")
    if not vehicle or not vehicle[1] then
        TriggerClientEvent("Notify",source,"vermelho","Veículo não encontrado na sua garagem.",5000)
        return
    end

    local vehPlate = vehicle[1].plate
    if not vehPlate or vehPlate == "" then
        print("^1[cfGarages DEBUG] Placa vazia!^7")
        return
    end

    if vehSpawn[vehPlate] then
        print("^3[cfGarages DEBUG] Veiculo ja marcado como fora (vehSpawn)!^7")
        vehSpawn[vehPlate] = nil
    end

    if retirando[vehPlate] then
        print("^1[cfGarages DEBUG] Ja esta retirando este veiculo^7")
        return
    end
    retirando[vehPlate] = true

    local requestedCoords = vCLIENT.spawnPosition(source,garageName)
    print("^3[cfGarages DEBUG] requestedCoords:", json.encode(requestedCoords), "^7")
    local Coords = nil

    if type(requestedCoords) == "table" and tonumber(requestedCoords[1]) and tonumber(requestedCoords[2]) and tonumber(requestedCoords[3]) then
        Coords = { requestedCoords[1],requestedCoords[2],requestedCoords[3],requestedCoords[4] or 0.0 }
    end

    if not Coords then
        retirando[vehPlate] = nil
        print("^1[cfGarages DEBUG] Coords nil (vagas ocupadas ou erro no client)^7")
        TriggerClientEvent("Notify",source,"amarelo","Não foi possível encontrar uma vaga livre nesta garagem.",5000)
        return
    end

    local vehMods = nil
    local custom = vRP.query("entitydata/getData",{ dkey = "custom:"..user_id..":"..vehName })
    if custom and #custom > 0 then
        vehMods = custom[1].dvalue
    end

    print("^3[cfGarages DEBUG] Tentando serverVehicle para:", vehName, "nas coords:", json.encode(Coords), "^7")
    local netExist,netVeh,mHash = serverVehicle(
        vehName,Coords[1],Coords[2],Coords[3],Coords[4],
        vehPlate,vehicle[1].nitro,vehicle[1].doors,vehicle[1].body
    )
    print("^3[cfGarages DEBUG] Resultado serverVehicle -> netExist:", netExist, "netVeh:", netVeh, "^7")

    if netExist then
        vCLIENT.createVehicle(-1,mHash,netVeh,vehicle[1].engine,vehMods,vehicle[1].windows,vehicle[1].tyres,vehName,vehPlate)
        TriggerEvent("engine:tryFuel",vehPlate,vehicle[1].fuel)
        vehSpawn[vehPlate] = { user_id,vehName,netVeh }

        local plates = GlobalState["vehPlates"] or {}
        plates[vehPlate] = user_id
        GlobalState["vehPlates"] = plates
        TriggerClientEvent("dynamic:closeSystem",source)
    else
        TriggerClientEvent("Notify",source,"vermelho","Não foi possível criar o veículo. Verifique se o modelo está instalado corretamente.",6000)
    end

    retirando[vehPlate] = nil
end)

RegisterCommand("car",function(source,args,rawCommand)
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.hasGroup(user_id,"Admin") and args[1] then
			local ped = GetPlayerPed(source)
			local coords = GetEntityCoords(ped)
			local heading = GetEntityHeading(ped)
			local vehPlate = "VEH"..math.random(10000,99999)
			local netExist,netVeh,mHash,myVeh = serverVehicle(args[1],coords["x"],coords["y"],coords["z"],heading,vehPlate,200,nil,1000)

			if not netExist then
				return
			end

			vCLIENT.createVehicle(-1,mHash,netVeh,1000,nil,false,false,args[1],vehPlate)
			vehSpawn[vehPlate] = { user_id,args[1],netVeh }
			TriggerEvent("engine:tryFuel",vehPlate,100)
			SetPedIntoVehicle(ped,myVeh,-1)

			local vehPlates = GlobalState["vehPlates"]
			vehPlates[vehPlate] = user_id
			GlobalState["vehPlates"] = vehPlates
			SendWebhookMessage(webhookoscar,"[CARADMIN] ID: "..user_id.." | SPAWNOU: "..tostring(args[1]).." | Data: "..os.date("%d/%m/%Y %H:%M:%S"))
		end
	end
end)

	local user_id = vRP.getUserId(source)
	if user_id then
		if GlobalState["vehPlates"][vehPlate] == user_id then
			vRP.generateItem(user_id,"vehkey-"..vehPlate,1,true,false)
		end
	end
end)

RegisterServerEvent("garages:lockVehicle")
AddEventHandler("garages:lockVehicle",function(vehNet,vehPlate)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if GlobalState["vehPlates"][vehPlate] == user_id then
			TriggerEvent("garages:keyVehicle",source,vehNet)
		end
	end
end)

RegisterServerEvent("garages:keyVehicle")
AddEventHandler("garages:keyVehicle",function(source,vehNet)
	local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
	local doorStatus = GetVehicleDoorLockStatus(idNetwork)

	if 1 >= parseInt(doorStatus) then
		TriggerClientEvent("Notify",source,"locked","Veículo trancado.",5000)
		TriggerClientEvent("sounds:source",source,"locked",0.4)
		SetVehicleDoorsLocked(idNetwork,2)
	else
		TriggerClientEvent("Notify",source,"unlocked","Veículo destrancado.",5000)
		TriggerClientEvent("sounds:source",source,"unlocked",0.4)
		SetVehicleDoorsLocked(idNetwork,1)
	end

	if not vRPC.inVehicle(source) then
		vRPC.playAnim(source,true,{"anim@mp_player_intmenu@key_fob@","fob_click"},false)
		Citizen.Wait(400)
		vRPC.stopAnim(source)
	end
end)

function cRP.tryDelete(vehNet,vehEngine,vehBody,vehFuel,vehDoors,vehWindows,vehTyres,vehPlate)
	if vehSpawn[vehPlate] then
		local user_id = vehSpawn[vehPlate][1]
		local vehName = vehSpawn[vehPlate][2]

		if 100 >= parseInt(vehEngine) then
			vehEngine = 100
		end

		if 100 >= parseInt(vehBody) then
			vehBody = 100
		end

		if parseInt(vehFuel) >= 100 then
			vehFuel = 100
		end

		if 0 >= parseInt(vehFuel) then
			vehFuel = 0
		end

		local vehicle = vRP.query("vehicles/selectVehicles",{ user_id = user_id, vehicle = vehName })
		if vehicle[1] ~= nil then
			vRP.execute("vehicles/updateVehicles",{ user_id = user_id, vehicle = vehName, nitro = GlobalState["Nitro"][vehPlate] or 0, engine = parseInt(vehEngine), body = parseInt(vehBody), fuel = parseInt(vehFuel), doors = json.encode(vehDoors), windows = json.encode(vehWindows), tyres = json.encode(vehTyres) })
		end
	end

	TriggerEvent("garages:deleteVehicle",vehNet,vehPlate)
end

RegisterServerEvent("garages:deleteVehicleAdmin")
AddEventHandler("garages:deleteVehicleAdmin",function(entity)
	local user_id = vRP.getUserId(source)
	if not user_id or not vRP.hasPermission(user_id,"Admin") or type(entity) ~= "table" then return end
	TriggerEvent("garages:deleteVehicle",entity[1],entity[2])
end)

AddEventHandler("garages:deleteVehicle",function(vehNet,vehPlate)
	if GlobalState["vehPlates"][vehPlate] then
		local vehPlates = GlobalState["vehPlates"]
		vehPlates[vehPlate] = nil
		GlobalState["vehPlates"] = vehPlates
	end

	if GlobalState["Nitro"] and GlobalState["Nitro"][vehPlate] then
		local Nitro = GlobalState["Nitro"]
		Nitro[vehPlate] = nil
		GlobalState["Nitro"] = Nitro
	end

	if vehSignal[vehPlate] then
		vehSignal[vehPlate] = nil
	end

	if vehSpawn[vehPlate] then
		vehSpawn[vehPlate] = nil
	end

	local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
	if DoesEntityExist(idNetwork) and not IsPedAPlayer(idNetwork) and GetEntityType(idNetwork) == 2 then
		if GetVehicleNumberPlateText(idNetwork) == vehPlate then
			DeleteEntity(idNetwork)
		end
	end
end)
local pendingHomeGarage = {}
AddEventHandler("garages:authorizeHomeGarage", function(playerSource, user_id, homeName)
    if type(playerSource) ~= "number" or type(homeName) ~= "string" or vRP.getUserId(playerSource) ~= user_id then return end
    local ped = GetPlayerPed(playerSource)
    if not ped or ped == 0 then return end
    pendingHomeGarage[playerSource] = { user_id = user_id, name = homeName, position = GetEntityCoords(ped), expires = GetGameTimer() + 600000 }
end)
AddEventHandler("playerDropped", function() pendingHomeGarage[source] = nil end)

local function finiteCoordinate(v)
    return type(v) == "number" and v == v and v > -100000 and 100000 > v
end

RegisterServerEvent("garages:updateGarages")
AddEventHandler("garages:updateGarages",function(homeName,homeInfos)
    local playerSource = source
    local pending = pendingHomeGarage[playerSource]
    if not pending or pending.name ~= homeName or pending.user_id ~= vRP.getUserId(playerSource) or GetGameTimer() > pending.expires then return end
    if type(homeInfos) ~= "table" or type(homeInfos["1"]) ~= "table" then return end
    local spawn = homeInfos["1"]
    if not finiteCoordinate(homeInfos.x) or not finiteCoordinate(homeInfos.y) or not finiteCoordinate(homeInfos.z) or not finiteCoordinate(spawn[1]) or not finiteCoordinate(spawn[2]) or not finiteCoordinate(spawn[3]) or not finiteCoordinate(spawn[4]) then return end
    local ped = GetPlayerPed(playerSource)
    if not ped or ped == 0 then return end
    local current = GetEntityCoords(ped)
    local entry = vector3(homeInfos.x,homeInfos.y,homeInfos.z)
    local spawnPoint = vector3(spawn[1],spawn[2],spawn[3])
    if #(current - spawnPoint) > 5.0 or #(entry - spawnPoint) > 25.0 or #(pending.position - spawnPoint) > 100.0 then return end
    pendingHomeGarage[playerSource] = nil
    local permission = vRP.query("propertys/userPermissions",{ name = homeName, user_id = pending.user_id })
    if not permission or not permission[1] or 1 > (tonumber(permission[1].owner) or 0) then return end
    homeInfos = { x = homeInfos.x, y = homeInfos.y, z = homeInfos.z, ["1"] = { spawn[1],spawn[2],spawn[3],spawn[4] } }
	garageLocates[homeName] = { ["name"] = homeName, ["payment"] = false }

	local configFile = LoadResourceFile("logsystem","garageConfig.json")
	local configTable = json.decode(configFile) or {}
	configTable[homeName] = { ["name"] = homeName, ["payment"] = false }
	SaveResourceFile("logsystem","garageConfig.json",json.encode(configTable),-1)

	local locatesFile = LoadResourceFile("logsystem","garageLocates.json")
	local locatesTable = json.decode(locatesFile) or {}
	locatesTable[homeName] = homeInfos
	SaveResourceFile("logsystem","garageLocates.json",json.encode(locatesTable),-1)

	TriggerClientEvent("garages:updateLocs",-1,homeName,homeInfos)
end)

AddEventHandler("garages:removeGarages",function(homeName)
	if garageLocates[homeName] then
		garageLocates[homeName] = nil

		local configFile = LoadResourceFile("logsystem","garageConfig.json")
		local configTable = json.decode(configFile) or {}
		if configTable[homeName] then
			configTable[homeName] = nil
			SaveResourceFile("logsystem","garageConfig.json",json.encode(configTable),-1)
		end

		local locatesFile = LoadResourceFile("logsystem","garageLocates.json")
		local locatesTable = json.decode(locatesFile) or {}
		if locatesTable[homeName] then
			locatesTable[homeName] = nil
			SaveResourceFile("logsystem","garageLocates.json",json.encode(locatesTable),-1)
		end

		TriggerClientEvent("garages:updateRemove",-1,homeName)
	end
end)

Citizen.CreateThread(function()
	local configFile = LoadResourceFile("logsystem","garageConfig.json")
	local configTable = json.decode(configFile) or {}

	for k,v in pairs(configTable) do
		v["payment"] = false
		garageLocates[k] = v
	end
end)

AddEventHandler("playerConnect",function(user_id,source)
	local locatesFile = LoadResourceFile("logsystem","garageLocates.json")
	local locatesTable = json.decode(locatesFile) or {}

	TriggerClientEvent("garages:allLocs",source,locatesTable)
end)

AddEventHandler("playerDisconnect",function(user_id)
	if searchTimers[user_id] then
		searchTimers[user_id] = nil
	end
end)

exports("vehSignal",function(vehPlate)
	return vehSignal[vehPlate]
end)

AddEventHandler("garages:createVehicle",function(veh,x,y,z)
    local source = source
    local user_id = vRP.getUserId(source)
    if user_id then
        local ped = GetPlayerPed(source)
        local heading = GetEntityHeading(ped)

        local mHash = GetHashKey(veh)
        local vehObject = CreateVehicle(mHash,x,y,z,heading,true,true)

        while not DoesEntityExist(vehObject) do
            Citizen.Wait(1)
        end

        local netVeh = NetworkGetNetworkIdFromEntity(vehObject)
        local vehPlate = "VEH"..parseInt(math.random(10000,99999) + user_id)
        vCLIENT.createPackge(-1,mHash,netVeh,vehPlate)
        TriggerEvent("engine:insertEngines",netVeh,100,"")
        TriggerEvent("plateEveryone",vehPlate)
    end
end)

RegisterServerEvent("garages:toggleFavorite")
AddEventHandler("garages:toggleFavorite", function(model)
    local source = source
    local user_id = vRP.getUserId(source)
    if user_id then
        local veh = vRP.query("vehicles/selectVehicles", { user_id = user_id, vehicle = model })
        if veh[1] then
            local newStatus = (tonumber(veh[1].favorite) == 1) and 0 or 1
            vRP.execute("vehicles/updateFavorite", { user_id = user_id, vehicle = model, favorite = newStatus })
            if newStatus == 1 then
                TriggerClientEvent("Notify", source, "amarelo", "Veículo adicionado aos favoritos.", 3000)
            end
        end
    end
end)
