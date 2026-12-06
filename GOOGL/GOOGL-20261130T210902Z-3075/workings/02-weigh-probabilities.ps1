$ErrorActionPreference = 'Stop'

# Judgment probabilities as of November 30, 2026.
$probabilities = [ordered]@{
    'A Integrated Advantage' = [decimal]'0.40'
    'B Search Anchored' = [decimal]'0.30'
    'C Compute Reanchoring' = [decimal]'0.15'
    'D Dual Erosion' = [decimal]'0.10'
    'E Mandated Separation' = [decimal]'0.04'
    'F Distressed Restructuring' = [decimal]'0.01'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $total += $outcome.Value
    '{0,-28} {1:F2}' -f $outcome.Key, $outcome.Value
}
'Total                        {0:F2}' -f $total
if ($total -ne [decimal]1) { throw 'Probabilities must total 1.00 without rescaling.' }
