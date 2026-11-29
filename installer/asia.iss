#ifndef MyVersion
  #define MyVersion "1.7.0"
#endif

[Setup]
AppId={{B6E1A8D2-5C3F-4A7E-9D21-7A5C0E4F8B13}
AppName=Asia Prices
AppVersion={#MyVersion}
DefaultDirName={autopf}\Asia Prices
DefaultGroupName=Asia Prices
OutputDir=..\dist
OutputBaseFilename=AsiaPrices-Setup
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
WizardStyle=modern
SetupIconFile=..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\asia_prices.exe

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: checkedonce

[Files]
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion

[Icons]
Name: "{group}\Asia Prices"; Filename: "{app}\asia_prices.exe"
Name: "{autodesktop}\Asia Prices"; Filename: "{app}\asia_prices.exe"; Tasks: desktopicon

[Run]
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Asia Prices Sync"""; Flags: runhidden
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall add rule name=""Asia Prices Sync"" dir=in action=allow protocol=TCP localport=8765 profile=private,public"; Flags: runhidden
Filename: "{app}\asia_prices.exe"; Description: "Run Asia Prices"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Asia Prices Sync"""; Flags: runhidden
