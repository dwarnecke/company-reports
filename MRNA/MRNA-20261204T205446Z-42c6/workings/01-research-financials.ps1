$ErrorActionPreference = 'Stop'

# USD millions. Moderna FY25 Form 10-K pp. 103 and 107 and Q3 2026 Form 10-Q, Item 1.
# Cash operating working-capital inputs use statement of cash flows signs.
$periods = @(
    @{ Name = 'FY 2025'; Revenue = 1944; Product = 1818; Other = 126; CostOfSales = 868; RD = 3132; SGA = 1018; Operating = -3074; Net = -2822; DA = 215; Capex = 192; SBC = 483; WC = @(156,153,-34,-92,-2,41); CFO = -1873; Acquisition = 0; Intangibles = 10; StrategicInvestment = 0 }
    @{ Name = 'FY 2024'; Revenue = 3236; Product = 3109; Other = 127; CostOfSales = 1464; RD = 4543; SGA = 1174; Operating = -3945; Net = -3561; DA = 189; Capex = 1051; SBC = 429; WC = @(534,145,83,-69,-385,-439); CFO = -3004; Acquisition = 0; Intangibles = 0; StrategicInvestment = 0 }
    @{ Name = 'FY 2023'; Revenue = 6848; Product = 6671; Other = 177; CostOfSales = 4693; RD = 4845; SGA = 1549; Operating = -4239; Net = -4714; DA = 621; Capex = 707; SBC = 305; WC = @(493,1802,747,13,-340,-2060); CFO = -3118; Acquisition = 85; Intangibles = 0; StrategicInvestment = 23 }
    @{ Name = '9M 2026'; Revenue = 1847; Product = 1719; Other = 128; CostOfSales = 1366; RD = 1883; SGA = 671; Operating = -2073; Net = -1963; DA = 190; Capex = 146; SBC = 351; WC = @(-1184,-28,-159,-32,35,160); CFO = -2715; Acquisition = 0; Intangibles = 74; StrategicInvestment = 0 }
    @{ Name = '9M 2025'; Revenue = 1266; Product = 1172; Other = 94; CostOfSales = 416; RD = 2357; SGA = 710; Operating = -2217; Net = -1996; DA = 148; Capex = 153; SBC = 370; WC = @(-703,-84,-213,-114,-196,108); CFO = -2803; Acquisition = 0; Intangibles = 10; StrategicInvestment = 0 }
)
$metrics = @('Revenue','Product','Other','CostOfSales','RD','SGA','Operating','Net','DA','Capex','SBC','WC','CFO','Acquisition','Intangibles','StrategicInvestment')
$settlementExpense = [decimal] 876
$cashAndInvestments = [decimal] 1195 + 3976 + 2805
$grossDebt = [decimal] 600 + 3000
$basicShares = [decimal] 404620975 / 1000000
$latestAwardDilution = [decimal] 24
$notePrincipal = [decimal] 3000
$conversionPerThousand = [decimal] '4.7487'
$oldTermRate = [decimal] '.0923'
$spreadReduction = [decimal] '.0075'
$termPrincipal = [decimal] 600
$fy2022Revenue = [decimal] 19263
$fy2022Operating = [decimal] 9420
$fy2022Covid = [decimal] 18435
$fy2025Covid = [decimal] 1810
$pfizer2022Covid = [decimal] 37806
$pfizer2025Covid = [decimal] 4367

if (([decimal] '0.1' + [decimal] '0.2') -ne [decimal] '0.3') {
    throw 'Decimal arithmetic check failed'
}
foreach ($period in $periods) {
    $investment = [decimal] 0
    foreach ($cashChange in $period.WC) {
        $investment -= [decimal] $cashChange
    }
    $period.WC = $investment
    if (([decimal] $period.Revenue - $period.CostOfSales - $period.RD - $period.SGA) -ne [decimal] $period.Operating) {
        throw "Operating result did not reconcile for $($period.Name)"
    }
}
$result = @{}
$rows = foreach ($metric in $metrics) {
    $trailing = [decimal] $periods[0][$metric] + [decimal] $periods[3][$metric] - [decimal] $periods[4][$metric]
    $result[$metric] = $trailing
    [pscustomobject] @{
        Line = $metric
        TTM = $trailing
        FY2025 = $periods[0][$metric]
        FY2024 = $periods[1][$metric]
        FY2023 = $periods[2][$metric]
        NineMonths2026 = $periods[3][$metric]
        NineMonths2025 = $periods[4][$metric]
    }
}
$rows | Format-Table -AutoSize
[pscustomobject] @{
    TrailingOperatingExSettlement = $result.Operating + $settlementExpense
    TrailingCFOExSettlement = $result.CFO + $settlementExpense
    CashAndInvestments = $cashAndInvestments
    GrossPrincipal = $grossDebt
    NetCashBeforeOtherClaims = $cashAndInvestments - $grossDebt
    OperatingDilutedSharesMillions = $basicShares + $latestAwardDilution
    GrossNoteSharesMillions = $notePrincipal * $conversionPerThousand / 1000
    AresRateHoldingSeptemberSOFR = $oldTermRate - $spreadReduction
    AresCashInterestHoldingSeptemberSOFR = $termPrincipal * ($oldTermRate - $spreadReduction)
    TrailingEBITOverIllustrativeCashInterest = $result.Operating / ($termPrincipal * ($oldTermRate - $spreadReduction))
    Fy2022OperatingMargin = $fy2022Operating / $fy2022Revenue
    Fy2025OperatingMargin = [decimal] $periods[0].Operating / $periods[0].Revenue
    TwoSupplierCovidRevenuePeak = $fy2022Covid + $pfizer2022Covid
    TwoSupplierCovidRevenue2025 = $fy2025Covid + $pfizer2025Covid
    TwoSupplierCovidRevenueChange = ($fy2025Covid + $pfizer2025Covid) / ($fy2022Covid + $pfizer2022Covid) - 1
} | Format-List
