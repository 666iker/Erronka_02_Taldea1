# 2026-12-18 13:12:11 by RouterOS 7.18.2
# software id = WSLX-MM8F
#
# model = RB5009UG+S+
# serial number = HK60AP9RGR1
/interface bridge
add name=bridge-clientes
/ip pool
add name=dhcp_pool0 ranges=192.168.53.131-192.168.53.157
/ip dhcp-server
add address-pool=dhcp_pool0 interface=bridge-clientes name=dhcp1
/interface bridge port
add bridge=bridge-clientes interface=ether2
add bridge=bridge-clientes interface=ether5
add bridge=bridge-clientes interface=ether3
add bridge=bridge-clientes interface=ether4
add bridge=bridge-clientes interface=ether6
add bridge=bridge-clientes interface=ether7
add bridge=bridge-clientes interface=ether8
/ip address
add address=192.168.53.162/28 interface=ether1 network=192.168.53.160
add address=192.168.53.158/27 interface=bridge-clientes network=\
    192.168.53.128
/ip dhcp-server network
add address=192.168.53.128/27 dns-server=192.168.53.158 gateway=\
    192.168.53.158
/ip dns
set allow-remote-requests=yes servers=192.168.53.174
/ip route
add disabled=no dst-address=0.0.0.0/0 gateway=192.168.53.174 routing-table=\
    main suppress-hw-offload=no
add disabled=no dst-address=192.168.53.0/25 gateway=192.168.53.130 \
    routing-table=main suppress-hw-offload=no
/system clock
set time-zone-name=Europe/Madrid
/system identity
set name=R2
/system note
set show-at-login=no
