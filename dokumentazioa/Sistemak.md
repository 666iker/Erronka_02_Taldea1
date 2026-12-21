# DOKUMENTAZIOA WINDOWS SERVER

![Makina birtual berria sortzen izena Windows](img/sistemak/001-makina-birtual-berria-sortzen-izena-windows.png)
Makina birtual berria sortzen: izena Windows Server 2 erronka, Windows Server 2025ko ISOa eta Windows 2025 (64-bit) bertsioa.

![Windows Server 2Erronkari 6 GB RAM](img/sistemak/002-windows-server-2erronkari-6-gb-ram.png)
Windows Server 2Erronkari 6 GB RAM eta 5 prozesadore eman dizkiogu.

![Windows Server 2Erronkak 5 disko ditu](img/sistemak/003-windows-server-2erronkak-5-disko-sistemarena.png)
Windows Server 2Erronkak 5 disko ditu: sistemarena (60 GB), RAIDerako hiru (10 GB) eta babeskopietarako bat.

![Sare-txartela zubi moduan dago zerbitzaria gelako](img/sistemak/004-sare-txartela-zubi-moduan-zerbitzaria-gelako.png)
Sare-txartela zubi moduan dago: zerbitzaria gelako sarean beste ekipo bat bezala agertzen da, bere IParekin.

![Windows Server 2025 Standard aukeratu dugu](img/sistemak/005-windows-server-2025-standard-aukeratu-mahaigainarekin.png)
Windows Server 2025 Standard aukeratu dugu, mahaigainarekin (Desktop Experience), leihoekin lan egiteko.

![Windows 60 GB-ko diskoan instalatzen dugu](img/sistemak/006-windows-60-gb-ko-diskoan-instalatzen.png)
Windows 60 GB-ko diskoan instalatzen dugu. Beste diskoak RAIDerako eta babeskopietarako dira.

![Zerbitzariaren izena WindowsServer2Erronka da eta IP](img/sistemak/007-zerbitzariaren-izena-windowsserver2erronka-ip-finkoa-192.png)
![Zerbitzariaren izena WindowsServer2Erronka da eta IP](img/sistemak/008-zerbitzariaren-izena-windowsserver2erronka-ip-finkoa-192.png)
Zerbitzariaren izena WindowsServer2Erronka da, eta IP finkoa du (192.168.53.129/24).

![Hemen hasierako instantanea bat egin dugu](img/sistemak/009-hasierako-instantanea-egin-hasierako-konfigurazioarekin.png)
Hemen hasierako instantanea bat egin dugu hasierako konfigurazioarekin.

![Lau disko berriak GPT moduan hasieratuta](img/sistemak/010-lau-disko-berriak-gpt-moduan-hasieratuta.png)
Lau disko berriak GPT moduan hasieratuta daude, baina oraindik ez dute bolumenik.

![RAID-5 bolumena sortzen hiru disko aukeratu](img/sistemak/011-raid-5-bolumena-sortzen-hiru-disko.png)
RAID-5 bolumena sortzen: hiru disko aukeratu ditugu, baina 20 GB bakarrik erabil daitezke, disko baten tamaina paritaterako delako.

![Orain babeskopientzat bolumen sinple bat sortu](img/sistemak/012-orain-babeskopientzat-bolumen-sinple-sortu-raidetik.png)
Orain babeskopientzat bolumen sinple bat sortu dugu, RAIDetik kanpo.

![Bi fitxategi sortu ditugu probak egiteko](img/sistemak/013-bi-fitxategi-sortu-probak-egiteko-beste.png)
Bi fitxategi sortu ditugu probak egiteko, bat beste baino handiagoa.

![RAIDeko disko bat kendu dugu makinatik](img/sistemak/014-raideko-disko-kendu-makinatik-disko-hondatzen.png)
RAIDeko disko bat kendu dugu makinatik, disko bat hondatzen denean bezala.

![Disko bat falta da bolumena Error](img/sistemak/015-disko-falta-bolumena-error-redundancia-egoeran.png)
Disko bat falta da: bolumena «Error de redundancia» egoeran dago eta diskoa «Falta» bezala agertzen da.

![Disko bat falta arren bolumena erabilgarri](img/sistemak/016-disko-falta-arren-bolumena-erabilgarri-fitxategiak.png)
Disko bat falta arren, bolumena erabilgarri dago eta fitxategiak irekitzen dira. RAID 5-ek akatsa jasan du eta ez da daturik galdu.

![Ondoren diskoa berriz sartu dugu Sartzerakoan](img/sistemak/017-ondoren-diskoa-berriz-sartu-sartzerakoan-errorea.png)
Ondoren diskoa berriz sartu dugu. Sartzerakoan errorea ematen zuen, eta bolumena konpondu dugu.

![RAIDa berriro Correcto egoeran dago](img/sistemak/018-raida-berriro-correcto-egoeran.png)
RAIDa berriro Correcto egoeran dago.

![Active Directoryren domeinu-zerbitzuen AD DS rola](img/sistemak/019-active-directoryren-domeinu-zerbitzuen-ad-ds.png)
Active Directoryren domeinu-zerbitzuen (AD DS) rola aukeratu dugu, domeinua sortzeko behar dena.

![Baso berria sortzen dugu streamgunelocal domeinuarekin](img/sistemak/020-baso-berria-sortzen-streamgune-local-domeinuarekin.png)
Baso berria sortzen dugu, streamgune.local domeinuarekin. Enpresaren domeinu bakarra izango da

