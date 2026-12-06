$ErrorActionPreference = 'Stop'

# PulteGroup FY2025 Form 10-K, Note 3. Monetary inputs are in USD thousands.
$segmentInputs = @'
Name,Revenue2025,Revenue2024,Costs2025,SGA2025,Pretax2025,Closings2025,Closings2024,ASP2025,ASP2024
Northeast,1242515,1068199,840045,102160,293867,1649,1518,753,704
Southeast,2959063,2880882,2069322,295164,560480,5598,5697,529,506
Florida,4264540,4706048,3010191,401278,821646,7442,7906,573,595
Midwest,2727733,2590309,1930473,246908,539061,5026,4750,543,545
Texas,1675539,2140699,1273133,221400,162179,4352,5452,385,393
West,3876804,3933430,3115723,343738,378997,5505,5896,704,667
Other Homebuilding,177092,194389,268575,-36720,-2939,0,0,0,0
Financial Services,388667,432994,231887,0,158030,0,0,0,0
'@ | ConvertFrom-Csv

# Financial statement and MD&A inputs. FY2021 and FY2022 use the FY2023 recast for revenue and cost.
$homeInputs = @'
Period,HomeRevenue,HomeCost,Closings,NetOrders,AverageCommunities
FY2019,9915705,7628700,23232,24977,863
FY2020,10579896,8004823,24624,29275,874
FY2021,13186925,9652074,28894,31739,799
FY2022,15548119,10867879,29111,23277,810
FY2023,15598707,11030206,28603,,
FY2024,17318521,12311766,31219,29226,
FY2025,16743522,12341421,29572,27914,
9M2025,12265619,8968112,21751,21486,986
9M2026,10973638,8258644,19975,21778,1064
Q32025,4248375,3133548,7529,6638,1002
Q32026,3859030,2901856,6876,6208,1077
'@ | ConvertFrom-Csv

$earningsInputs = @'
Period,Pretax,ReserveRelease,GoodwillImpairment,PropertyImpairment,JVGains,PropertyGain,ManufacturingGain,DebtRetirementLoss,LandCharges
FY2023,3449267,130841,0,0,0,0,0,-663,43115
FY2024,4005879,333853,0,0,39500,17500,0,222,34572
FY2025,2911321,42298,28553,49629,0,0,0,0,126914
9M2025,2256082,8666,0,0,0,0,0,0,69811
9M2026,1697041,13514,0,0,0,0,21400,2637,65030
'@ | ConvertFrom-Csv

$fy2025MortgageRevenue = [decimal]283799
$fy2025MortgageOriginations = [decimal]18977
$fy2025MortgagePrincipal = [decimal]8229007
$fy2025FinancialServicesPretax = [decimal]158030
$fy2025TotalClosings = [decimal]29572
$fy2025LandInventory = [decimal]12925413
$sep2026LandInventory = [decimal]14090509
$sep2026TotalControlledLots = [decimal]224275
$sep2026OptionedLots = [decimal]122515
$sep2026BacklogUnits = [decimal]10298
$sep2026BacklogDollars = [decimal]6444435
$sep2025BacklogUnits = [decimal]9888
$sep2025BacklogDollars = [decimal]6234554
$fy2024NationalNewHomeSales = [decimal]686000
$fy2025NationalNewHomeSales = [decimal]678000
$ytd2025NationalNewHomeSales = [decimal]569000
$ytd2026NationalNewHomeSales = [decimal]552000
$millionsDivisor = [decimal]1000
$percent = [decimal]100

if ((([decimal]250 - [decimal]175) / [decimal]250) * $percent -ne [decimal]30) {
    throw 'Known gross-margin calculation failed.'
}

$totalOperatingProxy = [decimal]0
foreach ($segment in $segmentInputs) {
    $operatingProxy = [decimal]$segment.Revenue2025 - [decimal]$segment.Costs2025 - [decimal]$segment.SGA2025
    $totalOperatingProxy += $operatingProxy
    '{0,-20} revenue FY25 {1,10:N3}, FY24 {2,10:N3}, operating proxy {3,9:N3}, pretax {4,9:N3}' -f $segment.Name, ([decimal]$segment.Revenue2025 / $millionsDivisor), ([decimal]$segment.Revenue2024 / $millionsDivisor), ($operatingProxy / $millionsDivisor), ([decimal]$segment.Pretax2025 / $millionsDivisor)
    if ([decimal]$segment.Closings2025 -gt 0) {
        '  Closings FY25 {0:N0}, FY24 {1:N0}; ASP ($k) FY25 {2:N0}, FY24 {3:N0}' -f [decimal]$segment.Closings2025, [decimal]$segment.Closings2024, [decimal]$segment.ASP2025, [decimal]$segment.ASP2024
    }
}
'Operating proxy total ($m) {0:N3}' -f ($totalOperatingProxy / $millionsDivisor)

