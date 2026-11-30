#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_01="$SCRIPT_DIR/01_directory_management.sh"
SCRIPT_02="$SCRIPT_DIR/02_search_text_processing.sh"
SCRIPT_03="$SCRIPT_DIR/03_permissions_user_group.sh"
SCRIPT_04="$SCRIPT_DIR/04_system_information.sh"
SCRIPT_05="$SCRIPT_DIR/05_backup_automation.sh"

# stores all scripts and their labels

SCRIPTS=("$SCRIPT_01" "$SCRIPT_02" "$SCRIPT_03" "$SCRIPT_04" "$SCRIPT_05")

LABELS=(
    "Directory and File Management"
    "Searching and Text Processing"
    "Permissions and User/Group Management"
    "System Information Report"
    "Automated Backup"
)


# ==================== Functions ====================

print_banner() {
    echo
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


# run_script — Executes a single script by its menu number

run_script() {
    local CHOICE="$1"

    local INDEX=$(( CHOICE - 1 ))
    local TARGET="${SCRIPTS[$INDEX]}"
    local LABEL="${LABELS[$INDEX]}"

    echo
    echo "------------------------------------"
    echo "  Running: $LABEL"
    echo "------------------------------------"

    # Check that the script file exists

    if [ ! -f "$TARGET" ]; then
        echo "ERROR: Script not found — $TARGET"
        echo "Cannot run this option. Please verify the script files."
        return 1
    fi

    # Execute the script and check the exit status

    echo
    if bash "$TARGET"; then
        echo
        echo "SUCCESS: $LABEL completed."
    else
        local STATUS=$?
        echo
        echo "FAILED: $LABEL (exit status: $STATUS)."
        return "$STATUS"
    fi
}


# ==================== Banner ====================

echo "===================================="
echo "   SECTION 4.6 — MENU CONTROLLER"
echo "===================================="


# ==================== Main Menu Loop ====================

while true
do
    # Display the menu

    print_banner

    # Read the user's choice

    read -r -p "Enter your choice: " CHOICE || break

    # Handle the selection

    case "$CHOICE" in
        1)
            run_script 1
            ;;
        2)
            run_script 2
            ;;
        3)
            run_script 3
            ;;
        4)
            run_script 4
            ;;
        5)
            run_script 5
            ;;
        0)
            echo
            echo "Exiting the program. Goodbye!"
            break
            ;;
        *)
            echo
            echo "ERROR: Invalid choice '$CHOICE'. Please enter a number from 0 to 5."
            ;;
    esac
done

echo "Program finished."
