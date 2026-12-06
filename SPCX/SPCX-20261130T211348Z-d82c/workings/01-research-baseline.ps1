# USD millions except shares and ratios. Inputs by FY25, FY24, FY23, 9M26, 9M25.
# SpaceX 424B4 accession 0001628280-26-042639 (F-6, F-9 to F-10 and Note 19).
# SpaceX 10-Q accession 0001628280-26-066880 (pp. 4–5, 9 and Notes 3, 9, 12–14, 18–20).
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$series = [ordered]@{
    Revenue = [decimal[]](18674, 14015, 10387, 27083, 13714)
    OperatingIncome = [decimal[]](-2589, 466, -3505, 705, -1216)
    NetIncome = [decimal[]](-4937, 791, -4628, -413, -2590)
    DepreciationAndAmortization = [decimal[]](6701, 3824, 2635, 8934, 4784)
    ShareCompensationExpense = [decimal[]](1947, 784, 679, 3833, 1044)
    ShareCompensationCapitalized = [decimal[]](154, 132, 108, 160, 114)
    ResearchAndDevelopment = [decimal[]](8643, 3464, 2105, 11658, 5806)
    OperatingCashFlow = [decimal[]](6785, 5776, 4520, 13097, 4120)
    CashPropertyPlantEquipment = [decimal[]](20737, 11163, 4415, 48069, 13846)
    CapitalizedInterest = [decimal[]](169, 0, 0, 20, 96)
    ProductRebates = [decimal[]](118, 0, 0, 1372, 0)
    ReceivableCashEffect = [decimal[]](-543, -347, 345, -2882, -934)
    InventoryCashEffect = [decimal[]](-413, -309, -72, -1381, -378)
    PrepaidCashEffect = [decimal[]](-673, -328, 41, -1305, -427)
    PayableCashEffect = [decimal[]](709, 472, 220, -970, 668)
    DeferredRevenueCashEffect = [decimal[]](1929, 1876, 1695, 4922, 404)
    OtherLiabilityCashEffect = [decimal[]](1136, 346, -208, 1991, 1122)
    OperatingLeaseCashEffectShownSeparately = [decimal[]](-56, -37, -15, 0, 0)
    # Zeros denote no separate amount shown in the cash flow or noncash investing table.
    CashPaymentsForIntangibleAssets = [decimal[]](0, 0, 0, 866, 0)
    CashReceivedInAcquisitions = [decimal[]](0, 0, 0, 514, 0)
    AcquisitionsViaEquity = [decimal[]](0, 0, 0, 42723, 0)
    Restructuring = [decimal[]](487, 213, 237, -6, 472)
    Impairment = [decimal[]](38, 63, 3775, 0, 29)
    DirectAcquisitionCosts = [decimal[]](0, 0, 0, 8, 0)
    SpaceRevenue = [decimal[]](4086, 3796, 3557, 3348, 3277)
    ConnectivityRevenue = [decimal[]](11387, 7599, 3869, 12796, 8159)
    SIRevenue = [decimal[]](3201, 2620, 2961, 10939, 2278)
    SpaceOperatingIncome = [decimal[]](-657, 21, -1, -1211, -181)
    ConnectivityOperatingIncome = [decimal[]](4423, 2006, 469, 5211, 3147)
    SIOperatingIncome = [decimal[]](-6355, -1561, -3973, -3295, -4182)
    SpaceCashPPE = [decimal[]](3832, 2032, 1497, 3832, 2818)
    ConnectivityCashPPE = [decimal[]](4178, 3498, 2455, 4242, 2951)
    SICashPPE = [decimal[]](12727, 5633, 463, 39995, 8077)
}
$classAShares = [decimal]8246541218
$classBShares = [decimal]5334522491
$outstandingClassAOptions = [decimal]158
$outstandingClassBOptions = [decimal]350
$outstandingClassARSUs = [decimal]142
# These restricted Class B shares were already issued and included in outstanding shares.
$muskRestrictedClassBShares = [decimal]1302072285
$echoStarShares = [decimal]261.8
$cash = [decimal]51294
$securities = [decimal]38561
$debt = [decimal]38006
$financeLeases = [decimal]983
$maturities = [decimal[]](495, 2425, 2867, 3422, 3597, 25200)
$q3LaunchRevenue = [decimal[]](1130, 1000)
$q3CustomerLaunches = [decimal[]](12, 15)
$q3ConnectivityRevenue = [decimal[]](5248, 3097)
$q3ConnectivityCost = [decimal[]](2368, 1657)
$q3ConnectivityOperatingIncome = [decimal[]](2367, 1190)
$q3SIRevenue = [decimal[]](7560, 813)
$q3SIOperatingIncome = [decimal[]](431, -1722)
$ipoShares = [decimal]638888888
$ipoPrice = [decimal]135
$ipoCosts = [decimal]575
$convertiblePreferredDeemedDividend = [decimal]671

$discountFactor = [decimal]1
foreach ($period in 1..2) { $discountFactor *= ([decimal]1 + [decimal]0.10) }
if (([decimal]121 / $discountFactor) -ne [decimal]100) { throw 'Decimal check failed.' }
'Decimal check passed. Discounting 121 by 10% over two periods gives 100.'

