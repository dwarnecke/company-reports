$probabilities = [ordered]@{
    B = [decimal]0.40 # Brazil Deepening
    R = [decimal]0.25 # Regional Replication
    G = [decimal]0.05 # Cross-Border Scale
    C = [decimal]0.20 # Competitive Convergence
    T = [decimal]0.08 # Capital Retrenchment
    D = [decimal]0.02 # Distressed Resolution
}

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % $step) -ne 0) {
        throw "Invalid probability for $($outcome.Key): $probability"
    }
    $total += $probability
    Write-Output ("{0} {1:0.00}" -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
Write-Output ("Total {0:0.00}" -f $total)
