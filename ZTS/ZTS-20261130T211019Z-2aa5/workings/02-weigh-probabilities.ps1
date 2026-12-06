$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A Clinical Expansion' = [decimal]'0.30'
    'B Portfolio Rotation' = [decimal]'0.50'
    'C Channel Repricing' = [decimal]'0.15'
    'D Safety Restriction' = [decimal]'0.04'
    'E Financial Restructuring' = [decimal]'0.01'
}

if (([decimal]'0.05' + [decimal]'0.95') -ne [decimal]1) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le [decimal]0 -or $probability -ge [decimal]1) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $step = [decimal]'0.05'
    if ($probability -lt [decimal]'0.10') {
        $step = [decimal]'0.01'
    }
    if (($probability % $step) -ne [decimal]0) {
        throw "Invalid probability increment for $($outcome.Key)."
    }
    $total += $probability
    '{0}: {1:F2}' -f $outcome.Key, $probability
}
'Total: {0:F2}' -f $total
if ($total -ne [decimal]1) {
    throw 'Probabilities must sum to 1.00.'
}
