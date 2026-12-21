# DOKUMENTAZIOA WINDOWS SERVER

![Makina birtual berria sortzen](VirtualBox_8qAVZ4dzMK.png)
Makina birtual berria sortzen: izena Windows Server 2 erronka, Windows Server 2025ko ISOa eta Windows 2025 (64-bit) bertsioa.

![Windows Server 2Erronka hardware](VirtualBox_8qAVZ4dzMK.png)
Windows Server 2Erronkari 6 GB RAM eta 5 prozesadore eman dizkiogu.

![Selector de medio](VirtualBox_ALx2BLitMn.png)
Windows Server 2Erronkak 5 disko ditu: sistemarena (60 GB), RAIDerako hiru (10 GB) eta babeskopietarako bat.

<!-- Sare-txartela zubi moduan -->
Sare-txartela zubi moduan dago: zerbitzaria gelako sarean beste ekipo bat bezala agertzen da, bere IParekin.

![Windows Server 2025 Standard aukeratu](VirtualBoxVM_jTsH2cSx2W.png)
Windows Server 2025 Standard aukeratu dugu, mahaigainarekin (Desktop Experience), leihoekin lan egiteko.

<!-- Instalazio kokapena 60 GB -->
Windows 60 GB-ko diskoan instalatzen dugu. Beste diskoak RAIDerako eta babeskopietarako dira.

![Zerbitzariaren izena aldatzen](VirtualBoxVM_NDQyY4IZ1T.png)
![IP finkoa](VirtualBoxVM_r5xfSeBVH9.jpg)
Zerbitzariaren izena WindowsServer2Erronka da, eta IP finkoa du (192.168.53.129/24).

<!-- Hasierako instantanea -->
Hemen hasierako instantanea bat egin dugu hasierako konfigurazioarekin.

<!-- Diskoak GPT moduan hasieratuta -->
Lau disko berriak GPT moduan hasieratuta daude, baina oraindik ez dute bolumenik.

<!-- RAID-5 bolumena sortzen -->
RAID-5 bolumena sortzen: hiru disko aukeratu ditugu, baina 20 GB bakarrik erabil daitezke, disko baten tamaina paritaterako delako.

![RAID-5 eta BABESKOPIAK](VirtualBoxVM_t5hUGBNyKV.png)
Orain babeskopientzat bolumen sinple bat sortu dugu, RAIDetik kanpo.

<!-- Bi fitxategi proba.txt eta handia.bin -->
Bi fitxategi sortu ditugu probak egiteko, bat beste baino handiagoa.

![Disko bat kenduta](VirtualBox_u1MYK6vzXV.png)
RAIDeko disko bat kendu dugu makinatik, disko bat hondatzen denean bezala.

![Error de redundancia](VirtualBoxVM_K9xivOexcp.png)
Disko bat falta da: bolumena «Error de redundancia» egoeran dago eta diskoa «Falta» bezala agertzen da.

<!-- Fitxategiak irekitzen dira -->
Disko bat falta arren, bolumena erabilgarri dago eta fitxategiak irekitzen dira. RAID 5-ek akatsa jasan du eta ez da daturik galdu.

<!-- Reparar el volumen RAID-5 -->
Ondoren diskoa berriz sartu dugu. Sartzerakoan errorea ematen zuen, eta bolumena konpondu dugu.

<!-- RAIDa Correcto egoeran -->
RAIDa berriro Correcto egoeran dago.

![AD DS rola instalatzen](VirtualBoxVM_wVKgmLZWqY.jpg)
Active Directoryren domeinu-zerbitzuen (AD DS) rola aukeratu dugu, domeinua sortzeko behar dena.

![Baso berria sortzen](VirtualBoxVM_Xj2ZzVtACF.png)
Baso berria sortzen dugu, streamgune.local domeinuarekin. Enpresaren domeinu bakarra izango da.

![Domeinu-kontrolatzaile aukerak](VirtualBoxVM_j6pyXYny8I.jpg)
Domeinu-kontrolatzailea DNS zerbitzaria eta katalogo globala ere izango da. DSRM pasahitza ADa berreskuratzeko da. Pasahitza ez dugu dokumentu honetan jartzen, segurtasunagatik.

