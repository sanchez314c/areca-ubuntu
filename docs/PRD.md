# Product Requirements Document - Areca RAID Manager for Ubuntu

## Project Summary

Areca RAID Manager for Ubuntu is an installation package that brings Areca Technology's proprietary RAID controller management tools to Ubuntu Linux. It wraps the official `archttp64` HTTP management daemon and `cli64` command-line interface with installation scripts, systemd service integration, and desktop launcher support.

## Problem Statement

Areca Technology provides RAID management binaries for Linux but offers no Ubuntu-specific installation process. Users must manually copy binaries, create systemd service files, configure desktop entries, and manage permissions. This manual process is error-prone and undocumented for Ubuntu specifically.

## Goals

1. **One-command installation** -- `sudo ./install.sh` handles everything: binary placement, systemd setup, desktop integration, dependency checking, and controller detection.
2. **Clean uninstallation** -- `sudo ./uninstall.sh` removes all installed components without affecting RAID arrays or data.
3. **Systemd integration** -- The HTTP management daemon runs as a proper systemd service with auto-start on boot, restart-on-failure, and security hardening.
4. **Desktop integration** -- Ubuntu application menu launcher for the web-based management interface.
5. **Multi-version Ubuntu support** -- Tested on Ubuntu 20.04, 22.04, and 24.04 LTS.

## Non-Goals

- Building or modifying the Areca binaries (they're proprietary, closed-source)
- Supporting non-Ubuntu Linux distributions (Fedora, Arch, etc.)
- Supporting ARM or other non-x86_64 architectures
- Providing a custom web UI (the project uses Areca's built-in web interface)
- RAID array configuration automation (that's what the Areca tools themselves do)

## Target Users

- System administrators managing servers with Areca RAID controllers
- Home lab users running Areca hardware on Ubuntu
- Anyone who needs a quick, repeatable way to get Areca management tools running on Ubuntu

## Supported Hardware

| Controller Series | Models |
|-------------------|--------|
| ARC-1880 | ARC-1880 and variants |
| ARC-1882 | ARC-1882IX-12, ARC-1882IX-16, ARC-1882IX-24 |
| ARC-1883 | ARC-1883 and variants |
| ARC-1886 | ARC-1886 and variants |
| Other | Any Areca SAS/SATA RAID controller using the arcmsr kernel driver |

## Functional Requirements

### Installation (install.sh)

| Requirement | Details |
|-------------|---------|
| Root check | Exit if not run as root/sudo |
| Architecture check | Exit on non-x86_64 systems |
| Dependency check | Verify systemctl and lspci are available |
| Controller detection | Warn (not block) if no Areca controller found via lspci |
| Binary installation | Copy archttp64 and cli64 to /usr/local/bin/ with 755 permissions |
| Systemd setup | Install service file, daemon-reload, enable, start |
| Desktop entry | Install .desktop file and icon to system directories |
| Post-install info | Display web interface URLs, default credentials, CLI usage |

### Uninstallation (uninstall.sh)

| Requirement | Details |
|-------------|---------|
| Root check | Exit if not run as root/sudo |
| Confirmation prompt | Ask before proceeding |
| Service removal | Stop, disable, remove archttp64.service |
| Binary removal | Remove archttp64 and cli64 from /usr/local/bin/ |
| Desktop cleanup | Remove .desktop file, icon, and per-user entries |
| Data safety | RAID configuration and data are never touched |

### Web Interface

| Requirement | Details |
|-------------|---------|
| Port 81 | Areca HTTP setup and configuration page |
| Port 82 | Direct RAID controller access |
| Default credentials | admin / 0000 |
| Network access | Available on all interfaces (firewall recommended) |

### CLI Interface

| Requirement | Details |
|-------------|---------|
| Binary | cli64 at /usr/local/bin/cli64 |
| Privileges | Requires sudo for all operations |
| Key commands | sys info, disk info, vsf info, rsf info, hw info, event info |

## Technical Constraints

- Binaries are pre-compiled x86_64 ELF executables from Areca (2018 vintage)
- No source code available for the binaries
- The `arcmsr` kernel driver must be present (included in stock Ubuntu kernels)
- Ports 81 and 82 must be available
- Root privileges required for installation, service management, and CLI usage

## Success Criteria

1. `sudo ./install.sh` completes without errors on a clean Ubuntu 20.04/22.04/24.04 system
2. `archttp64` service starts and stays running after reboot
3. Web interface is accessible at localhost:81 and localhost:82
4. `sudo cli64 sys info` returns controller information (when hardware is present)
5. `sudo ./uninstall.sh` cleanly removes all components
6. ShellCheck passes on all shell scripts with no errors

## Release History

| Version | Date | Milestone |
|---------|------|-----------|
| 0.0.1 | 2025-01-16 | Initial release |
| 0.0.2 | 2025-02-07 | Repository restructure to flat layout |
| 1.0.0 | 2026-03-07 | Documentation standardization |
| 1.0.1 | 2026-03-07 | Full documentation suite (27 files) |

---

**Author:** J. Michaels ([GitHub](https://github.com/sanchez314c))
**License:** MIT (installation scripts only; Areca binaries are proprietary)
