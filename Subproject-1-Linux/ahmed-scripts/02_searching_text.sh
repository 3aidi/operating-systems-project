#!/bin/bash

# Section 4.2: Searching and Text Processing

PROJECT_DIR="$HOME/lab_project"

echo "===================================="
echo "   SEARCHING AND TEXT PROCESSING"
echo "===================================="

# 1. Prepare the project and sample files

mkdir -p "$PROJECT_DIR"/{docs,src,data,logs,reports}
cd "$PROJECT_DIR" || exit 1

[ -f docs/linux.txt ] || cat > docs/linux.txt << 'EOF'
Linux is an operating system.
Bash is used for automation.
TODO: practice grep and find.
EOF

[ -f src/program.c ] || cat > src/program.c << 'EOF'
#include <stdio.h>

int main() {
    // TODO: add more features
    printf("Hello Linux\n");
    return 0;
}
EOF

[ -f data/words.txt ] || cat > data/words.txt << 'EOF'
linux
bash
kernel
linux
shell
bash
linux
grep
find
shell
linux
EOF

[ -f logs/app.log ] || cat > logs/app.log << 'EOF'
2026-11-01 10:00:01 INFO Server started
2026-11-01 10:00:05 WARNING Disk usage at 80%
2026-11-01 10:01:12 ERROR Database connection failed
2026-11-01 10:02:30 INFO User logged in
2026-11-01 10:03:45 ERROR File not found
2026-11-01 10:04:10 INFO User logged out
2026-11-01 10:05:00 WARNING Memory usage high
2026-11-01 10:06:22 INFO Backup completed
EOF

# 2. find (search by name or extension)

echo "--- Files ending with .txt ---" > reports/report.txt
find docs src data logs -name "*.txt" >> reports/report.txt

echo "--- Files ending with .c ---" >> reports/report.txt
find docs src data logs -name "*.c" >> reports/report.txt

# 3. grep (search for a word) - case-insensitive with -i

echo "--- Lines that contain ERROR (case-insensitive) ---" >> reports/report.txt
grep -i "ERROR" logs/app.log >> reports/report.txt

echo "--- Lines that contain TODO (case-insensitive) ---" >> reports/report.txt
grep -ri "TODO" docs src >> reports/report.txt

# 4. head, tail, sort, uniq, wc

echo "--- First 2 lines of app.log ---" >> reports/report.txt
head -n 2 logs/app.log >> reports/report.txt

echo "--- Last 2 lines of app.log ---" >> reports/report.txt
tail -n 2 logs/app.log >> reports/report.txt

echo "--- How many times each word appears ---" >> reports/report.txt
sort data/words.txt | uniq -c >> reports/report.txt

echo "--- Number of lines in words.txt ---" >> reports/report.txt
wc -l data/words.txt >> reports/report.txt

# 5. Count matches (-ci = count, ignore case)

TXT_FILES=$(find docs src data logs -name "*.txt" | wc -l)
C_FILES=$(find docs src data logs -name "*.c" | wc -l)
ERROR_LINES=$(grep -ci "ERROR" logs/app.log)
WARNING_LINES=$(grep -ci "WARNING" logs/app.log)
TODO_FILES=$(grep -rli "TODO" docs src | wc -l)

# No quotes around EOF here, so $TXT_FILES and the others are replaced by their values
cat >> reports/report.txt << EOF
--- COUNTS ---
Number of .txt files      : $TXT_FILES
Number of .c files        : $C_FILES
Number of ERROR lines     : $ERROR_LINES
Number of WARNING lines   : $WARNING_LINES
Number of files with TODO : $TODO_FILES
EOF

# 6. Save selected output in another report file

grep -i "ERROR" logs/app.log > reports/errors.txt

# 7. Show the report

cat reports/report.txt
