#!/bin/bash

# Section 4.4: System Information Report

PROJECT_DIR="$HOME/lab_project"

echo "===================================="
echo "   SYSTEM INFORMATION REPORT"
echo "===================================="

# 1. Prepare the project

mkdir -p "$PROJECT_DIR"/reports
cd "$PROJECT_DIR" || exit 1


# 2. User, host and date

echo "--- The user you are logged in as ---" > reports/system_report.txt
whoami >> reports/system_report.txt 2>&1

echo "--- The name of this computer ---" >> reports/system_report.txt
hostname >> reports/system_report.txt 2>&1

echo "--- The folder you are working in right now ---" >> reports/system_report.txt
pwd >> reports/system_report.txt 2>&1

echo "--- The current date and time ---" >> reports/system_report.txt
date >> reports/system_report.txt 2>&1


# 3. System and uptime

echo "--- The system name, kernel version and processor type ---" >> reports/system_report.txt
uname -a >> reports/system_report.txt 2>&1

echo "--- How long the system has been running, and its load ---" >> reports/system_report.txt
uptime >> reports/system_report.txt 2>&1


# 4. Disk space

echo "--- Total, used and free disk space of each file system ---" >> reports/system_report.txt
df -h >> reports/system_report.txt 2>&1


# 5. Memory

echo "--- Total, used and free memory (RAM and swap) ---" >> reports/system_report.txt
free -h >> reports/system_report.txt 2>&1


# 6. Processes

echo "--- The processes running in this terminal ---" >> reports/system_report.txt
ps >> reports/system_report.txt 2>&1

echo "--- The first 10 processes running on the whole system ---" >> reports/system_report.txt
ps aux | head -n 10 >> reports/system_report.txt 2>&1


# 7. Show the report

cat reports/system_report.txt
