#Generates a snapshot report of CPU, memory, disk, and top processes — saves it as a timestamped file. Perfect for combining multiple Linux commands into one useful tool.

#!/bin/bash
REPORT="/tmp/sysreport_$(date +%Y%m%d_%H%M%S).txt"

{
  echo "===== SYSTEM REPORT: $(date) ====="
  echo ""
  echo "--- Hostname & Uptime ---"
  hostname && uptime

  echo ""
  echo "--- CPU Usage (top 5 processes) ---"
  ps aux --sort=-%cpu | head -6

  echo ""
  echo "--- Memory Usage ---"
  free -h

  echo ""
  echo "--- Disk Usage ---"
  df -h | grep -vE 'tmpfs|udev'

  echo ""
  echo "--- Last 5 Logins ---"
  last -n 5
} > "$REPORT"

echo "Report saved to: $REPORT"
cat "$REPORT"
