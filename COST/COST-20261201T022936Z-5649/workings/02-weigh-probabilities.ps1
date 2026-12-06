$ErrorActionPreference = 'Stop'

$outcomes = [ordered]@{
    W1 = [decimal]'0.60' # Warehouse Compounding
    W2 = [decimal]'0.20' # International Replication
    W3 = [decimal]'0.05' # Retail Media
    W4 = [decimal]'0.10' # Membership Erosion
    W5 = [decimal]'0.04' # Cost Parity
    W6 = [decimal]'0.01' # Financial Distress
}

if ([decimal]'0.20' + [decimal]'0.05' -ne [decimal]'0.25') {
    throw 'Known decimal calculation failed.'
}

$total = [decimal]0
foreach ($outcome in $outcomes.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -ge 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw ("Invalid probability for {0}." -f $outcome.Key)
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw ("Probability for {0} must be in 0.05 steps." -f $outcome.Key)
    }
    $total += $probability
    Write-Output ("{0} {1:F2}" -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) {
    throw ("Probabilities sum to {0:F2}." -f $total)
}
Write-Output ("Total {0:F2}" -f $total)
