#!/bin/bash


read -p "Enter Valid File Path:" filepath

if [[ -e "$filepath" ]];
then
	if [[ -f "$filepath" ]];then
		echo "File exist in the given path"
	else 
		echo "File not exist in the path"
	fi
else
	echo "File  path not exist"
fi

