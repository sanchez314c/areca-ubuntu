# API Reference - Areca RAID Manager for Ubuntu

## Web Interface API

The archttp64 daemon provides a web-based management interface.

### Endpoints

| URL | Description |
|-----|-------------|
| http://localhost:81 | ArcHTTP setup and configuration page |
| http://localhost:82 | Direct RAID controller access |

### Authentication

- Default Username: `admin`
- Default Password: `0000`

## CLI Reference (cli64)

All CLI commands require sudo privileges.

### System Commands

```bash
sudo cli64 sys info          # Display system information
sudo cli64 sys rescan        # Rescan for new disks
sudo cli64 sys beeper=off    # Silence alarm buzzer
```

### Disk Commands

```bash
sudo cli64 disk info         # List all physical disks
sudo cli64 disk smart drv=1  # View SMART data for drive 1
```

### Volume Set Commands

```bash
sudo cli64 vsf info          # List volume sets (RAID arrays)
```

### RAID Set Commands

```bash
sudo cli64 rsf info          # List RAID sets and status
```

### Hardware Commands

```bash
sudo cli64 hw info           # Hardware monitor (temperature, fans, voltage)
```

### Event Commands

```bash
sudo cli64 event info        # View event log
```

### Configuration Commands

```bash
sudo cli64 set password=NEW_PASSWORD   # Change controller password
```

## Service Management API (systemd)

```bash
sudo systemctl status archttp64     # Check service status
sudo systemctl start archttp64      # Start service
sudo systemctl stop archttp64       # Stop service
sudo systemctl restart archttp64    # Restart service
sudo systemctl enable archttp64     # Enable on boot
sudo systemctl disable archttp64    # Disable on boot
sudo journalctl -u archttp64 -f    # View service logs
```

## Diagnostic Commands

```bash
lspci | grep -i areca              # Detect Areca controller
lsmod | grep arcmsr                # Check kernel driver
ss -tlnp | grep -E '(81|82)'      # Check listening ports
dmesg | grep -i areca              # Kernel messages
```

---

**Related:** [QUICK_START.md](QUICK_START.md) | [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
