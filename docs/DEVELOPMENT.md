# Development Guide - Areca RAID Manager for Ubuntu

## Prerequisites

- Ubuntu 20.04+ (for testing)
- Git
- ShellCheck (for script linting)
- An Areca RAID controller (optional, for hardware testing)

## Getting Started

```bash
# Clone repository
git clone https://github.com/sanchez314c/areca-ubuntu.git
cd areca-ubuntu

# Run from source
./run-source-linux.sh
```

## Project Structure

```
areca-ubuntu/
├── bin/                   # Areca proprietary binaries
│   ├── archttp64          # HTTP management daemon (ports 81/82)
│   └── cli64              # Command-line interface
├── systemd/
│   └── archttp64.service  # Systemd unit file
├── desktop/
│   └── areca-raid-manager.desktop
├── scripts/
│   ├── build.sh           # Release archive builder
│   ├── run-source-linux.sh
│   ├── run-source-macos.sh
│   ├── run-source-windows.bat
│   ├── run-source.sh      # Universal dispatcher
│   └── setup/             # Setup utilities
├── install.sh             # Main installation script
├── uninstall.sh           # Uninstallation script
├── docs/                  # All documentation (ARCHITECTURE, INSTALLATION, DEVELOPMENT,
│                          #   API, FAQ, TROUBLESHOOTING, TECHSTACK, WORKFLOW, etc.)
├── resources/icons/       # Application icons
├── archive/               # Timestamped backups
└── run-source-*.sh        # Root-level run scripts
```

## Code Standards

- Shell scripts should pass ShellCheck
- Use `set -e` at the top of all scripts
- Include meaningful error messages
- Test on all supported Ubuntu versions

## Testing

```bash
# Lint shell scripts
shellcheck install.sh
shellcheck uninstall.sh

# Test installation (requires sudo and controller)
sudo ./install.sh
sudo systemctl status archttp64
curl -s http://localhost:81 | head
sudo cli64 sys info
sudo ./uninstall.sh
```

## Build Process

This project does not require compilation. The Areca binaries are pre-compiled proprietary software. The build script creates release archives:

```bash
./scripts/build.sh
```

## CI/CD

GitHub Actions workflows in `.github/workflows/`:

- **ci.yml** - ShellCheck linting and structure validation on push/PR
- **release.yml** - Creates GitHub releases with archives on version tags

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make changes and test
4. Submit a Pull Request

See [CONTRIBUTING.md](../CONTRIBUTING.md) for full guidelines.

## Contact

- **Author:** J. Michaels
- **GitHub:** [sanchez314c](https://github.com/sanchez314c)
- **Issues:** [GitHub Issues](https://github.com/sanchez314c/areca-ubuntu/issues)

---

**Related:** [ARCHITECTURE.md](ARCHITECTURE.md)
