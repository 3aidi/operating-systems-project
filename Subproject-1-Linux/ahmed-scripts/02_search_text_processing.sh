#!/bin/bash

# Section 4.2: Searching and Text Processing

# --- Settings ---
SEARCH_DIR="project_files"                # folder to search in
KEYWORD="notes"                           # word to look for inside files
WORDS_FILE="$SEARCH_DIR/data/words.txt"   # test file with repeated words
REPORT_FILE="search_report.txt"           # report output file

echo "Searching in: $SEARCH_DIR"

# --- 0. Prepare test data if missing ---
mkdir -p "$SEARCH_DIR/data"

if [ ! -f "$WORDS_FILE" ]; then
    cat > "$WORDS_FILE" << 'EOF'
banana
apple
cherry
apple
banana
apple
date
EOF
    echo "words.txt created."
else
    echo "words.txt already exists."
fi

# --- 1. Search by file name (find) ---
echo
echo "--- Files ending with .txt ---"
find "$SEARCH_DIR" -name "*.txt"

# --- 2. Search inside file content (grep) ---
echo
echo "--- Lines containing '$KEYWORD' ---"
grep -rn "$KEYWORD" "$SEARCH_DIR" --include="*.txt"

# --- 3. Count matching files (find + wc) ---
echo
echo "--- Number of .txt files ---"
find "$SEARCH_DIR" -name "*.txt" | wc -l

# --- 4. Inspect a file (head and tail) ---
echo
echo "--- First 3 lines (head) ---"
head -n 3 "$WORDS_FILE"

echo
echo "--- Last 3 lines (tail) ---"
tail -n 3 "$WORDS_FILE"

# --- 5. Sort and remove duplicates (sort + uniq) ---
echo
echo "--- Sorted lines (sort) ---"
sort "$WORDS_FILE"

echo
echo "--- Unique words (sort | uniq) ---"
sort "$WORDS_FILE" | uniq

echo
echo "--- How many times each word appears (sort | uniq -c) ---"
sort "$WORDS_FILE" | uniq -c

# --- 6. Save results to a report file ---
echo
echo "Saving report to: $REPORT_FILE"

# > creates the file (overwrites old content)
echo "Search Report - $(date)" > "$REPORT_FILE"

# >> appends to the end of the file
echo "" >> "$REPORT_FILE"
echo "TXT files found:" >> "$REPORT_FILE"
find "$SEARCH_DIR" -name "*.txt" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "Number of TXT files: $(find "$SEARCH_DIR" -name "*.txt" | wc -l)" >> "$REPORT_FILE"
echo "Lines containing '$KEYWORD': $(grep -r "$KEYWORD" "$SEARCH_DIR" --include="*.txt" | wc -l)" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "First 3 words (head):" >> "$REPORT_FILE"
head -n 3 "$WORDS_FILE" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "Last 3 words (tail):" >> "$REPORT_FILE"
tail -n 3 "$WORDS_FILE" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "Word frequency (sort | uniq -c):" >> "$REPORT_FILE"
sort "$WORDS_FILE" | uniq -c >> "$REPORT_FILE"

echo "Report saved."
