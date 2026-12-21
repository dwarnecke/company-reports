$ErrorActionPreference = 'Stop'

# USD millions apart from shares (millions), ratios, and scenario revenue (USD billions).
# Fiscal years and nine-month periods are from the SEC income and cash-flow statements.
$periods = [ordered]@{
    'FY20' = @(4642.1,896.9,551.5,162.7,67.2,18.9,65.6,132.2,151.2)
    'FY21' = @(5045.2,1034.5,737.1,170.9,100.1,17.8,5.2,108.0,131.1)
    'FY22' = @(5802.3,1144.3,741.5,169.4,142.3,24.2,198.2,93.1,151.8)
    'FY23' = @(4486.8,555.6,1321.0,184.3,133.9,25.9,16.5,212.3,237.2)
    'FY24' = @(4246.1,506.5,341.6,176.3,67.9,23.8,4.8,219.8,235.8)
    'FY25' = @(3467.4,-1628.3,-2237.4,173.6,96.3,24.0,2.5,1960.3,239.6)
    '9M25' = @(2384.1,-211.7,-516.4,130.5,70.3,17.9,2.1,349.0,175.2)
    '9M26' = @(1731.6,-1312.9,-2532.8,124.0,29.7,18.0,0.6,779.9,209.7)
}
# Positive inputs below are reported cash inflows. Columns are trade receivables,
# vendor finance guarantees, customer advances, rebates, inventory, and trade payables.
$workingCapitalCash = @{
    'FY20' = @(-71.8,64.8,-145.5,17.2,-54.4,61.8)
    'FY21' = @(-241.1,65.6,283.6,108.7,-320.7,144.4)
    'FY22' = @(-443.9,-64.2,52.1,69.6,-182.3,165.3)
    'FY23' = @(192.4,-72.4,-199.1,16.0,-72.8,-626.0)
    'FY24' = @(-348.8,15.9,-26.5,30.7,475.8,171.7)
    'FY25' = @(228.4,-39.8,-1.8,-58.9,-156.3,20.1)
    '9M25' = @(-311.6,-42.8,-453.8,342.5,-146.6,-28.2)
    '9M26' = @(193.4,5.8,-452.6,93.8,-194.3,-60.7)
}
$incomeFields = @('Revenue','OperatingIncome','NetIncome','DA','Capex','SBC','Acquisitions','Restructuring','NetInterest')
$commonShares = 155.558399
$incrementalAwardProxy = 0.4
$debt = 4177.7
$cash = 735.8
$undrawn = 1661.4
$adjustedEbitda = @(842.7,562.3,-333.9)
$commercialResetEbit = 671.6
$commercialResetRevenue = 639.0
$exIndiaRevenue = @(3889.3,2803.2,1709.7)
$cashOperations = @(-6.2,-663.3,-231.3)
$restructuringCash = @(112.4,81.0,115.1)
$environmentalCash = @(74.8,53.2,51.8)
$marketToday = 70.0
$marketP10 = 89.0
$olderRevenue = @(3399.5,2614.9,2274.8)
$olderOperatingProfit = @(536.0,383.8,399.9)
$buybackCash = @(50.0,400.0,100.0,75.0)
$liquidityHeadroom = @(6.10,6.75,2.30,2.00)
$usdPerEur = 1.0704
$inrPerEur = 98.8130
$revisedIndiaEquityPriceInrMillions = 14470.0
$currentaFiledClaimsEur = @(200.0,146.0)
$scenarios = @(
    @{ Id='A'; P=0.35; P5=3.6; P10=4.0 }
    @{ Id='B'; P=0.20; P5=4.4; P10=5.4 }
    @{ Id='C'; P=0.20; P5=2.9; P10=3.1 }
    @{ Id='D'; P=0.05; P5=3.2; P10=3.5 }
    @{ Id='E'; P=0.15; P5=$null; P10=$null }
    @{ Id='F'; P=0.05; P5=3.6; P10=4.0 }
)
if ([math]::Round(($scenarios.P | Measure-Object -Sum).Sum, 10) -ne 1) {
    throw 'Scenario probabilities must sum to one.'
}

function Get-TrailingValue($fullYear, $priorNineMonths, $latestNineMonths) {
    $fullYear - $priorNineMonths + $latestNineMonths
}

function Get-Cagr($first, $last, $years) {
    [math]::Pow($last / $first, 1 / $years) - 1
}

