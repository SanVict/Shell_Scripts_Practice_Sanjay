#!/bin/bash

directory_validate()
{
	if [ -e "$1" ];then
		if [ -d "$1" ];then
			return 0
		else
			echo "Directory doesn't exist"
		fi
	else 
		echo "File path doesn't exist"
	return 1
	fi
}

extension_validate()
{
	for file in "$1"/*."$2";do
		if [[ -f "$file" ]];then
			return 0
		fi
	done 
	echo "File extension in invalid / not present in the directory"
	return 1
	
}

read -p"Enter the input directory with path:" inputdpath
echo $(ls "$inputdpath")

if ! directory_validate "$inputdpath";then
	exit 1
fi

read -p"Enter the save  directory with path:" outputdpath

if [ "$inputdpath" == "$outputdpath" ];then
	echo "Input and Save directories are same"
	exit 1
fi

if ! directory_validate "$outputdpath";then
	mkdir "$outputdpath"
	echo "output directory is created"
fi

read -p"Enter the extenstion(eg:txt/jpg):" extension

if ! extension_validate "$inputdpath" "$extension";then
	exit 1
fi
cp  "$inputdpath"/*."$extension" "$outputdpath"
echo "Successfully copied"
