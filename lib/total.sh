#!/bin/bash

# Calculate total expenses
total_expenses() {
    local script_dir
    local file
    local total=0
    local id
    local amount

    script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
    file="$script_dir/data/expense.csv"

    if [[ ! -f "$file" ]]; then
        echo "Error: Expense data file not found."
        return 1
    fi

    while IFS=, read -r id _ amount _ _; do
        [[ "${id,,}" == "id" ]] && continue
        [[ -z "$id" ]] && continue

        if [[ ! "$amount" =~ ^[0-9]+$ ]] || [[ ${#amount} -gt 12 ]]; then
            echo "Warning: Skipping invalid amount for expense ID $id." >&2
            continue
        fi

        total=$((total + amount))

    done < "$file"

    echo "Total expenses: $total XAF"
}