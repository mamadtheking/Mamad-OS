# Mamad OS — optional, user-approved update checker
[CmdletBinding()]
param(
    [string]$CurrentVersion = '0.1.0',
    [string]$ManifestUrl = 'https://raw.githubusercontent.com/mamadtheking/Mamad-OS/main/updates/stable.json'
)
$ErrorActionPreference = 'Stop'

function ConvertTo-Version([string]$Value) {
    try { return [version]$Value } catch { throw "Invalid version in update manifest: $Value" }
}

Write-Host 'Mamad OS Update Checker' -ForegroundColor Cyan
try {
    $manifest = Invoke-RestMethod -Uri $ManifestUrl -Method Get -TimeoutSec 20
} catch {
    Write-Error "Could not check for updates. No system settings were changed. $($_.Exception.Message)"
    exit 1
}

if ($manifest.product -ne 'Mamad OS' -or $manifest.channel -ne 'stable') {
    throw 'The update manifest does not match Mamad OS stable channel.'
}
if ($manifest.status -ne 'released') {
    Write-Host 'No public update is currently available.' -ForegroundColor Yellow
    exit 0
}

$current = ConvertTo-Version $CurrentVersion
$latest = ConvertTo-Version ([string]$manifest.version)
if ($latest -le $current) {
    Write-Host "You are up to date (version $CurrentVersion)." -ForegroundColor Green
    exit 0
}

Write-Host "New version: $($manifest.version)" -ForegroundColor Green
Write-Host "Current version: $CurrentVersion"
Write-Host "Release notes: $($manifest.releaseNotes)"
if ([string]::IsNullOrWhiteSpace([string]$manifest.packageUrl) -or
    [string]::IsNullOrWhiteSpace([string]$manifest.sha256)) {
    throw 'The release package URL or SHA-256 is missing. Update was not downloaded.'
}
$uri = [uri]$manifest.packageUrl
if ($uri.Scheme -ne 'https') { throw 'Updates must be served over HTTPS.' }

$extension = [IO.Path]::GetExtension($uri.AbsolutePath)
if ($extension -notin @('.msi', '.exe')) { throw 'Only .msi and .exe release packages are supported.' }
$destination = Join-Path $env:TEMP ("MamadOS-" + $manifest.version + $extension)
Invoke-WebRequest -Uri $uri.AbsoluteUri -OutFile $destination -TimeoutSec 600
$actualHash = (Get-FileHash -Path $destination -Algorithm SHA256).Hash
if ($actualHash -ne ([string]$manifest.sha256).ToUpperInvariant()) {
    Remove-Item -LiteralPath $destination -Force
    throw 'SHA-256 verification failed. The downloaded file was deleted.'
}

Write-Host 'Package hash verified.' -ForegroundColor Green
$install = Read-Host 'Run the verified installer now? (Y/N)'
if ($install -notmatch '^(Y|YES)$') {
    Write-Host "Verified installer saved to: $destination"
    exit 0
}

if ($extension -eq '.msi') {
    Start-Process -FilePath 'msiexec.exe' -ArgumentList @('/i', "`"$destination`"") -Wait
} else {
    Start-Process -FilePath $destination -Wait
}
