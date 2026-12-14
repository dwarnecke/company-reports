Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions unless specified. Period 5 and 10 revenues and platform balances are judgments.
$ttmRevenue = [decimal]5.082
$fy23Revenue = [decimal]1.865
$fy21Revenue = [decimal]1.815
$fy25Revenue = [decimal]4.473
$fy22Revenue = [decimal]1.358
$currentPlatformAssets = [decimal]362.9
$fedHouseholdAssets = [decimal]70879.473
$currentOptionsMillions = [decimal]271.2
$occNovemberOptionsMillions = [decimal]1563.016284
$occYtdDailyOptionsMillions = [decimal]71.521303
$optionsTradingDays = [decimal]252
$assumedOptionsGrowth = [decimal]0.045
$assumedHouseholdAssetGrowth = [decimal]0.05
$broadIndustryQuarterlyRevenue = [decimal[]](113.078, 117.574, 122.109, 124.287)
$assumedIndustryRevenueGrowth = [decimal]0.05
$currentBasicShares = [decimal]900.491277
$illustrativeDilutiveAwards = [decimal]13
$subsequentBuybackCash = [decimal]100
$subsequentBuybackAverage = [decimal]79
$comparables = [ordered]@{
    'Census securities brokerage annual 2000-02' = [decimal[]](144.631, 107.199)
    'Census securities brokerage annual 2007-08' = [decimal[]](155.797, 68.220)
    'Census securities brokerage annual 2014-17' = [decimal[]](131.303, 126.532)
    'Census securities brokerage annual 2021-22' = [decimal[]](159.185, 158.454)
    'Census broad brokerage quarterly 1Q22-2Q22' = [decimal[]](84.290, 79.266)
    'HOOD corporate 2021-22' = [decimal[]](1.815, 1.358)
    'HOOD crypto 2021 to 2022' = [decimal[]](0.420, 0.202)
    'Coinbase volume 2021-23' = [decimal[]](1671, 468)
}
$outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Probability = [decimal]0.40; P5Revenue = [decimal]11; P10Revenue = [decimal]19; P10Assets = [decimal]1600; P10OptionsBillions = [decimal]5.2 }
    [pscustomobject]@{ ID = 'O2'; Probability = [decimal]0.20; P5Revenue = [decimal]8; P10Revenue = [decimal]11.5; P10Assets = [decimal]750; P10OptionsBillions = [decimal]3.4 }
    [pscustomobject]@{ ID = 'O3'; Probability = [decimal]0.20; P5Revenue = [decimal]9; P10Revenue = [decimal]15; P10Assets = [decimal]1450; P10OptionsBillions = [decimal]5.0 }
    [pscustomobject]@{ ID = 'O4'; Probability = [decimal]0.14; P5Revenue = [decimal]6.5; P10Revenue = [decimal]8.5; P10Assets = [decimal]600; P10OptionsBillions = [decimal]2.9 }
    [pscustomobject]@{ ID = 'O5'; Probability = [decimal]0.05; P5Revenue = [decimal]6.0; P10Revenue = [decimal]8.0; P10Assets = [decimal]740; P10OptionsBillions = [decimal]2.8 }
    [pscustomobject]@{ ID = 'O6'; Probability = [decimal]0.01; P5Revenue = $null; P10Revenue = $null; P10Assets = $null; P10OptionsBillions = $null }
)

function Get-CompoundFactor([decimal]$growth, [int]$periods) {
    [decimal]$factor = 1
    for ($period = 0; $period -lt $periods; $period++) { $factor *= 1 + $growth }
    return $factor
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$periods) {
    [decimal]$lo = -1
    [decimal]$hi = [decimal]($end / $start) + 1
    [decimal]$target = $end / $start
    for ($iteration = 0; $iteration -lt 70; $iteration++) {
        [decimal]$candidate = ($lo + $hi) / 2
        if ((Get-CompoundFactor $candidate $periods) -lt $target) {
            $lo = $candidate
        } else {
            $hi = $candidate
        }
    }
    return ($lo + $hi) / 2
}

if ((Get-CompoundFactor ([decimal]0.10) 2) -ne ([decimal]1.21)) { throw 'Compound factor known calculation failed' }
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne ([decimal]0.10)) { throw 'Annual growth known calculation failed' }
[decimal]$probability = 0
foreach ($outcome in $outcomes) { $probability += $outcome.Probability }
if ($probability -ne 1) { throw 'Outcome probabilities must sum to one' }

[decimal]$currentOptionsBillions = $occYtdDailyOptionsMillions * $optionsTradingDays / 1000
[decimal]$futureOptionsBillions = $currentOptionsBillions * (Get-CompoundFactor $assumedOptionsGrowth 10)
[decimal]$futureHouseholdAssets = $fedHouseholdAssets * (Get-CompoundFactor $assumedHouseholdAssetGrowth 10)
[decimal]$currentIndustryRevenue = 0
foreach ($quarter in $broadIndustryQuarterlyRevenue) { $currentIndustryRevenue += $quarter }
[decimal]$futureIndustryRevenue = $currentIndustryRevenue * (Get-CompoundFactor $assumedIndustryRevenueGrowth 10)

[pscustomobject]@{
    'Probability total' = $probability
    'HOOD FY23-FY25 CAGR %' = 100 * (Get-AnnualGrowth $fy23Revenue $fy25Revenue 2)
    'HOOD FY21-FY25 CAGR %' = 100 * (Get-AnnualGrowth $fy21Revenue $fy25Revenue 4)
    'HOOD FY22-FY25 CAGR %' = 100 * (Get-AnnualGrowth $fy22Revenue $fy25Revenue 3)
    'OCC annualized options, bn' = $currentOptionsBillions
    'P10 OCC annual options, bn' = $futureOptionsBillions
    'HOOD November options volume ratio %' = 100 * $currentOptionsMillions / $occNovemberOptionsMillions
    'Current platform assets / Fed household asset balances %' = 100 * $currentPlatformAssets / $fedHouseholdAssets
    'P10 Fed household asset proxy, USD bn' = $futureHouseholdAssets
    'TTM Census industry revenue, USD bn' = $currentIndustryRevenue
    'P10 Census industry illustration, USD bn' = $futureIndustryRevenue
    'Approximate diluted shares, millions' = $currentBasicShares + $illustrativeDilutiveAwards - $subsequentBuybackCash / $subsequentBuybackAverage
} | Format-List

$results = foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5Revenue) { continue }
    [pscustomobject]@{
        ID = $outcome.ID
        P5 = $outcome.P5Revenue
        P10 = $outcome.P10Revenue
        'CAGR 0-5 %' = [decimal]::Round(100 * (Get-AnnualGrowth $ttmRevenue $outcome.P5Revenue 5), 1)
        'CAGR 0-10 %' = [decimal]::Round(100 * (Get-AnnualGrowth $ttmRevenue $outcome.P10Revenue 10), 1)
        'CAGR 5-10 %' = [decimal]::Round(100 * (Get-AnnualGrowth $outcome.P5Revenue $outcome.P10Revenue 5), 1)
        'P10 assets ratio %' = [decimal]::Round(100 * $outcome.P10Assets / $futureHouseholdAssets, 2)
        'P10 options proxy %' = [decimal]::Round(100 * $outcome.P10OptionsBillions / $futureOptionsBillions, 1)
    }
}
$results | Format-Table -AutoSize
$comparables.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{ Series = $_.Key; 'Peak to trough %' = [decimal]::Round(100 * ($_.Value[1] / $_.Value[0] - 1), 2) }
} | Format-Table -AutoSize
