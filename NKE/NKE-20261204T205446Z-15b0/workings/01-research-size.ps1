$ErrorActionPreference = 'Stop'

# All revenue in USD billions. Bridge order: North America plus EMEA,
# Greater China, APLA, then Converse plus other. Revenue, footwear mix,
# realized footwear price and probabilities are research judgments.
$outcomes = [ordered]@{
    A = @{ P5 = @(38, 7, 7, 1); P10 = @(47, 10, 9, 1); FootwearMix = [decimal]0.66; Price = [decimal]60; Probability = [decimal]0.35 }
    B = @{ P5 = @(36, 3, 7, 1); P10 = @(42, 3, 9, 1); FootwearMix = [decimal]0.65; Price = [decimal]55; Probability = [decimal]0.45 }
    C = @{ P5 = @(27, 2, 6, 1); P10 = @(29, 2, 8, 1); FootwearMix = [decimal]0.64; Price = [decimal]47; Probability = [decimal]0.15 }
    D = @{ P5 = @(35, 0, 7, 1); P10 = @(40, 0, 9, 1); FootwearMix = [decimal]0.65; Price = [decimal]55; Probability = [decimal]0.04 }
}
$distressProbability = [decimal]0.01
$market2025PairsBn = [decimal]24.6  # APICCAPS, World Footwear Yearbook 2026 production proxy.
$marketPairGrowth = [decimal]0.012
$yearsToMarketEndpoint = 11
$industryCyclePeakToTrough = [decimal]0.061 # APICCAPS 2023 export value decline.

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$market2036PairsBn = $market2025PairsBn
for ($year = 0; $year -lt $yearsToMarketEndpoint; $year++) {
    $market2036PairsBn *= 1 + $marketPairGrowth
}

$totalProbability = $distressProbability
foreach ($id in $outcomes.Keys) {
    $outcome = $outcomes[$id]
    $totalProbability += $outcome.Probability
    $period5 = [decimal]0
    $period10 = [decimal]0
    foreach ($value in $outcome.P5) { $period5 += [decimal]$value }
    foreach ($value in $outcome.P10) { $period10 += [decimal]$value }
    $period6 = $period5 + ($period10 - $period5) / 5
    $period7 = $period6 * (1 - $industryCyclePeakToTrough)
    $nikePairsBn = $period10 * $outcome.FootwearMix / $outcome.Price
    [pscustomobject]@{
        ID = $id
        Probability = $outcome.Probability
        RevenueP5 = $period5
        CyclePeakP6 = [decimal]::Round($period6, 1)
        CycleTroughP7 = [decimal]::Round($period7, 1)
        RevenueP10 = $period10
        MarketP10PairsBn = [decimal]::Round($market2036PairsBn, 2)
        NikeP10PairsBn = [decimal]::Round($nikePairsBn, 3)
        NikeP10UnitSharePct = [decimal]::Round(100 * $nikePairsBn / $market2036PairsBn, 2)
    }
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
'Distress probability: {0}; sum: {1}' -f $distressProbability, $totalProbability
