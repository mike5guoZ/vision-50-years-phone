#!/data/data/com.termux/files/usr/bin/bash
# Vision 50 Years Phone - Daily Health Check & Cleanup Script

LOG_FILE="$HOME/v50y_log.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "========================================" >> "$LOG_FILE"
echo "[$TIMESTAMP] Running daily health check..." >> "$LOG_FILE"

# 1. Check storage usage
STORAGE=$(df -h /data 2>/dev/null | tail -1 | awk '{print $5}')
echo "[$TIMESTAMP] Current Storage Usage: $STORAGE" >> "$LOG_FILE"

# 2. Clear Termux internal temporary cache and junk files
rm -rf ~/.cache/* 2>/dev/null
rm -rf /data/data/com.termux/files/usr/tmp/* 2>/dev/null

# 3. Log completion record
echo "[$TIMESTAMP] Memory & temp storage optimization complete." >> "$LOG_FILE"