$periods = @{}
foreach ($row in $homeInputs) { $periods[$row.Period] = $row }
$latestYear = $periods.FY2025
$latestYtd = $periods['9M2026']
$priorYtd = $periods['9M2025']
$ttm = [pscustomobject]@{ Period = 'TTM' }
foreach ($metric in 'HomeRevenue','HomeCost','Closings','NetOrders') {
    Add-Member -InputObject $ttm -NotePropertyName $metric -NotePropertyValue ([decimal]$latestYear.$metric + [decimal]$latestYtd.$metric - [decimal]$priorYtd.$metric)
}
foreach ($row in @($ttm) + @($homeInputs)) {
    $revenue = [decimal]$row.HomeRevenue
    $cost = [decimal]$row.HomeCost
    $units = [decimal]$row.Closings
    '{0,-7} revenue/unit {1:N2}, cost/unit {2:N2}, gross/unit {3:N2} ($k); gross margin {4:N2}%; closings {5:N0}' -f $row.Period, ($revenue / $units), ($cost / $units), (($revenue - $cost) / $units), (($revenue - $cost) / $revenue * $percent), $units
    if ($row.AverageCommunities) {
        '{0,-7} orders per average community in period {1:N2}' -f $row.Period, ([decimal]$row.NetOrders / [decimal]$row.AverageCommunities)
    }
}

$normalizations = @{}
$earningsPeriods = @{}
foreach ($row in $earningsInputs) {
    $normalized = [decimal]$row.Pretax - [decimal]$row.ReserveRelease + [decimal]$row.GoodwillImpairment + [decimal]$row.PropertyImpairment - [decimal]$row.JVGains - [decimal]$row.PropertyGain - [decimal]$row.ManufacturingGain + [decimal]$row.DebtRetirementLoss
    $normalizations[$row.Period] = $normalized
    $earningsPeriods[$row.Period] = $row
    '{0,-7} pretax after listed adjustments {1:N3}; filed land charges retained {2:N3} ($m)' -f $row.Period, ($normalized / $millionsDivisor), ([decimal]$row.LandCharges / $millionsDivisor)
}
'TTM pretax after listed adjustments ($m) {0:N3}' -f (($normalizations.FY2025 + $normalizations['9M2026'] - $normalizations['9M2025']) / $millionsDivisor)
'TTM reserve release ($m) {0:N3}' -f (([decimal]$earningsPeriods.FY2025.ReserveRelease + [decimal]$earningsPeriods['9M2026'].ReserveRelease - [decimal]$earningsPeriods['9M2025'].ReserveRelease) / $millionsDivisor)
'TTM land charges ($m) {0:N3}' -f (([decimal]$earningsPeriods.FY2025.LandCharges + [decimal]$earningsPeriods['9M2026'].LandCharges - [decimal]$earningsPeriods['9M2025'].LandCharges) / $millionsDivisor)
'FY2025 mortgage revenue per loan ($k) {0:N2}' -f ($fy2025MortgageRevenue / $fy2025MortgageOriginations)
'FY2025 mortgage principal per loan ($k) {0:N2}' -f ($fy2025MortgagePrincipal / $fy2025MortgageOriginations)
'FY2025 Financial Services pretax per home closing ($k) {0:N2}' -f ($fy2025FinancialServicesPretax / $fy2025TotalClosings)
'Increase in house and land inventory, December to September ($m) {0:N3}' -f (($sep2026LandInventory - $fy2025LandInventory) / $millionsDivisor)
'September 2026 optioned lot percentage {0:N2}' -f ($sep2026OptionedLots / $sep2026TotalControlledLots * $percent)
'September 2026 backlog dollars per home ($k) {0:N2}' -f ($sep2026BacklogDollars / $sep2026BacklogUnits)
'September 2025 backlog dollars per home ($k) {0:N2}' -f ($sep2025BacklogDollars / $sep2025BacklogUnits)
'FY2025 national vs FY2024 new home sales change (%) {0:N2}' -f (($fy2025NationalNewHomeSales / $fy2024NationalNewHomeSales - [decimal]1) * $percent)
'October 2026 YTD vs 2025 new home sales change (%) {0:N2}' -f (($ytd2026NationalNewHomeSales / $ytd2025NationalNewHomeSales - [decimal]1) * $percent)
