$ErrorActionPreference = 'Stop'

# USD millions, except share counts in millions. Cash outlays are positive.
# NVIDIA FY26 Form 10-K, pp. 51 and 55. FY23 comes from FY25 Form 10-K, pp. 52 and 56.
# Working-capital inputs follow the six cash-flow lines in their reported order.
$fiscal2026 = @{
    Revenue = 215938; GrossProfit = 153463; OperatingIncome = 130387; NetIncome = 120067
    ResearchAndDevelopment = 18497; DepreciationAndAmortization = 2843; StockCompensation = 6386
    CapitalPurchases = 6042; CapitalPrincipal = 101; AcquisitionsAndOther = 1535
    GroqInvesting = 13000; GroqFinancing = 0; NetEquityGains = 8918; OperatingCashFlow = 102718
    DilutedWeightedShares = 24514
    WorkingCapital = @(-15399, -11324, 577, 3096, 5257, 1844)
}
$fiscal2025 = @{
    Revenue = 130497; GrossProfit = 97858; OperatingIncome = 81453; NetIncome = 72880
    ResearchAndDevelopment = 12914; DepreciationAndAmortization = 1864; StockCompensation = 4737
    CapitalPurchases = 3236; CapitalPrincipal = 129; AcquisitionsAndOther = 1007
    GroqInvesting = 0; GroqFinancing = 0; NetEquityGains = 1030; OperatingCashFlow = 64089
    DilutedWeightedShares = 24804
    WorkingCapital = @(-13063, -4781, -395, 3357, 4278, 1221)
}
$fiscal2024 = @{
    Revenue = 60922; GrossProfit = 44301; OperatingIncome = 32972; NetIncome = 29760
    ResearchAndDevelopment = 8675; DepreciationAndAmortization = 1508; StockCompensation = 3549
    CapitalPurchases = 1069; CapitalPrincipal = 74; AcquisitionsAndOther = 83
    GroqInvesting = 0; GroqFinancing = 0; NetEquityGains = 238; OperatingCashFlow = 28090
    DilutedWeightedShares = 24940
    WorkingCapital = @(-6172, -98, -1522, 1531, 2025, 514)
}
$fiscal2023 = @{
    Revenue = 26974; GrossProfit = 15356; OperatingIncome = 4224; NetIncome = 4368
    ResearchAndDevelopment = 7339; DepreciationAndAmortization = 1544; StockCompensation = 2709
    CapitalPurchases = 1833; CapitalPrincipal = 58; AcquisitionsAndOther = 49
    GroqInvesting = 0; GroqFinancing = 0; NetEquityGains = -45; OperatingCashFlow = 5641
    DilutedWeightedShares = 25070
    WorkingCapital = @(822, -2554, -1517, -551, 1341, 252)
}

# NVIDIA FY27 Q3 Form 8-K, Exhibit 99.3, pp. 1-4, for both nine-month periods.
$nineMonths2027 = @{
    Revenue = 293681; GrossProfit = 219976; OperatingIncome = 194791; NetIncome = 183297
    ResearchAndDevelopment = 20829; DepreciationAndAmortization = 3378; StockCompensation = 6042
    CapitalPurchases = 8856; CapitalPrincipal = 147; AcquisitionsAndOther = 3031
    GroqInvesting = 0; GroqFinancing = 2944; NetEquityGains = 25474; OperatingCashFlow = 122675
    WorkingCapital = @(-42642, -18352, -7846, 8550, 9666, 3867)
}
$nineMonths2026 = @{
    Revenue = 147811; GrossProfit = 102370; OperatingIncome = 86088; NetIncome = 77107
    ResearchAndDevelopment = 12985; DepreciationAndAmortization = 2031; StockCompensation = 4753
    CapitalPurchases = 4758; CapitalPrincipal = 97; AcquisitionsAndOther = 1370
    GroqInvesting = 0; GroqFinancing = 0; NetEquityGains = 3426; OperatingCashFlow = 66530
    WorkingCapital = @(-10325, -9703, 857, 2032, 4204, 1311)
}
$quarterDilutedWeightedShares = [decimal]24186

# FY26 Form 10-K, Note 16, and FY27 Q3 Supplemental Financial Information, pp. 2 and 5.
$compute2026 = [decimal]193479
$graphics2026 = [decimal]22459
$computeOperating2026 = [decimal]130141
$graphicsOperating2026 = [decimal]9156
$centralStockCompensation = [decimal]6386
$centralOperatingCosts = [decimal]1997
$centralAcquisitionCosts = [decimal]527
$quarterCash = [decimal]29089
$quarterMarketableDebt = [decimal]24423
$quarterConvertibleDebtInvestment = [decimal]3471
$quarterDebtCarryingAmount = [decimal]32371

