const LOCAL_IMG = 'vehicles/';
const WEB_IMG = 'https://fivem.net';

function getFallbackSvg(modelName) {
    const label = String(modelName || 'VEICULO').toUpperCase().slice(0, 18);
    const svg = '<svg xmlns="http://w3.org" width="320" height="180" viewBox="0 0 320 180"><rect width="320" height="180" rx="12" fill="#1e293b"/><path d="M55 112 L75 78 Q82 68 96 68 L188 68 Q204 68 214 78 L242 96 Q262 100 266 112 L266 124 L55 124 Z" fill="#334155" stroke="#64748b" stroke-width="2"/><circle cx="98" cy="124" r="18" fill="#0f172a" stroke="#94a3b8" stroke-width="4"/><circle cx="222" cy="124" r="18" fill="#0f172a" stroke="#94a3b8" stroke-width="4"/><text x="160" y="158" fill="#cbd5e1" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle">' + label + '</text></svg>';
    return 'data:image/svg+xml;charset=UTF-8,' + encodeURIComponent(svg);
}

function handleVehicleImgError(imgEl, modelLower, modelRaw) {
    const step = Number(imgEl.dataset.fallbackStep || 0);
    if (step === 0) {
        imgEl.dataset.fallbackStep = '1';
        imgEl.src = LOCAL_IMG + modelLower + '.webp';
    } else if (step === 1) {
        imgEl.dataset.fallbackStep = '2';
        imgEl.src = WEB_IMG + modelLower + '.webp';
    } else if (step === 2) {
        imgEl.dataset.fallbackStep = '3';
        imgEl.src = 'img/not_found.png';
    } else {
        imgEl.onerror = null;
        imgEl.src = getFallbackSvg(modelRaw);
    }
}

const UI = {
    grid: document.getElementById('vehiclesGrid'),
    search: document.getElementById('searchInput'),
    modals: {
        park: document.getElementById('parkModal')
    }
};

UI.buttons = {
    parkIn: document.getElementById('parkInBtn'),
    parkOut: document.getElementById('parkOutBtn'),
    favorites: document.getElementById('favoritesBtn'),
    closeMenu: document.getElementById('closeMenuBtn'),
    cancelPark: document.getElementById('cancelParkBtn'),
    confirmPark: document.getElementById('confirmParkBtn')
};

let garageState = {
    vehicles: [],
    currentFilter: 'garage',
    totalSlots: 0,
    selectedModel: null
};

document.addEventListener('DOMContentLoaded', () => {
    setupListeners();
});

function setupListeners() {
    if (UI.search) UI.search.addEventListener('input', renderGrid);
    if (UI.buttons.parkIn) {
        UI.buttons.parkIn.onclick = () => {
            garageState.currentFilter = 'out';
            updateFilterButtons();
            renderGrid();
        };
    }
    if (UI.buttons.parkOut) {
        UI.buttons.parkOut.onclick = () => {
            garageState.currentFilter = 'garage';
            updateFilterButtons();
            renderGrid();
        };
    }
    if (UI.buttons.favorites) {
        UI.buttons.favorites.onclick = () => {
            garageState.currentFilter = 'favorites';
            updateFilterButtons();
            renderGrid();
        };
    }
    if (UI.buttons.closeMenu) UI.buttons.closeMenu.onclick = () => exitUI();
    if (UI.buttons.cancelPark) UI.buttons.cancelPark.onclick = () => closeModal('parkModal');
    document.onkeydown = (e) => { if (e.key === 'Escape') exitUI(); };
}

function updateFilterButtons() {
    if (UI.buttons.parkIn) UI.buttons.parkIn.classList.remove('active');
    if (UI.buttons.parkOut) UI.buttons.parkOut.classList.remove('active');
    if (UI.buttons.favorites) UI.buttons.favorites.classList.remove('active');
    switch(garageState.currentFilter) {
        case 'out': if (UI.buttons.parkIn) UI.buttons.parkIn.classList.add('active'); break;
        case 'garage': if (UI.buttons.parkOut) UI.buttons.parkOut.classList.add('active'); break;
        case 'favorites': if (UI.buttons.favorites) UI.buttons.favorites.classList.add('active'); break;
    }
}

