$ErrorActionPreference = 'Stop'

# USD millions, except shares in millions and rates as decimals. Inputs are in
# chronological order within each group and mapped to the filed tables below.
# Fiserv FY2025 10-K, Items 7/8, and September 2026 10-Q, Items 1/2.
$income = [ordered]@{
    Revenue = @(19093,20456,21193,15909,15515)
    OperatingIncome = @(5014,5879,5818,4527,-3561)
    NetIncomeConsolidated = @(3129,3180,3490,2677,-4736)
    NetIncomeParent = @(3068,3131,3480,2669,-4743)
    DepreciationAndOtherAmortization = @(1479,1672,1857,1399,1631)
    AcquiredIntangibleAmortization = @(1642,1423,1304,993,923)
    CashCapitalExpenditures = @(1388,1569,1763,1321,1438)
    ShareBasedCompensation = @(342,367,357,302,345)
    CashAcquisitions = @(13,0,820,369,0)
    FinancedSoftwareAndOtherIntangibles = @(188,151,578,554,170)
    FinancedHardware = @(0,0,202,202,31)
    NetMerchantCashAdvanceInvestment = @(0,0,111,0,-119)
    NetSettlementAdvanceInvestment = @(0,801,525,614,-108)
    OperatingDispositionGain = @(167,0,120,117,191)
    GoodwillImpairment = @(0,0,0,0,6452)
    CashFromOperations = @(5162,6631,6062,4118,3094)
    GrossInterestExpense = @(1004,1238,1531,1147,1081)
    OperatingLeaseAssetImpairment = @(0,0,0,0,68)
    DebtExtinguishmentGain = @(0,0,0,0,183)
}
# Signed cash flows for receivables, prepaid/other assets, contract costs,
# accounts payable/other liabilities and contract liabilities, respectively.
$workingCapital = @(
    @(23,-790,-246,-54,155), @(-169,-398,-267,426,70),
    @(-123,-528,-252,878,16), @(-111,-561,-179,117,24),
    @(186,-220,-197,-740,12)
)
$cash = @(902,1204,1236,798,545)
$grossDebt = @(21418,23118,24840,28997,27063)
$totalEquity = @(31527,30508,27686,25809,21084)
$standardHistoricalTax = 0.24
$grossBuybackDollars = @(4700,5500,5600,300)
$buybackShares2025 = 32.2
$weightedDilutedShares = @(615.9,582.1,549.0)
$lastBasicShares = 532.047720
$lastQuarterBasicShares = 531.8
$lastQuarterAdjustedDilutedShares = 533.6
$unusedRevolver = 4300
$fixedNoteBuckets = [ordered]@{
    '2027' = @(234,1000,569)
    '2028' = @(900,852,700,1000)
    '2029' = @(3000)
    '2030' = @(850,1000,569,569)
    '2031' = @(1000,500,910,696)
    '2032 and later' = @(880,900,1300,750,569,900,1000,738,1006)
}
$currentLeaseAndOther = 613
$currentForeignLines = 641
$commercialPaper = @(1063,547)
$outstandingRevolver = 240
$lendingLiquidityRingFence = 3400
$cycleQuarterRevenue = @(4045,3769,3465,3786)
$cycleQuarterOperatingIncome = @(478,629,165,542)
$cycleQuarterDispositionGains = @(0,431,-3,36)
$legacyFiservCycleMargins = @(19.8,23.2,24.4)
$firstDataCycleMargins = @(43,39,40)
$recentRevenue = @(19093,20456,21193,20799)
$recentMerchantRevenue = @(8722,9631,10140,10040)
$recentFinancialRevenue = @(9101,9477,9664,9350)
$segmentRevenue = [ordered]@{ Merchant=@(10140,7602,7502); Financial=@(9664,7302,6988); Corporate=@(1389,1005,1025) }
$segmentEbit = [ordered]@{ Merchant=@(3502,2686,2131); Financial=@(4380,3383,2676); Corporate=@(-2064,-1542,-8368) }

function Get-Ltm($values) { $values[2] + $values[4] - $values[3] }
function Get-Total($values) { ($values | Measure-Object -Sum).Sum }

$income['DAndA'] = @(for ($i=0; $i -lt 5; $i++) {
    $income.DepreciationAndOtherAmortization[$i] + $income.AcquiredIntangibleAmortization[$i]
})
$income['WorkingCapitalInvestment'] = @(foreach ($period in $workingCapital) { -(Get-Total $period) })
$income['CashFromOperationsLessCashCapex'] = @(for ($i=0; $i -lt 5; $i++) {
    $income.CashFromOperations[$i] - $income.CashCapitalExpenditures[$i]
})
$income.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{ Line=$_.Key; LTM=(Get-Ltm $_.Value); FY2025=$_.Value[2]; FY2024=$_.Value[1]; FY2023=$_.Value[0] }
} | Format-Table -AutoSize

