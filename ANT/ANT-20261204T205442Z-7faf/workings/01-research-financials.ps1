$ErrorActionPreference = 'Stop'
# Anthropic 424B4 F-8 and F-13; MD&A Adjusted Operating Income.
# USD millions, FY2023, FY2024, FY2025, 9M2025, 9M2026.
$line = [ordered]@{
    Revenue = [decimal[]]@(41,386,4585,2545,33242)
    EBIT = [decimal[]]@(-551,-2980,-8060,-5224,-1260)
    NetIncome = [decimal[]]@(-1531,-8309,-41965,-25107,-104039)
    FunctionalCostOfRevenue = [decimal[]]@(26,752,2773,1796,4812)
    FunctionalResearchAndDevelopment = [decimal[]]@(422,2275,6338,3594,19240)
    Compute = [decimal[]]@(433,2522,7326,4381,18808)
    Personnel = [decimal[]]@(95,454,1839,1027,4863)
    SalesMarketingPartnerships = [decimal[]]@(2,43,568,322,5529)
    OtherOperatingAdministrative = [decimal[]]@(62,347,1412,539,5302)
    DA = [decimal[]]@(3,21,40,24,250)
    PPE = [decimal[]]@(2,15,131,111,925)
    SBCExpense = [decimal[]]@(29,192,1165,591,3255)
    SBCNonCash = [decimal[]]@(29,192,1158,584,3255)
    ReceivablesCash = [decimal[]]@(-10,-90,-834,-500,-7076)
    PrepaidAndOtherCash = [decimal[]]@(-1253,-3190,1771,779,1435)
    PayablesAndOtherCash = [decimal[]]@(84,222,2079,1867,4377)
    DeferredRevenueCash = [decimal[]]@(7,21,241,194,1702)
    LeasedAssetsPrepaidCash = [decimal[]]@(0,0,54,51,1955)
    OtherInvestingCash = [decimal[]]@(0,7,23,23,248)
    FinanceLeasePrincipalCash = [decimal[]]@(0,0,0,0,88)
    CFO = [decimal[]]@(-1627,-5692,-2637,-2024,6569)
    LitigationCharge = [decimal[]]@(0,0,1500,1500,0)
    DonationMatchingCharge = [decimal[]]@(0,0,541,0,2086)
    FairValueLegacy = [decimal[]]@(1045,5434,34308,20107,94324)
    FairValueOther = [decimal[]]@(0,0,0,0,10277)
    Consumption = [decimal[]]@(39,288,3796,2125,26306)
    Subscription = [decimal[]]@(2,98,789,420,6936)
    InterestIncome = [decimal[]]@(69,106,431,239,2359)
}
$acquisitionFY25 = [decimal]171
$acquisition9M26 = [decimal]306 + [decimal]283
$repurchaseFinancing = [decimal]149
$repurchaseCompensation = [decimal]7
$stockFY24 = [decimal]1779060
$stockFY25 = [decimal]1901267
$stockSept26 = [decimal]2168788 + [decimal]30643
$us9M26 = [decimal]23470
function Get-TrailingTotal([decimal[]]$values) {
    $values[2] - $values[3] + $values[4]
}
if ((Get-TrailingTotal @(0,0,20,12,15)) -ne 23) { throw 'TTM self-check failed' }
$line.WorkingCapitalInvestment = @(0..4 | ForEach-Object {
    -($line.ReceivablesCash[$_] + $line.PrepaidAndOtherCash[$_] +
      $line.PayablesAndOtherCash[$_] + $line.DeferredRevenueCash[$_])
})
$line.EBITBeforeBartz = @(0..4 | ForEach-Object { $line.EBIT[$_] + $line.LitigationCharge[$_] })
$line.CFOLessPPEandLeasePrepayments = @(0..4 | ForEach-Object {
    $line.CFO[$_] - $line.PPE[$_] - $line.LeasedAssetsPrepaidCash[$_]
})
$rows = foreach ($name in $line.Keys) {
    $values = $line[$name]
    [pscustomobject]@{ Line=$name; TTM=(Get-TrailingTotal $values); FY2025=$values[2]; FY2024=$values[1]; FY2023=$values[0] }
}
$rows | Format-Table -AutoSize
[pscustomobject]@{
    FY25EBITMargin = $line.EBIT[2] / $line.Revenue[2]
    TTMEBITMargin = (Get-TrailingTotal $line.EBIT) / (Get-TrailingTotal $line.Revenue)
    FY25ComputePerRevenue = $line.Compute[2] / $line.Revenue[2]
    TTMComputePerRevenue = (Get-TrailingTotal $line.Compute) / (Get-TrailingTotal $line.Revenue)
    KnownTTMAcquisitionConsideration = $acquisitionFY25 + $acquisition9M26
    GrossBuybackCash = $repurchaseFinancing + $repurchaseCompensation
    StockIncreaseFY25 = $stockFY25 / $stockFY24 - 1
    StockIncreaseSept26FromFY24 = $stockSept26 / $stockFY24 - 1
    USBillingShare9M26 = $us9M26 / $line.Revenue[4]
} | Format-List

