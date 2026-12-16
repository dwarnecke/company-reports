param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
$baseRevenue = 1116.6d
$historical = @{ Revenue2020 = 94.4d; Revenue2023 = 429.8d; Revenue2025 = 737.9d; Gwp2023 = 738.4d; Gwp2025 = 1171.3d; Gwp9M26 = 1174.6d; Gwp9M25 = 872.0d; IFP2023 = 747.0d; IFP2025 = 1236.5d }
$productIFP = @(265d, 573d, 603d)
$customerPremium = @(2081d, 236d, 854d)
$market2025 = @(371.041999429d, 188.687107945d, 5.7d)
$market2026 = @(370d, 199d, 6.8d)
$marketVolume2026 = @(242d, 108d, 7.6d)
$market2036 = @(497d, 295d, 17.6d)
$marketVolume2036 = @(255d, 120d, 14d)
$outcomes = @(
    @{ Id = 'A'; P = 0.50d; Rev5 = 3000d; Rev10 = 6000d; Premium10 = @(2600d,1900d,1700d); Other = 500d; UnitPremium10 = @(2900d,480d,1200d); Ratio = 0.90d }
    @{ Id = 'B'; P = 0.20d; Rev5 = 4400d; Rev10 = 12000d; Premium10 = @(8300d,2750d,1750d); Other = 550d; UnitPremium10 = @(2800d,600d,1200d); Ratio = 0.90d }
    @{ Id = 'C'; P = 0.20d; Rev5 = 1750d; Rev10 = 3100d; Premium10 = @(900d,550d,1700d); Other = 500d; UnitPremium10 = @(2900d,290d,1200d); Ratio = 0.85d }
    @{ Id = 'D'; P = 0.05d }
    @{ Id = 'E'; P = 0.05d; Rev5 = 2500d; Rev10 = 4200d; Premium10 = @(450d,1650d,2150d); Other = 450d; UnitPremium10 = @(1800d,470d,1200d); Ratio = 0.89d; AutoMarket = 310d; AutoVolume = 185d }
)

function Get-Factor([decimal]$Rate, [int]$Years) {
    $factor = 1d
    for ($year = 0; $year -lt $Years; $year++) { $factor *= 1d + $Rate }
    $factor
}

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Years) {
    $low = -0.95d
    $high = 5d
    for ($iteration = 0; $iteration -lt 55; $iteration++) {
        $mid = ($low + $high) / 2d
        if ($Start * (Get-Factor $mid $Years) -lt $End) { $low = $mid }
        else { $high = $mid }
    }
    ($low + $high) / 2d
}

function Format-Number([decimal]$Value, [string]$Pattern) {
    $Value.ToString($Pattern, [cultureinfo]::InvariantCulture)
}

if ((Get-Factor 0.1d 2) -ne 1.21d -or [decimal]::Round((Get-Cagr 100d 121d 2), 6) -ne 0.1d) { throw 'Decimal check failed' }

$totalProbability = 0d
foreach ($outcome in $outcomes) { $totalProbability += $outcome.P }
if ($totalProbability -ne 1d) { throw 'Probabilities must total one' }

$todayDollar = @()
$todayUnit = @()
for ($line = 0; $line -lt 3; $line++) {
    $todayDollar += Format-Number ($productIFP[$line] / 1000d / $market2026[$line]) '0.00%'
    $todayUnit += Format-Number ($productIFP[$line] / $customerPremium[$line] / $marketVolume2026[$line]) '0.00%'
}

$table = @(
    '| ID | P5 revenue ($bn) | P10 revenue ($bn) | P10 premium market auto / property / pet ($bn) | P10 market units auto / property / pet (m) | P10 premium shares | P10 unit shares | P10 US product gross premium inputs ($m) | Revenue CAGR 0-5 / 5-10 / 0-10 |'
    '|---|---:|---:|---|---|---|---|---|---|'
    foreach ($outcome in $outcomes) {
        if (!$outcome.ContainsKey('Rev5')) { continue }
        $market = $market2036.Clone()
        $volume = $marketVolume2036.Clone()
        if ($outcome.ContainsKey('AutoMarket')) {
            $market[0] = $outcome.AutoMarket
            $volume[0] = $outcome.AutoVolume
        }
        $dollar = @()
        $unit = @()
        $gross = $outcome.Other
        for ($line = 0; $line -lt 3; $line++) {
            $gross += $outcome.Premium10[$line]
            $dollar += Format-Number ($outcome.Premium10[$line] / 1000d / $market[$line]) '0.00%'
            $unit += Format-Number ($outcome.Premium10[$line] / $outcome.UnitPremium10[$line] / $volume[$line]) '0.00%'
        }
        $bridgeGap = $gross * $outcome.Ratio - $outcome.Rev10
        if ($bridgeGap -gt 50d -or $bridgeGap -lt -50d) { throw "Revenue bridge does not match size for $($outcome.Id)" }
        $growth = @(
            (Get-Cagr $baseRevenue $outcome.Rev5 5)
            (Get-Cagr $outcome.Rev5 $outcome.Rev10 5)
            (Get-Cagr $baseRevenue $outcome.Rev10 10)
        ) | ForEach-Object { Format-Number $_ '0.0%' }
        '| ' + (@($outcome.Id, ($outcome.Rev5 / 1000d), ($outcome.Rev10 / 1000d), ($market -join ' / '), ($volume -join ' / '), ($dollar -join ' / '), ($unit -join ' / '), ($outcome.Premium10 -join ' / '), ($growth -join ' / ')) -join ' | ') + ' |'
    }
)
if ($WriteTable) { $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8 }
$table
'Current premium shares: ' + ($todayDollar -join ' / ')
'Current unit shares: ' + ($todayUnit -join ' / ')
'2025 observed market total ($bn): ' + ($market2025[0] + $market2025[1] + $market2025[2])
'Revenue CAGR 2020-25: ' + (Format-Number (Get-Cagr $historical.Revenue2020 $historical.Revenue2025 5) '0.0%')
'Revenue CAGR 2023-25: ' + (Format-Number (Get-Cagr $historical.Revenue2023 $historical.Revenue2025 2) '0.0%')
'GWP CAGR 2023-25: ' + (Format-Number (Get-Cagr $historical.Gwp2023 $historical.Gwp2025 2) '0.0%')
'TTM GWP ($m): ' + ($historical.Gwp2025 + $historical.Gwp9M26 - $historical.Gwp9M25)
'IFP CAGR 2023-25: ' + (Format-Number (Get-Cagr $historical.IFP2023 $historical.IFP2025 2) '0.0%')
'Probability total: ' + $totalProbability
'B auto premium multiple and ten-year growth: ' + ($outcomes[1].Premium10[0] / $productIFP[0]).ToString('0.0') + 'x, ' + (Format-Number (Get-Cagr $productIFP[0] $outcomes[1].Premium10[0] 10) '0.0%')
