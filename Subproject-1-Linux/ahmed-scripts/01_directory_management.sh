
#!/bin/bash

# Section 4.1: Directory and File Management

PROJECT_DIR="$HOME/lab_project"

echo "===================================="
echo "   DIRECTORY AND FILE MANAGEMENT"
echo "===================================="

# 1. Create the main directory and subdirectories

mkdir -p "$PROJECT_DIR"/{docs,src,data,backup}

echo "Directories created or already exist."


# 2. Move to the project directory

cd "$PROJECT_DIR" || exit 1

echo
echo "Current working directory:"
pwd


# 3. Create sample files

echo
echo "Creating sample files..."

if [ ! -f "docs/notes.txt" ]; then
    cat > docs/notes.txt << 'EOF'
Linux is an operating system.
Bash is used for automation.
Linux supports many commands.
EOF
    echo "notes.txt created."
else
    echo "notes.txt already exists."
fi


if [ ! -f "docs/readme.txt" ]; then
    echo "Welcome to the Linux project." > docs/readme.txt
    echo "readme.txt created."
else
    echo "readme.txt already exists."
fi


if [ ! -f "src/program.c" ]; then
    cat > src/program.c << 'EOF'
#include <stdio.h>

int main() {
    printf("Hello Linux\n");
    return 0;
}
EOF
    echo "program.c created."
else
    echo "program.c already exists."
fi


# 4. Copy files using absolute and relative paths

echo
echo "Copying files..."

# Absolute path

if [ -f "$PROJECT_DIR/docs/notes.txt" ] && [ ! -f "$PROJECT_DIR/backup/notes_copy.txt" ]; then
    cp "$PROJECT_DIR/docs/notes.txt" "$PROJECT_DIR/backup/notes_copy.txt"
    echo "File copied using absolute paths."
else
    echo "Absolute copy skipped."
fi

# Relative path

if [ -f "docs/readme.txt" ] && [ ! -f "backup/readme_copy.txt" ]; then
    cp "docs/readme.txt" "backup/readme_copy.txt"
    echo "File copied using relative paths."
else
    echo "Relative copy skipped."
fi


# 5. Move a file

echo
echo "Moving a file..."

if [ -f "docs/readme.txt" ] && [ ! -f "data/readme.txt" ]; then
    mv "docs/readme.txt" "data/readme.txt"
    echo "File moved successfully."
else
    echo "Move skipped."
fi


# 6. Rename a file

echo
echo "Renaming a file..."

if [ -f "docs/notes.txt" ] && [ ! -f "docs/notes_renamed.txt" ]; then
    mv "docs/notes.txt" "docs/notes_renamed.txt"
    echo "File renamed successfully."
else
    echo "Rename skipped."
fi


# 7. Display directory structure

echo
echo "Directory structure:"

if command -v tree > /dev/null 2>&1; then
    tree "$PROJECT_DIR"
else
    ls -R "$PROJECT_DIR"
fi


# 8. Remove designated test files

echo
echo "Removing test files..."

if [ -f "backup/notes_copy.txt" ]; then
    rm "backup/notes_copy.txt"
    echo "Test file notes_copy.txt removed successfully."
else
    echo "Test file not found."
fi

echo "Test file removal completed."


# 9. Display final directory structure

echo
echo "Final directory structure:"

ls -R "$PROJECT_DIR"

echo
echo "Directory management completed!"

