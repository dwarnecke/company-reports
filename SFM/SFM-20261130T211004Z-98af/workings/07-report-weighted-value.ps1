$ErrorActionPreference = 'Stop'

# The values printed in the final outcome table, in USD per diluted share.
$outcomes = @(
    @{ Name = 'Cluster Expansion'; Probability = [decimal]0.30; Value = [decimal]107.10 },
    @{ Name = 'Regional Focus'; Probability = [decimal]0.45; Value = [decimal]70.71 },
    @{ Name = 'Price Convergence'; Probability = [decimal]0.20; Value = [decimal]40.50 },
    @{ Name = 'Lease Liquidity Crisis'; Probability = [decimal]0.05; Value = [decimal]0.00 }
)
$rounding = [MidpointRounding]::AwayFromZero

$knownWeightedValue = [decimal]0.75 * [decimal]80 + [decimal]0.25 * [decimal]20
if ($knownWeightedValue -ne [decimal]65) { throw 'Known calculation failed.' }

$totalProbability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
    $digits = 0
    if ($outcome.Value -lt [decimal]5) { $digits = 2 }
    '{0} | Probability {1:F2} | Display value {2}' -f $outcome.Name,$outcome.Probability,[decimal]::Round($outcome.Value,$digits,$rounding)
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
'Weighted value {0:F6} | Reported value {1:F0}' -f $weightedValue,[decimal]::Round($weightedValue,0,$rounding)