![Domeinu-kontrolatzailea DNS zerbitzaria eta katalogo globala](img/sistemak/021-domeinu-kontrolatzailea-dns-zerbitzaria-katalogo-globala.png)
Domeinu-kontrolatzailea DNS zerbitzaria eta katalogo globala ere izango da. DSRM pasahitza ADa berreskuratzeko da. Pasahitza ez dugu dokumentu honetan jartzen, segurtasunagatik.

![Aurrebaldintzak beteta abisu batzuk daude baina](img/sistemak/022-aurrebaldintzak-beteta-abisu-batzuk-daude-baina.png)
Aurrebaldintzak beteta: abisu batzuk daude, baina errorerik ez. Instalatzeko prest.

![Hemen ikusi dezakegu STREAMGUNE domeinuan sartuta](img/sistemak/023-ikusi-dezakegu-streamgune-domeinuan-sartuta-dagoela.png)
Hemen ikusi dezakegu STREAMGUNE domeinuan sartuta dagoela

![WindowsServer2Erronkak bere buruari galdetzen dio DNSa](img/sistemak/008-zerbitzariaren-izena-windowsserver2erronka-ip-finkoa-192.png)
WindowsServer2Erronkak bere buruari galdetzen dio DNSa (192.168.53.129), bera delako domeinuaren DNS zerbitzaria

Hasieran zerbitzariak 192.168.70.27 IPa zuen gelako sarean. Gero routerraren sarera mugitu dugu (192.168.53.0/24), eta orain bere IPa 192.168.53.129 da; bezeroen DNSa ere IP berrira aldatu dugu.

![Birbidaltzaileak WindowsServer2Erronkak ez badaki helbide bat](img/sistemak/024-birbidaltzaileak-windowsserver2erronkak-ez-badaki-helbide-adibidez.png)
Birbidaltzaileak: WindowsServer2Erronkak ez badaki helbide bat (adibidez google.com), 8.8.8.8ri galdetzen dio.

![Windows bezero bat sortu dugu domeinura](img/sistemak/025-windows-bezero-sortu-domeinura-sartzeko-windows.png)
Windows bezero bat sortu dugu domeinura sartzeko, windows 11 bat du.

![3 GB RAM eta 3 CPU](img/sistemak/026-3-gb-ram-3-cpu-jarri.png)

![3 GB RAM eta 3 CPU](img/sistemak/026-3-gb-ram-3-cpu-jarri-b.png)
3 GB RAM eta 3 CPU jarri dizkiogu.

![Windows 11 Pro denez domeinura batu](img/sistemak/027-windows-11-pro-denez-domeinura-batu.png)
Windows 11 Pro denez domeinura batu dezakegu. hostname komandoarekin ikusten da ekipoaren izena Bezeroa1 dela.

![Bezeroaren DNSa WindowsServer2Erronka da Horrela bezeroak](img/sistemak/028-bezeroaren-dnsa-windowsserver2erronka-horrela-bezeroak-streamgune.png)
Bezeroaren DNSa WindowsServer2Erronka da. Horrela bezeroak streamgune.local domeinua aurki dezake.

![Bezeroa1 domeinuan sartu da](img/sistemak/029-bezeroa1-domeinuan-sartu.png)
Bezeroa1 domeinuan sartu da.

![Domeinuko kontuarekin sartu gara streamgune\administrador WindowsServer2Erronkak](img/sistemak/030-domeinuko-kontuarekin-sartu-streamgune-administrador-windowsserver2erronkak.png)

![Domeinuko kontuarekin sartu gara streamgune\administrador WindowsServer2Erronkak](img/sistemak/031-domeinuko-kontuarekin-sartu-streamgune-administrador-windowsserver2erronkak.png)
Domeinuko kontuarekin sartu gara (streamgune\administrador), WindowsServer2Erronkak egiaztatu du saioa eta ekipoa streamgune.local domeinukoa da.

![Ondoren 2Bezeroa sortu dugu](img/sistemak/032-ondoren-2-bezeroa-sortu.png)
Ondoren 2.Bezeroa sortu dugu

![honetan 4 GB ram eta 3](img/sistemak/033-honetan-4-gb-ram-3-cpu.png)
honetan 4 GB ram eta 3 CPU jarri dizkiogu

![Baita ere Adaptador puente jarri diogu](img/sistemak/034-adaptador-puente-jarri.png)
Baita ere Adaptador puente jarri diogu.

![Windows 11 Pro bertsioa instalatu diogu](img/sistemak/035-windows-11-pro-bertsioa-instalatu.png)
Windows 11 Pro bertsioa instalatu diogu

![Hemen ikusi dezakegu 11 pro ondo](img/sistemak/036-ikusi-dezakegu-11-pro-ondo-instalatua.png)
Hemen ikusi dezakegu 11 pro ondo instalatua dagoela

![Bezeroaren izena Bezeroa2 da](img/sistemak/037-bezeroaren-izena-bezeroa2.png)
Bezeroaren izena Bezeroa2 da

![DNSa eskuz jarri dugu WindowsServer2Erronka zerbitzarira](img/sistemak/038-dnsa-eskuz-jarri-windowsserver2erronka-zerbitzarira-bideratuta.png)
DNSa eskuz jarri dugu, WindowsServer2Erronka zerbitzarira bideratuta.

![Hemen Ping probak egin ditugu eta](img/sistemak/039-ping-probak-egin-dena-ondo-atera.png)
Hemen Ping probak egin ditugu eta dena ondo atera da

![Amaitzeko streamgunelocal domeinura batu dugu](img/sistemak/040-amaitzeko-streamgune-local-domeinura-batu.png)
Amaitzeko streamgune.local domeinura batu dugu.

