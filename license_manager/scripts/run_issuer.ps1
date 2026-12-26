$ErrorActionPreference='Stop'
Push-Location (Split-Path $PSScriptRoot)
try {flutter run -d windows; if($LASTEXITCODE){throw 'Launch failed'}}finally{Pop-Location}
