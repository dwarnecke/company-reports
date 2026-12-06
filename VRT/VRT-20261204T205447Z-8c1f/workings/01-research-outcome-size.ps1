$ErrorActionPreference = 'Stop'

# Revenue and market revenue in USD billions. Scenario judgments.
# Each line gives scoped infrastructure and other revenue for periods 5 and 10.
$outcomes = @(
    @{ID='A'; Probability=[decimal]0.30; P5Scope=[decimal]26; P5Other=[decimal]5; P10Scope=[decimal]46; P10Other=[decimal]6; Market2030=[decimal]120; AnnualMarketGrowth=[decimal]0.11},
    @{ID='B'; Probability=[decimal]0.40; P5Scope=[decimal]21; P5Other=[decimal]4; P10Scope=[decimal]30; P10Other=[decimal]6; Market2030=[decimal]110; AnnualMarketGrowth=[decimal]0.085},
    @{ID='C'; Probability=[decimal]0.15; P5Scope=[decimal]14; P5Other=[decimal]4; P10Scope=[decimal]19; P10Other=[decimal]5; Market2030=[decimal]85; AnnualMarketGrowth=[decimal]0.052},
    @{ID='D'; Probability=[decimal]0.09; P5Scope=[decimal]13; P5Other=[decimal]4; P10Scope=[decimal]16; P10Other=[decimal]5; Market2030=[decimal]110; AnnualMarketGrowth=[decimal]0.085},
    @{ID='E'; Probability=[decimal]0.05; P5Scope=[decimal]12; P5Other=[decimal]4; P10Scope=[decimal]15; P10Other=[decimal]5; Market2030=[decimal]75; AnnualMarketGrowth=[decimal]0.04}
)
[decimal]$distressProbability = 0.01
$yearsFrom2030ToPeriod10 = 6
[decimal]$marketRoundingIncrement = 5
[decimal]$probabilitySum = $distressProbability

$display = foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    [decimal]$market = $outcome.Market2030
    for ($year = 0; $year -lt $yearsFrom2030ToPeriod10; $year++) {
        $market *= 1 + $outcome.AnnualMarketGrowth
    }
    [decimal]$roundedMarket = $marketRoundingIncrement * [decimal]::Round($market / $marketRoundingIncrement, 0)
    [pscustomobject]@{
        ID = $outcome.ID
        Probability = $outcome.Probability
        Period5Revenue = $outcome.P5Scope + $outcome.P5Other
        Period10Revenue = $outcome.P10Scope + $outcome.P10Other
        Period10Market = $roundedMarket
        Period10SharePercent = [decimal]::Round(100 * $outcome.P10Scope / $roundedMarket, 1)
    }
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities must sum to one.' }
$display | Format-Table -AutoSize
"Distress probability $distressProbability"
"Total probability $probabilitySum"

