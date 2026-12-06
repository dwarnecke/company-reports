# Nu Holdings Ltd. Source values in USD thousands except shares and exchange rate.
# FY inputs: 2025 Form 20-F, F-7, F-14 to F-15 and Note 19.
# Interim inputs: September 2026 Form 6-K, pp. 3, 11 to 12 and Notes 7, 9, 19, 31 and 35.
$periods = '9M26', '9M25', 'FY25', 'FY24', 'FY23'
# Stock compensation in operating expense: annual and interim Note 8.
$inputs = [ordered]@{
    InterestAndFinancialIncome = 14039202, 9438357, 13434683, 9631043, 6439712
    FeeIncome                 = 2262337, 1650518, 2340058, 1886032, 1589264
    GrossProfit               = 6648309, 4681963, 6625002, 5252909, 3490903
    OpExNet                   = 3093358, 1887914, 2752894, 2457711, 1951825
    PretaxIncome              = 3540912, 2790724, 3868419, 2795198, 1539078
    TaxExpense                = 516834, 813851, 996747, 823086, 508548
    NetIncome                 = 3024078, 1976873, 2871672, 1972112, 1030530
    ParentNetIncome           = 3023091, 1976514, 2868892, 1972112, 1030530
    ExpectedCreditLoss        = 4868715, 2963219, 4204876, 3168983, 2285218
    DepreciationAmortization  = 120553, 69962, 97968, 77128, 62895
    StockCompExpense          = 330852, 253074, 329456, 372669, 255614
    StockCompCashFlowAddback  = 330852, 208571, 271845, 272382, 212551
    CashPPE                   = 38847, 6949, 7215, 5418, 20243
    CashIntangibles           = 305881, 271213, 333554, 169572, 156760
    InternalIntangibleAdds    = 260285, 208153, 285670, 154583, 165115
    AcquisitionIntangibleAdds = 0, 0, 962, 27825, 0
    OtherIntangibleAdds       = 45596, 62252, 44467, 7860, 45
    SubsidiaryCashAcquiredNet = 0, 0, 1539, 5637, 0
    AssociateInvestmentCash   = 4957, 0, 0, 99365, 0
    OperatingCashFlow         = -1049562, 2669433, 3500464, 2399044, 1266189
    SecuritiesChange          = -4874138, -3643301, -4812896, -2552241, 699076
    CardReceivablesChange     = -11659724, -8605990, -12445835, -5873063, -7878307
    CustomerLoansChange       = -9893393, -7706230, -10306930, -7024003, -3577534
    OtherReceivablesChange    = 555299, 401170, 406251, 385192, -1136488
    CentralBankDepositsChange = -686307, -1340493, -2749819, 805963, -4540463
    OtherAssetsChange         = -897811, -780969, -828600, 369190, -60982
    DepositsChange            = 5591089, 9347544, 12861282, 5910612, 7664820
    NetworkPayablesChange     = 3207093, 2436827, 4132411, -528511, 2818592
    DeferredIncomeChange      = 12766, 36215, 5791, 3750, 25935
    OtherLiabilitiesChange    = 2009086, 2490960, 2659676, 1111830, 1279987
    CashIncomeTaxPaid         = 2057201, 1479284, 1641663, 1262541, 612447
}
$classASep = [decimal]3815933617
$classBSep = [decimal]1022600698
$quarterSbcDilution = [decimal]44299000
$quarterAcquisitionDilution = [decimal]2108000
$newOctoberRestrictedShares = [decimal]13577733
$brazilGeographicRevenue = [decimal]11038313
$coveredGeographicRevenue = [decimal]12083766
$brazilHouseholdUnrestrictedCreditBrlBn = [decimal]2600
$usdBrlClosingAsk = [decimal]5.5501
# FY22 from 2023 Form 20-F, F-6, F-13, Notes 8, 10 and 18.
$fy22GrossProfit = [decimal]1662990
$fy22OpEx = [decimal]1971891
$fy22CanceledAward = [decimal]355573
$fy22CashPPE = [decimal]20001
$fy22CashIntangibles = [decimal]94305
$fy22OperatingMovements = -1102864, -1880347, -5213669, -1889278, -481824, -772415, 6278088, 2221037, 11277, 979277
# Note 7 legacy receivable impairment and Note 30 income tax rate remeasurement.
$legacyReceivableLoss9M26 = [decimal]133551
$taxRemeasurementFY25 = [decimal]58464
$taxRemeasurement9M26 = [decimal]61435

