# Unit volume is in thousands and net home price is in USD thousands.
[decimal]$startingClosings = 27.25
[decimal]$cyclePeakSales = 822
[decimal]$cycleTroughSales = 641
[decimal]$crashPeakSales = 1283
[decimal]$crashTroughSales = 306
$outcomes = @(
    [pscustomobject]@{Id='A'; Probability=[decimal]0.65; P5Units=[decimal]32; P10Units=[decimal]36; P5Price=[decimal]620; P10Price=[decimal]710; OtherShare=[decimal]0.03; NewMarket=[decimal]780; ResaleMarket=[decimal]4520}
    [pscustomobject]@{Id='B'; Probability=[decimal]0.15; P5Units=[decimal]39; P10Units=[decimal]49; P5Price=[decimal]640; P10Price=[decimal]725; OtherShare=[decimal]0.03; NewMarket=[decimal]780; ResaleMarket=[decimal]4520}
    [pscustomobject]@{Id='C'; Probability=[decimal]0.15; P5Units=[decimal]25; P10Units=[decimal]25; P5Price=[decimal]590; P10Price=[decimal]660; OtherShare=[decimal]0.025; NewMarket=[decimal]780; ResaleMarket=[decimal]4520}
)
[decimal]$defaultProbability = 0.05
[decimal]$probabilityTotal = $defaultProbability
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
if ($probabilityTotal -ne 1) { throw 'Probabilities must sum to one' }

"Probability total: $probabilityTotal"
"Ordinary cycle equivalent, thousands of closings: $($startingClosings * $cycleTroughSales / $cyclePeakSales)"
"Crash volume severity: $(100 * (1 - $crashTroughSales / $crashPeakSales))%"
foreach ($outcome in $outcomes) {
    $market = $outcome.NewMarket + $outcome.ResaleMarket
    [pscustomobject]@{
        Id = $outcome.Id
        P5RevenueBn = $outcome.P5Units * $outcome.P5Price * (1 + $outcome.OtherShare) / 1000
        P10RevenueBn = $outcome.P10Units * $outcome.P10Price * (1 + $outcome.OtherShare) / 1000
        P10MarketThousands = $market
        P10MarketSharePct = 100 * $outcome.P10Units / $market
        P10NewOnlySharePct = 100 * $outcome.P10Units / $outcome.NewMarket
    }
}
