# Welcome Letter PDF Renamer

A lightweight PowerShell script (`rename.ps1`) that batch-renames numbered PDF files (e.g., `- Welcome Letter5.pdf`) to include each person's name from a CSV file (e.g., `Jane Doe - Welcome Letter.pdf`).

## Prerequisites

- **Windows PowerShell** (built into Windows; no extra installs required)
- A folder containing:
  - `rename.ps1`
  - Your numbered PDFs (`- Welcome Letter<Number>.pdf`)
  - A CSV file (default: `names.csv`)

## CSV Format

Your CSV must include `Number` and `Name` columns matching the trailing numbers on the PDF files:

```csv
Number,Name
5,Jane Doe
6,John Smith
```

> **Note:** Invalid Windows filename characters (`\ / : * ? " < > |`) in the `Name` column are automatically stripped before renaming.

## Configuration

Open `rename.ps1` in a text editor and verify the paths at the top:

```powershell
$DryRun  = $true   # Set to $false once the preview looks right
$Folder  = "C:\path\to\your\Welcome Letter"
$CsvPath = Join-Path $Folder "names.csv"
```

## Usage

### 1. Run a Dry Run (Preview)

Keep `$DryRun = $true` and run from Command Prompt or PowerShell:

```cmd
powershell.exe -ExecutionPolicy Bypass -File "C:\path\to\your\Welcome Letter\rename.ps1"
```

Verify that every `[DRY RUN]` line pairs the right number with the right name.

### 2. Apply the Renames

1. Change `$DryRun =$true` to `$DryRun =$false` in `rename.ps1`.
2. Save the file.
3. Run the exact same command again.
4. Refresh File Explorer (`F5`) to confirm the updated filenames.

## Troubleshooting

- **`Missing:
