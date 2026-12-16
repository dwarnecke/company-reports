$ErrorActionPreference = 'Stop'

$finalOutcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$bondCoupon = [decimal]'.0575'
$commonEquityPremium = [decimal]'.05'
$marketRateIncrement = [decimal]'.005'
$close = [decimal]'8.48'
$sessionDate = 'December 15, 2026'

function Format-PerShare([decimal]$amount) {
    if ([Math]::Abs($amount) -lt 5) { return ('${0:F2}' -f $amount) }
    return ('${0:F0}' -f [decimal]::Round($amount,0,[MidpointRounding]::AwayFromZero))
}

if ([decimal]'1.10' * [decimal]'1.10' -ne [decimal]'1.21') { throw 'Decimal arithmetic check failed' }
$fairValue = [decimal]0
$probabilityTotal = [decimal]0
$values = foreach ($outcome in $finalOutcomes) {
    $probability = [decimal]$outcome.Probability
    $fairValue += $probability * [decimal]$outcome.FairValue
    $probabilityTotal += $probability
    [pscustomobject]@{ Outcome=$outcome.Name; Probability=$probability; Value=(Format-PerShare $outcome.FairValue);
        Minus=(Format-PerShare $outcome.Minus); Plus=(Format-PerShare $outcome.Plus);
        NoBorrow=(Format-PerShare $outcome.NoBorrow); PreFade=(Format-PerShare $outcome.Freeze) }
}
if ($probabilityTotal -ne 1) { throw 'Probabilities do not sum to one' }
$marketRate = [decimal]::Round(($bondCoupon + $commonEquityPremium) / $marketRateIncrement,0) * $marketRateIncrement
'Weighted value {0:F3}, display {1}; market rate {2:P1}; close {3} for {4}' -f $fairValue,(Format-PerShare $fairValue),$marketRate,(Format-PerShare $close),$sessionDate
$values | Format-Table -AutoSize
