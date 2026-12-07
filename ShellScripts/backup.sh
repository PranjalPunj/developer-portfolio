#!/bin/bash

# Automated Backup Script
# Author: PRANJAL PUNJ
# Roll No: 2601010005
# Date: 07/12/26

# 1. Check that an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
BACKUP_NAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

# Ensure backup directory exists so failures can also be logged
mkdir -p "$BACKUP_DIR"

# 2. Check that the provided folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Source folder '$SOURCE_FOLDER' does not exist."
    echo "[$LOG_TIMESTAMP] FAILURE - Source folder '$SOURCE_FOLDER' not found." >> "$LOG_FILE"
    exit 1
fi

# 3. Create the compressed backup archive
tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")" 2>/dev/null

if [ $? -eq 0 ]; then
    # 4. Get size and print success message
    BACKUP_SIZE=$(du -h "$BACKUP_PATH" | cut -f1)
    echo "Backup created successfully: $BACKUP_NAME (Size: $BACKUP_SIZE)"
    
    # 5. Append log line
    echo "[$LOG_TIMESTAMP] SUCCESS - Created $BACKUP_NAME ($BACKUP_SIZE) from $SOURCE_FOLDER" >> "$LOG_FILE"
else
    echo "Error: Backup failed for '$SOURCE_FOLDER'."
    echo "[$LOG_TIMESTAMP] FAILURE - tar command failed for $SOURCE_FOLDER" >> "$LOG_FILE"
    exit 1
fi
