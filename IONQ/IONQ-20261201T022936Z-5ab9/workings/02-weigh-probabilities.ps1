$ErrorActionPreference = 'Stop'

$outcomes = [ordered]@{
    A = [decimal]'0.15' # Protected Quantum Scale
    B = [decimal]'0.20' # Competitive Quantum Supply
    C = [decimal]'0.25' # Merchant Foundry Pivot
    D = [decimal]'0.15' # Security-Led Pivot
    E = [decimal]'0.20' # Managed Retrenchment
    F = [decimal]'0.05' # Financial Distress
}

if (([decimal]'0.15' + [decimal]'0.25') -ne [decimal]'0.40') {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($outcome in $outcomes.GetEnumerator()) {
    $total += $outcome.Value
    '{0} {1:F2}' -f $outcome.Key, $outcome.Value
}

if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
'Total {0:F2}' -f $total
