local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
vSERVER = Tunnel.getInterface("survival")


cRP = {}
Tunnel.bindInterface("survival",cRP)

local deadPlayer = false
local coma = false
local noCops = false
local busted = false
local cop = false
LocalPlayer["state"]["Active"] = false

AddEventHandler("onClientResourceStart", function(resourceName)
    if (GetCurrentResourceName() == resourceName) then
        LocalPlayer["state"]["Active"] = true
    end
end)

RegisterNetEvent("vRP:playerActive")
AddEventHandler("vRP:playerActive",function(user_id,name)
	LocalPlayer["state"]["Active"] = true

	Citizen.Wait(10000)

	SetEntityInvincible(ped,false)
end)

Citizen.CreateThread(function()
    while true do
        local sleep = 100
        if LocalPlayer["state"]["Active"] then
            local ped = PlayerPedId()
                if GetEntityHealth(ped) <= 101 and not coma then
                    coma = true

                    if IsPedInAnyVehicle(ped) then
                        TaskLeaveVehicle(ped,GetVehiclePedIsIn(ped),4160)
                    end
                    
                    local x,y,z = table.unpack(GetEntityCoords(ped))
                    NetworkResurrectLocalPlayer(x,y,z,true,true,false)

                    SetEntityHealth(ped,101)
                    SetEntityInvincible(ped,true)
                    TriggerEvent("inventory:Close",source)	
                    -- TriggerEvent("inventory:Buttons",source,true)
					TriggerEvent("player:blockCommands",source,true)
                    TriggerServerEvent("inventory:inComa",true)
                    TriggerServerEvent("pma-voice:toggleMute",true)
                    TriggerEvent("radio:outServers")
                -- TriggerEvent("hudActived",false)

                    SendNuiMessage(json.encode({ coma = true }))
                    activeFunction()
                    SetNuiFocus(true, true)
                end
            end 
        Wait(sleep)
    end
end)

function cRP.finishDeath()
	local ped = PlayerPedId()
	if GetEntityHealth(ped) <= 101 then
		deadPlayer = false
		TriggerEvent("hudActived",true)
		ClearPedBloodDamage(ped)
		SetEntityHealth(ped,200)
		SetEntityInvincible(ped,false)
        SetNuiFocus(false, false)
	end
end

function cRP.revivePlayer(health)
	SetEntityHealth(PlayerPedId(),health)
	SetEntityInvincible(PlayerPedId(),false)
	TriggerEvent("hudActived",true)
    SetNuiFocus(false, false)
    -- TriggerClientEvent("player:blockCommands",source,false)
	
	if deadPlayer then
		deadPlayer = false
		ClearPedTasks(PlayerPedId())
	end
end

function cRP.deadPlayer()
    return coma
end

local called = false

activeFunction = function()
    Citizen.CreateThread(function()
        while true do
            local ped = PlayerPedId()

            if GetEntityHealth(ped) > 101 and coma and not busted then
                coma = false
                TriggerServerEvent("inventory:inComa",false)
                TriggerServerEvent("pma-voice:toggleMute",false)
                -- TriggerEvent("inventory:Buttons",source,false)
                SendNuiMessage(json.encode({ coma = false}))
                SendNuiMessage(json.encode({ action = "hide"}))
                SetNuiFocus(false, false)
                called = false
            end

            if coma then
                SetPedToRagdoll(ped,2000,2000,0,0,0,0)
                SetEntityHealth(ped,101)
                BlockWeaponWheelThisFrame()
            end
            Citizen.Wait(4)
        end    
    end)
end

RegisterNUICallback("haveCops",function(data,cb)
    local bool = vSERVER.checkEmergency()
    if not bool then noCops = true end
    cb(bool)
end)

RegisterNUICallback("atualizeInfo",function()
    registerDeath()
end)

registerDeath = function()
    busted = true
    Citizen.CreateThread(function()
        while true do
            if GetEntityHealth(PlayerPedId()) <= 101 and coma then
                if IsDisabledControlJustPressed(0,47) then
                    vSERVER.ClearGunsAnDead()
                    revive(PlayerPedId())
                    vSERVER.ResetPedToHospital()
                    SendNuiMessage(json.encode({action = "hide"}))
                    return
                end
            end
            Citizen.Wait(1)
        end
    end)
end

