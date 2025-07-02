# Troubleshooting - Areca RAID Manager for Ubuntu

## Common Issues

### Controller Not Detected

```bash
# Check if controller is recognized
lspci | grep -i areca

# Check kernel driver
lsmod | grep arcmsr

# Load driver manually
sudo modprobe arcmsr

# Check kernel messages
dmesg | grep -i areca
```

**Solutions:**
- Ensure controller is properly seated in PCIe slot
- Check if arcmsr driver is available: `modinfo arcmsr`
- Try reseating the controller
- Check BIOS for PCI device recognition

### Web Interface Not Accessible

```bash
# Check if service is running
sudo systemctl status archttp64

# Check if ports are listening
ss -tlnp | grep -E '(81|82)'

# Restart service
sudo systemctl restart archttp64

# Check logs
sudo journalctl -u archttp64 --no-pager -n 50
```

**Solutions:**
- Restart the archttp64 service
- Check firewall rules: `sudo ufw status`
- Verify no other service is using ports 81/82
- Check if binary exists: `ls -la /usr/local/bin/archttp64`

### CLI Timeout Errors

```bash
# CLI requires root access
sudo cli64 sys info

# If timeout persists
dmesg | grep -i areca

# Check controller communication
sudo cli64 sys rescan
```

**Solutions:**
- Always run cli64 with sudo
- Check controller is responding to kernel driver
- Try restarting the service before CLI access
- Check for firmware updates

### Permission Denied Errors

All Areca commands require root/sudo:

```bash
sudo cli64 sys info       # Correct
cli64 sys info             # Wrong - will fail
```

### Service Fails to Start

```bash
# Check detailed status
sudo systemctl status archttp64 -l

# Check journal for errors
sudo journalctl -u archttp64 -b --no-pager

# Verify binary
file /usr/local/bin/archttp64
/usr/local/bin/archttp64 --help 2>&1 || echo "Binary check complete"
```

**Solutions:**
- Verify binary is not corrupted: check file size matches source
- Ensure x86_64 architecture
- Check systemd service file syntax: `systemd-analyze verify /etc/systemd/system/archttp64.service`

### Installation Script Fails

```bash
# Run with verbose output
sudo bash -x ./install.sh

# Check dependencies
which systemctl lspci

# Install missing dependencies
sudo apt install pciutils
```

## Diagnostic Collection

Collect all diagnostic info for support:

```bash
echo "=== System ==="
uname -a
lsb_release -a

echo "=== Controller ==="
lspci | grep -i areca

echo "=== Driver ==="
lsmod | grep arcmsr

echo "=== Service ==="
sudo systemctl status archttp64

echo "=== Ports ==="
ss -tlnp | grep -E '(81|82)'

echo "=== Logs ==="
sudo journalctl -u archttp64 --no-pager -n 20
```

---

**Related:** [FAQ.md](FAQ.md) | [INSTALLATION.md](INSTALLATION.md)
