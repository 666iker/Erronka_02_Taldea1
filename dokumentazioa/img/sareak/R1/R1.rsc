# dec/18/2026 13:16:13 by RouterOS 6.48.6
# software id = X195-D4M2
#
# model = RB750UPr2
# serial number = HCY08FHEGVG
/interface bridge
add name=bridge-IT
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=dhcp_pool0 ranges=192.168.53.1-192.168.53.125
/ip dhcp-server
add address-pool=dhcp_pool0 disabled=no interface=bridge-IT name=dhcp1
/interface bridge port
add bridge=bridge-IT interface=ether2
add bridge=bridge-IT interface=ether3
add bridge=bridge-IT interface=ether4
add bridge=bridge-IT interface=ether5
/ip address
add address=192.168.53.130/27 interface=ether1 network=192.168.53.128
add address=192.168.53.126/25 interface=ether2 network=192.168.53.0
/ip dhcp-server network
add address=192.168.53.0/25 dns-server=192.168.53.126 gateway=192.168.53.126
/ip dns
set allow-remote-requests=yes servers=192.168.53.158
/ip route
add distance=1 gateway=192.168.53.158
/system clock
set time-zone-name=Europe/Madrid
/system identity
set name=R1
