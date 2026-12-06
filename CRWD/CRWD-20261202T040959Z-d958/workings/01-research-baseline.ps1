$ErrorActionPreference = 'Stop'

# CrowdStrike FY26 Form 10-K and October 2026 Form 10-Q.
# Column order: FY26, FY25, FY24, 9M FY27, 9M FY26. Money is in USD millions.
$inputs = [ordered]@{
    Revenue                = @(4812.005, 3953.624, 3055.555, 4439.945, 3506.630)
    SubscriptionRevenue    = @(4564.683, 3761.480, 2870.557, 4224.070, 3322.418)
    ServicesRevenue        = @(247.322, 192.144, 184.998, 215.875, 184.212)
    SubscriptionCost       = @(1015.915, 834.578, 632.743, 913.081, 750.806)
    ServicesCost           = @(203.014, 155.594, 126.186, 184.463, 152.210)
    OperatingIncome        = @(-293.292, -116.400, -19.141, -64.588, -286.392)
    NetIncome              = @(-161.165, -12.566, 73.439, 75.705, -201.940)
    NetIncomeAttributable  = @(-162.502, -15.241, 72.181, 57.936, -201.193)
    PropertyDA             = @(250.218, 187.952, 126.838, 240.097, 180.883)
    IntangibleAmortization = @(31.233, 26.004, 18.416, 45.533, 23.061)
    CommissionAmortization = @(449.413, 318.837, 238.901, 320.308, 325.434)
    PropertyCapex          = @(302.108, 254.852, 176.529, 384.793, 199.643)
    SoftwareCashCapex      = @(68.751, 58.969, 49.457, 75.024, 51.496)
    SoftwareTotalAdditions = @(120.3, 91.9, 77.9, 125.4, 90.0)
    SBCOperatingExpense    = @(1097.668, 861.391, 648.665, 1024.712, 803.032)
    SBCCashFlowAddback      = @(1096.679, 861.391, 648.665, 1024.712, 802.042)
    SBCCapitalized          = @(56.956, 36.959, 31.919, 56.859, 42.493)
    AcquisitionsCash       = @(382.268, 310.257, 239.030, 881.376, 380.914)
    BoughtIntangiblesCash  = @(0, 0, 11.126, 125.927, 0)
    StrategicPurchases     = @(10.767, 19.702, 17.177, 3.400, 10.267)
    DeferredCompPurchases  = @(6.009, 2.721, 2.031, 6.454, 4.257)
    DeferredCompProceeds   = @(0.207, 0.106, 0, 0.171, 0.173)
    ExpensedRD             = @(1384.770, 1075.587, 780.319, 1302.571, 1017.043)
    OperatingCashFlow      = @(1612.349, 1381.727, 1166.207, 1786.381, 1114.480)
    ReceivablesCashImpact  = @(-232.528, -274.219, -217.699, 298.686, 116.196)
    CommissionCashImpact   = @(-703.707, -584.484, -371.649, -525.462, -431.660)
    PrepaidsCashImpact     = @(-206.157, -190.232, -102.520, -102.344, -79.440)
    PayablesCashImpact     = @(-11.267, 84.939, -18.898, -49.718, -9.627)
    OtherLiabsCashImpact   = @(22.587, 218.518, 14.586, 51.943, 19.853)
    PayrollCashImpact      = @(61.610, 85.873, 65.102, 105.754, 32.607)
    LeaseLiabsCashImpact   = @(-13.692, -15.657, -14.035, -12.376, -8.979)
    DefRevenueCashImpact   = @(1023.863, 669.264, 696.639, 340.943, 333.675)
    InterestExpense        = @(28.021, 26.311, 25.756, 18.172, 20.469)
    InterestIncome         = @(194.969, 196.174, 148.930, 133.133, 147.113)
    CashInterestPaid       = @(22.500, 22.500, 22.500, 22.500, 22.500)
    CashTaxPaid            = @(51.464, 19.022, 22.608, 49.583, 41.505)
    IncidentCostsNet       = @(117.730, 60.062, 0, 14.872, 101.556)
    RestructuringCostsNet  = @(44.777, 0, 0, 0, 45.471)
    AcquisitionCostsNet    = @(14.036, 6.027, 4.382, 17.636, 7.450)
}
$basicLatest = [decimal]1030.596521
$basicFY26 = [decimal]1013.453
$priorBasicPreSplit = @([decimal]247.872, [decimal]241.865)
$splitRatio = [decimal]4
$lastQuarterBasicAverage = [decimal]1025.830
$lastQuarterDilutedAverage = [decimal]1052.189
$currentOptions = [decimal]3.180
$currentRsuPsu = [decimal]30.713
$repurchaseDollars = [decimal]175.622
$sharesRepurchased = [decimal]1.920
$cashAvailable = [decimal]5366.651
$seniorNoteFace = [decimal]750
$january2026Arr = [decimal]5252.751
$january2025Arr = [decimal]4241.838
$october2026Arr = [decimal]6260.640
$october2025Arr = [decimal]4922.006
$lastQuarterRevenue = [decimal]1583.419
$priorQuarterRevenue = [decimal]1234.244
$lastQuarterSubscription = [decimal]1502.926
$lastQuarterSubscriptionCost = [decimal]313.927
$shortTermFinancingReceivables = [decimal]124.265
$longTermFinancingReceivables = [decimal]247.785
$qNonGaapOperatingIncome = [decimal]405.483
$qGaapOperatingIncome = [decimal](-0.756)

