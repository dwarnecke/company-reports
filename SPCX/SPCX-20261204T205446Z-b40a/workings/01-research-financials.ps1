$ErrorActionPreference = 'Stop'

# USD millions. Fiscal years from the 424B4, F-6 and F-9 to F-10.
# Interim columns from the September 2026 10-Q, pages 5 and 9 to 10.
$rows = [ordered]@{
    Revenue = 18674,14015,10387,27083,13714
    OperatingIncome = -2589,466,-3505,705,-1216
    NetIncome = -4937,791,-4628,-413,-2590
    InterestExpense = 1945,1580,1693,1968,1372
    ResearchAndDevelopment = 8643,3464,2105,11658,5806
    DepreciationAndAmortization = 6701,3824,2635,8934,4784
    ShareBasedCompensation = 1947,784,679,3833,1044
    CapitalizedShareBasedCompensation = 154,132,108,160,114
    CashPPEPurchases = 20737,11163,4415,48069,13846
    CapitalizedInterest = 169,0,0,20,96
    ProductRebates = 118,0,0,1372,0
    ReceivablesCashChange = -543,-347,345,-2882,-934
    InventoryCashChange = -413,-309,-72,-1381,-378
    OtherOperatingAssetsCashChange = -673,-328,41,-1305,-427
    PayablesCashChange = 709,472,220,-970,668
    DeferredRevenueCashChange = 1929,1876,1695,4922,404
    OtherOperatingLiabilitiesCashChange = 1136,346,-208,1991,1122
    OperatingCashFlow = 6785,5776,4520,13097,4120
    DisclosedCashIntangiblePayments = 0,0,0,866,0
    RepurchaseCashOutflow = 1125,1021,170,4426,525
}

# October 15 cover shares and September 30 option and RSU counts, Note 12.
$classA = [decimal]8246541218
$classB = [decimal]5334522491
$ordinaryAwards = [decimal]650000000
$liquidAssetsMillions = [decimal]51294 + [decimal]38561
$debtAndFinanceLeasesMillions = [decimal]2698 + [decimal]36146

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') {
    throw 'Decimal arithmetic check failed.'
}

$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$rows.ReceivablesCashChange[$i] + [decimal]$rows.InventoryCashChange[$i] +
      [decimal]$rows.OtherOperatingAssetsCashChange[$i] + [decimal]$rows.PayablesCashChange[$i] +
      [decimal]$rows.DeferredRevenueCashChange[$i] + [decimal]$rows.OtherOperatingLiabilitiesCashChange[$i])
}
$rows.Add('OperatingWorkingCapitalInvestment', @($workingCapital))

$results = foreach ($line in $rows.Keys) {
    $values = $rows[$line]
    [pscustomobject]@{
        Line = $line
        LTM = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
        FY2025 = $values[0]
        FY2024 = $values[1]
        FY2023 = $values[2]
        NineMonths2026 = $values[3]
        NineMonths2025 = $values[4]
    }
}
$results | Format-Table -AutoSize

$ltmOperatingIncome = ($results | Where-Object Line -eq 'OperatingIncome').LTM
$ltmInterestExpense = ($results | Where-Object Line -eq 'InterestExpense').LTM
$ltmOperatingCashFlow = ($results | Where-Object Line -eq 'OperatingCashFlow').LTM
$ltmCashPPE = ($results | Where-Object Line -eq 'CashPPEPurchases').LTM
[pscustomobject]@{
    BasicClassAEquivalentShares = $classA + $classB
    GrossDilutedClassAEquivalentShares = $classA + $classB + $ordinaryAwards
    LiquidAssetsMillions = $liquidAssetsMillions
    DebtAndFinanceLeasesMillions = $debtAndFinanceLeasesMillions
    NetLiquidAssetsMillions = $liquidAssetsMillions - $debtAndFinanceLeasesMillions
    LTMOperatingInterestCoverage = $ltmOperatingIncome / $ltmInterestExpense
    Q3OperatingInterestCoverage = [decimal]2791 / [decimal]675
    NineMonths2026OperatingInterestCoverage = [decimal]705 / [decimal]1968
    LTMOperatingCashFlowLessCashPPE = $ltmOperatingCashFlow - $ltmCashPPE
    Q3LaunchServiceRevenuePerCustomerLaunchMillions = [decimal]1130 / [decimal]12
    FY2025ConnectivityOperatingMargin = [decimal]4423 / [decimal]11387
    FY2025CommonRepurchaseDollarsPerShare = [decimal]522 / [decimal]14
    FY2024CommonRepurchaseDollarsPerShare = [decimal]920 / [decimal]'38.7'
    FY2026XAIMergerRepurchaseDollarsPerShare = [decimal]2413 / [decimal]25
} | Format-List
