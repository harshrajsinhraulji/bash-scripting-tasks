#!/bin/bash
target=$(( RANDOM % 50 + 1 ))

while true; do
    read -p "Guess a number (1-50): " guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Error: Please enter a number"
        continue
    fi
    if (( guess < target )); then
        echo "Too low"
    elif (( guess > target )); then
        echo "Too high"
    else
        echo "Correct!"
        break
    fi
done
