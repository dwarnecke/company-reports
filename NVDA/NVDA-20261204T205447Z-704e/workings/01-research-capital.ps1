$ErrorActionPreference = 'Stop'
# USD billions for debt. NVIDIA Q2 FY27 Form 10-Q, Note 9, after Q3 repayment of 2026 notes.
$notes = @(
    @{ Year=2028; Par='3.5'; Rate='4.25' }, @{ Year=2028; Par='1.25'; Rate='1.55' },
    @{ Year=2029; Par='3.5'; Rate='4.35' }, @{ Year=2030; Par='1.5'; Rate='2.85' },
    @{ Year=2031; Par='4'; Rate='4.50' }, @{ Year=2031; Par='1.25'; Rate='2.00' },
    @{ Year=2033; Par='3.5'; Rate='4.75' }, @{ Year=2036; Par='4'; Rate='4.95' },
    @{ Year=2040; Par='1'; Rate='3.50' }, @{ Year=2046; Par='3'; Rate='5.55' },
    @{ Year=2050; Par='2'; Rate='3.50' }, @{ Year=2056; Par='3.5'; Rate='5.625' },
    @{ Year=2060; Par='0.5'; Rate='3.70' }
)
$fy26Ebit = [decimal]130.387
$fy26Interest = [decimal]0.259
$halfYearEbit = [decimal]117.271
$halfYearInterest = [decimal]0.329
$ttmEbit = [decimal]239.090
$fy26RepurchaseCost = [decimal]40.388
$fy26RepurchaseShares = [decimal]0.282
$halfYearRepurchaseCost = [decimal]39.845
$halfYearRepurchaseShares = [decimal]0.203
$openingShares = [decimal]24.477
$fy26ClosingShares = [decimal]24.304
$halfYearClosingShares = [decimal]24.147
$priorAnnualDiluted = [decimal]24.483
$currentQuarterDiluted = [decimal]24.186
$presentGrossProfit9m = [decimal]219.976
$pastGrossProfit9m = [decimal]102.370
$fy26GrossProfit = [decimal]153.463
$ttmSales = [decimal]361.808
$cash = [decimal]29.089
$marketableDebt = [decimal]24.423
$carryingDebt = [decimal]32.371
$lastQuarterInventory = [decimal]31.6
$lastQuarterCost = [decimal]24.079
$currentQuarterInventory = [decimal]39.724
$currentQuarterCost = [decimal]29.168
$quarterDays = [decimal]91
$mellanoxRevenueShare = [decimal]0.10
$mellanoxInclusionYearSales = [decimal]16.675
$coupon = [decimal]0
$principal = [decimal]0
$schedule = [ordered]@{}
foreach ($note in $notes) {
    $par = [decimal]$note.Par
    $coupon += $par * [decimal]$note.Rate / [decimal]100
    $principal += $par
    $yearKey = [string]$note.Year
    $schedule[$yearKey] = [decimal]$schedule[$yearKey] + $par
}
foreach ($year in $schedule.Keys) { "$year | $($schedule[$year])" }
"Total par: $principal. Annual coupon: $coupon."
"FY26 GAAP EBIT coverage: $([decimal]::Round($fy26Ebit/$fy26Interest,1))x."
"Half-year GAAP EBIT coverage: $([decimal]::Round($halfYearEbit/$halfYearInterest,1))x."
"TTM EBIT / annual coupon (pro forma): $([decimal]::Round($ttmEbit/$coupon,1))x."
"Average repurchase costs FY26, H1 FY27: $([decimal]::Round($fy26RepurchaseCost/$fy26RepurchaseShares,2)), $([decimal]::Round($halfYearRepurchaseCost/$halfYearRepurchaseShares,2))."
"Changes in shares FY26, H1 FY27, Q3 diluted YoY (%): $([decimal]::Round(100*($fy26ClosingShares/$openingShares-1),2)), $([decimal]::Round(100*($halfYearClosingShares/$fy26ClosingShares-1),2)), $([decimal]::Round(100*($currentQuarterDiluted/$priorAnnualDiluted-1),2))."
"TTM gross and EBIT margins (%): $([decimal]::Round(100*($fy26GrossProfit+$presentGrossProfit9m-$pastGrossProfit9m)/$ttmSales,2)), $([decimal]::Round(100*$ttmEbit/$ttmSales,2))."
"Cash plus marketable debt less carrying debt (USD B): $($cash+$marketableDebt-$carryingDebt)."
"Q2, Q3 ending inventory days proxy: $([decimal]::Round($quarterDays*$lastQuarterInventory/$lastQuarterCost)), $([decimal]::Round($quarterDays*$currentQuarterInventory/$currentQuarterCost))."
"Mellanox revenue contribution in FY21 (USD B, approximate): $([decimal]::Round($mellanoxRevenueShare*$mellanoxInclusionYearSales,2))."
