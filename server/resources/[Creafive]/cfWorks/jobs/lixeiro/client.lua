local recycledBins = {}

CreateThread(function()
    while true do
        local idle = 1000
        if ActiveJob == "lixeiro" then
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            
            if not IsPedInAnyVehicle(ped, false) then
                for _, propName in pairs(Config.Garbage.props) do
                    local object = GetClosestObjectOfType(coords, 2.0, GetHashKey(propName), false, false, false)
                    
                    if DoesEntityExist(object) then
                        idle = 5
                        local objCoords = GetEntityCoords(object)
                        
                        if not recycledBins[object] then
                            DrawText3Ds(objCoords.x, objCoords.y, objCoords.z + 1.0, "~b~[E]~w~ RECICLAR")
                            
                            if IsControlJustPressed(0, 38) then
                                startRecycling(object)
                            end
                        end
                    end
                end
            end
        end
        Wait(idle)
    end
end)

function startRecycling(object)
    local ped = PlayerPedId()
    recycledBins[object] = true
    local dict, anim = table.unpack(Config.Garbage.anim)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    TriggerServerEvent("cfWorks:beginTask", "lixeiro")
    TaskPlayAnim(ped, dict, anim, 8.0, 8.0, 5000, 1, 0, false, false, false)
    TriggerEvent("progress", 5000, "Coletando lixo...") 
    Wait(5000)
    ClearPedTasks(ped)
    TriggerServerEvent("cfWorks:lixeiroReward")
    SetTimeout(Config.Garbage.cooldown, function()
        recycledBins[object] = nil
    end)
end

function DrawText3Ds(x,y,z, text)
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x,_y)
end