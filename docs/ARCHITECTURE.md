# Architecture - Areca RAID Manager for Ubuntu

## Overview

This project provides installation scripts, systemd integration, and desktop launchers for Areca's proprietary RAID management binaries on Ubuntu Linux.

## System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Ubuntu Linux Host                         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────────────┐    ┌───────────────────────────┐  │
│  │     systemd           │    │    Desktop Environment    │  │
│  │  archttp64.service    │    │  areca-raid-manager       │  │
│  │                       │    │     .desktop              │  │
│  └──────────┬───────────┘    └───────────┬───────────────┘  │
│             │                            │                  │
│             ▼                            ▼                  │
│  ┌──────────────────────┐    ┌───────────────────────────┐  │
│  │     archttp64         │    │    xdg-open               │  │
│  │  HTTP Management      │    │  http://localhost:81      │  │
│  │    Daemon             │    │                           │  │
│  ├──────────┬───────────┤    └───────────────────────────┘  │
│  │ Port 81  │  Port 82  │                                   │
│  │ (Setup)  │ (Direct)  │                                   │
│  └──────────┴───────────┘                                   │
│             │                                               │
│             ▼                                               │
│  ┌──────────────────────┐    ┌───────────────────────────┐  │
│  │   arcmsr Kernel       │    │       cli64               │  │
│  │     Driver            │    │  Command-line Interface   │  │
│  └──────────┬───────────┘    └───────────┬───────────────┘  │
│             │                            │                  │
│             ▼                            ▼                  │
│  ┌──────────────────────────────────────────────────────┐   │
│  │              Areca RAID Controller                    │   │
│  │         (ARC-1880/1882/1883/1886 series)             │   │
│  └──────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

## Component Details

### Binaries (Proprietary - Areca Technology)

| Binary | Version | Purpose | Location |
|--------|---------|---------|----------|
| archttp64 | 2.5.1 | HTTP management daemon | `/usr/local/bin/archttp64` |
| cli64 | 1.15.8 | Command-line interface | `/usr/local/bin/cli64` |

### Installation Scripts (Open Source - MIT)

| Script | Purpose |
|--------|---------|
| `install.sh` | Full system installation with checks |
| `uninstall.sh` | Complete removal with cleanup |

### System Integration

| Component | File | Location |
|-----------|------|----------|
| systemd service | `archttp64.service` | `/etc/systemd/system/` |
| Desktop entry | `areca-raid-manager.desktop` | `/usr/share/applications/` |
| Icon | `areca-raid.svg/png` | `/usr/share/icons/hicolor/128x128/apps/` |

## Data Flow

1. **Service Startup:** systemd starts archttp64 on boot
2. **Web Interface:** archttp64 listens on ports 81 (setup) and 82 (direct access)
3. **Controller Communication:** Both archttp64 and cli64 communicate with the RAID controller via the arcmsr kernel driver
4. **User Access:** Users access via web browser or CLI commands with sudo

## Security Model

- All binaries require root/sudo privileges
- Web interface uses default credentials (admin/0000) - must be changed
- systemd service runs with security hardening (ProtectSystem, ProtectHome, PrivateTmp)
- Network ports (81, 82) should be firewall-restricted

## Platform Requirements

- Ubuntu 20.04, 22.04, or 24.04 LTS
- x86_64 architecture only
- arcmsr kernel driver (included in stock Ubuntu kernel)
- pciutils package for controller detection

---

**Related:** [INSTALLATION.md](INSTALLATION.md) | [DEVELOPMENT.md](DEVELOPMENT.md)