<!-- Aurrebaldintzak beteta -->
Aurrebaldintzak beteta: abisu batzuk daude, baina errorerik ez. Instalatzeko prest.

<!-- STREAMGUNE\Administrador login -->
Hemen ikusi dezakegu STREAMGUNE domeinuan sartuta dagoela.

![Zerbitzariaren IP eta DNS](VirtualBoxVM_r5xfSeBVH9.jpg)
WindowsServer2Erronkak bere buruari galdetzen dio DNSa (192.168.53.129), bera delako domeinuaren DNS zerbitzaria.
Hasieran zerbitzariak 192.168.70.27 IPa zuen gelako sarean. Gero routerraren sarera mugitu dugu (192.168.53.0/24), eta orain bere IPa 192.168.53.129 da; bezeroen DNSa ere IP berrira aldatu dugu.

![Birbidaltzaileak](VirtualBoxVM_nDbWTm22cT.jpg)
Birbidaltzaileak: WindowsServer2Erronkak ez badaki helbide bat (adibidez google.com), 8.8.8.8ri galdetzen dio.

<!-- Windows Bezeroa 1 sortzen -->
Windows bezero bat sortu dugu domeinura sartzeko, windows 11 bat du.

<!-- 3 GB RAM eta 3 CPU -->
3 GB RAM eta 3 CPU jarri dizkiogu.

<!-- hostname Bezeroa1 -->
Windows 11 Pro denez domeinura batu dezakegu. hostname komandoarekin ikusten da ekipoaren izena Bezeroa1 dela.

![Bezeroaren DNSa](VirtualBoxVM_tz94ZRX3EA.png)
Bezeroaren DNSa WindowsServer2Erronka da. Horrela bezeroak streamgune.local domeinua aurki dezake.

![Bezeroa1 domeinuan](VirtualBoxVM_iRniHtKhQz.jpg)
Bezeroa1 domeinuan sartu da.

![Domeinuko saioa](VirtualBoxVM_SpdEV6uFA7.jpg)
![nltest egiaztapena](VirtualBoxVM_mvQLXCbtWX.jpg)
Domeinuko kontuarekin sartu gara (streamgune\administrador), WindowsServer2Erronkak egiaztatu du saioa eta ekipoa streamgune.local domeinukoa da.

![Windows Bezeroa 2 sortzen](VirtualBox_jClUtmkmNL.png)
Ondoren 2.Bezeroa sortu dugu.

![4 GB RAM eta 3 CPU](VirtualBox_8qAVZ4dzMK.png)
honetan 4 GB ram eta 3 CPU jarri dizkiogu.

<!-- Adaptador puente Bezeroa 2 -->
Baita ere Adaptador puente jarri diogu.

![Windows 11 Pro instalatzen](VirtualBoxVM_rzSS9rOyKZ.png)
Windows 11 Pro bertsioa instalatu diogu.

![Windows 11 Pro instalatuta](VirtualBoxVM_pMJKpQBWg7.png)
Hemen ikusi dezakegu 11 pro ondo instalatua dagoela.

<!-- hostname Bezeroa2 -->
Bezeroaren izena Bezeroa2 da.

![DNS eskuz Bezeroa2](VirtualBoxVM_tz94ZRX3EA.png)
DNSa eskuz jarri dugu, WindowsServer2Erronka zerbitzarira bideratuta.

![Ping probak](VirtualBoxVM_TWC2lboVhU.jpg)
Hemen Ping probak egin ditugu eta dena ondo atera da.

![Bezeroa2 domeinuan](VirtualBoxVM_PxtZbMnkXY.png)
Amaitzeko streamgune.local domeinura batu dugu.

![STREAMGUNE UO sortzen](VirtualBoxVM_RQZKaiz0rv.png)
Lehenik STREAMGUNE izeneko UO nagusi bat sortu dugu. Gure objektu guztiak bertan sartzeko.

<!-- Langileak eta Taldeak sortzen -->
Hemen lehengo Langileak eta Taldeak sortzen hasi gara,

<!-- G_Marketing taldea sortzen -->
G_Marketing taldea sortu dugu Marketing-eko langileei baimenak eman ahal izateko, beste UO baten barruan sartu dugu txukunago egoteko.

