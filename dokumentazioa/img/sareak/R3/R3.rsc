# 2026-12-18 13:55:09 by RouterOS 7.18.2
# software id = U8T9-Z154
#
# model = RB5009UG+S+
# serial number = HK60AYVKX27
/interface bridge
add name=bridge-AP
add name=bridge-extra
/ip pool
add name=dhcp_pool0 ranges=192.168.53.163-192.168.53.173
add name=dhcp_pool1 ranges=192.168.53.193-192.168.53.253
/ip dhcp-server
add address-pool=dhcp_pool0 interface=bridge-AP name=dhcp
add address-pool=dhcp_pool1 interface=bridge-extra name=dhcp-extra
/interface bridge port
add bridge=bridge-AP interface=ether2
add bridge=bridge-AP interface=ether3
add bridge=bridge-AP interface=ether4
add bridge=bridge-AP interface=ether5
add bridge=bridge-AP interface=ether6
add bridge=bridge-AP interface=ether7
add bridge=bridge-extra interface=ether8
/ip address
add address=192.168.70.71/24 interface=ether1 network=192.168.70.0
add address=192.168.53.174/28 interface=bridge-AP network=192.168.53.160
add address=192.168.53.254/26 interface=bridge-extra network=192.168.53.192
/ip dhcp-server lease
add address=192.168.53.163 client-id=1:80:2a:a8:50:f3:2c mac-address=\
    80:2A:A8:50:F3:2C server=dhcp
/ip dhcp-server network
add address=192.168.53.160/28 dns-server=192.168.53.174 gateway=\
    192.168.53.174
add address=192.168.53.192/26 dns-server=192.168.53.254 gateway=\
    192.168.53.254
/ip dns
set allow-remote-requests=yes servers=8.8.8.8,1.1.1.1
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/ip route
add disabled=no distance=1 dst-address=0.0.0.0/0 gateway=192.168.70.254 \
    routing-table=main scope=30 suppress-hw-offload=no target-scope=10
add disabled=no dst-address=192.168.53.128/27 gateway=192.168.53.162 \
    routing-table=main suppress-hw-offload=no
add disabled=no dst-address=192.168.53.0/25 gateway=192.168.53.162 \
    routing-table=main suppress-hw-offload=no
/system clock
set time-zone-name=Europe/Madrid
/system identity
set name=R3
/system note
set show-at-login=no
