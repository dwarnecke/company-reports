# Monetary inputs in USD billions. Financials are filed FY and derived September TTM.
$fy2022Revenue = 0.767084
$fy2023Revenue = 0.928725
$fy2025Revenue = 1.081392
$precedingTtmRevenue = 1.042352 + 0.811003 - 0.786551
$ttmRevenue = 1.156585
$fy2023Cloud = 0.254612
$fy2025Cloud = 0.408138
$ttmCloud = 0.486841

# STIQ 2025 WMS all-in services/software market carried to 2026 as a rough judgment.
# Meticulous Research TMS estimate and IHL 2026 worldwide OMS software estimate.
$warehouse = 12.0
$transport = 8.1
$orderManagement = 2.8212
$otherFunctionsAndServices = 1.6
$internalAndManualSubstitutes = 1.5
$overlapAndNonAddressable = 3.0
$marketGrowth = 0.07

# Middle-case anchors, plus evidence-informed probability judgments.
$outcomes = @(
    @{ Id = 'A'; Probability = 0.50; Year5 = 1.90; Year10 = 2.85; Basis = 'Renewals and legacy migration, steady new wins, moderate suite attachment.' },
    @{ Id = 'B'; Probability = 0.25; Year5 = 2.35; Year10 = 4.00; Basis = 'Repeatable cross-vendor suite replacements plus profitable new midmarket volume.' },
    @{ Id = 'C'; Probability = 0.15; Year5 = 1.35; Year10 = 1.65; Basis = 'Lower share of renewals and new awards, modest price realization and a retained complex-site niche.' },
    @{ Id = 'D'; Probability = 0.05; Year5 = 1.45; Year10 = 2.35; Basis = 'Bookings and renewals weaken after a severe outage, then recover from a smaller base.' },
    @{ Id = 'E'; Probability = 0.04; Year5 = 1.90; Year10 = 2.85; Basis = 'The securities case changes the cash claim on equity. Core operating anchors are those of A.' },
    @{ Id = 'F'; Probability = 0.01; Year5 = $null; Year10 = $null; Basis = 'Determine equity recovery from a sale or wind-down.' }
)

$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'
function Get-Cagr($start, $end, $years) {
    [math]::Pow($end/$start, 1.0/$years) - 1
}

$marketToday = $warehouse + $transport + $orderManagement + $otherFunctionsAndServices + $internalAndManualSubstitutes - $overlapAndNonAddressable
$market10 = $marketToday * [math]::Pow(1 + $marketGrowth,10)
$probabilitySum = [math]::Round(($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum, 9)
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to 1.' }

$rows = @(
    '| ID | Period-5 revenue | Period-10 revenue | Main market today / period 10 | Manhattan share today / period 10 | Bases and annual growth, years 0–5 / 5–10 |'
    '|---|---:|---:|---|---|---|'
    foreach ($outcome in $outcomes) {
        $market = '${0:N1}bn / ${1:N1}bn' -f $marketToday, $market10
        $currentShare = '{0:P1}' -f ($ttmRevenue/$marketToday)
        if ($null -eq $outcome.Year5) {
            '| {0} | — | — | {1} | {2} / no standalone share after exit | {3} |' -f $outcome.Id,$market,$currentShare,$outcome.Basis
            continue
        }
        $futureShare = '{0:P1}' -f ($outcome.Year10/$market10)
        '| {0} | ${1:N2}bn | ${2:N2}bn | {3} | {4} / {5} | {6} **{7:P1} / {8:P1}.** |' -f $outcome.Id,$outcome.Year5,$outcome.Year10,$market,$currentShare,$futureShare,$outcome.Basis,(Get-Cagr $ttmRevenue $outcome.Year5 5),(Get-Cagr $outcome.Year5 $outcome.Year10 5)
    }
)
$rows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8
$rows
$metrics = @(
    'Probability sum: {0:N2}' -f $probabilitySum
    'FY22–25 total revenue CAGR: {0:P1}. FY23–25 total revenue CAGR: {1:P1}.' -f (Get-Cagr $fy2022Revenue $fy2025Revenue 3),(Get-Cagr $fy2023Revenue $fy2025Revenue 2)
    'FY23–25 cloud CAGR: {0:P1}. TTM cloud mix: {1:P1}.' -f (Get-Cagr $fy2023Cloud $fy2025Cloud 2),($ttmCloud/$ttmRevenue)
    'Previous TTM revenue: ${0:N3}bn. Current TTM YoY growth: {1:P1}.' -f $precedingTtmRevenue,($ttmRevenue/$precedingTtmRevenue-1)
)
$metrics | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size-metrics.txt') -Encoding UTF8
$metrics

