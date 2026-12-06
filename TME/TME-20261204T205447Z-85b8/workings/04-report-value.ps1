$ErrorActionPreference = 'Stop'

# Final valuation outcomes, with probabilities and ADS values as stated.
$outcomes = @(
    @{ Name = 'Subscription Maturation'; Probability = [decimal]0.50; Value = [decimal]16.52 }
    @{ Name = 'Artist Commerce'; Probability = [decimal]0.20; Value = [decimal]19.35 }
    @{ Name = 'Discovery Migration'; Probability = [decimal]0.25; Value = [decimal]8.82 }
    @{ Name = 'Contractual Control Loss'; Probability = [decimal]0.04; Value = [decimal]0.49 }
    @{ Name = 'Financial Restructuring'; Probability = [decimal]0.01; Value = [decimal]0.00 }
)
[decimal]$close = 9.81
[decimal]$known = [decimal]121 / ([decimal]1.1 * [decimal]1.1)
if ($known -ne [decimal]100) { throw 'Decimal arithmetic check failed' }

[decimal]$probability = 0
[decimal]$fairValue = 0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
    [int]$places = if ($outcome.Value -lt [decimal]5) { 2 } else { 0 }
    $displayValue = [decimal]::Round($outcome.Value, $places, [MidpointRounding]::AwayFromZero)
    '{0}: {1:P0}, {2}' -f $outcome.Name, $outcome.Probability, $displayValue.ToString("F$places")
}
if ($probability -ne 1 -or $fairValue -ne [decimal]14.3546) { throw 'Valuation does not reconcile' }
'Probability total: {0:P0}. Weighted USD per ADS: {1:F4}. Reported value: {2:F0}. Reported Dec. 4 close: {3:F0}.' -f $probability, $fairValue, $fairValue, $close
