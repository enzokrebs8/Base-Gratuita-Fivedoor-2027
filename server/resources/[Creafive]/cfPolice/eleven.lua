local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
vSERVER = Tunnel.getInterface("cfPolice")
vRPclient = Tunnel.getInterface("vRP")

RegisterCommand(configtablet.comando, function(_, args, rawCommand)
    Open()
end)

function Open()
    if vSERVER.checkPermission() then
        local horario = vSERVER.Horario()
        local crimes = configtablet.crimes
        local multas = configtablet.multas
        local oficiais = vSERVER.getOficiaisOnline()
        local identity = vSERVER.getMinhaIdentidade()

        SetNuiFocus(true,true)
        SendNUIMessage({ 
            action = "openSystem", 
            horario = horario,
            crimes = crimes,
            multas = multas,
            oficiais = oficiais,
            user = identity
        })
    end
end

RegisterNUICallback("closeMDT", function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback("searchPlayer", function(data, cb)
    local identity = vSERVER.VerificarIdentificacao(data.user_id)
    if identity then
        cb({ identity = identity })
    else
        cb({ identity = false })
    end
end)

function Close()
    SetNuiFocus(false,false)
    SendNUIMessage({ action = "closeSystem" })
end

Citizen.CreateThread(function()
	SetNuiFocus(false,false)
end)

function closeNui()
	SetNuiFocus(false,false)
	SendNUIMessage({ action = "closeSystem" })
end

RegisterNetEvent("tabletpolicia:open")
AddEventHandler("tabletpolicia:open", function()
    vSERVER.checkPermission()
    Open()
end)

RegisterNUICallback("closeSystem",function(data)
	Close()
end)

RegisterNUICallback("VerificarIdentificacao", function(data,cb)
	local name,sobrenome,phone,identidade,idade,imagem,fixa = vSERVER.VerificarIdentificacao(data.user)
	cb({ name = name , sobrenome = sobrenome, phone = phone, identidade = identidade, idade = idade, imagem = imagem, fixa = fixa })
end)

RegisterNUICallback("GerarCrimes", function(data,cb)
	local crimes = vSERVER.GerarCrimes()
	cb({ crimes = crimes })
end)

RegisterNUICallback("GerarMultas", function(data,cb)
	local multas = vSERVER.GerarMultas()
	cb({ multas = multas })
end)

RegisterNUICallback("GerarConfig", function(data,cb)
	local tempomaximo = vSERVER.GerarConfig()
	cb({ tempomaximo = tempomaximo })
end)

RegisterNUICallback("GerarConfigMulta", function(data,cb)
	local multamaxima = vSERVER.GerarConfigMulta()
	cb({ multamaxima = multamaxima })
end)

RegisterNUICallback("Prender", function(data,cb)
	local prender = vSERVER.Prender(data.user,data.servicos,data.desc)
	cb({ prender = prender })
end)

RegisterNUICallback("Multar", function(data,cb)
	local multar = vSERVER.Multar(data.user,data.valor,data.desc)
	cb({ multar = multar })
end)

RegisterNUICallback("AlterarImagem", function(data,cb)
    if data.url then
		vSERVER.AlterarImagem(data.user,data.url)
    end
end)

RegisterNUICallback("DeleteFixa", function(data,cb)
	local permissao = vSERVER.DeleteFixa(data.data)
    cb({ permissao = permissao })
end)

-- CreateThread(function ()
--     while true do
--         Wait(1)
--         local horario = vSERVER.Horario()
--         SendNUIMessage({ horario = horario })
--     end
-- end)

phone = false
phoneId = 0
RegisterNetEvent('camera:open')
AddEventHandler('camera:open', function()
    CreateMobilePhone(1)
	CellCamActivate(true, true)
	phone = true
    PhonePlayOut()
end)

frontCam = false

function CellFrontCamActivate(activate)
	return Citizen.InvokeNative(0x2491A93618B7D838, activate)
end

RegisterNUICallback('PostNewImage', function(data, cb)
    SetNuiFocus(false, false)
    CreateMobilePhone(1)
    CellCamActivate(true, true)
    takePhoto = true
    Citizen.Wait(4)

    while takePhoto do
        Citizen.Wait(4)

        if IsControlJustPressed(1, 27) then -- Toogle Mode
            frontCam = not frontCam
            CellFrontCamActivate(frontCam)
        elseif IsControlJustPressed(1, 177) then -- CANCEL
            DestroyMobilePhone()
            CellCamActivate(false, false)
            cb(nil)     
            takePhoto = false
            break
        elseif IsControlJustPressed(1, 176) then -- TAKE.. PIC
            exports['screenshot-basic']:requestScreenshotUpload('https://discord.com/api/webhooks/1289056596126597160/AzxDPgKOjg4ovdb18D18uLEb3MtZyY0KCbJhlK6pebLkWFT6wKt7pS8qJfijyETU32b6', 'files[]', function(data)
                local resp = json.decode(data)
                cb({resp.attachments[1].proxy_url})
                DestroyMobilePhone()
                CellCamActivate(false, false)
            end)
            takePhoto = false
        end

        

        HideHudComponentThisFrame(7)
        HideHudComponentThisFrame(8)
        HideHudComponentThisFrame(9)
        HideHudComponentThisFrame(6)
        HideHudComponentThisFrame(19)
        HideHudAndRadarThisFrame()
    end
    Citizen.Wait(800)
    Open()
end)