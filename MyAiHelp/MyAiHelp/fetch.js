let i = 0;

async function loadData() {
    const res = await fetch("/getData");
    const data = await res.json();

    document.getElementById("output").textContent =
        JSON.stringify(data, null, 2);

    document.getElementById("outputBlock1").textContent =
        data[i].numer;

    document.getElementById("outputBlock2").textContent =
        data[i].nazwa;

    document.getElementById("outputBlock3").textContent =
        data[i].data;

    i = (i + 1) % data.length;
}