#!/bin/bash
# Deletes .log files older than N days
# Usage: ./cleanup_logs.sh [log_folder] [days]

LOG_DIR="${1:-$HOME/test-logs}"
DAYS="${2:-7}"

if [ ! -d "$LOG_DIR" ]; then
  echo "Error: folder $LOG_DIR does not exist"
  exit 1
fi

echo "Deleting .log files older than $DAYS days in $LOG_DIR:"
find "$LOG_DIR" -name "*.log" -type f -mtime +"$DAYS" -print -delete
echo "Cleanup finished."