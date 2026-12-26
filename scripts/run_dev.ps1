param([string]$Config)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot
Push-Location $root
try {
$options=@()
$flavor='Client'
if(!$Config){$Config=Join-Path $root 'license_config.json'}
if((Get-Content -LiteralPath $Config -Raw | ConvertFrom-Json).DEVELOPER_PUBLIC_KEY){$flavor='Developer'}
if(!$Config){$Config=Join-Path $root 'license_config.json'}
 $keys=Get-Content -LiteralPath $Config -Raw | ConvertFrom-Json
 $customer=[Convert]::FromBase64String($keys.LICENSE_PUBLIC_KEY)
 if($customer.Length -ne 32){throw 'Invalid customer public key'}
 $options+="--dart-define=LICENSE_PUBLIC_KEY=$([Convert]::ToBase64String($customer))"
 foreach($k in @('LICENSE_API_URL','LICENSE_CONTACT')){if($keys.$k){$options+="--dart-define=$k=$($keys.$k)"}}
 if($flavor -eq 'Developer'){
  if(!$keys.DEVELOPER_PUBLIC_KEY){throw 'Independent DEVELOPER_PUBLIC_KEY required. Runtime also requires signed developer.json.'}
  $dev=[Convert]::FromBase64String($keys.DEVELOPER_PUBLIC_KEY)
  if($dev.Length -ne 32 -or [Convert]::ToBase64String($dev) -ceq [Convert]::ToBase64String($customer)){throw 'Invalid developer public key'}
  $options+='--dart-define=DEVELOPER_BUILD=true'
  $options+="--dart-define=DEVELOPER_PUBLIC_KEY=$([Convert]::ToBase64String($dev))"
 }
flutter run -d windows @options
if($LASTEXITCODE){throw 'Launch failed'}
}finally{Pop-Location}
