---
layout: page
title: Markatze
---
# Webgunea - Proiektuaren Dokumentazioa

## 1. Sarrera eta karpeten egitura

**Stream Gune** film eta telesailen plataforma bat simulatzen duen webgunea da, HTML, CSS eta JavaScript erabiliz eginda. Fitxategiak horrela antolatu ditugu:

- `index.html`: hasierako orria.
- `filmak.html`: film eta telesailen katalogoa, generoka banatuta.
- `inklusiboak.html`: eduki inklusiboaren orria eta IMDb balorazioen taula.
- `kontaktua.html`: harpidetza-planak, alokairu kalkulagailua eta kontaktuko datuak.
- `css/style.css`: webgune osoko estiloak.
- `js/jsfunctions.js`: kalkulagailuen kodea.
- `img/`: film eta telesailen irudiak.

![Karpeten egitura Visual Studio-n](img/egiturahtml.png)

---

## 2. Webgunearen orriak (HTML)

Webguneak 4 HTML orri ditu. Guztiek dute egitura bera: goiburua (`<header>`), menua (`<nav class="menua">`), eduki nagusia (`<main class="main-content">`) eta orri-oina (`<footer class="footer">`).

- **`index.html` (`Hasiera - Stream Gune`):** sarrera laburra, 3 atal nagusietara joateko botoiak eta asteko 4 gomendio.
- **`filmak.html` (`Filmak - Stream Gune`):** 12 film eta 9 telesail, 3 generotan banatuta (*Zientzia-fikzioa*, *Thrillerra* eta *Historia eta Biografia*).
- **`inklusiboak.html` (`Inklusiboak - Stream Gune`):** 6 film eta 3 telesail inklusibo, eta amaieran IMDb balorazioen taula.
- **`kontaktua.html` (`Kontaktua eta Planak - Stream Gune`):** 3 harpidetza-plan (8 €, 12 €, 16 €), alokairu kalkulagailua eta *Uni Eibar-Ermua*-ko datuak.

![Hasiera orriaren irudia](img/Index.png)

![Katalogoaren irudia](img/Filmak.png)

![Orri inklusiboaren irudia](img/Inklusiboa.png)

### Goiburua eta menua
Orri guztietan menu bera jarri dugu atal batetik bestera pasatzeko. *Inklusiboak* botoiari klase propioa eman diogu nabarmendu dadin:

```html
<header class="Header">
    <h1 class="titulo-web">Stream Gune</h1>
    <nav class="menua">
        <a href="index.html">Hasiera</a>
        <a href="filmak.html">Katalogoa</a>
        <a href="inklusiboak.html" class="menua-inklusiboa">Inklusiboak</a>
        <a href="kontaktua.html">Kontaktua</a>
    </nav>
</header>
```

![Goiburua eta nabigazio menua](img/header.png)

### Balorazio taula (`inklusiboak.html`)
IMDb-ko puntuazioak eta estekak `<table>` batekin jarri ditugu, eta estekak beste fitxa batean irekitzen dira (`target="_blank"`):

```html
<table class="taula-inklusi">
    <tr>
        <th>Izenburua</th>
        <th>Gaia</th>
        <th>Balorazioa</th>
        <th>Informazio gehiago</th>
    </tr>
    <tr>
        <td>Moonlight</td>
        <td>LGTBIQ+</td>
        <td>7.4 / 10 (IMDb)</td>
        <td><a href="[https://www.imdb.com/title/tt4975722/](https://www.imdb.com/title/tt4975722/)" target="_blank">Ikusi IMDb-n</a></td>
    </tr>
</table>
```

![Eduki inklusiboaren balorazio taula](img/tablainklu.png)

![Taula](img/taula.png)

---

## 3. Diseinua (`css/style.css`)

Estilo guztiak `css/style.css` fitxategian daude. Atzealdea iluna da (`#121010`) eta letra zuria (`#fff`). Orokorrean horia (`#c2b60e`) erabili dugu, baina `inklusiboak.html` orrian morea (`#6d04a6`) jarri dugu goiburuan, txarteletan eta taulan bereizteko:

```css
.txartela-inklusi {
    background: #6d04a666;
    border-color: #b55ce6;
}
```

![Txartel inklusiboaren diseinua](img/txartelainklu.png)

