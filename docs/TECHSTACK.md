# Technology Stack - Areca RAID Manager for Ubuntu

## Core Technologies

| Component | Technology | Purpose |
|-----------|------------|---------|
| Shell Scripts | Bash | Installation, service management, build |
| Service Manager | systemd | Daemon lifecycle management |
| Desktop Integration | XDG Desktop Entry | Application menu launcher |
| Web Interface | archttp64 (Areca) | Browser-based RAID management |
| CLI | cli64 (Areca) | Command-line RAID management |
| Kernel Driver | arcmsr | Hardware communication |

## Binary Dependencies

| Binary | Version | Release Date | Source |
|--------|---------|-------------|--------|
| archttp64 | 2.5.1 | 2018-05-29 | [Areca Downloads](https://www.areca.us/support/downloads.html) |
| cli64 | 1.15.8 | 2018-05-29 | [Areca Downloads](https://www.areca.us/support/downloads.html) |

## System Dependencies

| Package | Purpose | Install |
|---------|---------|---------|
| systemd | Service management | Pre-installed on Ubuntu |
| pciutils | Controller detection (lspci) | `sudo apt install pciutils` |
| xdg-utils | Browser launching | Pre-installed on Ubuntu Desktop |

## Platform Requirements

| Requirement | Specification |
|-------------|---------------|
| OS | Ubuntu 20.04, 22.04, 24.04 LTS |
| Architecture | x86_64 |
| Kernel Driver | arcmsr (Areca SAS/SATA) |
| Privileges | Root/sudo |

## Network Ports

| Port | Service | Purpose |
|------|---------|---------|
| 81 | archttp64 | Web setup/configuration page |
| 82 | archttp64 | Direct controller access |

## Supported Controllers

- ARC-1880 series
- ARC-1882 series (ARC-1882IX-12, ARC-1882IX-16, ARC-1882IX-24)
- ARC-1883 series
- ARC-1886 series
- Other compatible Areca SAS/SATA RAID controllers

## Installation Paths

```
/usr/local/bin/
├── archttp64       # HTTP daemon
└── cli64           # CLI tool

/etc/systemd/system/
└── archttp64.service

/usr/share/applications/
└── areca-raid-manager.desktop

/usr/share/icons/hicolor/128x128/apps/
└── areca-raid.png
```

## Development Tools

| Tool | Purpose |
|------|---------|
| ShellCheck | Bash script linting |
| Git | Version control |
| GitHub Actions | CI/CD (ci.yml, release.yml) |

---

**Related:** [ARCHITECTURE.md](ARCHITECTURE.md) | [DEVELOPMENT.md](DEVELOPMENT.md)
