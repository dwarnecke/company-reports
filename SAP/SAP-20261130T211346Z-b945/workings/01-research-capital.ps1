$ErrorActionPreference = 'Stop'
$usdPerEur = [decimal]'1.0894'

# Share counts in millions, except the stated ratio.
$issued = [decimal]'1228.5'
$juneTreasury = [decimal]'74.3'
$trancheTwoPurchasesToNovember20 = [decimal]'11.590531'
$q3BasicWeightedAverage = [decimal]1150
$q3DilutedWeightedAverage = [decimal]1157
$q3ProgramPurchases = [decimal]25205983
$trancheOnePurchases = [decimal]16280097
# Tranche 2 daily transactions after September 30, through the November 20 disclosure.
# Each row contains trade date, shares and consideration in EUR.
$postQuarterTrades = @(
    "2026-10-01,10000,1866261.00",
    "2026-10-02,10000,1862771.00",
    "2026-10-05,10000,1863214.00",
    "2026-10-06,10000,1888545.00",
    "2026-10-07,10000,1873055.00",
    "2026-10-08,10000,1877576.00",
    "2026-10-09,10000,1913519.00",
    "2026-10-12,10000,1938202.00",
    "2026-10-13,10000,1960188.00",
    "2026-10-14,10000,1976736.00",
    "2026-10-15,8222,1638980.88",
    "2026-10-16,10000,2020080.00",
    "2026-10-19,10000,1993506.00",
    "2026-10-20,10000,2015686.00",
    "2026-10-21,10000,2058571.00",
    "2026-10-22,2848,590704.82",
    "2026-10-23,10000,2134734.00",
    "2026-10-26,10000,2148032.00",
    "2026-10-27,10000,2140349.00",
    "2026-10-28,10000,2119346.00",
    "2026-10-29,10000,2093269.00",
    "2026-10-30,10000,2124310.00",
    "2026-11-02,10000,2095977.00",
    "2026-11-03,429395,87766835.12",
    "2026-11-04,6017,1266715.69",
    "2026-11-05,10000,2176284.00",
    "2026-11-06,10000,2102437.00",
    "2026-11-09,10000,2136296.00",
    "2026-11-10,10000,2106190.00",
    "2026-11-11,10000,2102819.00",
    "2026-11-12,10000,2106310.00",
    "2026-11-13,10000,2135620.00",
    "2026-11-16,10000,2134827.00",
    "2026-11-17,419163,84955663.43",
    "2026-11-18,495000,97994358.00",
    "2026-11-19,506700,95396561.01",
    "2026-11-20,507300,93339750.36"
)
# Exact share reissuances since June and purchases after the latest notice were unavailable.
$netOtherShareChangesSinceJune = [decimal]0
$ordinarySharesPerAdr = [decimal]1

# SAP fixed income page, H1 report note E.2, Q3 statement sections B and C.
# Monetary inputs are in EUR millions.
$bondMaturities = [ordered]@{
    '2027' = 1000
    '2028' = 1800
    '2029' = 1650
    '2030' = 500
    '2031' = 2100
    '2033' = 1000
}
$commercialPaper = [decimal]500
$additionalDisclosedNominalBorrowing = [decimal]0
$septCash = [decimal]9364
$septReportedNetLiquidity = [decimal]2213
$septCurrentOtherFinancialAssets = [decimal]1633
$septNoncurrentOtherFinancialAssets = [decimal]8300
$septCurrentFinancialLiabilities = [decimal]2053
$septNoncurrentFinancialLiabilities = [decimal]8535
$septMinorityInterest = [decimal]513
$juneLeaseLiabilities = [decimal]1735
$fy25Cash = [decimal]8220
$fy25CurrentTimeDeposits = [decimal]1311
$fy25NominalDebt = [decimal]6150
$fy25LeaseLiabilities = [decimal]1684
$juneCashAndTimeDeposits = [decimal]11407
$juneCarryingDebt = [decimal]8205

