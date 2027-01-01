#!/bin/bash
#
# Welcome Message Script for Embedded Linux
# Displays a greeting message with system information

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get system information
HOST_NAME=$(hostname)
USER_NAME=$(whoami)
KERNEL=$(uname -r)
ARCH=$(uname -m)
TIME=$(date '+%Y-%m-%d %H:%M:%S')

# Display welcome message
echo -e "${GREEN}========================================${NC}"
echo -e "${BLUE}   Welcome to Embedded Linux!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "You are in: ${YELLOW}Xpand Environment${NC}"
echo
echo -e "${BLUE}System Information:${NC}"
echo -e "  Hostname: ${GREEN}$HOST_NAME${NC}"
echo -e "  User: ${GREEN}$USER_NAME${NC}"
echo -e "  Kernel: ${GREEN}$KERNEL${NC}"
echo -e "  Architecture: ${GREEN}$ARCH${NC}"
echo -e "  Current Time: ${GREEN}$TIME${NC}"
echo -e "${GREEN}========================================${NC}"

# Check that the main virtual filesystems are present
echo -e "\n${BLUE}Checking important directories:${NC}"
for dir in /sys /proc /dev; do
    if [ -d "$dir" ]; then
        echo -e "  $dir: ${GREEN}Exists${NC}"
    else
        echo -e "  $dir: ${RED}Missing${NC}"
    fi
done
