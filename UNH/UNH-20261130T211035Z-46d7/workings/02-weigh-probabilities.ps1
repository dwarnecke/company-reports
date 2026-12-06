$ErrorActionPreference = 'Stop'

$outcomes = [ordered]@{
    'A Underwriting Repair' = [decimal]'0.50'
    'B Care Delivery Gains' = [decimal]'0.20'
    'C Public Payer Reset' = [decimal]'0.20'
    'D Pharmacy Unbundling' = [decimal]'0.06'
    'E Claims Network Erosion' = [decimal]'0.03'
    'F Capital Distress' = [decimal]'0.01'
}

if (([decimal]'0.10' + [decimal]'0.20') -ne [decimal]'0.30') {
    throw 'Known decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($outcome in $outcomes.GetEnumerator()) {
    '{0}: {1:F2}' -f $outcome.Key, $outcome.Value
    $total += $outcome.Value
}

'Total: {0:F2}' -f $total
if ($total -ne [decimal]'1.00') {
    throw 'Outcome probabilities must sum to 1.00.'
}