function Get-TrailingTotal([decimal]$annual, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    $annual + $currentNineMonths - $priorNineMonths
}

if ((Get-TrailingTotal 100 90 75) -ne [decimal]115) {
    throw 'Known trailing-total check failed.'
}

$periodIndices = [ordered]@{ TTM = 5; FY26 = 0; FY25 = 1; FY24 = 2; '9M FY27' = 3; '9M FY26' = 4 }
$results = foreach ($period in $periodIndices.Keys) {
    $index = $periodIndices[$period]
    $line = [ordered]@{ Period = $period }
    foreach ($key in $inputs.Keys) {
        $series = $inputs[$key]
        $line[$key] = if ($index -eq 5) {
            Get-TrailingTotal $series[0] $series[3] $series[4]
        } else {
            [decimal]$series[$index]
        }
    }
    $line.TotalDA = $line.PropertyDA + $line.IntangibleAmortization
    $line.TotalCashCapex = $line.PropertyCapex + $line.SoftwareCashCapex
    $line.WorkingCapitalInvestment = -($line.ReceivablesCashImpact + $line.CommissionCashImpact + $line.PrepaidsCashImpact +
        $line.PayablesCashImpact + $line.OtherLiabsCashImpact + $line.PayrollCashImpact + $line.LeaseLiabsCashImpact +
        $line.DefRevenueCashImpact)
    $line.WorkingCapitalInvestmentExCommissions = $line.WorkingCapitalInvestment + $line.CommissionCashImpact
    $line.NetContractCostInvestment = -$line.CommissionCashImpact - $line.CommissionAmortization
    $line.CashFlowAfterCapex = $line.OperatingCashFlow - $line.TotalCashCapex
    $line.FreeCashFlow = $line.CashFlowAfterCapex - $line.DeferredCompPurchases + $line.DeferredCompProceeds
    $line.FreeCashFlowLessSBC = $line.FreeCashFlow - $line.SBCCashFlowAddback
    $line.FreeCashFlowLessSBCAndCashMA = $line.FreeCashFlowLessSBC - $line.AcquisitionsCash - $line.BoughtIntangiblesCash
    $line.SubscriptionMarginPct = 100 * ($line.SubscriptionRevenue - $line.SubscriptionCost) / $line.SubscriptionRevenue
    $line.ServicesMarginPct = 100 * ($line.ServicesRevenue - $line.ServicesCost) / $line.ServicesRevenue
    $line.OperatingMarginPct = 100 * $line.OperatingIncome / $line.Revenue
    $line.SBCPct = 100 * $line.SBCOperatingExpense / $line.Revenue
    $line.OperatingIncomeExIncidentAndRestructuring = $line.OperatingIncome + $line.IncidentCostsNet + $line.RestructuringCostsNet
    $line.EbitInterestCoverage = $line.OperatingIncome / $line.InterestExpense
    $line.EbitdaInterestCoverage = ($line.OperatingIncome + $line.TotalDA) / $line.InterestExpense
    [pscustomobject]$line
}

$results | ConvertTo-Csv -NoTypeInformation

[pscustomobject]@{
    DilutedShareProxyMillions = $basicLatest + $lastQuarterDilutedAverage - $lastQuarterBasicAverage
    BasicPlusGrossOptionsAndUnitsMillions = $basicLatest + $currentOptions + $currentRsuPsu
    BasicFY25Millions = $priorBasicPreSplit[0] * $splitRatio
    BasicFY24Millions = $priorBasicPreSplit[1] * $splitRatio
    GrowthFY26ToLatestPct = 100 * ($basicLatest / $basicFY26 - 1)
    GrowthFY24ToLatestPct = 100 * ($basicLatest / ($priorBasicPreSplit[1] * $splitRatio) - 1)
    AverageRepurchasePriceUSD = $repurchaseDollars / $sharesRepurchased
    NetCashAtDebtFaceUSDMillions = $cashAvailable - $seniorNoteFace
    CashToFaceDebt = $cashAvailable / $seniorNoteFace
    FY26ARRGrowthPct = 100 * ($january2026Arr / $january2025Arr - 1)
    OctoberARRGrowthPct = 100 * ($october2026Arr / $october2025Arr - 1)
    OctoberARRIncreaseUSDMillions = $october2026Arr - $october2025Arr
    LatestQuarterRevenueGrowthPct = 100 * ($lastQuarterRevenue / $priorQuarterRevenue - 1)
    LatestQuarterGAAPSubscriptionMarginPct = 100 * ($lastQuarterSubscription - $lastQuarterSubscriptionCost) / $lastQuarterSubscription
    LatestQuarterSBCAndOtherNonGaapAdjustmentsUSDMillions = $qNonGaapOperatingIncome - $qGaapOperatingIncome
    NineMonthOperatingIncomeImprovementUSDMillions = $results[4].OperatingIncome - $results[5].OperatingIncome
    NineMonthOperatingIncomeImprovementExIncidentAndRestructuringUSDMillions = $results[4].OperatingIncomeExIncidentAndRestructuring - $results[5].OperatingIncomeExIncidentAndRestructuring
    FinancingReceivablesUSDMillions = $shortTermFinancingReceivables + $longTermFinancingReceivables
} | Format-List | Out-String -Width 180
