# Intellia Therapeutics (NTLA) research-stage baseline calculations
# Dollar inputs are USD millions unless the variable name says otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Arithmetic sanity check required before relying on calculated outputs.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) {
    throw "Decimal arithmetic check failed."
}

# Fiscal-year income statement and cash-flow inputs from the 2025 Form 10-K.
$fy2025 = [ordered]@{
    Revenue = [decimal]67.671
    ResearchAndDevelopment = [decimal]388.861
    GeneralAndAdministrative = [decimal]119.800
    OperatingIncome = [decimal]-440.990
    NetIncome = [decimal]-412.694
    DepreciationAndAmortization = [decimal]9.767
    StockBasedCompensation = [decimal]80.219
    CapitalExpenditures = [decimal]1.129
    CashFromOperations = [decimal]-394.736
    # Cash-flow statement changes: receivables, prepaids, other assets,
    # accounts payable, accrued liabilities, and deferred revenue.
    WorkingCapitalCashEffect = [decimal]-51.887
}

$fy2024 = [ordered]@{
    Revenue = [decimal]57.877
    ResearchAndDevelopment = [decimal]466.311
    GeneralAndAdministrative = [decimal]125.829
    OperatingIncome = [decimal]-534.263
    NetIncome = [decimal]-519.021
    DepreciationAndAmortization = [decimal]10.285
    StockBasedCompensation = [decimal]154.273
    CapitalExpenditures = [decimal]5.778
    CashFromOperations = [decimal]-348.880
    WorkingCapitalCashEffect = [decimal]8.381
}

$fy2023 = [ordered]@{
    Revenue = [decimal]36.275
    ResearchAndDevelopment = [decimal]435.069
    GeneralAndAdministrative = [decimal]116.497
    OperatingIncome = [decimal]-515.291
    NetIncome = [decimal]-481.192
    DepreciationAndAmortization = [decimal]8.976
    StockBasedCompensation = [decimal]134.050
    CapitalExpenditures = [decimal]13.985
    CashFromOperations = [decimal]-394.086
    WorkingCapitalCashEffect = [decimal]-54.795
}

# Nine-month inputs from the September 30, 2026 Form 10-Q.
$nineMonths2026 = [ordered]@{
    Revenue = [decimal]29.870
    ResearchAndDevelopment = [decimal]246.678
    GeneralAndAdministrative = [decimal]118.809
    OperatingIncome = [decimal]-335.617
    NetIncome = [decimal]-330.350
    DepreciationAndAmortization = [decimal]6.207
    StockBasedCompensation = [decimal]45.950
    CapitalExpenditures = [decimal]2.776
    CashFromOperations = [decimal]-285.889
    WorkingCapitalCashEffect = [decimal]-28.275
    ChangeInFairValueOfInvestments = [decimal]-10.961
}

$nineMonths2025 = [ordered]@{
    Revenue = [decimal]44.654
    ResearchAndDevelopment = [decimal]300.209
    GeneralAndAdministrative = [decimal]86.725
    OperatingIncome = [decimal]-342.280
    NetIncome = [decimal]-316.908
    DepreciationAndAmortization = [decimal]7.387
    StockBasedCompensation = [decimal]63.480
    CapitalExpenditures = [decimal]1.003
    CashFromOperations = [decimal]-325.451
    WorkingCapitalCashEffect = [decimal]-48.723
    ChangeInFairValueOfInvestments = [decimal]2.653
}

# Balance-sheet and share-count inputs.
$cash = [decimal]156.098
$currentMarketableSecurities = [decimal]318.012
$noncurrentMarketableSecurities = [decimal]140.697
$debtCarryingValue = [decimal]73.731
$basicSharesOctober30 = [decimal]140.358512
$restrictedStockUnitsSeptember30 = [decimal]6.298156
$optionsSeptember30 = [decimal]5.700490

# Identified normalization inputs.
$sparingVisionTerminationRevenue = [decimal]9.000
$fy2025RestructuringCharge = [decimal]6.500
$fy2025AcceleratedLeaseAndImpairment = [decimal]6.156
$nineMonths2025AcceleratedLeaseAndImpairment = [decimal]2.521
$fy2025InvestmentFairValueExpense = [decimal]0.899
$fy2025CashPortfolioPrioritizationPayments = [decimal]65.000
$fy2024AvenCellNoncashRevenue = [decimal]20.967
$fy2024InvestmentFairValueExpense = [decimal]32.565

function Get-Ttm([decimal]$fullYear, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $fullYear + $currentNineMonths - $priorNineMonths
}

$ttm = [ordered]@{}
foreach ($line in @(
    'Revenue',
    'ResearchAndDevelopment',
    'GeneralAndAdministrative',
    'OperatingIncome',
    'NetIncome',
    'DepreciationAndAmortization',
    'StockBasedCompensation',
    'CapitalExpenditures',
    'CashFromOperations',
    'WorkingCapitalCashEffect'
)) {
    $ttm[$line] = Get-Ttm $fy2025[$line] $nineMonths2026[$line] $nineMonths2025[$line]
}

