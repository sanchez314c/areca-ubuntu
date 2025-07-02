# Deployment Guide - Areca RAID Manager for Ubuntu

## Deployment Methods

### Method 1: Git Clone (Recommended)

```bash
git clone https://github.com/sanchez314c/areca-ubuntu.git
cd areca-ubuntu
sudo ./install.sh
```

### Method 2: Release Archive

1. Download the latest release from [GitHub Releases](https://github.com/sanchez314c/areca-ubuntu/releases)
2. Extract and install:
```bash
tar -xzf areca-ubuntu-1.0.0.tar.gz
cd areca-ubuntu
sudo ./install.sh
```

### Method 3: Manual Installation

```bash
# Copy binaries
sudo cp bin/archttp64 /usr/local/bin/
sudo cp bin/cli64 /usr/local/bin/
sudo chmod 755 /usr/local/bin/archttp64 /usr/local/bin/cli64

# Install service
sudo cp systemd/archttp64.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now archttp64

# Install desktop entry (optional)
sudo cp desktop/areca-raid-manager.desktop /usr/share/applications/
```

## Multi-Server Deployment

For deploying to multiple servers:

```bash
# Using SSH
for server in server1 server2 server3; do
    scp -r areca-ubuntu/ user@$server:/tmp/
    ssh user@$server "cd /tmp/areca-ubuntu && sudo ./install.sh"
done
```

## Firewall Configuration

```bash
# Allow from specific subnet
sudo ufw allow from 10.0.0.0/8 to any port 81 proto tcp
sudo ufw allow from 10.0.0.0/8 to any port 82 proto tcp

# Or allow from any (less secure)
sudo ufw allow 81/tcp
sudo ufw allow 82/tcp
```

## Rollback

```bash
sudo ./uninstall.sh
# Reinstall previous version from archive
```

---

**Related:** [INSTALLATION.md](INSTALLATION.md) | [BUILD_COMPILE.md](BUILD_COMPILE.md)
