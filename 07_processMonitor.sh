#!/bin/bash
read -p "Enter process name: " proc

if [ -z "$proc" ]; then
    echo "Error: Process name required"
    exit 1
fi

while pgrep -x "$proc" > /dev/null; do
    sleep 2
done

echo "Process $proc has stopped!"
