Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Walmart Inc. research-stage calculations. All financial inputs are USD millions
# except shares (millions), store counts, square feet (millions), and per-share data.
# Sources: Walmart FY2026 Form 10-K; Q3 FY2027 earnings release furnished on Form 8-K;
# Q2 FY2027 Form 10-Q. Inputs are kept here so later stages can revise them.

[decimal]$fy26Revenue = 713163
[decimal]$fy25Revenue = 680985
[decimal]$fy24Revenue = 648125
[decimal]$nineMonthFy27Revenue = 554523
[decimal]$nineMonthFy26Revenue = 522507

[decimal]$fy26OperatingIncome = 29825
[decimal]$fy25OperatingIncome = 29348
[decimal]$fy24OperatingIncome = 27012
[decimal]$nineMonthFy27OperatingIncome = 24646
[decimal]$nineMonthFy26OperatingIncome = 21117

[decimal]$fy26NetIncomeAttributable = 21893
[decimal]$fy25NetIncomeAttributable = 19436
[decimal]$fy24NetIncomeAttributable = 15511
[decimal]$nineMonthFy27NetIncomeAttributable = 16641
[decimal]$nineMonthFy26NetIncomeAttributable = 17656

[decimal]$fy26ConsolidatedNetIncome = 22270
[decimal]$nineMonthFy27ConsolidatedNetIncome = 17114
[decimal]$nineMonthFy26ConsolidatedNetIncome = 17878

[decimal]$fy26DepreciationAmortization = 14203
[decimal]$fy25DepreciationAmortization = 12973
[decimal]$fy24DepreciationAmortization = 11853
[decimal]$nineMonthFy27DepreciationAmortization = 11763
[decimal]$nineMonthFy26DepreciationAmortization = 10462

[decimal]$fy26CapitalExpenditures = 26642
[decimal]$fy25CapitalExpenditures = 23783
[decimal]$fy24CapitalExpenditures = 20606
[decimal]$nineMonthFy27CapitalExpenditures = 22621
[decimal]$nineMonthFy26CapitalExpenditures = 18627

[decimal]$fy26CashFromOperations = 41565
[decimal]$nineMonthFy27CashFromOperations = 29436
[decimal]$nineMonthFy26CashFromOperations = 27452

[decimal]$fy26Acquisitions = 53
[decimal]$fy25Acquisitions = 1896
[decimal]$fy24Acquisitions = 9
[decimal]$nineMonthFy27Acquisitions = 998
[decimal]$nineMonthFy26Acquisitions = 44

# Cash-flow-statement working-capital effects: receivables, inventory, accounts payable,
# accrued liabilities, and accrued income taxes. Positive cash effect means a release.
[decimal[]]$fy26WorkingCapitalEffects = @(-1136, -1443, 1611, 1607, 113)
[decimal[]]$fy25WorkingCapitalEffects = @(-1106, -2755, 3228, 379, 435)
[decimal[]]$fy24WorkingCapitalEffects = @(-797, 2017, 2515, -1324, -468)
[decimal[]]$nineMonthFy27WorkingCapitalEffects = @(-1749, -11898, 8842, 1179, -283)
[decimal[]]$nineMonthFy26WorkingCapitalEffects = @(-2128, -8221, 7277, 894, 127)

[decimal]$fy26ShareBasedCompensation = 3603
[decimal]$fy25ShareBasedCompensation = 2769
[decimal]$fy24ShareBasedCompensation = 2093

# Latest reported balance sheet, October 31, 2026.
[decimal]$shortTermBorrowings = 12277
[decimal]$longTermDebtDueWithinOneYear = 3221
[decimal]$financeLeasesDueWithinOneYear = 893
[decimal]$longTermDebt = 41962
[decimal]$longTermFinanceLeases = 5939
[decimal]$cashAndEquivalents = 13432
[decimal]$operatingLeasesDueWithinOneYear = 1734
[decimal]$longTermOperatingLeases = 15126

