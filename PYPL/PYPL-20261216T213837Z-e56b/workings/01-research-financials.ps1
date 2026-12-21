$ErrorActionPreference = 'Stop'

# USD millions. Columns are FY25, FY24, FY23, 9M26, 9M25.
# Sources: FY25 10-K, statements and Notes 2, 4, 7, 14 and 15;
# Q3 2026 10-Q, statements and Notes 2, 4, 7, 14 and 15.
$inputs = [ordered]@{
    Revenue = 33172, 31797, 29771, 25619, 24496
    OperatingIncome = 6065, 5325, 5028, 4317, 4554
    NetIncome = 5233, 4147, 4246, 3290, 3796
    DepreciationAndAmortization = 963, 1032, 1072, 735, 729
    CashCapex = 852, 683, 623, 600, 658
    SbcExpense = 1084, 1293, 1530, 846, 851
    SbcCashFlowAddBack = 1002, 1230, 1475, 767, 792
    CapitalizedSbc = 134, 109, 52, 90, 101
    AccountsReceivableCashFlow = 144, 85, -114, 124, 11
    OtherAssetCashFlow = -493, -393, -116, 178, -371
    AccountsPayableCashFlow = 4, 83, 7, -53, -6
    OtherLiabilityCashFlow = 599, 798, 97, -37, -119
    OriginationsHeldForSale = 36730, 24498, 11470, 36426, 24040
    RecoveriesHeldForSale = 35414, 24352, 10795, 35558, 23160
    OriginationsHeldForInvestment = 20190, 21807, 25198, 12322, 15904
    RecoveriesHeldForInvestment = 19688, 20272, 26660, 11662, 15945
    GrossAcquisitionConsideration = 19, 0, 0, 134, 19
    DivestitureNetProceeds = 0, 0, 466, 0, 0
    OperatingCashFlow = 6416, 7450, 4843, 4709, 4032
    TransactionExpense = 15987, 15697, 14385, 12798, 11735
    TransactionAndCreditLosses = 1720, 1442, 1682, 1161, 1330
    RestructuringAndOther = 331, 438, -84, 442, 251
    GrossInterestExpense = 441, 382, 347, 375, 330
}
$capitalizedSoftware = [decimal[]](642, 509, 445) # FY25 10-K Note 1 and FY24 10-K Note 1
$recentCommonShares = [decimal]830.658298 # Q3 2026 10-Q cover, October 21
$recentQuarterDilution = [decimal]9 # Q3 2026 10-Q Note 3, Q3 average
$fy25Equity = [decimal]20256
$fy24Equity = [decimal]20417
$fy25Debt = [decimal]11583
$fy24Debt = [decimal]11070 # FY25 10-K balance sheet long-term 9,879 plus Note 12 current 1,191.
$fy25EffectiveTaxExpense = [decimal]1059
$fy25PretaxIncome = [decimal]6292
$fy25TreasuryCash = [decimal]6052
$nineMonth26TreasuryCash = [decimal]4500 # Rounded Note 14, repurchases excluding excise tax
$fy25StartingShares = [decimal]920
$september26Shares = [decimal]837
$sourcedCfo = [decimal]4709
$sourcedCapex = [decimal]600
$q3Tpv = [decimal]487138
$q3Transactions = [decimal]6796
$q3Revenue = [decimal]8584
$q3TransactionExpense = [decimal]4248
$q3Losses = [decimal]386

# FY19 through FY21 from FY21 Form 10-K consolidated statements; FY22 from FY22 Form 10-K.
# The working-capital proxy excludes the separately disclosed income taxes payable line.
$cycleHistory = @(
    @{ Year = 2019; Revenue = 17772; OperatingIncome = 2719; WorkingCapitalLines = @(-120, -566, 4, 722) }
    @{ Year = 2020; Revenue = 21454; OperatingIncome = 3289; WorkingCapitalLines = @(-100, -498, -4, 1000) }
    @{ Year = 2021; Revenue = 25371; OperatingIncome = 4262; WorkingCapitalLines = @(-222, -150, -31, 406) }
    @{ Year = 2022; Revenue = 27518; OperatingIncome = 3837; WorkingCapitalLines = @(-163, 118, -35, 483) }
)

# eBay FY2010 10-K Note 5 segment reporting, USD thousands.
$ebayCycle = @(
    @{ Year = 2008; Revenue = 2403669; DirectContribution = 480772 }
    @{ Year = 2009; Revenue = 2795945; DirectContribution = 463382 }
    @{ Year = 2010; Revenue = 3435647; DirectContribution = 721641 }
)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or [decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) {
    throw 'Decimal arithmetic check failed.'
}

