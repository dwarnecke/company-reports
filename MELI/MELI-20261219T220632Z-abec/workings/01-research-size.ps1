Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions. Current market values are rounded estimates.
[decimal]$revenueToday = 38.523
[decimal]$gmvToday = 83.600
[decimal]$onlineRetailToday = 215
[decimal]$totalRetailToday = 1800
[decimal]$totalRetailP10 = 2550
[decimal]$periodFiveRetailDownturn = 0.11
[decimal]$fiscal2023Revenue = 15.107
[decimal]$fiscal2025Revenue = 28.893
[decimal]$fiscal2021Revenue = 7.069
[decimal]$fiscal2024Revenue = 20.777
[decimal]$nineMonths2025Revenue = 20.134
[decimal]$nineMonths2024Revenue = 14.718

# Commerce and Fintech are rounded judgments stated in the research document.
# The P5 Commerce and GMV entries already include the assumed downturn.
$paths = @(
    @{ Id = 'A'; Probability = [decimal]0.55; Commerce5 = 42; Fintech5 = 34; GMV5 = 155; Commerce10 = 65; Fintech10 = 55; GMV10 = 240; OnlineShare10 = [decimal]0.22 },
    @{ Id = 'B'; Probability = [decimal]0.15; Commerce5 = 47; Fintech5 = 44; GMV5 = 174; Commerce10 = 80; Fintech10 = 77; GMV10 = 290; OnlineShare10 = [decimal]0.24 },
    @{ Id = 'C'; Probability = [decimal]0.20; Commerce5 = 32; Fintech5 = 22; GMV5 = 125; Commerce10 = 38; Fintech10 = 31; GMV10 = 155; OnlineShare10 = [decimal]0.21 },
    @{ Id = 'D'; Probability = [decimal]0.08; Commerce5 = 40; Fintech5 = 23; GMV5 = 150; Commerce10 = 57; Fintech10 = 35; GMV10 = 215; OnlineShare10 = [decimal]0.22 },
    @{ Id = 'E'; Probability = [decimal]0.02 }
)

function Get-CompoundFactor([decimal]$factor, [int]$years) {
    [decimal]$result = 1
    for ($year = 0; $year -lt $years; $year++) {
        $result *= $factor
    }
    $result
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$target = $end / $start
    [decimal]$low = 0
    [decimal]$high = [decimal]1 + $target
    for ($iteration = 0; $iteration -lt 65; $iteration++) {
        [decimal]$midpoint = ($low + $high) / 2
        if ((Get-CompoundFactor $midpoint $years) -lt $target) {
            $low = $midpoint
        } else {
            $high = $midpoint
        }
    }
    ($low + $high) / 2 - 1
}

if ((Get-CompoundFactor ([decimal]1.10) 2) -ne [decimal]1.21) {
    throw 'Decimal compounding check failed.'
}
[decimal]$totalProbability = 0
foreach ($path in $paths) { $totalProbability += $path.Probability }
if ($totalProbability -ne 1) { throw 'Probabilities do not sum to one.' }

'Total probability: {0:F2}' -f $totalProbability
$lastYearToSeptemberRevenue = $fiscal2024Revenue + $nineMonths2025Revenue - $nineMonths2024Revenue
'FY21 to FY25 CAGR {0:P1}; FY23 to FY25 CAGR {1:P1}; TTM September YoY {2:P1}' -f (Get-AnnualGrowth $fiscal2021Revenue $fiscal2025Revenue 4), (Get-AnnualGrowth $fiscal2023Revenue $fiscal2025Revenue 2), ($revenueToday / $lastYearToSeptemberRevenue - 1)
'Total retail P0 to P10 CAGR {0:P1}; current MELI total retail / online share {1:P1} / {2:P1}' -f (Get-AnnualGrowth $totalRetailToday $totalRetailP10 10), ($gmvToday / $totalRetailToday), ($gmvToday / $onlineRetailToday)
foreach ($path in $paths) {
    if ($path.Id -eq 'E') { continue }
    [decimal]$revenue5 = $path.Commerce5 + $path.Fintech5
    [decimal]$revenue10 = $path.Commerce10 + $path.Fintech10
    [decimal]$onlineRetail10 = $totalRetailP10 * $path.OnlineShare10
    '{0}: Revenue P5 {1}, P10 {2}; CAGRs P0-5 {3:P1}, P0-10 {4:P1}, P5-10 {5:P1}' -f $path.Id, $revenue5, $revenue10, (Get-AnnualGrowth $revenueToday $revenue5 5), (Get-AnnualGrowth $revenueToday $revenue10 10), (Get-AnnualGrowth $revenue5 $revenue10 5)
    '   Online market P10 {0:F1}; MELI share all retail P10 {1:P1}, online {2:P1}; effective Commerce monetization P5 {3:P1}, P10 {4:P1}' -f $onlineRetail10, ([decimal]$path.GMV10 / $totalRetailP10), ([decimal]$path.GMV10 / $onlineRetail10), ([decimal]$path.Commerce5 / $path.GMV5), ([decimal]$path.Commerce10 / $path.GMV10)
    '   P5 downturn: pre-downturn GMV {0:F1}, stressed GMV {1}; pre-downturn Commerce revenue {2:F1}, stressed Commerce revenue {3}' -f ($path.GMV5 / (1 - $periodFiveRetailDownturn)), $path.GMV5, ($path.Commerce5 / (1 - $periodFiveRetailDownturn)), $path.Commerce5
}
