# USD billions and billions of pairs except brand monetization in USD per pair.
# Base CROX TTM 10-Q and FY2025 10-K. World Footwear 2026 Yearbook public summary.
# Period 5 and 10 revenues and P10 monetization are research judgments.
$startingRevenue = [decimal]4.101148
$fy2023Revenue = [decimal]3.962347
$fy2021Revenue = [decimal]2.313416
$historicalCrocsBrand2021 = [decimal]2.313329
$currentCrocsBrand = [decimal]3.408954
$currentHeyDude = [decimal]0.692194
$worldPairs = [decimal]24.6
$worldVolumeGrowth = [decimal]0.01
$worldRetailUsd = [decimal]400.6
$worldDollarGrowth = [decimal]0.031
$currentPairs = [decimal]0.151395
$outcomes = @(
    @{Id='A'; Probability='0.50'; Crocs5='4.40'; Hey5='0.60'; Crocs10='5.55'; Hey10='0.70'; CrocsUsdPerPair='31'; HeyUsdPerPair='36'},
    @{Id='B'; Probability='0.20'; Crocs5='5.25'; Hey5='0.75'; Crocs10='7.95'; Hey10='1.05'; CrocsUsdPerPair='32'; HeyUsdPerPair='36'},
    @{Id='C'; Probability='0.20'; Crocs5='2.25'; Hey5='0.50'; Crocs10='2.20'; Hey10='0.45'; CrocsUsdPerPair='23'; HeyUsdPerPair='30'},
    @{Id='D'; Probability='0.09'; Crocs5='4.40'; Hey5='1.05'; Crocs10='5.55'; Hey10='1.45'; CrocsUsdPerPair='31'; HeyUsdPerPair='39'},
    @{Id='E'; Probability='0.01'}
)

function Multiply-OverPeriods([decimal]$Factor, [int]$Periods) {
    $product = [decimal]1
    for ($period = 0; $period -lt $Periods; $period++) { $product *= $Factor }
    return $product
}

function Get-AnnualGrowth([decimal]$Beginning, [decimal]$Ending, [int]$Periods) {
    $targetRatio = $Ending / $Beginning
    $lower = [decimal]0
    $upper = [decimal]3
    for ($i = 0; $i -lt 60; $i++) {
        $middle = ($lower + $upper) / 2
        if ((Multiply-OverPeriods $middle $Periods) -lt $targetRatio) { $lower = $middle }
        else { $upper = $middle }
    }
    return (($lower + $upper) / 2) - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) { throw 'Annual growth check failed' }
$worldPairs10 = $worldPairs * (Multiply-OverPeriods (1 + $worldVolumeGrowth) 10)
$worldRetailUsd10 = $worldRetailUsd * (Multiply-OverPeriods (1 + $worldDollarGrowth) 10)
'World pairs today {0:N2} and P10 {1:N2}; world retail dollar context {2:N1} and {3:N1}; current company pair share {4:P2}' -f $worldPairs,$worldPairs10,$worldRetailUsd,$worldRetailUsd10,($currentPairs / $worldPairs)
$growthSince2023 = (Multiply-OverPeriods (1 + (Get-AnnualGrowth $fy2023Revenue $startingRevenue 11)) 4) - 1
$growthSince2021 = (Multiply-OverPeriods (1 + (Get-AnnualGrowth $fy2021Revenue $startingRevenue 19)) 4) - 1
$brandGrowthSince2021 = (Multiply-OverPeriods (1 + (Get-AnnualGrowth $historicalCrocsBrand2021 $currentCrocsBrand 19)) 4) - 1
'Growth FY23 to latest TTM (2.75 years) {0:P1}; FY21 to latest TTM (4.75 years) {1:P1}; Crocs Brand same longer period {2:P1}' -f $growthSince2023,$growthSince2021,$brandGrowthSince2021
'ID | Probability | Revenue P5 | Revenue P10 | CAGR base-P5 | CAGR base-P10 | CAGR P5-P10 | P10 company pairs bn | P10 unit share'
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.Probability
    if ($outcome.Id -eq 'E') {
        'E | {0} | Restructuring' -f $outcome.Probability
        continue
    }
    $ending5 = [decimal]$outcome.Crocs5 + [decimal]$outcome.Hey5
    $ending10 = [decimal]$outcome.Crocs10 + [decimal]$outcome.Hey10
    $endingPairs = ([decimal]$outcome.Crocs10 / [decimal]$outcome.CrocsUsdPerPair) + ([decimal]$outcome.Hey10 / [decimal]$outcome.HeyUsdPerPair)
    '{0} | {1} | {2:N2} | {3:N2} | {4:P1} | {5:P1} | {6:P1} | {7:N3} | {8:P2}' -f $outcome.Id,$outcome.Probability,$ending5,$ending10,(Get-AnnualGrowth $startingRevenue $ending5 5),(Get-AnnualGrowth $startingRevenue $ending10 10),(Get-AnnualGrowth $ending5 $ending10 5),$endingPairs,($endingPairs / $worldPairs10)
}
if ($probability -ne 1) { throw 'Probabilities do not sum to one' }
'Probability total: {0:N2}' -f $probability
