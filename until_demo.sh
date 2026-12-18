#!/bin/bash
RETRY=1

until [ "$RETRY" -gt 3 ]; do
    echo "Until attempt: $RETRY"
    RETRY=$((RETRY + 1))
done
