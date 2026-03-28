#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Yashika Shrivastav | Reg No: 24BCE11439
# Course: Open Source Software | Slot: B22
# Chosen Software: Linux Kernel
# Description: Asks the user three interactive questions,
#              then generates a personalised open-source
#              philosophy statement and saves it to a .txt file.
# ============================================================

# --- Alias concept demonstrated via comment ---
# In a real shell session, you might define:
#   alias genmanifesto='bash script5_manifesto_generator.sh'
# This would let you run the script by just typing: genmanifesto
# Aliases make frequently used commands shorter and more memorable.

# --- Display a welcome banner ---
echo "========================================================"
echo "        OPEN SOURCE MANIFESTO GENERATOR                 "
echo "        Linux Kernel Audit | Yashika Shrivastav         "
echo "========================================================"
echo ""
echo " Answer three questions to generate your personal"
echo " open-source philosophy statement."
echo ""
echo "--------------------------------------------------------"

# --- Read user input interactively using the 'read' command ---

# Question 1: A tool they use every day
read -p " 1. Name one open-source tool you use every day: " TOOL

# Question 2: What freedom means to them in one word
read -p " 2. In one word, what does 'freedom' mean to you? " FREEDOM

# Question 3: Something they would build and share freely
read -p " 3. Name one thing you would build and share freely: " BUILD

echo ""
echo "--------------------------------------------------------"
echo " Generating your manifesto..."
echo "--------------------------------------------------------"
echo ""

# --- Date for the manifesto header ---
DATE=$(date '+%d %B %Y')

# --- Output filename: personalised with the current user's name ---
OUTPUT="manifesto_$(whoami).txt"

# --- String concatenation to build the manifesto paragraph ---
# Each echo >> appends a new line to the output file

# Write the header to the file using > (overwrite/create)
echo "========================================================" > "$OUTPUT"
echo "         MY OPEN SOURCE MANIFESTO                       " >> "$OUTPUT"
echo " By: $(whoami) | Date: $DATE                           " >> "$OUTPUT"
echo "========================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised manifesto body using >> (append)
echo " Every day, I reach for $TOOL — a piece of software built" >> "$OUTPUT"
echo " not behind closed doors, but in the open, by people who" >> "$OUTPUT"
echo " believed that knowledge should be shared. To me, freedom" >> "$OUTPUT"
echo " in software means $FREEDOM. It means that when I use a" >> "$OUTPUT"
echo " program, I have the right to understand it, to question it," >> "$OUTPUT"
echo " and to improve it. The Linux Kernel taught me that the most" >> "$OUTPUT"
echo " powerful systems in the world were not built for profit —" >> "$OUTPUT"
echo " they were built for people, and then given back to people." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo " That is why, if I could build one thing and share it freely," >> "$OUTPUT"
echo " it would be $BUILD. Not because it would make me famous," >> "$OUTPUT"
echo " but because someone, somewhere, might need it. And in the" >> "$OUTPUT"
echo " tradition of Linus Torvalds, Richard Stallman, and every" >> "$OUTPUT"
echo " contributor who ever submitted a patch at midnight — I would" >> "$OUTPUT"
echo " share it. Freely. Openly. Without condition." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo " This is my open source manifesto." >> "$OUTPUT"
echo "========================================================" >> "$OUTPUT"

# --- Confirm the file was saved ---
echo " Manifesto saved to: $OUTPUT"
echo ""

# --- Display the contents of the file using cat ---
cat "$OUTPUT"

echo ""
echo "========================================================"
echo " Done. Share your manifesto — just like open source does."
echo "========================================================"
