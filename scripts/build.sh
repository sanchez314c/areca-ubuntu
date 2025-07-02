#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

main() {
  echo "=== Building Areca RAID Manager Package ==="
  echo ""

  VERSION="1.0.0"

  if [ -f "$PROJECT_ROOT/README.md" ]; then
    VERSION_LINE=$(grep -E "Version.*v[0-9]+" "$PROJECT_ROOT/README.md" | head -1)
    if [[ $VERSION_LINE =~ v([0-9]+\.[0-9]+\.[0-9]+) ]]; then
      VERSION="${BASH_REMATCH[1]}"
    fi
  fi

  echo "Creating release archive for version $VERSION"
  echo ""

  ARCHIVE_NAME="areca-ubuntu-${VERSION}.tar.gz"

  echo "Cleaning previous build artifacts..."
  rm -f "$PROJECT_ROOT/${ARCHIVE_NAME}"

  echo "Creating archive..."
  tar -czf "$PROJECT_ROOT/${ARCHIVE_NAME}" \
    -C "$PROJECT_ROOT" \
    --exclude='.git' \
    --exclude='archive' \
    --exclude='.serena' \
    --exclude='__pycache__' \
    --exclude='*.log' \
    --exclude='*.tmp' \
    --exclude='*.bak' \
    src/ \
    scripts/setup/ \
    config/ \
    assets/ \
    docs/ \
    README.md \
    LICENSE \
    CHANGELOG.md \
    .gitignore

  if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Build successful!"
    echo "Archive: $PROJECT_ROOT/${ARCHIVE_NAME}"
    echo "Size: $(du -h "$PROJECT_ROOT/${ARCHIVE_NAME}" | cut -f1)"
    echo ""
    echo "Archive contents:"
    tar -tzf "$PROJECT_ROOT/${ARCHIVE_NAME}" | head -20
  else
    echo ""
    echo "✗ Build failed!"
    exit 1
  fi
}

main "$@"
