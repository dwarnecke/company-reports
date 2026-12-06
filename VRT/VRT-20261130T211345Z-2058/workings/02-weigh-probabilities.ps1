$ErrorActionPreference = 'Stop'

# Judgment weights for mutually exclusive outcomes over the explicit valuation horizon.
$outcomes = [ordered]@{
    'A | Service Advantage' = 0.55d
    'B | Open Sourcing' = 0.25d
    'C | Investment Reset' = 0.15d
    'D | Financial Restructuring' = 0.05d
}

if ((0.10d + 0.20d) -ne 0.30d) {
    throw 'Decimal arithmetic failed the known-value check.'
}

[decimal]$total = 0d
foreach ($outcome in $outcomes.GetEnumerator()) {
    [decimal]$weight = $outcome.Value
    if ($weight -le 0d -or $weight -gt 1d) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $increment = if ($weight -lt 0.10d) { 0.01d } else { 0.05d }
    if (($weight % $increment) -ne 0d) {
        throw "Unsupported probability increment for $($outcome.Key)."
    }
    $total += $weight
    '{0} | {1:0.00}' -f $outcome.Key, $weight
}

if ($total -ne 1.00d) {
    throw "Probabilities sum to $total. Enter weights that sum to 1.00."
}
'Total | {0:0.00}' -f $total
