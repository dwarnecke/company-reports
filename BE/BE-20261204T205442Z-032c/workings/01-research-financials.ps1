# Bloom Energy filing figures in USD thousands, except shares and per-share terms.
$annual = [ordered]@{
    Revenue = 2023994, 1473856, 1333470
    Product = 1531281, 1085153, 975245
    Installation = 204068, 122318, 92796
    Service = 228295, 213542, 183065
    Electricity = 60350, 52843, 82364
    GrossProfit = 587400, 404648, 197794
    OperatingIncome = 72802, 22909, -208907
    NetIncome = -87140, -27203, -307937
    DA = 50566, 53048, 62609
    Capex = 56759, 58852, 83739
    SBC = 139406, 82424, 84480
    EquityJV = 36491, 0, 0
    RAndD = 185993, 148629, 155865
    CFO = 113949, 91998, -372531
    Interest = 53888, 62636, 108299
}
# 9M 2026 and 9M 2025, from September 2026 Form 10-Q, pp. 4 and 8.
$interim = [ordered]@{
    Revenue = 3052256, 1246311
    Product = 2662371, 892794
    Installation = 161764, 136796
    Service = 198459, 166604
    Electricity = 29662, 50117
    GrossProfit = 998220, 347505
    OperatingIncome = 479876, -14727
    NetIncome = 521523, -88566
    DA = 40830, 37382
    Capex = 231310, 33805
    SBC = 157641, 96593
    EquityJV = 26577, 24570
    RAndD = 179868, 130104
    CFO = 272895, -304124
    Interest = 25035, 43241
}
# Signed cash flow changes in AR, contract assets, inventory, deferred costs,
# prepaids, AP, warranty, other current accruals, and deferred revenue/deposits.
$workingCapital = [ordered]@{
    FY25 = -35525, -96024, -119212, 27172, -3601, 110911, 3454, 80337, -142605
    FY24 = 7133, -103796, -44527, -13070, 3790, -36629, -2767, 8662, 139868
    FY23 = -89888, 5361, -231689, 1655, -5754, -29080, 1994, -13785, -42635
    YTD26 = -264825, -618002, -285458, -82697, -128439, 285086, 50254, 248149, 610565
    YTD25 = -75681, -113722, -179162, 34409, 1461, 76175, -1877, 27723, -198100
}
# Expand the definition to other long-term assets and liabilities and operating leases.
$otherOperating = [ordered]@{
    FY25 = -11092, -33447, -251
    FY24 = 4072, -36675, -1143
    FY23 = -3366, -32801, -1385
    YTD26 = -274668, -25699, -221
    YTD25 = 1728, -25235, -144
}
$fy25Cost = 992841, 205946, 205389, 32418
$fy24Cost = 685847, 129446, 214961, 38954
$basicShares = 295656689
$shareAwards = 9319315
$optionCounts = 1610198, 3369387
$optionStrikes = [decimal]25.49, [decimal]10.54
$convertFaceThousands = 2500000, 22771
$baseConvertRates = [decimal]5.1290, [decimal]47.9795
$cash = 2486702
$debtFace = 2525721
$plantNet = 539726, 398507
$annualShares = 280045459, 229142474
$oracleShareAssets = 90967, 215533
$nineMonthFundResults = [decimal]-15.553, [decimal]-16.9
$knownResult = [decimal]1.25 * [decimal]1.25
if ($knownResult -ne [decimal]1.5625) { throw 'Decimal multiplication check failed.' }
Write-Output "Decimal check ($knownResult)"
foreach ($key in $annual.Keys) {
    $trailing = [decimal]$annual[$key][0] + [decimal]$interim[$key][0] - [decimal]$interim[$key][1]
    Write-Output "$key | $trailing | $($annual[$key] -join ' | ')"
}
$trailingCFO = [decimal]$annual.CFO[0] + [decimal]$interim.CFO[0] - [decimal]$interim.CFO[1]
$trailingCapex = [decimal]$annual.Capex[0] + [decimal]$interim.Capex[0] - [decimal]$interim.Capex[1]
$interest = [decimal]$annual.Interest[0] + [decimal]$interim.Interest[0] - [decimal]$interim.Interest[1]
$ebit = [decimal]$annual.OperatingIncome[0] + [decimal]$interim.OperatingIncome[0] - [decimal]$interim.OperatingIncome[1]
$nwc = @{}
$wide = @{}
foreach ($period in $workingCapital.Keys) {
    $nwc[$period] = [decimal]0
    foreach ($cashEffect in $workingCapital[$period]) { $nwc[$period] -= [decimal]$cashEffect }
    $wide[$period] = $nwc[$period]
    foreach ($cashEffect in $otherOperating[$period]) { $wide[$period] -= [decimal]$cashEffect }
}
$nwcTTM = $nwc.FY25 + $nwc.YTD26 - $nwc.YTD25
$wideTTM = $wide.FY25 + $wide.YTD26 - $wide.YTD25
Write-Output "NWC investment | $nwcTTM | $($nwc.FY25) | $($nwc.FY24) | $($nwc.FY23) | $($nwc.YTD26) | $($nwc.YTD25)"
Write-Output "Expanded operating investment | $wideTTM | $($wide.FY25) | $($wide.FY24) | $($wide.FY23) | $($wide.YTD26) | $($wide.YTD25)"
for ($i = 0; $i -lt 4; $i++) {
    $stream = @('Product', 'Installation', 'Service', 'Electricity')[$i]
    $gross25 = [decimal]$annual[$stream][0] - [decimal]$fy25Cost[$i]
    $gross24 = [decimal]$annual[$stream][1] - [decimal]$fy24Cost[$i]
    $grossMargin25 = [decimal]::Round(100 * $gross25 / [decimal]$annual[$stream][0], 2)
    Write-Output "$stream gross profit FY25/FY24 and FY25 percent | $gross25 | $gross24 | $grossMargin25"
}
$operatingDilution = [decimal]$basicShares + [decimal]$shareAwards + [decimal]$optionCounts[0] + [decimal]$optionCounts[1]
$baseConversion = [decimal]$convertFaceThousands[0] * $baseConvertRates[0] + [decimal]$convertFaceThousands[1] * $baseConvertRates[1]
$exerciseProceeds = [decimal]$optionCounts[0] * $optionStrikes[0] + [decimal]$optionCounts[1] * $optionStrikes[1]
Write-Output "Gross operating diluted shares | $operatingDilution"
Write-Output "Base shares if all converts settle in equity | $($operatingDilution + $baseConversion)"
Write-Output "Option proceeds, dollars | $exerciseProceeds"
Write-Output "Year-end share growth percent | $([decimal]::Round(100 * ([decimal]$annualShares[0] / $annualShares[1] - 1), 2))"
Write-Output "Debt principal less unrestricted cash | $([decimal]$debtFace - $cash)"
Write-Output "TTM EBIT / interest expense | $([decimal]::Round($ebit / $interest, 2))"
Write-Output "TTM CFO less cash capex | $($trailingCFO - $trailingCapex)"
Write-Output "Oracle customer asset | $([decimal]$oracleShareAssets[0] + $oracleShareAssets[1])"
Write-Output "Net plant growth percent | $([decimal]::Round(100 * ([decimal]$plantNet[0] / $plantNet[1] - 1), 2))"
Write-Output "9M underlying Fund JV HLBV income approximate | $($nineMonthFundResults[0] - $nineMonthFundResults[1])"

