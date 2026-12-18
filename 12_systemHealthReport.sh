#!/bin/bash
outfile="report_$(date +%F).txt"
if [ ! -w "." ]; then
    echo "Error: Permission denied"
    exit 1
fi
{
    echo "=== System Health Report ($(date)) ==="
    echo "Uptime: $(uptime -p)"
    echo "CPU Usage: $(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')%"
    echo "Memory Usage:"
    free -h
    echo "Disk Usage:"
    df -h /
} > "$outfile"
echo "Saved report to $outfile"
