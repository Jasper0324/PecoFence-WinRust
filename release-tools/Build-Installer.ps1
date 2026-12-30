# Build the installer from the verified public r4 ZIP (never from a running installation).
[CmdletBinding()]
param(
 [Parameter(Mandatory)][string]$PortableZip,
 [Parameter(Mandatory)][string]$Iscc,
 [Parameter(Mandatory)][string]$OutputDir,
 [switch]$TestIdentity
)
$ErrorActionPreference='Stop'
$repo=Split-Path -Parent $PSScriptRoot
$zipHash='07c410bdef0695d47d9b274bd10e5305a6d3ecb2f161d390d1a004db21436c53'
if((Get-FileHash -LiteralPath $PortableZip -Algorithm SHA256).Hash -ine $zipHash){throw 'Expected the exact published r4 portable ZIP.'}
$compilerVersion=& $Iscc --version
if($LASTEXITCODE -ne 0 -or "$compilerVersion" -cne '7.1.0'){throw 'Expected Inno Setup 7.1.0 (see packaging/inno/toolchain.json).'}
$stage=Join-Path ([IO.Path]::GetTempPath()) ('PecoFence-WinRust-Installer-'+[guid]::NewGuid().ToString('N'))
[void](New-Item -ItemType Directory -Path $stage)
Expand-Archive -LiteralPath $PortableZip -DestinationPath $stage
$payload=Join-Path $stage 'PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64'
$manifestPath=Join-Path $payload 'release-manifest.json'
$manifest=Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$checksumPath=Join-Path $payload 'SHA256SUMS.txt'
$allowed=@()
foreach($line in Get-Content -LiteralPath $checksumPath){
 if($line -notmatch '^([0-9a-f]{64})  (.+)$'){throw 'Malformed checksum file'}
 $hash=$Matches[1]; $rel=$Matches[2]
 if((Get-FileHash -LiteralPath (Join-Path $payload $rel) -Algorithm SHA256).Hash -ine $hash){throw "Hash mismatch: $rel"}
 $allowed+=$rel
}
if($allowed.Count -ne 27){throw 'Unexpected r4 payload'}
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'QUICK-START.md') -Destination (Join-Path $payload 'QUICK-START.md')
foreach($lang in 'zh-CN','zh-TW','ja'){
 Copy-Item -LiteralPath (Join-Path $PSScriptRoot "docs\QUICK-START.$lang.md") -Destination (Join-Path $payload "docs\QUICK-START.$lang.md")
}
$manifest | Add-Member -NotePropertyName distribution -NotePropertyValue 'Windows installer; same r3 binaries, updated multilingual instructions' -Force
$utf8=[Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllText($manifestPath,($manifest | ConvertTo-Json -Depth 8)+"`n",$utf8)
$hashes=foreach($rel in ($allowed|Sort-Object)){((Get-FileHash -LiteralPath (Join-Path $payload $rel) -Algorithm SHA256).Hash.ToLowerInvariant()+"  "+$rel)}
[IO.File]::WriteAllLines($checksumPath,[string[]]$hashes,$utf8)
[void](New-Item -ItemType Directory -Path $OutputDir -Force)
$arguments=@("/DPayloadDir=$payload","/DOutputDir=$OutputDir")
if($TestIdentity){$arguments+='/DTestIdentity=isolated-r4'}
$arguments+=(Join-Path $repo 'packaging\inno\pecofence-winrust.iss')
& $Iscc @arguments
if($LASTEXITCODE -ne 0){throw 'Inno Setup packaging failed'}
Write-Output "Verified installer payload: $payload"
