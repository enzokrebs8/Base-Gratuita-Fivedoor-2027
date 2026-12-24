-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP_MANAGER:VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- LOGLIST
-----------------------------------------------------------------------------------------------------------------------------------------
local logList = {
   ["Gemstones"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["logItem"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
   ["Wladmin"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",

   
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- EXTRACTDISCORD
-----------------------------------------------------------------------------------------------------------------------------------------
local function extractDiscord(src)
    local discord = ""

    for i = 0, GetNumPlayerIdentifiers(src) - 1 do
        local id = GetPlayerIdentifier(src, i)

        if string.find(id,"discord") then
            discord = id
        end
    end

    return discord
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- EXTRACTIDENTIFIERS
-----------------------------------------------------------------------------------------------------------------------------------------
function ExtractIdentifiers(src)
    local identifiers = {
        steam = "",
        ip = "",
        discord = "",
        license = "",
        xbl = "",
        live = ""
    }

    for i = 0, GetNumPlayerIdentifiers(src) - 1 do
        local id = GetPlayerIdentifier(src, i)

        if string.find(id, "steam") then
            identifiers.steam = id
        elseif string.find(id, "ip") then
            identifiers.ip = id
        elseif string.find(id, "discord") then
            identifiers.discord = id
        elseif string.find(id, "license") then
            identifiers.license = id
        elseif string.find(id, "xbl") then
            identifiers.xbl = id
        elseif string.find(id, "live") then
            identifiers.live = id
        end
    end

    return identifiers
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SENDLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
function sendLogs(user_id,data)
    local user_id = parseInt(user_id)
    local identity = vRP.getUserIdentity(user_id)

    local infos = extractDiscord(vRP.getUserSource(user_id))
    
    PerformHttpRequest(logList[data.webhook], function(err, text, headers)
    end, "POST", json.encode({
        username = "FEELING",
        avatar_url = "https://cdn.discordapp.com/attachments/862806775039918090/887696739124006982/GIF_-_DLRP.gif",
        embeds = {
            {
                color = 3092790,
                description = "**ID:** "..user_id.."\n**NOME:** "..identity.name.." ".. identity.firstname.."\n**DISCORD:** <@"..infos:gsub("discord:", "")..">\n\n```"..data.text.."\n```",
            }
        }
    }), { ["Content-Type"] = "application/json" })
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SENDLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
function sendLogs2(user_id,data)
    local source = source
    local user_id = parseInt(user_id)
    local identity = vRP.getUserIdentity(user_id)

    local infos = ExtractIdentifiers(vRP.getUserSource(user_id))
    
    PerformHttpRequest(logList[data.webhook], function(err, text, headers)
    end, "POST", json.encode({
        username = "FEELING",
        avatar_url = "https://cdn.discordapp.com/attachments/862806775039918090/887696739124006982/GIF_-_DLRP.gif",
        embeds = {
            {
            --title = identity.name.." "..identity.firstname.." #"..user_id,
            description = "**ID:** "..user_id.."\n**NOME:** "..identity.name.." ".. identity.firstname.."\n**DISCORD:** <@"..infos.discord:gsub("discord:", "").."> \n**STEAM:** "..infos.steam:gsub("steam:", "").." ("..GetPlayerName(vRP.getUserSource(user_id))..") \n\n"..data.text.."\n",
            thumbnail = {
                url = ""
            },
            footer = {
                text = "FEELING | Conectando às "..os.date("%H:%M:%S")
                --icon_url = ""
            },
            color = 3092790
        }
    }}), { ["Content-Type"] = "application/json" })
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SENDLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
function sendLogs3(user_id,data)
    local source = source
    local user_id = parseInt(user_id)
    local identity = vRP.getUserIdentity(user_id)
    local infos = ExtractIdentifiers(vRP.getUserSource(user_id))
    local rows = vRP.query('get_discord_by_id', { user_id=user_id })
    local discord = rows[1].discord

    PerformHttpRequest(logList[data.webhook], function(err, text, headers)
    end, "POST", json.encode({
        username = "FEELING",
        avatar_url = "https://cdn.discordapp.com/attachments/862806775039918090/887696739124006982/GIF_-_DLRP.gif",
        embeds = {
            {
            --title = identity.name.." "..identity.firstname.." #"..user_id,
            description = "**ID:** "..user_id.." \n**NOME:** "..identity.name.." ".. identity.firstname.."\n**DISCORD:** <@"..discord.."> \n\n```"..data.text.."```\n",
            thumbnail = {
                url = ""
            },
            footer = {
                text = "Desconectado às "..os.date("%H:%M:%S")
                --icon_url = ""
            },
            color = 3092790
        }
    }}), { ["Content-Type"] = "application/json" })
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- EXPORTS
-----------------------------------------------------------------------------------------------------------------------------------------
exports("sendLogs",sendLogs)
exports("sendLogs2",sendLogs2)
exports("sendLogs3",sendLogs3)