-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONEXÃO
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("routes",cRP)
vCLIENT = Tunnel.getInterface("routes")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local rotas = {
	["Azul"] = { 
		itens = { 
			{
				name = "Pólvora",
				image = "gunpowder" ,
				quantidade = 3,
				item = "gunpowder"
			},
			{
				name = "Cápsula",
				image = "capsula" ,
				quantidade = 3,
				item = "capsula"
			}
		}
	},
	["Pretos"] = { 
		itens = { 
			{
				name = "Peça",
				image = "peca" ,
				quantidade = 3,
				item = "peca"
			},
			{
				name = "Cabo",
				image = "cabo" ,
				quantidade = 3,
				item = "cabo"
			}
		}
	},
	["Roxos"] = { 
		itens = { 
			{
				name = "Ácido Sulfúrico",
				image = "sulfuric" ,
				quantidade = 1,
				item = "sulfuric"
			},
			{
				name = "Folha de Cocaína",
				image = "cokeseed" ,
				quantidade = 1,
				item = "cokeseed"
			}
		}
	},
	["Verdes"] = { 
		itens = { 
			{
				name = "Seda",
				image = "silk" ,
				quantidade = 1,
				item = "silk"
			},
			{
				name = "Folha de Maconha",
				image = "weedleaf" ,
				quantidade = 1,
				item = "weedleaf"
			}
		}
	},
	["Laranjas"] = { 
		itens = { 
			{
				name = "Plástico",
				image = "plastic" ,
				quantidade = 3,
				item = "plastic"
			},
			{
				name = "Borracha",
				image = "rubber" ,
				quantidade = 3,
				item = "rubber"
			}
		}
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKPERMISSAO 
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.checkPermission(permissao)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.hasPermission(user_id,permissao) then
			return true
		else
			TriggerClientEvent("Notify",source,"vermelho","Você não possui acesso.",10000)
			return false
		end						
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKPAYMENT 
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.checkPayment(currentRoute, position)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if cRP.checkPermission(currentRoute) then
			for key,value in pairs(rotas[currentRoute].itens) do
				if ((key - 1) == tonumber(position)) then
					print(vRP.inventoryWeight(user_id), itemWeight(value.item), parseInt(value.quantidade), vRP.getWeight(user_id))
					if vRP.inventoryWeight(user_id) + (itemWeight(value.item) * parseInt(value.quantidade)) <= vRP.getWeight(user_id) then
						vRP.giveInventoryItem(user_id, value.item, tonumber(value.quantidade),true)
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Mochila</b> cheia.",8000)
					end
				end
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETITEMS
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.getItems(routes)
	return rotas[routes].itens
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SELECTROUTE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("routes:selectRoute", function(currentRoute, position)
AddEventHandler("routes:selectRoute")
	local source = source
	local user_id = vRP.getUserId(source)
		if user_id then
		for key,value in pairs(rotas[currentRoute].itens) do
			if ((key - 1) == tonumber(position)) then
				TriggerClientEvent("routes:startRoute", source, currentRoute, value.name)		
			end
		end
	end
end)