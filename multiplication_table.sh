#!/bin/bash

echo -c "====Multiplication_Table======/n"
read -p"Enter number:" a

for (( i=1; i<=16; i++ ));do
	echo ""$a" * "$i" = $(($a*$i))"
done

