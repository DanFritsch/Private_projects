async function loadData() {
    const res = await fetch("/getRankingData");
    const data = await res.json();

    for (let i = 0; i < data.length; i++) {
        let row = data[i];
        let name = row["name"];
        let rating_avg = row["rating_avg"];
        let rating_count = row["rating_count"];

        document.getElementById("ranking").innerHTML +=
            "<tr>\
            <td>" + name + "</td> <td>" + rating_avg + "</td> <td>" + rating_count + "</td>\
        </tr>";
    }
}

loadData();