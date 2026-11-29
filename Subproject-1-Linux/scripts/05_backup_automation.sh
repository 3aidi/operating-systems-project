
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

mkdir -p "$PROJECT_DIR"/{source_data/docs,backups,reports}
cd "$PROJECT_DIR" || exit 1

[ -f source_data/notes.txt ] || cat > source_data/notes.txt << 'EOF'
Linux is an operating system.
Bash is used for automation.
EOF

[ -f source_data/report.txt ] || cat > source_data/report.txt << 'EOF'
Monthly report: all systems are working.
EOF

[ -f source_data/docs/readme.txt ] || cat > source_data/docs/readme.txt << 'EOF'
Welcome to the backup project.
EOF


# 2. Handle a missing source directory

echo "--- Check missing source directory ---" > reports/backup_report.txt

MISSING_DIR="$PROJECT_DIR/no_such_folder"

if [ ! -d "$MISSING_DIR" ]; then
    echo "FAILED: source directory not found: $MISSING_DIR" >> reports/backup_report.txt
fi


# 3. Create a date-based backup

echo "--- Create a backup of source_data ---" >> reports/backup_report.txt

if [ ! -d "$SOURCE_DIR" ]; then
    echo "FAILED: source directory not found: $SOURCE_DIR" >> reports/backup_report.txt
    cat reports/backup_report.txt
    exit 1
fi

if tar -czf "$BACKUP_FILE" -C "$PROJECT_DIR" source_data >> reports/backup_report.txt 2>&1; then
    echo "SUCCESS: backup created: $BACKUP_FILE" >> reports/backup_report.txt
else
    echo "FAILED: the backup could not be created." >> reports/backup_report.txt
    cat reports/backup_report.txt
    exit 1
fi


# 4. Verify the backup contents

echo "--- Files inside the backup ---" >> reports/backup_report.txt
tar -tzf "$BACKUP_FILE" >> reports/backup_report.txt 2>&1


# 5. Delete two files to simulate data loss

echo "--- Delete notes.txt and docs/readme.txt ---" >> reports/backup_report.txt

rm source_data/notes.txt source_data/docs/readme.txt >> reports/backup_report.txt 2>&1

echo "--- Remaining source files ---" >> reports/backup_report.txt
find source_data -type f >> reports/backup_report.txt 2>&1


# 6. Restore only the deleted files

echo "--- Restore selected files from the backup ---" >> reports/backup_report.txt

if tar -xzf "$BACKUP_FILE" -C "$PROJECT_DIR" source_data/notes.txt source_data/docs/readme.txt >> reports/backup_report.txt 2>&1; then
    echo "SUCCESS: the files were restored." >> reports/backup_report.txt
else
    echo "FAILED: the files could not be restored." >> reports/backup_report.txt
fi

echo "--- Files after restoration ---" >> reports/backup_report.txt
find source_data -type f >> reports/backup_report.txt 2>&1


# 7. Display all available backups

echo "--- All backups ---" >> reports/backup_report.txt
ls -lh backups >> reports/backup_report.txt 2>&1


# 8. Display the report

cat reports/backup_report.txt
