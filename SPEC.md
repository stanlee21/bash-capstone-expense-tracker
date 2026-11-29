# Personal Expense Tracker: Specification

## In One Sentence

The Personal Expense Tracker is a Bash command-line application that helps users record, manage, and analyse personal expenses to understand where their money goes.

## Who Will Use It, and When?

The application is designed for individuals who want to track their daily spending directly from the terminal.

Users can record expenses whenever they buy something or pay a bill, review their spending history, remove incorrect records, and monitor their monthly spending by category.

## Commands

The application is launched through `expense.sh`.

### Help Command

```bash
./expense.sh help
```

Expected output:

```text
Expense Tracker - Help

Usage:
  ./expense.sh [command]

Available commands:
  add       Add a new expense
  list      Display all expenses
  delete    Delete an expense
  total     Display total expenses
  month     Display the current month's expense report
  help      Display this help message
```

### Add Command

Adds a new expense using an amount, category, and optional note.

```bash
./expense.sh add 1500 Transport "Moto"
```

Example success message:

```text
Success: Added 1500 XAF to Transport (ID: GENERATED_ID)
```

The application generates a unique expense ID and records the current date and time.

The amount must be a positive whole number greater than zero, without leading zeroes, and must not exceed 12 digits. Categories and notes must not contain commas because records are stored as CSV.

### List Command

Displays all recorded expenses in aligned columns.

```bash
./expense.sh list
```

Example output:

```text
ID              Date        Amount  Category   Note
20261106141025  2026-11-06  1500    Food       Lunch
20261107121530  2026-11-07  3000    Transport  Taxi fare
20261108103045  2026-11-08  5000    Shopping   Groceries
```

If the expense file is empty or contains only its header, the application displays:

```text
Your expense tracker is empty.
```

### Delete Command

Removes an expense using its unique ID.

```bash
./expense.sh delete 6678
```

Example success message:

```text
Success: Deleted expense ID 6678
```

The application checks whether the ID exists before deleting the corresponding record.

### Total Command

Calculates the total amount spent across all recorded expenses.

```bash
./expense.sh total
```

Example output:

```text
Total expenses: 2200 XAF
```

Invalid numeric records are skipped with a warning.

### Month Command

Displays an expense report for the current month, grouping spending by category.

```bash
./expense.sh month
```

Example output:

```text
Monthly Expense Report - November 2026

Expenses by category:
  food:           1500 XAF
  transport:      3000 XAF
  shopping:       5000 XAF
------------------------------
Total: 9500 XAF
```

Category names are normalised to lowercase for grouping.

### Command Argument Validation

Commands reject missing required arguments and unexpected additional arguments.

For example:

```bash
./expense.sh total extra
```

Displays:

```text
Error: The total command does not accept additional arguments.
```

## Data Storage

Expense records are stored locally in:

```text
data/expense.csv
```

The file uses comma-separated values with the following header:

```csv
id,date,amount,category,note
```

Each record contains:

| Field | Description |
| --- | --- |
| id | Unique expense identifier |
| date | Date and time the expense was recorded |
| amount | Expense amount in XAF |
| category | Expense category |
| note | Optional expense description |

A sample dataset is provided in:

```text
data/expense.example.csv
```

Example:

```csv
ID,Date,Amount,Category,Note
20261106141025,2026-11-06,1500,Food,Lunch
20261107121530,2026-11-07,3000,Transport,Taxi fare
20261108103045,2026-11-08,5000,Shopping,Groceries
```

Personal expense data is excluded from Git tracking through `.gitignore`.

## Errors and Validation

The application handles the following situations:

- **Missing amount or category:** Displays an error and an example of the correct add command.
- **Invalid amount:** Rejects zero, negative, decimal, non-numeric, and leading-zero amounts.
- **Amount exceeding 12 digits:** Displays an error explaining the maximum allowed length.
- **Commas in category or note:** Rejects the input because commas are used as CSV separators.
- **Missing delete ID:** Displays an error and an example of the correct delete command.
- **Invalid delete ID:** Rejects non-numeric IDs.
- **Non-existent delete ID:** Displays an error when the requested ID cannot be found.
- **Missing expense data file:** Displays an error when a command requiring the file cannot find it.
- **Empty expense file:** Displays an appropriate empty-state message when listing expenses.
- **Invalid amounts in stored records:** Total and monthly calculations skip invalid amounts and display a warning.
- **Unexpected command arguments:** Displays an error or usage instructions when commands receive additional arguments.
