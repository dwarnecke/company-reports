$ErrorActionPreference = 'Stop'

# Judgment weights in the order used in the 02-weigh outcomes table.
$probabilities = [ordered]@{
    W1 = [decimal]'0.50'
    W2 = [decimal]'0.20'
    W3 = [decimal]'0.10'
    W4 = [decimal]'0.15'
    W5 = [decimal]'0.04'
    W6 = [decimal]'0.01'
}

if (([decimal]'0.25' + [decimal]'0.75') -ne [decimal]1) {
    throw 'Known decimal addition check failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $weight = $outcome.Value
    if ($weight -le 0 -or $weight -gt 1 -or ($weight % [decimal]'0.01') -ne 0) {
        throw "Invalid probability for $($outcome.Key)."
    }
    if ($weight -ge [decimal]'0.10' -and ($weight % [decimal]'0.05') -ne 0) {
        throw "Use a 0.05 increment for $($outcome.Key)."
    }
    $total += $weight
    '{0} {1:F2}' -f $outcome.Key, $weight
}

if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
'Total {0:F2}' -f $total
