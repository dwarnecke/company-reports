$ErrorActionPreference = 'Stop'

# Judgment weights as of 2026-11-30. The report defines each outcome.
$probabilities = [ordered]@{
    A = [decimal]0.60 # Franchise compounds
    B = [decimal]0.09 # Settlement network
    C = [decimal]0.15 # Deposit disintermediation
    D = [decimal]0.10 # Wholesale retrenchment
    E = [decimal]0.05 # Wealth unbundling
    F = [decimal]0.01 # Parent resolution
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Decimal addition check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le [decimal]0 -or $probability -ge [decimal]1) {
        throw "Probability for $($outcome.Key) is outside the permitted range."
    }
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $step = [decimal]0.01
    }
    if (($probability % $step) -ne [decimal]0) {
        throw "Probability for $($outcome.Key) is outside the permitted increments."
    }
    $total += $probability
    '{0} {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
'Total {0:F2}' -f $total
