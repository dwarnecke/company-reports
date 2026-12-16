# Inputs are USD thousands unless otherwise noted. See 01-research-baseline-financials.md.
$periods = [ordered]@{
    FY25 = @(224441, -149374, -85874, 89267, 172375, 30163, -155755, 51016, 24200, 4286, 24208, 31481)
    FY24 = @(203855, -169426, -65424, 78057, 186418, 23183, 13349, 0, 96, 5684, 9307, 23010)
    FY23 = @(253445, -17719, 24307, 55709, 261897, 25236, 62699, 0, 2800, 21330, 14932, 5254)
    FY22 = @(527510, 327411, 289004, 18356, 326595, 31780, 343514, 0, 5130, 0, 11817, 5786)
    FY21 = @(331952, 165345, 135037, 24382, 123870, 22931, 101971, 0, 4382, 0, 4573, 8904)
    FY20 = @(134310, -34703, -21825, 6931, 22370, 5014, 3277, 0, 0, 0, 140, 5009)
    FY19 = @(73411, -7620, -6755, 4687, 2274, 0, -437, 0, 0, 0, 0, 3412)
    M9_26 = @(346794, -78209, -48974, 103647, 420250, 35663, -7757, 67962, 6500, 34469, 5084, 28958)
    M9_25 = @(171756, -145683, -95300, 64658, 109969, 20591, -108901, 0, 24200, 3150, 21996, 21595)
}
# All operating changes excluding tax receivable/payable lines. + is cash inflow.
$workingFlows = @{
    FY25 = @(4003,-110439,-115019,-8959,9392,58190,4826,-1221)
    FY24 = @(-8931,-36,-41537,-1676,1332,100000,4911,26988)
    FY23 = @(23133,-18028,-47099,-574,11305,0,19120,-294)
    FY22 = @(18153,-24314,-6022,1962,-1071)
    FY21 = @(-47420,-8229,-4154,5530,-902)
    FY20 = @(-3219,-9224,1794,-3848,-2746,1933,-4546)
    FY19 = @(-145,-9573,-82,6246,162,7061,-3520)
    M9_26 = @(-49432,51909,-39282,-11845,9850,-41059,7013,-9502)
    M9_25 = @(5806,-20704,-84068,-4690,7057,44736,3923,-9647)
}
$tradeFlows = @{
    FY25 = @(4003,-115019,9392)
    FY24 = @(-8931,-41537,1332)
    FY23 = @(23133,-47099,11305)
    M9_26 = @(-49432,-39282,9850)
    M9_25 = @(5806,-84068,7057)
}
$labels = @('Revenue','EBIT','Net income','DD&A','Gross cash capex','SBC expense','Operating cash flow','Price support','Construction grants','Start-up expense','Advanced projects expense','Interest expense')
$basicShares = [decimal]178267976
$incrementalShares = @(13320013,4574550,962070,421371)
$cashAndInvestments = [decimal]1337.911
$debtPrincipal = @([decimal]862.8,[decimal]150,[decimal]30.340)
$repurchase = [decimal]225.068
$repurchaseShares = [decimal]15.249782
$equity2023 = [decimal]178.082383
$equity2024 = [decimal]163.195788
$equity2025 = [decimal]177.357647
$operatingUnitInputs = @([decimal]115131,[decimal]1994,[decimal]57762,[decimal]1142,[decimal]266531,[decimal]3032,[decimal]100961,[decimal]1020,[decimal]6600,[decimal]301345)
$noteConversionRate = [decimal]45.9939
$grossWarrantShares = [decimal]11201659
$sourcePrice = @([decimal]124,[decimal]55)
$volumeGrowth = @([decimal]1.09,[decimal]1.078)

