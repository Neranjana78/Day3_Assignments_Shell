#!/bin/bash


count_lines() {
    file=$1
    if [ -f "$file" ]; then
        lines=$(wc -l < "$file")
        echo "File '$file' has $lines lines"
    else
        echo "File '$file' not found"
    fi
}

while true; do
    read -p "Enter filename to count lines (or type 'exit' to quit): " fname
    if [ "$fname" = "exit" ]; then
        break
    fi
    count_lines "$fname"
done
