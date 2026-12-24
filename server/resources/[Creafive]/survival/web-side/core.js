const app = new Vue({
	el: "main",

	template: `
	<div class="coma-stage" v-if="visible">
		<div class="coma-label">{{ statusLabel }}</div>
		<div class="coma-title-ghost" aria-hidden="true">EM COMA</div>
		<div class="coma-title">EM COMA</div>

		<div class="ecg-wrap">
			<svg class="ecg-svg" viewBox="0 0 700 56" preserveAspectRatio="none">
				<path class="ecg-path-glow" :d="ecgPath"/>
				<path class="ecg-path" :d="ecgPath"/>
			</svg>
		</div>

		<template v-if="coma">
			<div class="coma-timer">
				<span>{{ timerDisplay }}</span>
			</div>
			<div class="coma-timer-label">SEGUNDOS ATÉ RENASCER</div>
		</template>

		<template v-if="busted">
			<div class="respawn-hint">
				<kbd class="key-badge">G</kbd>
				<span class="hint-text">Pressione G para renascer no local</span>
			</div>
			
			<div class="coma-actions">
				<button class="coma-btn coma-btn--spawn" @click="spawnLosSantos">
					<i class="fas fa-city"></i>
					Hospital Sul
				</button>
				<button class="coma-btn coma-btn--spawn" @click="spawnPaleto">
					<i class="fas fa-tree"></i>
					Hospital Norte
				</button>
			</div>
		</template>
	</div>
	`,

	data: {
		visible:   false,
		count:     800,
		coma:      false,
		busted:    false,
		loop:      "",
		Emergency: { hasDoctors: false },
		blocked:   false,
	},

	computed: {
		timerDisplay() {
			let m = Math.floor(this.count / 60).toString().padStart(2, '0');
			let s = (this.count % 60).toString().padStart(2, '0');
			return `${m}:${s}`;
		},

		statusLabel() {
			if (this.busted) return 'PRESSIONE G PARA RENASCER';
			if (this.coma)   return 'VOCÊ ESTÁ EM COMA';
			return 'AGUARDANDO';
		},

		ecgPath() {
			const cx = 350;
			const amp = this.coma ? 26 : 14;
			return `
				M 0,28
				L 150,28
				L 180,28 L 195,28 L 205,${28 - amp * 0.3}
				L 215,${28 + amp * 0.6} L 225,${28 - amp}
				L 235,${28 + amp * 0.8} L 245,28
				L 270,28
				L 290,28 L 295,28 L 305,${28 - amp * 0.2}
				L 310,${28 + amp * 0.4} L 315,${28 - amp * 0.6}
				L 320,${28 + amp * 0.5} L 325,28
				L 350,28
				L 375,28 L 380,28 L 390,${28 - amp * 0.3}
				L 400,${28 + amp * 0.6} L 410,${28 - amp}
				L 420,${28 + amp * 0.8} L 430,28
				L 455,28
				L 475,28 L 480,28 L 488,${28 - amp * 0.2}
				L 494,${28 + amp * 0.4} L 500,${28 - amp * 0.5}
				L 506,${28 + amp * 0.4} L 512,28
				L 550,28
				L 700,28
			`.replace(/\s+/g, ' ').trim();
		},
	},

	methods: {

		async startCount() {
			if (!this.coma) {
				await this.haveCops();
				this.coma    = true;
				this.visible = true;
				document.body.style.visibility = "visible";
				document.body.style.display    = "block";

				this.loop = setInterval(() => {
					if (this.count > 0) {
						this.count -= 1;
						if (this.count === 0) {
							axios.post("https://survival/atualizeInfo");
							this.disableComa();
							this.busted = true;
						}
					}
				}, 1000);
			}
		},

		async haveCops() {
			try {
				const res = await axios.post("https://survival/haveCops", {});
				this.Emergency.hasDoctors = res.data; 
			} catch (e) {
				this.Emergency.hasDoctors = false;
			}
		},

		disableComa() {
			this.coma  = false;
			this.count = 800;
			clearInterval(this.loop);
		},

		protectionBusted() {
			this.visible = true;
			this.busted  = true;
			document.body.style.visibility = "visible";
			document.body.style.display    = "block";
		},

		hideNui() {
			document.body.style.visibility = "hidden";
			document.body.style.display    = "none";
			this.visible    = false;
			this.busted     = false;
			this.Emergency  = { hasDoctors: false };
			this.disableComa();
		},

		spawnLosSantos() {
			axios.post("https://survival/spawnLosSantos", {});
			this.hideNui();
		},

		spawnPaleto() {
			axios.post("https://survival/spawnPaleto", {});
			this.hideNui();
		},

		callDoctor() {
			if (this.Emergency.hasDoctors) return;
			axios.post("https://survival/callDoctor", {});
		}
	},

	created() {
		window.addEventListener('message', (event) => {
			const item = event.data;
			if (item.coma === false) {
				app.disableComa();
			} else if (item.coma === true) {
				app.startCount();
			} else if (item.action === "hide") {
				app.hideNui();
			} else if (item.emergencyAccept) {
				app.Emergency.accept = true;
			}
		});

		document.addEventListener('keydown', (e) => {
			if (e.code === 'KeyG' && app.busted) {
				axios.post("https://survival/respawn", {});
				app.hideNui();
			}
			if (e.code === 'Escape') {
			}
		});
	},
});