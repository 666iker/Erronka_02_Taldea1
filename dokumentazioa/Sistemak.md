---
layout: page
title: Sistemak
---
# Sistemak - Proiektuaren Dokumentazioa

## 1. Windows Server 2025 eta Oinarrizko Konfigurazioa

Zerbitzari nagusia (`WindowsServer2Erronka`) **Windows Server 2025 Standard Evaluation** sistemarekin instalatu da VirtualBoxen.

### 1.1. Sare Konfigurazioa (TCP/IPv4)

| Parametroa | Balioa |
| :--- | :--- |
| IPv4 | `192.168.53.129` |
| Maskara | `255.255.255.0` |
| Atebidea | `192.168.53.158` |
| DNS hobetsia | `192.168.53.129` |
| DNS alternatiboa | `127.0.0.1` |

![TCP/IPv4 konfigurazioa zerbitzarian](img/sistemak/VirtualBoxVM_r5xfSeBVH9.png)

### 1.2. Zerbitzariaren Propietateak eta RDP

`streamgune.local` domeinuan **Urruneko Mahaigaina (RDP)** gaitu da. Baimenik gabeko erabiltzailearekin (`proba.urrunekoa`) konexioa ukatzen dela egiaztatu da.

![Urruneko mahaigaina (RDP) gaituta zerbitzarian](img/sistemak/VirtualBoxVM_DzVHHb25a2.png)
![Zerbitzariaren propietateak eta RDP gaituta](img/sistemak/VirtualBoxVM_OSS1jCq1w9.png)
![Proba urrunekoa erabiltzailea IT OUn sortzen](img/sistemak/VirtualBoxVM_3cWr5GNzHR.png)
![Urruneko mahaigaineko konexio errorea](img/sistemak/VirtualBoxVM_iLlip9Y0Bb.png)

---

## 2. Active Directory (AD DS) eta DNS

Domeinua (`streamgune.local`) sortu ondoren, DNS ebazpena egiaztatu da zerbitzarian (`127.0.0.1`).

![DNS egiaztapena zerbitzarian](img/sistemak/VirtualBoxVM_VljpggIsnp.png)

### 2.1. Antolakuntza Unitateak (OU)

| OU Nagusia | Azpi-unitateak |
| :--- | :--- |
| `Langileak` | `IT`, `Marketing`, `Zuzendaritza` |
| `Taldeak` | `Globalak`, `Domeinu Lokalak` |
| `Ekipoak` | `Bezeroak` |

![STREAMGUNE Antolakuntza Unitatea sortzen](img/sistemak/VirtualBoxVM_RQZKaiz0rv.png)
![Active Directoryko Antolakuntza Unitateen egitura](img/sistemak/VirtualBoxVM_F0VVZjgUs2.png)

### 2.2. Erabiltzaileak, Ekipoak eta Taldeak (AGDLP)

| Unitatea | Elementuak |
| :--- | :--- |
| `IT` | `Jon Etxebarria JE.`, `Maite Lasa ML.` |
| `Marketing` | `Leire Agirre LA.`, `Unai Zabala UZ.` |
| `Zuzendaritza` | `Ane Zubia AZ.`, `Mikel Arana MA.` |
| `Bezeroak` | `BEZEROA1`, `BEZEROA2` |

![IT saileko erabiltzaileak](img/sistemak/VirtualBoxVM_ZCCLoppGOX.png)
![Marketing saileko erabiltzaileak](img/sistemak/VirtualBoxVM_wxGBeYxrXk.png)
![Zuzendaritza saileko erabiltzaileak](img/sistemak/VirtualBoxVM_p4ZrU0RzbS.png)
![Bezero ekipoak Bezeroak OUn](img/sistemak/VirtualBoxVM_mZlAZZEVZ2.png)
![Talde globalak Active Directoryn](img/sistemak/VirtualBoxVM_VO5Ah1kSeb.png)
![Leire Agirre G_Marketing taldean](img/sistemak/VirtualBoxVM_nAxMmZB4cU.png)
![Domeinu lokal taldeak Active Directoryn](img/sistemak/VirtualBoxVM_bxHRo5W32p.png)
![DL_Komuna_RW taldeko kideak](img/sistemak/VirtualBoxVM_3o5Dz6qLmS.png)

---

## 3. Bezeroak (`Bezeroa1` eta `Bezeroa2`)