local cure = false
function cRP.startCure()
	local ped = PlayerPedId()

	if cure then
		return
	end

	cure = true
	TriggerEvent("Notify","hospital","O tratamento começou, espere o paramédico libera-lo.",3000)

	if cure then
		repeat
			Citizen.Wait(1000)
			if GetEntityHealth(ped) > 101 then
				SetEntityHealth(ped,GetEntityHealth(ped)+1)
			end
		until GetEntityHealth(ped) >= 200 or GetEntityHealth(ped) <= 101
			TriggerEvent("Notify","hospital","Tratamento concluído.",3000)
			cure = false
			blockControls = false
	end
end

RegisterNetEvent("cop:Action")
AddEventHandler("cop:Action",function(bool)
    cop = bool
end)

revive = function(ped, hX, hY, hZ)
    called = false
    busted = false
    coma = false
    noCops = false
    SetNuiFocus(false, false)
    TriggerEvent("resetBleeding")
    TriggerEvent("resetDiagnostic")
    TriggerServerEvent("clearInventory")
    TriggerServerEvent("removerfinalizado")
    TriggerServerEvent("chest:playerDied")
    TriggerServerEvent("survival:playerNeeds")
    TriggerEvent("hudActived",true)
    ClearPedBloodDamage(ped)
    SetEntityInvincible(ped,false)
    DoScreenFadeOut(1000)
    SetEntityHealth(ped,400)
    SetPedArmour(ped,0)
    Citizen.Wait(1000)
    local rX = hX or -465.24
    local rY = hY or -294.23
    local rZ = hZ or 34.91
    
    SetEntityCoords(ped, rX+0.0001, rY+0.0001, rZ+0.0001, 1, 0, 0, 1)
    FreezeEntityPosition(ped,true)
    SetTimeout(5000,function()
        FreezeEntityPosition(ped,false)
        TriggerServerEvent("chest:playerDied")
        Citizen.Wait(1000)
        DoScreenFadeIn(1000)
    end)
end

RegisterNetEvent("survival:resetPlayer")
AddEventHandler("survival:resetPlayer",function()
    called = false
    busted = false
    coma = false
    noCops = false
end)

RegisterNUICallback("spawnLosSantos", function(data, cb)
    SetNuiFocus(false, false)
    vSERVER.ClearGunsAnDead()
    revive(PlayerPedId(), cfg.spawnLosSantos) 
    vSERVER.ResetPedToHospital()
    SendNuiMessage(json.encode({action = "hide"}))
    cb({ ok = true })
end)

RegisterNUICallback("spawnPaleto", function(data, cb)
    SetNuiFocus(false, false)
    vSERVER.ClearGunsAnDead()
    revive(PlayerPedId(), cfg.spawnPaleto)
    vSERVER.ResetPedToHospital()
    SendNuiMessage(json.encode({action = "hide"}))
    cb({ ok = true })
end)

RegisterNUICallback("respawn", function(data, cb)
    SetNuiFocus(false, false)
    vSERVER.ClearGunsAnDead()
    revive(PlayerPedId())
    vSERVER.ResetPedToHospital()
    SendNuiMessage(json.encode({action = "hide"}))
end)

local npcMedicActive = false

RegisterNUICallback("callDoctor", function(data, cb)
    SetNuiFocus(false, false) 
    TriggerEvent("Notify", "verde", "O socorro foi acionado! Uma ambulância está a caminho.", 5000)
    SpawnNPCMedico()
    cb({ ok = true })
end)

local npcMedicActive = false
local ambBlip = nil

function SpawnNPCMedico()
    if npcMedicActive then return end
    npcMedicActive = true

    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)

    local angulo = math.random(0, 360)
    local rad = math.rad(angulo)
    local distancia = 100.0
    
    local alvoX = coords.x + (math.cos(rad) * distancia)
    local alvoY = coords.y + (math.sin(rad) * distancia)

    local spawnPos = vector3(alvoX, alvoY, coords.z)
    local nodeHeading = 0.0

    local found, nodePos, heading = GetClosestVehicleNodeWithHeading(alvoX, alvoY, coords.z, 0, 3, 0)
    
    if found then
        spawnPos = nodePos
        nodeHeading = heading
    else
        found, nodePos, heading = GetClosestVehicleNodeWithHeading(coords.x, coords.y, coords.z, 0, 3, 0)
        if found then
            spawnPos = nodePos
            nodeHeading = heading
        end
    end

    TriggerServerEvent("survival:spawnAmbulanceServer", spawnPos, nodeHeading)
