#!/bin/bash
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
read -p "Choose operation (1-4): " choice
read -p "Enter first number: " a
read -p "Enter second number: " b

case $choice in
    1) echo $(( a + b )) ;;
    2) echo $(( a - b )) ;;
    3) echo $(( a * b )) ;;
    4)
        if (( b == 0 )); then
            echo "Error: Cannot divide by zero"
        else
            echo $(( a / b ))
        fi
        ;;
    *) echo "Invalid option" ;;
esac
