$ErrorActionPreference = 'Stop'

# EUR billions except exchange rate and shares in billions of ADSs.
# MarketScreener SAP ADS Finances and Financial Calendar, retrieved 2026-12-04.
# Calendar provides the Q4 forecasts through FY27 and the first three FY28 quarters.
$usdPerEuro = 1.0801d
$dilutedAds = 1.149683604d
$fourthQuarterStub = 27d / 92d
$forecastRevenue = @{ 2027=45.334d; 2028=50.903d }
$forecastGroupIncome = @{ 2027=9.447d; 2028=11.160d }
$q4Revenue = @{ 2026=10.764d; 2027=11.934d }
$q4Income = @{ 2026=2.180d; 2027=2.592d }
$firstThreeRevenue2028 = @(11.814d, 12.191d, 12.719d)
$firstThreeIncome2028 = @(2.545d, 2.557d, 2.774d)
$q4Revenue[2028] = $forecastRevenue[2028] - $firstThreeRevenue2028[0] - $firstThreeRevenue2028[1] - $firstThreeRevenue2028[2]
$q4Income[2028] = $forecastGroupIncome[2028] - $firstThreeIncome2028[0] - $firstThreeIncome2028[1] - $firstThreeIncome2028[2]

# Model convention for noncontrolling attribution, checked against 63/6424 in
# SAP Q3 2026 Quarterly Statement p. 15. The provider has no forecast for it.
$nciShareProxy = .01d
# Independent rebuild outputs, rounded to the nearest millionth of a billion.
$centralRevenue = @(48.64551d, 54.16385d)
$centralIncome = @(9.15563d, 10.54497d)
$weightedRevenue = @(47.948512d, 53.157453d)
$weightedIncome = @(8.854209d, 9.926049d)

function Anniversary([decimal]$fullYear, [decimal]$precedingQ4, [decimal]$sameYearQ4) {
    return ($fullYear + $fourthQuarterStub * ($precedingQ4-$sameYearQ4))*$usdPerEuro
}

if ((Anniversary 100d 20d 20d) -ne 108.01d) { throw 'Timing or conversion check failed' }
'Q4 FY28 implied EUR billions {0:F3} sales, {1:F3} group income' -f $q4Revenue[2028],$q4Income[2028]
for ($i=0; $i -lt 2; $i++) {
    $year = 2027+$i
    $consensusSales = Anniversary $forecastRevenue[$year] $q4Revenue[($year-1)] $q4Revenue[$year]
    $consensusGroupIncome = Anniversary $forecastGroupIncome[$year] $q4Income[($year-1)] $q4Income[$year]
    $nci = $consensusGroupIncome*$nciShareProxy
    $consensusCommonIncome = $consensusGroupIncome-$nci
    $gap = $consensusGroupIncome-$centralIncome[$i]
    $scale = ($consensusSales-$centralRevenue[$i])*$centralIncome[$i]/$centralRevenue[$i]
    $remaining = $gap-$scale-$nci
    if ([math]::Abs($gap-$scale-$nci-$remaining) -gt .000000001d) { throw 'Gap does not balance' }
    'P{0} Consensus sales {1:F6}; group income {2:F6}; common proxy {3:F6}; diluted EPS {4:F6}' -f ($i+1),$consensusSales,$consensusGroupIncome,$consensusCommonIncome,($consensusCommonIncome/$dilutedAds)
    'P{0} Weighted sales {1:F6}; common income {2:F6}; diluted EPS {3:F6}' -f ($i+1),$weightedRevenue[$i],$weightedIncome[$i],($weightedIncome[$i]/$dilutedAds)
    'P{0} A sales {1:F6}; common income {2:F6}; diluted EPS {3:F6}' -f ($i+1),$centralRevenue[$i],$centralIncome[$i],($centralIncome[$i]/$dilutedAds)
    'P{0} Gap group minus A common {1:F6}; NCI basis proxy {2:F6}; scale {3:F6}; other basis plus margin {4:F6}' -f ($i+1),$gap,$nci,$scale,$remaining
}
