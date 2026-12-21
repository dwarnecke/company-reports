$outcomes = ConvertFrom-Json (Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-outcome-check.json'))
$marketRate = 0.110d
$treasury = 0.0484d
$adjustedPayoutPremium = 0.0462d
$probability = 0d
$weighted = 0d

if (0.25d * 4d + 0.75d * 8d -ne 7d) { throw 'Known weighted-value check failed.' }
foreach ($outcome in $outcomes) {
    $weight = [decimal]$outcome.probability
    $probability += $weight
    $weighted += $weight * [decimal]$outcome.fair_value
}
if ($probability -ne 1d -or $outcomes.Count -ne 9) { throw 'Final outcome set is incomplete.' }

'Discount rate {0:P2}. Market rate {1:P1}. Weighted fair value USD {2:F2} per common share.' -f ($treasury + $adjustedPayoutPremium),$marketRate,$weighted
