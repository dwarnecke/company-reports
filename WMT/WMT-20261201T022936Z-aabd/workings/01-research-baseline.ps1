# Amounts in USD millions, except shares and per-share figures as indicated.
# Walmart FY26 Form 10-K, pp. 52, 55-56 and Note 3.
# Walmart Q3 FY27 Form 10-Q, cover, pp. 3, 5, 8 and Notes 2-3.
# Sequence: FY26, FY25, FY24, nine months FY27, nine months FY26.
$inputs = [ordered]@{
    Revenue                    = 713163,680985,648125,554523,522507
    NetSales                   = 706413,674538,642637,548541,517500
    OperatingIncome            = 29825,29348,27012,24646,21117
    ConsolidatedNetIncome      = 22270,20157,16270,17114,17878
    ParentNetIncome             = 21893,19436,15511,16641,17656
    DepreciationAmortization    = 14203,12973,11853,11763,10462
    CashCapex                  = 26642,23783,20606,22621,18627
    ReceivablesCashEffect       = -1136,-1106,-797,-1749,-2128
    InventoryCashEffect         = -1443,-2755,2017,-11898,-8221
    PayablesCashEffect          = 1611,3228,2515,8842,7277
    AccrualsCashEffect          = 1607,379,-1324,1179,894
    AccruedTaxCashEffect        = 113,435,-468,-283,127
    StockCompensationExpense    = 3603,2769,2093,$null,$null
    AcquisitionsCashNet         = 53,1896,9,998,44
    MinorityStakesPurchased     = 0,0,3462,0,0
    OtherInvestingCashUse       = 688,212,922,308,1227
    OperatingCashFlow           = 41565,36443,35726,29436,27452
    DebtInterest               = 2318,2249,2259,1359,1733
    FinanceLeaseInterest        = 481,479,424,377,357
    NetInterest                = 2431,2245,2137,1476,1810
    OtherGainsLosses             = -2075,794,3027,1266,-4192
    CashBuybacks                = 8088,4494,2779,7830,7008
    DilutedWeightedSharesMM      = 8022,8081,8108,7976,8026
}
# Balance-sheet values are as of October 31, 2026.
[decimal]$cash = 13432
[decimal]$cashPotentiallyRestrictedForUsTransfer = 6000
[decimal]$shortBorrowings = 12277
[decimal]$currentLongDebt = 3221
[decimal]$noncurrentLongDebt = 41962
[decimal]$unusedFacilities = 15000
[decimal]$financeLeases = [decimal]893 + [decimal]5939
[decimal]$operatingLeases = [decimal]1734 + [decimal]15126
[decimal]$commonShares = 7918469898 # Cover, as of November 25, 2026.
[decimal]$quarterAwardDilutionMM = 21
[decimal]$aprilCommonShares = 7970990515 # April 10, 2026, proxy.
[decimal]$nonredeemableMinorityInterest = 6245
[decimal]$redeemableMinorityInterest = 293
[decimal[]]$fairValueInvestments = 692,2542,1252 # Q3 Form 10-Q, Note 4.
# Walmart FY26 Form 10-K, Item 7 and Note 11.
[decimal]$usUnits = 4611
[decimal]$intlUnits = 5743
[decimal]$samUnits = 601
[decimal[]]$segmentSales = 482975,130423,93015
[decimal[]]$segmentEbit = 25158,5103,2442
[decimal[]]$segmentGrossProfit = 132615,27847,10556
[decimal[]]$segmentOperatingExpense = 110081,24309,10639
[decimal[]]$segmentOnlineSales = 99600,35800,15000
[decimal]$fy26AverageInvestedCapital = 310733
[decimal]$fy25AverageInvestedCapital = 291444
[decimal]$fy26RoiOperatingIncome = 46830
[decimal]$fy25RoiOperatingIncome = 45151
[decimal]$ttmAverageInvestedCapital = 336571
[decimal]$priorTtmAverageInvestedCapital = 308151
[decimal]$ttmRoiOperatingIncome = 51826
[decimal]$priorTtmRoiOperatingIncome = 45608
# Q3 FY27 earnings presentation, adjusted operating income reconciliation.
[decimal]$fy26PhonePeCharge = 722
[decimal]$fy26LegalCharge = 440
[decimal]$fy26LegalCredit = 155
[decimal]$fy26Reorganization = 150
[decimal]$fy27Reorganization = 181
[decimal]$nineMonthTariffRefund = 3000

$ErrorActionPreference = 'Stop'
[decimal]$discountFactor = 1
foreach ($year in 1..2) {
    $discountFactor *= [decimal]'1.10'
}
if ([decimal]121 / $discountFactor -ne [decimal]100) {
    throw 'Decimal calculation check failed.'
}
'Check: 121 discounted for two periods at 10% equals 100.'

$ttm = [ordered]@{}
$rows = foreach ($inputName in $inputs.Keys) {
    $values = $inputs[$inputName]
    $trailing = $null
    if ($null -ne $values[3] -and $null -ne $values[4] -and $inputName -ne 'DilutedWeightedSharesMM') {
        $trailing = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    }
    $ttm[$inputName] = $trailing
    [pscustomobject]@{ Line = $inputName; TTM = $trailing; FY26 = $values[0]; FY25 = $values[1]
        FY24 = $values[2]; NineMonthsFY27 = $values[3]; NineMonthsFY26 = $values[4] }
}
$rows | Format-Table -AutoSize

