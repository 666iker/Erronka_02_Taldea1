---
layout: page
title: Sistemak
---
# DOKUMENTAZIOA WINDOWS SERVER

## 1. Windows Server 2025 eta Oinarrizko Konfigurazioa

![VirtualBox - Windows Server 2Erronka](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Makina birtual berria sortzen: izena Windows Server 2 erronka, Windows Server 2025ko ISOa eta Windows 2025 (64-bit) bertsioa.

![VirtualBox - Hardware (6 GB RAM eta 5 CPU)](img/sistemak/VirtualBoxVM_OSS1jCq1w9.png)

Windows Server 2Erronkari 6 GB RAM eta 5 prozesadore eman dizkiogu.

![VirtualBox - Selector de medio (5 disko)](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Windows Server 2Erronkak 5 disko ditu: sistemarena (60 GB), RAIDerako hiru (10 GB) eta babeskopietarako bat (40 GB).

![VirtualBox - Red (Adaptador puente)](img/sistemak/VirtualBox_eBziQAzcK8.png)

Sare-txartela zubi moduan dago: zerbitzaria gelako sarean beste ekipo bat bezala agertzen da, bere IParekin.

![Windows Server 2025 Standard aukeratzen](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Windows Server 2025 Standard aukeratu dugu, mahaigainarekin (Desktop Experience), leihoekin lan egiteko.

![Windows Server 60 GB diskoan instalatzen](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Windows 60 GB-ko diskoan instalatzen dugu. Beste diskoak RAIDerako eta babeskopietarako dira.

![TCP/IPv4 konfigurazioa zerbitzarian](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Izena Windows Server 2Erronka da, IPa ondo dago eta pingek erantzuten dute: gelako routerrera eta Internetera iristen gara.

![VirtualBox - Hasiera Basico instantanea](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Hemen hasierako instantanea bat egin dugu hasierako konfigurazioarekin.

---

## 2. Diskoak eta RAID-5

![Administración de discos - GPT](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Lau disko berriak GPT moduan hasieratuta daude, baina oraindik ez dute bolumenik.

![RAID-5 bolumena sortzen](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

RAID-5 bolumena sortzen: hiru disko aukeratu ditugu, baina 20 GB bakarrik erabil daitezke, disko baten tamaina paritaterako delako.

![BABESKOPIAK (E:) bolumena](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Orain Babeskopientzat volumen simple bat sortu dugu raid-aren kanpo.

![DATUAK (B:) proba fitxategiak](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Bi archivo sortu ditugu probak egiteko, bat beste baino handiagoa.

![VirtualBox - raid1.vdi kentzen](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

RAIDeko disko bat kendu dugu makinatik, disko bat hondatzen denean bezala.

![Error de redundancia / Falta](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Disko bat falta da: bolumena «Error de redundancia» egoeran dago eta diskoa «Falta» bezala agertzen da.

![DATUAK (B:) fitxategiak irekitzen](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Disko bat falta arren, fitxategiak irekitzen dira eta hash-a berdina da. RAID 5-ek akatsa jasan du eta ez da daturik galdu.

![Reparar el volumen RAID-5](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Ondoren diskoa berriz sartu dut eta sartzerakoan errorea ematen zuen diskoa konpondu dugu.

![RAID-5 Correcto egoeran](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

RAIDa berriro Correcto egoeran dago.

---

## 3. Active Directory (AD DS) eta DNS

![Servicios de dominio de Active Directory rola](img/sistemak/VirtualBoxVM_VljpggIsnp.png)

Active Directoryren domeinu-zerbitzuen (AD DS) rola aukeratu dugu, domeinua sortzeko behar dena.

![Bosque berria sortzen (streamgune.local)](img/sistemak/VirtualBoxVM_VljpggIsnp.png)

Bosque berria sortzen dugu, streamgune.local domeinuarekin. Enpresaren domeinu bakarra izango da.

![Opciones del controlador de dominio](img/sistemak/VirtualBoxVM_VljpggIsnp.png)

Domeinu-kontrolatzailea DNS zerbitzaria eta katalogo globala ere izango da. DSRM pasahitza ADa berreskuratzeko da (Admin123).

![Comprobación de requisitos previos](img/sistemak/VirtualBoxVM_VljpggIsnp.png)

Aurrebaldintzak beteta: abisu batzuk daude, baina errorerik ez. Instalatzeko prest.

![STREAMGUNE\Administrador saioa](img/sistemak/VirtualBoxVM_SpdEV6uFA7.png)

Hemen ikusi dezakegu STREAMGUNE domeinuan sartuta dagoela.

![TCP/IPv4 DNS zerbitzarian](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

Windows Serbitzariak bere buruari galdetzen dio DNSa (192.168.70.245 eta 127.0.0.1), bera delako domeinuaren DNS zerbitzaria.

![DNS reenviadores (8.8.8.8 eta 1.1.1.1)](img/sistemak/VirtualBoxVM_VljpggIsnp.png)

Birbidaltzaileak: Windows Serbitzariak ez badaki helbide bat (adibidez google.com), 8.8.8.8ri galdetzen dio.

---

## 4. Bezeroak (`Bezeroa1` eta `Bezeroa2`)

### 4.1. Bezeroa 1

![Windows Bezeroa 1 sortzen](img/sistemak/VirtualBoxVM_MkSkxMvWce.png)

Windows bezero bat sortu dugu domeinura sartzeko, windows 11 bat du.

![Bezeroa 1 hardwarea](img/sistemak/VirtualBoxVM_MkSkxMvWce.png)

6GB ram jarri diogu eta 5 CPU azkar joateko.

![Bezeroa1 ipconfig eta hostname](img/sistemak/VirtualBoxVM_jrfZ2RbTBg.png)

Windows 11 Pro denez domeinura batu dezakegu. hostname komandoarekin ikusten da ekipoaren izena Bezeroa1 dela.

![Bezeroa1 DNS konfigurazioa](img/sistemak/VirtualBoxVM_MkSkxMvWce.png)

Bezeroaren DNSa WindowsServer2Erronka da. Horrela bezeroak streamgune.local domeinua aurki dezake.

![Bezeroa1 streamgune.local domeinura batuta](img/sistemak/VirtualBoxVM_iRniHtKhQz.png)

BEZERO1 domeinuan sartu da.

![Domeinuaren egiaztapena bezeroan (whoami, nltest, systeminfo)](img/sistemak/VirtualBoxVM_mvQLXCbtWX.png)

Domeinuko kontuarekin sartu gara (streamgune\administrador), WindowsServer2Erronkak egiaztatu du saioa eta ekipoa streamgune.local domeinukoa da.

### 4.2. Bezeroa 2

![Windows Bezeroa 2 sortzen](img/sistemak/VirtualBox_jClUtmkmNL.png)

Ondoren 2. Bezeroa sortu dugu.

![Windows Bezeroa 2 hardwarea (4096 MB RAM eta 3 CPU)](img/sistemak/VirtualBox_8qAVZ4dzMK.png)

honetan 4 GB ram eta 3 CPU jarri dizkiogu.

![Windows Bezeroa 2 sare-txartela (Adaptador puente)](img/sistemak/VirtualBox_eBziQAzcK8.png)

Baita ere Adaptador puente jarri diogu.

![Windows 11 Pro instalatzen Bezeroa 2-n](img/sistemak/VirtualBoxVM_pwMnNVmv8K.png)

Windows 11 Pro bertsioa instalatu diogu.

![Bezeroa 2-ren Windows 11 Pro edizioa](img/sistemak/VirtualBoxVM_pMJKpQBWg7.png)

Hemen ikusi dezakegu 11 pro ondo instalatua dagoela.

Bezeroaeren izena Bezeroa2 da.

![Bezeroa 2-ren DNS konfigurazioa](img/sistemak/VirtualBoxVM_tz94ZRX3EA.png)

DNS-a manual bezala jarri dugu eta gure windows serbitzarira bideratu dugu.

![Ping eta nslookup frogak Bezeroa 2-n](img/sistemak/VirtualBoxVM_aFta96CnCi.png)

Hemen Ping probak egin ditugu eta dena ondo atera da.

![Bezeroa 2 streamgune.local domeinura batuta](img/sistemak/VirtualBoxVM_PxtZbMnkXY.png)

Amaitzeko streamgune.local domeinura batu dugu.

---

## 5. Antolakuntza Unitateak (OU), Erabiltzaileak eta Taldeak

![STREAMGUNE Antolakuntza Unitatea sortzen](img/sistemak/VirtualBoxVM_RQZKaiz0rv.png)

Lehenik STREAMGUNE izeneko UO nagusi bat sortu dugu. Gure objetu guztiak bertan sartzeko.

![Active Directoryko Antolakuntza Unitateen egitura](img/sistemak/VirtualBoxVM_F0VVZjgUs2.png)

Hemen lehengo Langileak eta Taldeak sortzen hasi gara.

![G_Marketing taldea](img/sistemak/VirtualBoxVM_VO5Ah1kSeb.png)

G_Marketing taldea sortu dugu Marketing-eko langileeri permisoak heman ahal izateko, beste UO baten barruan sartu dugu txukunago egoteko.

![Marketing saileko erabiltzaileak](img/sistemak/VirtualBoxVM_wxGBeYxrXk.png)

Leire Agirre erablitzailea sortu dugu. Ere lehen aldiz saioa hastean pasahitza aldatzea jarri dugu.

![Leire Agirre G_Marketing taldean](img/sistemak/VirtualBoxVM_nAxMmZB4cU.png)

Leire G_Marketing taldeko kidea da, eta talde horren baimen guztiak izango ditu.

![Talde globalak Active Directoryn](img/sistemak/VirtualBoxVM_VO5Ah1kSeb.png)

Orain Langile talde denak eta Talde Global denak sortu ditugu, baitaere Ekipoak Bezeroak sortu dut. Langileen barruan sail bakoitzeko UO bat sortu dugu, Marketing, Zuzendaritza eta IT. Horrela sail bakoitzak bere GPO-ak ditu adibidez IT-k kontol panela erabili ahal du besteek ez. Taldeak UO-a sail bakoitzeko bat barruan sortzeko egin dugu, Global barruan sail bakoitza jarri dugu G batekin globala dela jakiteko honek sortu ditugu talde horreri baimenak hemateko ez pertsonari, horrela langile berri bat sartzen bada taldean sartu eta yasta. Domeinu Lokala sortu dugu karpeten baimenak ezartzeko eta DL taldeak bertan jarriko ditugu.

![Bezero ekipoak Bezeroak OUn](img/sistemak/VirtualBoxVM_mZlAZZEVZ2.png)

Talde honetara VirtualBoxen sortutako 2 Bezeroak sartu ditut. Ekipoak UO-a sortu dut barruan sortu ditugun bezeroak sartzeko, honetarako Computers ataletik mugitu ditugu ze Computers-en ezin dira GPO-rik ezarri. Sail bakoitzean bi langile sortu ditugu bakoitzak bere UO-an eta bere taldean sartu ditugu.

---

## 6. Urruneko Mahaigaina (RDP)

![Urruneko mahaigaina (RDP) gaituta zerbitzarian](img/sistemak/VirtualBoxVM_DzVHHb25a2.png)

Control remoto activatu dugu NLArekin, saio hasi haurretik erabiltzailea eta pasahitza eskatzen du.

![Zerbitzariaren propietateak eta RDP gaituta](img/sistemak/VirtualBoxVM_OSS1jCq1w9.png)

Hemen ikusi ahal da Bezeroa1 ordenagailuan escritorio remoto erabiliz windows serbitzarira konektatu gara.

![Proba urrunekoa erabiltzailea IT OUn sortzen](img/sistemak/VirtualBoxVM_3cWr5GNzHR.png)

Bezero 1etik urruneko kontrola erabiliz erabiltzaile berri bat sortu dugu.

![Urruneko mahaigaineko konexio errorea](img/sistemak/VirtualBoxVM_iLlip9Y0Bb.png)

Leire Agirre erabiltzailearekin sartzen sailatu gara eta baimenak ez dituenez errorea eman digu.

---

## 7. AGDLP eta Partekatutako Karpetak (NTFS)

![Domeinu lokal taldeak Active Directoryn](img/sistemak/VirtualBoxVM_bxHRo5W32p.png)

Domeinu Lokalak UOan bost DL talde sortu ditugu, karpeten baimenak ezartzeko. Baimenak talde hauei ematen dizkiegu, ez erabiltzaileei.

![DL_Komuna_RW taldeko kideak](img/sistemak/VirtualBoxVM_3o5Dz6qLmS.png)

DL_Komuna_RW taldearen barruan hiru talde globalak daude (G_Zuzendaritza, G_IT eta G_Marketing). Hau da AGDLP eredua: erabiltzaileak talde globaletan daude, eta talde globalak DL taldeetan.

| DL TALDEA | PARTAIDE |
| :--- | :--- |
| DL_Komuna_RW | G_Zuzendaritza, G_IT, G_Marketing |
| DL_Zuzendaritza_RW | G_Zuzendaritza |
| DL_IT_FC | G_IT |
| DL_Marketing_RW | G_Marketing |
| DL_Marketing_R | G_Zuzendaritza |

Baimenen taula: karpeta bakoitzean zein taldek aldatu, irakurri edo ezer ez dezakeen. Baimenak DL taldeei bakarrik ematen dizkiegu (AGDLP). Gutxieneko pribilegioa jarraitzen dugu: langile bakoitzak bere lanerako behar duena bakarrik du. Adibidez, Zuzendaritzak Marketingeko txostenak irakurri behar ditu, baina ez ditu aldatu behar.

![Partekatuak karpetaren egitura](img/sistemak/VirtualBoxVM_oXS2kLD44L.png)

Sail bakoitzaren karpeta eta denentzako Komuna karpeta B:\Partekatuak barruan sortu ditugu. B: RAID 5 bolumena da: disko bat hondatuz gero ere datuak ez dira galtzen. Karpeta partekatu guztiak karpeta nagusi baten barruan daude, kudeatzeko eta babeskopiak egiteko errazago.

![Partekatuak karpetaren NTFS segurtasun aurreratua](img/sistemak/VirtualBoxVM_lworhd4nER.png)

Partekatuak karpeta nagusiari herentzia kendu diogu eta Usuarios taldea ezabatu dugu. Orain administratzaileek bakarrik dute sarbidea. Horrela barruko karpetek ez dute inorentzako baimenik heredatzen, eta sail bakoitzari berea emango diogu.

![Marketing karpetaren partekatze baimenak](img/sistemak/VirtualBoxVM_AXzRtsorSN.png)

Karpeta partekatu dugu. Partekatze-baimenetan autentifikatutako erabiltzaileek Aldatu dute eta administratzaileek kontrol osoa. Hemen baimen zabala ematen dugu, eta zehatza NTFSn egingo dugu: bi baimenen artean murriztaileena aplikatzen da.

![Marketing karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_r7sf4vamL6.png)

Marketing karpetaren NTFS baimenak taldeka eman ditugu (AGDLP): DL_Marketing_RW-k aldatu dezake, eta barruan G_Marketing dago; DL_Marketing_R-k irakurri bakarrik, eta barruan G_Zuzendaritza dago. Gutxieneko pribilegioa: bakoitzak behar duena bakarrik du, eta IT-k ez du sarbiderik.

![Komuna karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_x86yQZcPTe.png)

Komuna karpetan DL_Komuna_RW-k aldatu dezake. Talde horretan hiru sailetako talde globalak daude, karpeta hau langile guztiek erabiltzeko delako.

![Zuzendaritza karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_Sgkjj2LXue.png)

Zuzendaritza karpetan DL_Zuzendaritza_RW-k bakarrik du sarbidea, eta barruan G_Zuzendaritza dago. Zuzendaritzaren informazioa beste sailek ez dute ikusi behar.

![IT karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_DSC7GqAZrS.png)

IT karpetan DL_IT_FC-k kontrol osoa du, eta barruan G_IT dago. Teknikariek baimenak ere aldatu behar dituzte. Beste sailek ez dute sarbiderik.

![Partekatutako baliabideak zerbitzarian](img/sistemak/VirtualBoxVM_mLJ1FpHyEO.png)

Lau karpeta partekatuak daude zerbitzarian, guztiak B:\Partekatuak barruan, RAID 5ean. Datuak zentralizatuta daude.

### 7.1. Sarbide eta Murrizketa Frogak

![Marketing karpetan sarbide proba](img/sistemak/VirtualBoxVM_agrvqsZ4sg.png)

Leirek bere saileko karpetan fitxategia sortu du.

![Sarbide ukatua IT karpetan](img/sistemak/VirtualBoxVM_dRFdDbCTYE.png)

Leirek ezin du IT karpetan sartu: ez dago bere taldean.

![Sarbide ukatua Zuzendaritza karpetan](img/sistemak/VirtualBoxVM_FQbRE0RlW3.png)

Leirek ezin du Zuzendaritzaren karpeta ireki.

![Proba.txt fitxategiaren edukia Marketing karpetan](img/sistemak/VirtualBoxVM_Vn1twRXDS0.png)

Anek Marketingeko fitxategiak irakurri ditzake (DL_Marketing_R).

![Idazketa baimena ukatuta Marketing karpetan](img/sistemak/VirtualBoxVM_uhOaMqvvZn.png)

Anek ezin du Marketingen idatzi: irakurtzeko baimena bakarrik du.

![Komuna karpetan Jon Proba fitxategia sortuta](img/sistemak/VirtualBoxVM_NC310Cfjvt.png)

Jonek (IT) Komuna karpetan fitxategia sor dezake: hiru sailetako langile guztiek idatz dezakete hemen.

![Sarbide ukatua IT/Marketing karpetan](img/sistemak/VirtualBoxVM_dRFdDbCTYE.png)

Jonek ezin du Marketing karpeta ireki: IT sailak ez du baimenik karpeta horretan.

Arazoak: Hasieran Komuna karpetara ezin zen sartu. Partekatze-baimenetan Administradores bakarrik zegoen. Usuarios autentificados taldea gehitu dugu Cambiar baimenarekin, eta saioa itxi eta berriz hasi ondoren sarbidea ondo dabil.

![Komuna karpetaren partekatze baimenak](img/sistemak/VirtualBoxVM_UsCh2RWC3Q.png)

Komunaren partekatze-baimenak konpondu ondoren: Usuarios autentificados taldeak Cambiar du eta Administradores taldeak Control total.

---

## 8. Talde Gidalerroak (GPO)

![GPO objektuak streamgune.local domeinuan](img/sistemak/VirtualBoxVM_3KuCNhLxbo.png)

Karpetak-Idazmahaian GPOa sortu dugu, karpeta partekatuak erabiltzaileen mahaigainean automatikoki agertzeko. Horrela langileek ez dituzte karpetak eskuz bilatu behar.

![Komuna karpetarako lasterbidea GPOan](img/sistemak/VirtualBoxVM_EbdWVE4xCp.png)

Komuna karpetarako lasterbidea sortu dugu. Langile guztiek erabiltzen dutenez, ez diogu iragazkirik jarri: denen mahaigainean agertuko da.

![GPOaren hartzaileen editorea (G_Marketing taldea)](img/sistemak/VirtualBoxVM_wsg49Qwt9D.png)

Marketing lasterbideari elementu-mailako helburua jarri diogu: G_Marketing taldekoei bakarrik agertuko zaie. Horrela GPO bakarrarekin sail bakoitzak bere karpeta ikusten du, eta besteenak ez.

![Idazmahaiko lasterbideen zerrenda GPOan](img/sistemak/VirtualBoxVM_LVXvjU0wJj.png)

GPO honek 4 lasterbide ditu: Komuna guztientzat, eta sail bakoitzaren karpeta bere talde globalarentzat bakarrik.

![Kontua blokeatzeko gidalerroa (Default Domain Policy)](img/sistemak/VirtualBoxVM_k3jipbBden.png)

Domeinuko pasahitz-politika gogortu dugu: gutxienez 10 karaktere, konplexuak, 90 egunean behin aldatu behar dira, eta azken 10ak ezin dira errepikatu. Domeinuko kontu guztiei eragiten die; horregatik domeinuaren GPOan jarri dugu.

![Kontua blokeatzeko gidalerroa (Default Domain Policy)](img/sistemak/VirtualBoxVM_k3jipbBden.png)

Pasahitza 5 aldiz gaizki sartuz gero, kontua 15 minutuz blokeatzen da. Horrela pasahitzak asmatzeko erasoak (fuerza bruta) zailtzen ditugu.

![Kontrol Panela Debekatu GPO konfigurazioa](img/sistemak/VirtualBoxVM_ZtexqUu2xb.png)

Kontrol-panela eta Ezarpenak debekatu ditugu, langileek sistemaren konfigurazioa alda ez dezaten.

![Kontrol Panela Debekatu GPOaren estekak](img/sistemak/VirtualBoxVM_qR9wM8wtRj.png)

GPO hau Zuzendaritza eta Marketing UOetara bakarrik lotu dugu. IT ez, informatikariek kontrol-panela behar dutelako ekipoak konfiguratzeko. Horregatik sortu genuen sail bakoitzeko UO bat.

![Fondo Pantalla GPO](img/sistemak/VirtualBoxVM_v0UoqKHfGs.png)

Fondo de pantalla StreamGuneren irudia izango da langile guztientzat, enpresaren irudi bateratua izateko. Irudia NETLOGON karpetan gorde dugu, domeinuko ekipo guztiek irakur dezaketelako.

![GPO guztiak lotuta Active Directoryn](img/sistemak/VirtualBoxVM_v0UoqKHfGs.png)

GPO guztiak eta non dauden lotuta: Default Domain Policy domeinu osoan, Karpetak-Idazmahaian eta Fondo Pantalla Langileak UOan (langile guztientzat), eta Kontrol Panela Debekatu Zuzendaritza eta Marketing UOetan bakarrik.

### 8.1. GPOen Egiaztapena Bezeroetan (`gpresult`)

![Leireren mahaigaina](img/sistemak/VirtualBoxVM_3v2aE0yC90.png)

Leireren mahaigainean Komuna eta Marketing lasterbideak automatikoki agertu dira, eta atzealdea StreamGunerena da. Ez ditu Zuzendaritza eta IT ikusten, ez baitago talde horietan.

![Kontrol panela blokeatuta Marketing erabiltzailearentzat](img/sistemak/VirtualBoxVM_3v2aE0yC90.png)

Leirek ezin du kontrol-panela ireki: Marketing UOari lotutako GPOak debekatzen du.

![Aplikatutako GPOak Leire Agirre erabiltzailean](img/sistemak/VirtualBoxVM_xF6gx9NOL0.png)

gpresult /r: Leireri aplikatutako GPOak ikusten dira (Karpetak-Idazmahaian, Fondo Pantalla eta Kontrol-Panela-Debekatu). Horrela egiaztatzen dugu GPOak bezeroetara ondo iristen direla.

![Kontrol panela erabilgarri IT erabiltzailearentzat](img/sistemak/VirtualBoxVM_sfiZgY4iGf.png)

Jon IT sailekoa da: mahaigainean Komuna eta IT ditu, eta kontrol-panela ireki dezake, IT UOari ez zaiolako debekua aplikatzen.

![Aplikatutako GPOak eta taldeak jon.etxeberria erabiltzailean](img/sistemak/VirtualBoxVM_cSofm2uQQh.png)

Joni aplikatutako GPOen zerrendan ez dago Kontrol-Panela-Debekatu, bere UOak ez duelako GPO hori lotuta.

GPOak bi motatakoak dira: segurtasunekoak (pasahitz-politika, kontu-blokeoa eta kontrol-panelaren debekua) eta ingurunekoak (karpeten lasterbideak eta mahaigaineko atzealdea). Pasahitz-politika domeinuaren GPOan jarri dugu, domeinuko kontu guztiei eragiten dielako. Gainerakoak UOetara lotu ditugu: horregatik sortu genuen sail bakoitzeko UO bat. GPOak ordena honetan aplikatzen dira: lokala, gunea, domeinua eta UOa (LSDOU); azken aplikatzen dena da lehentasuna duena.

---

## 9. Monitorizazioa eta Alertak

![Zereginen kudeatzailea (Prozesuak eta baliabideen kontsumoa)](img/sistemak/VirtualBoxVM_Bdtb8EBCv9.png)

Administrador de tareas: zerbitzariaren baliabide nagusiak (CPU, memoria, diskoa eta sarea) denbora errealean ikusteko tresna. Zerbitzaria lasai dagoenean balio hauek ditu, eta erreferentzia gisa hartzen ditugu.

![Errendimendu monitoreko kontagailuak gehitzen](img/sistemak/VirtualBoxVM_OgHieAjGa7.png)

Monitor de rendimiento: lau baliabide nagusien kontagailuak gehitu ditugu: prozesadorearen erabilera, memoria librea, B: diskoaren (RAID 5) leku librea eta sarearen trafikoa.

![Datu-biltzaile multzoaren alerta konfiguratzen (CPU > 80)](img/sistemak/VirtualBoxVM_Plh9BvCvU9.png)

Lau alerta konfiguratu ditugu: CPUa % 80tik gora, memoria librea 500 MBtik behera, B: diskoaren leku librea % 15etik behera eta sarea 10 MB/s-tik gora. Muga horiek gainditzen badira, zerbitzariak arazo bat izan dezake.

![Alerta StreamGune ekintzaren propietateak](img/sistemak/VirtualBoxVM_DuEFUekT4r.png)

Alerta bat saltatzen denean, gertaera bat idazten da Windowsen gertaeren erregistroan. Horrela administratzaileak ikus dezake noiz eta zergatik saltatu den.

![Errendimendu monitorearen grafika (CPU %99 baino gehiago)](img/sistemak/VirtualBoxVM_aBk5iG65N6.png)

Estres-proba: cmd leiho batzuetan begizta amaigabe bat exekutatu dugu prozesadorea % 100era eramateko. Grafikoan CPUaren erabilera nola igotzen den ikusten da.

![Gertaeren ikusgailua: 2031 gertaera (Diagnosis-PLA alerta)](img/sistemak/VirtualBoxVM_u7h94b33vM.png)

Alerta saltatu da: gertaera-erregistroan ikusten da prozesadorearen kontagailuak 80ko muga gainditu duela estres-probaren unean.

Monitorizazio-prozedura: Zerbitzaria Monitor de rendimiento tresnarekin monitorizatzen dugu, eta Alertak-StreamGune alerta-multzoa beti martxan dago. Alerta bat saltatzen denean, gertaera bat idazten da erregistroan (Diagnosis-PLA, 2031 IDa). Orduan administratzaileak Administrador de tareas irekitzen du, baliabidea zein prozesuk erabiltzen duen ikusteko. CPU edo memoria arazoa bada, prozesua amaitzen du edo zerbitzua berrabiarazten du. Diskoa betetzen ari bada, fitxategi zaharrak garbitzen ditu edo leku gehiago gehitzen du. Sare-trafiko handia badago, zein ekipok sortzen duen begiratzen du.