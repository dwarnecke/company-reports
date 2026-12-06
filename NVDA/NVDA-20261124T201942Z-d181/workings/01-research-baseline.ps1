# NVIDIA research-stage baseline calculations
# All monetary inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Arithmetic sanity check required by the common policy.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
[decimal]$knownResult = $knownLeft + $knownRight
if ($knownResult -ne [decimal]5) {
    throw "Decimal arithmetic sanity check failed."
}
Write-Output ("Known check: 2 + 3 = {0}" -f $knownResult)

# FY2026, nine months FY2027, and nine months FY2026.
# TTM through 2026-10-25 = FY2026 + 9M FY2027 - 9M FY2026.
$fy2026 = @{
    Revenue = [decimal]215938
    GrossProfit = [decimal]153463
    OperatingIncome = [decimal]130387
    NetIncome = [decimal]120067
    ResearchDevelopment = [decimal]18497
    DepreciationAmortization = [decimal]2843
    StockCompensation = [decimal]6386
    PropertyEquipmentIntangiblePurchases = [decimal]6042
    PropertyEquipmentIntangiblePrincipalPayments = [decimal]101
    AcquisitionsNet = [decimal]1535
    GroqLicenseCash = [decimal]13000
    AccountsReceivableCashFlow = [decimal]-15399
    InventoryCashFlow = [decimal]-11324
    PrepaidsOtherAssetsCashFlow = [decimal]577
    AccountsPayableCashFlow = [decimal]3096
    AccruedCurrentLiabilitiesCashFlow = [decimal]5257
    EquitySecurityGains = [decimal]8918
}

$nineMonthsFy2027 = @{
    Revenue = [decimal]293681
    GrossProfit = [decimal]219976
    OperatingIncome = [decimal]194791
    NetIncome = [decimal]183297
    ResearchDevelopment = [decimal]20829
    DepreciationAmortization = [decimal]3378
    StockCompensation = [decimal]6042
    PropertyEquipmentIntangiblePurchases = [decimal]8856
    PropertyEquipmentIntangiblePrincipalPayments = [decimal]147
    AcquisitionsNet = [decimal]3031
    GroqLicenseCash = [decimal]2944
    AccountsReceivableCashFlow = [decimal]-42642
    InventoryCashFlow = [decimal]-18352
    PrepaidsOtherAssetsCashFlow = [decimal]-7846
    AccountsPayableCashFlow = [decimal]8550
    AccruedCurrentLiabilitiesCashFlow = [decimal]9666
    EquitySecurityGains = [decimal]25474
}

$nineMonthsFy2026 = @{
    Revenue = [decimal]147811
    GrossProfit = [decimal]102370
    OperatingIncome = [decimal]86088
    NetIncome = [decimal]77107
    ResearchDevelopment = [decimal]12985
    DepreciationAmortization = [decimal]2031
    StockCompensation = [decimal]4753
    PropertyEquipmentIntangiblePurchases = [decimal]4758
    PropertyEquipmentIntangiblePrincipalPayments = [decimal]97
    AcquisitionsNet = [decimal]1370
    GroqLicenseCash = [decimal]0
    AccountsReceivableCashFlow = [decimal]-10325
    InventoryCashFlow = [decimal]-9703
    PrepaidsOtherAssetsCashFlow = [decimal]857
    AccountsPayableCashFlow = [decimal]2032
    AccruedCurrentLiabilitiesCashFlow = [decimal]4204
    EquitySecurityGains = [decimal]3426
}

$ttm = @{}
foreach ($key in $fy2026.Keys) {
    $ttm[$key] = [decimal]$fy2026[$key] + [decimal]$nineMonthsFy2027[$key] - [decimal]$nineMonthsFy2026[$key]
}

# Working-capital investment is the negative of the cash-flow-statement effects
# from A/R, inventory, prepaids/other operating assets, A/P and accrued current
# liabilities. Other long-term liabilities are deliberately excluded.
function Get-WorkingCapitalInvestment([hashtable]$period) {
    [decimal]$cashFlowEffect =
        [decimal]$period.AccountsReceivableCashFlow +
        [decimal]$period.InventoryCashFlow +
        [decimal]$period.PrepaidsOtherAssetsCashFlow +
        [decimal]$period.AccountsPayableCashFlow +
        [decimal]$period.AccruedCurrentLiabilitiesCashFlow
    return -$cashFlowEffect
}

