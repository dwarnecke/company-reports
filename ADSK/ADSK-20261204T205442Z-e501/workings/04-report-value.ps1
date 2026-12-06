$ErrorActionPreference = 'Stop'
$outcomes = @(
    @{ Name = 'Core Renewal'; Probability = [decimal]0.59; Value = [decimal]179.18 }
    @{ Name = 'Lifecycle Adoption'; Probability = [decimal]0.25; Value = [decimal]263.76 }
    @{ Name = 'Workflow Displacement'; Probability = [decimal]0.15; Value = [decimal]84.11 }
    @{ Name = 'Credit Restructuring'; Probability = [decimal]0.01; Value = [decimal]0.00 }
)
if ([decimal]::Round(([decimal]100 / [decimal]1.10 / [decimal]1.10), 2) -ne [decimal]82.64) { throw 'Decimal check failed' }
$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
}
if ($totalProbability -ne [decimal]1.00) { throw 'Outcome probabilities must sum to one' }
"Weighted fair value before report rounding: $weighted"
"Report value: $([decimal]::Round($weighted, 0, [MidpointRounding]::AwayFromZero))"
