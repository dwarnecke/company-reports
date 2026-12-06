$ErrorActionPreference = 'Stop'
$UberMinimumCash = [decimal]2.5
$DoordashMinimumCash = [decimal]0.5
$NormalTax = [decimal]0.24
$UberEBIT = [decimal]5.565
$UberEquity = [decimal[]]@(22.383,27.918)
$UberRedeemableMinority = [decimal[]]@(0.093,0.165)
$UberDebt = [decimal[]]@(8.347,10.521)
$UberFinanceLeases = [decimal[]]@(0.310,0.222)
$UberCashAndShortTerm = [decimal[]]@(6.977,7.633)
$UberInvestments = [decimal[]]@(8.762,9.465)
$DoordashEBIT = [decimal]0.723
$DoordashEquityIncludingRedeemableMinority = [decimal[]]@(7.810,10.046)
$DoordashDebt = [decimal[]]@(0,2.724)
$DoordashUnrestrictedCashAndInvestments = [decimal[]]@(6.176,6.343)
$OfferEquityEur = [decimal]13
$UsdPerEur = [decimal]1.0801
$TargetRevenueEur = [decimal]14.0596
$TargetUnderwrittenRetainedBookingsUSD = [decimal]42
$TargetUnderwrittenDisposedBookingsUSD = [decimal]11

if (([decimal]110 / [decimal]1.10) -ne [decimal]100) { throw 'Decimal check failed.' }
$UberCapital = for ($Index=0; $Index -lt 2; $Index++) {
    $UberEquity[$Index] + $UberRedeemableMinority[$Index] + $UberDebt[$Index] +
        $UberFinanceLeases[$Index] - ($UberCashAndShortTerm[$Index] - $UberMinimumCash) -
        $UberInvestments[$Index]
}
$DoordashCapital = for ($Index=0; $Index -lt 2; $Index++) {
    $DoordashEquityIncludingRedeemableMinority[$Index] + $DoordashDebt[$Index] -
        ($DoordashUnrestrictedCashAndInvestments[$Index] - $DoordashMinimumCash)
}
[pscustomobject]@{
    UberBeginningCapital2025 = $UberCapital[0]
    UberEndingCapital2025 = $UberCapital[1]
    Uber2025NOPAT = $UberEBIT * (1 - $NormalTax)
    Uber2025ROIC = $UberEBIT * (1 - $NormalTax) / (($UberCapital[0]+$UberCapital[1])/2)
    DoordashBeginningCapital2025 = $DoordashCapital[0]
    DoordashEndingCapital2025 = $DoordashCapital[1]
    Doordash2025ROIC = $DoordashEBIT * (1 - $NormalTax) / (($DoordashCapital[0]+$DoordashCapital[1])/2)
    TargetFullEquityUSD = $OfferEquityEur * $UsdPerEur
    Target2025IFRSRevenueUSD = $TargetRevenueEur * $UsdPerEur
    Target2025RetainedRevenueProxy = $TargetRevenueEur * $UsdPerEur * $TargetUnderwrittenRetainedBookingsUSD /
        ($TargetUnderwrittenRetainedBookingsUSD + $TargetUnderwrittenDisposedBookingsUSD)
} | Format-List
