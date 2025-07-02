#!/bin/bash
#
# Areca RAID Manager for Ubuntu - Uninstallation Script
# https://github.com/sanchez314c/areca-ubuntu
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

# Functions
print_banner() {
    echo -e "${RED}"
    echo "╔═══════════════════════════════════════════════════════════╗"
    echo "║        Areca RAID Manager for Ubuntu - Uninstaller        ║"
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

confirm_uninstall() {
    echo -e "${YELLOW}This will remove the Areca RAID Manager from your system.${NC}"
    echo
    read -p "Are you sure you want to continue? [y/N] " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_info "Uninstallation cancelled."
        exit 0
    fi
}

remove_systemd_service() {
    print_info "Removing systemd service..."

    if [[ -f "$SYSTEMD_DIR/archttp64.service" ]]; then
        # Stop and disable service
        systemctl stop archttp64.service 2>/dev/null || true
        systemctl disable archttp64.service 2>/dev/null || true

        # Remove service file
        rm -f "$SYSTEMD_DIR/archttp64.service"
        systemctl daemon-reload

        print_success "Removed archttp64 service"
    else
        print_warning "Service file not found, skipping"
    fi
}

remove_binaries() {
    print_info "Removing binaries..."

    if [[ -f "$INSTALL_DIR/archttp64" ]]; then
        rm -f "$INSTALL_DIR/archttp64"
        print_success "Removed archttp64"
    else
        print_warning "archttp64 not found, skipping"
    fi

    if [[ -f "$INSTALL_DIR/cli64" ]]; then
        rm -f "$INSTALL_DIR/cli64"
        print_success "Removed cli64"
    else
        print_warning "cli64 not found, skipping"
    fi
}

remove_desktop_entry() {
    print_info "Removing desktop entry..."

    if [[ -f "$DESKTOP_DIR/areca-raid-manager.desktop" ]]; then
        rm -f "$DESKTOP_DIR/areca-raid-manager.desktop"
        print_success "Removed desktop entry"
    else
        print_warning "Desktop entry not found, skipping"
    fi

    if [[ -f "$ICON_DIR/areca-raid.png" ]]; then
        rm -f "$ICON_DIR/areca-raid.png"
        print_success "Removed application icon"
    fi

    # Update desktop database
    if command -v update-desktop-database &> /dev/null; then
        update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
    fi
}

remove_user_files() {
    print_info "Checking for user-specific files..."

    # Remove user desktop entries (for all users)
    for user_home in /home/*; do
        if [[ -d "$user_home" ]]; then
            local user_desktop="$user_home/.local/share/applications/areca-raid-manager.desktop"
            if [[ -f "$user_desktop" ]]; then
                rm -f "$user_desktop"
                print_success "Removed user desktop entry: $user_desktop"
            fi
        fi
    done
}

print_post_uninstall() {
    echo
    echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║             Uninstallation Complete!                      ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"
    echo
    echo "The Areca RAID Manager has been removed from your system."
    echo
    echo -e "${YELLOW}Note: Your RAID configuration and data are NOT affected.${NC}"
    echo "The RAID controller continues to function independently."
    echo
}

# Main uninstallation
main() {
    print_banner

    check_root
    confirm_uninstall

    echo
    print_info "Starting uninstallation..."
    echo

    remove_systemd_service
    remove_binaries
    remove_desktop_entry
    remove_user_files

    print_post_uninstall
}

main "$@"
