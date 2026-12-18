#!/bin/bash
STATUS="OK"

if [ "$STATUS" = "OK" ]; then
    echo "Condition true: System healthy"
else
    echo "Condition false: Check logs"
fi
