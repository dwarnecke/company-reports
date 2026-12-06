# Weigh-stage judgments as of 2026-11-30, in outcome-table order.
$probabilities = [ordered]@{
    A = [decimal]0.60  # Hybrid Expansion
    B = [decimal]0.20  # Franchise Acceleration
    C = [decimal]0.15  # Platform Dependence
    D = [decimal]0.03  # KFC Exclusivity Loss
    E = [decimal]0.02  # Financial Restructuring
}

if (([decimal]0.30 + [decimal]0.20) -ne [decimal]0.50) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -le [decimal]0 -or $probability -gt [decimal]1 -or
        ($probability % [decimal]0.01) -ne [decimal]0) {
        throw ('Invalid probability for outcome ' + $entry.Key)
    }
    if ($probability -ge [decimal]0.10 -and
        ($probability % [decimal]0.05) -ne [decimal]0) {
        throw ('Outcome ' + $entry.Key + ' must use a 0.05 increment.')
    }
    Write-Output ('{0} {1:F2}' -f $entry.Key, $probability)
    $total += $probability
}

if ($total -ne [decimal]1) { throw 'Total probability must equal 1.00.' }
Write-Output ('Total {0:F2}' -f $total)

