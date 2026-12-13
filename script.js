
var tabButtons = document.querySelectorAll("#tabs button");
var tabSections = document.querySelectorAll(".tab");

tabButtons.forEach(function (button) {
    button.onclick = function () {
        tabButtons.forEach(function (b) { b.classList.remove("on"); });
        tabSections.forEach(function (s) { s.classList.remove("on"); });

        button.classList.add("on");
        document.getElementById(button.dataset.tab).classList.add("on");
    };
});

var charts = [
    {
        title: "Meat type", sub: "Share of records by meat type",
        rows: [["Beef", 60133, 40.3], ["Chicken", 29191, 19.6], ["Lamb", 14670, 9.8], ["Pork", 45098, 30.2]]
    },
    {
        title: "Packaging", sub: "Share of records by packaging method",
        rows: [["Aerobic", 73366, 49.5], ["MAP", 30304, 20.4], ["Vacuum", 44597, 30.1]]
    },
    {
        title: "Spoilage class", sub: "Share of records by target spoilage class",
        rows: [["Fresh", 79223, 53.2], ["Acceptable", 20874, 14], ["Spoiled", 48791, 32.8]]
    }
];

var colors = ["#2f6f5e", "#e0a030", "#c8553d", "#4a7bb7"];

function makeChart(chart) {
    var card = document.createElement("div");
    card.className = "card";

    card.innerHTML =
        '<div class="seg"><button class="on" data-mode="bar">Bars</button><button data-mode="donut">Donut</button></div>' +
        "<h2>" + chart.title + "</h2>" +
        '<p class="sub">' + chart.sub + "</p>" +
        '<div class="body"></div>' +
        '<div class="read">Hover or click a category.</div>';

    var body = card.querySelector(".body");
    var read = card.querySelector(".read");
    var mode = "bar";

    function showCount(i) {
        var r = chart.rows[i];

        read.innerHTML = "<b>" + r[0] + "</b>: " +
            r[1].toLocaleString("en-US") +
            " records (" + r[2] + "%)";
    }

    function draw() {

        if (mode === "bar") {

            var max = Math.max.apply(null, chart.rows.map(function (r) {
                return r[2];
            }));

            body.innerHTML = chart.rows.map(function (r, i) {
                return '<div class="bar" data-i="' + i + '"><span>' + r[0] + "</span>" +
                    '<div class="track"><div class="fill" style="width:' +
                    (r[2] / max * 100) + "%;background:" + colors[i] + '"></div></div>' +
                    "<small>" + r[2] + "%</small></div>";
            }).join("");

        } else {

            // Calculate the total records
            var total = chart.rows.reduce(function (sum, r) {
                return sum + r[1];
            }, 0);

            // Calculate the donut circumference
            var circumference = 2 * Math.PI * 65;
            var offset = 0;

            // Create individual donut slices
            var circles = chart.rows.map(function (r, i) {

                var length = (r[1] / total) * circumference;

                var circle =
                    '<circle data-i="' + i + '"' +
                    ' cx="90" cy="90" r="65"' +
                    ' stroke="' + colors[i] + '"' +
                    ' stroke-width="26"' +
                    ' fill="none"' +
                    ' stroke-linecap="butt"' +
                    ' stroke-dasharray="' + length + ' ' + circumference + '"' +
                    ' stroke-dashoffset="-' + offset + '"' +
                    ' style="cursor:pointer;transition:opacity .2s,stroke-width .2s;">' +
                    '</circle>';

                offset += length;

                return circle;

            }).join("");

            // Create the donut legend
            var legend = chart.rows.map(function (r, i) {
                return '<div data-i="' + i + '" style="cursor:pointer;margin:8px 0;">' +
                    '<i style="display:inline-block;width:10px;height:10px;border-radius:50%;background:' +
                    colors[i] + ';margin-right:8px;"></i>' +
                    r[0] + " · " + r[2] + "%" +
                    '</div>';
            }).join("");

            // Display the SVG donut and legend
            body.innerHTML =
                '<div class="donut" style="display:flex;align-items:center;gap:25px;flex-wrap:wrap;">' +
                    '<svg viewBox="0 0 180 180" style="width:180px;height:180px;transform:rotate(-90deg);">' +
                        circles +
                    '</svg>' +
                    '<div class="legend">' + legend + '</div>' +
                '</div>';
        }

        // Add hover and click interactions
        body.querySelectorAll("[data-i]").forEach(function (el) {

            var i = Number(el.dataset.i);

            // Hover effect
            el.onmouseenter = function () {

                showCount(i);

                if (mode === "donut") {

                    var donut = body.querySelector(".donut");
                    donut.classList.add("dim");

                    body.querySelectorAll(".donut circle").forEach(function (circle) {

                        if (Number(circle.dataset.i) === i) {
                            circle.style.strokeWidth = "32";
                            circle.style.opacity = "1";
                        } else {
                            circle.style.strokeWidth = "26";
                            circle.style.opacity = "0.35";
                        }

                    });
                }
            };

            // Restore the donut when the mouse leaves
            el.onmouseleave = function () {

                if (mode === "donut") {

                    var donut = body.querySelector(".donut");
                    donut.classList.remove("dim");

                    body.querySelectorAll(".donut circle").forEach(function (circle) {
                        circle.style.strokeWidth = "26";
                        circle.style.opacity = "1";
                    });
                }
            };

            // Click interaction
            el.onclick = function () {
                showCount(i);
            };

        });
    }

    // Switch between bars and donut
    card.querySelectorAll(".seg button").forEach(function (b) {

        b.onclick = function () {

            mode = b.dataset.mode;

            card.querySelectorAll(".seg button").forEach(function (x) {
                x.classList.toggle("on", x === b);
            });

            draw();
        };
    });

    draw();

    return card;
}

