$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
$companyFinancingRate = [decimal]0.09
$longDurationEquityPremium = [decimal]0.02
$halfPercentagePoint = [decimal]0.005
$finalOutcomes = @(
    @{ probability=[decimal]0.20; value=[decimal]6.88 }
    @{ probability=[decimal]0.25; value=[decimal]3.85 }
    @{ probability=[decimal]0.30; value=[decimal]2.51 }
    @{ probability=[decimal]0.20; value=[decimal]3.40 }
    @{ probability=[decimal]0.05; value=[decimal]1.05 }
)
if ([decimal]0.25*[decimal]4 -ne [decimal]1) { throw 'Decimal multiplication check failed' }
$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $finalOutcomes) {
    $weighted += $outcome.probability*$outcome.value
    $totalProbability += $outcome.probability
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one' }
$marketReturn = [decimal]::Round(($companyFinancingRate+$longDurationEquityPremium)/$halfPercentagePoint,0,[MidpointRounding]::AwayFromZero)*$halfPercentagePoint
"Market rate fixed before the quote lookup: $($marketReturn.ToString('P1'))"
"Weighted fair value from cent-precision scenario values: $weighted"
