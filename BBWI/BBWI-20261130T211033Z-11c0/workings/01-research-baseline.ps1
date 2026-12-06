$ErrorActionPreference = 'Stop'

# Bath & Body Works fiscal 2025 Form 10-K, accession 0000701985-26-000008,
# pp. 26-30, 44, 47 and Note 2. Columns: fiscal 2025, 2024, 2023.
# Fiscal 2023 adjusted net income is from the fiscal 2024 Form 10-K, Item 7.
$annual = [ordered]@{
    Sales = @(7291, 7307, 7429)
    GrossProfit = @(3189, 3234, 3236)
    OperatingIncome = @(1126, 1266, 1285)
    AdjustedOperatingIncome = @(1156, 1266, 1285)
    NetIncome = @(649, 798, 878)
    AdjustedNetIncome = @(669, 729, 747)
    Depreciation = @(254, 282, 269)
    CashCapex = @(237, 226, 298)
    ShareBasedCompensation = @(31, 40, 43)
    ReceivablesCashImpact = @(25, 18, 2)
    InventoryCashImpact = @(37, -26, -2)
    PayablesAccrualsCashImpact = @(111, -50, -109)
    OtherAssetsLiabilitiesCashImpact = @(-3, -12, -7)
    OperatingCashFlow = @(1102, 886, 954)
    OtherInvestingCashFlow = @(1, 24, 12)
    StoresSales = @(5582, 5534, $null)
    DirectSales = @(1395, 1474, $null)
    InternationalAndOtherSales = @(314, 299, $null)
}

# Bath & Body Works fiscal 2026 Q3 Form 10-Q, accession 0000701985-26-000033,
# pp. 3-4, 7, 9-11, 13-15, 17-22. Columns: 2026 YTD, 2025 YTD, both 39 weeks.
$interim = [ordered]@{
    Sales = @(4469, 4567)
    GrossProfit = @(1917, 1945)
    OperatingIncome = @(555, 527)
    AdjustedOperatingIncome = @(497, 542)
    NetIncome = @(339, 246)
    AdjustedNetIncome = @(242, 254)
    Depreciation = @(177, 191)
    CashCapex = @(155, 174)
    ShareBasedCompensation = @(17, 25)
    ReceivablesCashImpact = @(3, 36)
    InventoryCashImpact = @(-582, -516)
    PayablesAccrualsCashImpact = @(475, 390)
    OtherAssetsLiabilitiesCashImpact = @(-44, -23)
    OperatingCashFlow = @(251, 225)
    OtherInvestingCashFlow = @(1, -2)
    StoresSales = @(3363, 3529)
    DirectSales = @(827, 815)
    InternationalAndOtherSales = @(279, 223)
}

# Fiscal 2023 Form 10-K, accession 0000701985-24-000010, Item 8.
# The filing reports no cash flows from discontinued operations in FY2022.
$fy2022 = [ordered]@{
    Sales = 7560
    OperatingIncome = 1376
    NetIncome = 800
    ContinuingNetIncome = 794
    Depreciation = 221
    CashCapex = 328
    ShareBasedCompensation = 38
    ReceivablesCashImpact = 11
    InventoryCashImpact = 0
    PayablesAccrualsCashImpact = 44
    OtherAssetsLiabilitiesCashImpact = -26
    OperatingCashFlow = 1144
}

$interchangeSettlement = [decimal]88
$tariffRefundOperating = [decimal]80
$tariffRefundWithInterest = [decimal]85
$cash = [decimal]318
$debtCarryingValue = [decimal]3367
$debtFairValue = [decimal]3365
$notePrincipalByMaturity = [ordered]@{
    'Feb 2028' = [decimal]444
    'Jun 2029' = [decimal]232
    'Oct 2030' = [decimal]844
    'Mar 2033' = [decimal]284
    'Nov 2035' = [decimal]802
    'Jul 2036' = [decimal]575
    'Jul 2037' = [decimal]201
}
$currentOperatingLeases = [decimal]198
$longTermOperatingLeases = [decimal]914
$basicSharesMillions = [decimal]197.824759
$incrementalQuarterlyDilutionMillions = [decimal]1
$supplierFinanceAmountsDue = @{ Oct2026 = [decimal]321; Jan2026 = [decimal]115; Nov2025 = [decimal]231; Feb2025 = [decimal]7 }
$extraWeekSalesFY2023 = [decimal]81

# Check the arithmetic and sign convention on simple known values first.
$knownBridge = [decimal]100 + [decimal]40 - [decimal]30
$knownInvestment = -([decimal]5 - [decimal]20 + [decimal]10)
if ($knownBridge -ne 110 -or $knownInvestment -ne 5) {
    throw 'The arithmetic check failed.'
}

$ttm = [ordered]@{}
foreach ($line in $annual.Keys) {
    $ttm[$line] = [decimal]$annual[$line][0] + [decimal]$interim[$line][0] - [decimal]$interim[$line][1]
}
if (($ttm.StoresSales + $ttm.DirectSales + $ttm.InternationalAndOtherSales) -ne $ttm.Sales) {
    throw 'Trailing channel sales do not reconcile to consolidated sales.'
}

