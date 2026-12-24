$(document).ready(function(){
    window.addEventListener("message",function(event){
        switch(event.data.action){
            case "showMenu":
                requestChest();
                $(".inventory-container, .overlay").fadeIn(300).css("display","flex");
            break;

            case "hideMenu":
                $(".inventory-container, .overlay").fadeOut(300);
                $(".item-tooltip").hide();
            break;

            case "updateWeight":
                updateWeights(event.data);
            break;
        }
    });

    document.onkeyup = data => {
        if (data["key"] === "Escape"){
            $.post("http://homes/invClose");
            $(".invRight, .invLeft").html("");
        }
    };
});

const updateWeights = (data) => {
    $("#invPeso").html(data.invPeso.toFixed(2));
    $("#invMax").html(data.invMaxpeso.toFixed(2));
    $("#chestPeso").html(data.chestPeso.toFixed(2));
    $("#chestMax").html(data.chestMaxpeso.toFixed(2));

    let chestPercent = (data.chestPeso / data.chestMaxpeso) * 100;
    $("#chestBar").css("width", chestPercent + "%");
}

const requestChest = () => {
    $.post("http://homes/requestChest", JSON.stringify({}), (data) => {
        updateWeights(data);
        $(".invLeft, .invRight").html("");

        for (let x = 1; x <= 25; x++) {
            const slot = x.toString();
            if (data.myInventory[slot] !== undefined) {
                $(".invLeft").append(generateItemHTML(data.myInventory[slot], slot));
            } else {
                $(".invLeft").append(`<div class="item-slot empty" data-slot="${slot}"></div>`);
            }
        }

        for (let x = 1; x <= 50; x++) {
            const slot = x.toString();
            if (data.myChest[slot] !== undefined) {
                $(".invRight").append(generateItemHTML(data.myChest[slot], slot));
            } else {
                $(".invRight").append(`<div class="item-slot empty" data-slot="${slot}"></div>`);
            }
        }
        initDraggable();
    });
}

const generateItemHTML = (v, slot) => {
    const maxDurability = 86400 * v["days"];
    const newDurability = (maxDurability - v["durability"]) / maxDurability;
    let actualPercent = Math.max(1, newDurability * 100);
    let durColor = actualPercent < 25 ? 'low' : (actualPercent < 50 ? 'medium' : 'high');

    return `
        <div class="item-slot populated" 
            data-item-key="${v.key}" 
            data-amount="${v.amount}" 
            data-peso="${v.peso}" 
            data-slot="${slot}"
            data-name="${v.name}"
            data-desc="${v.desc}"
            data-type="${v.type}">
            <div class="item-weight">${(v.peso * v.amount).toFixed(2)}</div>
            <div class="item-amount">${v.amount}x</div>
            <div class="item-image" style="background-image: url('nui://inventory/web-side/images/${v.index}.png');"></div>
            <div class="durability-bar">
                <div class="durability-fill ${durColor}" style="width: ${actualPercent}%"></div>
            </div>
            <div class="item-name">${v.name}</div>
        </div>
    `;
}

const initDraggable = () => {
    $(".populated").draggable({
        helper: "clone",
        appendTo: "body",
        zIndex: 99999,
        revert: "invalid",
        start: function() { $(this).css("opacity", "0.4"); },
        stop: function() { $(this).css("opacity", "1.0"); }
    });

    $(".item-slot").droppable({
        hoverClass: "ui-droppable-hover",
        drop: function(event, ui) {
            const origin = ui.draggable.parent().hasClass("invLeft") ? "invLeft" : "invRight";
            const target = $(this).parent().hasClass("invLeft") ? "invLeft" : "invRight";
            const amount = event.shiftKey ? ui.draggable.data("amount") : (parseInt($(".amount").val()) || 1);

            const itemData = {
                item: ui.draggable.data("item-key"),
                slot: ui.draggable.data("slot"),
                target: $(this).data("slot"),
                amount: amount
            };

            if (origin === "invLeft" && target === "invRight") {
                $.post("http://homes/storeItem", JSON.stringify(itemData));
            } else if (origin === "invRight" && target === "invLeft") {
                $.post("http://homes/takeItem", JSON.stringify(itemData));
            } else if (origin === "invLeft" && target === "invLeft") {
                $.post("http://inventory/updateSlot", JSON.stringify(itemData));
            } else if (origin === "invRight" && target === "invRight") {
                $.post("http://homes/updateChest", JSON.stringify(itemData));
            }
            
            setTimeout(() => requestChest(), 150);
            $(".amount").val("");
        }
    });
};