$ErrorActionPreference = 'Stop'

# MarketScreener MP finances, accessed December 15, 2026, projected annual and quarterly income statements. USDm.
$annual = @{
    2027 = @{ Revenue = [decimal]666.6; Net = [decimal]6.119 }
    2028 = @{ Revenue = [decimal]951.4; Net = [decimal]147.2 }
}
$q4 = @{
    2026 = @{ Revenue = [decimal]120.3; Net = [decimal]-29.71 }
    2027 = @{ Revenue = [decimal]195.7; Net = [decimal]27.08 }
    # No December 2028 quarter is displayed. Use latest disclosed forecast quarter as the stub proxy.
    2028 = @{ Revenue = [decimal]269.3; Net = [decimal]80.72 }
}
$q4Fraction = [decimal]16 / 92
$shares = [decimal]197.545980
$probability = @{ A = [decimal]0.50; B = [decimal]0.15; C = [decimal]0.15; D = [decimal]0.10; E = [decimal]0.05; F = [decimal]0.05 }
$analysis = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')

if ([math]::Abs($q4Fraction * 92 - 16) -gt [decimal]0.000000001) { throw 'Stub check failed' }

$comparison = foreach ($period in 1, 2) {
    $year = 2026 + $period
    $current = $analysis | Where-Object { [int]$_.Period -eq $period }
    $mode = $current | Where-Object { $_.ID -eq 'A' }
    [decimal]$revenues = 0
    [decimal]$profits = 0
    [decimal]$coverage = 0
    foreach ($row in $current) {
        $weight = $probability[$row.ID]
        $coverage += $weight
        $revenues += $weight * [decimal]$row.Revenue
        $profits += $weight * [decimal]$row.NetIncome
    }
    $outsideRevenue = $annual[$year].Revenue + $q4Fraction * ($q4[$year - 1].Revenue - $q4[$year].Revenue)
    $outsideNet = $annual[$year].Net + $q4Fraction * ($q4[$year - 1].Net - $q4[$year].Net)
    [decimal]$caseRevenue = $mode.Revenue
    [decimal]$caseNet = $mode.NetIncome
    $gap = $outsideNet - $caseNet
    $scale = ($outsideRevenue - $caseRevenue) * $caseNet / $caseRevenue
    [pscustomobject]@{
        Period = $period
        Start = 'December 16, ' + ($year - 1)
        End = 'December 15, ' + $year
        ConsensusSales = $outsideRevenue
        ConsensusNI = $outsideNet
        ConsensusEPS = $outsideNet / $shares
        CoveredProbability = $coverage
        PWSalesContribution = $revenues
        PWNIContribution = $profits
        PWEPSContribution = $profits / $shares
        ConditionalSales = $revenues / $coverage
        ConditionalNI = $profits / $coverage
        ConditionalEPS = $profits / $coverage / $shares
        ModeSales = $caseRevenue
        ModeNI = $caseNet
        ModeEPS = $caseNet / $shares
        NIGap = $gap
        Scale = $scale
        BasisAndMargin = $gap - $scale
    }
}
$comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$comparison | Format-List

# Denominator-only diagnostic for Penmark Research, December 5, 2026, Tables 11 and 12.
$penmarkCommonEquity = [decimal]2550.2
$penmarkOwnShares = [decimal]180.42
$penmarkPriceDateWeighted = [decimal]0.70 * [decimal]14.13 + [decimal]0.20 * [decimal]39.14
'Penmark own date-weighted {0:F2}, denominator-only base {1:F2}, denominator-only weighted {2:F2}' -f `
    $penmarkPriceDateWeighted, ($penmarkCommonEquity / $shares), ($penmarkPriceDateWeighted * $penmarkOwnShares / $shares)
