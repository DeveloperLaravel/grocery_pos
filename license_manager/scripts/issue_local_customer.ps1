param([Parameter(Mandatory=$true)][string]$PosRoot)
$PosRoot=(Resolve-Path -LiteralPath $PosRoot).Path
$ErrorActionPreference='Stop'
$config=Join-Path $PosRoot 'license_config.json'
Push-Location $PosRoot
try {
    $dest=Join-Path ([Environment]::GetFolderPath('Desktop')) 'customer_lifetime.license'
    $id=[IO.Path]::GetTempFileName()
    $runner='build\pos_probe'
    if (!(Test-Path "$runner\grocery_pos.exe")) {
        flutter build windows --debug --dart-define-from-file=license_config.json -t lib/dev_session_probe.dart
        if ($LASTEXITCODE) { throw 'Flutter Windows build failed' }
        Copy-Item build\windows\x64\runner\Debug $runner -Recurse
    }
    flutter build bundle --debug --no-pub --target-platform windows-x64 --dart-define-from-file=license_config.json -t lib/dev_session_probe.dart --asset-dir=build/pos_probe/data/flutter_assets
    if ($LASTEXITCODE) { throw 'Bundle failed' }
    function Invoke-LicenseProbe([string]$Arguments) {
        $process=Start-Process "$runner\grocery_pos.exe" -WindowStyle Hidden -ArgumentList $Arguments -PassThru -Wait
        if ($process.ExitCode -ne 0) { throw "Probe failed ($($process.ExitCode))" }
    }
    Invoke-LicenseProbe ('"'+$id+'"')
    Push-Location (Split-Path $PSScriptRoot)
    try {
        flutter pub get --offline
        if ($LASTEXITCODE) { throw 'Issuer packages unavailable' }
        dart --packages=.dart_tool/package_config.json bin/lifetime.dart $config $id $dest
        if ($LASTEXITCODE) { throw 'Signing failed' }
    } finally { Pop-Location }
    Invoke-LicenseProbe ('--activate-license "'+$dest+'"')
    Invoke-LicenseProbe '--verify startup'
    Write-Output "Activated and verified /home on restart. $dest"
} finally {
    if ($id) { Remove-Item -LiteralPath $id -ErrorAction SilentlyContinue }
    Pop-Location
}
