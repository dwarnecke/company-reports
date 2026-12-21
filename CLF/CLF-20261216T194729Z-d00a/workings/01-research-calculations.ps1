$ErrorActionPreference = 'Stop'

# Cleveland-Cliffs FY2025 10-K and Q3 2026 10-Q. USD millions except tons and shares.
$financials = [ordered]@{
    Revenue = @(18610, 15760, 14297)
    EBIT = @(-1579, 49, -1248)
    NetIncome = @(-1428, -198, -1193)
    ParentNetIncome = @(-1478, -230, -1235)
    DepreciationDepletionAmortization = @(1235, 780, 963)
    CashCapex = @(561, 461, 421)
    CoreWorkingCapitalInvestment = @(-(134+315-78), -(-723+59+412), -(-215+399-31))
    NetInterest = @(594, 452, 442)
    OperatingCashFlow = @(-462, 129, -449)
    ShipmentsMillionNetTons = @([decimal]16.229, [decimal]12.283, [decimal]12.459)
}

# BLS sectoral output, and Cleveland-Cliffs consolidated statements of operations.
$industryCycles = @(@(103834.259, 74865.620), @(98276.652, 69848.287), @(122809.073, 92676.715), @(116399.162, 58591.369))
$recentCycleRevenue = @(22989, 21996, 19185, 18610)
$recentCycleEbit = @(1939, 659, -763, -1579)
$pandemicWindowRevenue = @(2332.4, 1989.9, 5354, 20444)
$pandemicWindowEbit = @(673.2, 429.3, -142, 4012)
$legacyCycleRevenue = @(3373.2, 2013.3, 2109.0)
$legacyCycleEbit = @(130.1, 151.3, 240.8)
$cashFlows2020to2025 = @(-258, 2785, 2423, 2267, 105, -462)
$capitalSpending2020to2025 = @(525, 705, 943, 646, 695, 561)

# Outcome judgments. Volume in million net tons, all-in steel price in USD per ton,
# add-on revenue in USD billions, and market in million net tons.
$outcomes = @(
    @{ Id = 'A'; Weight = [decimal]0.40; Vol5 = 16.5; Price5 = 1120; Other5 = 2.00; Vol10 = 17.25; Price10 = 1150; Other10 = 2.20; Market10 = 122 },
    @{ Id = 'B'; Weight = [decimal]0.20; Vol5 = 15.25; Price5 = 970; Other5 = 1.90; Vol10 = 15.0; Price10 = 990; Other10 = 2.00; Market10 = 121 },
    @{ Id = 'C'; Weight = [decimal]0.10; Vol5 = 17.25; Price5 = 1320; Other5 = 2.10; Vol10 = 18.0; Price10 = 1360; Other10 = 2.30; Market10 = 128 },
    @{ Id = 'D'; Weight = [decimal]0.10; Vol5 = 14.4; Price5 = 1080; Other5 = 1.90; Vol10 = 13.3; Price10 = 1100; Other10 = 1.80; Market10 = 122 },
    @{ Id = 'E'; Weight = [decimal]0.05; Vol5 = 17.4; Price5 = 1160; Other5 = 2.10; Vol10 = 19.0; Price10 = 1190; Other10 = 2.35; Market10 = 124 },
    @{ Id = 'G'; Weight = [decimal]0.05; Vol5 = 14.8; Price5 = 1110; Other5 = 1.85; Vol10 = 15.0; Price10 = 1150; Other10 = 1.95; Market10 = 122 },
    @{ Id = 'H'; Weight = [decimal]0.05; Vol5 = 15.8; Price5 = 1050; Other5 = 2.00; Vol10 = 15.3; Price10 = 1060; Other10 = 2.00; Market10 = 123 }
)
$distressWeight = [decimal]0.05
$marketUsMt2025 = [decimal]90.9
$marketCanadaMt2025 = [decimal]12.6
$usGrowth2026 = [decimal]0.02
$metricToNetTons = [decimal]1.10231131
$localFraction = [decimal]0.96
$slabAndOtherTtm = [decimal]1.462 + [decimal]0.189 - [decimal]1.188
$borrowingBase = [decimal]4060
$ablDrawn = [decimal]834
$lettersOfCredit = [decimal]57
$cash = [decimal]77
$debtPrincipal = [decimal]7712
$coverCommonShares = [decimal]570.584966
$incrementalShares = [decimal]2
$investmentCapacityCosts = @([decimal]3000, [decimal]4000)
$capacityScale = [decimal]3
$capacityLoading = [decimal]0.85
$annualCapitalCharge = [decimal]0.105

function Get-Power([decimal]$Base, [int]$Years) {
    [decimal]$result = 1
    for ($year = 0; $year -lt $Years; $year++) { $result *= $Base }
    return $result
}

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$low = 0
    [decimal]$high = 4
    [decimal]$ratio = $End / $Start
    for ($step = 0; $step -lt 70; $step++) {
        [decimal]$mid = ($low + $high) / 2
        if ((Get-Power $mid $Years) -lt $ratio) { $low = $mid } else { $high = $mid }
    }
    return (($low + $high) / 2 - 1)
}

