let selectedWindow = "none";
let isLoggingOut = false;
let playerData = {};
let transactionsData = [];
let atmPinCorrect = "";
let canSetClick = true;

document.addEventListener('DOMContentLoaded', () => {
    setupEventListeners();
    initializeCharts();
});

window.addEventListener('message', (event) => {
    const { action, data } = event.data;

    switch (action) {
        case 'loading_data':
            showLoadingScreen();
            $("#bg").css("display","block");
            break;
        case 'bankmenu':
            showBankMenu(event.data);
            $("#bg").css("display","block");
            break;
        case 'updatevalue':
            updateBalance(event.data);
            break;
        case 'overview_page':
            showOverviewPage(event.data);
            break;
        case 'transactions_page':
            showTransactionsPage(event.data);
            break;
        case 'settings_page':
            showSettingsPage(event.data);
            break;
        case 'atm':
            showATM(event.data);
            $("#bg").css("display","block");
            break;
        case 'multas_page':
            showFinesPage(event.data);
            break;
    }
});

function setupEventListeners() {
    document.getElementById('exitBtn').addEventListener('click', () => {
        if (!isLoggingOut) {
            isLoggingOut = true;
            logout();
        }
    });

    document.getElementById('depositBtn').addEventListener('click', () => openModal('depositModal'));
    document.getElementById('withdrawBtn').addEventListener('click', () => openModal('withdrawModal'));
    document.getElementById('transferBtn').addEventListener('click', () => openModal('transferModal'));
    document.getElementById('settingsBtn').addEventListener('click', () => openModal('settingsModal'));

    document.querySelectorAll('.modal-close').forEach(btn => {
        btn.addEventListener('click', (e) => {
            closeModal(e.target.dataset.modal);
        });
    });

    document.querySelectorAll('.modal').forEach(modal => {
        modal.addEventListener('click', (e) => {
            if (e.target === modal) {
                closeModal(modal.id);
            }
        });
    });

    document.getElementById('depositInput').addEventListener('input', validateModalInputs);
    document.getElementById('withdrawInput').addEventListener('input', validateModalInputs);
    document.getElementById('transferAmount').addEventListener('input', validateModalInputs);
    document.getElementById('transferIban').addEventListener('input', validateModalInputs);
    document.getElementById('finesInput').addEventListener('input', validateModalInputs);
    document.getElementById('newPinInput').addEventListener('input', validateModalInputs);

    document.getElementById('depositConfirm').addEventListener('click', confirmDeposit);
    document.getElementById('withdrawConfirm').addEventListener('click', confirmWithdraw);
    document.getElementById('transferConfirm').addEventListener('click', confirmTransfer);
    document.getElementById('finesConfirm').addEventListener('click', confirmFines);
    document.getElementById('pinConfirm').addEventListener('click', confirmPinChange);

    document.getElementById('atmClose').addEventListener('click', closeATM);
    setupATMKeypad();

    document.addEventListener('keyup', (e) => {
        if (e.key === 'Escape') {
            handleEscape();
        }
    });
}

function openModal(modalId) {
    document.getElementById(modalId).classList.add('active');
    playSound('popup');
}

function closeModal(modalId) {
    document.getElementById(modalId).classList.remove('active');
    document.querySelectorAll(`#${modalId} .modal-input`).forEach(input => {
        input.value = '';
    });
    validateModalInputs();
}

function validateModalInputs() {
    const depositInput = document.getElementById('depositInput');
    const depositBtn = document.getElementById('depositConfirm');
    depositBtn.disabled = !depositInput.value;
    const withdrawInput = document.getElementById('withdrawInput');
    const withdrawBtn = document.getElementById('withdrawConfirm');
    withdrawBtn.disabled = !withdrawInput.value;
    const transferAmount = document.getElementById('transferAmount');
    const transferIban = document.getElementById('transferIban');
    const transferBtn = document.getElementById('transferConfirm');
    transferBtn.disabled = !transferAmount.value || !transferIban.value;
    const finesInput = document.getElementById('finesInput');
    const finesBtn = document.getElementById('finesConfirm');
    finesBtn.disabled = !finesInput.value;
    const pinInput = document.getElementById('newPinInput');
    const pinBtn = document.getElementById('pinConfirm');
    pinBtn.disabled = !pinInput.value;
}

function confirmDeposit() {
    const value = document.getElementById('depositInput').value;
    sendToServer({
        action: 'deposit',
        value: value,
        window: selectedWindow,
    });
    closeModal('depositModal');
}

function confirmWithdraw() {
    const value = document.getElementById('withdrawInput').value;
    sendToServer({
        action: 'withdraw',
        value: value,
        window: selectedWindow,
    });
    closeModal('withdrawModal');
}

