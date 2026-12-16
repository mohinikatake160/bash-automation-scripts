#!/bin/bash
# Backs up a folder into a timestamped .tar.gz file
# Usage: ./backup.sh [source_folder] [backup_folder]

set -euo pipefail

SOURCE_DIR="${1:-$HOME/nginx-static-website}"
BACKUP_DIR="${2:-$HOME/backups}"
KEEP_DAYS=7
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: source folder $SOURCE_DIR does not exist"
  exit 1
fi

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
echo "Backup created: $BACKUP_FILE"

# Delete backups older than KEEP_DAYS days
find "$BACKUP_DIR" -name "backup_*.tar.gz" -mtime +"$KEEP_DAYS" -delete
echo "Old backups (older than $KEEP_DAYS days) removed."