if ([decimal]121 / (Get-Power 1.10 2) -ne 100) { throw 'Known discount calculation failed.' }
if ([decimal]::Round((Get-Cagr 100 121 2), 6) -ne [decimal]0.10) { throw 'Known growth calculation failed.' }
'Known decimal checks passed.'

$ttm = [ordered]@{}
foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    $ttm[$line] = [decimal]$values[0] + [decimal]$values[1] - [decimal]$values[2]
}
$ttm.GetEnumerator() | Format-Table -AutoSize
foreach ($cycle in $industryCycles) {
    'Industry output change: {0:P2}' -f ([decimal]$cycle[1] / [decimal]$cycle[0] - 1)
}
function Write-Margins($Revenue, $Ebit) {
    [decimal]$sales = 0
    [decimal]$profit = 0
    for ($i = 0; $i -lt $Revenue.Count; $i++) {
        $sales += [decimal]$Revenue[$i]
        $profit += [decimal]$Ebit[$i]
        '  Annual margin: {0:P2}' -f ([decimal]$Ebit[$i] / [decimal]$Revenue[$i])
    }
    '  Revenue-weighted margin: {0:P2}' -f ($profit / $sales)
}
'2022-2025'; Write-Margins $recentCycleRevenue $recentCycleEbit
'2018-2021 (as reported; corporate perimeter changes)'; Write-Margins $pandemicWindowRevenue $pandemicWindowEbit
'2014-2016 (legacy mining perimeter)'; Write-Margins $legacyCycleRevenue $legacyCycleEbit

[decimal]$cumulativeCashAfterCapex = 0
for ($i = 0; $i -lt $cashFlows2020to2025.Count; $i++) {
    $cumulativeCashAfterCapex += [decimal]$cashFlows2020to2025[$i] - [decimal]$capitalSpending2020to2025[$i]
}
'Cumulative 2020-2025 cash from operations less capex: {0:F0}' -f $cumulativeCashAfterCapex
'Net debt principal: {0:F0}; liquidity: {1:F0}; diluted share proxy: {2:F3}' -f ($debtPrincipal - $cash), ($borrowingBase - $ablDrawn - $lettersOfCredit + $cash), ($coverCommonShares + $incrementalShares)
foreach ($projectCost in $investmentCapacityCosts) {
    'Annual replacement capital cost at project cost {0:F0}m: {1:F0} per shipped net ton' -f $projectCost, ($projectCost * $annualCapitalCharge / ($capacityScale * $capacityLoading))
}

[decimal]$market = ($marketUsMt2025 * (1 + $usGrowth2026) + $marketCanadaMt2025) * $metricToNetTons
[decimal]$revenue = $ttm.Revenue / 1000
'Current market: {0:F2}; current indicative share: {1:P2}' -f $market, (($ttm.ShipmentsMillionNetTons - $slabAndOtherTtm) * $localFraction / $market)
'Historical revenue CAGR 2021 to 2025: {0:P2}; 2022 to 2025: {1:P2}; 2023 to 2025: {2:P2}' -f (Get-Cagr 20444 18610 4), (Get-Cagr 22989 18610 3), (Get-Cagr 21996 18610 2)
'Buyback prices, 2023 and 2024: {0:F2}, {1:F2}' -f ([decimal]152 / [decimal]10.4), ([decimal]733 / [decimal]37.9)
'Interest coverage TTM EBIT, TTM EBIT+DDA and Q3 EBIT: {0:F2}, {1:F2}, {2:F2}' -f ($ttm.EBIT / $ttm.NetInterest), (($ttm.EBIT + $ttm.DepreciationDepletionAmortization) / $ttm.NetInterest), ([decimal]311 / 148)

$weight = $distressWeight
foreach ($outcome in $outcomes) {
    $weight += $outcome.Weight
    [decimal]$period5 = [decimal]$outcome.Vol5 * [decimal]$outcome.Price5 / 1000 + [decimal]$outcome.Other5
    [decimal]$period10 = [decimal]$outcome.Vol10 * [decimal]$outcome.Price10 / 1000 + [decimal]$outcome.Other10
    [decimal]$share10 = [decimal]$outcome.Vol10 * $localFraction / [decimal]$outcome.Market10
    '{0}: P5 {1:F3}; P10 {2:F3}; CAGR P5 {3:P2}; CAGR P10 {4:P2}; share P10 {5:P2}' -f $outcome.Id, $period5, $period10, (Get-Cagr $revenue $period5 5), (Get-Cagr $revenue $period10 10), $share10
}
if ($weight -ne 1) { throw "Outcome probabilities sum to $weight." }
'Outcome probabilities sum to 1.00.'
