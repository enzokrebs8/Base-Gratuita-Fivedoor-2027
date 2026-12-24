RegisterServerEvent("cfWorks:lixeiroReward")
AddEventHandler("cfWorks:lixeiroReward", function()
    local source = source
    local user_id = vRP.getUserId(source)
    if not consumeJobTask(source, "lixeiro") then return end
    
    if user_id then
        vRP.giveInventoryItem(user_id, Config.Garbage.item, Config.Garbage.amount, true)
        addJobXP(user_id, "lixeiro", Config.Garbage.xpPerAction)
        payment(user_id, "lixeiro", Config.Garbage.moneyPerAction)
        TriggerClientEvent("Notify", source, "sucesso", "Você coletou itens recicláveis e ganhou <b>XP</b>!")
    end
end)