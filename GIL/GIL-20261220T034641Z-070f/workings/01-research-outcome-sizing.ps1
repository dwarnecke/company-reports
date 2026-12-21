$ErrorActionPreference = 'Stop'

# USD billions. FY2026 starting point uses the midpoint of Gildan's November guidance.
$guidanceRange = @(5.4,5.5)
$legacySales2016 = 2.5851
$legacySales2025 = 3.403
$promoSales2015 = 20.808170722
$promoSales2025 = 27.128982165
$hanesReportedSales2022 = 3.862809
$hanesReportedSales2024 = 3.507438
$cottonKnitTopsUs2023 = 12.5
$manmadeKnitTopsUs2023 = 8.2
$basicTopsFraction = 0.75
$innerwearAndFleeceBottomsUs2023 = 9.0
$domesticAndCommercialValueFactor = 1.20
$geoFactor = 1.10
$marketGrowth2023To2026 = 0.02
$marketGrowth2026To2036 = 0.025
$onDemandMarketGrowth = 0.03

# A-H are continuing operating businesses. I is financial restructuring.
$outcomes = @(
    @{ Id='A'; Name='Integration Delivery'; Probability=0.35d; P5=6.35; P10=7.35; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='B'; Name='Retail Shelf Gains'; Probability=0.15d; P5=7.00; P10=8.55; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='C'; Name='Distributor Reset'; Probability=0.15d; P5=5.70; P10=6.45; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='D'; Name='Network Disruption'; Probability=0.10d; P5=6.10; P10=7.10; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='E'; Name='Trade Dislocation'; Probability=0.10d; P5=6.10; P10=7.00; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='F'; Name='Retail Brand Displacement'; Probability=0.05d; P5=5.85; P10=6.65; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='G'; Name='On-Demand Expansion'; Probability=0.05d; P5=6.65; P10=8.00; MarketGrowth=$onDemandMarketGrowth }
    @{ Id='H'; Name='License Loss'; Probability=0.04d; P5=6.25; P10=7.25; MarketGrowth=$marketGrowth2026To2036 }
    @{ Id='I'; Name='Financial Restructuring'; Probability=0.01d }
)

function Get-Cagr([double]$Start,[double]$End,[int]$Years) {
    [math]::Pow($End / $Start, 1.0 / $Years) - 1
}

$start = ($guidanceRange[0] + $guidanceRange[1]) / 2
$market2026 = (($cottonKnitTopsUs2023 + $manmadeKnitTopsUs2023) * $basicTopsFraction + $innerwearAndFleeceBottomsUs2023) *
    $domesticAndCommercialValueFactor * $geoFactor * [math]::Pow(1 + $marketGrowth2023To2026, 3)
$total = 0d
foreach ($outcome in $outcomes) { $total += $outcome.Probability }
if ($total -ne 1d) { throw "Probabilities sum to $total." }

'Probability sum = {0:0.00}' -f $total
'Revenue starting point = {0:N2} billion' -f $start
'Legacy Gildan FY2016-25 revenue CAGR = {0:P2}' -f (Get-Cagr $legacySales2016 $legacySales2025 9)
'PPAI FY2015-25 promotional products CAGR = {0:P2}' -f (Get-Cagr $promoSales2015 $promoSales2025 10)
'Hanes reported FY2022-24 continuing revenue CAGR = {0:P2}' -f (Get-Cagr $hanesReportedSales2022 $hanesReportedSales2024 2)
''
'| ID | Outcome | Probability | P5 revenue | P10 revenue | 2026 market | P10 market | 2026 share | P10 share | 0-5 CAGR | 5-10 CAGR | 0-10 CAGR |'
'|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    if (-not $outcome.ContainsKey('P5')) {
        '| {0} | {1} | {2:0.00} | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a |' -f $outcome.Id,$outcome.Name,$outcome.Probability
        continue
    }
    $market2036 = $market2026 * [math]::Pow(1 + $outcome.MarketGrowth, 10)
    '| {0} | {1} | {2:0.00} | {3:N2} | {4:N2} | {5:N0} | {6:N0} | {7:P1} | {8:P1} | {9:P1} | {10:P1} | {11:P1} |' -f $outcome.Id,$outcome.Name,$outcome.Probability,$outcome.P5,$outcome.P10,$market2026,$market2036,($start / $market2026),($outcome.P10 / $market2036),(Get-Cagr $start $outcome.P5 5),(Get-Cagr $outcome.P5 $outcome.P10 5),(Get-Cagr $start $outcome.P10 10)
}
