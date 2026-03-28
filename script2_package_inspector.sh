#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Yashika Shrivastav | Reg No: 24BCE11439
# Course: Open Source Software | Slot: B22
# Chosen Software: Linux Kernel
# Description: Checks whether key open-source packages are
#              installed, retrieves their version info, and
#              prints a philosophy note about each one using
#              a case statement.
# ============================================================

# --- List of packages to inspect ---
# These are core packages related to the Linux Kernel ecosystem
PACKAGES=("linux-image-$(uname -r)" "gcc" "make" "git" "bash")

echo "========================================================"
echo "         FOSS PACKAGE INSPECTOR                         "
echo "========================================================"
echo ""

# --- Loop through each package in the list ---
for PACKAGE in "${PACKAGES[@]}"; do

    echo "--------------------------------------------------------"
    echo " Inspecting: $PACKAGE"
    echo "--------------------------------------------------------"

    # --- Check if the package is installed using dpkg (Debian/Ubuntu) ---
    if dpkg -l "$PACKAGE" &>/dev/null 2>&1; then
        echo " Status  : INSTALLED"

        # Extract version using dpkg-query and grep + awk
        VERSION=$(dpkg-query -W -f='${Version}' "$PACKAGE" 2>/dev/null)
        echo " Version : $VERSION"

        # Extract license info if available via apt-cache
        LICENSE=$(apt-cache show "$PACKAGE" 2>/dev/null | grep -i "^License" | head -1)
        if [ -n "$LICENSE" ]; then
            echo " $LICENSE"
        fi

    else
        # Package is not installed — report it
        echo " Status  : NOT INSTALLED on this system"
        echo "           (Install with: sudo apt install $PACKAGE)"
    fi

    # --- Case statement: print a philosophy note for each package ---
    # The case statement matches on the base package name (strip version suffix)
    BASE=$(echo "$PACKAGE" | sed 's/linux-image-.*/linux-kernel/')
    case $BASE in
        linux-kernel)
            echo " Philosophy: The Linux Kernel is the core of all GNU/Linux"
            echo "             systems — a monument to what community-driven,"
            echo "             GPL-licensed development can achieve."
            ;;
        gcc)
            echo " Philosophy: GCC (GNU Compiler Collection) is the compiler"
            echo "             that built the free world — without it, the Linux"
            echo "             Kernel itself could not be compiled."
            ;;
        make)
            echo " Philosophy: GNU Make automates the build process. Its open"
            echo "             nature means anyone can inspect and understand"
            echo "             exactly how software is assembled."
            ;;
        git)
            echo " Philosophy: Git was created by Linus Torvalds when a"
            echo "             proprietary VCS failed him. It is now the backbone"
            echo "             of open-source collaboration worldwide."
            ;;
        bash)
            echo " Philosophy: The GNU Bash shell is the interface through which"
            echo "             millions of users interact with their Linux systems"
            echo "             — free, transparent, and endlessly powerful."
            ;;
        *)
            echo " Philosophy: An open-source tool in the great tradition of"
            echo "             sharing knowledge freely."
            ;;
    esac

    echo ""
done

echo "========================================================"
echo " Inspection complete. All tools above are Free Software."
echo "========================================================"
