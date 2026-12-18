#!/bin/bash
COUNT=1

while [ "$COUNT" -le 3 ]; do
    echo "While iteration: $COUNT"
    COUNT=$((COUNT + 1))
done
