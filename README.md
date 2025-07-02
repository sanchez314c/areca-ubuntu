# Areca RAID Manager for Ubuntu

A complete installation package for managing Areca RAID controllers on Ubuntu Linux systems. Provides both a web-based management interface and command-line tools.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Ubuntu%2020.04%20|%2022.04%20|%2024.04-orange.svg)
![Architecture](https://img.shields.io/badge/arch-x86__64-green.svg)

## Features

- **Web Management Interface** - Browser-based RAID management on ports 81/82
- **CLI Tools** - Full command-line control via `cli64`
- **Systemd Integration** - Automatic startup and service management
- **Desktop Integration** - Application launcher in Ubuntu's app menu
- **Easy Installation** - Single-command install and uninstall scripts

## Supported Controllers

- ARC-1880 series
- ARC-1882 series (including ARC-1882IX-12, ARC-1882IX-16, ARC-1882IX-24)
- ARC-1883 series
- ARC-1886 series
- Other compatible Areca SAS/SATA RAID controllers

## Requirements

- Ubuntu 20.04, 22.04, or 24.04 LTS (x86_64)
- Root/sudo access
- Areca RAID controller installed

## Quick Start

### Installation

```bash
git clone https://github.com/sanchez314c/areca-ubuntu.git
cd areca-ubuntu
sudo ./install.sh
```

### Uninstallation

```bash
cd areca-ubuntu
sudo ./uninstall.sh
```

## Usage

### Web Interface

After installation, access the RAID management interface in your browser:

| URL | Description |
|-----|-------------|
| http://localhost:81 | ArcHTTP setup and configuration page |
| http://localhost:82 | Direct RAID controller access |

**Default Credentials:**
- Username: `admin`
- Password: `0000`

> **Security Note:** Change the default password immediately after first login!

### Desktop Application

Search for "Areca RAID Manager" in your Ubuntu application menu, or run:

```bash
xdg-open http://localhost:81
```

### Command Line Interface

The `cli64` tool provides full command-line access to your RAID controller:

```bash
# System information
sudo cli64 sys info

# List all physical disks
sudo cli64 disk info

# List volume sets (RAID arrays)
sudo cli64 vsf info

# List RAID sets
sudo cli64 rsf info

# Hardware monitor (temperature, fans, etc.)
sudo cli64 hw info

# Event log
sudo cli64 event info
```

#### Common CLI Operations

```bash
# Check RAID health status
sudo cli64 rsf info

# View disk SMART data
sudo cli64 disk smart drv=1

# Set controller password
sudo cli64 set password=YOUR_NEW_PASSWORD

# Silence alarm
sudo cli64 sys beeper=off

# Rescan for new disks
sudo cli64 sys rescan
```

### Service Management

The `archttp64` daemon runs as a systemd service:

```bash
# Check service status
sudo systemctl status archttp64

# Restart service
sudo systemctl restart archttp64

# Stop service
sudo systemctl stop archttp64

# View logs
sudo journalctl -u archttp64 -f
```

## Directory Structure

```
areca-ubuntu/
├── install.sh              # Installation script
├── uninstall.sh            # Uninstallation script
├── README.md               # This file
├── LICENSE                 # MIT License
├── CONTRIBUTING.md         # Contribution guidelines
├── bin/
│   ├── archttp64           # HTTP management daemon
│   └── cli64               # Command-line interface tool
├── systemd/
│   └── archttp64.service   # Systemd service unit file
├── desktop/
│   └── areca-raid-manager.desktop  # Desktop entry file
└── resources/icons/
    ├── icon.svg             # Application icon (vector)
    ├── icon.png             # Application icon (raster)
    ├── icon-256.png         # 256x256 icon
    ├── icon-512.png         # 512x512 icon
    └── icon.ico             # Windows format icon
```

## Troubleshooting

### Controller not detected

```bash
# Check if controller is recognized by the system
lspci | grep -i areca

# Check kernel driver
lsmod | grep arcmsr
```

### Web interface not accessible

```bash
# Check if service is running
sudo systemctl status archttp64

# Check if ports are listening
ss -tlnp | grep -E '(81|82)'

# Restart service
sudo systemctl restart archttp64
```

### CLI timeout errors

```bash
# The CLI requires root access
sudo cli64 sys info

# If timeout persists, check controller communication
dmesg | grep -i areca
```

### Permission denied errors

Ensure you're running commands with `sudo`:

```bash
sudo cli64 sys info
```

## Network Access

To access the web interface from other machines on your network:

1. Find your server's IP address: `hostname -I`
2. Access via: `http://YOUR_SERVER_IP:81`

For remote access, ensure your firewall allows ports 81 and 82:

```bash
sudo ufw allow 81/tcp
sudo ufw allow 82/tcp
```

## Security Recommendations

1. **Change default password** immediately after installation
2. **Restrict network access** to management ports (81, 82) using firewall rules
3. **Use HTTPS** by placing a reverse proxy (nginx, Apache) in front of the web interface
4. **Regular updates** - Check Areca's website for firmware and software updates

## Binary Sources

The included binaries are official releases from Areca Technology:

- **archttp64** - Version 2.5.1 (2018-05-29)
- **cli64** - Version 1.15.8 (2018-05-29)

Download sources:
- [Areca Support Downloads](https://www.areca.us/support/downloads.html)
- [Linux HTTP Tools](http://www.areca.us/support/s_linux/http/)
- [Linux CLI Tools](http://www.areca.us/support/s_linux/driver/cli/)

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## Documentation

| Document | Description |
|----------|-------------|
| [Documentation Index](docs/README.md) | Full index of all project documentation |
| [ARCHITECTURE.md](docs/ARCHITECTURE.md) | System design, components, data flow |
| [INSTALLATION.md](docs/INSTALLATION.md) | Full installation instructions |
| [QUICK_START.md](docs/QUICK_START.md) | 5-minute setup guide |
| [DEVELOPMENT.md](docs/DEVELOPMENT.md) | Developer setup and contribution workflow |
| [API.md](docs/API.md) | CLI and web interface reference |
| [TECHSTACK.md](docs/TECHSTACK.md) | Technology stack breakdown |
| [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) | Common issues and diagnostics |
| [FAQ.md](docs/FAQ.md) | Frequently asked questions |
| [DEPLOYMENT.md](docs/DEPLOYMENT.md) | Deployment and multi-server setup |
| [BUILD_COMPILE.md](docs/BUILD_COMPILE.md) | Build process and archive creation |
| [WORKFLOW.md](docs/WORKFLOW.md) | Git workflow and branching strategy |
| [LEARNINGS.md](docs/LEARNINGS.md) | Lessons learned and gotchas |
| [PRD.md](docs/PRD.md) | Product requirements document |
| [TODO.md](docs/TODO.md) | Known issues and planned features |
| [SECURITY.md](SECURITY.md) | Security policy and vulnerability reporting |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Contribution guidelines |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Community code of conduct |

## Author

**J. Michaels** - [GitHub](https://github.com/sanchez314c)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

**Note:** The Areca binaries (`archttp64`, `cli64`) are proprietary software owned by Areca Technology Corporation. This repository provides installation scripts and Ubuntu integration only.

## Acknowledgments

- [Areca Technology Corporation](https://www.areca.us/) for the RAID management software
- The Linux community for `arcmsr` kernel driver maintenance

## Support

- **Issues:** [GitHub Issues](https://github.com/sanchez314c/areca-ubuntu/issues)
- **Areca Support:** [Areca FAQ](http://faq.areca.com.tw/)
- **Documentation:** [Areca CLI Manual](https://www.areca.us/support/download/adapter/doc/CLI_manual.zip)
