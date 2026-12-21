$ErrorActionPreference = 'Stop'

# USD millions. Klarna 20-F F-6 and Notes 14/17, and Q3 2025/2026
# balance sheets and funding notes. Exclude DTA and matched funding.
$klarFY24IC = [decimal]2257 + (513-61) - 33
$klarFY25IC = [decimal]2684 + (1359-589-13) - 36
$klarSep25IC = [decimal]2620 + (2623-1339-588-9) - 36
$klarSep26IC = [decimal]2594 + 868 - 25
$klarFY25Operating = [decimal]-230 + 30 + 19
$klarTTMOperating = [decimal]-21 + (30+19) + (29+14) - (14+14)
$positiveProfitTax = [decimal]'.25'

# Synchrony 2025 Form 10-K, Item 7 Summary Earnings, Average Balance
# Sheet, Average Interest-bearing Liabilities and consolidated earnings.
$syfNet = [decimal]3552
$syfAvgEquity = [decimal]16858
$syfAvgUnsecured = [decimal]7519
$syfUnsecuredInterest = [decimal]388

$klarAverageFY25 = ($klarFY24IC+$klarFY25IC)/[decimal]2
$klarAverageTTM = ($klarSep25IC+$klarSep26IC)/[decimal]2
"FY2025 Klarna IC start $klarFY24IC and end $klarFY25IC. Operating return with no tax benefit on losses: $($klarFY25Operating/$klarAverageFY25)"
"TTM Klarna IC start $klarSep25IC and end $klarSep26IC. Operating return after normal tax: $($klarTTMOperating*(1-$positiveProfitTax)/$klarAverageTTM)"
"Synchrony FY2025 operating return proxy: $(($syfNet + $syfUnsecuredInterest*(1-$positiveProfitTax))/($syfAvgEquity+$syfAvgUnsecured))"
