# Contributing to Areca RAID Manager for Ubuntu

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## How to Contribute

### Reporting Bugs

1. Check if the issue already exists in [GitHub Issues](https://github.com/sanchez314c/areca-ubuntu/issues)
2. If not, create a new issue with:
   - Ubuntu version (`lsb_release -a`)
   - Areca controller model (`lspci | grep -i areca`)
   - Detailed description of the problem
   - Steps to reproduce
   - Error messages or logs (`sudo journalctl -u archttp64`)

### Suggesting Features

Open an issue with the `enhancement` label describing:
- The feature you'd like to see
- Why it would be useful
- Any implementation ideas you have

### Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test on a supported Ubuntu version
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to your branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## Development Guidelines

### Code Style

- Shell scripts should be POSIX-compatible where possible
- Use meaningful variable names
- Add comments for complex logic
- Follow the existing code structure

### Testing

Before submitting a PR, please test:

```bash
# Test installation
sudo ./install.sh

# Verify service is running
sudo systemctl status archttp64

# Test web interface
curl -s http://localhost:81 | head

# Test CLI (if controller is available)
sudo cli64 sys info

# Test uninstallation
sudo ./uninstall.sh
```

### Commit Messages

- Use clear, descriptive commit messages
- Start with a verb (Add, Fix, Update, Remove)
- Keep the first line under 50 characters
- Add details in the body if needed

Examples:
```
Add support for Ubuntu 24.04
Fix service restart on upgrade
Update README with troubleshooting section
```

## What We're Looking For

- Bug fixes
- Documentation improvements
- Support for additional Ubuntu versions
- Installation script improvements
- Better error handling
- Localization/translations

## What We Cannot Accept

- Modifications to Areca binaries (they're proprietary)
- Features requiring Areca source code access
- Changes that break compatibility with supported Ubuntu versions

## Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help others learn and grow

## Questions?

Open an issue with the `question` label or start a discussion.

Thank you for contributing!
