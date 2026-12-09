#!/bin/bash

for ((arv=1000; arv<=9999; arv++)); do
    kontrollitav=$arv

    while ((kontrollitav > 9)); do
        summa=0

        while ((kontrollitav > 0)); do
            ((summa += kontrollitav % 10))
            ((kontrollitav /= 10))
        done

        kontrollitav=$summa
    done

    if ((kontrollitav == 7)); then
        echo "$arv"
    fi
done
