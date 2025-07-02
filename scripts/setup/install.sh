#!/bin/bash
#
# Areca RAID Manager for Ubuntu - Installation Script
# https://github.com/sanchez314c/areca-ubuntu
#
# Supported Controllers: ARC-1880, ARC-1882, ARC-1883, ARC-1886 series and compatible
# Tested on: Ubuntu 20.04, 22.04, 24.04 LTS (x86_64)
#

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
INSTALL_DIR="/usr/local/bin"
SYSTEMD_DIR="/etc/systemd/system"
DESKTOP_DIR="/usr/share/applications"
ICON_DIR="/usr/share/icons/hicolor/128x128/apps"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Functions
# NOTE: print_success/print_warning/print_error/print_info are duplicated from
# the root install.sh. This is intentional -- each script is standalone and must
# work independently without sourcing shared libraries.
print_banner() {
  echo -e "${BLUE}"
  echo "╔═══════════════════════════════════════════════════════════╗"
  echo "║         Areca RAID Manager for Ubuntu - Installer         ║"
  echo "║                      Version 1.0.0                        ║"
  echo "╚═══════════════════════════════════════════════════════════╝"
  echo -e "${NC}"
}

print_success() {
  echo -e "${GREEN}[✓]${NC} $1"
}

print_warning() {
  echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
  echo -e "${RED}[✗]${NC} $1"
}

print_info() {
  echo -e "${BLUE}[i]${NC} $1"
}

check_root() {
  if [[ $EUID -ne 0 ]]; then
    print_error "This script must be run as root (use sudo)"
    exit 1
  fi
}

check_architecture() {
  local arch=$(uname -m)
  if [[ "$arch" != "x86_64" ]]; then
    print_error "This package only supports x86_64 architecture. Detected: $arch"
    exit 1
  fi
  print_success "Architecture check passed (x86_64)"
}

check_areca_controller() {
  if lspci | grep -qi "areca"; then
    local controller=$(lspci | grep -i areca | head -1)
    print_success "Areca controller detected: $controller"
  else
    print_warning "No Areca controller detected. Installation will continue anyway."
    read -p "Continue? [y/N] " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      exit 1
    fi
  fi
}

check_dependencies() {
  print_info "Checking dependencies..."

  local missing_deps=()

  # Check for required commands
  for cmd in systemctl lspci; do
    if ! command -v $cmd &>/dev/null; then
      missing_deps+=($cmd)
    fi
  done

  if [[ ${#missing_deps[@]} -ne 0 ]]; then
    print_error "Missing dependencies: ${missing_deps[*]}"
    print_info "Install with: sudo apt install pciutils systemd"
    exit 1
  fi

  print_success "All dependencies satisfied"
}

install_binaries() {
  print_info "Installing binaries to $INSTALL_DIR..."

  # Install archttp64
  if [[ -f "$PROJECT_ROOT/src/archttp64" ]]; then
    cp "$PROJECT_ROOT/src/archttp64" "$INSTALL_DIR/"
    chmod 755 "$INSTALL_DIR/archttp64"
    print_success "Installed archttp64"
  else
    print_error "archttp64 binary not found in $PROJECT_ROOT/src/"
    exit 1
  fi

  # Install cli64
  if [[ -f "$PROJECT_ROOT/src/cli64" ]]; then
    cp "$PROJECT_ROOT/src/cli64" "$INSTALL_DIR/"
    chmod 755 "$INSTALL_DIR/cli64"
    print_success "Installed cli64"
  else
    print_error "cli64 binary not found in $PROJECT_ROOT/src/"
    exit 1
  fi
}

install_systemd_service() {
  print_info "Installing systemd service..."

  cp "$PROJECT_ROOT/config/systemd/archttp64.service" "$SYSTEMD_DIR/"
  chmod 644 "$SYSTEMD_DIR/archttp64.service"

  systemctl daemon-reload
  systemctl enable archttp64.service
  systemctl start archttp64.service

  # Verify service started
  if systemctl is-active --quiet archttp64.service; then
    print_success "archttp64 service installed and running"
  else
    print_warning "Service installed but failed to start. Check: systemctl status archttp64"
  fi
}

install_desktop_entry() {
  print_info "Installing desktop entry..."

  # Create icon directory if it doesn't exist
  mkdir -p "$ICON_DIR"

  # Copy icon if available
  if [[ -f "$PROJECT_ROOT/assets/images/areca-raid.png" ]]; then
    cp "$PROJECT_ROOT/assets/images/areca-raid.png" "$ICON_DIR/"
    print_success "Installed application icon"
  fi

  # Install desktop entry
  cp "$PROJECT_ROOT/config/desktop/areca-raid-manager.desktop" "$DESKTOP_DIR/"
  chmod 644 "$DESKTOP_DIR/areca-raid-manager.desktop"

  # Update desktop database
  if command -v update-desktop-database &>/dev/null; then
    update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
  fi

  print_success "Desktop entry installed"
}

install_desktop_entry() {
  print_info "Installing desktop entry..."

  # Create icon directory if it doesn't exist
  mkdir -p "$ICON_DIR"

  # Copy icon if available
  if [[ -f "$SCRIPT_DIR/assets/areca-raid.png" ]]; then
    cp "$SCRIPT_DIR/assets/areca-raid.png" "$ICON_DIR/"
    print_success "Installed application icon"
  fi

  # Install desktop entry
  cp "$SCRIPT_DIR/desktop/areca-raid-manager.desktop" "$DESKTOP_DIR/"
  chmod 644 "$DESKTOP_DIR/areca-raid-manager.desktop"

  # Update desktop database
  if command -v update-desktop-database &>/dev/null; then
    update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
  fi

  print_success "Desktop entry installed"
}

print_post_install() {
  echo
  echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
  echo -e "${GREEN}║              Installation Complete!                       ║${NC}"
  echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"
  echo
  echo -e "${BLUE}Web Interface:${NC}"
  echo "  Setup Page:     http://localhost:81"
  echo "  Direct Access:  http://localhost:82"
  echo
  echo -e "${BLUE}Default Credentials:${NC}"
  echo "  Username: admin"
  echo "  Password: 0000"
  echo
  echo -e "${BLUE}CLI Usage:${NC}"
  echo "  sudo cli64 sys info      # System information"
  echo "  sudo cli64 disk info     # Disk information"
  echo "  sudo cli64 vsf info      # Volume set information"
  echo "  sudo cli64 hw info       # Hardware information"
  echo
  echo -e "${BLUE}Service Management:${NC}"
  echo "  sudo systemctl status archttp64   # Check status"
  echo "  sudo systemctl restart archttp64  # Restart service"
  echo "  sudo systemctl stop archttp64     # Stop service"
  echo
  echo -e "${RED}╔═══════════════════════════════════════════════════════════╗${NC}"
  echo -e "${RED}║  SECURITY WARNING: Change default credentials NOW!        ║${NC}"
  echo -e "${RED}║  Default login admin/0000 is publicly known.              ║${NC}"
  echo -e "${RED}║  Open http://localhost:81 and change the password.         ║${NC}"
  echo -e "${RED}╚═══════════════════════════════════════════════════════════╝${NC}"
  echo
  echo -e "${YELLOW}Note: Log out and back in for the app icon to appear in your menu.${NC}"
  echo
}

# Main installation
main() {
  print_banner

  check_root
  check_architecture
  check_dependencies
  check_areca_controller

  echo
  print_info "Starting installation..."
  echo

  install_binaries
  install_systemd_service
  install_desktop_entry

  print_post_install
}

main "$@"
