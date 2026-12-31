Welcome Letter PDF Renamer (rename.ps1)

A lightweight PowerShell script that batch-renames generated Welcome Letter PDFs using a CSV mapping file.

Before: - Welcome Letter7.pdfAfter: Jane Doe - Welcome Letter.pdf

Requirements

Windows with PowerShell (built-in; no extra installs required)

All PDFs and the CSV file placed in the same folder as rename.ps1 (or configured via $Folder and $CsvPath in the script)

CSV Format

Create a CSV file (default: names.csv) with Number and Name columns:

Number,Name
5,Jane Doe
6,John Smith
7,Alex Rivera

Number: Matches the numeric suffix in - Welcome Letter<Number>.pdf.

Name: The full name to prepend to the renamed file. Invalid Windows filename characters (\ / : * ? " < > |) are automatically stripped.

Usage

1. Preview Changes (Dry Run)

Open rename.ps1 and verify $DryRun = $true.

Confirm $Folder and $CsvPath match your directory and CSV filename.

Run the script from Command Prompt or PowerShell:

powershell.exe -ExecutionPolicy Bypass -File "C:\Users\jylee\OneDrive - Jefferson County, CO\Documents\New Hires\New_Employees_01_11_27\Welcome Letter\rename.ps1"

Review the [DRY RUN] output to verify every number maps to the correct person.

2. Apply the Renames

Edit rename.ps1 and change the first line to:

$DryRun = $false

Save the file and run the exact same command again.

Refresh File Explorer (F5) to confirm the updated filenames.

Troubleshooting

Missing: warningsCheck that the PDF filename matches - Welcome Letter<Number>.pdf exactly (no extra leading spaces) and that the number exists in your CSV.

Duplicate namesIf two rows have the exact same Name, the second rename may fail because a file with that name already exists. Add a middle initial or identifier to make names unique.

Special characters / accentsWhen exporting from Excel, save the CSV as CSV UTF-8 (Comma delimited) to preserve accented characters.

Re-running for a new batchUpdate $Folder in rename.ps1 (or copy the script into the new folder), reset $DryRun = $true, and repeat the preview step before committing.