# Investment means an increase in operating working capital; reverse the cash-flow sign.
$ttmWorkingCapitalInvestment = -$ttm.WorkingCapitalCashEffect
$fy2025WorkingCapitalInvestment = -$fy2025.WorkingCapitalCashEffect
$fy2024WorkingCapitalInvestment = -$fy2024.WorkingCapitalCashEffect
$fy2023WorkingCapitalInvestment = -$fy2023.WorkingCapitalCashEffect

$ttmFreeCashFlow = $ttm.CashFromOperations - $ttm.CapitalExpenditures
$cashAndMarketableSecurities = $cash + $currentMarketableSecurities + $noncurrentMarketableSecurities
$netCashBeforeLeaseLiabilities = $cashAndMarketableSecurities - $debtCarryingValue
$restrictedStockAdjustedShares = $basicSharesOctober30 + $restrictedStockUnitsSeptember30
$grossFullyDilutedShares = $restrictedStockAdjustedShares + $optionsSeptember30

# TTM contains Q4 2025 but excludes the first nine months of 2025.
$ttmAcceleratedLeaseAndImpairment = $fy2025AcceleratedLeaseAndImpairment - $nineMonths2025AcceleratedLeaseAndImpairment
$ttmInvestmentFairValueExpense = $fy2025InvestmentFairValueExpense + (-$nineMonths2026.ChangeInFairValueOfInvestments) + $nineMonths2025.ChangeInFairValueOfInvestments
$ttmNormalizedRevenue = $ttm.Revenue - $sparingVisionTerminationRevenue
$ttmNormalizedOperatingIncome = $ttm.OperatingIncome - $sparingVisionTerminationRevenue + $ttmAcceleratedLeaseAndImpairment
$ttmNormalizedNetIncome = $ttm.NetIncome - $sparingVisionTerminationRevenue + $ttmAcceleratedLeaseAndImpairment + $ttmInvestmentFairValueExpense

$fy2025NormalizedOperatingIncome = $fy2025.OperatingIncome - $sparingVisionTerminationRevenue + $fy2025RestructuringCharge + $fy2025AcceleratedLeaseAndImpairment
$fy2025NormalizedNetIncome = $fy2025.NetIncome - $sparingVisionTerminationRevenue + $fy2025RestructuringCharge + $fy2025AcceleratedLeaseAndImpairment + $fy2025InvestmentFairValueExpense
$fy2025CashFromOperationsBeforeIdentifiedOneOffCashPayments = $fy2025.CashFromOperations + $fy2025CashPortfolioPrioritizationPayments
$fy2025FreeCashFlowBeforeIdentifiedOneOffCashPayments = $fy2025CashFromOperationsBeforeIdentifiedOneOffCashPayments - $fy2025.CapitalExpenditures
$fy2024NormalizedOperatingIncome = $fy2024.OperatingIncome - $fy2024AvenCellNoncashRevenue
$fy2024NormalizedNetIncome = $fy2024.NetIncome - $fy2024AvenCellNoncashRevenue + $fy2024InvestmentFairValueExpense

function Show-Line([string]$label, [decimal]$value) {
    '{0,-58} {1,12:N3}' -f $label, $value
}

"Decimal arithmetic test (2 + 3)                              $known"
''
'TTM bridge: FY2025 + 9M2026 - 9M2025 (USD millions)'
foreach ($line in $ttm.Keys) {
    Show-Line $line $ttm[$line]
}
Show-Line 'Working-capital investment (sign-reversed cash effect)' $ttmWorkingCapitalInvestment
Show-Line 'Free cash flow (CFO less capex)' $ttmFreeCashFlow
''
'Fiscal-year working-capital investment (USD millions)'
Show-Line 'FY2025' $fy2025WorkingCapitalInvestment
Show-Line 'FY2024' $fy2024WorkingCapitalInvestment
Show-Line 'FY2023' $fy2023WorkingCapitalInvestment
''
'Liquidity and share-count bridges'
Show-Line 'Cash and marketable securities, September 30, 2026' $cashAndMarketableSecurities
Show-Line 'Net cash before operating-lease liabilities' $netCashBeforeLeaseLiabilities
Show-Line 'Basic shares outstanding, October 30, 2026 (millions)' $basicSharesOctober30
Show-Line 'Basic plus September 30 RSUs (millions)' $restrictedStockAdjustedShares
Show-Line 'Gross shares including all September 30 options (millions)' $grossFullyDilutedShares
''
'Judgmental normalization bridges (USD millions)'
Show-Line 'TTM normalized revenue' $ttmNormalizedRevenue
Show-Line 'TTM normalized operating income' $ttmNormalizedOperatingIncome
Show-Line 'TTM normalized net income' $ttmNormalizedNetIncome
Show-Line 'FY2025 normalized operating income' $fy2025NormalizedOperatingIncome
Show-Line 'FY2025 normalized net income' $fy2025NormalizedNetIncome
Show-Line 'FY2025 CFO before identified one-off cash payments' $fy2025CashFromOperationsBeforeIdentifiedOneOffCashPayments
Show-Line 'FY2025 FCF before identified one-off cash payments' $fy2025FreeCashFlowBeforeIdentifiedOneOffCashPayments
Show-Line 'FY2024 normalized operating income' $fy2024NormalizedOperatingIncome
Show-Line 'FY2024 normalized net income' $fy2024NormalizedNetIncome
