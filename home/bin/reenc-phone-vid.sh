#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <output-directory>"
    exit 1
fi

outdir=$1

mkdir -p "$outdir"

shopt -s nullglob nocaseglob

files=( *.mp4 )

if (( ${#files[@]} == 0 )); then
    echo "No .mp4 files found in the current directory."
    exit 0
fi

for input in "${files[@]}"; do
    output="$outdir/$input"

    echo
    echo "=== Re-encoding: $input ==="

    if [[ -e "$output" ]]; then
        echo "Skipping: output already exists: $output"
        continue
    fi

    ffmpeg -hide_banner -i "$input" \
        -map 0 \
        -map_metadata 0 \
        -map_chapters 0 \
        -c:v libx264 \
        -crf 25 \
        -preset slow \
        -c:a aac \
        -b:a 128k \
        "$output"

    echo "Created: $output"
done

echo
echo "Done."
