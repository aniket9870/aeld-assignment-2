#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Arguments missing"
    exit 1
fi


writefile="$1"
writestr="$2"

#create directory
mkdir -p "$(dirname "$writefile")"

#write string to the file
echo "$writestr" > "$writefile"


#check if writing is successful
if [ $? -ne 0 ]; then
    echo "Error: Could not write to file"
    exit 1
fi
