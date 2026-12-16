# Revenue in billions of USD. The four going-concern paths are research judgments.
$cases = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.60; US5=33; Other5=19; US10=42; Other10=23; EndSpend10=3200; MarketTons10=2.75; CRHTons10=0.29 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.20; US5=42; Other5=19; US10=60; Other10=25; EndSpend10=3600; MarketTons10=3.00; CRHTons10=0.37 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.08; US5=27; Other5=17; US10=30; Other10=20; EndSpend10=3200; MarketTons10=2.80; CRHTons10=0.22 }
    [pscustomobject]@{ ID='E'; Probability=[decimal]0.10; US5=29; Other5=18; US10=34; Other10=22; EndSpend10=2950; MarketTons10=2.45; CRHTons10=0.25 }
)
[decimal]$RestructuringProbability = 0.02
[decimal]$CRHTtm = 38.959
[decimal]$ArcosaFY25Sales = 2.8834
[decimal]$ArcosaBargeFY25Sales = 0.3833
[decimal]$CRHScopeAdjustment = 1.0
[decimal]$USSalesToday = 25.5
[decimal]$USSpendToday = 2215.704
[decimal]$USAggregateMarketToday = 2.50
[decimal]$CRHAmericasAggregateShortTons = 0.2311
[decimal]$USFractionOfLegacyAggregate = 0.90
[decimal]$ArcosaAggregateShortTons = 0.035
[decimal]$MetricTonsPerShortTon = 0.90718474
[decimal]$CRHFY2020 = 27.587
[decimal]$CRHFY2023 = 34.949
[decimal]$CRHFY2025 = 37.447
function Get-Cagr([decimal]$start,[decimal]$finish,[int]$years) {
    [decimal]$low = 0
    [decimal]$high = 2
    for ($iteration=0; $iteration -lt 64; $iteration++) {
        $middle = ($low+$high)/2
        [decimal]$projected = $start
        for ($year=1; $year -le $years; $year++) { $projected *= $middle }
        if ($projected -lt $finish) { $low = $middle } else { $high = $middle }
    }
    return ($low+$high)/2-1
}
if ([decimal]::Round((Get-Cagr 100 121 2),8) -ne [decimal]0.10) { throw 'CAGR check failed.' }
$probability = $RestructuringProbability
$anchor = $CRHTtm+$ArcosaFY25Sales-$ArcosaBargeFY25Sales-$CRHScopeAdjustment
$currentTons = ($CRHAmericasAggregateShortTons*$USFractionOfLegacyAggregate+$ArcosaAggregateShortTons)*$MetricTonsPerShortTon
'Current anchor {0:N2} | US spend capture {1:P2} | US aggregates tons {2:N3}bn | aggregate share {3:P2}' -f $anchor,($USSalesToday/$USSpendToday),$currentTons,($currentTons/$USAggregateMarketToday)
'Reported historical CAGRs: FY23-25 {0:P2}; FY20-FY25 {1:P2}' -f (Get-Cagr $CRHFY2023 $CRHFY2025 2),(Get-Cagr $CRHFY2020 $CRHFY2025 5)
foreach ($case in $cases) {
    $probability += $case.Probability
    [decimal]$year5 = $case.US5+$case.Other5
    [decimal]$year10 = $case.US10+$case.Other10
    '{0}: {1} / {2} | CAGR {3:P2} / {4:P2} / {5:P2} | spending capture {6:P2} | tons share {7:P2}' -f $case.ID,$year5,$year10,(Get-Cagr $anchor $year5 5),(Get-Cagr $anchor $year10 10),(Get-Cagr $year5 $year10 5),([decimal]$case.US10/$case.EndSpend10),([decimal]$case.CRHTons10/[decimal]$case.MarketTons10)
}
if ($probability -ne [decimal]1) { throw 'Probabilities must add to 1.' }
'Total probability: {0:N2}' -f $probability