function Sum-Decimal($items) {
    $sum = [decimal]0
    foreach ($item in $items) { $sum += [decimal]$item }
    return $sum
}
if ((Sum-Decimal @([decimal]0.1,[decimal]0.2)) -ne [decimal]0.3) { throw 'Decimal check failed' }
$ttm = for ($i = 0; $i -lt $labels.Count; $i++) {
    [decimal]$periods.FY25[$i] + [decimal]$periods.M9_26[$i] - [decimal]$periods.M9_25[$i]
}
for ($i = 0; $i -lt $labels.Count; $i++) {
    '{0,-26} {1,9} {2,9} {3,9} {4,9} {5,9} {6,9} {7,9} {8,9}' -f $labels[$i], $ttm[$i], $periods.FY25[$i], $periods.FY24[$i], $periods.FY23[$i], $periods.FY22[$i], $periods.FY21[$i], $periods.FY20[$i], $periods.FY19[$i]
}
foreach ($key in @('FY25','FY24','FY23','FY22','FY21','FY20','FY19','M9_26','M9_25')) {
    '{0} WC investment = {1}' -f $key, (-(Sum-Decimal $workingFlows[$key]))
}
foreach ($key in @('FY25','FY24','FY23','M9_26','M9_25')) {
    '{0} core WC investment = {1}' -f $key, (-(Sum-Decimal $tradeFlows[$key]))
}
'TTM WC investment = {0}; core = {1}' -f (-(Sum-Decimal $workingFlows.FY25)-(Sum-Decimal $workingFlows.M9_26)+(Sum-Decimal $workingFlows.M9_25)), (-(Sum-Decimal $tradeFlows.FY25)-(Sum-Decimal $tradeFlows.M9_26)+(Sum-Decimal $tradeFlows.M9_25))
'TTM diluted proxy = {0}' -f ($basicShares + (Sum-Decimal $incrementalShares))
'Debt principal = {0}; liquidity less principal = {1}' -f (Sum-Decimal $debtPrincipal), ($cashAndInvestments - (Sum-Decimal $debtPrincipal))
'Buyback $/share = {0:F2}' -f ($repurchase / $repurchaseShares)
'GAAP interest coverage = {0:F2}x' -f ($ttm[1] / $ttm[11])
'EBITDA proxy interest coverage = {0:F2}x' -f (($ttm[1] + $ttm[3]) / $ttm[11])
$opMargins = foreach ($key in @('FY22','FY23','FY24')) { [decimal]100 * $periods[$key][1] / $periods[$key][0] }
'Cycle EBIT margins = {0:F1}%, {1:F1}%, {2:F1}%; equal-weight average = {3:F1}%' -f $opMargins[0],$opMargins[1],$opMargins[2],((Sum-Decimal $opMargins)/3)
'NdPr revenue change proxy = {0:F1}%' -f (100 * ($sourcePrice[1] * $volumeGrowth[0] * $volumeGrowth[1] / $sourcePrice[0] - 1))
'Cash flow less gross capex FY22 through TTM, with overlap removed = {0}' -f ($periods.FY22[6]+$periods.FY23[6]+$periods.FY24[6]+$ttm[6]+$periods.M9_25[6]-$periods.FY22[4]-$periods.FY23[4]-$periods.FY24[4]-$ttm[4]-$periods.M9_25[4])
'Net PP&E plus PPA at Q3 2026 = {0}; TTM EBIT / this operating fixed asset base = {1:F1}%' -f ([decimal]1757.949+[decimal]176.759), (100*[decimal]$ttm[1]/1000/([decimal]1757.949+[decimal]176.759))


'NdPr product ASP proxy FY25 {0:F2}; FY24 {1:F2}; 9M26 {2:F2}; Q3 26 {3:F2} USD/kg' -f ($operatingUnitInputs[0]/$operatingUnitInputs[1]),($operatingUnitInputs[2]/$operatingUnitInputs[3]),($operatingUnitInputs[4]/$operatingUnitInputs[5]),($operatingUnitInputs[6]/$operatingUnitInputs[7])
'Outstanding share changes FY23-FY24 {0:P1}, FY24-FY25 {1:P1}; market-linked gross warrant shares overall {2}; gross 2030 note conversion shares {3:F0}' -f ($equity2024/$equity2023-1),($equity2025/$equity2024-1),($basicShares + (Sum-Decimal $incrementalShares) - $incrementalShares[1] + $grossWarrantShares),($debtPrincipal[0]*1000*$noteConversionRate)
