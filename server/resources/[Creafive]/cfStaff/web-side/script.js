let itemsList = [];
let vehiclesList = [];
let myUserId = 0;
let currentItemSpawning = null;
let currentTab = 'items';

window.addEventListener("message", function (event) {
    const data = event.data;

    if (data.action === "show") {
        document.body.style.display = "block";
    } 
    else if (data.action === "loadData") {
        myUserId = data.myId;
        itemsList = data.items || [];
        vehiclesList = data.vehicles || [];
        
        renderItems(itemsList);
        renderVehicles(vehiclesList);
    }
});

function post(endpoint, data = {}) {
    fetch(`https://${GetParentResourceName()}/${endpoint}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data)
    }).catch(() => {});
}

document.onkeyup = function (data) {
    if (data.which == 27) { closeUI(); }
};

function closeUI() {
    post('closeMenu');
    document.body.style.display = "none";
    closeModal();
}

function switchTab(tabId) {
    currentTab = tabId;
    document.querySelectorAll('.nav-tab').forEach(el => el.classList.remove('active'));
    document.querySelector(`.nav-tab[onclick="switchTab('${tabId}')"]`).classList.add('active');
    
    document.querySelectorAll('.view-grid').forEach(el => el.classList.remove('active'));
    document.getElementById(`${tabId}-view`).classList.add('active');
    
    document.getElementById('searchInput').value = '';
    renderItems(itemsList);
    renderVehicles(vehiclesList);
}

function handleSearch(query) {
    query = query.toLowerCase();
    if(currentTab === 'items') {
        const filtered = itemsList.filter(i => i.name.toLowerCase().includes(query) || i.item.toLowerCase().includes(query));
        renderItems(filtered);
    } else {
        const filtered = vehiclesList.filter(v => v.name.toLowerCase().includes(query) || v.model.toLowerCase().includes(query));
        renderVehicles(filtered);
    }
}

function renderItems(items) {
    const grid = document.getElementById('items-view');
    grid.innerHTML = items.map(i => `
        <div class="card" onclick="openSpawnModal('${i.item}', 'item')">
            <div class="card-img">
                <img src="${i.image}" onerror="this.src='https://cdn-icons-png.flaticon.com/512/103/103085.png'">
            </div>
            <div class="card-info">
                <h4>${i.name}</h4>
                <p>${i.item}</p>
            </div>
        </div>
    `).join('');
}

function renderVehicles(vehicles) {
    const grid = document.getElementById('vehicles-view');
    grid.innerHTML = vehicles.map(v => `
        <div class="card" onclick="openSpawnModal('${v.model}', 'vehicle')">
            <div class="card-img">
                <img src="${v.image}" onerror="this.src='https://img.icons8.com/Dusk_Wired/256/car.png'">
            </div>
            <div class="card-info">
                <h4>${v.name}</h4>
                <p>${v.model}</p>
            </div>
        </div>
    `).join('');
}

function openSpawnModal(key, type) {
    currentItemSpawning = { key: key, type: type };
    document.getElementById('modal-target').value = myUserId;
    
    if(type === 'vehicle') {
        document.getElementById('amount-group').style.display = 'none';
        document.getElementById('modal-title').innerText = `Spawnar Veículo: ${key}`;
    } else {
        document.getElementById('amount-group').style.display = 'block';
        document.getElementById('modal-amount').value = 1;
        document.getElementById('modal-title').innerText = `Spawnar Item: ${key}`;
    }
    
    document.getElementById('mini-modal').classList.add('active');
}

function closeModal() {
    document.getElementById('mini-modal').classList.remove('active');
    currentItemSpawning = null;
}

function confirmSpawn() {
    if(!currentItemSpawning) return;

    let target = document.getElementById('modal-target').value || myUserId;
    
    if (currentItemSpawning.type === 'item') {
        let amount = document.getElementById('modal-amount').value || 1;
        post('spawnItemNUI', { item: currentItemSpawning.key, amount: parseInt(amount), target: parseInt(target) });
    } else {
        post('spawnVehicleNUI', { model: currentItemSpawning.key });
    }
    
    closeModal();
}