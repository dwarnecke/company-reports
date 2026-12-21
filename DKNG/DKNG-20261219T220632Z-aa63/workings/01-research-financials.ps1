$ErrorActionPreference = 'Stop'

# Filed inputs in USD thousands, ordered FY25, FY24, FY23, 9M26, 9M25.
# Sources: DraftKings FY2025 Form 10-K, Item 8, and Sep 2026 Form 10-Q, Item 1.
$filing = [ordered]@{
    'Revenue' = 6054525, 4767699, 3665393, 4418374, 4065332
    'Operating income' = -15817, -608999, -789225, -555456, -167577
    'Net income to common' = 3710, -507285, -802142, -515260, -132716
    'D&A' = 275488, 270854, 201920, 229383, 201486
    'Expensed SBC' = 339311, 381367, 398463, 233794, 236020
    'Gaming taxes' = 2110590, 1658114, 1235272, 1609036, 1440781
    'Property and equipment capex' = 15352, 10176, 20902, 55431, 11396
    'Cash internal software' = 131154, 95698, 80378, 113460, 93432
    'Cash gaming access and licenses' = 7956, 14983, 12105, 2068, 4343
    'Cash acquisitions net' = 16381, 441487, 0, 0, 0
    'Other investing cash outflow' = 6938, 4257, 1400, 6471, 6938
    'Accounts receivable CFO' = -57695, -10116, 3558, 13797, -17673
    'Prepaid and other current assets CFO' = -16423, -26266, 2451, -18092, -25097
    'AP and accrued expenses CFO' = 132182, -18200, 103593, 127675, 54988
    'Reported CFO' = 662855, 417767, -1751, 63026, 342382
    'Increase in cash reserved for users' = -55958, 184117, -128363, 87571, -50088
    'Cash interest paid' = 27881, 0, 0, 29602, 18630
    'Sports revenue' = 3827091, 2902857, 2106403, 2770062, 2475948
    'iGaming revenue' = 1804613, 1507808, 1216749, 1384153, 1304431
    'Other revenue' = 422821, 357034, 342241, 264159, 284953
    'Adjusted EBITDA' = 619987, 181307, -151035, -34449, 276785
}
$latestClassAMillions = [decimal]498.291090
$optionsMillions = [decimal]15.447
$rsusMillions = [decimal]31.640
$conversionMillions = [decimal]9.963
$optionExercisePrice = [decimal]10.34
$cashMillions = [decimal]1100.921
$grossDebtMillions = [decimal]2236
$repurchaseCashMillions = [decimal]773.8
$repurchasedMillions = [decimal]22.7
$nineMonthRepurchaseCashMillions = [decimal]154.2
$nineMonthRepurchasedMillions = [decimal]5.5
$fy25CapitalizedSbc = [decimal]23.5
$fy26CapitalizedSbcNineMonths = [decimal]19.173
$fy25CapitalizedSbcNineMonths = [decimal]17.466
$mupsMillions = [decimal]4.0
$costOfRevenueMillions = [decimal]3556.947
$marketingMillions = [decimal]1379.880

$testFactor = [decimal]1
foreach ($period in 1..2) { $testFactor *= [decimal]1.05 }
if ($testFactor -ne [decimal]1.1025 -or [decimal]100 / $testFactor -ne [decimal]40000 / 441) {
    throw 'Decimal arithmetic check failed.'
}

$operatingWC = [decimal[]]::new(5)
$cfoAfterUserCash = [decimal[]]::new(5)
$recurringCashInvestment = [decimal[]]::new(5)
$cashAfterInvestment = [decimal[]]::new(5)
for ($i = 0; $i -lt 5; $i++) {
    $operatingWC[$i] = -([decimal]$filing['Accounts receivable CFO'][$i] + $filing['Prepaid and other current assets CFO'][$i] + $filing['AP and accrued expenses CFO'][$i])
    $cfoAfterUserCash[$i] = [decimal]$filing['Reported CFO'][$i] - $filing['Increase in cash reserved for users'][$i]
    $recurringCashInvestment[$i] = [decimal]$filing['Property and equipment capex'][$i] + $filing['Cash internal software'][$i] + $filing['Cash gaming access and licenses'][$i]
    $cashAfterInvestment[$i] = $cfoAfterUserCash[$i] - $recurringCashInvestment[$i]
}
$filing['Core operating WC investment'] = $operatingWC
$filing['CFO after transfer to user cash'] = $cfoAfterUserCash
$filing['P&E, software and license cash investment'] = $recurringCashInvestment
$filing['CFO after user cash and recurring investment'] = $cashAfterInvestment

$ltm = @{}
$rows = foreach ($line in $filing.Keys) {
    $amount = [decimal[]]$filing[$line]
    $ltm[$line] = ($amount[0] + $amount[3] - $amount[4]) / 1000
    [pscustomobject]@{ Line=$line; LTM=$ltm[$line]; FY25=$amount[0]/1000; FY24=$amount[1]/1000; FY23=$amount[2]/1000 }
}
if ($ltm['Revenue'] -ne ($ltm['Sports revenue'] + $ltm['iGaming revenue'] + $ltm['Other revenue'])) {
    throw 'Product revenue does not sum to trailing total.'
}
$rows | Format-Table -AutoSize
[pscustomobject]@{
    LatestBasicSharesMillions = $latestClassAMillions
    GrossSharesWithRSUsMillions = $latestClassAMillions + $rsusMillions
    GrossDilutedDebtTreatmentMillions = $latestClassAMillions + $rsusMillions + $optionsMillions
    GrossIfConvertedMillions = $latestClassAMillions + $rsusMillions + $optionsMillions + $conversionMillions
    GrossOptionProceedsMillions = $optionsMillions * $optionExercisePrice
    NetPrincipalDebtMillions = $grossDebtMillions - $cashMillions
    LTMCapitalizedSbcMillions = $fy25CapitalizedSbc + $fy26CapitalizedSbcNineMonths - $fy25CapitalizedSbcNineMonths
    LTMOperatingMarginPercent = [math]::Round(100 * $ltm['Operating income'] / $ltm['Revenue'], 2)
    LTMOperatingInterestCashCoverage = [math]::Round($ltm['Operating income'] / $ltm['Cash interest paid'], 2)
    LTMOperatingEBITDAInterestCashCoverage = [math]::Round(($ltm['Operating income'] + $ltm['D&A']) / $ltm['Cash interest paid'], 2)
    FY25RevenuePerPayerMonth = [math]::Round(($filing['Revenue'][0] / [decimal]1000) / (12 * $mupsMillions), 2)
    FY25GrossProfitPerPayerMonth = [math]::Round(($filing['Revenue'][0] / [decimal]1000 - $costOfRevenueMillions) / (12 * $mupsMillions), 2)
    FY25MarketingPerPayerMonth = [math]::Round($marketingMillions / (12 * $mupsMillions), 2)
    ProgramAverageRepurchasePrice = [math]::Round($repurchaseCashMillions / $repurchasedMillions, 2)
    NineMonthAverageRepurchasePrice = [math]::Round($nineMonthRepurchaseCashMillions / $nineMonthRepurchasedMillions, 2)
} | Format-List
