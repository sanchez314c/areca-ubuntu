# CHANGELOG

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.4] - 2026-03-09

### Security Hardening
- Added `set -euo pipefail` to `install.sh`, `uninstall.sh`, and `scripts/setup/install.sh` (was `set -e`)
- Added `set -eo pipefail` to `run-source-linux.sh` (was `set -e`)
- Pinned GitHub Actions to SHA hashes in `ci.yml` and `release.yml` (actions/checkout v4.1.1, actions/upload-artifact v4.3.1)
- Added systemd hardening directives to `archttp64.service`: ProtectKernelModules, ProtectKernelLogs, ProtectControlGroups
- Added comment documenting intentional `NoNewPrivileges=no` in `archttp64.service` (accepted risk for RAID hardware access)
- Added security warning banner to post-install output reminding users to change default credentials (admin/0000)
- Added standalone script documentation comment to `scripts/setup/install.sh` explaining intentional duplicate print functions

## [1.0.3] - 2026-03-08

### Documentation Quality Audit
- Updated CODE_OF_CONDUCT.md from Contributor Covenant v2.0 to v2.1 (adds Enforcement Guidelines with 4-tier impact ladder, adds "caste" to pledge)
- Updated VERSION_MAP.md active version from 1.0.1 to 1.0.3 with full version history
- Fixed AGENTS.md documentation map: removed stale `dev/` reference, all docs are in `docs/`
- Fixed docs/DEVELOPMENT.md project structure: removed stale `dev/` reference
- Fixed docs/LEARNINGS.md: updated "Internal vs Public Docs" section to reflect consolidation into `docs/`
- Fixed README.md directory structure: changed `assets/areca-raid.svg` to `resources/icons/` with actual filenames
- Expanded README.md documentation table from 6 entries to 18 (all docs now linked)
- Fixed docs/TECHSTACK.md installed icon filename from `areca-raid.svg` to `areca-raid.png`
- Fixed CLAUDE.md structure tree: replaced empty `dev/` with `resources/icons/`, added `scripts/deploy/` and `scripts/utilities/`
- Identified install.sh bug: references `assets/areca-raid.png` but actual icon is `resources/icons/icon.png`

## [1.0.2] - 2026-03-07

### Documentation Completion (27/27 files)
- Created `VERSION_MAP.md` (root level) — active version, full version history, binary versions, archive locations
- Created `docs/PRD.md` — product requirements document with goals, scope, functional requirements, and technical constraints
- Created `docs/LEARNINGS.md` — lessons learned from development including systemd gotchas, port conflicts, binary compatibility notes, and documentation pitfalls
- Created `docs/TODO.md` — known issues, planned features (monitoring, alerts, testing), and technical debt inventory
- Documentation suite now complete at 27/27 files

## [1.0.1] - 2026-03-07

### Documentation Standardization (repo-docs pipeline)
- Created `docs/README.md` — full documentation index linking all docs/ and dev/ files
- Rewrote `AGENTS.md` with correct AI agent interaction guide (previously contained duplicate CLAUDE.md content)
- Archived `dev/tech-stack.md` (duplicate of `dev/TECHSTACK.md`) to pre-trash
- Archived `dev/DOCUMENTATION_INDEX.md` (content merged into `docs/README.md`) to pre-trash
- All 15 standard repository documentation files now present and correct

## [1.0.0] - 2026-03-07

### Changed
- Standardized documentation to 15-file repository standard
- Moved PR template from `.github/PULL_REQUEST_TEMPLATE/default.md` to `.github/PULL_REQUEST_TEMPLATE.md`
- Moved internal docs (API, FAQ, TROUBLESHOOTING, TECHSTACK, QUICK_START, WORKFLOW, DEPLOYMENT, BUILD_COMPILE, DOCUMENTATION_INDEX) to `dev/`
- Moved STANDARDIZATION_REPORT.md and VERSION_MAP.md to `archive/`
- Updated LICENSE copyright to 2026 Jason Paul Michaels
- Fixed outdated `ARECAUbuntu_v0.0.1/` path references in INSTALLATION.md and DEVELOPMENT.md
- Updated cross-reference links in ARCHITECTURE.md
- Added author and documentation table sections to README.md

### Added
- CODE_OF_CONDUCT.md (Contributor Covenant v2.0, updated to v2.1 in v1.0.3)
- SECURITY.md with default credential warnings, port exposure details, systemd hardening notes, and vulnerability reporting process

## [Unreleased]

### Planned
- Automated testing suite
- Configuration file support
- Enhanced logging with rotation
- Monitoring integration (Nagios, Zabbix)
- Backup/restore automation

## [0.0.2] - 2025-02-07

### Changed
- Repository restructured - source code moved from `ARECAUbuntu_v0.0.1/` to repository root following Git best practices
- Updated all documentation references to new flat structure
- Fixed `run-source-linux.sh` binary path from `ARECAUbuntu_v0.0.1/bin/` to `bin/`
- Made `run-source-windows.bat` executable

## [0.0.1] - 2025-01-16

### Added
- Initial release of Areca RAID Manager for Ubuntu
- Installation script with systemd service integration
- Uninstallation script with complete cleanup
- Desktop integration (.desktop launcher)
- Systemd service unit file for archttp64 daemon
- Asset files (icons: SVG and PNG formats)
- Comprehensive documentation suite

### Supported
- Ubuntu 20.04 LTS
- Ubuntu 22.04 LTS
- Ubuntu 24.04 LTS
- x86_64 architecture only

### Features
- Web-based RAID management interface (ports 81 and 82)
- Command-line interface tool (cli64)
- Automatic service startup on boot
- Easy installation and uninstallation scripts
- Desktop application launcher integration

---

**Last Updated**: 2026-03-08 (documentation quality audit - all 27 files verified)
