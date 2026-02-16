#! /bin/bash

if [[ $# -ne 2 ]]
then
    echo "Provided $# arguments, but minimum required is 2! Exiting"
    exit 1
fi

writefile=$1
writestr=$2

if ! ( mkdir -p "$(dirname ${writefile})" && touch "$writefile")
then
    echo "Unable to create file $writefile"
    exit 1
fi

echo "$writestr" > "$writefile"
