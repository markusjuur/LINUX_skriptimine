#!/bin/bash

ajutine=$(mktemp)

while [ "$(wc -l < "$ajutine")" -lt 5 ]; do
    arv=$((RANDOM % 50 + 1))

    if ! grep -qx "$arv" "$ajutine"; then
        echo "$arv" >> "$ajutine"
    fi
done

echo "1. Kuva numbrid terminalis"
echo "2. Salvesta numbrid faili"
read -p "Tee valik: " valik

if [ "$valik" = "1" ]; then
    date "+%d.%m.%Y %H:%M:%S"
    cat "$ajutine"

elif [ "$valik" = "2" ]; then
    date "+%d.%m.%Y %H:%M:%S" >> tulemused.txt
    cat "$ajutine" >> tulemused.txt
    echo "" >> tulemused.txt
    echo "Numbrid salvestatud faili tulemused.txt"

else
    echo "Vale valik!"
fi

rm "$ajutine"
