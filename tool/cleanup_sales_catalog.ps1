[CmdletBinding(SupportsShouldProcess)]
param()
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$old = Join-Path $root 'lib/features/master_data/products/presentation/pages/product_barcodes_page.dart'
$main = Join-Path $root 'lib/features/master_data/barcodes/presentation/pages/product_barcodes_page.dart'
if (!(Test-Path $old)) {return}
if (!(Test-Path $main) -or !(Test-Path (Join-Path $root 'pubspec.yaml'))) {throw 'Missing project or replacement page. No changes.'}
if ((Get-FileHash -Algorithm SHA256 -LiteralPath $old).Hash -ne '9CC9194285276270BBBD3868D494ED478F6760578FC5E1AB2EE24933537AEB48') {throw 'Local changes detected. Keeping file.'}
$refs = Get-ChildItem -LiteralPath $root -Recurse -File -Filter *.dart -Force | Where-Object {
 $_.FullName -ne $old -and $_.FullName -notmatch '[\\/](build|[.]dart_tool|[.]git)[\\/]'
} | Select-String -SimpleMatch 'product_barcodes_page.dart' | Where-Object {
 $_.Line -notmatch "^[ ]*import ['`"][^'`"]*/master_data/barcodes/presentation/pages/product_barcodes_page[.]dart['`"];[ ]*$"
}
if ($refs) { $refs | ForEach-Object {Write-Warning $_.Path};throw 'Check possible references first. Keeping file.' }
if ($PSCmdlet.ShouldProcess($old,'Remove verified unused barcode page')) {Remove-Item -LiteralPath $old}
