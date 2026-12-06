$ErrorActionPreference = 'Stop'

# Judgment inputs. These paths are mutually exclusive at the valuation cutoff.
$probabilities = [ordered]@{
    A = [decimal]'0.55' # Incumbent Continuity
    B = [decimal]'0.20' # Integrated Wins
    C = [decimal]'0.15' # Franchise Erosion
    D = [decimal]'0.09' # Restricted Access
    E = [decimal]'0.01' # Financial Distress
}

$price = [decimal]121
$discountFactor = [decimal]1
for ($period = 0; $period -lt 2; $period++) {
    $discountFactor *= [decimal]'1.10'
}
if ($price / $discountFactor -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw ('Invalid probability for {0}.' -f $entry.Key)
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw ('Probability for {0} must use 0.05 steps.' -f $entry.Key)
    }
    $total += $probability
    Write-Output ('{0}  {1:F2}' -f $entry.Key, $probability)
}
if ($total -ne [decimal]1) {
    throw ('Probabilities sum to {0} and are not rescaled.' -f $total)
}
Write-Output ('Total  {0:F2}' -f $total)
