# ServiceNow research-stage debt, liquidity, and share-count calculations.
# Source units are USD millions and millions of shares.

# Inputs at September 30, 2026 unless stated otherwise.
$cash = [decimal]2393
$currentMarketableSecurities = [decimal]2214
$longTermMarketableSecurities = [decimal]2354
$commercialPaperPrincipal = [decimal]2100
$seniorNotes = [ordered]@{
    Due2028 = [decimal]750; Due2030 = [decimal]1500; Due2031 = [decimal]600
    Due2033 = [decimal]650; Due2036 = [decimal]1250; Due2056 = [decimal]750
}
$currentDebtCarryingValue = [decimal]2086
$longTermDebtCarryingValue = [decimal]5438
$commonSharesOutstanding = [decimal]1037.917
$commonSharesOutstandingDecember2025 = [decimal]1047.278
$quarterDilutedWeightedAverageShares = [decimal]1043.011
$nineMonthDilutedWeightedAverageShares = [decimal]1038.593
$restrictedStockUnitsOutstanding = [decimal]41.808
$restrictedStockUnitsExpectedToVest = [decimal]36.402
$optionsOutstanding = [decimal]6.900
$sharesIssuedFromEmployeePlans9m2026 = [decimal]10.8
$sharesRepurchased9m2026 = [decimal]20.1
$acquisitionCashFy2025 = [decimal]1084
$acquisitionCash9m2026 = [decimal]9167
$acquisitionCash9m2025 = [decimal]215
$moveworksStockConsideration = [decimal]1467

function Sum-DecimalValues([System.Collections.IDictionary]$items) {
    $sum = [decimal]0
    foreach ($value in $items.Values) { $sum += [decimal]$value }
    return $sum
}

$knownCheck = [decimal]7 - [decimal]4
if ($knownCheck -ne [decimal]3) { throw "Decimal arithmetic check failed." }

$liquidFinancialAssets = $cash + $currentMarketableSecurities + $longTermMarketableSecurities
$seniorNotePrincipal = Sum-DecimalValues $seniorNotes
$grossDebtPrincipal = $commercialPaperPrincipal + $seniorNotePrincipal
$debtCarryingValue = $currentDebtCarryingValue + $longTermDebtCarryingValue
$netDebtAgainstCashAndMarketableSecurities = $grossDebtPrincipal - $liquidFinancialAssets
$ttmAcquisitionCash = $acquisitionCashFy2025 + $acquisitionCash9m2026 - $acquisitionCash9m2025
$ttmCashPlusDisclosedMoveworksStock = $ttmAcquisitionCash + $moveworksStockConsideration
$pointShareChange = $commonSharesOutstanding - $commonSharesOutstandingDecember2025
$roundedIssuanceLessRepurchases = $sharesIssuedFromEmployeePlans9m2026 - $sharesRepurchased9m2026

Write-Output "Known decimal check: 7 - 4 = $knownCheck"
Write-Output ('Cash plus current and long-term marketable securities: ${0:N0}m' -f $liquidFinancialAssets)
Write-Output ('Senior-note principal: ${0:N0}m' -f $seniorNotePrincipal)
Write-Output ('Gross debt principal including commercial paper: ${0:N0}m' -f $grossDebtPrincipal)
Write-Output ('Debt carrying value: ${0:N0}m' -f $debtCarryingValue)
Write-Output ('Net debt versus cash and marketable securities, principal basis: ${0:N0}m' -f $netDebtAgainstCashAndMarketableSecurities)
Write-Output ('TTM acquisition cash: ${0:N0}m' -f $ttmAcquisitionCash)
Write-Output ('TTM acquisition cash plus disclosed Moveworks stock consideration: ${0:N0}m (not gross purchase consideration; cash is net of acquired cash)' -f $ttmCashPlusDisclosedMoveworksStock)
Write-Output ("Point-in-time common shares outstanding: {0:N3}m" -f $commonSharesOutstanding)
Write-Output ("Point share-count change from Dec-2025 to Sep-2026: {0:N3}m" -f $pointShareChange)
Write-Output ("Rounded employee-plan issuance less repurchases in 9M2026: {0:N1}m" -f $roundedIssuanceLessRepurchases)
Write-Output ("Q3 / 9M diluted weighted-average shares: {0:N3}m / {1:N3}m" -f $quarterDilutedWeightedAverageShares, $nineMonthDilutedWeightedAverageShares)
Write-Output ("RSUs outstanding / expected to vest / options outstanding: {0:N3}m / {1:N3}m / {2:N3}m" -f $restrictedStockUnitsOutstanding, $restrictedStockUnitsExpectedToVest, $optionsOutstanding)