if (([decimal]100 * $usdPerEur) -ne [decimal]'108.94') {
    throw 'Known conversion failed'
}
'Known calculation: EUR 100 x 1.0894 = USD 108.94'
$basic = ($issued - $juneTreasury - $trancheTwoPurchasesToNovember20 +
    $netOtherShareChangesSinceJune) / $ordinarySharesPerAdr
$increment = ($q3DilutedWeightedAverage - $q3BasicWeightedAverage) / $ordinarySharesPerAdr
[decimal]$observedPostQuarterShares = 0
[decimal]$observedPostQuarterCost = 0
foreach ($trade in $postQuarterTrades) {
    $tradeFields = $trade -split ','
    $observedPostQuarterShares += [decimal]$tradeFields[1]
    $observedPostQuarterCost += [decimal]$tradeFields[2]
}
$expectedPostQuarterShares = $trancheTwoPurchasesToNovember20 * 1000000 -
    ($q3ProgramPurchases - $trancheOnePurchases)
if ($observedPostQuarterShares -ne $expectedPostQuarterShares) {
    throw 'Post-quarter trades do not reconcile to published repurchase counts'
}
'Disclosed post-quarter shares through November 20: {0:F0}' -f $observedPostQuarterShares
'Estimated basic ADR equivalents (millions): {0:F3}' -f $basic
'Estimated diluted ADR equivalents (millions): {0:F3}' -f ($basic + $increment)
'Latest reported Q3 diluted weighted-average ADR equivalents (millions): {0:F0}' -f
    ($q3DilutedWeightedAverage / $ordinarySharesPerAdr)

function Write-Amount($Name, [decimal]$Eur) {
    '{0} | {1:F2} | {2:F2}' -f $Name, $Eur, ($Eur * $usdPerEur)
}
'Financial amounts | EURm | USDm'
$faceBonds = [decimal]0
foreach ($maturity in $bondMaturities.GetEnumerator()) {
    Write-Amount ('Notes due ' + $maturity.Key) $maturity.Value
    $faceBonds += [decimal]$maturity.Value
}
$faceDebt = $faceBonds + $commercialPaper + $additionalDisclosedNominalBorrowing
Write-Amount 'Commercial paper within a year' $commercialPaper
Write-Amount 'September disclosed face debt' $faceDebt
Write-Amount 'September cash and equivalents' $septCash
Write-Amount 'September reported net liquidity before leases' $septReportedNetLiquidity
Write-Amount 'September implied cash and short-term deposits' ($septReportedNetLiquidity + $faceDebt)
$knownPostQuarterBuybackCash = $observedPostQuarterCost / 1000000
Write-Amount 'Known post-quarter repurchase trade value' $knownPostQuarterBuybackCash
Write-Amount 'September net liquidity less known repurchase trade value' (
    $septReportedNetLiquidity - $knownPostQuarterBuybackCash)
Write-Amount 'September cash less disclosed face debt' ($septCash - $faceDebt)
Write-Amount 'September other current financial assets' $septCurrentOtherFinancialAssets
Write-Amount 'September other non-current financial assets' $septNoncurrentOtherFinancialAssets
Write-Amount 'September current financial liabilities' $septCurrentFinancialLiabilities
Write-Amount 'September non-current financial liabilities' $septNoncurrentFinancialLiabilities
Write-Amount 'September book minority interest' $septMinorityInterest
Write-Amount 'June lease liabilities' $juneLeaseLiabilities
Write-Amount 'June group liquidity' $juneCashAndTimeDeposits
Write-Amount 'June financial debt carrying amount' $juneCarryingDebt
Write-Amount 'FY25 cash and equivalents' $fy25Cash
Write-Amount 'FY25 nominal financial debt' $fy25NominalDebt
Write-Amount 'FY25 group net liquidity before leases' ($fy25Cash + $fy25CurrentTimeDeposits - $fy25NominalDebt)
Write-Amount 'FY25 group net liquidity after leases' (
    $fy25Cash + $fy25CurrentTimeDeposits - $fy25NominalDebt - $fy25LeaseLiabilities)
