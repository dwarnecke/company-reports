# USD millions unless otherwise stated. Periods are FY25, FY24, FY23, 39w FY26, 39w FY25.
# BBWI 2025 Form 10-K and 2026 Q3 Form 10-Q, consolidated statements.
$filingRows = [ordered]@{
    'Net sales' = @([decimal]7291, 7307, 7429, 4469, 4567)
    'Gross profit' = @([decimal]3189, 3234, 3236, 1917, 1945)
    'Operating income' = @([decimal]1126, 1266, 1285, 555, 527)
    'Net income' = @([decimal]649, 798, 878, 339, 246)
    'Interest expense' = @([decimal]276, 312, 345, 190, 208)
    'DA' = @([decimal]254, 282, 269, 177, 191)
    'Cash capex' = @([decimal]237, 226, 298, 155, 174)
    'SBC' = @([decimal]31, 40, 43, 17, 25)
    'Receivables cash flow' = @([decimal]25, 18, 2, 3, 36)
    'Inventory cash flow' = @([decimal]37, -26, -2, -582, -516)
    'Payables and accruals cash flow' = @([decimal]111, -50, -109, 475, 390)
    'Other assets and liabilities CF' = @([decimal]-3, -12, -7, -44, -23)
    'Current income taxes payable CF' = @([decimal]-57, -23, 34, -86, -124)
    'Cash from operations' = @([decimal]1102, 886, 954, 251, 225)
    'Stores US and Canada' = @([decimal]5582, 5534, 5507, 3363, 3529)
    'Direct US and Canada' = @([decimal]1395, 1474, 1582, 827, 815)
    'International and other' = @([decimal]314, 299, 340, 279, 223)
    'Non-US sales' = @([decimal]707, 691, 723, 487, 461)
    'Other investing cash inflow' = @([decimal]1, 24, 12, 1, -2)
    'Non-core disposal proceeds' = @([decimal]9, 40, 0, 8, 9)
}
$cash = [decimal]318
$undrawnABL = [decimal]741
$maturities = [ordered]@{ '2028'= [decimal]444; '2029'= [decimal]232; '2030'= [decimal]844; '2033'= [decimal]284; '2035'= [decimal]802; '2036'= [decimal]575; '2037'= [decimal]201 }
$coverShares = [decimal]197.824759
$quarterDilutiveAwards = [decimal]1
$settlement = [decimal]88
$tariffBenefit = [decimal]80
$transitionTrailing = [decimal]45
$fy25AdjustedEBIT = [decimal]1156
$fy24DepreciatedAssetBase = [decimal]1127 + 81 + 734 - 338 + 628 + 165
$fy25DepreciatedAssetBase = [decimal]1127 + 66 + 699 - 465 + 628 + 165
$illustrativeTax = [decimal]0.25
$fy24BuybackShares = [decimal]10.425
$fy25BuybackShares = [decimal]15.072
$annualBuybackSpend = [decimal]400
$leasesCurrent = [decimal]198
$leasesLongTerm = [decimal]914
$q4FY25Sales = [decimal]2724
$ytd26AdjustedEBIT = [decimal]497
$ytd25AdjustedEBIT = [decimal]542
$q4FY25AdjustedNI = [decimal]415
$ytd26AdjustedNI = [decimal]242
$cashTariffRefundAndInterest = [decimal]85
if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) {
    throw 'Decimal multiplication check failed.'
}
$trailing = @{}
$results = foreach ($line in $filingRows.Keys) {
    $values = $filingRows[$line]
    $trailing[$line] = $values[0] + $values[3] - $values[4]
    [pscustomobject]@{Line=$line; LTM=$trailing[$line]; FY25=$values[0]; FY24=$values[1]; FY23=$values[2]}
}
$results | Format-Table -AutoSize
$wc = for ($i=0; $i -lt 5; $i++) {
    -($filingRows['Receivables cash flow'][$i] + $filingRows['Inventory cash flow'][$i] + $filingRows['Payables and accruals cash flow'][$i])
}
$wcBroad = for ($i=0; $i -lt 5; $i++) {
    $wc[$i] - $filingRows['Other assets and liabilities CF'][$i]
}
$debt = [decimal]0
foreach ($maturity in $maturities.Values) { $debt += $maturity }
$ebit = $trailing['Operating income']
$interest = $trailing['Interest expense']
$assetBase = ($fy24DepreciatedAssetBase + $fy25DepreciatedAssetBase) / 2
[pscustomobject]@{
    WorkingCapitalInvestmentLTM = $wc[0] + $wc[3] - $wc[4]
    WorkingCapitalInvestmentFY25FY24FY23 = ($wc[0..2] -join ', ')
    BroadWorkingCapitalLTM = $wcBroad[0] + $wcBroad[3] - $wcBroad[4]
    BroadWorkingCapitalFY25FY24FY23 = ($wcBroad[0..2] -join ', ')
    AdjustedEBIT = $ebit - $settlement + $transitionTrailing
    EBITExcludingSettlementAndTariff = $ebit - $settlement - $tariffBenefit
    EBITAlsoExcludingTransformation = $ebit - $settlement - $tariffBenefit + $transitionTrailing
    InterestCoverageReported = [decimal]::Round($ebit / $interest, 2)
    InterestCoverageExcludingSpecials = [decimal]::Round(($ebit - $settlement - $tariffBenefit + $transitionTrailing) / $interest, 2)
    GrossNotePrincipal = $debt
    NetNotePrincipal = $debt - $cash
    CashAndUndrawnABL = $cash + $undrawnABL
    PointInTimeDilutedSharesProxyMillions = $coverShares + $quarterDilutiveAwards
    FY25AverageOperatingAssetProxy = $assetBase
    FY25AfterTaxOperatingReturnProxyPct = [decimal]::Round(100 * $fy25AdjustedEBIT * (1 - $illustrativeTax) / $assetBase, 2)
    FY24AverageBuybackPrice = [decimal]::Round($annualBuybackSpend / $fy24BuybackShares, 2)
    FY25AverageBuybackPrice = [decimal]::Round($annualBuybackSpend / $fy25BuybackShares, 2)
    OperatingLeaseLiabilities = $leasesCurrent + $leasesLongTerm
    FY25HolidayQuarterSharePct = [decimal]::Round(100 * $q4FY25Sales / $filingRows['Net sales'][0], 2)
    YTD26AdjustedEBITExTariff = $ytd26AdjustedEBIT - $tariffBenefit
    YTD26AdjustedEBITExTariffYoYPct = [decimal]::Round(100 * (($ytd26AdjustedEBIT - $tariffBenefit) / $ytd25AdjustedEBIT - 1), 2)
    LTMCompanyAdjustedNetIncome = $q4FY25AdjustedNI + $ytd26AdjustedNI
    LTMReportedCFOExGrossCashWindfalls = $trailing['Cash from operations'] - $settlement - $cashTariffRefundAndInterest
    FY25AverageStoreGrossProfitProxyThousands = [decimal]::Round([decimal]2921 * 3189 / 7291, 0)
}

