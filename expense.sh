#!/bin/bash

# shellcheck disable=SC1091
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/lib/add.sh"
source "$SCRIPT_DIR/lib/list.sh"
source "$SCRIPT_DIR/lib/delete.sh"
source "$SCRIPT_DIR/lib/total.sh"
source "$SCRIPT_DIR/lib/month.sh"
source "$SCRIPT_DIR/lib/help.sh"

command="${1:-}"

case "$command" in
    add)
        if [[ $# -lt 3 || $# -gt 4 ]]; then
            echo "Usage: ./expense.sh add AMOUNT CATEGORY [NOTE]"
            exit 1
        fi
        add_expense "$2" "$3" "${4:-}"
        ;;
    list)
        if [[ $# -ne 1 ]]; then
            echo "Error: The list command does not accept additional arguments."
            exit 1
        fi
        list_expenses
        ;;
    delete)
        if [[ $# -ne 2 ]]; then
            echo "Usage: ./expense.sh delete ID"
            exit 1
        fi
        delete_expense "$2"
        ;;
    total)
        if [[ $# -ne 1 ]]; then
            echo "Error: The total command does not accept additional arguments."
            exit 1
        fi
        total_expenses
        ;;
    month)
        if [[ $# -ne 1 ]]; then
            echo "Error: The month command does not accept additional arguments."
            exit 1
        fi
        monthly_expenses
        ;;
    help)
        if [[ $# -ne 1 ]]; then
            echo "Error: The help command does not accept additional arguments."
            exit 1
        fi
        show_help
        ;;
    *)
        echo "Usage: ./expense.sh {add|list|delete|total|month|help}"
        exit 1
        ;;
esac