$periods = [ordered]@{ TTM = $ttm }
$annualNames = @('FY2025', 'FY2024', 'FY2023')
for ($index = 0; $index -lt $annualNames.Count; $index++) {
    $period = [ordered]@{}
    foreach ($line in $annual.Keys) {
        $period[$line] = $annual[$line][$index]
    }
    $periods[$annualNames[$index]] = $period
}
$periods['FY2022'] = $fy2022

foreach ($periodName in $periods.Keys) {
    $period = $periods[$periodName]
    $coreCashImpact = [decimal]$period.ReceivablesCashImpact + [decimal]$period.InventoryCashImpact + [decimal]$period.PayablesAccrualsCashImpact
    $period['CoreWorkingCapitalInvestment'] = -$coreCashImpact
    $period['BroadWorkingCapitalInvestment'] = -($coreCashImpact + [decimal]$period.OtherAssetsLiabilitiesCashImpact)
    $period['OperatingCashFlowLessCapex'] = [decimal]$period.OperatingCashFlow - [decimal]$period.CashCapex
    $period['OperatingMarginPercent'] = [decimal]100 * [decimal]$period.OperatingIncome / [decimal]$period.Sales
    Write-Output "`n$periodName (USD millions except percent)"
    foreach ($line in $period.Keys) {
        if ($null -ne $period[$line]) {
            '{0,-40} {1}' -f $line, $period[$line]
        }
    }
}

$debtPrincipal = [decimal]0
foreach ($amount in $notePrincipalByMaturity.Values) {
    $debtPrincipal += $amount
}

$adjustedTtmExTariff = [decimal]$ttm.AdjustedOperatingIncome - $tariffRefundOperating
$ttmExGainsRetainingCosts = [decimal]$ttm.OperatingIncome - $tariffRefundOperating - $interchangeSettlement
$adjustedYtdExTariff = [decimal]$interim.AdjustedOperatingIncome[0] - $tariffRefundOperating
$q4Sales = [decimal]$annual.Sales[0] - [decimal]$interim.Sales[1]
$q4OperatingIncome = [decimal]$annual.OperatingIncome[0] - [decimal]$interim.OperatingIncome[1]

$checks = [ordered]@{
    KnownBridge = $knownBridge
    KnownWorkingCapitalInvestment = $knownInvestment
    FY2023SalesExcludingExtraWeek = [decimal]$annual.Sales[2] - $extraWeekSalesFY2023
    Quarter4FY2025Sales = $q4Sales
    Quarter4FY2025SalesSharePercent = [decimal]100 * $q4Sales / [decimal]$annual.Sales[0]
    Quarter4FY2025OperatingIncome = $q4OperatingIncome
    Quarter4FY2025OperatingIncomeSharePercent = [decimal]100 * $q4OperatingIncome / [decimal]$annual.OperatingIncome[0]
    TtmAdjustedOperatingIncomeExTariffRefund = $adjustedTtmExTariff
    TtmAdjustedOperatingMarginExTariffRefundPercent = [decimal]100 * $adjustedTtmExTariff / [decimal]$ttm.Sales
    TtmOperatingIncomeExGainsRetainingTransformation = $ttmExGainsRetainingCosts
    TtmOperatingMarginExGainsRetainingTransformationPercent = [decimal]100 * $ttmExGainsRetainingCosts / [decimal]$ttm.Sales
    YtdAdjustedOperatingIncomeExTariffRefund = $adjustedYtdExTariff
    YtdAdjustedOperatingIncomeExTariffChangePercent = [decimal]100 * ($adjustedYtdExTariff / [decimal]$interim.AdjustedOperatingIncome[1] - 1)
    TtmOperatingCashFlowLessCapexLessGrossReceipts = [decimal]$ttm.OperatingCashFlowLessCapex - $interchangeSettlement - $tariffRefundWithInterest
    SupplierFinanceAmountsDueIncreaseYearOverYear = $supplierFinanceAmountsDue.Oct2026 - $supplierFinanceAmountsDue.Nov2025
    SupplierFinanceAmountsDueIncreaseSinceFiscalYearEnd = $supplierFinanceAmountsDue.Oct2026 - $supplierFinanceAmountsDue.Jan2026
    SupplierFinanceAmountsDueIncreaseFY2025 = $supplierFinanceAmountsDue.Jan2026 - $supplierFinanceAmountsDue.Feb2025
    TtmCoreWorkingCapitalInvestmentWithoutSupplierFinanceIncrease = [decimal]$ttm.CoreWorkingCapitalInvestment + ($supplierFinanceAmountsDue.Oct2026 - $supplierFinanceAmountsDue.Nov2025)
    NotePrincipal = $debtPrincipal
    NetDebtOnPrincipalBasis = $debtPrincipal - $cash
    NetDebtOnCarryingBasis = $debtCarryingValue - $cash
    NetDebtOnFairValueBasis = $debtFairValue - $cash
    OperatingLeaseLiabilities = $currentOperatingLeases + $longTermOperatingLeases
    IndicativeDilutedSharesMillions = $basicSharesMillions + $incrementalQuarterlyDilutionMillions
}

Write-Output "`nReconciliations and checks"
foreach ($line in $checks.Keys) {
    '{0,-65} {1}' -f $line, $checks[$line]
}
