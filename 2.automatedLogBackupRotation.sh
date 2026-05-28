#Compresses and archives log files older than N days, then deletes logs beyond a retention window. Interviewers love this — it shows real ops thinking.

#!/bin/bash
LOG_DIR="/var/log/myapp"
BACKUP_DIR="/backup/logs"
RETENTION_DAYS=7

mkdir -p "$BACKUP_DIR"
find "$LOG_DIR" -name "*.log" -mtime +1 | while read logfile; do
  filename=$(basename "$logfile")
  tar -czf "$BACKUP_DIR/${filename}_$(date +%Y%m%d).tar.gz" "$logfile"
  echo "Backed up: $filename"
done

find "$BACKUP_DIR" -name "*.tar.gz" -mtime +$RETENTION_DAYS -delete
echo "Cleanup done: removed backups older than $RETENTION_DAYS days"