# FY27 Q2 Form 10-Q, Note 9, rolled forward by the Q3 repayment in Exhibit 99.3, p. 4.
$notesMaturing = [ordered]@{
    '2028' = @(3500, 1250); '2029' = @(3500); '2030' = @(1500); '2031' = @(4000, 1250)
    '2033' = @(3500); '2036' = @(4000); '2040' = @(1000); '2046' = @(3000)
    '2050' = @(2000); '2056' = @(3500); '2060' = @(500)
}

function Get-DecimalSum($values) {
    [decimal]$sum = 0
    foreach ($value in $values) {
        $sum += [decimal]$value
    }
    $sum
}

if ((Get-DecimalSum @(100.10, -0.20, 0.30)) -ne [decimal]100.20) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal arithmetic check passed.'

$lines = @(
    'Revenue', 'GrossProfit', 'OperatingIncome', 'NetIncome', 'ResearchAndDevelopment',
    'DepreciationAndAmortization', 'StockCompensation', 'CapitalPurchases', 'CapitalPrincipal',
    'AcquisitionsAndOther', 'GroqInvesting', 'GroqFinancing', 'NetEquityGains', 'OperatingCashFlow'
)
$trailing = @{}
foreach ($line in $lines) {
    $trailing[$line] = [decimal]$fiscal2026[$line] + [decimal]$nineMonths2027[$line] - [decimal]$nineMonths2026[$line]
}
$trailing.WorkingCapital = for ($index = 0; $index -lt $fiscal2026.WorkingCapital.Count; $index++) {
    [decimal]$fiscal2026.WorkingCapital[$index] + [decimal]$nineMonths2027.WorkingCapital[$index] - [decimal]$nineMonths2026.WorkingCapital[$index]
}

Write-Output 'Line | TTM | FY26 | FY25 | FY24 | FY23 | 9M FY27 | 9M FY26'
foreach ($line in $lines) {
    '{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7}' -f $line, $trailing[$line], $fiscal2026[$line], $fiscal2025[$line], $fiscal2024[$line], $fiscal2023[$line], $nineMonths2027[$line], $nineMonths2026[$line]
}
foreach ($period in @($trailing, $fiscal2026, $fiscal2025, $fiscal2024, $fiscal2023, $nineMonths2027, $nineMonths2026)) {
    $workingCapital = -(Get-DecimalSum $period.WorkingCapital[0..4])
    $operatingBalances = -(Get-DecimalSum $period.WorkingCapital)
    $capex = [decimal]$period.CapitalPurchases + [decimal]$period.CapitalPrincipal
    $cashFlowAfterCapex = [decimal]$period.OperatingCashFlow - $capex
    $grossMargin = [decimal]$period.GrossProfit / [decimal]$period.Revenue
    $operatingMargin = [decimal]$period.OperatingIncome / [decimal]$period.Revenue
    '{0} revenue: WC {1}, all operating balances {2}, capex inclusive of principal {3}, OCF less capex {4}, gross margin {5:P2}, operating margin {6:P2}' -f $period.Revenue, $workingCapital, $operatingBalances, $capex, $cashFlowAfterCapex, $grossMargin, $operatingMargin
}
'TTM working-capital cash-flow components as reported: {0}' -f ($trailing.WorkingCapital -join ', ')
'TTM cash paid to Groq across investing and financing: {0}' -f ($trailing.GroqInvesting + $trailing.GroqFinancing)

$unallocatedCosts = $centralStockCompensation + $centralOperatingCosts + $centralAcquisitionCosts
if (($compute2026 + $graphics2026 -ne $fiscal2026.Revenue) -or
    ($computeOperating2026 + $graphicsOperating2026 - $unallocatedCosts -ne $fiscal2026.OperatingIncome)) {
    throw 'FY26 segment reconciliation failed.'
}
'FY26 unallocated costs {0}; Compute & Networking operating margin {1:P2}; Graphics operating margin {2:P2}' -f $unallocatedCosts, ($computeOperating2026 / $compute2026), ($graphicsOperating2026 / $graphics2026)
'Q3 diluted weighted-average shares {0}' -f $quarterDilutedWeightedShares
'FY26 / FY25 / FY24 / FY23 annual diluted weighted-average shares {0} / {1} / {2} / {3}' -f $fiscal2026.DilutedWeightedShares, $fiscal2025.DilutedWeightedShares, $fiscal2024.DilutedWeightedShares, $fiscal2023.DilutedWeightedShares
'Q3 cash + marketable debt securities {0}; less debt carrying amount {1}; also excluding equity-linked debt investment {2}' -f ($quarterCash + $quarterMarketableDebt), ($quarterCash + $quarterMarketableDebt - $quarterDebtCarryingAmount), ($quarterCash + $quarterMarketableDebt - $quarterConvertibleDebtInvestment - $quarterDebtCarryingAmount)
$principalOutstanding = [decimal]0
foreach ($year in $notesMaturing.Keys) {
    $principal = Get-DecimalSum $notesMaturing[$year]
    $principalOutstanding += $principal
    'Debt principal due {0}: {1}' -f $year, $principal
}
'Q3 total debt principal due: {0}' -f $principalOutstanding