<!-- Leire Agirre erabiltzailea -->
Leire Agirre erabiltzailea sortu dugu. Gainera, lehen aldiz saioa hastean pasahitza aldatzea jarri dugu.

![Leire G_Marketing taldean](VirtualBoxVM_nAxMmZB4cU.jpg)
Leire G_Marketing taldeko kidea da, eta talde horren baimen guztiak izango ditu.

![Talde globalak](VirtualBoxVM_VO5Ah1kSeb.png)
Orain Langile talde denak eta Talde Global denak sortu ditugu, baita ere Ekipoak Bezeroak sortu dut. Langileen barruan sail bakoitzeko UO bat sortu dugu, Marketing, Zuzendaritza eta IT. Horrela sail bakoitzak bere GPO-ak ditu adibidez IT-k kontrol-panela erabili ahal du besteek ez.

Taldeak UOaren barruan bi UO sortu ditugu. Globalak UOan sail bakoitzeko talde global bat dago (G_ aurrizkiarekin); baimenak talde horiei ematen dizkiegu, ez pertsonei. Horrela, langile berri bat sartzen denean, bere taldean sartzea nahikoa da. Domeinu Lokalak UOan DL taldeak daude, karpeten baimenak ezartzeko.

![Bezeroak UOan](VirtualBoxVM_mZlAZZEVZ2.png)
Talde honetara VirtualBoxen sortutako 2 Bezeroak sartu ditut. Ekipoak UO-a sortu dut barruan sortu ditugun bezeroak sartzeko, honetarako Computers ataletik mugitu ditugu ze Computers-en ezin dira GPO-rik ezarri.

![Marketing erabiltzaileak](VirtualBoxVM_wxGBeYxrXk.png)
Sail bakoitzean bi langile sortu ditugu bakoitzak bere UO-an eta bere taldean sartu ditugu.

<!-- Urruneko mahaigaina aktibatuta -->
Urruneko mahaigaina aktibatu dugu NLArekin: saioa hasi aurretik erabiltzailea eta pasahitza eskatzen ditu, eta horrela seguruagoa da.

![Servidor local RDP](VirtualBoxVM_OSS1jCq1w9.jpg)
Bezeroa1 ordenagailutik urruneko mahaigaina erabiliz WindowsServer2Erronka zerbitzarira konektatu gara.

<!-- Erabiltzailea urrunetik sortzen -->
Bezeroa1etik, urruneko mahaigaina erabiliz, erabiltzaile berri bat sortu dugu: zerbitzaria urrunetik kudeatu daiteke.

![RDP errorea](VirtualBoxVM_iLlip9Y0Bb.jpg)
Leire Agirre erabiltzailearekin sartzen saiatu gara eta baimenak ez dituenez errorea eman digu.

![DL taldeak](VirtualBoxVM_UsCh2RWC3Q.jpg)
Domeinu Lokalak UOan bost DL talde sortu ditugu, karpeten baimenak ezartzeko. Baimenak talde hauei ematen dizkiegu, ez erabiltzaileei.

<!-- DL_Komuna_RW partaideak -->
DL_Komuna_RW taldearen barruan hiru talde globalak daude (G_Zuzendaritza, G_IT eta G_Marketing). Hau da AGDLP eredua: erabiltzaileak talde globaletan daude, eta talde globalak DL taldeetan.

| DL TALDEA | PARTAIDE |
| --- | --- |
| DL_Komuna_RW | G_Zuzendaritza, G_IT, G_Marketing |
| DL_Zuzendaritza_RW | G_Zuzendaritza |
| DL_IT_FC | G_IT |
| DL_Marketing_RW | G_Marketing |
| DL_Marketing_R | G_Zuzendaritza |

Baimenen taula: karpeta bakoitzean zein taldek aldatu, irakurri edo ezer ez dezakeen. Baimenak DL taldeei bakarrik ematen dizkiegu (AGDLP). Gutxieneko pribilegioa jarraitzen dugu: langile bakoitzak bere lanerako behar duena bakarrik du. Adibidez, Zuzendaritzak Marketingeko txostenak irakurri behar ditu, baina ez ditu aldatu behar.