// Display all charts
charts.forEach(function (c) {
    document.getElementById("charts").appendChild(makeChart(c));
});

// Image lightbox
var box = document.getElementById("lb");

document.querySelectorAll("figure img").forEach(function (img) {

    img.onclick = function () {
        box.querySelector("img").src = img.src;
        box.classList.add("on");
    };

});

box.onclick = function () {
    box.classList.remove("on");
};

// Dataset columns
var columns = [
    ["Timestamp", "dttm", "2025-02-11 10:00:00, 2025-02-14 18:00:00"],
    ["Item_ID", "dbl", "746, 7125, 9750"],
    ["Facility_ID", "chr", "Warehouse_1, Retail_2"],
    ["Meat_Type", "fct", "Beef, Lamb, Pork"],
    ["Packaging", "fct", "Vacuum, Aerobic, MAP"],
    ["Elapsed_Time_Hours", "dbl", "356, 71, 173"],
    ["Ambient_Temp_C", "dbl", "6.52, 11.32, 5.09"],
    ["Ambient_Humidity_Pct", "dbl", "81.85, 71.88, 82.12"],
    ["Sensor_MQ2_ADC", "dbl", "881, 270, 190"],
    ["Sensor_MQ3_ADC", "dbl", "897, 237, 122"],
    ["Sensor_MQ4_ADC", "dbl", "802, 302, 160"],
    ["Sensor_MQ8_ADC", "dbl", "398, 127, 135"],
    ["Sensor_MQ135_ADC", "dbl", "848, 279, 164"],
    ["Sensor_MQ137_ADC", "dbl", "884, 225, 114"],
    ["Target_TVC_log10", "dbl", "9.135, 3.554, 4.387"],
    ["Target_Spoilage_Class", "fct", "Spoiled, Fresh"]
];

function showColumns() {

    var text = document.getElementById("q").value.toLowerCase();
    var type = document.getElementById("ty").value;
    var html = "";

    columns.forEach(function (c, i) {

        var typeOk = type === "" || c[1] === type;
        var textOk = c[0].toLowerCase().indexOf(text) > -1;

        if (typeOk && textOk) {

            html += "<tr><td>" + (i + 1) +
                "</td><td>" + c[0] +
                '</td><td><span class="tag">' + c[1] +
                "</span></td><td><code>" + c[2] +
                "</code></td></tr>";
        }

    });

    document.getElementById("rows").innerHTML =
        html || '<tr><td colspan="4">No matching columns</td></tr>';
}

document.getElementById("q").oninput = showColumns;
document.getElementById("ty").onchange = showColumns;

showColumns();
