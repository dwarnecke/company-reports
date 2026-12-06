$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# JFrog FY25 Form 10-K, statements of operations and cash flows and MD&A.
# JFrog Q3 2026 Form 10-Q, equivalent tables and nine-month comparatives.
# All monetary inputs below are USD thousands. Investments are positive outlays.
$periods = @('FY25', 'FY24', 'FY23', '9M26', '9M25')
$inputs = [ordered]@{
    Revenue                     = [decimal[]]@(531840, 428488, 349886, 496919, 386534)
    GrossProfit                 = [decimal[]]@(408387, 330188, 272843, 390649, 295251)
    OperatingIncome             = [decimal[]]@(-91853, -91098, -75548, -28029, -70531)
    InterestAndOtherIncome      = [decimal[]]@(25816, 25278, 21032, 22912, 18947)
    IncomeTaxExpense            = [decimal[]]@(5782, 3416, 6740, 762, 5025)
    NetIncome                   = [decimal[]]@(-71819, -69236, -61256, -5879, -56609)
    ResearchAndDevelopment     = [decimal[]]@(195089, 160864, 134584, 162193, 141926)
    SalesAndMarketing           = [decimal[]]@(223932, 190401, 150675, 181526, 164212)
    DepreciationAndAmortization = [decimal[]]@(24503, 21460, 15303, 15142, 18931)
    AcquiredIntangibleAmort     = [decimal[]]@(20918, 17578, 11776, 12367, 16245)
    ShareBasedCompensation      = [decimal[]]@(156657, 131106, 95171, 120997, 115714)
    CashCapex                   = [decimal[]]@(3460, 3143, 1982, 7200, 2620)
    CashAcquisitionsNet         = [decimal[]]@(0, 156714, 0, 0, 0)
    AcquisitionRelatedExpense   = [decimal[]]@(6338, 5758, 7607, 4530, 4887)
    OperatingCashFlow           = [decimal[]]@(145729, 110924, 74155, 164726, 95034)
    # Rounded disclosures in Note 3 of each filing.
    DeferredContractCostAmort   = [decimal[]]@(19900, 14400, 10200, 20000, 14200)
}

# Signed cash-flow adjustments, in the same periods and units.
$movements = [ordered]@{
    AccountsReceivable       = [decimal[]]@(-29328, -13512, -14109, -16994, -13922)
    PrepaidsAndOtherAssets   = [decimal[]]@(-5491, -7821, 2162, -14317, -2973)
    DeferredContractCosts    = [decimal[]]@(-15069, -12084, -7807, -24260, -6661)
    AccountsPayable          = [decimal[]]@(3618, -7317, 1705, 1315, 6712)
    AccruedAndOtherLiability = [decimal[]]@(20775, 13839, 10681, 9934, 4301)
    OperatingLeaseLiability = [decimal[]]@(-8789, -8107, -7716, -5063, -6550)
    DeferredRevenue          = [decimal[]]@(67757, 60131, 38390, 80622, 34533)
}

# Rounded total from Q3 2026 MD&A and exact acquisition-related subset.
[decimal]$refundCreditYtd = 6300
[decimal]$acquisitionCreditYtd = 3612
[decimal]$refundCreditQuarter = 4800
[decimal]$operatingIncomeQuarter = -1849

[decimal]$discountFactor = 1
for ($year = 1; $year -le 2; $year++) {
    $discountFactor *= ([decimal]1 + [decimal]'0.10')
}
if ($discountFactor -ne [decimal]'1.21' -or ([decimal]121 / $discountFactor) -ne [decimal]100) {
    throw 'Known decimal calculation failed.'
}

$series = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $series[$line] = $inputs[$line]
}
foreach ($line in $movements.Keys) {
    $series[$line] = $movements[$line]
}
foreach ($line in @('WorkingCapitalInvestment', 'WorkingCapitalIncludingLease', 'CashFlowAfterCapex',
        'CashFlowAfterCapexAndSBC', 'ImpliedGrossDeferredContractCosts')) {
    $series[$line] = [decimal[]]::new($periods.Length)
}
for ($i = 0; $i -lt $periods.Length; $i++) {
    [decimal]$workingCapitalCashSource = 0
    foreach ($line in $movements.Keys) {
        if ($line -ne 'OperatingLeaseLiability') {
            $workingCapitalCashSource += $movements[$line][$i]
        }
    }
    $series.WorkingCapitalInvestment[$i] = -$workingCapitalCashSource
    $series.WorkingCapitalIncludingLease[$i] = -($workingCapitalCashSource + $movements.OperatingLeaseLiability[$i])
    $series.CashFlowAfterCapex[$i] = $inputs.OperatingCashFlow[$i] - $inputs.CashCapex[$i]
    $series.CashFlowAfterCapexAndSBC[$i] = $series.CashFlowAfterCapex[$i] - $inputs.ShareBasedCompensation[$i]
    $series.ImpliedGrossDeferredContractCosts[$i] = $inputs.DeferredContractCostAmort[$i] - $movements.DeferredContractCosts[$i]
    $netIncome = $inputs.OperatingIncome[$i] + $inputs.InterestAndOtherIncome[$i] - $inputs.IncomeTaxExpense[$i]
    if ($netIncome -ne $inputs.NetIncome[$i]) {
        throw "Income statement does not reconcile for $($periods[$i])."
    }
}

$ttm = @{}
$output = foreach ($line in $series.Keys) {
    $values = $series[$line]
    $ttm[$line] = $values[0] + $values[3] - $values[4]
    [pscustomobject]@{
        Line = $line
        TTM  = $ttm[$line] / 1000
        FY25 = $values[0] / 1000
        FY24 = $values[1] / 1000
        FY23 = $values[2] / 1000
        '9M26' = $values[3] / 1000
        '9M25' = $values[4] / 1000
    }
}
$output | Format-Table -AutoSize
[pscustomobject]@{
    Revenue   = 'TTM margins, percent'
    Gross     = 100 * $ttm.GrossProfit / $ttm.Revenue
    Operating = 100 * $ttm.OperatingIncome / $ttm.Revenue
    SBC       = 100 * $ttm.ShareBasedCompensation / $ttm.Revenue
} | Format-List
[pscustomobject]@{
    CreditExcludingAcquisitionSubset_YTD = ($refundCreditYtd - $acquisitionCreditYtd) / 1000
    TTMOperatingIncomeExcludingAllRefundCredits = ($ttm.OperatingIncome - $refundCreditYtd) / 1000
    Q3OperatingIncomeExcludingAllRefundCredits = ($operatingIncomeQuarter - $refundCreditQuarter) / 1000
} | Format-List
