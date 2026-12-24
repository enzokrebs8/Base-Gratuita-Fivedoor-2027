local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")

-- Server-owned job state and pending actions. Client animation is not proof of completion.
local activeJobs, pendingJobs, taskCooldown = {}, {}, {}
local validJobs = { lixeiro = true, minerador = true, eletricista = true }

local function playerPosition(src)
    local ped = GetPlayerPed(src)
    if not ped or ped == 0 then return nil end
    return GetEntityCoords(ped)
end

local function taskPoint(job, id, pos)
    if job ~= "minerador" then return pos end
    id = tonumber(id)
    if not id or id % 1 ~= 0 then return nil end
    for _, spot in ipairs(Config.Minerador.Locais) do
        if spot.id == id and #(pos - spot.coords) <= 3.0 then return spot.coords end
    end
    return nil
end

RegisterNetEvent("cfWorks:beginTask", function(job, id)
    local src = source
    local user_id = vRP.getUserId(src)
    if not user_id or not validJobs[job] or activeJobs[src] ~= job then return end
    if pendingJobs[src] and GetGameTimer() - pendingJobs[src].started > 30000 then pendingJobs[src] = nil end
    if pendingJobs[src] then return end
    local pos = playerPosition(src)
    if not pos or GetVehiclePedIsIn(GetPlayerPed(src), false) ~= 0 then return end
    local point = taskPoint(job, id, pos)
    if not point then return end
    local key = job .. ":" .. math.floor(point.x / 3) .. ":" .. math.floor(point.y / 3) .. ":" .. math.floor(point.z / 3)
    local now = GetGameTimer()
    taskCooldown[user_id] = taskCooldown[user_id] or {}
    if (taskCooldown[user_id][key] or 0) > now then return end
    pendingJobs[src] = { job = job, pos = pos, point = point, key = key, started = now }
end)

function consumeJobTask(src, job)
    local task = pendingJobs[src]
    pendingJobs[src] = nil
    local user_id = vRP.getUserId(src)
    local pos = playerPosition(src)
    local now = GetGameTimer()
    if not task or not user_id or activeJobs[src] ~= job or task.job ~= job or not pos then return false end
    if now - task.started < 4500 or now - task.started > 30000 or #(pos - task.pos) > 4.0 then return false end
    if job == "minerador" and #(pos - task.point) > 3.0 then return false end
    if GetVehiclePedIsIn(GetPlayerPed(src), false) ~= 0 then return false end
    local cooldown = job == "minerador" and Config.Minerador.CooldownVolta or job == "lixeiro" and Config.Garbage.cooldown or Config.Eletricista.cooldown
    taskCooldown[user_id] = taskCooldown[user_id] or {}
    taskCooldown[user_id][task.key] = now + cooldown
    return true
end

AddEventHandler("playerDropped", function()
    local src = source
    activeJobs[src], pendingJobs[src] = nil, nil
end)

CreateThread(function()
    while true do
        Wait(60000)
        local now = GetGameTimer()
        for user_id, entries in pairs(taskCooldown) do
            for key, expires in pairs(entries) do
                if expires <= now then entries[key] = nil end
            end
            if not next(entries) then taskCooldown[user_id] = nil end
        end
    end
end)


vRP._prepare("vRP/get_job_progress", "SELECT job_id, xp, level, earned FROM cfworks WHERE user_id = @user_id")
vRP._prepare("vRP/update_job_progress", "INSERT INTO cfworks(user_id, job_id, xp, level, earned) VALUES(@user_id, @job_id, @xp, @level, @earned) ON DUPLICATE KEY UPDATE xp = @xp, level = @level, earned = @earned")

local function getXPForLevel(level)
    return level * 1000
end

local function getPlayerProgress(user_id)
    local progress = {}
    local rows = vRP.query("vRP/get_job_progress", { user_id = user_id }) or {}
    
    for _, v in pairs(rows) do
        progress[v.job_id] = { 
            xp = v.xp or 0, 
            level = v.level or 1, 
            earned = v.earned or 0 
        }
    end
    return progress
