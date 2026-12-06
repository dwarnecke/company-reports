# JPM research-stage baseline calculations
# All financial amounts are USD millions unless otherwise stated.
# Sources: JPMorgan Chase 2025 Form 10-K and 3Q 2026 Form 10-Q.

$fy2025 = [ordered]@{
    Revenue        = [decimal]182447
    NetIncome      = [decimal]57048
    CommonNetIncome = [decimal]55949
    DA             = [decimal]8821
    SBC            = [decimal]3614
}

$ytd2026 = [ordered]@{
    Revenue        = [decimal]157355
    NetIncome      = [decimal]52954
    CommonNetIncome = [decimal]52065
    DA             = [decimal]7584
    SBC            = [decimal]3446
}

$ytd2025 = [ordered]@{
    Revenue        = [decimal]136649
    NetIncome      = [decimal]44023
    CommonNetIncome = [decimal]43204
    DA             = [decimal]6509
    SBC            = [decimal]2922
}

$history = @(
    [pscustomobject]@{ Year = 2021; Revenue = [decimal]121649; NetIncome = [decimal]48334; DA = [decimal]7932; SBC = [decimal]2929 },
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]128695; NetIncome = [decimal]37676; DA = [decimal]7051; SBC = [decimal]2794 },
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]158104; NetIncome = [decimal]49552; DA = [decimal]7512; SBC = [decimal]3117 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]177556; NetIncome = [decimal]58471; DA = [decimal]7938; SBC = [decimal]3504 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]182447; NetIncome = [decimal]57048; DA = [decimal]8821; SBC = [decimal]3614 }
)

$segments = @(
    [pscustomobject]@{ Segment = 'Consumer & Community Banking'; Revenue2025 = [decimal]76029; Revenue2024 = [decimal]71507; NetIncome2025 = [decimal]18245; NetIncome2024 = [decimal]17603 },
    [pscustomobject]@{ Segment = 'Commercial & Investment Bank'; Revenue2025 = [decimal]78454; Revenue2024 = [decimal]70114; NetIncome2025 = [decimal]27761; NetIncome2024 = [decimal]24846 },
    [pscustomobject]@{ Segment = 'Asset & Wealth Management'; Revenue2025 = [decimal]24073; Revenue2024 = [decimal]21578; NetIncome2025 = [decimal]6522; NetIncome2024 = [decimal]5421 },
    [pscustomobject]@{ Segment = 'Corporate / unallocated'; Revenue2025 = [decimal]7025; Revenue2024 = [decimal]17394; NetIncome2025 = [decimal]4520; NetIncome2024 = [decimal]10601 }
)

$ttm = [ordered]@{}
foreach ($line in @('Revenue', 'NetIncome', 'CommonNetIncome', 'DA', 'SBC')) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}

"TTM bridge: FY2025 + 9M26 - 9M25"
foreach ($line in $ttm.Keys) {
    "{0,-10} {1,10:N0} + {2,10:N0} - {3,10:N0} = {4,10:N0}" -f $line, $fy2025[$line], $ytd2026[$line], $ytd2025[$line], $ttm[$line]
}

""
"Five-year ratios"
$history | ForEach-Object {
    [pscustomobject]@{
        Year              = $_.Year
        NetIncomeMargin   = ('{0:N2}%' -f (($_.NetIncome / $_.Revenue) * [decimal]100))
        DA_to_Revenue     = ('{0:N2}%' -f (($_.DA / $_.Revenue) * [decimal]100))
        SBC_to_Revenue    = ('{0:N2}%' -f (($_.SBC / $_.Revenue) * [decimal]100))
        Capex_to_Revenue  = 'N/A: not separately disclosed'
        WC_to_Revenue     = 'N/M: bank balance sheet is operating'
    }
} | Format-Table -AutoSize

"TTM net-income margin = {0:N2}%" -f (($ttm.NetIncome / $ttm.Revenue) * [decimal]100)
"TTM common-attributable net-income margin = {0:N2}%" -f (($ttm.CommonNetIncome / $ttm.Revenue) * [decimal]100)
"TTM D&A / revenue     = {0:N2}%" -f (($ttm.DA / $ttm.Revenue) * [decimal]100)
"TTM SBC / revenue     = {0:N2}%" -f (($ttm.SBC / $ttm.Revenue) * [decimal]100)

""
"Segment check (managed-basis revenue and segment net income)"
$segments | Format-Table -AutoSize
"2025 segment revenue total = {0:N0}" -f (($segments | Measure-Object Revenue2025 -Sum).Sum)
"2025 segment net income total = {0:N0}" -f (($segments | Measure-Object NetIncome2025 -Sum).Sum)
"2024 segment revenue total = {0:N0}" -f (($segments | Measure-Object Revenue2024 -Sum).Sum)
"2024 segment net income total = {0:N0}" -f (($segments | Measure-Object NetIncome2024 -Sum).Sum)

# Valuation-date diluted share estimate: 9/30/26 cover-page shares plus the
# 3Q26 treasury-stock-method dilutive impact reported in Note 20.
$coverSharesMillions = [decimal]2655.609509
$incrementalDilutionMillions = [decimal]4.4
$dilutedSharesMillions = $coverSharesMillions + $incrementalDilutionMillions
""
"Diluted shares = {0:N6} + {1:N1} = {2:N6} million" -f $coverSharesMillions, $incrementalDilutionMillions, $dilutedSharesMillions

