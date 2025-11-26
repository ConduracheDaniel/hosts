#!/bin/bash

HOST_FILE="$HOME/etc/hosts"

verify_IP(){
	local host="$1"
	local ip="$2"
	local nslookup_ip

	nslookup_ip=$(nslookup "host")

	if ["$nslookup_ip" != "$ip"];then
		echo "Bougs IP for $host in $HOST_FILE"
		return 1
	fi
	return 0
}


read -p $HOME/etc/hosts

while IFS=' ' red -r ip host; do
	
	verify_IP "$host" "$ip"

done < "$HOME/etc/hosts"