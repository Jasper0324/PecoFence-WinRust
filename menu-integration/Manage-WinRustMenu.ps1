[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet("Register", "Unregister")][string]$Action,
    [string]$MenuDirectory = (Join-Path ([Environment]::GetFolderPath("LocalApplicationData")) "WinRust\desktop-menu.d"),
    [string]$StateDirectory = (Join-Path $PSScriptRoot "install-state"),
    [switch]$StageOnly
)
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$stem = 'pecofence-winrust-enhanced.new-fence'

function Full([string]$Path) {
    return [IO.Path]::GetFullPath($Path).TrimEnd([IO.Path]::DirectorySeparatorChar)
}
function Within([string]$Root, [string]$Path) {
    $prefix = (Full $Root) + [IO.Path]::DirectorySeparatorChar
    if (-not (Full $Path).StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Path is outside its expected directory: $Path"
    }
}
function Plain([string]$Path, [bool]$Directory) {
    if (Test-Path -LiteralPath $Path) {
        $item = Get-Item -LiteralPath $Path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 -or
            [bool]$item.PSIsContainer -ne $Directory) {
            throw "Expected a local, ordinary $(if ($Directory) {'directory'} else {'file'}): $Path"
        }
    }
}
function HashBytes([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($Bytes)).Replace('-', '') } finally { $sha.Dispose() }
}
function HashFile([string]$Path) {
    Plain $Path $false
    if (Test-Path -LiteralPath $Path) { return HashBytes ([IO.File]::ReadAllBytes($Path)) }
    return $null
}
function Put([string]$Path, [byte[]]$Bytes) {
    Plain $Path $false
    $parent = Split-Path -Parent $Path
    Plain $parent $true
    if (-not (Test-Path -LiteralPath $parent)) { [void](New-Item -Path $parent -ItemType Directory) }
    $tmp = Join-Path $parent ('.pecofence-' + [guid]::NewGuid().ToString('N') + '.tmp')
    Within $parent $tmp
    try {
        [IO.File]::WriteAllBytes($tmp, $Bytes)
        if (Test-Path -LiteralPath $Path) { [IO.File]::Replace($tmp, $Path, [NullString]::Value) }
        else { [IO.File]::Move($tmp, $Path) }
    } finally {
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp }
    }
}

$MenuDirectory = Full $MenuDirectory
$StateDirectory = Full $StateDirectory
$toolRoot = Full $PSScriptRoot
Within $toolRoot $StateDirectory
if ($StageOnly) {
    Within $toolRoot $MenuDirectory
    if ($MenuDirectory -ieq $StateDirectory) { throw 'Staging menu and backup state must be separate.' }
} else {
    $expected = Full (Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'WinRust\desktop-menu.d')
    # When the invoker is a sandbox with a redirected LocalAppData, it can pass only the
    # conventional real user-profile path explicitly, not another unrelated destination.
    $profileExpected = Full (Join-Path $env:USERPROFILE 'AppData\Local\WinRust\desktop-menu.d')
    if ($MenuDirectory -ine $expected -and $MenuDirectory -ine $profileExpected) {
        throw "Not the expected WinRust desktop-menu.d path: $MenuDirectory"
    }
}
Plain (Split-Path -Parent $MenuDirectory) $true
Plain $MenuDirectory $true
Plain (Split-Path -Parent $StateDirectory) $true
Plain $StateDirectory $true
$appearance = Join-Path $MenuDirectory ($stem + '.appearance')
$tsv = Join-Path $MenuDirectory ($stem + '.tsv')
$placement = Join-Path $appearance 'placement.txt'
$manifestPath = Join-Path $StateDirectory 'installed-state.json'
$oldTsv = Join-Path $StateDirectory 'original.tsv'
$oldPlacement = Join-Path $StateDirectory 'original-placement.txt'
Within $MenuDirectory $tsv
Within $MenuDirectory $appearance
Within $appearance $placement
Within $StateDirectory $manifestPath
Within $StateDirectory $oldTsv
Within $StateDirectory $oldPlacement
Plain $appearance $true
Plain $tsv $false
Plain $placement $false
Plain $manifestPath $false

function Backup([string]$Path, [string]$Destination) {
    if (Test-Path -LiteralPath $Path) {
        Plain $Destination $false
        if (Test-Path -LiteralPath $Destination) { throw "Backup already exists: $Destination" }
        Put $Destination ([IO.File]::ReadAllBytes($Path))
        return $true
    }
    return $false
}
function VerifyBackup([bool]$Existed, [string]$BackupFile, [string]$Sha) {
    if ($Existed -and (HashFile $BackupFile) -ne $Sha) { throw "Backup missing or changed: $BackupFile" }
}
function Restore([string]$Path, [bool]$Existed, [string]$BackupFile) {
    if ($Existed) { Put $Path ([IO.File]::ReadAllBytes($BackupFile)) }
    elseif (Test-Path -LiteralPath $Path) { Remove-Item -LiteralPath $Path }
}
function ReadState {
    $state = [IO.File]::ReadAllText($manifestPath, $utf8) | ConvertFrom-Json
    if ($state.Format -ne 1 -or $state.MenuDirectory -ine $MenuDirectory) {
        throw 'Backup manifest refers to another menu directory.'
    }
    VerifyBackup $state.HadTsv $oldTsv $state.OriginalTsvHash
    VerifyBackup $state.HadPlacement $oldPlacement $state.OriginalPlacementHash
    return $state
}
function EnsureUnchanged([string]$Path, [string]$InstalledHash, [string]$OriginalHash) {
    $hash = HashFile $Path
    if ($null -ne $hash -and $hash -ne $InstalledHash -and $hash -ne $OriginalHash) {
        throw "Registration file changed since install; nothing overwritten: $Path"
    }
}

