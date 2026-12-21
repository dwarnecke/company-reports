Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$json=@'
[
  {"name": "Franchise Repair", "probability": 0.45, "fair_value": 93.12},
  {"name": "Platform Wins", "probability": 0.20, "fair_value": 139.93},
  {"name": "Merchant Unbundling", "probability": 0.20, "fair_value": 59.03},
  {"name": "Core Displacement", "probability": 0.08, "fair_value": 58.12},
  {"name": "Rail Bypass", "probability": 0.05, "fair_value": 48.91},
  {"name": "Creditor Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$ids=@('A','B','C','D','E','F')
$expectedNames=@('Franchise Repair','Platform Wins','Merchant Unbundling','Core Displacement','Rail Bypass','Creditor Restructuring')
$expectedOdds=[decimal[]]@(0.45,0.20,0.20,0.08,0.05,0.02)
$stages=& (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Case Both
$series=$json | ConvertFrom-Json
if($series.Count -ne $ids.Count){throw 'Incorrect JSON outcome count'}
[decimal]$weighted=0
[decimal]$probability=0
for($i=0;$i -lt $ids.Count;$i++){
    $row=$series[$i]
    $keys=$row.PSObject.Properties.Name -join ','
    if($keys -cne 'name,probability,fair_value'){throw 'Unexpected JSON schema'}
    $p=[decimal]$row.probability
    $v=[decimal]$row.fair_value
    $id=$ids[$i]
    if($p -ne $expectedOdds[$i] -or $row.name -cne $expectedNames[$i]){throw "JSON metadata mismatch $id"}
    if($p % [decimal]0.01 -ne 0 -or ($p -ge 0.10 -and $p % [decimal]0.05 -ne 0)){throw "Invalid probability increments $id"}
    $line=@($stages | Where-Object {$_ -like "Final $id |*"})
    if($line.Count -ne 1){throw "Missing or duplicate audited outcome $id"}
    $cells=$line[0] -split '\s*\|\s*'
    $recomputed=[decimal]0
    if($id -ne 'F'){$recomputed=[decimal]$cells[1]}
    elseif($cells[-1] -ne 'common 0'){throw 'Nonzero recovery'}
    if($v -ne $recomputed){throw "JSON value mismatch $id"}
    $weighted+=$p*$v
    $probability+=$p
}
if([Math]::Abs($probability-1) -gt [decimal]0.000000001){throw 'Probabilities fail to sum'}
$rounded=[decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
if($rounded -ne [decimal]88.79){throw 'Printed weighting mismatch'}
"Verified JSON, probability $probability, printed-value sum $weighted and rounding $rounded."
