window.addEventListener("message", function (event) {
	let item = event["data"];

	if (item["response"] === "openTarget") {
		$(".target-label").html("");
		$(".target").addClass("active").removeClass("valid");

	} else if (item["response"] === "closeTarget") {
		$(".target-label").html("");
		$(".target").removeClass("active valid");

	} else if (item["response"] === "validTarget") {
		$(".target-label").html("");

		$.each(item["data"], function (index, entry) {
			const $div = $(`<div id="target-${index}"><li>${entry["label"]}</li></div>`);
			$div.css("animation-delay", (index * 55) + "ms");
			$div.data("TargetData",   entry["event"]);
			$div.data("TunnelData",   entry["tunnel"]);
			$div.data("ServiceData",  entry["service"]);
			$(".target-label").append($div);
		});

		$(".target").addClass("active valid");

	} else if (item["response"] === "leftTarget") {
		$(".target-label").html("");
		$(".target").removeClass("active valid");
		$.post("http://target/closeTarget");
	}

	document.onkeyup = (data) => {
		if (data["key"] === "Escape") {
			$(".target-label").html("");
			$(".target").removeClass("active valid");
			$.post("http://target/closeTarget");
		}
	};
});

$(document).on("mousedown", (event) => {
	const element = event["target"];
	const id = $(element).closest("[id^='target-']").attr("id");

	if (!id) return;

	const $el       = $("#" + id);
	const targetData  = $el.data("TargetData");
	const tunnelData  = $el.data("TunnelData");
	const serviceData = $el.data("ServiceData");

	$.post("http://target/selectTarget", JSON.stringify({
		event:   targetData,
		tunnel:  tunnelData,
		service: serviceData
	}));

	$(".target-label").html("");
	$(".target").removeClass("active valid");
});