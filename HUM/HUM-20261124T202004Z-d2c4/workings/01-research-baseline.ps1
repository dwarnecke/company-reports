# Humana research-stage financial baseline.
# All monetary inputs are USD millions unless otherwise stated.
# TTM = FY 2025 + nine months ended September 30, 2026 - nine months ended September 30, 2025.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the run policy.
[decimal]$knownA = 0.10
[decimal]$knownB = 0.20
[decimal]$knownExpected = 0.30
if (($knownA + $knownB) -ne $knownExpected) {
    throw 'Decimal arithmetic check failed.'
}

# Income-statement inputs.
[decimal]$fy2025Revenue = 129664
[decimal]$nineMonth2026Revenue = 121670
[decimal]$nineMonth2025Revenue = 97149

[decimal]$fy2025OperatingIncome = 2704
[decimal]$nineMonth2026OperatingIncome = 3189
[decimal]$nineMonth2025OperatingIncome = 3512

[decimal]$fy2025NetIncomeAttributable = 1188
[decimal]$nineMonth2026NetIncomeAttributable = 2042
[decimal]$nineMonth2025NetIncomeAttributable = 1984

# Cash-flow D&A is used because it captures depreciation classified in benefits expense as well as
# the D&A line shown separately in the income statement.
[decimal]$fy2025Depreciation = 773
[decimal]$fy2025Amortization = 51
[decimal]$nineMonth2026Depreciation = 540
[decimal]$nineMonth2026Amortization = 29
[decimal]$nineMonth2025Depreciation = 587
[decimal]$nineMonth2025Amortization = 43

# Capex is gross purchases of property and equipment. The interim filing labels its line "net".
[decimal]$fy2025Capex = 546
[decimal]$nineMonth2026Capex = 390
[decimal]$nineMonth2025Capex = 344

[decimal]$fy2025StockCompensation = 241
[decimal]$nineMonth2026StockCompensation = 183
[decimal]$nineMonth2025StockCompensation = 193

[decimal]$fy2025Acquisitions = 81
[decimal]$nineMonth2026Acquisitions = 1007
[decimal]$nineMonth2025Acquisitions = 5

[decimal]$fy2025OperatingCashFlow = 921
[decimal]$nineMonth2026OperatingCashFlow = 5383
[decimal]$nineMonth2025OperatingCashFlow = 2573

# Working-capital cash effects from the cash-flow statement.
# Positive values below are sources of cash; the reported "investment" result reverses the sign,
# so a positive result means cash was absorbed and a negative result means working capital released cash.
[decimal[]]$fy2025WorkingCapitalCashEffects = @(-570, -2173, -472, 1322, 96, 0)
[decimal[]]$nineMonth2026WorkingCapitalCashEffects = @(439, -1274, 3160, 221, -86, 17)
[decimal[]]$nineMonth2025WorkingCapitalCashEffects = @(16, -1374, -351, 1317, 5, 27)

# Company-identified pretax adjusting items; favorable valuation gains are negative adjustments.
[decimal]$fy2025IdentifiedAdjustments = 1297
[decimal]$nineMonth2026IdentifiedAdjustments = 22
[decimal]$nineMonth2025IdentifiedAdjustments = 890

# Favorable prior-period medical claims development is disclosed separately because it can
# materially affect reported medical-cost ratios, but it is not treated as a one-off adjustment.
[decimal]$fy2025FavorablePriorPeriodClaimsDevelopment = 1000
[decimal]$nineMonth2026FavorablePriorPeriodClaimsDevelopment = 509
[decimal]$nineMonth2025FavorablePriorPeriodClaimsDevelopment = 913

# Latest balance-sheet and share inputs.
[decimal]$september2026ShortTermDebt = 949
[decimal]$september2026LongTermDebt = 11555
[decimal]$september2026SharesOutstandingMillions = 120.103250
[decimal]$q3_2026DilutedWeightedSharesMillions = 121.828

# September 30, 2026 debt carrying values grouped by contractual maturity year.
# Years with multiple notes are added from the individual carrying values disclosed in Note 12.
$debtByMaturity = [ordered]@{
    '2027' = [decimal](520 + 429)
    '2028' = [decimal](492 + 497)
    '2029' = [decimal](526 + 338)
    '2030' = [decimal]498
    '2031' = [decimal]1458
    '2032' = [decimal]485
    '2033' = [decimal]707
    '2034' = [decimal]774
    '2035' = [decimal]693
    '2038' = [decimal]240
    '2042' = [decimal]343
    '2044' = [decimal]652
    '2047' = [decimal]362
    '2049' = [decimal]478
    '2053' = [decimal]672
    '2054' = [decimal]911
    '2055' = [decimal]443
    '2056' = [decimal]986
}

# Segment and market inputs used for the operating ratios discussed in the research note.
[decimal]$fy2025CenterWellRevenue = 22473
[decimal]$fy2025CenterWellOperatingIncome = 1339
[decimal]$fy2025CenterWellIntersegmentRevenue = 17657
[decimal]$fy2024CenterWellRevenue = 19936
[decimal]$fy2024CenterWellOperatingIncome = 1329
[decimal]$nineMonth2026CenterWellRevenue = 20047
[decimal]$nineMonth2026CenterWellOperatingIncome = 998
[decimal]$nineMonth2026CenterWellIntersegmentRevenue = 15167
[decimal]$nineMonth2025CenterWellRevenue = 16511
[decimal]$nineMonth2025CenterWellOperatingIncome = 1041
[decimal]$december2025HumanaMaMembersMillions = 5.8177
[decimal]$july2025IndustryMaMembersMillions = 34.9

function Get-Ttm([decimal]$fiscalYear, [decimal]$currentInterim, [decimal]$priorInterim) {
    return $fiscalYear + $currentInterim - $priorInterim
}

