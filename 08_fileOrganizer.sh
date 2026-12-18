#!/bin/bash
read -p "Enter directory path: " dir

if [ ! -d "$dir" ]; then
    echo "Error: Directory not found"
    exit 1
fi

for file in "$dir"/*; do
    [ -f "$file" ] || continue
    base=$(basename "$file")
    if [[ "$base" == *.* ]]; then
        ext="${base##*.}"
        mkdir -p "$dir/$ext"
        mv "$file" "$dir/$ext/"
    fi
done
