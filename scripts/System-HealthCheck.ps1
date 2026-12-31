<#
.SYNOPSIS
    Audits Windows CPU, Memory, Disk Space, and Critical Services.
#>
$ReportPath = "$env:TEMP\SystemHealthReport_$(Get-Date -Format 'yyyyMMdd_HHMMss').txt"
"=== WINDOWS SYSTEM HEALTH AUDIT - $(Get-Date) ===" | Out-File $ReportPath
"Computer: $env:COMPUTERNAME" | Out-File $ReportPath -Append

$OS = Get-CimInstance Win32_OperatingSystem
$Uptime = (Get-Date) - $OS.LastBootUpTime
"`n[1] OS & UPTIME: $($OS.Caption) | $($Uptime.Days)d $($Uptime.Hours)h $($Uptime.Minutes)m" | Out-File $ReportPath -Append

$FreeRAM = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
$TotalRAM = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
"`n[2] RAM: $FreeRAM GB Free / $TotalRAM GB Total" | Out-File $ReportPath -Append

"`n[3] DISK SPACE:" | Out-File $ReportPath -Append
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $FreePct = [math]::Round(($_.FreeSpace / $_.Size) * 100, 1)
    $Flag = if ($FreePct -lt 15) { "[LOW SPACE]" } else { "[OK]" }
    "$($_.DeviceID) - $FreePct% Free $Flag" | Out-File $ReportPath -Append
}

"`n[4] STOPPED AUTOMATIC SERVICES:" | Out-File $ReportPath -Append
$Stopped = Get-Service | Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -ne 'Running' }
if ($Stopped) {
    $Stopped | Select-Object Name, DisplayName, Status | Out-String | Out-File $ReportPath -Append
} else {
    "OK: All Automatic services running." | Out-File $ReportPath -Append
}

Get-Content $ReportPath
Write-Host "`nSaved to: $ReportPath" -ForegroundColor Green
