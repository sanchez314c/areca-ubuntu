# AGENTS.md — Areca RAID Manager for Ubuntu

AI agent interaction guide for this repository.

## What This Project Is

A Bash/shell installer that wraps Areca's proprietary `archttp64` and `cli64` binaries with systemd service management, desktop integration, and a clean install/uninstall workflow for Ubuntu Linux (x86_64).

No compilation. No build system. No application code to generate. This is infrastructure tooling — shell scripts, a systemd unit file, and a .desktop launcher.

## Key Files to Read First

```
install.sh                  # Main installer — understand the flow here first
uninstall.sh                # Mirrors install.sh logic in reverse
systemd/archttp64.service   # systemd unit — hardening flags and service config
desktop/areca-raid-manager.desktop
bin/archttp64               # Proprietary binary (do not modify)
bin/cli64                   # Proprietary binary (do not modify)
```

## What NOT to Modify

- `bin/archttp64` and `bin/cli64` — proprietary Areca binaries, read-only
- The ports 81 and 82 in archttp64.service — these are hardcoded in the binary
- The systemd `ProtectSystem=strict` and `NoNewPrivileges=no` flags — both are required for hardware access

## How to Run Without Installing

```bash
./run-source-linux.sh
```

This checks whether the archttp64 service is running, reports status, and opens the web interface.

## Testing Changes

```bash
# Lint all shell scripts
shellcheck install.sh uninstall.sh scripts/build.sh

# Test install (needs sudo + x86_64 Ubuntu)
sudo ./install.sh

# Verify
sudo systemctl status archttp64
ss -tlnp | grep -E '(81|82)'
sudo cli64 sys info

# Test uninstall
sudo ./uninstall.sh
```

## Project Conventions

- Shell scripts use `set -e` at the top
- All output uses color helper functions: `print_success`, `print_warning`, `print_error`, `print_info`
- Scripts detect their own directory via `$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)`
- Backups go in `archive/` with timestamp naming
- Legacy versions go in `legacy/` (gitignored)

## CI/CD Workflows

- `.github/workflows/ci.yml` — ShellCheck linting + structure validation on push/PR
- `.github/workflows/release.yml` — Creates GitHub releases on version tags

## Documentation Map

```
docs/               # All documentation (ARCHITECTURE, INSTALLATION, DEVELOPMENT,
                    #   API, FAQ, TROUBLESHOOTING, TECHSTACK, WORKFLOW, QUICK_START,
                    #   DEPLOYMENT, BUILD_COMPILE, LEARNINGS, PRD, TODO)
archive/            # Timestamped backups, old reports
legacy/             # ARECAUbuntu_v0.0.1/ (previous versioned structure)
```

## Contact

- **Author:** J. Michaels
- **GitHub:** [sanchez314c](https://github.com/sanchez314c)
- **Issues:** [GitHub Issues](https://github.com/sanchez314c/areca-ubuntu/issues)
