#!/bin/bash


read -p"Enter File Path:" filepath

file_path_check()
{       
        if [ -e "$1" ];then
                if [ -f "$1" ];then                                                            
                        return 0                                                               
                else                                                                           
                        echo "File doesnt exist"                                               
                fi
        else 
                echo "File path doesnt exist"
        return 1
        fi

}

if file_path_check "$filepath"
then
	if [ -r "$filepath" ];then
		echo "File has read permission"
	else
		echo "File doesnt have read permission"
	fi
	if [ -w "$filepath" ];then
		echo "File has write permission"
	else
		echo "File doesn't have  write permission"
	fi
	if [ -x "$filepath" ];then
		echo "File have executable permission"
	else 
		echo "File doesn't have executable permission"
	fi
	echo "$(ls -l "$filepath")"
fi

