#!/bin/bash
read -p "Enter log file path: " logfile
if [ ! -f "$logfile" ]; then
    echo "Error: File not found"
    exit 1
fi
failed=$(grep -ci "Failed password" "$logfile")
echo "Failed login attempts: $failed"
echo "Top 5 IP addresses:"
grep -oE '[0-9]{1,3}(\.[0-9]{1,3}){3}' "$logfile" | sort | uniq -c | sort -nr | head -n 5
