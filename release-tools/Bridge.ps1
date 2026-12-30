<#
.SYNOPSIS
  Opt-in PecoFence-WinRust bridge installer/restore tool.
.DESCRIPTION
  Supports ONLY official WinRust v0.9.1 x64 with the matching stock or this release's
  rust-explorer SHA-256. It never stops the desktop shell, forces a reboot, changes
  system security policies, or deletes desktop files. Install/Restore require admin.
  Connect/Disconnect are per-user operations, not administrator operations.
#>
[CmdletBinding(SupportsShouldProcess=$true)]
param(
    [ValidateSet('Status','Install','Restore','Connect','Disconnect')]
    [string]$Action = 'Status',
    [string]$WinRustRoot = (Join-Path $env:ProgramFiles 'WinRust'),
    [string]$ExplorerDirectory = (Join-Path $env:ProgramFiles 'rust-explorer')
)
$ErrorActionPreference='Stop'
$package = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $package 'release-manifest.json'
if (!(Test-Path -LiteralPath $manifestPath -PathType Leaf)) { throw 'Run from the extracted release package, not the source checkout.' }
$manifest = Get-Content -LiteralPath $manifestPath -Encoding UTF8 -Raw | ConvertFrom-Json
$stockExpected='0DB4C715B5986DBBA5D3A30E681714E893DE8E03A5433FB5719768A5589BDA64'
if ($manifest.winrustVersion -ne 'v0.9.1' -or $manifest.officialRustExplorerSha256 -ne $stockExpected -or $manifest.patchedRustExplorerSha256 -notmatch '^[0-9A-Fa-f]{64}$') { throw 'Invalid release manifest.' }
$patchedExpected=[string]$manifest.patchedRustExplorerSha256
$source=Join-Path $package 'compatibility-bridge\rust-explorer.exe'
$target=Join-Path ( [IO.Path]::GetFullPath($ExplorerDirectory) ) 'rust-explorer.exe'
$versionFile=Join-Path ( [IO.Path]::GetFullPath($WinRustRoot) ) 'version.txt'
$backup="$target.pecofence-v0.9.1-official"
$config=Join-Path $package 'Enhanced\config\config.json'
$markerDir=Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'rust-explorer'
$marker=Join-Path $markerDir 'pecofence-config.txt'
function Hash([string]$Path) {
    if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { return $null }
    $item=Get-Item -LiteralPath $Path -Force
    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Unexpected reparse point: $Path" }
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash
}
function IsAdmin {
    ([Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}
function CheckVersion {
    if (!(Test-Path -LiteralPath $versionFile -PathType Leaf) -or (Get-Content -LiteralPath $versionFile -Encoding UTF8 -Raw).Trim() -ne 'v0.9.1') { throw 'This package supports WinRust v0.9.1 only. No files changed.' }
}
function SwapVerified([string]$Destination,[string]$From,[string]$CurrentHash,[string]$NewHash) {
    # Every path is explicit. Preserve the previous on-disk executable even if
    # Windows keeps the old image mapped until logout/reboot.
    if ((Hash $Destination) -ne $CurrentHash -or (Hash $From) -ne $NewHash) { throw 'Executable hash changed; refusing to swap.' }
    $nonce=[Guid]::NewGuid().ToString('N')
    $stage="$Destination.pecofence-stage-$nonce"
    $previous="$Destination.pecofence-previous-$nonce"
    $moved=$false
    try {
        Copy-Item -LiteralPath $From -Destination $stage -ErrorAction Stop
        if ((Hash $stage) -ne $NewHash) { throw 'Staging hash mismatch.' }
        Move-Item -LiteralPath $Destination -Destination $previous -ErrorAction Stop
        $moved=$true
        Move-Item -LiteralPath $stage -Destination $Destination -ErrorAction Stop
        if ((Hash $Destination) -ne $NewHash) { throw 'Installed hash mismatch.' }
        Write-Output "Previous executable retained: $previous"
    } catch {
        # Restore only what this operation moved. Never remove an unrelated file.
        if ($moved -and (Test-Path -LiteralPath $previous -PathType Leaf)) {
            if (Test-Path -LiteralPath $Destination -PathType Leaf) {
                Move-Item -LiteralPath $Destination -Destination "$Destination.pecofence-failed-$nonce" -ErrorAction Stop
            }
            Move-Item -LiteralPath $previous -Destination $Destination -ErrorAction Stop
            if ((Hash $Destination) -ne $CurrentHash) { throw 'Rollback hash mismatch; stop and inspect retained backup.' }
        }
        throw
    } finally {
        if ((Hash $stage) -eq $NewHash) { Remove-Item -LiteralPath $stage -ErrorAction SilentlyContinue }
    }
}
switch ($Action) {
 'Status' {
    $version=if(Test-Path -LiteralPath $versionFile -PathType Leaf){(Get-Content -LiteralPath $versionFile -Encoding UTF8 -Raw).Trim()}else{'not found'}
    $h=Hash $target
    $state=if($h -eq $stockExpected){'official v0.9.1'}elseif($h -eq $patchedExpected){'this release'}elseif(!$h){'not installed'}else{'unsupported/other build'}
    [pscustomobject]@{WinRustVersion=$version;ReplaceExplorer=((Get-ItemProperty -LiteralPath 'HKCU:\Software\rs-shell' -ErrorAction SilentlyContinue).ReplaceExplorer -eq 1);NativeDesktop=((Get-ItemProperty -LiteralPath 'HKCU:\Software\rs-shell' -ErrorAction SilentlyContinue).NativeDesktop -eq 1);DesktopComponent=$state;Target=$target;StockBackupVerified=((Hash $backup) -eq $stockExpected);PortableConfigPresent=(Test-Path -LiteralPath $config -PathType Leaf);BridgeMarkerPresent=(Test-Path -LiteralPath $marker -PathType Leaf)}
 }
 'Install' {
    CheckVersion
    $current=Hash $target
    if ($current -eq $patchedExpected) { Write-Output 'Already installed; no change.'; break }
    if ($current -ne $stockExpected) { throw 'Unknown existing shell binary. Refusing to overwrite; restore the verified official v0.9.1 component first.' }
    if ((Hash $source) -ne $patchedExpected) { throw 'Packaged patch hash mismatch.' }
    if ((Test-Path -LiteralPath $backup) -and (Hash $backup) -ne $stockExpected) { throw 'Existing backup does not match stock; refusing to overwrite.' }
    if ($PSCmdlet.ShouldProcess($target,'Back up official shell and install matching PecoFence-compatible executable; restart required')) {
       if (!(IsAdmin)) { throw 'Open PowerShell as administrator of the same Windows account and retry.' }
       if (!(Test-Path -LiteralPath $backup)) { Copy-Item -LiteralPath $target -Destination $backup -ErrorAction Stop }
       if ((Hash $backup) -ne $stockExpected) { throw 'Official backup verification failed.' }
       SwapVerified $target $source $stockExpected $patchedExpected
       Write-Output 'Patch installed. Save work and restart Windows yourself. The original official backup is retained.'
    }
 }
 'Restore' {
    CheckVersion
    $current=Hash $target
    if ($current -eq $stockExpected) { Write-Output 'Official component already active on disk; no change.'; break }
    if ($current -ne $patchedExpected -or (Hash $backup) -ne $stockExpected) { throw 'Unexpected current binary or missing official backup. Nothing changed.' }
    if ($PSCmdlet.ShouldProcess($target,'Restore exact verified official v0.9.1 shell; restart required')) {
       if (!(IsAdmin)) { throw 'Open PowerShell as administrator of the same Windows account and retry.' }
       SwapVerified $target $backup $patchedExpected $stockExpected
       Write-Output 'Original official component restored. Save work and restart Windows yourself. Backup retained.'
    }
 }
 'Connect' {
    CheckVersion
    if ((Hash $target) -ne $patchedExpected) { throw 'Install the matching bridge and restart first.' }
    if (IsAdmin) { throw 'Connect is a per-user operation. Run in a normal, non-elevated PowerShell.' }
    if (!(Test-Path -LiteralPath $config -PathType Leaf)) { throw 'Open Enhanced\pecofence.exe once, then exit it normally so config.json exists.' }
    try { $cfg=Get-Content -LiteralPath $config -Encoding UTF8 -Raw | ConvertFrom-Json }
    catch { throw 'Cannot parse the local UTF-8 configuration. Exit PecoFence normally and retry.' }
    if ($cfg.settings.hideRealIcons -isnot [bool] -or $cfg.settings.hideRealIcons -or $cfg.settings.hideInboxWhenIconsShown -isnot [bool] -or !$cfg.settings.hideInboxWhenIconsShown) { throw 'Set hideRealIcons=false and hideInboxWhenIconsShown=true in the portable PecoFence settings first; no configuration changed.' }
    $absolute=(Resolve-Path -LiteralPath $config).Path
    if (Test-Path -LiteralPath $marker -PathType Leaf) {
       if ((Get-Content -LiteralPath $marker -Encoding UTF8 -Raw).Trim() -ieq $absolute) { Write-Output 'Bridge already connected.'; break }
       throw 'An existing bridge marker points elsewhere; refusing to replace it. Back it up and review manually.'
    }
    if ($PSCmdlet.ShouldProcess($marker,'Connect the current user to this portable configuration')) {
       New-Item -ItemType Directory -Path $markerDir -Force | Out-Null
       [IO.File]::WriteAllText($marker,$absolute,[Text.UTF8Encoding]::new($false))
       Write-Output 'Bridge connected. Launch PecoFence with Open-Settings.cmd.'
    }
 }
 'Disconnect' {
    if (IsAdmin) { throw 'Disconnect is a per-user operation. Run in normal PowerShell.' }
    if (!(Test-Path -LiteralPath $marker -PathType Leaf)) { Write-Output 'Bridge marker absent.'; break }
    if ((Get-Content -LiteralPath $marker -Encoding UTF8 -Raw).Trim() -ine ([IO.Path]::GetFullPath($config))) { throw 'Marker belongs to a different portable copy; refusing to remove it.' }
    if ($PSCmdlet.ShouldProcess($marker,'Disconnect this portable instance')) {
       Remove-Item -LiteralPath $marker
       Write-Output 'Disconnected. The patched desktop will restore ordinary icons on its next check.'
    }
 }
}