| Karpeta | Zuzendaritza | IT | Marketing |
| --- | --- | --- | --- |
| Komuna | Aldatu | Aldatu | Aldatu |
| Zuzendaritza | Aldatu | — | — |
| IT | — | Kontrol osoa | — |
| Marketing | Irakurri | — | Aldatu |

Taula honek erakusten du sail bakoitzak zein baimen duen karpeta bakoitzean. «—» ikurrak esan nahi du sailak ez duela sarbiderik.

![B:\Partekatuak](VirtualBoxVM_oXS2kLD44L.png)
Sail bakoitzaren karpeta eta denentzako Komuna karpeta B:\Partekatuak barruan sortu ditugu. B: RAID 5 bolumena da: disko bat hondatuz gero ere datuak ez dira galtzen. Karpeta partekatu guztiak karpeta nagusi baten barruan daude, kudeatzeko eta babeskopiak egiteko errazago.

![Partekatuak NTFS](VirtualBoxVM_lworhd4nER.jpg)
Partekatuak karpeta nagusiari herentzia kendu diogu eta Usuarios taldea ezabatu dugu. Orain administratzaileek bakarrik dute sarbidea. Horrela barruko karpetek ez dute inorentzako baimenik heredatzen, eta sail bakoitzari berea emango diogu.

<!-- Marketing partekatze-baimenak -->
Karpeta partekatu dugu. Partekatze-baimenetan autentifikatutako erabiltzaileek Aldatu dute eta administratzaileek kontrol osoa. Hemen baimen zabala ematen dugu, eta zehatza NTFSn egingo dugu: bi baimenen artean murriztaileena aplikatzen da.

![Marketing NTFS](VirtualBoxVM_r7sf4vamL6.jpg)
Marketing karpetaren NTFS baimenak taldeka eman ditugu (AGDLP): DL_Marketing_RW-k aldatu dezake, eta barruan G_Marketing dago; DL_Marketing_R-k irakurri bakarrik, eta barruan G_Zuzendaritza dago. Gutxieneko pribilegioa: bakoitzak behar duena bakarrik du, eta IT-k ez du sarbiderik.

![Komuna NTFS](VirtualBoxVM_x86yQZcPTe.jpg)
Komuna karpetan DL_Komuna_RW-k aldatu dezake. Talde horretan hiru sailetako talde globalak daude, karpeta hau langile guztiek erabiltzeko delako.

![Zuzendaritza NTFS](VirtualBoxVM_Sgkjj2LXue.jpg)
Zuzendaritza karpetan DL_Zuzendaritza_RW-k bakarrik du sarbidea, eta barruan G_Zuzendaritza dago. Zuzendaritzaren informazioa beste sailek ez dute ikusi behar.

<!-- IT NTFS -->
IT karpetan DL_IT_FC-k kontrol osoa du, eta barruan G_IT dago. Teknikariek baimenak ere aldatu behar dituzte. Beste sailek ez dute sarbiderik.

![Recursos compartidos](VirtualBoxVM_mLJ1FpHyEO.jpg)
Lau karpeta partekatuak daude zerbitzarian, guztiak B:\Partekatuak barruan, RAID 5ean. Datuak zentralizatuta daude.

<!-- Leire fitxategia sortzen -->
Leirek bere saileko karpetan fitxategia sortu du.

![IT sarbide errorea](VirtualBoxVM_odPu9fBJIl.png)
Leirek ezin du IT karpetan sartu: ez dago bere taldean.

<!-- Zuzendaritza sarbide errorea -->
Leirek ezin du Zuzendaritzaren karpeta ireki.

![Anek Marketing irakurtzen](VirtualBoxVM_Vn1twRXDS0.jpg)
Anek Marketingeko fitxategiak irakurri ditzake (DL_Marketing_R).

![Anek ezin du idatzi](VirtualBoxVM_uhOaMqvvZn.jpg)
Anek ezin du Marketingen idatzi: irakurtzeko baimena bakarrik du.

![Jon Komunan](VirtualBoxVM_XSN1HO6RNo.png)
Jonek (IT) Komuna karpetan fitxategia sor dezake: hiru sailetako langile guztiek idatz dezakete hemen.

