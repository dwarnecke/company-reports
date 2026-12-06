$ErrorActionPreference = 'Stop'

# Review's final outcome table. Dollar inputs are per Class A share unless noted.
$outcomes = @(
    @{ Name = 'Research Supplier'; Probability = [decimal]0.45; Value = [decimal]2.64 },
    @{ Name = 'Competitive Utility'; Probability = [decimal]0.20; Value = [decimal]0.00 },
    @{ Name = 'Protected Platform'; Probability = [decimal]0.15; Value = [decimal]13.34 },
    @{ Name = 'Software Pivot'; Probability = [decimal]0.10; Value = [decimal]3.28 },
    @{ Name = 'Financial Failure'; Probability = [decimal]0.10; Value = [decimal]0.00 }
)
$marketClose = [decimal]39.21 # MarketScreener, Nasdaq regular-session close, December 1, 2026.
$financingCost = [decimal]0.09
$ownershipPremium = [decimal]0.025 # Judgment for common-equity priority and timing within outcomes.
$capitalHistory = @(
    @{ Period = 'FY2024'; OperatingIncome = [decimal]-152.754; Capital = [decimal]961.790 },
    @{ Period = 'FY2025'; OperatingIncome = [decimal]-199.295; Capital = [decimal]1123.303 },
    @{ Period = 'Trailing excluding IPO compensation'; OperatingIncome = [decimal]-398.795; Capital = [decimal]1147.648 }
)

$control = [decimal]100
foreach ($period in 1..2) { $control *= [decimal]0.8 }
if ($control -ne 64) { throw 'Two-period decimal control failed.' }

$weighted = [decimal]0
$totalProbability = [decimal]0
$low = $outcomes[0].Value
$high = $outcomes[0].Value
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
    $low = [math]::Min($low, $outcome.Value)
    $high = [math]::Max($high, $outcome.Value)
}
if ($totalProbability -ne 1) { throw 'The final probabilities must sum to one.' }

$marketRate = [math]::Round(($financingCost + $ownershipPremium) * 200, 0) / [decimal]200
Write-Output "Weighted fair value $weighted, rounded $([math]::Round($weighted, 2))."
Write-Output "Outcome range $low to $high. Regular-session close $marketClose. Close above range $($marketClose -gt $high)."
Write-Output "Market rate $($marketRate * 100) percent."
foreach ($entry in $capitalHistory) {
    $operatingReturn = 100 * $entry.OperatingIncome / $entry.Capital
    Write-Output "$($entry.Period) operating return $operatingReturn percent, displayed $([math]::Round($operatingReturn, 1))."
}
