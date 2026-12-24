$(function () {
    $('#speedometer-container').hide();
    $('#weapon-container').hide();
    $('#progress-wrapper').hide();
    
    // Oculta a stamina no início. Colete sempre visível.
    $('.status-hex[data-type="stamina"]').css('opacity', '0');

    // Função auxiliar para evitar o erro do CEF do FiveM com getTotalLength em <circle>
    function getPathLength(el) {
        if (!el) return 0;
        if (el.tagName.toLowerCase() === 'circle') {
            return 2 * Math.PI * el.r.baseVal.value;
        }
        return el.getTotalLength ? el.getTotalLength() : 0;
    }

    // Inicializa dasharray de todos os elementos de fill ao carregar
    function initHexFills() {
        document.querySelectorAll('.hex-fill-path').forEach(path => {
            const len = getPathLength(path);
            path.style.strokeDasharray = len;
            path.style.strokeDashoffset = len;
        });
    }

    function setHexFill(pathId, percentage) {
        const path = document.getElementById(pathId);
        if (!path) return;
        const len = getPathLength(path);
        path.style.strokeDasharray = len;
        path.style.strokeDashoffset = len * (1 - Math.min(100, Math.max(0, percentage)) / 100);
    }

    initHexFills();

    window.addEventListener('message', function (event) {
        var p = event.data;

        if (p.hud !== undefined) {
            p.hud ? $('body').stop(true, true).fadeIn(500) : $('body').stop(true, true).fadeOut(500);
        }

        if (p.PauseMenu !== undefined) {
            p.PauseMenu ? $('body').stop(true, true).fadeOut(500) : $('body').stop(true, true).fadeIn(500);
        }

        if (p.movie !== undefined) {
            p.movie ? $('body').addClass('cinematic') : $('body').removeClass('cinematic');
        }

        if (p.health !== undefined) {
            let lifePerc = Math.max(0, p.health - 100);
            if (lifePerc > 100) lifePerc = 100;
            setHexFill('health-fill', lifePerc);
        }

        if (p.armour !== undefined) {
            setHexFill('armor-fill', p.armour);
        }

        if (p.hunger !== undefined) setHexFill('hunger-fill', p.hunger);
        if (p.thirst !== undefined) setHexFill('thirst-fill', p.thirst);
        
        if (p.stress !== undefined) {
            setHexFill('stamina-fill', p.stress);
            if (p.stress > 0) {
                $('.status-hex[data-type="stamina"]').css('opacity', '1');
            } else {
                $('.status-hex[data-type="stamina"]').css('opacity', '0');
            }
        }

        if (p.street !== undefined) $(".location span").text(p.street);
        if (p.players !== undefined) $("#player-count").text(p.players);

        if (p.hours !== undefined) {
            let h = String(p.hours).padStart(2, '0');
            let m = String(p.minutes).padStart(2, '0');
            $("#current-time").text(h + ":" + m);
        }

        if (p.Action === "Frequency") {
            $("#radio-freq").text(p.Frequency || "OFF");
        }

        if (p.Action === "Voip") {
            $("#voice-range").text(p.Voip);
            updateVoiceBars(p.Voip);
        }

        if (p.Action === "Voice") {
            let talking = (p.Status === "#e3c124");
            $('.voice-status i').css('color', talking ? '#2ecc71' : '#507eff');
            talking ? $('.voice-bars .bar.active').addClass('pulse') : $('.voice-bars .bar.active').removeClass('pulse');
        }

        // Lógica de aparecer o Velocímetro e subir a localização do mapa
        if (p.vehicle !== undefined) {
            if (p.vehicle) {
                $('#speedometer-container').fadeIn(500);
                $(".location").css("bottom", "15vw");
            } else {
                $('#speedometer-container').fadeOut(500);
                $(".location").css("bottom", "0.5vw");
            }
        }

        if (p.speed !== undefined) {
            $("#speed-num").text(Math.floor(p.speed));
            updateRPM(p.speed);
        }

        if (p.fuel !== undefined) {
            $("#fuel-icon").css("background-size", "100% " + p.fuel + "%");
            p.fuel < 20 ? $(".fuel-btn").addClass("active") : $(".fuel-btn").removeClass("active");
        }

        if (p.locked !== undefined) {
            p.locked === 2 ? $(".lock-btn").addClass("active") : $(".lock-btn").removeClass("active");
        }

        if (p.belt !== undefined || p.seatbelt !== undefined) {
            let belt = p.belt || p.seatbelt;
            belt ? $(".v-icon").eq(1).addClass("active") : $(".v-icon").eq(1).removeClass("active");
        }

        if (p.isarmed !== undefined) {
            if (p.isarmed) {
                $('#weapon-container').fadeIn(500);
                if (p.weaponName) {
                    $('#weapon-name').text(p.weaponName);
                }
            } else {
                $('#weapon-container').fadeOut(500);
            }
        }

        if (p.inclip !== undefined) {
            $("#current-ammo").text(p.inclip);
            $("#total-ammo").text(p.instored);
        }

        if (p.progress) {
            startProgress(p.progressTimer, "REALIZANDO AÇÃO...");
        }
    });

    function updateVoiceBars(mode) {
        $(".voice-bars .bar").removeClass("active");
        let level = mode === "Baixo" ? 1 : (mode === "Normal" || mode === "Médio" ? 2 : 3);
        for (let i = 1; i <= level; i++) {
            $(`.voice-bars .bar:nth-child(${i})`).addClass("active");
        }
    }

    function updateRPM(speed) {
        let bars = Math.floor((speed % 100) / 15) + 1;
        $(".rpm-bars .bar").removeClass("active");
        for (let i = 1; i <= bars; i++) {
            $(`.rpm-bars.left .bar:nth-child(${7 - i})`).addClass("active");
            $(`.rpm-bars.right .bar:nth-child(${i})`).addClass("active");
        }
    }

    function startProgress(time, text) {
        $("#progress-wrapper").fadeIn(300);
        $("#progress-text").text(text);

        const path = document.getElementById('progress-hex-fill');
        const len = getPathLength(path);

        path.style.transition = 'none'; 
        path.style.strokeDasharray = len;
        path.style.strokeDashoffset = len; 

        // Força reflow para o CSS processar o reset antes da animação
        path.getBoundingClientRect();

        path.style.transition = `stroke-dashoffset ${time}ms linear`;
        path.style.strokeDashoffset = 0;

        let count = time / 1000;
        $("#progress-timer").text(count.toFixed(1) + "s");

        let interval = setInterval(() => {
            count -= 0.1;
            if (count <= 0) {
                count = 0;
                clearInterval(interval);
            }
            $("#progress-timer").text(count.toFixed(1) + "s");
        }, 100);

        setTimeout(() => {
            $("#progress-wrapper").fadeOut(300);
        }, time);
    }
});