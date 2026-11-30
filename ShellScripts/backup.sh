#!/bin/bash
# backup.sh — Folder Backup
# Author: Vedant Bhardwaj (B.Tech CSE (AI & ML), Section E, Batch 2026-30)
# CSE103 Capstone — Question 2B
# Usage: ./ShellScripts/backup.sh <folder>

# Check that an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

# Check that the provided folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist."
    exit 1
fi

# Backup destination and timestamped archive name
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

mkdir -p "$BACKUP_DIR"

# Create the compressed backup archive
tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

if [ $? -ne 0 ]; then
    echo "Error: Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') - FAILED - $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
    exit 1
fi

ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)

echo "Backup created successfully!"
echo "Backup file: $ARCHIVE_PATH"
echo "Backup size: $ARCHIVE_SIZE"

# Append one log line with the timestamp and result
echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCCESS - $SOURCE_FOLDER -> $ARCHIVE_NAME ($ARCHIVE_SIZE)" >> "$BACKUP_DIR/backup.log"
