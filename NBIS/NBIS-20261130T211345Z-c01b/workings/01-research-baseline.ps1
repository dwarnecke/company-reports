# Nebius Group N.V., as of November 30, 2026. Financial amounts in USD millions.
# Annual 20-F (0001104659-26-052948), statements of operations/cash flows and Note 15.
# Interim 6-K Exhibit 99.2 (0001104659-26-126238), statements of operations/cash flows and Notes 2, 12-15.
$ErrorActionPreference = 'Stop'

$periods = [ordered]@{
    FY2023 = @{
        Revenue = 9.8d; OperatingIncome = -285.7d; NetIncome = 265.9d; ParentNetIncome = 241.3d
        ContinuingNetIncome = -299.0d; DA = 29.3d; Capex = 82.9d; SBC = 28.8d
        OperatingCashFlow = -222.0d; CashAcquisitions = 0.0d; EquityInvestments = 0.0d
        DeveloperLoans = 0.0d; ProductDevelopment = 87.1d
        # Receivables, prepaids, payables/accruals/tax, deferred revenue, other assets, VAT.
        WorkingCapitalCashLines = @(2.3d, -5.6d, 1.5d, 1.9d, -7.8d, 6.8d)
    }
    FY2024 = @{
        Revenue = 91.5d; OperatingIncome = -399.6d; NetIncome = -641.4d; ParentNetIncome = -641.4d
        ContinuingNetIncome = -352.0d; DA = 77.1d; Capex = 807.5d; SBC = 54.5d
        OperatingCashFlow = -269.9d; CashAcquisitions = 0.0d; EquityInvestments = 0.0d
        DeveloperLoans = 0.0d; ProductDevelopment = 114.8d
        WorkingCapitalCashLines = @(-9.8d, -14.8d, -28.0d, 10.0d, -23.7d, -6.1d)
    }
    FY2025 = @{
        Revenue = 529.8d; OperatingIncome = -611.7d; NetIncome = 82.5d; ParentNetIncome = 82.5d
        ContinuingNetIncome = 9.8d; DA = 417.9d; Capex = 4066.0d; SBC = 83.2d
        OperatingCashFlow = 401.9d; CashAcquisitions = 0.0d; EquityInvestments = 92.7d
        DeveloperLoans = 0.0d; ProductDevelopment = 177.3d
        WorkingCapitalCashLines = @(-714.6d, -17.8d, -29.0d, 1565.8d, -339.2d, -101.8d)
    }
    Sep2025YTD = @{
        Revenue = 302.1d; OperatingIncome = -361.7d; NetIncome = 351.3d; ParentNetIncome = 351.3d
        ContinuingNetIncome = 278.6d; DA = 223.3d; Capex = 2010.0d; SBC = 58.3d
        OperatingCashFlow = -432.4d; CashAcquisitions = 0.0d; EquityInvestments = 92.7d
        DeveloperLoans = 0.0d; ProductDevelopment = 124.2d
        WorkingCapitalCashLines = @(-81.8d, -5.9d, -54.4d, -0.7d, -172.3d, -109.0d)
    }
    Sep2026YTD = @{
        Revenue = 1962.1d; OperatingIncome = -253.5d; NetIncome = 393.3d; ParentNetIncome = 393.3d
        ContinuingNetIncome = 393.3d; DA = 826.4d; Capex = 15430.7d; SBC = 196.5d
        OperatingCashFlow = 4231.1d; CashAcquisitions = 251.6d; EquityInvestments = 0.0d
        DeveloperLoans = 348.6d; ProductDevelopment = 377.0d
        WorkingCapitalCashLines = @(-3333.9d, -119.0d, -116.4d, 7829.0d, -842.3d, -32.8d)
    }
}

