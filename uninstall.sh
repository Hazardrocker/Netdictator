#!/bin/bash

# NetDictator Uninstallation Script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== NetDictator Uninstaller ===${NC}"

# Check if running as root
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}[!] This script must be run as root${NC}"
   echo "Please run with sudo: sudo bash uninstall.sh"
   exit 1
fi

echo -e "${YELLOW}[*] Removing NetDictator...${NC}"

# Uninstall the package
if pip show netdictator &> /dev/null; then
    pip uninstall --yes netdictator
    echo -e "${GREEN}[+] NetDictator package removed${NC}"
else
    echo -e "${YELLOW}[!] NetDictator package not found, already uninstalled${NC}"
fi

echo -e "${GREEN}[✓] Uninstallation complete${NC}"
