#!/bin/bash

THRESHOLD=80

USAGE=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "Disk usage critical: ${USAGE}%"
else
    echo "Disk usage normal: ${USAGE}%"
fi