![Lehenik STREAMGUNE izeneko UO nagusi bat](img/sistemak/041-lehenik-streamgune-izeneko-uo-nagusi-sortu.png)
Lehenik STREAMGUNE izeneko UO nagusi bat sortu dugu. Gure objektu guztiak bertan sartzeko.

![Hemen lehengo Langileak eta Taldeak sortzen](img/sistemak/042-lehengo-langileak-taldeak-sortzen-hasi.png)
Hemen lehengo Langileak eta Taldeak sortzen hasi gara,

![G_Marketing taldea sortu dugu Marketing-eko langileei](img/sistemak/043-g-marketing-taldea-sortu-marketing-eko.png)
G_Marketing taldea sortu dugu Marketing-eko langileei baimenak eman ahal izateko, beste UO baten barruan sartu dugu txukunago egoteko.

![Leire Agirre erabiltzailea sortu dugu Gainera](img/sistemak/044-leire-agirre-erabiltzailea-sortu-gainera-lehen.png)
Leire Agirre erabiltzailea sortu dugu. Gainera, lehen aldiz saioa hastean pasahitza aldatzea jarri dugu.

![Leire G_Marketing taldeko kidea da eta](img/sistemak/045-leire-g-marketing-taldeko-kidea-talde.png)
Leire G_Marketing taldeko kidea da, eta talde horren baimen guztiak izango ditu.

![Orain Langile talde denak eta Talde](img/sistemak/046-orain-langile-talde-denak-talde-global.png)
Orain Langile talde denak eta Talde Global denak sortu ditugu, baita ere Ekipoak Bezeroak sortu dut. Langileen barruan sail bakoitzeko UO bat sortu dugu, Marketing, Zuzendaritza eta IT. Horrela sail bakoitzak bere GPO-ak ditu adibidez IT-k kontrol-panela erabili ahal du besteek ez.

Taldeak UOaren barruan bi UO sortu ditugu. Globalak UOan sail bakoitzeko talde global bat dago (G\_ aurrizkiarekin); baimenak talde horiei ematen dizkiegu, ez pertsonei. Horrela, langile berri bat sartzen denean, bere taldean sartzea nahikoa da. Domeinu Lokalak UOan DL taldeak daude, karpeten baimenak ezartzeko.

![Talde honetara VirtualBoxen sortutako 2 Bezeroak](img/sistemak/047-talde-honetara-virtualboxen-sortutako-2-bezeroak.png)
Talde honetara VirtualBoxen sortutako 2 Bezeroak sartu ditut. Ekipoak UO-a sortu dut barruan sortu ditugun bezeroak sartzeko, honetarako Computers ataletik mugitu ditugu ze Computers-en ezin dira GPO-rik ezarri.

![Sail bakoitzean bi langile sortu ditugu](img/sistemak/048-sail-bakoitzean-bi-langile-sortu-bakoitzak.png)

![Sail bakoitzean bi langile sortu ditugu](img/sistemak/048-sail-bakoitzean-bi-langile-sortu-bakoitzak-b.png)

![Sail bakoitzean bi langile sortu ditugu](img/sistemak/048-sail-bakoitzean-bi-langile-sortu-bakoitzak-c.png)
Sail bakoitzean bi langile sortu ditugu bakoitzak bere UO-an eta bere taldean sartu ditugu.

![Urruneko mahaigaina aktibatu dugu NLArekin saioa](img/sistemak/049-urruneko-mahaigaina-aktibatu-nlarekin-saioa-hasi.png)
Urruneko mahaigaina aktibatu dugu NLArekin: saioa hasi aurretik erabiltzailea eta pasahitza eskatzen ditu, eta horrela seguruagoa da.

![Bezeroa1 ordenagailutik urruneko mahaigaina erabiliz WindowsServer2Erronka](img/sistemak/050-bezeroa1-ordenagailutik-urruneko-mahaigaina-erabiliz-windowsserver2erronka.png)
Bezeroa1 ordenagailutik urruneko mahaigaina erabiliz WindowsServer2Erronka zerbitzarira konektatu gara.

![Bezeroa1etik urruneko mahaigaina erabiliz erabiltzaile berri](img/sistemak/051-bezeroa1etik-urruneko-mahaigaina-erabiliz-erabiltzaile-berri.png)
Bezeroa1etik, urruneko mahaigaina erabiliz, erabiltzaile berri bat sortu dugu: zerbitzaria urrunetik kudeatu daiteke.

![Leire Agirre erabiltzailearekin sartzen saiatu gara](img/sistemak/052-leire-agirre-erabiltzailearekin-sartzen-saiatu-baimenak.png)
Leire Agirre erabiltzailearekin sartzen saiatu gara eta baimenak ez dituenez errorea eman digu.

![Domeinu Lokalak UOan bost DL talde](img/sistemak/053-domeinu-lokalak-uoan-bost-dl-talde.png)
Domeinu Lokalak UOan bost DL talde sortu ditugu, karpeten baimenak ezartzeko. Baimenak talde hauei ematen dizkiegu, ez erabiltzaileei.

![DL_Komuna_RW taldearen barruan hiru talde globalak](img/sistemak/054-dl-komuna-rw-taldearen-barruan-hiru.png)
DL_Komuna_RW taldearen barruan hiru talde globalak daude (G_Zuzendaritza, G_IT eta G_Marketing). Hau da AGDLP eredua: erabiltzaileak talde globaletan daude, eta talde globalak DL taldeetan.

| **DL TALDEA**      | **PARTAIDE**                     |
|--------------------|----------------------------------|
| DL_Komuna_RW       | G_Zuzendaritza, G_IT,G_Marketing |
| DL_Zuzendaritza_RW | G_Zuzendaritza                   |
| DL_IT_FC           | G_IT                             |
| DL_Marketing_RW    | G_Marketing                      |
| DL_Marketing_R     | G_Zuzendaritza                   |