function Get-DecimalSum([decimal[]]$values) {
    [decimal]$sum = 0
    foreach ($value in $values) {
        $sum += $value
    }
    return $sum
}

function Get-Percent([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) {
        throw 'Percent denominator must not be zero.'
    }
    return ($numerator / $denominator) * 100
}

[decimal]$fy2025DandA = $fy2025Depreciation + $fy2025Amortization
[decimal]$nineMonth2026DandA = $nineMonth2026Depreciation + $nineMonth2026Amortization
[decimal]$nineMonth2025DandA = $nineMonth2025Depreciation + $nineMonth2025Amortization

[decimal]$maturityCarryingValueTotal = 0
foreach ($maturityValue in $debtByMaturity.Values) {
    $maturityCarryingValueTotal += $maturityValue
}
if ($maturityCarryingValueTotal -ne ($september2026ShortTermDebt + $september2026LongTermDebt)) {
    throw 'Debt maturity carrying values do not reconcile to the balance sheet.'
}

[decimal]$fy2025WorkingCapitalInvestment = -(Get-DecimalSum $fy2025WorkingCapitalCashEffects)
[decimal]$nineMonth2026WorkingCapitalInvestment = -(Get-DecimalSum $nineMonth2026WorkingCapitalCashEffects)
[decimal]$nineMonth2025WorkingCapitalInvestment = -(Get-DecimalSum $nineMonth2025WorkingCapitalCashEffects)

$results = [ordered]@{
    Revenue = Get-Ttm $fy2025Revenue $nineMonth2026Revenue $nineMonth2025Revenue
    OperatingIncome = Get-Ttm $fy2025OperatingIncome $nineMonth2026OperatingIncome $nineMonth2025OperatingIncome
    NetIncomeAttributableToHumana = Get-Ttm $fy2025NetIncomeAttributable $nineMonth2026NetIncomeAttributable $nineMonth2025NetIncomeAttributable
    DepreciationAndAmortization_CashFlow = Get-Ttm $fy2025DandA $nineMonth2026DandA $nineMonth2025DandA
    CapitalExpenditures = Get-Ttm $fy2025Capex $nineMonth2026Capex $nineMonth2025Capex
    WorkingCapitalInvestment = Get-Ttm $fy2025WorkingCapitalInvestment $nineMonth2026WorkingCapitalInvestment $nineMonth2025WorkingCapitalInvestment
    StockBasedCompensation = Get-Ttm $fy2025StockCompensation $nineMonth2026StockCompensation $nineMonth2025StockCompensation
    AcquisitionsNetOfCashAcquired = Get-Ttm $fy2025Acquisitions $nineMonth2026Acquisitions $nineMonth2025Acquisitions
    OperatingCashFlow = Get-Ttm $fy2025OperatingCashFlow $nineMonth2026OperatingCashFlow $nineMonth2025OperatingCashFlow
    CompanyIdentifiedPretaxAdjustments = Get-Ttm $fy2025IdentifiedAdjustments $nineMonth2026IdentifiedAdjustments $nineMonth2025IdentifiedAdjustments
    FavorablePriorPeriodClaimsDevelopment = Get-Ttm $fy2025FavorablePriorPeriodClaimsDevelopment $nineMonth2026FavorablePriorPeriodClaimsDevelopment $nineMonth2025FavorablePriorPeriodClaimsDevelopment
    TtmOperatingMarginPercent = Get-Percent (Get-Ttm $fy2025OperatingIncome $nineMonth2026OperatingIncome $nineMonth2025OperatingIncome) (Get-Ttm $fy2025Revenue $nineMonth2026Revenue $nineMonth2025Revenue)
    Fy2025CenterWellOperatingMarginPercent = Get-Percent $fy2025CenterWellOperatingIncome $fy2025CenterWellRevenue
    Fy2024CenterWellOperatingMarginPercent = Get-Percent $fy2024CenterWellOperatingIncome $fy2024CenterWellRevenue
    NineMonth2026CenterWellOperatingMarginPercent = Get-Percent $nineMonth2026CenterWellOperatingIncome $nineMonth2026CenterWellRevenue
    NineMonth2025CenterWellOperatingMarginPercent = Get-Percent $nineMonth2025CenterWellOperatingIncome $nineMonth2025CenterWellRevenue
    NineMonth2026CenterWellIntersegmentRevenuePercent = Get-Percent $nineMonth2026CenterWellIntersegmentRevenue $nineMonth2026CenterWellRevenue
    Fy2025CenterWellIntersegmentRevenuePercent = Get-Percent $fy2025CenterWellIntersegmentRevenue $fy2025CenterWellRevenue
    HumanaShareOfIndustryMaEnrollmentPercent = Get-Percent $december2025HumanaMaMembersMillions $july2025IndustryMaMembersMillions
    DebtCarryingValue = $september2026ShortTermDebt + $september2026LongTermDebt
    SharesOutstandingMillions = $september2026SharesOutstandingMillions
    Q3DilutedWeightedSharesMillions = $q3_2026DilutedWeightedSharesMillions
}

Write-Output 'Known decimal check: 0.10 + 0.20 = 0.30 (passed)'
Write-Output 'TTM bridge: FY2025 + 9M2026 - 9M2025; USD millions except shares'
foreach ($entry in $results.GetEnumerator()) {
    Write-Output (('{0}={1}' -f $entry.Key, $entry.Value.ToString('0.###')))
}
Write-Output 'Debt carrying value by maturity year:'
foreach ($entry in $debtByMaturity.GetEnumerator()) {
    Write-Output (('{0}={1}' -f $entry.Key, $entry.Value.ToString('0.###')))
}
