local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")

tks = {}
Tunnel.bindInterface(GetCurrentResourceName(), tks)
vSERVER = Tunnel.getInterface(GetCurrentResourceName())

local menuOpen = false

RegisterCommand("staff", function()
    if vSERVER.requestPerm() then
        openMenu()
    end
end)

function openMenu()
    if not menuOpen then
        menuOpen = true
        SetNuiFocus(true, true)
        
        local myId = vSERVER.getMyId()
        local items = vSERVER.getAllItems()
        local vehicles = vSERVER.getAllVehicles()
        
        SendNUIMessage({  
            action = "loadData", 
            myId = myId,
            items = items, 
            vehicles = vehicles 
        })
        SendNUIMessage({ action = "show" })
        StartScreenEffect("MenuMGIn", 0, true)
    end
end

RegisterNUICallback("closeMenu", function(data, cb)
    menuOpen = false
    SetNuiFocus(false, false)
    StopScreenEffect("MenuMGIn")
    cb('ok')
end)

RegisterNUICallback("spawnItemNUI", function(data, cb)
    TriggerServerEvent("staff_panel:spawnItem", data.item, data.amount, data.target)
    cb('ok')
end)

RegisterNUICallback("spawnVehicleNUI", function(data, cb)
    vSERVER.spawnVehiclePush(data.model)
    cb('ok')
end)