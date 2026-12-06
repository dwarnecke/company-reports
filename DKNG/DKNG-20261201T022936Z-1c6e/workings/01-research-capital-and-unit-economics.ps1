$ErrorActionPreference = 'Stop'

# Q3 2026 Form 10-Q, cover and Notes 5, 8 and 11. USD millions and millions of shares.
$basicShares = [decimal]498.291090
$optionShares = [decimal]15.447
$optionAverageStrike = [decimal]10.34
$timeBasedRSUs = [decimal]18.190
$performanceRSUs = [decimal]13.288 + [decimal]0.162
$convertShares = [decimal]9.963
$cash = [decimal]1100.921
$undrawnRevolver = [decimal]738.1
$revolverCommitments = [decimal]750
$revolverTestShare = [decimal]0.40
$termB1 = [decimal]591
$termB2 = [decimal]700
$converts = [decimal]945
$termB1Rate = [decimal]0.0554
$termB2Rate = [decimal]0.0567
$cashInterestTTM = [decimal]27.881 - [decimal]18.630 + [decimal]29.602
$adjustedEBITDATTM = [decimal]619.987 - [decimal]276.785 - [decimal]34.449
$referenceSharePrice = [decimal]17.83 # November 30 regular close, market-data cross-check.

# FY2025 Form 10-K, statements of equity and cash flows, Item 7. Q3 2026 10-Q, same statements and Item 2.
$buybackPeriods = 'FY2024', 'FY2025', '9M2026'
$repurchaseCosts = [decimal[]](48.067, 571.528, 154.218)
$repurchaseShares = [decimal[]](1.142, 15.969, 5.542)
$shareCount2023 = [decimal]472.697
$revenue2025 = [decimal]6054.525
$revenue2024 = [decimal]4767.699
$ebit2025 = [decimal]-15.817
$ebit2024 = [decimal]-608.999
$bookHandle2025 = [decimal]53553.697
$bookHandle2024 = [decimal]48061.148
$bookRevenue2025 = [decimal]3827.091
$bookRevenue2024 = [decimal]2902.857
$iGamingRevenue2025 = [decimal]1804.613
$monthlyPayers2025 = [decimal]4.0
$grossProfit2025 = [decimal]2497.578
$marketing2025 = [decimal]1379.880
$monthlyPayersQ32026 = [decimal]4.1
$revenueQ32026 = [decimal]1329.063
$costOfRevenueQ32026 = [decimal]900.011
$marketingQ32026 = [decimal]605.664

# New York State Gaming Commission FY2025/26 monthly reports, total rows. USD.
$nyHandle = [decimal]26158369010
$nyGGR = [decimal]2598374856
$dkHandle = [decimal]8991076879
$dkGGR = [decimal]877153549
$fdHandle = [decimal]9264892817
$fdGGR = [decimal]1117440150

# DraftKings Q3 2026 earnings presentation, slide 9, rounded management inputs.
$predictionVolume = [decimal]7800
$exchangeTakeRate = [decimal]0.111
$draftKingsGrossShare = [decimal]0.656
$predictionPromoRate = [decimal]0.18
$predictionAdjustedGrossMargin = [decimal]0.75

$knownPresentValue = [decimal]105 / ([decimal]1 + [decimal]0.05)
if ($knownPresentValue -ne [decimal]100) { throw 'Known arithmetic check failed.' }

$incrementalOptionShares = [decimal]0
if ($referenceSharePrice -gt $optionAverageStrike) {
    $incrementalOptionShares = $optionShares * ([decimal]1 - $optionAverageStrike / $referenceSharePrice)
}
$timeBasedShares = $basicShares + $incrementalOptionShares + $timeBasedRSUs
$targetDilutedShares = $timeBasedShares + $performanceRSUs
$grossPrincipal = $termB1 + $termB2 + $converts
$termCashInterest = $termB1 * $termB1Rate + $termB2 * $termB2Rate
$bookMargin2024 = $bookRevenue2024 / $bookHandle2024
$handleContribution = ($bookHandle2025 - $bookHandle2024) * $bookMargin2024
$marginContribution = $bookRevenue2025 - $bookRevenue2024 - $handleContribution
$predictionGrossRevenue = $predictionVolume * $exchangeTakeRate * $draftKingsGrossShare
$predictionNetRevenue = $predictionGrossRevenue * ([decimal]1 - $predictionPromoRate)

