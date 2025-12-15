#!/bin/bash


read -p "Enter input file name: " infile
read -p "Enter output file name: " outfile
read -p "Enter text to replace (old_text): " old
read -p "Enter new text (new_text): " new

if [ -f "$infile" ]; then
    sed "s/$old/$new/g" "$infile" > "$outfile"
    echo "All occurrences of '$old' replaced with '$new'. Saved to '$outfile'."
else
    echo "File '$infile' not found"
fi
