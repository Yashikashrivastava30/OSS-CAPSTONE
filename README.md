# OSS Capstone Project — The Open Source Audit

**Student Name:** Yashika Shrivastav  
**Registration Number:** 24BCE11439  
**Slot:** B22  
**Course:** Open Source Software (OSS NGMC)  
**Date of Submission:** 28 March 2026  
**Chosen Software:** Linux Kernel (License: GPL v2)

---

## About This Project

This repository contains the complete submission for the Open Source Audit capstone project. The audit investigates the **Linux Kernel** — its origin story, its GPL v2 license, its philosophical foundations, its footprint on a Linux system, and its ecosystem. Alongside the written report, five shell scripts demonstrate practical Linux command-line skills.

---

## Repository Structure

```
oss-audit-24BCE11439/
├── README.md                          # This file
├── script1_system_identity.sh         # Script 1: System Identity Report
├── script2_package_inspector.sh       # Script 2: FOSS Package Inspector
├── script3_disk_permission_auditor.sh # Script 3: Disk and Permission Auditor
├── script4_log_analyzer.sh            # Script 4: Log File Analyzer
├── script5_manifesto_generator.sh     # Script 5: Open Source Manifesto Generator
└── OSS_Capstone_Report_24BCE11439.pdf # Project Report (uploaded separately)
```

---

## Shell Scripts — Description and Usage

### Prerequisites

- Ubuntu 22.04 LTS (or any Debian-based Linux)
- Bash (pre-installed on all Ubuntu systems)
- No additional packages required (scripts use only standard system tools)

### Making Scripts Executable

Before running any script, make it executable:

```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

Or make all executable at once:

```bash
chmod +x *.sh
```

---

### Script 1 — System Identity Report

**File:** `script1_system_identity.sh`  
**Description:** Displays a welcome screen showing system information: Linux distribution name and kernel version, the current logged-in user and their home directory, system uptime and current date/time, and the GPL v2 license that covers the OS.

**Concepts demonstrated:** Variables, `echo`, command substitution (`$()`), sourcing `/etc/os-release`, formatted output.

**How to run:**
```bash
bash script1_system_identity.sh
```

**Expected output:** A formatted banner showing your system details including the kernel version (e.g. `6.5.0-27-generic`), distribution (e.g. `Ubuntu 22.04.3 LTS`), logged-in user, uptime, date, and the GPL v2 license notice.

---

### Script 2 — FOSS Package Inspector

**File:** `script2_package_inspector.sh`  
**Description:** Loops through a list of key open-source packages related to the Linux Kernel ecosystem (`linux-image-<version>`, `gcc`, `make`, `git`, `bash`). For each package, it checks whether it is installed using `dpkg`, retrieves the version number, and uses a `case` statement to print a philosophy note about the package.

**Concepts demonstrated:** Arrays, `for` loop, `if-then-else`, `case` statement, `dpkg -l`, pipe with `grep`, `dpkg-query`, `sed`.

**How to run:**
```bash
bash script2_package_inspector.sh
```

**Expected output:** For each package — installation status (INSTALLED / NOT INSTALLED), version number if installed, and a one-line philosophy statement about the package's significance in the open-source world.

---

### Script 3 — Disk and Permission Auditor

**File:** `script3_disk_permission_auditor.sh`  
**Description:** Loops through a list of important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/boot`, `/lib/modules`) and reports permissions, owner, and disk size for each. Then performs a dedicated audit of Linux Kernel-specific directories (`/boot`, `/lib/modules/<version>`, `/proc`, `/sys`, `/dev`), noting security significance where applicable.

**Concepts demonstrated:** `for` loop with array, `-d` directory existence check, `ls -ld` with `awk`, `du -sh` with `cut`, `printf` for formatted column output.

**How to run:**
```bash
bash script3_disk_permission_auditor.sh
```

**Expected output:** A formatted table of directories with their permission strings, owning user, and size. Followed by a Linux Kernel directory audit indicating which key kernel directories exist and their permissions.

---

### Script 4 — Log File Analyzer

