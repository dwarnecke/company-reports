$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A - Workflow Retention' = [decimal]'0.55'
    'B - Paid AI Platform' = [decimal]'0.20'
    'C - Workflow Displacement' = [decimal]'0.20'
    'D - Supplier Squeeze' = [decimal]'0.04'
    'E - Creditor Restructuring' = [decimal]'0.01'
}

$test = [decimal]'0.20' + [decimal]'0.04' + [decimal]'0.01'
if ($test -ne [decimal]'0.25') {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw "Invalid probability for $($outcome.Key)."
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw "Probability for $($outcome.Key) must be in steps of 0.05."
    }
    $total += $probability
    '{0} | {1:0.00}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]1) {
    throw "Probability sum must equal 1.00. Actual sum: $total."
}
'Total | {0:0.00}' -f $total
