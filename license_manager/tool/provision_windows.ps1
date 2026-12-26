param(
    [Parameter(Mandatory=$true)][string]$Config,
    [switch]$VerifyOnly,
    [switch]$ResumeCreation
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Security
$configPath = (Resolve-Path -LiteralPath $Config).Path
$configObject = Get-Content -LiteralPath $configPath -Raw | ConvertFrom-Json
$root = Join-Path $env:LOCALAPPDATA 'GroceryPOS-Issuer'
$vault = Join-Path $root 'issuer.vault'
$credential = Join-Path $root 'password.dpapi'
$scope = [Security.Cryptography.DataProtectionScope]::CurrentUser
$dart = Join-Path (Split-Path (Get-Command dart.bat).Source) 'cache\dart-sdk\bin\dart.exe'
if (!(Test-Path -LiteralPath $dart)) { throw 'Flutter Dart SDK missing' }
if ($ResumeCreation) {
    if ($VerifyOnly -or (Test-Path -LiteralPath $vault) -or
        !(Test-Path -LiteralPath $credential) -or
        (Get-FileHash -LiteralPath (Join-Path $root 'license_config.previous.json')).Hash -ne (Get-FileHash -LiteralPath $configPath).Hash) {
        throw 'Cannot resume this creation.'
    }
} elseif (!$VerifyOnly) {
    if (Test-Path -LiteralPath $root) { throw 'Issuer directory already exists. No files changed.' }
    $valid = $false
    try { $valid = [Convert]::FromBase64String($configObject.LICENSE_PUBLIC_KEY).Length -eq 32 } catch {}
    if ($valid) { throw 'Refusing to replace an existing public key.' }
    $folder = New-Item -ItemType Directory -Path $root
    $acl = Get-Acl -LiteralPath $root
    $acl.SetAccessRuleProtection($true,$false)
    $user = [Security.Principal.WindowsIdentity]::GetCurrent().User
    $rule = New-Object Security.AccessControl.FileSystemAccessRule($user,'FullControl','ContainerInherit, ObjectInherit','None','Allow')
    $acl.AddAccessRule($rule)
    Set-Acl -LiteralPath $root -AclObject $acl
    Copy-Item -LiteralPath $configPath -Destination (Join-Path $root 'license_config.previous.json')
    $bytes = New-Object byte[] 32
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    try {
        $rng.GetBytes($bytes)
        $sealed = [Security.Cryptography.ProtectedData]::Protect($bytes,$null,$scope)
        [IO.File]::WriteAllBytes($credential,$sealed)
    } finally {
        [Array]::Clear($bytes,0,$bytes.Length)
        $rng.Dispose()
    }
}
$mode = if ($VerifyOnly) { 'verify' } else { 'create' }
$start = New-Object Diagnostics.ProcessStartInfo
$start.FileName = $dart
$start.WorkingDirectory = (Resolve-Path "$PSScriptRoot\..").Path
$start.Arguments = '--packages=.dart_tool/package_config.json tool/provision.dart ' + $mode + ' "' + $vault + '"'
$start.UseShellExecute = $false
$start.CreateNoWindow = $true
$start.RedirectStandardInput = $true
$start.RedirectStandardOutput = $true
$child = [Diagnostics.Process]::Start($start)
$raw = [Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes($credential),$null,$scope)
try {
    $child.StandardInput.WriteLine([Convert]::ToBase64String($raw))
} finally {
    $child.StandardInput.Close()
    [Array]::Clear($raw,0,$raw.Length)
}
$outputJson = $child.StandardOutput.ReadToEnd()
$child.WaitForExit()
if ($child.ExitCode -ne 0) { throw 'Issuer verification failed. Configuration unchanged.' }
$public = ($outputJson | ConvertFrom-Json).LICENSE_PUBLIC_KEY
if ([Convert]::FromBase64String($public).Length -ne 32) { throw 'Invalid public key' }
if ($VerifyOnly) {
    if ($public -cne $configObject.LICENSE_PUBLIC_KEY) { throw 'Public key mismatch' }
} else {
    $backup = Join-Path $root 'license_config.previous.json'
    if ((Get-FileHash -LiteralPath $backup).Hash -ne (Get-FileHash -LiteralPath $configPath).Hash) {
        throw 'Configuration changed during key creation.'
    }
    $configObject.LICENSE_PUBLIC_KEY = $public
    $temp = $configPath + '.' + [guid]::NewGuid().ToString() + '.tmp'
    [IO.File]::WriteAllText($temp,($configObject | ConvertTo-Json -Depth 20),[Text.UTF8Encoding]::new($false))
    [IO.File]::Replace($temp,$configPath,[System.Management.Automation.Language.NullString]::Value)
}
Write-Output 'Verified encrypted vault and public signing key.'
