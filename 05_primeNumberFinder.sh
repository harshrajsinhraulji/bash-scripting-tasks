#!/bin/bash
for(( n=2; n<=100; n++ )); do
	primeCheckFlag=1
	for(( i=2; i*i<=n; i++ )); do
		if(( n % i == 0 )); then
			primeCheckFlag=0
			break
		fi
	done
	if(( primeCheckFlag == 1 )); then
		echo " $n"
	fi
done
