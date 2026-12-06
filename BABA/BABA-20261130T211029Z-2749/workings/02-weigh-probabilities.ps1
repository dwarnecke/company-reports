# Scenario probabilities as judged on November 30, 2026.
$ErrorActionPreference = 'Stop'
$outcomes = [ordered] @{
    W1 = [decimal] '0.40' # Dual Franchises
    W2 = [decimal] '0.35' # Commerce Anchor
    W3 = [decimal] '0.15' # Cloud Pivot
    W4 = [decimal] '0.08' # Competitive Squeeze
    W5 = [decimal] '0.02' # Parent Restructuring
}

if (([decimal] '0.40' + [decimal] '0.60') -ne [decimal] 1) {
    throw 'Known decimal sum failed.'
}

$sum = [decimal] 0
$rows = foreach ($entry in $outcomes.GetEnumerator()) {
    $probability = $entry.Value
    $step = [decimal] '0.05'
    if ($probability -lt [decimal] '0.10') {
        $step = [decimal] '0.01'
    }
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for $($entry.Key)."
    }
    $sum += $probability
    [pscustomobject] @{ ID = $entry.Key; Probability = $probability.ToString('0.00') }
}
if ($sum -ne [decimal] 1) {
    throw "The assigned probabilities sum to $sum."
}
$rows | Format-Table -AutoSize
Write-Output "Total $($sum.ToString('0.00'))"
