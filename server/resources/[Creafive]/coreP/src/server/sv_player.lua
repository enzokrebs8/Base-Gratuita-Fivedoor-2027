-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCORD
-----------------------------------------------------------------------------------------------------------------------------------------
function src.getDiscord()
	return GetNumPlayerIndices()
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCORD
-----------------------------------------------------------------------------------------------------------------------------------------
--function src.getPlayerName()
--	local source = source
--	local user_id = vRP.getUserId(source)
--	if user_id then
--		local identity = vRP.userIdentity(user_id)
--		if identity then 
--			return identity["name"],identity["name2"],user_id
--		else
--			return "Individuo","Indigente", user_id
--		end
--	end
--end
-------------------------------------------------------------------------------------------------------------------------------------------
-- ME
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("me",function(source,args,rawCommand)
	local user_id = vRP.getUserId(source)
	if user_id and args[1] then
		local message = string.sub(rawCommand:sub(4),1,100)

		local activePlayers = vRPC.activePlayers(source)
		for _,v in ipairs(activePlayers) do
			async(function()
				TriggerClientEvent("showme:pressMe",v,source,message,10)
			end)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPGRADESTRESS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("upgradeStress")
AddEventHandler("upgradeStress",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		vRP.upgradeStress(user_id,number)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DOWNGRADESTRESS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("downgradeStress")
AddEventHandler("downgradeStress",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		vRP.downgradeStress(user_id,number)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- STATUS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("status",function(source,args,rawCommand)
    local onlinePlayers = GetNumPlayerIndices()
    local policia = vRP.getUsersByPermission("Police")
    local paramedico = vRP.getUsersByPermission("Paramedic")
    local mec = vRP.getUsersByPermission("Mechanic")
    local staff = vRP.getUsersByPermission("Admin")
    local user_id = vRP.getUserId(source)
     TriggerClientEvent("Notify",source,"default","<bold><b>Jogadores</b>: <b>"..onlinePlayers.."<br>Administração</b>: <b>"..#staff.."<br>Policiais</b>: <b>"..#policia.."<br>Paramédicos</b>: <b>"..#paramedico.."<br>Mecânicos</b>: <b>"..#mec.."</b></bold>.",9000)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:KICKSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:kickSystem")
AddEventHandler("player:kickSystem",function(message)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if not vRP.hasGroup(user_id,"Admin") then
			vRP.kick(user_id,message)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- E
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("e",function(source,args,rawCommand)
	--[[ if exports["chat"]:statusChat(source) then ]]
		local user_id = vRP.getUserId(source)
		if user_id and vRP.getHealth(source) > 100 then
			if args[2] == "friend" then
				local otherPlayer = vRPC.nearestPlayer(source)
				if otherPlayer then
					if vRP.getHealth(otherPlayer) > 100 and not clientAPI.getHandcuff(otherPlayer) then
						local identity = vRP.userIdentity(user_id)
						if vRP.request(otherPlayer,"Pedido de <b>"..identity["name"].."</b> da animação <b>"..args[1].."</b>?") then
							TriggerClientEvent("emotes",otherPlayer,args[1])
							TriggerClientEvent("emotes",source,args[1])
						end
					end
				end
			else
				TriggerClientEvent("emotes",source,args[1])
			end
		end
	--[[ end ]]
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- E2
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("e2",function(source,args,rawCommand)
	--[[ if exports["chat"]:statusChat(source) then ]]
		local user_id = vRP.getUserId(source)
		if user_id and vRP.getHealth(source) > 100 then
			local otherPlayer = vRPC.nearestPlayer(source)
			if otherPlayer then
				if vRP.hasGroup(user_id,"Paramedic") then
					TriggerClientEvent("emotes",otherPlayer,args[1])
				end
			end
		end
	--[[ end ]]
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:DOORS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("player:Doors")
AddEventHandler("player:Doors",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local vehicle,vehNet = vRPC.vehList(source,5)
		if vehicle then
			local activePlayers = vRPC.activePlayers(source)
			for _,v in ipairs(activePlayers) do
				async(function()
					TriggerClientEvent("player:syncDoors",v,vehNet,number)
				end)
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETSALARY
-----------------------------------------------------------------------------------------------------------------------------------------
function src.getSalary()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.userPremium(user_id) then
			TriggerEvent("vRP:updateSalary",user_id,1000)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$1000</b> recebido.",5000)
		end

		if vRP.hasPermission(user_id,"Police") then
			TriggerEvent("vRP:updateSalary",user_id,2500)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$2.500</b> recebido.",5000)
		end	

		if vRP.hasPermission(user_id,"Bronze") then
			TriggerEvent("vRP:updateSalary",user_id,500)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$500</b> recebido.",5000)
		end	

		if vRP.hasPermission(user_id,"Prata") then
			TriggerEvent("vRP:updateSalary",user_id,1000)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$1.000</b> recebido.",5000)
		end	

		if vRP.hasPermission(user_id,"Ouro") then
			TriggerEvent("vRP:updateSalary",user_id,1500)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$1.500</b> recebido.",5000)
		end	

		if vRP.hasPermission(user_id,"Paramedic") then
			TriggerEvent("vRP:updateSalary",user_id,1500)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$2.500</b> recebido.",5000)
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- 911
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("911",function(source,args,rawCommand)
	--[[ if exports["chat"]:statusChat(source) then ]]
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and vRP.getHealth(source) > 100 then
			if vRP.hasGroup(user_id,"Police") then
				local department = "Police"
				if vRP.hasPermission(user_id,"State") then
					department = "STATE POLICE"
				elseif vRP.hasPermission(user_id,"PC") then
					department = "PC"
				elseif vRP.hasPermission(user_id,"Ranger") then
					department = "PARK RANGER"
				elseif vRP.hasPermission(user_id,"Corrections") then
					department = "CORRECTIONS"
				elseif vRP.hasPermission(user_id,"Policia") then
					department = "POLICIA"
				end

				local identity = vRP.userIdentity(user_id)
				local policeResult = vRP.numPermission("Police")
				for k,v in pairs(policeResult) do
					async(function()
						TriggerClientEvent("chatME",v,"^2911^3"..department.."^9"..identity["name"].."^0"..rawCommand:sub(4))
					end)
				end
			end
		end
	--[[ end ]]
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- 112
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("112",function(source,args,rawCommand)
	--[[ if exports["chat"]:statusChat(source) then ]]
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and vRP.getHealth(source) > 100 then
			if vRP.hasGroup(user_id,"Paramedic") then
				local identity = vRP.userIdentity(user_id)
				local paramedicResult = vRP.numPermission("Paramedic")
				for k,v in pairs(paramedicResult) do
					async(function()
						TriggerClientEvent("chatME",v,"^4112^9"..identity["name"].." "..identity["name2"].."^0"..rawCommand:sub(4))
					end)
				end
			end
		end
	--[[ end ]]
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOTSFIRED
-----------------------------------------------------------------------------------------------------------------------------------------
function src.shotsFired()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local ped = GetPlayerPed(source)
		local coords = GetEntityCoords(ped)
		local policeResult = vRP.numPermission("Police")

		for k,v in pairs(policeResult) do
			async(function()
				TriggerClientEvent("NotifyPush",v,{ code = 10, title = "Confronto em andamento", x = coords["x"], y = coords["y"], z = coords["z"], criminal = "Disparos de arma de fogo", blipColor = 6 })
			end)
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:CARRYPLAYER
-----------------------------------------------------------------------------------------------------------------------------------------
local playerCarry = {}
RegisterServerEvent("player:carryPlayer")
AddEventHandler("player:carryPlayer",function()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if not vRPC.inVehicle(source) then
			if playerCarry[user_id] then
				TriggerClientEvent("player:playerCarry",playerCarry[user_id],source)
				TriggerClientEvent("player:Commands",playerCarry[user_id],false)
				playerCarry[user_id] = nil
			else
				local otherPlayer = vRPC.nearestPlayer(source)
				if otherPlayer then
					playerCarry[user_id] = otherPlayer

					TriggerClientEvent("player:playerCarry",playerCarry[user_id],source)
					TriggerClientEvent("player:Commands",playerCarry[user_id],true)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERDISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDisconnect",function(user_id)
	if playerCarry[user_id] then
		TriggerClientEvent("player:Commands",playerCarry[user_id],false)
		playerCarry[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:WINSFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:winsFunctions")
AddEventHandler("player:winsFunctions",function(mode)
	local source = source
	local vehicle,vehNet = vRPC.vehSitting(source)
	if vehicle then
		local activePlayers = vRPC.activePlayers(source)
		for _,v in ipairs(activePlayers) do
			async(function()
				TriggerClientEvent("player:syncWins",v,vehNet,mode)
			end)
		end
	end
end)


-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:CVFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:cvFunctions")
AddEventHandler("player:cvFunctions",function(mode)
	local source = source
	local distance = 1.1

	if mode == "rv" then
		distance = 10.0
	end

	local otherPlayer = vRPC.nearestPlayer(source,distance)
	if otherPlayer then
		local user_id = vRP.getUserId(source)
		local consultItem = vRP.getInventoryItemAmount(user_id,"rope")
		if vRP.hasGroup(user_id,"Emergency") or consultItem[1] >= 1 then
			local vehicle,vehNet = vRPC.vehList(source,5)
			if vehicle then
				local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
				local doorStatus = GetVehicleDoorLockStatus(idNetwork)
			
				if parseInt(doorStatus) <= 1 then
					if mode == "rv" then
						clientAPI.removeVehicle(otherPlayer)
					elseif mode == "cv" then
						clientAPI.putVehicle(otherPlayer,vehNet)
					end
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:CHECKTRUNK
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:checkTrunk")
AddEventHandler("player:checkTrunk",function()
	local source = source
	local otherPlayer = vRPC.nearestPlayer(source)
	if otherPlayer then
		TriggerClientEvent("player:checkTrunk",otherPlayer)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- OUTFIT - REMOVER
-----------------------------------------------------------------------------------------------------------------------------------------
local removeFit = {
	["homem"] = {
		["hat"] = { item = -1, texture = 0 },
		["pants"] = { item = 14, texture = 0 },
		["vest"] = { item = 0, texture = 0 },
		["backpack"] = { item = 0, texture = 0 },
		["bracelet"] = { item = -1, texture = 0 },
		["decals"] = { item = 0, texture = 0 },
		["mask"] = { item = 0, texture = 0 },
		["shoes"] = { item = 5, texture = 0 },
		["tshirt"] = { item = 15, texture = 0 },
		["torso"] = { item = 15, texture = 0 },
		["accessory"] = { item = 0, texture = 0 },
		["watch"] = { item = -1, texture = 0 },
		["arms"] = { item = 15, texture = 0 },
		["glass"] = { item = 0, texture = 0 },
		["ear"] = { item = -1, texture = 0 }
	},
	["mulher"] = {
		["hat"] = { item = -1, texture = 0 },
		["pants"] = { item = 14, texture = 0 },
		["vest"] = { item = 0, texture = 0 },
		["backpack"] = { item = 0, texture = 0 },
		["bracelet"] = { item = -1, texture = 0 },
		["decals"] = { item = 0, texture = 0 },
		["mask"] = { item = 0, texture = 0 },
		["shoes"] = { item = 5, texture = 0 },
		["tshirt"] = { item = 15, texture = 0 },
		["torso"] = { item = 15, texture = 0 },
		["accessory"] = { item = 0, texture = 0 },
		["watch"] = { item = -1, texture = 0 },
		["arms"] = { item = 15, texture = 0 },
		["glass"] = { item = 0, texture = 0 },
		["ear"] = { item = -1, texture = 0 }
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:PRESETFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:outfitFunctions")
AddEventHandler("player:outfitFunctions",function(mode)
	local source = source
	local user_id = vRP.getUserId(source)
	print(user_id, mode)
	if user_id --[[ and not exports["cfHud"]:Repose(user_id) and not exports["cfHud"]:Wanted(user_id) ]] then
		if mode == "aplicar" then
			local result = vRP.getSrvdata("saveClothes:"..user_id)
			if result["pants"] ~= nil then
				TriggerClientEvent("updateRoupas",source,result)
				TriggerClientEvent("Notify",source,"verde","Roupas aplicadas.",3000)
			else
				TriggerClientEvent("Notify",source,"amarelo","Roupas não encontradas.",3000)
			end
		elseif mode == "preaplicar" then
			if vRP.userPremium(user_id) then
				local result = vRP.getSrvdata("premClothes:"..user_id)
				if result["pants"] ~= nil then
					TriggerClientEvent("updateRoupas",source,result)
					TriggerClientEvent("Notify",source,"verde","Roupas aplicadas.",3000)
				else
					TriggerClientEvent("Notify",source,"amarelo","Roupas não encontradas.",3000)
				end
			end
		elseif mode == "salvar" then
			local checkBackpack = vSKINSHOP.checkBackpack(source)
			if not checkBackpack then
				local custom = vSKINSHOP.getCustomization(source)
				if custom then
					vRP.setSrvdata("saveClothes:"..user_id,custom)
					TriggerClientEvent("Notify",source,"verde","Roupas salvas.",3000)
				end
			else
				TriggerClientEvent("Notify",source,"amarelo","Remova do corpo o acessório item.",5000)
			end
		elseif mode == "presalvar" then
			if vRP.userPremium(user_id) then
				local checkBackpack = vSKINSHOP.checkBackpack(source)
				if not checkBackpack then
					local custom = vSKINSHOP.getCustomization(source)
					if custom then
						vRP.setSrvdata("premClothes:"..user_id,custom)
						TriggerClientEvent("Notify",source,"verde","Roupas salvas.",3000)
					end
				else
					TriggerClientEvent("Notify",source,"amarelo","Remova do corpo o acessório item.",5000)
				end
			end
		elseif mode == "remover" then
			local model = vRP.modelPlayer(source)
			if model == "mp_m_freemode_01" then
				TriggerClientEvent("updateRoupas",source,removeFit["homem"])
			elseif model == "mp_f_freemode_01" then
				TriggerClientEvent("updateRoupas",source,removeFit["mulher"])
			end
		else
			TriggerClientEvent("skinshop:set"..mode,source)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ADD
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("add",function(source,args,rawCommand)
	--[[ if exports["chat"]:statusChat(source) then ]]
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and parseInt(args[2]) > 0 then
			local Group = args[1]
			local nuser_id = parseInt(args[2])

			local identity = vRP.userIdentity(nuser_id)
			if identity then
				if vRP.hasPermission(user_id,"set"..Group) then
					vRP.cleanPermission(nuser_id)
					vRP.setPermission(nuser_id,Group)
					TriggerClientEvent("Notify",source,"verde","Passaporte <b>"..nuser_id.."</b> adicionado.",5000)
				end
			end
		end
	--[[ end ]]
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- REM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("rem",function(source,args,rawCommand)
	--[[ if exports["chat"]:statusChat(source) then ]]
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and parseInt(args[2]) > 0 then
			local Group = args[1]
			local nuser_id = parseInt(args[2])

			local identity = vRP.userIdentity(nuser_id)
			if identity then
				if vRP.hasPermission(user_id,"set"..Group) then
					vRP.cleanPermission(nuser_id)
					TriggerClientEvent("Notify",source,"amarelo","Passaporte <b>"..nuser_id.."</b> removido.",5000)
				end
			end
		end
	--[[ end ]]
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DEATHLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("player:deathLogs")
AddEventHandler("player:deathLogs",function(nSource)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and source ~= nSource then
		local nuser_id = vRP.getUserId(nSource)
		if nuser_id then
			TriggerEvent("discordLogs","Deaths","**Matou:** "..user_id.."\n**Morreu:** "..nuser_id.."\n**Horário:** "..os.date("%H:%M:%S"),3092790)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCORDLINKS
-----------------------------------------------------------------------------------------------------------------------------------------
local discordLinks = {
	["Disconnect"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Airport"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Deaths"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Police"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["State"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Police"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Sheriff"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Ranger"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Corrections"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Paramedic"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Hackers"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Gemstones"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Badges"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2",
	["Suggestions"] = "https://discord.com/api/webhooks/1460722401565474828/LJQswe7smZPO91EfeBhjcQWviZpAbEFsYkSLpH_P53rWiUdA2W7tx0yD-tnRj6UXe1g2"
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCORDLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("discordLogs")
AddEventHandler("discordLogs",function(webhook,message,color)
	PerformHttpRequest(discordLinks[webhook],function(err,text,headers) end,"POST",json.encode({
		username = "Vice City",
		embeds = { { color = color, description = message } }
	}),{ ["Content-Type"] = "application/json" })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- BIKESBACKPACK
-----------------------------------------------------------------------------------------------------------------------------------------
function src.bikesBackpack()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local amountWeight = 10
		local myWeight = vRP.getWeight(user_id)

		if parseInt(myWeight) < 45 then
			amountWeight = 15
		elseif parseInt(myWeight) >= 45 and parseInt(myWeight) <= 79 then
			amountWeight = 10
		elseif parseInt(myWeight) >= 80 and parseInt(myWeight) <= 95 then
			amountWeight = 5
		elseif parseInt(myWeight) >= 100 and parseInt(myWeight) <= 148 then
			amountWeight = 2
		elseif parseInt(myWeight) >= 150 then
			amountWeight = 1
		end

		vRP.setWeight(user_id,amountWeight)
	end
end



function src.ClearGunsAnDead()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		TriggerEvent("inventory:clearWeapons",user_id)
	end
end	