function confirmTransfer() {
    const value = document.getElementById('transferAmount').value;
    const iban = document.getElementById('transferIban').value;
    sendToServer({
        action: 'transfer',
        value: value,
        iban: iban,
        window: selectedWindow,
    });
    closeModal('transferModal');
}

function confirmFines() {
    const value = document.getElementById('finesInput').value;
    sendToServer({
        action: 'fines',
        value: value,
        window: selectedWindow,
    });
    closeModal('finesModal');
}

function confirmPinChange() {
    const pin = document.getElementById('newPinInput').value;
    sendToServer({
        action: 'change_pin',
        pin: pin,
    });
    closeModal('settingsModal');
}

function sendToServer(data) {
    try {
        if (typeof $ !== 'undefined' && $.post) {
            $.post('https://cfBank/action', JSON.stringify(data));
        } else {
            fetch('https://cfBank/action', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(data)
            }).catch(() => {
            });
        }
    } catch (e) {
        console.log('Comunicação enviada ao servidor');
    }
}

function showLoadingScreen() {
    if (selectedWindow === "none") {
        const container = document.getElementById('bankContainer');
        container.innerHTML = `
            <div class="loading-screen">
                <div class="loading-spinner"></div>
                <div class="loading-text">Carregando Dados...</div>
            </div>
        `;
        container.classList.add('active');
        selectedWindow = "loading_data";
    }
}

function showBankMenu(data) {
    if (selectedWindow === "loading_data") {
        setTimeout(() => {
            playSound('popup');
            
            const container = document.getElementById('bankContainer');
            container.innerHTML = `
                <header class="bank-header">
                    <div class="bank-logo">
                        <span class="logo-fl">FL</span><span class="logo-eeca">EECA</span>
                    </div>
                    <div class="header-info">
                        <p class="header-subtitle">Bem-vindo ao nosso Banco</p>
                        <p class="header-title">Escolha as transações bancárias disponíveis</p>
                    </div>
                    <button class="exit-btn" id="exitBtn">Sair <span class="exit-icon">×</span></button>
                </header>

                <div class="main-grid">
                    <div class="left-column">
                        <div class="credit-card">
                            <div class="card-chip"></div>
                            <div class="card-number" id="cardNumber">1896 2228 1337 2107</div>
                            <div class="card-footer">
                                <div class="card-holder">
                                    <span class="card-label">Conta</span>
                                    <span class="card-name" id="cardHolder">Nick Gross</span>
                                </div>
                                <div class="card-valid">
                                    <span class="card-label">Válido até</span>
                                    <span class="card-date" id="cardDate">31.12.2028</span>
                                </div>
                            </div>
                        </div>

                        <div class="balance-display">
                            <div class="balance-label">Seu Saldo Bancário</div>
                            <div class="balance-amount" id="balanceAmount">$ 450 000 000</div>
                        </div>

                        <div class="action-buttons">
                            <button class="action-btn deposit-btn" id="depositBtn">
                                <i class="bi bi-upload"></i>
                                <div>
                                    <span>Depositar dinheiro</span>
                                    <small>Adicione fundos à sua conta</small>
                                </div>
                            </button>
                            <button class="action-btn withdraw-btn" id="withdrawBtn">
                                <i class="bi bi-download"></i>
                                <div>
                                    <span>Sacar dinheiro</span>
                                    <small>Retire dinheiro em mãos</small>
                                </div>
                            </button>
                            <button class="action-btn transfer-btn" id="transferBtn">
                                <i class="bi bi-arrow-left-right"></i>
                                <div>
                                    <span>Transferir dinheiro</span>
                                    <small>Envie valores para outra conta</small>
                                </div>
                            </button>
                            <button class="action-btn settings-btn" id="settingsBtn">
                                <i class="bi bi-shield-lock"></i>
                                <div>
                                    <span>Mudar código PIN</span>
                                    <small>Altere sua senha de segurança</small>
                                </div>
                            </button>
                        </div>
                    </div>

                    <div class="right-column">
                        <div class="stats-card">
                            <div class="stats-header">
                                <span class="stats-title">Estatísticas bancárias dos últimos 7 dias</span>
                            </div>
                            <canvas id="statsChart"></canvas>
                        </div>

                        <div class="history-card">
                            <div class="history-header">
                                <span class="history-title">Histórico de transações</span>
                            </div>
                            <div class="transactions-list" id="transactionsList"></div>
                        </div>
                    </div>
                </div>
            `;

            setupEventListeners();

            playerData = data;
            updatePlayerInfo(data);
            updateTransactions(data.db, data.identifier);
            updateCharts(data);

            selectedWindow = "bankmenu";
        }, 400);
    }
}

