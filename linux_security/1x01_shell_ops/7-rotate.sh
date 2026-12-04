#!/bin/bash
[[ -d $1 ]] || exit 1
mkdir -p "$1/backups" || exit 1
for file in "$1"/*.log; do
    [[ -f $file ]] || continue

    if [[ $(wc -c < "$file") -gt 1024 ]]; then
        gzip "$file" && mv -n "$file.gz" "$1/backups/"
    else
        echo "Skipping small file: ${file##*/}"
    fi
done
