$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = 0.30d # Checkout Holds
    B = 0.35d # Merchant Services
    C = 0.10d # Venmo Finance
    D = 0.20d # Commodity Processing
    E = 0.04d # Strategic Sale
    F = 0.01d # Financial Distress
}

if ((0.25d + 0.75d) -ne 1.00d) {
    throw 'Known decimal addition failed.'
}

$total = 0.00d
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -lt 0.01d -or $probability -gt 1.00d -or $probability % 0.01d -ne 0d) {
        throw "Invalid probability for outcome $($entry.Key)."
    }
    if ($probability -ge 0.10d -and $probability % 0.05d -ne 0d) {
        throw "Outcome $($entry.Key) must use a 0.05 step."
    }
    $total += $probability
    '{0} {1:F2}' -f $entry.Key, $probability
}

if ($total -ne 1.00d) {
    throw "Probabilities sum to $total."
}
'Total {0:F2}' -f $total
