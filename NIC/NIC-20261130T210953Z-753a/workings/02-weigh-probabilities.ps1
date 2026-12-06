$probabilities = [ordered]@{
    A = [decimal]'0.60'  # Relationships Retained
    B = [decimal]'0.30'  # Deposit Advantage Erodes
    C = [decimal]'0.08'  # Acquired Credit Repair
    D = [decimal]'0.02'  # Distressed Resolution
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $total += $outcome.Value
    '{0}  {1:0.00}' -f $outcome.Key, $outcome.Value
}

if ($total -ne [decimal]1) {
    throw "Outcome probabilities sum to $total."
}

'Total  {0:0.00}' -f $total
