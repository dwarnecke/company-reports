$ErrorActionPreference = 'Stop'

# Alphabet FY2025 Form 10-K and September 2026 Form 10-Q, USD millions.
# Columns are FY2023, FY2024, FY2025, nine months 2025, nine months 2026.
$lines = [ordered]@{
    Revenue = [decimal[]] @(307394, 350018, 402836, 289007, 357269)
    OperatingIncome = [decimal[]] @(84293, 112390, 129039, 93105, 121042)
    NetIncome = [decimal[]] @(73795, 100118, 132170, 97715, 201239)
    PropertyDepreciation = [decimal[]] @(11946, 15311, 21136, 15096, 21955)
    CashCapex = [decimal[]] @(32251, 52535, 91447, 63596, 131953)
    CashFlowSBC = [decimal[]] @(22460, 22785, 24953, 17882, 23338)
    AcquisitionsAndPurchasedIntangibles = [decimal[]] @(495, 2931, 1592, 1425, 34103)
    NetNonMarketableSecurityPurchases = [decimal[]] @(2080, 4152, 4349, 2116, 22285)
    OperatingCashFlow = [decimal[]] @(101746, 125299, 164713, 112311, 127149)
    InterestExpense = [decimal[]] @(308, 268, 736, 438, 2778)
    CapitalizedInterest = [decimal[]] @(181, 194, 447, 301, 1000)
}
# Cash flow statement changes in operating assets and liabilities, minus income taxes.
# The 10-Q's current interim presentation combines accrued revenue share with other
# lines. Use the cash flow identity as a check on the total.
$annualCashChanges = @(
    [decimal[]] @(-7833, -2143, 664, 3937, 482, 525),
    [decimal[]] @(-5891, -1397, 359, -1161, 1059, 1043),
    [decimal[]] @(-8779, -4542, 907, 12939, 899, 2420)
)
$interimPreWorkingCapitalAndTax = @(
    [decimal[]] @(97715, 15096, 17882, 7130, -22266, 843, -3292),
    [decimal[]] @(201239, 21955, 23338, 33077, -126755, 4825, 4602)
)
$quarterRSUDilution = [decimal] 112
$latestClassShares = [decimal[]] @(5888, 827, 5579)
$preferredDepositaryShares = [decimal] 385
$depositaryRatio = [decimal] 20
$seriesMinimum = [decimal[]] @(2.2520, 2.2740)
$seriesMaximum = [decimal[]] @(2.8160, 2.8420)
$repurchaseSpend = [decimal[]] @(62184, 62047, 45398)
$repurchaseShares = [decimal[]] @(528, 379, 240)
$restrictedEquity = [decimal] 75200
$totalCashAndMarketable = [decimal] 265098
$marketableDebtSecurities = [decimal] 118845
$cash = [decimal] 56334
$cloudAnnualOI = [decimal[]] @(1716, 6112, 13910)
$cloudAnnualRevenue = [decimal[]] @(33088, 43229, 58705)
$cloudRecentRevenue = [decimal] 30709
$cloudRecentOI = [decimal] 11121
$interimIntangibleAmortization = [decimal[]] @(375, 920)

function Sum-Decimal([decimal[]] $Values) {
    [decimal] $sum = 0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Get-Ltm([decimal[]] $Series) {
    $Series[2] - $Series[3] + $Series[4]
}

if ((Get-Ltm @(0, 0, 100, 75, 90)) -ne 115) {
    throw 'Known rolling-period calculation did not equal 115.'
}
$workingCapitalInvestment = [decimal[]] @(
    -(Sum-Decimal $annualCashChanges[0])
    -(Sum-Decimal $annualCashChanges[1])
    -(Sum-Decimal $annualCashChanges[2])
    (Sum-Decimal $interimPreWorkingCapitalAndTax[0]) - $lines.OperatingCashFlow[3]
    (Sum-Decimal $interimPreWorkingCapitalAndTax[1]) - $lines.OperatingCashFlow[4]
)
$lines['OperatingWorkingCapitalInvestmentProxy'] = $workingCapitalInvestment
$rows = foreach ($name in $lines.Keys) {
    $series = $lines[$name]
    [pscustomobject] @{
        Line = $name
        LTM = Get-Ltm $series
        FY2025 = $series[2]
        FY2024 = $series[1]
        FY2023 = $series[0]
        NineMonths2025 = $series[3]
        NineMonths2026 = $series[4]
    }
}
$rows | Format-Table -AutoSize
"Confirmed lower limits on combined D&A, latest annual and LTM (USD millions): {0} / {1}" -f (
    $lines.PropertyDepreciation[2] + $interimIntangibleAmortization[0]
), ((Get-Ltm $lines.PropertyDepreciation) + $interimIntangibleAmortization[1])

$ltmOperatingIncome = Get-Ltm $lines.OperatingIncome
"Cash FCF (LTM, USD millions): {0}" -f ((Get-Ltm $lines.OperatingCashFlow) - (Get-Ltm $lines.CashCapex))
"Interest coverage, expensed and including capitalized: {0:F1}x / {1:F1}x" -f (
    $ltmOperatingIncome / (Get-Ltm $lines.InterestExpense)
), (
    $ltmOperatingIncome / ((Get-Ltm $lines.InterestExpense) + (Get-Ltm $lines.CapitalizedInterest))
)
"Annual Cloud operating margins: {0:P1}, {1:P1}, {2:P1}" -f (
    $cloudAnnualOI[0] / $cloudAnnualRevenue[0]
), ($cloudAnnualOI[1] / $cloudAnnualRevenue[1]), ($cloudAnnualOI[2] / $cloudAnnualRevenue[2])
"Q3 2026 Cloud margin: {0:P1}" -f ($cloudRecentOI / $cloudRecentRevenue)
for ($i = 0; $i -lt $repurchaseShares.Count; $i++) {
    'FY{0} weighted average per share repurchased: ${1:F2}' -f (2023 + $i), ($repurchaseSpend[$i] / $repurchaseShares[$i])
}
"Cash and marketables excluding restricted equity: {0}" -f ($totalCashAndMarketable - $restrictedEquity)
"Cash and marketable debt securities: {0}" -f ($cash + $marketableDebtSecurities)
$basic = Sum-Decimal $latestClassShares
"Reported basic and indicated diluted (millions): {0} / {1}" -f $basic, ($basic + $quarterRSUDilution)
$prefPerSeries = $preferredDepositaryShares / $depositaryRatio / 2
"Gross preferred conversion share range (millions): {0:F1} to {1:F1}" -f (
    $prefPerSeries * (Sum-Decimal $seriesMinimum)
), ($prefPerSeries * (Sum-Decimal $seriesMaximum))
