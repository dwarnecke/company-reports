[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$marketRate = [decimal]0.10
$regularClose = [decimal]1418.38
$treasury = [decimal]0.0484
$equityPremium = [decimal]0.0462
$fiscal25 = [decimal]28893
$segments = @(
    @{Name='Brazil'; Current=15201; Prior=11406; Contribution=2075}
    @{Name='Mexico'; Current=6475; Prior=4664; Contribution=1171}
    @{Name='Argentina'; Current=5962; Prior=3818; Contribution=2481}
    @{Name='Other countries'; Current=1255; Prior=889; Contribution=176}
)
$unallocated = [decimal]-2702
$expectedEquityValue = [decimal]2142.55

if (([decimal]0.50 * 80 + [decimal]0.50 * 20) -ne 50) { throw 'Known weighted average failed.' }
$doc = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md')
$blocks = [regex]::Matches($doc,'(?ms)^\x60{3}json\s*(\[.*?\])\s*\x60{3}')
if ($blocks.Count -eq 0) { throw 'The final outcome table is missing.' }
$outcomes = ConvertFrom-Json -InputObject $blocks[$blocks.Count-1].Groups[1].Value
$weighted = [decimal]0
$weights = [decimal]0
foreach ($outcome in $outcomes) {
    $weights += [decimal]$outcome.probability
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $precision = if ([decimal]$outcome.fair_value -lt 5) {2} else {0}
    '{0} | {1:0.00} | {2}' -f $outcome.name,[decimal]$outcome.probability,[Math]::Round([decimal]$outcome.fair_value,$precision)
}
if ($weights -ne 1 -or [Math]::Round($weighted,2) -ne $expectedEquityValue) {
    throw 'The review table failed to reconcile.'
}
'Weighted fair value before display rounding {0}' -f $weighted
'Weighted fair value at report precision {0:F0}' -f $weighted
'Company market rate {0:P1}' -f $marketRate
'Discount rate {0:P2}' -f ($treasury+$equityPremium)
'Regular close at report precision {0:F0}' -f $regularClose
$higher = $outcomes | Where-Object {[decimal]$_.fair_value -gt $regularClose} | Sort-Object fair_value | Select-Object -First 1
$lower = $outcomes | Where-Object {[decimal]$_.fair_value -lt $regularClose} | Sort-Object fair_value -Descending | Select-Object -First 1
'Regular close falls between {0} and {1}' -f $lower.name,$higher.name
$segmentRevenue = [decimal]0
$localContribution = [decimal]0
foreach ($segment in $segments) {
    $segmentRevenue += [decimal]$segment.Current
    $localContribution += [decimal]$segment.Contribution
    '{0} | {1:P1} | {2:P1} | {3:F2} | {4:P1}' -f $segment.Name,
        ([decimal]$segment.Current/$fiscal25),([decimal]$segment.Current/$segment.Prior-1),
        ([decimal]$segment.Contribution/1000),([decimal]$segment.Contribution/$segment.Current)
}
if ($segmentRevenue -ne $fiscal25 -or $localContribution+$unallocated -ne 3201) {
    throw 'Annual segment amounts failed to reconcile.'
}
$sensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
if ($sensitivity.Count -ne 4) { throw 'Expected four updated going-concern sensitivity rows.' }
foreach ($row in $sensitivity) {
    '{0} | {1:F0} | {2:F0} | {3:F0} | {4:F0}' -f $row.ID,[decimal]$row.Minus100bp,
        [decimal]$row.Plus100bp,[decimal]$row.WithoutNewBorrowing,[decimal]$row.FrozenRatiosPreFade
}
