_Alex Sierra_

---

## 1. Eskema

```
          Klaseko sarea 192.168.70.0/24  (GW 192.168.70.254)
                           │
                    ether1 │ 192.168.70.71
               ┌───────────┴───────────┐
 Extra sarea ◄─│      R3 (NAT, DNS)    │───► AP wifi
 (ether8)      └───────────┬───────────┘
                           │ bridge-AP · 192.168.53.174
                           │
                    ether1 │ 192.168.53.162
               ┌───────────┴───────────┐
               │          R2           │───► Bezeroen PCak
               └───────────┬───────────┘
                           │ bridge-clientes · 192.168.53.158
                           │
                    ether1 │ 192.168.53.130
               ┌───────────┴───────────┐
               │          R1           │───► IT-ko PCak
               └───────────────────────┘
                             bridge-IT · 192.168.53.126
```

## 2. IPak (VLSM)

| Sarea                 | Maskara | Sarea          | IP erabilgarriak | Gateway   |
| --------------------- | ------- | -------------- | ---------------- | --------- |
| IT                    | /25     | 192.168.53.0   | .1 – .126        | .126 (R1) |
| Bezeroak              | /27     | 192.168.53.128 | .129 – .158      | .158 (R2) |
| Inprimagailuak (wifi) | /28     | 192.168.53.160 | .161 – .174      | .174 (R3) |
| Extra                 | /26     | 192.168.53.192 | .193 – .254      | .254 (R3) |

R3-ren WANa **192.168.70.71** da, klaseko orrian egokitu zaidan IPa.

## 3. Kableatua

| Routerra | ether1 (WAN)  | Bridge          | Portuak                           |
| -------- | ------------- | --------------- | --------------------------------- |
| R3       | Klaseko sarea | bridge-AP       | ether2 – ether7 (ether2 → R2, AP) |
| R3       | —             | bridge-extra    | ether8                            |
| R2       | R3            | bridge-clientes | ether2 – ether8 (ether2 → R1)     |
| R1       | R2            | bridge-IT       | ether2 – ether5                   |

## 4. Nola egin dudan

Lehenik, hiru routerrak reseteatu nituen konfigurazio lehenetsirik gabe (**System → Reset Configuration → No Default Configuration**). Gero denak **Winbox**-etik konfiguratu nituen: hasieran MAC bidez sartuta, eta IPa zutenean IP bidez.

### R3

1. **Bridge:** `bridge-AP` (ether2–7) eta `bridge-extra` (ether8).
2. **IP → Addresses:** `192.168.70.71/24` ether1-en, `.174/28` bridge-AP-n eta `.254/26` bridge-extra-n.
3. **IP → Routes:**
   - `0.0.0.0/0` → `192.168.70.254`
   - `.128/27` eta `.0/25` → `.162` (itzulerako bideak)
4. **IP → Firewall → NAT:** `srcnat`, out-interface ether1, `masquerade`.
5. **IP → DNS:** `8.8.8.8` eta `1.1.1.1`, _Allow Remote Requests_ aktibatuta.
6. **IP → DHCP Server:** bridge-AP-n (`.163–.173`) eta bridge-extra-n (`.193–.253`).

![IP Addresses R3](img/sareak/R3/argazkiak/IP%20Addreses%20R3.png)
![IP Routes R3](img/sareak/R3/argazkiak/IP%20Routes%20R3.png)
![NAT R3](img/sareak/R3/argazkiak/NAT%20R3.png)
![Ping R3](img/sareak/R3/argazkiak/Ping%20R3.png)
![Komandoak R3](img/sareak/R3/argazkiak/comandos%20R3.png)

### R2

1. **Bridge:** `bridge-clientes` (ether2–8).
2. **IP → Addresses:** `.162/28` ether1-en eta `.158/27` bridge-clientes-en.
3. **IP → Routes:**
   - `0.0.0.0/0` → `.174`
   - `.0/25` → `.130`
