#!/bin/bash



file_exist_check()
{
	if [[ -e "$1" ]];then
		if [[ -f "$1" ]];then
			return 0
		else 
			echo "File not exist in the given path"
			
		fi
	else
		echo "File path not exist"
		return 1
	fi
}

read -p "Enter File Path:" filepath

if file_exist_check "$filepath" ;then
        if [[ "$filepath" == *.txt ]];then
		echo "Total no of Words :$(wc -w < "$filepath")"
		echo "Total no of Line : $(wc -l < "$filepath")"
        else
                echo "file is not in .txt format"
        fi
fi


