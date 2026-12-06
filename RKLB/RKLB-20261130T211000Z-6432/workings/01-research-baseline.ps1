$ErrorActionPreference = 'Stop'

# Amounts in USD thousands, in FY25, FY24, FY23, 9M26, 9M25 order.
# Sources: Rocket Lab FY25 Form 10-K consolidated statements and Note 20;
# September 2026 Form 10-Q consolidated statements and Note 18.
$metrics = [ordered]@{
    Revenue             = [decimal[]]@(601799, 436214, 244592, 702248, 422147)
    GrossProfit         = [decimal[]]@(207181, 116149, 51409, 251140, 138949)
    OperatingIncome     = [decimal[]]@(-228838, -189801, -177918, -192672, -177796)
    NetIncome           = [decimal[]]@(-198209, -190175, -182571, -173957, -145287)
    DA                  = [decimal[]]@(43935, 33655, 29744, 57651, 29191)
    Capex               = [decimal[]]@(156285, 67093, 54707, 84185, 106631)
    SBC                 = [decimal[]]@(71099, 56816, 53461, 66001, 52894)
    AcquisitionCash     = [decimal[]]@(132441, 0, 18966, 44271, 132441)
    RAndDExpense        = [decimal[]]@(270716, 174394, 119054, 261330, 191937)
    SGAndAExpense       = [decimal[]]@(165303, 131556, 110273, 182482, 124808)
    OperatingCashFlow   = [decimal[]]@(-165521, -48890, -98867, -127254, -100990)
    LaunchRevenue       = [decimal[]]@(199042, 125376, 71894, 161323, 123159)
    LaunchGrossProfit   = [decimal[]]@(81270, 34590, 8067, 66082, 45195)
    SystemsRevenue      = [decimal[]]@(402757, 310838, 172698, 540925, 298988)
    SystemsGrossProfit  = [decimal[]]@(125911, 81559, 43342, 185058, 93754)
    EquityIssuedForMAndA = [decimal[]]@(137653, 838, 2087, 160802, 137653)
    IntangibleAmortization = [decimal[]]@(17956, 12068, 13100, 30415, 10520)
    InterestIncome      = [decimal[]]@(25512, 22225, 13277, 55262, 15923)
}

# Cash effects as filed. The negative of their sum is investment.
$workingCapital = [ordered]@{
    AccountsReceivable  = [decimal[]]@(667, -1428, 1452, -68468, -19442)
    ContractAssets      = [decimal[]]@(2296, -50161, -3501, -60769, 12608)
    Inventory           = [decimal[]]@(-39885, -12398, -15562, -83731, -25567)
    PrepaidsAndOther    = [decimal[]]@(-15460, 7591, -14586, -20501, -17455)
    TradePayables       = [decimal[]]@(10220, 24800, 15585, 6892, -1634)
    AccruedExpenses     = [decimal[]]@(-1931, 9086, -3275, -280, 2671)
    EmployeeBenefits    = [decimal[]]@(1523, 5304, 5484, 11875, 43417)
    ContractLiabilities = [decimal[]]@(-21606, 76865, 30992, 144485, -9187)
    OtherCurrentLiab    = [decimal[]]@(849, 3249, -7563, 9859, -1358)
}
$otherOperatingChanges = [ordered]@{
    OtherNoncurrentAssets = [decimal[]]@(15834, -12922, -11470, -48622, 10132)
    NoncurrentLeaseLiab   = [decimal[]]@(-11507, -6405, -5076, -10775, -8269)
    OtherNoncurrentLiab   = [decimal[]]@(223, 2209, 227, 223, 62)
}

# FY25 10-K MD&A, September 2026 10-Q MD&A and Note 3, and SIA 2026 report.
$launchCount = [decimal[]]@(21, 16, 10, 18, 14)
$revenuePerLaunch = [decimal[]]@('8.5', '7.8', '7.1', '8.7', '8.2')
$costPerLaunch = [decimal[]]@('4.8', '5.7', '7.0', '4.9', '5.5')
[decimal]$totalBacklog = 3572965
[decimal]$nextTwelveMonthsShare = '0.33'
[decimal]$industryLaunchRevenue = 12400000
[decimal]$industryManufacturingRevenue = 20400000

