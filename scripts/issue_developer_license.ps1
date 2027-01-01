param(
 [Parameter(Mandatory)][string]$Fingerprint,
 [Parameter(Mandatory)][ValidateRange(1,36500)][int]$Duration,
 [ValidateSet('Days','Months')]$Unit='Days',
 [Parameter(Mandatory)][string[]]$Permissions,
 [string]$Config='E:\grocery_pos\license_config.json',
 [string]$Seed='-'
)
$ErrorActionPreference='Stop'
dart "$PSScriptRoot\..\license_manager\bin\developer_setup.dart" $Config $Seed $Fingerprint $Duration $Unit ($Permissions -join ',')
if($LASTEXITCODE){throw 'Issuance failed. Include dashboard explicitly.'}
