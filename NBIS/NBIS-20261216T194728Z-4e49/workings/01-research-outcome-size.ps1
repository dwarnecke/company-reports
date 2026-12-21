$ErrorActionPreference = 'Stop'

# USD billions unless specified. FY 2025 20-F and Q3 2026 6-K, plus Q3 letter.
$baseRevenue = [decimal]2.1898
$fy25Revenue = [decimal]0.5298
$fy24Revenue = [decimal]0.0915
$fy23Revenue = [decimal]0.0098
$cloudFiscalYear = [decimal]0.4803
$cloudPriorNineMonths = [decimal]0.2662
$cloudLatestNineMonths = [decimal]1.9384
$eliminations = [decimal]0.0059 - [decimal]0.0037 + [decimal]0.0101
$oneTimePartnerRevenue = [decimal]0.325
$market2026PowerGW = [decimal]37
$market2026RevenuePerGW = [decimal]8
$market2036PowerGW = [decimal]180
$market2036RevenuePerGW = [decimal]5
$lowDemandPowerGW = [decimal]125
$lowDemandRevenuePerGW = [decimal]4
$scenarios = @(
    @{ Id = 'A'; Period5 = [decimal]30; Period10 = [decimal]46; Probability = [decimal]0.35 },
    @{ Id = 'B'; Period5 = [decimal]45; Period10 = [decimal]75; Probability = [decimal]0.20 },
    @{ Id = 'C'; Period5 = [decimal]18; Period10 = [decimal]16; Probability = [decimal]0.20 },
    @{ Id = 'D'; Period5 = [decimal]8; Period10 = [decimal]10; Probability = [decimal]0.10 },
    @{ Id = 'E'; Period5 = $null; Period10 = $null; Probability = [decimal]0.05 },
    @{ Id = 'F'; Period5 = [decimal]12; Period10 = [decimal]10; Probability = [decimal]0.10; LowerMarket = $true }
)

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$lower = 0
    [decimal]$upper = [decimal]1 + $End / $Start
    for ($iteration = 0; $iteration -lt 75; $iteration++) {
        [decimal]$factor = ($lower + $upper) / 2
        [decimal]$value = $Start
        for ($year = 0; $year -lt $Years; $year++) { $value *= $factor }
        if ($value -lt $End) { $lower = $factor } else { $upper = $factor }
    }
    return ($lower + $upper) / 2 - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 10) -ne [decimal]0.1) {
    throw 'Annual growth arithmetic check failed.'
}

$currentMarket = $market2026PowerGW * $market2026RevenuePerGW
$futureMarket = $market2036PowerGW * $market2036RevenuePerGW
$lowDemandMarket = $lowDemandPowerGW * $lowDemandRevenuePerGW
$currentCloudRevenue = $cloudFiscalYear - $cloudPriorNineMonths + $cloudLatestNineMonths - $eliminations - $oneTimePartnerRevenue
$currentShare = $currentCloudRevenue / $currentMarket
[decimal]$probabilityTotal = 0
$lines = @(
    '| ID | Probability | P5 revenue ($bn) | P10 revenue ($bn) | TTM to P5 CAGR | TTM to P10 CAGR | P5 to P10 CAGR | Today share | P10 share |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($scenario in $scenarios) {
    $probabilityTotal += $scenario.Probability
    if ($null -eq $scenario.Period5) {
        $lines += '| {0} | {1:N2} | n/a | n/a | n/a | n/a | n/a | {2:P1} | n/a |' -f $scenario.Id, $scenario.Probability, $currentShare
        continue
    }
    $growthTo5 = Get-AnnualGrowth $baseRevenue $scenario.Period5 5
    $growthTo10 = Get-AnnualGrowth $baseRevenue $scenario.Period10 10
    $growthFrom5 = Get-AnnualGrowth $scenario.Period5 $scenario.Period10 5
    $scenarioMarket = $futureMarket
    if ($scenario.LowerMarket) { $scenarioMarket = $lowDemandMarket }
    $lines += '| {0} | {1:N2} | {2:N0} | {3:N0} | {4:P1} | {5:P1} | {6:P1} | {7:P1} | {8:P1} |' -f $scenario.Id, $scenario.Probability, $scenario.Period5, $scenario.Period10, $growthTo5, $growthTo10, $growthFrom5, $currentShare, ($scenario.Period10 / $scenarioMarket)
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8
$lines
'Market proxy: ${0:N0}bn to ${1:N0}bn (${2:N0}bn for F). Current normalized cloud revenue: ${3:N4}bn' -f $currentMarket, $futureMarket, $lowDemandMarket, $currentCloudRevenue
'Historical FY 2024 YoY / FY 2025 YoY / TTM vs FY 2025: {0:P1} / {1:P1} / {2:P1}' -f ($fy24Revenue / $fy23Revenue - 1), ($fy25Revenue / $fy24Revenue - 1), ($baseRevenue / $fy25Revenue - 1)
