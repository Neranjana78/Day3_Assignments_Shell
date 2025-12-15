#!/bin/bash


read -p "Enter filename to check: " input


file=$(basename "$input")


if [ -f "$file" ]; then
    echo "File '$file' exists in current directory"
else
    echo "File '$file' not found in current directory"
fi

