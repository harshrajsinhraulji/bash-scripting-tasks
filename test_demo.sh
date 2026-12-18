#!/bin/bash
FILE="test_demo.sh"
COUNT=5

[ -f "$FILE" ] && echo "File check (-f): $FILE exists"
[ "$FILE" != "" ] && echo "String check (!=): non-empty"
[ "$COUNT" -gt 3 ] && echo "Numeric check (-gt): $COUNT > 3"
