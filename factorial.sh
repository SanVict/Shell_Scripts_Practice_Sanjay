#!/bin/bash

read -p"Enter value:" a

integer_validation()
{
        if [[ "$1" =~ ^-?[0-9]+$ ]];then
                return 0
        else
                return 1
	fi
}

factorial()
{
	if [ "$1" -le 1 ];then
		echo 1
		return
	else
		p=$(factorial "$(( "$1"-1 ))")
		echo $(( $1*p ))
	fi
}


if integer_validation "$a";then
	answer=$(factorial "$a")
	echo ""$a"! = "$answer""
fi