4. **IP → DNS:** `.174`, _Allow Remote Requests_ aktibatuta.
5. **IP → DHCP Server:** bridge-clientes-en (`.131–.157`).

![IP Addresses R2](img/sareak/R2/Argazkiak/IP%20Addresses%20R2.png)
![IP Routes R2](img/sareak/R2/Argazkiak/IP%20Routes%20R2.png)
![DHCP R2](img/sareak/R2/Argazkiak/DHCP%20R2.png)
![Ping R2](img/sareak/R2/Argazkiak/Ping%20R2.png)
![Komandoak R2](img/sareak/R2/Argazkiak/comandos%20R2.png)

### R1

1. **Bridge:** `bridge-IT` (ether2–5).
2. **IP → Addresses:** `.130/27` ether1-en eta `.126/25` bridge-IT-n.
3. **IP → Routes:** `0.0.0.0/0` → `.158`.
4. **IP → DNS:** `.158`, _Allow Remote Requests_ aktibatuta.
5. **IP → DHCP Server:** bridge-IT-n (`.1–.125`).

![IP Addresses R1](img/sareak/R1/IP%20Adrresses%20R1.png)
![IP Routes R1](img/sareak/R1/Argazkiak/IP%20Routes%20R1.png)
![DHCP R1](img/sareak/R1/Argazkiak/DHCP%20R1.png)
![DNS R1](img/sareak/R1/Argazkiak/DNS%20R1.png)
![Ping 8.8.8.8 R1](img/sareak/R1/Argazkiak/Ping%208.8.8.8%20R1.png)
![Ping R3-ra R1-etik](<img/sareak/R1/Argazkiak/Ping(R3) R1.png>)
![Komandoak R1](img/sareak/R1/Argazkiak/comandos%20R1.png)

### AP (Mercusys AC1200)

R3-ra konektatu nuen, inprimagailuen sarean:

1. **Access Point** moduan jarri nuen, IPak R3-k emateko.
2. IP finkoa eman nion: `192.168.53.163/28`, gateway eta DNS `.174`.
3. Wifia WPA2-rekin konfiguratu nuen.
4. Mugikorrarekin probatu nuen: IPa hartzen du eta internet du.

### Extra sarea

R3-ren ether8-an dago, `bridge-extra`-n, `.254/26` IParekin eta bere DHCParekin. Ez zen beharrezkoa NAT edo bide berririk gehitzea.

## 5. Egiaztapenak

- **Ping** router bakoitzetik beste biei eta `8.8.8.8`-ri.
- **Wireshark**, `icmp` iragazkiarekin, inprimagailuen sareko portatiletik:
  - IT sarera ping → **TTL 126**, 2 routerretatik pasatzen delako.
  - Bezeroen sarera ping → **TTL 127**, router batetik pasatzen delako.

![Wireshark](img/sareak/wireshark/wireshark.png)

## 6. Backupak

Router bakoitzean:

```
/export file=R1
/system backup save name=R1
```

`.rsc` eta `.backup` fitxategiak `R1/`, `R2/` eta `R3/` karpetetan daude. Behin R3 nahi gabe ezabatu nuen, eta **Files → Restore** erabilita berreskuratu nuen.

## 7. Web zerbitzaria (Windows Server, Isard-en)

1. **IIS** rola gehitu nuen Zerbitzari-kudeatzailetik.
2. HTMLa portatiletik pasatu nuen, Fitxategi-arakatzailean `\\IP_DEL_SERVIDOR\c$\inetpub\wwwroot` irekita.
3. IIS-en karpeta horretara apuntatzen duen gunea sortu nuen, 80 portuan.
4. Firewall-ean **Servicios World Wide Web (HTTP de entrada)** araua aktibatu nuen.
5. R3-n, **IP → DNS → Static** atalean, `streamgune.eus` gehitu nuen, zerbitzariaren IPra apuntatzen.
6. Nabigatzailean `http://streamgune.eus` irekita probatu nuen.
