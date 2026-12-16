# USD millions, except shares and rates. BA FY2025 10-K and Q3 2026 10-Q.
$financials = @(
 # Line, FY25, FY24, FY23, 9M26, 9M25
 ,@('Revenue', 89463, 66517, 77794, 70965, 65515)
 ,@('Operating income', 4281, -10707, -773, 958, -4496)
 ,@('Consolidated net earnings', 2238, -11829, -2242, -551, -5982)
 ,@('D&A', 1953, 1836, 1861, 1753, 1417)
 ,@('Gross cash capex', 2942, 2230, 1527, 3040, 1986)
 ,@('Share-based plans expense', 426, 407, 690, 361, 343)
 ,@('Stock-funded 401(k) contributions', 1530, 1601, 1515, 1275, 1173)
 ,@('Cash acquisitions net of cash acquired', 1248, 50, 70, 0, 0)
 ,@('Cash disposition proceeds', 10585, 124, 0, 0, 35)
 ,@('Supplier notes issued net of repayments', 660, 654, 162, -1, 292)
 ,@('Distribution rights cash purchases', 9, 88, 0, 0, 0)
 ,@('Expensed R&D', 3615, 3812, 3377, 2654, 2651)
 ,@('Operating cash flow', 1065, -12080, 5960, 2681, -266)
 ,@('Interest and debt expense', 2771, 2725, 2459, 1789, 2112)
 ,@('Net disposition gain', 9672, 46, 2, 79, 63)
 ,@('777X / 767 reach-forward losses', 5283, 4079, 0, 86, 5140)
)
# Signed cash effects: billed and unbilled receivables, advances, inventories, other current assets, payables, and accrued liabilities.
$wc = [ordered]@{
 FY25 = @(-95,-677,-723,-1501,155,724,1341)
 FY24 = @(-37,-60,4069,-12353,-16,-793,1563)
 FY23 = @(-128,321,3365,-1681,389,1672,779)
 Y26  = @(-1130,-1039,8113,-6733,-127,2436,-1562)
 Y25  = @(-836,-679,-2065,-116,227,539,574)
}
[decimal]$cash = 9498
[decimal]$shortInvestments = 11172
[decimal]$debt = 45920 # Q3 balance sheet short- and long-term debt.
[decimal]$unusedCredit = 10000
[decimal]$common = 792449940
[decimal]$preferred = 5750000
[decimal]$minRatio = 5.8280
[decimal]$maxRatio = 6.9940
[decimal]$disclosedPotential = 36900000 # Accounting proxy including preferred and notes, not additive to the preferred endpoints.
[decimal]$additional26Gain = 252
[decimal]$cash18Buyback = 9000
[decimal]$cash19Buyback = 2651
[decimal]$shares18Bought = 26.1 # millions, rounded.
[decimal]$shares19Bought = 6.9
[decimal]$bgs25Gain = 9566
[decimal]$bgs25Revenue = 20923
[decimal]$bgs25Operating = 13474
$ocf19to25 = @(-2446,-18410,-3416,3512,5960,-12080,1065)
$capex19to25 = @(1834,1303,980,1222,1527,2230,2942)
[decimal]$bca25Deliveries = 600
[decimal]$bca25OperatingCost = 48573
$segments = @(
 ,@('BCA',41494,22861,-7079,31674,30115,-1582,-6447)
 ,@('BDS',27234,23918,-128,23017,19817,710,379)
 ,@('BGS',20923,19954,13474,16288,15714,2958,2930)
)
[decimal]$factor = 1
foreach ($year in 1..2) { $factor *= 1.10d }
$known = 100d / $factor
if ([decimal]::Round($known, 6) -ne 82.644628d) { throw 'Decimal calculation check failed.' }
"Check, 100 discounted for two periods at 10% = $([decimal]::Round($known,6))"

$amounts = @{}
foreach ($key in $wc.Keys) {
 [decimal]$total = 0
 foreach ($item in $wc[$key]) { $total -= $item }
 $amounts[$key] = $total
}
$financials += ,@('WC investment, cash use positive', $amounts.FY25, $amounts.FY24, $amounts.FY23, $amounts.Y26, $amounts.Y25)
$ttmValues = @{}
$financials | ForEach-Object {
 $name, $fy25, $fy24, $fy23, $y26, $y25 = $_
 [decimal]$ttm = [decimal]$fy25 + [decimal]$y26 - [decimal]$y25
 $ttmValues[$name] = $ttm
 [pscustomobject]@{Line=$name; TTM=$ttm; FY25=$fy25; FY24=$fy24; FY23=$fy23; Y26=$y26; Y25=$y25}
} | Format-Table | Out-String -Width 180

$segments | ForEach-Object {
 $name,$fy25,$fy24,$op25,$y26,$y25,$opY26,$opY25 = $_
 [pscustomobject]@{Segment=$name; TTMRevenue=([decimal]$fy25+$y26-$y25); TTMOperating=([decimal]$op25+$opY26-$opY25)}
} | Format-Table | Out-String -Width 120

$liquidAssets = $cash + $shortInvestments
"Reported liquid assets = $liquidAssets, with unused credit = $($liquidAssets + $unusedCredit)"
"Net debt using reported debt = $($debt - $liquidAssets)"
"TTM EBIT/interest = $([decimal]::Round($ttmValues.'Operating income' / $ttmValues.'Interest and debt expense',2))"
"TTM EBIT excluding net disposition and equity investment gains = $($ttmValues.'Operating income' - $ttmValues.'Net disposition gain' - $additional26Gain)"
"FY25 EBIT excluding DAS gain = $(4281d - $bgs25Gain)"
"FY25 BGS ex DAS gain margin (%) = $([decimal]::Round(100d * ($bgs25Operating - $bgs25Gain) / $bgs25Revenue,2))"
"Common plus preferred at conversion bounds = $($common + $preferred * $minRatio) to $($common + $preferred * $maxRatio)"
"Common plus latest disclosed potential shares as accounting proxy = $($common + $disclosedPotential)"
"2018 and 2019 cash paid per share repurchased = $([decimal]::Round($cash18Buyback / $shares18Bought,2)), $([decimal]::Round($cash19Buyback / $shares19Bought,2))"



"TTM OCF less cash capex = $($ttmValues.'Operating cash flow' - $ttmValues.'Gross cash capex')"
"FY25 OCF less cash capex = $(1065d - 2942d)"
[decimal]$cumulativeOCF = 0
[decimal]$cumulativeCapex = 0
foreach ($value in $ocf19to25) { $cumulativeOCF += $value }
foreach ($value in $capex19to25) { $cumulativeCapex += $value }
"2019-25 cumulative OCF / capex / OCF less capex = $cumulativeOCF / $cumulativeCapex / $($cumulativeOCF - $cumulativeCapex)"
"FY25 BCA revenue and expense per reported delivery, USDm = $([decimal]::Round(41494d/$bca25Deliveries,1)) / $([decimal]::Round($bca25OperatingCost/$bca25Deliveries,1))"
