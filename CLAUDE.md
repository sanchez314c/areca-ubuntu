# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Areca RAID controller management utilities installer for Ubuntu/Linux systems. Provides installation scripts, systemd integration, and desktop launchers for Areca's proprietary `archttp64` (HTTP management daemon) and `cli64` (command-line interface) binaries.

## Repository Structure

```
areca-ubuntu/
├── bin/                          # Proprietary Areca binaries
│   ├── archttp64                 # HTTP management daemon (ports 81/82)
│   └── cli64                     # Command-line interface
├── systemd/
│   └── archttp64.service         # Systemd unit file
├── desktop/
│   └── areca-raid-manager.desktop
├── scripts/
│   ├── build.sh                  # Release archive builder
│   ├── run-source-linux.sh       # Linux run script
│   ├── run-source-macos.sh       # macOS run script (unsupported notice)
│   ├── run-source-windows.bat    # Windows run script (unsupported notice)
│   ├── run-source.sh             # Universal dispatcher
│   ├── setup/                    # Setup utilities
│   ├── deploy/                   # Deployment scripts (placeholder)
│   └── utilities/                # Utility scripts (placeholder)
├── resources/icons/              # Application icons (svg, png, ico)
├── install.sh                    # Main installation script
├── uninstall.sh                  # Uninstallation script
├── archive/                      # Timestamped backups (gitignored)
├── legacy/                       # Legacy version folders (gitignored)
│   └── ARECAUbuntu_v0.0.1/       # Previous versioned structure
├── docs/                         # Documentation suite (15 files)
├── run-source-linux.sh           # Root-level run script
├── run-source-mac.sh             # Root-level macOS notice
├── run-source-windows.bat        # Root-level Windows notice
├── VERSION_MAP.md                # Version tracking
├── README.md                     # Project documentation
├── CHANGELOG.md                  # Change history
├── LICENSE                       # MIT License
└── CONTRIBUTING.md               # Contribution guidelines
```

## Commands

```bash
# Installation (requires root)
sudo ./install.sh

# Uninstallation (requires root)
sudo ./uninstall.sh

# Run from source (root level)
./run-source-linux.sh

# Build release archive
./scripts/build.sh
```

### Service Management
```bash
sudo systemctl status archttp64    # Check status
sudo systemctl restart archttp64   # Restart service
sudo systemctl stop archttp64      # Stop service
sudo journalctl -u archttp64 -f    # View logs
```

### CLI Usage (requires sudo)
```bash
sudo cli64 sys info       # System information
sudo cli64 disk info      # List physical disks
sudo cli64 vsf info       # List volume sets (RAID arrays)
sudo cli64 rsf info       # List RAID sets
sudo cli64 hw info        # Hardware monitor (temp, fans)
sudo cli64 event info     # Event log
```

## Installation Paths

| Component | Destination |
|-----------|-------------|
| Binaries | `/usr/local/bin/` |
| Service file | `/etc/systemd/system/archttp64.service` |
| Desktop entry | `/usr/share/applications/` |
| Icon | `/usr/share/icons/hicolor/128x128/apps/` |

## Platform Requirements

- Ubuntu 20.04, 22.04, or 24.04 LTS
- x86_64 architecture only
- Root/sudo privileges
- Dependencies: `systemctl`, `lspci` (pciutils package)

## Web Interface

- Setup page: `http://localhost:81`
- Direct access: `http://localhost:82`
- Default credentials: `admin` / `0000`

## Binary Sources

The binaries are official Areca releases (not built from source):
- **archttp64** v2.5.1 (2018-05-29)
- **cli64** v1.15.8 (2018-05-29)
- Download: https://www.areca.us/support/downloads.html

## Tech Stack

- **Language:** Bash/Shell
- **Service Manager:** systemd
- **Desktop:** XDG Desktop Entry
- **Binaries:** Areca proprietary (archttp64, cli64)
- **Platform:** Ubuntu Linux x86_64

## Troubleshooting

```bash
# Check if controller is detected
lspci | grep -i areca

# Check kernel driver loaded
lsmod | grep arcmsr

# Check if ports are listening
ss -tlnp | grep -E '(81|82)'

# Check controller communication
dmesg | grep -i areca
```
