let currentCategory = "requestCarros";
let vehiclesList = [];
let selectedVehicle = null;
let playerBalance = 0;

// Caminho local (para carros mods/VIP em .png dentro de web-side/vehicles/)
const LOCAL_IMG = "vehicles/";
// Repositório oficial do FiveM (para veículos nativos do GTA V em .webp)
const WEB_IMG = "https://" + "docs.fivem.net/vehicles/";

$(document).ready(function () {
    window.addEventListener("message", function (event) {
        const data = event.data;
        if (data.action === "openSystem") {
            playerBalance = data.balance || 0;
            $("#playerBalance").text("R$ " + playerBalance.toLocaleString("pt-BR"));
            $("body").fadeIn(200);
            loadCategory("requestCarros");
        } else if (data.action === "closeSystem") {
            $("body").fadeOut(200);
        }
    });

    function loadCategory(category) {
        currentCategory = category;
        $(".category-btn").removeClass("active");
        $(`.category-btn[data-category="${category}"]`).addClass("active");

        $.post(`https://cfDealership/${category}`, JSON.stringify({}), function (res) {
            vehiclesList = (res && res.result) ? res.result : [];
            renderVehicles(vehiclesList);
        });
    }

    function renderVehicles(list) {
        const grid = $("#vehiclesGrid");
        grid.empty();

        if (!list || list.length === 0) {
            grid.html('<p style="color:#6b7280; padding:1rem;">Nenhum veículo disponível nesta categoria.</p>');
            $("#modalVehicleName").text("NENHUM VEÍCULO");
            $("#modalVehicleCategory").text("Categoria: -");
            $("#modalPrice").text("R$ 0");
            $("#modalVehicleImage").hide();
            return;
        }

        list.forEach((veh, index) => {
            const price = Number(veh.price || 0);
            const spawnName = String(veh.k || "").toLowerCase();

            const card = $(`
                <div class="vehicle-card" data-index="${index}">
                    <img class="card-img" 
                         src="${LOCAL_IMG}${spawnName}.png" 
                         onerror="this.onerror=function(){this.style.display='none';}; this.src='${WEB_IMG}${spawnName}.webp';">
                    <p class="card-title">${veh.name || veh.k}</p>
                    <p class="card-subtitle">Porta-malas: ${veh.chest || 0} kg</p>
                    <p class="card-price">R$ ${price.toLocaleString("pt-BR")}</p>
                </div>
            `);

            card.click(function () {
                $(".vehicle-card").removeClass("selected");
                $(this).addClass("selected");
                selectVehicle(veh);
            });

            grid.append(card);
        });

        selectVehicle(list[0]);
        grid.children().first().addClass("selected");
    }

    function selectVehicle(veh) {
        selectedVehicle = veh;
        const price = Number(veh.price || 0);
        const spawnName = String(veh.k || "").toLowerCase();

        $("#modalVehicleName").text(veh.name || veh.k);
        $("#modalVehicleCategory").text("Modelo: " + veh.k);
        $("#modalPrice").text("R$ " + price.toLocaleString("pt-BR"));
        $("#modalFuelTank").text((veh.chest || 0) + " kg");
        $("#modalDoors").text("R$ " + Number(veh.tax || 0).toLocaleString("pt-BR") + " (Taxa)");

        const imgEl = $("#modalVehicleImage");
        imgEl.off("error load").hide();

        imgEl.one("error", function () {
            $(this).one("error", function () {
                $(this).hide();
            }).attr("src", `${WEB_IMG}${spawnName}.webp`);
        });

        imgEl.on("load", function () {
            $(this).show();
        });

        imgEl.attr("src", `${LOCAL_IMG}${spawnName}.png`);
    }

    $(".category-btn").click(function () {
        loadCategory($(this).data("category"));
    });

    $("#searchInput").on("input", function () {
        const term = $(this).val().toLowerCase();
        const filtered = vehiclesList.filter(v =>
            (v.name && v.name.toLowerCase().includes(term)) ||
            (v.k && v.k.toLowerCase().includes(term))
        );
        renderVehicles(filtered);
    });

    $("#buyBtn").click(function () {
        if (!selectedVehicle) return;
        const price = Number(selectedVehicle.price || 0);
        const remaining = playerBalance - price;

        $("#buyVehicleName").text(selectedVehicle.name || selectedVehicle.k);
        $("#buyPrice").text("R$ " + price.toLocaleString("pt-BR"));
        $("#buyCurrentBalance").text("R$ " + playerBalance.toLocaleString("pt-BR"));
        $("#buyRemainingBalance").text("R$ " + remaining.toLocaleString("pt-BR"));

        if (remaining < 0) {
            $("#buyWarning").show();
            $("#confirmBuyBtn").prop("disabled", true);
        } else {
            $("#buyWarning").hide();
            $("#confirmBuyBtn").prop("disabled", false);
        }
        $("#buyModal").addClass("active");
    });

    $("#cancelBuyBtn").click(() => $("#buyModal").removeClass("active"));

    $("#confirmBuyBtn").click(function () {
        if (!selectedVehicle) return;
        const endpoint = currentCategory === "requestAluguel" ? "requestRental" : "requestBuy";
        $.post(`https://cfDealership/${endpoint}`, JSON.stringify({ name: selectedVehicle.k }));
        $("#buyModal").removeClass("active");
        closeMenu();
    });

    $("#testDriveBtn").click(function () {
        if (!selectedVehicle) return;
        $("#testDriveVehicleName").text(selectedVehicle.name || selectedVehicle.k);
        $("#testDriveModal").addClass("active");
    });

    $("#cancelTestDriveBtn").click(() => $("#testDriveModal").removeClass("active"));

    $("#confirmTestDriveBtn").click(function () {
        if (!selectedVehicle) return;
        $.post("https://cfDealership/requestDrive", JSON.stringify({ name: selectedVehicle.k }));
        $("#testDriveModal").removeClass("active");
        $("body").fadeOut(200);
    });

    function closeMenu() {
        $("body").fadeOut(200);
        $.post("https://cfDealership/closeSystem", JSON.stringify({}));
    }

    $("#closeMenuBtn").click(closeMenu);

    $(document).keyup(function (e) {
        if (e.key === "Escape") closeMenu();
    });
});
