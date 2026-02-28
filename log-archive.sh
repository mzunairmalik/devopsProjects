#!/bin/bash

# ----------------------------
# Simple Log Archiving Tool
# ----------------------------

# Check if argument is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

LOG_DIR="$1"

# Check if directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory $LOG_DIR does not exist."
    exit 1
fi

# Create archive directory
ARCHIVE_DIR="$LOG_DIR/archive"
mkdir -p "$ARCHIVE_DIR"

# Timestamp for filename
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_FILE="$ARCHIVE_DIR/logs_archive_$TIMESTAMP.tar.gz"

# Compress logs
tar -czf "$ARCHIVE_FILE" -C "$LOG_DIR" .

# Log archive creation
echo "$(date +"%Y-%m-%d %H:%M:%S") - Archive created: $ARCHIVE_FILE" >> "$ARCHIVE_DIR/archive_log.txt"

# Output success message
echo "Logs archived successfully to $ARCHIVE_FILE"