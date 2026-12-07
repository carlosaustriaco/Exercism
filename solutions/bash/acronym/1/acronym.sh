main(){
    result=""
    IsSeparator=0
    IsBegin=1

    for (( i=0; i<=${#1}; i++ ))
    do
        character=${1:$i:1} 

        if ( [[ $IsBegin == 1 ]] || [[ $IsSeparator == 1 ]] ) && ( [[ $character = [A-Za-z] ]] )
        then
            result="${result}${character^}"
            IsSeparator=0
        elif ! [[ $character = [A-Za-z^\'] ]] 
        then
            IsSeparator=1
        fi

        IsBegin=0
    done

    echo $result
}

main "$@"