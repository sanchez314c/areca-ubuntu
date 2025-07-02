# Quick Start - Areca RAID Manager for Ubuntu

Get the Areca RAID Manager running in under 5 minutes.

## Prerequisites

- Ubuntu 20.04, 22.04, or 24.04 LTS (x86_64)
- Root/sudo access
- Areca RAID controller installed

## Installation

```bash
git clone https://github.com/sanchez314c/areca-ubuntu.git
cd areca-ubuntu
sudo ./install.sh
```

## Access

| Interface | URL |
|-----------|-----|
| Web Setup | http://localhost:81 |
| Direct Access | http://localhost:82 |

**Default Credentials:** admin / 0000

> Change the default password immediately after first login.

## Quick CLI Commands

```bash
sudo cli64 sys info       # System information
sudo cli64 disk info      # List physical disks
sudo cli64 rsf info       # RAID set status
sudo cli64 hw info        # Hardware monitor
```

## Service Management

```bash
sudo systemctl status archttp64    # Check status
sudo systemctl restart archttp64   # Restart
sudo systemctl stop archttp64      # Stop
```

## Uninstall

```bash
cd areca-ubuntu
sudo ./uninstall.sh
```

## Next Steps

- [Full Installation Guide](INSTALLATION.md)
- [CLI API Reference](API.md)
- [Troubleshooting](TROUBLESHOOTING.md)

---

**Related:** [INSTALLATION.md](INSTALLATION.md) | [README.md](../README.md)
