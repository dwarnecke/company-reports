$ErrorActionPreference = 'Stop'

# USD billions and years. Starting revenues from Alphabet FY2025 10-K and Q3 2026 10-Q.
# Ad denominator from WPP Media December 2026 social revenue divided by share of global ad revenue,
# rounded to the nearest $10bn. Cloud denominator is a broad spending judgment, with historical
# enterprise-owned substitutes included and no double count of hardware embedded in cloud services.
$revenue2023 = 307.394
$revenue2025 = 402.836
$revenueNineMonths = @{ Prior=289.007; Current=357.269 }
$ads2023 = 237.855
$ads2025 = 294.691
$adsNineMonths = @{ Prior=212.407; Current=240.894 }
$cloud2023 = 33.088
$cloud2025 = 58.705
$cloudNineMonths = @{ Prior=41.041; Current=75.505 }
$wppSocialRevenue = 453.9
$wppSocialShare = 0.345
$adMarketPeriod10 = 2350
$synergyTrailingInfrastructure = 558
$estimatedNonoverlappingLegacyCloudSpend = 292
$cloudMarketPeriod10 = 2600
$scenarios = @(
    [pscustomobject]@{ ID='B01'; Probability=0.40d; P5=@(480,85,220,15); P10=@(690,120,375,15) },
    [pscustomobject]@{ ID='B02'; Probability=0.20d; P5=@(480,85,370,15); P10=@(690,120,725,15) },
    [pscustomobject]@{ ID='B03'; Probability=0.15d; P5=@(310,80,210,10); P10=@(350,105,330,15) },
    [pscustomobject]@{ ID='B04'; Probability=0.10d; P5=@(390,80,220,10); P10=@(510,100,330,15) },
    [pscustomobject]@{ ID='B05'; Probability=0.09d; P5=@(455,80,120,10); P10=@(620,110,165,15) },
    [pscustomobject]@{ ID='B06'; Probability=0.05d; P5=@(480,85,220,40); P10=@(690,120,375,90) },
    [pscustomobject]@{ ID='B07'; Probability=0.01d; P5=$null; P10=$null }
)
$waymoIncrementalVehicles = 1500000
$waymoTripsPerDay = 15
$waymoNetRevenuePerTrip = 9
$daysPerYear = 365

function Get-CagrPercent ($start, $end, $years) {
    [math]::Round(100*([math]::Pow($end/$start,1/$years)-1),2)
}

$revenue = $revenue2025-$revenueNineMonths.Prior+$revenueNineMonths.Current
$ads = $ads2025-$adsNineMonths.Prior+$adsNineMonths.Current
$cloud = $cloud2025-$cloudNineMonths.Prior+$cloudNineMonths.Current
$adsMarket = 10*[math]::Round($wppSocialRevenue/$wppSocialShare/10)
$cloudMarket = $synergyTrailingInfrastructure+$estimatedNonoverlappingLegacyCloudSpend
$probability = [decimal]0
foreach ($scenario in $scenarios) { $probability += $scenario.Probability }
if ($probability -ne 1) { throw "Probabilities sum to $probability" }

[pscustomobject]@{
    ProbabilityTotal=$probability; RevenueTTM=$revenue; AdsTTM=$ads; CloudTTM=$cloud
    RevenueFY2023ToFY2025CagrPct=(Get-CagrPercent $revenue2023 $revenue2025 2)
    AdsFY2023ToFY2025CagrPct=(Get-CagrPercent $ads2023 $ads2025 2)
    CloudFY2023ToFY2025CagrPct=(Get-CagrPercent $cloud2023 $cloud2025 2)
    RevenueNineMonthGrowthPct=(Get-CagrPercent $revenueNineMonths.Prior $revenueNineMonths.Current 1)
    AdsNineMonthGrowthPct=(Get-CagrPercent $adsNineMonths.Prior $adsNineMonths.Current 1)
    CloudNineMonthGrowthPct=(Get-CagrPercent $cloudNineMonths.Prior $cloudNineMonths.Current 1)
    AdsMarketNow=$adsMarket; AdsMarketPeriod10=$adMarketPeriod10; AdsMarketCagrPct=(Get-CagrPercent $adsMarket $adMarketPeriod10 10)
    CloudMarketNow=$cloudMarket; CloudMarketPeriod10=$cloudMarketPeriod10; CloudMarketCagrPct=(Get-CagrPercent $cloudMarket $cloudMarketPeriod10 10)
    ApproxCurrentAdsSharePct=[math]::Round(100*$ads/$adsMarket,2); ApproxCurrentCloudSharePct=[math]::Round(100*$cloud/$cloudMarket,2)
    WaymoIncrementalRevenueBillions=$waymoIncrementalVehicles*$waymoTripsPerDay*$waymoNetRevenuePerTrip*$daysPerYear/1e9
} | Format-List

$scenarios | Where-Object { $null -ne $_.P5 } | ForEach-Object {
    $p5 = ($_.P5 | Measure-Object -Sum).Sum
    $p10 = ($_.P10 | Measure-Object -Sum).Sum
    [pscustomobject]@{
        ID=$_.ID; Probability=$_.Probability; P5=$p5; P10=$p10
        CagrThroughP5Pct=(Get-CagrPercent $revenue $p5 5); CagrP5ThroughP10Pct=(Get-CagrPercent $p5 $p10 5)
        P10AdsSharePct=[math]::Round(100*$_.P10[0]/$adMarketPeriod10,2)
        P10CloudSharePct=[math]::Round(100*$_.P10[2]/$cloudMarketPeriod10,2)
        P10AdsCagrPct=(Get-CagrPercent $ads $_.P10[0] 10); P10CloudCagrPct=(Get-CagrPercent $cloud $_.P10[2] 10)
    }
} | Format-Table
