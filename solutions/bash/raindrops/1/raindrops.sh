main(){
	result=''
	check="false"
	
	if [ $(expr $1 % 3) -eq 0 ]; then
	result=$result"Pling"
	check="true"
	fi

	if [ $(expr $1 % 5) -eq 0 ]; then
	result=$result"Plang"
	check="true"
	fi

	if [ $(expr $1 % 7) -eq 0 ]; then
	result=$result"Plong"
	check="true"
	fi			

	if [ $check = "true" ]; then
	echo $result
	else
	echo $1
	fi
}

main "$@"