![Jon Marketing errorea](VirtualBoxVM_nQYezF4v57.png)
Jonek ezin du Marketing karpeta ireki: IT sailak ez du baimenik karpeta horretan.

Arazoak: Hasieran Komuna karpetara ezin zen sartu. Partekatze-baimenetan Administradores bakarrik zegoen. Usuarios autentificados taldea gehitu dugu Cambiar baimenarekin, eta saioa itxi eta berriz hasi ondoren sarbidea ondo dabil.

![Komuna baimenak konponduta](VirtualBoxVM_UsCh2RWC3Q.jpg)
Komunaren partekatze-baimenak konpondu ondoren: Usuarios autentificados taldeak Cambiar du eta Administradores taldeak Control total.

<!-- Karpetak-Idazmahaian GPO -->
Karpetak-Idazmahaian GPOa sortu dugu, karpeta partekatuak erabiltzaileen mahaigainean automatikoki agertzeko. Horrela langileek ez dituzte karpetak eskuz bilatu behar.

<!-- Komuna lasterbidea -->
Komuna karpetarako lasterbidea sortu dugu. Langile guztiek erabiltzen dutenez, ez diogu iragazkirik jarri: denen mahaigainean agertuko da.

![Marketing destinatarios](VirtualBoxVM_wsg49Qwt9D.jpg)
Marketing lasterbideari elementu-mailako helburua jarri diogu: G_Marketing taldekoei bakarrik agertuko zaie. Horrela GPO bakarrarekin sail bakoitzak bere karpeta ikusten du, eta besteenak ez.

![Karpetak-Idazmahaian lasterbideak](VirtualBoxVM_LVXvjU0wJj.jpg)
GPO honek 4 lasterbide ditu: Komuna guztientzat, eta sail bakoitzaren karpeta bere talde globalarentzat bakarrik.

<!-- Pasahitz politika -->
Domeinuko pasahitz-politika gogortu dugu: gutxienez 10 karaktere, konplexuak, 90 egunean behin aldatu behar dira, eta azken 10ak ezin dira errepikatu. Domeinuko kontu guztiei eragiten die; horregatik domeinuaren GPOan jarri dugu.

![Blokeo politika](VirtualBoxVM_k3jipbBden.jpg)
Pasahitza 5 aldiz gaizki sartuz gero, kontua 15 minutuz blokeatzen da. Horrela pasahitzak asmatzeko erasoak (indar gordina) zailtzen ditugu.

![Kontrol Panela Debekatu](VirtualBoxVM_ZtexqUu2xb.jpg)
Kontrol-panela eta Ezarpenak debekatu ditugu, langileek sistemaren konfigurazioa alda ez dezaten.

![Kontrol Panela loturak](VirtualBoxVM_qR9wM8wtRj.jpg)
GPO hau Zuzendaritza eta Marketing UOetara bakarrik lotu dugu. IT ez, informatikariek kontrol-panela behar dutelako ekipoak konfiguratzeko. Horregatik sortu genuen sail bakoitzeko UO bat.

<!-- Fondo Pantalla GPO -->
Mahaigaineko atzealdea StreamGuneren irudia izango da langile guztientzat, enpresaren irudi bateratua izateko. Irudia NETLOGON karpetan gorde dugu, domeinuko ekipo guztiek irakur dezaketelako.

![GPO guztiak](VirtualBoxVM_v0UoqKHfGs.jpg)
GPO guztiak eta non dauden lotuta: Default Domain Policy domeinu osoan, Karpetak-Idazmahaian eta Fondo Pantalla Langileak UOan (langile guztientzat), eta Kontrol Panela Debekatu Zuzendaritza eta Marketing UOetan bakarrik.

![Leireren mahaigaina](VirtualBoxVM_sfiZgY4iGf.png)
Leireren mahaigainean Komuna eta Marketing lasterbideak automatikoki agertu dira, eta atzealdea StreamGunerena da. Ez ditu Zuzendaritza eta IT ikusten, ez baitago talde horietan.

Leirek ezin du kontrol-panela ireki: Marketing UOari lotutako GPOak debekatzen du.

