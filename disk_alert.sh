#!/bin/bash

THRESHOLD=80

USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//')

if [ $USAGE -gt $THRESHOLD ]
then
    echo "WARNING: Disk usage is above 80%"
    echo "Current Usage: $USAGE%"
else
    echo "Disk usage is normal"
    echo "Current Usage: $USAGE%"
fi
