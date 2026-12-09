# Personal Expense Tracker

A lightweight command-line application built with Bash for recording, managing, and analysing personal expenses directly from the terminal.

## Overview

The Personal Expense Tracker helps users keep track of their daily spending, understand where their money goes, and monitor expenses by category over time.

Users can manage their expenses through simple terminal commands, with records stored locally in a CSV file.

The project demonstrates practical Bash scripting skills, including command-line argument handling, file management, input validation, text processing, and data analysis.

## Features

- **Add Expenses:** Record expenses with an amount, category, and optional note.
- **List Expenses:** Display recorded expenses in aligned columns.
- **Delete Expenses:** Remove an expense using its unique ID.
- **All-Time Total:** Calculate the total amount spent across recorded expenses.
- **Monthly Summary:** View spending totals grouped by category for the current month.
- **Help:** Display available commands and usage instructions.
- **Input Validation:** Reject invalid amounts and inappropriate command arguments.
- **Persistent Storage:** Save expense records locally in CSV format.
- **Data Protection:** Exclude the personal expense data file from Git tracking.

## Project Structure

```text
expense-tracker/
├── data/
│   ├── expense.csv
│   └── expense.example.csv
├── lib/
│   ├── add.sh
│   ├── delete.sh
│   ├── help.sh
│   ├── list.sh
│   ├── month.sh
│   └── total.sh
├── expense.sh
├── README.md
├── SPEC.md
└── .gitignore
```

- `expense.sh` is the main entry point for the application.
- `lib/` contains the functions used by the application commands.
- `data/expense.csv` stores personal expense records locally.
- `data/expense.example.csv` provides sample expense data.
- `.gitignore` prevents personal expense records from being committed.

## Requirements

- Linux operating system
- Bash
- Standard Unix utilities, including `awk`, `date`, `column`, and `wc`

## Installation

Clone the repository:

```bash
git clone https://github.com/stanlee21/bash-capstone-expense-tracker.git
```

Navigate into the project directory:

```bash
cd bash-capstone-expense-tracker
```

Make the main script executable:

```bash
chmod +x expense.sh
```

Run the application:

```bash
./expense.sh help
```

## Screenshots

### Help Menu

![Help Menu](assets/images/help.png)

### Add Expense

![Add Expense](assets/images/add.png)

### List Expenses

![List Expenses](assets/images/list.png)

### Monthly Expense Report

![Monthly Expense Report](assets/images/month.png)

### Total Expenses

![Total Expenses](assets/images/total.png)

## Usage

The application follows this command structure:

```bash
./expense.sh COMMAND [ARGUMENTS]
```

### Available Commands

**Add an expense**

```bash
./expense.sh add 2500 Food "Lunch"
```

Adds an expense of 2,500 XAF under the Food category with the note "Lunch".

The note is optional:

```bash
./expense.sh add 1500 Transport
```

**List all expenses**

```bash
./expense.sh list
```

Displays all recorded expenses in aligned columns.

**Delete an expense**

```bash
./expense.sh delete 179397420012345
```

Replace the example ID with the actual ID of an existing expense. You can find expense IDs using the list command.

**View total spending**

```bash
./expense.sh total
```

Calculates the total amount spent across all recorded expenses.

**View monthly spending**

```bash
./expense.sh month
```

Displays a report for the current month, grouped by expense category.

**Display help**

```bash
./expense.sh help
```

Displays available commands and usage examples.

## Data Storage

Expense records are stored in:

```text
data/expense.csv
```

The CSV file uses the following columns:

| Column | Description |
| --- | --- |
| ID | Unique numeric expense identifier |
| date | Date and time the expense was recorded (`YYYY-MM-DD HH:MM`) |
| amount | Expense amount in XAF |
| category | Expense category |
| note | Optional description |

A sample file is provided at `data/expense.example.csv`.

To start with the sample records, copy the example file:

```bash
cp data/expense.example.csv data/expense.csv
```

Personal expense records are excluded from Git tracking through `.gitignore`.

## Testing

The application can be tested by:

- Adding expenses with valid and invalid amounts.
- Checking that expenses are displayed correctly.
- Deleting an existing expense using its ID.
- Verifying all-time and monthly totals.
- Testing an empty expense file.
- Testing categories and notes containing spaces.
- Running commands with missing or additional arguments.
- Running the application from outside the project directory.
- Testing missing expense files and CSV records without a trailing newline.

## Learning Objectives

This project demonstrates practical Bash scripting concepts, including:

- Shell functions and subcommands
- Command-line argument handling
- Conditional statements and loops
- Input validation and error handling
- File reading and writing
- Text processing with `awk`
- Data aggregation and calculations
- Date handling and monthly filtering

## Project Status

Capstone project implementation with core expense-tracking features completed.

The application is designed as a practical demonstration of Bash scripting, command-line tools, and local CSV-based data management.
