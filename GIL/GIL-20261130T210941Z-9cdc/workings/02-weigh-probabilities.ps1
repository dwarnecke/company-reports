$ErrorActionPreference = 'Stop'

# Scenario judgments as of November 30, 2026.
$probabilities = [ordered]@{
    'A Integrated Scale' = [decimal]'0.60'
    'B Retail Retrenchment' = [decimal]'0.20'
    'C Distributor Displacement' = [decimal]'0.15'
    'D Financial Restructuring' = [decimal]'0.05'
}

if (([decimal]'0.20' + [decimal]'0.05') -ne [decimal]'0.25') {
    throw 'Decimal addition check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $step = [decimal]'0.05'
    if ($probability -lt [decimal]'0.10') { $step = [decimal]'0.01' }
    if ($probability % $step -ne 0) {
        throw "Invalid probability increment for $($outcome.Key)."
    }
    $total += $probability
    '{0,-31} {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]1) { throw 'The probabilities must sum to 1.00.' }
'{0,-31} {1:F2}' -f 'Total', $total
