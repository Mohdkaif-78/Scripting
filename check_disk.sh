#!/bin/bash

USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ $USAGE -gt 80 ]; then
    echo "⚠️  WARNING: Disk usage is at ${USAGE}% - Almost full!"
else
    echo "✅ Disk usage is at ${USAGE}% - Normal"
fi

echo "Current disk usage: ${USAGE}%"
echo "Script completed on: $(date)"
