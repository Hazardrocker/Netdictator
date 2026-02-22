#!/bin/bash

# NetDictator Installation Script for Arch Linux / Garuda Linux

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== NetDictator Installer ===${NC}"

# Check if running as root
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}[!] This script must be run as root${NC}"
   echo "Please run with sudo: sudo bash install.sh"
   exit 1
fi

echo -e "${YELLOW}[*] Checking system requirements...${NC}"

# Check if pacman is available
if ! command -v pacman &> /dev/null; then
    echo -e "${RED}[!] pacman not found. This installer is for Arch Linux / Garuda Linux${NC}"
    exit 1
fi

echo -e "${YELLOW}[*] Installing system dependencies...${NC}"

# Update package manager cache
pacman -Sy --noconfirm

# Install Python and pip if not already installed
if ! command -v python3 &> /dev/null; then
    echo -e "${YELLOW}[*] Installing Python 3...${NC}"
    pacman -S --noconfirm python
fi

if ! command -v pip &> /dev/null; then
    echo -e "${YELLOW}[*] Installing pip...${NC}"
    pacman -S --noconfirm python-pip
fi

# Install requests library system-wide
echo -e "${YELLOW}[*] Installing Python dependencies...${NC}"
pip install --break-system-packages requests

echo -e "${YELLOW}[*] Installing NetDictator...${NC}"

# Get the absolute path of the script's directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Install the package system-wide
cd "$SCRIPT_DIR"
pip install --break-system-packages .

# Verify installation
if command -v netdictator &> /dev/null; then
    echo -e "${GREEN}[+] NetDictator installed successfully${NC}"
    echo -e "${GREEN}[+] You can now run: netdictator check${NC}"
else
    echo -e "${RED}[!] Installation verification failed${NC}"
    exit 1
fi

echo -e "${GREEN}[✓] Installation complete${NC}"