# Regulatory cushion: stated CET1 capital less the dollar amount needed for
# the 11.5% Standardized minimum plus buffers. This is not an excess asset.
$cet1Capital = [decimal]304146
$standardizedRwa = [decimal]2177516
$cet1Requirement = [decimal]0.115
$minimumCet1 = $standardizedRwa * $cet1Requirement
$cet1Cushion = $cet1Capital - $minimumCet1
"CET1 minimum at 11.5% = {0:N2}" -f $minimumCet1
"CET1 cushion above stated requirement = {0:N2}" -f $cet1Cushion

# Funding concentration and contractual long-term-debt maturity checks.
$totalDeposits2026Q3 = [decimal]2780793
$uninsuredDeposits2026Q3 = [decimal]1780900
$uninsuredDepositShare = $uninsuredDeposits2026Q3 / $totalDeposits2026Q3
$longTermDebt2025 = [decimal]435206
$debtMaturities = [ordered]@{
    '2026'  = [decimal]42600
    '2027'  = [decimal]55800
    '2028'  = [decimal]105400
    '2029'  = [decimal]31400
    '2030'  = [decimal]39800
}
$debtThrough2030Rounded = [decimal]0
foreach ($amount in $debtMaturities.Values) { $debtThrough2030Rounded += $amount }
$debtDue2026Reported = [decimal]42589
$debtDue2027To2030Reported = [decimal]232318
$debtAfter2030Reported = [decimal]160299
$debtMaturityTotalReported = $debtDue2026Reported + $debtDue2027To2030Reported + $debtAfter2030Reported
"Uninsured deposits / total deposits = {0:N0} / {1:N0} = {2:N2}%" -f $uninsuredDeposits2026Q3, $totalDeposits2026Q3, ($uninsuredDepositShare * [decimal]100)
"Rounded annual maturities through 2030 = {0:N0}" -f $debtThrough2030Rounded
"Reported maturity buckets: 2026 {0:N0} + 2027-2030 {1:N0} + after 2030 {2:N0} = {3:N0}" -f $debtDue2026Reported, $debtDue2027To2030Reported, $debtAfter2030Reported, $debtMaturityTotalReported

# Five-year capital distributions. These are cash-flow-statement repurchases
# and total cash dividends paid (common plus preferred), not changes in
# treasury stock or common dividends declared.
$capitalAllocation = @(
    [pscustomobject]@{ Year = 2021; NetIncome = [decimal]48334; CommonNetIncome = [decimal]46734; Repurchases = [decimal]18408; DividendsPaid = [decimal]12858 },
    [pscustomobject]@{ Year = 2022; NetIncome = [decimal]37676; CommonNetIncome = [decimal]36081; Repurchases = [decimal]3162;  DividendsPaid = [decimal]13562 },
    [pscustomobject]@{ Year = 2023; NetIncome = [decimal]49552; CommonNetIncome = [decimal]48051; Repurchases = [decimal]9824;  DividendsPaid = [decimal]13463 },
    [pscustomobject]@{ Year = 2024; NetIncome = [decimal]58471; CommonNetIncome = [decimal]57212; Repurchases = [decimal]18830; DividendsPaid = [decimal]14783 },
    [pscustomobject]@{ Year = 2025; NetIncome = [decimal]57048; CommonNetIncome = [decimal]55949; Repurchases = [decimal]31591; DividendsPaid = [decimal]16625 }
)
$fiveYearNetIncome = [decimal](($capitalAllocation | Measure-Object NetIncome -Sum).Sum)
$fiveYearCommonNetIncome = [decimal](($capitalAllocation | Measure-Object CommonNetIncome -Sum).Sum)
$fiveYearRepurchases = [decimal](($capitalAllocation | Measure-Object Repurchases -Sum).Sum)
$fiveYearDividendsPaid = [decimal](($capitalAllocation | Measure-Object DividendsPaid -Sum).Sum)
$fiveYearDistributions = $fiveYearRepurchases + $fiveYearDividendsPaid
"Five-year net income = {0:N0}" -f $fiveYearNetIncome
"Five-year net income applicable to common equity = {0:N0}" -f $fiveYearCommonNetIncome
"Five-year repurchases = {0:N0}; total cash dividends paid = {1:N0}; distributions = {2:N0}" -f $fiveYearRepurchases, $fiveYearDividendsPaid, $fiveYearDistributions
"Five-year distributions / net income = {0:N2}%" -f (($fiveYearDistributions / $fiveYearNetIncome) * [decimal]100)

# The 9M26 borrowing flow is shown only to demonstrate why it is not added to
# bank owner cash flow: wholesale borrowing is an operating funding source.
$longTermDebtProceeds9M26 = [decimal]119245
$longTermDebtPayments9M26 = [decimal]85224
$netLongTermBorrowing9M26 = $longTermDebtProceeds9M26 - $longTermDebtPayments9M26
"9M26 long-term debt proceeds - payments = {0:N0} - {1:N0} = {2:N0}" -f $longTermDebtProceeds9M26, $longTermDebtPayments9M26, $netLongTermBorrowing9M26

""
"Owner-cash-flow bridge status"
"Normalized net income is computable only after one-off normalization. D&A is disclosed. Capex is not separately disclosed. Conventional working capital and net borrowing are not meaningful for a deposit-funded bank because loans, deposits, securities, repos, trading inventory and wholesale borrowings are operating assets and liabilities. Therefore no research-stage owner-cash-flow total is reported."
