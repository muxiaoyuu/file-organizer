# 文件整理助手 - Win11 新菜单扩展 卸载脚本
# 需要以管理员身份运行

$ErrorActionPreference = "Continue"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$cer = Join-Path $scriptDir "FileOrganizerDev.cer"

function Test-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $p = New-Object Security.Principal.WindowsPrincipal($id)
    return $p.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}
if (-not (Test-Admin)) {
    Write-Host "请以管理员身份运行本脚本！" -ForegroundColor Red
    exit 1
}

# 1) 卸载 MSIX 包
$pkg = Get-AppxPackage -Name "Muxiaoyuu.FileOrganizerContextMenu" -ErrorAction SilentlyContinue
if ($pkg) {
    Remove-AppxPackage -Package $pkg.PackageFullName
    Write-Host "已卸载右键菜单组件" -ForegroundColor Green
} else {
    Write-Host "菜单组件未安装（无需卸载）" -ForegroundColor Yellow
}

# 2) 移除受信任证书（可选，保留也无妨）
if (Test-Path $cer) {
    $cert = Get-Item $cer
    Get-ChildItem "Cert:\LocalMachine\TrustedPeople" | Where-Object { $_.Thumbprint -eq $cert.Thumbprint } | Remove-Item -ErrorAction SilentlyContinue
    Get-ChildItem "Cert:\LocalMachine\Root" | Where-Object { $_.Thumbprint -eq $cert.Thumbprint } | Remove-Item -ErrorAction SilentlyContinue
    Write-Host "已移除信任的证书" -ForegroundColor Green
}

# 3) 清理注册表
Remove-Item "HKCU:\Software\FileOrganizer" -Recurse -Force -ErrorAction SilentlyContinue

# 4) 重启资源管理器
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2
if (-not (Get-Process explorer -ErrorAction SilentlyContinue)) { Start-Process explorer.exe }

Write-Host "完成！右键菜单已移除" -ForegroundColor Green