![gpresult Leire](VirtualBoxVM_xF6gx9NOL0.png)
gpresult /r: Leireri aplikatutako GPOak ikusten dira (Karpetak-Idazmahaian, Fondo Pantalla eta Kontrol Panela Debekatu). Horrela egiaztatzen dugu GPOak bezeroetara ondo iristen direla.

Arazoak: Lasterbideak agertu ziren, baina mahaigaineko atzealdea ez zen aldatu gpupdate /force egin ondoren. Atzealdea saioa hastean bakarrik aplikatzen da: saioa itxi eta berriz hasi ondoren ondo agertu da.

Jon IT sailekoa da: mahaigainean Komuna du, eta kontrol-panela ireki dezake, IT UOari ez zaiolako debekua aplikatzen.

Joni aplikatutako GPOen zerrendan ez dago Kontrol Panela Debekatu, bere UOak ez duelako GPO hori lotuta.

Arazoak: Bezeroa2n gpupdate /force egitean errorea ematen zuen. Arrazoia ordua zen: bezeroaren erlojua egun bat atzeratuta zegoen, makina instantanea batetik berreskuratu genuelako. Domeinuak ez du onartzen 5 minututik gorako ordu-aldea. Ordua zuzendu ondoren, GPOak ondo aplikatu dira.

GPOak bi motatakoak dira: segurtasunekoak (pasahitz-politika, kontu-blokeoa eta kontrol-panelaren debekua) eta ingurunekoak (karpeten lasterbideak eta mahaigaineko atzealdea). Pasahitz-politika domeinuaren GPOan jarri dugu, domeinuko kontu guztiei eragiten dielako. Gainerakoak UOetara lotu ditugu: horregatik sortu genuen sail bakoitzeko UO bat. GPOak ordena honetan aplikatzen dira: lokala, gunea, domeinua eta UOa (LSDOU); azken aplikatzen dena da lehentasuna duena.

Administrador de tareas: zerbitzariaren baliabide nagusiak (CPU, memoria, diskoa eta sarea) denbora errealean ikusteko tresna. Zerbitzaria lasai dagoenean balio hauek ditu, eta erreferentzia gisa hartzen ditugu.

![Monitor de rendimiento kontagailuak](VirtualBoxVM_OgHieAjGa7.jpg)
Monitor de rendimiento: lau baliabide nagusien kontagailuak gehitu ditugu: prozesadorearen erabilera, memoria librea, B: diskoaren (RAID 5) leku librea eta sarearen trafikoa.

![Alerta konfiguratu](VirtualBoxVM_Plh9BvCvU9.png)
Lau alerta konfiguratu ditugu: CPUa % 80tik gora, memoria librea 500 MBtik behera, B: diskoaren leku librea % 15etik behera eta sarea 10 MB/s-tik gora. Muga horiek gainditzen badira, zerbitzariak arazo bat izan dezake.

Alerta bat saltatzen denean, gertaera bat idazten da Windowsen gertaeren erregistroan. Horrela administratzaileak ikus dezake noiz eta zergatik saltatu den.

Estres-proba: cmd leiho batzuetan begizta amaigabe bat exekutatu dugu prozesadorea % 100era eramateko. Grafikoan CPUaren erabilera nola igotzen den ikusten da.

![Alerta saltatu da Evento 2031](VirtualBoxVM_u7h94b33vM.jpg)
Alerta saltatu da: gertaera-erregistroan ikusten da prozesadorearen kontagailuak 80ko muga gainditu duela estres-probaren unean.

Monitorizazio-prozedura: Zerbitzaria Monitor de rendimiento tresnarekin monitorizatzen dugu, eta Alertak-StreamGune alerta-multzoa beti martxan dago. Alerta bat saltatzen denean, gertaera bat idazten da erregistroan (Diagnosis-PLA, 2031 IDa). Orduan administratzaileak Administrador de tareas irekitzen du, baliabidea zein prozesuk erabiltzen duen ikusteko. CPU edo memoria arazoa bada, prozesua amaitzen du edo zerbitzua berrabiarazten du. Diskoa betetzen ari bada, fitxategi zaharrak garbitzen ditu edo leku gehiago gehitzen du. Sare-trafiko handia badago, zein ekipok sortzen duen begiratzen du.

