Write-Host "--------------------------------------------"
Write-Host " Day 2: https://adventofcode.com/2026/day/2 "
Write-Host "--------------------------------------------"
Write-Host

$program = (Get-Content -Path "$PSScriptRoot/data.txt").ToCharArray()
$start   = "r"
$colors  = @{
	"r" = @{ "r" = 6; "o" = 1; "y" = 2; "g" = 3; "b" = 4; "v" = 5 }
	"o" = @{ "r" = 5; "o" = 6; "y" = 1; "g" = 2; "b" = 3; "v" = 4 }
	"y" = @{ "r" = 4; "o" = 5; "y" = 6; "g" = 1; "b" = 2; "v" = 3 }
	"g" = @{ "r" = 3; "o" = 4; "y" = 5; "g" = 6; "b" = 1; "v" = 2 } 
	"b" = @{ "r" = 2; "o" = 3; "y" = 4; "g" = 5; "b" = 6; "v" = 1 }
	"v" = @{ "r" = 1; "o" = 2; "y" = 3; "g" = 4; "b" = 5; "v" = 6 }
}

Write-Host "Part 1:"
$dist = 0
$prev = $start

$program | ForEach-Object { 
	$dist += $colors["$prev"]["$_"]
	$prev  = "$_"
}

Write-Host $dist
Write-Host

Write-Host "Part 2:"
$dist = 0
$prev = $start

$remaining = @{}

$program | ForEach-Object { $remaining["$_"] += 1 }
$program | ForEach-Object {

	$bestMove = -1
	$bestChar = $null

	foreach ($char in $remaining.Keys) {
		if ($remaining[$char] -eq 0) { continue }
		
		$move = $colors[$prev][$char]
		if ($move -lt $bestMove) { continue }
	
		$bestMove = $move
		$bestChar = $char
	}
	
	$remaining[$bestChar] -= 1
	$dist += $bestMove
	$prev  = $bestChar
}

Write-Host $dist
Write-Host
Write-Host "--------------------------------------------"