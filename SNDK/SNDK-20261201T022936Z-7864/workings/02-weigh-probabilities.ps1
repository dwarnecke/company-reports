# Research-date judgments. Change these inputs to test another allocation.
$outcomeProbabilities = [ordered]@{
    'A - Durable Partnerships' = [decimal]'0.40'
    'B - Competitive Repricing' = [decimal]'0.45'
    'C - HBF Adoption' = [decimal]'0.10'
    'D - Wafer Disruption' = [decimal]'0.04'
    'E - Financial Restructuring' = [decimal]'0.01'
}

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($outcome in $outcomeProbabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw "Invalid probability for $($outcome.Key)."
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw "Use 0.05 increments for $($outcome.Key)."
    }
    $total += $probability
    '{0}: {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]'1.00') { throw "Probabilities sum to $total." }
'Total probability: {0:F2}' -f $total
