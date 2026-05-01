#!/bin/bash

echo "===== CPU Cleanup Started ====="

# Threshold
THRESHOLD=70

# Get high CPU processes (exclude system critical)
ps -eo pid,comm,%cpu --sort=-%cpu | awk -v th=$THRESHOLD '$3 > th {print $1, $2, $3}' | while read pid name cpu
do
    echo "High CPU Process: $name (PID: $pid | CPU: $cpu%)"
    
    # Avoid killing critical processes
    if [[ "$name" != "systemd" && "$name" != "kthreadd" ]]
    then
        echo "Killing PID: $pid"
        kill -15 $pid   # graceful kill
    else
        echo "Skipping critical process: $name"
    fi
done

echo "===== Cleanup Completed ====="