$ErrorActionPreference = 'Stop'
$outcomePath = Join-Path $PSScriptRoot '03-refute-table-audit.json'
$fx = [decimal]6.7061
$latestClose = [decimal]62.31
$latestRevenue = [decimal]129079
$segmentInputs = @(
    @{Name='Baidu General Business'; Current=102485; Prior=104712; Income=-6044}
    @{Name='iQIYI'; Current=27290; Prior=29225; Income=229}
)
$test = [decimal]121 / ([decimal]1.1 * [decimal]1.1)
if ($test -ne 100) { throw 'Decimal check failed.' }

$outcomes = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $outcomePath -Raw)
$probability = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $fairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    '{0} {1:P0} {2:F2}' -f $outcome.name,[decimal]$outcome.probability,[decimal]::Round([decimal]$outcome.fair_value,0,[MidpointRounding]::AwayFromZero)
}
if ($probability -ne 1 -or $outcomes.Count -ne 7) { throw 'Outcome table check failed.' }
'Weighted value {0:F4}, report display {0:F0}; regular close {1:F2}, report display {1:F0}' -f $fairValue,$latestClose
foreach ($segment in $segmentInputs) {
    $share = [decimal]$segment.Current / $latestRevenue
    $growth = [decimal]$segment.Current / $segment.Prior - 1
    $income = [decimal]$segment.Income / $fx
    $margin = [decimal]$segment.Income / $segment.Current
    '{0} | share {1:P1} | growth {2:P1} | EBIT USD million {3:F1} | margin {4:P1}' -f $segment.Name,$share,$growth,$income,$margin
}