[decimal]$ttmCapexCash = [decimal]$ttm.PropertyEquipmentIntangiblePurchases + [decimal]$ttm.PropertyEquipmentIntangiblePrincipalPayments
[decimal]$ttmOtherExternalReinvestment = [decimal]$ttm.AcquisitionsNet + [decimal]$ttm.GroqLicenseCash
[decimal]$ttmWorkingCapitalInvestment = Get-WorkingCapitalInvestment $ttm
[decimal]$ttmGrossMargin = [decimal]$ttm.GrossProfit / [decimal]$ttm.Revenue
[decimal]$ttmOperatingMargin = [decimal]$ttm.OperatingIncome / [decimal]$ttm.Revenue

Write-Output "TTM through 2026-10-25 (USD millions)"
foreach ($line in @('Revenue','OperatingIncome','NetIncome','ResearchDevelopment','DepreciationAmortization','StockCompensation')) {
    Write-Output ("{0}: {1:N0}" -f $line, [decimal]$ttm[$line])
}
Write-Output ("Capex and purchased intangibles, cash paid: {0:N0}" -f $ttmCapexCash)
Write-Output ("Working-capital investment: {0:N0}" -f $ttmWorkingCapitalInvestment)
Write-Output ("Acquisitions, net of cash: {0:N0}" -f [decimal]$ttm.AcquisitionsNet)
Write-Output ("Groq IP license cash paid: {0:N0}" -f [decimal]$ttm.GroqLicenseCash)
Write-Output ("Other external reinvestment (acquisitions + Groq): {0:N0}" -f $ttmOtherExternalReinvestment)
Write-Output ("Equity-security gains in pre-tax income: {0:N0}" -f [decimal]$ttm.EquitySecurityGains)
Write-Output ("Gross margin: {0:P2}" -f $ttmGrossMargin)
Write-Output ("Operating margin: {0:P2}" -f $ttmOperatingMargin)

# Fiscal-year history used in the baseline table.
$fiscalYears = @(
    @{ Name = 'FY2026'; Revenue = [decimal]215938; OperatingIncome = [decimal]130387; NetIncome = [decimal]120067; ResearchDevelopment = [decimal]18497; DA = [decimal]2843; SBC = [decimal]6386; CapexPurchases = [decimal]6042; CapexPrincipal = [decimal]101; AR = [decimal]-15399; Inventory = [decimal]-11324; Prepaids = [decimal]577; AP = [decimal]3096; Accrued = [decimal]5257; Acquisitions = [decimal]1535; Groq = [decimal]13000 },
    @{ Name = 'FY2025'; Revenue = [decimal]130497; OperatingIncome = [decimal]81453; NetIncome = [decimal]72880; ResearchDevelopment = [decimal]12914; DA = [decimal]1864; SBC = [decimal]4737; CapexPurchases = [decimal]3236; CapexPrincipal = [decimal]129; AR = [decimal]-13063; Inventory = [decimal]-4781; Prepaids = [decimal]-395; AP = [decimal]3357; Accrued = [decimal]4278; Acquisitions = [decimal]1007; Groq = [decimal]0 },
    @{ Name = 'FY2024'; Revenue = [decimal]60922; OperatingIncome = [decimal]32972; NetIncome = [decimal]29760; ResearchDevelopment = [decimal]8675; DA = [decimal]1508; SBC = [decimal]3549; CapexPurchases = [decimal]1069; CapexPrincipal = [decimal]74; AR = [decimal]-6172; Inventory = [decimal]-98; Prepaids = [decimal]-1522; AP = [decimal]1531; Accrued = [decimal]2025; Acquisitions = [decimal]83; Groq = [decimal]0 }
)

Write-Output "Fiscal-year derived cash measures (USD millions)"
foreach ($year in $fiscalYears) {
    [decimal]$capex = [decimal]$year.CapexPurchases + [decimal]$year.CapexPrincipal
    $workingCapitalInputs = @{
        AccountsReceivableCashFlow = [decimal]$year.AR
        InventoryCashFlow = [decimal]$year.Inventory
        PrepaidsOtherAssetsCashFlow = [decimal]$year.Prepaids
        AccountsPayableCashFlow = [decimal]$year.AP
        AccruedCurrentLiabilitiesCashFlow = [decimal]$year.Accrued
    }
    [decimal]$workingCapitalInvestment = Get-WorkingCapitalInvestment $workingCapitalInputs
    [decimal]$otherReinvestment = [decimal]$year.Acquisitions + [decimal]$year.Groq
    Write-Output ("{0}: capex/purchased intangibles cash={1:N0}; working-capital investment={2:N0}; acquisitions+Groq={3:N0}" -f $year.Name, $capex, $workingCapitalInvestment, $otherReinvestment)
}

