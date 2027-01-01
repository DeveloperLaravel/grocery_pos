param(
 [ValidateSet('Developer','Client')]$Flavor='Developer',
 [ValidateSet('Android','Windows')]$Platform='Android',
 [string]$Config='E:\grocery_pos\license_config.json',
 [string]$Seed='-'
)
$ErrorActionPreference='Stop'
Push-Location (Split-Path $PSScriptRoot)
$original=@{}
try {
 if(!(Test-Path -LiteralPath $Config -PathType Leaf)){throw 'Missing client config'}
 if($Flavor -eq 'Developer'){
  dart license_manager/bin/developer_setup.dart $Config $Seed
  if($LASTEXITCODE){throw 'Developer setup failed'}
  $Config=Join-Path $PWD developer_config.json
 }
 $keys=Get-Content -LiteralPath $Config -Raw -Encoding UTF8|ConvertFrom-Json
 if([Convert]::FromBase64String($keys.LICENSE_PUBLIC_KEY).Length -ne 32){throw 'Invalid client key'}
 flutter pub get --offline
 if($LASTEXITCODE){flutter pub get}
 if($LASTEXITCODE){throw 'Dependency resolution failed'}
 $dest=Join-Path $PWD "dist\$Platform\$Flavor"
 if($Platform -eq 'Windows'){
  & "$PSScriptRoot\build_pos.ps1" -Config $Config -Flavor $Flavor -Destination $dest
  return
 }
 $opts=@("--dart-define=LICENSE_PUBLIC_KEY=$($keys.LICENSE_PUBLIC_KEY)")
 foreach($k in 'LICENSE_API_URL','LICENSE_CONTACT'){if($keys.$k){$opts+="--dart-define=$k=$($keys.$k)"}}
 if($Flavor -eq 'Developer'){
  $opts+='--dart-define=DEVELOPER_BUILD=true'
  $opts+="--dart-define=DEVELOPER_PUBLIC_KEY=$($keys.DEVELOPER_PUBLIC_KEY)"
  if(!$env:GROCERY_KEYSTORE -and (Test-Path "$HOME\.android\debug.keystore")){
   Write-Warning 'Using existing Android debug certificate for local developer APK'
   foreach($name in 'GROCERY_KEYSTORE','GROCERY_STORE_PASSWORD','GROCERY_KEY_ALIAS','GROCERY_KEY_PASSWORD'){
    $original[$name]=[Environment]::GetEnvironmentVariable($name)
   }
   $env:GROCERY_KEYSTORE="$HOME\.android\debug.keystore"
   $env:GROCERY_STORE_PASSWORD='android'
   $env:GROCERY_KEY_ALIAS='androiddebugkey'
   $env:GROCERY_KEY_PASSWORD='android'
  }
 }else{$opts+='--dart-define=DEVELOPER_BUILD=false'}
 if(!$env:GROCERY_KEYSTORE){throw 'Configure Android release signing (GROCERY_KEYSTORE)'}
 flutter build apk --release --no-pub @opts
 $apk='build\app\outputs\flutter-apk\app-release.apk'
 if($LASTEXITCODE -or !(Test-Path $apk)){throw 'Android build failed'}
 New-Item -ItemType Directory -Path $dest -Force|Out-Null
 $out=Join-Path $dest "GroceryPOS-$Flavor.apk"
 if(Test-Path $out){Move-Item -LiteralPath $out -Destination "$out.previous-$([guid]::NewGuid())"}
 Copy-Item -LiteralPath $apk -Destination $out
 Write-Output $out
}finally{
 foreach($name in $original.Keys){[Environment]::SetEnvironmentVariable($name,$original[$name])}
 Pop-Location
}
