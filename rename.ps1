$DryRun = $false   # Change to $false once the preview looks right

$Folder  = "C:\Temp\Welcome Letter"
$CsvPath = Join-Path $Folder "names.csv"   # Update "names.csv" to match your actual CSV filename

$rows = Import-Csv -LiteralPath $CsvPath

foreach ($row in $rows) {
    $num = "$($row.Number)".Trim()
    $cleanName = ("$($row.Name)".Trim() -replace '[\\/:*?"<>|]', '').Trim()

    if (-not $num -or -not $cleanName) { continue }

    $oldPath = Join-Path $Folder "- Welcome Letter$num.pdf"
    $newName = "$cleanName - Welcome Letter.pdf"

    if (-not (Test-Path -LiteralPath $oldPath)) {
        Write-Warning "Missing: $oldPath"
        continue
    }

    if ($DryRun) {
        Write-Host "[DRY RUN] $($oldPath | Split-Path -Leaf)  -->  $newName"
    } else {
        Rename-Item -LiteralPath $oldPath -NewName $newName
        Write-Host "Renamed: $newName"
    }
}
