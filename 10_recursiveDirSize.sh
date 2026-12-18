#!/bin/bash
read -p "Enter directory path: " dir

if [ ! -d "$dir" ]; then
    echo "Error: Directory does not exist"
    exit 1
fi

if [ ! -r "$dir" ]; then
    echo "Permission denied"
    exit 1
fi

du -sh "$dir" 2>/dev/null
