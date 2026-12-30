# Interactive setup for the extracted public release. No automatic installation.
$ErrorActionPreference='Stop'
$package=Split-Path -Parent $PSScriptRoot
$bridge=Join-Path $PSScriptRoot 'Bridge.ps1'
if (!(Test-Path -LiteralPath (Join-Path $package 'release-manifest.json'))) {
    throw 'Download and extract the release ZIP; this is not a source-only installer.'
}
function Invoke-AdminBridge([ValidateSet('Install','Restore')][string]$Action) {
    # Elevation is visible and occurs only after the user chooses install/restore.
    $hostExe=Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    $arguments="-NoProfile -NoExit -ExecutionPolicy RemoteSigned -File ""$bridge"" -Action $Action -Confirm"
    Start-Process -FilePath $hostExe -ArgumentList $arguments -Verb RunAs -Wait
}
while ($true) {
    Write-Host ''
    Write-Host 'PecoFence-WinRust - v0.5.7 / WinRust v0.9.1 (unofficial)' -ForegroundColor Cyan
    Write-Host 'Requires WinRust v0.9.1 x64 in Replace Explorer mode (ReplaceExplorer=True, NativeDesktop=False).'
    Write-Host '1. Check status'
    Write-Host '2. Install matching WinRust desktop bridge (administrator approval)'
    Write-Host '3. Open portable PecoFence settings'
    Write-Host '4. Connect this portable copy to the bridge (normal user)'
    Write-Host '5. Register optional native desktop menu'
    Write-Host '6. Disconnect this portable configuration'
    Write-Host '7. Restore the verified original WinRust executable (administrator approval)'
    Write-Host '8. Unregister optional desktop menu'
    Write-Host '0. Exit'
    $choice=Read-Host 'Choose'
    try {
        switch ($choice) {
            '1' { & $bridge -Action Status | Format-List }
            '2' { Invoke-AdminBridge Install }
            '3' { Start-Process -FilePath (Join-Path $package 'Enhanced\pecofence.exe') -ArgumentList '--open-settings' }
            '4' { & $bridge -Action Connect -Confirm }
            '5' { & (Join-Path $package 'menu-integration\Manage-WinRustMenu.ps1') -Action Register }
            '6' { & $bridge -Action Disconnect -Confirm }
            '7' { Invoke-AdminBridge Restore }
            '8' { & (Join-Path $package 'menu-integration\Manage-WinRustMenu.ps1') -Action Unregister }
            '0' { return }
            default { Write-Host 'Choose one of the displayed numbers.' }
        }
    } catch {
        Write-Warning $_.Exception.Message
    }
}
