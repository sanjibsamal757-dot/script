#!/bin/bash

echo "Starting Disk Cleanup..."

# Clear temp files
echo "Cleaning /tmp..."
rm -rf /tmp/*

# Clear user cache
echo "Cleaning user cache..."
rm -rf ~/.cache/*

# Clear old logs (older than 7 days)
echo "Cleaning old logs..."
find /var/log -type f -name "*.log" -mtime +7 -exec rm -f {} \;

# Clear trash
echo "Cleaning trash..."
rm -rf ~/.local/share/Trash/*

echo "Disk Cleanup Completed!"