#!/bin/bash
TEMP=72

if [ "$TEMP" -ge 80 ]; then
    echo "Temp $TEMP°C: CRITICAL"
elif [ "$TEMP" -ge 60 ]; then
    echo "Temp $TEMP°C: WARNING"
else
    echo "Temp $TEMP°C: NORMAL"
fi
