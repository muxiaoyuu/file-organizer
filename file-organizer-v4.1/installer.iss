; Inno Setup 脚本 - 壁纸整理工具 v4.1
#define MyAppName "壁纸整理工具（wallpaper）"
#define MyAppVersion "4.1"
#define MyAppPublisher "muxiaoyuu"
#define MyAppURL "https://github.com/muxiaoyuu/file-organizer"
#define MyAppExeName "壁纸整理工具.exe"

[Setup]
AppId={{1C9D4E7F-3A6B-4D2E-8F1A-5B7C0E9D3F41}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} v{#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}/releases
DefaultDirName={autopf}\壁纸整理工具
DefaultGroupName={#MyAppName}
AllowNoIcons=yes
OutputDir=.
OutputBaseFilename=FileOrganizer_v4.1_Setup
SetupIconFile=frontend\app_icon.ico
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName} v{#MyAppVersion}
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "chinesesimplified"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式 / Create desktop shortcut"; GroupDescription: "快捷方式 / Shortcuts:"; Flags: unchecked

[Files]
Source: "壁纸整理工具.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "ContextMenu\*"; DestDir: "{app}\ContextMenu"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\安装Win11右键菜单(管理员)"; Filename: "powershell.exe"; Parameters: "-ExecutionPolicy Bypass -File ""{app}\ContextMenu\install_menu.ps1"""
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "立即运行 / Launch"; Flags: nowait postinstall skipifsilent
