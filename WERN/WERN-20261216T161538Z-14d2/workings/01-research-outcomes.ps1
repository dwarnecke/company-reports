$ErrorActionPreference = 'Stop'

# Revenue in nominal USD billions. Today is a rounded pro forma TTM including FirstFleet.
$todayRevenue = [decimal]3.60
$troughDecline = [decimal]0.10
$todayMarketMiles = [decimal]195
$period10MarketMiles = [decimal]225
$todayCompanyMiles = [decimal]1.00
$generalFreightRevenue = @{2018=122.875463;2019=121.331166;2020=121.751615;2021=145.248616;2022=172.717339;2024=161.329027}
$companyHistory = @{2015=2.093529;2016=2.008991;2017=2.116737;2018=2.457914;2019=2.463701;2020=2.372178;2021=2.734372;2022=3.289978;2023=3.283499;2024=3.030258;2025=2.974396}
$companyOperatingIncome = @{2015=.200456;2016=.126070;2017=.143820;2018=.224215;2019=.225472;2020=.227438;2022=.323076;2023=.176416;2024=.066148;2025=.011657}
$outcomes = @(
    @{Id='A'; Probability=[decimal]0.60; Year5=[decimal]4.00; Year10=[decimal]5.15; Year10Miles=[decimal]1.30},
    @{Id='B'; Probability=[decimal]0.20; Year5=[decimal]4.75; Year10=[decimal]6.85; Year10Miles=[decimal]1.72},
    @{Id='C'; Probability=[decimal]0.10; Year5=[decimal]3.35; Year10=[decimal]4.10; Year10Miles=[decimal]0.97},
    @{Id='D'; Probability=[decimal]0.07; Year5=[decimal]3.55; Year10=[decimal]4.45; Year10Miles=[decimal]1.26},
    @{Id='E'; Probability=[decimal]0.03}
)

function Get-CompoundGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $lower = [decimal]0
    $upper = [decimal]4
    for ($step = 0; $step -lt 48; $step++) {
        $factor = ($lower + $upper) / 2
        $powered = [decimal]1
        for ($year = 0; $year -lt $years; $year++) {
            $powered *= $factor
        }
        if ($powered -lt $target) { $lower = $factor } else { $upper = $factor }
    }
    return ($lower + $upper) / 2 - 1
}

if ([decimal]::Round((Get-CompoundGrowth 100 121 2), 8) -ne [decimal]0.10) { throw 'CAGR check failed.' }
$total = [decimal]0
foreach ($outcome in $outcomes) {
    $total += $outcome.Probability
    if ($outcome.Id -eq 'E') { continue }
    $preTrough = $outcome.Year5 / (1 - $troughDecline)
    '{0}: P4 {1:N2}; P5 {2:N2}; P10 {3:N2}; CAGR 0–5 {4:P1}, 0–10 {5:P1}, 5–10 {6:P1}; mile share {7:P2} today to {8:P2} in P10' -f $outcome.Id,$preTrough,$outcome.Year5,$outcome.Year10,(Get-CompoundGrowth $todayRevenue $outcome.Year5 5),(Get-CompoundGrowth $todayRevenue $outcome.Year10 10),(Get-CompoundGrowth $outcome.Year5 $outcome.Year10 5),($todayCompanyMiles/$todayMarketMiles),($outcome.Year10Miles/$period10MarketMiles)
}
if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
'Probability total {0:N2}' -f $total
'Census industry revenue changes 2018–2019 {0:P2}; 2022–2024 {1:P2}' -f ([decimal]$generalFreightRevenue[2019]/[decimal]$generalFreightRevenue[2018]-1),([decimal]$generalFreightRevenue[2024]/[decimal]$generalFreightRevenue[2022]-1)
foreach ($years in @(@(2015,2016),@(2018,2020),@(2022,2025))) {
    $first = $years[0]
    $last = $years[1]
    $marginTotal = [decimal]0
    for ($year = $first; $year -le $last; $year++) {
        $marginTotal += [decimal]$companyOperatingIncome[$year]/[decimal]$companyHistory[$year]
    }
    '{0}–{1}: first margin {2:P2}; last margin {3:P2}; average {4:P2}' -f $first,$last,([decimal]$companyOperatingIncome[$first]/[decimal]$companyHistory[$first]),([decimal]$companyOperatingIncome[$last]/[decimal]$companyHistory[$last]),($marginTotal/($last-$first+1))
}
foreach ($year in @(2015,2018,2020,2022)) {
    'Werner {0}–2025 reported revenue CAGR {1:P2}' -f $year,(Get-CompoundGrowth $companyHistory[$year] $companyHistory[2025] (2025-$year))
}
'J.B. Hunt DCS reported/recast revenue CAGR 2019–2025: {0:P1}; Schneider dedicated approximate CAGR 2019–2025: {1:P1}' -f (Get-CompoundGrowth 2.13 3.38 6),(Get-CompoundGrowth .706 1.7381 6)