Baimenen taula: karpeta bakoitzean zein taldek aldatu, irakurri edo ezer ez dezakeen. Baimenak DL taldeei bakarrik ematen dizkiegu (AGDLP). Gutxieneko pribilegioa jarraitzen dugu: langile bakoitzak bere lanerako behar duena bakarrik du. Adibidez, Zuzendaritzak Marketingeko txostenak irakurri behar ditu, baina ez ditu aldatu behar.

| **Karpeta**  | **Zuzendaritza** | **IT**       | **Marketing** |
|--------------|------------------|--------------|---------------|
| Komuna       | Aldatu           | Aldatu       | Aldatu        |
| Zuzendaritza | Aldatu           | —            | —             |
| IT           | —                | Kontrol osoa | —             |
| Marketing    | Irakurri         | —            | Aldatu        |

Taula honek erakusten du sail bakoitzak zein baimen duen karpeta bakoitzean. «—» ikurrak esan nahi du sailak ez duela sarbiderik.

![Sail bakoitzaren karpeta eta denentzako Komuna](img/sistemak/055-sail-bakoitzaren-karpeta-denentzako-komuna-karpeta.png)
Sail bakoitzaren karpeta eta denentzako Komuna karpeta B:\Partekatuak barruan sortu ditugu. B: RAID 5 bolumena da: disko bat hondatuz gero ere datuak ez dira galtzen. Karpeta partekatu guztiak karpeta nagusi baten barruan daude, kudeatzeko eta babeskopiak egiteko errazago.

![Partekatuak karpeta nagusiari herentzia kendu diogu](img/sistemak/056-partekatuak-karpeta-nagusiari-herentzia-kendu-usuarios.png)
Partekatuak karpeta nagusiari herentzia kendu diogu eta Usuarios taldea ezabatu dugu. Orain administratzaileek bakarrik dute sarbidea. Horrela barruko karpetek ez dute inorentzako baimenik heredatzen, eta sail bakoitzari berea emango diogu.

![Karpeta partekatu dugu Partekatze-baimenetan autentifikatutako erabiltzaileek](img/sistemak/057-karpeta-partekatu-partekatze-baimenetan-autentifikatutako-erabiltzaileek.png)
Karpeta partekatu dugu. Partekatze-baimenetan autentifikatutako erabiltzaileek Aldatu dute eta administratzaileek kontrol osoa. Hemen baimen zabala ematen dugu, eta zehatza NTFSn egingo dugu: bi baimenen artean murriztaileena aplikatzen da.

![Marketing karpetaren NTFS baimenak taldeka eman](img/sistemak/058-marketing-karpetaren-ntfs-baimenak-taldeka-eman.png)
Marketing karpetaren NTFS baimenak taldeka eman ditugu (AGDLP): DL_Marketing_RW-k aldatu dezake, eta barruan G_Marketing dago; DL_Marketing_R-k irakurri bakarrik, eta barruan G_Zuzendaritza dago. Gutxieneko pribilegioa: bakoitzak behar duena bakarrik du, eta IT-k ez du sarbiderik.

![Komuna karpetan DL_Komuna_RW-k aldatu dezake Talde](img/sistemak/059-komuna-karpetan-dl-komuna-rw-k.png)
Komuna karpetan DL_Komuna_RW-k aldatu dezake. Talde horretan hiru sailetako talde globalak daude, karpeta hau langile guztiek erabiltzeko delako

![Zuzendaritza karpetan DL_Zuzendaritza_RW-k bakarrik du sarbidea](img/sistemak/060-zuzendaritza-karpetan-dl-zuzendaritza-rw-k.png)
Zuzendaritza karpetan DL_Zuzendaritza_RW-k bakarrik du sarbidea, eta barruan G_Zuzendaritza dago. Zuzendaritzaren informazioa beste sailek ez dute ikusi behar.

![IT karpetan DL_IT_FC-k kontrol osoa du](img/sistemak/061-it-karpetan-dl-it-fc-k.png)
IT karpetan DL_IT_FC-k kontrol osoa du, eta barruan G_IT dago. Teknikariek baimenak ere aldatu behar dituzte. Beste sailek ez dute sarbiderik.

![Lau karpeta partekatuak daude zerbitzarian guztiak](img/sistemak/062-lau-karpeta-partekatuak-daude-zerbitzarian-guztiak.png)
Lau karpeta partekatuak daude zerbitzarian, guztiak B:\Partekatuak barruan, RAID 5ean. Datuak zentralizatuta daude.

![Leirek bere saileko karpetan fitxategia sortu](img/sistemak/063-leirek-bere-saileko-karpetan-fitxategia-sortu.png)
Leirek bere saileko karpetan fitxategia sortu du.

![Leirek ezin du IT karpetan sartu](img/sistemak/064-leirek-ezin-it-karpetan-sartu-ez.png)
Leirek ezin du IT karpetan sartu: ez dago bere taldean.

![Leirek ezin du Zuzendaritzaren karpeta ireki](img/sistemak/065-leirek-ezin-zuzendaritzaren-karpeta-ireki.png)
Leirek ezin du Zuzendaritzaren karpeta ireki.

![Anek Marketingeko fitxategiak irakurri ditzake DL_Marketing_R](img/sistemak/066-anek-marketingeko-fitxategiak-irakurri-ditzake-dl.png)
Anek Marketingeko fitxategiak irakurri ditzake (DL_Marketing_R).

