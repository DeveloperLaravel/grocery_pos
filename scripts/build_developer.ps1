param([switch]$Shortcut,[string]$Config,[string]$Destination)
& "$PSScriptRoot/build_pos.ps1" -Flavor Developer @PSBoundParameters
