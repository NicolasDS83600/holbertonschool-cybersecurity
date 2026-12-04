#!/bin/bash

users=$(awk -F: '$3 >= 1000 && $3 != 65534 { print $1 }' $1)

for user in $users; do
    for group in $(id -Gn "$user" 2>/dev/null); do
        { [ "$group" = "disk" ] || [ "$group" = "docker" ] || [ "$group" = "shadow" ]; } && echo "$user:$group"
    done
done
