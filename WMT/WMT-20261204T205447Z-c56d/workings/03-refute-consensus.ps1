param([switch]$Save)

# USD billions except dates, weights and per-share amounts.
# MarketScreener WMT Financials, annual and quarterly projected income statements,
# retrieved 2026-12-04. Stock Analysis / S&P and Yahoo Finance corroborate that
# the FY27/FY28 forward sales fields are total revenue.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[decimal]$shares = 7.939469898d
[decimal]$q4Tail = .64d
$annual = @{
    2027 = @{ Revenue = 754.017d; Income = 22.826d }
    2028 = @{ Revenue = 785.474d; Income = 25.416d }
    2029 = @{ Revenue = 822.320d; Income = 28.157d }
}
$q4 = @{
    2027 = @{ Revenue = 200.292d; Income = 6.122d }
    2028 = @{ Revenue = 209.278d; Income = 7.024d }
}
$weights = [ordered]@{ A = .55d; B = .25d; C = .15d; D = .04d }
$periodEnd = @('2027-12-04', '2028-12-04')
# Apply FY28 quarter shares to FY29 annual forecasts where the later quarter is absent.
$q4[2029] = @{
    Revenue = $q4[2028].Revenue * $annual[2029].Revenue / $annual[2028].Revenue
    Income  = $q4[2028].Income * $annual[2029].Income / $annual[2028].Income
}

$schedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-schedules.csv')
[decimal]$goingConcernWeight = 0d
foreach ($weight in $weights.Values) { $goingConcernWeight += $weight }
if ($goingConcernWeight -ne .99d) { throw 'Unexpected going-concern weight.' }
$rows = @()
$gaps = @()

foreach ($period in 1, 2) {
    $fy = 2027 + $period
    [decimal]$outsideRevenue = $annual[$fy].Revenue + $q4Tail * ($q4[$fy - 1].Revenue - $q4[$fy].Revenue)
    [decimal]$outsideIncome = $annual[$fy].Income + $q4Tail * ($q4[$fy - 1].Income - $q4[$fy].Income)
    $mode = $schedules | Where-Object { [int]$_.P -eq $period -and $_.ID -eq 'A' }
    [decimal]$modeRevenue = $mode.Revenue
    [decimal]$modeIncome = $mode.NetIncome
    [decimal]$weightedRevenue = 0d
    [decimal]$weightedIncome = 0d
    foreach ($row in ($schedules | Where-Object { [int]$_.P -eq $period })) {
        $weightedRevenue += [decimal]$row.Revenue * $weights[$row.ID]
        $weightedIncome += [decimal]$row.NetIncome * $weights[$row.ID]
    }
    $weightedRevenue /= $goingConcernWeight
    $weightedIncome /= $goingConcernWeight

    foreach ($series in @(
        @{ Label = 'Consensus rebased'; Revenue = $outsideRevenue; Income = $outsideIncome }
        @{ Label = 'Model probability weighted if going concern'; Revenue = $weightedRevenue; Income = $weightedIncome }
        @{ Label = 'Most likely model A'; Revenue = $modeRevenue; Income = $modeIncome }
    )) {
        $rows += [pscustomobject]@{
            Period = $periodEnd[$period - 1]
            Series = $series.Label
            Revenue = $series.Revenue
            NetIncome = $series.Income
            EPS = $series.Income / $shares
        }
    }

    [decimal]$gap = $outsideIncome - $modeIncome
    [decimal]$scale = ($outsideRevenue - $modeRevenue) * $modeIncome / $modeRevenue
    $gaps += [pscustomobject]@{
        Period = $periodEnd[$period - 1]
        Gap = $gap
        Basis = 'Not computable'
        Scale = $scale
        Margin = 'Not computable separately'
        BasisPlusMargin = $gap - $scale
    }
}
if ($Save) {
    $rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
}
$q4[2029] | Format-List
$rows | Format-Table -AutoSize
$gaps | Format-List
