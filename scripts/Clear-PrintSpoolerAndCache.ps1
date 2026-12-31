<#
.SYNOPSIS
    Clears stuck print jobs and flushes the local DNS cache (Requires Admin).
#>
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Run PowerShell as Administrator to execute this script."
    exit
}

Stop-Service -Name Spooler -Force
Remove-Item -Path "$env:SystemRoot\System32\spool\PRINTERS\*" -Force -ErrorAction SilentlyContinue
Start-Service -Name Spooler
Clear-DnsClientCache
Write-Host "Print Spooler reset and DNS cache flushed." -ForegroundColor Green
