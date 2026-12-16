---
layout: page
title: Markatze
---
# Webgunea - Proiektuaren Dokumentazioa

## 1. Sarrera eta Karpeta Egitura

**Stream Gune** filmen streaming plataforma bat simulatzen duen webgune estatikoa da, HTML5, CSS3 eta JavaScript teknologiak erabiliz garatua. Proiektua txukun eta modu modulatuan antolatzeko, fitxategiak karpeta espezifikoetan banatu dira:

- `index.html` — Webgunearen hasiera-orri nagusia (sarrera eta laburpena).
- `filmak.html` — Filmen katalogo orokorra, generoka banatuta.
- `inklusiboak.html` — Zinema inklusiboaren atal berezia eta balorazio-taula.
- `kontaktua.html` — Harpidetza-planak, kalkulagailu interaktiboak eta harremanetarako datuak.
- `css/style.css` — Webgune osoko diseinua, koloreak eta kokapena kontrolatzen dituen estilo-orri bakarra.
- `js/jsfunctions.js` — Kalkulagailu interaktiboen logika duen JavaScript fitxategia.
- `img/` — Filmen azalak eta irudiak gordetzen dituen karpeta.

![Karpeten egitura Visual Studio-n](img/egiturahtml.png)

---

## 2. Webgunearen Arkitektura eta Orriak (HTML)

Webguneak 4 HTML dokumentu lotuta ditu. Orri guztiek egitura semantiko bera partekatzen dute: goiburu nagusia (`<header>`), nabigazio-menua (`<nav class="menua">`), eduki nagusia (`<main class="main-content">`) eta orri-oin komuna (`<footer class="footer">`).

### 2.1. Orrien Laburpen Taula

| Fitxategia | Izenburua (`<title>`) | Funtzioa eta Edukia |
| :--- | :--- | :--- |
| `index.html` | Stream Gune - Hasiera | Ongietorri atala, webguneko 3 sekzio nagusietarako sarbide zuzenak eta asteko 3 film gomendatuak. |
| `filmak.html` | Filmak - Stream Gune | Katalogo osoa 3 generotan banatuta (*Zientzia-fikzioa*, *Thrillerra* eta *Historia eta Biografia*), 12 film guztira. |
| `inklusiboak.html` | Inklusiboak - Stream Gune | LGTBIQ+ eta berdintasunaren inguruko 6 film berezi eta IMDb balorazioak dituen informazio-taula. |
| `kontaktua.html` | Kontaktua eta Planak - Stream Gune | 3 harpidetza-planak (8€, 12€, 16€), film alokairuaren kalkulagailua eta *Uni Eibar-Ermua*-ko datuak. |

![Hasiera orriaren irudia](img/Index.png)

![Filmak orriaren irudia](img/Filmak.png)

### 2.2. Egitura Kodearen Adibideak

#### 2.2.1. Goiburua eta Nabigazio Menua (`index.html`, `filmak.html`, `kontaktua.html`)
Orri guztietatik edozein ataletara nabigatzeko menu bera erabili da, *Inklusiboak* atala klase berezi batekin nabarmenduz:

```html
<header class="Header">
    <h1 class="titulo-web">Stream Gune</h1>
    <nav class="menua">
        <a href="index.html">Hasiera</a>
        <a href="filmak.html">Filmak</a>
        <a href="inklusiboak.html" class="menua-inklusiboa">Inklusiboak</a>
        <a href="kontaktua.html">Kontaktua</a>
    </nav>
</header>
```

![Goiburua eta nabigazio menua](img/header.png)

#### 2.2.2. Balorazio Taula eta Kanpoko Estekak (`inklusiboak.html`)
Zinema inklusiboko filmen datuak eta IMDb plataformarako kanpoko estekak (`target="_blank"`) egituratzeko `<table>` etiketa erabili da:

```html
<table class="taula-inklusi">
    <tr>
        <th>Filma</th>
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

![Zinema inklusiboaren balorazio taula](img/tablainklu.png)

---

## 3. Diseinu Arauak eta Xehetasun Teknikoak (`css/style.css`)

Webgunearen itxura bisuala `css/style.css` fitxategi bakarrean zentralizatu da. Hauek dira aplikatutako diseinu-arau eta xehetasun aipagarrienak:

### 3.1. Kolore Paleta eta Identitate Bisuala
- **Zer den:** Atzealde iluna (`#121010`) eta letra zuriak (`#ffffff`) ezarri dira irakurgarritasuna hobetzeko. Orokorrean kolore hori-urrekarak (`#c2b60e`) erabili dira, baina `inklusiboak.html` orriak nortasun propioa izateko kolore morea (`#6d04a6`) aplikatu zaio goiburuan (`.header-inklusi`), txarteletan (`.txartela-inklusi`) eta taulan (`.taula-inklusi`).
- **Adibidea:**
```css
.txartela-inklusi {
    background-color: #6d04a666;
    border: 1px solid #b55ce6;
}
```

![Txartel inklusiboaren diseinua](img/txartelainklu.png)