![Anek ezin du Marketingen idatzi irakurtzeko](img/sistemak/067-anek-ezin-marketingen-idatzi-irakurtzeko-baimena.png)
Anek ezin du Marketingen idatzi: irakurtzeko baimena bakarrik du.

![Jonek IT Komuna karpetan fitxategia sor](img/sistemak/068-jonek-it-komuna-karpetan-fitxategia-sor.png)
Jonek (IT) Komuna karpetan fitxategia sor dezake: hiru sailetako langile guztiek idatz dezakete hemen.

![Jonek ezin du Marketing karpeta ireki](img/sistemak/069-jonek-ezin-marketing-karpeta-ireki-it.png)
Jonek ezin du Marketing karpeta ireki: IT sailak ez du baimenik karpeta horretan.

**Arazoak:** Hasieran Komuna karpetara ezin zen sartu. Partekatze-baimenetan Administradores bakarrik zegoen. Usuarios autentificados taldea gehitu dugu Cambiar baimenarekin, eta saioa itxi eta berriz hasi ondoren sarbidea ondo dabil.

![Komunaren partekatze-baimenak konpondu ondoren Usuarios autentificados](img/sistemak/070-komunaren-partekatze-baimenak-konpondu-ondoren-usuarios.png)
Komunaren partekatze-baimenak konpondu ondoren: Usuarios autentificados taldeak Cambiar du eta Administradores taldeak Control total.

![Karpetak-Idazmahaian GPOa sortu dugu karpeta partekatuak](img/sistemak/071-karpetak-idazmahaian-gpoa-sortu-karpeta-partekatuak.png)
Karpetak-Idazmahaian GPOa sortu dugu, karpeta partekatuak erabiltzaileen mahaigainean automatikoki agertzeko. Horrela langileek ez dituzte karpetak eskuz bilatu behar.

![Komuna karpetarako lasterbidea sortu dugu Langile](img/sistemak/072-komuna-karpetarako-lasterbidea-sortu-langile-guztiek.png)
Komuna karpetarako lasterbidea sortu dugu. Langile guztiek erabiltzen dutenez, ez diogu iragazkirik jarri: denen mahaigainean agertuko da.

![Marketing lasterbideari elementu-mailako helburua jarri diogu](img/sistemak/073-marketing-lasterbideari-elementu-mailako-helburua-jarri.png)
Marketing lasterbideari elementu-mailako helburua jarri diogu: G_Marketing taldekoei bakarrik agertuko zaie. Horrela GPO bakarrarekin sail bakoitzak bere karpeta ikusten du, eta besteenak ez.

![GPO honek 4 lasterbide ditu Komuna](img/sistemak/074-gpo-honek-4-lasterbide-komuna-guztientzat.png)
GPO honek 4 lasterbide ditu: Komuna guztientzat, eta sail bakoitzaren karpeta bere talde globalarentzat bakarrik.

![Domeinuko pasahitz-politika gogortu dugu gutxienez 10](img/sistemak/075-domeinuko-pasahitz-politika-gogortu-gutxienez-10.png)
Domeinuko pasahitz-politika gogortu dugu: gutxienez 10 karaktere, konplexuak, 90 egunean behin aldatu behar dira, eta azken 10ak ezin dira errepikatu. Domeinuko kontu guztiei eragiten die; horregatik domeinuaren GPOan jarri dugu.

![Pasahitza 5 aldiz gaizki sartuz gero](img/sistemak/076-pasahitza-5-aldiz-gaizki-sartuz-gero.png)
Pasahitza 5 aldiz gaizki sartuz gero, kontua 15 minutuz blokeatzen da. Horrela pasahitzak asmatzeko erasoak (indar gordina) zailtzen ditugu.

![Kontrol-panela eta Ezarpenak debekatu ditugu langileek](img/sistemak/077-kontrol-panela-ezarpenak-debekatu-langileek-sistemaren.png)
Kontrol-panela eta Ezarpenak debekatu ditugu, langileek sistemaren konfigurazioa alda ez dezaten.

![GPO hau Zuzendaritza eta Marketing UOetara](img/sistemak/078-gpo-hau-zuzendaritza-marketing-uoetara-bakarrik.png)
GPO hau Zuzendaritza eta Marketing UOetara bakarrik lotu dugu. IT ez, informatikariek kontrol-panela behar dutelako ekipoak konfiguratzeko. Horregatik sortu genuen sail bakoitzeko UO bat.

![Mahaigaineko atzealdea StreamGuneren irudia izango da](img/sistemak/079-mahaigaineko-atzealdea-streamguneren-irudia-izango-langile.png)
Mahaigaineko atzealdea StreamGuneren irudia izango da langile guztientzat, enpresaren irudi bateratua izateko. Irudia NETLOGON karpetan gorde dugu, domeinuko ekipo guztiek irakur dezaketelako.

![GPO guztiak eta non dauden lotuta](img/sistemak/080-gpo-guztiak-non-dauden-lotuta-default.png)
GPO guztiak eta non dauden lotuta: Default Domain Policy domeinu osoan, Karpetak-Idazmahaian eta Fondo Pantalla Langileak UOan (langile guztientzat), eta Kontrol Panela Debekatu Zuzendaritza eta Marketing UOetan bakarrik.

![Leireren mahaigainean Komuna eta Marketing lasterbideak](img/sistemak/081-leireren-mahaigainean-komuna-marketing-lasterbideak-automatikoki.png)
Leireren mahaigainean Komuna eta Marketing lasterbideak automatikoki agertu dira, eta atzealdea StreamGunerena da. Ez ditu Zuzendaritza eta IT ikusten, ez baitago talde horietan.

