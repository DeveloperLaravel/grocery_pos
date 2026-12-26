param([switch]$Shortcut,[string]$Destination)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot
Push-Location $root
try {
 $flavor='LicenseManager'
 $exe='license_manager.exe'
 $options=@()
 
 if(!$Destination){$Destination=Join-Path $root "dist\$flavor"}
 $Destination=[IO.Path]::GetFullPath($Destination)
 $release=Join-Path $root 'build\windows\x64\runner\Release'
 if($Destination.StartsWith($release,[StringComparison]::OrdinalIgnoreCase)){throw 'Invalid output path'}
 flutter build windows --release @options
 if($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath (Join-Path $release $exe)) -or !(Test-Path -LiteralPath (Join-Path $release 'data\app.so'))){throw 'Windows build failed'}
 $forbidden=Get-ChildItem -LiteralPath $release -Recurse -Force -File | Where-Object { $_.Name -match '\.(vault|seed|dpapi|sqlite.*|license|pem|key|ps1|dart)$|^(developer|license_config)\.json$|issuer.*\.exe$' -or ($flavor -eq 'Client' -and $_.Name -match 'developer|license_manager') }
 if($forbidden){throw 'Unexpected private or owner files in release'}
 $stage=$Destination+'.stage-'+[guid]::NewGuid().ToString()
 New-Item -ItemType Directory -Path $stage -Force | Out-Null
 Get-ChildItem -LiteralPath $release -Force | Copy-Item -Destination $stage -Recurse
 if(!(Test-Path -LiteralPath (Join-Path $stage $exe))){throw 'Staging failed'}
 if(Test-Path -LiteralPath $Destination){Move-Item -LiteralPath $Destination -Destination ($Destination+'.previous-'+[guid]::NewGuid().ToString())}
 Move-Item -LiteralPath $stage -Destination $Destination
 if($Shortcut){
  $link=(New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) "Grocery POS $flavor.lnk"))
  $link.TargetPath=Join-Path $Destination $exe
  $link.WorkingDirectory=$Destination
  $link.Save()
 }
 Write-Output $Destination
} finally {Pop-Location}
