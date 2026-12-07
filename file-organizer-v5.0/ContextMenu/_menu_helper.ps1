# File Organizer - Win11 context menu helper (called by the app UI, elevated via ShellExecute runas)
# ASCII only. Writes result JSON to -ResultFile for the low-privilege UI to poll.
param(
    [string]$Action = "install",
    [string]$ExePath = "",
    [string]$ResultFile = ""
)

$ErrorActionPreference = "Stop"
$dir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$msix = Join-Path $dir "FileOrganizerContextMenu.msix"
$cer  = Join-Path $dir "FileOrganizerDev.cer"

function Write-Result([bool]$ok, [string]$msg) {
    if (-not $ResultFile) { return }
    $safe = ($msg -replace '[\r\n]', ' ') -replace '"', '\"'
    $flag = if ($ok) { 'true' } else { 'false' }
    $json = '{"ok":' + $flag + ',"msg":"' + $safe + '"}'
    [IO.File]::WriteAllText($ResultFile, $json, [Text.Encoding]::UTF8)
}

try {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw "NOT_ELEVATED"
    }

    if ($Action -eq "install") {
        if (-not (Test-Path $msix)) { throw "MSIX_NOT_FOUND" }
        if ($ExePath -and (Test-Path $ExePath)) {
            New-Item -Path "HKCU:\Software\FileOrganizer" -Force | Out-Null
            New-ItemProperty -Path "HKCU:\Software\FileOrganizer" -Name "ExePath" -Value $ExePath -PropertyType String -Force | Out-Null
        }
        certutil -addstore Root "$cer" | Out-Null
        certutil -addstore TrustedPeople "$cer" | Out-Null
        $rootOk = Get-ChildItem 'Cert:\LocalMachine\Root' | Where-Object { $_.Subject -match 'FileOrganizerDev' }
        if (-not $rootOk) { throw "CERT_TRUST_FAILED" }
        $old = Get-AppxPackage -Name "Muxiaoyuu.FileOrganizerContextMenu" -ErrorAction SilentlyContinue
        if ($old) { Remove-AppxPackage -Package $old.PackageFullName }
        Add-AppxPackage -Path $msix -ErrorAction Stop
    }
    elseif ($Action -eq "uninstall") {
        $old = Get-AppxPackage -Name "Muxiaoyuu.FileOrganizerContextMenu" -ErrorAction SilentlyContinue
        if ($old) { Remove-AppxPackage -Package $old.PackageFullName }
        if (Test-Path $cer) {
            $tp = (Get-Item $cer).Thumbprint
            certutil -delstore Root $tp | Out-Null
            certutil -delstore TrustedPeople $tp | Out-Null
        }
        Remove-Item "HKCU:\Software\FileOrganizer" -Recurse -Force -ErrorAction SilentlyContinue
    }
    else { throw "BAD_ACTION" }

    Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
    if (-not (Get-Process explorer -ErrorAction SilentlyContinue)) { Start-Process explorer.exe }

    Write-Result $true "OK"
}
catch {
    Write-Result $false $_.Exception.Message
}
