$valuationDate = '2026-11-30'
$sessionDate = '2026-11-30'
$sessionClose = [decimal]150.25
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$marketRate = [decimal]0.12
$debt = [decimal]109495
$investedCapital = [decimal]140653
$outcomes = @(
    [pscustomobject]@{ Name = 'Convergence Takes Hold'; Probability = [decimal]0.20; Value = [decimal]616.21; Sensitivities = [decimal[]]@(727.09, 532.79, 532.91, 591.04) }
    [pscustomobject]@{ Name = 'Local Scale Holds'; Probability = [decimal]0.45; Value = [decimal]377.79; Sensitivities = [decimal[]]@(443.63, 329.96, 330.51, 366.84) }
    [pscustomobject]@{ Name = 'Access Commoditizes'; Probability = [decimal]0.30; Value = [decimal]0; Sensitivities = [decimal[]]@(-114.52, -75.83, -92.41, -37.95) }
    [pscustomobject]@{ Name = 'Debt Restructuring'; Probability = [decimal]0.05; Value = [decimal]0; Sensitivities = [decimal[]]@(-68.80, -63.94, -66.31, -66.31) }
)

$ErrorActionPreference = 'Stop'

$discountFactor = [decimal]1.10
if ([decimal]121 / ($discountFactor * $discountFactor) -ne [decimal]100) {
    throw 'The known present-value calculation failed.'
}

function Format-PerShare([decimal]$Value) {
    $places = 0
    if ($Value -gt [decimal](-5) -and $Value -lt [decimal]5) {
        $places = 2
    }
    return [decimal]::Round($Value, $places, [MidpointRounding]::AwayFromZero).ToString("F$places")
}

$probability = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.Value
    $sensitivities = @($outcome.Sensitivities | ForEach-Object { Format-PerShare $_ }) -join ' / '
    '{0} | {1:F2} | {2} | {3}' -f $outcome.Name, $outcome.Probability, (Format-PerShare $outcome.Value), $sensitivities
}
if ($probability -ne [decimal]1) {
    throw "Outcome probabilities sum to $probability."
}

'Valuation date {0}, weighted fair value {1} before rounding, {2} as displayed' -f $valuationDate, $weightedFairValue, (Format-PerShare $weightedFairValue)
'Session close {0}, {1:F2} before rounding, {2} as displayed' -f $sessionDate, $sessionClose, (Format-PerShare $sessionClose)
'Discount rate {0:P2}, market rate {1:P1}, debt share {2:P1}' -f ($treasuryYield + $equityRiskPremium), $marketRate, ($debt / $investedCapital)
