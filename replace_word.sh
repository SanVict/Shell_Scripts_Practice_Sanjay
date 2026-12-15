#!/bin/bash

read -p"Enter file name with path:" filepath

file_path_validation()
{
	if [ -e "$1" ];then
		if [ -f "$1" ];then
			return 0
		else 
			echo "File not exist"
		fi
	else
		echo "File path not exist"
	return 1
	fi
}

if ! file_path_validation "$filepath";then
	exit 1
fi

read -p"New file name:" newfilepath

read -p"replace word:" oldword

read -p"replace with:" newword

sed "s/"$oldword"/"$newword"/g" "$filepath" > "$newfilepath"
