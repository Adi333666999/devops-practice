#!/bin/bash

SOURCE_DIR="$HOME/taskflow"
BACKUP_DIR="$HOME/backup"
LOG_FILE="$HOME/logs/backup.log"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="taskflow_backup_$DATE.tar.gz"
RETENTION_DAY=3

mkdir -p "$BACKUP_DIR"
mkdir -p "$HOME/logs"

echo "[$DATE] Starting backup..." | tee -a "$LOG_FILE"

if [ ! -d "$SOURCE_DIR" ]; then
	echo "[$DATE] ERROR: Source $SOURCE_DIR not found" | tee -a "$LOG_FILE"
	exit 1
fi

tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR" 2>> "$LOG_FILE"

if [ $? -eq 0 ]; then
	echo "[$DATE] Backup created: $BACKUP_NAME" | tee -a "$LOG_FILE"
else
	echo "[$DATE] Backup failed" | tee -a "$LOG_FILE"
	exit 1
fi

echo "[$DATE] Current backup: " | tee -a "$LOG_FILE"
ls -lh "$BACKUP_DIR" | tee -a "$LOG_FILE"

echo "[$DATE] Backup process completed" | tee -a "$LOG_FILE" 
