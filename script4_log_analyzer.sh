#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Yashika Shrivastav | Reg No: 24BCE11439
# Course: Open Source Software | Slot: B22
# Chosen Software: Linux Kernel
# Description: Reads a system log file line by line, counts
#              occurrences of a keyword (default: "error"),
#              and prints a summary with the last 5 matches.
#              Accepts log file path and keyword as arguments.
# Usage: ./script4_log_analyzer.sh /var/log/syslog [keyword]
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1                         # First argument: path to log file
KEYWORD=${2:-"error"}              # Second argument: keyword (default = "error")

# --- Counter variable to track matches ---
COUNT=0

# --- Temporary file to store matching lines ---
MATCHES_FILE="/tmp/log_matches_$$.tmp"

echo "========================================================"
echo "              LOG FILE ANALYZER                         "
echo "========================================================"
echo ""

# --- Validate that a log file was provided ---
if [ -z "$LOGFILE" ]; then
    echo " Usage: $0 <logfile> [keyword]"
    echo " Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Retry loop: check if file exists; if empty, wait and retry once ---
RETRY=0
while [ ! -f "$LOGFILE" ] || [ ! -s "$LOGFILE" ]; do
    if [ $RETRY -ge 1 ]; then
        # After one retry, give up and exit with error
        echo " Error: File '$LOGFILE' not found or is empty after retry."
        exit 1
    fi
    echo " Warning: '$LOGFILE' not found or empty. Retrying in 2 seconds..."
    sleep 2       # Wait before retrying (simulates a do-while style check)
    RETRY=$((RETRY + 1))
done

echo " Log File : $LOGFILE"
echo " Keyword  : '$KEYWORD'"
echo ""
echo " Scanning..."
echo ""

# --- While-read loop: read the log file line by line ---
while IFS= read -r LINE; do

    # if-then: check if the current line contains the keyword (case-insensitive)
    if echo "$LINE" | grep -iq "$KEYWORD"; then

        # Increment the counter for each match found
        COUNT=$((COUNT + 1))

        # Save the matching line to a temp file for later display
        echo "$LINE" >> "$MATCHES_FILE"
    fi

done < "$LOGFILE"      # Redirect file content into the while loop

# --- Print summary results ---
echo "--------------------------------------------------------"
echo " RESULT: Keyword '$KEYWORD' found $COUNT time(s)"
echo "         in file: $LOGFILE"
echo "--------------------------------------------------------"

# --- Show last 5 matching lines if any matches were found ---
if [ $COUNT -gt 0 ]; then
    echo ""
    echo " Last 5 matching lines:"
    echo "--------------------------------------------------------"
    # Use tail to get the last 5 lines from the matches temp file
    tail -5 "$MATCHES_FILE"
    echo "--------------------------------------------------------"
else
    echo ""
    echo " No lines matching '$KEYWORD' were found in the log."
fi

# --- Clean up the temporary file ---
rm -f "$MATCHES_FILE"

echo ""
echo "========================================================"
echo " Scan complete. Linux kernel logs are stored in /var/log"
echo " Review logs regularly to monitor system health."
echo "========================================================"
