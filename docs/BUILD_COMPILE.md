# Build & Compile Guide - Areca RAID Manager for Ubuntu

## Overview

This project does not require compilation — the Areca binaries are pre-compiled proprietary software. The "build" process creates release archives for distribution.

## Building a Release Archive

```bash
./scripts/build.sh
```

This creates a `.tar.gz` archive containing:
- Installation/uninstallation scripts
- Areca binaries (archttp64, cli64)
- systemd service file
- Desktop entry file
- Documentation

## Directory Structure for Build

```
areca-ubuntu/
├── bin/                  # Areca binaries (pre-compiled)
│   ├── archttp64         # HTTP management daemon
│   └── cli64             # CLI tool
├── scripts/
│   ├── build.sh          # Archive builder
│   ├── setup/
│   │   ├── install.sh    # Enhanced installer
│   │   └── uninstall.sh  # Enhanced uninstaller
│   └── run-source-*.sh   # Run scripts
├── systemd/
│   └── archttp64.service # Service unit file
├── desktop/
│   └── areca-raid-manager.desktop
├── install.sh            # Main installer
└── uninstall.sh          # Main uninstaller
```

## CI/CD

GitHub Actions workflows are configured in `.github/workflows/`:

- **ci.yml** - Runs on push/PR: ShellCheck linting, script validation
- **release.yml** - Creates GitHub releases with archives

## Updating Areca Binaries

To update the proprietary binaries:

1. Download new versions from [Areca Downloads](https://www.areca.us/support/downloads.html)
2. Replace `bin/archttp64` and `bin/cli64`
3. Verify binaries are x86_64: `file bin/archttp64`
4. Set permissions: `chmod 755 bin/archttp64 bin/cli64`
5. Update version numbers in documentation

---

**Related:** [DEVELOPMENT.md](DEVELOPMENT.md) | [DEPLOYMENT.md](DEPLOYMENT.md)
