# Source amounts are USD thousands, except actual shares.
# FY2025 Form 10-K statements and Note 22; Q3 2026 Form 10-Q statements and Notes 6, 10, 13 and 18.
# FY2022 and FY2020 Forms 10-K, consolidated statements. Positive working-capital amounts consume cash.
$annual = [ordered]@{
  Revenue = @(5142733,5377526,9617203,7320104,3327957,3128909,3589427,3374950)
  OperatingIncome = @(-367084,-1776545,251881,2470061,798434,505812,666123,911540)
  NetIncome = @(-465210,-1135477,1670543,2815131,199942,446615,604357,739139)
  ParentNetIncome = @(-510628,-1179449,1573476,2689816,123672,375764,533228,693562)
  DA = @(658678,588638,429944,300841,254000,231984,213484,200698)
  Capex = @(589801,1680529,2154542,1261646,953667,850477,851796,699991)
  WC = @(
    -(47315+212351+4027+144208-16063-36753),
    -(555218+1055036+244987-462839-399398-140099),
    -(-350655-353564-171870-315220+31809+253518),
    -(-786121-1609642-104655+1287072-201356),
    -(-49295-127401+17411+143939+127068),
    -(100118+51978+7902-31519-215011),
    -(-18220-46304-32941-12234-4640),
    -(-97448-124067-2181+73730-1999)
  )
  SBCAndOther = @(40271,32141,36545,30474,20120,22837,19680,15228)
  Acquisitions = @(0,0,426228,162239,0,22572,820000,11403)
  EquityInvestmentCash = @(239,270,1200,706,6488,2427,2569,5600)
  OCF = @(1282267,687876,1326583,1907849,344257,798914,719374,546165)
  Interest = @(207651,165619,116072,122973,61476,73116,57695,15421)
}
$nineMonths = @{
  Revenue = @(4725141,3714702); OperatingIncome = @(834610,-149698)
  NetIncome = @(1144856,-63450); ParentNetIncome = @(1095805,-96449)
  DA = @(482010,494968); Capex = @(250781,434416); WC = @(135859,-46478)
  SBCAndOther = @(24220,28048); Acquisitions = @(0,0)
  EquityInvestmentCash = @(178,180); OCF = @(1462037,893782); Interest = @(91848,149875)
}
$pureSbc = @(36627,33062,38957,31390,18818,19306,21284,18506)
$awardSbcYtd = @(25295,27281)
$segmentRows = @(
  @(697215,265253,0,497903), @(275739,0,45418,105390),
  @(150398,26229,0,46504), @(-25359,0,0,8881)
)
$shares = [decimal]118009849
$preferred = [decimal]2299769
$employeeDilution = [decimal]536000
$conversion = @([decimal]7.618,[decimal]9.140)
$discount = [decimal]1
1..2 | ForEach-Object { $discount *= [decimal]1.10 }
if ([decimal]121 / $discount -ne [decimal]100) { throw 'Decimal check failed' }
'Decimal check: 121 discounted at 10% twice = 100.'
'USD mm | TTM | 2025 | 2024 | 2023 | 2022 | 2021 | 2020 | 2019 | 2018'
$ttm = @{}
foreach ($line in $annual.Keys) {
  $ttm[$line] = [decimal]$annual[$line][0] + [decimal]$nineMonths[$line][0] - [decimal]$nineMonths[$line][1]
  $numbers = @($ttm[$line]) + $annual[$line]
  "$line | " + (($numbers | ForEach-Object { '{0:F3}' -f ([decimal]$_ / 1000) }) -join ' | ')
}
$ttmSbc = [decimal]$pureSbc[0] + [decimal]$awardSbcYtd[0] - [decimal]$awardSbcYtd[1]
"Award SBC in thousands TTM and FY2025-FY2018: $ttmSbc | $($pureSbc -join ' | ')"
$segmentRows | ForEach-Object {
  "FY25 segment operating proxy, thousands: $([decimal]$_[0] - [decimal]$_[1] + [decimal]$_[2] - [decimal]$_[3])"
}
$conversion | ForEach-Object { "Post-conversion shares with employee dilution: $([decimal]::Round($shares + $preferred * $_ + $employeeDilution))" }
"TTM and FY25 interest coverage: $($ttm.OperatingIncome / $ttm.Interest), $([decimal]$annual.OperatingIncome[0] / [decimal]$annual.Interest[0])"
foreach ($cycle in @(@(7,6,5),@(3,2,1,0))) {
  $margins = @($cycle | ForEach-Object { [decimal]$annual.OperatingIncome[$_] / [decimal]$annual.Revenue[$_] * 100 })
  $sum = [decimal]0
  $margins | ForEach-Object { $sum += $_ }
  "Cycle EBIT margins: $($margins -join ', '); arithmetic mean $($sum / $margins.Count)"
}
"2018 buyback USD/share: $([decimal]500000000 / [decimal]5262654)"
"2023-2025 capex, USD mm: $(([decimal]$annual.Capex[0] + [decimal]$annual.Capex[1] + [decimal]$annual.Capex[2])/1000)"
"Consolidated TTM on reported basis: $($ttm.Revenue/1000) before adjustment."


