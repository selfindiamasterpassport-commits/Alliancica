; Alliancica Windows installer (Inno Setup 6)
#define MyAppName "Alliancica"
#define MyAppVersion "2026.52.0"
#define MyAppRelease "beta"
#define MyAppPublisher "Kaushik S God Developer"
#define MyAppURL "https://github.com/selfindiamasterpassport-commits/Alliancica"

[Setup]
AppId={{A6C1E9B7-3F4D-4C2A-9E8B-7D5F1A2B3C4D}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion} {#MyAppRelease}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
AppCopyright=Copyright (c) 2026 {#MyAppPublisher}
AppComments=Standalone Windows web browser by {#MyAppPublisher}
VersionInfoVersion={#MyAppVersion}.0
VersionInfoProductVersion={#MyAppVersion}
VersionInfoProductName={#MyAppName}
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} Setup
DefaultDirName={localappdata}\Programs\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\dist
OutputBaseFilename={#MyAppName}-Setup-{#MyAppVersion}-{#MyAppRelease}
SetupIconFile=..\Alliancica.ico
UninstallDisplayIcon={app}\bin\Alliancica.exe
UninstallDisplayName={#MyAppName} {#MyAppVersion} {#MyAppRelease}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
LicenseFile=..\licenses\Allianca.txt
CloseApplications=yes
RestartApplications=no
AllowNoIcons=yes
DisableWelcomePage=no
ShowLanguageDialog=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkedonce

[Files]
Source: "..\bin\*"; DestDir: "{app}\bin"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\share\*"; DestDir: "{app}\share"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\licenses\*"; DestDir: "{app}\licenses"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\README.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Alliancica-512.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\bin\Alliancica.exe"; WorkingDir: "{app}\bin"; IconFilename: "{app}\bin\Alliancica.exe"; Comment: "{#MyAppName} web browser"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\bin\Alliancica.exe"; WorkingDir: "{app}\bin"; IconFilename: "{app}\bin\Alliancica.exe"; Comment: "{#MyAppName} web browser"; Tasks: desktopicon

[Run]
Filename: "{app}\bin\Alliancica.exe"; Description: "{cm:LaunchProgram,{#MyAppName}}"; WorkingDir: "{app}\bin"; Flags: nowait postinstall skipifsilent
