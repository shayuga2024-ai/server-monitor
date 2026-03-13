#!/bin/bash

# Project: Server Monitor
# Purpose: Check if websites are alive or dead

# Variables
LOG_FILE=~/server-monitor/logs/results.log
DATE=$(date "+%Y-%m-%d %H:%M:%S")

# Websites to check
SERVERS="google.com amazon.com github.com"

echo "================================"
echo "Server Monitor Started: $DATE"
echo "================================"

# Check each server
for SERVER in $SERVERS; do
    if curl -s --max-time 5 http://$SERVER > /dev/null; then
        echo "✅ $SERVER is UP"
        echo "$DATE - $SERVER - UP" >> $LOG_FILE
    else
        echo "❌ $SERVER is DOWN"
        echo "$DATE - $SERVER - DOWN" >> $LOG_FILE
    fi
done

echo "================================"
echo "Check complete! Log saved."
echo "================================"


