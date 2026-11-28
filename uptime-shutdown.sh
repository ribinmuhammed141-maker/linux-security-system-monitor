#!/bin/bash
EMAIL="muhammedribineey@gmail.com"
LIMIT=${1:-21600}
WARN_BEFORE=600
FLAG=/tmp/shutdown_alert_sent
UPTIME_SEC=$(cut -d. -f1 /proc/uptime)

if [ "$UPTIME_SEC" -ge $((LIMIT - WARN_BEFORE)) ] && [ ! -f "$FLAG" ]; then
    echo "System $(hostname) has been up for $((UPTIME_SEC/60)) minutes. It will shut down automatically in 10 minutes." | mail -s "ALERT: System shutdown in 10 minutes" "$EMAIL"
    if [ -z "$DRY_RUN" ]; then
        touch "$FLAG"
        sudo shutdown -h +10 "Auto shutdown after 6 hours uptime"
    else
        echo "DRY RUN: mail sent, shutdown NOT scheduled"
    fi
fi
