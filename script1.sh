#!/bin/bash
# Abdelrahman Haitham
# 2241148076
# lab10

if [ "$#" -ne 1 ]; then
    echo "Error: Provide one integer argument."
    exit 1
fi

case "$1" in
    ''|*[!0-9]*)
        echo "Error: Argument must be a non-negative integer."
        exit 1
        ;;
esac

n=$1
fact=1
i=1

while [ "$i" -le "$n" ]; do
    fact=$((fact * i))
    i=$((i + 1))
done

echo "$fact"
