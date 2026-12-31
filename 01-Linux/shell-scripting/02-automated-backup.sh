
#!/bin/bash

set -Eeuo pipefail

# Source directory
SOURCE_DIR="${1:-$HOME/Devops}"

# Backup directory
BACKUP_DIR="$HOME/backups"

# Current date and time
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Backup filename
BACKUP_FILE="$BACKUP_DIR/backup-$DATE.tar.gz"

echo "================================"
echo "       AUTOMATED BACKUP"
echo "================================"

# Check source directory
if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "ERROR: Source directory not found!"
    echo "Path: $SOURCE_DIR"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo "Starting backup..."
echo "Source: $SOURCE_DIR"

# Create compressed backup
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

echo ""
echo "Backup completed successfully!"
echo "Backup location: $BACKUP_FILE"

echo ""
echo "Backup size:"
du -h "$BACKUP_FILE"
