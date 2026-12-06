$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A - Power Advantage'         = [decimal]0.25
    'B - Competitive Buildout'    = [decimal]0.35
    'C - Capital Retrenchment'    = [decimal]0.25
    'D - Hosting Pivot'           = [decimal]0.05
    'E - Creditor Restructuring'  = [decimal]0.10
}

if (([decimal]0.15 + [decimal]0.35) -ne [decimal]0.50) { throw 'Decimal addition check failed.' }

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    '{0,-30} {1:0.00}' -f $outcome.Key, $outcome.Value
    $total += $outcome.Value
}
'{0,-30} {1:0.00}' -f 'Total', $total

if ($total -ne [decimal]1.00) { throw 'Outcome probabilities must sum to 1.00.' }
