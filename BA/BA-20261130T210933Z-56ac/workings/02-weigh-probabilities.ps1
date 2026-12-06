$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.55 # Commercial Recovery
    B = [decimal]0.20 # Defense Reorientation
    C = [decimal]0.20 # Fleet Displacement
    D = [decimal]0.05 # Capital Restructuring
}

if (([decimal]0.25 + [decimal]0.75) -ne [decimal]1) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % [decimal]0.01 -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key)."
    }
    if ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) {
        throw "Probability for outcome $($outcome.Key) must be in steps of 0.05."
    }
    $total += $probability
    Write-Output ('{0} {1:F2}' -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) {
    throw "Outcome probabilities sum to $total."
}
Write-Output ('Total {0:F2}' -f $total)
