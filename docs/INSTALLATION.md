# Installation Guide - Areca RAID Manager for Ubuntu

## System Requirements

| Requirement | Specification |
|-------------|---------------|
| OS | Ubuntu 20.04, 22.04, or 24.04 LTS |
| Architecture | x86_64 only |
| Privileges | Root/sudo |
| Hardware | Areca RAID controller (recommended) |
| Dependencies | systemctl, lspci (pciutils) |

## Pre-Installation Checks

```bash
# Verify architecture
uname -m  # Should output: x86_64

# Check for Areca controller
lspci | grep -i areca

# Verify kernel driver is available
modinfo arcmsr
```

## Installation

### Step 1: Clone Repository

```bash
git clone https://github.com/sanchez314c/areca-ubuntu.git
cd areca-ubuntu
```

### Step 2: Run Installer

```bash
sudo ./install.sh
```

The installer will:
1. Verify x86_64 architecture
2. Check for required dependencies
3. Detect Areca RAID controller
4. Install binaries to `/usr/local/bin/`
5. Configure systemd service
6. Install desktop entry and icon

### Step 3: Verify Installation

```bash
# Check service status
sudo systemctl status archttp64

# Verify binaries
which archttp64 cli64

# Check ports are listening
ss -tlnp | grep -E '(81|82)'

# Test CLI
sudo cli64 sys info
```

## Post-Installation

### Change Default Password

Access http://localhost:81 and change the default credentials:
- Default Username: `admin`
- Default Password: `0000`

### Configure Firewall (Optional)

```bash
# Allow management ports from local network only
sudo ufw allow from 192.168.0.0/24 to any port 81 proto tcp
sudo ufw allow from 192.168.0.0/24 to any port 82 proto tcp
```

## Uninstallation

```bash
cd areca-ubuntu
sudo ./uninstall.sh
```

This will:
1. Stop and disable the archttp64 service
2. Remove binaries from `/usr/local/bin/`
3. Remove systemd service file
4. Remove desktop entry and icon

> Note: RAID configuration and data are NOT affected by uninstallation.

---

**Related:** [ARCHITECTURE.md](ARCHITECTURE.md) | [DEVELOPMENT.md](DEVELOPMENT.md)
