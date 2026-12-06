Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ECB reference fixing for November 30, 2026. Amounts are millions unless noted.
$usdPerEuro = [decimal]1.0894d
$gbpPerEuro = [decimal]0.83490d
# Uber 2026 Q3 10-Q Note 5 and Sept. 9 Euro note pricing term sheet.
$maturities = @(
    # The $1,150m Aurora exchangeable note is shown at $1,200m fair value in Note 5.
    @{ Year = 2028; DollarPrincipal = 2875; EuroPrincipal = 0; FiledNote5USD = 2925 }
    @{ Year = 2029; DollarPrincipal = 1500; EuroPrincipal = 750; FiledNote5USD = 2352 }
    @{ Year = 2030; DollarPrincipal = 1250; EuroPrincipal = 0; FiledNote5USD = 1250 }
    @{ Year = 2031; DollarPrincipal = 1000; EuroPrincipal = 0; FiledNote5USD = 1000 }
    @{ Year = 2032; DollarPrincipal = 0; EuroPrincipal = 1000; FiledNote5USD = 1136 }
    @{ Year = 2034; DollarPrincipal = 1500; EuroPrincipal = 1000; FiledNote5USD = 2636 }
    @{ Year = 2035; DollarPrincipal = 1250; EuroPrincipal = 0; FiledNote5USD = 1250 }
    @{ Year = 2038; DollarPrincipal = 0; EuroPrincipal = 1000; FiledNote5USD = 1136 }
    @{ Year = 2046; DollarPrincipal = 0; EuroPrincipal = 750; FiledNote5USD = 852 }
    @{ Year = 2054; DollarPrincipal = 1250; EuroPrincipal = 0; FiledNote5USD = 1250 }
)
$cash = [decimal]9558
$shortTermInvestments = [decimal]510
$revolver = [decimal]7700
$revolverLettersOfCredit = [decimal]351
$restrictedCashAndInvestments = [decimal[]]@(616, 1988, 8768)
$insuranceReserves = [decimal[]]@(4220, 9489)
$seniorNoteIssuanceDiscountAndFees = [decimal]123
$oct30Shares = [decimal]2041.898070d
$q3DilutedShares = [decimal]2050.324d
$q3BasicShares = [decimal]2038.364d
$unvestedRSUs = [decimal]65.539d
$outstandingOptions = [decimal]5.549d
$yearEndBasicShares = [decimal[]]@(2071.144d, 2107.953d, 2067.905d, 2039.285d)
$sharesRepurchased = [decimal[]]@(17.792d, 79.978d, 56.627d)
$repurchaseCash = [decimal[]]@(1252, 6523, 4279)
$targetGMV = [decimal]49196.8d
$targetNetFCFBeforeExtraordinaryItems = [decimal]250
$targetAdjustedEBITDA = [decimal]903
$targetOfferShares = [decimal]51116174 / [decimal]0.1668d
$targetOfferPerShare = [decimal]41.50d
$originalBridge = [decimal]14200
$targetTermLoan = [decimal]4000
$vatAmountsGBP = [decimal[]]@(2600, 1400, 1200)

# Known check: 7.7bn minus 0.35bn = 7.35bn.
if (([decimal]7.7d - [decimal]0.35d) -ne [decimal]7.35d) { throw 'Liquidity check failed' }

$reportedDebtBeforeCosts = [decimal]0
$valuationDatePrincipal = [decimal]0
$maturities | ForEach-Object {
    $converted = [decimal]$_.DollarPrincipal + [decimal]$_.EuroPrincipal * $usdPerEuro
    $reportedDebtBeforeCosts += [decimal]$_.FiledNote5USD
    $valuationDatePrincipal += $converted
    [pscustomobject]@{ Year = $_.Year; DollarPrincipal = $_.DollarPrincipal; EuroPrincipal = $_.EuroPrincipal; FiledNote5USD = $_.FiledNote5USD; ValuationDateUSD = $converted }
} | Format-Table -AutoSize

$usdPerGBP = $usdPerEuro / $gbpPerEuro
$unrestrictedLiquidity = $cash + $shortTermInvestments
$netRevolver = $revolver - $revolverLettersOfCredit
$restrictedTotal = [decimal]0
foreach ($amount in $restrictedCashAndInvestments) { $restrictedTotal += $amount }
$reservesTotal = $insuranceReserves[0] + $insuranceReserves[1]
$outstandingAwardsGross = $unvestedRSUs + $outstandingOptions
$retiredCashPrices = for ($i = 0; $i -lt $repurchaseCash.Count; $i++) { [decimal]::Round($repurchaseCash[$i] / $sharesRepurchased[$i], 2) }
$summary = [ordered]@{
    FiledDebtBeforeIssuanceCostsUSD = $reportedDebtBeforeCosts
    ValuationDatePrincipalUSD = $valuationDatePrincipal
    FiledNetCarryingDebt = $reportedDebtBeforeCosts - $seniorNoteIssuanceDiscountAndFees
    UnrestrictedCashAndShortTermInvestments = $unrestrictedLiquidity
    UnusedRevolver = $netRevolver
    CashAndUnusedRevolver = $unrestrictedLiquidity + $netRevolver
    FiledDebtBeforeCostsLessUnrestrictedLiquidity = $reportedDebtBeforeCosts - $unrestrictedLiquidity
    ContractualPrincipalAtFixingLessUnrestrictedLiquidity = $valuationDatePrincipal - $unrestrictedLiquidity
    RestrictedCashAndInvestments = $restrictedTotal
    TotalInsuranceReserves = $reservesTotal
    CurrentDilutedSharesProxy = $oct30Shares + $q3DilutedShares - $q3BasicShares
    OutstandingRestrictedUnitsAndOptionsGross = $outstandingAwardsGross
    Sep26ShareChangeVersusDec25 = $yearEndBasicShares[3] - $yearEndBasicShares[2]
    LatestShareChangeVersusDec24Percent = [decimal]::Round(($oct30Shares / $yearEndBasicShares[1] - 1) * 100, 2)
    RepurchaseCashPrice2024 = $retiredCashPrices[0]
    RepurchaseCashPrice2025 = $retiredCashPrices[1]
    RepurchaseCashPrice9M2026 = $retiredCashPrices[2]
    TargetOfferPerShareUSD = $targetOfferPerShare * $usdPerEuro
    TargetImpliedShares = [decimal]::Round($targetOfferShares)
    TargetImpliedEquityValueUSD = [decimal]::Round($targetOfferShares * $targetOfferPerShare * $usdPerEuro / 1000000, 2)
    TargetTermLoanUSD = $targetTermLoan * $usdPerEuro
    TargetRemainingBridgeUSD = ($originalBridge - $targetTermLoan) * $usdPerEuro
    TargetCombinedFacilitiesUSD = $originalBridge * $usdPerEuro
    TargetFY2025GMV_USD = $targetGMV * $usdPerEuro
    TargetFY2025AdjEBITDA_USD = $targetAdjustedEBITDA * $usdPerEuro
    TargetFY2025FCFBeforeExtraordinaryItems_USD = $targetNetFCFBeforeExtraordinaryItems * $usdPerEuro
    HMRCAtFixingTotalUSD = [decimal]::Round($vatAmountsGBP[0] * $usdPerGBP, 2)
    HMRCAtFixingPaidUSD = [decimal]::Round($vatAmountsGBP[1] * $usdPerGBP, 2)
    HMRCAtFixingOutstandingUSD = [decimal]::Round($vatAmountsGBP[2] * $usdPerGBP, 2)
}
[pscustomobject]$summary | Format-List
