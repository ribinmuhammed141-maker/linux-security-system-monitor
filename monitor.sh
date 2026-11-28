#!/bin/bash

clear

echo "===================================="
echo " LINUX SECURITY & SYSTEM MONITOR"
echo "===================================="

echo ""

# Disk Monitoring
echo "----- DISK MONITORING -----"

DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is above 80%!"
        echo "Disk usage is ${DISK_USAGE}% on $(hostname)" | mail -s "ALERT: Disk usage above 80%" muhammedribineey@gmail.com
else
    echo "Disk Status: Normal"
fi

echo ""

# RAM Monitoring
echo "----- RAM MONITORING -----"

RAM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

echo "RAM Usage: ${RAM_USAGE}%"

if [ "$RAM_USAGE" -ge 80 ]; then
    echo "WARNING: RAM usage is above 80%!"
else
    echo "RAM Status: Normal"
fi

echo ""

# CPU Monitoring
echo "----- CPU MONITORING -----"

CPU_LOAD=$(awk '{print $1}' /proc/loadavg)

echo "CPU Load Average: $CPU_LOAD"

echo ""

# Uptime Monitoring
echo "----- SYSTEM UPTIME -----"

UPTIME=$(uptime -p)

echo "System Uptime: $UPTIME"

echo ""

# Security Monitoring
echo "----- SECURITY MONITORING -----"

FAILED_LOGINS=$(journalctl -q _COMM=sshd --no-pager 2>/dev/null | grep -ci "Failed password")

echo "Failed SSH Login Attempts: $FAILED_LOGINS"

if [ "$FAILED_LOGINS" -ge 5 ]; then
    echo "SECURITY ALERT: Multiple failed login attempts!"
else
    echo "Security Status: Normal"
fi

echo ""

echo "===================================="
echo "      MONITORING COMPLETED"
echo "===================================="

# Save monitoring report

LOG_FILE="$HOME/linux-security-monitor/logs/monitor.log"

{
    echo "Date: $(date)"
    echo "Disk Usage: ${DISK_USAGE}%"
    echo "RAM Usage: ${RAM_USAGE}%"
    echo "CPU Load: ${CPU_LOAD}"
    echo "System Uptime: ${UPTIME}"
    echo "Failed SSH Login Attempts: ${FAILED_LOGINS}"
    echo "------------------------------------"
} >> "$LOG_FILE"

echo ""
echo "Monitoring report saved successfully!"
