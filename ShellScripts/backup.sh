#!/bin/bash
# Author: SAHIL KUMAR
# Description: Creates a timestamped compressed backup of a folder

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

# 1. Check that an argument was given
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Check that the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

# 3. Make sure the backup folder exists, then build the filename
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

# 4. Create the archive, report the result, and log it
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)
    echo "Backup successful!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"
    echo "$(date '+%Y-%m-%d %H:%M:%S') SUCCESS: $FILENAME ($SIZE) from $SOURCE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAILED: backup of $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
