#!/bin/bash

monthly_expenses() {
    local script_dir
    local file
    local current_month
    local total=0
    local id date amount category
    local has_expenses=0
    local -A category_totals=()

    script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
    file="$script_dir/data/expense.csv"

    current_month=$(date +%Y-%m)

    if [[ ! -f "$file" ]]; then
        echo "Your expense tracker is empty."
        echo "Total: 0 XAF"
        return 0
    fi

    while IFS=, read -r id date amount category _ || [[ -n "$id$date$amount$category" ]]; do
        [[ "${id,,}" == "id" ]] && continue
        [[ -z "$id" ]] && continue

        has_expenses=1

        if [[ "$date" == "$current_month"* ]]; then
            amount="${amount#"${amount%%[![:space:]]*}"}"
            amount="${amount%"${amount##*[![:space:]]}"}"

            if [[ ! "$amount" =~ ^[0-9]+$ ]] || [[ ${#amount} -gt 12 ]]; then
                echo "Warning: Skipping invalid amount for expense ID $id." >&2
                continue
            fi

            total=$((total + amount))

            category="${category:-Uncategorized}"
            category="${category,,}"

            category_totals["$category"]=$(( ${category_totals["$category"]:-0} + amount ))
        fi

    done < "$file"

    if [[ "$has_expenses" -eq 0 ]]; then
        echo "Your expense tracker is empty."
        echo "Total: 0 XAF"
        return 0
    fi

    echo "Monthly Expense Report - $(date +%B\ %Y)"
    echo ""
    echo "Expenses by category:"

    if [[ ${#category_totals[@]} -eq 0 ]]; then
        echo "No expenses recorded for this month."
    else
        for category in "${!category_totals[@]}"; do
            printf "  %-15s %s XAF\n" "$category:" "${category_totals[$category]}"
        done
    fi

    echo "------------------------------"
    echo "Total: $total XAF"
}
