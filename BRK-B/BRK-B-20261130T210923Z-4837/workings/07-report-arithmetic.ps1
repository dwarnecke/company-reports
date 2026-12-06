$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions from the recorded company financials and continuity forecast.
[decimal]$trailingNormalizedIncome = 47.234
[decimal]$trailingDepreciation = 14.242
[decimal]$trailingCapex = 22.339
[decimal]$trailingWorkingCapital = 4.078
[decimal]$septemberShareholderEquity = 761.368
[decimal]$continuityLongRunGrowth = 0.0275
[decimal]$fiscalRevenue = 371444
# FY 2025 sales, FY 2024 sales, FY 2025 operating income, USD millions.
$segments = [ordered]@{
    'GEICO' = @(44481,42252,6824)
    'BH Primary' = @(18713,18733,785)
    'Berkshire Reinsurance' = @(25708,27272,1851)
    'Insurance investment income' = @(15310,16812,15261)
    'BNSF' = @(23533,23572,8273)
    'Berkshire Hathaway Energy' = @(26297,26348,4984)
    'Manufacturing' = @(78487,77231,13782)
    'Service and retailing' = @(42647,39874,4152)
    'McLane' = @(50998,51907,708)
    'Pilot' = @(42198,46891,417)
    'Corporate and eliminations' = @(3072,541,1003)
}
[decimal]$knownFactor = 1
foreach ($period in 1..2) { $knownFactor *= 1+[decimal]0.10 }
if ([decimal]121/$knownFactor -ne [decimal]100) { throw 'Known decimal discount check failed.' }
Write-Output 'Known decimal check passed.'

$cashProxy = $trailingNormalizedIncome+$trailingDepreciation-$trailingCapex-$trailingWorkingCapital
$marketRate = $cashProxy/$septemberShareholderEquity+$continuityLongRunGrowth
$roundedMarketRate = [decimal]::Round($marketRate*200,0,[MidpointRounding]::AwayFromZero)/200
Write-Output ('Market rate {0:P1}; unrounded proxy {1:P8}; trailing cash yield on book {2:P8}.' -f
    $roundedMarketRate,$marketRate,($cashProxy/$septemberShareholderEquity))

$review = Get-Content -Encoding UTF8 -Raw (Join-Path (Split-Path $PSScriptRoot) '06-review.md')
$block = [regex]::Match($review,'(?ms)^\x60{3}json\s*(\[.*?\])\s*\x60{3}')
if (-not $block.Success) { throw 'Missing final outcome array.' }
$outcomes = ConvertFrom-Json $block.Groups[1].Value
[decimal]$fairValue = 0
[decimal]$probability = 0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $fairValue += [decimal]$outcome.probability*[decimal]$outcome.fair_value
}
if ($probability -ne 1 -or $outcomes.Count -ne 9) { throw 'Outcome array invalid.' }
Write-Output ('Reviewed weighted fair value {0:F6}; report rounds to {0:F0}.' -f $fairValue)

[decimal]$totalRevenue = 0
[decimal]$totalEBIT = 0
foreach ($segment in $segments.Keys) {
    $sales,$prior,$ebit = $segments[$segment]
    $totalRevenue += $sales
    $totalEBIT += $ebit
    Write-Output ('{0}: share {1:P1}; growth {2:P1}; operating income USD bn {3:F2}; margin {4:P1}.' -f
        $segment,([decimal]$sales/$fiscalRevenue),([decimal]$sales/$prior-1),([decimal]$ebit/1000),([decimal]$ebit/$sales))
}
if ($totalRevenue -ne $fiscalRevenue -or $totalEBIT -ne 58040) { throw 'FY 2025 segment totals do not reconcile.' }
