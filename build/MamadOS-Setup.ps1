# Mamad OS post-install configuration
# Run in an elevated PowerShell session on Windows 10 Pro 22H2.
$ErrorActionPreference = 'Stop'

$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    throw 'Please run PowerShell as Administrator.'
}

Write-Host 'Configuring Mamad OS...' -ForegroundColor Cyan

# Ask before downloading/installing updates (policy option 2).
$wuPath = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
New-Item -Path $wuPath -Force | Out-Null
New-ItemProperty -Path $wuPath -Name NoAutoUpdate -PropertyType DWord -Value 0 -Force | Out-Null
New-ItemProperty -Path $wuPath -Name AUOptions -PropertyType DWord -Value 2 -Force | Out-Null
New-ItemProperty -Path $wuPath -Name NoAutoRebootWithLoggedOnUsers -PropertyType DWord -Value 1 -Force | Out-Null

# Keep the standard Windows taskbar aligned to the left.
$explorerPath = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
New-Item -Path $explorerPath -Force | Out-Null
New-ItemProperty -Path $explorerPath -Name TaskbarAl -PropertyType DWord -Value 0 -Force | Out-Null

Write-Host 'Mamad OS configuration applied.' -ForegroundColor Green
Write-Host 'Restart Windows to apply all changes.' -ForegroundColor Yellow
