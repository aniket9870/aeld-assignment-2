#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
   echo "Arguments missing"
   exit 1
else
    filesdir=$1
    searchstr=$2
fi


if [ -d "$filesdir" ]
then
    echo "$filesdir exist"
else
    echo "$filesdir does not exist"
    exit 1
fi

numfiles=$(find "$filesdir" -type f | wc -l)

numlines=$(grep -rFh -- "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $numfiles and the number of matching lines are $numlines"
