#!/bin/bash

# Calculate total expenses
total_expenses() {
    local script_dir
    local file
    local total=0
    local id
    local amount
    local has_expenses=0

    script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
    file="$script_dir/data/expense.csv"

    if [[ ! -f "$file" ]]; then
        echo "Your expense tracker is empty."
        echo "Total expenses: 0 XAF"
        return 0
    fi

    while IFS=, read -r id _ amount _ _ || [[ -n "$id" ]]; do
        [[ "${id,,}" == "id" ]] && continue
        [[ -z "$id" ]] && continue

        has_expenses=1

        amount="${amount#"${amount%%[![:space:]]*}"}"
        amount="${amount%"${amount##*[![:space:]]}"}"

        if [[ ! "$amount" =~ ^[0-9]+$ ]] || [[ ${#amount} -gt 12 ]]; then
            echo "Warning: Skipping invalid amount for expense ID $id." >&2
            continue
        fi

        total=$((total + amount))

    done < "$file"

    if [[ "$has_expenses" -eq 0 ]]; then
        echo "Your expense tracker is empty."
        echo "Total expenses: 0 XAF"
        return 0
    fi

    echo "Total expenses: $total XAF"
}
