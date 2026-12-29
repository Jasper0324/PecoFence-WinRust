; PecoFence-WinRust installer, based on the public sanitized portable payload.
; PecoFence original author DayuanJiang; upstream Inno Setup approach retained.
; This installer only installs application files for the current user.
; WinRust replacement requires explicit separate confirmation in Setup.cmd.
#ifndef PayloadDir
  #error PayloadDir is required
#endif
#ifndef OutputDir
  #error OutputDir is required
#endif
#define ProductId "Jasper0324.PecoFence-WinRust"
#define ProductName "PecoFence-WinRust"
#define FileBase "PecoFence-WinRust-v0.5.7-winrust-0.9.1-r2-x64-setup"
#ifdef TestIdentity
  #define ProductId "Jasper0324.PecoFence-WinRust.Test." + TestIdentity
  #define ProductName "PecoFence-WinRust Test " + TestIdentity
  #define FileBase "PecoFence-WinRust-TEST-NEVER-PUBLISH"
#endif

[Setup]
AppId={#ProductId}
AppName={#ProductName}
AppVersion=0.5.7-winrust-0.9.1-r2
VersionInfoVersion=0.5.7.2
AppPublisher=PecoFence-WinRust contributors (original author: DayuanJiang)
AppPublisherURL=https://github.com/Jasper0324/PecoFence-WinRust
AppSupportURL=https://github.com/Jasper0324/PecoFence-WinRust/issues
AppUpdatesURL=https://github.com/Jasper0324/PecoFence-WinRust/releases
DefaultDirName={localappdata}\Programs\{#ProductName}
DefaultGroupName={#ProductName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.22000
SetupIconFile=..\..\crates\app\assets\pecofence.ico
UninstallDisplayIcon={app}\Enhanced\pecofence.exe
OutputDir={#OutputDir}
OutputBaseFilename={#FileBase}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=no
RestartApplications=no
SetupMutex=Local\{#ProductId}.Setup
UsePreviousAppDir=yes
LicenseFile={#PayloadDir}\Enhanced\LICENSE

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "zh_CN"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
Name: "zh_TW"; MessagesFile: "compiler:Languages\ChineseTraditional.isl"
Name: "ja"; MessagesFile: "compiler:Languages\Japanese.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; Explicit allowlist: no configs, logs, personal layouts, source directories or unrelated WinRust files.
Source: "{#PayloadDir}\compatibility-bridge\CONTRIBUTORS.md"; DestDir: "{app}\compatibility-bridge"; Flags: ignoreversion
Source: "{#PayloadDir}\compatibility-bridge\LICENSE-APACHE"; DestDir: "{app}\compatibility-bridge"; Flags: ignoreversion
Source: "{#PayloadDir}\compatibility-bridge\LICENSE-MIT"; DestDir: "{app}\compatibility-bridge"; Flags: ignoreversion
Source: "{#PayloadDir}\compatibility-bridge\rust-explorer.exe"; DestDir: "{app}\compatibility-bridge"; Flags: ignoreversion
Source: "{#PayloadDir}\compatibility-bridge\THIRD-PARTY-LICENSES.txt"; DestDir: "{app}\compatibility-bridge"; Flags: ignoreversion
Source: "{#PayloadDir}\docs\QUICK-START.ja.md"; DestDir: "{app}\docs"; Flags: ignoreversion
Source: "{#PayloadDir}\docs\QUICK-START.zh-CN.md"; DestDir: "{app}\docs"; Flags: ignoreversion
Source: "{#PayloadDir}\docs\QUICK-START.zh-TW.md"; DestDir: "{app}\docs"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\.portable"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\.winrust"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\LICENSE"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\LICENSE-WebView2Loader.txt"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\NOTICE"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\pecofence_menu.dll"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\pecofence-cli.exe"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\pecofence-shell.exe"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\pecofence-watchdog.exe"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\pecofence.exe"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\THIRD-PARTY-LICENSES.txt"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\Enhanced\WebView2Loader.dll"; DestDir: "{app}\Enhanced"; Flags: ignoreversion
Source: "{#PayloadDir}\menu-integration\Manage-WinRustMenu.ps1"; DestDir: "{app}\menu-integration"; Flags: ignoreversion
Source: "{#PayloadDir}\menu-integration\New-PecoFence-Fence.vbs"; DestDir: "{app}\menu-integration"; Flags: ignoreversion
Source: "{#PayloadDir}\Open-Settings.cmd"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\QUICK-START.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\release-manifest.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\release-tools\Bridge.ps1"; DestDir: "{app}\release-tools"; Flags: ignoreversion
Source: "{#PayloadDir}\release-tools\Setup.ps1"; DestDir: "{app}\release-tools"; Flags: ignoreversion
Source: "{#PayloadDir}\Setup.cmd"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\SHA256SUMS.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#ProductName}"; Filename: "{app}\Enhanced\pecofence.exe"; Parameters: "--open-settings"; WorkingDir: "{app}\Enhanced"
Name: "{group}\{cm:CompatibilitySetup}"; Filename: "{app}\Setup.cmd"; WorkingDir: "{app}"; IconFilename: "{app}\Enhanced\pecofence.exe"
Name: "{group}\{cm:UsageGuide}"; Filename: "https://github.com/Jasper0324/PecoFence-WinRust#download--install"; IconFilename: "{app}\Enhanced\pecofence.exe"
Name: "{autodesktop}\{#ProductName}"; Filename: "{app}\Enhanced\pecofence.exe"; Parameters: "--open-settings"; WorkingDir: "{app}\Enhanced"; Tasks: desktopicon

[Run]
Filename: "{app}\Setup.cmd"; Description: "{cm:OpenCompatibilitySetup}"; Flags: shellexec postinstall skipifsilent nowait

[CustomMessages]
en.CompatibilitySetup=Configure WinRust compatibility
en.UsageGuide=Online usage guide
en.OpenCompatibilitySetup=Open the compatibility setup (WinRust v0.9.1 must be installed separately)
en.InvalidDestination=Select a new empty folder, or the existing registered installation folder. Existing portable copies must not be overwritten.
en.ExitFirst=Exit this PecoFence installation normally before installing updates or uninstalling.
en.DisconnectFirst=Before uninstalling, run Configure WinRust compatibility and choose 6 (disconnect) and 8 (unregister menu, if registered), then 7 to restore the original WinRust desktop if you no longer need the patch. Restart Windows if you restore it. This uninstaller does not overwrite the WinRust shell.
en.OtherLocation=This edition is already installed in a different folder. Uninstall it there first, keeping a backup of your configuration.
zh_CN.CompatibilitySetup=配置 WinRust 兼容组件
zh_CN.UsageGuide=在线使用说明
zh_CN.OpenCompatibilitySetup=打开兼容组件设置（需另行安装 WinRust v0.9.1）
zh_CN.InvalidDestination=请选择新的空文件夹，或已注册的本安装版文件夹。请勿覆盖其他便携版。
zh_CN.ExitFirst=更新或卸载前，请正常退出此 PecoFence 安装版。
zh_CN.DisconnectFirst=卸载前请打开兼容组件设置，选择 6 断开关联、8 取消菜单注册（如已注册）；如果不再需要补丁，选择 7 恢复原版 WinRust 桌面并重启。卸载器不会覆盖 WinRust 外壳。
zh_CN.OtherLocation=此版本已安装在其他文件夹。请先备份配置并卸载。
zh_TW.CompatibilitySetup=設定 WinRust 相容元件
zh_TW.UsageGuide=線上使用說明
zh_TW.OpenCompatibilitySetup=開啟相容元件設定（需另行安裝 WinRust v0.9.1）
zh_TW.InvalidDestination=請選擇新的空資料夾，或已註冊的安裝位置。請勿覆寫其他可攜版。
zh_TW.ExitFirst=更新或解除安裝前，請正常結束此 PecoFence 安裝版。
zh_TW.DisconnectFirst=解除安裝前，請開啟相容元件設定，選擇 6 中斷連結、8 取消選單註冊（若已註冊）；若不再需要補丁，選擇 7 恢復原版 WinRust 桌面後重新啟動。解除安裝程式不會覆寫 WinRust 外殼。
zh_TW.OtherLocation=此版本已安裝於其他資料夾。請先備份設定並解除安裝。
ja.CompatibilitySetup=WinRust 互換性の設定
ja.UsageGuide=オンライン使用ガイド
ja.OpenCompatibilitySetup=互換性の設定を開く（WinRust v0.9.1 は別途インストールが必要）
ja.InvalidDestination=新しい空のフォルダー、または登録済みのインストール先を選択してください。他のポータブル版を上書きしないでください。
ja.ExitFirst=更新・アンインストール前に、このインストール版の PecoFence を通常終了してください。
ja.DisconnectFirst=アンインストール前に互換性の設定を開き、6 で連携を解除し、登録済みの場合は 8 でメニューを解除してください。パッチが不要なら 7 で公式 WinRust デスクトップを復元し、再起動してください。アンインストーラーは WinRust シェルを上書きしません。
ja.OtherLocation=別のフォルダーにインストール済みです。設定をバックアップしてからアンインストールしてください。

[Code]
const
  UninstallKey = 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{#ProductId}_is1';
  RunKey = 'Software\Microsoft\Windows\CurrentVersion\Run';

function SamePath(const A, B: String): Boolean;
begin
  Result := CompareText(RemoveBackslashUnlessRoot(ExpandFileName(A)),
    RemoveBackslashUnlessRoot(ExpandFileName(B))) = 0;
end;

function NonEmptyDirectory(const Path: String): Boolean;
var F: TFindRec;
begin
  Result := False;
  if FindFirst(AddBackslash(Path) + '*', F) then begin
    try
      repeat
        if (F.Name <> '.') and (F.Name <> '..') then begin
          Result := True;
          Break;
        end;
      until not FindNext(F);
    finally
      FindClose(F);
    end;
  end;
end;

function RunningHere(): Boolean;
var Locator, Service, Found, P: Variant; I: Integer; Path: String;
begin
  Result := False;
  Path := ExpandConstant('{app}\Enhanced\pecofence.exe');
  try
    Locator := CreateOleObject('WbemScripting.SWbemLocator');
    Service := Locator.ConnectServer('.', 'root\CIMV2');
    Found := Service.ExecQuery('SELECT * FROM Win32_Process WHERE Name = ''pecofence.exe'' OR Name = ''pecofence-watchdog.exe'' OR Name = ''pecofence-shell.exe''');
    for I := 0 to Found.Count - 1 do begin
      P := Found.ItemIndex(I);
      if not VarIsNull(P.ExecutablePath) then begin
        if SamePath(ExtractFileDir(P.ExecutablePath), ExtractFileDir(Path)) then begin
          Result := True;
          Break;
        end;
      end;
    end;
  except
    { Fall back to the named-instance mutex if WMI is unavailable. Never force-stop anything. }
    if FileExists(Path) then
      Result := CheckForMutexes('Local\PecoFence.SingleInstance.winrust-enhanced,Local\openFence.SingleInstance.winrust-enhanced');
  end;
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var PreviousDir, Destination: String;
begin
  Result := '';
  Destination := ExpandConstant('{app}');
  if RegQueryStringValue(HKCU, UninstallKey, 'InstallLocation', PreviousDir) and DirExists(PreviousDir) then begin
    if not SamePath(PreviousDir, Destination) then
      Result := CustomMessage('OtherLocation')
    else if RunningHere() then
      Result := CustomMessage('ExitFirst');
  end else if NonEmptyDirectory(Destination) then
    Result := CustomMessage('InvalidDestination')
  else if RunningHere() then
    Result := CustomMessage('ExitFirst');
end;

function HasOwnedBridge(): Boolean;
var S: AnsiString; Marker, Config: String;
begin
  Result := False;
  Marker := ExpandConstant('{userappdata}\rust-explorer\pecofence-config.txt');
  Config := ExpandConstant('{app}\Enhanced\config\config.json');
  if FileExists(Marker) then begin
    if not LoadStringFromFile(Marker, S) then begin
      Result := True; { Can't reliably establish ownership; fail safe. }
      Exit;
    end;
    if Trim(UTF8Decode(S)) <> '' then
      Result := SamePath(Trim(UTF8Decode(S)), Config);
  end;
  if FileExists(ExpandConstant('{app}\menu-integration\install-state\installed-state.json')) then
    Result := True;
end;

function InitializeUninstall(): Boolean;
begin
  Result := False;
  if RunningHere() then
    MsgBox(CustomMessage('ExitFirst'), mbError, MB_OK)
  else if HasOwnedBridge() then
    MsgBox(CustomMessage('DisconnectFirst'), mbError, MB_OK)
  else
    Result := True;
end;

procedure RemoveOwnedStartup(const Name: String);
var Cmd, Exe: String;
begin
  Exe := ExpandConstant('{app}\Enhanced\pecofence.exe');
  if RegQueryStringValue(HKCU, RunKey, Name, Cmd) then begin
    Cmd := Trim(Cmd);
    if (CompareText(Cmd, Exe) = 0) or
       (CompareText(Cmd, '"' + Exe + '"') = 0) or
       (CompareText(Cmd, '"' + Exe + '" --portable') = 0) or
       (CompareText(Cmd, Exe + ' --portable') = 0) then
      RegDeleteValue(HKCU, RunKey, Name);
  end;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then begin
    RemoveOwnedStartup('PecoFence');
    RemoveOwnedStartup('openFence');
  end;
  { Installer-owned files only. No recursive deletion of config or user files. }
end;
