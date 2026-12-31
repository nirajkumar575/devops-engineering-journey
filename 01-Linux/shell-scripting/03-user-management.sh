
#!/bin/bash

set -Eeuo pipefail

# Check root permission
if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Please run this script using sudo."
    exit 1
fi

echo "================================"
echo "       USER MANAGEMENT"
echo "================================"

echo "1. Create User"
echo "2. Delete User"
echo "3. List Users"
echo "4. Exit"

read -rp "Enter your choice: " choice

case "$choice" in

    1)
        read -rp "Enter username: " username

        if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*[$]?$ ]]; then
            echo "ERROR: Invalid username."
            exit 1
        fi

        if id "$username" &>/dev/null; then
            echo "User already exists."
        else
            useradd -m "$username"
            echo "User created successfully."
            passwd "$username"
        fi
        ;;

    2)
        read -rp "Enter username to delete: " username

        if [[ "$username" == "root" || "$username" == "codespace" ]]; then
            echo "ERROR: Protected account cannot be deleted."
        elif id "$username" &>/dev/null; then
            userdel "$username"
            echo "User deleted successfully."
        else
            echo "User does not exist."
        fi
        ;;

    3)
        echo "Existing Linux users:"
        cut -d: -f1 /etc/passwd
        ;;

    4)
        echo "Exiting User Management."
        exit 0
        ;;

    *)
        echo "Invalid choice. Please try again."
        exit 1
        ;;
esac
