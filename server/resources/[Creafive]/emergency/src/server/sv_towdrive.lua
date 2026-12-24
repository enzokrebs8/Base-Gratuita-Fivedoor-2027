
-----------------------------------------------------------------------------------------------------------------------------------------
-- ITENSLIST
-----------------------------------------------------------------------------------------------------------------------------------------
local userList = {}
local towMissions = {}
local despawnLocates = {
	{ 403.1,-1633.41,29.28 },
	{ 1724.84,3715.31,34.22 },
	{ -305.45,6117.62,31.49 }
}
local vehModels = {
	"baller","jackal","mule","youga","mesa","nemesis","primo","biff","bison","seminole","zion2","landstalker","panto",
	"boxville2","premier","scrap","rhapsody","pcj","jester","superd","sentinel","bus","sentinel2","blazer2","asea",
	"regina","pounder","huntley","tornado","rubble","tribike","bjxl","patriot","ingot","serrano","fq2","bobcatxl",
	"journey","bfinjection","sanchez2","surfer2","caddy2","rebel2","bagger","dilettante","blista","hexer",
	"buffalo","emperor2","fugitive","rocoto","dukes","thrust","faggio2","double","camper","massacro","feltzer2",
	"sabregt","ninef2","banshee","infernus","bullet","coquette","phoenix","cavalcade","stratum","minivan","picador",
	"taco","glendale","intruder","ruffian","schafter2","asterope","mixer2","rumpo","exemplar","surfer","cavalcade2"
}
local vehRescue = {
	[1] = {
		{ 28.5,-854.84,30.33,158.75 },
		{ 252.45,-993.12,28.81,343.0 },
		{ 556.83,-862.98,40.42,269.3 },
		{ 1149.26,-887.2,52.72,170.08 },
		{ 1155.34,-1516.53,34.44,272.13 },
		{ 1373.69,-1681.71,58.97,212.6 },
		{ 1178.81,-2064.17,42.5,102.05 },
		{ 1050.14,-2168.41,31.49,172.92 },
		{ 961.48,-2457.54,28.07,82.21 },
		{ 291.67,-2488.37,6.12,0.0 },
		{ 405.66,-2179.16,15.43,294.81 },
		{ 416.83,-1968.63,23.02,42.52 },
		{ 175.5,-1890.31,23.35,65.2 },
		{ 44.56,-1883.22,21.72,51.03 },
		{ -222.87,-1792.68,29.28,119.06 },
		{ -351.04,-1664.13,18.35,331.66 },
		{ -511.33,-1336.99,28.98,345.83 },
		{ -513.07,-1280.71,26.52,155.91 },
		{ -691.92,-951.57,19.66,87.88 },
		{ -952.37,-1083.27,1.82,212.6 },
		{ -1213.22,-1217.7,7.25,192.76 },
		{ -1257.85,-1318.35,3.71,291.97 },
		{ -1286.37,-1391.73,4.03,107.72 },
		{ -1468.04,-876.73,10.09,65.2 },
		{ -2067.89,-372.87,11.46,65.2 },
		{ -1810.02,-336.98,43.24,317.49 },
		{ -1295.11,-75.57,46.45,257.96 },
		{ -849.42,-308.54,38.3,243.78 },
		{ -816.79,-214.54,36.92,28.35 },
		{ -1005.2,103.94,51.98,31.19 },
		{ -1082.61,455.74,76.35,328.82 },
		{ -1416.98,536.48,121.32,107.72 },
		{ -1106.72,789.79,163.97,189.93 },
		{ -613.22,979.3,240.3,277.8 },
		{ 51.47,1039.24,217.83,68.04 },
		{ 304.2,929.97,205.21,167.25 }
	},
	[2] = {
		{ 1879.32,3821.21,32.0,300.48 },
		{ 1966.01,3777.16,31.86,25.52 },
		{ 2187.55,3510.93,45.11,70.87 },
		{ 1754.84,3342.44,40.81,294.81 },
		{ 2008.58,3074.77,46.72,325.99 },
		{ 1537.71,2781.66,37.71,121.89 },
		{ 1168.17,2695.24,37.52,175.75 },
		{ 685.6,2707.86,40.12,87.88 },
		{ 646.21,2757.55,41.65,187.09 },
		{ 253.86,2634.52,44.82,96.38 },
		{ -6.81,2800.15,57.22,59.53 },
		{ 231.59,3094.28,42.12,102.05 },
		{ 225.71,3368.46,38.92,34.02 },
		{ 100.01,3460.58,39.39,0.0 },
		{ 437.64,3521.79,33.33,93.55 },
		{ 888.22,3656.44,32.5,181.42 },
		{ 1573.38,3768.74,34.26,306.15 },
		{ 1707.0,3876.76,34.53,5.67 },
		{ 1925.95,3871.48,32.0,116.23 },
		{ 2437.43,4005.0,36.7,246.62 },
		{ 2502.0,4197.8,39.58,209.77 }
	},
	[3] = {
		{ -325.38,6138.76,31.16,42.52 },
		{ -82.76,6561.0,31.16,223.94 },
		{ 23.69,6527.71,31.1,45.36 },
		{ 134.72,6652.75,31.32,226.78 },
		{ 21.24,6663.29,31.21,184.26 },
		{ -577.95,6108.47,7.95,5.67 },
		{ -433.78,6360.32,13.01,34.02 },
		{ -199.21,6562.95,10.75,314.65 },
		{ -681.17,5939.75,15.5,178.59 },
		{ -804.36,5556.76,32.01,221.11 },
		{ -971.22,5419.9,39.14,121.89 },
		{ -1291.04,5230.11,53.82,331.66 },
		{ -1463.12,5056.95,61.54,124.73 },
		{ -1732.24,4796.22,58.06,127.56 },
		{ 809.78,6485.31,23.05,266.46 },
		{ 1314.11,6511.21,19.46,133.23 },
		{ 1478.02,6352.05,23.4,297.64 },
		{ 1951.09,6200.55,44.6,204.1 },
		{ 1819.56,6372.82,39.51,82.21 },
		{ 1604.44,6542.75,14.68,11.34 }
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- TOGGLESERVICE
-----------------------------------------------------------------------------------------------------------------------------------------
function src.toggleService()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if userList[user_id] then
			local mission = towMissions[user_id]
			towMissions[user_id] = nil
			if mission and mission.net then TriggerEvent("garages:deleteVehicle",mission.net,mission.plate) end
			userList[user_id] = nil
		else
			userList[user_id] = source
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- TOWDRIVER:CALL
-----------------------------------------------------------------------------------------------------------------------------------------
-- Server-only event: towdriver:Call
AddEventHandler("towdriver:Call",function(source,vehName,vehPlate)
	local ped = GetPlayerPed(source)
	local coords = GetEntityCoords(ped)

	for k,v in pairs(userList) do
		async(function()
			TriggerClientEvent("NotifyPush",v,{ code = 51, title = "Registro de Veículo", x = coords["x"], y = coords["y"], z = coords["z"], vehicle = vehicleName(vehName).." - "..vehPlate, time = "Recebido às "..os.date("%H:%M"), blipColor = 33 })
		end)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PAYMENTMETHOD
-----------------------------------------------------------------------------------------------------------------------------------------
local function validIndex(value, maximum)
    value = tonumber(value)
    if not value or value ~= value or value % 1 ~= 0 or value < 1 or value > maximum then return nil end
    return value
end

function src.spawnTowVehicle(area, location, model)
    local srcPlayer = source
    local user_id = vRP.getUserId(srcPlayer)
    area = validIndex(area, #vehRescue)
    if not user_id or userList[user_id] ~= srcPlayer or not area or towMissions[user_id] then return false end
    location = validIndex(location, #vehRescue[area])
    model = validIndex(model, #vehModels)
    if not location or not model then return false end
    local spot = vehRescue[area][location]
    local ped = GetPlayerPed(srcPlayer)
    if not ped or ped == 0 or #(GetEntityCoords(ped) - vector3(spot[1],spot[2],spot[3])) > 110.0 then return false end
    -- Reserve before the export yields, preventing concurrent spawns.
    towMissions[user_id] = { spawning = true }
    local success, netId = exports["cfGarages"]:createTowVehicle(vehModels[model],spot[1],spot[2],spot[3],spot[4],nil,0,nil,100)
    if not success or not netId then towMissions[user_id] = nil return false end
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(vehicle) or userList[user_id] ~= srcPlayer then
        if DoesEntityExist(vehicle) then DeleteEntity(vehicle) end
        towMissions[user_id] = nil
        return false
    end
    towMissions[user_id] = { net = netId, plate = GetVehicleNumberPlateText(vehicle), started = GetGameTimer() }
    return true
end

function src.paymentMethod(netId)
    local srcPlayer = source
    local user_id = vRP.getUserId(srcPlayer)
    local mission = user_id and towMissions[user_id]
    netId = tonumber(netId)
    if not user_id or userList[user_id] ~= srcPlayer or not mission or not mission.net or netId ~= mission.net then return false end
    if GetGameTimer() - mission.started < 5000 then return false end
    local ped = GetPlayerPed(srcPlayer)
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if not ped or ped == 0 or not DoesEntityExist(vehicle) or GetEntityType(vehicle) ~= 2 then return false end
    if GetVehicleNumberPlateText(vehicle) ~= mission.plate then return false end
    local pos, vehiclePos = GetEntityCoords(ped), GetEntityCoords(vehicle)
    if #(pos - vehiclePos) > 20.0 then return false end
    local atDepot = false
    for _, depot in ipairs(despawnLocates) do
        local point = vector3(depot[1],depot[2],depot[3])
        if #(pos - point) <= 25.0 and #(vehiclePos - point) <= 30.0 then atDepot = true break end
    end
    if not atDepot then return false end
    if (vRP.inventoryWeight(user_id) + 3) > vRP.getWeight(user_id) then
        TriggerClientEvent("Notify",srcPlayer,"vermelho","Mochila cheia.",5000)
        return false
    end
    towMissions[user_id] = nil
    TriggerEvent("garages:deleteVehicle",netId,mission.plate)
    vRP.generateItem(user_id,"plastic",math.random(4,6),true)
    vRP.generateItem(user_id,"glass",math.random(4,6),true)
    vRP.generateItem(user_id,"rubber",math.random(4,6),true)
    vRP.generateItem(user_id,"aluminum",math.random(3,5),true)
    vRP.generateItem(user_id,"copper",math.random(3,5),true)
    return true
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- TOWDRIVER:SERVERTOW
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("towdriver:ServerTow")
AddEventHandler("towdriver:ServerTow",function(veh01,veh02,mode)
	local source = source
	veh01, veh02 = tonumber(veh01), tonumber(veh02)
	if not veh01 or not veh02 or veh01 <= 0 or veh02 <= 0 or veh01 % 1 ~= 0 or veh02 % 1 ~= 0 or veh01 == veh02 or (mode ~= "in" and mode ~= "out") then return end
	local ped = GetPlayerPed(source)
	local truck, vehicle = NetworkGetEntityFromNetworkId(veh01), NetworkGetEntityFromNetworkId(veh02)
	if not ped or ped == 0 or not DoesEntityExist(truck) or not DoesEntityExist(vehicle) or GetEntityType(truck) ~= 2 or GetEntityType(vehicle) ~= 2 then return end
	local model = GetEntityModel(truck)
	if model ~= GetHashKey("flatbed") and model ~= GetHashKey("flatbed2") then return end
	local playerPos, truckPos, vehiclePos = GetEntityCoords(ped), GetEntityCoords(truck), GetEntityCoords(vehicle)
	if #(playerPos - truckPos) > 25.0 or #(truckPos - vehiclePos) > 25.0 then return end
	local activePlayers = vRPC.activePlayers(source)
	for _,v in ipairs(activePlayers) do
		async(function()
			TriggerClientEvent("towdriver:ClientTow",v,veh01,veh02,mode)
		end)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERDISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDisconnect",function(user_id)
	local mission = towMissions[user_id]
	towMissions[user_id] = nil
	if mission and mission.net then TriggerEvent("garages:deleteVehicle",mission.net,mission.plate) end
	if userList[user_id] then
		userList[user_id] = nil
	end
end)