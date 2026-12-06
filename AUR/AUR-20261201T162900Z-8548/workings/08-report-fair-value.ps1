# Per-share inputs come from the final review table, in U.S. dollars.
$outcomes = @(
    @{ Name = 'Protected Platform'; Probability = [decimal]0.20; Value = [decimal]1.97 }
    @{ Name = 'Competitive Supply'; Probability = [decimal]0.40; Value = [decimal]0.00 }
    @{ Name = 'Regional Service'; Probability = [decimal]0.25; Value = [decimal]0.00 }
    @{ Name = 'Distressed Exit'; Probability = [decimal]0.15; Value = [decimal]0.00 }
)

[decimal]$knownWeightedAverage = [decimal]0.50 * 1 + [decimal]0.50 * 3
if ($knownWeightedAverage -ne 2) { throw 'Known weighted average failed.' }

[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities must sum to one.' }

[pscustomobject]@{
    ProbabilityTotal = $probabilityTotal
    WeightedValue = $weightedValue
    ReportedFairValue = $weightedValue.ToString('F2', [Globalization.CultureInfo]::InvariantCulture)
} | Format-List
