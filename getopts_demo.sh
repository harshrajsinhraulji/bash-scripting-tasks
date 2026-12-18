#!/bin/bash
VERBOSE=false
USER_NAME=""

while getopts "vu:" opt; do
    case "$opt" in
        v) VERBOSE=true ;;
        u) USER_NAME="$OPTARG" ;;
    esac
done

echo "Verbose: $VERBOSE | User: $USER_NAME"