# FY2026 segment inputs and physical portfolio averages.
[decimal]$usRevenue = 485599
[decimal]$usOperatingIncome = 25158
[decimal]$usUnitsFy26 = 4611
[decimal]$usUnitsFy25 = 4605
[decimal]$usSquareFeetFy26 = 699
[decimal]$usSquareFeetFy25 = 698
[decimal]$usNetSales = 482975

[decimal]$internationalRevenue = 131988
[decimal]$internationalOperatingIncome = 5103
[decimal]$internationalUnitsFy26 = 5743
[decimal]$internationalUnitsFy25 = 5566
[decimal]$internationalSquareFeetFy26 = 278
[decimal]$internationalSquareFeetFy25 = 274
[decimal]$internationalNetSales = 130423

[decimal]$samsRevenue = 95540
[decimal]$samsOperatingIncome = 2442
[decimal]$samsUnitsFy26 = 601
[decimal]$samsUnitsFy25 = 600
[decimal]$samsSquareFeetFy26 = 81
[decimal]$samsSquareFeetFy25 = 80
[decimal]$samsNetSales = 93003

[decimal]$usGrocerySales = 285482
[decimal]$usGeneralMerchandiseSales = 115060
[decimal]$usHealthWellnessSales = 69547
[decimal]$samsGrocerySales = 64706
[decimal]$internationalMexicoCentralAmericaSales = 52492
[decimal]$internationalChinaSales = 24623
[decimal]$internationalCanadaSales = 23724

# Other gains and losses are presented with gains as negative expense.
[decimal]$fy26OtherGainsLosses = -2075
[decimal]$nineMonthFy27OtherGainsLosses = 1266
[decimal]$nineMonthFy26OtherGainsLosses = -4192

[decimal]$latestDilutedWeightedAverageShares = 7952
[decimal]$latestExactSharesOutstanding = 7933.746241

