#!/bin/bash
set -eo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== Running Areca RAID Manager from source (Linux) ==="
echo ""

# Check for Areca binaries
if [ ! -f "bin/archttp64" ]; then
    echo "ERROR: archttp64 binary not found"
    echo "Expected: bin/archttp64"
    exit 1
fi

# Check if archttp64 service is already running
if command -v systemctl &>/dev/null; then
    if systemctl is-active --quiet archttp64 2>/dev/null; then
        echo "[OK] archttp64 service is running"
    else
        echo "[!!] archttp64 service is NOT running"
        echo ""
        echo "To start the service, run:"
        echo "  sudo systemctl start archttp64"
        echo ""
        echo "To install (first time):"
        echo "  sudo ./install.sh"
        exit 1
    fi
fi

echo ""
echo "=== Web Interface ==="
echo "Setup:      http://localhost:81"
echo "Controller: http://localhost:82"
echo ""
echo "=== CLI Commands ==="
echo "System info:  sudo cli64 sys info"
echo "Disk info:    sudo cli64 disk info"
echo "RAID status:  sudo cli64 rsf info"
echo "Hardware:     sudo cli64 hw info"
echo ""

# Open web interface
if command -v xdg-open &>/dev/null; then
    echo "Opening web interface..."
    xdg-open http://localhost:81
else
    echo "Open http://localhost:81 in your browser"
fi
