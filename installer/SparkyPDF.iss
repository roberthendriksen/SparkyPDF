; Installer for Sparky PDF. Needs Inno Setup 6.3 or newer.
;
; It is built by scripts\build-release.ps1, which first puts SparkyPDF-arm64.exe and
; SparkyPDF-x64.exe into dist\. The installer carries both and installs the one that
; matches the PC.
;
; It installs for all users into C:\Program Files\Sparky PDF, so Windows asks for
; administrator approval once. The program then lives apart from any user's own
; folders, and Windows registers it machine-wide as an app that can open PDFs.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

[Setup]
AppId={{6C0E5B0B-5D53-4C3A-9B43-6F2E7C0E91A4}
AppName=Sparky PDF
AppVersion={#AppVersion}
AppVerName=Sparky PDF {#AppVersion}
AppPublisher=Sparky PDF
AppPublisherURL=https://github.com/roberthendriksen/SparkyPDF
AppSupportURL=https://github.com/roberthendriksen/SparkyPDF/issues
VersionInfoVersion={#AppVersion}
PrivilegesRequired=admin
DefaultDirName={autopf}\Sparky PDF
DisableProgramGroupPage=yes
DisableDirPage=auto
ArchitecturesAllowed=x64compatible arm64
ArchitecturesInstallIn64BitMode=x64compatible arm64
MinVersion=10.0.17763
SetupIconFile=..\assets\icon.ico
UninstallDisplayIcon={app}\SparkyPDF.exe
UninstallDisplayName=Sparky PDF
LicenseFile=..\LICENSE
OutputBaseFilename=SparkyPDF-Setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
ChangesAssociations=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "..\dist\SparkyPDF-arm64.exe"; DestDir: "{app}"; DestName: "SparkyPDF.exe"; Check: IsArm64; Flags: ignoreversion
Source: "..\dist\SparkyPDF-x64.exe"; DestDir: "{app}"; DestName: "SparkyPDF.exe"; Check: not IsArm64; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; DestName: "LICENSE.txt"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Sparky PDF"; Filename: "{app}\SparkyPDF.exe"

[Registry]
; Sparky PDF as an app that can open PDFs, for every user of this PC. This does not
; change anyone's default app: Windows leaves that choice to each user.
Root: HKA; Subkey: "Software\Classes\SparkyPDF.Document"; ValueType: string; ValueData: "PDF Document"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\SparkyPDF.Document\DefaultIcon"; ValueType: string; ValueData: """{app}\SparkyPDF.exe"",0"
Root: HKA; Subkey: "Software\Classes\SparkyPDF.Document\shell\open\command"; ValueType: string; ValueData: """{app}\SparkyPDF.exe"" ""%1"""
Root: HKA; Subkey: "Software\Classes\SparkyPDF.Document\Application"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Sparky PDF"
Root: HKA; Subkey: "Software\Classes\.pdf\OpenWithProgids"; ValueType: string; ValueName: "SparkyPDF.Document"; ValueData: ""; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\Applications\SparkyPDF.exe"; ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Sparky PDF"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\SparkyPDF.exe\shell\open\command"; ValueType: string; ValueData: """{app}\SparkyPDF.exe"" ""%1"""
Root: HKA; Subkey: "Software\Classes\Applications\SparkyPDF.exe\SupportedTypes"; ValueType: string; ValueName: ".pdf"; ValueData: ""
Root: HKA; Subkey: "Software\SparkyPDF"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\SparkyPDF\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Sparky PDF"
Root: HKA; Subkey: "Software\SparkyPDF\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "A small, reliable PDF reader"
Root: HKA; Subkey: "Software\SparkyPDF\Capabilities\FileAssociations"; ValueType: string; ValueName: ".pdf"; ValueData: "SparkyPDF.Document"
Root: HKA; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "SparkyPDF"; ValueData: "Software\SparkyPDF\Capabilities"; Flags: uninsdeletevalue

[Run]
; Offered on the last page. Windows only lets each user pick their own default, so this
; opens the Settings page for Sparky PDF, as the user who started the installer.
Filename: "ms-settings:defaultapps?registeredAppMachine=SparkyPDF"; Description: "Choose Sparky PDF as my default PDF reader (opens Windows Settings)"; Flags: postinstall shellexec runasoriginaluser nowait skipifsilent
Filename: "{app}\SparkyPDF.exe"; Description: "Start Sparky PDF"; Flags: postinstall runasoriginaluser nowait skipifsilent unchecked

[UninstallRun]
; Also removes a per-user registration that an earlier version, or the program's own
; menu, may have made for the account running the uninstaller.
Filename: "{app}\SparkyPDF.exe"; Parameters: "--unregister"; RunOnceId: "UnregisterPdfApp"; Flags: runhidden
