let configData = { crimes: {}, multas: {} };
let pendingAction = { type: '', key: '' };

window.addEventListener('message', function(event) {
    const data = event.data;

    if (data.action === "openSystem") {
        document.body.style.display = 'block';
        document.querySelector('.user-name').innerText = data.user.name;
        document.querySelector('.user-details').innerText = `#${data.user.badge}`;
        document.querySelector('.datetime-value').innerText = data.horario;
        configData.crimes = data.crimes;
        configData.multas = data.multas;
        renderAllTables();
        setupSearch()
    }

    if (data.action === "closeSystem") {
        document.body.style.display = 'none';
    }
});

function renderAllTables() {
    const finesBody = document.getElementById('fines-table-body');
    finesBody.innerHTML = Object.keys(configData.multas).map(key => {
        const item = configData.multas[key];
        return `
            <tr>
                <td><span class="code-badge code-blue">FINE-${key}</span></td>
                <td><strong>${item.titulo}</strong></td>
                <td style="color: #94a3b8; font-size: 14px;">${item.descricao || 'Sem descrição.'}</td>
                <td class="text-right"><span class="value-money">R$ ${parseInt(item.multa).toLocaleString()}</span></td>
                <td class="text-center">
                    <button class="btn-action blue" onclick="openModal('multa', ${key})">➕</button>
                </td>
            </tr>`;
    }).join('');

    const crimesBody = document.getElementById('crimes-table-body');
    crimesBody.innerHTML = Object.keys(configData.crimes).map(key => {
        const item = configData.crimes[key];
        return `
            <tr>
                <td><span class="code-badge code-red">ART-${key}</span></td>
                <td><strong>${item.titulo}</strong></td>
                <td style="color: #94a3b8; font-size: 14px;">${item.descricao || 'Sem descrição.'}</td>
                <td class="text-right"><span class="value-money">R$ --</span></td>
                <td class="text-right"><span class="value-jail">${item.meses} meses</span></td>
                <td class="text-center">
                    <button class="btn-action red" onclick="openModal('prisao', ${key})">⚖️</button>
                </td>
            </tr>`;
    }).join('');
}

document.querySelectorAll('.nav-tab').forEach(btn => {
    btn.addEventListener('click', function() {
        const tab = this.getAttribute('data-tab');
        
        document.querySelectorAll('.nav-tab').forEach(b => b.classList.remove('active'));
        document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
        
        this.classList.add('active');
        document.getElementById(tab).classList.add('active');
    });
});

function openModal(type, key) {
    pendingAction = { type, key };
    const modal = document.getElementById('punishment-modal');
    const data = type === 'multa' ? configData.multas[key] : configData.crimes[key];

    document.getElementById('modal-title').innerText = type === 'multa' ? 'Aplicar Multa' : 'Efetuar Prisão';
    document.getElementById('modal-offense-name').value = data.titulo;
    document.getElementById('modal-penalty-value').value = type === 'multa' ? `R$ ${parseInt(data.multa).toLocaleString()}` : `${data.meses} meses`;
    document.getElementById('modal-target-id').value = "";

    modal.style.display = 'flex';
    
    setTimeout(() => document.getElementById('modal-target-id').focus(), 50);
}

function closeModal() {
    document.getElementById('punishment-modal').style.display = 'none';
}

document.getElementById('confirm-punishment').addEventListener('click', function() {
    const targetID = document.getElementById('modal-target-id').value;
    
    if (!targetID || targetID <= 0) {
        return alert("Você precisa informar um ID válido!");
    }

    const { type, key } = pendingAction;
    const data = type === 'multa' ? configData.multas[key] : configData.crimes[key];
    const endpoint = type === 'multa' ? "Multar" : "Prender";

    fetch(`https://${GetParentResourceName()}/${endpoint}`, {
        method: 'POST',
        body: JSON.stringify({
            user: targetID,
            valor: data.multa || data.meses,
            servicos: data.meses,
            desc: data.titulo
        })
    });

    closeModal();
});

document.addEventListener('keydown', (e) => {
    if (e.key === "Escape") {
        fetch(`https://${GetParentResourceName()}/closeSystem`, {
            method: 'POST',
            body: JSON.stringify({})
        });
    }
});


function setupSearch() {
    const searchInputs = document.querySelectorAll('.search-input');

    searchInputs.forEach(input => {
        input.addEventListener('input', function() {
            const query = this.value.toLowerCase();
            const activePage = document.querySelector('.page.active');
            const rows = activePage.querySelectorAll('.data-table tbody tr');

            rows.forEach(row => {
                const nameElement = row.querySelector('strong');
                
                if (nameElement) {
                    const nameText = nameElement.innerText.toLowerCase();
                    if (nameText.includes(query)) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                }
            });
        });
    });
}