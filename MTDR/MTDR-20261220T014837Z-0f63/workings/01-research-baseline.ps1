$ErrorActionPreference = 'Stop'

# Matador 2025 Form 10-K (F-4 to F-7, Note 16) and Q3 2026 Form 10-Q (pp. 3-4, 9, Notes 2 and 6).
# Statement values are filed USD thousands. Column order is FY2025, FY2024, FY2023, 9M2026, 9M2025.
$inputs = [ordered]@{
    Revenue = @(3696277, 3504981, 2806785, 3020672, 2848285)
    EBIT = @(1226542, 1434698, 1209322, 978025, 983794)
    NetIncome = @(860769, 971343, 910359, 592933, 645230)
    ParentIncome = @(759221, 885322, 846074, 526900, 566674)
    DDandA = @(1195358, 974300, 716688, 950809, 889847)
    Drilling = @(1542253, 1222831, 1192800, 1177707, 1093010)
    MidstreamCapex = @(297746, 283881, 165719, 96033, 237436)
    OtherCapex = @(4246, 5691, 3636, 3697, 3047)
    StockCompensation = @(18327, 14982, 13661, 17529, 14641)
    PropertyAcquisitions = @(339126, 454443, 187655, 1277510, 261831)
    BusinessAcquisitionsAndOther = @(0, 1831214, 1676132, 830908, 0)
    HedgeRealized = @(21679, 12724, -9575, -247151, 13607)
    HedgeUnrealized = @(18084, 13299, -1261, -237744, -12290)
    DebtExtinguishmentLoss = @(0, 0, 0, 15587, 0)
    PurchasedGasSales = @(253031, 194097, 149869, 234113, 191696)
    PurchasedGasCost = @(163094, 142715, 129401, 94323, 137735)
    CashFromOperations = @(2425015, 2246885, 1867828, 2002106, 1950566)
    CashDistributionsToNCI = @(131320, 97461, 78253, 88690, 97020)
    DividendsPaid = @(163096, 104876, 77175, 139463, 116812)
    CashBuybacks = @(55849, 0, 0, 24193, 50706)
    Interest = @(208520, 171687, 121520, 192326, 153475)
}
# Current working-capital components, signed as effects on CFO.
$receivables = @(114285, -138137, 48136, -360090, 14360)
$inventory = @(-35313, -10934, -3034, -10812, -32303)
$payables = @(-8930, 33748, 2810, 304553, 42708)
$royalties = @(123196, 56193, 34273, 27344, 115036)
$ownerAdvances = @(-19170, 63384, -32402, 15395, 36143)
$parentEquityFY22to25 = @(3110797, 3910862, 5089149, 5658141)
$latestCommon = 123747774
$dilutiveAwardsQ3 = 80000
$parentCommitment = 2750.0
$parentDrawNov = 2250.0
$parentLettersSeptember = 53.059
$sanMateoRevolverSep = 1002.0
$sanMateoRevolverPaydownNov = 160.0
$sanMateoTermSep = 650.0
$sanMateoNotesNov = 850.0
$parentNotes = @(900.0, 750.0, 750.0)
$parentCoupons = @(0.065, 0.0625, 0.060)
$parentRevolverRate = 0.0575
$sanMateoRevolverRate = 0.0691
$sanMateoNotesCoupon = 0.07125
$currentAssetsSeptember = 1254.352
$currentLiabsSeptember = 2279.676
$currentDebtBookSeptember = 647.266
$parentDrawSeptember = 951.0
$PalomaFY25Sales = 16943
$Paloma9M26Sales = 184291
$segmentSales = @{
    Exploration2025 = @(3227055, 99346, 21679, 18084)
    Exploration2024 = @(3129598, 22186, 12724, 13299)
    Midstream2025 = @(11695, 549865, 153685)
    Midstream2024 = @(14236, 453464, 171911)
}
$sanMateoQ3Ebitda = 94.005
$sanMateoQ3Interest = 23.402
$yearEndBOE2023 = 48.112
$yearEndBOE2025 = 75.581

function Get-TrailingValue($values) {
    $values[0] + $values[3] - $values[4]
}

$inputs.WorkingCapitalInvestment = @(for ($i = 0; $i -lt 5; $i++) {
    -($receivables[$i] + $inventory[$i] + $payables[$i] + $royalties[$i] + $ownerAdvances[$i])
})
$inputs.Capex = @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.Drilling[$i] + $inputs.MidstreamCapex[$i] + $inputs.OtherCapex[$i]
})
$inputs.CFOPostCapexAndAcquisitions = @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.CashFromOperations[$i] - $inputs.Capex[$i] - $inputs.PropertyAcquisitions[$i] -
        $inputs.BusinessAcquisitionsAndOther[$i]
})
$inputs.CustomerRevenue = @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.Revenue[$i] - $inputs.HedgeRealized[$i] - $inputs.HedgeUnrealized[$i]
})

