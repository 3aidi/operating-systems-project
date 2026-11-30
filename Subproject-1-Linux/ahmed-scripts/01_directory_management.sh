#!/bin/bash

MAIN_DIR="project_files"

if [ -d "$MAIN_DIR" ]; then
    echo "Directory $MAIN_DIR already exists"
else
    mkdir "$MAIN_DIR"
    echo "Directory $MAIN_DIR created"
fi


mkdir -p "$MAIN_DIR/docs" "$MAIN_DIR/images" "$MAIN_DIR/data"
echo "Subdirectories ready"


# --- Create sample files ---
echo "This is a notes file" > "$MAIN_DIR/docs/notes.txt"
echo "Hello from report" > "$MAIN_DIR/docs/report.txt"
echo "id,name" > "$MAIN_DIR/data/students.csv"
touch "$MAIN_DIR/images/logo.png"
echo "Sample files created"

# --- Copy, move, rename ---

if [ -f "$MAIN_DIR/docs/notes.txt" ] && [ ! -f "$MAIN_DIR/data/notes_copy.txt" ]; then
    cp "$MAIN_DIR/docs/notes.txt" "$MAIN_DIR/data/notes_copy.txt"
    if [ $? -eq 0 ]; then
        echo "File copied successfully"
    else
        echo "File copy failed"
    fi
else
    echo "Copy skipped (source missing or destination exists)"
fi



if [ -f "$MAIN_DIR/docs/report.txt" ] && [ ! -f "$MAIN_DIR/data/report.txt" ]; then
    mv "$MAIN_DIR/docs/report.txt" "$MAIN_DIR/data/report.txt"
    if [ $? -eq 0 ]; then
        echo "File moved successfully"
    else
        echo "File move failed"
    fi
else
    echo "Move skipped (source missing or destination exists)"
fi



if [ -f "$MAIN_DIR/images/logo.png" ] && [ ! -f "$MAIN_DIR/images/company_logo.png" ]; then
    mv "$MAIN_DIR/images/logo.png" "$MAIN_DIR/images/company_logo.png"
    if [ $? -eq 0 ]; then
        echo "File renamed successfully"
    else
        echo "File rename failed"
    fi
else
    echo "Rename skipped (source missing or destination exists)"
fi



# --- Show structure ---
echo "Current structure:"
ls -R "$MAIN_DIR"

# --- Remove test file ---
rm -i "$MAIN_DIR/data/notes_copy.txt"
echo "Test file removal step finished"


# --- Absolute vs Relative path ---
echo "Relative path: $MAIN_DIR/docs/notes.txt"
echo "Absolute path: $(realpath "$MAIN_DIR/docs/notes.txt")"
cat "$MAIN_DIR/docs/notes.txt"
