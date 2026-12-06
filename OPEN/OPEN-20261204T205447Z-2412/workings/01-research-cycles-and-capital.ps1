$existingSales = @{
    CrisisPeak = [decimal]7.08
    CrisisLow = [decimal]4.19
    RecentPeak = [decimal]6.12
    RecentLow = [decimal]4.06
    October2026 = [decimal]3.75
}
$medianPrice = @{
    CrisisPeak = [decimal]219600
    CrisisLow = [decimal]173000
    RecentPeak = [decimal]350700
    RecentLow = [decimal]414300
}
$residentialInvestment = @{
    CrisisPeak = [decimal]1092.987
    CrisisLow = [decimal]472.150
    RecentPeak = [decimal]905.396
    RecentLow = [decimal]763.429
}
$housingStarts = @{
    CrisisPeak = [decimal]2068.3
    CrisisLow = [decimal]554.0
    RecentPeak = [decimal]1601
    RecentLow = [decimal]1356
}
$revenue = @{2019=4741; 2020=2583; 2021=8021; 2022=15567; 2023=6946; 2024=5153; 2025=4371; 2026=3361}
$ebit = @{2019=-248; 2020=-186; 2021=-568; 2022=-931; 2023=-386; 2024=-320; 2025=-287; 2026=-640}
$sold = @{2019=18799; 2020=9913; 2021=21725; 2022=39183; 2023=18708; 2024=13593; 2025=11791; 2026=8966}
$fy25Cohort = @{ Gross=344; DirectSelling=123; Holding=71; Contribution=150 }
$q326Cohort = @{ Revenue=1022; Homes=2728; Contribution=34 }
$shareInputs = @{ Basic=930238919; ServiceRsu=27591000; Options=2822681; Espp=1124000; SubsequentRsu=26132159 }
$debt = @{ PrincipalA=62000000; RateA=[decimal]637.105; PrincipalB=650000000; RateB=[decimal]212.2466; Revolvers=1292; SeniorTerm=725; Mezzanine=350; GrossFacility=7450 }

function Get-Change([decimal]$Start, [decimal]$End) { return ($End / $Start - [decimal]1) * [decimal]100 }
if ((Get-Change 200 150) -ne [decimal]-25) { throw 'Percent change arithmetic check failed.' }
foreach ($period in 'Crisis', 'Recent') {
    $peak = "${period}Peak"
    $low = "${period}Low"
    $peakValue = $existingSales[$peak] * $medianPrice[$peak] / [decimal]1000
    $lowValue = $existingSales[$low] * $medianPrice[$low] / [decimal]1000
    '{0}: volume {1:N1}%, price {2:N1}%, turnover proxy ${3:N0}bn to ${4:N0}bn ({5:N1}%), real residential investment {6:N1}%, starts {7:N1}%' -f $period, (Get-Change $existingSales[$peak] $existingSales[$low]), (Get-Change $medianPrice[$peak] $medianPrice[$low]), $peakValue, $lowValue, (Get-Change $peakValue $lowValue), (Get-Change $residentialInvestment[$peak] $residentialInvestment[$low]), (Get-Change $housingStarts[$peak] $housingStarts[$low])
}
$cycleMarginSum = [decimal]0
foreach ($year in 2019..2026) {
    $margin = if ($ebit.ContainsKey($year)) { [decimal]100 * [decimal]$ebit[$year] / [decimal]$revenue[$year] }
    if ($year -ge 2021 -and $year -le 2025) { $cycleMarginSum += $margin }
    '{0}: revenue per home ${1:N0}, EBIT margin {2:N1}%' -f $year, ([decimal]1000000 * [decimal]$revenue[$year] / [decimal]$sold[$year]), $margin
}
'FY21-FY25 EBIT margin average: {0:N1}%' -f ($cycleMarginSum / [decimal]5)
'FY19-FY20 EBIT margin average: {0:N1}%' -f (([decimal]100 * $ebit[2019] / $revenue[2019] + [decimal]100 * $ebit[2020] / $revenue[2020]) / [decimal]2)
'May 2020 year-over-year sales-value proxy change: {0:N1}%' -f (([decimal]0.734 * [decimal]1.023 - [decimal]1) * [decimal]100)
foreach ($line in $fy25Cohort.Keys) {
    'FY25 {0} per resale: ${1:N0}' -f $line, ([decimal]1000000 * [decimal]$fy25Cohort[$line] / [decimal]$sold[2025])
}
'Q3 2026 blended revenue and contribution per resale: ${0:N0}; ${1:N0}' -f ([decimal]1000000 * $q326Cohort.Revenue / $q326Cohort.Homes), ([decimal]1000000 * $q326Cohort.Contribution / $q326Cohort.Homes)
$grossCompensationShares = [decimal]$shareInputs.Basic + $shareInputs.ServiceRsu + $shareInputs.Options + $shareInputs.Espp
$shareEquivalentA = [decimal]$debt.PrincipalA / [decimal]1000 * $debt.RateA
$shareEquivalentB = [decimal]$debt.PrincipalB / [decimal]1000 * $debt.RateB
'Basic plus gross ordinary awards: {0:N0}; face conversion equivalents A: {1:N0}; B: {2:N0}' -f $grossCompensationShares, $shareEquivalentA, $shareEquivalentB
'Basic plus gross ordinary awards with subsequent grants: {0:N0}' -f ($grossCompensationShares + $shareInputs.SubsequentRsu)
'Gross facility headroom ($m): {0:N0}' -f ([decimal]$debt.GrossFacility - $debt.Revolvers - $debt.SeniorTerm - $debt.Mezzanine)
'2021 to October 2026 sales pace change: {0:N1}%' -f (Get-Change $existingSales.RecentPeak $existingSales.October2026)
