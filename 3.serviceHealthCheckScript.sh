#Checks if a list of services (nginx, mysql, etc.) are running and restarts them if they're down. Logs every action with timestamps.

#!/bin/bash
SERVICES=("nginx" "mysql" "sshd")
LOGFILE="/var/log/service_monitor.log"

check_and_restart() {
  local svc=$1
  if ! systemctl is-active --quiet "$svc"; then
    echo "[$(date)] $svc is DOWN. Restarting..." | tee -a "$LOGFILE"
    systemctl restart "$svc"
    if systemctl is-active --quiet "$svc"; then
      echo "[$(date)] $svc restarted successfully." | tee -a "$LOGFILE"
    else
      echo "[$(date)] FAILED to restart $svc!" | tee -a "$LOGFILE"
    fi
  else
    echo "[$(date)] $svc is running OK." | tee -a "$LOGFILE"
  fi
}

for svc in "${SERVICES[@]}"; do
  check_and_restart "$svc"
done
