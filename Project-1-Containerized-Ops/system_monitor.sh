#!/bin/bash
# Enterprise System Health Monitoring Script
set -e

LOG_FILE="system_health.log"
echo "Starting System Health Check: $(date)" > $LOG_FILE
echo "------------------------------------" >> $LOG_FILE

echo "[1] Checking Disk Usage..." >> $LOG_FILE
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: Disk space is critically low at ${DISK_USAGE}%!" >> $LOG_FILE
else
    echo "SUCCESS: Disk space is healthy at ${DISK_USAGE}%." >> $LOG_FILE
fi

echo "[2] Checking Memory Usage..." >> $LOG_FILE
free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2 }' >> $LOG_FILE

echo "[3] Checking Active Docker Containers..." >> $LOG_FILE
docker ps --format "table {{.Names}}\t{{.Status}}" >> $LOG_FILE

echo "------------------------------------" >> $LOG_FILE
echo "Health Check Complete. Logs saved." >> $LOG_FILE

cat $LOG_FILE