'Financials (USD millions)'
foreach ($metric in $inputs.Keys) {
    $v = $inputs[$metric]
    '{0,-33} {1,10:N3} {2,10:N3} {3,10:N3} {4,10:N3}' -f $metric, ((Get-TrailingValue $v) / 1000),
        ($v[0] / 1000), ($v[1] / 1000), ($v[2] / 1000)
}
'Segment gross revenue FY25/FY24, USD millions'
'E&P: {0:N3} / {1:N3}' -f (($segmentSales.Exploration2025 | Measure-Object -Sum).Sum / 1000),
    (($segmentSales.Exploration2024 | Measure-Object -Sum).Sum / 1000)
'Midstream: {0:N3} / {1:N3}' -f (($segmentSales.Midstream2025 | Measure-Object -Sum).Sum / 1000),
    (($segmentSales.Midstream2024 | Measure-Object -Sum).Sum / 1000)
'Estimated valuation shares: {0:N0}' -f ($latestCommon + $dilutiveAwardsQ3)
'Parent unused revolver capacity at Nov. 3, September LC held constant: {0:N1}m' -f (
    $parentCommitment - $parentDrawNov - $parentLettersSeptember)
'September simple current ratio using disclosed covenant terms: {0:N2}x' -f (
    ($currentAssetsSeptember + $parentCommitment - $parentDrawSeptember - $parentLettersSeptember) /
    ($currentLiabsSeptember - $currentDebtBookSeptember))
$sanMateoRevolverNov = $sanMateoRevolverSep - $sanMateoRevolverPaydownNov
$notesPrincipal = ($parentNotes | Measure-Object -Sum).Sum
$interestOnNotes = for ($i = 0; $i -lt $parentNotes.Count; $i++) {
    $parentNotes[$i] * $parentCoupons[$i]
}
$interestRunRate = ($interestOnNotes | Measure-Object -Sum).Sum +
    $parentDrawNov * $parentRevolverRate + $sanMateoRevolverNov * $sanMateoRevolverRate +
    $sanMateoNotesNov * $sanMateoNotesCoupon
$ttmEbit = Get-TrailingValue $inputs.EBIT
$ttmInterest = Get-TrailingValue $inputs.Interest
$ttmRevenue = Get-TrailingValue $inputs.Revenue
'September face debt: {0:N1}m' -f ($parentDrawSeptember + $notesPrincipal + $sanMateoRevolverSep + $sanMateoTermSep)
'Face debt bridge after stated November transactions (before further movements): {0:N1}m' -f (
    $parentDrawNov + $notesPrincipal + $sanMateoRevolverNov + $sanMateoNotesNov)
'Mechanical interest run-rate: {0:N1}m, coverage on historical EBIT {1:N2}x' -f $interestRunRate,
    ($ttmEbit / (1000 * $interestRunRate))
'Trailing GAAP EBIT interest coverage: {0:N2}x' -f ($ttmEbit / $ttmInterest)
'Trailing GAAP operating margin: {0:P2}' -f ($ttmEbit / $ttmRevenue)
'San Mateo Q3 coverage: {0:N2}x; annualized Q3 EBITDA over November rates-and-balances: {1:N2}x' -f (
    $sanMateoQ3Ebitda / $sanMateoQ3Interest), (
    4 * $sanMateoQ3Ebitda / ($sanMateoRevolverNov * $sanMateoRevolverRate + $sanMateoNotesNov * $sanMateoNotesCoupon))
'Parent ROE FY23, FY24, FY25:'
for ($i = 0; $i -lt 3; $i++) {
    $avgEquity = ($parentEquityFY22to25[$i] + $parentEquityFY22to25[$i + 1]) / 2
    '{0}: {1:P2}' -f (2023 + $i), ($inputs.ParentIncome[2 - $i] / $avgEquity)
}
'LTM unhedged sales with published Paloma increments: ${0:N3}bn' -f (
    ((Get-TrailingValue $inputs.CustomerRevenue) + $PalomaFY25Sales + $Paloma9M26Sales) / 1000000)
'Historical unhedged sales CAGR FY23-FY25: {0:P2}' -f (
    [Math]::Pow($inputs.CustomerRevenue[0] / $inputs.CustomerRevenue[2], 0.5) - 1)
'Historical unhedged sales CAGR FY23-LTM September 2026: {0:P2}' -f (
    [Math]::Pow((Get-TrailingValue $inputs.CustomerRevenue) / $inputs.CustomerRevenue[2], 1 / 2.75) - 1)
'FY23 to FY25 volume CAGR: {0:P2}' -f ([Math]::Pow($yearEndBOE2025 / $yearEndBOE2023, 0.5) - 1)