function exitUI() {
    sendToFiveM('close');
    toggleUI(false);
}

function renderGrid() {
    const searchFilter = String(UI.search?.value || '').toLowerCase();
    UI.grid.innerHTML = '';
    let filtered = garageState.vehicles.filter(v => {
        if (!v) return false;
        const safeName = String(v.name || v.model || '').toLowerCase();
        const safePlate = String(v.plate || '').toLowerCase();
        const safeModel = String(v.model || '').toLowerCase();
        const matchesSearch = safeName.includes(searchFilter) || safePlate.includes(searchFilter) || safeModel.includes(searchFilter);
        if (!matchesSearch) return false;
        switch(garageState.currentFilter) {
            case 'favorites': return v.favorite;
            case 'garage': return v.inGarage;
            case 'out': return !v.inGarage;
            default: return true;
        }
    });
    filtered.forEach(veh => UI.grid.appendChild(createVehicleCard(veh)));
    if (filtered.length > 0) openDetails(filtered[0].model);
    else clearDetails();
}
function createVehicleCard(veh) {
    const div = document.createElement('div');
    const modelStr = String(veh.model || '');
    const modelLower = modelStr.toLowerCase();
    const displayName = veh.name || modelStr || 'Veículo';
    div.className = 'vehicle-card ' + (garageState.selectedModel === veh.model ? 'selected' : '');
    div.innerHTML = '<button class="favorite-btn ' + (veh.favorite ? 'active' : '') + '"><svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z"/></svg></button><img src="' + LOCAL_IMG + modelLower + '.png" alt="' + displayName + '" class="card-img"><span class="card-title">' + displayName + '</span><span class="card-subtitle">' + modelStr.toUpperCase() + '</span>';
    const cardImg = div.querySelector('.card-img');
    cardImg.dataset.fallbackStep = '0';
    cardImg.onerror = function() { handleVehicleImgError(this, modelLower, modelStr); };
    div.querySelector('.favorite-btn').onclick = (e) => { e.stopPropagation(); action('toggleFavorite', veh.model); };
    div.onclick = () => openDetails(veh.model);
    return div;
}

function openDetails(model) {
    garageState.selectedModel = model;
    const modelStr = String(model || '');
    const modelLower = modelStr.toLowerCase();
    Array.from(UI.grid.children).forEach(card => {
        card.classList.remove('selected');
        const subtitle = card.querySelector('.card-subtitle');
        if (subtitle && subtitle.textContent.toLowerCase() === modelLower) card.classList.add('selected');
    });
    const veh = garageState.vehicles.find(v => v && v.model === model);
    if (!veh) return;
    document.getElementById('modalVehicleName').textContent = veh.name || veh.model || 'Veículo';
    document.getElementById('modalVehiclePlate').textContent = 'Placa: ' + (veh.plate || 'N/A');
    document.getElementById('modalLastUsed').textContent = veh.lastUsed || 'N/A';
    document.getElementById('modalLocation').textContent = veh.location || (veh.inGarage ? 'Na Garagem' : 'Fora da Garagem');
    const imgEl = document.getElementById('mainVehicleImage');
    imgEl.dataset.fallbackStep = '0';
    imgEl.onerror = function() { handleVehicleImgError(this, modelLower, modelStr); };
    imgEl.src = LOCAL_IMG + modelLower + '.png';
    imgEl.style.display = 'block';
    updateProgressBar('modalBodyBar', 'modalBodyHealth', veh.health?.body ?? 100);
    updateProgressBar('modalEngineBar', 'modalEngineHealth', veh.health?.engine ?? 100);
    updateProgressBar('modalFuelBar', 'modalFuelHealth', veh.fuel ?? 100);
    if (veh.tuning) {
        setTuningBars('modalEngineBars', 'modalEngineLevel', veh.tuning.engine || 0);
        setTuningBars('modalTransmissionBars', 'modalTransmissionLevel', veh.tuning.transmission || 0);
        setTuningBars('modalBrakesBars', 'modalBrakesLevel', veh.tuning.brakes || 0);
        const turboBadge = document.getElementById('modalTurbo');
        if (turboBadge) { turboBadge.textContent = veh.tuning.turbo ? 'INSTALADO' : 'NÃO'; turboBadge.style.color = veh.tuning.turbo ? '#3b82f6' : '#6b7280'; }
    }
    const actionBtn = document.getElementById('modalActionBtn');
    if (veh.inGarage) {
        actionBtn.textContent = 'RETIRAR VEÍCULO';
        actionBtn.onclick = () => action('parkOut', model);
    } else {
        actionBtn.textContent = 'GUARDAR VEÍCULO';
        actionBtn.onclick = () => openParkModal(model);
    }
}

