#!/bin/bash


read -p "Enter directory name to create: " dir
mkdir -p "$dir"
cd "$dir" || exit

for i in {1..10}; do
    filename="File$i.txt"
    echo "$filename" > "$filename"
done

echo "10 files created inside '$dir'"