function updatePlayerInfo(data) {
    document.getElementById('cardHolder').textContent = data.playerName || 'Jogador';
    document.getElementById('balanceAmount').textContent = `$ ${formatNumber(data.playerBankMoney)}`;
}

function updateBalance(data) {
    document.getElementById('balanceAmount').textContent = `$ ${formatNumber(data.playerBankMoney)}`;
}

function updateTransactions(transactions, identifier) {
    const container = document.getElementById('transactionsList');
    if (!container) return;

    container.innerHTML = '';

    transactions.slice(0, 10).forEach((transaction, index) => {
        const item = createTransactionElement(transaction, identifier);
        item.style.animationDelay = `${index * 0.05}s`;
        container.appendChild(item);
    });
}

function createTransactionElement(transaction, identifier) {
    const item = document.createElement('div');
    item.className = 'transaction-item';

    let icon, type, amount, isPositive;

    if (transaction.type === 'transfer' && transaction.receiver_identifier === identifier) {
        icon = 'bi-download';
        type = `De ${transaction.sender_name}`;
        amount = transaction.value;
        isPositive = true;
    } else if (transaction.type === 'transfer' && transaction.sender_identifier === identifier) {
        icon = 'bi-upload';
        type = `Para ${transaction.receiver_name}`;
        amount = transaction.value;
        isPositive = false;
    } else if (transaction.type === 'deposit') {
        icon = 'bi-download';
        type = 'Depositado';
        amount = transaction.value;
        isPositive = true;
    } else if (transaction.type === 'withdraw') {
        icon = 'bi-upload';
        type = 'Sacado';
        amount = transaction.value;
        isPositive = false;
    } else if (transaction.type === 'salary') {
        icon = 'bi-download';
        type = 'Salário';
        amount = transaction.value;
        isPositive = true;
    }

    const iconClass = isPositive ? 'deposit' : 'withdraw';

    item.innerHTML = `
        <div class="transaction-icon ${iconClass}">
            <i class="bi ${icon}"></i>
        </div>
        <div class="transaction-info">
            <div class="transaction-type">${type}</div>
            <div class="transaction-date">${transaction.date}</div>
        </div>
        <div class="transaction-amount ${isPositive ? 'positive' : 'negative'}">
            ${isPositive ? '+' : '-'} $ ${formatNumber(amount)}
        </div>
    `;

    return item;
}

// Charts
let statsChart = null;
let spendChart = null;

function initializeCharts() {
}

function updateCharts(data) {
    updateStatsChart(data);
    updateSpendChart(data);
}

function updateStatsChart(data) {
    const canvas = document.getElementById('statsChart');
    if (!canvas) return;

    const ctx = canvas.getContext('2d');

    const gradient = ctx.createLinearGradient(0, 0, 0, 300);
    gradient.addColorStop(0, 'rgba(196, 255, 13, 0.3)');
    gradient.addColorStop(1, 'rgba(196, 255, 13, 0)');

    const labels = [];
    const months = ["Jan", "Fev", "Mar", "Abr", "Mai", "Jun", "Jul", "Ago", "Set", "Out", "Nov", "Dez"];
    
    for (let i = 6; i >= 0; i--) {
        const date = new Date();
        date.setDate(date.getDate() - i);
        labels.push(`${date.getDate()} ${months[date.getMonth()]}`);
    }

    const chartData = data.graphDays || [0, 0, 0, 0, 0, 0, 0];

    if (statsChart) {
        statsChart.destroy();
    }

    statsChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: labels,
            datasets: [{
                label: 'Ganhos',
                data: chartData.reverse(),
                backgroundColor: gradient,
                borderColor: '#c4ff0d',
                borderWidth: 2,
                fill: true,
                tension: 0.4,
                pointBackgroundColor: '#c4ff0d',
                pointBorderColor: '#c4ff0d',
                pointRadius: 4,
                pointHoverRadius: 6,
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        display: false,
                        drawBorder: false
                    },
                    ticks: {
                        color: '#7a8682'
                    }
                },
                y: {
                    grid: {
                        color: 'rgba(255, 255, 255, 0.05)',
                        drawBorder: false
                    },
                    ticks: {
                        color: '#7a8682',
                        callback: function(value) {
                            return '$ ' + formatNumber(value);
                        }
                    }
                }
            }
        }
    });
}