if ($Action -eq 'Register') {
    $exe = Join-Path (Split-Path -Parent $toolRoot) 'Enhanced\pecofence.exe'
    $cli = Join-Path (Split-Path -Parent $toolRoot) 'Enhanced\pecofence-cli.exe'
    if (-not $StageOnly) {
        foreach ($file in @($exe, $cli)) {
            Plain $file $false
            if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "Enhanced build is not available: $file" }
        }
    }
    # WinRust passes each TSV field as a separate argument. Use the .winrust
    # marker for instance selection, including on systems without VBScript.
    $name = switch -Regex ((Get-UICulture).Name) {
        '^zh-(TW|HK|MO|Hant)' { '新增 PecoFence 圍欄'; break }
        '^zh' { '新建 PecoFence 栅栏'; break }
        '^ja' { 'PecoFence フェンスを作成'; break }
        default { 'New PecoFence fence' }
    }
    $tsvBytes = $utf8.GetBytes("PecoFence`r`n$exe`r`n$name`t--portable`t--no-hide-icons`t--new-fence`r`n")
    $placementBytes = $utf8.GetBytes("direct`r`n")
    $tHash = HashBytes $tsvBytes
    $pHash = HashBytes $placementBytes
    if (-not (Test-Path -LiteralPath $MenuDirectory)) { [void](New-Item -Path $MenuDirectory -ItemType Directory) }
    if (-not (Test-Path -LiteralPath $StateDirectory)) { [void](New-Item -Path $StateDirectory -ItemType Directory) }
    if (Test-Path -LiteralPath $manifestPath) {
        $state = ReadState
        if ($state.InstalledTsvHash -ne $tHash -or $state.InstalledPlacementHash -ne $pHash) {
            throw 'Requested content differs from the recorded install; unregister it first.'
        }
        EnsureUnchanged $tsv $tHash $state.OriginalTsvHash
        EnsureUnchanged $placement $pHash $state.OriginalPlacementHash
    } else {
        $appearanceExisted = Test-Path -LiteralPath $appearance
        $hadTsv = Backup $tsv $oldTsv
        $hadPlacement = Backup $placement $oldPlacement
        $state = [ordered]@{
            Format = 1
            MenuDirectory = $MenuDirectory
            HadAppearance = $appearanceExisted
            HadTsv = $hadTsv
            HadPlacement = $hadPlacement
            OriginalTsvHash = if ($hadTsv) { HashFile $oldTsv } else { $null }
            OriginalPlacementHash = if ($hadPlacement) { HashFile $oldPlacement } else { $null }
            InstalledTsvHash = $tHash
            InstalledPlacementHash = $pHash
        }
        Put $manifestPath ($utf8.GetBytes(($state | ConvertTo-Json)))
    }
    # Appearance first, then publish complete UTF-8 TSV. The native menu scans on opening.
    try {
        if (-not (Test-Path -LiteralPath $appearance)) { [void](New-Item -Path $appearance -ItemType Directory) }
        if ((HashFile $placement) -ne $pHash) { Put $placement $placementBytes }
        if ((HashFile $tsv) -ne $tHash) { Put $tsv $tsvBytes }
    } catch {
        # Original bytes remain available for a deliberate retry/unregister.
        throw
    }
    Write-Output "Registered: $tsv"
    Write-Output "Backup state: $manifestPath"
} else {
    if (-not (Test-Path -LiteralPath $manifestPath)) { Write-Output 'No recorded install; nothing removed.'; return }
    $state = ReadState
    EnsureUnchanged $tsv $state.InstalledTsvHash $state.OriginalTsvHash
    EnsureUnchanged $placement $state.InstalledPlacementHash $state.OriginalPlacementHash
    # Restore/remove TSV before appearance. No unrelated files or menu groups are touched.
    Restore $tsv $state.HadTsv $oldTsv
    Restore $placement $state.HadPlacement $oldPlacement
    Plain $appearance $true
    if (-not $state.HadAppearance -and (Test-Path -LiteralPath $appearance) -and
        @(Get-ChildItem -LiteralPath $appearance -Force).Count -eq 0) {
        Remove-Item -LiteralPath $appearance
    }
    # Keep the original backup and completed manifest as a uniquely named archive.
    $archive = Join-Path $StateDirectory ('rollback-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    Within $StateDirectory $archive
    [void](New-Item -Path $archive -ItemType Directory)
    foreach ($file in @($oldTsv, $oldPlacement, $manifestPath)) {
        if (Test-Path -LiteralPath $file) { Move-Item -LiteralPath $file -Destination $archive }
    }
    Write-Output "Unregistered and restored original menu files. Backups: $archive"
}
