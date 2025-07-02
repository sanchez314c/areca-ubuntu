# TODO - Areca RAID Manager for Ubuntu

## Known Issues

- [ ] **Port conflict detection** -- The installer doesn't check if ports 81 or 82 are already in use before starting `archttp64`. If another service occupies those ports, the daemon starts but fails silently.
- [ ] **No port configuration** -- Ports 81/82 are hardcoded in the Areca binary. There's no way to change them through this project's scripts without Areca providing a config option.
- [ ] **Desktop entry on headless servers** -- `update-desktop-database` fails on systems without a display server. Currently handled with `|| true` but should be skipped entirely on headless installs.
- [ ] **User home directory assumptions** -- The uninstaller iterates `/home/*` to clean per-user desktop entries. Users with non-standard home directories (e.g., `/opt/users/`) won't get cleaned up.

## Planned Features

- [ ] **Automated testing suite** -- ShellCheck linting runs in CI but there are no functional tests. Add a test harness that validates install/uninstall on a clean Ubuntu container (without hardware).
- [ ] **Configuration file support** -- Add a config file (`/etc/areca/areca.conf` or similar) for settings like log level, port overrides (if Areca ever supports it), and service parameters.
- [ ] **Enhanced logging with rotation** -- `archttp64` logs to journald but there's no log rotation config specific to it. Add a logrotate config for any file-based logs.
- [ ] **Monitoring integration** -- Provide example configs or scripts for Nagios, Zabbix, or Prometheus to monitor RAID health via `cli64` output parsing.
- [ ] **Backup/restore automation** -- Scripts to export and import RAID controller configuration using `cli64` commands.
- [ ] **Email/webhook alerts** -- A cron-based script that runs `cli64 rsf info` periodically and sends alerts on degraded arrays or disk failures.
- [ ] **Binary update checker** -- Script that checks Areca's download page for newer versions of archttp64 and cli64.
- [ ] **Ubuntu version auto-detection in CI** -- Run the install/uninstall cycle in GitHub Actions across 20.04, 22.04, and 24.04 containers.

## Technical Debt

- [ ] **Duplicate print functions** -- `install.sh` and `uninstall.sh` both define identical `print_success`, `print_warning`, `print_error`, and `print_info` functions. Should be extracted to a shared `scripts/common.sh` library.
- [ ] **Hardcoded paths** -- Install paths (`/usr/local/bin`, `/etc/systemd/system`, etc.) are defined as variables at the top of each script but aren't configurable via command-line arguments or environment variables.
- [ ] **No version flag** -- Neither `install.sh` nor `uninstall.sh` supports `--version` or `--help` flags.
- [ ] **Missing shellcheck directives** -- Some scripts may trigger shellcheck warnings for intentional patterns (like word splitting in arrays). Add appropriate `# shellcheck disable=` directives where needed.
- [ ] **Icon path bug in install.sh** -- `install.sh:152` references `$SCRIPT_DIR/assets/areca-raid.png` but the actual icon is at `resources/icons/icon.png`. The icon never gets installed. Fix: update the path in `install.sh` to `$SCRIPT_DIR/resources/icons/icon.png` and the install destination filename.
- [ ] **No upgrade path** -- Running `install.sh` on a system that already has the software installed just overwrites everything. Should detect existing installation and offer upgrade vs fresh install options.
- [ ] **Service verification timeout** -- After `systemctl start`, the installer immediately checks `is-active` without waiting. On slow systems the service might not be fully up yet.

## Documentation

- [x] Full 27-file documentation suite
- [ ] Add CLI command reference with all `cli64` subcommands and examples
- [ ] Add network diagram showing port exposure and firewall recommendations
- [ ] Add screenshot gallery of the web interface

---

**Last Updated:** 2026-03-08
