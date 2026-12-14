$ErrorActionPreference = 'Stop'

# Rounded consensus fiscal totals from S&P Global via Simply Wall St, as of December 10, 2026.
$annualConsensus = [ordered]@{
    '2027' = @{ Revenue=8.5d; Income=1.5d; Days=364; OpeningElapsed=41; ClosingElapsed=42 }
    '2028' = @{ Revenue=11.0d; Income=2.3d; Days=364; OpeningElapsed=42; ClosingElapsed=44 }
    '2029' = @{ Revenue=13.2d; Income=3.0d; Days=371 }
}
$dilutedSharesMillion = 145.077120d
$report = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.json') | ConvertFrom-Json
$reportedWeightedValue = 231.18d
$roundedTotal = 0d
foreach ($outcome in $report) { $roundedTotal += [decimal]$outcome.Probability * [decimal]$outcome.FairValue }
if ([math]::Round($roundedTotal,2) -ne $reportedWeightedValue) { throw 'Weighted value differs from the printed outcome table' }

foreach ($period in 1..2) {
    $year = 2026 + $period
    $current = $annualConsensus[[string]$year]
    $next = $annualConsensus[[string]($year + 1)]
    $currentFraction = [decimal]($current.Days - $current.OpeningElapsed) / $current.Days
    $nextFraction = [decimal]$current.ClosingElapsed / $next.Days
    $streetRevenue = $currentFraction * $current.Revenue + $nextFraction * $next.Revenue
    $streetIncome = $currentFraction * $current.Income + $nextFraction * $next.Income
    $mainCase = $report[0].Final.Rows[$period - 1]
    [decimal]$weightedRevenue = 0
    [decimal]$weightedIncome = 0
    foreach ($outcome in $report) {
        # The G waterfall contains no operating forecast. Use zero for its contribution to these diagnostics.
        if ($null -eq $outcome.Final.Rows) { continue }
        $row = $outcome.Final.Rows[$period - 1]
        $weightedRevenue += [decimal]$outcome.Probability * [decimal]$row.Revenue
        $weightedIncome += [decimal]$outcome.Probability * [decimal]$row.Income
    }
    $gap = $streetIncome - [decimal]$mainCase.Income
    $scale = ($streetRevenue - [decimal]$mainCase.Revenue) * ([decimal]$mainCase.Income / [decimal]$mainCase.Revenue)
    [pscustomobject][ordered]@{
        Period=$period; RevenueConsensus=$streetRevenue; IncomeConsensus=$streetIncome; EPSConsensus=1000d*$streetIncome/$dilutedSharesMillion;
        RevenueWeighted=$weightedRevenue; IncomeWeighted=$weightedIncome; EPSWeighted=1000d*$weightedIncome/$dilutedSharesMillion;
        RevenueA=$mainCase.Revenue; IncomeA=$mainCase.Income; EPSA=1000d*[decimal]$mainCase.Income/$dilutedSharesMillion;
        Gap=$gap; Scale=$scale; BasisAndMarginCombined=$gap-$scale
    } | Format-List
}
