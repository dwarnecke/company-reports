# Judgment probabilities from the November 30, 2026 Walmart weigh memo.
$probabilities = [ordered]@{
    A = [decimal]'0.50' # Retail Scale
    B = [decimal]'0.20' # Merchant Platform
    C = [decimal]'0.10' # Membership Economics
    D = [decimal]'0.15' # Delivery Convergence
    E = [decimal]'0.04' # Supplier Reset
    F = [decimal]'0.01' # Financial Restructuring
}

[decimal]$discountFactor = 1
foreach ($period in 1..2) {
    $discountFactor *= [decimal]'1.10'
}
if ([decimal]121 / $discountFactor -ne [decimal]100) {
    throw 'Known decimal check failed.'
}
'Check: 121 discounted for two periods at 10% equals 100.'

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    [decimal]$probability = $entry.Value
    if ($probability -le 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw "Invalid probability for outcome $($entry.Key)."
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw "Probability for outcome $($entry.Key) must use a 0.05 step."
    }
    $total += $probability
    '{0}  {1:F2}' -f $entry.Key, $probability
}
if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total and must sum to 1.00."
}
'Total  {0:F2}' -f $total
