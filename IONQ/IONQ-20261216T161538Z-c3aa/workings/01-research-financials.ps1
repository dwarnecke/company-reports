# IonQ financial history and capitalization. Filed inputs are in USD thousands unless shares.
$annual = [ordered]@{
    Revenue = 130016,43073,22042
    OperatingIncome = -633715,-232455,-157754
    NetIncome = -512121,-331647,-157771
    ParentNetIncome = -510378,-331647,-157771
    DepreciationAmortization = 82004,18654,10375
    CashPPE = 16417,17992,13703
    ExpensedSBC = 312032,106878,69743
    TotalSBC = 317280,112066,74445
    OperatingCashFlow = -283187,-105683,-78811
    NetCashMergers = -523,15454,0
    AcquisitionEquity = 2588053,0,0
    StrategicInvestmentCash = 88500,0,0
    OtherInvestingCash = 4224,5577,5846
    InternalUseSoftware = 7000,6800,8000
    RD = 305705,136827,92321
    WarrantGain = 66710,-117107,-19206
    TaxBenefit = 44572,-59,-48
}
$nineMonths = [ordered]@{
    Revenue = 318549,68126
    OperatingIncome = -1041825,-405084
    NetIncome = -500876,-1265394
    ParentNetIncome = -498425,-1264045
    DepreciationAmortization = 216858,41359
    CashPPE = 34924,7628
    ExpensedSBC = 417268,205366
    TotalSBC = 424414,209047
    OperatingCashFlow = -570318,-208677
    NetCashMergers = 926230,13100
    AcquisitionEquity = 1158999,2405998
    StrategicInvestmentCash = 150500,0
    OtherInvestingCash = 3962,8267
    RD = 428037,209610
    WarrantGain = 304669,-882930
    TaxBenefit = 154151,19695
}
# Reported operating-asset/liability lines. Positive total investment represents cash usage.
$wc25 = -37667,-72171,-7636,7382,9285,-8474
$wc24 = 1609,-15200,-601,-411,-1752,3161
$wc23 = -8175,-14413,2188,3319,2604,1865
$wcY26 = -18469,-32018,-141537,6114,-47398,15098,-7801
$wcY25 = -15849,0,-42572,-17413,27777,268,-4969
$basic = [decimal]462881896
$prefunded = [decimal]29500000
$options = [decimal]2783889
$rsus = [decimal]18515487
$expectedPsus = [decimal]8358879
$outstandingPsus = [decimal]3958189
$restricted = [decimal]8703589
$customerWarrants = [decimal]543152
$privateWarrants = [decimal]36042530 + [decimal]43010800 + [decimal]100000000
$cashAndInvestments = [decimal]209454 + [decimal]788458 + [decimal]664482
$offeringNet = [decimal]1990000
$debtPrincipal = [decimal]67114
$interestQ = [decimal]2315
$operatingIncomeQ = [decimal]-433075
$rpo = [decimal]1168.0
$rpoWithin12Months = [decimal]0.50
$q2026OperatingLoss = [decimal]433075
$q2026ReportedSegmentLoss = [decimal]172255
$maximumElisityEarnout = [decimal]150000000
$earnoutPricePerShare = [decimal]35.1609
$filedElisityEarnoutShareCap = [decimal]4265934
function Get-Investment([int[]]$cashChanges) {
    $total = [decimal]0
    foreach ($amount in $cashChanges) { $total -= [decimal]$amount }
    return $total
}
$annual.WorkingCapitalInvestment = (Get-Investment $wc25),(Get-Investment $wc24),(Get-Investment $wc23)
$nineMonths.WorkingCapitalInvestment = (Get-Investment $wcY26),(Get-Investment $wcY25)
if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal multiplication check failed.' }
$rows = foreach ($line in $annual.Keys) {
    $ltm = $null
    if ($nineMonths.Contains($line)) {
        $ltm = ([decimal]$annual[$line][0] + [decimal]$nineMonths[$line][0] - [decimal]$nineMonths[$line][1]) / 1000
    }
    [pscustomobject]@{
        Line=$line; TTM=$ltm; FY2025=([decimal]$annual[$line][0] / 1000)
        FY2024=([decimal]$annual[$line][1] / 1000); FY2023=([decimal]$annual[$line][2] / 1000)
    }
}
$rows | Format-Table -AutoSize
[pscustomobject]@{
    EconomicBasicShares = $basic + $prefunded
    GrossEmployeeDilutedShares = $basic + $prefunded + $options + $rsus + $expectedPsus + $restricted
    GrossEmployeeDilutedAtOutstandingPsuShares = $basic + $prefunded + $options + $rsus + $outstandingPsus + $restricted
    GrossWorkingDilutedIncludingCustomerWarrants = $basic + $prefunded + $options + $rsus + $expectedPsus + $restricted + $customerWarrants
    GrossIncludingPrivateWarrants = $basic + $prefunded + $options + $rsus + $expectedPsus + $restricted + $customerWarrants + $privateWarrants
    GrossIncludingElisityEarnoutAndPrivateWarrants = $basic + $prefunded + $options + $rsus + $expectedPsus + $restricted + $customerWarrants + $privateWarrants + $filedElisityEarnoutShareCap
    SeptCashAndInvestmentsUSDm = $cashAndInvestments / 1000
    ProFormaCashAndInvestmentsUSDm = ($cashAndInvestments + $offeringNet) / 1000
    ProFormaCashAndInvestmentsLessDebtUSDm = ($cashAndInvestments + $offeringNet - $debtPrincipal) / 1000
    SeptemberQuarterEbitInterestCoverage = [decimal]::Round($operatingIncomeQ / $interestQ, 2)
    FY2024RevenueGrowthPercent = [decimal]::Round(([decimal]43073/[decimal]22042-1)*100, 1)
    FY2025RevenueGrowthPercent = [decimal]::Round(([decimal]130016/[decimal]43073-1)*100, 1)
    CalendarFY2025MissVsSpacProjectionPercent = [decimal]::Round((1-[decimal]130016/237000)*100,1)
    SeptemberQuarterUnallocatedOperatingCostUSDm = ($q2026OperatingLoss - $q2026ReportedSegmentLoss) / 1000
    RpoManagementTimingNext12MonthsUSDm = $rpo * $rpoWithin12Months
    ElisityAggregateEarnoutShareEquivalent = [decimal]::Round($maximumElisityEarnout / $earnoutPricePerShare)
    SkyWaterPurchasePriceToPriorAdjustedEbitda = [decimal]::Round([decimal]1944.382 / [decimal]53.2,1)
    GfsCapexDecline2023Percent = [decimal]::Round((1 - [decimal]1804 / 3059) * 100, 1)
    GartnerImpliedVolumeDecline2023Percent = [decimal]::Round((1 - [decimal]0.883 / [decimal]1.094) * 100, 1)
} | Format-List
