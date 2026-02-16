#! /bin/bash

if [[ $# -ne 2 ]]
then
    echo "Provided $# arguments, but minimum required is 2! Exiting"
    exit 1
fi

filesdir=$1
searchstr=$2

if [[ ! (-d ${filesdir}) ]]
then
    "Provided filesdir $filesdir does not represent a directory! Exiting"
    exit 1
fi

numlines=$(grep "$searchstr" -R "$filesdir" | wc -l)
numfiles=$(grep -l "$searchstr" -R "$filesdir" | wc -l)

echo "The number of files are $numfiles and the number of matching lines are $numlines"

