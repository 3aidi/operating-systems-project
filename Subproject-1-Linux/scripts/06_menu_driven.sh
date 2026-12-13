#!/bin/bash

# Section 4.6: Menu Controller

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Display the menu
print_menu() {
    echo "===================================="
    echo "       LINUX ADMINISTRATION MENU"
    echo "===================================="
    echo "1. Directory and File Management"
    echo "2. Searching and Text Processing"
    echo "3. Permissions and User/Group Management"
    echo "4. System Information Report"
    echo "5. Automated Backup"
    echo "0. Exit"
    echo "===================================="
}

# Run the selected script using a positional argument
run_script() {
    SCRIPT="$SCRIPT_DIR/$1"

    if [ -f "$SCRIPT" ]; then
        if bash "$SCRIPT"; then
            echo "SUCCESS: Script completed."
        else
            echo "FAILED: Script returned an error."
        fi
    else
        echo "ERROR: Script not found."
    fi
}

# Main menu loop
while true
do
    print_menu
    read -r -p "Enter your choice: " CHOICE

    case "$CHOICE" in
        1) run_script "01_directory_management.sh" ;;
        2) run_script "02_search_text_processing.sh" ;;
        3) run_script "03_permissions_user_group.sh" ;;
        4) run_script "04_system_information.sh" ;;
        5) run_script "05_backup_automation.sh" ;;
        0)
            echo "Goodbye!"
            break
            ;;
        *)
            echo "Invalid choice. Enter a number from 0 to 5."
            ;;
    esac
done
