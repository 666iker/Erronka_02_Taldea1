// Harpidetza-planaren prezio totala kalkulatzeko ariketa
function kalkulatuHarpidetza() {
    var aukera = parseInt(prompt("STREAM GUNE - PLANAK\n\nAukeratu plana (1, 2 edo 3):\n1 - Oinarrizkoa (8 €)\n2 - Estandarra (12 €)\n3 - Premium (16 €)"));
    var hilabeteak = parseInt(prompt("Zenbat hilabete nahi dituzu?"));

    // Aukeratutako planaren arabera eragiketa egin
    if (aukera == 1) {
        alert("Prezio totala: " + (8 * hilabeteak) + " €");
    } else if (aukera == 2) {
        alert("Prezio totala: " + (12 * hilabeteak) + " €");
    } else if (aukera == 3) {
        alert("Prezio totala: " + (16 * hilabeteak) + " €");
    } else {
        alert("Errorea: 1, 2 edo 3 aukeratu behar duzu.");
    }
}

// Film bat alokatzearen prezioa kalkulatzeko ariketa (y = x^2 + x + 2)
function alokatuFilma() {
    var x = Number(prompt("STREAM GUNE - ALOKAIRUA\n\nZenbat hilabete alokatu nahi duzu filma?"));

    // Sartutako balioa zenbaki oso bat da komprobatu eta ariketa egin.
    if (Number.isInteger(x) && x > 0) {
        alert("Filmaren prezioa: " + (x * x + x + 2) + " € hilabetero.");
    } else {
        alert("Errorea: Zenbaki oso positibo bat sartu behar duzu.");
    }
}

// Telesail bat alokatzearen prezioa kalkulatzeko ariketa (y = x + 2)
function alokatuTelesaila() {
    var x = Number(prompt("STREAM GUNE - ALOKAIRUA\n\nZenbat hilabete alokatu nahi duzu telesaila?"));

    // Sartutako balioa zenbaki oso bat da komprobatu eta ariketa egin.
    if (Number.isInteger(x) && x > 0) {
        alert("Telesailaren prezioa: " + (x + 2) + " € hilabetero.");
    } else {
        alert("Errorea: Zenbaki oso positibo bat sartu behar duzu.");
    }
}