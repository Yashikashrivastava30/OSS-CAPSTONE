#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Yashika Shrivastav | Reg No: 24BCE11439
# Course: Open Source Software | Slot: B22
# Chosen Software: Linux Kernel
# Description: Displays a welcome screen with system details
#              including kernel version, user info, uptime,
#              distro name, and the OS license information.
# ============================================================

# --- Student & Software Variables ---
STUDENT_NAME="Yashika Shrivastav"
REG_NO="24BCE11439"
SOFTWARE_CHOICE="Linux Kernel"

# --- Gather System Information using command substitution ---
KERNEL=$(uname -r)                          # Kernel release version
ARCH=$(uname -m)                            # Hardware architecture (x86_64 etc.)
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                              # User's home directory path
UPTIME=$(uptime -p)                         # Human-readable uptime string
CURRENT_DATE=$(date '+%A, %d %B %Y')        # Formatted date
CURRENT_TIME=$(date '+%H:%M:%S %Z')         # Formatted time with timezone

# --- Read distro name from /etc/os-release (standard on Ubuntu/Debian) ---
if [ -f /etc/os-release ]; then
    # Source the file to access its variables
    . /etc/os-release
    DISTRO_NAME="$NAME $VERSION"            # e.g. "Ubuntu 22.04.3 LTS"
else
    DISTRO_NAME="Unknown Linux Distribution"
fi

# --- Display the System Identity Report ---
echo "================================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT            "
echo "================================================================"
echo " Student  : $STUDENT_NAME ($REG_NO)"
echo " Software : $SOFTWARE_CHOICE"
echo "----------------------------------------------------------------"
echo " Distribution : $DISTRO_NAME"
echo " Kernel       : $KERNEL"
echo " Architecture : $ARCH"
echo "----------------------------------------------------------------"
echo " Logged-in User : $USER_NAME"
echo " Home Directory : $HOME_DIR"
echo "----------------------------------------------------------------"
echo " System Uptime  : $UPTIME"
echo " Date           : $CURRENT_DATE"
echo " Time           : $CURRENT_TIME"
echo "----------------------------------------------------------------"

# --- License Information for the Linux Kernel ---
# The Linux Kernel is distributed under the GNU General Public License v2 (GPL v2)
# This means users have the freedom to run, study, share, and modify the software.
echo " OS License     : GNU General Public License v2 (GPL v2)"
echo "                  The Linux Kernel is free software — you can"
echo "                  redistribute and/or modify it under the terms"
echo "                  of the GPL v2 as published by the Free Software"
echo "                  Foundation."
echo "================================================================"
echo "  'The Linux kernel is the prime example of open-source software'"
echo "================================================================"
