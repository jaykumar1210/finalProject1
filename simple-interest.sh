#!/bin/bash
   # This script calculates simple interest given principal,
   # annual rate of interest and time period in years.

   # Do not use this in production. Sample purpose only.

   # Author: Upkar Lidder (IBM)
   # Additional Authors:
   # <jaykumar1210>

   # Input:
   # p, principal amount
   # t, time period in years
   # r, annual rate of interest

   # Output:
   # simple interest = p*t*r/100

read -r -p "Enter the principal: " p || exit 1
read -r -p "Enter rate of interest per year: " r || exit 1
read -r -p "Enter time period in years: " t || exit 1
for value in "$p" "$r" "$t"; do
    if [[ ! "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
        echo "Please enter non-negative numeric values." >&2
        exit 1
    fi
done
printf 'The simple interest is: '
LC_ALL=C awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN{printf "%.2f\n", p*t*r/100}'
