; Script Inno Setup pentru clientul Windows Haimana Radio Chat (fara server)
#define MyAppName "Haimana Radio Chat Client"
#define MyAppVersion "2.0"
#define MyAppPublisher "Haimana Radio"
#define MyAppExeName "HaimanaRadioClient.exe"

[Setup]
AppId={{4C1E9A70-3B2D-4F6A-9E11-2026HAIMANACLI}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\HaimanaRadioClient
DefaultGroupName={#MyAppName}
OutputDir=output
OutputBaseFilename=HaimanaRadioClient_Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest

[Tasks]
Name: "desktopicon"; Description: "Creeaza pictograma pe Desktop"; GroupDescription: "Pictograme:"

[Files]
Source: "HaimanaRadioClient.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Deschide {#MyAppName}"; Flags: nowait postinstall skipifsilent