$results = [ordered]@{}
foreach ($line in $series.Keys) {
    $values = $series[$line]
    $results[$line] = [decimal[]](($values[0] + $values[3] - $values[4]),
        $values[0], $values[1], $values[2], $values[3], $values[4])
}
$results['CoreWorkingCapitalInvestment'] = [decimal[]]::new(6)
$results['BroadWorkingCapitalInvestment'] = [decimal[]]::new(6)
$results['NetCashCapex'] = [decimal[]]::new(6)
$results['OperatingCashFlowAfterNetCashCapex'] = [decimal[]]::new(6)
$results['OperatingIncomeExSpecifiedCharges'] = [decimal[]]::new(6)
$results['UnallocatedOperatingIncome'] = [decimal[]]::new(6)
foreach ($i in 0..5) {
    $workingCapitalCash = $results.ReceivableCashEffect[$i] + $results.InventoryCashEffect[$i] +
        $results.PrepaidCashEffect[$i] + $results.PayableCashEffect[$i] + $results.DeferredRevenueCashEffect[$i]
    $results.CoreWorkingCapitalInvestment[$i] = -$workingCapitalCash
    $results.BroadWorkingCapitalInvestment[$i] = -($workingCapitalCash +
        $results.OtherLiabilityCashEffect[$i] + $results.OperatingLeaseCashEffectShownSeparately[$i])
    $results.NetCashCapex[$i] = $results.CashPropertyPlantEquipment[$i] +
        $results.CapitalizedInterest[$i] - $results.ProductRebates[$i]
    $results.OperatingCashFlowAfterNetCashCapex[$i] = $results.OperatingCashFlow[$i] - $results.NetCashCapex[$i]
    $results.OperatingIncomeExSpecifiedCharges[$i] = $results.OperatingIncome[$i] +
        $results.Restructuring[$i] + $results.Impairment[$i] + $results.DirectAcquisitionCosts[$i]
    $results.UnallocatedOperatingIncome[$i] = $results.OperatingIncome[$i] -
        $results.SpaceOperatingIncome[$i] - $results.ConnectivityOperatingIncome[$i] - $results.SIOperatingIncome[$i]
    if ($results.Revenue[$i] -ne ($results.SpaceRevenue[$i] + $results.ConnectivityRevenue[$i] + $results.SIRevenue[$i])) {
        throw "Segment revenues did not reconcile at column $i."
    }
    if ($results.CashPropertyPlantEquipment[$i] -ne ($results.SpaceCashPPE[$i] + $results.ConnectivityCashPPE[$i] + $results.SICashPPE[$i])) {
        throw "Segment cash capex did not reconcile at column $i."
    }
}
$results.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{
        Line = $_.Key
        TTM = $_.Value[0]
        FY2025 = $_.Value[1]
        FY2024 = $_.Value[2]
        FY2023 = $_.Value[3]
        NineMonths2026 = $_.Value[4]
        NineMonths2025 = $_.Value[5]
    }
} | Format-Table -AutoSize

$basicShares = ($classAShares + $classBShares) / [decimal]1000000
$grossDiluted = $basicShares + $outstandingClassAOptions + $outstandingClassBOptions + $outstandingClassARSUs
$grossDilutedIfMuskForfeitsRestrictedShares = $grossDiluted - $muskRestrictedClassBShares / [decimal]1000000
$maturityTotal = [decimal]0
foreach ($maturity in $maturities) { $maturityTotal += $maturity }
if ($maturityTotal -ne $debt) { throw 'Debt maturities did not reconcile.' }
[pscustomobject]@{
    BasicCommonSharesMillion = $basicShares
    EstimatedGrossDilutedSharesMillion = $grossDiluted
    GrossDilutedMillionIfMuskRestrictedSharesForfeited = $grossDilutedIfMuskForfeitsRestrictedShares
    GrossDilutedMillionIfEchoStarSharesIssued = $grossDiluted + $echoStarShares
    GrossDilutedMillionIfEchoStarIssuedAndMuskRestrictedSharesForfeited = $grossDilutedIfMuskForfeitsRestrictedShares + $echoStarShares
    CashAndShortTermSecurities = $cash + $securities
    GrossDebtAndFinanceLeases = $debt + $financeLeases
    CashAndSecuritiesLessDebtAndFinanceLeases = $cash + $securities - $debt - $financeLeases
    DebtMaturitiesTotal = $maturityTotal
    IPOGrossProceeds = $ipoShares * $ipoPrice / [decimal]1000000
    IPONetProceeds = $ipoShares * $ipoPrice / [decimal]1000000 - $ipoCosts
    TrailingNetIncomeAttributableToCommon = $results.NetIncome[0] - $convertiblePreferredDeemedDividend
} | Format-List

foreach ($i in 0..1) {
    [pscustomobject]@{
        Quarter = @('Q3 2026', 'Q3 2025')[$i]
        LaunchServiceRevenuePerCustomerLaunchUSDm = $q3LaunchRevenue[$i] / $q3CustomerLaunches[$i]
        ConnectivityGrossMarginPct = [decimal]100 * (1 - $q3ConnectivityCost[$i] / $q3ConnectivityRevenue[$i])
        ConnectivityOperatingMarginPct = [decimal]100 * $q3ConnectivityOperatingIncome[$i] / $q3ConnectivityRevenue[$i]
        SIOperatingMarginPct = [decimal]100 * $q3SIOperatingIncome[$i] / $q3SIRevenue[$i]
    } | Format-List
}
