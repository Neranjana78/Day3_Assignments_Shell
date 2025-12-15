#!/bin/bash


read -p "Enter log file name: " logfile

if [ ! -f "$logfile" ]; then
    echo "File '$logfile' not found"
    exit 1
fi

echo "Lines containing 'ERROR':"
grep "ERROR" "$logfile" | awk '{print $1, $2, $3, $4}' 
# Adjust $1,$2,$3,$4 according to your log format
