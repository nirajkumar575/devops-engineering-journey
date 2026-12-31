
#!/bin/bash

set -Eeuo pipefail

# Disk usage alert threshold
THRESHOLD=80

echo "=================================="
echo "       DISK SPACE MONITOR"
echo "=================================="

echo "Date: $(date)"
echo ""

# Check all mounted filesystems
df -P -h | awk 'NR > 1 && $1 !~ /^(tmpfs|devtmpfs|overlay)$/ {
    print "Filesystem: " $1
    print "Mount Point: " $6
    print "Disk Usage: " $5
    print "--------------------------"
}'

echo ""
echo "----- DISK ALERT CHECK -----"

# Check root filesystem usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Root Disk Usage: ${DISK_USAGE}%"
echo "Alert Threshold: ${THRESHOLD}%"

if (( DISK_USAGE >= THRESHOLD )); then
    echo "WARNING: Disk usage is HIGH!"
else
    echo "STATUS: Disk usage is NORMAL."
fi

echo ""
echo "Disk monitoring completed."
