$ErrorActionPreference = 'Stop'

# USD billions and billion hectares, except dollars per program hectare.
# Nov. 12 pro forma schedules: FY25 + 9M26 - 9M25.
$fy25ProForma = [decimal]7.592
$nineMonths26 = [decimal]5.357
$nineMonths25 = [decimal]5.419
$seedBaseline = [decimal]9.898
$period10Land = [decimal]1.65
$cropCycleTroughFactor = [decimal]0.87  # Versus the last pre-downturn peak.
$cropPeriod5Factor = [decimal]0.96      # Residual versus the no-downturn path.
$seedPeriod5Factor = [decimal]0.98
$period10Factor = [decimal]1.00
$seedPrice = [decimal]100
$onCropMix = [decimal]0.90
$cases = @(
    [pscustomobject]@{ Id = 'A'; P = [decimal]0.45; FirstRate = [decimal]0.038; SecondRate = [decimal]0.030; CropPrice = [decimal]60; Seed = $false }
    [pscustomobject]@{ Id = 'B'; P = [decimal]0.20; FirstRate = [decimal]0.059; SecondRate = [decimal]0.060; CropPrice = [decimal]70; Seed = $false }
    [pscustomobject]@{ Id = 'C'; P = [decimal]0.15; FirstRate = [decimal]-0.005; SecondRate = [decimal]0.005; CropPrice = [decimal]55; Seed = $false }
    [pscustomobject]@{ Id = 'D'; P = [decimal]0.10; FirstRate = [decimal]0.028; SecondRate = [decimal]0.026; CropPrice = [decimal]60; Seed = $false }
    [pscustomobject]@{ Id = 'E'; P = [decimal]0.04; FirstRate = [decimal]0.038; SecondRate = [decimal]0.030; CropPrice = [decimal]60; Seed = $true }
    [pscustomobject]@{ Id = 'F'; P = [decimal]0.01; FirstRate = [decimal]0; SecondRate = [decimal]0; CropPrice = [decimal]0; Seed = $false }
    [pscustomobject]@{ Id = 'G'; P = [decimal]0.05; FirstRate = [decimal]0.020; SecondRate = [decimal]0.034; CropPrice = [decimal]60; Seed = $false }
)
$seedFirstRate = [decimal]0.037
$seedSecondRate = [decimal]0.035

function Get-CompoundedAmount([decimal]$Value, [decimal]$Rate, [int]$Years) {
    $factor = [decimal]1 + $Rate
    for ($year = 0; $year -lt $Years; $year++) {
        $Value *= $factor
    }
    return $Value
}

if ((Get-CompoundedAmount 100 0.10 2) -ne [decimal]121) { throw 'Compounding test failed' }

$baseCrop = $fy25ProForma + $nineMonths26 - $nineMonths25
$probability = [decimal]0
"Pro forma trailing crop sales: $baseCrop"
'| ID | Probability | P3 crop trough | P5 crop | P5 seed | P5 total | P10 crop | P10 seed | P10 total | P10 crop hectares m | Crop share | P10 seed hectares m | Seed share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($case in $cases) {
    $probability += $case.P
    if ($case.Id -eq 'F') {
        "| F | $($case.P) | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a |"
        continue
    }

    $prePeak = Get-CompoundedAmount $baseCrop $case.FirstRate 2
    $crop5Trend = Get-CompoundedAmount $baseCrop $case.FirstRate 5
    $crop10 = (Get-CompoundedAmount $crop5Trend $case.SecondRate 5) * $period10Factor
    $crop5 = $crop5Trend * $cropPeriod5Factor
    $crop3 = $prePeak * $cropCycleTroughFactor
    $cropHectares = ($crop10 * $onCropMix) / $case.CropPrice
    $seed5 = [decimal]0
    $seed10 = [decimal]0
    if ($case.Seed) {
        $seed5Trend = Get-CompoundedAmount $seedBaseline $seedFirstRate 5
        $seed5 = $seed5Trend * $seedPeriod5Factor
        $seed10 = Get-CompoundedAmount $seed5Trend $seedSecondRate 5
    }
    $seedHectares = $seed10 / $seedPrice
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N0} | {10:P1} | {11:N0} | {12:P1} |' -f $case.Id, $case.P, $crop3, $crop5, $seed5, ($crop5 + $seed5), $crop10, $seed10, ($crop10 + $seed10), ($cropHectares * 1000), ($cropHectares / $period10Land), ($seedHectares * 1000), ($seedHectares / $period10Land)
}

if ($probability -ne [decimal]1) { throw "Probabilities sum to $probability" }
"Probability sum: $probability"
