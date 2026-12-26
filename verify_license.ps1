$ErrorActionPreference='Stop'
$dir=New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid().ToString()))
Push-Location "$PSScriptRoot/license_manager"
try {
 dart run tool/fixture.dart $dir.FullName
 if($LASTEXITCODE){throw 'Fixture failed'}
} finally {Pop-Location}
Set-Location $PSScriptRoot
flutter test --no-pub -j 1 --dart-define=DEVELOPER_BUILD=true "--dart-define=TEST_ISSUER_DIR=$($dir.FullName)" "--dart-define-from-file=$dir/config.json" "--dart-define=TEST_LICENSE=$dir/test.license"
exit $LASTEXITCODE