$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Known discount calculation failed.' }
Write-Output 'Discount check: 121 / (1.10 x 1.10) = 100.'

$results = [ordered]@{}
for ($i = 0; $i -lt $periods.Count; $i++) {
    $row = [ordered]@{}
    foreach ($line in $inputs.Keys) { $row[$line] = [decimal]$inputs[$line][$i] }
    $row['Revenue'] = $row['InterestAndFinancialIncome'] + $row['FeeIncome']
    $row['OperatingIncome'] = $row['GrossProfit'] - $row['OpExNet']
    $row['CashPPEPlusIntangibles'] = $row['CashPPE'] + $row['CashIntangibles']
    $row['OtherOperatingMovements'] = $row['OtherReceivablesChange'] + $row['OtherAssetsChange'] + $row['DeferredIncomeChange'] + $row['OtherLiabilitiesChange']
    $row['OperatingBalanceInvestment'] = -($row['SecuritiesChange'] + $row['CardReceivablesChange'] + $row['CustomerLoansChange'] + $row['CentralBankDepositsChange'] + $row['DepositsChange'] + $row['NetworkPayablesChange'] + $row['OtherOperatingMovements'])
    $results[$periods[$i]] = $row
}

$ttm = [ordered]@{}
$display = foreach ($line in $results['FY25'].Keys) {
    $ttm[$line] = $results['FY25'][$line] + $results['9M26'][$line] - $results['9M25'][$line]
    [pscustomobject]@{
        Line = $line
        TTM = $ttm[$line] / 1000
        FY25 = $results['FY25'][$line] / 1000
        FY24 = $results['FY24'][$line] / 1000
        FY23 = $results['FY23'][$line] / 1000
        NineMonths26 = $results['9M26'][$line] / 1000
        NineMonths25 = $results['9M25'][$line] / 1000
    }
}

$display | Format-Table -AutoSize

if ($ttm['Revenue'] -ne [decimal]20987405 -or $ttm['NetIncome'] -ne [decimal]3918877) {
    throw 'TTM statement cross-check failed.'
}

$basic = $classASep + $classBSep
$periodEndProxy = $basic + $quarterSbcDilution + $quarterAcquisitionDilution
$fy22OperatingCashChange = [decimal]0
foreach ($amount in $fy22OperatingMovements) { $fy22OperatingCashChange += [decimal]$amount }
[pscustomobject]@{
    SeptemberBasicShares = $basic
    SeptemberDilutedProxy = $periodEndProxy
    DilutedProxyWithNewOctoberGrantAtFace = $periodEndProxy + $newOctoberRestrictedShares
    BrazilShareOfCoveredFY25Percent = 100 * $brazilGeographicRevenue / $coveredGeographicRevenue
    BrazilUnrestrictedHouseholdCreditUSD_Bn = $brazilHouseholdUnrestrictedCreditBrlBn / $usdBrlClosingAsk
    TTMTaxRatePercent = 100 * $ttm['TaxExpense'] / $ttm['PretaxIncome']
    FY25TaxRatePercent = 100 * $results['FY25']['TaxExpense'] / $results['FY25']['PretaxIncome']
    TTMTaxRemeasurementBenefitUSDm = ($taxRemeasurementFY25 + $taxRemeasurement9M26) / 1000
    TTMOperatingIncomeExLegacyLossUSDm = ($ttm['OperatingIncome'] + $legacyReceivableLoss9M26) / 1000
    FY22OperatingIncomeUSDm = ($fy22GrossProfit - $fy22OpEx) / 1000
    FY22OperatingIncomeExCanceledAwardUSDm = ($fy22GrossProfit - $fy22OpEx + $fy22CanceledAward) / 1000
    FY22OperatingBalanceInvestmentUSDm = -$fy22OperatingCashChange / 1000
    FY22CashPPEPlusIntangiblesUSDm = ($fy22CashPPE + $fy22CashIntangibles) / 1000
} | Format-List