### 3.2. Flexbox Bidezko Kokapena
- **Zer den:** Filmen txartelak eta planen kutxak horizontalki lerrokatzeko eta pantaila tamaina ezberdinetara egokitzeko (`flex-wrap: wrap`) Flexbox eredua erabili da.
- **Adibidea:**
```css
.txartel-taldea {
    display: flex; 
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
    padding-bottom: 15px;
}
```

### 3.3. Irudien Egokitzapena (`object-fit`)
- **Zer den:** Katalogoko irudi guztiek altuera bera izateko (`360px`) eta itxura-erlazioa ez deformatzeko `object-fit: cover;` propietatea erabili da.
- **Adibidea:**
```css
.peli-irudia {
    width: 100%;          
    height: 360px;       
    object-fit: cover;   
    border-radius: 5px;
    margin-bottom: 15px;
}
```

### 3.4. Interaktibitatea (`:hover` eta `transform`)
- **Zer den:** Erabiltzaileak sagua txartel baten gainetik pasatzean efektu bisual bat sortzeko, txartela %5 handitzen da leunki (`transition: 0.3s`).
- **Adibidea:**
```css
.txartela {
    width: 300px;
    border-radius: 8px;
    border: 1px solid #dddddd;
    transition: 0.3s;
}

.txartela:hover {
    transform: scale(1.05);
}
```

![Hover efektua](img/hover.png)

![Txartela handituta](img/haunditu.png)

### 3.5. Taularen Altuera Egokitzapena eta Klaseen Berrerabilpena
- **Zer den:** Taulako gelaxkak (`th`, `td`) barruko edukira automatikoki egokitzeko `height: auto;` zehaztu da. Gainera, `.txartela` eta `.hasierabotoia` klaseak 4 orrietan berrerabili dira CSS kodea sinple eta errepikapenik gabe mantentzeko.

---

## 4. Funtzionalitate Interaktiboak (`js/jsfunctions.js`)

Webguneari interaktibitatea emateko bi kalkulagailu garatu dira JavaScript bidez. Fitxategia `index.html` eta `kontaktua.html` orrien amaieran lotu da (`<script src="js/jsfunctions.js"></script>`), eta botoietan `onclick` gertaera erabiliz exekutatzen dira.

### 4.1. Funtzioen Zehaztapen Taula

| Funtzioa | Helburua | Sarrerako Datuak (`prompt()`) | Formula / Baldintza | Irteera (`alert()`) |
| :--- | :--- | :--- | :--- | :--- |
| `kalkulatuHarpidetza()` | Harpidetza-planaren kostu totala kalkulatzea. | `plana` (8, 12 edo 16)<br>`hilabeteak` (kopurua) | `plana * hilabeteak` | Prezio totala eurotan edo errore-mezua. |
| `kalkulatuAlokairua()` | Film bat alokatzearen kostua kalkulatzea. | `x` (egun kopurua) | `Number.isInteger(x)`<br>$y = x^2 + x + 2$ | Filmaren prezioa eurotan edo errore-mezua. |

### 4.2. JavaScript Kodea (`js/jsfunctions.js`)

```javascript
// 1. HARPIDETZA KALKULAGAILUA (3 plan eta hilabeteak)
function kalkulatuHarpidetza() {
    var plana = prompt("Aukeratu plana (8, 12 edo 16):\n8 - Oinarrizkoa\n12 - Estandarra\n16 - Premium");
    var hilabeteak = prompt("Zenbat hilabete nahi dituzu?");

    if (plana == 8 || plana == 12 || plana == 16) {
        alert("Prezio totala: " + (plana * hilabeteak) + " €");
    } else {
        alert("Errorea: 8, 12 edo 16 idatzi behar duzu.");
    }
}

// 2. FILM ALOKAIRU KALKULAGAILUA (y = x^2 + x + 2)
function kalkulatuAlokairua() {
    var x = Number(prompt("Zenbat egun (x) alokatu nahi duzu filma?"));

    if (Number.isInteger(x)) {
        alert("Filmaren prezioa: " + (x * x + x + 2) + " €");
    } else {
        alert("Errorea: Zenbaki oso bat sartu behar duzu.");
    }
}
```

### 4.3. Baliozkotze eta Kontroleko Egiturak
- **Baldintza logikoak (`if / else`):** Harpidetza kalkulagailuan, erabiltzaileak eskuragarri dauden 3 prezioetako bat (`8`, `12` edo `16`) sartu duela egiaztatzen da eragiketa egin aurretik.
- **Zenbaki osoen egiaztapena (`Number.isInteger()`):** Alokairu kalkulagailuan, `prompt()` bidez jasotako testua `Number()` bidez zenbaki bihurtzen da, eta `Number.isInteger(x)` metodoak balioa zenbaki osoa dela ziurtatzen du (zenbaki hamartarrak edo testua baztertuz).

![Plana eta hilabeteak aukeratzen](img/planakhilabete.png)

![Hilabete kopurua sartzen](img/aukeratu.png)

![Harpidetzaren emaitza zuzena](img/ondo.png)

![Errore mezua datu okerrekin](img/gaizki.png)

![Filmaren alokairu egunak sartzen](img/filmakalokatu.png)

![Filmaren alokairuaren emaitza zuzena](img/filmakalokatuondo.png)
