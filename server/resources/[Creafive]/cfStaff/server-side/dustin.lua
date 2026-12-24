local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP")

tks = {}
Tunnel.bindInterface(GetCurrentResourceName(), tks)
vCLIENT = Tunnel.getInterface(GetCurrentResourceName())

function tks.requestPerm()
    local source = source
    local user_id = vRP.getUserId(source)
    if user_id and vRP.hasPermission(user_id, Config.permStaff) then
        return true
    end
    return false
end

function tks.getMyId()
    return vRP.getUserId(source)
end

function tks.getAllItems()
    local source = source
    local user_id = vRP.getUserId(source)
    
    if user_id and vRP.hasPermission(user_id, Config.permStaff) then
        local itemsGlobal = itemGlobal()
        local itemlist = {}
        
        for k, v in pairs(itemsGlobal) do
            table.insert(itemlist, { 
                item = k, 
                name = itemName(k),
                index = k,
                image = Config.ipItens..k..".png"
            })
        end
        return itemlist
    end
    return {}
end

RegisterServerEvent("staff_panel:spawnItem")
AddEventHandler("staff_panel:spawnItem", function(itemName, amount, target)
    local source = source
    local user_id = vRP.getUserId(source)
    local amount = tonumber(amount) or 1
    
    if not vRP.hasPermission(user_id, Config.permStaff) then return end

    local target_id = tonumber(target) or user_id
    vRP.giveInventoryItem(target_id, itemName, amount, true)
    
    TriggerClientEvent("Notify", source, "sucesso", "Você spawnou "..amount.."x "..itemName.." para o ID "..target_id)
end)

function tks.getAllVehicles()
    local source = source
    local user_id = vRP.getUserId(source)
    
    if user_id and vRP.hasPermission(user_id, Config.permStaff) then
        local vehiclesGlobal = vehicleGlobal() 
        local vehicleList = {}

        for k, v in pairs(vehiclesGlobal) do
            table.insert(vehicleList, {
                model = k,
                name = v.name or k,
                category = v.category or "Veículo",
                image = Config.ipVehicles..k..".png" 
            })
        end
        return vehicleList
    end
    return {}
end

local vehSpawn = {}
GlobalState["vehPlates"] = GlobalState["vehPlates"] or {}

function tks.spawnVehiclePush(model)
    local source = source
    local user_id = vRP.getUserId(source)
    
    if user_id and vRP.hasPermission(user_id, Config.permStaff) then
        local ped = GetPlayerPed(source)
        local coords = GetEntityCoords(ped)
        local heading = GetEntityHeading(ped)
        local vehPlate = "STAFF"..math.random(100,999)
        local netExist,netVeh,mHash,myVeh = serverVehicle(model,coords["x"],coords["y"],coords["z"],heading,vehPlate,200,nil,1000)

        if not netExist then return false end

        vCLIENT.createVehicle(-1,mHash,netVeh,1000,nil,false,false,model,vehPlate)
        vehSpawn[vehPlate] = { user_id, model, netVeh }
        TriggerEvent("engine:tryFuel",vehPlate,100)
        SetPedIntoVehicle(ped,myVeh,-1)

        local vehPlates = GlobalState["vehPlates"]
        vehPlates[vehPlate] = user_id
        GlobalState["vehPlates"] = vehPlates
        
        TriggerClientEvent("Notify", source, "sucesso", "Veículo "..model.." spawnado com sucesso.")
        return true
    end
    return false
end

function serverVehicle(model,x,y,z,heading,vehPlate,nitroFuel,vehDoors,vehBody)
    local spawnVehicle = 0
    local mHash = GetHashKey(model)
    local myVeh = CreateVehicle(mHash,x,y,z,heading,true,true)

    while not DoesEntityExist(myVeh) and spawnVehicle <= 1000 do
        spawnVehicle = spawnVehicle + 1
        Wait(10)
    end

    if DoesEntityExist(myVeh) then
        SetVehicleNumberPlateText(myVeh,vehPlate)
        SetVehicleBodyHealth(myVeh,vehBody + 0.0)

        local netVeh = NetworkGetNetworkIdFromEntity(myVeh)

        if model ~= "wheelchair" then
            local idNetwork = NetworkGetEntityFromNetworkId(netVeh)
            SetVehicleDoorsLocked(idNetwork,2)
            local Nitro = GlobalState["Nitro"]
            Nitro[vehPlate] = nitroFuel or 0
            GlobalState["Nitro"] = Nitro
        end
        return true,netVeh,mHash,myVeh
    end
    return false
end