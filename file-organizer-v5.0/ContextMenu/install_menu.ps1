# File Organizer - Win11 Context Menu installer (ASCII only, no BOM issue)
# Elevated by install_menu.bat
param(
    [string]$ExePath = ""
)

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$msix = Join-Path $scriptDir "FileOrganizerContextMenu.msix"
$cer  = Join-Path $scriptDir "FileOrganizerDev.cer"
$log  = Join-Path $scriptDir "install_menu.log"

function Log([string]$m) {
    $line = "$(Get-Date -Format 'HH:mm:ss')  $m"
    Write-Host $line
    Add-Content -Path $log -Value $line -Encoding UTF8
}

Set-Content -Path $log -Value "=== install @ $(Get-Date) ===" -Encoding UTF8

# 0) Check elevated token
$id = [Security.Principal.WindowsIdentity]::GetCurrent()
$pr = New-Object Security.Principal.WindowsPrincipal($id)
if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Log "ERROR: Not elevated. Launch via install_menu.bat"
    exit 1
}
Log "Elevated token OK: $($id.Name)"

# 1) Resolve exe path: CLI arg > registry > default
if ([string]::IsNullOrWhiteSpace($ExePath)) {
    $ExePath = (Get-ItemProperty 'HKCU:\Software\FileOrganizer' -Name ExePath -ErrorAction SilentlyContinue).ExePath
}
if ([string]::IsNullOrWhiteSpace($ExePath)) {
    $ExePath = Join-Path (Split-Path -Parent $scriptDir) "FileOrganizer.exe"
}
if (-not (Test-Path $ExePath)) {
    Log "ERROR: exe not found: $ExePath (use -ExePath)"
    exit 1
}
$ExePath = (Resolve-Path $ExePath).Path
Log "Exe path: $ExePath"

# 2) Write exe path to registry (DLL reads it to locate the app)
New-Item -Path "HKCU:\Software\FileOrganizer" -Force | Out-Null
New-ItemProperty -Path "HKCU:\Software\FileOrganizer" -Name "ExePath" -Value $ExePath -PropertyType String -Force | Out-Null
Log "Registry ExePath written"

# 3) Import self-signed cert to LocalMachine (Appx deploy service runs as SYSTEM)
#    Use certutil instead of Import-Certificate: no UI prompt.
Log "Importing cert to LocalMachine Root / TrustedPeople ..."
certutil -addstore Root "$cer" 2>&1 | ForEach-Object { Log ("  " + $_) }
certutil -addstore TrustedPeople "$cer" 2>&1 | ForEach-Object { Log ("  " + $_) }
$rootOk = Get-ChildItem 'Cert:\LocalMachine\Root' | Where-Object { $_.Subject -match 'FileOrganizerDev' }
if (-not $rootOk) { Log "ERROR: Root cert missing in LocalMachine\Root"; exit 1 }
Log "Cert trusted in LocalMachine"

# 4) Install MSIX package
$existing = Get-AppxPackage -Name "Muxiaoyuu.FileOrganizerContextMenu" -ErrorAction SilentlyContinue
if ($existing) {
    Remove-AppxPackage -Package $existing.PackageFullName
    Log "Removed old package: $($existing.PackageFullName)"
}
try {
    Add-AppxPackage -Path $msix -ErrorAction Stop
    Log "OK: MSIX installed"
} catch {
    Log "ERROR: MSIX install failed: $($_.Exception.Message)"
    exit 1
}

# 5) Restart Explorer so the new menu shows up
Log "Restarting Explorer ..."
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2
if (-not (Get-Process explorer -ErrorAction SilentlyContinue)) { Start-Process explorer.exe }
Log "Explorer restarted"

# 6) Verify
$pkg = Get-AppxPackage -Name "Muxiaoyuu.FileOrganizerContextMenu" -ErrorAction SilentlyContinue
if ($pkg) {
    Log "VERIFY OK: $($pkg.PackageFullName)"
    Log "DONE. Right-click a folder: File Organizer (wallpaper) -> Batch Rename / Fuse & Dedupe"
} else {
    Log "VERIFY FAILED: package not found"
    exit 1
}
