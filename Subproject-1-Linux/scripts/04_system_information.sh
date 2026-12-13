#!/bin/bash

# Section 4.4: System Information Report

PROJECT_DIR="$HOME/lab_project"

echo "===================================="
echo "   SYSTEM INFORMATION REPORT"
echo "===================================="

# 1. Prepare the project

mkdir -p "$PROJECT_DIR"/reports
cd "$PROJECT_DIR" || exit 1


echo "--- User ---" > reports/system_report.txt
whoami >> reports/system_report.txt

echo "--- Date and Time ---" >> reports/system_report.txt
date >> reports/system_report.txt

echo "--- Hostname ---" >> reports/system_report.txt
hostname >> reports/system_report.txt

echo "--- Current Directory ---" >> reports/system_report.txt
pwd >> reports/system_report.txt

echo "--- Disk Space ---" >> reports/system_report.txt
df -h >> reports/system_report.txt

echo "--- Memory ---" >> reports/system_report.txt
free -h >> reports/system_report.txt

echo "--- Running Processes ---" >> reports/system_report.txt
ps >> reports/system_report.txt

cat reports/system_report.txt