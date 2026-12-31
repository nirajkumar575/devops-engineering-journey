
#!/bin/bash

set -Eeuo pipefail

# Default log file
LOG_FILE="${1:-/var/log/syslog}"

echo "===================================="
echo "        LINUX LOG MONITORING"
echo "===================================="

echo "Log File: $LOG_FILE"
echo "Date: $(date)"

# Check log file
if [[ ! -f "$LOG_FILE" ]]; then
    echo "ERROR: Log file not found!"
    exit 1
fi

if [[ ! -r "$LOG_FILE" ]]; then
    echo "ERROR: Cannot read log file. Check permissions."
    exit 1
fi

echo ""
echo "----- ERROR / FAILED / CRITICAL LOGS -----"

grep -inE "error|failed|critical|fatal" "$LOG_FILE" | tail -n 20 || true

echo ""
echo "----- WARNING LOGS -----"

grep -in "warning" "$LOG_FILE" | tail -n 20 || true

echo ""
echo "----- LOG SUMMARY -----"

echo "Total ERROR matches:"
grep -icE "error|failed|critical|fatal" "$LOG_FILE" || true

echo "Total WARNING matches:"
grep -ic "warning" "$LOG_FILE" || true

echo ""
echo "Log monitoring completed successfully."