function Show-Metric ([string]$name, [decimal[]]$values) {
    [decimal]$ttm = $values[0] + $values[3] - $values[4]
    $columns = @($name, ($ttm / 1000), ($values[0] / 1000), ($values[1] / 1000),
        ($values[2] / 1000), ($values[3] / 1000), ($values[4] / 1000))
    '{0,-27} {1,13:N3} {2,12:N3} {3,12:N3} {4,12:N3} {5,12:N3} {6,12:N3}' -f $columns
}

$investment = [decimal[]]::new(5)
$fullOperatingInvestment = [decimal[]]::new(5)
for ($period = 0; $period -lt $investment.Length; $period++) {
    foreach ($cashEffect in $workingCapital.Values) {
        $investment[$period] -= $cashEffect[$period]
    }
    $fullOperatingInvestment[$period] = $investment[$period]
    foreach ($cashEffect in $otherOperatingChanges.Values) {
        $fullOperatingInvestment[$period] -= $cashEffect[$period]
    }
    $revenue = $metrics.LaunchRevenue[$period] + $metrics.SystemsRevenue[$period]
    $grossProfit = $metrics.LaunchGrossProfit[$period] + $metrics.SystemsGrossProfit[$period]
    $operatingIncome = $grossProfit - $metrics.RAndDExpense[$period] - $metrics.SGAndAExpense[$period]
    if ($revenue -ne $metrics.Revenue[$period] -or $operatingIncome -ne $metrics.OperatingIncome[$period]) {
        throw 'Reported segment figures do not reconcile to consolidated results.'
    }
}

'USD millions'
$columnNames = @('Metric', 'TTM Sep-26', 'FY25', 'FY24', 'FY23', '9M Sep-26', '9M Sep-25')
'{0,-27} {1,13} {2,12} {3,12} {4,12} {5,12} {6,12}' -f $columnNames
foreach ($metric in $metrics.GetEnumerator()) {
    Show-Metric $metric.Key $metric.Value
}
$cashAfterCapex = [decimal[]]::new(5)
for ($period = 0; $period -lt $cashAfterCapex.Length; $period++) {
    $cashAfterCapex[$period] = $metrics.OperatingCashFlow[$period] - $metrics.Capex[$period]
}
Show-Metric 'OperatingCashLessCapex' $cashAfterCapex
Show-Metric 'WorkingCapitalInvestment' $investment
Show-Metric 'AllOperatingAssetLiabUse' $fullOperatingInvestment
foreach ($metric in $workingCapital.GetEnumerator()) {
    Show-Metric $metric.Key $metric.Value
}
foreach ($metric in $otherOperatingChanges.GetEnumerator()) {
    Show-Metric $metric.Key $metric.Value
}

for ($period = 0; $period -lt $launchCount.Length; $period++) {
    $launchMargin = $metrics.LaunchGrossProfit[$period] / $metrics.LaunchRevenue[$period]
    $systemsMargin = $metrics.SystemsGrossProfit[$period] / $metrics.SystemsRevenue[$period]
    $perLaunchSpread = $revenuePerLaunch[$period] - $costPerLaunch[$period]
    'Period {0}: {1} launches, unit spread ${2:N1}m, launch margin {3:P1}, systems margin {4:P1}' -f
        $period, $launchCount[$period], $perLaunchSpread, $launchMargin, $systemsMargin
}
'Expected 12-month revenue from backlog at Sep-26, USDm: {0:N1}' -f ($totalBacklog * $nextTwelveMonthsShare / 1000)
'FY25 launch and systems revenue divided by broad market benchmarks: {0:P1} and {1:P1}' -f
    ($metrics.LaunchRevenue[0] / $industryLaunchRevenue), ($metrics.SystemsRevenue[0] / $industryManufacturingRevenue)

