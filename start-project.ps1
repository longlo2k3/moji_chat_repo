<#
.SYNOPSIS
Start backend + frontend or backend + reactnative concurrently on Windows.

.DESCRIPTION
Run this script from the repository root. It opens new PowerShell windows for each service
so you can see logs separately.

.PARAMETER mode
Accepts 'web' (backend + frontend) or 'mobile' (backend + reactnative). Default is 'web'.

USAGE:
PowerShell -ExecutionPolicy Bypass -File .\start-project.ps1 -mode web
PowerShell -ExecutionPolicy Bypass -File .\start-project.ps1 -mode mobile
#>

[param(
    [ValidateSet("web","mobile")]
    [string]$mode = "web"
)]

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$backend = Join-Path $scriptDir 'backend'
$frontend = Join-Path $scriptDir 'frontend'
$reactnative = Join-Path $scriptDir 'reactnative'

Write-Output "Starting services (mode=$mode)..."

# Start backend in a new PowerShell window
Start-Process -FilePath powershell -ArgumentList "-NoExit","-Command","Set-Location -Path '$backend'; npm run dev"

if ($mode -eq 'web') {
    Start-Process -FilePath powershell -ArgumentList "-NoExit","-Command","Set-Location -Path '$frontend'; npm run dev"
    Write-Output "Launched backend and frontend."
} else {
    Start-Process -FilePath powershell -ArgumentList "-NoExit","-Command","Set-Location -Path '$reactnative'; npm run start"
    Write-Output "Launched backend and reactnative."
}
