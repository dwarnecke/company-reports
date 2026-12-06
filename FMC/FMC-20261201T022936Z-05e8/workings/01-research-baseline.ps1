# USD millions except share counts and ratios.
# Input columns: FY2025, FY2024, FY2023, 9M2026, 9M2025.
# Sources: FMC 2025 10-K, Item 8 and MD&A; FMC September 2026 10-Q, Part I Items 1 and 2.
$inputs = [ordered]@{
    Revenue                        = [decimal[]] @(3467.4, 4246.1, 4486.8, 1731.6, 2384.1)
    GrossProfit                    = [decimal[]] @(1283.0, 1648.9, 1831.0, 187.1, 851.9)
    OperatingIncome                = [decimal[]] @(-1628.3, 506.5, 555.6, -1312.9, -211.7)
    NetIncome                      = [decimal[]] @(-2237.4, 341.6, 1321.0, -2532.8, -516.4)
    NetIncomeAttributable          = [decimal[]] @(-2238.9, 341.1, 1321.5, -2534.8, -518.1)
    DepreciationAmortization       = [decimal[]] @(173.6, 176.3, 184.3, 124.0, 130.5)
    CapexOutflow                   = [decimal[]] @(96.3, 67.9, 133.9, 29.7, 70.3)
    TradeReceivablesCashEffect     = [decimal[]] @(228.4, -348.8, 192.4, 193.4, -311.6)
    VendorFinancingCashEffect      = [decimal[]] @(-39.8, 15.9, -72.4, 5.8, -42.8)
    CustomerAdvancesCashEffect     = [decimal[]] @(-1.8, -26.5, -199.1, -452.6, -453.8)
    CustomerRebatesCashEffect      = [decimal[]] @(-58.9, 30.7, 16.0, 93.8, 342.5)
    InventoryCashEffect            = [decimal[]] @(-156.3, 475.8, -72.8, -194.3, -146.6)
    AccountsPayableCashEffect      = [decimal[]] @(20.1, 171.7, -626.0, -60.7, -28.2)
    ShareBasedCompensation         = [decimal[]] @(24.0, 23.8, 25.9, 18.0, 17.9)
    NetAcquisitionsOutflow         = [decimal[]] @(2.5, 4.8, 16.5, 0.6, 2.1)
    ExpensedResearchDevelopment    = [decimal[]] @(266.1, 278.0, 328.8, 183.6, 198.4)
    ContinuingOperatingCashFlow    = [decimal[]] @(-6.2, 736.7, -300.3, -231.3, -663.3)
    DiscontinuedOperatingCashFlow  = [decimal[]] @(-74.0, -65.6, -86.1, -54.2, -53.7)
    FMCFreeCashFlow                = [decimal[]] @(-165.3, 613.5, -524.3, -288.9, -788.5)
    FMCAdjustedEbitda              = [decimal[]] @(842.7, 902.6, 978.0, -333.9, 562.3)
    NetInterestExpense             = [decimal[]] @(239.6, 235.8, 237.2, 209.7, 175.2)
    AdjustedAfterTaxEarnings       = [decimal[]] @(372.0, 436.3, 474.5, -582.8, 221.5)
    RestructuringCashSpending      = [decimal[]] @(112.4, 130.0, 30.3, 115.1, 81.0)
    OtherInvestingCashEffect       = [decimal[]] @(11.2, -3.7, -9.8, 12.3, -1.2)
}

# Q3 2026 Form 10-Q, Notes 3 and 9 and MD&A; 2025 10-K Note 2 and ROIC reconciliation.
$debt = [decimal] 4177.7
$cash = [decimal] 735.8
$capacity = [decimal] 1661.4
$licensingPrepayment = [decimal] 200.0
$q3Revenue = [decimal] 105.9
$q3RevenueReset = [decimal] 639
$q3Ebitda = [decimal] -558.6
$ebitdaReset = [decimal] 671.6
$actualShares = [decimal] 155558399
$tessenderloShares = [decimal] 30319166
$sharesAt2025YearEnd = [decimal] 124934056
$fmcAdjustedRoicNumerator = [decimal] 580.4
$fmcAverageCapital = [decimal] 6999.6
$fmcTrailingRoicNumerator = [decimal] -199.3
$fmcTrailingAverageCapital = [decimal] 6237.2
$q3PriorRevenueExIndia = [decimal] 961.3
$q3PriorEbitda = [decimal] 236.1
$nineMonthRevenueExIndia = [decimal] 1709.7
$nineMonthPriorRevenueExIndia = [decimal] 2803.2
$annualRevenueExIndia = [decimal] 3889.3
$indiaSalesPrice = [decimal] 252
$delawareSaleGross = [decimal] 114