function Sum-Decimal([decimal[]]$Values) {
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Average-Decimal([decimal]$First, [decimal]$Second) {
    return ($First + $Second) / [decimal]2
}

function Show-Money([string]$Label, [decimal]$Value) {
    '{0,-54} {1,15:N3}' -f $Label, $Value
}

# Small known calculation required by the common policy.
[decimal]$knownCalculation = [decimal]2 + [decimal]2
if ($knownCalculation -ne [decimal]4) { throw 'Decimal arithmetic check failed.' }
"Decimal arithmetic check (2 + 2): $knownCalculation"
''

[decimal]$ttmRevenue = $fy26Revenue + $nineMonthFy27Revenue - $nineMonthFy26Revenue
[decimal]$ttmOperatingIncome = $fy26OperatingIncome + $nineMonthFy27OperatingIncome - $nineMonthFy26OperatingIncome
[decimal]$ttmNetIncomeAttributable = $fy26NetIncomeAttributable + $nineMonthFy27NetIncomeAttributable - $nineMonthFy26NetIncomeAttributable
[decimal]$ttmConsolidatedNetIncome = $fy26ConsolidatedNetIncome + $nineMonthFy27ConsolidatedNetIncome - $nineMonthFy26ConsolidatedNetIncome
[decimal]$ttmDepreciationAmortization = $fy26DepreciationAmortization + $nineMonthFy27DepreciationAmortization - $nineMonthFy26DepreciationAmortization
[decimal]$ttmCapitalExpenditures = $fy26CapitalExpenditures + $nineMonthFy27CapitalExpenditures - $nineMonthFy26CapitalExpenditures
[decimal]$ttmCashFromOperations = $fy26CashFromOperations + $nineMonthFy27CashFromOperations - $nineMonthFy26CashFromOperations
[decimal]$ttmAcquisitions = $fy26Acquisitions + $nineMonthFy27Acquisitions - $nineMonthFy26Acquisitions

[decimal]$fy26WorkingCapitalCashEffect = Sum-Decimal $fy26WorkingCapitalEffects
[decimal]$fy25WorkingCapitalCashEffect = Sum-Decimal $fy25WorkingCapitalEffects
[decimal]$fy24WorkingCapitalCashEffect = Sum-Decimal $fy24WorkingCapitalEffects
[decimal]$nineMonthFy27WorkingCapitalCashEffect = Sum-Decimal $nineMonthFy27WorkingCapitalEffects
[decimal]$nineMonthFy26WorkingCapitalCashEffect = Sum-Decimal $nineMonthFy26WorkingCapitalEffects
[decimal]$ttmWorkingCapitalCashEffect = $fy26WorkingCapitalCashEffect + $nineMonthFy27WorkingCapitalCashEffect - $nineMonthFy26WorkingCapitalCashEffect

# Investment is the sign-reversed cash effect: a positive number is a use of cash.
[decimal]$ttmWorkingCapitalInvestment = -$ttmWorkingCapitalCashEffect
[decimal]$fy26WorkingCapitalInvestment = -$fy26WorkingCapitalCashEffect
[decimal]$fy25WorkingCapitalInvestment = -$fy25WorkingCapitalCashEffect
[decimal]$fy24WorkingCapitalInvestment = -$fy24WorkingCapitalCashEffect

[decimal]$ttmFreeCashFlow = $ttmCashFromOperations - $ttmCapitalExpenditures
[decimal]$ttmFreeCashFlowAfterAcquisitions = $ttmFreeCashFlow - $ttmAcquisitions
[decimal]$ttmOperatingMargin = $ttmOperatingIncome / $ttmRevenue
[decimal]$ttmCapexToDepreciation = $ttmCapitalExpenditures / $ttmDepreciationAmortization
[decimal]$ttmOtherGainsLosses = $fy26OtherGainsLosses + $nineMonthFy27OtherGainsLosses - $nineMonthFy26OtherGainsLosses

[decimal]$totalDebt = $shortTermBorrowings + $longTermDebtDueWithinOneYear + $financeLeasesDueWithinOneYear + $longTermDebt + $longTermFinanceLeases
[decimal]$netDebt = $totalDebt - $cashAndEquivalents
[decimal]$operatingLeaseLiabilities = $operatingLeasesDueWithinOneYear + $longTermOperatingLeases
[decimal]$leaseAdjustedNetDebt = $netDebt + $operatingLeaseLiabilities

[decimal]$averageUsUnits = Average-Decimal $usUnitsFy26 $usUnitsFy25
[decimal]$averageInternationalUnits = Average-Decimal $internationalUnitsFy26 $internationalUnitsFy25
[decimal]$averageSamsUnits = Average-Decimal $samsUnitsFy26 $samsUnitsFy25
[decimal]$averageUsSquareFeet = Average-Decimal $usSquareFeetFy26 $usSquareFeetFy25
[decimal]$averageInternationalSquareFeet = Average-Decimal $internationalSquareFeetFy26 $internationalSquareFeetFy25
[decimal]$averageSamsSquareFeet = Average-Decimal $samsSquareFeetFy26 $samsSquareFeetFy25

'TTM bridge and reinvestment (USD millions)'
Show-Money 'Revenue' $ttmRevenue
Show-Money 'Operating income' $ttmOperatingIncome
Show-Money 'Net income attributable to Walmart' $ttmNetIncomeAttributable
Show-Money 'Consolidated net income' $ttmConsolidatedNetIncome
Show-Money 'Depreciation and amortization' $ttmDepreciationAmortization
Show-Money 'Capital expenditures' $ttmCapitalExpenditures
Show-Money 'Cash from operations' $ttmCashFromOperations
Show-Money 'Working-capital investment' $ttmWorkingCapitalInvestment
Show-Money 'Cash acquisitions' $ttmAcquisitions
Show-Money 'Free cash flow (CFO less capex)' $ttmFreeCashFlow
Show-Money 'Free cash flow after cash acquisitions' $ttmFreeCashFlowAfterAcquisitions
'Operating margin                                      {0,15:P3}' -f $ttmOperatingMargin
'Capex / D&A                                           {0,15:N3}x' -f $ttmCapexToDepreciation
Show-Money 'Other gains and losses (positive is a loss)' $ttmOtherGainsLosses
''

'Annual working-capital investment and SBC (USD millions)'
Show-Money 'FY2026 working-capital investment' $fy26WorkingCapitalInvestment
Show-Money 'FY2025 working-capital investment' $fy25WorkingCapitalInvestment
Show-Money 'FY2024 working-capital investment' $fy24WorkingCapitalInvestment
Show-Money 'FY2026 share-based compensation' $fy26ShareBasedCompensation
Show-Money 'FY2025 share-based compensation' $fy25ShareBasedCompensation
Show-Money 'FY2024 share-based compensation' $fy24ShareBasedCompensation
''

'Latest debt snapshot (USD millions)'
Show-Money 'Total debt including finance leases' $totalDebt
Show-Money 'Cash and equivalents' $cashAndEquivalents
Show-Money 'Net debt' $netDebt
Show-Money 'Operating-lease liabilities' $operatingLeaseLiabilities
Show-Money 'Net debt including operating leases' $leaseAdjustedNetDebt
''

'FY2026 segment operating proxies'
'{0,-20} {1,15} {2,15} {3,15} {4,15} {5,15}' -f 'Segment','Revenue/unit','Cost/unit','OI/unit','OI margin','Net sales/sq ft'
'{0,-20} {1,15:N3} {2,15:N3} {3,15:N3} {4,15:P3} {5,15:N2}' -f 'Walmart U.S.',($usRevenue/$averageUsUnits),(($usRevenue-$usOperatingIncome)/$averageUsUnits),($usOperatingIncome/$averageUsUnits),($usOperatingIncome/$usRevenue),($usNetSales/$averageUsSquareFeet)
'{0,-20} {1,15:N3} {2,15:N3} {3,15:N3} {4,15:P3} {5,15:N2}' -f 'International',($internationalRevenue/$averageInternationalUnits),(($internationalRevenue-$internationalOperatingIncome)/$averageInternationalUnits),($internationalOperatingIncome/$averageInternationalUnits),($internationalOperatingIncome/$internationalRevenue),($internationalNetSales/$averageInternationalSquareFeet)
'{0,-20} {1,15:N3} {2,15:N3} {3,15:N3} {4,15:P3} {5,15:N2}' -f "Sam's Club",($samsRevenue/$averageSamsUnits),(($samsRevenue-$samsOperatingIncome)/$averageSamsUnits),($samsOperatingIncome/$averageSamsUnits),($samsOperatingIncome/$samsRevenue),($samsNetSales/$averageSamsSquareFeet)
''

'FY2026 sales-mix references'
'Walmart U.S. grocery / net sales                      {0,15:P3}' -f ($usGrocerySales/$usNetSales)
'Walmart U.S. general merchandise / net sales          {0,15:P3}' -f ($usGeneralMerchandiseSales/$usNetSales)
'Walmart U.S. health and wellness / net sales          {0,15:P3}' -f ($usHealthWellnessSales/$usNetSales)
"Sam's Club grocery / net sales                        {0,15:P3}" -f ($samsGrocerySales/$samsNetSales)
'International Mexico and Central America / net sales  {0,15:P3}' -f ($internationalMexicoCentralAmericaSales/$internationalNetSales)
'International China / net sales                       {0,15:P3}' -f ($internationalChinaSales/$internationalNetSales)
'International Canada / net sales                      {0,15:P3}' -f ($internationalCanadaSales/$internationalNetSales)
''

'Share-count references (millions)'
Show-Money 'Q3 FY2027 diluted weighted-average shares' $latestDilutedWeightedAverageShares
Show-Money 'Exact shares outstanding on August 26, 2026' $latestExactSharesOutstanding