![Leirek ezin du kontrol-panela ireki Marketing](img/sistemak/082-leirek-ezin-kontrol-panela-ireki-marketing.png)
Leirek ezin du kontrol-panela ireki: Marketing UOari lotutako GPOak debekatzen du.

![gpresult /r Leireri aplikatutako GPOak ikusten](img/sistemak/083-gpresult-r-leireri-aplikatutako-gpoak-ikusten.png)
gpresult /r: Leireri aplikatutako GPOak ikusten dira (Karpetak-Idazmahaian, Fondo Pantalla eta Kontrol Panela Debekatu). Horrela egiaztatzen dugu GPOak bezeroetara ondo iristen direla.

**Arazoak:** Lasterbideak agertu ziren, baina mahaigaineko atzealdea ez zen aldatu gpupdate /force egin ondoren. Atzealdea saioa hastean bakarrik aplikatzen da: saioa itxi eta berriz hasi ondoren ondo agertu da.

![Jon IT sailekoa da mahaigainean Komuna](img/sistemak/084-jon-it-sailekoa-mahaigainean-komuna-kontrol.png)
Jon IT sailekoa da: mahaigainean Komuna du, eta kontrol-panela ireki dezake, IT UOari ez zaiolako debekua aplikatzen.

![Joni aplikatutako GPOen zerrendan ez dago](img/sistemak/085-joni-aplikatutako-gpoen-zerrendan-ez-kontrol.png)
Joni aplikatutako GPOen zerrendan ez dago Kontrol Panela Debekatu, bere UOak ez duelako GPO hori lotuta.

**Arazoak:** Bezeroa2n gpupdate /force egitean errorea ematen zuen. Arrazoia ordua zen: bezeroaren erlojua egun bat atzeratuta zegoen, makina instantanea batetik berreskuratu genuelako. Domeinuak ez du onartzen 5 minututik gorako ordu-aldea. Ordua zuzendu ondoren, GPOak ondo aplikatu dira.

GPOak bi motatakoak dira: segurtasunekoak (pasahitz-politika, kontu-blokeoa eta kontrol-panelaren debekua) eta ingurunekoak (karpeten lasterbideak eta mahaigaineko atzealdea). Pasahitz-politika domeinuaren GPOan jarri dugu, domeinuko kontu guztiei eragiten dielako. Gainerakoak UOetara lotu ditugu: horregatik sortu genuen sail bakoitzeko UO bat. GPOak ordena honetan aplikatzen dira: lokala, gunea, domeinua eta UOa (LSDOU); azken aplikatzen dena da lehentasuna duena.

![Administrador de tareas zerbitzariaren baliabide nagusiak](img/sistemak/086-administrador-tareas-zerbitzariaren-baliabide-nagusiak-cpu.png)
Administrador de tareas: zerbitzariaren baliabide nagusiak (CPU, memoria, diskoa eta sarea) denbora errealean ikusteko tresna. Zerbitzaria lasai dagoenean balio hauek ditu, eta erreferentzia gisa hartzen ditugu.

![Monitor de rendimiento lau baliabide nagusien](img/sistemak/087-monitor-rendimiento-lau-baliabide-nagusien-kontagailuak.png)
Monitor de rendimiento: lau baliabide nagusien kontagailuak gehitu ditugu: prozesadorearen erabilera, memoria librea, B: diskoaren (RAID 5) leku librea eta sarearen trafikoa.

![Lau alerta konfiguratu ditugu CPUa %](img/sistemak/088-lau-alerta-konfiguratu-cpua-80tik-gora.png)
Lau alerta konfiguratu ditugu: CPUa % 80tik gora, memoria librea 500 MBtik behera, B: diskoaren leku librea % 15etik behera eta sarea 10 MB/s-tik gora. Muga horiek gainditzen badira, zerbitzariak arazo bat izan dezake.

![Alerta bat saltatzen denean gertaera bat](img/sistemak/089-alerta-saltatzen-denean-gertaera-idazten-windowsen.png)
Alerta bat saltatzen denean, gertaera bat idazten da Windowsen gertaeren erregistroan. Horrela administratzaileak ikus dezake noiz eta zergatik saltatu den.

![Estres-proba cmd leiho batzuetan begizta amaigabe](img/sistemak/090-estres-proba-cmd-leiho-batzuetan-begizta.png)
Estres-proba: cmd leiho batzuetan begizta amaigabe bat exekutatu dugu prozesadorea % 100era eramateko. Grafikoan CPUaren erabilera nola igotzen den ikusten da.

![Alerta saltatu da gertaera-erregistroan ikusten da](img/sistemak/091-alerta-saltatu-gertaera-erregistroan-ikusten-prozesadorearen.png)
Alerta saltatu da: gertaera-erregistroan ikusten da prozesadorearen kontagailuak 80ko muga gainditu duela estres-probaren unean.

**Monitorizazio-prozedura:** Zerbitzaria Monitor de rendimiento tresnarekin monitorizatzen dugu, eta Alertak-StreamGune alerta-multzoa beti martxan dago. Alerta bat saltatzen denean, gertaera bat idazten da erregistroan (Diagnosis-PLA, 2031 IDa). Orduan administratzaileak Administrador de tareas irekitzen du, baliabidea zein prozesuk erabiltzen duen ikusteko. CPU edo memoria arazoa bada, prozesua amaitzen du edo zerbitzua berrabiarazten du. Diskoa betetzen ari bada, fitxategi zaharrak garbitzen ditu edo leku gehiago gehitzen du. Sare-trafiko handia badago, zein ekipok sortzen duen begiratzen du.