**File:** `script4_log_analyzer.sh`  
**Description:** Reads a log file line by line using a `while-read` loop. Counts the number of lines containing a specified keyword (default: `error`). Includes a retry mechanism if the file is missing or empty. Prints a summary of how many matches were found and displays the last 5 matching lines.

**Concepts demonstrated:** Command-line arguments (`$1`, `$2`), default values (`${2:-"error"}`), `while IFS= read -r` loop, `if-then` inside loop, counter variable arithmetic, file redirection with `<`, `tail`, temporary file with `$$` process ID.

**How to run:**
```bash
# Basic usage with default keyword 'error'
bash script4_log_analyzer.sh /var/log/syslog

# With a custom keyword
bash script4_log_analyzer.sh /var/log/syslog warning

# Using the kernel log
bash script4_log_analyzer.sh /var/log/kern.log error
```

**Expected output:** The number of times the keyword appears in the log file, followed by the last 5 matching lines.

> **Note:** On some systems, `/var/log/syslog` may require `sudo` to read. Try `sudo bash script4_log_analyzer.sh /var/log/syslog` if permission is denied.

---

### Script 5 — Open Source Manifesto Generator

**File:** `script5_manifesto_generator.sh`  
**Description:** Asks the user three interactive questions using the `read` command, then constructs a personalised open-source philosophy paragraph by concatenating their answers into a narrative. Saves the result to a `.txt` file named `manifesto_<username>.txt` and displays it using `cat`.

**Concepts demonstrated:** Interactive `read -p` input, string concatenation via `echo >>`, writing to a file with `>` and `>>`, `date` command, `cat` for file display, alias concept demonstrated in comments.

**How to run:**
```bash
bash script5_manifesto_generator.sh
```

Answer the three prompts when asked:
1. Name one open-source tool you use every day
2. In one word, what does 'freedom' mean to you?
3. Name one thing you would build and share freely

**Expected output:** A personalised manifesto displayed in the terminal, and a file `manifesto_<yourusername>.txt` saved in the current directory.

---

## Dependencies

All scripts use only tools that come pre-installed on Ubuntu 22.04 LTS:

| Tool | Package | Purpose |
|------|---------|---------|
| `bash` | `bash` | Shell interpreter |
| `uname` | `coreutils` | Kernel and architecture info |
| `dpkg`, `dpkg-query` | `dpkg` | Package inspection |
| `du`, `df` | `coreutils` | Disk usage |
| `ls`, `awk`, `cut` | `coreutils`, `gawk` | Text processing |
| `grep` | `grep` | Pattern matching |
| `date` | `coreutils` | Date and time |
| `sed` | `sed` | Stream editor |
| `tail` | `coreutils` | Last N lines of file |

No installation steps are required beyond a standard Ubuntu 22.04 system.

---

## Cloning and Running

```bash
# Clone the repository
git clone https://github.com/<your-username>/oss-audit-24BCE11439.git

# Navigate into the folder
cd oss-audit-24BCE11439

# Make all scripts executable
chmod +x *.sh

# Run Script 1
bash script1_system_identity.sh

# Run Script 2
bash script2_package_inspector.sh

# Run Script 3
bash script3_disk_permission_auditor.sh

# Run Script 4 (provide a log file path)
bash script4_log_analyzer.sh /var/log/syslog

# Run Script 5 (interactive)
bash script5_manifesto_generator.sh
```

---

## Chosen Software — Linux Kernel

The Linux Kernel was created by **Linus Torvalds** in 1991 as a free, open-source alternative to proprietary Unix systems. It is licensed under the **GNU General Public License v2 (GPL v2)**, which means it can be freely used, studied, modified, and redistributed — provided that any distributed modifications remain under the same license.

Today, the Linux Kernel powers over 90% of the world's servers, 100% of the world's top 500 supercomputers, and — via Android — over 3 billion mobile devices.

---

## Academic Integrity

All written content in the project report is original work. Scripts were written, tested, and documented by the student. No code was copied from the internet without attribution and understanding.

---

*Open Source Software Course | VIT | 2025–2026*