# Q3 2026; interim Notes 1-2 and 15, and Q3 operating and financial review.
$quarterGroupRevenue = 980.8d
$quarterGroupOperatingIncome = 50.4d
$quarterCloudRevenue = 973.8d
$priorQuarterCloudRevenue = 131.1d
$priorQuarterGroupRevenue = 146.1d
$quarterCloudAdjustedEbitda = 518.2d
$quarterPartnershipRevenue = 325.1d
$quarterOldLifeDepreciationDifference = 43.1d
$yearToDatePartnershipRevenue = 409.1d
$yearToDateOldLifeDepreciationDifference = 129.2d
$yearToDateAcquisitionAndTransactionCosts = 62.1d
$fy2025OneOffCosts = 45.7d
$sep2025YtdTransactionCosts = 0.4d
$fy2025SegmentAdjustedEbitda = -64.9d

# September 30, 2026 debt and cash.
$quarterCash = 7425.6d
$quarterBalanceSheetDebtCurrent = 187.5d
$quarterBalanceSheetDebtLongTerm = 14003.3d
$quarterNote12CarryingDebt = 14162.8d
$quarterNote12MaturityPrincipal = 16478.0d
$termLoanOutstandingPrincipal = 751.8d
$quarterOperatingLeaseCurrent = 112.7d
$quarterOperatingLeaseLongTerm = 1768.8d
$quarterRemainingLeasePaymentsNotYetCommenced = 13242.6d

# Quarter-end shares. NVIDIA amount from the March 11 Form 6-K and interim Note 14.
$classA = 259597352d
$classB = 33305053d
$nvidiaWarrantShares = 21065936d
$unvestedRsus = 5493478d
$employeeOptions = 6735333d
$unissuedAtm = 7636707d
$convertibles = @(
    @{ Series = 'June 2029'; OriginalPrincipalMillions = 87.5d; Rate = 19.4363d }
    @{ Series = 'June 2031'; OriginalPrincipalMillions = 87.5d; Rate = 19.4363d }
    @{ Series = 'September 2030'; OriginalPrincipalMillions = 1593.75d; Rate = 7.2072d }
    @{ Series = 'September 2032'; OriginalPrincipalMillions = 1593.75d; Rate = 7.2072d }
    @{ Series = 'March 2031'; OriginalPrincipalMillions = 2587.5d; Rate = 5.4579d }
    @{ Series = 'March 2033'; OriginalPrincipalMillions = 1750.0d; Rate = 5.5460d }
    @{ Series = 'February 2030'; OriginalPrincipalMillions = 3450.0d; Rate = 3.1902d }
    @{ Series = 'February 2034'; OriginalPrincipalMillions = 2300.0d; Rate = 3.0802d }
)

if ((100d + 90d - 75d) -ne 115d -or (-(-10d + 25d)) -ne -15d) {
    throw 'Known arithmetic check failed.'
}

foreach ($period in $periods.Values) {
    [decimal]$cashEffect = 0
    foreach ($line in $period.WorkingCapitalCashLines) { $cashEffect += $line }
    $period.WorkingCapitalInvestment = -$cashEffect
    $period.DeferredRevenueCashFlowLine = $period.WorkingCapitalCashLines[3]
    $period.WorkingCapitalInvestmentBeforeDeferredRevenue = -$cashEffect + $period.DeferredRevenueCashFlowLine
    $period.OperatingCashFlowLessCapex = $period.OperatingCashFlow - $period.Capex
}

$ttm = @{}
foreach ($line in $periods.FY2025.Keys) {
    if ($line -ne 'WorkingCapitalCashLines') {
        $ttm[$line] = $periods.FY2025[$line] + $periods.Sep2026YTD[$line] - $periods.Sep2025YTD[$line]
    }
}
$rows = foreach ($line in ($ttm.Keys | Sort-Object)) {
    [pscustomobject]@{
        Line = $line; TTM = $ttm[$line]
        FY2025 = $periods.FY2025[$line]; FY2024 = $periods.FY2024[$line]; FY2023 = $periods.FY2023[$line]
        Sep2026YTD = $periods.Sep2026YTD[$line]; Sep2025YTD = $periods.Sep2025YTD[$line]
    }
}
$rows | Format-Table -AutoSize