function clearDetails() {
    garageState.selectedModel = null;
    document.getElementById('modalVehicleName').textContent = 'NENHUM VEÍCULO';
    document.getElementById('mainVehicleImage').style.display = 'none';
    document.getElementById('modalActionBtn').onclick = null;
}

function openParkModal(model) {
    const veh = garageState.vehicles.find(v => v && v.model === model);
    if (!veh) return;
    document.getElementById('parkVehicleName').textContent = veh.name || veh.model || 'Veículo';
    document.getElementById('parkPlate').textContent = veh.plate || 'N/A';
    document.getElementById('parkLocation').textContent = veh.location || 'Desconhecida';
    const inGarage = garageState.vehicles.filter(v => v && v.inGarage).length;
    document.getElementById('parkSlots').textContent = (garageState.totalSlots - inGarage) + '/' + garageState.totalSlots;
    UI.modals.park.classList.add('active');
    UI.buttons.confirmPark.onclick = () => { action('parkIn', model); closeModal('parkModal'); };
}

function closeModal(modalId) { const modal = document.getElementById(modalId); if (modal) modal.classList.remove('active'); }

function updateProgressBar(barId, textId, value) {
    const bar = document.getElementById(barId);
    const text = document.getElementById(textId);
    const safeValue = Math.max(0, Math.min(100, Number(value) || 0));
    if (bar) bar.style.width = safeValue + '%';
    if (text) text.textContent = safeValue + '%';
}

function setTuningBars(barsId, levelId, level) {
    const barsEl = document.getElementById(barsId);
    const levelEl = document.getElementById(levelId);
    const safeLevel = Math.max(0, Math.min(4, Number(level) || 0));
    if (levelEl) levelEl.textContent = 'Nível ' + safeLevel;
    if (barsEl) {
        barsEl.innerHTML = '';
        for (let i = 0; i < 4; i++) {
            const bar = document.createElement('div');
            bar.className = i < safeLevel ? 'tuning-bar active' : 'tuning-bar';
            barsEl.appendChild(bar);
        }
    }
}

function action(type, model) {
    sendToFiveM(type, { model: model });
    if (type === 'toggleFavorite') {
        const veh = garageState.vehicles.find(v => v && v.model === model);
        if (veh) { veh.favorite = !veh.favorite; renderGrid(); }
    } else if (type === 'parkIn') {
        const veh = garageState.vehicles.find(v => v && v.model === model);
        if (veh) { veh.inGarage = true; renderGrid(); }
    } else if (type === 'parkOut') {
        toggleUI(false);
    }
}

function sendToFiveM(endpoint, data = {}) {
    let resourceName = 'cfGarages';
    if (typeof GetParentResourceName !== 'undefined') {
        try { resourceName = GetParentResourceName(); } catch (e) {}
    }
    fetch('https://' + resourceName + '/' + endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data)
    }).catch(() => {});
}

function toggleUI(show) {
    document.body.style.display = show ? 'block' : 'none';
    if (!show) { closeModal('parkModal'); updateFilterButtons(); }
    else { renderGrid(); }
}

window.addEventListener('message', (event) => {
    const { action, vehicles, totalSlots } = event.data;
    switch (action) {
        case 'updateVehicles':
            garageState.vehicles = Array.isArray(vehicles) ? vehicles : [];
            garageState.totalSlots = totalSlots || 20;
            if (document.body.style.display === 'block') renderGrid();
            break;
        case 'show': toggleUI(true); break;
        case 'hide': toggleUI(false); break;
    }
});