| Zer | Noiz | Mota | Non |
| --- | --- | --- | --- |
| Zerbitzari Osoa (Sistema + Active Directory) eta B (Datuak) | Egunero, 21:00etan, automatikoki | Lehenengoa osoa, hurrengoak inkrementalak | F diskoa (Babeskopiak-F, RAID-etik kanpo) |
| B (Datuak) | Astero, Ostiraletan 12:00etan automatikoki | Osoa | Bezeroa1eko babeskopiak karpeta (beste ekipo bat) |

40 GB-ko disko berri bat gehitu dugu babeskopientzat (Babeskopiak-F). RAIDetik kanpo dagoen disko bat da: RAIDeko disko batek huts egiten badu, kopiak ez dira galtzen.

F: bolumena sortu dugu disko berrian. Kopiak bertan gordeko dira, datuetatik (B:, RAID 5) bereizita, disko fisiko batean.

![Windows Server Backup instalatzen](VirtualBoxVM_q2p8PeoP5s.png)
Windows Server Backup ezaugarria instalatu dugu, zerbitzariaren babeskopiak egiteko eta programatzeko.

![Kopia konfigurazioa](VirtualBoxVM_NkmwqvKSbT.jpg)
Kopian zerbitzari osoa (sistema eta Active Directory) eta B: datuen bolumena sartu ditugu. Horrela fitxategi bat edo zerbitzari osoa berreskura daiteke.

![Kopia programatua](VirtualBoxVM_kD6xUgI09J.jpg)
Kopia egunero 21:00etan egingo da automatikoki, F: diskoan.

Lehenengo kopia ondo egin da, eta hurrengoa automatikoki programatuta dago.

![Babeskopiak karpeta Bezeroa1](VirtualBoxVM_sfQEx8KjlU.png)
Bezeroa1 ekipoan Babeskopiak karpeta partekatu dugu, domeinuko administratzaileek bakarrik idatz dezaten. Kopia beste ekipo batean egoteak zerbitzaria hondatzen bada ere datuak babesten ditu.

![Programatutako ataza](VirtualBoxVM_Z3stqgExTQ.png)
Programatutako ataza: astero, ostiraletan 12:00etan, wbadmin komandoak B: bolumenaren kopia egiten du Bezeroa1eko karpeta partekatuan.

![Ataza ondo egin da](VirtualBoxVM_lRIhS9xhKU.jpg)
Ataza eskuz exekutatu dugu probatzeko, eta emaitza «La operación se completó correctamente» da: kopia ondo egin da.

Asteroko kopia ondo egin da: Bezeroa1 ekipoan WindowsImageBackup karpeta agertu da zerbitzariaren datuekin.

Proba: berreskuratze-proba.txt fitxategia ezabatu dugu eta zakarrontzia hustu dugu. Fitxategia galduta dago.

![Recuperar progreso](VirtualBoxVM_RGFE0VKoAc.jpg)
Fitxategia babeskopiatik berreskuratu dugu, Windows Server Backup-en Recuperar aukerarekin.

![Berreskuratze proba](VirtualBoxVM_7a8JmXhPEe.png)
Fitxategia bere tokian dago berriro eta edukia osorik dago. Berreskuratze-probak ondo funtzionatu du.

![Rendimiento más rápido](VirtualBoxVM_yCcK3qCetp.jpg)
Babeskopia mota: Rendimiento más rápido aukeratu dugu, hau da, kopia inkrementalak. Lehenengo kopia osoa da, eta hurrengoetan aldatutakoa bakarrik gordetzen da, azkarrago eta leku gutxiagorekin.

Hondamendi-prozedura:
* Fitxategi bat ezabatzen bada: Windows Server Backup -> Recuperar -> Archivos y carpetas -> azken kopia aukeratu eta fitxategia bere tokira berreskuratu.
* RAIDeko disko bat hondatzen bada: RAID 5ek datuak mantentzen ditu. Diskoa aldatu eta Administración de discos-en Reparar volumen egin (2. pausoan probatu dugu).
* Zerbitzari osoa hondatzen bada: Windows Server ISOarekin abiarazi -> Reparar el equipo -> Recuperación de imagen del sistema -> F: diskoko azken kopia aukeratu. Sistema eta Active Directory berreskuratzen dira.
* F: diskoa ere galtzen bada: Bezeroa1eko asteroko kopiatik datuak berreskuratu.

