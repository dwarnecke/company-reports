$ErrorActionPreference = 'Stop'
[decimal]$check = 0.25d * 20d
if ($check -ne 5d) { throw 'Decimal calculation check failed' }

$outcomes = @(
    @{ Name = 'Portfolio Renewal'; Probability = 0.25d; Value = 33.34d; Sensitivities = @(40.99d,27.69d,24.93d,35.58d) }
    @{ Name = 'Launch Replacement'; Probability = 0.10d; Value = 14.80d; Sensitivities = @(19.60d,11.30d,9.17d,16.68d) }
    @{ Name = 'Formulation Defense'; Probability = 0.25d; Value = 12.45d; Sensitivities = @(15.99d,9.87d,7.95d,15.24d) }
    @{ Name = 'Off Patent'; Probability = 0.25d; Value = 0d; Sensitivities = @(0d,0d,0d,0d) }
    @{ Name = 'Creditor Restructuring'; Probability = 0.15d; Value = 0d; Sensitivities = @(0d,0d,0d,0d) }
)
[decimal]$close = 4.10d
[decimal]$valuation = 0d
[decimal]$probability = 0d

function Format-PerShare([decimal]$amount) {
    if ($amount -eq 0d -or $amount -ge 5d -or $amount -le -5d) {
        return ([decimal]::Round($amount, 0, [MidpointRounding]::AwayFromZero)).ToString('0')
    }
    return ([decimal]::Round($amount, 2, [MidpointRounding]::AwayFromZero)).ToString('0.00')
}

'Outcome | Probability | Value | Rate down | Rate up | No new borrowing | Pre-fade ratios'
foreach ($outcome in $outcomes) {
    $valuation += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
    $roundedSensitivities = foreach ($figure in $outcome.Sensitivities) { Format-PerShare $figure }
    '{0} | {1:P0} | {2} | {3}' -f $outcome.Name, $outcome.Probability, (Format-PerShare $outcome.Value), ($roundedSensitivities -join ' | ')
}
if ($probability -ne 1d -or $valuation -ne 12.92750d) { throw 'Final outcome table does not reconcile' }
'Probability-weighted value {0:0.00000}, displayed {1}' -f $valuation, (Format-PerShare $valuation)
'December 4, 2026 regular-session close {0}' -f (Format-PerShare $close)