Bi **Windows 11 Pro** bezero sortu dira (*Adaptador puente* sarearekin) eta `streamgune.local` domeinura batu dira.

### 3.1. Bezeroa 1

![ipconfig eta nslookup bezeroan](img/sistemak/VirtualBoxVM_MkSkxMvWce.png)
![Bezeroa1 streamgune.local domeinura batuta](img/sistemak/VirtualBoxVM_iRniHtKhQz.png)
![Saioa hasten STREAMGUNE domeinuan bezeroan](img/sistemak/VirtualBoxVM_SpdEV6uFA7.png)
![Domeinuaren egiaztapena bezeroan (whoami, nltest, systeminfo)](img/sistemak/VirtualBoxVM_mvQLXCbtWX.png)

### 3.2. Bezeroa 2

![Windows Bezeroa 2 makina birtuala sortzen](img/sistemak/VirtualBox_jClUtmkmNL.png)
![Windows Bezeroa 2 hardwarea (4096 MB RAM eta 3 CPU)](img/sistemak/VirtualBox_8qAVZ4dzMK.png)
![Windows Bezeroa 2 sare-txartela (Adaptador puente)](img/sistemak/VirtualBox_eBziQAzcK8.png)
![Windows 11 Pro instalatzen Bezeroa 2-n](img/sistemak/VirtualBoxVM_pwMnNVmv8K.png)
![Bezeroa 2-ren Windows 11 Pro edizioa](img/sistemak/VirtualBoxVM_pMJKpQBWg7.png)
![Bezeroa 2-ren DNS konfigurazioa](img/sistemak/VirtualBoxVM_tz94ZRX3EA.png)
![Ping eta nslookup frogak Bezeroa 2-n](img/sistemak/VirtualBoxVM_aFta96CnCi.png)
![Bezeroa 2 streamgune.local domeinura batuta](img/sistemak/VirtualBoxVM_PxtZbMnkXY.png)

---

## 4. Partekatutako Karpetak eta NTFS Baimenak

`B:\Partekatuak` karpetan herentzia desgaitu da eta lau azpikarpeta sortu dira:

| Karpeta | Taldea | Baimena |
| :--- | :--- | :--- |
| `IT` | `DL_IT_FC` | Kontrol osoa |
| `Komuna` | `DL_Komuna_RW` | Aldatu |
| `Marketing` | `DL_Marketing_RW` / `DL_Marketing_R` | Aldatu / Irakurri |
| `Zuzendaritza` | `DL_Zuzendaritza_RW` | Aldatu |

![Partekatuak karpetaren egitura](img/sistemak/VirtualBoxVM_oXS2kLD44L.png)
![Partekatuak karpetaren NTFS segurtasun aurreratua](img/sistemak/VirtualBoxVM_lworhd4nER.png)
![Partekatutako baliabideak zerbitzarian](img/sistemak/VirtualBoxVM_mLJ1FpHyEO.png)
![Marketing karpetaren partekatze baimenak](img/sistemak/VirtualBoxVM_AXzRtsorSN.png)
![Marketing karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_r7sf4vamL6.png)
![Komuna karpetaren partekatze baimenak](img/sistemak/VirtualBoxVM_UsCh2RWC3Q.png)
![Komuna karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_x86yQZcPTe.png)
![IT karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_DSC7GqAZrS.png)
![Zuzendaritza karpetaren NTFS baimenak](img/sistemak/VirtualBoxVM_Sgkjj2LXue.png)

### 4.1. Sarbide Frogak

![Marketing karpetan sarbide proba](img/sistemak/VirtualBoxVM_agrvqsZ4sg.png)
![Proba.txt fitxategiaren edukia Marketing karpetan](img/sistemak/VirtualBoxVM_Vn1twRXDS0.png)
![Komuna karpetan Jon Proba fitxategia sortuta](img/sistemak/VirtualBoxVM_NC310Cfjvt.png)
![Idazketa baimena ukatuta Marketing karpetan](img/sistemak/VirtualBoxVM_uhOaMqvvZn.png)
![Sarbide ukatua Zuzendaritza karpetan](img/sistemak/VirtualBoxVM_FQbRE0RlW3.png)
![Sarbide ukatua IT karpetan](img/sistemak/VirtualBoxVM_dRFdDbCTYE.png)
![Erabiltzailearen taldeen egiaztapena (whoami /groups)](img/sistemak/VirtualBoxVM_q5QKY8JrbN.png)

---

