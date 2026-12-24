ItemDeliver = {}
ItemUses = {}

local jobsDeliver = {
	burgershot3 = { service = "BurgerShot", money = 120 },
	burgershot4 = { service = "BurgerShot", money = 270 },
	pizzathis3 = { service = "PizzaThis", money = 120 },
	pizzathis4 = { service = "PizzaThis", money = 270 },
	uwucoffee3 = { service = "UwuCoffee", money = 120 },
	uwucoffee4 = { service = "UwuCoffee", money = 270 },
	beanmachine3 = { service = "BeanMachine", money = 120 },
	beanmachine4 = { service = "BeanMachine", money = 270 }
}

for name, data in pairs(jobsDeliver) do
	ItemDeliver[name] = function(source, user_id, amount, slot, totalName, splitName)
		if vDELIVER.Deliver(source,data.service) then
			if vRP.tryGetInventoryItem(user_id,totalName,amount,false,slot) then
				vDELIVER.Update(source)
				vRP.generateItem(user_id,"dollars",data.money,true)
				if vRP.userPremium(user_id) then
					vRP.generateItem(user_id,"dollars",10,true)
				end
				TriggerClientEvent("inventory:Update",source,"updateMochila")
			end
		end
	end
end

ItemDeliver["newspaper"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.lastVehicle(source,"bmx") then
		TriggerClientEvent("Notify",source,"amarelo","Precisa utilizar o veículo <b>BMX</b>.",3000)
		return
	end
	if exports["homes"]:initNewspapers(source) then
		vRP.generateItem(user_id,"dollars",60,true)
		if vRP.userPremium(user_id) then
			vRP.generateItem(user_id,"dollars",6,true)
		end
		vRP.removeInventoryItem(user_id,totalName,1,true)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
	end
end

ItemDeliver["backpack"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.getWeight(user_id) >= 100 then return end
	Active[user_id] = os.time() + 7
	TriggerClientEvent("Progress",source,7000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:blockButtons",source,true)
	vRPC.playAnim(source,true,{"clothingtie","try_tie_negative_a"},true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source,"one")
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRP.setWeight(user_id, 15)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["vehkey"] = function(source, user_id, amount, slot, totalName, splitName)
	local vehicle,vehNet,vehPlate = vRPC.vehList(source,5)
	if vehicle and vehPlate == splitName[2] then
		TriggerEvent("garages:keyVehicle",source,vehNet)
	end
end

ItemUses["newgarage"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,1,false,slot) then
		vRP.upgradeGarage(user_id)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
		TriggerClientEvent("Notify",source,"verde","Garagem liberada.",5000)
	end
end

ItemUses["newlocate"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,1,false,slot) then
		vRP.updateLocate(user_id)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
		TriggerClientEvent("Notify",source,"verde","Nacionalidade atualizada.",5000)
	end
end

ItemUses["newchars"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,1,false,slot) then
		vRP.upgradeChars(user_id)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
		TriggerClientEvent("Notify",source,"verde","Personagem liberado.",5000)
	end
end

ItemUses["wheelchair"] = function(source, user_id, amount, slot, totalName, splitName)
	local plateVehicle = "WCH"..math.random(10000,99999)
	if vRP.tryGetInventoryItem(user_id,totalName,1,false,slot) then
		TriggerEvent("plateEveryone",plateVehicle)
		vCLIENT.wheelChair(source,plateVehicle)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
	end
end

ItemUses["backpolice"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("skinshop:toggleBackpack",source,49)
end

ItemUses["cellphone"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("drugs:initService",source)
end

ItemUses["gemstone"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,amount,false,slot) then
		TriggerClientEvent("inventory:Update",source,"updateMochila")
		vRP.upgradeGemstone(user_id,amount)
	end
end

ItemUses["backpack"] = ItemDeliver["backpack"]

local animalModels = { rottweiler = "a_c_rottweiler", husky = "a_c_husky", shepherd = "a_c_shepherd", retriever = "a_c_retriever", poodle = "a_c_poodle", pug = "a_c_pug", westy = "a_c_westy", cat = "a_c_cat_01" }
for anim, model in pairs(animalModels) do
	ItemUses[anim] = function(source, user_id, amount, slot, totalName, splitName)
		TriggerClientEvent("dynamic:animalSpawn",source,model)
		vRPC.playAnim(source,true,{"rcmnigel1c","hailing_whistle_waive_a"},false)
	end
end

ItemUses["contract"] = function(source, user_id, amount, slot, totalName, splitName, nameItem)
	TriggerClientEvent("inventory:Close",source)
	TriggerEvent("homes:propItem",source,totalName,string.sub(totalName,9,10))
end

ItemUses["dismantle"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	if not vCLIENT.DismantleStatus(source) then
		vCLIENT.Dismantle(source,math.random(100,1001))
		vRP.removeInventoryItem(user_id,"dismantle",1,true)
	end
end

ItemUses["badge"] = function(source, user_id, amount, slot, totalName, splitName, nameItem)
	if openIdentity[user_id] then
		TriggerClientEvent("vRP:Identity",source)
		openIdentity[user_id] = nil
		vRPC.removeObjects(source)
	else
		local userIdentity = parseInt(splitName[2])
		local identity = vRP.userIdentity(userIdentity)
		if identity then
			openIdentity[user_id] = true
			TriggerClientEvent("inventory:Close",source)
			if nameItem == "badge04" then
				vRPC.createObjects(source,"paper_1_rcm_alt1-8","player_one_dual-8","prop_medic_badge",49,28422,0.065,0.029,-0.035,80.0,-1.90,75.0)
			else
				vRPC.createObjects(source,"paper_1_rcm_alt1-8","player_one_dual-8","prop_police_badge",49,28422,0.065,0.029,-0.035,80.0,-1.90,75.0)
			end
			TriggerClientEvent("vRP:Identity",source,{ mode = "fidentity", nome = identity["name"].." "..identity["name2"], nacionalidade = identity["locate"], passaporte = user_id, porte = identity["port"], sangue = bloodTypes(identity["blood"]) })
		end
	end
end

ItemUses["fidentity"] = function(source, user_id, amount, slot, totalName, splitName)
	if openIdentity[user_id] then
		TriggerClientEvent("vRP:Identity",source)
		openIdentity[user_id] = nil
	else
		local numberIdentity = parseInt(splitName[2])
		local identity = vRP.falseIdentity(numberIdentity)
		if identity then
			openIdentity[user_id] = true
			TriggerClientEvent("vRP:Identity",source,{ mode = "fidentity", nome = identity["name"].." "..identity["name2"], nacionalidade = identity["locate"], passaporte = numberIdentity, porte = identity["port"], sangue = bloodTypes(identity["blood"]) })
		end
	end
end

ItemUses["identity"] = function(source, user_id, amount, slot, totalName, splitName)
	if openIdentity[user_id] then
		TriggerClientEvent("vRP:Identity",source)
		openIdentity[user_id] = nil
	else
		local numberIdentity = parseInt(splitName[2])
		local identity = vRP.userIdentity(numberIdentity)
		if identity then
			openIdentity[user_id] = true
			if numberIdentity == user_id then
				local premium = "Não"
				if identity["premium"] > os.time() then
					premium = minimalTimers(identity["premium"] - os.time())
				end
				TriggerClientEvent("vRP:Identity",source,{ mode = "identity", nome = identity["name"].." "..identity["name2"], nacionalidade = identity["locate"], veiculos = identity["garage"], gemas = vRP.userGemstone(identity["steam"]), passaporte = numberIdentity, premium = premium, sangue = bloodTypes(identity["blood"]) })
			else
				TriggerClientEvent("vRP:Identity",source,{ mode = "fidentity", nome = identity["name"].." "..identity["name2"], nacionalidade = identity["locate"], passaporte = numberIdentity, sangue = bloodTypes(identity["blood"]) })
			end
		end
	end
end

ItemUses["namechange"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	local name = vKEYBOARD.keyArea(source,"Primeiro Nome:","")
	local name2 = vKEYBOARD.keyArea(source,"Segundo Nome:","")
	if name == "" or name2 == "" then return end
	if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
		TriggerClientEvent("Notify",source,"verde","Passaporte atualizado.",5000)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
		vRP.upgradeNames(user_id,name,name2)
	end
end

ItemUses["chip"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	local newPhone = vKEYBOARD.keyArea(source,"Digite o novo número no formato: XXX-XXX","")
	if newPhone == "" then return end
	if not vRP.userPhone(newPhone) then
		if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
			TriggerClientEvent("Notify",source,"verde","Telefone atualizado.",5000)
			TriggerEvent("smartphone:updatePhoneNumber",user_id,newPhone)
			vRP.upgradePhone(user_id,newPhone)
		end
	else
		TriggerClientEvent("Notify",source,"amarelo","Número escolhido já possui um proprietário.",5000)
	end
end

ItemUses["dices"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 10
	TriggerClientEvent("Progress",source,1750)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.playAnim(source,true,{"anim@mp_player_intcelebrationmale@wank","wank"},true)
	Citizen.CreateThread(function()
		Citizen.Wait(1750)
		Active[user_id] = nil
		vRPC.stopAnim(source,false)
		TriggerClientEvent("inventory:Buttons",source,false)
		local Dice = math.random(6)
		local activePlayers = vRPC.activePlayers(source)
		for _,v in ipairs(activePlayers) do
			async(function()
				TriggerClientEvent("showme:pressMe",v,source,"<img src='images/"..Dice..".png'>",10,true)
			end)
		end
	end)
end

ItemUses["deck"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	local card = math.random(13)
	local cards = { "A","2","3","4","5","6","7","8","9","10","J","Q","K" }
	local naipe = math.random(4)
	local naipes = { "de paus","de espada","de ouros","de copas" }
	local identity = vRP.userIdentity(user_id)
	TriggerClientEvent("chatME",source,"^5CARTAS^9"..identity["name"].." "..identity["name2"].."^0 tirou "..cards[card].." "..naipes[naipe].." do baralho.")
	local players = vRPC.nearestPlayers(source,5)
	for _,v in pairs(players) do
		TriggerClientEvent("chatME",v[2],"^5CARTAS^9"..identity["name"].." "..identity["name2"].."^0 tirou "..cards[card]..naipes[naipe].." do baralho.")
	end
end

local meds = { 
	bandage = { anim = {"amb@world_human_clipboard@male@idle_a","idle_c"}, time = 10, health = 15, cooldown = 60, stress = 3, sound = "bandage" },
	medkit = { anim = {"amb@world_human_clipboard@male@idle_a","idle_c"}, time = 20, health = 40, cooldown = 120, stress = 0, resetBleed = true },
	gauze = { anim = {"amb@world_human_clipboard@male@idle_a","idle_c"}, time = 5, health = 0, cooldown = 0, stress = 0, resetBleed = true, sound = "bandage" },
	analgesic = { anim = {"mp_suicide","pill"}, time = 3, health = 8, cooldown = 30, stress = 15 },
	oxy = { anim = {"mp_suicide","pill"}, time = 3, health = 8, cooldown = 30, stress = 15 }
}
for name, data in pairs(meds) do
	ItemUses[name] = function(source, user_id, amount, slot, totalName, splitName)
		if (Healths[user_id] == nil or os.time() > Healths[user_id]) or data.cooldown == 0 then
			if vRP.getHealth(source) > 101 and vRP.getHealth(source) < 200 then
				Active[user_id] = os.time() + data.time
				TriggerClientEvent("Progress",source,data.time * 1000)
				TriggerClientEvent("inventory:Close",source)
				TriggerClientEvent("inventory:Buttons",source,true)
				vRPC.playAnim(source,true,data.anim,true)
				Citizen.CreateThread(function()
					repeat
						if os.time() >= parseInt(Active[user_id]) then
							Active[user_id] = nil
							vRPC.stopAnim(source,false)
							TriggerClientEvent("inventory:Buttons",source,false)
							if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
								if data.sound then TriggerClientEvent("sounds:source",source,data.sound,0.5) end
								if data.resetBleed then TriggerClientEvent("resetBleeding",source) end
								if data.cooldown > 0 then Healths[user_id] = os.time() + data.cooldown end
								if data.stress > 0 then vRP.upgradeStress(user_id,data.stress) end
								if data.health > 0 then vRPC.updateHealth(source,data.health) end
							end
						end
						Citizen.Wait(100)
					until Active[user_id] == nil
				end)
			else
				TriggerClientEvent("Notify",source,"amarelo","Não pode utilizar de vida cheia ou nocauteado.",5000)
			end
		else
			local healTimers = parseInt(Healths[user_id] - os.time())
			TriggerClientEvent("Notify",source,"azul","Aguarde <b>"..healTimers.." segundos</b>.",5000)
		end
	end
end

ItemUses["sulfuric"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 3
	TriggerClientEvent("Progress",source,3000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.playAnim(source,true,{"mp_suicide","pill"},true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source,false)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRPC.downHealth(source,100)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["soap"] = function(source, user_id, amount, slot, totalName, splitName)
	if vPLAYER.checkSoap(source) then
		Active[user_id] = os.time() + 30
		TriggerClientEvent("Progress",source,30000)
		TriggerClientEvent("inventory:Close",source)
		TriggerClientEvent("inventory:Buttons",source,true)
		vRPC.playAnim(source,false,{"amb@world_human_bum_wash@male@high@base","base"},true)
		Citizen.CreateThread(function()
			repeat
				if os.time() >= parseInt(Active[user_id]) then
					Active[user_id] = nil
					vRPC.removeObjects(source)
					TriggerClientEvent("inventory:Buttons",source,false)
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						vPLAYER.cleanResidual(source)
					end
				end
				Citizen.Wait(100)
			until Active[user_id] == nil
		end)
	else
		TriggerClientEvent("Notify",source,"azul","Você não está com resíduos no corpo.",5000)
	end
end

ItemUses["joint"] = function(source, user_id, amount, slot, totalName, splitName)
	local consultItem = vRP.getInventoryItemAmount(user_id,"lighter")
	if consultItem[1] <= 0 then return end
	Active[user_id] = os.time() + 30
	TriggerClientEvent("Progress",source,30000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.createObjects(source,"amb@world_human_aa_smoke@male@idle_a","idle_c","prop_cs_ciggy_01",49,28422)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.removeObjects(source)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRP.weedTimer(user_id,1)
					vRP.downgradeHunger(user_id,5)
					vRP.downgradeThirst(user_id,5)
					vRP.downgradeStress(user_id,20)
					vPLAYER.movementClip(source,"move_m@shadyped@a")
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["lean"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 3
	TriggerClientEvent("Progress",source,3000)
	TriggerClientEvent("inventory:Close",source)
	vRPC.playAnim(source,true,{"mp_suicide","pill"},true)
	TriggerClientEvent("inventory:Buttons",source,true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source,false)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRP.chemicalTimer(user_id,10)
					vRP.downgradeStress(user_id,25)
					TriggerClientEvent("cleanEffectDrugs",source)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["ecstasy"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 3
	TriggerClientEvent("Progress",source,3000)
	TriggerClientEvent("inventory:Close",source)
	vRPC.playAnim(source,true,{"mp_suicide","pill"},true)
	TriggerClientEvent("inventory:Buttons",source,true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source,false)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRP.chemicalTimer(user_id,10)
					TriggerClientEvent("setEcstasy",source)
					TriggerClientEvent("setEnergetic",source,10,1.30)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["cocaine"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 5
	TriggerClientEvent("Progress",source,5000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.playAnim(source,true,{"anim@amb@nightclub@peds@","missfbi3_party_snort_coke_b_male3"},true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRP.chemicalTimer(user_id,10)
					TriggerClientEvent("setCocaine",source)
					TriggerClientEvent("setEnergetic",source,15,1.20)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["meth"] = function(source, user_id, amount, slot, totalName, splitName)
	if Armors[user_id] and os.time() < Armors[user_id] then
		local armorTimers = parseInt(Armors[user_id] - os.time())
		TriggerClientEvent("Notify",source,"azul","Aguarde <b>"..armorTimers.." segundos</b>.",5000)
		return
	end
	Active[user_id] = os.time() + 10
	TriggerClientEvent("Progress",source,10000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.playAnim(source,true,{"anim@amb@nightclub@peds@","missfbi3_party_snort_coke_b_male3"},true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					TriggerClientEvent("setMeth",source)
					Armors[user_id] = os.time() + 60
					vRP.chemicalTimer(user_id,10)
					vRP.setArmour(source,10)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["cigarette"] = function(source, user_id, amount, slot, totalName, splitName)
	local consultItem = vRP.getInventoryItemAmount(user_id,"lighter")
	if consultItem[1] <= 0 then return end
	Active[user_id] = os.time() + 60
	TriggerClientEvent("Progress",source,60000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.createObjects(source,"amb@world_human_aa_smoke@male@idle_a","idle_c","prop_cs_ciggy_01",49,28422)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.removeObjects(source)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vRP.downgradeStress(user_id,35)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["vape"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 10
	TriggerClientEvent("Progress",source,10000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.createObjects(source,"anim@heists@humane_labs@finale@keycards","ped_a_enter_loop","ba_prop_battle_vape_01",49,18905,0.08,-0.00,0.03,-150.0,90.0,-10.0)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRP.downgradeStress(user_id,5)
				vRPC.removeObjects(source,"one")
				TriggerClientEvent("inventory:Buttons",source,false)
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["tablet"] = function(source, user_id, amount, slot, totalName, splitName)
	vRPC.stopActived(source)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("tablet:openSystem",source)
end

ItemUses["binoculars"] = function(source, user_id, amount, slot, totalName, splitName)
	local ped = GetPlayerPed(source)
	if GetSelectedPedWeapon(ped) ~= GetHashKey("WEAPON_UNARMED") then return end
	Active[user_id] = os.time() + 5
	TriggerClientEvent("Progress",source,5000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				TriggerClientEvent("useBinoculos",source)
				TriggerClientEvent("inventory:Buttons",source,false)
				vRPC.createObjects(source,"amb@world_human_binoculars@male@enter","enter","prop_binoc_01",50,28422)
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["evidence"] = function(source, user_id, amount, slot, totalName, splitName, nameItem)
	local ped = GetPlayerPed(source)
	local coords = GetEntityCoords(ped)
	local distance = #(coords - vector3(312.45,-562.14,43.29))
	if distance <= 1.0 then
		local userSerial = vRP.userSerial(splitName[2])
		if userSerial then
			local identity = vRP.userIdentity(userSerial["id"])
			if identity then
				TriggerClientEvent("Notify",source,"amarelo","Evidência de <b>"..identity["name2"].."</b>.",5000)
			end
		end
	end
end

ItemUses["camera"] = function(source, user_id, amount, slot, totalName, splitName)
	local ped = GetPlayerPed(source)
	if GetSelectedPedWeapon(ped) ~= GetHashKey("WEAPON_UNARMED") then return end
	Active[user_id] = os.time() + 5
	TriggerClientEvent("Progress",source,5000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				TriggerClientEvent("useCamera",source)
				TriggerClientEvent("inventory:Buttons",source,false)
				vRPC.createObjects(source,"amb@world_human_paparazzi@male@base","base","prop_pap_camera_01",49,28422)
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["teddy"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	vRPC.createObjects(source,"impexp_int-0","mp_m_waremech_01_dual-0","v_ilev_mr_rasberryclean",49,24817,-0.20,0.46,-0.016,-180.0,-90.0,0.0)
end

ItemUses["rose"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	vRPC.createObjects(source,"anim@heists@humane_labs@finale@keycards","ped_a_enter_loop","prop_single_rose",49,18905,0.13,0.15,0.0,-100.0,0.0,-20.0)
end

ItemUses["firecracker"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.inVehicle(source) and not vCLIENT.checkCracker(source) then
		Active[user_id] = os.time() + 3
		TriggerClientEvent("Progress",source,3000)
		TriggerClientEvent("inventory:Close",source)
		TriggerClientEvent("inventory:Buttons",source,true)
		vRPC.playAnim(source,false,{"anim@mp_fireworks","place_firework_3_box"},true)
		Citizen.CreateThread(function()
			repeat
				if os.time() >= parseInt(Active[user_id]) then
					Active[user_id] = nil
					vRPC.stopAnim(source,false)
					TriggerClientEvent("inventory:Buttons",source,false)
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						TriggerClientEvent("inventory:Firecracker",source)
					end
				end
				Citizen.Wait(100)
			until Active[user_id] == nil
		end)
	end
end

ItemUses["gsrkit"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("gsr:openScanner",source,true)
end

ItemUses["gdtkit"] = function(source, user_id, amount, slot, totalName, splitName)
	local otherPlayer = vRPC.nearestPlayer(source)
	if otherPlayer then
		local nuser_id = vRP.getUserId(otherPlayer)
		local identity = vRP.userIdentity(nuser_id)
		if nuser_id and identity then
			Active[user_id] = os.time() + 10
			TriggerClientEvent("Progress",source,10000)
			TriggerClientEvent("inventory:Close",source)
			TriggerClientEvent("inventory:Buttons",source,true)
			Citizen.CreateThread(function()
				repeat
					if os.time() >= parseInt(Active[user_id]) then
						Active[user_id] = nil
						TriggerClientEvent("inventory:Buttons",source,false)
						if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
							local weed = vRP.weedReturn(nuser_id)
							local chemical = vRP.chemicalReturn(nuser_id)
							local alcohol = vRP.alcoholReturn(nuser_id)
							local chemStr = chemical == 0 and "Nenhum" or chemical == 1 and "Baixo" or chemical == 2 and "Médio" or "Alto"
							local alcoholStr = alcohol == 0 and "Nenhum" or alcohol == 1 and "Baixo" or alcohol == 2 and "Médio" or "Alto"
							local weedStr = weed == 0 and "Nenhum" or weed == 1 and "Baixo" or weed == 2 and "Médio" or "Alto"
							openIdentity[user_id] = true
							TriggerClientEvent("vRP:Identity",source,{ mode = "fidentity", nome = identity["name"].." "..identity["name2"], nacionalidade = identity["locate"], porte = identity["port"], sangue = bloodTypes(identity["blood"]) })
							TriggerClientEvent("Notify",source,"azul","<b>Químicos:</b> "..chemStr.."<br><b>Álcool:</b> "..alcoholStr.."<br><b>Drogas:</b> "..weedStr,8000)
						end
					end
					Citizen.Wait(100)
				until Active[user_id] == nil
			end)
		end
	end
end

ItemUses["nitro"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.inVehicle(source) then
		local vehicle,vehNet,vehPlate = vRPC.vehList(source,4)
		if vehicle then
			vRPC.stopActived(source)
			Active[user_id] = os.time() + 10
			TriggerClientEvent("Progress",source,10000)
			TriggerClientEvent("inventory:Close",source)
			TriggerClientEvent("inventory:Buttons",source,true)
			vRPC.playAnim(source,false,{"mini@repair","fixing_a_player"},true)
			local activePlayers = vRPC.activePlayers(source)
			for _,v in ipairs(activePlayers) do
				async(function() TriggerClientEvent("player:syncHoodOptions",v,vehNet,"open") end)
			end
			Citizen.CreateThread(function()
				repeat
					if os.time() >= parseInt(Active[user_id]) then
						Active[user_id] = nil
						vRPC.stopAnim(source,false)
						TriggerClientEvent("inventory:Buttons",source,false)
						if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
							local Nitro = GlobalState["Nitro"]
							Nitro[vehPlate] = 200
							GlobalState["Nitro"] = Nitro
						end
					end
					Citizen.Wait(100)
				until Active[user_id] == nil
				for _,v in ipairs(activePlayers) do
					async(function() TriggerClientEvent("player:syncHoodOptions",v,vehNet,"close") end)
				end
			end)
		end
	end
end

ItemUses["vest"] = function(source, user_id, amount, slot, totalName, splitName)
	if Armors[user_id] and os.time() < Armors[user_id] then
		local armorTimers = parseInt(Armors[user_id] - os.time())
		TriggerClientEvent("Notify",source,"azul","Aguarde <b>"..armorTimers.." segundos</b>.",5000)
		return
	end
	Active[user_id] = os.time() + 30
	TriggerClientEvent("Progress",source,30000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	vRPC.playAnim(source,true,{"clothingtie","try_tie_negative_a"},true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				vRPC.stopAnim(source,false)
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					Armors[user_id] = os.time() + 1800
					vRP.setArmour(source,100)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["GADGET_PARACHUTE"] = function(source, user_id, amount, slot, totalName, splitName)
	Active[user_id] = os.time() + 5
	TriggerClientEvent("Progress",source,5000)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	Citizen.CreateThread(function()
		repeat
			if os.time() >= parseInt(Active[user_id]) then
				Active[user_id] = nil
				TriggerClientEvent("inventory:Buttons",source,false)
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					vCLIENT.parachuteColors(source)
				end
			end
			Citizen.Wait(100)
		until Active[user_id] == nil
	end)
end

ItemUses["advtoolbox"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.inVehicle(source) then
		local vehicle,vehNet,vehPlate = vRPC.vehList(source,4)
		if vehicle then
			vRPC.stopActived(source)
			Active[user_id] = os.time() + 100
			TriggerClientEvent("inventory:Close",source)
			TriggerClientEvent("inventory:Buttons",source,true)
			vRPC.playAnim(source,false,{"mini@repair","fixing_a_player"},true)
			local activePlayers = vRPC.activePlayers(source)
			for _,v in ipairs(activePlayers) do
				async(function() TriggerClientEvent("player:syncHoodOptions",v,vehNet,"open") end)
			end
			if vTASKBAR.taskMechanic(source) then
				local numberItem = splitName[2]
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					numberItem = numberItem - 1
					if numberItem > 0 then
						vRP.giveInventoryItem(user_id,"advtoolbox-"..numberItem,1,false)
					end
					for _,v in ipairs(activePlayers) do
						async(function() TriggerClientEvent("inventory:repairVehicle",v,vehNet,vehPlate) end)
					end
					vRP.upgradeStress(user_id,2)
				end
			end
			for _,v in ipairs(activePlayers) do
				async(function() TriggerClientEvent("player:syncHoodOptions",v,vehNet,"close") end)
			end
			TriggerClientEvent("inventory:Buttons",source,false)
			vRPC.stopAnim(source,false)
			Active[user_id] = nil
		end
	end
end

ItemUses["toolbox"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.inVehicle(source) then
		local vehicle,vehNet,vehPlate = vRPC.vehList(source,4)
		if vehicle then
			vRPC.stopActived(source)
			Active[user_id] = os.time() + 100
			TriggerClientEvent("inventory:Close",source)
			TriggerClientEvent("inventory:Buttons",source,true)
			vRPC.playAnim(source,false,{"mini@repair","fixing_a_player"},true)
			local activePlayers = vRPC.activePlayers(source)
			for _,v in ipairs(activePlayers) do
				async(function() TriggerClientEvent("player:syncHoodOptions",v,vehNet,"open") end)
			end
			if vTASKBAR.taskMechanic(source) then
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					for _,v in ipairs(activePlayers) do
						async(function() TriggerClientEvent("inventory:repairVehicle",v,vehNet,vehPlate) end)
					end
					vRP.upgradeStress(user_id,2)
				end
			end
			for _,v in ipairs(activePlayers) do
				async(function() TriggerClientEvent("player:syncHoodOptions",v,vehNet,"close") end)
			end
			TriggerClientEvent("inventory:Buttons",source,false)
			vRPC.stopAnim(source,false)
			Active[user_id] = nil
		end
	end
end

ItemUses["lockpick"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vPLAYER.getHandcuff(source) then
		local vehicle,vehNet,vehPlate,vehName,vehBlock,vehHealth,vehClass = vRPC.vehList(source,4)
		if vehicle then
			if vehClass == 15 or vehClass == 16 or vehClass == 19 then return end
			if vRPC.inVehicle(source) and not vCLIENT.DismantleStatus(source) then
				vRPC.stopActived(source)
				vGARAGE.startAnimHotwired(source)
				Active[user_id] = os.time() + 100
				TriggerClientEvent("inventory:Close",source)
				TriggerClientEvent("inventory:Buttons",source,true)
				if vTASKBAR.taskLockpick(source) then
					if math.random(100) >= 20 then
						vRP.upgradeStress(user_id,2)
						TriggerEvent("plateEveryone",vehPlate)
						TriggerEvent("platePlayers",vehPlate,user_id)
						local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
						if GetVehicleDoorLockStatus(idNetwork) == 2 then SetVehicleDoorsLocked(idNetwork,1) end
						if vCLIENT.DismantleStatus(source) then TriggerClientEvent("target:Dismantles",source) end
					end
					if math.random(100) >= 75 then
						local activePlayers = vRPC.activePlayers(source)
						for _,v in ipairs(activePlayers) do
							async(function() TriggerClientEvent("inventory:vehicleAlarm",v,vehNet,vehPlate) end)
						end
						local coords = vRPC.getEntityCoords(source)
						local policeResult = vRP.getUsersByPermission("Police")
						for k,v in pairs(policeResult) do
							local policeSource = vRP.getUserSource(v)
							if policeSource then
								TriggerClientEvent("NotifyPush",policeSource,{ code = 31, title = "Roubo de Veículo", x = coords["x"], y = coords["y"], z = coords["z"], vehicle = vehicleName(vehName).." - "..vehPlate, time = "Recebido às "..os.date("%H:%M"), blipColor = 44 })
							end
						end
						if vCLIENT.DismantleStatus(source) then TriggerClientEvent("inventory:DisPed",source) end
					end
				end
				if parseInt(math.random(1000)) >= 900 then
					vRP.removeInventoryItem(user_id,totalName,1,false)
					TriggerClientEvent("itensNotify",source,{ "quebrou","lockpick",1,"Lockpick de Alumínio" })
				end
				TriggerClientEvent("inventory:Buttons",source,false)
				vGARAGE.stopAnimHotwired(source,vehicle)
				Active[user_id] = nil
			else
				vRPC.stopActived(source)
				Active[user_id] = os.time() + 100
				TriggerClientEvent("inventory:Close",source)
				TriggerClientEvent("inventory:Buttons",source,true)
				vRPC.playAnim(source,false,{"missfbi_s4mop","clean_mop_back_player"},true)
				if vCLIENT.DismantleStatus(source) and vehPlate == "DISM"..(1000 + user_id) then
					if vTASKBAR.taskLockpick(source) then
						vRP.upgradeStress(user_id,2)
						TriggerEvent("plateEveryone",vehPlate)
						local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
						if GetVehicleDoorLockStatus(idNetwork) == 2 then SetVehicleDoorsLocked(idNetwork,1) end
						local activePlayers = vRPC.activePlayers(source)
						for _,v in ipairs(activePlayers) do
							async(function() TriggerClientEvent("inventory:vehicleAlarm",v,vehNet,vehPlate) end)
						end
						if vCLIENT.DismantleStatus(source) then TriggerClientEvent("target:Dismantles",source) end
						if math.random(100) >= 75 then
							local coords = vRPC.getEntityCoords(source)
							local policeResult = vRP.numPermission("Police")
							for k,v in pairs(policeResult) do
								local policeSource = vRP.getUserSource(v)
								if policeSource then
									TriggerClientEvent("NotifyPush",policeSource,{ code = 31, title = "Roubo de Veículo", x = coords["x"], y = coords["y"], z = coords["z"], vehicle = vehicleName(vehName).." - "..vehPlate, time = "Recebido às "..os.date("%H:%M"), blipColor = 44 })
								end
							end
							if vCLIENT.DismantleStatus(source) then TriggerClientEvent("inventory:DisPed",source) end
						end
					end
				else
					if vTASKBAR.taskLockpick(source) then
						if math.random(100) >= 75 then
							vRP.upgradeStress(user_id,2)
							TriggerEvent("plateEveryone",vehPlate)
							local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
							if GetVehicleDoorLockStatus(idNetwork) == 2 then SetVehicleDoorsLocked(idNetwork,1) end
						end
						if math.random(100) >= 75 then
							local activePlayers = vRPC.activePlayers(source)
							for _,v in ipairs(activePlayers) do
								async(function() TriggerClientEvent("inventory:vehicleAlarm",v,vehNet,vehPlate) end)
							end
							local coords = vRPC.getEntityCoords(source)
							local policeResult = vRP.getUsersByPermission("Police")
							for k,v in pairs(policeResult) do
								local policeSource = vRP.getUserSource(v)
								if policeSource then
									TriggerClientEvent("NotifyPush",policeSource,{ code = 31, title = "Roubo de Veículo", x = coords["x"], y = coords["y"], z = coords["z"], vehicle = vehicleName(vehName).." - "..vehPlate, time = "Recebido às "..os.date("%H:%M"), blipColor = 44 })
								end
							end
						end
					end
				end
				if parseInt(math.random(1000)) >= 900 then
					vRP.removeInventoryItem(user_id,totalName,1,false)
					TriggerClientEvent("itensNotify",source,{ "quebrou","lockpick",1,"Lockpick de Alumínio" })
				end
				TriggerClientEvent("inventory:Buttons",source,false)
				vRPC.stopAnim(source,false)
				Active[user_id] = nil
			end
		end
	end
end

ItemUses["lockpick2"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vPLAYER.getHandcuff(source) then
		if exports["cfHud"]:Wanted(user_id) then return end
		local homeName = exports["homes"]:homesTheft(source)
		if homeName then
			vRPC.stopActived(source)
			vRP.upgradeStress(user_id,2)
			Active[user_id] = os.time() + 100
			TriggerClientEvent("inventory:Close",source)
			TriggerClientEvent("inventory:Buttons",source,true)
			vRPC.playAnim(source,false,{"missheistfbi3b_ig7","lift_fibagent_loop"},false)
			if vTASKBAR.taskLockpick(source) then
				exports["homes"]:enterHomes(source,user_id,homeName,true)
			else
				exports["homes"]:resetTheft(homeName)
			end
			if parseInt(math.random(1000)) >= 900 then
				vRP.generateItem(user_id,"brokenpick",1,false)
				vRP.removeInventoryItem(user_id,totalName,1,false)
				TriggerClientEvent("itensNotify",source,{ "quebrou","lockpick2",1,"Lockpick de Cobre" })
			end
			TriggerClientEvent("inventory:Buttons",source,false)
			vRPC.stopAnim(source,false)
			Active[user_id] = nil
		end
	end
end

ItemUses["blocksignal"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vPLAYER.getHandcuff(source) then
		local vehicle,vehNet,vehPlate = vRPC.vehList(source,4)
		if vehicle and vRPC.inVehicle(source) then
			if exports["garages"]:vehSignal(vehPlate) == nil then
				vRPC.stopActived(source)
				vGARAGE.startAnimHotwired(source)
				Active[user_id] = os.time() + 100
				TriggerClientEvent("inventory:Close",source)
				TriggerClientEvent("inventory:Buttons",source,true)
				if vTASKBAR.taskLockpick(source) then
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						TriggerClientEvent("Notify",source,"verde","<b>Bloqueador de Sinal</b> instalado.",5000)
						TriggerEvent("signalRemove",vehPlate)
					end
				end
				TriggerClientEvent("inventory:Buttons",source,false)
				vGARAGE.stopAnimHotwired(source)
				Active[user_id] = nil
			else
				TriggerClientEvent("Notify",source,"amarelo","<b>Bloqueador de Sinal</b> já instalado.",5000)
			end
		end
	end
end

ItemUses["postit"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("postit:initPostit",source)
end

local drinksData = {
	energetic = { prop = "prop_energy_drink", time = 15, thirst = 0, stress = -5, anim = "mp_player_intdrink", dict = "loop_bottle", custom = function(src) TriggerClientEvent("setEnergetic",src,20,1.10) end },
	absolut = { prop = "p_whiskey_notop", time = 15, thirst = 20, stress = 0, anim = "amb@world_human_drinking@beer@male@idle_a", dict = "idle_a", zOff = 0.05, custom = function(src, user_id) vRP.alcoholTimer(user_id,1) TriggerClientEvent("setDrunkTime",src,90) end },
	hennessy = { prop = "p_whiskey_notop", time = 15, thirst = 20, stress = 0, anim = "amb@world_human_drinking@beer@male@idle_a", dict = "idle_a", zOff = 0.05, custom = function(src, user_id) vRP.alcoholTimer(user_id,1) TriggerClientEvent("setDrunkTime",src,300) end },
	chandon = { prop = "prop_beer_blr", time = 15, thirst = 20, stress = 0, anim = "amb@world_human_drinking@beer@male@idle_a", dict = "idle_a", zOff = -0.10, custom = function(src, user_id) vRP.alcoholTimer(user_id,1) TriggerClientEvent("setDrunkTime",src,300) end },
	dewars = { prop = "prop_beer_blr", time = 15, thirst = 20, stress = 0, anim = "amb@world_human_drinking@beer@male@idle_a", dict = "idle_a", zOff = -0.10, custom = function(src, user_id) vRP.alcoholTimer(user_id,1) TriggerClientEvent("setDrunkTime",src,300) end },
	orangejuice = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 50, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	passionjuice = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 50, stress = 10, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	tangejuice = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 50, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	grapejuice = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 50, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	strawberryjuice = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 50, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	bananajuice = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 50, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	water = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 20, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	milkbottle = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 20, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, giveEmpty = true },
	sinkalmy = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 5, stress = 25, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, custom = function(src, user_id) vRP.chemicalTimer(user_id,3) end },
	ritmoneury = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 5, stress = 40, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, custom = function(src, user_id) vRP.chemicalTimer(user_id,3) end },
	cola = { prop = "prop_ecola_can", time = 15, thirst = 15, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", xOff = 0.01, yOff = 0.01, zOff = 0.05, rotZ = 90.0 },
	soda = { prop = "ng_proc_sodacan_01b", time = 15, thirst = 15, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.04 },
	coffee = { prop = "p_amb_coffeecup_01", time = 15, thirst = 15, stress = 0, anim = "amb@world_human_aa_coffee@idle_a", dict = "idle_a", custom = function(src) TriggerClientEvent("setEnergetic",src,10,1.05) end },
	milkshake = { prop = "p_amb_coffeecup_01", time = 15, thirst = 10, stress = 30, anim = "amb@world_human_aa_coffee@idle_a", dict = "idle_a" },
	cappuccino = { prop = "p_amb_coffeecup_01", time = 15, thirst = 10, stress = 30, anim = "amb@world_human_aa_coffee@idle_a", dict = "idle_a" },
	mushroomtea = { prop = "vw_prop_casino_water_bottle_01a", time = 15, thirst = 0, stress = 0, anim = "mp_player_intdrink", dict = "loop_bottle", zOff = -0.06, custom = function(src) TriggerClientEvent("player:MushroomTea",src) end }
}

for name, data in pairs(drinksData) do
	ItemUses[name] = function(source, user_id, amount, slot, totalName, splitName)
		vRPC.stopActived(source)
		Active[user_id] = os.time() + data.time
		TriggerClientEvent("Progress",source,data.time * 1000)
		TriggerClientEvent("inventory:Close",source)
		TriggerClientEvent("inventory:Buttons",source,true)
		local xO, yO, zO = data.xOff or 0.0, data.yOff or 0.0, data.zOff or 0.0
		local rZ = data.rotZ or (data.anim == "mp_player_intdrink" and 130.0 or 0.0)
		vRPC.createObjects(source,data.anim,data.dict,data.prop,49,60309,xO,yO,zO,0.0,0.0,rZ)
		Citizen.CreateThread(function()
			repeat
				if os.time() >= parseInt(Active[user_id]) then
					Active[user_id] = nil
					vRPC.removeObjects(source,"one")
					TriggerClientEvent("inventory:Buttons",source,false)
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						if data.thirst > 0 then vRP.upgradeThirst(user_id,data.thirst) end
						if data.stress > 0 then vRP.downgradeStress(user_id,data.stress) elseif data.stress < 0 then vRP.upgradeStress(user_id,math.abs(data.stress)) end
						if data.giveEmpty then vRP.generateItem(user_id,"emptybottle",1) end
						if data.custom then data.custom(source, user_id) end
					end
				end
				Citizen.Wait(100)
			until Active[user_id] == nil
		end)
	end
end

local foodsData = {
	orange = { thirst = 3 }, apple = { thirst = 3 }, strawberry = { thirst = 3 }, coffee2 = { thirst = 3 },
	grape = { thirst = 3 }, tange = { thirst = 3 }, banana = { thirst = 3 }, passion = { thirst = 3 },
	tomato = { thirst = 3 }, mushroom = { thirst = 3 },
	pizza = { hunger = 40 }, pizza2 = { hunger = 40 }, sushi = { hunger = 30 }, nigirizushi = { hunger = 25 },
	hamburger = { hunger = 15, prop = "prop_cs_burger_01" }, hamburger2 = { hunger = 50, prop = "prop_cs_burger_01" },
	hamburger3 = { hunger = 50, prop = "prop_cs_burger_01" }, hamburger4 = { hunger = 50, prop = "prop_cs_burger_01" }, hamburger5 = { hunger = 50, prop = "prop_cs_burger_01" },
	cannedsoup = { hunger = 20 }, canofbeans = { hunger = 20 },
	hotdog = { hunger = 10, anim = "amb@code_human_wander_eating_donut@male@idle_a", dict = "idle_c", prop = "prop_cs_hotdog_01", bone = 28422 },
	sandwich = { hunger = 15, prop = "prop_sandwich_01", bone = 18905, xOff = 0.13, yOff = 0.05, zOff = 0.02, rX = -50.0, rY = 16.0, rZ = 60.0 },
	tacos = { hunger = 15, prop = "prop_taco_01", bone = 18905, xOff = 0.16, yOff = 0.06, zOff = 0.02, rX = -50.0, rY = 220.0, rZ = 60.0 },
	fries = { hunger = 10, prop = "prop_food_bs_chips", bone = 18905, xOff = 0.10, zOff = 0.08, rX = 150.0, rY = 320.0, rZ = 160.0 },
	applelove = { hunger = 8, stress = 10, prop = "prop_choc_ego" }, cupcake = { hunger = 10, stress = 25, prop = "prop_choc_ego" },
	marshmallow = { hunger = 4, stress = 8, anim = "mp_suicide", dict = "pill", time = 3 },
	chocolate = { hunger = 5, stress = 10, prop = "prop_choc_ego" },
	donut = { hunger = 15, stress = 10, anim = "amb@code_human_wander_eating_donut@male@idle_a", dict = "idle_c", prop = "prop_amb_donut", bone = 28422 },
	cookedfishfillet = { hunger = 20 }, cookedmeat = { hunger = 30 }
}

for name, data in pairs(foodsData) do
	ItemUses[name] = function(source, user_id, amount, slot, totalName, splitName)
		vRPC.stopActived(source)
		local time = data.time or 15
		Active[user_id] = os.time() + time
		TriggerClientEvent("Progress",source,time * 1000)
		TriggerClientEvent("inventory:Close",source)
		TriggerClientEvent("inventory:Buttons",source,true)
		local anim = data.anim or "mp_player_inteat@burger"
		local dict = data.dict or "mp_player_int_eat_burger"
		if data.prop then
			vRPC.createObjects(source,anim,dict,data.prop,49,data.bone or 60309,data.xOff or 0.0,data.yOff or 0.0,data.zOff or 0.0,data.rX or 0.0,data.rY or 0.0,data.rZ or 0.0)
		else
			vRPC.playAnim(source,true,{anim,dict},true)
		end
		Citizen.CreateThread(function()
			repeat
				if os.time() >= parseInt(Active[user_id]) then
					Active[user_id] = nil
					if data.prop then vRPC.removeObjects(source,"one") else vRPC.stopAnim(source,false) end
					TriggerClientEvent("inventory:Buttons",source,false)
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						if data.hunger then vRP.upgradeHunger(user_id,data.hunger) end
						if data.thirst then vRP.upgradeThirst(user_id,data.thirst) end
						if data.stress then vRP.downgradeStress(user_id,data.stress) end
					end
				end
				Citizen.Wait(100)
			until Active[user_id] == nil
		end)
	end
end

ItemUses["scanner"] = function(source, user_id, amount, slot, totalName, splitName)
	vRPC.stopActived(source)
	Scanners[user_id] = true
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("inventory:Buttons",source,true)
	TriggerClientEvent("inventory:updateScanner",source,true)
	vRPC.createObjects(source,"mini@golfai","wood_idle_a","w_am_digiscanner",49,18905,0.15,0.1,0.0,-270.0,-180.0,-170.0)
end

ItemUses["fishingrod"] = function(source, user_id, amount, slot, totalName, splitName)
	if vCLIENT.fishingCoords(source) then
		Active[user_id] = os.time() + 100
		TriggerClientEvent("inventory:Close",source)
		TriggerClientEvent("inventory:Buttons",source,true)
		if not vCLIENT.fishingAnim(source) then
			vRPC.stopActived(source)
			vRPC.createObjects(source,"amb@world_human_stand_fishing@idle_a","idle_c","prop_fishing_rod_01",49,60309)
		end
		if vTASKBAR.taskFishing(source) then
			local fishList = { "octopus","shrimp","carp","horsefish","tilapia","codfish","catfish","goldenfish","pirarucu","pacu","tambaqui" }
			local fishSelects = fishList[math.random(#fishList)]
			if (vRP.inventoryWeight(user_id) + itemWeight(fishSelects)) <= vRP.getWeight(user_id) then
				if vRP.tryGetInventoryItem(user_id,"bait",1,false) then
					vRP.generateItem(user_id,fishSelects,1,true)
					vRP.downgradeStress(user_id,2)
				else
					TriggerClientEvent("Notify",source,"amarelo","Precisa de <b>1x "..itemName("bait").."</b>.",5000)
				end
			else
				TriggerClientEvent("Notify",source,"vermelho","Mochila cheia.",5000)
			end
		end
		TriggerClientEvent("inventory:Buttons",source,false)
		Active[user_id] = nil
	end
end

ItemUses["nomedoitem"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
		vRP.giveInventoryItem(user_id,'itemparadar',1,true)
		vRP.setPermission(user_id,'group')
		local days = 30
		vRP.execute("playerdata/setUserdata",{ user_id = user_id, key = "Vip", value = json.encode(os.time() +  (days * 24 * 60 * 60)) })
	end
end

ItemUses["miner"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
		vRP.generateItem(user_id,"notebook",1)
		vRP.generateItem(user_id,"techtrash",50)
		vRP.generateItem(user_id,"aluminum",125)
		vRP.generateItem(user_id,"sheetmetal",15)
		TriggerClientEvent("inventory:Update",source,"updateMochila")
	end
end

local seeds = { weedseed = "bkr_prop_weed_med_01a", cokeseed = "bkr_prop_weed_med_01a", mushseed = "prop_stoneshroom" }
for name, model in pairs(seeds) do
	ItemUses[name] = function(source, user_id, amount, slot, totalName, splitName)
		if not exports["homes"]:checkHotel(user_id) then
			local finalModel = model
			if name == "mushseed" then finalModel = model.."1"..math.random(2) end
			TriggerClientEvent("inventory:Close",source)
			if name ~= "mushseed" then
				local consultItem = vRP.getInventoryItemAmount(user_id,"bucket")
				if consultItem[1] <= 0 then
					TriggerClientEvent("Notify",source,"amarelo","Necessário possuir <b>1x Balde</b>.",5000)
					return
				end
				vRP.removeInventoryItem(user_id,"bucket",1,false)
			end
			local application,coords = vRPC.objectCoords(source,finalModel)
			if application then
				local Route = GetPlayerRoutingBucket(source)
				vRP.removeInventoryItem(user_id,totalName,1,false)
				TriggerClientEvent("inventory:Update",source,"updateMochila")
				exports["plants"]:initPlants(name,coords,Route,finalModel,user_id)
			end
		end
	end
end

local tablesProps = {
	tablecoke = { model = "bkr_prop_coke_table01a", mode = "1", isFavela = true },
	tablemeth = { model = "bkr_prop_meth_table01a", mode = "1", isFavela = true },
	tableweed = { model = "bkr_prop_weed_table_01a", mode = "1", isFavela = true },
	tablelean = { model = "bkr_prop_weed_table_01a", mode = "1", isFavela = true },
	tableoxy = { model = "bkr_prop_weed_table_01a", mode = "1", isFavela = true },
	campfire = { model = "prop_beach_fire", mode = "2", zOff = -0.6, dist = 50 },
	barrier = { model = "prop_mp_barrier_02b", mode = "3", dist = 100 },
	medicbag = { model = "xm_prop_x17_bag_med_01a", mode = "5", dist = 50 },
	chair01 = { model = "prop_off_chair_01", mode = "4", dist = 50 }
}
for name, data in pairs(tablesProps) do
	ItemUses[name] = function(source, user_id, amount, slot, totalName, splitName)
		if not exports["homes"]:checkHotel(user_id) then
			if data.isFavela and not cRP.favelaDistance(source) then
				TriggerClientEvent("Notify",source,"vermelho","Você precisa estar em uma favela para poder montar a mesa",5000)
				return
			end
			TriggerClientEvent("inventory:Close",source)
			local application,coords,heading = vRPC.objectCoords(source,data.model)
			if application then
				if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
					local Number = 0
					repeat Number = Number + 1 until Objects[tostring(Number)] == nil
					Objects[tostring(Number)] = { x = mathLegth(coords["x"]), y = mathLegth(coords["y"]), z = mathLegth(coords["z"]) + (data.zOff or 0.0), h = heading, object = data.model, item = totalName, distance = data.dist or 50, mode = data.mode }
					TriggerClientEvent("objects:Adicionar",-1,tostring(Number),Objects[tostring(Number)])
					TriggerClientEvent("inventory:Close",source)
				end
			end
		end
	end
end

ItemUses["adrenaline"] = function(source, user_id, amount, slot, totalName, splitName)
	if vCLIENT.adrenalineDistance(source) then
		local otherPlayer = vRPC.nearestPlayer(source,2)
		if otherPlayer then
			local nuser_id = vRP.getUserId(otherPlayer)
			if nuser_id and vRP.getHealth(otherPlayer) <= 101 then
				Active[user_id] = os.time() + 15
				vRPC.stopActived(source)
				TriggerClientEvent("Progress",source,15000)
				TriggerClientEvent("inventory:Close",source)
				TriggerClientEvent("inventory:blockButtons",source,true)
				vRPC.playAnim(source,false,{"mini@cpr@char_a@cpr_str","cpr_pumpchest"},true)
				Citizen.CreateThread(function()
					repeat
						if os.time() >= parseInt(Active[user_id]) then
							Active[user_id] = nil
							vRPC.removeObjects(source)
							TriggerClientEvent("inventory:blockButtons",source,false)
							if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
								vRP.upgradeThirst(user_id,10)
								vRP.upgradeHunger(user_id,10)
								vRPC.revivePlayer(otherPlayer,110)
								TriggerClientEvent("resetBleeding",otherPlayer)
							end
						end
						Citizen.Wait(10)
					until Active[user_id] == nil
				end)
			end
		end
	else 
		TriggerClientEvent("Notify",source,"vermelho","Você precisa estar no hospital ilegal para usar a adrenalina!!",5000)
	end
end

ItemUses["c4"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("cashmachine:machineRobbery",source,user_id,totalName,1,true,slot)
end

local fishesToFillet = { "carp", "codfish", "catfish", "goldenfish", "horsefish", "tilapia", "pacu", "pirarucu", "tambaqui" }
for _, fish in ipairs(fishesToFillet) do
	ItemUses[fish] = function(source, user_id, amount, slot, totalName, splitName)
		if (vRP.inventoryWeight(user_id) + (itemWeight("fishfillet") * 2)) <= vRP.getWeight(user_id) then
			if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
				vRP.generateItem(user_id,"fishfillet",2)
				TriggerClientEvent("inventory:Update",source,"updateMochila")
			end
		else
			TriggerClientEvent("Notify",source,"vermelho","Mochila cheia.",5000)
		end
	end
end

ItemUses["notepad"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
		TriggerClientEvent("inventory:Close",source)
		TriggerClientEvent("notepad:createNotepad",source)
	end
end

ItemUses["notebook"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("notebook:openSystem",source)
end

ItemUses["tyres"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.inVehicle(source) then
		--if not vCLIENT.checkWeapon(source,"WEAPON_WRENCH") then
		--	TriggerClientEvent("Notify",source,"amarelo","<b>Chave Inglesa</b> não encontrada.",5000)
		--	return
		--end
		local tyreStatus,Tyre,vehNet,vehPlate = vCLIENT.tyreStatus(source)
		if tyreStatus then
			local Vehicle = NetworkGetEntityFromNetworkId(vehNet)
			if DoesEntityExist(Vehicle) and not IsPedAPlayer(Vehicle) and GetEntityType(Vehicle) == 2 then
				if vCLIENT.tyreHealth(source,vehNet,Tyre) ~= 1000.0 then
					vRPC.stopActived(source)
					Active[user_id] = os.time() + 100
					TriggerClientEvent("inventory:Close",source)
					TriggerClientEvent("inventory:Buttons",source,true)
					vRPC.playAnim(source,false,{"anim@amb@clubhouse@tutorial@bkr_tut_ig3@","machinic_loop_mechandplayer"},true)
					if vTASKBAR.taskTyre(source) then
						if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
							local activePlayers = vRPC.activePlayers(source)
							for _,v in ipairs(activePlayers) do
								async(function() TriggerClientEvent("inventory:repairTyre",v,vehNet,Tyre,vehPlate) end)
							end
						end
					end
					TriggerClientEvent("inventory:Buttons",source,false)
					vRPC.stopAnim(source,false)
					Active[user_id] = nil
				end
			end
		end
	end
end

ItemUses["premiumplate"] = function(source, user_id, amount, slot, totalName, splitName)
	if vRPC.inVehicle(source) then
		TriggerClientEvent("inventory:Close",source)
		local vehModel = vRPC.vehicleName(source)
		local vehicle = vRP.query("vehicles/selectVehicles",{ user_id = user_id, vehicle = vehModel })
		if vehicle[1] then
			local vehPlate = vKEYBOARD.keyArea(source,"Placa:","")
			vehPlate = vehPlate[1]
			if vehPlate == "" or string.upper(vehPlate) == "CREATIVE" then return end
			local namePlate = vehPlate
			local plateCheck = sanitizeString(namePlate,"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789",true)
			if string.len(namePlate) ~= 8 then
				TriggerClientEvent("Notify",source,"amarelo","O nome de definição para a placa deve conter 8 caracteres.",5000)
				return
			else
				if vRP.userPlate(namePlate) then
					TriggerClientEvent("Notify",source,"vermelho","A placa escolhida já está sendo registrada em outro veículo.",5000)
					return
				else
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						vRP.execute("vehicles/plateVehiclesUpdate",{ user_id = user_id, vehicle = vehModel, plate = string.upper(namePlate) })
						TriggerClientEvent("Notify",source,"verde","Placa atualizada.",5000)
					end
				end
			end
		else
			TriggerClientEvent("Notify",source,"vermelho","Modelo de veículo não encontrado.",5000)
		end
	end
end

ItemUses["radio"] = function(source, user_id, amount, slot, totalName, splitName)
	vRPC.stopActived(source)
	TriggerClientEvent("inventory:Close",source)
	TriggerClientEvent("radio:openSystem",source)
end

ItemUses["divingsuit"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("hud:Diving",source)
end

ItemUses["handcuff"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRPC.inVehicle(source) then
		local otherPlayer = vRPC.nearestPlayer(source,0.8)
		if otherPlayer then
			if vPLAYER.getHandcuff(otherPlayer) then
				vPLAYER.toggleHandcuff(otherPlayer)
				TriggerClientEvent("sounds:source",source,"uncuff",0.5)
				TriggerClientEvent("sounds:source",otherPlayer,"uncuff",0.5)
				TriggerClientEvent("player:Commands",otherPlayer,false)
			else
				if not vTASKBAR.taskDoors(otherPlayer) then
					TriggerClientEvent("player:playerCarry",otherPlayer,source,"handcuff")
					vRPC.playAnim(otherPlayer,false,{"mp_arrest_paired","crook_p2_back_left"},false)
					vRPC.playAnim(source,false,{"mp_arrest_paired","cop_p2_back_left"},false)
					vRPC.stopAnim(source,false)
					vPLAYER.toggleHandcuff(otherPlayer)
					TriggerClientEvent("inventory:Close",otherPlayer)
					TriggerClientEvent("sounds:source",source,"cuff",0.5)
					TriggerClientEvent("player:Commands",otherPlayer,true)
					TriggerClientEvent("sounds:source",otherPlayer,"cuff",0.5)
					TriggerClientEvent("player:playerCarry",otherPlayer,source)
				end
			end
		end
	end
end

ItemUses["hood"] = function(source, user_id, amount, slot, totalName, splitName)
	local otherPlayer = vRPC.nearestPlayer(source)
	if otherPlayer and vPLAYER.getHandcuff(otherPlayer) then
		TriggerClientEvent("hud:toggleHood",otherPlayer)
		TriggerClientEvent("inventory:Close",otherPlayer)
	end
end

ItemUses["rope"] = function(source, user_id, amount, slot, totalName, splitName)
	TriggerClientEvent("cfambulance:callAmbulance", source)
end

ItemUses["premium"] = function(source, user_id, amount, slot, totalName, splitName)
	if not vRP.userPremium(user_id) then
		if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
			TriggerClientEvent("inventory:Update",source,"updateMochila")
			vRP.setPremium(user_id)
		end
	else
		if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
			TriggerClientEvent("inventory:Update",source,"updateMochila")
			vRP.upgradePremium(user_id)
		end
	end
end

ItemUses["pager"] = function(source, user_id, amount, slot, totalName, splitName)
	local otherPlayer = vRPC.nearestPlayer(source,3)
	if otherPlayer and vPLAYER.getHandcuff(otherPlayer) then
		local nuser_id = vRP.getUserId(otherPlayer)
		if nuser_id then
			local groups = { "Ranger", "State", "Lspd", "Police", "Corrections", "Paramedic" }
			for _, grp in ipairs(groups) do
				if vRP.hasGroup(nuser_id, grp) then
					if vRP.tryGetInventoryItem(user_id,totalName,1,true,slot) then
						if grp ~= "Paramedic" then vRP.removePermission(nuser_id,"Police") end
						TriggerEvent("blipsystem:serviceExit",otherPlayer)
						TriggerClientEvent("radio:outServers",otherPlayer)
						vRP.updatePermission(nuser_id,grp,"wait"..grp)
						TriggerClientEvent("vRP:PoliceService",otherPlayer,false)
						TriggerClientEvent("service:Label",otherPlayer,grp,"Entrar em Serviço",5000)
						TriggerClientEvent("Notify",source,"amarelo","Todas as comunicações foram retiradas.",5000)
						break
					end
				end
			end
		end
	end
end