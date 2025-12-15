#!/bin/bash


read -p "Enter directory name: " dir
read -p "Enable debug mode? (y/n): " debug

DEBUG=false
[ "$debug" = "y" ] && DEBUG=true

if [ -d "$dir" ]; then
    echo "Directory '$dir' already exists"
    $DEBUG && echo "Skipping creation"
else
    mkdir "$dir" 2>/dev/null
    if [ $? -ne 0 ]; then
        echo "Error: Cannot create directory '$dir'"
        exit 1
    fi
fi

cd "$dir" || exit

for i in {1..10}; do
    filename="File$i.txt"
    echo "$filename" > "$filename"
    $DEBUG && echo "Created $filename"
done
