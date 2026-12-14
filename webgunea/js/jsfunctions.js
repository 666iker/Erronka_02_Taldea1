function kalkulatuHarpidetza() {
    var plana = prompt("Aukeratu plana (1, 2 edo 3):\n1 - Oinarrizkoa (8€)\n2 - Estandarra (12€)\n3 - Premium (16€)");
    var hilabeteak = Number(prompt("Zenbat hilabete nahi dituzu?"));
    var guztira = 0;

    if (plana == "1") {
        guztira = 8 * hilabeteak;
        alert("Prezio totala: " + guztira + " €");
    } else if (plana == "2") {
        guztira = 12 * hilabeteak;
        alert("Prezio totala: " + guztira + " €");
    } else if (plana == "3") {
        guztira = 16 * hilabeteak;
        alert("Prezio totala: " + guztira + " €");
    } else {
        alert("Errorea: 1, 2 edo 3 aukeratu behar duzu.");
    }
}

function kalkulatuAlokairua() {
    var x = Number(prompt("Zenbat egun (x) alokatu nahi duzu filma?"));
    var y = 0;

    if (Number.isInteger(x)) {
        y = x * x + x + 2;
        alert("Filmaren prezioa: " + y + " €");
    } else {
        alert("Errorea: Zenbaki oso bat sartu behar duzu.");
    }
} 