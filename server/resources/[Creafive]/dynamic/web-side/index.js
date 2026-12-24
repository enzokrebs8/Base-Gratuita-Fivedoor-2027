$(document).ready(function () {
	const buttons = [];
	const submenus = [];
	var normalButtons = 0;
	var secondaryOpen = false;

	function buildActionButton(item) {
		return `
		<div class="btn-row" style="animation-delay:${buttons.length * 40}ms">
			<button
				id="${item.id}"
				data-trigger="${item.trigger}"
				data-parm="${item.par}"
				data-server="${item.server}"
				class="a btn"
			>
				<span class="btn-accent"></span>
				<span class="btn-title">${item.title}</span>
				<span class="btn-desc">${item.description}</span>
			</button>
		</div>`;
	}

	function buildNormalButton(item, num) {
		const isInactive = item.title === "Guardar";
		return `
		<div class="btn-row" style="animation-delay:${num * 40}ms">
			<div
				id="normalbutton-${num}"
				data-trigger="${item.trigger}"
				data-parm="${item.par}"
				data-server="${item.server}"
				class="normalbutton${isInactive ? " btn-inactive" : ""}"
			>
				<span class="btn-accent"></span>
				<span class="btn-title">${item.title}</span>
				<span class="btn-desc">${item.description}</span>
			</div>
		</div>`;
	}

	function buildMenuButton(item) {
		return `
		<div class="btn-row" style="animation-delay:${submenus.length * 40}ms">
			<button data-menu="${item.menuid}" data-menutitle="${item.title}" class="b btn">
				<span class="btn-accent"></span>
				<span class="btn-title">${item.title}</span>
				<span class="btn-desc">${item.description}</span>
				<i class="fas fa-chevron-right btn-chevron"></i>
			</button>
		</div>`;
	}

	function closeMenu() {
		closeSecondary(function () {
			$(".menu-wrapper").removeClass("visible").hide();
			$(".ambient-glow").removeClass("visible");
			$(".back").removeClass("visible");
			$("#primaryContent").empty();
			buttons.length = 0;
			submenus.length = 0;
			normalButtons = 0;
			$.post("http://dynamic/close");
		});
	}

	function openSecondary(title, subtitle, content) {
		var $sec = $("#secondaryPanel");
		var $pri = $("#primaryPanel");

		$("#secondaryTitle").text(title.toUpperCase());
		$("#secondarySubtitle").text(subtitle);
		$("#secondaryContent").empty().append(content);

		$sec.removeClass("hidden leaving");
		$pri.addClass("dimmed");

		$sec.addClass("entering");
		setTimeout(function () { $sec.removeClass("entering"); }, 340);

		secondaryOpen = true;
	}

	function closeSecondary(cb) {
		var $sec = $("#secondaryPanel");
		var $pri = $("#primaryPanel");

		if (!secondaryOpen) {
			if (cb) cb();
			return;
		}

		$sec.removeClass("entering").addClass("leaving");
		$pri.removeClass("dimmed");
		secondaryOpen = false;

		setTimeout(function () {
			$sec.removeClass("leaving").addClass("hidden");
			$("#secondaryContent").empty();
			if (cb) cb();
		}, 230);
	}

	document.onkeyup = function (e) {
		if (e.which === 27) {
			if (secondaryOpen) {
				closeSecondary();
			} else {
				closeMenu();
			}
		}
	};

	window.addEventListener("message", function (event) {
		var item = event.data;

		if (item.addbutton === true) {
			if (!item.id) {
				normalButtons++;
				var html = buildNormalButton(item, normalButtons);
				$("#primaryContent").append(html);
				buttons.push({ type: "normal", html: html, num: normalButtons });
			} else {
				var html = buildActionButton(item);
				buttons.push({ type: "action", html: html, id: item.id });
			}
		} else if (item.addmenu === true) {
			var html = buildMenuButton(item);
			submenus.push({ html: html, menuid: item.menuid, title: item.title });
			$("#primaryContent").append(html);
		}

		if (item.close === true) {
			closeMenu();
		}

		if (item.show === true) {
			$(".menu-wrapper").addClass("visible").show();
			$(".ambient-glow").addClass("visible");
			$(".back").addClass("visible");
		}
	});

	$("body").on("click", ".normalbutton:not(.btn-inactive)", function () {
		var $this = $(this);
		ripple($this);
		$.post("http://dynamic/clicked", JSON.stringify({
			trigger: $this.attr("data-trigger"),
			param:   $this.attr("data-parm"),
			server:  $this.attr("data-server")
		}));
	});

	$("body").on("click", ".a.btn", function () {
		var $this = $(this);
		ripple($this);
		$.post("http://dynamic/clicked", JSON.stringify({
			trigger: $this.attr("data-trigger"),
			param:   $this.attr("data-parm"),
			server:  $this.attr("data-server")
		}));
	});

	$("body").on("click", ".b.btn", function () {
		var menuid    = $(this).attr("data-menu");
		var menutitle = $(this).attr("data-menutitle") || "Submenu";
		var content   = "";
		var count     = 0;

		buttons.forEach(function (b) {
			if (b.type === "action") {
				var $temp = $(b.html);
				var btnId = $temp.find("button").attr("id");
				if (btnId === menuid) {
					content += b.html;
					count++;
				}
			}
		});

		var rebuilt = "";
		var i = 0;
		buttons.forEach(function (b) {
			if (b.type === "action") {
				var tempBtn = $(b.html).find("button");
				if (tempBtn.attr("id") === menuid) {
					rebuilt += b.html.replace(/animation-delay:\d+ms/, "animation-delay:" + (i * 50) + "ms");
					i++;
				}
			}
		});

		if (!rebuilt) {
			buttons.forEach(function (b) {
				if (b.type === "action" && b.html.indexOf('id="' + menuid + '"') !== -1) {
					rebuilt += b.html;
				}
			});
		}

		var subtitle = count + " opção" + (count !== 1 ? "ões" : "") + " disponível" + (count !== 1 ? "is" : "");
		if (i > 0) {
			subtitle = i + " opç" + (i !== 1 ? "ões" : "ão") + " disponív" + (i !== 1 ? "eis" : "el");
		}

		openSecondary(menutitle, subtitle, rebuilt || content);
	});

	$("body").on("click", "#backBtn", function () {
		closeSecondary();
	});

	$("body").on("click", "#closeBtn", function () {
		closeMenu();
	});

	$("body").on("click", "#secondaryCloseBtn", function () {
		closeSecondary();
	});

	function ripple($el) {
		var $ripple = $('<span class="ripple"></span>');
		$el.append($ripple);
		setTimeout(function () { $ripple.remove(); }, 500);
	}
});