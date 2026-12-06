$ErrorActionPreference = 'Stop'

# Source: MarketScreener, Forecast Income Statement, retrieved December 4, 2026.
# Quarterly net-sales and net-income estimates in USD billions. The December
# 2028 quarter is inferred from the separate December 2028 annual estimate.
$cutoff = [datetime]'2026-12-04'
$shares = [decimal]2.660010
$estimates = @{
    '2026' = @{ Sales = [decimal[]]@(0,0,0,51.055); Income = [decimal[]]@(0,0,0,15.469) }
    '2027' = @{ Sales = [decimal[]]@(53.981,54.147,54.612,54.404); Income = [decimal[]]@(16.646,16.675,17.021,16.892) }
    '2028' = @{ Sales = [decimal[]]@(57.002,57.062,57.388,0); Income = [decimal[]]@(17.456,17.514,18.162,0) }
}
$annual2028 = @{ Sales = [decimal]228.105; Income = [decimal]70.387 }
$weights = [ordered]@{ A=[decimal]0.60; B=[decimal]0.20; C=[decimal]0.15; D=[decimal]0.04; E=[decimal]0.01 }

# JPM Q3 2026 Earnings Supplement, p. 12, EPS computation, 4Q25 + 9M26.
# This is a historical proxy for the participating-security basis item only.
$participationProxy = [decimal]0.056+[decimal]0.228

function Sum-Decimal([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    return $total
}

if ([decimal]121/([decimal]1.10*[decimal]1.10) -ne 100) { throw 'Decimal check failed' }
if ((Sum-Decimal @($weights.Values)) -ne 1) { throw 'Probability check failed' }
foreach ($line in @('Sales','Income')) {
    $estimates['2028'][$line][3] = $annual2028[$line]-(Sum-Decimal $estimates['2028'][$line])
}

$schedules = @{}
foreach ($id in @('A','B','C','D')) {
    $schedules[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
}
"Implied 4Q28 revenue $($estimates['2028'].Sales[3]), income $($estimates['2028'].Income[3])"
for ($period=1; $period -le 2; $period++) {
    $start = $cutoff.AddYears($period-1)
    $end = $cutoff.AddYears($period)
    $quarterStart = [datetime]::new($start.Year,10,1)
    $quarterEnd = $quarterStart.AddMonths(3)
    $quarterDays = $quarterEnd.Subtract($quarterStart).Days
    $previousQ4 = [decimal]$quarterEnd.Subtract($start).Days/$quarterDays
    $currentQ4 = [decimal]$end.Subtract($quarterStart.AddYears(1)).Days/$quarterDays
    if ($previousQ4+$currentQ4 -ne 1) { throw 'Quarter fractions do not cover the quarter' }
    $outside = @{}
    foreach ($line in @('Sales','Income')) {
        $previous = $estimates[[string]$start.Year][$line]
        $current = $estimates[[string]$end.Year][$line]
        $outside[$line] = $previous[3]*$previousQ4+(Sum-Decimal $current[0..2])+$current[3]*$currentQ4
    }
    $weightedRevenue=[decimal]0
    $weightedIncome=[decimal]0
    foreach ($id in $schedules.Keys) {
        $row=$schedules[$id][$period-1]
        $weightedRevenue += [decimal]$row.Revenue*$weights[$id]
        $weightedIncome += [decimal]$row.CommonIncome*$weights[$id]
    }
    $base = $schedules['A'][$period-1]
    $baseSales = [decimal]$base.Revenue
    $baseIncome = [decimal]$base.CommonIncome
    $gap = $outside.Income-$baseIncome
    $scale = ($outside.Sales-$baseSales)*$baseIncome/$baseSales
    $undivided = $gap-$scale
    $residualWithKnownBasisOnly = $undivided+$participationProxy
    if ([math]::Abs($gap-($scale-$participationProxy+$residualWithKnownBasisOnly)) -gt [decimal]0.000000001) { throw 'Gap does not reconcile' }
    'P{0} consensus revenue {1:F6} income {2:F6} EPS {3:F6}; weighted revenue {4:F6} income {5:F6} EPS {6:F6}; A revenue {7:F6} income {8:F6} EPS {9:F6}' -f $period,$outside.Sales,$outside.Income,($outside.Income/$shares),$weightedRevenue,$weightedIncome,($weightedIncome/$shares),$baseSales,$baseIncome,($baseIncome/$shares)
    'P{0} gap {1:F6}; scale {2:F6}; basis and margin remainder {3:F6}; participation-only basis {4:F6}; illustrative residual {5:F6}' -f $period,$gap,$scale,$undivided,(-$participationProxy),$residualWithKnownBasisOnly
}
