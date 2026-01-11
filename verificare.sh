#!/bin/bash

echo "Rosca Ana-Nicoleta"

cat /etc/hosts | while read ip_curent nume; do
	if [ "${ip_curent:0:1}" == "#" ]; then
		break
	fi
	
	ip_real=$(nslookup $nume 8.8.8.8 | grep Address | tail -1 | awk '{print $2}')
	if [ "$ip_real" != "$ip_curent" ]; then
		echo "Bogus IP for $nume in /etc/hosts!"
	else
	     	echo "IP-urile coincid pentru $nume!"
	fi
done

