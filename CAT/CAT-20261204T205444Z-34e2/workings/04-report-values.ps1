$ErrorActionPreference = 'Stop'

# Values and probabilities from the final valuation and sales from the FY2025 recast, in USD millions.
$outcomes = @(
    @{ Name = 'Grid Bridge'; Probability = 0.40d; Value = 333.92d },
    @{ Name = 'Dedicated Power'; Probability = 0.25d; Value = 421.81d },
    @{ Name = 'Utility Substitution'; Probability = 0.15d; Value = 276.42d },
    @{ Name = 'Compute Retrenchment'; Probability = 0.10d; Value = 261.56d },
    @{ Name = 'Dealer Erosion'; Probability = 0.09d; Value = 171.91d },
    @{ Name = 'Credit Restructuring'; Probability = 0.01d; Value = 0d }
)
$segments = @(
    @{ Name = 'Construction Industries'; Current = 25060d; Prior = 25455d; Profit = 4675d },
    @{ Name = 'Resource Industries'; Current = 15920d; Prior = 15745d; Profit = 2151d },
    @{ Name = 'Power & Energy'; Current = 28624d; Prior = 25506d; Profit = 6256d },
    @{ Name = 'Financial Products'; Current = 4220d; Prior = 4053d; Profit = 966d }
)
[decimal]$allOtherSales = 327
[decimal]$allOtherProfit = -8
[decimal]$corporateAndEliminationsProfit = -2889

if (121d / (11d * 11d) -ne 1d) { throw 'Decimal arithmetic check failed.' }
[decimal]$probability = 0
[decimal]$weighted = 0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
}
if ($probability -ne 1d) { throw 'Outcome probabilities must sum to one.' }
"Weighted value: $weighted"

[decimal]$grossSales = $allOtherSales
foreach ($segment in $segments) {
    $grossSales += $segment.Current
}
foreach ($segment in $segments) {
    [pscustomobject]@{
        Name = $segment.Name
        RevenueShare = 100d * $segment.Current / $grossSales
        RevenueGrowth = 100d * ($segment.Current / $segment.Prior - 1d)
        OperatingIncome = $segment.Profit / 1000d
        OperatingMargin = 100d * $segment.Profit / $segment.Current
    }
}
"Unallocated and reconciliation: $(($allOtherProfit + $corporateAndEliminationsProfit) / 1000d)"
