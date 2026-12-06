# USD millions except shares and ratios. Sources: Boeing 2025 10-K pp. 54, 57
# 2026 Q3 10-Q pp. 1, 4, Notes 3 and 16. Historical inputs from 2020 and 2022 10-K cash flows.
$periods = [ordered]@{
    'FY2025' = @(89463,4281,2238,2235,1890,1953,2942,426,1530,1248,9,662,2,3615,1065,2771,9672,5283)
    'FY2024' = @(66517,-10707,-11829,-11817,-11875,1836,2230,407,1601,50,88,694,40,3812,-12080,2725,46,4079)
    'FY2023' = @(77794,-773,-2242,-2222,-2222,1861,1527,690,1515,70,0,162,0,3377,5960,2459,2,0)
    '9M2026' = @(70965,958,-551,-564,-823,1753,3040,361,1275,0,0,11,12,2654,2681,1789,79,86)
    '9M2025' = @(65515,-4496,-5982,-5985,-6244,1417,1986,343,1173,0,0,292,0,2651,-266,2112,63,5140)
}
$cashChange = [ordered]@{
    'FY2025' = @(-95,-677,-723,-1501,155,724,1341)
    'FY2024' = @(-37,-60,4069,-12353,-16,-793,1563)
    'FY2023' = @(-128,321,3365,-1681,389,1672,779)
    '9M2026' = @(-1130,-1039,8113,-6733,-127,2436,-1562)
    '9M2025' = @(-836,-679,-2065,-116,227,539,574)
    'FY2022' = @(142,6,108,420,-591,838,2956)
    'FY2021' = @(-713,-586,2505,-1127,345,-3783,-3687)
    'FY2020' = @(909,919,-1060,-11002,372,-5363,1074)
    'FY2019' = @(603,982,737,-12391,-682,1600,7781)
    'FY2018' = @(-795,-1826,2636,568,98,2,1117)
}
$lines = @('Revenue','EBIT','Net income','Parent net income','Common net income','D&A','Cash capex','SBC','Stock-funded 401(k)','Cash acquisitions','Distribution rights','Supplier notes issued','Supplier notes repaid','Expensed R&D','CFO','Interest and debt expense','Disposition gain','777X and 767 charges')
[decimal]$commonShares = 792.449940
[decimal]$preferredShares = 5.75
[decimal]$minRatio = 5.828
[decimal]$maxRatio = 6.994
[decimal]$quarterLossExclusions = 36.9
[decimal]$cash = 9498
[decimal]$shortInvestments = 11216
[decimal]$availableCredit = 10000
[decimal]$currentDebt = 4569
[decimal]$longDebt = 41351
[decimal]$digitalGain = 9566
[decimal]$digitalCash = 10550

if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) { throw 'Decimal check failed.' }

$trail = @()
foreach ($index in 0..($lines.Count - 1)) {
    [decimal]$result = [decimal]$periods['FY2025'][$index] + [decimal]$periods['9M2026'][$index] - [decimal]$periods['9M2025'][$index]
    $trail += $result
    '{0} | {1} | {2} | {3} | {4}' -f $lines[$index],$result,$periods['FY2025'][$index],$periods['FY2024'][$index],$periods['FY2023'][$index]
}
$wc = [ordered]@{}
foreach ($period in $cashChange.Keys) {
    [decimal]$investment = 0
    foreach ($change in $cashChange[$period]) { $investment -= [decimal]$change }
    $wc[$period] = $investment
    'Working-capital investment {0}: {1}' -f $period,$investment
}
'Working-capital investment TTM: ' + ($wc['FY2025'] + $wc['9M2026'] - $wc['9M2025'])
'Reported free cash flow TTM: ' + ($trail[14] - $trail[6])
'Reported free cash flow FY2025: ' + ([decimal]$periods['FY2025'][14] - [decimal]$periods['FY2025'][6])
'Reported free cash flow FY2024: ' + ([decimal]$periods['FY2024'][14] - [decimal]$periods['FY2024'][6])
'Reported free cash flow FY2023: ' + ([decimal]$periods['FY2023'][14] - [decimal]$periods['FY2023'][6])
'TTM EBIT less digital gain: ' + ($trail[1] - $digitalGain)
'TTM EBIT less all gains on disposition: ' + ($trail[1] - $trail[16])
'TTM interest coverage reported / excluding digital gain: {0:N2}x / {1:N2}x' -f ($trail[1] / $trail[15]),(($trail[1] - $digitalGain) / $trail[15])
'FY2025 EBIT excluding digital gain: ' + ([decimal]$periods['FY2025'][1] - $digitalGain)
'FY2025 services EBIT excluding digital gain: ' + ([decimal]13474 - $digitalGain)
'FY2025 services margin excluding digital gain: {0:P1}' -f (([decimal]13474 - $digitalGain)/[decimal]20923)
'Cash plus short-term investments: ' + ($cash + $shortInvestments)
'Cash plus short-term investments plus unused credit: ' + ($cash + $shortInvestments + $availableCredit)
'Gross debt: ' + ($currentDebt + $longDebt)
'Net debt before liquidity reserve: ' + ($currentDebt + $longDebt - $cash - $shortInvestments)
'Preferred share additions: {0:N3}m to {1:N3}m' -f ($preferredShares * $minRatio),($preferredShares * $maxRatio)
'Common plus preferred conversion only: {0:N3}m to {1:N3}m' -f ($commonShares + $preferredShares * $minRatio),($commonShares + $preferredShares * $maxRatio)
'Indicative diluted common-equivalent count: {0:N3}m' -f ($commonShares + $quarterLossExclusions)
'2018 and 2019 average repurchase prices: ${0:N0} and ${1:N0}' -f ([decimal]9000 / [decimal]26.1),([decimal]2700 / [decimal]6.9)
'2025 BCA revenue per delivery: ${0:N1}m' -f ([decimal]41494 / [decimal]600)
'2024 BCA revenue per delivery: ${0:N1}m' -f ([decimal]22861 / [decimal]348)
'2018 BCA revenue per delivery: ${0:N1}m' -f ([decimal]57499 / [decimal]806)
'Cash sale proceeds digital assets: ' + $digitalCash

