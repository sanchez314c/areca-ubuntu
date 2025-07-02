# FAQ - Areca RAID Manager for Ubuntu

## General

**Q: What is this project?**
A: Installation scripts and systemd integration for Areca RAID controller management on Ubuntu Linux.

**Q: Is this official Areca software?**
A: The installation scripts are community-maintained (MIT license). The binaries (archttp64, cli64) are official Areca proprietary software.

**Q: Which Ubuntu versions are supported?**
A: Ubuntu 20.04, 22.04, and 24.04 LTS (x86_64 only).

**Q: Which controllers are supported?**
A: ARC-1880, ARC-1882, ARC-1883, ARC-1886 series and other compatible Areca SAS/SATA RAID controllers.

## Installation

**Q: Do I need an Areca controller to install?**
A: No, the software can be installed without a controller, but it won't be functional without one.

**Q: Can I install on ARM/aarch64?**
A: No, the Areca binaries are x86_64 only.

**Q: How do I update?**
A: Pull the latest version from GitHub and re-run the installer.

## Web Interface

**Q: What are the default credentials?**
A: Username: `admin`, Password: `0000`. Change immediately after first login.

**Q: Can I access the web interface remotely?**
A: Yes, use `http://YOUR_SERVER_IP:81`. Configure firewall rules accordingly.

**Q: Can I change the default ports?**
A: The ports are configured in the archttp64 binary. Consult Areca documentation for port configuration options.

## CLI

**Q: Why do I get "Permission denied"?**
A: All cli64 commands require sudo: `sudo cli64 sys info`

**Q: Where can I find the full CLI manual?**
A: Download from [Areca CLI Manual](https://www.areca.us/support/download/adapter/doc/CLI_manual.zip)

## Uninstallation

**Q: Will uninstalling affect my RAID arrays?**
A: No. Uninstallation only removes management software. RAID configuration and data remain intact on the controller.

---

**Related:** [TROUBLESHOOTING.md](TROUBLESHOOTING.md) | [QUICK_START.md](QUICK_START.md)
