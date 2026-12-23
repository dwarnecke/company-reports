$ErrorActionPreference = 'Stop'

# Starting revenue is FY25 plus 9M26 less 9M25, as in 01-research-baseline.ps1.
$startingRevenue = 3.829939
$iea2025DataCenterElectricityTWh = 485
$iea2030DataCenterElectricityTWh = 950
$marketRoundingTWh = 50
$todayActiveBloomDataCenterGW = 0.8
$loadFactor = 0.85
$hoursPerYear = 8760
$aepEquipmentUSDm = 2650
$aepAnnouncedMW = 702
$starmindHeatRateBtuPerKWh = 7127
$section48ePercentage = 0.30
$section48ePhaseDown = @(1, 0.75, 0.50, 0)

# Scenario inputs are judgments. Revenue in USD billions. MW-equivalent shares are based on live output.
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=0.35; Year5=10.0; Year10=13.0; MarketTWh=1350; BloomGW=9.0 }
    [pscustomobject]@{ ID='B'; Probability=0.20; Year5=16.0; Year10=24.0; MarketTWh=1350; BloomGW=18.0 }
    [pscustomobject]@{ ID='C'; Probability=0.15; Year5=6.5; Year10=7.0; MarketTWh=1350; BloomGW=3.5 }
    [pscustomobject]@{ ID='D'; Probability=0.10; Year5=5.0; Year10=5.0; MarketTWh=1350; BloomGW=2.5 }
    [pscustomobject]@{ ID='E'; Probability=0.10; Year5=4.5; Year10=6.0; MarketTWh=850; BloomGW=3.5 }
    [pscustomobject]@{ ID='F'; Probability=0.05; Year5=5.0; Year10=5.5; MarketTWh=1350; BloomGW=2.0 }
    [pscustomobject]@{ ID='G'; Probability=0.05; Year5=$null; Year10=$null; MarketTWh=1350; BloomGW=$null }
)

$weight = ($outcomes | Measure-Object -Sum Probability).Sum
if ([decimal]$weight -ne 1) { throw 'Outcome probabilities must sum to one.' }
$energyPerGW = $loadFactor * $hoursPerYear / 1000
$todayUnroundedTWh = $iea2025DataCenterElectricityTWh * [Math]::Pow($iea2030DataCenterElectricityTWh/$iea2025DataCenterElectricityTWh,0.2)
$todayDataCenterElectricityTWh = $marketRoundingTWh * [Math]::Round($todayUnroundedTWh/$marketRoundingTWh)
'2026 global demand interpolation {0:N1} TWh, rounded to {1:N0} TWh.' -f $todayUnroundedTWh,$todayDataCenterElectricityTWh
'Probability total {0:F2}; today {1:N1} TWh and {2:P2} energy share; gross AEP cross-check {3:N0} USD/kW' -f $weight,($todayActiveBloomDataCenterGW*$energyPerGW),($todayActiveBloomDataCenterGW*$energyPerGW/$todayDataCenterElectricityTWh),($aepEquipmentUSDm*1000/$aepAnnouncedMW)
'Fuel price sensitivity {0:N3} USD/MWh per USD/MMBtu, post-2032 qualifying credit rates {1:P1} / {2:P1} / {3:P1} / {4:P1}.' -f ($starmindHeatRateBtuPerKWh/1000),($section48ePercentage*$section48ePhaseDown[0]),($section48ePercentage*$section48ePhaseDown[1]),($section48ePercentage*$section48ePhaseDown[2]),($section48ePercentage*$section48ePhaseDown[3])
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Year5) {
        '{0}: creditor outcome, no continuing BE revenue or share forecast' -f $outcome.ID
        continue
    }
    $growth1 = [Math]::Pow($outcome.Year5/$startingRevenue,0.2)-1
    $growth2 = [Math]::Pow($outcome.Year10/$outcome.Year5,0.2)-1
    $share = $outcome.BloomGW*$energyPerGW/$outcome.MarketTWh
    '{0}: Y5 {1:F1}, Y10 {2:F1}, Y0-to-5 CAGR {3:P2}, Y5-to-10 CAGR {4:P2}, Y10 market {5:F0} TWh, Bloom active {6:F1} GW, share {7:P2}' -f $outcome.ID,$outcome.Year5,$outcome.Year10,$growth1,$growth2,$outcome.MarketTWh,$outcome.BloomGW,$share
}
