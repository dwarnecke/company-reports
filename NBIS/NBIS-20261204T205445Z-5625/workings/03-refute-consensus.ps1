$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# MarketScreener, Projected Income Statement (annual and quarterly), retrieved 2026-12-04.
# USD billions. The FCF / EPS rows on aggregation sites are not used as common-income inputs.
$annual2027 = @{ Sales = [decimal]12.340; NI = [decimal]-1.130 }
$annual2028 = @{ Sales = [decimal]26.083; NI = [decimal]0.9374 }
$fy26Fourth = @{ Sales = [decimal]1.158; NI = [decimal]-0.3262 }
$fy27Fourth = @{ Sales = [decimal]4.537; NI = [decimal]-0.1361 }
$fy28FirstThree = @(
    @{ Sales = [decimal]5.276; NI = [decimal]-0.0305 },
    @{ Sales = [decimal]6.210; NI = [decimal]0.1210 },
    @{ Sales = [decimal]7.380; NI = [decimal]0.4248 }
)

# Verified against the independent forecast, not against the previous printed schedules.
$shares = [decimal]0.326197152
$likelySales = [decimal[]]@(11.59020, 17.35530)
$likelyIncome = [decimal[]]@(-1.280677858, -4.8629619)
$weightedSales = [decimal[]]@(10.69942700, 15.96567000)
$weightedIncome = [decimal[]]@(-1.27817850, -4.24769994)
$valuation = [datetime]'2026-12-04'
$nextJanuary = [datetime]'2027-01-01'
$tail = (($nextJanuary - $valuation).Days - 1) / [decimal]92
$quarter2028 = @{ Sales = $annual2028.Sales; NI = $annual2028.NI }
foreach ($quarter in $fy28FirstThree) {
    $quarter2028.Sales -= $quarter.Sales
    $quarter2028.NI -= $quarter.NI
}
$rebasedSales = [decimal[]]@(
    ($annual2027.Sales + $tail * ($fy26Fourth.Sales - $fy27Fourth.Sales)),
    ($annual2028.Sales + $tail * ($fy27Fourth.Sales - $quarter2028.Sales))
)
$rebasedIncome = [decimal[]]@(
    ($annual2027.NI + $tail * ($fy26Fourth.NI - $fy27Fourth.NI)),
    ($annual2028.NI + $tail * ($fy27Fourth.NI - $quarter2028.NI))
)
'Quarter fraction {0:N9}; inferred Q4 FY2028 sales {1:N4} and NI {2:N4}' -f $tail,$quarter2028.Sales,$quarter2028.NI
foreach ($p in 0..1) {
    $gap = $rebasedIncome[$p] - $likelyIncome[$p]
    $scale = ($rebasedSales[$p] - $likelySales[$p]) * ($likelyIncome[$p] / $likelySales[$p])
    $combined = $gap - $scale
    'P{0} consensus | {1:N6} | {2:N6} | {3:N6}' -f ($p+1),$rebasedSales[$p],$rebasedIncome[$p],($rebasedIncome[$p]/$shares)
    'P{0} likely B  | {1:N6} | {2:N6} | {3:N6}' -f ($p+1),$likelySales[$p],$likelyIncome[$p],($likelyIncome[$p]/$shares)
    'P{0} weighted  | {1:N6} | {2:N6} | {3:N6}' -f ($p+1),$weightedSales[$p],$weightedIncome[$p],($weightedIncome[$p]/$shares)
    'P{0} gap {1:N6} | scale {2:N6} | margin and basis combined {3:N6}' -f ($p+1),$gap,$scale,$combined
}