"Known arithmetic check: $knownPresentValue"
'Point-in-time Class A shares (millions)'
'2026-11-04 basic: {0:N6}' -f $basicShares
'Net option shares using average strike: {0:N3}' -f $incrementalOptionShares
'Illustrative diluted, time-based RSUs: {0:N3}' -f $timeBasedShares
'Illustrative diluted, all disclosed RSUs: {0:N3}' -f $targetDilutedShares
'Gross all options and RSUs, before converts: {0:N3}' -f ($basicShares + $optionShares + $timeBasedRSUs + $performanceRSUs)
'Gross all options, RSUs and converts: {0:N3}' -f ($basicShares + $optionShares + $timeBasedRSUs + $performanceRSUs + $convertShares)

'Gross principal, liquidity and preliminary coverage (USD millions except multiples)'
'Debt principal: {0:N3}' -f $grossPrincipal
'Debt principal less unrestricted cash: {0:N3}' -f ($grossPrincipal - $cash)
'Cash plus available revolver: {0:N3}' -f ($cash + $undrawnRevolver)
'Revolver test activation threshold before letter-of-credit exclusions: {0:N3}' -f ($revolverCommitments * $revolverTestShare)
'Cash interest paid TTM: {0:N3}' -f $cashInterestTTM
'Spot-rate annual term cash interest: {0:N3}' -f $termCashInterest
'TTM adjusted EBITDA / spot-rate term cash interest: {0:N2}x' -f ($adjustedEBITDATTM / $termCashInterest)
'Annual cash interest sensitivity to a 1 percentage point rate change: {0:N3}' -f (($termB1 + $termB2) * [decimal]0.01)

'Capital allocation and unit economics'
for ($i = 0; $i -lt $buybackPeriods.Count; $i++) {
    '{0} repurchased {1:N3} million shares for ${2:N3} million at ${3:N2} per share' -f $buybackPeriods[$i], $repurchaseShares[$i], $repurchaseCosts[$i], ($repurchaseCosts[$i] / $repurchaseShares[$i])
}
'Class A share count change from FY2023 close to latest basic count: {0:P2}' -f ($basicShares / $shareCount2023 - [decimal]1)
'FY2025 incremental operating margin: {0:P2}' -f (($ebit2025 - $ebit2024) / ($revenue2025 - $revenue2024))
'FY2025 Sportsbook revenue bridge: ${0:N3} million handle, ${1:N3} million margin' -f $handleContribution, $marginContribution
'FY2025 Sportsbook and iGaming revenue mix: {0:P2}' -f (($bookRevenue2025 + $iGamingRevenue2025) / $revenue2025)
'FY2025 gross profit and sales/marketing per paying-user month: ${0:N2}, ${1:N2}' -f ($grossProfit2025 / ([decimal]12 * $monthlyPayers2025)), ($marketing2025 / ([decimal]12 * $monthlyPayers2025))
'Q3 2026 gross profit and sales/marketing per paying-user month: ${0:N2}, ${1:N2}' -f (($revenueQ32026 - $costOfRevenueQ32026) / ([decimal]3 * $monthlyPayersQ32026)), ($marketingQ32026 / ([decimal]3 * $monthlyPayersQ32026))
'New York DK handle share: {0:P2}, GGR share: {1:P2}, GGR/handle: {2:P2}' -f ($dkHandle / $nyHandle), ($dkGGR / $nyGGR), ($dkGGR / $dkHandle)
'New York FD handle share: {0:P2}, GGR share: {1:P2}, GGR/handle: {2:P2}' -f ($fdHandle / $nyHandle), ($fdGGR / $nyGGR), ($fdGGR / $fdHandle)
'Predictions illustrative annualized gross revenue, net revenue, and adjusted gross profit (USD millions): {0:N1}, {1:N1}, {2:N1}' -f $predictionGrossRevenue, $predictionNetRevenue, ($predictionNetRevenue * $predictionAdjustedGrossMargin)
