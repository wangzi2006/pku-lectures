$ErrorActionPreference = "Stop"

$taskName = "PKU Lectures - WeRSS Bridge"
$task = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue

if ($task) {
    Disable-ScheduledTask -TaskName $taskName | Out-Null
    Write-Host "The local WeRSS bridge task has been disabled."
}
else {
    Write-Host "No local WeRSS bridge task is registered."
}

Write-Host "This project is archived; the installer no longer creates a collection task."
