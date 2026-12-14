Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, except market spending (USD billions) and percentages.
$ttmSales = [decimal]9710
$pastSales = [ordered]@{ FY19 = 8107; FY21 = 8476; FY23 = 9357; FY24 = 9636; FY25 = 10253; FY26 = 9744 }
$periods = @(
    [pscustomobject]@{ ID = 'A'; Probability = [decimal]'0.55'; Meals5 = 6650; Snacks5 = 3950; Meals10 = 7600; Snacks10 = 4400 }
    [pscustomobject]@{ ID = 'B'; Probability = [decimal]'0.20'; Meals5 = 7600; Snacks5 = 3900; Meals10 = 9600; Snacks10 = 4400 }
    [pscustomobject]@{ ID = 'C'; Probability = [decimal]'0.20'; Meals5 = 5600; Snacks5 = 3300; Meals10 = 5550; Snacks10 = 3050 }
)
$defaultProbability = [decimal]'0.05'
$market2025 = [decimal]1100
$marketGrowth = [decimal]'0.03'
$usMix = [decimal]'0.95'
$atHomeMix = [decimal]'0.95'
$retailerGrossMargin = [decimal]'0.25'
$annualDebt = @(7137, 6857)
$annualParentAndMinorityCapital = @(4156, 3904)
$annualCash = @(394, 132)
$annualReportedEbit = [decimal]852
$annualAdjustedEbit = [decimal]1181
$ttmAdjustedEbit = [decimal](1181 + 279 - 383)
$ttmDA = [decimal]414
$ttmInterest = [decimal]338
$taxRate = [decimal]'0.238'
$repurchaseCash = @(26, 62, 67)
$repurchaseShares = @([decimal]'0.805', [decimal]'1.303', [decimal]'1.56')

function Get-Factor([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $factor *= ([decimal]1 + $Rate) }
    $factor
}

function Get-GrowthPercent([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $low = [decimal]'-0.90'
    $high = [decimal]1
    for ($step = 0; $step -lt 70; $step++) {
        $mid = ($high + $low) / [decimal]2
        if ((Get-Factor $mid $Years) -lt $target) { $low = $mid } else { $high = $mid }
    }
    [decimal]::Round(([decimal]100 * ($high + $low) / [decimal]2), 2)
}

if ((Get-Factor ([decimal]'0.10') 2) -ne [decimal]'1.21' -or (Get-GrowthPercent 100 121 2) -ne [decimal]10) {
    throw 'Decimal checks failed'
}
$marketToday = $market2025 * (Get-Factor $marketGrowth 1)
$market10 = $marketToday * (Get-Factor $marketGrowth 10)
$probability = $defaultProbability
foreach ($outcome in $periods) {
    $probability += $outcome.Probability
    $sales5 = [decimal]$outcome.Meals5 + [decimal]$outcome.Snacks5
    $sales10 = [decimal]$outcome.Meals10 + [decimal]$outcome.Snacks10
    [pscustomobject]@{
        ID = $outcome.ID
        Probability = $outcome.Probability
        Sales5 = $sales5
        Sales10 = $sales10
        CAGR5 = Get-GrowthPercent $ttmSales $sales5 5
        CAGR10 = Get-GrowthPercent $ttmSales $sales10 10
        CAGR5To10 = Get-GrowthPercent $sales5 $sales10 5
        Capture10Percent = [decimal]::Round($sales10 * $usMix / ($market10 * [decimal]10), 3)
        RetailShare10Percent = [decimal]::Round($sales10 * $usMix * $atHomeMix / ((1 - $retailerGrossMargin) * $market10 * [decimal]10), 3)
    }
}
if ($probability -ne [decimal]1) { throw 'Outcome probabilities do not sum to one' }

$capital = [decimal]0
for ($i = 0; $i -lt 2; $i++) {
    $capital += [decimal]$annualDebt[$i] + [decimal]$annualParentAndMinorityCapital[$i] - [decimal]$annualCash[$i]
}
$averageCapital = $capital / [decimal]2
[pscustomobject]@{
    ProbabilityTotal = $probability
    MarketNowUSDm = $marketToday * [decimal]1000
    Market10USDm = [decimal]::Round($market10 * [decimal]1000, 2)
    CurrentCapturePercent = [decimal]::Round($ttmSales * $usMix / ($marketToday * [decimal]10), 3)
    CurrentRetailSharePercent = [decimal]::Round($ttmSales * $usMix * $atHomeMix / ((1 - $retailerGrossMargin) * $marketToday * [decimal]10), 3)
    HistoricalCAGR19To26 = Get-GrowthPercent $pastSales.FY19 $pastSales.FY26 7
    HistoricalCAGR21To26 = Get-GrowthPercent $pastSales.FY21 $pastSales.FY26 5
    HistoricalCAGR23To26 = Get-GrowthPercent $pastSales.FY23 $pastSales.FY26 3
    AdjustedEbitInterestCoverage = [decimal]::Round($ttmAdjustedEbit / $ttmInterest, 2)
    AdjustedEbitdaInterestCoverage = [decimal]::Round(($ttmAdjustedEbit + $ttmDA) / $ttmInterest, 2)
    AverageInvestedCapital = $averageCapital
    FY26ReportedROICPercent = [decimal]::Round($annualReportedEbit * (1 - $taxRate) / $averageCapital * 100, 2)
    FY26AdjustedROICPercent = [decimal]::Round($annualAdjustedEbit * (1 - $taxRate) / $averageCapital * 100, 2)
    FY26RepurchasePrice = [decimal]::Round([decimal]$repurchaseCash[0] / $repurchaseShares[0], 2)
    FY25RepurchasePrice = [decimal]::Round([decimal]$repurchaseCash[1] / $repurchaseShares[1], 2)
    FY24RepurchasePrice = [decimal]::Round([decimal]$repurchaseCash[2] / $repurchaseShares[2], 2)
} | Format-List