end

RegisterNetEvent("survival:receberAmbulancia")
AddEventHandler("survival:receberAmbulancia", function(vehNet, pedNet)
    Citizen.CreateThread(function()
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        while not NetworkDoesNetworkIdExist(vehNet) or not NetworkDoesNetworkIdExist(pedNet) do
            Citizen.Wait(100)
        end
        local veh = NetToVeh(vehNet)
        local medicPed = NetToPed(pedNet)
        NetworkRequestControlOfEntity(veh)
        NetworkRequestControlOfEntity(medicPed)
        SetPedIntoVehicle(medicPed, veh, -1)
        SetVehicleSiren(veh, true)
        SetVehicleEngineOn(veh, true, true, false)
        SetEntityAsMissionEntity(veh, true, true)
        ambBlip = AddBlipForEntity(veh)
        SetBlipSprite(ambBlip, 225)
        SetBlipColour(ambBlip, 1)
        SetBlipScale(ambBlip, 0.8)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString("Resgate SAMU")
        EndTextCommandSetBlipName(ambBlip)
        SetEntityAsMissionEntity(medicPed, true, true)
        SetEntityInvincible(medicPed, true)
        SetBlockingOfNonTemporaryEvents(medicPed, true)
        local ambHash = GetHashKey("ambulance")
        TaskVehicleDriveToCoord(medicPed, veh, coords.x, coords.y, coords.z, 30.0, 0, ambHash, 786603, 5.0, true)

        local timeout = GetGameTimer() + 60000

        while true do
            Citizen.Wait(1000)
            
            if GetEntityHealth(ped) > 101 or not coma then
                print("[SAMU] Cancelado por God.")
                LimparResgate(veh, medicPed)
                return
            end

            local dist = #(GetEntityCoords(medicPed) - coords)
            print("[SAMU] Distancia da ambulancia: " .. math.floor(dist) .. " metros.")

            if dist < 15.0 then break end

            if GetGameTimer() > timeout then
                print("[SAMU] Ambulancia presa! Teleportando...")
                SetEntityCoords(veh, coords.x + 8.0, coords.y, coords.z)
                break
            end
        end

        TaskLeaveVehicle(medicPed, veh, 0)
        Citizen.Wait(1500)
        TaskGoToCoordAnyMeans(medicPed, coords.x, coords.y, coords.z, 2.0, 0, 0, 786603, 0xbf800000)

        local walkTimeout = GetGameTimer() + 15000
        
        while true do
            Citizen.Wait(500)
            if GetEntityHealth(ped) > 101 or not coma then
                LimparResgate(veh, medicPed)
                return
            end
            if #(GetEntityCoords(medicPed) - coords) < 2.5 or GetGameTimer() > walkTimeout then
                break
            end
        end

        TaskStartScenarioInPlace(medicPed, "CODE_HUMAN_MEDIC_TEND_TO_DEAD", 0, true)
        TriggerEvent("Notify", "importante", "O paramédico está prestando os primeiros socorros...", 8000)
        
        local curadoPorAdmin = false
        for i = 1, 8 do
            Citizen.Wait(1000)
            if GetEntityHealth(ped) > 101 or not coma then
                curadoPorAdmin = true
                break
            end
        end

        ClearPedTasks(medicPed)

        if not curadoPorAdmin then
            vSERVER.ClearGunsAnDead()
            revive(ped, coords.x, coords.y, coords.z) 
            SendNuiMessage(json.encode({action = "hide"}))
            TriggerEvent("Notify", "sucesso", "Você foi salvo pelo SAMU municipal.", 5000)
        end

        Citizen.Wait(2000)
        TaskVehicleDriveWander(medicPed, veh, 15.0, 443)
        LimparResgate(veh, medicPed)
    end)
end)


function LimparResgate(veh, medicPed)
    if ambBlip and DoesBlipExist(ambBlip) then
        RemoveBlip(ambBlip)
    end
    SetEntityAsNoLongerNeeded(veh)
    SetEntityAsNoLongerNeeded(medicPed)
    npcMedicActive = false
end