end

RegisterServerEvent("cfWorks:requestData")
AddEventHandler("cfWorks:requestData", function()
local source = source
    local user_id = vRP.getUserId(source)
    
    if user_id then
        local identity = vRP.userIdentity(user_id)
        local progress = getPlayerProgress(user_id)

        local totalFaturado = 0
        local totalXP = 0
        local jobsData = {}
        local jobsAtivosCount = 0

        for _, job in pairs(Config.Jobs) do
            local userJobData = progress[job.id] or { xp = 0, level = 1, earned = 0 }
            local currentEarned = tonumber(userJobData.earned) or 0
            local currentXP = tonumber(userJobData.xp) or 0

            totalFaturado = totalFaturado + currentEarned
            totalXP = totalXP + currentXP
            
            if currentEarned > 0 or currentXP > 0 then 
                jobsAtivosCount = jobsAtivosCount + 1 
            end
            
            table.insert(jobsData, {
                id = job.id,
                name = job.name,
                description = job.description,
                icon = job.icon,
                payment = job.payment,
                xp = currentXP,
                level = userJobData.level or 1,
                earned = currentEarned,
                maxXp = getXPForLevel(userJobData.level or 1)
            })
        end

        local payload = {
            name = identity.name .. " " .. identity.name2,
            level = 12,
            totalEarned = totalFaturado,
            isActive = true,
            validity = "Vitalícia",
            jobs = jobsData,
            stats = {
                activeJobs = jobsAtivosCount,
                totalJobs = #Config.Jobs,
                totalTasks = 523,
                totalXP = totalXP,
                avgEarnings = jobsAtivosCount > 0 and (totalFaturado / jobsAtivosCount) or 0
            }
        }
        
        TriggerClientEvent("cfWorks:updateUI", source, payload)
    end
end)

RegisterServerEvent("cfWorks:setJob")
AddEventHandler("cfWorks:setJob", function(jobId)
    local src = source
    local user_id = vRP.getUserId(src)
    if not user_id then return end
    if jobId == false then
        activeJobs[src], pendingJobs[src] = nil, nil
        TriggerClientEvent("cfWorks:jobSelected", src, false)
        return
    end
    local pos = playerPosition(src)
    if not validJobs[jobId] or not pos or #(pos - Config.JobCenter.pos) > 5.0 then return end
    activeJobs[src], pendingJobs[src] = jobId, nil
    TriggerClientEvent("cfWorks:jobSelected", src, jobId)
end)

function addJobXP(user_id, job_id, amount)
    if not user_id or not job_id or not amount then return end

    local rows = vRP.query("vRP/get_job_progress", { user_id = user_id })
    local xp, level, earned = 0, 1, 0
    
    for _, row in pairs(rows or {}) do
        if row.job_id == job_id then
            xp = tonumber(row.xp) or 0
            level = tonumber(row.level) or 1
            earned = tonumber(row.earned) or 0
            break
        end
    end

    xp = xp + amount
    local nextXP = getXPForLevel(level)

    if xp >= nextXP then
        xp = xp - nextXP
        level = level + 1
        local source = vRP.userSource(user_id)
        if source then
            TriggerClientEvent("Notify", source, "amarelo", "Você subiu para o <b>Nível "..level.."</b>!")
        end
    end

    vRP.execute("vRP/update_job_progress", { 
        user_id = user_id, 
        job_id = job_id, 
        xp = xp, 
        level = level,
        earned = earned
    })
end

function payment(user_id, job_id, amount)
    local rows = vRP.query("vRP/get_job_progress", { user_id = user_id })
    local xp, level, earned = 0, 1, 0
    
    for _, v in pairs(rows) do
        if v.job_id == job_id then
            xp, level, earned = v.xp, v.level, v.earned
        end
    end

    vRP.giveInventoryItem(user_id, "dollars", amount)
    earned = earned + amount

    vRP.execute("vRP/update_job_progress", { 
        user_id = user_id, 
        job_id = job_id, 
        xp = xp, 
        level = level,
        earned = earned
    })
end