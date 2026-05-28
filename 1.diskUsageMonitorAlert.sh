#Monitors disk usage on all mounted partitions and sends an alert (email or log) when usage crosses a threshold. A staple in real DevOps work.

#!/bin/bash
THRESHOLD=80
df -H | grep -vE '^Filesystem|tmpfs|cdrom' | awk '{print $5 " " $1}' | while read output; do
  usage=$(echo $output | awk '{print $1}' | sed 's/%//')
  partition=$(echo $output | awk '{print $2}')
  if [ "$usage" -ge "$THRESHOLD" ]; then
    echo "ALERT: $partition is at ${usage}% usage"
    # mail -s "Disk Alert" admin@example.com <<< "Disk $partition at $usage%"
  fi
done
