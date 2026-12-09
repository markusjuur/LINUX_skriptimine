#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Sisesta kolm kordajat: A B C"
    exit 1
fi

A=$1
B=$2
C=$3

if [ "$(echo "$A == 0" | bc -l)" -eq 1 ]; then
    echo "A ei tohi olla 0!"
    exit 1
fi

D=$(echo "($B)^2 - 4 * ($A) * ($C)" | bc -l)

if [ "$(echo "$D < 0" | bc -l)" -eq 1 ]; then
    echo "Reaalarvulised lahendid puuduvad."

elif [ "$(echo "$D == 0" | bc -l)" -eq 1 ]; then
    x=$(echo "-($B) / (2 * ($A))" | bc -l)
    printf "x = %.5f\n" "$x"

else
    x1=$(echo "(-($B) + sqrt($D)) / (2 * ($A))" | bc -l)
    x2=$(echo "(-($B) - sqrt($D)) / (2 * ($A))" | bc -l)

    printf "x1 = %.5f\n" "$x1"
    printf "x2 = %.5f\n" "$x2"
fi
