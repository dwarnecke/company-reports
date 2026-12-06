$ErrorActionPreference = 'Stop'

$outcomes = [ordered]@{
    A = [decimal]0.55
    B = [decimal]0.25
    C = [decimal]0.10
    D = [decimal]0.09
    E = [decimal]0.01
}

$discountFactor = [decimal]1
for ($year = 0; $year -lt 2; $year++) {
    $discountFactor *= [decimal]1.10
}
$check = [decimal]::Round(([decimal]100 / $discountFactor), 6)
if ($check -ne [decimal]82.644628) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal check: $check"

$total = [decimal]0
foreach ($outcome in $outcomes.GetEnumerator()) {
    $probability = $outcome.Value
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % $step) -ne 0) {
        throw "Invalid probability for $($outcome.Key): $probability"
    }
    $total += $probability
    Write-Output ('{0} {1:F2}' -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) { throw "Probabilities must sum to 1. Found $total." }
Write-Output ('Total {0:F2}' -f $total)
