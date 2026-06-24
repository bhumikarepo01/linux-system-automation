#!/bin/bash

LOG_DIR="$HOME/linux-automation-project/logs"
ARCHIVE_DIR="$HOME/linux-automation-project/archive_logs"

find $LOG_DIR -name "*.log" -mtime +7 -exec mv {} $ARCHIVE_DIR \;

echo "Old log files archived successfully."
