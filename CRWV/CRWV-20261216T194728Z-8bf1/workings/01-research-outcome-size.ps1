$ErrorActionPreference = 'Stop'

# USD billions. The historical revenue anchor is 5.131 + 8.314 - 3.559.
# Outcome sizes and market proxies are research judgments, before any valuation.
$valuationDate = [datetime]'2026-12-16'
$trailingRevenue = [decimal]9.886
$thirdQuarter2026Market = [decimal]167.7
$aiShareOfThirdQuarterMarket = [decimal]1 / 3
$estimatedStandaloneOwnedComputeAndScopeAdjustment = [decimal]50
$currentMarketUnrounded = $thirdQuarter2026Market * $aiShareOfThirdQuarterMarket * 4 + $estimatedStandaloneOwnedComputeAndScopeAdjustment
$currentMarket = [decimal]::Round($currentMarketUnrounded / 10) * 10
$managementFY2026RevenueMidpoint = ([decimal]13.0 + [decimal]13.3) / 2
$cases = @(
    @{ Id = 'A'; Probability = [decimal]0.35; Year5 = [decimal]60; Year10 = [decimal]95; Market10 = [decimal]700 }
    @{ Id = 'B'; Probability = [decimal]0.20; Year5 = [decimal]90; Year10 = [decimal]160; Market10 = [decimal]700 }
    @{ Id = 'C'; Probability = [decimal]0.20; Year5 = [decimal]37; Year10 = [decimal]44; Market10 = [decimal]700 }
    @{ Id = 'D'; Probability = [decimal]0.05; Year5 = [decimal]28; Year10 = [decimal]32; Market10 = [decimal]400 }
    @{ Id = 'E'; Probability = [decimal]0.15 }
    @{ Id = 'F'; Probability = [decimal]0.05; Year5 = [decimal]43; Year10 = [decimal]57; Market10 = [decimal]700 }
)

function Get-CompoundGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $lower = [decimal]0
    $target = $End / $Start
    $upper = [decimal]2
    if ($target -gt 2) { $upper = $target }
    for ($iteration = 0; $iteration -lt 64; $iteration++) {
        $factor = ($lower + $upper) / 2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) {
            $compounded *= $factor
        }
        if ($compounded -lt $target) {
            $lower = $factor
        } else {
            $upper = $factor
        }
    }
    return (($lower + $upper) / 2 - 1)
}

if ([decimal]::Round((Get-CompoundGrowth 100 121 2), 8) -ne [decimal]0.10) {
    throw 'Compound growth calculation check failed.'
}

$probabilitySum = [decimal]0
foreach ($case in $cases) { $probabilitySum += $case.Probability }
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to one.' }

"Period ends: {0:yyyy-MM-dd}, {1:yyyy-MM-dd}" -f $valuationDate.AddYears(5), $valuationDate.AddYears(10)
"Current market proxy: {0:F1} USD billion. Current equivalent share: {1:P2}." -f $currentMarket, ($trailingRevenue / $currentMarket)
"Probability sum: {0:F2}" -f $probabilitySum
foreach ($case in $cases) {
    if ($null -eq $case.Year5) { continue }
    [pscustomobject]@{
        ID = $case.Id
        Probability = $case.Probability
        P5 = $case.Year5
        P10 = $case.Year10
        CAGR_To_P5 = '{0:P1}' -f (Get-CompoundGrowth $trailingRevenue $case.Year5 5)
        CAGR_To_P10 = '{0:P1}' -f (Get-CompoundGrowth $trailingRevenue $case.Year10 10)
        CAGR_Guide_To_P5 = '{0:P1}' -f (Get-CompoundGrowth $managementFY2026RevenueMidpoint $case.Year5 5)
        CAGR_Guide_To_P10 = '{0:P1}' -f (Get-CompoundGrowth $managementFY2026RevenueMidpoint $case.Year10 10)
        CAGR_P5_To_P10 = '{0:P1}' -f (Get-CompoundGrowth $case.Year5 $case.Year10 5)
        P10_Market = $case.Market10
        P10_Share = '{0:P2}' -f ($case.Year10 / $case.Market10)
        Market_CAGR = '{0:P1}' -f (Get-CompoundGrowth $currentMarket $case.Market10 10)
    }
}
