#!/bin/bash

awk -F: '$3 >= 1000 && $3 != 65534 { print $1 }' $1 | while read -r user; do
    for group in $(id -Gn "$user" 2>/dev/null | grep -E -w 'disk|docker|shadow'); do
        echo "$user:$group"
    done
done