$periods = 'TTM', 'FY25', 'FY24', 'FY23', '9M26', '9M25'
$series = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $fy25, $fy24, $fy23, $nine26, $nine25 = [decimal[]]$inputs[$line]
    $series[$line] = ($fy25 + $nine26 - $nine25), $fy25, $fy24, $fy23, $nine26, $nine25
}

$derived = for ($i = 0; $i -lt $periods.Count; $i++) {
    $workingCapital = -($series.AccountsReceivableCashFlow[$i] + $series.OtherAssetCashFlow[$i] +
        $series.AccountsPayableCashFlow[$i] + $series.OtherLiabilityCashFlow[$i])
    $loanSaleInvestment = $series.OriginationsHeldForSale[$i] - $series.RecoveriesHeldForSale[$i]
    $loanHoldInvestment = $series.OriginationsHeldForInvestment[$i] - $series.RecoveriesHeldForInvestment[$i]
    $revenue = $series.Revenue[$i]
    $operatingIncome = $series.OperatingIncome[$i]
    [pscustomobject]@{
        Period = $periods[$i]
        WorkingCapitalInvestment = $workingCapital
        LoanSaleInvestment = $loanSaleInvestment
        LoanHoldInvestment = $loanHoldInvestment
        TotalLoanInvestment = $loanSaleInvestment + $loanHoldInvestment
        CashFlowAfterCapex = $series.OperatingCashFlow[$i] - $series.CashCapex[$i]
        TransactionMarginDollars = $revenue - $series.TransactionExpense[$i] - $series.TransactionAndCreditLosses[$i]
        OperatingMarginPct = [decimal]::Round(100 * $operatingIncome / $revenue, 2)
        InterestCoverage = [decimal]::Round($operatingIncome / $series.GrossInterestExpense[$i], 2)
    }
}

'Decimal checks passed.'
'Period order: ' + ($periods -join ', ')
foreach ($line in $series.Keys) { '{0}: {1}' -f $line, ($series[$line] -join ', ') }
$derived | Format-Table -AutoSize
'Capitalized software (FY25, FY24, FY23): ' + ($capitalizedSoftware -join ', ')
$averageGrossCapital = ($fy25Equity + $fy24Equity + $fy25Debt + $fy24Debt) / 2
[pscustomobject]@{
    LatestPublicDilutedShareProxyMillions = $recentCommonShares + $recentQuarterDilution
    SeptemberYearToDateShareReductionPct = [decimal]::Round(100 * (1 - $september26Shares / $fy25StartingShares), 2)
    Fy25GrossCapitalReturnPct = [decimal]::Round(100 * $inputs.OperatingIncome[0] * (1 - $fy25EffectiveTaxExpense / $fy25PretaxIncome) / $averageGrossCapital, 2)
    Fy25RepurchaseToCashFlowAfterCapexPct = [decimal]::Round(100 * $fy25TreasuryCash / $derived[1].CashFlowAfterCapex, 1)
    NineMonth26ApproxRepurchaseToCashFlowAfterCapexPct = [decimal]::Round(100 * $nineMonth26TreasuryCash / ($sourcedCfo - $sourcedCapex), 1)
    Q3AveragePaymentDollars = [decimal]::Round($q3Tpv / $q3Transactions, 3)
    Q3RevenuePerPaymentDollars = [decimal]::Round($q3Revenue / $q3Transactions, 3)
    Q3TransactionCostPerPaymentDollars = [decimal]::Round($q3TransactionExpense / $q3Transactions, 3)
    Q3LossPerPaymentDollars = [decimal]::Round($q3Losses / $q3Transactions, 3)
    Q3TransactionMarginPerPaymentDollars = [decimal]::Round(($q3Revenue - $q3TransactionExpense - $q3Losses) / $q3Transactions, 3)
} | Format-List

$cycleMargins = [decimal]0
foreach ($year in $cycleHistory) {
    $margin = 100 * [decimal]$year.OperatingIncome / [decimal]$year.Revenue
    $workingCapital = [decimal]0
    foreach ($line in $year.WorkingCapitalLines) { $workingCapital -= [decimal]$line }
    if ($year.Year -le 2021) { $cycleMargins += $margin }
    'PayPal FY{0} EBIT margin {1:N2}%, working-capital investment {2:N0}m' -f $year.Year, $margin, $workingCapital
}
'PayPal 2019-2021 simple average EBIT margin: {0:N2}%' -f ($cycleMargins / 3)

$contributionMargins = [decimal]0
foreach ($year in $ebayCycle) {
    $margin = 100 * [decimal]$year.DirectContribution / [decimal]$year.Revenue
    $contributionMargins += $margin
    'eBay Payments FY{0} direct contribution margin: {1:N2}%' -f $year.Year, $margin
}
'eBay Payments 2008-2010 simple average direct contribution margin: {0:N2}%' -f ($contributionMargins / 3)