| Zer                                                        | Noiz                                       | Mota                                      | Non                                               |
|------------------------------------------------------------|--------------------------------------------|-------------------------------------------|---------------------------------------------------|
| Zerbitzari Osoa (Sistema +Active Directory) eta B (Datuak) | Egunero, 21:00etan, automatikoki           | Lehenengoa osoa, hurrengoak inkrementalak | F diskoa (Babeskopiak-F, RAID-etik kanpo)         |
| B (Datuak)                                                 | Astero, Ostiraletan 12:00etan automatikoki | Osoa                                      | Bezeroa1eko babeskopiak karpeta (beste ekipo bat) |

![40 GB-ko disko berri bat gehitu](img/sistemak/092-40-gb-ko-disko-berri-gehitu.png)
40 GB-ko disko berri bat gehitu dugu babeskopientzat (Babeskopiak-F). RAIDetik kanpo dagoen disko bat da: RAIDeko disko batek huts egiten badu, kopiak ez dira galtzen.

![F bolumena sortu dugu disko berrian](img/sistemak/093-f-bolumena-sortu-disko-berrian-kopiak.png)
F: bolumena sortu dugu disko berrian. Kopiak bertan gordeko dira, datuetatik (B:, RAID 5) bereizita, disko fisiko batean.

![Windows Server Backup ezaugarria instalatu dugu](img/sistemak/094-windows-server-backup-ezaugarria-instalatu-zerbitzariaren.png)
Windows Server Backup ezaugarria instalatu dugu, zerbitzariaren babeskopiak egiteko eta programatzeko.

![Kopian zerbitzari osoa sistema eta Active](img/sistemak/095-kopian-zerbitzari-osoa-sistema-active-directory.png)
Kopian zerbitzari osoa (sistema eta Active Directory) eta B: datuen bolumena sartu ditugu. Horrela fitxategi bat edo zerbitzari osoa berreskura daiteke.

![Kopia egunero 2100etan egingo da automatikoki](img/sistemak/096-kopia-egunero-21-00etan-egingo-automatikoki.png)
Kopia egunero 21:00etan egingo da automatikoki, F: diskoan.

![Lehenengo kopia ondo egin da eta](img/sistemak/097-lehenengo-kopia-ondo-egin-hurrengoa-automatikoki.png)
Lehenengo kopia ondo egin da, eta hurrengoa automatikoki programatuta dago.

![Bezeroa1 ekipoan Babeskopiak karpeta partekatu dugu](img/sistemak/098-bezeroa1-ekipoan-babeskopiak-karpeta-partekatu-domeinuko.png)
Bezeroa1 ekipoan Babeskopiak karpeta partekatu dugu, domeinuko administratzaileek bakarrik idatz dezaten. Kopia beste ekipo batean egoteak zerbitzaria hondatzen bada ere datuak babesten ditu.

![Programatutako ataza astero ostiraletan 1200etan wbadmin](img/sistemak/099-programatutako-ataza-astero-ostiraletan-12-00etan.png)
Programatutako ataza: astero, ostiraletan 12:00etan, wbadmin komandoak B: bolumenaren kopia egiten du Bezeroa1eko karpeta partekatuan.

![Ataza eskuz exekutatu dugu probatzeko eta](img/sistemak/100-ataza-eskuz-exekutatu-probatzeko-emaitza-operacion.png)
Ataza eskuz exekutatu dugu probatzeko, eta emaitza «La operación se completó correctamente» da: kopia ondo egin da.

![Asteroko kopia ondo egin da Bezeroa1](img/sistemak/101-asteroko-kopia-ondo-egin-bezeroa1-ekipoan.png)
Asteroko kopia ondo egin da: Bezeroa1 ekipoan WindowsImageBackup karpeta agertu da zerbitzariaren datuekin.

![Proba berreskuratze-probatxt fitxategia ezabatu dugu eta](img/sistemak/102-proba-berreskuratze-proba-txt-fitxategia-ezabatu.png)
Proba: berreskuratze-proba.txt fitxategia ezabatu dugu eta zakarrontzia hustu dugu. Fitxategia galduta dago.

![Fitxategia babeskopiatik berreskuratu dugu Windows Server](img/sistemak/103-fitxategia-babeskopiatik-berreskuratu-windows-server-backup.png)
Fitxategia babeskopiatik berreskuratu dugu, Windows Server Backup-en Recuperar aukerarekin.

![Fitxategia bere tokian dago berriro eta](img/sistemak/104-fitxategia-bere-tokian-berriro-edukia-osorik.png)
Fitxategia bere tokian dago berriro eta edukia osorik dago. Berreskuratze-probak ondo funtzionatu du.

![Babeskopia mota Rendimiento más rápido aukeratu](img/sistemak/105-babeskopia-mota-rendimiento-mas-rapido-aukeratu.png)
Babeskopia mota: Rendimiento más rápido aukeratu dugu, hau da, kopia inkrementalak. Lehenengo kopia osoa da, eta hurrengoetan aldatutakoa bakarrik gordetzen da, azkarrago eta leku gutxiagorekin.

*Hondamendi-prozedura:*

- **Fitxategi bat ezabatzen bada:** Windows Server Backup -\> Recuperar -\>Archivos y carpetas -\>azken kopia aukeratu eta fitxategia bere tokira berreskuratu.

- **RAIDeko disko bat hondatzen bada:** RAID 5ek datuak mantentzen ditu. Diskoa aldatu eta Administración de discos-en Reparar volumen egin (2. pausoan probatu dugu).

- **Zerbitzari osoa hondatzen bada:** Windows Server ISOarekin abiarazi -\> Reparar el equipo -\> Recuperación de imagen del sistema -\> F: diskoko azken kopia aukeratu. Sistema eta Active Directory berreskuratzen dira.

