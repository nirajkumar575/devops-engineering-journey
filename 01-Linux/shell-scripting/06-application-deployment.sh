
#!/bin/bash

set -Eeuo pipefail

# Application configuration
APP_DIR="${1:-$HOME/myapp}"
BRANCH="main"

echo "===================================="
echo "      APPLICATION DEPLOYMENT"
echo "===================================="

echo "Date: $(date)"
echo "Application Directory: $APP_DIR"
echo "Branch: $BRANCH"

# Check Git installation
if ! command -v git &>/dev/null; then
    echo "ERROR: Git is not installed."
    exit 1
fi

# Check application directory
if [[ ! -d "$APP_DIR/.git" ]]; then
    echo "ERROR: Git repository not found!"
    exit 1
fi

# Update application code
echo ""
echo "Step 1: Pulling latest application code..."

git -C "$APP_DIR" pull --ff-only origin "$BRANCH"

# Build application if .NET project exists
echo ""
echo "Step 2: Checking application build..."

if [[ -f "$APP_DIR"/*.csproj ]]; then
    if command -v dotnet &>/dev/null; then
        dotnet publish "$APP_DIR" -c Release -o "$APP_DIR/publish"
    else
        echo "WARNING: .NET SDK not installed. Build skipped."
    fi
else
    echo "No .NET project found. Build skipped."
fi

echo ""
echo "===================================="
echo "   CODE UPDATE PROCESS COMPLETED"
echo "===================================="
