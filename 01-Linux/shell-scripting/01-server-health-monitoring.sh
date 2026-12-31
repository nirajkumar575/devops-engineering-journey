
#!/bin/bash

set -u

echo "=================================="
echo "       SERVER HEALTH REPORT"
echo "=================================="

echo ""
echo "Hostname: $(hostname)"
echo "Current User: $(whoami)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"

echo ""
echo "----- MEMORY USAGE -----"
free -h

echo ""
echo "----- DISK USAGE -----"
df -h /

echo ""
echo "----- CPU LOAD -----"
uptime

echo ""
echo "----- TOP 5 MEMORY PROCESSES -----"
ps aux --sort=-%mem | head -n 6

echo ""
echo "Server health check completed."
