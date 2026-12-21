$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot

# FY2025 and FY2024 segment inputs, USD millions. December 16, 2026
# NYSE close is the Stock Analysis series supplied by S&P Global.
$segments = @(
    @{ Name='Exploration and Production'; Sales=3366.164; Prior=3177.807; EBIT=1064.9 },
    @{ Name='Midstream'; Sales=715.245; Prior=639.611; EBIT=278.3 }
)
$close = [decimal]42.05
if (([decimal]0.45*[decimal]93.07+[decimal]0.55*[decimal]0) -ne [decimal]41.8815) {
    throw 'Known-value check failed.'
}
$outcomes = Get-Content -Raw -LiteralPath .\03-refute-verified-json.txt | ConvertFrom-Json
[decimal]$fairValue = 0
[decimal]$totalProbability = 0
foreach ($outcome in $outcomes) {
    $p = [decimal]$outcome.probability
    $totalProbability += $p
    $fairValue += $p*[decimal]$outcome.fair_value
}
if ($totalProbability -ne 1 -or $fairValue -ne [decimal]89.2381) { throw 'Outcome reconciliation failed.' }
[decimal]$segmentSales = 0
foreach ($segment in $segments) { $segmentSales += [decimal]$segment.Sales }
'Weighted fair value before report rounding {0:F4}; report {0:F0}' -f $fairValue
'Regular-session close before report rounding {0:F2}; report {0:F0}' -f $close
foreach ($segment in $segments) {
    '{0}: revenue share {1:P1}; sales growth {2:P1}; margin {3:P1}' -f $segment.Name,
        ([decimal]$segment.Sales/$segmentSales),([decimal]$segment.Sales/[decimal]$segment.Prior-1),
        ([decimal]$segment.EBIT/[decimal]$segment.Sales)
}