- **F: diskoa ere galtzen bada:** Bezeroa1eko asteroko kopiatik datuak berreskuratu.

**Arazoak:** Asteroko atazak 0xFFFFFFFD errorea eman zuen lehen aldian. net view \\Bezeroa1 komandoarekin ikusi genuen Bezeroa1ek ez zuela karpeta partekaturik. Partekatu ondoren, ataza ondo exekutatu da.

![WSUS rola instalatu dugu domeinuko ekipoen](img/sistemak/106-wsus-rola-instalatu-domeinuko-ekipoen-eguneratzeak.png)
WSUS rola instalatu dugu, domeinuko ekipoen eguneratzeak zerbitzaritik kudeatzeko.

![Eguneratzeak ez ditugu zerbitzarian gordetzen lekua](img/sistemak/107-eguneratzeak-ez-zerbitzarian-gordetzen-lekua-aurrezteko.png)
Eguneratzeak ez ditugu zerbitzarian gordetzen, lekua aurrezteko. Bezeroek Microsoft Update-tik deskargatzen dituzte, baina WSUSek onartutakoak bakarrik instalatzen dituzte.

![Windows 11 eguneratzeak bakarrik sinkronizatzen ditugu](img/sistemak/108-windows-11-eguneratzeak-bakarrik-sinkronizatzen-gure.png)
Windows 11 eguneratzeak bakarrik sinkronizatzen ditugu, gure bezeroek sistema eragile hori dutelako. Horrela sinkronizazioa azkarragoa da.

![Eguneratze kritikoak eta segurtasunekoak bakarrik kudeatzen](img/sistemak/109-eguneratze-kritikoak-segurtasunekoak-bakarrik-kudeatzen-garrantzitsuenak.png)
Eguneratze kritikoak eta segurtasunekoak bakarrik kudeatzen ditugu, garrantzitsuenak direlako.

![Sinkronizazioa automatikoa da egunero 0300etan zerbitzariak](img/sistemak/110-sinkronizazioa-automatikoa-egunero-03-00etan-zerbitzariak.png)
Sinkronizazioa automatikoa da: egunero 03:00etan zerbitzariak Microsoftekin sinkronizatzen ditu eguneratze berriak.

![Lehenengo sinkronizazioa ondo amaitu da](img/sistemak/111-lehenengo-sinkronizazioa-ondo-amaitu.png)
Lehenengo sinkronizazioa ondo amaitu da.

![Bi talde sortu ditugu Proba lehenik](img/sistemak/112-bi-talde-sortu-proba-lehenik-probatzen.png)
Bi talde sortu ditugu: Proba (lehenik hemen probatzen ditugu eguneratzeak, Bezeroa1ekin) eta Bezeroak (gainerako ekipoak). Horrela eguneratze batek arazoak ematen baditu, ekipo bakarrari eragiten dio.

![Bezeroei esaten diegu eguneratzeak gure WSUS](img/sistemak/113-bezeroei-esaten-diegu-eguneratzeak-gure-wsus.png)
Bezeroei esaten diegu eguneratzeak gure WSUS zerbitzaritik (8530 ataka) hartu behar dituztela, eta ez zuzenean Microsoftetik.

![Eguneratzeak automatikoki deskargatzen dira baina erabiltzaileari](img/sistemak/114-eguneratzeak-automatikoki-deskargatzen-baina-erabiltzaileari-abisatzen.png)
Eguneratzeak automatikoki deskargatzen dira, baina erabiltzaileari abisatzen zaio instalatu aurretik, lanean ari den bitartean ekipoa ez berrabiarazteko.

![gpresult /r komandoarekin egiaztatu dugu Bezeroa1ek](img/sistemak/115-gpresult-r-komandoarekin-egiaztatu-bezeroa1ek-wsus.png)
gpresult /r komandoarekin egiaztatu dugu Bezeroa1ek WSUS-Bezeroak GPOa jaso duela.

![Bezeroa1eko Windows Updaten ikusten da ezarpen](img/sistemak/116-bezeroa1eko-windows-updaten-ikusten-ezarpen-batzuk.png)
Bezeroa1eko Windows Updaten ikusten da ezarpen batzuk «erakundearen direktibak» kudeatzen dituela: WSUS-Bezeroak GPOa aplikatuta dago.

![Bezeroak WSUS kontsolan agertzen dira Bezeroa1](img/sistemak/117-bezeroak-wsus-kontsolan-agertzen-bezeroa1-proba.png)
Bezeroak WSUS kontsolan agertzen dira. Bezeroa1 Proba taldean sartu dugu eta Bezeroa2 Bezeroak taldean. Bezeroa1ek egoera-txostena bidali dio zerbitzariari: ez du eguneratze-akatsik.

![2026-12ko Windows 11 x64 eguneratze metatua](img/sistemak/118-2026-12ko-windows-11-x64-eguneratze.png)
2026-12ko Windows 11 (x64) eguneratze metatua onartu dugu Proba taldearentzat (KB5143579, «Aprobada para instalación»). Ondo badabil, gero Bezeroak taldearentzat onartuko genuke.

![WSUS kontsolan ikusten da Bezeroa1ek eguneratze](img/sistemak/119-wsus-kontsolan-ikusten-bezeroa1ek-eguneratze-hau.png)
WSUS kontsolan ikusten da Bezeroa1ek eguneratze hau instalatuta duela (Equipos instalados: 1, eta ez dago eguneratzea behar duen ekiporik). Bezeroak zerbitzariari bidaltzen dio bere egoera.