function updateSpendChart(data) {
    const canvas = document.getElementById('spendChart');
    if (!canvas) return;

    const ctx = canvas.getContext('2d');

    let depositTotal = 0;
    let withdrawTotal = 0;
    let transferTotal = 0;

    if (data.db) {
        data.db.forEach(transaction => {
            if (transaction.type === 'deposit') {
                depositTotal += transaction.value;
            } else if (transaction.type === 'withdraw') {
                withdrawTotal += transaction.value;
            } else if (transaction.type === 'transfer') {
                transferTotal += transaction.value;
            }
        });
    }

    const total = depositTotal + withdrawTotal + transferTotal || 1;

    if (spendChart) {
        spendChart.destroy();
    }

    spendChart = new Chart(ctx, {
        type: 'doughnut',
        data: {
            datasets: [{
                data: [
                    (depositTotal / total * 100).toFixed(1),
                    (withdrawTotal / total * 100).toFixed(1),
                    (transferTotal / total * 100).toFixed(1),
                    10
                ],
                backgroundColor: [
                    '#c4ff0d',
                    '#ff3b3b',
                    '#4a9eff',
                    '#5a6662'
                ],
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: '75%',
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return context.parsed + '%';
                        }
                    }
                }
            }
        }
    });

    Chart.register({
        id: 'centerText',
        afterDraw: function(chart) {
            const ctx = chart.ctx;
            ctx.restore();
            const centerX = (chart.chartArea.left + chart.chartArea.right) / 2;
            const centerY = (chart.chartArea.top + chart.chartArea.bottom) / 2;
            
            ctx.font = '600 24px Inter';
            ctx.fillStyle = '#ffffff';
            ctx.textAlign = 'center';
            ctx.textBaseline = 'middle';
            ctx.fillText('$ ' + formatNumber(depositTotal), centerX, centerY);
            ctx.save();
        }
    });
}

function showATM(data) {
    playSound('popup');
    atmPinCorrect = data.pin.toString();
    document.getElementById('atmContainer').classList.add('active');
    selectedWindow = "atm";
    resetATMDots();
}

function closeATM() {
    playSound('popupreverse');
    document.getElementById('atmContainer').classList.remove('active');
    $("#bg").css("display","none");
    sendToServer({
        action: "close",
    });
    selectedWindow = "none";
}

function setupATMKeypad() {
    let input = "";
    const dots = document.querySelectorAll('.dot');
    const keys = document.querySelectorAll('.key');

    keys.forEach((key, index) => {
        key.addEventListener('click', () => {
            const value = key.textContent;
            
            if (value === 'C') {
                input = "";
                resetATMDots();
                playSound('atm');
            } else if (value === 'OK') {
                if (input === atmPinCorrect) {
                    dots.forEach(dot => dot.classList.add('correct'));
                    playSound('correct');
                    
                    setTimeout(() => {
                        closeATM();
                        sendToServer({
                            action: "atm",
                        });
                    }, 900);
                } else {
                    dots.forEach(dot => dot.classList.add('wrong'));
                    playSound('wrong');
                    
                    setTimeout(() => {
                        input = "";
                        resetATMDots();
                    }, 900);
                }
            } else {
                if (input.length < 4) {
                    input += value;
                    dots[input.length - 1].classList.add('active');
                    playSound('atm');
                }
            }
        });
    });
}

function resetATMDots() {
    document.querySelectorAll('.dot').forEach(dot => {
        dot.className = 'dot';
    });
}

function showOverviewPage(data) {
    showBankMenu(data);
}

function showTransactionsPage(data) {
    updateTransactions(data.db, data.identifier);
}

function showSettingsPage(data) {
    if (data.pinCost) {
        document.getElementById('pinCost').textContent = data.pinCost;
    }
    if (data.pinCharNum) {
        document.getElementById('pinMaxChar').textContent = data.pinCharNum;
    }
    openModal('settingsModal');
}

function showFinesPage(data) {
    openModal('finesModal');
}

function logout() {
    const container = document.getElementById('bankContainer');
    container.innerHTML = `
        <div class="loading-screen">
            <div class="loading-spinner"></div>
            <div class="loading-text">Saindo...</div>
        </div>
    `;

    setTimeout(() => {
        playSound('popupreverse');
        container.classList.remove('active');
        selectedWindow = "none";
        isLoggingOut = false;
        $("#bg").css("display","none");
        sendToServer({
            action: "close",
        });
    }, 1000);
}

function handleEscape() {
    switch (selectedWindow) {
        case 'bankmenu':
        case 'societies':
        case 'settings':
            if (!isLoggingOut) {
                isLoggingOut = true;
                logout();
            }
            break;
        case 'atm':
            closeATM();
            break;
    }
}

function formatNumber(num) {
    return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, " ");
}

function playSound(soundName) {
    try {
        const audio = new Audio(`${soundName}.mp3`);
        audio.volume = 0.2;
        audio.play();
    } catch (e) {
        console.log('Som não encontrado:', soundName);
    }
}