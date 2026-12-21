$ErrorActionPreference = 'Stop'
# Figures are in USD thousands, except share counts and the coupon.
# Order: FY2025, FY2024, FY2023, nine months 2026, nine months 2025.
$inputs = [ordered]@{
    Revenue = @(3510,37314,371206,24308,2646)
    OperatingIncome = @(-664571,-466566,-222538,-377562,-509807)
    NetIncome = @(-581599,-366252,-153610,-325522,-450986)
    DepreciationAndAmortization = @(19479,19259,19837,12837,13818)
    CapitalExpenditure = @(914,1901,9470,1566,397)
    ReceivablesCashFlow = @(25000,175000,-200000,0,25000)
    PrepaidAndOtherAssetsCashFlow = @(3337,5285,23219,-5267,-515)
    PayablesAndAccrualsCashFlow = @(44894,-27283,-20247,2294,40473)
    DeferredRevenueCashFlow = @(-397,-1949,5794,-13225,-2550)
    OtherLiabilitiesCashFlow = @(4258,9624,110,3980,-9296)
    StockCompensation = @(72499,86567,81028,51601,54423)
    CashPurchasedIPRD = @(25000,0,2500,1648,25000)
    AcquiredIPRDExpense = @(96253,0,0,14148,96253)
    ExpensedInternalRD = @(284806,310236,387332,207614,201280)
    EquitySecurityPurchases = @(9700,23183,0,22843,9700)
    OperatingCashFlow = @(-345014,-142774,-260375,-282079,-252461)
    CollaborationExpenseNet = @(213480,120667,130250,127505,159777)
}
$cashAndSecurities = [decimal]192027 + 2080521 + 4021
$notePrincipal = [decimal]600000
$noteCoupon = [decimal]0.017308
$basicShares = [decimal]97000813
$stockOptions = [decimal]6647199
$unvestedShares = [decimal]1976199
$espp = [decimal]5179
$conversionShares = [decimal]7837020

$testGrowth = [decimal]1
foreach ($period in 1..2) { $testGrowth *= [decimal]1.1 }
if ($testGrowth -ne [decimal]1.21) { throw 'Decimal multiplication check failed.' }
Write-Output 'Decimal multiplication check passed (1.1 x 1.1 = 1.21).'

$inputs['WorkingCapitalInvestment'] = foreach ($i in 0..4) {
    -([decimal]$inputs.ReceivablesCashFlow[$i] + $inputs.PrepaidAndOtherAssetsCashFlow[$i] +
        $inputs.PayablesAndAccrualsCashFlow[$i] + $inputs.DeferredRevenueCashFlow[$i] +
        $inputs.OtherLiabilitiesCashFlow[$i])
}
$inputs.GetEnumerator() | ForEach-Object {
    $values = $_.Value
    [pscustomobject][ordered]@{
        Line = $_.Key
        LTM = ([decimal]$values[0] + $values[3] - $values[4]) / 1000
        FY2025 = [decimal]$values[0] / 1000
        FY2024 = [decimal]$values[1] / 1000
        FY2023 = [decimal]$values[2] / 1000
        NineMonths2026 = [decimal]$values[3] / 1000
        NineMonths2025 = [decimal]$values[4] / 1000
    }
} | Format-Table -AutoSize
[pscustomobject][ordered]@{
    CashAndSecuritiesMillions = $cashAndSecurities / 1000
    CashLessPrincipalMillions = ($cashAndSecurities - $notePrincipal) / 1000
    FullYearCashCouponMillions = $notePrincipal * $noteCoupon / 1000
    LatestBasicShares = $basicShares
    GrossDilutedExcludingNotes = $basicShares + $stockOptions + $unvestedShares + $espp
    GrossIfConvertedShares = $basicShares + $stockOptions + $unvestedShares + $espp + $conversionShares
} | Format-List
