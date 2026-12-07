main(){
	if [ $# -eq 2 ]
	then
		if [ ${#1} -eq ${#2} ]
		then		
			n=0

			for (( i=0; i<${#1}; i++ ))
			do
				if [[ ${1:$i:1} != "${2:$i:1}" ]] || !( [[ ${1:$i:1} == "T" ]] || [[ ${1:$i:1} == "C" ]] || [[ ${1:$i:1} == "G" ]] || [[ ${1:$i:1} == "A" ]] )
				then
					n=`expr $n + 1`
				fi
			done

			echo $n
		else
			echo "strands must be of equal length"
			exit 1
		fi
	else
		echo "Usage: hamming.sh <string1> <string2>"
		exit 1
	fi
}

main "$@"