#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

main() {
	echo "=== Areca RAID Manager - Universal Run Script ==="

	if [ "$(uname)" = "Darwin" ]; then
		echo "Detected macOS"
		bash "$PROJECT_ROOT/scripts/run-source-macos.sh"
	elif [ "$(uname)" = "Linux" ]; then
		echo "Detected Linux"
		bash "$PROJECT_ROOT/scripts/run-source-linux.sh"
	else
		echo "ERROR: Unsupported platform: $(uname)"
		echo "Supported platforms: macOS, Linux"
		exit 1
	fi
}

main "$@"
