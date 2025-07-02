# Learnings - Areca RAID Manager for Ubuntu

Lessons learned, gotchas, and things that didn't work during development and deployment of this project.

## Architecture Decisions

### Flat Repository Layout (v0.0.2)

The original release (v0.0.1) nested everything inside an `ARECAUbuntu_v0.0.1/` subfolder. This broke Git conventions and made paths unnecessarily long. Restructuring to a flat layout at repository root fixed path issues in `run-source-linux.sh` (binary path was `ARECAUbuntu_v0.0.1/bin/` instead of `bin/`) and simplified every documentation reference.

**Lesson:** Don't version-folder your source inside a Git repo. Git itself handles versioning. Use tags.

### Proprietary Binaries in the Repo

The `archttp64` and `cli64` binaries are proprietary Areca software shipped directly in `bin/`. There's no way around this since Areca doesn't provide a package manager repository or apt source. The binaries are x86_64 ELF executables, roughly 2018 vintage (v2.5.1 and v1.15.8), and there's no public source code.

**Lesson:** When wrapping proprietary binaries, make the separation crystal clear. MIT license covers only the scripts and integration, not the binaries. Document this in LICENSE, README, and SECURITY.md.

## Installation Script Gotchas

### Controller Detection is Optional

The `install.sh` script checks for an Areca controller via `lspci | grep -i areca`, but this is non-blocking. Users may want to install the software on a machine before physically installing the controller, or on a VM for testing. The script warns and asks for confirmation instead of hard-failing.

**Lesson:** Don't gate installation on hardware presence. Warn, don't block.

### Desktop Database Update Can Fail Silently

The `update-desktop-database` command in the installer can fail on headless servers (no X/Wayland session). The script wraps it in `|| true` to prevent install failure on servers that don't have a desktop environment.

**Lesson:** Desktop integration steps should always be optional/non-fatal. Not every Ubuntu system runs a GUI.

### User Desktop Entry Cleanup

The uninstaller iterates over `/home/*` to remove per-user `.desktop` files. This works but won't catch users with non-standard home directories. Not a real problem in practice since the installer puts the `.desktop` file in the system-wide `/usr/share/applications/`, not per-user.

## Systemd Service

### NoNewPrivileges Must Be `no`

The systemd service sets `NoNewPrivileges=no` because `archttp64` needs to communicate with the RAID controller hardware, which requires elevated privileges. Setting this to `yes` (the hardened default) breaks controller communication.

**Lesson:** Security hardening directives that restrict privilege escalation can break hardware management daemons. Test each directive individually.

### ProtectSystem=strict + ReadWritePaths

Using `ProtectSystem=strict` makes the entire filesystem read-only for the service, which is good for security. But `archttp64` needs `/tmp` for its working files, so `ReadWritePaths=/tmp` and `PrivateTmp=true` are both set. The private tmp gives isolation while still allowing writes.

### Service Type is `simple`

`archttp64` doesn't fork or daemonize itself, so `Type=simple` is correct. Using `Type=forking` would cause systemd to think the service failed to start.

## Port Conflicts

### Ports 81 and 82 Can Conflict

These are non-standard but not uncommon ports. Apache, nginx, or other web servers sometimes use port 81 as an alternate HTTP port. The current installer doesn't check for port conflicts before starting the service.

**Lesson:** Should add a port availability check to the installer in a future version. For now, `ss -tlnp | grep -E '(81|82)'` is the manual diagnostic.

## Cross-Platform Scripts

### macOS and Windows Scripts Are Just Notices

The `run-source-mac.sh` and `run-source-windows.bat` scripts exist only to tell users the platform isn't supported. They don't attempt to do anything. This prevents confusion when someone clones the repo on the wrong OS.

**Lesson:** It's better to have a script that says "not supported" than to have no script and leave users guessing.

## Documentation

### Duplicate Documentation Files

During standardization (v1.0.0), several duplicate docs were found: `dev/tech-stack.md` duplicated `dev/TECHSTACK.md`, and `dev/DOCUMENTATION_INDEX.md` content overlapped with `docs/README.md`. These were archived to `AI-Pre-Trash`.

**Lesson:** When restructuring docs, always check for duplicates before creating new files. A documentation index and a docs README serve the same purpose.

### Consolidate All Docs in One Place

Originally docs were split between `docs/` (public-facing) and `dev/` (internal). This was unnecessary since all docs are in a public repo anyway. Everything was consolidated into `docs/` during v1.0.1-1.0.2 standardization. The `dev/` directory is now empty.

**Lesson:** One docs folder is better than two. Don't split by audience when the whole repo is public.

## Binary Compatibility

### x86_64 Only

The Areca binaries are compiled for x86_64 only. There are no ARM builds available from Areca, which means this project can't run on Raspberry Pi, ARM servers, or Apple Silicon Macs. The installer explicitly checks `uname -m` and exits on non-x86_64 architectures.

### Binary Age

Both binaries date from May 2018 (archttp64 v2.5.1, cli64 v1.15.8). They still work on Ubuntu 24.04, which says something about Linux binary compatibility. But they may not support newer controller firmware features. Check Areca's download page periodically for updates.

---

**Related:** [TROUBLESHOOTING.md](TROUBLESHOOTING.md) | [FAQ.md](FAQ.md) | [DEVELOPMENT.md](DEVELOPMENT.md)