## 5. Talde Gidalerroak (GPO)

`streamgune.local` domeinuan ondorengo GPOak sortu eta lotu dira:
* **Kontua blokeatzea (`Default Domain Policy`):** 5 saiakera, 15 minutuko blokeoa.
* **Lasterbideak (`Karpetak-Idazmahaian`):** mahaigaineko sarbideak taldeka.
* **Kontrol Panela blokeatu (`Kontrol Panela Debekatu`):** `Marketing` eta `Zuzendaritza` sailetan bakarrik.
* **Horma-irudia (`Fondo Pantalla`):** `Langileak` OUn.

![GPO objektuak streamgune.local domeinuan](img/sistemak/VirtualBoxVM_3KuCNhLxbo.png)
![GPO guztiak lotuta Active Directoryn](img/sistemak/VirtualBoxVM_v0UoqKHfGs.png)
![Kontua blokeatzeko gidalerroa (Default Domain Policy)](img/sistemak/VirtualBoxVM_k3jipbBden.jpg)
![Komuna karpetarako lasterbidea GPOan](img/sistemak/VirtualBoxVM_EbdWVE4xCp.png)
![GPOaren hartzaileen editorea (G_Marketing taldea)](img/sistemak/VirtualBoxVM_wsg49Qwt9D.png)
![Idazmahaiko lasterbideen zerrenda GPOan](img/sistemak/VirtualBoxVM_LVXvjU0wJj.png)
![Kontrol Panela Debekatu GPO konfigurazioa](img/sistemak/VirtualBoxVM_ZtexqUu2xb.png)
![Kontrol Panela Debekatu GPOaren estekak](img/sistemak/VirtualBoxVM_qR9wM8wtRj.png)

### 5.1. Egiaztapena Bezeroetan (`gpresult`)

![Kontrol panela blokeatuta Marketing erabiltzailearentzat](img/sistemak/VirtualBoxVM_3v2aE0yC90.png)
![Aplikatutako GPOak Leire Agirre erabiltzailean](img/sistemak/VirtualBoxVM_xF6gx9NOL0.png)
![Kontrol panela erabilgarri IT erabiltzailearentzat](img/sistemak/VirtualBoxVM_sfiZgY4iGf.png)
![Aplikatutako GPOak eta taldeak jon.etxeberria erabiltzailean](img/sistemak/VirtualBoxVM_cSofm2uQQh.png)

---

## 6. Diagnostikoa

`Bezeroa1` ekipoan `gpupdate /force` (*LDAP Bind*) eta `w32tm` erroreen diagnostikoa.

![Bezeroa1 sare konfigurazioa (ipconfig /all eta hostname)](img/sistemak/VirtualBoxVM_jrfZ2RbTBg.png)
![Ping, nslookup eta w32tm errorea jon.etxeberria erabiltzailean](img/sistemak/VirtualBoxVM_VIhuT2IPwA.png)
![Orduaren sinkronizazio saiakera administratzaile moduan](img/sistemak/VirtualBoxVM_yUR22qeS6e.png)
![gpupdate /force errorea (LDAP Bind) Bezeroa1-en](img/sistemak/VirtualBoxVM_9ojwRIVUrC.png)

---

## 7. Monitorizazioa eta Alertak

**PerfMon** bidez PUZaren (`%80`tik gora), memoriaren, sarearen eta `B:` diskoaren jarraipena konfiguratu da. `%99,69`ra iristean **2031 gertaera** erregistratu da Gertaeren Ikusgailuan.

![Errendimendu monitoreko kontagailuak gehitzen](img/sistemak/VirtualBoxVM_OgHieAjGa7.png)
![Datu-biltzaile multzoaren alerta konfiguratzen (CPU > 80)](img/sistemak/VirtualBoxVM_Plh9BvCvU9.png)
![Alerta StreamGune ekintzaren propietateak](img/sistemak/VirtualBoxVM_DuEFUekT4r.png)
![Zereginen kudeatzailea (Prozesuak eta baliabideen kontsumoa)](img/sistemak/VirtualBoxVM_Bdtb8EBCv9.png)
![Errendimendu monitorearen grafika (CPU %99 baino gehiago)](img/sistemak/VirtualBoxVM_aBk5iG65N6.png)
![Gertaeren ikusgailua: 2031 gertaera (Diagnosis-PLA alerta)](img/sistemak/VirtualBoxVM_u7h94b33vM.png)