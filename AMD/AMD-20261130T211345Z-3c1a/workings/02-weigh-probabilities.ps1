$probabilities = [ordered]@{
    'A Qualified Platform' = [decimal]0.25
    'B Merchant Supplier' = [decimal]0.35
    'C Financing Bottleneck' = [decimal]0.15
    'D Accelerator Displacement' = [decimal]0.15
    'E Host Migration' = [decimal]0.08
    'F Credit Restructuring' = [decimal]0.02
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal calculation failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1 -or
        ($probability % [decimal]0.01) -ne 0 -or
        ($probability -ge [decimal]0.10 -and ($probability % [decimal]0.05) -ne 0)) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $total += $probability
    '{0} | {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne 1) {
    throw "Outcome probabilities sum to $total."
}
'Total | {0:F2}' -f $total