$cashMetrics = foreach ($index in 0..4) {
    [decimal]$workingCapitalInvestment = -(
        [decimal]$inputs.ReceivablesCashEffect[$index] + [decimal]$inputs.InventoryCashEffect[$index] +
        [decimal]$inputs.PayablesCashEffect[$index] + [decimal]$inputs.AccrualsCashEffect[$index]
    )
    [pscustomobject]@{
        WorkingCapitalInvestment = $workingCapitalInvestment
        InvestmentIncludingTaxAccrual = $workingCapitalInvestment - [decimal]$inputs.AccruedTaxCashEffect[$index]
        CFOlessCapex = [decimal]$inputs.OperatingCashFlow[$index] - [decimal]$inputs.CashCapex[$index]
    }
}
$periods = 'FY26','FY25','FY24','NineMonthsFY27','NineMonthsFY26'
for ($index = 0; $index -lt $periods.Count; $index++) {
    '{0}: {1}' -f $periods[$index], $cashMetrics[$index]
}
foreach ($metric in 'WorkingCapitalInvestment','InvestmentIncludingTaxAccrual','CFOlessCapex') {
    'TTM {0}: {1}' -f $metric, ($cashMetrics[0].$metric + $cashMetrics[3].$metric - $cashMetrics[4].$metric)
}

[decimal]$grossDebt = $shortBorrowings + $currentLongDebt + $noncurrentLongDebt
[decimal]$ttmGrossInterest = $ttm.DebtInterest + $ttm.FinanceLeaseInterest
[pscustomobject]@{
    GrossDebtExcludingLeases = $grossDebt
    NetDebtExcludingLeases = $grossDebt - $cash
    NetDebtIncludingFinanceLeases = $grossDebt - $cash + $financeLeases
    OperatingLeases = $operatingLeases
    CashPlusUndrawnFacilities = $cash + $unusedFacilities
    CashPlusUndrawnExcludingPotentiallyNontransferableCash = $cash + $unusedFacilities - $cashPotentiallyRestrictedForUsTransfer
    ShortBorrowingsPlusCurrentDebt = $shortBorrowings + $currentLongDebt
    TtmGrossInterestCoverage = $ttm.OperatingIncome / $ttmGrossInterest
    Fy26GrossInterestCoverage = [decimal]$inputs.OperatingIncome[0] / ([decimal]$inputs.DebtInterest[0] + [decimal]$inputs.FinanceLeaseInterest[0])
    TtmDebtInterestCoverage = $ttm.OperatingIncome / $ttm.DebtInterest
    TtmNetInterestCoverage = $ttm.OperatingIncome / $ttm.NetInterest
    PointInTimeDilutedShareProxy = $commonShares + $quarterAwardDilutionMM * [decimal]1000000
    CommonShareChangeSinceAprilPercent = [decimal]100 * ($commonShares - $aprilCommonShares) / $aprilCommonShares
    BookMinorityInterest = $nonredeemableMinorityInterest + $redeemableMinorityInterest
    FairValueOfReportedInvestments = $fairValueInvestments[0] + $fairValueInvestments[1] + $fairValueInvestments[2]
} | Format-List

$units = $usUnits, $intlUnits, $samUnits
$segments = 'Walmart U.S.','Walmart International','Sam''s Club U.S.'
for ($index = 0; $index -lt $segments.Count; $index++) {
    [pscustomobject]@{
        Segment = $segments[$index]
        SalesPerUnitMM = $segmentSales[$index] / $units[$index]
        GrossProfitPerUnitMM = $segmentGrossProfit[$index] / $units[$index]
        CostOfSalesPerUnitMM = ($segmentSales[$index] - $segmentGrossProfit[$index]) / $units[$index]
        OperatingExpensePerUnitMM = $segmentOperatingExpense[$index] / $units[$index]
        OperatingIncomePerUnitMM = $segmentEbit[$index] / $units[$index]
        EcommercePercentOfSegmentNetSales = [decimal]100 * $segmentOnlineSales[$index] / $segmentSales[$index]
    }
}
[pscustomobject]@{
    Fy26CapexPercentSales = [decimal]100 * $inputs.CashCapex[0] / $inputs.NetSales[0]
    TtmCapexPercentSales = [decimal]100 * $ttm.CashCapex / $ttm.NetSales
    TtmGaapOperatingMarginOnRevenuePercent = [decimal]100 * $ttm.OperatingIncome / $ttm.Revenue
    Fy26GaapOperatingMarginOnRevenuePercent = [decimal]100 * $inputs.OperatingIncome[0] / $inputs.Revenue[0]
    Fy26IncrementalRoiProxyPercent = [decimal]100 * ($fy26RoiOperatingIncome - $fy25RoiOperatingIncome) / ($fy26AverageInvestedCapital - $fy25AverageInvestedCapital)
    TtmIncrementalRoiProxyPercent = [decimal]100 * ($ttmRoiOperatingIncome - $priorTtmRoiOperatingIncome) / ($ttmAverageInvestedCapital - $priorTtmAverageInvestedCapital)
    TtmIncrementalRoiProxyExcludingGrossRefundPercent = [decimal]100 * ($ttmRoiOperatingIncome - $priorTtmRoiOperatingIncome - $nineMonthTariffRefund) / ($ttmAverageInvestedCapital - $priorTtmAverageInvestedCapital)
    Fy26AdjustedOperatingIncome = [decimal]$inputs.OperatingIncome[0] + $fy26PhonePeCharge + $fy26LegalCharge - $fy26LegalCredit + $fy26Reorganization
    Fy26StockCompensationExcludingPhonePeCharge = [decimal]$inputs.StockCompensationExpense[0] - $fy26PhonePeCharge
    TtmOperatingIncomeAddingReorganization = $ttm.OperatingIncome + $fy27Reorganization
    TtmOperatingIncomeExcludingGrossRefundAndAddingReorganization = $ttm.OperatingIncome - $nineMonthTariffRefund + $fy27Reorganization
    TtmOperatingIncomeExcludingGrossRefund = $ttm.OperatingIncome - $nineMonthTariffRefund
} | Format-List

