$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A - Workflow Platform' = [decimal]0.35
    'B - Competitive Inference' = [decimal]0.35
    'C - Restricted Frontier' = [decimal]0.15
    'D - Adoption Plateau' = [decimal]0.10
    'E - Funding Restructuring' = [decimal]0.05
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Decimal addition check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1) {
        throw "Probability outside the allowed range for $($outcome.Key)."
    }
    if ($probability % [decimal]0.01 -ne 0 -or
        ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0)) {
        throw "Probability step is invalid for $($outcome.Key)."
    }
    $total += $probability
    '{0,-29} {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
'{0,-29} {1:F2}' -f 'Total', $total
