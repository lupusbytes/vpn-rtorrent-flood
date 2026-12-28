#!/bin/sh
set -e

WG_IF="wg0"

if [ ! -f "/etc/wireguard/wg0.conf" ]; then
    echo "Wireguard config not mounted to /etc/wireguard/wg0.conf" >&2
    exit 1
fi

if [ ! -z "$DNS_SERVERS" ]; then
    echo "Setting DNS server(s) to $DNS_SERVERS"
    echo $DNS_SERVERS | tr ',' '\n' | while read server; do echo "nameserver $server"; done > /etc/resolv.conf
fi

# Only forward traffic that enters or leaves through the tunnel.
# This has to be in place before the tunnel starts, so nothing leaks if it is down.
echo "Blocking forwarding outside of $WG_IF"
iptables --policy FORWARD DROP
iptables --append FORWARD --out-interface $WG_IF -j ACCEPT
iptables --append FORWARD --in-interface $WG_IF -j ACCEPT

echo "Starting Wireguard interface $WG_IF"
wg-quick up $WG_IF

echo 'Enabling source NAT'
iptables --table nat --append POSTROUTING --out-interface $WG_IF -j MASQUERADE

if [ ! -z "$PORTFORWARD_PORT" ] && [ ! -z "$PORTFORWARD_IPADDRESS" ]; then
    echo "Setting up destination NAT from port $PORTFORWARD_PORT to $PORTFORWARD_IPADDRESS:$PORTFORWARD_PORT"
    iptables -A PREROUTING -t nat -i $WG_IF -p tcp --dport $PORTFORWARD_PORT -j DNAT --to $PORTFORWARD_IPADDRESS:$PORTFORWARD_PORT
fi

# Handle shutdown behavior
finish () {
    wg-quick down $WG_IF
    exit 0
}
trap finish TERM INT QUIT

sleep infinity &
wait $!