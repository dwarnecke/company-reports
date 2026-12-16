$marketCashYield = [decimal]0.075
$matureOwnerCashGrowth = [decimal]0.030
# Market rate judgment made before retrieval of the regular-session share quote.
$requiredMarketReturn = [math]::Round(($marketCashYield + $matureOwnerCashGrowth) * 200) / 200
$reported = @(
    @{ Name='Construction Industries'; Sales=25.060; Prior=25.455; Profit=4.675 },
    @{ Name='Resource Industries'; Sales=15.920; Prior=15.745; Profit=2.151 },
    @{ Name='Power & Energy'; Sales=28.624; Prior=25.506; Profit=6.256 },
    @{ Name='Financial Products'; Sales=4.220; Prior=4.053; Profit=0.966 }
)
[decimal]$totalSegmentSales = 0
foreach ($segment in $reported) { $totalSegmentSales += [decimal]$segment.Sales }
$rows = foreach ($segment in $reported) {
    [pscustomobject]@{
        Segment=$segment.Name
        Mix=('{0:P1}' -f ([decimal]$segment.Sales / $totalSegmentSales))
        Growth=('{0:P1}' -f ([decimal]$segment.Sales / [decimal]$segment.Prior - 1))
        Margin=('{0:P1}' -f ([decimal]$segment.Profit / [decimal]$segment.Sales))
    }
}

$outcomes = Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
[decimal]$weighted = 0
foreach ($outcome in $outcomes) { $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value }
if (([decimal]0.40 * 100 + [decimal]0.60 * 200) -ne 160) { throw 'Known weighted calculation failed.' }
'Required annual market return {0:P1} and per-share weighted value {1:N4}.' -f $requiredMarketReturn,$weighted
$rows | Format-Table -AutoSize
