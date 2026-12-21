#!/usr/bin/env bash

set -euo pipefail

shopt -s nullglob nocaseglob

files=( *.mp4 )

if (( ${#files[@]} == 0 )); then
    echo "No .mp4 files found in the current directory."
    exit 0
fi

for file in "${files[@]}"; do
    filename="${file##*/}"

    if [[ "$filename" =~ ^([0-9]{4})([0-9]{2})([0-9]{2})_([0-9]{2})([0-9]{2})([0-9]{2})\.mp4$ ]]; then
        year="${BASH_REMATCH[1]}"
        month="${BASH_REMATCH[2]}"
        day="${BASH_REMATCH[3]}"
        hour="${BASH_REMATCH[4]}"
        minute="${BASH_REMATCH[5]}"
        second="${BASH_REMATCH[6]}"

        timestamp="${year}${month}${day}${hour}${minute}.${second}"

        echo "$file -> ${year}-${month}-${day} ${hour}:${minute}:${second}"

        sudo touch -m -t "$timestamp" "$file"
    else
        echo "Skipping (filename doesn't match YYYYMMDD_HHMMSS.mp4): $file"
    fi
done

echo
echo "Done."
