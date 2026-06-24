#!/bin/bash

SOURCE_DIR="$HOME/linux-automation-project/mydata"
BACKUP_DIR="$HOME/linux-automation-project/backups"
REMOTE_DIR="$HOME/linux-automation-project/backup_server"

DATE=$(date +%Y-%m-%d_%H-%M-%S)

tar -czf $BACKUP_DIR/backup_$DATE.tar.gz $SOURCE_DIR

rsync -av $BACKUP_DIR/backup_$DATE.tar.gz $REMOTE_DIR

echo "Backup created and copied successfully."