# FY2026 segment economics and disclosed customer concentration.
[decimal]$computeRevenue = 193479
[decimal]$computeOperatingIncome = 130141
[decimal]$graphicsRevenue = 22459
[decimal]$graphicsOperatingIncome = 9156
[decimal]$fy2026Revenue = 215938
[decimal]$dataCenterFy2026 = 193737
[decimal]$dataCenterFy2025 = 115186
Write-Output ("FY2026 Compute & Networking segment operating margin: {0:P2}" -f ($computeOperatingIncome / $computeRevenue))
Write-Output ("FY2026 Graphics segment operating margin: {0:P2}" -f ($graphicsOperatingIncome / $graphicsRevenue))
Write-Output ("FY2026 Compute & Networking share of revenue: {0:P2}" -f ($computeRevenue / $fy2026Revenue))
Write-Output ("FY2026 Data Center share of revenue: {0:P2}" -f ($dataCenterFy2026 / $fy2026Revenue))
Write-Output ("FY2026 Data Center revenue growth: {0:P2}" -f (($dataCenterFy2026 / $dataCenterFy2025) - [decimal]1))
Write-Output ("FY2026 unallocated operating costs: {0:N0}" -f (([decimal]139297) - ([decimal]130387)))
Write-Output ("FY2026 largest direct customer revenue at 22% (derived): {0:N0}" -f ($fy2026Revenue * [decimal]0.22))
Write-Output ("FY2026 second-largest direct customer revenue at 14% (derived): {0:N0}" -f ($fy2026Revenue * [decimal]0.14))

# Debt principal after the $1.0 billion FY2027 Q3 maturity was repaid.
$debtByMaturity = @{
    '2028' = [decimal]4750
    '2029' = [decimal]3500
    '2030' = [decimal]1500
    '2031' = [decimal]5250
    '2033' = [decimal]3500
    '2036' = [decimal]4000
    '2040' = [decimal]1000
    '2046' = [decimal]3000
    '2050' = [decimal]2000
    '2056' = [decimal]3500
    '2060' = [decimal]500
}
[decimal]$totalDebtPrincipal = 0
foreach ($amount in $debtByMaturity.Values) {
    $totalDebtPrincipal += [decimal]$amount
}
Write-Output ("Debt principal after Q3 FY2027 repayment: {0:N0}" -f $totalDebtPrincipal)

# Q3 FY2027 balance-sheet and commitment checks.
[decimal]$cash = 29089
[decimal]$marketableDebtSecurities = 24423
[decimal]$debtCarryingValue = 32371
[decimal]$marketableEquitySecurities = 44219
[decimal]$longTermPublicEquitySecurities = 4669
[decimal]$nonMarketableSecurities = 65528
[decimal]$netCashBeforeEquitySecurities = $cash + $marketableDebtSecurities - $debtCarryingValue
[decimal]$publicEquitySecurities = $marketableEquitySecurities + $longTermPublicEquitySecurities
Write-Output ("Net cash before equity securities: {0:N0}" -f $netCashBeforeEquitySecurities)
Write-Output ("Public equity securities including long-term lock-up amount: {0:N0}" -f $publicEquitySecurities)
Write-Output ("Public plus non-marketable equity securities: {0:N0}" -f ($publicEquitySecurities + $nonMarketableSecurities))

[decimal]$supplyCommitments = 390000
[decimal]$cloudCommitments = 28000
[decimal]$uncommencedLeaseCommitments = 74000
[decimal]$equityCommitments = 20000
[decimal]$capitalExpenditureCommitments = 6000
[decimal]$totalContractualCommitments = $supplyCommitments + $cloudCommitments + $uncommencedLeaseCommitments + $equityCommitments + $capitalExpenditureCommitments
[decimal]$neocloudContingentCommitments = 32000
[decimal]$guarantees = [decimal]3500 + [decimal]105000 + [decimal]9500
Write-Output ("Q3 FY2027 contractual commitments check: {0:N0}" -f $totalContractualCommitments)
Write-Output ("Q3 FY2027 additional contingent neocloud commitments: {0:N0}" -f $neocloudContingentCommitments)
Write-Output ("Q3 FY2027 gross guarantee exposure check: {0:N0}" -f $guarantees)
