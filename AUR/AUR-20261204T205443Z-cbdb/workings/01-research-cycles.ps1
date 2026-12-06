$industry2019 = [decimal]'791.7'
$industry2020 = [decimal]'732.3'
$tons2019 = [decimal]'11.84'
$tons2020 = [decimal]'10.23'
$industry2023 = [decimal]'987'
$industry2024 = [decimal]'906'
$cassExpenditureFactors = @('0.81','0.89','0.995')
$cassLinehaulFactors = @('0.90','0.966')
$recentSchneiderOperatingRatios = @('84.3','92.1','95.9','95.6')
$earlySchneiderOperatingRatios = @('97.2','89.9','85.3')
$cycleMilesFactor = [decimal]'0.865'
$cycleTaasRateFactor = [decimal]'0.8694'
$nichePeriodTenMiles = [decimal]'437500000'
$nicheTaasMix = [decimal]'0.60'
$nicheTaasLoadedFraction = [decimal]'0.84'
$nicheTaasRate = [decimal]'2.25'
$nicheDriverRate = [decimal]'0.53'
$auroraLaunchOperatingIncome = [decimal]'-901'
$auroraLaunchRevenue = [decimal]'3'

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed.' }
$expenditureFactor = [decimal]1
foreach ($factor in $cassExpenditureFactors) { $expenditureFactor *= [decimal]$factor }
$linehaulFactor = [decimal]1
foreach ($factor in $cassLinehaulFactors) { $linehaulFactor *= [decimal]$factor }
$recentMargin = [decimal]0
foreach ($ratio in $recentSchneiderOperatingRatios) { $recentMargin += 100 - [decimal]$ratio }
$earlyMargin = [decimal]0
foreach ($ratio in $earlySchneiderOperatingRatios) { $earlyMargin += 100 - [decimal]$ratio }
$nicheTaasRevenue = $nichePeriodTenMiles * $nicheTaasMix * $nicheTaasLoadedFraction * $nicheTaasRate
$nicheDriverRevenue = $nichePeriodTenMiles * (1 - $nicheTaasMix) * $nicheDriverRate
$nicheCycleRevenue = ($nicheTaasRevenue * $cycleTaasRateFactor + $nicheDriverRevenue) * $cycleMilesFactor
[pscustomobject]@{
    IndustryNominalRevenueChange2019To2020 = $industry2020 / $industry2019 - 1
    TruckTonsChange2019To2020 = $tons2020 / $tons2019 - 1
    IndustryNominalRevenueChange2023To2024 = $industry2024 / $industry2023 - 1
    CassExpenditureChange2022To2025 = $expenditureFactor - 1
    CassLinehaulChange2022To2024 = $linehaulFactor - 1
    RecentSchneiderMeanMarginPercent = $recentMargin / $recentSchneiderOperatingRatios.Count
    EarlySchneiderMeanMarginPercent = $earlyMargin / $earlySchneiderOperatingRatios.Count
    AuroraLaunchOperatingMarginPercent = 100 * $auroraLaunchOperatingIncome / $auroraLaunchRevenue
    DownturnTaasLinehaulRevenueFactor = $cycleMilesFactor * $cycleTaasRateFactor
    DownturnNicheRevenueFactorAtPeriodTenMix = $nicheCycleRevenue / ($nicheTaasRevenue + $nicheDriverRevenue)
} | Format-List
