[decimal]$knownA = 2
[decimal]$knownB = 3
if (($knownA + $knownB) -ne 5) { throw 'Decimal arithmetic test failed.' }

# Final reviewed valuation inputs
[decimal]$platformProbability = 0.24
[decimal]$platformValue = 89.596334
[decimal]$contractedProbability = 0.46
[decimal]$contractedValue = 0.00
[decimal]$trapProbability = 0.22
[decimal]$trapValue = 0.00
[decimal]$breakProbability = 0.08
[decimal]$breakValue = 0.00

# FY2025 reportable-segment inputs, USD millions
[decimal]$groupRevenue = 529.8
$segments = @(
    [pscustomobject]@{ Name = 'Nebius AI cloud'; Revenue = [decimal]480.3; PriorRevenue = [decimal]68.3; Profit = [decimal]59.0 },
    [pscustomobject]@{ Name = 'Avride'; Revenue = [decimal]1.3; PriorRevenue = [decimal]0.3; Profit = [decimal]-82.7 },
    [pscustomobject]@{ Name = 'TripleTen'; Revenue = [decimal]54.1; PriorRevenue = [decimal]28.8; Profit = [decimal]-41.2 }
)

# Capital-structure and quote comparison inputs
[decimal]$balanceSheetDebt = 14190.8
[decimal]$investedCapital = 19460.5
[decimal]$quote = 115.88

[decimal]$weightedValue =
    $platformProbability * $platformValue +
    $contractedProbability * $contractedValue +
    $trapProbability * $trapValue +
    $breakProbability * $breakValue
[decimal]$probabilityTotal =
    $platformProbability + $contractedProbability + $trapProbability + $breakProbability
[decimal]$debtShare = $balanceSheetDebt / $investedCapital

Write-Output ('Known decimal test: 2 + 3 = {0}' -f ($knownA + $knownB))
Write-Output ('Probability total: {0:N10}' -f $probabilityTotal)
Write-Output ('Weighted fair value, full precision: ${0:N6}' -f $weightedValue)
Write-Output ('Weighted fair value, report rounding: ${0:N0}' -f $weightedValue)
Write-Output ('Debt / invested capital: {0:P10}' -f $debtShare)
Write-Output ('Quote, report rounding: ${0:N0}' -f $quote)
Write-Output ('Final modeled range, report rounding: $0 to ${0:N0}' -f $platformValue)

foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue / $groupRevenue
    [decimal]$growth = $segment.Revenue / $segment.PriorRevenue - 1
    [decimal]$margin = $segment.Profit / $segment.Revenue
    Write-Output ('{0}: share {1:P2}; growth {2:P2}; segment margin {3:P2}' -f $segment.Name, $share, $growth, $margin)
}