$trailing = for ($i = 0; $i -lt $incomeFields.Count; $i++) {
    Get-TrailingValue $periods.FY25[$i] $periods.'9M25'[$i] $periods.'9M26'[$i]
}
$periods['TTM'] = $trailing
$investment = @{}
foreach ($period in $workingCapitalCash.Keys) {
    $investment[$period] = -($workingCapitalCash[$period] | Measure-Object -Sum).Sum
}
$investment['TTM'] = Get-TrailingValue $investment.FY25 $investment.'9M25' $investment.'9M26'
foreach ($period in @('TTM','FY25','FY24','FY23','FY22','FY21','FY20')) {
    $data = [ordered]@{ Period = $period }
    for ($i = 0; $i -lt $incomeFields.Count; $i++) {
        $data[$incomeFields[$i]] = [math]::Round($periods[$period][$i],1)
    }
    $data['OperatingMarginPct'] = [math]::Round(100 * $data.OperatingIncome / $data.Revenue, 2)
    $data['WorkingCapitalInvestment'] = [math]::Round($investment[$period],1)
    [pscustomobject]$data | ConvertTo-Json -Compress
}

$revenueBase = ((Get-TrailingValue @exIndiaRevenue) + $commercialResetRevenue) / 1000
$ltmAdjustedEbitda = Get-TrailingValue @adjustedEbitda
$ltmCashFromOperations = Get-TrailingValue @cashOperations
$cyclePeriods = @('FY22','FY23','FY24','FY25','9M26')
$cycleSales = ($cyclePeriods | ForEach-Object { $periods[$_][0] } | Measure-Object -Sum).Sum
$cycleOperatingIncome = ($cyclePeriods | ForEach-Object { $periods[$_][1] } | Measure-Object -Sum).Sum
$olderMargins = for ($i = 0; $i -lt $olderRevenue.Count; $i++) { 100 * $olderOperatingProfit[$i] / $olderRevenue[$i] }
[pscustomobject]@{
    DilutedProxyMillions = $commonShares + $incrementalAwardProxy
    NetDebt = $debt - $cash
    CashPlusUndrawn = $cash + $undrawn
    TtmAdjustedEbitda = $ltmAdjustedEbitda
    TtmEbitInterest = $trailing[1] / $trailing[8]
    TtmAdjustedEbitdaInterest = $ltmAdjustedEbitda / $trailing[8]
    TtmResetAdjustedEbitdaInterest = ($ltmAdjustedEbitda + $commercialResetEbit) / $trailing[8]
    TtmContinuingCfo = $ltmCashFromOperations
    TtmContinuingCfoWithoutPrepurchase = $ltmCashFromOperations - 200.0
    TtmRestructuringCash = Get-TrailingValue @restructuringCash
    TtmEnvironmentalCash = Get-TrailingValue @environmentalCash
    OlderCycleMarginsPct = $olderMargins
    OlderCycleAverageMarginPct = ($olderMargins | Measure-Object -Average).Average
    OlderCycleSalesFallPct = 100 * (1 - $olderRevenue[2] / $olderRevenue[0])
    RecentSellInFallPct = 100 * (1 - $periods.FY23[0] / $periods.FY22[0])
    BuybacksFY20ThroughFY23 = ($buybackCash | Measure-Object -Sum).Sum
    ImpliedEbitdaFallToLeverageLimitPct = 100 * (1 - $liquidityHeadroom[0] / $liquidityHeadroom[1])
    ImpliedEbitdaFallToCoverageLimitPct = 100 * (1 - $liquidityHeadroom[3] / $liquidityHeadroom[2])
    CycleAverageOperatingMarginPct = 100 * $cycleOperatingIncome / $cycleSales
    CurrentaFiledClaimsUsd = @($currentaFiledClaimsEur | ForEach-Object { [math]::Round($_ * $usdPerEur,1) })
    InrPerUsd = $inrPerEur / $usdPerEur
    RevisedIndiaEquityPriceUsdMillions = $revisedIndiaEquityPriceInrMillions * $usdPerEur / $inrPerEur
    RevenueBase = $revenueBase
    MarketCagrPct = 100 * (Get-Cagr $marketToday $marketP10 10)
    CurrentSharePct = 100 * $revenueBase / $marketToday
    RevenueCagrFY20ToFY22Pct = 100 * (Get-Cagr 4642.1 $periods.FY22[0] 2)
    RevenueCagrFY22ToFY25Pct = 100 * (Get-Cagr $periods.FY22[0] $periods.FY25[0] 3)
    RevenueCagrFY22ToTTMPct = 100 * (Get-Cagr $periods.FY22[0] $trailing[0] 3.75)
    ProbabilitySum = ($scenarios.P | Measure-Object -Sum).Sum
} | ConvertTo-Json

foreach ($scenario in $scenarios) {
    if ($null -eq $scenario.P5) { continue }
    [pscustomobject]@{
        ID = $scenario.Id
        P5Revenue = $scenario.P5
        P10Revenue = $scenario.P10
        CagrTodayToP5Pct = 100 * (Get-Cagr $revenueBase $scenario.P5 5)
        CagrTodayToP10Pct = 100 * (Get-Cagr $revenueBase $scenario.P10 10)
        CagrP5ToP10Pct = 100 * (Get-Cagr $scenario.P5 $scenario.P10 5)
        P10SharePct = 100 * $scenario.P10 / $marketP10
    } | ConvertTo-Json -Compress
}
