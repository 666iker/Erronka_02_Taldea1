function kalkulatuHarpidetza() {
    var plana = prompt("Aukeratu plana (8, 12 edo 16):\n8 - Oinarrizkoa\n12 - Estandarra\n16 - Premium");
    var hilabeteak = prompt("Zenbat hilabete nahi dituzu?");

    if (plana == 8 || plana == 12 || plana == 16) {
        alert("Prezio totala: " + (plana * hilabeteak) + " €");
    } else {
        alert("Errorea: 8, 12 edo 16 idatzi behar duzu.");
    }
}

function kalkulatuAlokairua() {
    var x = Number(prompt("Zenbat egun (x) alokatu nahi duzu filma?"));

    if (Number.isInteger(x)) {
        alert("Filmaren prezioa: " + (x * x + x + 2) + " €");
    } else {
        alert("Errorea: Zenbaki oso bat sartu behar duzu.");
    }
}