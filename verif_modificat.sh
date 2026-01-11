#!/bin/bash


verifica_ip() {
    local host="$1"
    local ip_primit="$2"
    local dns_server="$3"

    ip_real=$(nslookup "$host" "$dns_server" 2>/dev/null | grep Address | tail -1 | awk '{print $2}')

    if [ "$ip_real" != "$ip_primit" ]; then
        echo "Bogus IP pentru $host in /etc/hosts! (primit: $ip_primit, real: $ip_real)"
    else
        echo "IP-urile coincid pentru $host!"
    fi
}

DNS_SERVER="8.8.8.8"

while read -r ip_curent nume; do
	if [ "${ip_curent:0:1}" == "#" ]; then
		break
	fi

    	verifica_ip "$nume" "$ip_curent" "$DNS_SERVER"

done < /etc/hosts

