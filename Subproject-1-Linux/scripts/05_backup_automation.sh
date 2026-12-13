#!/bin/bash

# Section 4.5: Automated Backup

PROJECT_DIR="$HOME/lab_project"
SOURCE_DIR="$PROJECT_DIR/source_data"
BACKUP_DIR="$PROJECT_DIR/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

echo "===================================="
echo "        AUTOMATED BACKUP"
echo "===================================="

# 1. Prepare the project and test directory

mkdir -p "$SOURCE_DIR/docs" "$BACKUP_DIR" "$PROJECT_DIR/reports"
cd "$PROJECT_DIR" || exit 1

echo "Test file" > source_data/notes.txt
echo "Test report" > source_data/report.txt
echo "Readme file" > source_data/docs/readme.txt

# 2. Handle a missing source directory

echo "--- Check missing source directory ---" > reports/backup_report.txt

if [ ! -d "$SOURCE_DIR" ]; then
    echo "FAILED: Source directory not found." >> reports/backup_report.txt
    exit 1
fi

# 3. Create a date-based backup

echo "--- Create backup ---" >> reports/backup_report.txt

if tar -czf "$BACKUP_FILE" source_data; then
    echo "SUCCESS: Backup created: $BACKUP_FILE" >> reports/backup_report.txt
else
    echo "FAILED: Backup could not be created." >> reports/backup_report.txt
    exit 1
fi

# 4. List  backup  contents

echo "--- Backup contents ---" >> reports/backup_report.txt
tar -tzf "$BACKUP_FILE" >> reports/backup_report.txt

# 5. Delete files to simulate data loss

echo "--- Delete files ---" >> reports/backup_report.txt
rm source_data/notes.txt source_data/docs/readme.txt

# 6. Restore selected files

echo "--- Restore selected files ---" >> reports/backup_report.txt

if tar -xzf "$BACKUP_FILE" source_data/notes.txt source_data/docs/readme.txt; then
    echo "SUCCESS: Files restored." >> reports/backup_report.txt
else
    echo "FAILED: Restore failed." >> reports/backup_report.txt
fi

# 7. Show the report

cat reports/backup_report.txt
