param(
    [int]$Count = 50,
    [switch]$Slow
)

$base = "http://localhost:8000/predict"
if ($Slow) { $base += "?slow=true" }

Write-Host "GET $base x $Count"
1..$Count | ForEach-Object {
    try {
        Invoke-RestMethod -Uri $base -Method Get | Out-Null
        Write-Host "." -NoNewline
    } catch {
        Write-Host "x" -NoNewline
    }
    Start-Sleep -Milliseconds 200
}
Write-Host "`nDone."
