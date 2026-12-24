local menuOpen = false
local nativeMenu = false
local readyAt = 0
local function closeMenu()
    if not menuOpen then return end
    menuOpen = false
    SetNuiFocus(false, false)
    TriggerScreenblurFadeOut(250.0)
    SendNUIMessage({ action = 'close' })
    readyAt = GetGameTimer() + 400
end

local function openMenu()
    if menuOpen or nativeMenu or IsPauseMenuActive() or GetGameTimer() < readyAt then return end
    menuOpen = true
    SetNuiFocus(true, true)
    TriggerScreenblurFadeIn(250.0)
    SendNUIMessage({
        action = 'open', serverName = Config.ServerName,
        links = { store = Config.Links.store, help = Config.Links.help }
    })
end

local function openNative(menu)
    closeMenu()
    nativeMenu = true
    ActivateFrontendMenu(GetHashKey(menu or 'FE_MENU_VERSION_MP_PAUSE'), false, -1)
    CreateThread(function()
        Wait(500)
        while IsPauseMenuActive() do Wait(250) end
        nativeMenu = false
        readyAt = GetGameTimer() + 500
    end)
end

RegisterNUICallback('close', function(_, cb)
    closeMenu()
    cb({ ok = true })
end)

RegisterNUICallback('action', function(data, cb)
    if not menuOpen or type(data) ~= 'table' then cb({ ok = false }); return end
    local action = data.action
    if action == 'settings' then
        cb({ ok = true })
        openNative('FE_MENU_VERSION_LANDING_MENU')
    elseif action == 'map' then
        cb({ ok = true })
        openNative()
    elseif action == 'photo' then
        local command = Config.Links[action]
        if type(command) ~= 'string' or not command:match('^[%w_%-]+$') then
            cb({ ok = false, message = 'Esta função ainda não foi configurada pelo servidor.' })
            return
        end
        cb({ ok = true })
        closeMenu()
        ExecuteCommand(command)
    else
        cb({ ok = false })
    end
end)

CreateThread(function()
    while true do
        if nativeMenu then
            Wait(200)
        else
            Wait(0)
            if not menuOpen then
                DisableControlAction(0, Config.OpenControl, true)
                if IsDisabledControlJustPressed(0, Config.OpenControl) then openMenu() end
            end
        end
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        SetNuiFocus(false, false)
        TriggerScreenblurFadeOut(0.0)
    end
end)
