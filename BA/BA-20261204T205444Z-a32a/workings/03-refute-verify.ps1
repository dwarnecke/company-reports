$ErrorActionPreference = 'Stop'
$InputNames = 'A', 'B', 'C', 'D'
[decimal]$Expected = 56.14
$audit = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit.json') | ConvertFrom-Json
$text = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
if ($text.TrimStart()[0] -ne '[' -or $text.TrimEnd()[-1] -ne ']') { throw 'Expected a bare JSON array' }
$outcomes = $text | ConvertFrom-Json
if ($outcomes.Count -ne $InputNames.Count) { throw 'Wrong outcome count' }
[decimal]$sum = 0
[decimal]$total = 0
for ($i = 0; $i -lt $InputNames.Count; $i++) {
    $id = $InputNames[$i]
    $outcome = $outcomes[$i]
    $keys = $outcome.PSObject.Properties.Name -join ','
    if ($keys -ne 'name,probability,fair_value') { throw "Wrong JSON fields for $id" }
    [decimal]$weight = $outcome.probability
    [decimal]$value = $outcome.fair_value
    $case = $audit.Stages.Corrected.Cases | Where-Object Id -eq $id
    if ($outcome.name -ne $audit.Names.$id -or $weight -ne [decimal]$audit.Weights.$id -or $value -ne [math]::Round([decimal]$case.Value, 2)) {
        throw "Outcome mismatch for $id"
    }
    if ($weight -lt 0 -or $weight -gt 1 -or $weight % .01d -ne 0 -or ($weight -ge .10d -and $weight % .05d -ne 0)) {
        throw "Probability step failed for $id"
    }
    $sum += $weight
    $total += $weight * $value
    '{0} | {1} | {2:F2} | {3:F2}' -f $id,$outcome.name,$weight,$value
}
if ([math]::Abs($sum - 1d) -gt .000000001d) { throw 'Probability sum failed' }
if ([math]::Round($total,2) -ne $Expected) { throw 'Printed weighted value failed' }
'Probability total {0:F9}. Weighted value {1:F4}, rounded {2:F2}.' -f $sum,$total,$Expected
