Write-Host "--------------------------------------------"
Write-Host " Day 3: https://adventofcode.com/2026/day/3 "
Write-Host "--------------------------------------------"
Write-Host

$matrix = [System.Collections.Generic.List[System.Collections.Generic.List[string]]]::new()

foreach ($line in [System.IO.File]::ReadLines("$PSScriptRoot/data.txt")) {
	$row = [System.Collections.Generic.List[string]]::new()
	foreach ($char in $line.ToCharArray()) {
		$row.Add($char)
	}

	$matrix.Add($row)
}

function PrintSquare {
	param($x,$y)
	process {
		return "$($x+1), $($y+1) $($matrix[$x][$y])"
	}
}

# function IsTopLeftCornerOfSquare {
	# param($x, $y)
	# process {
		# for ($y1 = $y; $y1 -lt ($matrix[$x].Count - 1); $y1++) {
			# if ($matrix[$x][$y1] -ne "#") { continue }
			# if (IsSquare $x $y1) { return $true }
		# }

		# return $false
	# }
# }

# function IsSquare {
# 	param ($x, $y)
# 	process {
# 		# find top right corner (inbound and "#")
# 		$y1 = $y + 1
# 		while (($y1 -lt ($matrix[$x].Count - 1)) -and ($matrix[$x][$y1] -ne "#")) {
# 			$y1++
# 		}
		
# 		if ($matrix[$x][$y1] -ne "#") { return $false }

# 		# check bottom left, bottom right corners
# 		$dist = $y1 - $y
# 		$x1   = $x + $dist 
		
# 		# bottom left not corresponding (outbound or not "#")
# 		if ($x1 -ge $matrix.Count -or $matrix[$x1][$y] -eq ".") { return $false }
# 		# bottom right not corresponding
# 		if ($matrix[$x1][$y1] -eq ".") { return $false }

# 		Write-Host "top left : $($x+1),$($y+1) $($matrix[$x][$y])"
# 		Write-Host "top right: $($x+1),$($y1+1) $($matrix[$x][$y1])"
# 		Write-Host "bot left : $($x1+1),$($y+1) $($matrix[$x1][$y])"
# 		Write-Host "bot right: $($x1+1),$($y1+1) $($matrix[$x1][$y1])`n"

# 		return $true
# 	}
# }

function IsSquare {
	param (
		$x, $y,
		$dist
	)
	process {
		$x0 = $x;         $y0 = $y         # top left
		$x1 = $x + $dist; $y1 = $y         # bottom left
		$x2 = $x + $dist; $y2 = $y + $dist # bottom right
		$x3 = $x;         $y3 = $y + $dist # top right

		if (($x + $dist) -ge $matrix.Count) { return $false }
		if (($y + $dist) -ge $matrix[$x].Count -or ($y + $dist) -ge $matrix[$x1].Count) { return $false }

		if ($matrix[$x0][$y0] -ne "#") { return $false }
		if ($matrix[$x1][$y1] -ne "#") { return $false }
		if ($matrix[$x2][$y2] -ne "#") { return $false }
		if ($matrix[$x3][$y3] -ne "#") { return $false }

		return $true
	}
}

$squares = 0

for ($x = 0; $x -lt $matrix.Count; $x++) {
for ($y = 0; $y -lt $matrix[$x].Count; $y++) {
	$topLeft = $matrix[$x][$y]
	if ($topLeft -ne "#") { continue } # can't be a square of trees if not a tree

	# is a tree: check for every tree in the same row
	# > get the distance of that tree and check the other corners
	for ($y1 = $y+1; $y1 -lt $matrix[$x].Count; $y1++) {
		$topRight = $matrix[$x][$y1]
		if ($topRight -ne "#") { continue } # not a tree
		
		$dist = $y1 - $y
		if (IsSquare $x $y $dist) { $squares++ }
	}
}
}

Write-Host "Part 1: " $squares
Write-Host
Write-Host "--------------------------------------------"