[decimal]$conversionShares = 0
foreach ($note in $convertibles) {
    $note.Shares = $note.OriginalPrincipalMillions * $note.Rate * 1000d
    $conversionShares += $note.Shares
}
$convertibles | ForEach-Object { [pscustomobject]$_ } | Format-Table Series,OriginalPrincipalMillions,Rate,Shares -AutoSize

$economicBasic = $classA + $classB + $nvidiaWarrantShares
$grossEmployeeDiluted = $economicBasic + $unvestedRsus + $employeeOptions
$quarterCloudRevenueBeforePartnerships = $quarterCloudRevenue - $quarterPartnershipRevenue
[ordered]@{
    EconomicBasicShares = $economicBasic
    GrossEmployeeDilutedShares = $grossEmployeeDiluted
    InitialRateConvertibleShares = $conversionShares
    GrossAllShareConversionTotal = $grossEmployeeDiluted + $conversionShares
    UnissuedAtmCapacity = $unissuedAtm
    QuarterCloudRevenueBeforePartnerships = $quarterCloudRevenueBeforePartnerships
    QuarterGroupRevenueBeforePartnerships = $quarterGroupRevenue - $quarterPartnershipRevenue
    QuarterCloudRevenueGrowthBeforePartnershipsPercent = 100d * ($quarterCloudRevenueBeforePartnerships / $priorQuarterCloudRevenue - 1d)
    QuarterGroupRevenueGrowthBeforePartnershipsPercent = 100d * (($quarterGroupRevenue - $quarterPartnershipRevenue) / $priorQuarterGroupRevenue - 1d)
    QuarterCloudEbitdaBeforePartnershipsAssumingZeroAvoidedCost = $quarterCloudAdjustedEbitda - $quarterPartnershipRevenue
    QuarterCloudEbitdaMarginBeforePartnershipsAssumingZeroAvoidedCost = 100d * ($quarterCloudAdjustedEbitda - $quarterPartnershipRevenue) / $quarterCloudRevenueBeforePartnerships
    QuarterGroupOperatingIncomeBeforePartnershipsAndOnOldDepreciationAssumingZeroAvoidedCost = $quarterGroupOperatingIncome - $quarterPartnershipRevenue - $quarterOldLifeDepreciationDifference
    TtmRevenueBeforePartnerships = $ttm.Revenue - $yearToDatePartnershipRevenue
    TtmOperatingIncomeBeforePartnershipsOnOldDepreciationAndBeforeDisclosedOneOffCosts = $ttm.OperatingIncome - $yearToDatePartnershipRevenue - $yearToDateOldLifeDepreciationDifference + $yearToDateAcquisitionAndTransactionCosts + $fy2025OneOffCosts - $sep2025YtdTransactionCosts
    AnnualSegmentEbitdaToOperatingIncome = $periods.FY2025.OperatingIncome - $fy2025SegmentAdjustedEbitda
    BalanceSheetDebt = $quarterBalanceSheetDebtCurrent + $quarterBalanceSheetDebtLongTerm
    BalanceSheetDebtLessCash = $quarterBalanceSheetDebtCurrent + $quarterBalanceSheetDebtLongTerm - $quarterCash
    Note12CarryingDebtGapToBalanceSheet = $quarterBalanceSheetDebtCurrent + $quarterBalanceSheetDebtLongTerm - $quarterNote12CarryingDebt
    Note12MaturityPrincipalLessCash = $quarterNote12MaturityPrincipal - $quarterCash
    ConvertibleMaturityPrincipal = $quarterNote12MaturityPrincipal - $termLoanOutstandingPrincipal
    QuarterOperatingLeaseLiabilities = $quarterOperatingLeaseCurrent + $quarterOperatingLeaseLongTerm
    QuarterRemainingLeasePaymentsNotYetCommenced = $quarterRemainingLeasePaymentsNotYetCommenced
    TtmCashFlowBeforeDeferredRevenueCashFlowLine = $ttm.OperatingCashFlow - $ttm.DeferredRevenueCashFlowLine
} | Format-Table -AutoSize

