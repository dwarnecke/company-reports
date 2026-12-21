$ErrorActionPreference = 'Stop'
$source = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$totalRevenue = [decimal]323.905
$segments = @(
    [pscustomobject]@{Name='Upstream'; Latest=[decimal]39.389; Prior=[decimal]37.131; OperatingIncome=[decimal]31.859},
    [pscustomobject]@{Name='Energy Products'; Latest=[decimal]244.451; Prior=[decimal]260.856; OperatingIncome=[decimal]9.994},
    [pscustomobject]@{Name='Chemical Products'; Latest=[decimal]22.209; Prior=[decimal]22.896; OperatingIncome=[decimal]0.755},
    [pscustomobject]@{Name='Specialty Products'; Latest=[decimal]17.771; Prior=[decimal]18.253; OperatingIncome=[decimal]3.582}
)

if ([decimal]0.25*[decimal]4 -ne [decimal]1) { throw 'Decimal check failed' }
$text = Get-Content -LiteralPath $source -Encoding utf8 -Raw
$block = [regex]::Match($text, '(?s)```json\s*(\[.*?\])\s*```\s*\z')
if (-not $block.Success) { throw 'Final outcomes were not found' }
$outcomes = ConvertFrom-Json -InputObject $block.Groups[1].Value
$probability = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $weight = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $probability += $weight
    $weighted += $weight * $value
    $digits = 0
    if ($value -lt 5) { $digits = 2 }
    '{0}: {1:F2}, {2}' -f $outcome.name, $weight, [decimal]::Round($value,$digits,[MidpointRounding]::AwayFromZero)
}
if ($probability -ne [decimal]1 -or $outcomes.Count -ne 7) { throw 'Final outcome verification failed' }
'Weighted value: {0} (published ${1:F0})' -f $weighted, $weighted
foreach($segment in $segments) {
    '{0}: revenue share {1:P1}; growth {2:P1}; operating margin {3:P1}' -f $segment.Name, ($segment.Latest/$totalRevenue), (($segment.Latest-$segment.Prior)/$segment.Prior), ($segment.OperatingIncome/$segment.Latest)
}
