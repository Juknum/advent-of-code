Write-Host "--------------------------------------------"
Write-Host " Day 1: https://adventofcode.com/2026/day/1 "
Write-Host "--------------------------------------------"
Write-Host

Write-Host "Three most often appearing IDs:"
Get-Content -Path "$PSScriptRoot/data.txt"
	| ForEach-Object { $hash = @{} } { if ($_ -in $hash.Keys) { $hash[$_] += 1 } else { $hash[$_] = 1 } } {$hash.GetEnumerator()}
	| Sort-Object -Property:Value
	| Select-Object -Last 3
	| ForEach-Object { $res = 1 } { $res *= $_.Key } { $res }

Write-Host
Write-Host "Three least often appearing IDs:"
Get-Content -Path "$PSScriptRoot/data.txt"
	| ForEach-Object { $hash = @{} } { if ($_ -in $hash.Keys) { $hash[$_] += 1 } else { $hash[$_] = 1 } } {$hash.GetEnumerator()}
	| Sort-Object -Property:Value
	| Select-Object -First 3
	| ForEach-Object { $res = 1 } { $res *= $_.Key } { $res }

Write-Host
Write-Host "--------------------------------------------"