![0xFFFFFFFD errorea](VirtualBoxVM_kTme63elMi.jpg)
Arazoak: Asteroko atazak 0xFFFFFFFD errorea eman zuen lehen aldian. net view \\Bezeroa1 komandoarekin ikusi genuen Bezeroa1ek ez zuela karpeta partekaturik. Partekatu ondoren, ataza ondo exekutatu da.

![WSUS rola instalatzen](VirtualBoxVM_hELgTKXnbW.jpg)
WSUS rola instalatu dugu, domeinuko ekipoen eguneratzeak zerbitzaritik kudeatzeko.

Eguneratzeak ez ditugu zerbitzarian gordetzen, lekua aurrezteko. Bezeroek Microsoft Update-tik deskargatzen dituzte, baina WSUSek onartutakoak bakarrik instalatzen dituzte.

![Windows 11 produktua](VirtualBoxVM_rXc0QYhKim.jpg)
Windows 11 eguneratzeak bakarrik sinkronizatzen ditugu, gure bezeroek sistema eragile hori dutelako. Horrela sinkronizazioa azkarragoa da.

Eguneratze kritikoak eta segurtasunekoak bakarrik kudeatzen ditugu, garrantzitsuenak direlako.

Sinkronizazioa automatikoa da: egunero 03:00etan zerbitzariak Microsoftekin sinkronizatzen ditu eguneratze berriak.

![Lehenengo sinkronizazioa](VirtualBoxVM_o5749wfBII.jpg)
Lehenengo sinkronizazioa ondo amaitu da.

Bi talde sortu ditugu: Proba (lehenik hemen probatzen ditugu eguneratzeak, Bezeroa1ekin) eta Bezeroak (gainerako ekipoak). Horrela eguneratze batek arazoak ematen baditu, ekipo bakarrari eragiten dio.

![WSUS 8530](VirtualBoxVM_sBbRUM7XG2.jpg)
Bezeroei esaten diegu eguneratzeak gure WSUS zerbitzaritik (8530 ataka) hartu behar dituztela, eta ez zuzenean Microsoftetik.

![Windows Update politikak](VirtualBoxVM_3SbZ4jNZ1q.jpg)
Eguneratzeak automatikoki deskargatzen dira, baina erabiltzaileari abisatzen zaio instalatu aurretik, lanean ari den bitartean ekipoa ez berrabiarazteko.

![gpresult WSUS-Bezeroak](VirtualBoxVM_vQBLvRDXyq.png)
gpresult /r komandoarekin egiaztatu dugu Bezeroa1ek WSUS-Bezeroak GPOa jaso duela.

Bezeroa1eko Windows Updaten ikusten da ezarpen batzuk «erakundearen direktibak» kudeatzen dituela: WSUS-Bezeroak GPOa aplikatuta dago.

![Proba taldea WSUS](VirtualBoxVM_v1tSB8OEjc.jpg)
Bezeroak WSUS kontsolan agertzen dira. Bezeroa1 Proba taldean sartu dugu eta Bezeroa2 Bezeroak taldean. Bezeroa1ek egoera-txostena bidali dio zerbitzariari: ez du eguneratze-akatsik.

![KB5143579 onartuta](VirtualBoxVM_LtiVjh4sdS.jpg)
2026-12ko Windows 11 (x64) eguneratze metatua onartu dugu Proba taldearentzat (KB5143579, «Aprobada para instalación»). Ondo badabil, gero Bezeroak taldearentzat onartuko genuke.

![WSUS egoera](VirtualBoxVM_WHBiAHeNA1.jpg)
![Windows Update Bezeroa1](VirtualBoxVM_I3pVnM4weC.png)
WSUS kontsolan ikusten da Bezeroa1ek eguneratze hau instalatuta duela (Equipos instalados: 1, eta ez dago eguneratzea behar duen ekiporik). Bezeroak zerbitzariari bidaltzen dio bere egoera.
```[cite: 148]