#!/bin/bash
if [ "$EUID" -ne 0 ]; then
    echo "Error: Must be run as root"
    exit 1
fi
inactive_users=$(lastlog -b 30 | awk 'NR>1 && $1 != "root" && $0 !~ /Never logged in/ {print $1}')
if [ -z "$inactive_users" ]; then
    echo "No accounts to lock"
    exit 0
fi
for user in $inactive_users; do
    usermod -L "$user"
    echo "Locked account: $user"
done
