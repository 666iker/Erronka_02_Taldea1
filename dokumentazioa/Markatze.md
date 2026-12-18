---
layout: page
title: Markatze
---
# Webgunea - Proiektuaren Dokumentazioa

## 1. Sarrera eta Karpeta Egitura

**Stream Gune** film eta telesailen streaming plataforma bat simulatzen duen webgune estatikoa da, HTML5, CSS3 eta JavaScript teknologiak erabiliz garatua. Proiektua txukun eta modu modulatuan antolatzeko, fitxategiak karpeta espezifikoetan banatu dira:

- `index.html` — Webgunearen hasiera-orri nagusia (sarrera, zerbitzuen laburpena eta asteko gomendioak).
- `filmak.html` — Film eta telesailen katalogo orokorra, generoka banatuta.
- `inklusiboak.html` — Eduki inklusiboaren atal berezia (filmak, telesailak eta IMDb balorazio-taula).
- `kontaktua.html` — Harpidetza-planak, kalkulagailu interaktiboak eta harremanetarako datuak.
- `css/style.css` — Webgune osoko diseinua, koloreak eta kokapena kontrolatzen dituen estilo-orri bakarra.
- `js/jsfunctions.js` — Kalkulagailu interaktiboen logika duen JavaScript fitxategia.
- `img/` — Film eta telesailen azalak eta irudiak gordetzen dituen karpeta.

![Karpeten egitura Visual Studio-n](img/egiturahtml.png)

---

## 2. Webgunearen Arkitektura eta Orriak (HTML)

Webguneak 4 HTML dokumentu lotuta ditu. Orri guztiek egitura semantiko bera partekatzen dute: goiburu nagusia (`<header>`), nabigazio-menua (`<nav class="menua">`), eduki nagusia (`<main class="main-content">`) eta orri-oin komuna (`<footer class="footer">`).

### 2.1. Orrien Laburpen Taula

| Fitxategia | Izenburua (`<title>`) | Funtzioa eta Edukia |
| :--- | :--- | :--- |
| `index.html` | Stream Gune - Hasiera | Ongietorri atala, webguneko 3 sekzio nagusietarako sarbide zuzenak eta asteko 4 gomendio (filmak eta telesailak). |
| `filmak.html` | Filmak - Stream Gune | Katalogo osoa 3 generotan banatuta (*Zientzia-fikzioa*, *Thrillerra* eta *Historia eta Biografia*), 12 film eta 9 telesail guztira. |
| `inklusiboak.html` | Inklusiboak - Stream Gune | LGTBIQ+ eta berdintasunaren inguruko 6 film, 3 telesail inklusibo eta IMDb balorazioak dituen informazio-taula. |
| `kontaktua.html` | Kontaktua eta Planak - Stream Gune | 3 harpidetza-planak (8€, 12€, 16€), film eta telesail alokairuaren kalkulagailua eta *Uni Eibar-Ermua*-ko datuak. |

![Hasiera orriaren irudia](img/Index.png)

![Katalogoaren irudia](img/Filmak.png)

### 2.2. Egitura Kodearen Adibideak

#### 2.2.1. Goiburua eta Nabigazio Menua (`index.html`, `filmak.html`, `kontaktua.html`)
Orri guztietatik edozein ataletara nabigatzeko menu bera erabili da, *Inklusiboak* atala klase berezi batekin nabarmenduz:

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

#### 2.2.2. Balorazio Taula eta Kanpoko Estekak (`inklusiboak.html`)
Eduki inklusiboko film eta telesailen datuak eta IMDb plataformarako kanpoko estekak (`target="_blank"`) egituratzeko `<table>` etiketa erabili da:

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

---

## 3. Diseinu Arauak eta Xehetasun Teknikoak (`css/style.css`)

Webgunearen itxura bisuala `css/style.css` fitxategi bakarrean zentralizatu da, errepikapenik gabe eta kode garbiarekin. Hauek dira aplikatutako diseinu-arau eta xehetasun aipagarrienak:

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
- **Zer den:** Film eta telesailen txartelak eta planen kutxak horizontalki lerrokatzeko eta pantaila tamaina ezberdinetara egokitzeko (`flex-wrap: wrap`) Flexbox eredua erabili da.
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
    background-color: #c2b60ea3;
    padding: 20px;
    border-radius: 8px;
    border: 1px solid #dddddd;
    width: 300px;
    transition: 0.3s;
}