$segmentRevenue.Keys | ForEach-Object {
    $revenue = $segmentRevenue[$_]
    $ebit = $segmentEbit[$_]
    [pscustomobject]@{ Segment=$_; LtmRevenue=($revenue[0]+$revenue[2]-$revenue[1]); LtmEbit=($ebit[0]+$ebit[2]-$ebit[1]) }
} | Format-Table -AutoSize

$ltmRevenue = Get-Ltm $income.Revenue
$ltmOperatingIncome = Get-Ltm $income.OperatingIncome
$ltmGrossInterest = Get-Ltm $income.GrossInterestExpense
$cashCoverageEbit = $ltmOperatingIncome + (Get-Ltm $income.GoodwillImpairment) +
    (Get-Ltm $income.OperatingLeaseAssetImpairment) - (Get-Ltm $income.OperatingDispositionGain)
$netDebt = $grossDebt[4] - $cash[4]
$dilutedShares = $lastBasicShares + $lastQuarterAdjustedDilutedShares - $lastQuarterBasicShares
[pscustomobject]@{
    'Diluted shares estimate, millions' = $dilutedShares
    'LTM EBIT excluding identified asset gains and impairments' = $cashCoverageEbit
    'LTM EBIT proxy margin' = $cashCoverageEbit / $ltmRevenue
    'LTM GAAP EBIT/gross interest' = $ltmOperatingIncome / $ltmGrossInterest
    'LTM EBIT proxy/gross interest' = $cashCoverageEbit / $ltmGrossInterest
    'Debt less company cash' = $netDebt
    'Cash plus unused revolving credit' = $cash[4] + $unusedRevolver
    'Commercial paper' = Get-Total $commercialPaper
    'Payable/rolling within 12 months before refinancing' = (Get-Total $fixedNoteBuckets['2027']) + $currentLeaseAndOther + $currentForeignLines + (Get-Total $commercialPaper)
    'FY2025 approximate buyback price' = $grossBuybackDollars[2] / $buybackShares2025
    '2023 to 2025 share repurchases' = Get-Total $grossBuybackDollars[0..2]
    '2023 to 2025 CFO less cash capex' = Get-Total $income.CashFromOperationsLessCashCapex[0..2]
    '2023 to 2025 net debt increase' = ($grossDebt[3] - $cash[3]) - ($grossDebt[1] - $cash[1])
    '2023 to 2025 weighted diluted shares change' = $weightedDilutedShares[2] / $weightedDilutedShares[0] - 1
} | Format-List

$fixedNoteBuckets.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{ Maturity=$_.Key; SeniorNotes=(Get-Total $_.Value) }
} | Format-Table -AutoSize

$capital = @(for ($i=0; $i -lt 5; $i++) { $totalEquity[$i] + $grossDebt[$i] - $cash[$i] })
$capitalReturns = for ($i=0; $i -lt 3; $i++) {
    $averageCapital = ($capital[$i] + $capital[$i+1]) / 2
    $ebit = $income.OperatingIncome[$i] - $income.OperatingDispositionGain[$i]
    [pscustomobject]@{ FY=(2023+$i); AverageCapital=$averageCapital; OperatingReturn=($ebit*(1-$standardHistoricalTax)/$averageCapital) }
}
$capitalReturns | Format-Table -AutoSize

$cycleQuarters = for ($i=0; $i -lt $cycleQuarterRevenue.Count; $i++) {
    [pscustomobject]@{
        Quarter=@('2019Q4','2020Q1','2020Q2','2020Q3')[$i]
        ReportedMargin=$cycleQuarterOperatingIncome[$i]/$cycleQuarterRevenue[$i]
        MarginExDisposition=($cycleQuarterOperatingIncome[$i]-$cycleQuarterDispositionGains[$i])/$cycleQuarterRevenue[$i]
    }
}
$cycleQuarters | Format-Table -AutoSize
[pscustomobject]@{
    GAAPCycleMargin=(Get-Total $cycleQuarterOperatingIncome)/(Get-Total $cycleQuarterRevenue)
    CycleMarginExDispositions=((Get-Total $cycleQuarterOperatingIncome)-(Get-Total $cycleQuarterDispositionGains))/(Get-Total $cycleQuarterRevenue)
    LegacyFiservMean=(Get-Total $legacyFiservCycleMargins)/$legacyFiservCycleMargins.Count
    FirstDataMean=(Get-Total $firstDataCycleMargins)/$firstDataCycleMargins.Count
    HistoricalRevenueCAGR=[math]::Pow($recentRevenue[2]/$recentRevenue[0],0.5)-1
    HistoricalMerchantCAGR=[math]::Pow($recentMerchantRevenue[2]/$recentMerchantRevenue[0],0.5)-1
    HistoricalFinancialCAGR=[math]::Pow($recentFinancialRevenue[2]/$recentFinancialRevenue[0],0.5)-1
    RevenueChangeLTM=$recentRevenue[3]/$recentRevenue[2]-1
} | Format-List