function Get-TrailingAmount {
    param([decimal] $LatestYear, [decimal] $CurrentYtd, [decimal] $PreviousYtd)
    $LatestYear + $CurrentYtd - $PreviousYtd
}

if ((Get-TrailingAmount 100.1 60.2 55.1) -ne [decimal] 105.2) {
    throw 'The known trailing-period calculation failed.'
}

$workingCapitalLines = @(
    'TradeReceivablesCashEffect', 'VendorFinancingCashEffect', 'CustomerAdvancesCashEffect',
    'CustomerRebatesCashEffect', 'InventoryCashEffect', 'AccountsPayableCashEffect'
)
$inputs['WorkingCapitalInvestment'] = [decimal[]] @(0, 0, 0, 0, 0)
$inputs['ContinuingOperatingCashFlowLessCapex'] = [decimal[]] @(0, 0, 0, 0, 0)

for ($period = 0; $period -lt 5; $period++) {
    foreach ($line in $workingCapitalLines) {
        $inputs.WorkingCapitalInvestment[$period] -= $inputs[$line][$period]
    }
    $inputs.ContinuingOperatingCashFlowLessCapex[$period] =
        $inputs.ContinuingOperatingCashFlow[$period] - $inputs.CapexOutflow[$period]
}

$trailing = @{}
$rows = foreach ($line in $inputs.Keys) {
    $values = $inputs[$line]
    $trailing[$line] = Get-TrailingAmount $values[0] $values[3] $values[4]
    [pscustomobject] @{ Line = $line; TTM = $trailing[$line]; FY2025 = $values[0]; FY2024 = $values[1];
        FY2023 = $values[2]; '9M2026' = $values[3]; '9M2025' = $values[4] }
}
$rows | Format-Table -AutoSize
[pscustomobject] @{
    GrossMarginTtmPct = [decimal] 100 * $trailing.GrossProfit / $trailing.Revenue
    GrossMargin2025Pct = [decimal] 100 * $inputs.GrossProfit[0] / $inputs.Revenue[0]
    GrossMargin2024Pct = [decimal] 100 * $inputs.GrossProfit[1] / $inputs.Revenue[1]
    GrossMargin2023Pct = [decimal] 100 * $inputs.GrossProfit[2] / $inputs.Revenue[2]
    NetDebt = $debt - $cash
    CashPlusUndrawnCommittedRevolver = $cash + $capacity
    AccountingOperatingIncomeToNetInterest = $trailing.OperatingIncome / $trailing.NetInterestExpense
    AdjustedEbitdaToNetInterest = $trailing.FMCAdjustedEbitda / $trailing.NetInterestExpense
    TtmFmcAdjustedEbitdaPlusChannelReset = $trailing.FMCAdjustedEbitda + $ebitdaReset
    Q3RevenuePlusChannelReset = $q3Revenue + $q3RevenueReset
    Q3FmcAdjustedEbitdaPlusChannelReset = $q3Ebitda + $ebitdaReset
    TtmContinuingOperatingCashFlowLessCapexExPrepayment = $trailing.ContinuingOperatingCashFlowLessCapex - $licensingPrepayment
    TessenderloOwnershipPct = [decimal] 100 * $tessenderloShares / $actualShares
    SharesGrowthSince2025YearEndPct = [decimal] 100 * ($actualShares / $sharesAt2025YearEnd - 1)
    TtmAdjustedRevenueExIndia = Get-TrailingAmount $annualRevenueExIndia $nineMonthRevenueExIndia $nineMonthPriorRevenueExIndia
    TtmAdjustedRevenueExIndiaPlusReset = (Get-TrailingAmount $annualRevenueExIndia $nineMonthRevenueExIndia $nineMonthPriorRevenueExIndia) + $q3RevenueReset
    Q3UnderlyingRevenueYearOverYearPct = [decimal] 100 * (($q3Revenue + $q3RevenueReset) / $q3PriorRevenueExIndia - 1)
    Q3UnderlyingEbitdaYearOverYearPct = [decimal] 100 * (($q3Ebitda + $ebitdaReset) / $q3PriorEbitda - 1)
    TtmFmcFreeCashFlowExPrepayment = $trailing.FMCFreeCashFlow - $licensingPrepayment
    AnnouncedPendingSalesGross = $indiaSalesPrice + $delawareSaleGross
    FmcTrailingAdjustedRoicPct = [decimal] 100 * $fmcTrailingRoicNumerator / $fmcTrailingAverageCapital
    FmcAdjustedRoicPct = [decimal] 100 * $fmcAdjustedRoicNumerator / $fmcAverageCapital
} | Format-List