### Flexbox eta irudien tamaina
Txartelak lerroan jartzeko eta pantaila txikietara egokitzeko `display: flex` eta `flex-wrap: wrap` erabili ditugu:

```css
.txartel-taldea {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
    padding-bottom: 15px;
}
```

Irudi guztiek altuera bera izateko eta ez deformatzeko `object-fit: cover` jarri dugu:

```css
.peli-irudia {
    width: 100%;
    height: 360px;
    object-fit: cover;
    border-radius: 5px;
    margin-bottom: 15px;
}
```

### Hover efektua eta klaseen berrerabilpena
Sagua txartel baten gainetik pasatzean pixka bat handitzen da (`transform: scale(1.05)`):

```css
.txartela {
    background: #c2b60ea3;
    padding: 20px;
    border-radius: 8px;
    border: 1px solid #ddd;
    width: 300px;
    transition: 0.3s;
}

.txartela:hover {
    transform: scale(1.05);
}
```

Gainera, `.txartela`, `.txartel-taldea` eta `.hasierabotoia` klaseak 4 orrietan berrerabili ditugu estilo berriak ez sortzeko eta kodea sinpleago mantentzeko.

![Hover efektua](img/hover.png)

![Txartela handituta](img/haunditu.png)

---

## 4. Kalkulagailuak (`js/jsfunctions.js`)

JavaScript fitxategia `kontaktua.html` orrian lotuta dago eta botoietan `onclick` bidez deitzen dira funtzioak. Hiru funtzio daude:

- **`kalkulatuHarpidetza()`:** plana (`1`, `2` edo `3`) eta hilabete kopurua eskatzen ditu `prompt()` bidez, eta prezio totala kalkulatzen du (`8 * hilabeteak`, `12 * hilabeteak` edo `16 * hilabeteak`).
- **`alokatuFilma()`:** zenbat hilabete alokatu nahi den galdetzen du eta `x * x + x + 2` formularekin kalkulatzen du prezioa.
- **`alokatuTelesaila()`:** zenbat hilabete alokatu nahi den galdetzen du eta `x + 2` formularekin kalkulatzen du prezioa.

```javascript
// Harpidetza-planaren prezio totala kalkulatzeko ariketa
function kalkulatuHarpidetza() {
    var aukera = parseInt(prompt("STREAM GUNE - PLANAK\n\nAukeratu plana (1, 2 edo 3):\n1 - Oinarrizkoa (8 €)\n2 - Estandarra (12 €)\n3 - Premium (16 €)"));
    var hilabeteak = parseInt(prompt("Zenbat hilabete nahi dituzu?"));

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

    if (Number.isInteger(x) && x > 0) {
        alert("Filmaren prezioa: " + (x * x + x + 2) + " € hilabetero.");
    } else {
        alert("Errorea: Zenbaki oso positibo bat sartu behar duzu.");
    }
}

// Telesail bat alokatzearen prezioa kalkulatzeko ariketa (y = x + 2)
function alokatuTelesaila() {
    var x = Number(prompt("STREAM GUNE - ALOKAIRUA\n\nZenbat hilabete alokatu nahi duzu telesaila?"));

    if (Number.isInteger(x) && x > 0) {
        alert("Telesailaren prezioa: " + (x + 2) + " € hilabetero.");
    } else {
        alert("Errorea: Zenbaki oso positibo bat sartu behar duzu.");
    }
}
```

### Baliozkotzeak
- `kalkulatuHarpidetza()` funtzioan `parseInt()` erabiltzen da sartutako testua zenbaki bihurtzeko, eta `if / else if / else` bidez `1`, `2` edo `3` aukeratu dela egiaztatzen da.
- `alokatuFilma()` eta `alokatuTelesaila()` funtzioetan `Number()` eta `Number.isInteger(x) && x > 0` erabiltzen dira sartutakoa zenbaki oso positibo bat dela ziurtatzeko; bestela errore-mezua ateratzen da `alert()` bidez.

![Plana eta hilabeteak aukeratzen](img/planakhilabete.png)

![Hilabete kopurua sartzen](img/aukeratu.png)

![Harpidetzaren emaitza zuzena](img/ondo.png)

![Errore mezua datu okerrekin](img/gaizki.png)

![Alokairu egunak sartzen](img/filmakalokatu.png)

![Alokairuaren emaitza zuzena](img/filmakalokatuondo.png)