.txartela:hover {
    transform: scale(1.05);
}
```

![Hover efektua](img/hover.png)

![Txartela handituta](img/haunditu.png)

### 3.5. Taularen Altuera Egokitzapena eta Klaseen Berrerabilpena
- **Zer den:** Taulako gelaxkak (`th`, `td`) barruko edukira automatikoki egokitzeko `height: auto;` zehaztu da. Gainera, `.txartela`, `.txartel-taldea` eta `.hasierabotoia` klaseak 4 orrietan berrerabili dira, eta CSS selektoreak elkartu dira (`header, .header-inklusi`, `.taula-inklusi th, .taula-inklusi td`) kodea sinple eta errepikapenik gabe mantentzeko.

---

## 4. Funtzionalitate Interaktiboak (`js/jsfunctions.js`)

Webguneari interaktibitatea emateko bi kalkulagailu garatu dira JavaScript bidez. Fitxategia `kontaktua.html` orriaren amaieran lotu da (`<script src="js/jsfunctions.js"></script>`), eta botoietan `onclick` gertaera erabiliz exekutatzen dira.

### 4.1. Funtzioen Zehaztapen Taula

| Funtzioa | Helburua | Sarrerako Datuak (`prompt()`) | Formula / Baldintza | Irteera (`alert()`) |
| :--- | :--- | :--- | :--- | :--- |
| `kalkulatuHarpidetza()` | Harpidetza-planaren kostu totala kalkulatzea. | `aukera` (1, 2 edo 3)<br>`hilabeteak` (kopurua) | `1` $\rightarrow$ `8 * hilabeteak`<br>`2` $\rightarrow$ `12 * hilabeteak`<br>`3` $\rightarrow$ `16 * hilabeteak` | Prezio totala eurotan edo errore-mezua. |
| `kalkulatuAlokairua()` | Film edo telesail bat alokatzearen kostua kalkulatzea. | `x` (egun kopurua) | `x > 0`<br>$y = x^2 + x + 2$ | Alokairuaren prezioa eurotan edo errore-mezua. |

### 4.2. JavaScript Kodea (`js/jsfunctions.js`)

```javascript
function kalkulatuHarpidetza() {
    var aukera = parseInt(prompt("Aukeratu plana (1, 2 edo 3):\n1 - Oinarrizkoa (8 €)\n2 - Estandarra (12 €)\n3 - Premium (16 €)"));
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

function kalkulatuAlokairua() {
    var x = parseInt(prompt("Zenbat egun alokatu nahi duzu filma edo telesaila?"));

    if (x > 0) {
        alert("Alokairuaren prezioa: " + (x * x + x + 2) + " €");
    } else {
        alert("Errorea: Zenbaki oso bat sartu behar duzu.");
    }
}
```

### 4.3. Baliozkotze eta Kontroleko Egiturak
- **Datuen bihurketa:** `prompt()` bidez idatzitako testua zenbaki bihurtzen da eragiketa matematikoak egin aurretik (`parseInt()` edo `Number()` erabiliz).
- **Baldintza logikoak (`if / else if / else` edo `if / else`):** Harpidetza kalkulagailuan, erabiltzaileak eskuragarri dauden aukeretako bat (`1`, `2`, `3` edo `8`, `12`, `16`) sartu duela egiaztatzen da; bestela, errore-mezua erakusten da.
- **Zenbaki osoen egiaztapena (`Number.isInteger()`):** Alokairu kalkulagailuan, egun kopurua zenbaki oso eta zero baino handiagoa dela ziurtatzen da (`x > 0`). Zenbaki hamartarrak edo testua baztertzen dira.

![Plana eta hilabeteak aukeratzen](img/planakhilabete.png)

![Hilabete kopurua sartzen](img/aukeratu.png)

![Harpidetzaren emaitza zuzena](img/ondo.png)

![Errore mezua datu okerrekin](img/gaizki.png)

![Alokairu egunak sartzen](img/filmakalokatu.png)

![Alokairuaren emaitza zuzena](img/filmakalokatuondo.png)
