#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Utilizare: $0 <fisier_hosts>"
    exit 1
fi

file="$1"

if [[ ! -f "$file" ]]; then
    echo "Eroare: Fisierul $file nu exista!"
    exit 1
fi

echo "Verific IP-urile din $file..."
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' "$file" |
while read ip; do
    if echo "$ip" | grep -Eq '^(([0-9]{1,3}\.){3}[0-9]{1,3})$'; then
        echo "Valid: $ip"
    else
        echo "Invalid: $ip"
    fi
done
