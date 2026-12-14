#!/bin/bash

read -p "Enter Value a:" a
read -p "Enter Value b:" b

if [[ "$a" -eq "$b" ]];then
	echo "a and b are equal"
elif [[ "$a" -gt "$b" ]];then
	echo "a is greater"
else 
	echo "b is  greater"
fi
