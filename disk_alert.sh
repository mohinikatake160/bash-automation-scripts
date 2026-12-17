#!/bin/bash
# Warns when disk usage is above a threshold
# Usage: ./disk_alert.sh [threshold_percent]

THRESHOLD="${1:-80}"
LOG_FILE="$HOME/disk_alert.log"
USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Disk usage on /: ${USAGE}% (threshold: ${THRESHOLD}%)"

if [ "$USAGE" -ge "$THRESHOLD" ]; then
  MESSAGE="ALERT: Disk usage is ${USAGE}% on $(hostname) at $(date)"
  echo "$MESSAGE"
  echo "$MESSAGE" >> "$LOG_FILE"
  # Optional email (needs mail set up, see Step 6):
  # echo "$MESSAGE" | mail -s "Disk Alert" you@example.com
else
  echo "Disk usage is fine."
fi