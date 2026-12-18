#!/bin/bash
read -p "Enter a string: " str
reversed=$(echo "$str" | rev)
if [ "$str" = "$reversed" ]; then
	echo "Palindrome"
else
	echo "Not a palindrome"
fi
