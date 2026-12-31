# IT Administration & Helpdesk Automation

PowerShell scripts built to speed up Windows endpoint diagnostics and Tier 1/Tier 2 ticket resolution.

## Scripts Included

### 1. `scripts/System-HealthCheck.ps1`
- Checks OS version, system uptime, free RAM, low disk space (<15%), and stopped Automatic services.
- Saves a timestamped audit log to `$env:TEMP`.
- Run: `.\scripts\System-HealthCheck.ps1`

### 2. `scripts/Clear-PrintSpoolerAndCache.ps1`
- Stops the Print Spooler, clears jammed print queue files, restarts the service, and flushes the DNS cache.
- Run (as Administrator): `.\scripts\Clear-PrintSpoolerAndCache.ps1`
