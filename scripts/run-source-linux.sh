#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

main() {
  echo "=== Areca RAID Manager - macOS/Linux Run Script ==="
  echo ""

  if [ ! -f "$PROJECT_ROOT/src/archttp64" ]; then
    echo "ERROR: Binary not found: $PROJECT_ROOT/src/archttp64"
    exit 1
  fi

  if [ ! -f "$PROJECT_ROOT/src/cli64" ]; then
    echo "ERROR: Binary not found: $PROJECT_ROOT/src/cli64"
    exit 1
  fi

  echo "Checking if archttp64 service is running..."
  if command -v systemctl &>/dev/null; then
    if systemctl is-active --quiet archttp64 2>/dev/null; then
      echo "✓ archttp64 service is running"
    else
      echo "✗ archttp64 service is not running"
      echo ""
      read -p "Start archttp64 service? (y/n): " -n 1 -r
      if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Starting archttp64 service..."
        sudo systemctl start archttp64
        echo "✓ Service started"
      fi
    fi
  else
    echo "WARNING: systemctl not found, skipping service check"
  fi

  echo ""
  echo "=== Web Interface Access ==="
  echo "Setup:     http://localhost:81"
  echo "Controller: http://localhost:82"
  echo ""

  echo "=== CLI Commands ==="
  echo "System info:    sudo cli64 sys info"
  echo "Disk info:      sudo cli64 disk info"
  echo "RAID status:    sudo cli64 rsf info"
  echo "Hardware info:   sudo cli64 hw info"
  echo "Event log:      sudo cli64 event info"
  echo ""

  echo "For more commands, see: docs/API.md"
  echo ""
  echo "Open web interface? (opens default browser)"
  read -rp "Press Enter to open http://localhost:81 in browser, or Ctrl+C to cancel"

  if command -v xdg-open &>/dev/null; then
    xdg-open http://localhost:81
  elif command -v open &>/dev/null; then
    echo "Opening in default browser..."
    open http://localhost:81
  else
    echo "Please open http://localhost:81 in your browser manually"
  fi
}

main "$@"
