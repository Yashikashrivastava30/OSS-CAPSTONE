#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Yashika Shrivastav | Reg No: 24BCE11439
# Course: Open Source Software | Slot: B22
# Chosen Software: Linux Kernel
# Description: Loops through important system directories,
#              reports permissions, ownership, and disk usage
#              for each. Also checks Linux Kernel-related
#              config and boot directories specifically.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/boot" "/lib/modules")

echo "================================================================"
echo "               DISK AND PERMISSION AUDITOR                      "
echo "================================================================"
echo ""
echo "  Dir                  | Permissions  | Owner      | Size "
echo "----------------------------------------------------------------"

# --- For loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory exists before trying to inspect it
    if [ -d "$DIR" ]; then

        # Extract permissions, owner, and group using ls -ld and awk
        # awk splits the output and picks specific fields:
        # $1 = permissions, $3 = owner, $4 = group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')

        # Get disk usage of directory (suppress permission errors with 2>/dev/null)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted output — use printf for column alignment
        printf "  %-20s | %-12s | %-10s | %s\n" "$DIR" "$PERMS" "$OWNER" "${SIZE:-N/A}"

    else
        # Directory does not exist on this system
        printf "  %-20s | %-12s\n" "$DIR" "DOES NOT EXIST"
    fi

done

echo ""
echo "================================================================"
echo "   Linux Kernel — Special Directory Audit                       "
echo "================================================================"
echo ""
echo " The Linux Kernel stores its configuration and modules in"
echo " specific directories. Checking their existence and permissions:"
echo ""

# --- Array of Linux Kernel-specific directories ---
KERNEL_DIRS=("/boot" "/lib/modules/$(uname -r)" "/proc" "/sys" "/dev")

for KDIR in "${KERNEL_DIRS[@]}"; do
    if [ -d "$KDIR" ]; then
        # Get permissions and owner
        KPERMS=$(ls -ld "$KDIR" | awk '{print $1}')
        KOWNER=$(ls -ld "$KDIR" | awk '{print $3}')
        echo " [FOUND]   $KDIR"
        echo "           Permissions: $KPERMS | Owner: $KOWNER"

        # Security note: /proc and /sys are virtual filesystems
        # They expose kernel internals — should always be root-owned
        if [[ "$KDIR" == "/proc" || "$KDIR" == "/sys" ]]; then
            echo "           NOTE: Virtual filesystem — exposes kernel internals."
            echo "                 Should be owned by root for security."
        fi
    else
        echo " [MISSING] $KDIR — not found on this system"
    fi
    echo ""
done

echo "================================================================"
echo " Audit complete. Review ownership and permissions carefully."
echo " Root-owned directories prevent unauthorised kernel tampering."
echo "================================================================"
