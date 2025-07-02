# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| 1.0.x   | Yes       |
| 0.0.1   | No        |

## Important Security Notes

This project wraps Areca's proprietary binaries (`archttp64` v2.5.1, `cli64` v1.15.8) with installation scripts and systemd integration. The binaries themselves are not maintained by this project.

### Default Credentials

The archttp64 web interface ships with default credentials:

- **Username:** `admin`
- **Password:** `0000`

**Change these immediately after installation.** Leaving defaults in place exposes your RAID controller to unauthorized access from anyone on the network.

### Network Exposure

The archttp64 daemon listens on two ports:

| Port | Purpose |
|------|---------|
| 81   | Web setup and configuration |
| 82   | Direct RAID controller access |

Both ports bind to all interfaces by default. Restrict access with firewall rules:

```bash
# Allow only from local subnet
sudo ufw allow from 192.168.0.0/24 to any port 81 proto tcp
sudo ufw allow from 192.168.0.0/24 to any port 82 proto tcp
```

### Systemd Hardening

The included `archttp64.service` unit file applies these security restrictions:

- `ProtectSystem=strict` -- read-only access to system directories
- `ProtectHome=read-only` -- prevents writes to home directories
- `PrivateTmp=true` -- isolated temporary filesystem
- `NoNewPrivileges=no` -- required for controller hardware access

### Recommendations

1. Change default credentials before exposing to any network
2. Use firewall rules to restrict port 81/82 access
3. Place a reverse proxy (nginx, Apache) in front for HTTPS
4. Monitor Areca's website for firmware and binary updates
5. Run `sudo cli64 set password=NEW_PASSWORD` to set controller-level passwords

## Reporting a Vulnerability

If you discover a security vulnerability in the installation scripts or systemd configuration (not in the Areca binaries themselves), please report it through one of these channels:

1. **GitHub Issues:** [https://github.com/sanchez314c/areca-ubuntu/issues](https://github.com/sanchez314c/areca-ubuntu/issues) (for non-sensitive issues)
2. **Private disclosure:** Open a GitHub Security Advisory on the repository

For vulnerabilities in the Areca binaries, contact Areca Technology directly at [https://www.areca.us/](https://www.areca.us/).

### Response Timeline

- **Acknowledgment:** Within 48 hours
- **Assessment:** Within 1 week
- **Fix (if applicable):** Within 2 weeks for script/config issues

## Scope

This security policy covers:

- `install.sh` and `uninstall.sh` scripts
- `archttp64.service` systemd unit configuration
- Desktop entry files
- CI/CD workflow configurations

It does **not** cover the proprietary Areca binaries (`archttp64`, `cli64`), which are maintained by Areca Technology Corporation.
